import 'package:flutter_local_notifications/flutter_local_notifications.dart';

/// Android notification action ids — must match [AndroidNotificationAction.id].
abstract final class ReminderNotificationActionIds {
  static const String complete = 'journal_rem_complete';
  static const String snooze5 = 'journal_rem_snooze_5m';
  static const String snooze15 = 'journal_rem_snooze_15m';
  static const String snooze1h = 'journal_rem_snooze_1h';
}

/// Tray actions (subset of in-app «Напомнить позже»; morning/day/evening are in-app only).
List<AndroidNotificationAction> buildAndroidJournalReminderActions() {
  return const [
    AndroidNotificationAction(
      ReminderNotificationActionIds.complete,
      'Готово',
      // Complete in background when possible — avoid pulling the app to foreground.
      showsUserInterface: false,
      cancelNotification: true,
    ),
    AndroidNotificationAction(
      ReminderNotificationActionIds.snooze5,
      '5 мин',
      showsUserInterface: false,
      cancelNotification: true,
    ),
    AndroidNotificationAction(
      ReminderNotificationActionIds.snooze15,
      '15 мин',
      showsUserInterface: false,
      cancelNotification: true,
    ),
    AndroidNotificationAction(
      ReminderNotificationActionIds.snooze1h,
      '1 час',
      showsUserInterface: false,
      cancelNotification: true,
    ),
  ];
}
