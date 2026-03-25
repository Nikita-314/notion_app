import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notion_app/core/providers/app_providers.dart';
import 'package:notion_app/data/repositories/saved_wifi_places_repository_impl.dart';
import 'package:notion_app/domain/repositories/saved_wifi_places_repository.dart';
import 'package:notion_app/domain/wifi/saved_wifi_place.dart';

final savedWifiPlacesRepositoryProvider =
    Provider<SavedWifiPlacesRepository>((ref) {
  return SavedWifiPlacesRepositoryImpl(ref.watch(appDatabaseProvider));
});

/// Ordered list of user-named Wi‑Fi places (backed by Drift).
final savedWifiPlacesProvider = StreamProvider<List<SavedWifiPlace>>((ref) {
  return ref.watch(savedWifiPlacesRepositoryProvider).watchAll();
});
