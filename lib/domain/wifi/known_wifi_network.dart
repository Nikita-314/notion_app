/// Recently used SSID row for Wi‑Fi reminder picker.
class KnownWifiNetwork {
  const KnownWifiNetwork({
    required this.ssid,
    required this.lastUsedAt,
  });

  final String ssid;
  final DateTime lastUsedAt;
}
