import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notion_app/core/providers/preferences_providers.dart';
import 'package:notion_app/core/theme/journal_colors.dart';
import 'package:notion_app/domain/preferences/app_user_preferences.dart';
import 'package:notion_app/domain/reminder/snooze_preset.dart';
import 'package:notion_app/domain/reminder/snooze_preset_labels.dart';

/// Premium bottom sheet: remind later presets (in-app; tray uses a subset on Android).
Future<void> showRemindLaterSheet(
  BuildContext context, {
  required Future<void> Function(SnoozePreset preset) onSelect,
}) {
  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (ctx) {
      return Consumer(
        builder: (ctx, ref, _) {
          final theme = Theme.of(ctx);
          final presets = SnoozePreset.values;
          final prefs = ref.watch(appUserPreferencesProvider).valueOrNull ??
              AppUserPreferences.defaults;
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Material(
                color: JournalColors.paperSurface,
                borderRadius: BorderRadius.circular(18),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 16, 12, 8),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Напомнить позже',
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          IconButton(
                            onPressed: () => Navigator.pop(ctx),
                            icon: const Icon(Icons.close_rounded),
                            visualDensity: VisualDensity.compact,
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
                      child: Text(
                        'Выберите время следующего напоминания. Правило напоминания не меняется.',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: JournalColors.inkTertiary,
                          height: 1.35,
                        ),
                      ),
                    ),
                    const Divider(height: 1),
                    for (final p in presets)
                      ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 2,
                        ),
                        title: Text(
                          p.shortLabelRu,
                          style: theme.textTheme.bodyLarge?.copyWith(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        subtitle: Text(
                          p.sheetSubtitleRu(prefs),
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: JournalColors.inkTertiary,
                          ),
                        ),
                        onTap: () async {
                          Navigator.pop(ctx);
                          await onSelect(p);
                        },
                      ),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
            ),
          );
        },
      );
    },
  );
}
