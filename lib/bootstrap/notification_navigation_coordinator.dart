import 'dart:async';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:notion_app/application/reminders/reminder_notification_action_ids.dart';
import 'package:notion_app/bootstrap/reminder_notification_intent_handler.dart';
import 'package:notion_app/core/routing/app_router.dart';
import 'package:notion_app/domain/notifications/notification_payload_v1.dart';

/// Parses notification payload and routes via [appRouter] — keeps [main] free of navigation glue.
class NotificationNavigationCoordinator {
  NotificationNavigationCoordinator._();

  static String? _pendingPayload;

  static void setPendingLaunchPayload(String? payload) {
    _pendingPayload = payload;
  }

  static void handleNotificationResponse(NotificationResponse response) {
    unawaited(_handleAsync(response));
  }

  static Future<void> _handleAsync(NotificationResponse response) async {
    final payload = response.payload;
    if (payload == null || payload.isEmpty) return;
    final parsed = NotificationPayloadV1.tryParse(payload);
    if (parsed == null) return;

    if (response.notificationResponseType ==
        NotificationResponseType.selectedNotification) {
      appRouter.go('/entry/${parsed.entryId}');
      return;
    }

    if (response.notificationResponseType ==
        NotificationResponseType.selectedNotificationAction) {
      final actionId = response.actionId;
      if (actionId == ReminderNotificationActionIds.complete) {
        try {
          await ReminderNotificationIntentHandler.instance.runComplete(parsed.entryId);
        } catch (_) {}
        return;
      }
      final preset =
          ReminderNotificationIntentHandler.snoozePresetForActionId(actionId);
      if (preset != null) {
        try {
          await ReminderNotificationIntentHandler.instance
              .runSnooze(parsed.entryId, preset);
        } catch (_) {}
      }
    }
  }

  /// Cold start: notification opened before Flutter UI is ready.
  static void flushPendingLaunchPayload() {
    final p = _pendingPayload;
    if (p == null) return;
    _pendingPayload = null;
    final parsed = NotificationPayloadV1.tryParse(p);
    if (parsed == null) return;
    appRouter.go('/entry/${parsed.entryId}');
  }
}
