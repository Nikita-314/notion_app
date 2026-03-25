import 'package:flutter/material.dart';
import 'package:notion_app/core/theme/journal_colors.dart';
import 'package:notion_app/domain/entities/journal_entry.dart';
import 'package:notion_app/domain/enums/journal_entry_visual_status.dart';
import 'package:notion_app/domain/preferences/app_user_preferences.dart';
import 'package:notion_app/domain/preferences/completed_row_style.dart';

/// Premium, muted semantic accents — overridable per status via [AppUserPreferences].
abstract final class TaskStatusColorResolver {
  static Color titleColor({
    required JournalEntry entry,
    required AppUserPreferences prefs,
  }) {
    if (entry.colorOverrideArgb != null) {
      return Color(entry.colorOverrideArgb!);
    }
    if (entry.isCompleted) {
      if (prefs.completedRowStyle == CompletedRowStyle.statusTint) {
        return prefs.colorForVisualStatus(JournalEntryVisualStatus.completed) ??
            JournalColors.successSoft;
      }
      return JournalColors.inkTertiary;
    }
    if (prefs.completedRowStyle == CompletedRowStyle.statusTint) {
      return prefs.colorForVisualStatus(entry.visualStatus) ??
          defaultAccentForVisualStatus(entry.visualStatus);
    }
    return JournalColors.inkPrimary;
  }

  static bool showStrikethroughForCompleted(AppUserPreferences prefs) {
    return prefs.completedRowStyle == CompletedRowStyle.strikethroughMuted ||
        prefs.completedRowStyle == CompletedRowStyle.statusTint;
  }

  /// Delicate defaults when user has not set custom ARGB.
  static Color defaultAccentForVisualStatus(JournalEntryVisualStatus status) {
    switch (status) {
      case JournalEntryVisualStatus.normal:
        return JournalColors.inkPrimary;
      case JournalEntryVisualStatus.completed:
        return JournalColors.successSoft;
      case JournalEntryVisualStatus.deferred:
        return const Color(0xFF8B7355);
      case JournalEntryVisualStatus.important:
        return const Color(0xFF8B5A5A);
      case JournalEntryVisualStatus.hard:
        return const Color(0xFF9A8B4A);
    }
  }
}
