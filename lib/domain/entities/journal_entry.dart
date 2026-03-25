import 'package:notion_app/domain/enums/journal_entry_source_type.dart';
import 'package:notion_app/domain/enums/journal_entry_visual_status.dart';

/// One row on a day page. Nested collections are loaded when requested — the
/// day list uses scalars only for performance.
class JournalEntry {
  const JournalEntry({
    required this.id,
    required this.bookId,
    required this.dayDate,
    required this.title,
    required this.notes,
    required this.manualPosition,
    required this.timeOfDayMinutes,
    required this.isCompleted,
    required this.completedAt,
    required this.visualStatus,
    required this.colorOverrideArgb,
    required this.sourceType,
    required this.originEntryId,
    required this.parentRecurringId,
    required this.carryFromDayKey,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String bookId;

  /// Calendar day of the page (`YYYY-MM-DD`, local).
  final String dayDate;
  final String title;
  final String? notes;

  /// Ordering inside the “no fixed time” bucket (see sorting strategy).
  final int manualPosition;

  /// Minutes from local midnight for the day bucket that sorts by time.
  /// Denormalized from the primary date/time reminder for stable SQL sorts.
  final int? timeOfDayMinutes;

  final bool isCompleted;
  final DateTime? completedAt;

  final JournalEntryVisualStatus visualStatus;
  final int? colorOverrideArgb;
  final JournalEntrySourceType sourceType;

  final String? originEntryId;
  final String? parentRecurringId;
  final String? carryFromDayKey;

  final DateTime createdAt;
  final DateTime updatedAt;
}
