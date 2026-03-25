enum RecurrenceFrequency {
  daily(0),
  everyNDays(1),
  weeklyByWeekdays(2),
  everyNWeeks(3),
  monthly(4),
  custom(5);

  const RecurrenceFrequency(this.value);
  final int value;

  static RecurrenceFrequency fromValue(int v) {
    return RecurrenceFrequency.values.firstWhere(
      (e) => e.value == v,
      orElse: () => RecurrenceFrequency.daily,
    );
  }
}
