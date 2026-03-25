import 'package:notion_app/domain/wifi/saved_wifi_place.dart';

/// Local persistence for named Wi‑Fi “places” (SSID remains source of truth).
abstract class SavedWifiPlacesRepository {
  Stream<List<SavedWifiPlace>> watchAll();

  Future<void> upsert(SavedWifiPlace place);

  /// New place with generated id (same semantics as previous [SavedWifiPlacesNotifier.addPlace]).
  Future<void> addPlace({
    required String label,
    required String ssid,
  });

  Future<void> delete(String id);
}
