/// Semantic status for UI / future theme mapping (user-defined colors per status).
enum JournalEntryVisualStatus {
  normal(0),
  completed(1),
  deferred(2),
  important(3),
  hard(4);

  const JournalEntryVisualStatus(this.value);
  final int value;

  static JournalEntryVisualStatus fromValue(int v) {
    return JournalEntryVisualStatus.values.firstWhere(
      (e) => e.value == v,
      orElse: () => JournalEntryVisualStatus.normal,
    );
  }
}
