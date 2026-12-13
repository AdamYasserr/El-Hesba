import 'bank_sms_rule.dart';
import 'parsed_transaction.dart';

/// Runs a message through the registered [BankSmsRule]s.
class SmsParser {
  SmsParser({List<BankSmsRule> rules = const []}) : _rules = List.of(rules);

  final List<BankSmsRule> _rules;

  /// Parses [body]. Rules whose sender check passes are tried first; when no
  /// sender is known every rule is tried. Returns null if nothing matches.
  ParsedTransaction? parse(String body, {String? sender}) {
    final text = normalize(body);
    for (final rule in _rules) {
      if (sender != null && !rule.matchesSender(sender)) continue;
      final result = rule.parse(text);
      if (result != null) return result;
    }
    return null;
  }

  /// Converts Arabic-Indic and Persian digits to Western digits and
  /// collapses whitespace, so rules only need to handle one digit set.
  static String normalize(String input) {
    final buffer = StringBuffer();
    for (final rune in input.runes) {
      if (rune >= 0x0660 && rune <= 0x0669) {
        buffer.writeCharCode(0x30 + rune - 0x0660);
      } else if (rune >= 0x06F0 && rune <= 0x06F9) {
        buffer.writeCharCode(0x30 + rune - 0x06F0);
      } else if (rune == 0x066B) {
        buffer.write('.'); // Arabic decimal separator
      } else if (rune == 0x066C) {
        buffer.write(','); // Arabic thousands separator
      } else {
        buffer.writeCharCode(rune);
      }
    }
    return buffer.toString().replaceAll(RegExp(r'\s+'), ' ').trim();
  }
}
