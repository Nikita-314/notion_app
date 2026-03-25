/// Preset for "remind later" — stored on [ReminderSnooze] for UI/analytics.
enum SnoozePreset {
  minutes5(0),
  minutes15(1),
  hour1(2),
  /// Next 09:00 local same or next day.
  morning(3),
  /// Next 14:00 local.
  afternoon(4),
  /// Next 19:00 local.
  evening(5);

  const SnoozePreset(this.storageValue);
  final int storageValue;

  static SnoozePreset? fromStorage(int? v) {
    if (v == null) return null;
    for (final e in SnoozePreset.values) {
      if (e.storageValue == v) return e;
    }
    return null;
  }
}
