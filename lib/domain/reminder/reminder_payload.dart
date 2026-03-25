import 'package:notion_app/domain/enums/reminder_rule_kind.dart';

/// Typed reminder configuration. Persisted as JSON via [ReminderPayloadCodec] (data layer).
sealed class ReminderPayload {
  const ReminderPayload();

  ReminderRuleKind get ruleKind;
}

/// Calendar date + clock time (local).
final class DateTimeReminderPayload extends ReminderPayload {
  const DateTimeReminderPayload({
    required this.dateKey,
    required this.minutesFromMidnight,
  });

  /// `YYYY-MM-DD`
  final String dateKey;
  final int minutesFromMidnight;

  @override
  ReminderRuleKind get ruleKind => ReminderRuleKind.dateTime;
}

/// Geofence — monitoring layer will use these fields later.
final class GeofenceReminderPayload extends ReminderPayload {
  const GeofenceReminderPayload({
    required this.placeLabel,
    required this.latitude,
    required this.longitude,
    required this.radiusMeters,
    required this.triggerOnEnter,
    required this.triggerOnExit,
    this.addressLine,
    this.mapPreviewPlaceholderJson,
    this.enterDelayMinutes = 0,
    this.exitDelayMinutes = 0,
  });

  final String placeLabel;
  final double latitude;
  final double longitude;
  final double radiusMeters;
  final bool triggerOnEnter;
  final bool triggerOnExit;
  final String? addressLine;

  /// Minutes to wait after entering the zone before firing (0 = minimal debounce only).
  final int enterDelayMinutes;

  /// Minutes to wait after leaving the zone before firing.
  final int exitDelayMinutes;

  /// Optional JSON blob for future map thumbnail / place id (sync-friendly).
  final String? mapPreviewPlaceholderJson;

  @override
  ReminderRuleKind get ruleKind => ReminderRuleKind.geofence;
}

/// Wi-Fi presence — platform layer will resolve SSID/BSSID later.
final class WifiReminderPayload extends ReminderPayload {
  const WifiReminderPayload({
    required this.ssid,
    required this.triggerOnConnect,
    required this.triggerOnDisconnect,
    required this.gracePeriodMinutes,
    this.bssid,
    this.label,
  });

  final String ssid;
  final String? bssid;
  final bool triggerOnConnect;
  final bool triggerOnDisconnect;
  final int gracePeriodMinutes;
  final String? label;

  @override
  ReminderRuleKind get ruleKind => ReminderRuleKind.wifi;
}
