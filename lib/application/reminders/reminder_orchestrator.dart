import 'package:flutter/foundation.dart' show TargetPlatform, defaultTargetPlatform;
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:notion_app/application/reminders/local_notification_gateway.dart';
import 'package:notion_app/application/reminders/reminder_notification_action_ids.dart';
import 'package:notion_app/application/reminders/reminder_notification_formatter.dart';
import 'package:notion_app/application/reminders/reminder_notification_ids.dart';
import 'package:notion_app/core/utils/day_key.dart';
import 'package:notion_app/domain/enums/notification_intent_kind.dart';
import 'package:notion_app/domain/notifications/notification_payload_v1.dart';
import 'package:notion_app/domain/reminder/reminder_payload.dart';
import 'package:notion_app/domain/reminder/reminder_scheduling_candidate.dart';
import 'package:notion_app/domain/repositories/journal_repository.dart';
import 'package:timezone/timezone.dart' as tz;

/// Local reminder engine: maps persisted reminder rules → platform notifications.
///
/// Date/time rules are scheduled here. Wi‑Fi / geofence use the same notification id
/// channel but are delivered by the foreground event engine; native background is a
/// separate future step.
///
/// ### Scheduling scope (explicit product rule)
/// - Only **material** `journal_entries` rows that own a `reminder_rules` row are
///   considered. Virtual recurring occurrences are not stored as entries; reminders
///   are attached to the **template/material row** (including carry-over rows), not to
///   synthetic day projections.
/// - Completing a **virtual** recurring occurrence does not change the template's
///   reminder in the DB — no extra sync is required for that path.
/// - Date/time notifications use one stable notification id per entry
///   ([ReminderNotificationIds.forEntry]).
class ReminderOrchestrator {
  ReminderOrchestrator({
    required JournalRepository repository,
    required LocalNotificationGateway gateway,
  })  : _repository = repository,
        _gateway = gateway;

  final JournalRepository _repository;
  final LocalNotificationGateway _gateway;

  Future<void> cancelEntryReminder(String entryId) async {
    if (!_gateway.isInitialized) return;
    final id = ReminderNotificationIds.forEntry(entryId);
    await _gateway.cancel(id);
    reminderDebugLog('cancelEntryReminder entry=$entryId notificationId=$id');
  }

  /// Reconcile a single entry after editor save / focused updates.
  Future<void> syncEntryReminder(String entryId) async {
    if (!_gateway.isInitialized) return;
    await _gateway.requestPermissionsIfNeeded();
    await _repository.purgeExpiredReminderSnoozes();
    final candidate = await _repository.getReminderSchedulingCandidate(entryId);
    if (candidate == null) {
      await cancelEntryReminder(entryId);
      reminderDebugLog('syncEntry $entryId: no candidate, cancelled');
      return;
    }
    final nid = ReminderNotificationIds.forEntry(entryId);
    await _dispatchCandidate(candidate, notificationId: nid);
  }

  /// Full rebuild from DB truth: schedules desired notifications and removes orphans.
  ///
  /// Call after day-list completion toggles that may delete carry rows, and on startup.
  Future<void> resyncAllScheduledReminders() async {
    if (!_gateway.isInitialized) return;
    await _gateway.requestPermissionsIfNeeded();
    await _repository.purgeExpiredReminderSnoozes();
    final candidates = await _repository.listReminderSchedulingCandidates();
    final desiredEntryToId = <String, int>{};

    for (final c in candidates) {
      final nid = ReminderNotificationIds.forEntry(c.entryId);
      final scheduled = await _dispatchCandidate(c, notificationId: nid);
      if (scheduled) {
        desiredEntryToId[c.entryId] = nid;
      }
    }

    final pending = await _gateway.pendingNotificationRequests();
    for (final p in pending) {
      final parsed = NotificationPayloadV1.tryParse(p.payload);
      if (parsed == null) continue;
      final want = desiredEntryToId[parsed.entryId];
      if (want == null || want != p.id) {
        await _gateway.cancel(p.id);
        reminderDebugLog(
          'resync: cancel orphan id=${p.id} entry=${parsed.entryId}',
        );
      }
    }

    reminderDebugLog(
      'resyncAll: candidates=${candidates.length} scheduled=${desiredEntryToId.length}',
    );
  }

  /// Returns true if a **date/time** notification was scheduled (geofence/wifi: false).
  Future<bool> _dispatchCandidate(
    ReminderSchedulingCandidate c, {
    required int notificationId,
  }) async {
    final payload = c.payload;

    switch (payload) {
      case DateTimeReminderPayload(:final dateKey, :final minutesFromMidnight):
        return _scheduleDateTime(
          entryId: c.entryId,
          notificationId: notificationId,
          title: c.entryTitle,
          notes: c.notes,
          bookTitle: c.bookTitle,
          dayDate: c.dayDate,
          dateKey: dateKey,
          minutesFromMidnight: minutesFromMidnight,
        );
      case GeofenceReminderPayload():
        await _gateway.cancel(notificationId);
        _logEventRuleHandoff('geofence', c.entryId);
        return false;
      case WifiReminderPayload():
        await _gateway.cancel(notificationId);
        _logEventRuleHandoff('wifi', c.entryId);
        return false;
    }
  }

  Future<bool> _scheduleDateTime({
    required String entryId,
    required int notificationId,
    required String title,
    required String? notes,
    required String bookTitle,
    required String dayDate,
    required String dateKey,
    required int minutesFromMidnight,
  }) async {
    final snooze = await _repository.getActiveReminderSnooze(entryId);
    final now = tz.TZDateTime.now(tz.local);

    final tz.TZDateTime scheduledLocal;
    final bool snoozeActive;
    if (snooze != null && snooze.untilUtc.isAfter(DateTime.now().toUtc())) {
      final l = snooze.untilUtc.toLocal();
      scheduledLocal = tz.TZDateTime(
        tz.local,
        l.year,
        l.month,
        l.day,
        l.hour,
        l.minute,
        l.second,
      );
      snoozeActive = true;
    } else {
      final effectiveKey = dateKey.trim().isNotEmpty ? dateKey : dayDate;
      scheduledLocal = _combineDateAndMinutes(effectiveKey, minutesFromMidnight);
      snoozeActive = false;
    }

    if (!scheduledLocal.isAfter(now)) {
      await _gateway.cancel(notificationId);
      reminderDebugLog(
        'dateTime skip past entry=$entryId at ${scheduledLocal.toIso8601String()}',
      );
      return false;
    }

    final pl = NotificationPayloadV1(
      entryId: entryId,
      dayKey: dayDate,
      intent: NotificationIntentKind.openEntry,
    );

    final baseBody = ReminderNotificationFormatter.body(
      bookTitle: bookTitle,
      dayDate: dayDate,
      notes: notes,
    );
    final body = snoozeActive ? 'Отложено · $baseBody' : baseBody;

    final androidActions = defaultTargetPlatform == TargetPlatform.android
        ? buildAndroidJournalReminderActions()
        : null;

    await _gateway.scheduleZonedReminder(
      id: notificationId,
      title: ReminderNotificationFormatter.title(title),
      body: body,
      scheduledDate: scheduledLocal,
      payload: pl.encode(),
      androidActions: androidActions,
    );
    reminderDebugLog(
      'scheduled id=$notificationId entry=$entryId at ${scheduledLocal.toIso8601String()} snooze=$snoozeActive',
    );
    return true;
  }

  tz.TZDateTime _combineDateAndMinutes(String dateKey, int minutesFromMidnight) {
    final d = dateFromDayKey(dateKey);
    final h = minutesFromMidnight ~/ 60;
    final m = minutesFromMidnight % 60;
    return tz.TZDateTime(tz.local, d.year, d.month, d.day, h, m);
  }

  void _logEventRuleHandoff(String kind, String entryId) {
    reminderDebugLog(
      'event rule ($kind): zoned notification cancelled; delivery via ReminderEventEngine entry=$entryId',
    );
  }

  /// Debug helper: raw pending list from the plugin.
  Future<List<PendingNotificationRequest>> debugListPending() async {
    if (!_gateway.isInitialized) return [];
    return _gateway.pendingNotificationRequests();
  }
}
