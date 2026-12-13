import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'app_spacing.dart';

/// Builds the app's [ThemeData].
///
/// Body text uses IBM Plex Sans Arabic (covers Arabic and Latin). Headings and
/// numbers use Readex Pro. Pass [useGoogleFonts] = false in tests to avoid
/// network font fetching.
abstract final class AppTheme {
  static ThemeData light({bool useGoogleFonts = true}) {
    final scheme =
        ColorScheme.fromSeed(
          seedColor: AppColors.nile,
          brightness: Brightness.light,
        ).copyWith(
          primary: AppColors.nile,
          onPrimary: AppColors.onDark,
          secondary: AppColors.mint,
          onSecondary: AppColors.night,
          tertiary: AppColors.attention,
          error: AppColors.deficit,
          surface: AppColors.paper,
          onSurface: AppColors.ink,
          onSurfaceVariant: AppColors.inkMuted,
          outline: AppColors.line,
          outlineVariant: AppColors.line,
          surfaceContainerLowest: AppColors.surface,
          surfaceContainerLow: AppColors.surface,
          surfaceContainer: AppColors.surface,
        );

    final textTheme = _textTheme(useGoogleFonts);

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: AppColors.paper,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.paper,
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
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          side: const BorderSide(color: AppColors.line),
        ),
      ),
      dividerTheme: const DividerThemeData(color: AppColors.line, space: 1),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.nile,
          foregroundColor: AppColors.onDark,
          minimumSize: const Size.fromHeight(48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
          ),
          textStyle: textTheme.labelLarge,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
          borderSide: const BorderSide(color: AppColors.line),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
          borderSide: const BorderSide(color: AppColors.line),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
          borderSide: const BorderSide(color: AppColors.nile, width: 2),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.surface,
        indicatorColor: AppColors.mint.withValues(alpha: 0.45),
        elevation: 0,
        labelTextStyle: WidgetStatePropertyAll(textTheme.labelMedium),
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: AppColors.surface,
        indicatorColor: AppColors.mint.withValues(alpha: 0.45),
        selectedLabelTextStyle: textTheme.labelLarge?.copyWith(
          color: AppColors.nile,
        ),
        unselectedLabelTextStyle: textTheme.labelLarge?.copyWith(
          color: AppColors.inkMuted,
        ),
      ),
    );
  }

  static TextTheme _textTheme(bool useGoogleFonts) {
    TextStyle body(double size, FontWeight weight, double height) {
      final base = TextStyle(
        fontSize: size,
        fontWeight: weight,
        height: height,
        color: AppColors.ink,
      );
      return useGoogleFonts
          ? GoogleFonts.ibmPlexSansArabic(textStyle: base)
          : base;
    }

    TextStyle display(double size, FontWeight weight, double height) {
      final base = TextStyle(
        fontSize: size,
        fontWeight: weight,
        height: height,
        color: AppColors.ink,
      );
      return useGoogleFonts ? GoogleFonts.readexPro(textStyle: base) : base;
    }

    return TextTheme(
      displayLarge: display(48, FontWeight.w600, 1.1),
      displayMedium: display(36, FontWeight.w600, 1.15),
      displaySmall: display(28, FontWeight.w600, 1.2),
      headlineMedium: display(24, FontWeight.w600, 1.25),
      headlineSmall: display(20, FontWeight.w600, 1.3),
      titleLarge: display(18, FontWeight.w600, 1.3),
      titleMedium: body(16, FontWeight.w600, 1.4),
      titleSmall: body(14, FontWeight.w600, 1.4),
      bodyLarge: body(16, FontWeight.w400, 1.6),
      bodyMedium: body(14, FontWeight.w400, 1.6),
      bodySmall: body(12, FontWeight.w400, 1.5),
      labelLarge: body(14, FontWeight.w600, 1.3),
      labelMedium: body(12, FontWeight.w500, 1.3),
      labelSmall: body(11, FontWeight.w500, 1.3),
    );
  }
}
