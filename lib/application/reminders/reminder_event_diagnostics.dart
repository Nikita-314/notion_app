import 'package:notion_app/application/reminders/event_reminder_capability_snapshot.dart';
import 'package:notion_app/domain/reminder/reminder_engine_metadata.dart';

/// Dev-oriented snapshot of the foreground event engine (Wi‑Fi / geofence).
class ReminderEventDiagnostics {
  const ReminderEventDiagnostics({
    required this.reason,
    required this.pausedDuration,
    required this.capability,
    required this.wifiObservationLine,
    required this.locationLine,
    required this.runtimeLines,
    required this.engineMetadata,
    required this.platformLabel,
  });

  final String reason;
  final Duration? pausedDuration;
  final EventReminderCapabilitySnapshot capability;
  final String wifiObservationLine;
  final String locationLine;
  final List<String> runtimeLines;
  final ReminderEngineMetadata engineMetadata;
  final String platformLabel;
}
