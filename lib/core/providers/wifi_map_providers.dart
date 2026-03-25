import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notion_app/application/wifi/wifi_network_options_builder.dart';
import 'package:notion_app/core/providers/app_providers.dart';
import 'package:notion_app/data/wifi/network_info_current_wifi_network_source.dart';
import 'package:notion_app/domain/wifi/current_wifi_network_snapshot.dart';
import 'package:notion_app/domain/wifi/current_wifi_network_source.dart';
import 'package:notion_app/domain/wifi/known_wifi_network.dart';
import 'package:notion_app/application/map/map_picker_initial_camera_resolver.dart';
import 'package:notion_app/domain/wifi/wifi_network_option.dart';
import 'package:notion_app/map/journal_map_place_picker.dart';
import 'package:notion_app/map/router_yandex_map_place_picker.dart';

final currentWifiNetworkSourceProvider = Provider<CurrentWifiNetworkSource>(
  (_) => NetworkInfoCurrentWifiNetworkSource(),
);

final knownWifiNetworksProvider =
    FutureProvider.autoDispose<List<KnownWifiNetwork>>((ref) async {
  return ref.watch(journalRepositoryProvider).listRecentWifiNetworks(limit: 30);
});

final currentWifiNetworkSnapshotProvider =
    FutureProvider.autoDispose<CurrentWifiNetworkSnapshot>((ref) async {
  return ref.read(currentWifiNetworkSourceProvider).read();
});

final currentWifiSsidProvider = FutureProvider.autoDispose<String?>((ref) async {
  final s = await ref.watch(currentWifiNetworkSnapshotProvider.future);
  return s.ssid;
});

/// Deduplicated list: current (if any) first, then known by [KnownWifiNetwork.lastUsedAt].
final wifiNetworkOptionsProvider =
    FutureProvider.autoDispose<List<WifiNetworkOption>>((ref) async {
  final current = await ref.watch(currentWifiSsidProvider.future);
  final known = await ref.watch(knownWifiNetworksProvider.future);
  return WifiNetworkOptionsBuilder.build(
    currentSsid: current,
    known: known,
  );
});

final mapPickerInitialCameraResolverProvider =
    Provider<MapPickerInitialCameraResolver>(
  (_) => MapPickerInitialCameraResolver(),
);

final journalMapPlacePickerProvider = Provider<JournalMapPlacePicker>(
  (ref) => RouterYandexMapPlacePicker(
    resolver: ref.read(mapPickerInitialCameraResolverProvider),
  ),
);
