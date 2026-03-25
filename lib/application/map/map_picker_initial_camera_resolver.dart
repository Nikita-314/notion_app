import 'dart:async';

import 'package:geolocator/geolocator.dart';
import 'package:notion_app/domain/map/geofence_map_picker_defaults.dart';
import 'package:notion_app/domain/map/map_picker_location_strategy.dart';
import 'package:notion_app/domain/map/map_picker_position_hint_kind.dart';
import 'package:notion_app/domain/map/map_picker_resolved_camera.dart';

/// Resolves initial map camera: saved coordinates, device GPS, or safe fallback + hint.
class MapPickerInitialCameraResolver {
  static const _gpsTimeout = Duration(seconds: 12);

  Future<MapPickerResolvedCamera> resolve({
    required MapPickerLocationStrategy strategy,
    required double formLatitude,
    required double formLongitude,
    required double formRadiusMeters,
  }) async {
    final radius = formRadiusMeters.clamp(20.0, 2000.0);
    if (strategy == MapPickerLocationStrategy.useSavedGeofenceCoordinates) {
      return MapPickerResolvedCamera(
        latitude: formLatitude,
        longitude: formLongitude,
        radiusMeters: radius,
        hintKind: MapPickerPositionHintKind.savedPlace,
      );
    }

    final pos = await _tryCurrentPosition();
    if (pos != null) {
      return MapPickerResolvedCamera(
        latitude: pos.latitude,
        longitude: pos.longitude,
        radiusMeters: radius,
        hintKind: MapPickerPositionHintKind.deviceLocation,
      );
    }

    return MapPickerResolvedCamera(
      latitude: GeofenceMapPickerDefaults.defaultLatitude,
      longitude: GeofenceMapPickerDefaults.defaultLongitude,
      radiusMeters: radius,
      hintKind: MapPickerPositionHintKind.locationUnavailable,
    );
  }

  Future<Position?> _tryCurrentPosition() async {
    try {
      var perm = await Geolocator.checkPermission();
      if (perm == LocationPermission.denied) {
        perm = await Geolocator.requestPermission();
      }
      if (perm == LocationPermission.denied ||
          perm == LocationPermission.deniedForever) {
        return null;
      }
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return null;
      }
      return await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.medium,
        ),
      ).timeout(_gpsTimeout);
    } on TimeoutException {
      return null;
    } catch (_) {
      return null;
    }
  }
}
