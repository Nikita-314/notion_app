import 'dart:convert';

import 'package:notion_app/domain/enums/notification_intent_kind.dart';

/// JSON payload for local notifications — deep link + future action routing.
///
/// Versioned so sync / platform layers can evolve without breaking stored taps.
class NotificationPayloadV1 {
  NotificationPayloadV1({
    required this.entryId,
    required this.dayKey,
    this.intent = NotificationIntentKind.openEntry,
  });

  static const int version = 1;

  final String entryId;

  /// `YYYY-MM-DD` — anchor day for [openDay] and calendar deep links.
  final String dayKey;
  final NotificationIntentKind intent;

  Map<String, Object?> toJson() => {
        'v': version,
        'entryId': entryId,
        'dayKey': dayKey,
        'intent': intent.name,
      };

  String encode() => jsonEncode(toJson());

  static NotificationPayloadV1? tryParse(String? raw) {
    if (raw == null || raw.isEmpty) return null;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, dynamic>) return null;
      if (decoded['v'] != version) return null;
      final id = decoded['entryId'] as String?;
      final dk = decoded['dayKey'] as String?;
      if (id == null || dk == null) return null;
      final intentName = decoded['intent'] as String? ?? 'openEntry';
      final intent = NotificationIntentKind.values.firstWhere(
        (e) => e.name == intentName,
        orElse: () => NotificationIntentKind.openEntry,
      );
      return NotificationPayloadV1(entryId: id, dayKey: dk, intent: intent);
    } catch (_) {
      return null;
    }
  }
}
