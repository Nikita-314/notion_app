/// Persisted runtime state for Wi‑Fi / geofence event reminders (foreground engine).
class ReminderEventRuntimeState {
  const ReminderEventRuntimeState({
    required this.entryId,
    this.wifiOnTarget,
    this.wifiPendingKind,
    this.wifiPendingDeadlineUtc,
    this.wifiLastFiredAtUtc,
    this.geoInside,
    this.geoPendingKind,
    this.geoPendingDeadlineUtc,
    this.geoLastFiredAtUtc,
    required this.updatedAtUtc,
  });

  final String entryId;
  final bool? wifiOnTarget;
  final String? wifiPendingKind;
  final DateTime? wifiPendingDeadlineUtc;
  final DateTime? wifiLastFiredAtUtc;
  final bool? geoInside;
  final String? geoPendingKind;
  final DateTime? geoPendingDeadlineUtc;
  final DateTime? geoLastFiredAtUtc;
  final DateTime updatedAtUtc;

  static const String wifiPendingConnect = 'connect';
  static const String wifiPendingDisconnect = 'disconnect';
  static const String geoPendingEnter = 'enter';
  static const String geoPendingExit = 'exit';

  factory ReminderEventRuntimeState.initial(String entryId, DateTime nowUtc) {
    return ReminderEventRuntimeState(
      entryId: entryId,
      updatedAtUtc: nowUtc,
    );
  }
}

