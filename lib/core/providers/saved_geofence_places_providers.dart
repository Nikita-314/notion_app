import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notion_app/application/map/saved_geofence_places_store.dart';
import 'package:notion_app/domain/map/saved_geofence_place.dart';
import 'package:uuid/uuid.dart';

final savedGeofencePlacesProvider =
    AsyncNotifierProvider<SavedGeofencePlacesNotifier, List<SavedGeofencePlace>>(
  SavedGeofencePlacesNotifier.new,
);

class SavedGeofencePlacesNotifier extends AsyncNotifier<List<SavedGeofencePlace>> {
  @override
  Future<List<SavedGeofencePlace>> build() async {
    return SavedGeofencePlacesStore.instance.loadAll();
  }

  Future<void> upsert(SavedGeofencePlace place) async {
    final cur = await future;
    final next = [...cur.where((e) => e.id != place.id), place];
    await SavedGeofencePlacesStore.instance.replaceAll(next);
    state = AsyncValue.data(next);
  }

  Future<void> addFromCurrent({
    required String label,
    required double latitude,
    required double longitude,
    required double radiusMeters,
    String? addressLine,
  }) async {
    final place = SavedGeofencePlace(
      id: const Uuid().v4(),
      label: label.trim().isEmpty ? 'Место' : label.trim(),
      latitude: latitude,
      longitude: longitude,
      radiusMeters: radiusMeters,
      addressLine: addressLine,
    );
    await upsert(place);
  }

  Future<void> remove(String id) async {
    final cur = await future;
    final next = cur.where((e) => e.id != id).toList();
    await SavedGeofencePlacesStore.instance.replaceAll(next);
    state = AsyncValue.data(next);
  }
}
