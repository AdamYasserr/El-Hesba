/// Turns bank and wallet SMS (or notification) text into structured
/// transactions.
///
/// The same parser runs everywhere text arrives from: Android SMS and
/// notification listeners, iOS Shortcuts automations, forwarded emails and
/// statement uploads. Each bank gets its own [BankSmsRule].
library;

export 'src/bank_sms_rule.dart';
export 'src/parsed_transaction.dart';
export 'src/sms_parser.dart';
