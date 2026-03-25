import 'package:notion_app/domain/preferences/day_phase_minute_slots.dart';
import 'package:notion_app/domain/reminder/snooze_preset.dart';

/// Computes absolute UTC instants for snooze presets (morning/day/evening from [phaseSlots]).
class SnoozeScheduleCalculator {
  SnoozeScheduleCalculator._();

  static DateTime computeUntilUtc(
    SnoozePreset preset,
    DateTime nowLocal, {
    DayPhaseMinuteSlots? phaseSlots,
  }) {
    final slots = phaseSlots ?? DayPhaseMinuteSlots.defaults;
    switch (preset) {
      case SnoozePreset.minutes5:
        return nowLocal.toUtc().add(const Duration(minutes: 5));
      case SnoozePreset.minutes15:
        return nowLocal.toUtc().add(const Duration(minutes: 15));
      case SnoozePreset.hour1:
        return nowLocal.toUtc().add(const Duration(hours: 1));
      case SnoozePreset.morning:
        return _nextSlotUtcFromMinutes(
          nowLocal,
          slots.morningMinutesFromMidnight,
        );
      case SnoozePreset.afternoon:
        return _nextSlotUtcFromMinutes(
          nowLocal,
          slots.afternoonMinutesFromMidnight,
        );
      case SnoozePreset.evening:
        return _nextSlotUtcFromMinutes(
          nowLocal,
          slots.eveningMinutesFromMidnight,
        );
    }
  }

  static DateTime _nextSlotUtcFromMinutes(
    DateTime nowLocal,
    int minutesFromMidnight,
  ) {
    final hour = minutesFromMidnight ~/ 60;
    final minute = minutesFromMidnight % 60;
    var slot = DateTime(
      nowLocal.year,
      nowLocal.month,
      nowLocal.day,
      hour,
      minute,
    );
    if (!slot.isAfter(nowLocal)) {
      slot = slot.add(const Duration(days: 1));
    }
    return slot.toUtc();
  }
}
