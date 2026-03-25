import 'package:notion_app/application/reminders/event_reminder_capability_snapshot.dart';
import 'package:notion_app/domain/enums/reminder_rule_kind.dart';
import 'package:notion_app/domain/reminder/reminder_engine_metadata.dart';

/// Subtle monitoring state for Wi‑Fi / geofence (honest, non-alarmist).
enum ReminderMonitoringTier {
  /// Normal foreground monitoring.
  ok,

  /// Permissions / OS limits (e.g. no location for SSID on Android).
  limited,

  /// Heuristic: long background pause — events may have been missed.
  gapPossible,
}

/// One short line for editor / day meta (nullable = hide row).
abstract final class ReminderMonitoringCoverageFormatter {
  static ReminderMonitoringTier tier({
    required ReminderRuleKind ruleKind,
    required EventReminderCapabilitySnapshot capability,
    required ReminderEngineMetadata metadata,
  }) {
    if (ruleKind == ReminderRuleKind.dateTime) {
      return ReminderMonitoringTier.ok;
    }
    if (metadata.monitoringGapDetected) {
      return ReminderMonitoringTier.gapPossible;
    }
    if (capability.monitoringDegraded) {
      return ReminderMonitoringTier.limited;
    }
    return ReminderMonitoringTier.ok;
  }

  /// Single subtle footnote; empty if nothing to say for date/time-only.
  static String? subtleLineRu({
    required ReminderRuleKind ruleKind,
    required EventReminderCapabilitySnapshot capability,
    required ReminderEngineMetadata metadata,
  }) {
    if (ruleKind == ReminderRuleKind.dateTime) return null;
    final t = tier(
      ruleKind: ruleKind,
      capability: capability,
      metadata: metadata,
    );
    switch (t) {
      case ReminderMonitoringTier.ok:
        return null;
      case ReminderMonitoringTier.limited:
        return capability.degradedReasonRu ??
            'Некоторые условия напоминания могут быть недоступны.';
      case ReminderMonitoringTier.gapPossible:
        return metadata.monitoringGapNoteRu ??
            'Возможен пропуск события без уведомления, если приложение не работало в фоне.';
    }
  }
}
