import 'package:notion_app/domain/preferences/app_user_preferences.dart';

abstract class AppPreferencesRepository {
  Stream<AppUserPreferences> watchAppUserPreferences();

  Future<AppUserPreferences> getCurrent();

  Future<void> save(AppUserPreferences preferences);
}
