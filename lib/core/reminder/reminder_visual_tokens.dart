import 'package:flutter/material.dart';
import 'package:notion_app/core/theme/journal_colors.dart';
import 'package:notion_app/domain/enums/reminder_rule_kind.dart';

/// Shared reminder affordances for DayScreen + editor (one visual language).
abstract final class ReminderVisualTokens {
  static IconData icon(ReminderRuleKind k) {
    switch (k) {
      case ReminderRuleKind.dateTime:
        return Icons.schedule_rounded;
      case ReminderRuleKind.geofence:
        return Icons.place_outlined;
      case ReminderRuleKind.wifi:
        return Icons.wifi_rounded;
    }
  }

  static String kindLabelRu(ReminderRuleKind k) {
    switch (k) {
      case ReminderRuleKind.dateTime:
        return 'Время';
      case ReminderRuleKind.geofence:
        return 'Место';
      case ReminderRuleKind.wifi:
        return 'Wi‑Fi';
    }
  }

  /// Compact pill for collapsed rows (DayScreen).
  static Widget collapsedHintChip(
    BuildContext context, {
    required ReminderRuleKind kind,
    required String line,
  }) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: JournalColors.paperMuted.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: JournalColors.paperMuted.withValues(alpha: 0.75),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon(kind), size: 14, color: JournalColors.inkSecondary),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              line,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.labelSmall?.copyWith(
                color: JournalColors.inkSecondary,
                fontWeight: FontWeight.w500,
                letterSpacing: 0.1,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// DayScreen expanded: premium layered surface — kind label, primary line, tap affordance.
  static Widget dayExpandedReminderSurface(
    BuildContext context, {
    required ReminderRuleKind kind,
    required String primary,
    String? secondary,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);
    return Material(
      color: Colors.transparent,
      elevation: 0,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            color: JournalColors.paperSurface.withValues(alpha: 0.88),
            border: Border.all(
              color: JournalColors.accentLine.withValues(alpha: 0.28),
            ),
            boxShadow: [
              BoxShadow(
                color: JournalColors.shadow.withValues(alpha: 0.09),
                blurRadius: 22,
                offset: const Offset(0, 8),
                spreadRadius: -4,
              ),
            ],
          ),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  width: 4,
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.horizontal(
                      left: Radius.circular(17),
                    ),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        JournalColors.accentSoft,
                        JournalColors.accentSoft.withValues(alpha: 0.45),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          icon(kind),
                          size: 22,
                          color: JournalColors.accentSoft.withValues(alpha: 0.98),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                kindLabelRu(kind).toUpperCase(),
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: JournalColors.inkTertiary,
                                  letterSpacing: 0.55,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 10.5,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                primary,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: JournalColors.inkPrimary,
                                  height: 1.35,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              if (secondary != null && secondary.isNotEmpty) ...[
                                const SizedBox(height: 4),
                                Text(
                                  secondary,
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: JournalColors.inkTertiary,
                                    height: 1.3,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Icon(
                            Icons.arrow_forward_ios_rounded,
                            size: 13,
                            color: JournalColors.inkTertiary.withValues(alpha: 0.55),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Tappable reminder block for DayScreen expanded row — looks like a soft card.
  static Widget expandedInteractiveCard(
    BuildContext context, {
    required ReminderRuleKind kind,
    required String primary,
    String? secondary,
    VoidCallback? onTap,
  }) {
    final inner = expandedSummaryRow(
      context,
      kind: kind,
      primary: primary,
      secondary: secondary,
    );
    if (onTap == null) {
      return inner;
    }
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            JournalColors.accentLine.withValues(alpha: 0.22),
            JournalColors.accentSoft.withValues(alpha: 0.12),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: JournalColors.shadow.withValues(alpha: 0.06),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      padding: const EdgeInsets.all(1.1),
      child: Material(
        color: JournalColors.paperMuted.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(14),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: inner),
                Padding(
                  padding: const EdgeInsets.only(left: 4, top: 2),
                  child: Icon(
                    Icons.chevron_right_rounded,
                    size: 20,
                    color: JournalColors.inkTertiary.withValues(alpha: 0.75),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Expanded summary row (icon + text).
  static Widget expandedSummaryRow(
    BuildContext context, {
    required ReminderRuleKind kind,
    required String primary,
    String? secondary,
  }) {
    final theme = Theme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 2),
          child: Icon(
            icon(kind),
            size: 18,
            color: JournalColors.inkSecondary.withValues(alpha: 0.95),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                primary,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: JournalColors.inkSecondary,
                  height: 1.35,
                  fontWeight: FontWeight.w500,
                ),
              ),
              if (secondary != null && secondary.isNotEmpty) ...[
                const SizedBox(height: 2),
                Text(
                  secondary,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: JournalColors.inkTertiary,
                    height: 1.25,
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  /// Snooze capsule — editor / expanded day row.
  static Widget snoozeStatusChip(
    BuildContext context, {
    required String line,
    VoidCallback? onClear,
  }) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: JournalColors.accentSoft.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: JournalColors.accentLine.withValues(alpha: 0.22),
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.schedule_send_rounded,
            size: 18,
            color: JournalColors.accentLine.withValues(alpha: 0.95),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              line,
              style: theme.textTheme.bodySmall?.copyWith(
                color: JournalColors.accentLine.withValues(alpha: 0.98),
                fontWeight: FontWeight.w500,
                height: 1.3,
              ),
            ),
          ),
          if (onClear != null)
            TextButton(
              onPressed: onClear,
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Text(
                'Снять',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: JournalColors.accentLine,
                ),
              ),
            ),
        ],
      ),
    );
  }

  /// Subtle coverage / limitation line (Wi‑Fi / geo).
  static Widget coverageFootnote(
    BuildContext context, {
    required String text,
  }) {
    final theme = Theme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          Icons.info_outline_rounded,
          size: 15,
          color: JournalColors.inkTertiary.withValues(alpha: 0.85),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: theme.textTheme.labelSmall?.copyWith(
              color: JournalColors.inkTertiary,
              height: 1.35,
            ),
          ),
        ),
      ],
    );
  }
}
