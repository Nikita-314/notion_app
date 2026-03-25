import 'package:notion_app/application/reminders/reminder_event_background_port.dart';
import 'package:notion_app/application/reminders/reminder_event_debug_log.dart';

/// Android: boot receiver + future FGS / GeofencingClient hooks. Logs only today.
class AndroidReminderEventBackgroundAdapter implements ReminderEventBackgroundPort {
  @override
  Future<void> onDeviceBootCompleted() async {
    reminderEventDebugLog(
      'Android background: onDeviceBootCompleted (native hooks TBD)',
    );
  }

  @override
  Future<void> restoreAfterBoot() async {
    reminderEventDebugLog(
      'Android: restoreAfterBoot — date/time rescheduled from Dart; '
      'Wi‑Fi/geofence still foreground-first until native adapters land',
    );
  }

  @override
  Future<void> onForegroundRecoveryCompleted({
    required String reason,
    Duration? pausedDuration,
  }) async {
    reminderEventDebugLog(
      'Android recovery: reason=$reason paused=${pausedDuration?.inSeconds ?? 0}s',
    );
  }

  @override
  Future<void> syncNativeMonitoringFromActiveRules() async {
    reminderEventDebugLog(
      'Android: syncNativeMonitoringFromActiveRules — no-op (future WorkManager/FGS)',
    );
  }

  @override
  Future<void> onOsGeofenceTransition({
    required String entryId,
    required bool entered,
  }) async {
    reminderEventDebugLog(
      'Android OS geofence (future): entry=$entryId entered=$entered',
    );
  }

  @override
  Future<void> onOsWifiObservationTick() async {
    reminderEventDebugLog('Android Wi‑Fi tick (future): no-op');
  }
}
