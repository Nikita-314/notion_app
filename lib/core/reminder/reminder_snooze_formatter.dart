import 'package:intl/intl.dart';
import 'package:notion_app/domain/reminder/reminder_snooze.dart';
import 'package:notion_app/domain/reminder/snooze_preset_labels.dart';

/// Human-readable snooze lines — shared DayScreen, editor, summaries.
abstract final class ReminderSnoozeFormatter {
  /// Full line: «Отложено до …» with optional preset hint.
  static String activeLine(ReminderSnooze s) {
    final local = s.untilUtc.toLocal();
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final day = DateTime(local.year, local.month, local.day);
    final timeStr = DateFormat('HH:mm', 'ru_RU').format(local);

    final datePart = _datePrefix(day, today);
    final base = '$datePart$timeStr';
    final preset = s.preset;
    if (preset == null) return 'Отложено до $base';
    return 'Отложено до $base · ${preset.shortLabelRu}';
  }

  /// Compact for collapsed tiles: «до 18:00» or «завтра 09:00».
  static String compactChip(ReminderSnooze s) {
    final local = s.untilUtc.toLocal();
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final day = DateTime(local.year, local.month, local.day);
    final t = DateFormat('HH:mm', 'ru_RU').format(local);
    if (day == today) return 'до $t';
    if (day == today.add(const Duration(days: 1))) {
      return 'завтра $t';
    }
    return '${DateFormat('d MMM', 'ru').format(local)} $t';
  }

  static String _datePrefix(DateTime day, DateTime today) {
    if (day == today) return '';
    if (day == today.add(const Duration(days: 1))) {
      return 'завтра, ';
    }
    return '${DateFormat('d MMM', 'ru').format(day)}, ';
  }
}
