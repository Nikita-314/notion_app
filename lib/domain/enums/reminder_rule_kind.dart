/// Stored in DB; payload is JSON for forward-compatible evolution (sync-friendly).
enum ReminderRuleKind {
  dateTime(0),
  geofence(1),
  wifi(2);

  const ReminderRuleKind(this.value);
  final int value;

  static ReminderRuleKind fromValue(int v) {
    return ReminderRuleKind.values.firstWhere(
      (e) => e.value == v,
      orElse: () => ReminderRuleKind.dateTime,
    );
  }
}
