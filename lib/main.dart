import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notion_app/app.dart';
import 'package:notion_app/bootstrap/reminder_bootstrap.dart';
import 'package:notion_app/bootstrap/reminder_notification_intent_handler.dart';
import 'package:notion_app/core/theme/journal_colors.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // One stable Android status bar / nav bar style — avoids flicker from per-route
  // [AnnotatedRegion] churn and matches the light journal theme.
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarBrightness: Brightness.light,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: JournalColors.paperBackground,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );
  await initializeReminderInfrastructure();
  final container = ProviderContainer();
  ReminderNotificationIntentHandler.instance.attach(container);
  runApp(
    UncontrolledProviderScope(
      container: container,
      child: const JournalApp(),
    ),
  );
}
