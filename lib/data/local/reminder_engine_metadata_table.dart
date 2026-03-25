import 'package:drift/drift.dart';

@DataClassName('ReminderEngineMetadataRow')
class ReminderEngineMetadataTable extends Table {
  TextColumn get id => text()();

  DateTimeColumn get lastAndroidBootRescheduleUtc => dateTime().nullable()();

  DateTimeColumn get lastForegroundRecoveryUtc => dateTime().nullable()();

  BoolColumn get monitoringGapDetected =>
      boolean().withDefault(const Constant(false))();

  TextColumn get monitoringGapNoteRu => text().nullable()();

  IntColumn get nativeGeofenceSlotsRegistered =>
      integer().withDefault(const Constant(0))();

  TextColumn get lastLifecycleRecoveryReason => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
