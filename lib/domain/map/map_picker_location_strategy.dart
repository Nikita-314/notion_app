/// How the map picker chooses its initial camera before opening.
enum MapPickerLocationStrategy {
  /// Center on [form] coordinates (saved geofence or user-edited draft).
  useSavedGeofenceCoordinates,

  /// Prefer current device position; on failure use a safe fallback + hint.
  preferDeviceLocation,
}
