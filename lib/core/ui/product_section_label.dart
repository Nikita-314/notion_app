import 'package:flutter/material.dart';
import 'package:notion_app/core/theme/journal_colors.dart';

/// Unified section captions across day, settings, books, calendar.
TextStyle productSectionCaptionStyle(BuildContext context) {
  return Theme.of(context).textTheme.labelLarge?.copyWith(
        color: JournalColors.inkTertiary,
        letterSpacing: 0.85,
        fontWeight: FontWeight.w500,
      ) ??
      const TextStyle();
}
