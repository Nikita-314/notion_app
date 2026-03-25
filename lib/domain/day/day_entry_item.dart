import 'package:notion_app/domain/day/day_entry_completion_target.dart';
import 'package:notion_app/domain/entities/journal_entry.dart';
import 'package:notion_app/domain/enums/reminder_rule_kind.dart';
import 'package:notion_app/domain/reminder/reminder_snooze.dart';

/// Presentation row for [DayScreen] — may map to a DB row or a virtual recurrence.
class DayEntryItem {
  const DayEntryItem({
    required this.displayEntry,
    required this.kind,
    required this.completionTarget,
    required this.editorEntryId,
    this.reminderHint,
    this.activeSnooze,
  });

  final JournalEntry displayEntry;
  final DayEntryKind kind;

  /// Where to route the editor (always a real persisted entry id).
  final String editorEntryId;

  final DayEntryCompletionTarget completionTarget;

  /// Optional one-line reminder for tiles (same id for recurring virtual = template).
  final ReminderLineHint? reminderHint;

  /// Active snooze override (merged in [dayEntryItemsProvider], not from SQL join).
  final ReminderSnooze? activeSnooze;

  bool get isCarriedSection => kind == DayEntryKind.carriedOver;

  DayEntryItem copyWith({
    JournalEntry? displayEntry,
    DayEntryKind? kind,
    DayEntryCompletionTarget? completionTarget,
    String? editorEntryId,
    ReminderLineHint? reminderHint,
    ReminderSnooze? activeSnooze,
    bool clearReminderHint = false,
    bool clearActiveSnooze = false,
  }) {
    return DayEntryItem(
      displayEntry: displayEntry ?? this.displayEntry,
      kind: kind ?? this.kind,
      completionTarget: completionTarget ?? this.completionTarget,
      editorEntryId: editorEntryId ?? this.editorEntryId,
      reminderHint: clearReminderHint ? null : (reminderHint ?? this.reminderHint),
      activeSnooze: clearActiveSnooze ? null : (activeSnooze ?? this.activeSnooze),
    );
  }
}

/// Compact reminder line for [DayEntryTile] (domain-only text + kind).
class ReminderLineHint {
  const ReminderLineHint({
    required this.kind,
    required this.compactSummary,
    this.secondaryLine,
  });

  final ReminderRuleKind kind;
  final String compactSummary;
  /// Optional second line (e.g. enter/exit, grace) when expanded on DayScreen.
  final String? secondaryLine;
}

enum DayEntryKind {
  plain,
  carriedOver,
  recurringTemplate,
  recurringOccurrence,
}
