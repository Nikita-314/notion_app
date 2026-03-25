import 'package:flutter/material.dart';
import 'package:notion_app/core/theme/journal_colors.dart';

/// Premium calm empty state — icon in soft circle, title, short body, optional CTA.
class JournalEmptyState extends StatelessWidget {
  const JournalEmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.body,
    this.compact = false,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String body;
  final bool compact;

  /// Shown as [TextButton] below the body when both set.
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final pad = compact
        ? const EdgeInsets.symmetric(vertical: 16, horizontal: 4)
        : const EdgeInsets.symmetric(vertical: 28);
    final iconSize = compact ? 26.0 : 40.0;

    return Padding(
      padding: pad,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: EdgeInsets.all(compact ? 12 : 18),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: JournalColors.paperMuted.withValues(alpha: 0.45),
            ),
            child: Icon(
              icon,
              size: iconSize,
              color: JournalColors.inkTertiary.withValues(alpha: 0.92),
            ),
          ),
          SizedBox(height: compact ? 12 : 18),
          Text(
            title,
            textAlign: TextAlign.center,
            style: (compact ? theme.textTheme.titleSmall : theme.textTheme.titleMedium)
                ?.copyWith(fontWeight: FontWeight.w600, letterSpacing: -0.2),
          ),
          SizedBox(height: compact ? 6 : 8),
          Text(
            body,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: JournalColors.inkTertiary,
              height: 1.45,
              fontSize: compact ? 13.5 : null,
            ),
          ),
          if (actionLabel != null && onAction != null) ...[
            SizedBox(height: compact ? 12 : 16),
            TextButton(
              onPressed: onAction,
              child: Text(actionLabel!),
            ),
          ],
        ],
      ),
    );
  }
}

/// Inline hint strip for secondary screens (calendar month, books list).
class JournalEmptyHintStrip extends StatelessWidget {
  const JournalEmptyHintStrip({
    super.key,
    required this.text,
    this.icon = Icons.info_outline_rounded,
  });

  final String text;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: JournalColors.paperMuted.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: JournalColors.paperMuted.withValues(alpha: 0.85),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            size: 20,
            color: JournalColors.inkTertiary,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: theme.textTheme.bodySmall?.copyWith(
                color: JournalColors.inkSecondary,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
