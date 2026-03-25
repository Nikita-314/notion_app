import 'package:intl/intl.dart';
import 'package:notion_app/core/utils/day_key.dart';

/// Human-readable meta lines for day tiles (RU).
abstract final class DayEntryFormatters {
  static String? carryFromShortRu(String? dayKey) {
    if (dayKey == null || dayKey.isEmpty) return null;
    try {
      final d = dateFromDayKey(dayKey);
      return DateFormat('d MMM', 'ru_RU').format(d);
    } catch (_) {
      return dayKey;
    }
  }
}
