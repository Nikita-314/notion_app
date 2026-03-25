import 'package:flutter/foundation.dart';
import 'package:notion_app/domain/entities/attachment.dart';
import 'package:notion_app/domain/entities/checklist_item.dart';
import 'package:notion_app/domain/entities/journal_entry.dart';
import 'package:notion_app/domain/entities/recurrence_rule.dart';
import 'package:notion_app/domain/entities/reminder_rule.dart';
import 'package:notion_app/domain/reminder/reminder_event_runtime_state.dart';
import 'package:notion_app/domain/reminder/reminder_snooze.dart';

/// Immutable capture of a material journal row and all FK-owned data so the row
/// can be deleted and later restored (e.g. DayScreen delete + snackbar Undo).
@immutable
class MaterialEntryDeletionSnapshot {
  const MaterialEntryDeletionSnapshot({
    required this.entry,
    required this.reminderRules,
    this.snooze,
    this.runtimeState,
    required this.checklistItems,
    required this.attachments,
    this.recurrenceRule,
    required this.occurrenceCompletions,
    required this.occurrenceSuppressions,
  });

  final JournalEntry entry;
  final List<ReminderRule> reminderRules;
  final ReminderSnooze? snooze;
  final ReminderEventRuntimeState? runtimeState;
  final List<ChecklistItem> checklistItems;
  final List<Attachment> attachments;
  final RecurrenceRule? recurrenceRule;
  final List<OccurrenceCompletionSnapshot> occurrenceCompletions;
  final List<OccurrenceSuppressionSnapshot> occurrenceSuppressions;
}

@immutable
class OccurrenceCompletionSnapshot {
  const OccurrenceCompletionSnapshot({
    required this.id,
    required this.templateEntryId,
    required this.dayKey,
    required this.isCompleted,
    this.completedAt,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String templateEntryId;
  final String dayKey;
  final bool isCompleted;
  final DateTime? completedAt;
  final DateTime createdAt;
  final DateTime updatedAt;
}

@immutable
class OccurrenceSuppressionSnapshot {
  const OccurrenceSuppressionSnapshot({
    required this.id,
    required this.templateEntryId,
    required this.dayKey,
    required this.createdAt,
  });

  final String id;
  final String templateEntryId;
  final String dayKey;
  final DateTime createdAt;
}
