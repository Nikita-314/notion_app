/// How this row was created — drives badges, grouping, and future sync merge rules.
enum JournalEntrySourceType {
  plain(0),
  carriedOver(1),
  recurringInstance(2),
  recurringTemplate(3),
  migrated(4),
  duplicated(5);

  const JournalEntrySourceType(this.value);
  final int value;

  static JournalEntrySourceType fromValue(int v) {
    return JournalEntrySourceType.values.firstWhere(
      (e) => e.value == v,
      orElse: () => JournalEntrySourceType.plain,
    );
  }
}
