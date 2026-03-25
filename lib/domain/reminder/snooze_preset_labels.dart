import 'package:notion_app/domain/preferences/app_user_preferences.dart';
import 'package:notion_app/domain/reminder/snooze_preset.dart';

/// Short RU labels for UI (sheet, notifications). Phase subtitles use [prefs] when set.
extension SnoozePresetLabels on SnoozePreset {
  String get shortLabelRu {
    switch (this) {
      case SnoozePreset.minutes5:
        return '5 мин';
      case SnoozePreset.minutes15:
        return '15 мин';
      case SnoozePreset.hour1:
        return '1 час';
      case SnoozePreset.morning:
        return 'Утром';
      case SnoozePreset.afternoon:
        return 'Днём';
      case SnoozePreset.evening:
        return 'Вечером';
    }
  }

  /// Subtitle for bottom sheet rows (shows target slot when relevant).
  String sheetSubtitleRu([AppUserPreferences? prefs]) {
    switch (this) {
      case SnoozePreset.minutes5:
      case SnoozePreset.minutes15:
      case SnoozePreset.hour1:
        return 'От текущего момента';
      case SnoozePreset.morning:
        final m = prefs?.morningMinutesFromMidnight ?? 9 * 60;
        return 'Следующее окно · ${_clockRuFromMinutes(m)}';
      case SnoozePreset.afternoon:
        final m = prefs?.afternoonMinutesFromMidnight ?? 14 * 60;
        return 'Следующее окно · ${_clockRuFromMinutes(m)}';
      case SnoozePreset.evening:
        final m = prefs?.eveningMinutesFromMidnight ?? 19 * 60;
        return 'Следующее окно · ${_clockRuFromMinutes(m)}';
    }
  }
}

String _clockRuFromMinutes(int minutesFromMidnight) {
  final h = minutesFromMidnight ~/ 60;
  final min = minutesFromMidnight % 60;
  return '${h.toString().padLeft(2, '0')}:${min.toString().padLeft(2, '0')}';
}
