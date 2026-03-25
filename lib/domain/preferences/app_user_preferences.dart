import 'package:flutter/material.dart';
import 'package:notion_app/domain/enums/journal_entry_visual_status.dart';
import 'package:notion_app/domain/preferences/completed_row_style.dart';
import 'package:notion_app/domain/preferences/day_completed_list_mode.dart';
import 'package:notion_app/domain/preferences/day_list_density.dart';

/// Local user preferences — single row in Drift, future sync-friendly field set.
class AppUserPreferences {
  const AppUserPreferences({
    required this.morningMinutesFromMidnight,
    required this.afternoonMinutesFromMidnight,
    required this.eveningMinutesFromMidnight,
    required this.completeOnNotificationAction,
    required this.dayCompletedMode,
    required this.completedRowStyle,
    required this.groupCarriedSection,
    required this.dayListDensity,
    this.entryEditorSplitFields = false,
    this.welcomeExperienceCompleted = true,
    this.colorNormalArgb,
    this.colorCompletedArgb,
    this.colorDeferredArgb,
    this.colorImportantArgb,
    this.colorHardArgb,
  });

  final int morningMinutesFromMidnight;
  final int afternoonMinutesFromMidnight;
  final int eveningMinutesFromMidnight;

  final bool completeOnNotificationAction;

  final DayCompletedListMode dayCompletedMode;
  final CompletedRowStyle completedRowStyle;
  final bool groupCarriedSection;
  final DayListDensity dayListDensity;

  /// Separate title + notes fields in entry editor; `false` = single multiline field.
  final bool entryEditorSplitFields;

  /// `false` until the user finishes or skips the first-run welcome layer.
  final bool welcomeExperienceCompleted;

  /// Nullable ARGB overrides; null = use built-in premium defaults.
  final int? colorNormalArgb;
  final int? colorCompletedArgb;
  final int? colorDeferredArgb;
  final int? colorImportantArgb;
  final int? colorHardArgb;

  static const AppUserPreferences defaults = AppUserPreferences(
    morningMinutesFromMidnight: 9 * 60,
    afternoonMinutesFromMidnight: 14 * 60,
    eveningMinutesFromMidnight: 19 * 60,
    completeOnNotificationAction: true,
    dayCompletedMode: DayCompletedListMode.mixed,
    completedRowStyle: CompletedRowStyle.strikethroughMuted,
    groupCarriedSection: true,
    dayListDensity: DayListDensity.comfortable,
    entryEditorSplitFields: false,
    welcomeExperienceCompleted: true,
  );

  Color? colorForVisualStatus(JournalEntryVisualStatus status) {
    final v = switch (status) {
      JournalEntryVisualStatus.normal => colorNormalArgb,
      JournalEntryVisualStatus.completed => colorCompletedArgb,
      JournalEntryVisualStatus.deferred => colorDeferredArgb,
      JournalEntryVisualStatus.important => colorImportantArgb,
      JournalEntryVisualStatus.hard => colorHardArgb,
    };
    if (v == null) return null;
    return Color(v);
  }

  AppUserPreferences copyWith({
    int? morningMinutesFromMidnight,
    int? afternoonMinutesFromMidnight,
    int? eveningMinutesFromMidnight,
    bool? completeOnNotificationAction,
    DayCompletedListMode? dayCompletedMode,
    CompletedRowStyle? completedRowStyle,
    bool? groupCarriedSection,
    DayListDensity? dayListDensity,
    bool? entryEditorSplitFields,
    bool? welcomeExperienceCompleted,
    int? colorNormalArgb,
    int? colorCompletedArgb,
    int? colorDeferredArgb,
    int? colorImportantArgb,
    int? colorHardArgb,
    bool clearColorNormal = false,
    bool clearColorCompleted = false,
    bool clearColorDeferred = false,
    bool clearColorImportant = false,
    bool clearColorHard = false,
  }) {
    return AppUserPreferences(
      morningMinutesFromMidnight:
          morningMinutesFromMidnight ?? this.morningMinutesFromMidnight,
      afternoonMinutesFromMidnight:
          afternoonMinutesFromMidnight ?? this.afternoonMinutesFromMidnight,
      eveningMinutesFromMidnight:
          eveningMinutesFromMidnight ?? this.eveningMinutesFromMidnight,
      completeOnNotificationAction:
          completeOnNotificationAction ?? this.completeOnNotificationAction,
      dayCompletedMode: dayCompletedMode ?? this.dayCompletedMode,
      completedRowStyle: completedRowStyle ?? this.completedRowStyle,
      groupCarriedSection: groupCarriedSection ?? this.groupCarriedSection,
      dayListDensity: dayListDensity ?? this.dayListDensity,
      entryEditorSplitFields:
          entryEditorSplitFields ?? this.entryEditorSplitFields,
      welcomeExperienceCompleted:
          welcomeExperienceCompleted ?? this.welcomeExperienceCompleted,
      colorNormalArgb: clearColorNormal ? null : (colorNormalArgb ?? this.colorNormalArgb),
      colorCompletedArgb:
          clearColorCompleted ? null : (colorCompletedArgb ?? this.colorCompletedArgb),
      colorDeferredArgb:
          clearColorDeferred ? null : (colorDeferredArgb ?? this.colorDeferredArgb),
      colorImportantArgb:
          clearColorImportant ? null : (colorImportantArgb ?? this.colorImportantArgb),
      colorHardArgb: clearColorHard ? null : (colorHardArgb ?? this.colorHardArgb),
    );
  }
}
