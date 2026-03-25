/// Deterministic notification id for a material journal entry.
///
/// Product rule: at most one local notification per [entryId] (single reminder row).
/// The salt separates this namespace from any future notification features in the app.
abstract final class ReminderNotificationIds {
  static const int _salt = 0x4A524E54; // 'JRNT'

  static int forEntry(String entryId) => (_salt ^ entryId.hashCode) & 0x7FFFFFFF;

  /// One-shot tray ack — does not collide with [forEntry].
  static int snoozeAckForEntry(String entryId) =>
      (_salt ^ 0xACED ^ entryId.hashCode) & 0x7FFFFFFF;
}
