import 'package:drift/drift.dart';

/// Recently chosen Wi‑Fi networks (SSID) for reminder picker UX.
@DataClassName('KnownWifiNetworkRow')
class KnownWifiNetworks extends Table {
  TextColumn get ssid => text()();

  DateTimeColumn get lastUsedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {ssid};
}
