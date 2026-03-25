import 'package:notion_app/domain/wifi/current_wifi_network_snapshot.dart';

/// Abstract source for the currently connected Wi‑Fi network (SSID).
///
/// Implementations use platform APIs; UI must never call channels directly.
abstract class CurrentWifiNetworkSource {
  /// Reads SSID and optional UX hint when the name cannot be resolved.
  Future<CurrentWifiNetworkSnapshot> read();
}
