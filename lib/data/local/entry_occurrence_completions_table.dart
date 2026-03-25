import 'package:drift/drift.dart';
import 'package:notion_app/data/local/journal_entries_table.dart';

/// Per-day completion for recurring templates (non-anchor occurrences).
/// Anchor day completion stays on [JournalEntries.isCompleted].
@DataClassName('EntryOccurrenceCompletionRow')
class EntryOccurrenceCompletions extends Table {
  TextColumn get id => text()();
  TextColumn get templateEntryId => text().references(
        JournalEntries,
        #id,
        onDelete: KeyAction.cascade,
      )();
  TextColumn get dayKey => text()();
  BoolColumn get isCompleted => boolean()();
  DateTimeColumn get completedAt => dateTime().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
        {templateEntryId, dayKey},
      ];
}
