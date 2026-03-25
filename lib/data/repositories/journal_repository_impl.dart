import 'package:async/async.dart';
import 'package:drift/drift.dart';
import 'package:notion_app/core/reminder/reminder_presentation.dart';
import 'package:notion_app/core/utils/day_key.dart';
import 'package:notion_app/data/local/app_database.dart';
import 'package:notion_app/data/mappers/journal_row_mappers.dart';
import 'package:notion_app/data/mappers/reminder_payload_codec.dart';
import 'package:notion_app/domain/constants/synthetic_entry_ids.dart';
import 'package:notion_app/domain/day/day_entry_completion_target.dart';
import 'package:notion_app/domain/day/day_entry_item.dart';
import 'package:notion_app/domain/day/material_entry_deletion_snapshot.dart';
import 'package:notion_app/domain/entities/attachment.dart';
import 'package:notion_app/domain/entities/checklist_item.dart';
import 'package:notion_app/domain/entities/journal_book.dart';
import 'package:notion_app/domain/entities/journal_entry.dart';
import 'package:notion_app/domain/entities/recurrence_rule.dart';
import 'package:notion_app/domain/entities/reminder_rule.dart';
import 'package:notion_app/domain/enums/journal_entry_source_type.dart';
import 'package:notion_app/domain/enums/journal_entry_visual_status.dart';
import 'package:notion_app/domain/enums/recurrence_frequency.dart';
import 'package:notion_app/domain/enums/reminder_rule_kind.dart';
import 'package:notion_app/domain/reminder/reminder_payload.dart';
import 'package:notion_app/domain/reminder/reminder_payload_validator.dart';
import 'package:notion_app/domain/reminder/reminder_engine_metadata.dart';
import 'package:notion_app/domain/reminder/reminder_event_runtime_state.dart';
import 'package:notion_app/domain/reminder/reminder_scheduling_candidate.dart';
import 'package:notion_app/domain/reminder/reminder_snooze.dart';
import 'package:notion_app/domain/reminder/snooze_preset.dart';
import 'package:notion_app/domain/wifi/known_wifi_network.dart';
import 'package:notion_app/domain/reminder/reminder_summary.dart';
import 'package:notion_app/domain/repositories/journal_repository.dart';
import 'package:notion_app/domain/services/recurrence_occurrence_evaluator.dart';
import 'package:uuid/uuid.dart';

class JournalRepositoryImpl implements JournalRepository {
  JournalRepositoryImpl(this._db);

  final AppDatabase _db;
  final _uuid = const Uuid();

  /// [JournalEntries.title] is `text().withLength(min: 1)`; logical empty titles
  /// are stored as a single space and normalized back via [mapJournalEntry].
  String _titleForDrift(String title) {
    final t = title.trim();
    return t.isEmpty ? ' ' : t;
  }

  @override
  Future<JournalBook> createBook({
    required String title,
    required int colorArgb,
    bool isVisible = true,
  }) async {
    final now = DateTime.now();
    final id = _uuid.v4();
    await _db.into(_db.journalBooks).insert(
          JournalBooksCompanion.insert(
            id: id,
            title: title.trim(),
            colorArgb: colorArgb,
            isVisible: Value(isVisible),
            createdAt: now,
            updatedAt: now,
          ),
        );
    final row = await (_db.select(_db.journalBooks)
          ..where((t) => t.id.equals(id)))
        .getSingle();
    return mapJournalBook(row);
  }

  @override
  Future<List<JournalBook>> getBooks() async {
    final rows = await _db.select(_db.journalBooks).get();
    rows.sort((a, b) => a.title.compareTo(b.title));
    return rows.map(mapJournalBook).toList();
  }

  @override
  Stream<List<JournalBook>> watchBooks() {
    return _db.select(_db.journalBooks).watch().map((rows) {
      rows.sort((a, b) => a.title.compareTo(b.title));
      return rows.map(mapJournalBook).toList();
    });
  }

  @override
  Future<void> updateBook({
    required String id,
    String? title,
    int? colorArgb,
    bool? isVisible,
  }) async {
    await (_db.update(_db.journalBooks)..where((t) => t.id.equals(id))).write(
      JournalBooksCompanion(
        title: title != null ? Value(title.trim()) : const Value.absent(),
        colorArgb: colorArgb != null ? Value(colorArgb) : const Value.absent(),
        isVisible: isVisible != null ? Value(isVisible) : const Value.absent(),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  @override
  Stream<Map<String, List<String>>> watchMonthDayBookIds(int year, int month) {
    final trigger = StreamGroup.merge<void>([
      _db.select(_db.journalEntries).watch().map((_) {}),
      _db.select(_db.journalBooks).watch().map((_) {}),
      _db.select(_db.recurrenceRules).watch().map((_) {}),
      _db.select(_db.entryOccurrenceCompletions).watch().map((_) {}),
      _db.select(_db.entryOccurrenceSuppressions).watch().map((_) {}),
    ]);
    return trigger.asyncMap((_) => _computeMonthDayBookIds(year, month));
  }

  Future<Map<String, List<String>>> _computeMonthDayBookIds(
    int year,
    int month,
  ) async {
    final start = DateTime(year, month, 1);
    final end = DateTime(year, month + 1, 0);
    final startKey = dayKeyFromDate(start);
    final endKey = dayKeyFromDate(end);

    final physical = await _db
        .customSelect(
          '''
SELECT DISTINCT e.day_key AS dk, e.book_id AS bk
FROM journal_entries AS e
INNER JOIN journal_books AS b ON b.id = e.book_id
WHERE e.day_key >= ? AND e.day_key <= ? AND b.is_visible = 1
ORDER BY e.day_key, e.book_id
''',
          variables: [
            Variable.withString(startKey),
            Variable.withString(endKey),
          ],
          readsFrom: {_db.journalEntries, _db.journalBooks},
        )
        .get();

    final map = <String, List<String>>{};
    void addBook(String dk, String bk) {
      map.putIfAbsent(dk, () => <String>[]);
      if (!map[dk]!.contains(bk)) {
        map[dk]!.add(bk);
      }
    }

    for (final row in physical) {
      addBook(row.read<String>('dk'), row.read<String>('bk'));
    }

    final rules = await _db.select(_db.recurrenceRules).get();
    if (rules.isEmpty) {
      for (final list in map.values) {
        list.sort();
      }
      return map;
    }

    final templateIds = rules.map((r) => r.templateEntryId).toSet().toList();
    final templateRows = await (_db.select(_db.journalEntries)
          ..where((t) => t.id.isIn(templateIds)))
        .get();
    final tplById = {for (final t in templateRows) t.id: t};

    final visibleBookRows =
        await (_db.select(_db.journalBooks)..where((t) => t.isVisible.equals(true))).get();
    final visibleIds = visibleBookRows.map((b) => b.id).toSet();

    final suppressionRows = await (_db.select(_db.entryOccurrenceSuppressions)
          ..where(
            (t) =>
                t.dayKey.isBiggerOrEqualValue(startKey) &
                t.dayKey.isSmallerOrEqualValue(endKey),
          ))
        .get();
    final suppressedByDay = <String, Set<String>>{};
    for (final s in suppressionRows) {
      suppressedByDay.putIfAbsent(s.dayKey, () => <String>{}).add(s.templateEntryId);
    }

    for (var d = start; !d.isAfter(end); d = d.add(const Duration(days: 1))) {
      final dk = dayKeyFromDate(d);
      final suppressed = suppressedByDay[dk];
      for (final ruleRow in rules) {
        final tpl = tplById[ruleRow.templateEntryId];
        if (tpl == null) continue;
        if (!visibleIds.contains(tpl.bookId)) continue;
        if (suppressed != null && suppressed.contains(tpl.id)) continue;

        final template = mapJournalEntry(tpl);
        final rule = mapRecurrenceRule(ruleRow);
        if (!RecurrenceOccurrenceEvaluator.occursOn(
          template: template,
          rule: rule,
          candidateDayKey: dk,
        )) {
          continue;
        }
        if (tpl.dayKey == dk) {
          continue;
        }
        addBook(dk, tpl.bookId);
      }
    }

    for (final list in map.values) {
      list.sort();
    }
    return map;
  }

  @override
  Future<JournalEntry> createEntry({
    required String bookId,
    required String dayDate,
    required String title,
    String? notes,
    int? manualPosition,
    int? timeOfDayMinutes,
    JournalEntryVisualStatus visualStatus = JournalEntryVisualStatus.normal,
    int? colorOverrideArgb,
    JournalEntrySourceType sourceType = JournalEntrySourceType.plain,
    String? originEntryId,
    String? parentRecurringId,
    String? carryFromDayKey,
  }) async {
    final titleForDb = _titleForDrift(title);

    final now = DateTime.now();
    final id = _uuid.v4();

    var position = manualPosition;
    if (position == null) {
      final existing = await (_db.select(_db.journalEntries)
            ..where(
              (t) => t.dayKey.equals(dayDate) & t.bookId.equals(bookId),
            ))
          .get();
      final maxManual = existing.isEmpty
          ? 0
          : existing
              .map((e) => e.manualPosition)
              .reduce((a, b) => a > b ? a : b);
      position = maxManual + 1;
    }

    await _db.into(_db.journalEntries).insert(
          JournalEntriesCompanion.insert(
            id: id,
            bookId: bookId,
            dayKey: dayDate,
            title: titleForDb,
            notes: Value(notes),
            manualPosition: Value(position),
            timeOfDayMinutes: Value(timeOfDayMinutes),
            isCompleted: const Value(false),
            completedAt: const Value.absent(),
            visualStatus: Value(visualStatus.value),
            colorOverride: Value(colorOverrideArgb),
            sourceType: Value(sourceType.value),
            originEntryId: Value(originEntryId),
            parentRecurringId: Value(parentRecurringId),
            carryFromDayKey: Value(carryFromDayKey),
            createdAt: now,
            updatedAt: now,
          ),
        );

    final row = await (_db.select(_db.journalEntries)
          ..where((t) => t.id.equals(id)))
        .getSingle();
    return mapJournalEntry(row);
  }

  @override
  Future<void> updateEntry(JournalEntry entry) async {
    await (_db.update(_db.journalEntries)..where((t) => t.id.equals(entry.id)))
        .write(
      JournalEntriesCompanion(
        bookId: Value(entry.bookId),
        dayKey: Value(entry.dayDate),
        title: Value(_titleForDrift(entry.title)),
        notes: Value(entry.notes),
        manualPosition: Value(entry.manualPosition),
        timeOfDayMinutes: Value(entry.timeOfDayMinutes),
        isCompleted: Value(entry.isCompleted),
        completedAt: Value(entry.completedAt),
        visualStatus: Value(entry.visualStatus.value),
        colorOverride: Value(entry.colorOverrideArgb),
        sourceType: Value(entry.sourceType.value),
        originEntryId: Value(entry.originEntryId),
        parentRecurringId: Value(entry.parentRecurringId),
        carryFromDayKey: Value(entry.carryFromDayKey),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  @override
  Future<void> updateEntryNotes(String entryId, String? notes) async {
    await (_db.update(_db.journalEntries)..where((t) => t.id.equals(entryId))).write(
      JournalEntriesCompanion(
        notes: Value(notes),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  @override
  Stream<List<JournalEntry>> watchEntriesForDay(
    String dayKey, {
    Set<String>? visibleBookIds,
  }) {
    if (visibleBookIds != null && visibleBookIds.isEmpty) {
      return Stream.value([]);
    }

    Expression<bool> predicate = _db.journalEntries.dayKey.equals(dayKey) &
        _db.journalBooks.isVisible.equals(true);

    if (visibleBookIds != null && visibleBookIds.isNotEmpty) {
      predicate = predicate & _db.journalEntries.bookId.isIn(visibleBookIds);
    }

    final query = _db.select(_db.journalEntries).join([
      innerJoin(
        _db.journalBooks,
        _db.journalBooks.id.equalsExp(_db.journalEntries.bookId),
      ),
    ])
      ..where(predicate);

    return query.watch().map((rows) {
      final list = rows
          .map((r) => mapJournalEntry(r.readTable(_db.journalEntries)))
          .toList();
      JournalRepositoryImpl.sortDayEntries(list);
      return list;
    });
  }

  @override
  Stream<List<DayEntryItem>> watchDayEntryItems(
    String dayKey, {
    Set<String>? visibleBookIds,
  }) {
    if (visibleBookIds != null && visibleBookIds.isEmpty) {
      return Stream.value([]);
    }

    final trigger = StreamGroup.merge<void>([
      _db.select(_db.journalEntries).watch().map((_) {}),
      _db.select(_db.recurrenceRules).watch().map((_) {}),
      _db.select(_db.entryOccurrenceCompletions).watch().map((_) {}),
      _db.select(_db.entryOccurrenceSuppressions).watch().map((_) {}),
      _db.select(_db.appPreferencesTable).watch().map((_) {}),
    ]);

    return Stream.fromFuture(_ensureCarryChainsForDay(dayKey)).asyncExpand((_) {
      return trigger.asyncMap((_) async {
        await _ensureCarryChainsForDay(dayKey);
        return _buildDayEntryItems(dayKey, visibleBookIds: visibleBookIds);
      });
    });
  }

  Future<void> _ensureCarryChainsForDay(String targetDayKey) async {
    final roots = await (_db.select(_db.journalEntries)
          ..where(
            (t) =>
                t.originEntryId.isNull() &
                t.sourceType.equals(JournalEntrySourceType.plain.value) &
                t.parentRecurringId.isNull(),
          ))
        .get();
    for (final r in roots) {
      await _extendCarryChainForRoot(r.id, targetDayKey);
    }
  }

  Future<void> _extendCarryChainForRoot(
    String rootId,
    String targetDayKey,
  ) async {
    final chain = await (_db.select(_db.journalEntries)
          ..where((t) => t.id.equals(rootId) | t.originEntryId.equals(rootId))
          ..orderBy([(t) => OrderingTerm.asc(t.dayKey)]))
        .get();

    JournalEntryRow? headIncomplete;
    for (final row in chain.reversed) {
      if (!row.isCompleted) {
        headIncomplete = row;
        break;
      }
    }
    if (headIncomplete == null) return;

    var head = headIncomplete;
    while (head.dayKey.compareTo(targetDayKey) < 0) {
      final next = nextCalendarDayKey(head.dayKey);
      final exists = await _carryDayExists(rootId, next);
      if (!exists) {
        await _insertCarryRow(head, rootId, next);
      }
      final nextRow = await _rowForOriginAndDay(rootId, next);
      if (nextRow == null) return;
      head = nextRow;
    }
  }

  Future<bool> _carryDayExists(String rootId, String dayKey) async {
    final n = await _rowForOriginAndDay(rootId, dayKey);
    return n != null;
  }

  Future<JournalEntryRow?> _rowForOriginAndDay(
    String rootId,
    String dayKey,
  ) async {
    return (_db.select(_db.journalEntries)
          ..where(
            (t) =>
                (t.id.equals(rootId) & t.dayKey.equals(dayKey)) |
                (t.originEntryId.equals(rootId) & t.dayKey.equals(dayKey)),
          ))
        .getSingleOrNull();
  }

  Future<void> _insertCarryRow(
    JournalEntryRow head,
    String rootId,
    String newDayKey,
  ) async {
    final now = DateTime.now();
    await _db.into(_db.journalEntries).insert(
          JournalEntriesCompanion.insert(
            id: _uuid.v4(),
            bookId: head.bookId,
            dayKey: newDayKey,
            title: head.title,
            notes: Value(head.notes),
            manualPosition: Value(head.manualPosition),
            timeOfDayMinutes: Value(head.timeOfDayMinutes),
            isCompleted: const Value(false),
            completedAt: const Value.absent(),
            visualStatus: Value(head.visualStatus),
            colorOverride: Value(head.colorOverride),
            sourceType: Value(JournalEntrySourceType.carriedOver.value),
            originEntryId: Value(rootId),
            parentRecurringId: const Value.absent(),
            carryFromDayKey: Value(head.dayKey),
            createdAt: now,
            updatedAt: now,
          ),
        );
  }

  Future<List<DayEntryItem>> _buildDayEntryItems(
    String dayKey, {
    Set<String>? visibleBookIds,
  }) async {
    Expression<bool> predicate = _db.journalEntries.dayKey.equals(dayKey) &
        _db.journalBooks.isVisible.equals(true);

    if (visibleBookIds != null && visibleBookIds.isNotEmpty) {
      predicate = predicate & _db.journalEntries.bookId.isIn(visibleBookIds);
    }

    final rows = await (_db.select(_db.journalEntries).join([
      innerJoin(
        _db.journalBooks,
        _db.journalBooks.id.equalsExp(_db.journalEntries.bookId),
      ),
    ])..where(predicate)).get();

    final material =
        rows.map((r) => mapJournalEntry(r.readTable(_db.journalEntries))).toList();

    final rules = await _db.select(_db.recurrenceRules).get();
    final templateIdsWithRule = rules.map((r) => r.templateEntryId).toSet();

    final occRows = await (_db.select(_db.entryOccurrenceCompletions)
          ..where((t) => t.dayKey.equals(dayKey)))
        .get();
    final occByTemplate = {
      for (final o in occRows) o.templateEntryId: o,
    };

    final suppressRows = await (_db.select(_db.entryOccurrenceSuppressions)
          ..where((t) => t.dayKey.equals(dayKey)))
        .get();
    final suppressedTemplates = {
      for (final s in suppressRows) s.templateEntryId,
    };

    final mainItems = <DayEntryItem>[];

    for (final e in material) {
      final hasRule = templateIdsWithRule.contains(e.id);
      final kind = _kindForMaterial(e, hasRule);
      mainItems.add(
        DayEntryItem(
          displayEntry: e,
          kind: kind,
          completionTarget: MaterialJournalEntryTarget(e.id),
          editorEntryId: e.id,
        ),
      );
    }

    for (final ruleRow in rules) {
      final tplRow = await (_db.select(_db.journalEntries)
            ..where((t) => t.id.equals(ruleRow.templateEntryId)))
          .getSingleOrNull();
      if (tplRow == null) continue;

      if (visibleBookIds != null && visibleBookIds.isNotEmpty) {
        if (!visibleBookIds.contains(tplRow.bookId)) continue;
      } else {
        final book = await (_db.select(_db.journalBooks)
              ..where((b) => b.id.equals(tplRow.bookId)))
            .getSingleOrNull();
        if (book == null || !book.isVisible) continue;
      }

      final template = mapJournalEntry(tplRow);
      final rule = mapRecurrenceRule(ruleRow);
      if (!RecurrenceOccurrenceEvaluator.occursOn(
        template: template,
        rule: rule,
        candidateDayKey: dayKey,
      )) {
        continue;
      }
      if (tplRow.dayKey == dayKey) {
        continue;
      }
      if (suppressedTemplates.contains(tplRow.id)) {
        continue;
      }

      final occ = occByTemplate[tplRow.id];
      final completed = occ?.isCompleted ?? false;
      final completedAt = occ?.completedAt;

      final virtual = _virtualOccurrenceView(
        template,
        dayKey,
        completed,
        completedAt,
      );

      mainItems.add(
        DayEntryItem(
          displayEntry: virtual,
          kind: DayEntryKind.recurringOccurrence,
          completionTarget: RecurringOccurrenceTarget(
            templateEntryId: tplRow.id,
            occurrenceDayKey: dayKey,
          ),
          editorEntryId: tplRow.id,
        ),
      );
    }

    final main = <DayEntryItem>[];
    final carried = <DayEntryItem>[];
    for (final item in mainItems) {
      if (item.kind == DayEntryKind.carriedOver) {
        carried.add(item);
      } else {
        main.add(item);
      }
    }

    JournalRepositoryImpl.sortDayItems(main);
    JournalRepositoryImpl.sortDayItems(carried);

    final merged = [...main, ...carried];
    final ids = merged.map((e) => e.editorEntryId).toSet();
    final hints = await _reminderHintsForEntries(ids);
    return merged
        .map(
          (item) => DayEntryItem(
            displayEntry: item.displayEntry,
            kind: item.kind,
            completionTarget: item.completionTarget,
            editorEntryId: item.editorEntryId,
            reminderHint: hints[item.editorEntryId],
            activeSnooze: item.activeSnooze,
          ),
        )
        .toList();
  }

  Future<Map<String, ReminderLineHint>> _reminderHintsForEntries(
    Set<String> entryIds,
  ) async {
    if (entryIds.isEmpty) return {};
    final idList = entryIds.toList();
    final rows = await (_db.select(_db.reminderRules)
          ..where((t) => t.entryId.isIn(idList) & t.isEnabled.equals(true))
          ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
        .get();
    final firstByEntry = <String, ReminderRuleRow>{};
    for (final r in rows) {
      firstByEntry.putIfAbsent(r.entryId, () => r);
    }
    final out = <String, ReminderLineHint>{};
    for (final id in entryIds) {
      final row = firstByEntry[id];
      if (row == null) continue;
      final p = ReminderPayloadCodec.decode(row.payloadJson);
      if (p == null) continue;
      out[id] = ReminderLineHint(
        kind: ReminderRuleKind.fromValue(row.kind),
        compactSummary: ReminderSummaryFormatter.compactLine(p),
        secondaryLine: ReminderPresentation.secondaryLineForPayload(p),
      );
    }
    return out;
  }

  static DayEntryKind _kindForMaterial(JournalEntry e, bool hasRecurrenceRule) {
    if (e.sourceType == JournalEntrySourceType.carriedOver) {
      return DayEntryKind.carriedOver;
    }
    if (e.sourceType == JournalEntrySourceType.recurringTemplate ||
        hasRecurrenceRule) {
      return DayEntryKind.recurringTemplate;
    }
    return DayEntryKind.plain;
  }

  static JournalEntry _virtualOccurrenceView(
    JournalEntry template,
    String dayKey,
    bool completed,
    DateTime? completedAt,
  ) {
    return JournalEntry(
      id: '$kSyntheticRecurringEntryPrefix${template.id}::$dayKey',
      bookId: template.bookId,
      dayDate: dayKey,
      title: template.title,
      notes: template.notes,
      manualPosition: template.manualPosition,
      timeOfDayMinutes: template.timeOfDayMinutes,
      isCompleted: completed,
      completedAt: completedAt,
      visualStatus: template.visualStatus,
      colorOverrideArgb: template.colorOverrideArgb,
      sourceType: JournalEntrySourceType.recurringInstance,
      originEntryId: null,
      parentRecurringId: template.id,
      carryFromDayKey: null,
      createdAt: template.createdAt,
      updatedAt: template.updatedAt,
    );
  }

  static void sortDayItems(List<DayEntryItem> items) {
    items.sort((a, b) {
      final aE = a.displayEntry;
      final bE = b.displayEntry;
      final aTimed = aE.timeOfDayMinutes != null;
      final bTimed = bE.timeOfDayMinutes != null;
      if (aTimed != bTimed) {
        return aTimed ? -1 : 1;
      }
      if (aTimed && bTimed) {
        final c = aE.timeOfDayMinutes!.compareTo(bE.timeOfDayMinutes!);
        if (c != 0) return c;
      }
      final c2 = aE.manualPosition.compareTo(bE.manualPosition);
      if (c2 != 0) return c2;
      return aE.createdAt.compareTo(bE.createdAt);
    });
  }

  @override
  Future<void> toggleEntryCompleted(String id, bool isCompleted) async {
    return toggleDayEntryCompletion(
      MaterialJournalEntryTarget(id),
      isCompleted,
    );
  }

  @override
  Future<void> toggleDayEntryCompletion(
    DayEntryCompletionTarget target,
    bool isCompleted,
  ) async {
    if (target is RecurringOccurrenceTarget) {
      await _toggleRecurringOccurrence(
        target.templateEntryId,
        target.occurrenceDayKey,
        isCompleted,
      );
      return;
    }
    if (target is MaterialJournalEntryTarget) {
      await _toggleMaterialEntryCompletion(target.entryId, isCompleted);
    }
  }

  Future<void> _toggleMaterialEntryCompletion(
    String id,
    bool isCompleted,
  ) async {
    final row = await (_db.select(_db.journalEntries)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    if (row == null) return;

    final now = DateTime.now();
    if (isCompleted) {
      if (row.originEntryId != null) {
        await _deleteCarryForwardAfter(row.originEntryId!, row.dayKey);
      } else if (row.sourceType == JournalEntrySourceType.plain.value) {
        await _deleteAllCarryRows(row.id);
      }
    }

    await (_db.update(_db.journalEntries)..where((t) => t.id.equals(id))).write(
      JournalEntriesCompanion(
        isCompleted: Value(isCompleted),
        completedAt: Value(isCompleted ? now : null),
        updatedAt: Value(now),
      ),
    );
  }

  Future<void> _deleteAllCarryRows(String rootId) async {
    await (_db.delete(_db.journalEntries)
          ..where((t) => t.originEntryId.equals(rootId)))
        .go();
  }

  Future<void> _deleteCarryForwardAfter(String originId, String fromDayKey) async {
    final rows = await (_db.select(_db.journalEntries)
          ..where((t) => t.originEntryId.equals(originId)))
        .get();
    for (final r in rows) {
      if (r.dayKey.compareTo(fromDayKey) > 0) {
        await (_db.delete(_db.journalEntries)..where((t) => t.id.equals(r.id)))
            .go();
      }
    }
  }

  Future<void> _toggleRecurringOccurrence(
    String templateEntryId,
    String occurrenceDayKey,
    bool isCompleted,
  ) async {
    final row = await (_db.select(_db.journalEntries)
          ..where((t) => t.id.equals(templateEntryId)))
        .getSingleOrNull();
    if (row == null) return;

    if (row.dayKey == occurrenceDayKey) {
      await _toggleMaterialEntryCompletion(templateEntryId, isCompleted);
      return;
    }

    final now = DateTime.now();
    final id = _occurrenceCompletionRowId(templateEntryId, occurrenceDayKey);

    if (isCompleted) {
      await _db.into(_db.entryOccurrenceCompletions).insert(
            EntryOccurrenceCompletionsCompanion.insert(
              id: id,
              templateEntryId: templateEntryId,
              dayKey: occurrenceDayKey,
              isCompleted: true,
              completedAt: Value(now),
              createdAt: now,
              updatedAt: now,
            ),
            mode: InsertMode.insertOrReplace,
          );
    } else {
      await (_db.delete(_db.entryOccurrenceCompletions)
            ..where(
              (t) =>
                  t.templateEntryId.equals(templateEntryId) &
                  t.dayKey.equals(occurrenceDayKey),
            ))
          .go();
    }
  }

  String _occurrenceCompletionRowId(String templateId, String dayKey) =>
      'occ_${templateId}_$dayKey';

  @override
  Future<void> createChecklistItem({
    required String entryId,
    required String title,
  }) async {
    final trimmed = title.trim();
    if (trimmed.isEmpty) return;

    final now = DateTime.now();
    final existing = await (_db.select(_db.checklistItems)
          ..where((t) => t.entryId.equals(entryId)))
        .get();
    final maxOrder = existing.isEmpty
        ? 0
        : existing.map((e) => e.sortOrder).reduce((a, b) => a > b ? a : b);

    await _db.into(_db.checklistItems).insert(
          ChecklistItemsCompanion.insert(
            id: _uuid.v4(),
            entryId: entryId,
            title: trimmed,
            isDone: const Value(false),
            sortOrder: Value(maxOrder + 1),
            createdAt: now,
            updatedAt: now,
          ),
        );
  }

  @override
  Future<void> toggleChecklistItem(String checklistItemId, bool isDone) async {
    await (_db.update(_db.checklistItems)
          ..where((t) => t.id.equals(checklistItemId)))
        .write(
      ChecklistItemsCompanion(
        isDone: Value(isDone),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  @override
  Future<ReminderRule?> getPrimaryReminderRule(String entryId) async {
    final rows = await (_db.select(_db.reminderRules)
          ..where((t) => t.entryId.equals(entryId) & t.isEnabled.equals(true))
          ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
        .get();
    if (rows.isEmpty) return null;
    return mapReminderRule(rows.first);
  }

  @override
  Future<ReminderSchedulingCandidate?> getReminderSchedulingCandidate(
    String entryId,
  ) async {
    final rows = await (_db.select(_db.reminderRules)
          ..where((r) => r.isEnabled.equals(true) & r.entryId.equals(entryId)))
        .join([
          innerJoin(
            _db.journalEntries,
            _db.journalEntries.id.equalsExp(_db.reminderRules.entryId),
          ),
          innerJoin(
            _db.journalBooks,
            _db.journalBooks.id.equalsExp(_db.journalEntries.bookId),
          ),
        ])
        .get();
    if (rows.isEmpty) return null;
    return _mapReminderSchedulingJoinRow(rows.first);
  }

  @override
  Future<List<ReminderSchedulingCandidate>> listReminderSchedulingCandidates() async {
    final rows = await (_db.select(_db.reminderRules)
          ..where((r) => r.isEnabled.equals(true)))
        .join([
          innerJoin(
            _db.journalEntries,
            _db.journalEntries.id.equalsExp(_db.reminderRules.entryId),
          ),
          innerJoin(
            _db.journalBooks,
            _db.journalBooks.id.equalsExp(_db.journalEntries.bookId),
          ),
        ])
        .get();
    final out = <ReminderSchedulingCandidate>[];
    for (final row in rows) {
      final mapped = _mapReminderSchedulingJoinRow(row);
      if (mapped != null) out.add(mapped);
    }
    return out;
  }

  @override
  Future<ReminderEventRuntimeState?> getReminderEventRuntimeState(
    String entryId,
  ) async {
    final row = await (_db.select(_db.reminderEventRuntimeStates)
          ..where((t) => t.entryId.equals(entryId)))
        .getSingleOrNull();
    if (row == null) return null;
    return ReminderEventRuntimeState(
      entryId: row.entryId,
      wifiOnTarget: row.wifiOnTarget,
      wifiPendingKind: row.wifiPendingKind,
      wifiPendingDeadlineUtc: row.wifiPendingDeadlineUtc,
      wifiLastFiredAtUtc: row.wifiLastFiredAtUtc,
      geoInside: row.geoInside,
      geoPendingKind: row.geoPendingKind,
      geoPendingDeadlineUtc: row.geoPendingDeadlineUtc,
      geoLastFiredAtUtc: row.geoLastFiredAtUtc,
      updatedAtUtc: row.updatedAtUtc,
    );
  }

  @override
  Future<void> upsertReminderEventRuntimeState(ReminderEventRuntimeState state) async {
    await _db.into(_db.reminderEventRuntimeStates).insertOnConflictUpdate(
          ReminderEventRuntimeStatesCompanion.insert(
            entryId: state.entryId,
            wifiOnTarget: Value(state.wifiOnTarget),
            wifiPendingKind: Value(state.wifiPendingKind),
            wifiPendingDeadlineUtc: Value(state.wifiPendingDeadlineUtc),
            wifiLastFiredAtUtc: Value(state.wifiLastFiredAtUtc),
            geoInside: Value(state.geoInside),
            geoPendingKind: Value(state.geoPendingKind),
            geoPendingDeadlineUtc: Value(state.geoPendingDeadlineUtc),
            geoLastFiredAtUtc: Value(state.geoLastFiredAtUtc),
            updatedAtUtc: state.updatedAtUtc,
          ),
        );
  }

  @override
  Future<void> deleteReminderEventRuntimeState(String entryId) async {
    await (_db.delete(_db.reminderEventRuntimeStates)
          ..where((t) => t.entryId.equals(entryId)))
        .go();
  }

  @override
  Future<void> deleteOrphanReminderEventRuntimeStates(
    Set<String> activeEntryIds,
  ) async {
    if (activeEntryIds.isEmpty) {
      await _db.delete(_db.reminderEventRuntimeStates).go();
      return;
    }
    await (_db.delete(_db.reminderEventRuntimeStates)
          ..where((t) => t.entryId.isNotIn(activeEntryIds)))
        .go();
  }

  @override
  Future<ReminderEngineMetadata> getReminderEngineMetadata() async {
    final row = await (_db.select(_db.reminderEngineMetadataTable)
          ..where((t) => t.id.equals(ReminderEngineMetadata.singletonId)))
        .getSingleOrNull();
    if (row == null) {
      await _db.into(_db.reminderEngineMetadataTable).insert(
            ReminderEngineMetadataTableCompanion.insert(
              id: ReminderEngineMetadata.singletonId,
            ),
          );
      return getReminderEngineMetadata();
    }
    return ReminderEngineMetadata(
      id: row.id,
      lastAndroidBootRescheduleUtc: row.lastAndroidBootRescheduleUtc,
      lastForegroundRecoveryUtc: row.lastForegroundRecoveryUtc,
      monitoringGapDetected: row.monitoringGapDetected,
      monitoringGapNoteRu: row.monitoringGapNoteRu,
      nativeGeofenceSlotsRegistered: row.nativeGeofenceSlotsRegistered,
      lastLifecycleRecoveryReason: row.lastLifecycleRecoveryReason,
    );
  }

  @override
  Future<void> upsertReminderEngineMetadata(ReminderEngineMetadata value) async {
    await _db.into(_db.reminderEngineMetadataTable).insertOnConflictUpdate(
          ReminderEngineMetadataTableCompanion(
            id: Value(value.id),
            lastAndroidBootRescheduleUtc: Value(value.lastAndroidBootRescheduleUtc),
            lastForegroundRecoveryUtc: Value(value.lastForegroundRecoveryUtc),
            monitoringGapDetected: Value(value.monitoringGapDetected),
            monitoringGapNoteRu: Value(value.monitoringGapNoteRu),
            nativeGeofenceSlotsRegistered:
                Value(value.nativeGeofenceSlotsRegistered),
            lastLifecycleRecoveryReason: Value(value.lastLifecycleRecoveryReason),
          ),
        );
  }

  ReminderSchedulingCandidate? _mapReminderSchedulingJoinRow(TypedResult row) {
    final r = row.readTable(_db.reminderRules);
    final e = row.readTable(_db.journalEntries);
    if (e.isCompleted) return null;
    final payload = ReminderPayloadCodec.decode(r.payloadJson);
    if (payload == null) return null;
    final book = row.readTable(_db.journalBooks);
    return ReminderSchedulingCandidate(
      entryId: e.id,
      entryTitle: e.title,
      notes: e.notes,
      dayDate: e.dayKey,
      bookTitle: book.title,
      payload: payload,
    );
  }

  @override
  Future<void> setEntryReminder({
    required String entryId,
    required ReminderPayload payload,
    bool enabled = true,
  }) async {
    ReminderPayloadValidator.validate(payload);
    await (_db.delete(_db.reminderRules)..where((t) => t.entryId.equals(entryId)))
        .go();
    if (!enabled) {
      await (_db.delete(_db.reminderSnoozes)..where((t) => t.entryId.equals(entryId)))
          .go();
      await _syncPrimaryTimeFromReminders(entryId);
      return;
    }
    final now = DateTime.now();
    await _db.into(_db.reminderRules).insert(
          ReminderRulesCompanion.insert(
            id: _uuid.v4(),
            entryId: entryId,
            kind: payload.ruleKind.value,
            payloadJson: ReminderPayloadCodec.encode(payload),
            isEnabled: const Value(true),
            sortOrder: const Value(0),
            createdAt: now,
            updatedAt: now,
          ),
        );
    await _syncPrimaryTimeFromReminders(entryId);
    await (_db.delete(_db.reminderSnoozes)..where((t) => t.entryId.equals(entryId)))
        .go();
    if (payload is WifiReminderPayload) {
      final s = payload.ssid.trim();
      if (s.isNotEmpty) {
        await touchWifiNetwork(s);
      }
    }
  }

  @override
  Future<void> clearEntryReminder(String entryId) async {
    await (_db.delete(_db.reminderSnoozes)..where((t) => t.entryId.equals(entryId)))
        .go();
    await (_db.delete(_db.reminderRules)..where((t) => t.entryId.equals(entryId)))
        .go();
    await (_db.delete(_db.reminderEventRuntimeStates)
          ..where((t) => t.entryId.equals(entryId)))
        .go();
    await _syncPrimaryTimeFromReminders(entryId);
  }

  @override
  Future<void> attachRecurrenceRule({
    required String templateEntryId,
    required RecurrenceFrequency frequency,
    required int interval,
    int? byWeekdayMask,
    int? monthDay,
    int? endAfterCount,
    DateTime? endOnDate,
    String? extraJson,
  }) async {
    await (_db.delete(_db.recurrenceRules)
          ..where((t) => t.templateEntryId.equals(templateEntryId)))
        .go();

    final now = DateTime.now();
    await _db.into(_db.recurrenceRules).insert(
          RecurrenceRulesCompanion.insert(
            id: _uuid.v4(),
            templateEntryId: templateEntryId,
            frequency: frequency.value,
            interval: Value(interval),
            byWeekdayMask: Value(byWeekdayMask),
            monthDay: Value(monthDay),
            endAfterCount: Value(endAfterCount),
            endOnDate: Value(endOnDate),
            extraJson: Value(extraJson),
            createdAt: now,
            updatedAt: now,
          ),
        );

    await (_db.update(_db.journalEntries)
          ..where((t) => t.id.equals(templateEntryId)))
        .write(
      JournalEntriesCompanion(
        sourceType: Value(JournalEntrySourceType.recurringTemplate.value),
        updatedAt: Value(now),
      ),
    );
  }

  @override
  Future<void> addAttachmentMetadata(Attachment attachment) async {
    await _db.into(_db.attachments).insert(
          AttachmentsCompanion.insert(
            id: attachment.id,
            entryId: attachment.entryId,
            kind: attachment.kind.value,
            title: Value(attachment.title),
            localUri: Value(attachment.localUri),
            remoteUri: Value(attachment.remoteUri),
            mimeType: Value(attachment.mimeType),
            bytesSize: Value(attachment.bytesSize),
            sortOrder: Value(attachment.sortOrder),
            createdAt: attachment.createdAt,
            updatedAt: attachment.updatedAt,
          ),
        );
  }

  @override
  Future<void> deleteEntry(String id) async {
    await (_db.delete(_db.journalEntries)..where((t) => t.id.equals(id))).go();
  }

  @override
  Future<MaterialEntryDeletionSnapshot?> captureMaterialEntryDeletionSnapshot(
    String entryId,
  ) async {
    final entry = await getEntry(entryId);
    if (entry == null) return null;

    final reminderRules = await getReminderRules(entryId);
    final snoozeRow = await (_db.select(_db.reminderSnoozes)
          ..where((t) => t.entryId.equals(entryId)))
        .getSingleOrNull();
    final snooze = snoozeRow == null ? null : mapReminderSnooze(snoozeRow);
    final runtimeState = await getReminderEventRuntimeState(entryId);
    final checklistItems = await getChecklistItems(entryId);
    final attachments = await getAttachments(entryId);
    final recurrenceRule = await getRecurrenceRule(entryId);

    final occRows = await (_db.select(_db.entryOccurrenceCompletions)
          ..where((t) => t.templateEntryId.equals(entryId)))
        .get();
    final occurrenceCompletions = occRows
        .map(
          (r) => OccurrenceCompletionSnapshot(
            id: r.id,
            templateEntryId: r.templateEntryId,
            dayKey: r.dayKey,
            isCompleted: r.isCompleted,
            completedAt: r.completedAt,
            createdAt: r.createdAt,
            updatedAt: r.updatedAt,
          ),
        )
        .toList();

    final supRows = await (_db.select(_db.entryOccurrenceSuppressions)
          ..where((t) => t.templateEntryId.equals(entryId)))
        .get();
    final occurrenceSuppressions = supRows
        .map(
          (r) => OccurrenceSuppressionSnapshot(
            id: r.id,
            templateEntryId: r.templateEntryId,
            dayKey: r.dayKey,
            createdAt: r.createdAt,
          ),
        )
        .toList();

    return MaterialEntryDeletionSnapshot(
      entry: entry,
      reminderRules: reminderRules,
      snooze: snooze,
      runtimeState: runtimeState,
      checklistItems: checklistItems,
      attachments: attachments,
      recurrenceRule: recurrenceRule,
      occurrenceCompletions: occurrenceCompletions,
      occurrenceSuppressions: occurrenceSuppressions,
    );
  }

  @override
  Future<void> restoreMaterialEntryFromSnapshot(
    MaterialEntryDeletionSnapshot s,
  ) async {
    await _db.transaction(() async {
      final e = s.entry;
      await _db.into(_db.journalEntries).insert(
            JournalEntriesCompanion.insert(
              id: e.id,
              bookId: e.bookId,
              dayKey: e.dayDate,
              title: _titleForDrift(e.title),
              notes: Value(e.notes),
              manualPosition: Value(e.manualPosition),
              timeOfDayMinutes: Value(e.timeOfDayMinutes),
              isCompleted: Value(e.isCompleted),
              completedAt: Value(e.completedAt),
              visualStatus: Value(e.visualStatus.value),
              colorOverride: Value(e.colorOverrideArgb),
              sourceType: Value(e.sourceType.value),
              originEntryId: Value(e.originEntryId),
              parentRecurringId: Value(e.parentRecurringId),
              carryFromDayKey: Value(e.carryFromDayKey),
              createdAt: e.createdAt,
              updatedAt: e.updatedAt,
            ),
          );

      final rr = s.recurrenceRule;
      if (rr != null) {
        await _db.into(_db.recurrenceRules).insert(
              RecurrenceRulesCompanion.insert(
                id: rr.id,
                templateEntryId: rr.templateEntryId,
                frequency: rr.frequency.value,
                interval: Value(rr.interval),
                byWeekdayMask: Value(rr.byWeekdayMask),
                monthDay: Value(rr.monthDay),
                endAfterCount: Value(rr.endAfterCount),
                endOnDate: Value(rr.endOnDate),
                extraJson: Value(rr.extraJson),
                createdAt: rr.createdAt,
                updatedAt: rr.updatedAt,
              ),
            );
      }

      for (final o in s.occurrenceCompletions) {
        await _db.into(_db.entryOccurrenceCompletions).insert(
              EntryOccurrenceCompletionsCompanion.insert(
                id: o.id,
                templateEntryId: o.templateEntryId,
                dayKey: o.dayKey,
                isCompleted: o.isCompleted,
                completedAt: Value(o.completedAt),
                createdAt: o.createdAt,
                updatedAt: o.updatedAt,
              ),
            );
      }

      for (final z in s.occurrenceSuppressions) {
        await _db.into(_db.entryOccurrenceSuppressions).insert(
              EntryOccurrenceSuppressionsCompanion.insert(
                id: z.id,
                templateEntryId: z.templateEntryId,
                dayKey: z.dayKey,
                createdAt: z.createdAt,
              ),
            );
      }

      for (final rule in s.reminderRules) {
        await _db.into(_db.reminderRules).insert(
              ReminderRulesCompanion.insert(
                id: rule.id,
                entryId: rule.entryId,
                kind: rule.kind.value,
                payloadJson: rule.payloadJson,
                isEnabled: Value(rule.isEnabled),
                sortOrder: Value(rule.sortOrder),
                createdAt: rule.createdAt,
                updatedAt: rule.updatedAt,
              ),
            );
      }

      final zn = s.snooze;
      if (zn != null) {
        await _db.into(_db.reminderSnoozes).insert(
              ReminderSnoozesCompanion.insert(
                entryId: zn.entryId,
                untilUtc: zn.untilUtc,
                presetKind: Value(zn.preset?.storageValue),
                createdAt: zn.createdAt,
              ),
            );
      }

      final rt = s.runtimeState;
      if (rt != null) {
        await upsertReminderEventRuntimeState(rt);
      }

      for (final c in s.checklistItems) {
        await _db.into(_db.checklistItems).insert(
              ChecklistItemsCompanion.insert(
                id: c.id,
                entryId: c.entryId,
                title: c.title,
                isDone: Value(c.isDone),
                sortOrder: Value(c.sortOrder),
                createdAt: c.createdAt,
                updatedAt: c.updatedAt,
              ),
            );
      }

      for (final a in s.attachments) {
        await _db.into(_db.attachments).insert(
              AttachmentsCompanion.insert(
                id: a.id,
                entryId: a.entryId,
                kind: a.kind.value,
                title: Value(a.title),
                localUri: Value(a.localUri),
                remoteUri: Value(a.remoteUri),
                mimeType: Value(a.mimeType),
                bytesSize: Value(a.bytesSize),
                sortOrder: Value(a.sortOrder),
                createdAt: a.createdAt,
                updatedAt: a.updatedAt,
              ),
            );
      }
    });
  }

  String _occurrenceSuppressionRowId(String templateId, String dayKey) =>
      'sup_${templateId}_$dayKey';

  @override
  Future<void> suppressRecurringOccurrenceOnDay(
    String templateEntryId,
    String dayKey,
  ) async {
    final now = DateTime.now();
    final id = _occurrenceSuppressionRowId(templateEntryId, dayKey);
    await _db.into(_db.entryOccurrenceSuppressions).insert(
          EntryOccurrenceSuppressionsCompanion.insert(
            id: id,
            templateEntryId: templateEntryId,
            dayKey: dayKey,
            createdAt: now,
          ),
          mode: InsertMode.insertOrReplace,
        );
  }

  @override
  Future<void> clearRecurringOccurrenceSuppression(
    String templateEntryId,
    String dayKey,
  ) async {
    await (_db.delete(_db.entryOccurrenceSuppressions)
          ..where(
            (t) =>
                t.templateEntryId.equals(templateEntryId) &
                t.dayKey.equals(dayKey),
          ))
        .go();
  }

  @override
  Future<JournalEntry?> getEntry(String id) async {
    final row = await (_db.select(_db.journalEntries)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    return row == null ? null : mapJournalEntry(row);
  }

  @override
  Future<List<ChecklistItem>> getChecklistItems(String entryId) async {
    final rows = await (_db.select(_db.checklistItems)
          ..where((t) => t.entryId.equals(entryId))
          ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
        .get();
    return rows.map(mapChecklistItem).toList();
  }

  @override
  Future<List<ReminderRule>> getReminderRules(String entryId) async {
    final rows = await (_db.select(_db.reminderRules)
          ..where((t) => t.entryId.equals(entryId))
          ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
        .get();
    return rows.map(mapReminderRule).toList();
  }

  @override
  Future<List<Attachment>> getAttachments(String entryId) async {
    final rows = await (_db.select(_db.attachments)
          ..where((t) => t.entryId.equals(entryId))
          ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
        .get();
    return rows.map(mapAttachment).toList();
  }

  @override
  Future<RecurrenceRule?> getRecurrenceRule(String templateEntryId) async {
    final row = await (_db.select(_db.recurrenceRules)
          ..where((t) => t.templateEntryId.equals(templateEntryId)))
        .getSingleOrNull();
    return row == null ? null : mapRecurrenceRule(row);
  }

  @override
  Future<void> clearRecurrenceForTemplate(String templateEntryId) async {
    await (_db.delete(_db.recurrenceRules)
          ..where((t) => t.templateEntryId.equals(templateEntryId)))
        .go();
    await (_db.delete(_db.entryOccurrenceCompletions)
          ..where((t) => t.templateEntryId.equals(templateEntryId)))
        .go();

    final row = await (_db.select(_db.journalEntries)
          ..where((t) => t.id.equals(templateEntryId)))
        .getSingleOrNull();
    if (row == null) return;
    if (row.sourceType == JournalEntrySourceType.recurringTemplate.value) {
      await (_db.update(_db.journalEntries)
            ..where((t) => t.id.equals(templateEntryId)))
          .write(
        JournalEntriesCompanion(
          sourceType: Value(JournalEntrySourceType.plain.value),
          updatedAt: Value(DateTime.now()),
        ),
      );
    }
  }

  @override
  Future<void> deleteChecklistItem(String checklistItemId) async {
    await (_db.delete(_db.checklistItems)
          ..where((t) => t.id.equals(checklistItemId)))
        .go();
  }

  @override
  Future<ReminderSnooze?> getActiveReminderSnooze(String entryId) async {
    final now = DateTime.now().toUtc();
    final row = await (_db.select(_db.reminderSnoozes)
          ..where((t) => t.entryId.equals(entryId) & t.untilUtc.isBiggerThanValue(now)))
        .getSingleOrNull();
    return row == null ? null : mapReminderSnooze(row);
  }

  @override
  Future<Map<String, ReminderSnooze>> getActiveReminderSnoozes(
    Set<String> entryIds,
  ) async {
    if (entryIds.isEmpty) return {};
    final idList = entryIds.toList();
    final now = DateTime.now().toUtc();
    final rows = await (_db.select(_db.reminderSnoozes)
          ..where((t) => t.entryId.isIn(idList) & t.untilUtc.isBiggerThanValue(now)))
        .get();
    return {for (final r in rows) r.entryId: mapReminderSnooze(r)};
  }

  @override
  Future<void> upsertReminderSnooze({
    required String entryId,
    required DateTime untilUtc,
    SnoozePreset? preset,
  }) async {
    await _db.into(_db.reminderSnoozes).insert(
          ReminderSnoozesCompanion.insert(
            entryId: entryId,
            untilUtc: untilUtc,
            presetKind: Value(preset?.storageValue),
            createdAt: DateTime.now().toUtc(),
          ),
          mode: InsertMode.insertOrReplace,
        );
  }

  @override
  Future<void> clearReminderSnooze(String entryId) async {
    await (_db.delete(_db.reminderSnoozes)..where((t) => t.entryId.equals(entryId)))
        .go();
  }

  @override
  Future<int> purgeExpiredReminderSnoozes() async {
    final now = DateTime.now().toUtc();
    return await (_db.delete(_db.reminderSnoozes)
          ..where((t) => t.untilUtc.isSmallerOrEqualValue(now)))
        .go();
  }

  @override
  Future<List<KnownWifiNetwork>> listRecentWifiNetworks({int limit = 20}) async {
    final rows = await (_db.select(_db.knownWifiNetworks)
          ..orderBy([(t) => OrderingTerm.desc(t.lastUsedAt)])
          ..limit(limit))
        .get();
    return rows
        .map(
          (r) => KnownWifiNetwork(
            ssid: r.ssid,
            lastUsedAt: r.lastUsedAt,
          ),
        )
        .toList();
  }

  @override
  Future<void> touchWifiNetwork(String ssid) async {
    final s = ssid.trim();
    if (s.isEmpty) return;
    await _db.into(_db.knownWifiNetworks).insert(
          KnownWifiNetworksCompanion.insert(
            ssid: s,
            lastUsedAt: DateTime.now().toUtc(),
          ),
          mode: InsertMode.insertOrReplace,
        );
  }

  Future<void> _syncPrimaryTimeFromReminders(String entryId) async {
    final entryRow = await (_db.select(_db.journalEntries)
          ..where((t) => t.id.equals(entryId)))
        .getSingleOrNull();
    if (entryRow == null) return;

    final entryDayKey = entryRow.dayKey;
    final rules = await (_db.select(_db.reminderRules)
          ..where((r) => r.entryId.equals(entryId) & r.isEnabled.equals(true))
          ..orderBy([(r) => OrderingTerm.asc(r.sortOrder)]))
        .get();

    int? minutes;
    for (final r in rules) {
      if (r.kind != ReminderRuleKind.dateTime.value) continue;
      final m = ReminderPayloadCodec.minutesForEntryDay(
        r.payloadJson,
        entryDayKey,
      );
      if (m != null) {
        minutes = m;
        break;
      }
    }

    await (_db.update(_db.journalEntries)..where((t) => t.id.equals(entryId)))
        .write(
      JournalEntriesCompanion(
        timeOfDayMinutes: Value(minutes),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  /// Deterministic ordering for a single day page (see architecture notes).
  static void sortDayEntries(List<JournalEntry> entries) {
    entries.sort((a, b) {
      final aTimed = a.timeOfDayMinutes != null;
      final bTimed = b.timeOfDayMinutes != null;
      if (aTimed != bTimed) {
        return aTimed ? -1 : 1;
      }
      if (aTimed && bTimed) {
        final c = a.timeOfDayMinutes!.compareTo(b.timeOfDayMinutes!);
        if (c != 0) return c;
      }
      final c2 = a.manualPosition.compareTo(b.manualPosition);
      if (c2 != 0) return c2;
      return a.createdAt.compareTo(b.createdAt);
    });
  }
}
