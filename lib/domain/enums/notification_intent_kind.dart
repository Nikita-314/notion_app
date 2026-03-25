/// User / system intent carried in local notification payload (v1).
/// Snooze and complete are wired for future action buttons; tap uses [openEntry].
enum NotificationIntentKind {
  openEntry,
  openDay,

  /// Future: mark task complete from notification action.
  complete,

  /// Future: notification action — remind after fixed delay.
  snooze5Minutes,
  snooze15Minutes,
  snooze1Hour,
  snoozeMorning,
  snoozeAfternoon,
  snoozeEvening,
}
