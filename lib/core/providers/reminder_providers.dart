import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notion_app/application/reminders/event_reminder_capability_snapshot.dart';
import 'package:notion_app/application/reminders/local_notification_gateway.dart';
import 'package:notion_app/application/reminders/native_geofence/native_geofence_monitor_port.dart';
import 'package:notion_app/application/reminders/platform/android_reminder_event_background_adapter.dart';
import 'package:notion_app/application/reminders/platform/ios_reminder_event_background_adapter.dart';
import 'package:notion_app/application/reminders/reminder_event_background_port.dart';
import 'package:notion_app/application/reminders/reminder_event_engine.dart';
import 'package:notion_app/application/reminders/reminder_event_lifecycle_coordinator.dart';
import 'package:notion_app/application/reminders/reminder_orchestrator.dart';
import 'package:notion_app/core/providers/app_providers.dart';
import 'package:notion_app/core/providers/wifi_map_providers.dart';
import 'package:notion_app/domain/reminder/reminder_engine_metadata.dart';

final reminderOrchestratorProvider = Provider<ReminderOrchestrator>((ref) {
  return ReminderOrchestrator(
    repository: ref.watch(journalRepositoryProvider),
    gateway: LocalNotificationGateway.instance,
  );
});

final nativeGeofenceMonitorProvider = Provider<NativeGeofenceMonitorPort>((ref) {
  return const NoOpNativeGeofenceMonitor();
});

final reminderEventBackgroundPortProvider =
    Provider<ReminderEventBackgroundPort>((ref) {
  switch (defaultTargetPlatform) {
    case TargetPlatform.android:
      return AndroidReminderEventBackgroundAdapter();
    case TargetPlatform.iOS:
      return IosReminderEventBackgroundAdapter();
    default:
      return const NoOpReminderEventBackgroundPort();
  }
});

final reminderEventEngineProvider = Provider<ReminderEventEngine>((ref) {
  final engine = ReminderEventEngine(
    repository: ref.watch(journalRepositoryProvider),
    gateway: LocalNotificationGateway.instance,
    wifiSource: ref.watch(currentWifiNetworkSourceProvider),
    nativeGeofenceMonitor: ref.watch(nativeGeofenceMonitorProvider),
    backgroundPort: ref.watch(reminderEventBackgroundPortProvider),
  );
  ref.onDispose(engine.stop);
  return engine;
});

/// Startup / resume orchestration for scheduled + event reminders (keep UI free of this logic).
final reminderEventLifecycleCoordinatorProvider =
    Provider<ReminderEventLifecycleCoordinator>((ref) {
  return ReminderEventLifecycleCoordinator(ref);
});

/// Location / Wi‑Fi readability for editor hints and debug (foreground truth only).
final eventReminderCapabilityProvider =
    FutureProvider.autoDispose<EventReminderCapabilitySnapshot>((ref) async {
  return EventReminderCapabilitySnapshot.capture();
});

/// Singleton engine metadata (gap flag, boot reschedule — for subtle coverage UX).
final reminderEngineMetadataProvider =
    FutureProvider.autoDispose<ReminderEngineMetadata>((ref) async {
  return ref.watch(journalRepositoryProvider).getReminderEngineMetadata();
});
