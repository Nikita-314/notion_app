import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notion_app/core/providers/app_providers.dart';
import 'package:notion_app/data/repositories/app_preferences_repository_impl.dart';
import 'package:notion_app/domain/preferences/app_user_preferences.dart';
import 'package:notion_app/domain/repositories/app_preferences_repository.dart';

final appPreferencesRepositoryProvider = Provider<AppPreferencesRepository>((ref) {
  return AppPreferencesRepositoryImpl(ref.watch(appDatabaseProvider));
});

final appUserPreferencesProvider = StreamProvider<AppUserPreferences>((ref) {
  return ref.watch(appPreferencesRepositoryProvider).watchAppUserPreferences();
});
