import 'package:flutter/material.dart';
import 'package:notion_app/domain/map/map_picker_location_strategy.dart';
import 'package:notion_app/domain/map/yandex_map_place_selection.dart';
import 'package:notion_app/map/yandex_map_place_picker_contract.dart';

/// Backward-compatible names for call sites that used `JournalMap*` before the
/// Yandex-oriented contract was introduced.
typedef JournalMapPlacePicker = YandexMapPlacePickerContract;
typedef JournalMapPickedPlace = YandexMapPlaceSelection;

/// Stub until Yandex MapKit picker is integrated (returns null).
class PlaceholderJournalMapPlacePicker implements JournalMapPlacePicker {
  @override
  Future<YandexMapPlaceSelection?> pickPlace(
    BuildContext context, {
    required double initialLatitude,
    required double initialLongitude,
    required double initialRadiusMeters,
    MapPickerLocationStrategy locationStrategy =
        MapPickerLocationStrategy.useSavedGeofenceCoordinates,
  }) async {
    return null;
  }
}
