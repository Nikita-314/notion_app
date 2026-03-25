import 'package:flutter/material.dart';
import 'package:notion_app/core/theme/journal_colors.dart';

/// Surface for editor sections — [subtle] for secondary blocks (lighter, less chrome).
class EditorSectionCard extends StatelessWidget {
  const EditorSectionCard({
    super.key,
    required this.child,
    this.title,
    this.subtitle,
    this.subtle = false,
  });

  final Widget child;
  final String? title;
  final String? subtitle;

  /// Lighter card: less padding/shadow — keeps hierarchy under title/reminder.
  final bool subtle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final pad = subtle
        ? const EdgeInsets.fromLTRB(16, 14, 16, 16)
        : const EdgeInsets.fromLTRB(18, 18, 18, 20);
    return Container(
      width: double.infinity,
      padding: pad,
      decoration: BoxDecoration(
        color: JournalColors.paperSurface,
        borderRadius: BorderRadius.circular(subtle ? 18 : 20),
        border: Border.all(
          color: JournalColors.paperMuted.withValues(alpha: subtle ? 0.55 : 0.7),
        ),
        boxShadow: subtle
            ? null
            : [
                BoxShadow(
                  color: JournalColors.shadow.withValues(alpha: 0.06),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                  spreadRadius: -6,
                ),
              ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) ...[
            Text(
              title!,
              style: (subtle ? theme.textTheme.titleSmall : theme.textTheme.titleMedium)
                  ?.copyWith(
                fontWeight: FontWeight.w600,
                letterSpacing: -0.15,
              ),
            ),
            if (subtitle != null) ...[
              const SizedBox(height: 3),
              Text(
                subtitle!,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: JournalColors.inkTertiary,
                  height: 1.35,
                  fontSize: subtle ? 12.5 : null,
                ),
              ),
            ],
            SizedBox(height: subtle ? 10 : 14),
          ],
          child,
        ],
      ),
    );
  }
}
