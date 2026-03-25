import 'package:uuid/uuid.dart';

/// User-named Wi‑Fi preset — [ssid] is the technical key; [label] is shown in UI.
class SavedWifiPlace {
  const SavedWifiPlace({
    required this.id,
    required this.label,
    required this.ssid,
  });

  final String id;
  final String label;
  final String ssid;

  Map<String, dynamic> toJson() => {
        'id': id,
        'label': label,
        'ssid': ssid,
      };

  factory SavedWifiPlace.fromJson(Map<String, dynamic> m) {
    final rawLabel = (m['label'] as String?)?.trim() ?? '';
    return SavedWifiPlace(
      id: m['id'] as String? ?? const Uuid().v4(),
      label: rawLabel.isEmpty ? 'Сеть' : rawLabel,
      ssid: (m['ssid'] as String).trim(),
    );
  }
}
