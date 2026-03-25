import 'dart:convert';

import 'package:notion_app/domain/reminder/reminder_payload.dart';

/// JSON contract for [ReminderRule.payloadJson]. Version field allows migration.
class ReminderPayloadCodec {
  ReminderPayloadCodec._();

  static const int currentVersion = 2;

  static String encode(ReminderPayload payload) {
    switch (payload) {
      case DateTimeReminderPayload(:final dateKey, :final minutesFromMidnight):
        return jsonEncode({
          'v': currentVersion,
          'kind': 'dateTime',
          'dateKey': dateKey,
          'minutesFromMidnight': minutesFromMidnight,
        });
      case GeofenceReminderPayload(
          :final placeLabel,
          :final latitude,
          :final longitude,
          :final radiusMeters,
          :final triggerOnEnter,
          :final triggerOnExit,
          :final addressLine,
          :final mapPreviewPlaceholderJson,
          :final enterDelayMinutes,
          :final exitDelayMinutes,
        ):
        return jsonEncode({
          'v': currentVersion,
          'kind': 'geofence',
          'placeLabel': placeLabel,
          'lat': latitude,
          'lng': longitude,
          'radiusM': radiusMeters,
          'enter': triggerOnEnter,
          'exit': triggerOnExit,
          if (enterDelayMinutes > 0) 'enterDelayM': enterDelayMinutes,
          if (exitDelayMinutes > 0) 'exitDelayM': exitDelayMinutes,
          if (addressLine != null && addressLine.isNotEmpty) 'address': addressLine,
          ...?mapPreviewPlaceholderJson != null
              ? {'mapPreview': mapPreviewPlaceholderJson}
              : null,
        });
      case WifiReminderPayload(
          :final ssid,
          :final bssid,
          :final triggerOnConnect,
          :final triggerOnDisconnect,
          :final gracePeriodMinutes,
          :final label,
        ):
        return jsonEncode({
          'v': currentVersion,
          'kind': 'wifi',
          'ssid': ssid,
          'connect': triggerOnConnect,
          'disconnect': triggerOnDisconnect,
          'graceMinutes': gracePeriodMinutes,
          if (bssid != null && bssid.isNotEmpty) 'bssid': bssid,
          if (label != null && label.isNotEmpty) 'label': label,
        });
    }
  }

  /// Returns null if JSON is invalid or unknown kind.
  static ReminderPayload? decode(String payloadJson) {
    try {
      final map = jsonDecode(payloadJson) as Map<String, dynamic>;
      final kind = map['kind'] as String?;
      if (kind == null) return null;

      switch (kind) {
        case 'dateTime':
          return _decodeDateTime(map);
        case 'geofence':
          return _decodeGeofence(map);
        case 'wifi':
          return _decodeWifi(map);
        default:
          return null;
      }
    } catch (_) {
      return null;
    }
  }

  static DateTimeReminderPayload? _decodeDateTime(Map<String, dynamic> map) {
    final m = map['minutesFromMidnight'];
    if (m is! int) return null;
    final dk = map['dateKey'] as String?;
    return DateTimeReminderPayload(
      dateKey: dk ?? '',
      minutesFromMidnight: m,
    );
  }

  static GeofenceReminderPayload? _decodeGeofence(Map<String, dynamic> map) {
    final lat = (map['lat'] as num?)?.toDouble();
    final lng = (map['lng'] as num?)?.toDouble();
    final r = (map['radiusM'] as num?)?.toDouble();
    if (lat == null || lng == null || r == null) return null;

    final v = map['v'] as int? ?? 1;
    var enter = map['enter'] == true;
    var exit = map['exit'] == true;
    if (v < 2 || (map['enter'] == null && map['exit'] == null)) {
      final t = map['trigger'] as String?;
      enter = false;
      exit = false;
      if (t == 'enter') {
        enter = true;
      } else if (t == 'exit') {
        exit = true;
      } else if (t == 'both') {
        enter = true;
        exit = true;
      } else {
        enter = true;
      }
    }

    final label = (map['placeLabel'] as String?)?.trim();
    final enterDelay = (map['enterDelayM'] as num?)?.toInt() ?? 0;
    final exitDelay = (map['exitDelayM'] as num?)?.toInt() ?? 0;
    return GeofenceReminderPayload(
      placeLabel: (label != null && label.isNotEmpty) ? label : 'Место',
      latitude: lat,
      longitude: lng,
      radiusMeters: r,
      triggerOnEnter: enter,
      triggerOnExit: exit,
      addressLine: map['address'] as String?,
      mapPreviewPlaceholderJson: map['mapPreview'] as String?,
      enterDelayMinutes: enterDelay.clamp(0, 24 * 60),
      exitDelayMinutes: exitDelay.clamp(0, 24 * 60),
    );
  }

  static WifiReminderPayload? _decodeWifi(Map<String, dynamic> map) {
    final ssid = map['ssid'] as String?;
    if (ssid == null || ssid.trim().isEmpty) return null;

    final v = map['v'] as int? ?? 1;
    var connect = map['connect'] == true;
    var disconnect = map['disconnect'] == true;
    if (v < 2 || (map['connect'] == null && map['disconnect'] == null)) {
      connect = true;
      disconnect = false;
    }

    final grace = (map['graceMinutes'] as int?) ??
        (map['grace'] as int?) ??
        5;
    final g = grace.clamp(1, 24 * 60);
    final rawBssid = map['bssid'] as String?;
    final bssid =
        rawBssid == null || rawBssid.trim().isEmpty ? null : rawBssid.trim();
    final rawLabel = map['label'] as String?;
    final label =
        rawLabel == null || rawLabel.trim().isEmpty ? null : rawLabel.trim();

    return WifiReminderPayload(
      ssid: ssid.trim(),
      bssid: bssid,
      triggerOnConnect: connect,
      triggerOnDisconnect: disconnect,
      gracePeriodMinutes: g,
      label: label,
    );
  }

  /// Legacy helper for date/time sorting on the day list.
  static DateTimeReminderData? parseDateTimePayload(String payloadJson) {
    final p = decode(payloadJson);
    if (p is! DateTimeReminderPayload) return null;
    return DateTimeReminderData(
      dateKey: p.dateKey.isEmpty ? null : p.dateKey,
      minutesFromMidnight: p.minutesFromMidnight,
    );
  }

  static int? minutesForEntryDay(String payloadJson, String entryDayKey) {
    final parsed = parseDateTimePayload(payloadJson);
    if (parsed == null) return null;
    final dk = parsed.dateKey ?? entryDayKey;
    if (dk != entryDayKey) return null;
    return parsed.minutesFromMidnight;
  }

  static String encodeDateTimeReminder({
    required String dateKey,
    required int minutesFromMidnight,
  }) {
    return encode(
      DateTimeReminderPayload(
        dateKey: dateKey,
        minutesFromMidnight: minutesFromMidnight,
      ),
    );
  }
}

/// Bridge type for callers that only care about clock + optional day.
class DateTimeReminderData {
  const DateTimeReminderData({
    required this.dateKey,
    required this.minutesFromMidnight,
  });

  final String? dateKey;
  final int minutesFromMidnight;
}
