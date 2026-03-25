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
import 'package:notion_app/domain/reminder/reminder_payload.dart';
import 'package:notion_app/domain/reminder/reminder_engine_metadata.dart';
import 'package:notion_app/domain/reminder/reminder_event_runtime_state.dart';
import 'package:notion_app/domain/reminder/reminder_scheduling_candidate.dart';
import 'package:notion_app/domain/reminder/reminder_snooze.dart';
import 'package:notion_app/domain/reminder/snooze_preset.dart';
import 'package:notion_app/domain/wifi/known_wifi_network.dart';
import 'package:notion_app/domain/enums/journal_entry_visual_status.dart';
import 'package:notion_app/domain/enums/recurrence_frequency.dart';

/// Local-first journal data access. A future sync layer can sit behind the same
/// contract or delegate to this implementation for offline reads/writes.
abstract class JournalRepository {
  Future<JournalBook> createBook({
    required String title,
    required int colorArgb,
    bool isVisible = true,
  });

  Future<List<JournalBook>> getBooks();

  /// Reactive list for calendar / books UI.
  Stream<List<JournalBook>> watchBooks();

  /// Partial update; omitted fields stay unchanged.
  Future<void> updateBook({
    required String id,
    String? title,
    int? colorArgb,
    bool? isVisible,
  });

  /// Distinct [bookId] per [dayKey] for visible books only (for month dots).
  /// Keys are `YYYY-MM-DD`; values are sorted book ids.
  Stream<Map<String, List<String>>> watchMonthDayBookIds(int year, int month);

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
  });

  Future<void> updateEntry(JournalEntry entry);

  /// Updates only notes (day inline edit / quick capture).
  Future<void> updateEntryNotes(String entryId, String? notes);

  /// When [visibleBookIds] is null, entries from all **visible** books are included.
  /// When non-empty, only those books (useful for focused filters / hidden books).
  Stream<List<JournalEntry>> watchEntriesForDay(
    String dayKey, {
    Set<String>? visibleBookIds,
  });

  /// Plain + recurring (template & virtual) + materialized carry rows for [DayScreen].
  Stream<List<DayEntryItem>> watchDayEntryItems(
    String dayKey, {
    Set<String>? visibleBookIds,
  });

  /// Unified completion toggle (material rows + virtual recurring occurrences).
  Future<void> toggleDayEntryCompletion(
    DayEntryCompletionTarget target,
    bool isCompleted,
  );

  /// Hides one virtual recurring occurrence on [dayKey] (template row unchanged).
  Future<void> suppressRecurringOccurrenceOnDay(
    String templateEntryId,
    String dayKey,
  );

  /// Restores a virtual occurrence previously hidden via [suppressRecurringOccurrenceOnDay].
  Future<void> clearRecurringOccurrenceSuppression(
    String templateEntryId,
    String dayKey,
  );

  Future<JournalEntry?> getEntry(String id);

  Future<List<ChecklistItem>> getChecklistItems(String entryId);

  Future<List<ReminderRule>> getReminderRules(String entryId);

  /// Product rule: at most one enabled reminder per entry. Returns first match.
  Future<ReminderRule?> getPrimaryReminderRule(String entryId);

  /// Material entry + enabled reminder + book, for local notification scheduling.
  /// Returns null if the entry is missing, completed, or has no schedulable reminder payload.
  Future<ReminderSchedulingCandidate?> getReminderSchedulingCandidate(String entryId);

  /// All material entries with enabled reminders (incomplete entries only).
  Future<List<ReminderSchedulingCandidate>> listReminderSchedulingCandidates();

  Future<ReminderEventRuntimeState?> getReminderEventRuntimeState(String entryId);

  Future<void> upsertReminderEventRuntimeState(ReminderEventRuntimeState state);

  Future<void> deleteReminderEventRuntimeState(String entryId);

  /// Removes runtime rows for entries that are no longer schedulable event targets.
  /// When [activeEntryIds] is empty, clears the whole table (no active reminders).
  Future<void> deleteOrphanReminderEventRuntimeStates(Set<String> activeEntryIds);

  Future<ReminderEngineMetadata> getReminderEngineMetadata();

  Future<void> upsertReminderEngineMetadata(ReminderEngineMetadata value);

  Future<ReminderSnooze?> getActiveReminderSnooze(String entryId);

  Future<Map<String, ReminderSnooze>> getActiveReminderSnoozes(Set<String> entryIds);

  Future<void> upsertReminderSnooze({
    required String entryId,
    required DateTime untilUtc,
    SnoozePreset? preset,
  });

  Future<void> clearReminderSnooze(String entryId);

  /// Deletes rows whose [ReminderSnooze.untilUtc] is in the past.
  Future<int> purgeExpiredReminderSnoozes();

  Future<List<KnownWifiNetwork>> listRecentWifiNetworks({int limit = 20});

  Future<void> touchWifiNetwork(String ssid);

  Future<List<Attachment>> getAttachments(String entryId);

  Future<RecurrenceRule?> getRecurrenceRule(String templateEntryId);

  /// Replaces **all** reminder rules for the entry with a single row (or none).
  Future<void> setEntryReminder({
    required String entryId,
    required ReminderPayload payload,
    bool enabled = true,
  });

  Future<void> clearEntryReminder(String entryId);

  Future<void> clearRecurrenceForTemplate(String templateEntryId);

  Future<void> deleteChecklistItem(String checklistItemId);

  Future<void> toggleEntryCompleted(String id, bool isCompleted);

  Future<void> createChecklistItem({
    required String entryId,
    required String title,
  });

  Future<void> toggleChecklistItem(String checklistItemId, bool isDone);

  /// One recurrence definition per template entry (replaces existing row).
  Future<void> attachRecurrenceRule({
    required String templateEntryId,
    required RecurrenceFrequency frequency,
    required int interval,
    int? byWeekdayMask,
    int? monthDay,
    int? endAfterCount,
    DateTime? endOnDate,
    String? extraJson,
  });

  Future<void> addAttachmentMetadata(Attachment attachment);

  Future<void> deleteEntry(String id);

  /// Full material row + dependent rows for undo after [deleteEntry].
  Future<MaterialEntryDeletionSnapshot?> captureMaterialEntryDeletionSnapshot(
    String entryId,
  );

  /// Restores exactly what [captureMaterialEntryDeletionSnapshot] captured.
  Future<void> restoreMaterialEntryFromSnapshot(
    MaterialEntryDeletionSnapshot snapshot,
  );
}
