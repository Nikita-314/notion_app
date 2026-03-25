import 'package:flutter/material.dart';
import 'package:notion_app/core/theme/journal_colors.dart';
import 'package:notion_app/core/theme/journal_shadows.dart';

/// A single “page” of the day journal — paper surface, margin line, soft depth.
class JournalPageCard extends StatelessWidget {
  const JournalPageCard({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: JournalColors.paperSurface,
        borderRadius: BorderRadius.circular(22),
        boxShadow: JournalShadows.card(context),
        border: Border.all(
          color: JournalColors.paperMuted.withValues(alpha: 0.65),
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: Stack(
          children: [
            Positioned(
              left: 12,
              top: 0,
              bottom: 0,
              child: Container(
                width: 3,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      JournalColors.accentSoft.withValues(alpha: 0.45),
                      JournalColors.accentLine.withValues(alpha: 0.55),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(28, 22, 12, 22),
              child: child,
            ),
          ],
        ),
      ),
    );
  }
}
