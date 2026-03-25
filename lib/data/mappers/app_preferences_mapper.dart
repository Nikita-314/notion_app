import 'package:notion_app/data/local/app_database.dart';
import 'package:notion_app/domain/preferences/app_user_preferences.dart';
import 'package:notion_app/domain/preferences/completed_row_style.dart';
import 'package:notion_app/domain/preferences/day_completed_list_mode.dart';
import 'package:notion_app/domain/preferences/day_list_density.dart';

AppUserPreferences mapAppPreferencesRow(AppPreferencesRow row) {
  return AppUserPreferences(
    morningMinutesFromMidnight: row.morningMinutesFromMidnight,
    afternoonMinutesFromMidnight: row.afternoonMinutesFromMidnight,
    eveningMinutesFromMidnight: row.eveningMinutesFromMidnight,
    completeOnNotificationAction: row.completeOnNotificationAction,
    dayCompletedMode: DayCompletedListMode.fromStorage(row.dayCompletedMode),
    completedRowStyle: CompletedRowStyle.fromStorage(row.completedRowStyle),
    groupCarriedSection: row.groupCarriedSection,
    dayListDensity: DayListDensity.fromStorage(row.dayListDensity),
    entryEditorSplitFields: row.entryEditorSplitFields,
    welcomeExperienceCompleted: row.welcomeExperienceCompleted,
    colorNormalArgb: row.colorNormalArgb,
    colorCompletedArgb: row.colorCompletedArgb,
    colorDeferredArgb: row.colorDeferredArgb,
    colorImportantArgb: row.colorImportantArgb,
    colorHardArgb: row.colorHardArgb,
  );
}
