import 'package:drift/drift.dart';
import 'package:notion_app/data/local/journal_entries_table.dart';

@DataClassName('AttachmentRow')
class Attachments extends Table {
  TextColumn get id => text()();
  TextColumn get entryId => text().references(
        JournalEntries,
        #id,
        onDelete: KeyAction.cascade,
      )();
  IntColumn get kind => integer()();
  TextColumn get title => text().nullable()();
  TextColumn get localUri => text().nullable()();
  TextColumn get remoteUri => text().nullable()();
  TextColumn get mimeType => text().nullable()();
  IntColumn get bytesSize => integer().nullable()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
