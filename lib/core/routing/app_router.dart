import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:notion_app/features/books/presentation/books_manage_screen.dart';
import 'package:notion_app/features/calendar/presentation/calendar_month_screen.dart';
import 'package:notion_app/features/day/presentation/day_screen.dart';
import 'package:notion_app/features/debug/reminder_event_debug_screen.dart';
import 'package:notion_app/features/entry/presentation/entry_editor_screen.dart';
import 'package:notion_app/features/settings/presentation/app_settings_screen.dart';
import 'package:notion_app/features/map/presentation/yandex_map_place_picker_screen.dart';
import 'package:notion_app/map/router_yandex_map_place_picker.dart';
import 'package:notion_app/core/routing/root_navigator_key.dart';

GoRouter createAppRouter() {
  return GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: '/day',
    routes: [
      if (kDebugMode)
        GoRoute(
          path: '/debug/reminder-events',
          name: 'debugReminderEvents',
          builder: (context, state) => const ReminderEventDebugScreen(),
        ),
      GoRoute(
        path: '/map/yandex-picker',
        name: 'yandexMapPicker',
        builder: (context, state) {
          final extra = state.extra;
          final args = extra is YandexMapPickerRouteArgs
              ? extra
              : const YandexMapPickerRouteArgs(
                  initialLatitude: 55.7558,
                  initialLongitude: 37.6173,
                  initialRadiusMeters: 150,
                );
          return YandexMapPlacePickerScreen(args: args);
        },
      ),
      GoRoute(
        path: '/day',
        name: 'day',
        builder: (context, state) => const DayScreen(),
      ),
      GoRoute(
        path: '/calendar',
        name: 'calendar',
        builder: (context, state) {
          final month = state.uri.queryParameters['month'];
          return CalendarMonthScreen(initialMonthKey: month);
        },
      ),
      GoRoute(
        path: '/books',
        name: 'books',
        builder: (context, state) => const BooksManageScreen(),
      ),
      GoRoute(
        path: '/settings',
        name: 'settings',
        builder: (context, state) => const AppSettingsScreen(),
      ),
      GoRoute(
        path: '/entry/:entryId',
        name: 'entryEditor',
        builder: (context, state) {
          final id = state.pathParameters['entryId']!;
          return EntryEditorScreen(entryId: id);
        },
      ),
    ],
  );
}

/// Single router instance — avoids rebuilding [GoRouter] on each frame.
final GoRouter appRouter = createAppRouter();
