import 'package:flutter/material.dart';
import 'package:notion_app/core/theme/journal_colors.dart';

/// Soft, layered elevation without harsh Material defaults.
abstract final class JournalShadows {
  static List<BoxShadow> card(BuildContext context) {
    return [
      BoxShadow(
        color: JournalColors.shadow,
        blurRadius: 28,
        offset: const Offset(0, 14),
        spreadRadius: -8,
      ),
      BoxShadow(
        color: JournalColors.shadow.withValues(alpha: 0.06),
        blurRadius: 6,
        offset: const Offset(0, 2),
      ),
    ];
  }

  static List<BoxShadow> fab() {
    return [
      BoxShadow(
        color: JournalColors.shadow.withValues(alpha: 0.12),
        blurRadius: 24,
        offset: const Offset(0, 10),
        spreadRadius: -6,
      ),
    ];
  }
}
