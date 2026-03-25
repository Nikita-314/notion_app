/// How completed tasks appear on the day list.
enum DayCompletedListMode {
  /// Same ordering rules as today (time / manual position).
  mixed(0),

  /// Incomplete first, then completed within each section.
  completedAtBottom(1),

  /// Completed rows are not shown.
  hideCompleted(2);

  const DayCompletedListMode(this.storageValue);
  final int storageValue;

  static DayCompletedListMode fromStorage(int v) {
    return DayCompletedListMode.values.firstWhere(
      (e) => e.storageValue == v,
      orElse: () => DayCompletedListMode.mixed,
    );
  }
}
