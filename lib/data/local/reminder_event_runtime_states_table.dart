import 'package:drift/drift.dart';
import 'package:notion_app/data/local/journal_entries_table.dart';

@DataClassName('ReminderEventRuntimeStateRow')
class ReminderEventRuntimeStates extends Table {
  /// Material journal entry owning the reminder rule.
  TextColumn get entryId => text().references(
        JournalEntries,
        #id,
        onDelete: KeyAction.cascade,
      )();

  /// Last known: device is on target SSID (matches reminder).
  BoolColumn get wifiOnTarget => boolean().nullable()();

  /// `connect` | `disconnect` while grace window is open.
  TextColumn get wifiPendingKind => text().nullable()();

  DateTimeColumn get wifiPendingDeadlineUtc => dateTime().nullable()();
  DateTimeColumn get wifiLastFiredAtUtc => dateTime().nullable()();

  /// Last known: inside geofence circle.
  BoolColumn get geoInside => boolean().nullable()();

  /// `enter` | `exit` while debounce window is open.
  TextColumn get geoPendingKind => text().nullable()();

  DateTimeColumn get geoPendingDeadlineUtc => dateTime().nullable()();
  DateTimeColumn get geoLastFiredAtUtc => dateTime().nullable()();

  DateTimeColumn get updatedAtUtc => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {entryId};
}
