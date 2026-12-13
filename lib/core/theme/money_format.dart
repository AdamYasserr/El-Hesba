import 'package:intl/intl.dart';

/// Formats money amounts stored in minor units (piastres).
///
/// Always uses Western digits, in both Arabic and English, per the design
/// decision. Amounts are stored as integers to avoid floating-point errors.
String formatMinorUnits(int minorUnits, {int fractionDigits = 0}) {
  final format = NumberFormat.decimalPatternDigits(
    locale: 'en',
    decimalDigits: fractionDigits,
  );
  return format.format(minorUnits / 100);
}
