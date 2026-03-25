import 'package:uuid/uuid.dart';

/// User-saved label for a geofence point — reusable without opening the map.
class SavedGeofencePlace {
  const SavedGeofencePlace({
    required this.id,
    required this.label,
    required this.latitude,
    required this.longitude,
    required this.radiusMeters,
    this.addressLine,
  });

  final String id;
  final String label;
  final double latitude;
  final double longitude;
  final double radiusMeters;
  final String? addressLine;

  Map<String, dynamic> toJson() => {
        'id': id,
        'label': label,
        'lat': latitude,
        'lng': longitude,
        'radiusM': radiusMeters,
        if (addressLine != null && addressLine!.isNotEmpty) 'address': addressLine,
      };

  factory SavedGeofencePlace.fromJson(Map<String, dynamic> m) {
    final id = m['id'] as String? ?? const Uuid().v4();
    final rawLabel = (m['label'] as String?)?.trim() ?? '';
    return SavedGeofencePlace(
      id: id,
      label: rawLabel.isEmpty ? 'Место' : rawLabel,
      latitude: (m['lat'] as num).toDouble(),
      longitude: (m['lng'] as num).toDouble(),
      radiusMeters: (m['radiusM'] as num).toDouble(),
      addressLine: m['address'] as String?,
    );
  }
}
