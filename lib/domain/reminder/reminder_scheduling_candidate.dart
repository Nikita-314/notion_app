import 'package:notion_app/domain/reminder/reminder_payload.dart';

/// One material [journal_entries] row joined with its enabled reminder rule and book.
/// Used by [JournalRepository.listReminderSchedulingCandidates] for orchestration.
///
/// Payload is decoded at the repository boundary so scheduling does not depend on
/// persistence codecs in the application layer.
class ReminderSchedulingCandidate {
  const ReminderSchedulingCandidate({
    required this.entryId,
    required this.entryTitle,
    required this.notes,
    required this.dayDate,
    required this.bookTitle,
    required this.payload,
  });

  final String entryId;
  final String entryTitle;
  final String? notes;
  final String dayDate;
  final String bookTitle;
  final ReminderPayload payload;
}
