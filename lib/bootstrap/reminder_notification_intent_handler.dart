import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notion_app/application/reminders/local_notification_gateway.dart';
import 'package:notion_app/application/reminders/reminder_notification_action_ids.dart';
import 'package:notion_app/application/reminders/reminder_notification_ids.dart';
import 'package:notion_app/application/reminders/snooze_schedule_calculator.dart';
import 'package:notion_app/core/providers/app_providers.dart';
import 'package:notion_app/core/providers/preferences_providers.dart';
import 'package:notion_app/core/providers/reminder_providers.dart'
    show reminderEventEngineProvider, reminderOrchestratorProvider;
import 'package:notion_app/domain/preferences/day_phase_minute_slots.dart';
import 'package:notion_app/domain/reminder/snooze_preset.dart';

/// Executes notification actions using Riverpod — [attach] from [main] after [ProviderContainer] exists.
///
/// ### Complete-from-notification rule (this release)
/// Only **material** [journal_entries] ids are supported (same as reminder ownership).
/// Virtual recurring rows never own reminders; payloads always reference a persisted entry id.
class ReminderNotificationIntentHandler {
  ReminderNotificationIntentHandler._();
  static final ReminderNotificationIntentHandler instance =
      ReminderNotificationIntentHandler._();

  ProviderContainer? _container;

  void attach(ProviderContainer container) {
    _container = container;
  }

  ProviderContainer get _c {
    final c = _container;
    if (c == null) {
      throw StateError('ReminderNotificationIntentHandler not attached');
    }
    return c;
  }

  Future<void> runComplete(String entryId) async {
    final prefs = await _c.read(appPreferencesRepositoryProvider).getCurrent();
    if (!prefs.completeOnNotificationAction) {
      return;
    }
    final repo = _c.read(journalRepositoryProvider);
    final orch = _c.read(reminderOrchestratorProvider);
    final entry = await repo.getEntry(entryId);
    if (entry == null) return;
    if (entry.isCompleted) return;
    await LocalNotificationGateway.instance.cancel(
      ReminderNotificationIds.forEntry(entryId),
    );
    await repo.toggleEntryCompleted(entryId, true);
    await orch.syncEntryReminder(entryId);
    await _c.read(reminderEventEngineProvider).resyncActiveEventReminders();
  }

  Future<void> runSnooze(String entryId, SnoozePreset preset) async {
    final repo = _c.read(journalRepositoryProvider);
    final orch = _c.read(reminderOrchestratorProvider);
    final entry = await repo.getEntry(entryId);
    if (entry == null) return;
    if (entry.isCompleted) return;
    final prefs = await _c.read(appPreferencesRepositoryProvider).getCurrent();
    final until = SnoozeScheduleCalculator.computeUntilUtc(
      preset,
      DateTime.now(),
      phaseSlots: DayPhaseMinuteSlots.fromPreferences(prefs),
    );
    // Dismiss the original tray notification; plugin may also cancel via action.
    await LocalNotificationGateway.instance.cancel(
      ReminderNotificationIds.forEntry(entryId),
    );
    await repo.upsertReminderSnooze(
      entryId: entryId,
      untilUtc: until,
      preset: preset,
    );
    await orch.syncEntryReminder(entryId);
    await _c.read(reminderEventEngineProvider).resyncActiveEventReminders();
    final label = _snoozeAckLabelRu(preset);
    await LocalNotificationGateway.instance.cancel(
      ReminderNotificationIds.snoozeAckForEntry(entryId),
    );
    await LocalNotificationGateway.instance.showSnoozeAppliedAck(
      entryId: entryId,
      title: 'Отложено',
      body: label.isEmpty ? 'Напоминание перенесено' : label,
    );
  }

  static String _snoozeAckLabelRu(SnoozePreset preset) {
    switch (preset) {
      case SnoozePreset.minutes5:
        return 'Напоминание через 5 минут';
      case SnoozePreset.minutes15:
        return 'Напоминание через 15 минут';
      case SnoozePreset.hour1:
        return 'Напоминание через 1 час';
      case SnoozePreset.morning:
      case SnoozePreset.afternoon:
      case SnoozePreset.evening:
        return 'Напоминание перенесено';
    }
  }

  static SnoozePreset? snoozePresetForActionId(String? actionId) {
    switch (actionId) {
      case ReminderNotificationActionIds.snooze5:
        return SnoozePreset.minutes5;
      case ReminderNotificationActionIds.snooze15:
        return SnoozePreset.minutes15;
      case ReminderNotificationActionIds.snooze1h:
        return SnoozePreset.hour1;
      default:
        return null;
    }
  }
}
