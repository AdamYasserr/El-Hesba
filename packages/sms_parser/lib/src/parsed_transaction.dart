/// Money in or out of the user's account.
enum TransactionDirection { debit, credit }

/// A transaction extracted from one message.
///
/// Amounts are integers in minor units (piastres for EGP) to avoid
/// floating-point errors. This mirrors `transactions.amount_minor` in the
/// database.
class ParsedTransaction {
  const ParsedTransaction({
    required this.bankId,
    required this.direction,
    required this.amountMinor,
    this.currency = 'EGP',
    this.merchant,
    this.accountHint,
    this.occurredAt,
    this.availableBalanceMinor,
  });

  /// Identifier of the rule that matched, for example `cib` or `nbe`.
  final String bankId;
  final TransactionDirection direction;
  final int amountMinor;

  /// ISO 4217 code.
  final String currency;

  /// Merchant or counterparty name as written in the message.
  final String? merchant;

  /// Masked card or account digits, for example `1234`.
  final String? accountHint;

  /// When the bank says it happened. Null if the message has no date, in
  /// which case the caller should use the time the message was received.
  final DateTime? occurredAt;

  final int? availableBalanceMinor;

  @override
  String toString() =>
      'ParsedTransaction($bankId, $direction, $amountMinor $currency, '
      'merchant: $merchant, account: $accountHint)';
}
