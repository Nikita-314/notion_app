import 'package:notion_app/domain/preferences/app_user_preferences.dart';
import 'package:notion_app/domain/preferences/day_list_density.dart';

/// Visual rhythm for DayScreen — one place so compact/comfortable differ coherently.
class DayListDensityTokens {
  const DayListDensityTokens({
    required this.tileOuterBottom,
    required this.tileInnerTop,
    required this.tileInnerBottom,
    required this.tileInnerX,
    required this.tileExpandedBottom,
    required this.titleLineHeight,
    required this.subtitleSize,
    required this.subtitleGapBelowTitle,
    required this.reminderChipGap,
    required this.expandedTopGap,
    required this.expandedSectionGap,
    required this.checkboxVisualSize,
    required this.leadingGapAfterCheckbox,
    required this.noteFieldMaxLines,
    required this.collapsedReminderGap,
    required this.badgeFontSize,
    required this.sectionSpacing,
  });

  final double tileOuterBottom;
  final double tileInnerTop;
  final double tileInnerBottom;
  final double tileInnerX;
  final double tileExpandedBottom;
  final double titleLineHeight;
  final double subtitleSize;
  final double subtitleGapBelowTitle;
  final double reminderChipGap;
  final double expandedTopGap;
  final double expandedSectionGap;
  final double checkboxVisualSize;
  final double leadingGapAfterCheckbox;
  final int noteFieldMaxLines;
  final double collapsedReminderGap;
  final double badgeFontSize;
  final double sectionSpacing;

  factory DayListDensityTokens.from(AppUserPreferences prefs) {
    final c = prefs.dayListDensity == DayListDensity.compact;
    return DayListDensityTokens(
      sectionSpacing: c ? 14 : 20,
      tileOuterBottom: c ? 5 : 11,
      tileInnerTop: c ? 3 : 5,
      tileInnerBottom: c ? 3 : 6,
      tileInnerX: c ? 4 : 6,
      tileExpandedBottom: c ? 9 : 12,
      titleLineHeight: c ? 1.28 : 1.32,
      subtitleSize: c ? 10.5 : 11,
      subtitleGapBelowTitle: c ? 2 : 4,
      reminderChipGap: c ? 6 : 9,
      expandedTopGap: c ? 10 : 14,
      expandedSectionGap: c ? 10 : 12,
      checkboxVisualSize: c ? 24 : 26,
      leadingGapAfterCheckbox: c ? 5 : 7,
      noteFieldMaxLines: c ? 5 : 8,
      collapsedReminderGap: c ? 6 : 8,
      badgeFontSize: c ? 9.5 : 10,
    );
  }
}
