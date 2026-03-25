import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:notion_app/core/providers/preferences_providers.dart';
import 'package:notion_app/core/theme/journal_colors.dart';
import 'package:notion_app/core/ui/product_section_label.dart';
import 'package:notion_app/core/theme/task_status_colors.dart';
import 'package:notion_app/domain/enums/journal_entry_visual_status.dart';
import 'package:notion_app/domain/preferences/app_user_preferences.dart';
import 'package:notion_app/domain/preferences/completed_row_style.dart';
import 'package:notion_app/domain/preferences/day_completed_list_mode.dart';
import 'package:notion_app/domain/preferences/day_list_density.dart';

/// Premium, grouped preferences — reminder times, day list, status accents.
class AppSettingsScreen extends ConsumerWidget {
  const AppSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(appUserPreferencesProvider);
    return async.when(
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator.adaptive()),
      ),
      error: (e, _) => Scaffold(
        body: Center(child: Text('$e')),
      ),
      data: (prefs) => _SettingsBody(prefs: prefs),
    );
  }
}

class _SettingsBody extends ConsumerWidget {
  const _SettingsBody({required this.prefs});

  final AppUserPreferences prefs;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final repo = ref.read(appPreferencesRepositoryProvider);

    Future<void> save(AppUserPreferences next) async {
      await repo.save(next);
    }

    return Scaffold(
      backgroundColor: JournalColors.paperBackground,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: JournalColors.inkSecondary.withValues(alpha: 0.9),
            size: 22,
          ),
        ),
        title: Text(
          'Настройки',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: false,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        children: [
          Text(
            'Напоминания',
            style: productSectionCaptionStyle(context),
          ),
          const SizedBox(height: 10),
          _SettingsCard(
            child: Column(
              children: [
                timeRow(
                  context,
                  title: 'Утро',
                  minutes: prefs.morningMinutesFromMidnight,
                  onTap: () async {
                    final m = await pickMinutesFromSheet(context, prefs.morningMinutesFromMidnight);
                    if (m != null) await save(prefs.copyWith(morningMinutesFromMidnight: m));
                  },
                ),
                const Divider(height: 1),
                timeRow(
                  context,
                  title: 'День',
                  minutes: prefs.afternoonMinutesFromMidnight,
                  onTap: () async {
                    final m = await pickMinutesFromSheet(context, prefs.afternoonMinutesFromMidnight);
                    if (m != null) await save(prefs.copyWith(afternoonMinutesFromMidnight: m));
                  },
                ),
                const Divider(height: 1),
                timeRow(
                  context,
                  title: 'Вечер',
                  minutes: prefs.eveningMinutesFromMidnight,
                  onTap: () async {
                    final m = await pickMinutesFromSheet(context, prefs.eveningMinutesFromMidnight);
                    if (m != null) await save(prefs.copyWith(eveningMinutesFromMidnight: m));
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Для пресетов «Утром», «Днём», «Вечером» в «Напомнить позже».',
            style: theme.textTheme.bodySmall?.copyWith(
              color: JournalColors.inkTertiary,
              height: 1.35,
            ),
          ),
          const SizedBox(height: 22),
          Text(
            'Уведомления',
            style: productSectionCaptionStyle(context),
          ),
          const SizedBox(height: 10),
          _SettingsCard(
            child: SwitchListTile.adaptive(
              contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
              title: const Text('«Готово» в уведомлении'),
              subtitle: Text(
                Platform.isIOS
                    ? 'Завершать задачу при действии в уведомлении, если система передаёт его приложению.'
                    : 'Завершать задачу при нажатии «Готово» в панели уведомлений.',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: JournalColors.inkTertiary,
                  height: 1.35,
                ),
              ),
              value: prefs.completeOnNotificationAction,
              onChanged: (v) => save(prefs.copyWith(completeOnNotificationAction: v)),
            ),
          ),
          const SizedBox(height: 22),
          Text(
            'День',
            style: productSectionCaptionStyle(context),
          ),
          const SizedBox(height: 10),
          _SettingsCard(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Завершённые задачи',
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                ...DayCompletedListMode.values.map((mode) {
                  final selected = prefs.dayCompletedMode == mode;
                  return ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    selected: selected,
                    selectedTileColor: JournalColors.accentSoft.withValues(alpha: 0.06),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    leading: Icon(
                      selected ? Icons.check_circle_rounded : Icons.circle_outlined,
                      size: 22,
                      color: selected
                          ? JournalColors.accentSoft
                          : JournalColors.inkTertiary,
                    ),
                    title: Text(completedModeLabel(mode)),
                    onTap: () => save(prefs.copyWith(dayCompletedMode: mode)),
                  );
                }),
                const Divider(height: 1),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Вид строки',
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                ...CompletedRowStyle.values.map((style) {
                  final selected = prefs.completedRowStyle == style;
                  return ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    selected: selected,
                    selectedTileColor: JournalColors.accentSoft.withValues(alpha: 0.06),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    leading: Icon(
                      selected ? Icons.check_circle_rounded : Icons.circle_outlined,
                      size: 22,
                      color: selected
                          ? JournalColors.accentSoft
                          : JournalColors.inkTertiary,
                    ),
                    title: Text(completedStyleLabel(style)),
                    onTap: () => save(prefs.copyWith(completedRowStyle: style)),
                  );
                }),
                const Divider(height: 1),
                SwitchListTile.adaptive(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                  title: const Text('Отдельная группа «Перенесено»'),
                  value: prefs.groupCarriedSection,
                  onChanged: (v) => save(prefs.copyWith(groupCarriedSection: v)),
                ),
                const Divider(height: 1),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Плотность списка',
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                ...DayListDensity.values.map((d) {
                  final selected = prefs.dayListDensity == d;
                  return ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    selected: selected,
                    selectedTileColor: JournalColors.accentSoft.withValues(alpha: 0.06),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    leading: Icon(
                      selected ? Icons.check_circle_rounded : Icons.circle_outlined,
                      size: 22,
                      color: selected
                          ? JournalColors.accentSoft
                          : JournalColors.inkTertiary,
                    ),
                    title: Text(d == DayListDensity.comfortable ? 'Комфортно' : 'Компактно'),
                    onTap: () => save(prefs.copyWith(dayListDensity: d)),
                  );
                }),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Text(
            'Акценты статусов',
            style: productSectionCaptionStyle(context),
          ),
          const SizedBox(height: 10),
          _SettingsCard(
            child: Column(
              children: [
                for (final status in JournalEntryVisualStatus.values) ...[
                  if (status != JournalEntryVisualStatus.values.first)
                    const Divider(height: 1),
                  ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                    title: Text(visualStatusLabel(status)),
                    trailing: _ColorDot(
                      color: prefs.colorForVisualStatus(status) ??
                          TaskStatusColorResolver.defaultAccentForVisualStatus(status),
                    ),
                    onTap: () async {
                      final picked = await showStatusColorSheet(context, status);
                      if (picked != null) {
                        await save(applyStatusColor(prefs, status, picked));
                      }
                    },
                  ),
                ],
                ListTile(
                  title: Text(
                    'Сбросить цвета',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: JournalColors.inkSecondary,
                    ),
                  ),
                  onTap: () async {
                    await save(
                      prefs.copyWith(
                        clearColorNormal: true,
                        clearColorCompleted: true,
                        clearColorDeferred: true,
                        clearColorImportant: true,
                        clearColorHard: true,
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

}

class _SettingsCard extends StatelessWidget {
  const _SettingsCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: JournalColors.paperSurface.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: JournalColors.paperMuted.withValues(alpha: 0.85),
        ),
      ),
      child: child,
    );
  }
}

class _ColorDot extends StatelessWidget {
  const _ColorDot({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
        border: Border.all(
          color: JournalColors.paperMuted.withValues(alpha: 0.9),
        ),
        boxShadow: [
          BoxShadow(
            color: JournalColors.shadow.withValues(alpha: 0.12),
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
    );
  }
}

String completedModeLabel(DayCompletedListMode m) {
  switch (m) {
    case DayCompletedListMode.mixed:
      return 'Как в списке (по времени и порядку)';
    case DayCompletedListMode.completedAtBottom:
      return 'Сначала активные, завершённые ниже';
    case DayCompletedListMode.hideCompleted:
      return 'Скрывать завершённые';
  }
}

String completedStyleLabel(CompletedRowStyle s) {
  switch (s) {
    case CompletedRowStyle.strikethroughMuted:
      return 'Зачёркивание и приглушённый текст';
    case CompletedRowStyle.statusTint:
      return 'Мягкий цвет по статусу';
  }
}

String visualStatusLabel(JournalEntryVisualStatus s) {
  switch (s) {
    case JournalEntryVisualStatus.normal:
      return 'Обычная';
    case JournalEntryVisualStatus.completed:
      return 'Выполнено';
    case JournalEntryVisualStatus.deferred:
      return 'Отложено';
    case JournalEntryVisualStatus.important:
      return 'Важно';
    case JournalEntryVisualStatus.hard:
      return 'Сложная';
  }
}

AppUserPreferences applyStatusColor(
  AppUserPreferences p,
  JournalEntryVisualStatus status,
  Color color,
) {
  final v = color.toARGB32();
  return switch (status) {
    JournalEntryVisualStatus.normal => p.copyWith(colorNormalArgb: v),
    JournalEntryVisualStatus.completed => p.copyWith(colorCompletedArgb: v),
    JournalEntryVisualStatus.deferred => p.copyWith(colorDeferredArgb: v),
    JournalEntryVisualStatus.important => p.copyWith(colorImportantArgb: v),
    JournalEntryVisualStatus.hard => p.copyWith(colorHardArgb: v),
  };
}

Widget timeRow(
  BuildContext context, {
  required String title,
  required int minutes,
  required VoidCallback onTap,
}) {
  final theme = Theme.of(context);
  final h = minutes ~/ 60;
  final m = minutes % 60;
  final label = '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}';
  return ListTile(
    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
    title: Text(title),
    trailing: Text(
      label,
      style: theme.textTheme.titleSmall?.copyWith(
        color: JournalColors.accentSoft,
        fontWeight: FontWeight.w600,
      ),
    ),
    onTap: onTap,
  );
}

Future<int?> pickMinutesFromSheet(BuildContext context, int current) async {
  final initial = TimeOfDay(hour: current ~/ 60, minute: current % 60);
  final picked = await showTimePicker(
    context: context,
    initialTime: initial,
    builder: (ctx, child) {
      return MediaQuery(
        data: MediaQuery.of(ctx).copyWith(alwaysUse24HourFormat: true),
        child: child ?? const SizedBox.shrink(),
      );
    },
  );
  if (picked == null) return null;
  return picked.hour * 60 + picked.minute;
}

/// Curated swatches — premium muted, not saturated UI colors.
Future<Color?> showStatusColorSheet(
  BuildContext context,
  JournalEntryVisualStatus status,
) async {
  const swatches = <Color>[
    Color(0xFF3D4A5C),
    Color(0xFF4A6B55),
    Color(0xFF8B7355),
    Color(0xFF8B5A5A),
    Color(0xFF9A8B4A),
    Color(0xFF5C6670),
    Color(0xFF6B5B8C),
    Color(0xFF4A6670),
  ];
  return showModalBottomSheet<Color>(
    context: context,
    backgroundColor: Colors.transparent,
    builder: (ctx) {
      final theme = Theme.of(ctx);
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Material(
            color: JournalColors.paperSurface,
            borderRadius: BorderRadius.circular(16),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    visualStatusLabel(status),
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      for (final c in swatches)
                        GestureDetector(
                          onTap: () => Navigator.pop(ctx, c),
                          child: _ColorDot(color: c),
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: () => Navigator.pop(ctx),
                    child: const Text('Отмена'),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );
}
