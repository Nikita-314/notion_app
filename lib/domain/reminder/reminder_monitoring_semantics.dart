/// Product semantics for **event** reminders when the app cannot observe conditions 24/7.
///
/// ### Date/time (scheduled local notifications)
/// Handled by the OS scheduler. After reboot, Android runs [runAndroidBootReschedule] to
/// reschedule; iOS typically retains pending `UNNotificationRequest`s.
///
/// ### Wi‑Fi / geofence (foreground engine today)
/// - We **do not** claim capture of transitions that occurred while the process was not monitoring.
/// - [ReminderEngineMetadata.monitoringGapDetected] is a **hint** that the user was away long
///   enough that transitions may have been missed (heuristic, not proof).
/// - Dismissed notifications still do not complete tasks; the next **observed** transition can fire.
abstract final class ReminderMonitoringSemantics {
  /// Pause duration after which we flag a possible monitoring gap (foreground-only engine).
  static const Duration monitoringGapHeuristicThreshold = Duration(hours: 1);

  static const String monitoringGapNoteRu =
      'Приложение не мониторило сеть и геолокацию в фоне — часть событий могла произойти без уведомления.';
}
