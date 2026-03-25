import 'package:notion_app/application/reminders/native_geofence/native_geofence_registration.dart';

/// OS-native geofence registration (Android Geofencing API / iOS CLRegion). Not wired to platform yet.
abstract class NativeGeofenceMonitorPort {
  /// Replace OS-monitored regions with [desired]. Idempotent.
  Future<NativeGeofenceSyncResult> syncMonitoredRegions(
    Set<NativeGeofenceRegistration> desired,
  );

  Future<void> clearAll();
}

class NoOpNativeGeofenceMonitor implements NativeGeofenceMonitorPort {
  const NoOpNativeGeofenceMonitor();

  @override
  Future<NativeGeofenceSyncResult> syncMonitoredRegions(
    Set<NativeGeofenceRegistration> desired,
  ) async {
    return NativeGeofenceSyncResult(
      registeredCount: 0,
      platformNote: 'Native geofencing not registered (foreground stream only).',
    );
  }

  @override
  Future<void> clearAll() async {}
}
