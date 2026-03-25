import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notion_app/core/providers/app_providers.dart';
import 'package:notion_app/core/providers/reminder_providers.dart';
import 'package:notion_app/core/providers/wifi_map_providers.dart';
import 'package:notion_app/core/utils/day_key.dart';
import 'package:notion_app/data/mappers/reminder_payload_codec.dart';
import 'package:notion_app/domain/enums/reminder_rule_kind.dart';
import 'package:notion_app/domain/map/map_picker_location_strategy.dart';
import 'package:notion_app/domain/reminder/reminder_payload.dart';
import 'package:notion_app/features/day/application/day_entries_notifier.dart';
import 'package:notion_app/features/day/presentation/widgets/day_reminder_quick_sheets.dart';
import 'package:notion_app/features/day/presentation/widgets/premium_time_wheel_sheet.dart';

/// Persist reminder from DayScreen and refresh schedulers + list.
Future<void> persistDayReminderPayload(
  WidgetRef ref,
  String entryId,
  ReminderPayload payload,
) async {
  await ref.read(journalRepositoryProvider).setEntryReminder(
        entryId: entryId,
        payload: payload,
      );
  await ref.read(reminderOrchestratorProvider).syncEntryReminder(entryId);
  await ref.read(reminderEventEngineProvider).resyncActiveEventReminders();
  ref.invalidate(dayEntryItemsProvider);
  ref.invalidate(reminderEngineMetadataProvider);
}

Future<ReminderPayload?> _loadEnabledPayload(String entryId, WidgetRef ref) async {
  final rule = await ref.read(journalRepositoryProvider).getPrimaryReminderRule(entryId);
  if (rule == null || !rule.isEnabled) return null;
  return ReminderPayloadCodec.decode(rule.payloadJson);
}

/// Date/time reminder — premium wheel sheet (hours left, minutes right).
Future<void> openDayReminderTimeEdit({
  required BuildContext context,
  required WidgetRef ref,
  required String entryId,
}) async {
  final payload = await _loadEnabledPayload(entryId, ref);
  if (payload is! DateTimeReminderPayload || !context.mounted) return;
  final dateKey = payload.dateKey;
  final initialDate =
      dateKey.isEmpty ? DateTime.now() : dateFromDayKey(dateKey);
  await showPremiumTimeWheelSheet(
    context: context,
    initialDate: initialDate,
    initialMinutesFromMidnight: payload.minutesFromMidnight,
    onApply: (dk, mins) async {
      await persistDayReminderPayload(
        ref,
        entryId,
        DateTimeReminderPayload(
          dateKey: dk,
          minutesFromMidnight: mins,
        ),
      );
    },
  );
}

/// Geofence — quick sheet (inset from top) + same map / apply flow as editor.
Future<void> openDayReminderGeofenceEdit({
  required BuildContext context,
  required WidgetRef ref,
  required String entryId,
}) async {
  final payload = await _loadEnabledPayload(entryId, ref);
  if (payload is! GeofenceReminderPayload || !context.mounted) return;
  await showDayGeofenceQuickSheet(
    context: context,
    initial: payload,
    onPickFromMap: (sheetContext, lat, lng, r) async {
      final picker = ref.read(journalMapPlacePickerProvider);
      return picker.pickPlace(
        sheetContext,
        initialLatitude: lat,
        initialLongitude: lng,
        initialRadiusMeters: r,
        locationStrategy: MapPickerLocationStrategy.useSavedGeofenceCoordinates,
      );
    },
    onApply: (v) async {
      await persistDayReminderPayload(ref, entryId, v);
      if (context.mounted) Navigator.of(context).pop();
    },
  );
}

/// Wi‑Fi — quick sheet with networks + grace / triggers.
Future<void> openDayReminderWifiEdit({
  required BuildContext context,
  required WidgetRef ref,
  required String entryId,
}) async {
  final payload = await _loadEnabledPayload(entryId, ref);
  if (payload is! WifiReminderPayload || !context.mounted) return;
  ref.invalidate(currentWifiNetworkSnapshotProvider);
  ref.invalidate(wifiNetworkOptionsProvider);
  final snapshot = await ref.read(currentWifiNetworkSnapshotProvider.future);
  final options = await ref.read(wifiNetworkOptionsProvider.future);
  if (!context.mounted) return;
  await showDayWifiQuickSheet(
    context: context,
    initial: payload,
    options: options,
    wifiSnapshot: snapshot,
    onApply: (v) async {
      await persistDayReminderPayload(ref, entryId, v);
      ref.invalidate(knownWifiNetworksProvider);
      ref.invalidate(wifiNetworkOptionsProvider);
      ref.invalidate(currentWifiNetworkSnapshotProvider);
      if (context.mounted) Navigator.of(context).pop();
    },
  );
}

/// Dispatches by [kind] — use when you only have the enum (e.g. from DayEntryTile).
Future<void> openDayReminderQuickEditForKind({
  required BuildContext context,
  required WidgetRef ref,
  required String entryId,
  required ReminderRuleKind kind,
}) async {
  switch (kind) {
    case ReminderRuleKind.dateTime:
      await openDayReminderTimeEdit(
        context: context,
        ref: ref,
        entryId: entryId,
      );
    case ReminderRuleKind.geofence:
      await openDayReminderGeofenceEdit(
        context: context,
        ref: ref,
        entryId: entryId,
      );
    case ReminderRuleKind.wifi:
      await openDayReminderWifiEdit(
        context: context,
        ref: ref,
        entryId: entryId,
      );
  }
}
