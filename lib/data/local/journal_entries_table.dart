import 'package:drift/drift.dart';
import 'package:notion_app/data/local/journal_books_table.dart';

@DataClassName('JournalEntryRow')
class JournalEntries extends Table {
  TextColumn get id => text()();
  TextColumn get bookId => text().references(
        JournalBooks,
        #id,
        onDelete: KeyAction.cascade,
      )();
  TextColumn get dayKey => text()();
  TextColumn get title => text().withLength(min: 1, max: 2000)();
  TextColumn get notes => text().nullable()();
  IntColumn get manualPosition => integer().withDefault(const Constant(0))();
  IntColumn get timeOfDayMinutes => integer().nullable()();
  BoolColumn get isCompleted => boolean().withDefault(const Constant(false))();
  DateTimeColumn get completedAt => dateTime().nullable()();
  IntColumn get visualStatus => integer().withDefault(const Constant(0))();
  IntColumn get colorOverride => integer().nullable()();
  IntColumn get sourceType => integer().withDefault(const Constant(0))();
  TextColumn get originEntryId => text().nullable()();
  TextColumn get parentRecurringId => text().nullable()();
  TextColumn get carryFromDayKey => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
