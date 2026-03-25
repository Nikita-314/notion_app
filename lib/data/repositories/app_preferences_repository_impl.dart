import 'package:drift/drift.dart';
import 'package:notion_app/data/local/app_database.dart';
import 'package:notion_app/data/local/app_preferences_table.dart';
import 'package:notion_app/data/mappers/app_preferences_mapper.dart';
import 'package:notion_app/domain/preferences/app_user_preferences.dart';
import 'package:notion_app/domain/repositories/app_preferences_repository.dart';

class AppPreferencesRepositoryImpl implements AppPreferencesRepository {
  AppPreferencesRepositoryImpl(this._db);

  final AppDatabase _db;

  @override
  Stream<AppUserPreferences> watchAppUserPreferences() {
    return (_db.select(_db.appPreferencesTable)
          ..where((t) => t.id.equals(kAppPreferencesSingletonId)))
        .watch()
        .map((rows) {
      if (rows.isEmpty) return AppUserPreferences.defaults;
      return mapAppPreferencesRow(rows.first);
    });
  }

  @override
  Future<AppUserPreferences> getCurrent() async {
    final row = await (_db.select(_db.appPreferencesTable)
          ..where((t) => t.id.equals(kAppPreferencesSingletonId)))
        .getSingleOrNull();
    if (row == null) return AppUserPreferences.defaults;
    return mapAppPreferencesRow(row);
  }

  @override
  Future<void> save(AppUserPreferences preferences) async {
    await (_db.update(_db.appPreferencesTable)
          ..where((t) => t.id.equals(kAppPreferencesSingletonId)))
        .write(
      AppPreferencesTableCompanion(
        morningMinutesFromMidnight: Value(preferences.morningMinutesFromMidnight),
        afternoonMinutesFromMidnight:
            Value(preferences.afternoonMinutesFromMidnight),
        eveningMinutesFromMidnight: Value(preferences.eveningMinutesFromMidnight),
        completeOnNotificationAction: Value(preferences.completeOnNotificationAction),
        dayCompletedMode: Value(preferences.dayCompletedMode.storageValue),
        completedRowStyle: Value(preferences.completedRowStyle.storageValue),
        groupCarriedSection: Value(preferences.groupCarriedSection),
        dayListDensity: Value(preferences.dayListDensity.storageValue),
        entryEditorSplitFields: Value(preferences.entryEditorSplitFields),
        welcomeExperienceCompleted: Value(preferences.welcomeExperienceCompleted),
        colorNormalArgb: Value(preferences.colorNormalArgb),
        colorCompletedArgb: Value(preferences.colorCompletedArgb),
        colorDeferredArgb: Value(preferences.colorDeferredArgb),
        colorImportantArgb: Value(preferences.colorImportantArgb),
        colorHardArgb: Value(preferences.colorHardArgb),
      ),
    );
  }
}
