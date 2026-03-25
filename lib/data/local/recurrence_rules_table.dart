import 'package:drift/drift.dart';
import 'package:notion_app/data/local/journal_entries_table.dart';

@DataClassName('RecurrenceRuleRow')
class RecurrenceRules extends Table {
  TextColumn get id => text()();
  TextColumn get templateEntryId => text().references(
        JournalEntries,
        #id,
        onDelete: KeyAction.cascade,
      ).unique()();
  IntColumn get frequency => integer()();
  IntColumn get interval => integer().withDefault(const Constant(1))();
  IntColumn get byWeekdayMask => integer().nullable()();
  IntColumn get monthDay => integer().nullable()();
  IntColumn get endAfterCount => integer().nullable()();
  DateTimeColumn get endOnDate => dateTime().nullable()();
  TextColumn get extraJson => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
