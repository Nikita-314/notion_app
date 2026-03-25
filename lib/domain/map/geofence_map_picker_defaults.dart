import 'package:notion_app/domain/map/map_picker_location_strategy.dart';
import 'package:notion_app/domain/reminder/reminder_payload.dart';

/// Shared defaults for new geofence drafts (must match [EntryEditorNotifier] geofence template).
abstract final class GeofenceMapPickerDefaults {
  static const double defaultLatitude = 55.7558;
  static const double defaultLongitude = 37.6173;
  static const int defaultRadiusMeters = 150;
  static const String defaultPlaceLabel = 'Место';

  /// True when coordinates/label/radius still match the built-in “new geofence” template.
  static bool isDraftDefaultTemplate(GeofenceReminderPayload p) {
    return (p.latitude - defaultLatitude).abs() < 0.00015 &&
        (p.longitude - defaultLongitude).abs() < 0.00015 &&
        p.radiusMeters.round() == defaultRadiusMeters &&
        p.placeLabel.trim() == defaultPlaceLabel;
  }

  /// Entry editor: use saved point when persisted or user changed the draft away from template.
  static MapPickerLocationStrategy strategyForEntryEditor({
    required bool hasPersistedGeofenceReminder,
    required GeofenceReminderPayload form,
  }) {
    if (hasPersistedGeofenceReminder || !isDraftDefaultTemplate(form)) {
      return MapPickerLocationStrategy.useSavedGeofenceCoordinates;
    }
    return MapPickerLocationStrategy.preferDeviceLocation;
  }
}
