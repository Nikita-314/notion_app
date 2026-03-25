import 'package:notion_app/domain/enums/recurrence_frequency.dart';

/// Attached to the template entry that owns the recurrence definition.
class RecurrenceRule {
  const RecurrenceRule({
    required this.id,
    required this.templateEntryId,
    required this.frequency,
    required this.interval,
    required this.byWeekdayMask,
    required this.monthDay,
    required this.endAfterCount,
    required this.endOnDate,
    required this.extraJson,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;

  /// Entry id of the recurring template row.
  final String templateEntryId;
  final RecurrenceFrequency frequency;
  final int interval;

  /// Bitmask: bit `i` = weekday `i` (Mon=1 … Sun=64) — document in UI layer.
  final int? byWeekdayMask;
  final int? monthDay;
  final int? endAfterCount;
  final DateTime? endOnDate;

  /// Escape hatch for RRULE-like extensions without schema churn.
  final String? extraJson;
  final DateTime createdAt;
  final DateTime updatedAt;
}
