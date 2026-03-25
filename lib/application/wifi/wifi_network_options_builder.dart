import 'package:notion_app/domain/wifi/known_wifi_network.dart';
import 'package:notion_app/domain/wifi/wifi_network_option.dart';

/// Builds a deduplicated, sorted list for the Wi‑Fi picker UI.
///
/// Order: current (if any) first, then recent by [KnownWifiNetwork.lastUsedAt] desc.
/// If current SSID equals a known row, the known row is skipped (no duplicate tiles).
abstract final class WifiNetworkOptionsBuilder {
  static List<WifiNetworkOption> build({
    required String? currentSsid,
    required List<KnownWifiNetwork> known,
  }) {
    final current = currentSsid?.trim();
    final seen = <String>{};
    final out = <WifiNetworkOption>[];

    void takeUnique(String raw, WifiNetworkOptionKind kind, DateTime? last) {
      final s = raw.trim();
      if (s.isEmpty) return;
      if (seen.contains(s)) return;
      seen.add(s);
      out.add(
        WifiNetworkOption(
          ssid: s,
          kind: kind,
          lastUsedAt: last,
        ),
      );
    }

    if (current != null && current.isNotEmpty) {
      takeUnique(current, WifiNetworkOptionKind.current, null);
    }

    final sorted = [...known]..sort((a, b) => b.lastUsedAt.compareTo(a.lastUsedAt));
    for (final row in sorted) {
      final s = row.ssid.trim();
      if (current != null && s == current) continue;
      takeUnique(s, WifiNetworkOptionKind.recent, row.lastUsedAt);
    }

    return out;
  }
}
