import 'package:notion_app/domain/wifi/current_wifi_network_snapshot.dart';
import 'package:notion_app/domain/wifi/current_wifi_network_source.dart';

/// Fallback when no platform implementation is registered.
class PlaceholderCurrentWifiNetworkSource implements CurrentWifiNetworkSource {
  @override
  Future<CurrentWifiNetworkSnapshot> read() async =>
      const CurrentWifiNetworkSnapshot();
}
