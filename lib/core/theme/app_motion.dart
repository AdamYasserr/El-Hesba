import 'package:flutter/animation.dart';

/// Motion tokens. Keep animations short and only on transform and opacity.
abstract final class AppMotion {
  static const fast = Duration(milliseconds: 180);
  static const medium = Duration(milliseconds: 220);
  static const slow = Duration(milliseconds: 350);

  static const standard = Curves.easeOutCubic;
  static const exit = Curves.easeIn;

  /// Slight overshoot used by the intro bars.
  static const rise = Cubic(0.2, 0.9, 0.3, 1.2);
}
