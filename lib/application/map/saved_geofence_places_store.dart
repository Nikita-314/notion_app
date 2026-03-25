import 'dart:convert';
import 'dart:io';

import 'package:notion_app/domain/map/saved_geofence_place.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Local JSON list of saved geofence presets (foundation — no server sync yet).
class SavedGeofencePlacesStore {
  SavedGeofencePlacesStore._();
  static final SavedGeofencePlacesStore instance = SavedGeofencePlacesStore._();

  static const _fileName = 'saved_geofence_places.json';

  Future<File> _file() async {
    final dir = await getApplicationDocumentsDirectory();
    return File(p.join(dir.path, _fileName));
  }

  Future<List<SavedGeofencePlace>> loadAll() async {
    try {
      final f = await _file();
      if (!await f.exists()) return [];
      final text = await f.readAsString();
      if (text.trim().isEmpty) return [];
      final list = jsonDecode(text) as List<dynamic>;
      return list
          .map((e) => SavedGeofencePlace.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> replaceAll(List<SavedGeofencePlace> places) async {
    final f = await _file();
    final encoder = JsonEncoder.withIndent('  ');
    await f.writeAsString(encoder.convert(places.map((e) => e.toJson()).toList()));
  }
}
