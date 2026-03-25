import 'package:drift/drift.dart';
import 'package:notion_app/data/local/journal_entries_table.dart';

@DataClassName('ReminderRuleRow')
class ReminderRules extends Table {
  TextColumn get id => text()();
  TextColumn get entryId => text().references(
        JournalEntries,
        #id,
        onDelete: KeyAction.cascade,
      )();
  IntColumn get kind => integer()();
  TextColumn get payloadJson => text()();
  BoolColumn get isEnabled => boolean().withDefault(const Constant(true))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
