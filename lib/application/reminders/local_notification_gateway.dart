import 'package:flutter/foundation.dart'
    show TargetPlatform, debugPrint, defaultTargetPlatform, kDebugMode;
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:notion_app/application/reminders/journal_reminder_channels.dart';
import 'package:notion_app/application/reminders/reminder_notification_ids.dart';
import 'package:timezone/timezone.dart' as tz;

/// Thin adapter over [FlutterLocalNotificationsPlugin] — scheduling stays in
/// [ReminderOrchestrator], not in UI.
class LocalNotificationGateway {
  LocalNotificationGateway._();
  static final LocalNotificationGateway instance = LocalNotificationGateway._();

  final FlutterLocalNotificationsPlugin _plugin = FlutterLocalNotificationsPlugin();

  bool _initialized = false;

  /// False until [initialize] completes (e.g. widget tests that skip [main]).
  bool get isInitialized => _initialized;

  Future<void> initialize({
    required void Function(NotificationResponse response) onNotificationResponse,
  }) async {
    if (_initialized) return;

    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const darwinInit = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );
    const initSettings = InitializationSettings(
      android: androidInit,
      iOS: darwinInit,
    );

    await _plugin.initialize(
      settings: initSettings,
      onDidReceiveNotificationResponse: onNotificationResponse,
    );
    _initialized = true;
  }

  Future<void> requestPermissionsIfNeeded() async {
    final android = _plugin
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
    await android?.requestNotificationsPermission();

    final ios = _plugin
        .resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>();
    await ios?.requestPermissions(alert: true, badge: true, sound: true);
  }

  Future<void> cancel(int id) => _plugin.cancel(id: id);

  /// Brief low-importance ack after snooze from the tray — separate id from the main reminder.
  Future<void> showSnoozeAppliedAck({
    required String entryId,
    required String title,
    required String body,
  }) async {
    final id = ReminderNotificationIds.snoozeAckForEntry(entryId);
    final details = NotificationDetails(
      android: AndroidNotificationDetails(
        JournalReminderChannels.androidFeedbackId,
        JournalReminderChannels.androidFeedbackName,
        channelDescription: JournalReminderChannels.androidFeedbackDescription,
        importance: Importance.low,
        priority: Priority.low,
        onlyAlertOnce: true,
        category: AndroidNotificationCategory.status,
        autoCancel: true,
        timeoutAfter: 4200,
      ),
      iOS: const DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: false,
        presentSound: false,
      ),
    );
    await _plugin.show(
      id: id,
      title: title,
      body: body,
      notificationDetails: details,
    );
  }

  /// Immediate notification (Wi‑Fi / geofence event triggers). Same [id] namespace as zoned reminders.
  Future<void> showImmediateReminder({
    required int id,
    required String title,
    required String body,
    required String payload,
    List<AndroidNotificationAction>? androidActions,
  }) async {
    final details = NotificationDetails(
      android: AndroidNotificationDetails(
        JournalReminderChannels.androidId,
        JournalReminderChannels.androidName,
        channelDescription: JournalReminderChannels.androidDescription,
        importance: Importance.high,
        priority: Priority.high,
        category: AndroidNotificationCategory.reminder,
        actions: defaultTargetPlatform == TargetPlatform.android
            ? androidActions
            : null,
      ),
      iOS: const DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
      ),
    );
    await _plugin.show(
      id: id,
      title: title,
      body: body,
      notificationDetails: details,
      payload: payload,
    );
  }

  Future<List<PendingNotificationRequest>> pendingNotificationRequests() =>
      _plugin.pendingNotificationRequests();

  Future<NotificationAppLaunchDetails?> getNotificationAppLaunchDetails() =>
      _plugin.getNotificationAppLaunchDetails();

  Future<void> scheduleZonedReminder({
    required int id,
    required String title,
    required String body,
    required tz.TZDateTime scheduledDate,
    required String payload,
    List<AndroidNotificationAction>? androidActions,
  }) async {
    final details = NotificationDetails(
      android: AndroidNotificationDetails(
        JournalReminderChannels.androidId,
        JournalReminderChannels.androidName,
        channelDescription: JournalReminderChannels.androidDescription,
        importance: Importance.high,
        priority: Priority.high,
        category: AndroidNotificationCategory.reminder,
        actions: defaultTargetPlatform == TargetPlatform.android
            ? androidActions
            : null,
      ),
      iOS: const DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
      ),
    );

    await _plugin.zonedSchedule(
      id: id,
      scheduledDate: scheduledDate,
      notificationDetails: details,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      title: title,
      body: body,
      payload: payload,
    );
  }
}

void reminderDebugLog(String message) {
  if (kDebugMode) {
    debugPrint('[Reminder] $message');
  }
}
