import 'package:notion_app/domain/reminder/snooze_preset.dart';

/// Temporary scheduling override for an entry — base [ReminderRule] JSON unchanged.
class ReminderSnooze {
  const ReminderSnooze({
    required this.entryId,
    required this.untilUtc,
    this.preset,
    required this.createdAt,
  });

  final String entryId;
  final DateTime untilUtc;
  final SnoozePreset? preset;
  final DateTime createdAt;

  bool get isActive => untilUtc.isAfter(DateTime.now().toUtc());
}
