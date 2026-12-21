import 'package:url_launcher/url_launcher.dart';

/// Opens Cashfree hosted checkout on non-web platforms.
Future<bool> openCashfreeCheckout({
  required String paymentSessionId,
  String mode = 'production',
}) async {
  final session = paymentSessionId.trim();
  if (session.isEmpty) return false;
  final isSandbox = mode.trim().toLowerCase() == 'sandbox';
  final host = isSandbox ? 'payments-test.cashfree.com' : 'payments.cashfree.com';
  final uri = Uri.parse('https://$host/order/#$session');
  return launchUrl(uri, mode: LaunchMode.externalApplication);
}
