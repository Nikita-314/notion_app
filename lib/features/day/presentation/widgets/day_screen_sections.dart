import 'package:flutter/material.dart';
import 'package:notion_app/core/theme/journal_colors.dart';
import 'package:notion_app/features/day/presentation/day_list_density_tokens.dart';

/// Thin divider + «Готово» when completed tasks are grouped at bottom.
class DayCompletedSubheader extends StatelessWidget {
  const DayCompletedSubheader({super.key, required this.tokens});

  final DayListDensityTokens tokens;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: EdgeInsets.only(top: tokens.sectionSpacing + 2, bottom: 8),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 1,
              color: JournalColors.paperMuted.withValues(alpha: 0.65),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              'Готово',
              style: theme.textTheme.labelSmall?.copyWith(
                color: JournalColors.inkTertiary,
                letterSpacing: 1.1,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: Container(
              height: 1,
              color: JournalColors.paperMuted.withValues(alpha: 0.65),
            ),
          ),
        ],
      ),
    );
  }
}

/// Compact header for «Перенесено» block.
class DayCarriedSectionHeader extends StatelessWidget {
  const DayCarriedSectionHeader({super.key, required this.tokens});

  final DayListDensityTokens tokens;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: EdgeInsets.only(top: tokens.sectionSpacing, bottom: 4),
      child: Row(
        children: [
          Icon(
            Icons.subdirectory_arrow_right_rounded,
            size: 16,
            color: JournalColors.inkTertiary.withValues(alpha: 0.85),
          ),
          const SizedBox(width: 8),
          Text(
            'Перенесено',
            style: theme.textTheme.labelLarge?.copyWith(
              color: JournalColors.inkTertiary,
              letterSpacing: 0.9,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
