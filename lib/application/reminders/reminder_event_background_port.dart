/// Platform bridges for **future** native background work (Android services, OS geofencing, etc.).
///
/// The foreground [ReminderEventEngine] remains the source of truth for in-app monitoring.
/// Implementations must be **honest** about what the OS allows (see Android vs iOS adapters).
abstract class ReminderEventBackgroundPort {
  /// Fired when the OS reports boot (Android); iOS may no-op — scheduled requests often survive reboot.
  Future<void> onDeviceBootCompleted();

  /// After Dart-side boot reschedule (Android) or app launch reconciliation.
  Future<void> restoreAfterBoot();

  /// Foreground recovery / resync finished — hooks for logging or future native sync.
  Future<void> onForegroundRecoveryCompleted({
    required String reason,
    Duration? pausedDuration,
  });

  /// Reserved for WorkManager / FGS tick bridges (not implemented).
  Future<void> syncNativeMonitoringFromActiveRules();

  /// OS delivered a geofence transition while app was not in foreground (future).
  Future<void> onOsGeofenceTransition({
    required String entryId,
    required bool entered,
  });

  /// OS reported Wi‑Fi / connectivity in background (future).
  Future<void> onOsWifiObservationTick();
}

/// Safe default for tests / web / unknown platforms.
class NoOpReminderEventBackgroundPort implements ReminderEventBackgroundPort {
  const NoOpReminderEventBackgroundPort();

  @override
  Future<void> onDeviceBootCompleted() async {}

  @override
  Future<void> restoreAfterBoot() async {}

  @override
  Future<void> onForegroundRecoveryCompleted({
    required String reason,
    Duration? pausedDuration,
  }) async {}

  @override
  Future<void> syncNativeMonitoringFromActiveRules() async {}

  @override
  Future<void> onOsGeofenceTransition({
    required String entryId,
    required bool entered,
  }) async {}

  @override
  Future<void> onOsWifiObservationTick() async {}
}
