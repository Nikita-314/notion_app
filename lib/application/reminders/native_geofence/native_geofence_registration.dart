import 'package:notion_app/domain/reminder/reminder_payload.dart';

/// One geofence the OS could monitor (future native layer). Mirrors [GeofenceReminderPayload] essentials.
class NativeGeofenceRegistration {
  const NativeGeofenceRegistration({
    required this.entryId,
    required this.latitude,
    required this.longitude,
    required this.radiusMeters,
  });

  final String entryId;
  final double latitude;
  final double longitude;
  final double radiusMeters;

  factory NativeGeofenceRegistration.fromPayload(
    String entryId,
    GeofenceReminderPayload p,
  ) {
    return NativeGeofenceRegistration(
      entryId: entryId,
      latitude: p.latitude,
      longitude: p.longitude,
      radiusMeters: p.radiusMeters,
    );
  }
}

/// Result of syncing desired regions with a (future) OS geofence API.
class NativeGeofenceSyncResult {
  const NativeGeofenceSyncResult({
    required this.registeredCount,
    this.platformNote,
  });

  final int registeredCount;
  final String? platformNote;
}
