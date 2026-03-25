import 'package:drift/drift.dart';

/// User-named Wi‑Fi presets; [ssid] is the technical key for reminders.
@DataClassName('SavedWifiPlaceRow')
class SavedWifiPlaces extends Table {
  TextColumn get id => text()();

  TextColumn get label => text()();

  TextColumn get ssid => text()();

  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
