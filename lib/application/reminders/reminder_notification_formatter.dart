import 'package:intl/intl.dart';
import 'package:notion_app/core/utils/day_key.dart';

/// Premium-style title/body for scheduled task reminders.
abstract final class ReminderNotificationFormatter {
  static String title(String entryTitle) {
    final t = entryTitle.trim();
    return t.isEmpty ? 'Задача' : t;
  }

  static String body({
    required String bookTitle,
    required String dayDate,
    String? notes,
  }) {
    final parts = <String>[];
    final bt = bookTitle.trim();
    if (bt.isNotEmpty) parts.add(bt);
    try {
      final d = dateFromDayKey(dayDate);
      parts.add(DateFormat('d MMM', 'ru').format(d));
    } catch (_) {
      parts.add(dayDate);
    }
    final note = notes?.trim();
    if (note != null && note.isNotEmpty) {
      final clipped = note.length > 80 ? '${note.substring(0, 80)}…' : note;
      parts.add(clipped);
    }
    return parts.join(' · ');
  }
}
