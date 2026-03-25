import 'package:drift/drift.dart';
import 'package:notion_app/data/local/journal_entries_table.dart';

@DataClassName('ChecklistItemRow')
class ChecklistItems extends Table {
  TextColumn get id => text()();
  TextColumn get entryId => text().references(
        JournalEntries,
        #id,
        onDelete: KeyAction.cascade,
      )();
  TextColumn get title => text().withLength(min: 1, max: 2000)();
  BoolColumn get isDone => boolean().withDefault(const Constant(false))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
