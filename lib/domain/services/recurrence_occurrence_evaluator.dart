import 'package:notion_app/core/utils/day_key.dart';
import 'package:notion_app/domain/entities/journal_entry.dart';
import 'package:notion_app/domain/entities/recurrence_rule.dart';
import 'package:notion_app/domain/enums/recurrence_frequency.dart';

/// Pure rules for whether a template occurs on a calendar day.
class RecurrenceOccurrenceEvaluator {
  const RecurrenceOccurrenceEvaluator._();

  static bool occursOn({
    required JournalEntry template,
    required RecurrenceRule rule,
    required String candidateDayKey,
  }) {
    final anchor = dateFromDayKey(template.dayDate);
    final candidate = dateFromDayKey(candidateDayKey);
    if (candidate.isBefore(anchor)) return false;

    if (rule.endOnDate != null) {
      final end = DateTime(
        rule.endOnDate!.year,
        rule.endOnDate!.month,
        rule.endOnDate!.day,
      );
      if (candidate.isAfter(end)) return false;
    }

    switch (rule.frequency) {
      case RecurrenceFrequency.daily:
      case RecurrenceFrequency.everyNDays:
        final delta = _calendarDaysBetween(anchor, candidate);
        return delta >= 0 && delta % rule.interval == 0;

      case RecurrenceFrequency.weeklyByWeekdays:
      case RecurrenceFrequency.everyNWeeks:
        final mask = rule.byWeekdayMask ?? 0;
        if (mask == 0) return false;
        final bit = 1 << (candidate.weekday - 1);
        if ((mask & bit) == 0) return false;
        final delta = _calendarDaysBetween(anchor, candidate);
        return delta >= 0 && delta % (7 * rule.interval) == 0;

      case RecurrenceFrequency.monthly:
        final anchorDay = dateFromDayKey(template.dayDate);
        final md = rule.monthDay ?? anchorDay.day;
        if (candidate.day != md) return false;
        final months = (candidate.year - anchor.year) * 12 +
            (candidate.month - anchor.month);
        return months >= 0 && months % rule.interval == 0;

      case RecurrenceFrequency.custom:
        return false;
    }
  }

  static int _calendarDaysBetween(DateTime a, DateTime b) {
    final da = DateTime(a.year, a.month, a.day);
    final db = DateTime(b.year, b.month, b.day);
    return db.difference(da).inDays;
  }
}
