import 'package:drift/drift.dart';
import 'package:notion_app/data/local/app_database.dart';
import 'package:notion_app/data/mappers/saved_wifi_place_mapper.dart';
import 'package:notion_app/domain/repositories/saved_wifi_places_repository.dart';
import 'package:notion_app/domain/wifi/saved_wifi_place.dart';
import 'package:uuid/uuid.dart';

class SavedWifiPlacesRepositoryImpl implements SavedWifiPlacesRepository {
  SavedWifiPlacesRepositoryImpl(this._db);

  final AppDatabase _db;

  @override
  Stream<List<SavedWifiPlace>> watchAll() {
    return (_db.select(_db.savedWifiPlaces)
          ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]))
        .watch()
        .map((rows) => rows.map(mapSavedWifiPlaceRow).toList());
  }

  @override
  Future<void> upsert(SavedWifiPlace place) async {
    final existing = await (_db.select(_db.savedWifiPlaces)
          ..where((t) => t.id.equals(place.id)))
        .getSingleOrNull();
    await _db.into(_db.savedWifiPlaces).insert(
          SavedWifiPlacesCompanion.insert(
            id: place.id,
            label: place.label,
            ssid: place.ssid,
            createdAt: existing?.createdAt ?? DateTime.now(),
          ),
          mode: InsertMode.insertOrReplace,
        );
  }

  @override
  Future<void> addPlace({
    required String label,
    required String ssid,
  }) async {
    final trimmed = ssid.trim();
    if (trimmed.isEmpty) return;
    final place = SavedWifiPlace(
      id: const Uuid().v4(),
      label: label.trim().isEmpty ? trimmed : label.trim(),
      ssid: trimmed,
    );
    await upsert(place);
  }

  @override
  Future<void> delete(String id) async {
    await (_db.delete(_db.savedWifiPlaces)..where((t) => t.id.equals(id))).go();
  }
}
