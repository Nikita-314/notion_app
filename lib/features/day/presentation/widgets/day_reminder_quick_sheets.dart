import 'package:flutter/material.dart';
import 'package:notion_app/domain/map/yandex_map_place_selection.dart';
import 'package:notion_app/domain/reminder/reminder_payload.dart';
import 'package:notion_app/domain/wifi/current_wifi_network_snapshot.dart';
import 'package:notion_app/domain/wifi/wifi_network_option.dart';
import 'package:notion_app/features/entry/presentation/widgets/geofence_reminder_editor_sheet.dart';
import 'package:notion_app/features/entry/presentation/widgets/wifi_reminder_picker_sheet.dart';

/// Inset geo editor from the top so it reads as a quick panel, not a wall.
Future<void> showDayGeofenceQuickSheet({
  required BuildContext context,
  required GeofenceReminderPayload initial,
  required Future<YandexMapPlaceSelection?> Function(
    BuildContext sheetContext,
    double initialLatitude,
    double initialLongitude,
    double initialRadiusMeters,
  ) onPickFromMap,
  required Future<void> Function(GeofenceReminderPayload v) onApply,
}) async {
  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (ctx) {
      final h = MediaQuery.sizeOf(ctx).height;
      return Padding(
        padding: EdgeInsets.only(top: h * 0.06),
        child: GeofenceReminderEditorSheet(
          initial: initial,
          onPickFromMap: (lat, lng, r) => onPickFromMap(ctx, lat, lng, r),
          onApply: (v) async {
            await onApply(v);
          },
        ),
      );
    },
  );
}

/// Same pattern for Wi‑Fi — reuses [WifiReminderPickerSheet] with headroom.
Future<void> showDayWifiQuickSheet({
  required BuildContext context,
  required WifiReminderPayload initial,
  required List<WifiNetworkOption> options,
  required CurrentWifiNetworkSnapshot wifiSnapshot,
  required Future<void> Function(WifiReminderPayload v) onApply,
}) async {
  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (ctx) {
      final h = MediaQuery.sizeOf(ctx).height;
      return Padding(
        padding: EdgeInsets.only(top: h * 0.06),
        child: WifiReminderPickerSheet(
          initial: initial,
          options: options,
          wifiSnapshot: wifiSnapshot,
          onApply: (v) async {
            await onApply(v);
          },
        ),
      );
    },
  );
}
