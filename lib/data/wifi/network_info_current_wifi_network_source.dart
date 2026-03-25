import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:network_info_plus/network_info_plus.dart';
import 'package:notion_app/domain/wifi/current_wifi_network_snapshot.dart';
import 'package:notion_app/domain/wifi/current_wifi_network_source.dart';
import 'package:permission_handler/permission_handler.dart';

/// Production Wi‑Fi SSID via [network_info_plus] + runtime permissions.
///
/// **Android:** On API 29+, reading SSID typically requires location permission
/// (and the user must have location enabled). Android 13+ may use
/// [Permission.nearbyWifiDevices] for non-location use cases; we still request
/// location when needed for broad device coverage.
///
/// **iOS:** SSID is often unavailable without the Access WiFi Information capability
/// and special entitlements; expect frequent `null` — UI should show [unavailableHintRu].
class NetworkInfoCurrentWifiNetworkSource implements CurrentWifiNetworkSource {
  NetworkInfoCurrentWifiNetworkSource({
    NetworkInfo? networkInfo,
    Connectivity? connectivity,
  })  : _networkInfo = networkInfo ?? NetworkInfo(),
        _connectivity = connectivity ?? Connectivity();

  final NetworkInfo _networkInfo;
  final Connectivity _connectivity;

  @override
  Future<CurrentWifiNetworkSnapshot> read() async {
    try {
      final results = await _connectivity.checkConnectivity();
      final onWifi = results.contains(ConnectivityResult.wifi);
      if (!onWifi) {
        return const CurrentWifiNetworkSnapshot(
          unavailableHintRu:
              'Нет активного Wi‑Fi. Подключитесь к сети или введите SSID вручную.',
        );
      }

      if (Platform.isAndroid) {
        final loc = await Permission.locationWhenInUse.status;
        if (!loc.isGranted) {
          final req = await Permission.locationWhenInUse.request();
          if (!req.isGranted) {
            return const CurrentWifiNetworkSnapshot(
              unavailableHintRu:
                  'Без разрешения на геолокацию Android не отдаёт имя Wi‑Fi. Можно ввести SSID вручную.',
            );
          }
        }
      } else if (Platform.isIOS) {
        final loc = await Permission.locationWhenInUse.status;
        if (!loc.isGranted) {
          final req = await Permission.locationWhenInUse.request();
          if (!req.isGranted) {
            return const CurrentWifiNetworkSnapshot(
              unavailableHintRu:
                  'Разрешите геолокацию, чтобы система могла сообщить имя сети (если это доступно).',
            );
          }
        }
      }

      final raw = await _networkInfo.getWifiName();
      final ssid = _normalizeSsid(raw);
      if (ssid != null) {
        return CurrentWifiNetworkSnapshot(ssid: ssid);
      }

      return CurrentWifiNetworkSnapshot(
        unavailableHintRu: Platform.isIOS
            ? 'Имя Wi‑Fi на iOS часто скрыто системой. Введите SSID вручную или выберите из недавних.'
            : 'Не удалось прочитать имя сети. Проверьте Wi‑Fi и разрешения, либо введите SSID вручную.',
      );
    } catch (_) {
      return const CurrentWifiNetworkSnapshot(
        unavailableHintRu:
            'Не удалось определить сеть. Попробуйте ещё раз или введите SSID вручную.',
      );
    }
  }

  static String? _normalizeSsid(String? raw) {
    if (raw == null) return null;
    var s = raw.trim();
    if (s.length >= 2 && s.startsWith('"') && s.endsWith('"')) {
      s = s.substring(1, s.length - 1);
    }
    if (s.isEmpty) return null;
    final lower = s.toLowerCase();
    if (lower == '<unknown ssid>' ||
        lower == 'null' ||
        lower == 'unknown' ||
        lower == 'error') {
      return null;
    }
    return s;
  }
}
