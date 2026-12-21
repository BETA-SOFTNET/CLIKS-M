import 'dart:js_interop';
import 'package:url_launcher/url_launcher.dart';

import 'cashfree_checkout_result.dart';

@JS('openCashfreeCheckout')
external bool _jsOpenCashfreeCheckout(String sessionId, String mode);

/// Opens Cashfree Checkout via the Cashfree v3 JS SDK on web, with URL fallback.
Future<CashfreeCheckoutOutcome> openCashfreeCheckout({
  required String orderId,
  required String paymentSessionId,
  String mode = 'production',
}) async {
  final cleanOrderId = orderId.trim();
  final session = paymentSessionId.trim();
  if (cleanOrderId.isEmpty || session.isEmpty) {
    return const CashfreeCheckoutOutcome(
      status: CashfreeCheckoutStatus.missingSession,
      message: 'Missing order_id or payment_session_id from server.',
    );
  }
  try {
    final launched = _jsOpenCashfreeCheckout(session, mode);
    if (launched) {
      return CashfreeCheckoutOutcome(
        status: CashfreeCheckoutStatus.verified,
        orderId: cleanOrderId,
      );
    }
  } catch (_) {}

  final isSandbox = mode.trim().toLowerCase() == 'sandbox';
  final host = isSandbox ? 'payments-test.cashfree.com' : 'payments.cashfree.com';
  final uri = Uri.parse('https://$host/order/#$session');
  final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
  return CashfreeCheckoutOutcome(
    status: launched
        ? CashfreeCheckoutStatus.verified
        : CashfreeCheckoutStatus.failed,
    orderId: cleanOrderId,
    message: launched ? null : 'Could not open Cashfree checkout.',
  );
}
