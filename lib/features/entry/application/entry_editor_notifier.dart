import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notion_app/core/providers/app_providers.dart';
import 'package:notion_app/core/providers/preferences_providers.dart';
import 'package:notion_app/core/providers/reminder_providers.dart';
import 'package:notion_app/core/utils/day_key.dart';
import 'package:notion_app/data/mappers/reminder_payload_codec.dart';
import 'package:notion_app/domain/entities/journal_entry.dart';
import 'package:notion_app/domain/enums/journal_entry_visual_status.dart';
import 'package:notion_app/domain/enums/recurrence_frequency.dart';
import 'package:notion_app/application/reminders/snooze_schedule_calculator.dart';
import 'package:notion_app/domain/enums/reminder_rule_kind.dart';
import 'package:notion_app/domain/map/geofence_map_picker_defaults.dart';
import 'package:notion_app/domain/reminder/reminder_payload.dart';
import 'package:notion_app/domain/preferences/day_phase_minute_slots.dart';
import 'package:notion_app/domain/reminder/snooze_preset.dart';
import 'package:notion_app/domain/repositories/journal_repository.dart';
import 'package:notion_app/features/day/application/day_entries_notifier.dart';
import 'package:notion_app/features/entry/application/entry_editor_state.dart';
import 'package:notion_app/features/entry/application/entry_recurrence_preset.dart';

final entryEditorProvider =
    AsyncNotifierProvider.family<EntryEditorNotifier, EntryEditorState, String>(
  EntryEditorNotifier.new,
);

class EntryEditorNotifier extends FamilyAsyncNotifier<EntryEditorState, String> {
  JournalRepository get _repo => ref.read(journalRepositoryProvider);

  @override
  Future<EntryEditorState> build(String entryId) async {
    return _load(entryId);
  }

  Future<EntryEditorState> _load(String entryId) async {
    final entry = await _repo.getEntry(entryId);
    if (entry == null) {
      throw StateError('Запись не найдена');
    }
    final checklist = await _repo.getChecklistItems(entryId);
    final attachments = await _repo.getAttachments(entryId);
    final recurrence = await _repo.getRecurrenceRule(entryId);
    final rule = await _repo.getPrimaryReminderRule(entryId);
    final snooze = await _repo.getActiveReminderSnooze(entryId);

    ReminderPayload? payload;
    var remEnabled = false;
    var hasPersistedGeofenceReminder = false;
    if (rule != null && rule.isEnabled) {
      payload = ReminderPayloadCodec.decode(rule.payloadJson);
      if (payload is DateTimeReminderPayload && payload.dateKey.isEmpty) {
        payload = DateTimeReminderPayload(
          dateKey: entry.dayDate,
          minutesFromMidnight: payload.minutesFromMidnight,
        );
      }
      remEnabled = payload != null;
      if (payload is GeofenceReminderPayload) {
        hasPersistedGeofenceReminder = true;
      }
    }

    return EntryEditorState(
      draft: entry,
      checklist: checklist,
      attachments: attachments,
      recurrence: recurrence,
      reminderEnabled: remEnabled,
      reminderPayload: payload,
      recurrencePreset: recurrencePresetFromRule(recurrence),
      activeSnooze: (snooze != null && snooze.isActive) ? snooze : null,
      hasPersistedGeofenceReminder: hasPersistedGeofenceReminder,
    );
  }

  void setTitle(String value) {
    final s = state.value;
    if (s == null) return;
    state = AsyncValue.data(
      s.copyWith(draft: s.draft.copyWithDraft(title: value)),
    );
  }

  void setNotes(String? value) {
    final s = state.value;
    if (s == null) return;
    state = AsyncValue.data(
      s.copyWith(draft: s.draft.copyWithDraft(notes: value)),
    );
  }

  void setBookId(String bookId) {
    final s = state.value;
    if (s == null) return;
    state = AsyncValue.data(
      s.copyWith(draft: s.draft.copyWithDraft(bookId: bookId)),
    );
  }

  void setVisualStatus(JournalEntryVisualStatus status) {
    final s = state.value;
    if (s == null) return;
    state = AsyncValue.data(
      s.copyWith(draft: s.draft.copyWithDraft(visualStatus: status)),
    );
  }

  void setColorOverride(int? argb) {
    final s = state.value;
    if (s == null) return;
    state = AsyncValue.data(
      s.copyWith(
        draft: s.draft.copyWithDraft(
          colorOverrideArgb: argb,
          clearColorOverride: argb == null,
        ),
      ),
    );
  }

  void setCompleted(bool value) {
    final s = state.value;
    if (s == null) return;
    state = AsyncValue.data(
      s.copyWith(
        draft: s.draft.copyWithDraft(
          isCompleted: value,
          completedAt: value ? DateTime.now() : null,
          clearCompletedAt: !value,
        ),
      ),
    );
  }

  void setReminderEnabled(bool value) {
    final s = state.value;
    if (s == null) return;
    if (!value) {
      state = AsyncValue.data(
        s.copyWith(
          reminderEnabled: false,
          clearReminderPayload: true,
          clearActiveSnooze: true,
          hasPersistedGeofenceReminder: false,
        ),
      );
      return;
    }
    final payload = s.reminderPayload ??
        DateTimeReminderPayload(
          dateKey: s.draft.dayDate,
          minutesFromMidnight: 9 * 60,
        );
    state = AsyncValue.data(
      s.copyWith(
        reminderEnabled: true,
        reminderPayload: payload,
      ),
    );
  }

  void setReminderPayload(ReminderPayload payload) {
    final s = state.value;
    if (s == null) return;
    state = AsyncValue.data(
      s.copyWith(
        reminderEnabled: true,
        reminderPayload: payload,
      ),
    );
  }

  void setReminderKind(ReminderRuleKind kind) {
    final s = state.value;
    if (s == null) return;
    final e = s.draft;
    final payload = _defaultPayloadForKind(kind, e);
    state = AsyncValue.data(
      s.copyWith(
        reminderEnabled: true,
        reminderPayload: payload,
        hasPersistedGeofenceReminder: false,
      ),
    );
  }

  ReminderPayload _defaultPayloadForKind(
    ReminderRuleKind kind,
    JournalEntry entry,
  ) {
    switch (kind) {
      case ReminderRuleKind.dateTime:
        return DateTimeReminderPayload(
          dateKey: entry.dayDate,
          minutesFromMidnight: 9 * 60,
        );
      case ReminderRuleKind.geofence:
        return GeofenceReminderPayload(
          placeLabel: GeofenceMapPickerDefaults.defaultPlaceLabel,
          latitude: GeofenceMapPickerDefaults.defaultLatitude,
          longitude: GeofenceMapPickerDefaults.defaultLongitude,
          radiusMeters: GeofenceMapPickerDefaults.defaultRadiusMeters.toDouble(),
          triggerOnEnter: true,
          triggerOnExit: false,
        );
      case ReminderRuleKind.wifi:
        return WifiReminderPayload(
          ssid: '',
          triggerOnConnect: true,
          triggerOnDisconnect: false,
          gracePeriodMinutes: 5,
        );
    }
  }

  void setRecurrencePreset(EntryRecurrencePreset preset) {
    final s = state.value;
    if (s == null) return;
    state = AsyncValue.data(s.copyWith(recurrencePreset: preset));
  }

  Future<void> save() async {
    final id = arg;
    final s = state.value;
    if (s == null) return;

    await _repo.updateEntry(s.draft);

    if (!s.reminderEnabled) {
      await _repo.clearEntryReminder(id);
    } else if (s.reminderPayload != null) {
      await _repo.setEntryReminder(
        entryId: id,
        payload: s.reminderPayload!,
      );
    }

    switch (s.recurrencePreset) {
      case EntryRecurrencePreset.none:
        await _repo.clearRecurrenceForTemplate(id);
      case EntryRecurrencePreset.custom:
        break;
      case EntryRecurrencePreset.daily:
        await _repo.attachRecurrenceRule(
          templateEntryId: id,
          frequency: RecurrenceFrequency.daily,
          interval: 1,
        );
      case EntryRecurrencePreset.weekly:
        final d = dateFromDayKey(s.draft.dayDate);
        final mask = 1 << (d.weekday - 1);
        await _repo.attachRecurrenceRule(
          templateEntryId: id,
          frequency: RecurrenceFrequency.weeklyByWeekdays,
          interval: 1,
          byWeekdayMask: mask,
        );
      case EntryRecurrencePreset.monthly:
        final d = dateFromDayKey(s.draft.dayDate);
        await _repo.attachRecurrenceRule(
          templateEntryId: id,
          frequency: RecurrenceFrequency.monthly,
          interval: 1,
          monthDay: d.day,
        );
    }

    await ref.read(reminderOrchestratorProvider).syncEntryReminder(id);
    await ref.read(reminderEventEngineProvider).resyncActiveEventReminders();

    state = AsyncValue.data(await _load(id));
  }

  Future<void> addChecklistLine(String title) async {
    final id = arg;
    await _repo.createChecklistItem(entryId: id, title: title);
    state = AsyncValue.data(await _load(id));
  }

  Future<void> toggleChecklistLine(String itemId, bool done) async {
    await _repo.toggleChecklistItem(itemId, done);
    final id = arg;
    state = AsyncValue.data(await _load(id));
  }

  Future<void> deleteChecklistLine(String itemId) async {
    await _repo.deleteChecklistItem(itemId);
    final id = arg;
    state = AsyncValue.data(await _load(id));
  }

  Future<void> deleteEntry() async {
    final id = arg;
    await ref.read(reminderOrchestratorProvider).cancelEntryReminder(id);
    await _repo.deleteEntry(id);
  }

  Future<void> applyRemindLater(SnoozePreset preset) async {
    final id = arg;
    final prefs = await ref.read(appPreferencesRepositoryProvider).getCurrent();
    final until = SnoozeScheduleCalculator.computeUntilUtc(
      preset,
      DateTime.now(),
      phaseSlots: DayPhaseMinuteSlots.fromPreferences(prefs),
    );
    await _repo.upsertReminderSnooze(
      entryId: id,
      untilUtc: until,
      preset: preset,
    );
    await ref.read(reminderOrchestratorProvider).syncEntryReminder(id);
    await ref.read(reminderEventEngineProvider).resyncActiveEventReminders();
    ref.invalidate(reminderEngineMetadataProvider);
    ref.invalidate(dayEntryItemsProvider);
    state = AsyncValue.data(await _load(id));
  }

  Future<void> clearReminderSnooze() async {
    final id = arg;
    await _repo.clearReminderSnooze(id);
    await ref.read(reminderOrchestratorProvider).syncEntryReminder(id);
    await ref.read(reminderEventEngineProvider).resyncActiveEventReminders();
    ref.invalidate(reminderEngineMetadataProvider);
    ref.invalidate(dayEntryItemsProvider);
    state = AsyncValue.data(await _load(id));
  }
}
