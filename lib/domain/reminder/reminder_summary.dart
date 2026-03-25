import 'package:intl/intl.dart';
import 'package:notion_app/core/utils/day_key.dart';
import 'package:notion_app/domain/reminder/reminder_payload.dart';

/// Human-readable one-line (and optional second line) summaries for UI.
class ReminderSummaryFormatter {
  const ReminderSummaryFormatter._();

  static String primaryLine(ReminderPayload payload) {
    switch (payload) {
      case DateTimeReminderPayload(:final dateKey, :final minutesFromMidnight):
        return _dateTimeLine(dateKey, minutesFromMidnight);
      case GeofenceReminderPayload(
          :final placeLabel,
          :final radiusMeters,
          :final triggerOnEnter,
          :final triggerOnExit,
        ):
        final parts = <String>[];
        if (triggerOnEnter && triggerOnExit) {
          parts.add('Вход и выход');
        } else if (triggerOnEnter) {
          parts.add('При входе');
        } else {
          parts.add('При выходе');
        }
        parts.add('$placeLabel · ${radiusMeters.round()} м');
        return parts.join(' · ');
      case WifiReminderPayload(
          :final ssid,
          :final triggerOnConnect,
          :final triggerOnDisconnect,
          :final gracePeriodMinutes,
          :final label,
        ):
        return _wifiLine(
          ssid: ssid,
          label: label,
          connect: triggerOnConnect,
          disconnect: triggerOnDisconnect,
          grace: gracePeriodMinutes,
        );
    }
  }

  /// Shorter line for day list tiles.
  static String compactLine(ReminderPayload payload) {
    switch (payload) {
      case DateTimeReminderPayload(:final dateKey, :final minutesFromMidnight):
        return _dateTimeLine(dateKey, minutesFromMidnight);
      case GeofenceReminderPayload(:final placeLabel, :final radiusMeters):
        return '$placeLabel · ${radiusMeters.round()} м';
      case WifiReminderPayload(:final ssid, :final label):
        final t = (label != null && label.trim().isNotEmpty)
            ? label.trim()
            : ssid;
        return 'Wi‑Fi · $t';
    }
  }

  static String _dateTimeLine(String dateKey, int minutesFromMidnight) {
    if (dateKey.isEmpty) {
      final h = minutesFromMidnight ~/ 60;
      final m = minutesFromMidnight % 60;
      return '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}';
    }
    final d = dateFromDayKey(dateKey);
    final dateStr = DateFormat.yMMMd('ru_RU').format(d);
    final h = minutesFromMidnight ~/ 60;
    final m = minutesFromMidnight % 60;
    final t =
        '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}';
    return '$dateStr · $t';
  }

  static String _wifiLine({
    required String ssid,
    required String? label,
    required bool connect,
    required bool disconnect,
    required int grace,
  }) {
    final target = (label != null && label.trim().isNotEmpty) ? label.trim() : ssid;
    if (connect && !disconnect) {
      return 'Wi‑Fi: подключение к «$target» (через $grace мин)';
    }
    if (disconnect && !connect) {
      return 'Wi‑Fi: отключение от «$target» (через $grace мин)';
    }
    return 'Wi‑Fi: «$target» (через $grace мин)';
  }
}
