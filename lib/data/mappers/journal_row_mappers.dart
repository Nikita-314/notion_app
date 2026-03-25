import 'package:notion_app/data/local/app_database.dart';
import 'package:notion_app/domain/entities/attachment.dart';
import 'package:notion_app/domain/entities/checklist_item.dart';
import 'package:notion_app/domain/entities/journal_book.dart';
import 'package:notion_app/domain/entities/journal_entry.dart';
import 'package:notion_app/domain/entities/recurrence_rule.dart';
import 'package:notion_app/domain/entities/reminder_rule.dart';
import 'package:notion_app/domain/enums/attachment_kind.dart';
import 'package:notion_app/domain/enums/journal_entry_source_type.dart';
import 'package:notion_app/domain/enums/journal_entry_visual_status.dart';
import 'package:notion_app/domain/enums/recurrence_frequency.dart';
import 'package:notion_app/domain/enums/reminder_rule_kind.dart';
import 'package:notion_app/domain/reminder/reminder_snooze.dart';
import 'package:notion_app/domain/reminder/snooze_preset.dart';

JournalBook mapJournalBook(JournalBookRow row) {
  return JournalBook(
    id: row.id,
    title: row.title,
    colorArgb: row.colorArgb,
    isVisible: row.isVisible,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
  );
}

JournalEntry mapJournalEntry(JournalEntryRow row) {
  return JournalEntry(
    id: row.id,
    bookId: row.bookId,
    dayDate: row.dayKey,
    title: row.title.trim(),
    notes: row.notes,
    manualPosition: row.manualPosition,
    timeOfDayMinutes: row.timeOfDayMinutes,
    isCompleted: row.isCompleted,
    completedAt: row.completedAt,
    visualStatus: JournalEntryVisualStatus.fromValue(row.visualStatus),
    colorOverrideArgb: row.colorOverride,
    sourceType: JournalEntrySourceType.fromValue(row.sourceType),
    originEntryId: row.originEntryId,
    parentRecurringId: row.parentRecurringId,
    carryFromDayKey: row.carryFromDayKey,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
  );
}

ReminderRule mapReminderRule(ReminderRuleRow row) {
  return ReminderRule(
    id: row.id,
    entryId: row.entryId,
    kind: ReminderRuleKind.fromValue(row.kind),
    payloadJson: row.payloadJson,
    isEnabled: row.isEnabled,
    sortOrder: row.sortOrder,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
  );
}

ReminderSnooze mapReminderSnooze(ReminderSnoozeRow row) {
  return ReminderSnooze(
    entryId: row.entryId,
    untilUtc: row.untilUtc,
    preset: SnoozePreset.fromStorage(row.presetKind),
    createdAt: row.createdAt,
  );
}

RecurrenceRule mapRecurrenceRule(RecurrenceRuleRow row) {
  return RecurrenceRule(
    id: row.id,
    templateEntryId: row.templateEntryId,
    frequency: RecurrenceFrequency.fromValue(row.frequency),
    interval: row.interval,
    byWeekdayMask: row.byWeekdayMask,
    monthDay: row.monthDay,
    endAfterCount: row.endAfterCount,
    endOnDate: row.endOnDate,
    extraJson: row.extraJson,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
  );
}

Attachment mapAttachment(AttachmentRow row) {
  return Attachment(
    id: row.id,
    entryId: row.entryId,
    kind: AttachmentKind.fromValue(row.kind),
    title: row.title,
    localUri: row.localUri,
    remoteUri: row.remoteUri,
    mimeType: row.mimeType,
    bytesSize: row.bytesSize,
    sortOrder: row.sortOrder,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
  );
}

ChecklistItem mapChecklistItem(ChecklistItemRow row) {
  return ChecklistItem(
    id: row.id,
    entryId: row.entryId,
    title: row.title,
    isDone: row.isDone,
    sortOrder: row.sortOrder,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
  );
}
