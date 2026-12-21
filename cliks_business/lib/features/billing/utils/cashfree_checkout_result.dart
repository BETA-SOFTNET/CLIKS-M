enum CashfreeCheckoutStatus {
  verified,
  cancelled,
  failed,
  missingSession,
}

class CashfreeCheckoutOutcome {
  final CashfreeCheckoutStatus status;
  final String? orderId;
  final String? message;

  const CashfreeCheckoutOutcome({
    required this.status,
    this.orderId,
    this.message,
  });
}
