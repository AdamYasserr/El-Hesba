/// 4pt spacing scale and layout breakpoints.
abstract final class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 48;

  static const double radiusSm = 8;
  static const double radiusMd = 12;
  static const double radiusLg = 20;

  /// Max width of the main content column on wide screens.
  static const double contentMaxWidth = 1120;
}

/// Width breakpoints. Below [tablet] the app uses a bottom navigation bar;
/// from [tablet] up it uses a navigation rail; from [desktop] an extended
/// sidebar with labels.
abstract final class Breakpoints {
  static const double tablet = 600;
  static const double desktop = 900;
}
