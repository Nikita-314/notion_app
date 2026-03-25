/// Result of picking a geofence anchor on a map (future Yandex MapKit flow).
///
/// Core editor stays agnostic of SDK; only this DTO crosses the boundary.
class YandexMapPlaceSelection {
  const YandexMapPlaceSelection({
    required this.latitude,
    required this.longitude,
    required this.radiusMeters,
    this.placeLabel,
    this.addressLine,
    this.previewPayloadJson,
  });

  final double latitude;
  final double longitude;
  final double radiusMeters;
  final String? placeLabel;
  final String? addressLine;

  /// Optional thumbnail URI / serialized preview for sync (not used yet).
  final String? previewPayloadJson;
}
