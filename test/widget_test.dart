import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notion_app/app.dart';
import 'package:notion_app/bootstrap/reminder_notification_intent_handler.dart';

void main() {
  testWidgets('App builds', (WidgetTester tester) async {
    final container = ProviderContainer();
    ReminderNotificationIntentHandler.instance.attach(container);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const JournalApp(),
      ),
    );
    await tester.pump();
    expect(find.byType(JournalApp), findsOneWidget);
  });
}
