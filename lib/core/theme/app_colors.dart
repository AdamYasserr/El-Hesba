import 'package:flutter/widgets.dart';

/// Brand palette for Al Hesba.
///
/// Swiss-minimal: a warm paper ground, one strong green, and a small set of
/// semantic accents. Use the semantic names (surplus, deficit, attention) in
/// feature code instead of raw hues, so meaning stays consistent.
abstract final class AppColors {
  // Ground and surfaces
  static const paper = Color(0xFFF4F3EE);
  static const surface = Color(0xFFFFFFFF);
  static const line = Color(0xFFE2E0D8);

  // Brand
  static const nile = Color(0xFF0B5D4B);
  static const night = Color(0xFF0F2A24);
  static const mint = Color(0xFF7FD9B9);

  // Text
  static const ink = Color(0xFF14201C);
  static const inkMuted = Color(0xFF5C6862);
  static const onDark = Color(0xFFF4F3EE);
  static const onDarkMuted = Color(0xFFA9BDB5);

  // Semantic
  static const surplus = nile;
  static const attention = Color(0xFFD98A1C);
  static const deficit = Color(0xFFB42318);
}
