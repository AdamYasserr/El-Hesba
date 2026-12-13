import 'package:flutter/widgets.dart';

/// Brand palette for Al Hesba: Deep Emerald & Ivory.
///
/// 60-30-10: ivory ground (60), deep emerald structure (30), soft gold
/// highlight (10). Rules from the design concept:
/// - Emerald is structure: nav, hero card, primary buttons, intro screen.
///   Never for long body text blocks.
/// - Gold is rare: at most one gold surface per screen, plus the surplus
///   figure and the active tab.
/// - Crisp emerald means progress (savings bars, goal segments, focus rings).
/// - Terracotta means over budget.
///
/// Use the semantic names (surplus, deficit, progress) in feature code instead
/// of raw hues, so meaning stays consistent.
abstract final class AppColors {
  // Ground and surfaces (60)
  static const ivory = Color(0xFFFAF9F6);
  static const surface = Color(0xFFFFFFFF);
  static const surfaceMuted = Color(0xFFF3F7F4);
  static const jade = Color(0xFFE0F7F1);
  static const line = Color(0xFFE2E8E3);
  static const lineStrong = Color(0xFFD3DDD6);

  // Structure (30)
  static const emerald = Color(0xFF0A1F1A);
  static const emeraldRaised = Color(0xFF134537);
  static const emeraldLine = Color(0xFF1D3A31);

  // Highlight (10)
  static const gold = Color(0xFFD4AF37);
  static const goldOnDark = Color(0xFFE0C15A);

  // Text
  static const ink = Color(0xFF1A1F24);
  static const inkMuted = Color(0xFF5E6670);
  static const inkSubtle = Color(0xFF8A8F96);
  static const onDark = Color(0xFFFAF9F6);
  static const onDarkMuted = Color(0xFFA9C2B8);
  static const onDarkIdle = Color(0xFFCFE0D8);

  // Semantic
  static const progress = Color(0xFF32A548);
  static const surplus = Color(0xFF2E6B3F);
  static const deficit = Color(0xFFB2502E);
  static const attention = Color(0xFF8A6100);
}
