import 'package:flutter/material.dart';
import 'package:notion_app/domain/map/map_picker_location_strategy.dart';
import 'package:notion_app/domain/map/yandex_map_place_selection.dart';

/// Map-based place selection — **Yandex MapKit** in production (not Google Maps).
///
/// Implementations may open a full-screen route or embedded view; call sites only
/// depend on this contract + [YandexMapPlaceSelection].
abstract class YandexMapPlacePickerContract {
  Future<YandexMapPlaceSelection?> pickPlace(
    BuildContext context, {
    required double initialLatitude,
    required double initialLongitude,
    required double initialRadiusMeters,
    MapPickerLocationStrategy locationStrategy =
        MapPickerLocationStrategy.useSavedGeofenceCoordinates,
  });
}
