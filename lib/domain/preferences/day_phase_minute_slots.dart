import 'package:notion_app/domain/preferences/app_user_preferences.dart';

/// User-defined local times for morning / afternoon / evening snooze presets.
class DayPhaseMinuteSlots {
  const DayPhaseMinuteSlots({
    required this.morningMinutesFromMidnight,
    required this.afternoonMinutesFromMidnight,
    required this.eveningMinutesFromMidnight,
  });

  final int morningMinutesFromMidnight;
  final int afternoonMinutesFromMidnight;
  final int eveningMinutesFromMidnight;

  factory DayPhaseMinuteSlots.fromPreferences(AppUserPreferences p) {
    return DayPhaseMinuteSlots(
      morningMinutesFromMidnight: p.morningMinutesFromMidnight,
      afternoonMinutesFromMidnight: p.afternoonMinutesFromMidnight,
      eveningMinutesFromMidnight: p.eveningMinutesFromMidnight,
    );
  }

  static const DayPhaseMinuteSlots defaults = DayPhaseMinuteSlots(
    morningMinutesFromMidnight: 9 * 60,
    afternoonMinutesFromMidnight: 14 * 60,
    eveningMinutesFromMidnight: 19 * 60,
  );
}
