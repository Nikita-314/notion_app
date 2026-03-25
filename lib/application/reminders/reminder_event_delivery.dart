import 'package:flutter/foundation.dart' show TargetPlatform, defaultTargetPlatform;
import 'package:notion_app/application/reminders/local_notification_gateway.dart';
import 'package:notion_app/application/reminders/reminder_notification_action_ids.dart';
import 'package:notion_app/application/reminders/reminder_notification_formatter.dart';
import 'package:notion_app/application/reminders/reminder_notification_ids.dart';
import 'package:notion_app/domain/enums/notification_intent_kind.dart';
import 'package:notion_app/domain/notifications/notification_payload_v1.dart';
import 'package:notion_app/domain/reminder/reminder_scheduling_candidate.dart';

/// Delivers immediate notifications for Wi‑Fi / geofence triggers (same id + payload shape as scheduled).
abstract final class ReminderEventDelivery {
  static Future<void> deliver({
    required LocalNotificationGateway gateway,
    required ReminderSchedulingCandidate candidate,
    required String eventTag,
  }) async {
    if (!gateway.isInitialized) return;
    final id = ReminderNotificationIds.forEntry(candidate.entryId);
    final pl = NotificationPayloadV1(
      entryId: candidate.entryId,
      dayKey: candidate.dayDate,
      intent: NotificationIntentKind.openEntry,
    );
    final baseBody = ReminderNotificationFormatter.body(
      bookTitle: candidate.bookTitle,
      dayDate: candidate.dayDate,
      notes: candidate.notes,
    );
    final body = '$eventTag · $baseBody';
    final androidActions = defaultTargetPlatform == TargetPlatform.android
        ? buildAndroidJournalReminderActions()
        : null;
    await gateway.showImmediateReminder(
      id: id,
      title: ReminderNotificationFormatter.title(candidate.entryTitle),
      body: body,
      payload: pl.encode(),
      androidActions: androidActions,
    );
  }
}
