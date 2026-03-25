import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notion_app/core/providers/reminder_providers.dart';
import 'package:notion_app/core/providers/wifi_map_providers.dart';
import 'package:notion_app/core/reminder/reminder_monitoring_coverage.dart';
import 'package:notion_app/core/reminder/reminder_presentation.dart';
import 'package:notion_app/core/reminder/reminder_snooze_formatter.dart';
import 'package:notion_app/core/reminder/reminder_visual_tokens.dart';
import 'package:notion_app/core/widgets/premium_focus_nudge.dart';
import 'package:notion_app/core/theme/journal_colors.dart';
import 'package:notion_app/core/utils/day_key.dart';
import 'package:notion_app/domain/enums/reminder_rule_kind.dart';
import 'package:notion_app/domain/map/geofence_map_picker_defaults.dart';
import 'package:notion_app/domain/reminder/reminder_platform_capabilities.dart';
import 'package:notion_app/domain/reminder/reminder_payload.dart';
import 'package:notion_app/features/day/presentation/widgets/premium_time_wheel_sheet.dart';
import 'package:notion_app/features/day/presentation/widgets/remind_later_sheet.dart';
import 'package:notion_app/features/entry/application/entry_editor_notifier.dart';
import 'package:notion_app/features/entry/application/entry_editor_state.dart';
import 'package:notion_app/features/entry/presentation/widgets/geofence_reminder_editor_sheet.dart';
import 'package:notion_app/features/entry/presentation/widgets/wifi_reminder_picker_sheet.dart';

/// Premium reminder block: one active rule per entry, type switch + summary.
class EntryReminderSection extends ConsumerWidget {
  const EntryReminderSection({
    super.key,
    required this.entryId,
  });

  final String entryId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(entryEditorProvider(entryId));
    final notifier = ref.read(entryEditorProvider(entryId).notifier);

    return async.when(
      loading: () => const SizedBox.shrink(),
      error: (e, _) => const SizedBox.shrink(),
      data: (s) => _ReminderBody(
        state: s,
        notifier: notifier,
      ),
    );
  }
}

class _ReminderBody extends ConsumerWidget {
  const _ReminderBody({
    required this.state,
    required this.notifier,
  });

  final EntryEditorState state;
  final EntryEditorNotifier notifier;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final p = state.reminderPayload;

    ReminderPresentation? presentation;
    if (p != null) {
      final snooze = state.activeSnooze;
      final snoozeActive = snooze != null && snooze.isActive;
      final snoozeLine =
          snoozeActive ? ReminderSnoozeFormatter.activeLine(snooze) : null;
      final snoozeChip =
          snoozeActive ? ReminderSnoozeFormatter.compactChip(snooze) : null;
      final cap = ref.watch(eventReminderCapabilityProvider).valueOrNull;
      final meta = ref.watch(reminderEngineMetadataProvider).valueOrNull;
      String? coverageLine;
      if (cap != null && meta != null) {
        coverageLine = ReminderMonitoringCoverageFormatter.subtleLineRu(
          ruleKind: p.ruleKind,
          capability: cap,
          metadata: meta,
        );
      }
      presentation = ReminderPresentation.fromPayload(
        payload: p,
        snoozeLine: snoozeLine,
        snoozeCompactChip: snoozeChip,
        coverageSubtleLine: coverageLine,
      );
    }

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            JournalColors.paperSurface,
            JournalColors.paperMuted.withValues(alpha: 0.42),
          ],
        ),
        border: Border.all(
          color: JournalColors.accentLine.withValues(alpha: 0.2),
        ),
        boxShadow: [
          BoxShadow(
            color: JournalColors.shadow.withValues(alpha: 0.07),
            blurRadius: 22,
            offset: const Offset(0, 9),
            spreadRadius: -4,
          ),
        ],
      ),
      child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Напоминание',
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
            letterSpacing: -0.2,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Выберите тип · повторное нажатие снимает',
          style: theme.textTheme.bodySmall?.copyWith(
            color: JournalColors.inkTertiary,
            height: 1.25,
            fontSize: 12.5,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            for (final k in ReminderRuleKind.values)
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 3),
                  child: _ReminderKindOrb(
                    kind: k,
                    selected: state.reminderEnabled && p?.ruleKind == k,
                    muted: !state.reminderEnabled,
                    onTap: () {
                      HapticFeedback.selectionClick();
                      if (state.reminderEnabled && p?.ruleKind == k) {
                        notifier.setReminderEnabled(false);
                      } else {
                        notifier.setReminderKind(k);
                      }
                    },
                  ),
                ),
              ),
          ],
        ),
        if (state.reminderEnabled) ...[
          const SizedBox(height: 14),
          if (p != null && presentation != null)
            ReminderVisualTokens.expandedInteractiveCard(
              context,
              kind: presentation.kind,
              primary: presentation.primaryLine,
              secondary: presentation.secondaryLine,
              onTap: () {
                if (p is DateTimeReminderPayload) {
                  unawaited(
                    _openDateTimeWheel(context, notifier, p),
                  );
                } else if (p is GeofenceReminderPayload) {
                  unawaited(
                    _openGeofenceSheet(ref, context, notifier, p),
                  );
                } else if (p is WifiReminderPayload) {
                  unawaited(
                    _openWifiSheet(ref, context, notifier, p),
                  );
                }
              },
            ),
          if (presentation != null && presentation.hasActiveSnooze) ...[
            const SizedBox(height: 10),
            ReminderVisualTokens.snoozeStatusChip(
              context,
              line: presentation.snoozeLine ?? '',
              onClear: () => notifier.clearReminderSnooze(),
            ),
          ],
          if (p != null && !state.draft.isCompleted) ...[
            const SizedBox(height: 10),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: () {
                  showRemindLaterSheet(
                    context,
                    onSelect: notifier.applyRemindLater,
                  );
                },
                icon: Icon(
                  Icons.schedule_send_outlined,
                  size: 18,
                  color: JournalColors.accentLine.withValues(alpha: 0.9),
                ),
                label: const Text('Напомнить позже'),
                style: TextButton.styleFrom(
                  foregroundColor: JournalColors.accentLine,
                ),
              ),
            ),
          ],
          const SizedBox(height: 4),
          if (p is GeofenceReminderPayload)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(
                'Срабатывает при входе или выходе из зоны — не пока вы внутри.',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: JournalColors.inkTertiary,
                  height: 1.35,
                  fontSize: 12.5,
                ),
              ),
            ),
          if (p is WifiReminderPayload)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(
                'Срабатывает при смене сети; краткие обрывы могут игнорироваться.',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: JournalColors.inkTertiary,
                  height: 1.35,
                  fontSize: 12.5,
                ),
              ),
            ),
          if (p != null &&
              (p is GeofenceReminderPayload || p is WifiReminderPayload))
            _EventCoverageFootnote(payload: p),
        ],
      ],
    ),
    );
  }

  static Future<void> _openDateTimeWheel(
    BuildContext context,
    EntryEditorNotifier notifier,
    DateTimeReminderPayload p,
  ) async {
    final date = p.dateKey.isEmpty ? DateTime.now() : dateFromDayKey(p.dateKey);
    await showPremiumTimeWheelSheet(
      context: context,
      initialDate: date,
      initialMinutesFromMidnight: p.minutesFromMidnight,
      onApply: (dk, mins) async {
        notifier.setReminderPayload(
          DateTimeReminderPayload(
            dateKey: dk,
            minutesFromMidnight: mins,
          ),
        );
      },
    );
  }

  static Future<void> _openGeofenceSheet(
    WidgetRef ref,
    BuildContext context,
    EntryEditorNotifier notifier,
    GeofenceReminderPayload initial,
  ) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => GeofenceReminderEditorSheet(
        initial: initial,
        onPickFromMap: (lat, lng, r) async {
          final picker = ref.read(journalMapPlacePickerProvider);
          final st = ref.read(entryEditorProvider(notifier.arg)).valueOrNull;
          final g = st?.reminderPayload is GeofenceReminderPayload
              ? st!.reminderPayload! as GeofenceReminderPayload
              : null;
          final form = GeofenceReminderPayload(
            placeLabel: g?.placeLabel ?? GeofenceMapPickerDefaults.defaultPlaceLabel,
            latitude: lat,
            longitude: lng,
            radiusMeters: r,
            triggerOnEnter: g?.triggerOnEnter ?? true,
            triggerOnExit: g?.triggerOnExit ?? false,
            addressLine: g?.addressLine,
            enterDelayMinutes: g?.enterDelayMinutes ?? 0,
            exitDelayMinutes: g?.exitDelayMinutes ?? 0,
          );
          final strategy = GeofenceMapPickerDefaults.strategyForEntryEditor(
            hasPersistedGeofenceReminder: st?.hasPersistedGeofenceReminder ?? false,
            form: form,
          );
          return picker.pickPlace(
            ctx,
            initialLatitude: lat,
            initialLongitude: lng,
            initialRadiusMeters: r,
            locationStrategy: strategy,
          );
        },
        onApply: (v) {
          notifier.setReminderPayload(v);
          Navigator.pop(ctx);
        },
      ),
    );
  }

  static Future<void> _openWifiSheet(
    WidgetRef ref,
    BuildContext context,
    EntryEditorNotifier notifier,
    WifiReminderPayload initial,
  ) async {
    ref.invalidate(currentWifiNetworkSnapshotProvider);
    ref.invalidate(wifiNetworkOptionsProvider);
    final snapshot = await ref.read(currentWifiNetworkSnapshotProvider.future);
    final options = await ref.read(wifiNetworkOptionsProvider.future);
    if (!context.mounted) return;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => WifiReminderPickerSheet(
        initial: initial,
        options: options,
        wifiSnapshot: snapshot,
        onApply: (v) {
          notifier.setReminderPayload(v);
          ref.invalidate(knownWifiNetworksProvider);
          ref.invalidate(wifiNetworkOptionsProvider);
          ref.invalidate(currentWifiNetworkSnapshotProvider);
          Navigator.pop(ctx);
        },
      ),
    );
  }
}

/// One subtle line: gap/degraded from engine metadata, else honest platform hint.
class _EventCoverageFootnote extends ConsumerWidget {
  const _EventCoverageFootnote({required this.payload});

  final ReminderPayload payload;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cap = ref.watch(eventReminderCapabilityProvider).valueOrNull;
    final meta = ref.watch(reminderEngineMetadataProvider).valueOrNull;
    if (cap == null || meta == null) return const SizedBox.shrink();
    final line = ReminderMonitoringCoverageFormatter.subtleLineRu(
      ruleKind: payload.ruleKind,
      capability: cap,
      metadata: meta,
    );
    if (line != null) {
      return Padding(
        padding: const EdgeInsets.only(top: 8),
        child: ReminderVisualTokens.coverageFootnote(context, text: line),
      );
    }
    final plat = ReminderPlatformCapabilities.eventMonitoringFootnoteRu();
    if (plat.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: ReminderVisualTokens.coverageFootnote(context, text: plat),
    );
  }
}

class _ReminderKindOrb extends StatelessWidget {
  const _ReminderKindOrb({
    required this.kind,
    required this.selected,
    required this.muted,
    required this.onTap,
  });

  final ReminderRuleKind kind;
  final bool selected;
  final bool muted;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final icon = ReminderVisualTokens.icon(kind);
    final label = ReminderVisualTokens.kindLabelRu(kind);
    return Opacity(
      opacity: muted && !selected ? 0.5 : 1,
      child: AnimatedScale(
        scale: selected ? 1.0 : 0.96,
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOutCubic,
        child: Column(
        children: [
          PremiumFocusNudge(
            child: Material(
              color: selected
                  ? JournalColors.accentSoft.withValues(alpha: 0.18)
                  : JournalColors.paperMuted.withValues(alpha: 0.38),
              borderRadius: BorderRadius.circular(16),
              child: InkWell(
                onTap: onTap,
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  height: 52,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: selected
                          ? JournalColors.accentSoft.withValues(alpha: 0.45)
                          : JournalColors.paperMuted.withValues(alpha: 0.65),
                      width: selected ? 1.4 : 1,
                    ),
                  ),
                  child: Icon(
                    icon,
                    size: 24,
                    color: selected
                        ? JournalColors.accentSoft
                        : JournalColors.inkSecondary,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: selected
                      ? JournalColors.accentSoft
                      : JournalColors.inkTertiary,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  fontSize: 11,
                ),
          ),
        ],
      ),
      ),
    );
  }
}

