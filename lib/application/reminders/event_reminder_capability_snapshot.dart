import 'dart:io';

import 'package:geolocator/geolocator.dart';

/// What the app can observe right now for event-based reminders (foreground engine).
///
/// Used for UX hints and debug; does not claim background capability.
class EventReminderCapabilitySnapshot {
  const EventReminderCapabilitySnapshot({
    required this.locationPermission,
    required this.locationServiceEnabled,
    required this.wifiSsidLikelyReadable,
    required this.monitoringDegraded,
    this.degradedReasonRu,
  });

  final LocationPermission locationPermission;
  final bool locationServiceEnabled;

  /// Android: SSID usually needs location permission. iOS may hide SSID regardless.
  final bool wifiSsidLikelyReadable;

  /// True when geo and/or Wi‑Fi event monitoring is materially impaired.
  final bool monitoringDegraded;
  final String? degradedReasonRu;

  static Future<EventReminderCapabilitySnapshot> capture() async {
    final perm = await Geolocator.checkPermission();
    var service = true;
    try {
      service = await Geolocator.isLocationServiceEnabled();
    } catch (_) {
      service = false;
    }

    final locGranted = perm == LocationPermission.whileInUse ||
        perm == LocationPermission.always;
    final wifiReadable = !Platform.isAndroid || locGranted;

    final locBadForGeo =
        perm == LocationPermission.denied ||
        perm == LocationPermission.deniedForever ||
        !service;

    String? reason;
    var degraded = false;
    if (locBadForGeo) {
      degraded = true;
      reason = perm == LocationPermission.deniedForever
          ? 'Геолокация отключена в настройках — напоминания по месту недоступны.'
          : !service
              ? 'Службы геолокации выключены — напоминания по месту недоступны.'
              : 'Нужно разрешение геолокации для напоминаний по месту.';
    }
    if (!wifiReadable) {
      degraded = true;
      reason = reason == null
          ? 'Для чтения имени Wi‑Fi на Android нужна геолокация.'
          : '$reason Имя Wi‑Fi на Android без геолокации может быть недоступно.';
    }

    return EventReminderCapabilitySnapshot(
      locationPermission: perm,
      locationServiceEnabled: service,
      wifiSsidLikelyReadable: wifiReadable,
      monitoringDegraded: degraded,
      degradedReasonRu: reason,
    );
  }
}
