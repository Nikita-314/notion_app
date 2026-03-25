/// Stable string key for a calendar day (UTC-neutral local date).
String dayKeyFromDate(DateTime date) {
  final d = DateTime(date.year, date.month, date.day);
  final y = d.year.toString().padLeft(4, '0');
  final m = d.month.toString().padLeft(2, '0');
  final day = d.day.toString().padLeft(2, '0');
  return '$y-$m-$day';
}

DateTime dateFromDayKey(String dayKey) {
  final parts = dayKey.split('-');
  if (parts.length != 3) {
    throw ArgumentError.value(dayKey, 'dayKey', 'Expected YYYY-MM-DD');
  }
  return DateTime(
    int.parse(parts[0]),
    int.parse(parts[1]),
    int.parse(parts[2]),
  );
}

/// `YYYY-MM` for routes and calendar state.
String monthKeyFromYearMonth(int year, int month) =>
    '$year-${month.toString().padLeft(2, '0')}';

DateTime firstDayFromMonthKey(String monthKey) {
  final parts = monthKey.split('-');
  if (parts.length != 2) {
    throw ArgumentError.value(monthKey, 'monthKey', 'Expected YYYY-MM');
  }
  return DateTime(int.parse(parts[0]), int.parse(parts[1]));
}

/// Next local calendar day after [dayKey] (`YYYY-MM-DD`).
String nextCalendarDayKey(String dayKey) {
  final d = dateFromDayKey(dayKey);
  return dayKeyFromDate(d.add(const Duration(days: 1)));
}
