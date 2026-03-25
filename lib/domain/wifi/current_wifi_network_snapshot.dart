/// Result of reading the active Wi‑Fi connection on the device.
///
/// [ssid] may be `null` when unavailable, denied, not on Wi‑Fi, or restricted by OS.
class CurrentWifiNetworkSnapshot {
  const CurrentWifiNetworkSnapshot({
    this.ssid,
    this.unavailableHintRu,
  });

  /// Normalized SSID, or `null` if not available.
  final String? ssid;

  /// When [ssid] is null, optional short explanation for premium UX (RU).
  final String? unavailableHintRu;
}
