/// Visual treatment for completed tasks on DayScreen tiles.
enum CompletedRowStyle {
  strikethroughMuted(0),
  statusTint(1);

  const CompletedRowStyle(this.storageValue);
  final int storageValue;

  static CompletedRowStyle fromStorage(int v) {
    return CompletedRowStyle.values.firstWhere(
      (e) => e.storageValue == v,
      orElse: () => CompletedRowStyle.strikethroughMuted,
    );
  }
}
