import 'dart:js_interop';
import 'package:url_launcher/url_launcher.dart';

@JS('openCashfreeCheckout')
external bool _jsOpenCashfreeCheckout(String sessionId, String mode);

/// Opens Cashfree Checkout via the Cashfree v3 JS SDK on web, with URL fallback.
Future<bool> openCashfreeCheckout({
  required String paymentSessionId,
  String mode = 'production',
}) async {
  final session = paymentSessionId.trim();
  if (session.isEmpty) return false;
  try {
    final launched = _jsOpenCashfreeCheckout(session, mode);
    if (launched) return true;
  } catch (_) {}

  final isSandbox = mode.trim().toLowerCase() == 'sandbox';
  final host = isSandbox ? 'payments-test.cashfree.com' : 'payments.cashfree.com';
  final uri = Uri.parse('https://$host/order/#$session');
  return launchUrl(uri, mode: LaunchMode.externalApplication);
}
