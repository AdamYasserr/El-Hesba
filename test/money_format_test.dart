import 'package:al_hesba/core/theme/money_format.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('formats piastres as pounds with Western digits', () {
    expect(formatMinorUnits(1250000), '12,500');
    expect(formatMinorUnits(1999, fractionDigits: 2), '19.99');
    expect(formatMinorUnits(-460000), '-4,600');
  });
}
