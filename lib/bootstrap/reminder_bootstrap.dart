import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:notion_app/application/reminders/local_notification_gateway.dart';
import 'package:notion_app/bootstrap/notification_navigation_coordinator.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

/// Timezone + local notifications init. Does not touch Riverpod — safe from [main].
Future<void> initializeReminderInfrastructure() async {
  tzdata.initializeTimeZones();
  try {
    final info = await FlutterTimezone.getLocalTimezone();
    tz.setLocalLocation(tz.getLocation(info.identifier));
  } catch (_) {
    tz.setLocalLocation(tz.UTC);
  }

  await LocalNotificationGateway.instance.initialize(
    onNotificationResponse: NotificationNavigationCoordinator.handleNotificationResponse,
  );

  final launch = await LocalNotificationGateway.instance.getNotificationAppLaunchDetails();
  if (launch?.didNotificationLaunchApp ?? false) {
    final payload = launch!.notificationResponse?.payload;
    NotificationNavigationCoordinator.setPendingLaunchPayload(payload);
  }
}
