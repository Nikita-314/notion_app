import 'package:notion_app/domain/reminder/reminder_payload.dart';

/// Throws [ReminderValidationException] with a user-facing Russian message.
class ReminderValidationException implements Exception {
  ReminderValidationException(this.message);
  final String message;

  @override
  String toString() => message;
}

class ReminderPayloadValidator {
  const ReminderPayloadValidator._();

  static const double minLat = -90;
  static const double maxLat = 90;
  static const double minLng = -180;
  static const double maxLng = 180;
  static const double minRadiusM = 1;
  static const double maxRadiusM = 100_000;
  static const int minGraceMinutes = 1;
  static const int maxGraceMinutes = 24 * 60;

  static void validate(ReminderPayload payload) {
    switch (payload) {
      case DateTimeReminderPayload(:final dateKey, :final minutesFromMidnight):
        if (minutesFromMidnight < 0 || minutesFromMidnight > 24 * 60 - 1) {
          throw ReminderValidationException('Некорректное время напоминания.');
        }
        if (!_looksLikeDayKey(dateKey)) {
          throw ReminderValidationException('Некорректная дата.');
        }
      case GeofenceReminderPayload(
          :final placeLabel,
          :final latitude,
          :final longitude,
          :final radiusMeters,
          :final triggerOnEnter,
          :final triggerOnExit,
        ):
        if (placeLabel.trim().isEmpty) {
          throw ReminderValidationException('Укажите название места.');
        }
        if (latitude < minLat || latitude > maxLat) {
          throw ReminderValidationException('Широта должна быть от −90 до 90.');
        }
        if (longitude < minLng || longitude > maxLng) {
          throw ReminderValidationException('Долгота должна быть от −180 до 180.');
        }
        if (radiusMeters < minRadiusM || radiusMeters > maxRadiusM) {
          throw ReminderValidationException(
            'Радиус должен быть от ${minRadiusM.toInt()} до ${maxRadiusM.toInt()} м.',
          );
        }
        if (!triggerOnEnter && !triggerOnExit) {
          throw ReminderValidationException(
            'Включите срабатывание при входе и/или выходе из зоны.',
          );
        }
      case WifiReminderPayload(
          :final ssid,
          :final triggerOnConnect,
          :final triggerOnDisconnect,
          :final gracePeriodMinutes,
        ):
        if (ssid.trim().isEmpty) {
          throw ReminderValidationException('Укажите имя сети (SSID).');
        }
        if (!triggerOnConnect && !triggerOnDisconnect) {
          throw ReminderValidationException(
            'Включите срабатывание при подключении и/или отключении.',
          );
        }
        if (gracePeriodMinutes < minGraceMinutes ||
            gracePeriodMinutes > maxGraceMinutes) {
          throw ReminderValidationException(
            'Интервет ожидания — от $minGraceMinutes до $maxGraceMinutes мин.',
          );
        }
    }
  }

  static bool _looksLikeDayKey(String s) {
    final p = s.split('-');
    if (p.length != 3) return false;
    final y = int.tryParse(p[0]);
    final m = int.tryParse(p[1]);
    final d = int.tryParse(p[2]);
    if (y == null || m == null || d == null) return false;
    return y >= 1900 && y <= 2100 && m >= 1 && m <= 12 && d >= 1 && d <= 31;
  }
}
