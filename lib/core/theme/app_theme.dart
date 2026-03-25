import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:notion_app/core/theme/journal_colors.dart';

ThemeData buildAppTheme() {
  final base = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: JournalColors.paperBackground,
    splashFactory: InkSparkle.splashFactory,
  );

  final serif = GoogleFonts.frauncesTextTheme(base.textTheme);
  final sans = GoogleFonts.dmSansTextTheme(base.textTheme);

  return base.copyWith(
    colorScheme: ColorScheme.fromSeed(
      seedColor: JournalColors.accentSoft,
      brightness: Brightness.light,
      surface: JournalColors.paperSurface,
    ),
    textTheme: sans.copyWith(
      headlineLarge: serif.headlineLarge?.copyWith(
        fontWeight: FontWeight.w500,
        letterSpacing: -0.6,
        color: JournalColors.inkPrimary,
      ),
      headlineMedium: serif.headlineMedium?.copyWith(
        fontWeight: FontWeight.w500,
        letterSpacing: -0.4,
        color: JournalColors.inkPrimary,
      ),
      titleLarge: sans.titleLarge?.copyWith(
        fontWeight: FontWeight.w600,
        letterSpacing: -0.2,
        color: JournalColors.inkPrimary,
      ),
      titleMedium: sans.titleMedium?.copyWith(
        fontWeight: FontWeight.w600,
        color: JournalColors.inkPrimary,
      ),
      bodyLarge: sans.bodyLarge?.copyWith(
        height: 1.45,
        color: JournalColors.inkPrimary,
      ),
      bodyMedium: sans.bodyMedium?.copyWith(
        height: 1.4,
        color: JournalColors.inkSecondary,
      ),
      labelLarge: sans.labelLarge?.copyWith(
        fontWeight: FontWeight.w600,
        letterSpacing: 0.2,
      ),
    ),
    appBarTheme: const AppBarTheme(
      elevation: 0,
      scrolledUnderElevation: 0,
      backgroundColor: Colors.transparent,
      foregroundColor: JournalColors.inkPrimary,
      systemOverlayStyle: SystemUiOverlayStyle.dark,
    ),
    dividerTheme: const DividerThemeData(
      color: JournalColors.paperMuted,
      thickness: 1,
    ),
    cardTheme: CardThemeData(
      color: JournalColors.paperSurface,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: JournalColors.paperSurface,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: JournalColors.accentSoft, width: 1.4),
      ),
    ),
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return JournalColors.accentSoft;
        }
        return JournalColors.paperMuted;
      }),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
    ),
  );
}
