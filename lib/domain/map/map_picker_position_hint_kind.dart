/// Why the map opened where it did — drives a single delicate hint line on the picker.
enum MapPickerPositionHintKind {
  /// No contextual banner (should be rare; router defaults).
  none,

  /// Editing an already chosen / saved geofence for this entry.
  savedPlace,

  /// [MapPickerLocationStrategy.preferDeviceLocation] and GPS succeeded.
  deviceLocation,

  /// GPS unavailable — safe fallback coordinates.
  locationUnavailable,
}

extension MapPickerPositionHintKindRu on MapPickerPositionHintKind {
  /// Short, non-technical copy for the banner (null => do not show).
  String? get shortMessageRu {
    switch (this) {
      case MapPickerPositionHintKind.none:
        return null;
      case MapPickerPositionHintKind.savedPlace:
        return 'Текущее место записи';
      case MapPickerPositionHintKind.deviceLocation:
        return 'Карта открыта рядом с вами';
      case MapPickerPositionHintKind.locationUnavailable:
        return 'Не удалось определить текущее местоположение — выберите точку вручную.';
    }
  }
}
