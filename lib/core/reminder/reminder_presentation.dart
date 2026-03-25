import 'package:notion_app/domain/enums/reminder_rule_kind.dart';
import 'package:notion_app/domain/reminder/reminder_payload.dart';
import 'package:notion_app/domain/reminder/reminder_summary.dart';

/// Unified reminder UX model for DayScreen, editor, and summaries.
class ReminderPresentation {
  const ReminderPresentation({
    required this.kind,
    required this.primaryLine,
    this.secondaryLine,
    this.snoozeLine,
    this.snoozeCompactChip,
    this.coverageSubtleLine,
    this.hasActiveReminder = true,
    this.hasActiveSnooze = false,
  });

  final ReminderRuleKind kind;
  final String primaryLine;
  final String? secondaryLine;
  final String? snoozeLine;
  final String? snoozeCompactChip;
  final String? coverageSubtleLine;
  final bool hasActiveReminder;
  final bool hasActiveSnooze;

  factory ReminderPresentation.fromPayload({
    required ReminderPayload payload,
    String? snoozeLine,
    String? snoozeCompactChip,
    String? coverageSubtleLine,
  }) {
    return ReminderPresentation(
      kind: payload.ruleKind,
      primaryLine: ReminderSummaryFormatter.primaryLine(payload),
      secondaryLine: _secondaryLine(payload),
      snoozeLine: snoozeLine,
      snoozeCompactChip: snoozeCompactChip,
      coverageSubtleLine: coverageSubtleLine,
      hasActiveReminder: true,
      hasActiveSnooze: snoozeLine != null,
    );
  }

  /// Day list: shorter primary + same optional layers.
  factory ReminderPresentation.fromDayHint({
    required ReminderRuleKind kind,
    required String compactPrimary,
    String? secondaryLine,
    String? snoozeLine,
    String? snoozeCompactChip,
    String? coverageSubtleLine,
  }) {
    return ReminderPresentation(
      kind: kind,
      primaryLine: compactPrimary,
      secondaryLine: secondaryLine,
      snoozeLine: snoozeLine,
      snoozeCompactChip: snoozeCompactChip,
      coverageSubtleLine: coverageSubtleLine,
      hasActiveReminder: true,
      hasActiveSnooze: snoozeLine != null,
    );
  }

  static String? secondaryLineForPayload(ReminderPayload payload) {
    return _secondaryLine(payload);
  }

  static String? _secondaryLine(ReminderPayload payload) {
    switch (payload) {
      case DateTimeReminderPayload():
        return null;
      case GeofenceReminderPayload(
          :final triggerOnEnter,
          :final triggerOnExit,
          :final enterDelayMinutes,
          :final exitDelayMinutes,
        ):
        String event;
        if (triggerOnEnter && triggerOnExit) {
          event = 'Вход и выход';
        } else if (triggerOnEnter) {
          event = 'При входе';
        } else {
          event = 'При выходе';
        }
        final delayParts = <String>[];
        if (triggerOnEnter && enterDelayMinutes > 0) {
          delayParts.add('+$enterDelayMinutes мин после входа');
        }
        if (triggerOnExit && exitDelayMinutes > 0) {
          delayParts.add('+$exitDelayMinutes мин после выхода');
        }
        if (delayParts.isEmpty) return event;
        return '$event · ${delayParts.join(' · ')}';
      case WifiReminderPayload(:final gracePeriodMinutes):
        return 'Защита от обрыва · $gracePeriodMinutes мин';
    }
  }
}
