import 'parsed_transaction.dart';

/// Parsing rule for one bank or wallet's message format.
abstract interface class BankSmsRule {
  /// Stable identifier, stored with each parsed transaction.
  String get bankId;

  /// Cheap check on the sender id (for example `CIB` or `NBE`), so the full
  /// [parse] only runs on likely matches. [sender] may be null when the text
  /// came from somewhere without a sender, such as an iOS Shortcut.
  bool matchesSender(String? sender);

  /// Returns a transaction, or null if this message is not a transaction
  /// (OTPs, promotions, balance reminders).
  ParsedTransaction? parse(String body);
}
