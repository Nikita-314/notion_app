import 'package:notion_app/domain/entities/recurrence_rule.dart';
import 'package:notion_app/domain/enums/recurrence_frequency.dart';

/// UI-level recurrence choice mapped to [RecurrenceRule] on save.
enum EntryRecurrencePreset {
  none,
  daily,
  weekly,
  monthly,
  custom,
}

EntryRecurrencePreset recurrencePresetFromRule(RecurrenceRule? rule) {
  if (rule == null) return EntryRecurrencePreset.none;
  switch (rule.frequency) {
    case RecurrenceFrequency.daily:
      return EntryRecurrencePreset.daily;
    case RecurrenceFrequency.weeklyByWeekdays:
      return EntryRecurrencePreset.weekly;
    case RecurrenceFrequency.monthly:
      return EntryRecurrencePreset.monthly;
    case RecurrenceFrequency.everyNDays:
    case RecurrenceFrequency.everyNWeeks:
    case RecurrenceFrequency.custom:
      return EntryRecurrencePreset.custom;
  }
}
