import 'package:notion_app/domain/entities/attachment.dart';
import 'package:notion_app/domain/entities/checklist_item.dart';
import 'package:notion_app/domain/entities/journal_entry.dart';
import 'package:notion_app/domain/entities/recurrence_rule.dart';
import 'package:notion_app/domain/enums/journal_entry_visual_status.dart';
import 'package:notion_app/domain/reminder/reminder_payload.dart';
import 'package:notion_app/domain/reminder/reminder_snooze.dart';
import 'package:notion_app/features/entry/application/entry_recurrence_preset.dart';

class EntryEditorState {
  const EntryEditorState({
    required this.draft,
    required this.checklist,
    required this.attachments,
    required this.recurrence,
    required this.reminderEnabled,
    required this.reminderPayload,
    required this.recurrencePreset,
    this.activeSnooze,
    this.hasPersistedGeofenceReminder = false,
  });

  final JournalEntry draft;
  final List<ChecklistItem> checklist;
  final List<Attachment> attachments;
  final RecurrenceRule? recurrence;

  /// One reminder per entry — see [JournalRepository.setEntryReminder].
  final bool reminderEnabled;
  final ReminderPayload? reminderPayload;

  final EntryRecurrencePreset recurrencePreset;

  /// Active snooze override (if any).
  final ReminderSnooze? activeSnooze;

  /// True when the loaded primary reminder is a geofence from storage (not a fresh template).
  final bool hasPersistedGeofenceReminder;

  EntryEditorState copyWith({
    JournalEntry? draft,
    List<ChecklistItem>? checklist,
    List<Attachment>? attachments,
    RecurrenceRule? recurrence,
    bool? reminderEnabled,
    ReminderPayload? reminderPayload,
    bool clearReminderPayload = false,
    EntryRecurrencePreset? recurrencePreset,
    ReminderSnooze? activeSnooze,
    bool clearActiveSnooze = false,
    bool? hasPersistedGeofenceReminder,
  }) {
    return EntryEditorState(
      draft: draft ?? this.draft,
      checklist: checklist ?? this.checklist,
      attachments: attachments ?? this.attachments,
      recurrence: recurrence ?? this.recurrence,
      reminderEnabled: reminderEnabled ?? this.reminderEnabled,
      reminderPayload: clearReminderPayload
          ? null
          : (reminderPayload ?? this.reminderPayload),
      recurrencePreset: recurrencePreset ?? this.recurrencePreset,
      activeSnooze: clearActiveSnooze ? null : (activeSnooze ?? this.activeSnooze),
      hasPersistedGeofenceReminder:
          hasPersistedGeofenceReminder ?? this.hasPersistedGeofenceReminder,
    );
  }
}

extension JournalEntryEditorCopy on JournalEntry {
  JournalEntry copyWithDraft({
    String? bookId,
    String? title,
    String? notes,
    int? manualPosition,
    int? timeOfDayMinutes,
    bool? isCompleted,
    DateTime? completedAt,
    bool clearCompletedAt = false,
    JournalEntryVisualStatus? visualStatus,
    int? colorOverrideArgb,
    bool clearColorOverride = false,
  }) {
    return JournalEntry(
      id: id,
      bookId: bookId ?? this.bookId,
      dayDate: dayDate,
      title: title ?? this.title,
      notes: notes ?? this.notes,
      manualPosition: manualPosition ?? this.manualPosition,
      timeOfDayMinutes: timeOfDayMinutes ?? this.timeOfDayMinutes,
      isCompleted: isCompleted ?? this.isCompleted,
      completedAt: clearCompletedAt
          ? null
          : (completedAt ?? this.completedAt),
      visualStatus: visualStatus ?? this.visualStatus,
      colorOverrideArgb:
          clearColorOverride ? null : (colorOverrideArgb ?? this.colorOverrideArgb),
      sourceType: sourceType,
      originEntryId: originEntryId,
      parentRecurringId: parentRecurringId,
      carryFromDayKey: carryFromDayKey,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
