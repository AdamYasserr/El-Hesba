import 'package:sms_parser/sms_parser.dart';
import 'package:test/test.dart';

/// Test-only rule for a made-up bank format, showing how real rules plug in.
class _FakeBankRule implements BankSmsRule {
  static final _pattern = RegExp(
    r'Purchase of EGP ([\d,]+(?:\.\d{1,2})?) at (.+?) with card \*(\d{4})',
  );

  @override
  String get bankId => 'fake';

  @override
  bool matchesSender(String? sender) => sender == 'FAKEBANK';

  @override
  ParsedTransaction? parse(String body) {
    final m = _pattern.firstMatch(body);
    if (m == null) return null;
    final amount = double.parse(m.group(1)!.replaceAll(',', ''));
    return ParsedTransaction(
      bankId: bankId,
      direction: TransactionDirection.debit,
      amountMinor: (amount * 100).round(),
      merchant: m.group(2),
      accountHint: m.group(3),
    );
  }
}

void main() {
  group('SmsParser', () {
    test('returns null when no rules are registered', () {
      expect(SmsParser().parse('Purchase of EGP 100 at X'), isNull);
    });

    test('parses with a registered rule', () {
      final parser = SmsParser(rules: [_FakeBankRule()]);
      final result = parser.parse(
        'Purchase of EGP 1,250.50 at Carrefour Maadi with card *1234',
        sender: 'FAKEBANK',
      );
      expect(result, isNotNull);
      expect(result!.amountMinor, 125050);
      expect(result.direction, TransactionDirection.debit);
      expect(result.merchant, 'Carrefour Maadi');
      expect(result.accountHint, '1234');
    });

    test('skips rules whose sender does not match', () {
      final parser = SmsParser(rules: [_FakeBankRule()]);
      expect(
        parser.parse(
          'Purchase of EGP 10 at Shop with card *1234',
          sender: 'OTHER',
        ),
        isNull,
      );
    });

    test('ignores non-transaction messages such as OTPs', () {
      final parser = SmsParser(rules: [_FakeBankRule()]);
      expect(
        parser.parse(
          'Your OTP is 482913. Do not share it.',
          sender: 'FAKEBANK',
        ),
        isNull,
      );
    });
  });

  group('normalize', () {
    test('converts Arabic-Indic digits and separators', () {
      expect(SmsParser.normalize('مبلغ ١٢٬٥٠٠٫٧٥ ج.م'), 'مبلغ 12,500.75 ج.م');
    });

    test('collapses whitespace', () {
      expect(SmsParser.normalize('  a \n\t b  '), 'a b');
    });
  });
}
