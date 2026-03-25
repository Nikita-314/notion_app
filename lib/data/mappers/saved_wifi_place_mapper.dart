import 'package:notion_app/data/local/app_database.dart';
import 'package:notion_app/domain/wifi/saved_wifi_place.dart';

SavedWifiPlace mapSavedWifiPlaceRow(SavedWifiPlaceRow row) {
  return SavedWifiPlace(
    id: row.id,
    label: row.label,
    ssid: row.ssid,
  );
}
