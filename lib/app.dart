import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notion_app/core/providers/preferences_providers.dart';
import 'package:notion_app/core/providers/reminder_providers.dart';
import 'package:notion_app/core/routing/app_router.dart';
import 'package:notion_app/core/theme/app_theme.dart';
import 'package:notion_app/core/theme/journal_colors.dart';
import 'package:notion_app/features/onboarding/presentation/welcome_experience_layer.dart';

class JournalApp extends ConsumerStatefulWidget {
  const JournalApp({super.key});

  @override
  ConsumerState<JournalApp> createState() => _JournalAppState();
}

class _JournalAppState extends ConsumerState<JournalApp>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(
        ref.read(reminderEventLifecycleCoordinatorProvider).onAppStarted(),
      );
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    ref.read(reminderEventLifecycleCoordinatorProvider).onAppLifecycleChanged(
          state,
        );
  }

  @override
  Widget build(BuildContext context) {
    final prefsAsync = ref.watch(appUserPreferencesProvider);
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      routerConfig: appRouter,
      locale: const Locale('ru', 'RU'),
      supportedLocales: const [
        Locale('ru', 'RU'),
        Locale('en', 'US'),
      ],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      builder: (context, child) {
        final shell = child ?? const SizedBox.shrink();
        final content = prefsAsync.when(
          data: (prefs) {
            if (prefs.welcomeExperienceCompleted) return shell;
            return Stack(
              fit: StackFit.expand,
              children: [
                shell,
                const Positioned.fill(
                  child: WelcomeExperienceLayer(),
                ),
              ],
            );
          },
          loading: () => shell,
          error: (e, _) => shell,
        );
        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: const SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarBrightness: Brightness.light,
            statusBarIconBrightness: Brightness.dark,
            systemNavigationBarColor: JournalColors.paperBackground,
            systemNavigationBarIconBrightness: Brightness.dark,
          ),
          child: content,
        );
      },
    );
  }
}
