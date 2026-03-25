import 'package:drift/drift.dart';
import 'package:notion_app/data/local/journal_entries_table.dart';

/// Hides a single virtual recurring occurrence for [dayKey] without deleting the template.
@DataClassName('EntryOccurrenceSuppressionRow')
class EntryOccurrenceSuppressions extends Table {
  TextColumn get id => text()();
  TextColumn get templateEntryId => text().references(
        JournalEntries,
        #id,
        onDelete: KeyAction.cascade,
      )();
  TextColumn get dayKey => text()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
        {templateEntryId, dayKey},
      ];
}
