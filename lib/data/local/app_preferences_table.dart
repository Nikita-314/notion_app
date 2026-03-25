import 'package:drift/drift.dart';

/// Singleton user preferences row (`id` = [kAppPreferencesSingletonId]).
@DataClassName('AppPreferencesRow')
class AppPreferencesTable extends Table {
  TextColumn get id => text()();

  /// Minutes from midnight for «утро» snooze slot.
  IntColumn get morningMinutesFromMidnight =>
      integer().withDefault(const Constant(540))();

  IntColumn get afternoonMinutesFromMidnight =>
      integer().withDefault(const Constant(840))();

  IntColumn get eveningMinutesFromMidnight =>
      integer().withDefault(const Constant(1140))();

  BoolColumn get completeOnNotificationAction =>
      boolean().withDefault(const Constant(true))();

  /// 0 = mixed, 1 = completed at bottom, 2 = hide completed.
  IntColumn get dayCompletedMode => integer().withDefault(const Constant(0))();

  /// 0 = strikethrough + muted ink, 1 = soft status tint.
  IntColumn get completedRowStyle =>
      integer().withDefault(const Constant(0))();

  BoolColumn get groupCarriedSection =>
      boolean().withDefault(const Constant(true))();

  /// 0 = comfortable, 1 = compact.
  IntColumn get dayListDensity => integer().withDefault(const Constant(0))();

  IntColumn get colorNormalArgb => integer().nullable()();
  IntColumn get colorCompletedArgb => integer().nullable()();
  IntColumn get colorDeferredArgb => integer().nullable()();
  IntColumn get colorImportantArgb => integer().nullable()();
  IntColumn get colorHardArgb => integer().nullable()();

  /// First-run welcome sheet dismissed (new installs start `false`; upgrades backfilled `true`).
  BoolColumn get welcomeExperienceCompleted =>
      boolean().withDefault(const Constant(false))();

  /// When `false`, entry editor shows one multiline field (first line = title); when `true`, separate title + notes.
  BoolColumn get entryEditorSplitFields =>
      boolean().withDefault(const Constant(false))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

const String kAppPreferencesSingletonId = 'singleton';
