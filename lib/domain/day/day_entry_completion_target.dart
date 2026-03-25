/// What to update when toggling completion from the day list.
sealed class DayEntryCompletionTarget {
  const DayEntryCompletionTarget();
}

/// A persisted [JournalEntry] row (plain, template, or materialized carry).
final class MaterialJournalEntryTarget extends DayEntryCompletionTarget {
  const MaterialJournalEntryTarget(this.entryId);

  final String entryId;
}

/// A virtual recurring occurrence on [occurrenceDayKey] for [templateEntryId].
final class RecurringOccurrenceTarget extends DayEntryCompletionTarget {
  const RecurringOccurrenceTarget({
    required this.templateEntryId,
    required this.occurrenceDayKey,
  });

  final String templateEntryId;
  final String occurrenceDayKey;
}
