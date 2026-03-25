import 'package:notion_app/application/reminders/reminder_event_background_port.dart';
import 'package:notion_app/application/reminders/reminder_event_debug_log.dart';

/// iOS: no reliable killed-state Wi‑Fi; geofence requires Core Location background modes + native code.
class IosReminderEventBackgroundAdapter implements ReminderEventBackgroundPort {
  @override
  Future<void> onDeviceBootCompleted() async {
    reminderEventDebugLog(
      'iOS: onDeviceBootCompleted — local notifications usually persist; no Dart boot reschedule',
    );
  }

  @override
  Future<void> restoreAfterBoot() async {
    reminderEventDebugLog(
      'iOS: restoreAfterBoot — rely on UNUserNotificationCenter pending requests; '
      'event reminders need app open for monitoring',
    );
  }

  @override
  Future<void> onForegroundRecoveryCompleted({
    required String reason,
    Duration? pausedDuration,
  }) async {
    reminderEventDebugLog(
      'iOS recovery: reason=$reason paused=${pausedDuration?.inSeconds ?? 0}s',
    );
  }

  @override
  Future<void> syncNativeMonitoringFromActiveRules() async {
    reminderEventDebugLog(
      'iOS: syncNativeMonitoring — no-op (add CLRegion + background location when native lands)',
    );
  }

  @override
  Future<void> onOsGeofenceTransition({
    required String entryId,
    required bool entered,
  }) async {
    reminderEventDebugLog(
      'iOS region (future): entry=$entryId entered=$entered',
    );
  }

  @override
  Future<void> onOsWifiObservationTick() async {
    reminderEventDebugLog('iOS Wi‑Fi background: not supported at OS level');
  }
}
