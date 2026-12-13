import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'app_spacing.dart';

/// Builds the app's [ThemeData] for the Deep Emerald & Ivory design.
///
/// One type family, Alexandria, covers Arabic and Latin: 600 for headings and
/// numbers, 400 to 500 for body. Numbers use tabular figures. Pass
/// [useGoogleFonts] = false in tests to avoid network font fetching.
abstract final class AppTheme {
  static ThemeData light({bool useGoogleFonts = true}) {
    final scheme =
        ColorScheme.fromSeed(
          seedColor: AppColors.emerald,
          brightness: Brightness.light,
        ).copyWith(
          primary: AppColors.emerald,
          onPrimary: AppColors.onDark,
          primaryContainer: AppColors.jade,
          onPrimaryContainer: AppColors.emerald,
          secondary: AppColors.gold,
          onSecondary: AppColors.emerald,
          tertiary: AppColors.progress,
          onTertiary: AppColors.onDark,
          error: AppColors.deficit,
          onError: AppColors.onDark,
          surface: AppColors.ivory,
          onSurface: AppColors.ink,
          onSurfaceVariant: AppColors.inkMuted,
          outline: AppColors.lineStrong,
          outlineVariant: AppColors.line,
          surfaceContainerLowest: AppColors.surface,
          surfaceContainerLow: AppColors.surface,
          surfaceContainer: AppColors.surface,
          surfaceContainerHigh: AppColors.surfaceMuted,
        );

    final textTheme = _textTheme(useGoogleFonts);
    final pill = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: AppColors.ivory,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.ivory,
        foregroundColor: AppColors.ink,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge,
      ),
      cardTheme: CardThemeData(
        color: AppColors.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          side: const BorderSide(color: AppColors.line),
        ),
      ),
      dividerTheme: const DividerThemeData(color: AppColors.line, space: 1),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.emerald,
          foregroundColor: AppColors.onDark,
          minimumSize: const Size(0, 48),
          padding: const EdgeInsets.symmetric(horizontal: 22),
          shape: pill,
          textStyle: textTheme.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.ink,
          minimumSize: const Size(0, AppSpacing.tapTarget),
          padding: const EdgeInsets.symmetric(horizontal: 18),
          side: const BorderSide(color: AppColors.lineStrong),
          shape: pill,
          textStyle: textTheme.labelLarge,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.emerald,
          minimumSize: const Size(0, AppSpacing.tapTarget),
          shape: pill,
          textStyle: textTheme.labelLarge,
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.surface,
        selectedColor: AppColors.emerald,
        side: const BorderSide(color: AppColors.lineStrong),
        shape: pill,
        labelStyle: textTheme.labelLarge,
        secondaryLabelStyle: textTheme.labelLarge?.copyWith(
          color: AppColors.onDark,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
          borderSide: const BorderSide(color: AppColors.lineStrong),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
          borderSide: const BorderSide(color: AppColors.lineStrong),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
          borderSide: const BorderSide(color: AppColors.progress, width: 2),
        ),
        hintStyle: textTheme.bodyMedium?.copyWith(color: AppColors.inkSubtle),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.progress,
        linearTrackColor: AppColors.line,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.emerald,
        surfaceTintColor: AppColors.emerald,
        indicatorColor: AppColors.gold,
        indicatorShape: pill,
        elevation: 0,
        height: 68,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            color: states.contains(WidgetState.selected)
                ? AppColors.emerald
                : AppColors.onDarkIdle,
          ),
        ),
        labelTextStyle: WidgetStatePropertyAll(
          textTheme.labelMedium?.copyWith(color: AppColors.onDark),
        ),
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: AppColors.emerald,
        indicatorColor: AppColors.gold,
        indicatorShape: pill,
        selectedIconTheme: const IconThemeData(color: AppColors.emerald),
        unselectedIconTheme: const IconThemeData(color: AppColors.onDarkIdle),
        selectedLabelTextStyle: textTheme.labelLarge?.copyWith(
          color: AppColors.onDark,
        ),
        unselectedLabelTextStyle: textTheme.labelLarge?.copyWith(
          color: AppColors.onDarkIdle,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  static TextTheme _textTheme(bool useGoogleFonts) {
    TextStyle style(double size, FontWeight weight, double height) {
      final base = TextStyle(
        fontSize: size,
        fontWeight: weight,
        height: height,
        color: AppColors.ink,
        fontFeatures: const [FontFeature.tabularFigures()],
      );
      return useGoogleFonts ? GoogleFonts.alexandria(textStyle: base) : base;
    }

    return TextTheme(
      displayLarge: style(48, FontWeight.w600, 1.2),
      displayMedium: style(40, FontWeight.w600, 1.2),
      displaySmall: style(32, FontWeight.w600, 1.2),
      headlineMedium: style(28, FontWeight.w600, 1.25),
      headlineSmall: style(22, FontWeight.w600, 1.3),
      titleLarge: style(18, FontWeight.w600, 1.3),
      titleMedium: style(16, FontWeight.w600, 1.4),
      titleSmall: style(14, FontWeight.w600, 1.4),
      bodyLarge: style(16, FontWeight.w400, 1.5),
      bodyMedium: style(14, FontWeight.w400, 1.5),
      bodySmall: style(13, FontWeight.w400, 1.45),
      labelLarge: style(14, FontWeight.w600, 1.3),
      labelMedium: style(13, FontWeight.w500, 1.3),
      labelSmall: style(12, FontWeight.w500, 1.3),
    );
  }
}
