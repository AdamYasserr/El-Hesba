/// 4pt spacing scale, radii and layout breakpoints.
abstract final class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 48;

  /// Icon tiles and inline rows.
  static const double radiusSm = 14;

  /// Inputs and small cards.
  static const double radiusMd = 20;

  /// Cards and the hero card.
  static const double radiusLg = 28;

  /// Buttons, chips and the floating phone nav.
  static const double radiusPill = 999;

  /// Minimum tap target.
  static const double tapTarget = 44;

  /// Max width of the main content column on wide screens.
  static const double contentMaxWidth = 1120;
}

/// Width breakpoints. Below [tablet] the app uses a floating bottom bar; from
/// [tablet] up a navigation rail; from [desktop] an extended sidebar with
/// labels.
abstract final class Breakpoints {
  static const double tablet = 600;
  static const double desktop = 900;
}
