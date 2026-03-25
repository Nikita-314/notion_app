import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:notion_app/data/local/attachments_table.dart';
import 'package:notion_app/data/local/checklist_items_table.dart';
import 'package:notion_app/data/local/entry_occurrence_completions_table.dart';
import 'package:notion_app/data/local/entry_occurrence_suppressions_table.dart';
import 'package:notion_app/data/local/journal_books_table.dart';
import 'package:notion_app/data/local/journal_constants.dart';
import 'package:notion_app/data/local/journal_entries_table.dart';
import 'package:notion_app/data/local/recurrence_rules_table.dart';
import 'package:notion_app/data/local/known_wifi_networks_table.dart';
import 'package:notion_app/data/local/reminder_rules_table.dart';
import 'package:notion_app/data/local/reminder_engine_metadata_table.dart';
import 'package:notion_app/data/local/reminder_event_runtime_states_table.dart';
import 'package:notion_app/data/local/app_preferences_table.dart';
import 'package:notion_app/data/local/reminder_snoozes_table.dart';
import 'package:notion_app/data/local/saved_wifi_places_table.dart';
import 'package:notion_app/domain/wifi/saved_wifi_place.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    JournalBooks,
    JournalEntries,
    ReminderRules,
    ReminderSnoozes,
    ReminderEventRuntimeStates,
    ReminderEngineMetadataTable,
    KnownWifiNetworks,
    RecurrenceRules,
    EntryOccurrenceCompletions,
    EntryOccurrenceSuppressions,
    Attachments,
    ChecklistItems,
    AppPreferencesTable,
    SavedWifiPlaces,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 11;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (Migrator m) async {
          await m.createAll();
          await _seedDefaultBook();
          await _seedAppPreferences();
        },
        onUpgrade: (Migrator m, int from, int to) async {
          if (from < 2) {
            await _migrateFromV1ToV2(m);
          }
          if (from < 3) {
            await _migrateFromV2ToV3(m);
          }
          if (from < 4) {
            await _migrateFromV3ToV4(m);
          }
          if (from < 5) {
            await _migrateFromV4ToV5(m);
          }
          if (from < 6) {
            await _migrateFromV5ToV6(m);
          }
          if (from < 7) {
            await _migrateFromV6ToV7(m);
          }
          if (from < 8) {
            await _migrateFromV7ToV8(m);
          }
          if (from < 9) {
            await _migrateFromV8ToV9(m);
          }
          if (from < 10) {
            await _migrateFromV9ToV10(m);
          }
          if (from < 11) {
            await _migrateFromV10ToV11(m);
          }
        },
      );

  Future<void> _seedAppPreferences() async {
    await into(appPreferencesTable).insert(
      AppPreferencesTableCompanion.insert(
        id: kAppPreferencesSingletonId,
        welcomeExperienceCompleted: const Value(false),
      ),
      mode: InsertMode.insertOrIgnore,
    );
  }

  Future<void> _seedDefaultBook() async {
    final now = DateTime.now();
    await into(journalBooks).insert(
      JournalBooksCompanion.insert(
        id: kDefaultJournalBookId,
        title: kDefaultJournalBookTitle,
        colorArgb: 0xFF3D4A5C,
        isVisible: const Value(true),
        createdAt: now,
        updatedAt: now,
      ),
      mode: InsertMode.insertOrIgnore,
    );
  }

  Future<void> _migrateFromV1ToV2(Migrator m) async {
    await m.createTable(journalBooks);
    await _seedDefaultBook();
    await m.createTable(reminderRules);
    await m.createTable(recurrenceRules);
    await m.createTable(attachments);
    await m.createTable(checklistItems);

    await customStatement(r'''
CREATE TABLE journal_entries_new (
  id TEXT NOT NULL PRIMARY KEY,
  book_id TEXT NOT NULL REFERENCES journal_books (id),
  day_key TEXT NOT NULL,
  title TEXT NOT NULL,
  notes TEXT,
  manual_position INTEGER NOT NULL DEFAULT 0,
  time_of_day_minutes INTEGER,
  is_completed INTEGER NOT NULL DEFAULT 0,
  completed_at INTEGER,
  visual_status INTEGER NOT NULL DEFAULT 0,
  color_override INTEGER,
  source_type INTEGER NOT NULL DEFAULT 0,
  origin_entry_id TEXT,
  parent_recurring_id TEXT,
  carry_from_day_key TEXT,
  created_at INTEGER NOT NULL,
  updated_at INTEGER NOT NULL
);
''');

    await customStatement(
      r'''
INSERT INTO journal_entries_new (
  id, book_id, day_key, title, notes, manual_position, time_of_day_minutes,
  is_completed, completed_at, visual_status, color_override, source_type,
  origin_entry_id, parent_recurring_id, carry_from_day_key, created_at, updated_at
)
SELECT
  id, ?, day_key, title, NULL, sort_order, NULL,
  is_completed, NULL, 0, NULL, 0,
  NULL, NULL, NULL,
  created_at, updated_at
FROM journal_entries;
''',
      [kDefaultJournalBookId],
    );

    await customStatement('DROP TABLE journal_entries;');
    await customStatement(
      'ALTER TABLE journal_entries_new RENAME TO journal_entries;',
    );
  }

  /// Recurrence per-day completion + backfill template source types.
  Future<void> _migrateFromV2ToV3(Migrator m) async {
    await m.createTable(entryOccurrenceCompletions);
    await customStatement('''
UPDATE journal_entries
SET source_type = 3
WHERE id IN (SELECT template_entry_id FROM recurrence_rules)
''');
  }

  Future<void> _migrateFromV3ToV4(Migrator m) async {
    await m.createTable(reminderSnoozes);
    await m.createTable(knownWifiNetworks);
  }

  Future<void> _migrateFromV4ToV5(Migrator m) async {
    await m.createTable(reminderEventRuntimeStates);
  }

  Future<void> _migrateFromV5ToV6(Migrator m) async {
    await m.createTable(reminderEngineMetadataTable);
    await into(reminderEngineMetadataTable).insert(
      ReminderEngineMetadataTableCompanion.insert(
        id: 'singleton',
      ),
      mode: InsertMode.insertOrIgnore,
    );
  }

  Future<void> _migrateFromV6ToV7(Migrator m) async {
    await m.createTable(appPreferencesTable);
    await into(appPreferencesTable).insert(
      AppPreferencesTableCompanion.insert(
        id: kAppPreferencesSingletonId,
      ),
      mode: InsertMode.insertOrIgnore,
    );
  }

  /// v8: backfill welcome flag for existing installs.
  ///
  /// The column is already present on databases that went through v7, because
  /// [_migrateFromV6ToV7] runs [Migrator.createTable] with the current
  /// [AppPreferencesTable] definition (which includes this column). A plain
  /// [Migrator.addColumn] here therefore fails with "duplicate column name".
  Future<void> _migrateFromV7ToV8(Migrator m) async {
    await customStatement(
      'UPDATE app_preferences_table SET welcome_experience_completed = 1 WHERE id = ?',
      [kAppPreferencesSingletonId],
    );
  }

  /// v9: per-day suppression of virtual recurring occurrences (swipe delete on day list).
  Future<void> _migrateFromV8ToV9(Migrator m) async {
    await m.createTable(entryOccurrenceSuppressions);
  }

  /// v10: entry editor unified vs split fields preference.
  Future<void> _migrateFromV9ToV10(Migrator m) async {
    await m.addColumn(
      appPreferencesTable,
      appPreferencesTable.entryEditorSplitFields,
    );
  }

  /// v11: saved Wi‑Fi places in Drift; migrate legacy JSON file if present.
  Future<void> _migrateFromV10ToV11(Migrator m) async {
    await m.createTable(savedWifiPlaces);
    await _importSavedWifiPlacesFromLegacyJsonFile();
  }

  static const _legacySavedWifiPlacesFileName = 'saved_wifi_places.json';

  Future<void> _importSavedWifiPlacesFromLegacyJsonFile() async {
    try {
      final dir = await getApplicationDocumentsDirectory();
      final file = File(p.join(dir.path, _legacySavedWifiPlacesFileName));
      if (!await file.exists()) return;
      final text = await file.readAsString();
      if (text.trim().isEmpty) {
        await file.delete();
        return;
      }
      final decoded = jsonDecode(text);
      if (decoded is! List<dynamic>) {
        await file.delete();
        return;
      }
      final base = DateTime.now();
      for (var i = 0; i < decoded.length; i++) {
        final raw = decoded[i];
        if (raw is! Map<String, dynamic>) continue;
        final place = _tryParseSavedWifiPlaceFromJson(raw);
        if (place == null || place.ssid.isEmpty) continue;
        await into(savedWifiPlaces).insert(
          SavedWifiPlacesCompanion.insert(
            id: place.id,
            label: place.label,
            ssid: place.ssid,
            createdAt: base.add(Duration(milliseconds: i)),
          ),
          mode: InsertMode.insertOrReplace,
        );
      }
      await file.delete();
    } catch (_) {
      // Best-effort migration; empty table is acceptable on corruption.
    }
  }
}

SavedWifiPlace? _tryParseSavedWifiPlaceFromJson(Map<String, dynamic> raw) {
  try {
    return SavedWifiPlace.fromJson(raw);
  } catch (_) {
    return null;
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'journal.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
