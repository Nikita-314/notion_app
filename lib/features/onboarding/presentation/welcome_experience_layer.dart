import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:notion_app/core/providers/app_providers.dart';
import 'package:notion_app/core/providers/preferences_providers.dart';
import 'package:notion_app/core/theme/journal_colors.dart';
import 'package:notion_app/core/utils/day_key.dart';
import 'package:notion_app/data/local/journal_constants.dart';
import 'package:notion_app/domain/preferences/app_user_preferences.dart';

/// Full-screen first-run layer: short copy, honest tone, primary paths into the app.
class WelcomeExperienceLayer extends ConsumerWidget {
  const WelcomeExperienceLayer({super.key});

  Future<void> _complete(WidgetRef ref, AppUserPreferences next) async {
    await ref.read(appPreferencesRepositoryProvider).save(next);
  }

  Future<void> _openToday(WidgetRef ref, BuildContext context) async {
    await HapticFeedback.lightImpact();
    final today = dayKeyFromDate(DateTime.now());
    await _complete(
      ref,
      (await ref.read(appPreferencesRepositoryProvider).getCurrent())
          .copyWith(welcomeExperienceCompleted: true),
    );
    if (context.mounted) {
      context.go('/day?date=$today');
    }
  }

  Future<void> _createEntry(WidgetRef ref, BuildContext context) async {
    await HapticFeedback.lightImpact();
    final dayKey = dayKeyFromDate(DateTime.now());
    final entry = await ref.read(journalRepositoryProvider).createEntry(
          bookId: kDefaultJournalBookId,
          dayDate: dayKey,
          title: '',
        );
    await _complete(
      ref,
      (await ref.read(appPreferencesRepositoryProvider).getCurrent())
          .copyWith(welcomeExperienceCompleted: true),
    );
    if (context.mounted) {
      context.go('/day?date=$dayKey');
      context.push('/entry/${entry.id}');
    }
  }

  Future<void> _skip(WidgetRef ref) async {
    await HapticFeedback.selectionClick();
    await _complete(
      ref,
      (await ref.read(appPreferencesRepositoryProvider).getCurrent())
          .copyWith(welcomeExperienceCompleted: true),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    return Material(
      color: JournalColors.paperBackground.withValues(alpha: 0.97),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 8),
              Text(
                'Добро пожаловать',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.4,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'День — в центре. Записи, напоминания по времени, месту и Wi‑Fi, всё локально на устройстве.',
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: JournalColors.inkSecondary,
                  height: 1.45,
                ),
              ),
              const SizedBox(height: 22),
              _WelcomeBullet(
                icon: Icons.wb_sunny_outlined,
                text: 'Сегодня и каждый день — одна страница',
              ),
              const SizedBox(height: 12),
              _WelcomeBullet(
                icon: Icons.notifications_active_outlined,
                text: 'Напоминания: время, геозона или сеть',
              ),
              const SizedBox(height: 12),
              _WelcomeBullet(
                icon: Icons.shield_outlined,
                text: 'Данные остаются у вас — без облака в этом приложении',
              ),
              const Spacer(),
              FilledButton(
                onPressed: () => _openToday(ref, context),
                style: FilledButton.styleFrom(
                  backgroundColor: JournalColors.accentSoft,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text('Открыть сегодня'),
              ),
              const SizedBox(height: 10),
              OutlinedButton(
                onPressed: () => _createEntry(ref, context),
                style: OutlinedButton.styleFrom(
                  foregroundColor: JournalColors.accentSoft,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  side: BorderSide(
                    color: JournalColors.accentSoft.withValues(alpha: 0.45),
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text('Создать первую запись'),
              ),
              const SizedBox(height: 6),
              TextButton(
                onPressed: () => _skip(ref),
                child: Text(
                  'Позже',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: JournalColors.inkTertiary,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Точные будильники и фоновые сценарии зависят от настроек Android — их можно скорректировать в приложении позже.',
                textAlign: TextAlign.center,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: JournalColors.inkTertiary.withValues(alpha: 0.9),
                  height: 1.35,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _WelcomeBullet extends StatelessWidget {
  const _WelcomeBullet({
    required this.icon,
    required this.text,
  });

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          size: 22,
          color: JournalColors.accentSoft.withValues(alpha: 0.88),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: JournalColors.inkPrimary,
                  height: 1.35,
                ),
          ),
        ),
      ],
    );
  }
}
