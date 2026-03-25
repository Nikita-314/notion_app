import 'package:drift/drift.dart';
import 'package:notion_app/data/local/journal_entries_table.dart';

/// Temporary override: when active, date/time local notification fires at [until]
/// instead of the time encoded in [ReminderRule]. Base payload stays unchanged.
@DataClassName('ReminderSnoozeRow')
class ReminderSnoozes extends Table {
  TextColumn get entryId => text().references(
        JournalEntries,
        #id,
        onDelete: KeyAction.cascade,
      )();

  /// Wall-clock instant when the snoozed notification should fire (stored UTC).
  DateTimeColumn get untilUtc => dateTime()();

  /// Optional analytics / UI: which preset created this row.
  IntColumn get presetKind => integer().nullable()();

  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {entryId};
}
