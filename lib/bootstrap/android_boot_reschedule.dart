import 'dart:io';

import 'package:notion_app/application/reminders/local_notification_gateway.dart';
import 'package:notion_app/application/reminders/platform/android_reminder_event_background_adapter.dart';
import 'package:notion_app/application/reminders/reminder_orchestrator.dart';
import 'package:notion_app/bootstrap/reminder_bootstrap.dart';
import 'package:notion_app/data/local/app_database.dart';
import 'package:notion_app/data/repositories/journal_repository_impl.dart';
/// Reschedules **date/time** local notifications after Android reboot.
///
/// Wi‑Fi / geofence event monitoring is **not** started here (no Activity / Riverpod).
/// Runtime rows remain in SQLite until the next foreground [ReminderEventEngine] recovery.
Future<void> runAndroidBootReschedule() async {
  if (!Platform.isAndroid) return;

  final port = AndroidReminderEventBackgroundAdapter();
  await port.onDeviceBootCompleted();

  await initializeReminderInfrastructure();
  final db = AppDatabase();
  try {
    final repo = JournalRepositoryImpl(db);
    await repo.purgeExpiredReminderSnoozes();
    final orch = ReminderOrchestrator(
      repository: repo,
      gateway: LocalNotificationGateway.instance,
    );
    await orch.resyncAllScheduledReminders();

    final now = DateTime.now().toUtc();
    final meta = await repo.getReminderEngineMetadata();
    await repo.upsertReminderEngineMetadata(
      meta.copyWith(
        lastAndroidBootRescheduleUtc: now,
        lastLifecycleRecoveryReason: 'android_boot_receiver',
      ),
    );

    await port.restoreAfterBoot();
  } finally {
    await db.close();
  }
}
