import 'package:notion_app/domain/map/map_picker_position_hint_kind.dart';

/// Result of resolving initial map camera (coordinates + optional UX hint).
class MapPickerResolvedCamera {
  const MapPickerResolvedCamera({
    required this.latitude,
    required this.longitude,
    required this.radiusMeters,
    this.hintKind = MapPickerPositionHintKind.none,
  });

  final double latitude;
  final double longitude;
  final double radiusMeters;

  /// Drives one subtle banner: saved place / device location / fallback / none.
  final MapPickerPositionHintKind hintKind;
}
