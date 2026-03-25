/// Single selectable row in Wi‑Fi reminder picker (current connection or history).
enum WifiNetworkOptionKind {
  /// Device-reported active network (when platform layer exposes SSID).
  current,

  /// Previously chosen networks from local store, ordered by recency.
  recent,
}

class WifiNetworkOption {
  const WifiNetworkOption({
    required this.ssid,
    required this.kind,
    this.lastUsedAt,
  });

  final String ssid;
  final WifiNetworkOptionKind kind;
  final DateTime? lastUsedAt;

  /// Stable label for list tiles (SSID is the canonical key).
  String get displayLabel => ssid.trim().isEmpty ? '—' : ssid.trim();

  /// Secondary line: "Сейчас" / relative time for recent.
  String? get subtitleRu {
    switch (kind) {
      case WifiNetworkOptionKind.current:
        return 'Сейчас подключено';
      case WifiNetworkOptionKind.recent:
        if (lastUsedAt == null) return 'Ранее выбирали';
        return 'Ранее · ${_formatShort(lastUsedAt!)}';
    }
  }

  static String _formatShort(DateTime t) {
    final d = t.toLocal();
    return '${d.day.toString().padLeft(2, '0')}.${d.month.toString().padLeft(2, '0')}';
  }
}
