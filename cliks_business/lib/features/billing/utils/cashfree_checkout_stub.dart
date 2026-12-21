import 'dart:async';
import 'dart:io' show Platform;

import 'package:flutter_cashfree_pg_sdk/api/cferrorresponse/cferrorresponse.dart';
import 'package:flutter_cashfree_pg_sdk/api/cfpayment/cfwebcheckoutpayment.dart';
import 'package:flutter_cashfree_pg_sdk/api/cfpaymentgateway/cfpaymentgatewayservice.dart';
import 'package:flutter_cashfree_pg_sdk/api/cfsession/cfsession.dart';
import 'package:flutter_cashfree_pg_sdk/utils/cfenums.dart';
import 'package:url_launcher/url_launcher.dart';

import 'cashfree_checkout_result.dart';

/// Opens Cashfree checkout on mobile via `flutter_cashfree_pg_sdk` and falls
/// back to hosted URL launch on desktop targets.
Future<CashfreeCheckoutOutcome> openCashfreeCheckout({
  required String orderId,
  required String paymentSessionId,
  String mode = 'production',
}) async {
  final cleanOrderId = orderId.trim();
  final cleanSession = paymentSessionId.trim();
  if (cleanOrderId.isEmpty || cleanSession.isEmpty) {
    return const CashfreeCheckoutOutcome(
      status: CashfreeCheckoutStatus.missingSession,
      message: 'Missing order_id or payment_session_id from server.',
    );
  }

  if (Platform.isAndroid || Platform.isIOS) {
    final completer = Completer<CashfreeCheckoutOutcome>();
    final env = mode.trim().toLowerCase() == 'sandbox'
        ? CFEnvironment.SANDBOX
        : CFEnvironment.PRODUCTION;

    try {
      final session = CFSessionBuilder()
          .setEnvironment(env)
          .setOrderId(cleanOrderId)
          .setPaymentSessionId(cleanSession)
          .build();

      final payment = CFWebCheckoutPaymentBuilder()
          .setSession(session)
          .build();

      final service = CFPaymentGatewayService();
      service.setCallback(
        (String verifiedOrderId) {
          if (!completer.isCompleted) {
            completer.complete(
              CashfreeCheckoutOutcome(
                status: CashfreeCheckoutStatus.verified,
                orderId: verifiedOrderId.trim().isNotEmpty
                    ? verifiedOrderId.trim()
                    : cleanOrderId,
              ),
            );
          }
        },
        (CFErrorResponse errorResponse, String failedOrderId) {
          if (!completer.isCompleted) {
            final msg = (errorResponse.getMessage() ?? '').trim();
            final status = (errorResponse.getStatus() ?? '').toUpperCase();
            final code = (errorResponse.getCode() ?? '').toUpperCase();
            final isCancelled = status == 'CANCELLED' ||
                code.contains('CANCEL') ||
                msg.toLowerCase().contains('cancel');
            completer.complete(
              CashfreeCheckoutOutcome(
                status: isCancelled
                    ? CashfreeCheckoutStatus.cancelled
                    : CashfreeCheckoutStatus.failed,
                orderId: failedOrderId.trim().isNotEmpty
                    ? failedOrderId.trim()
                    : cleanOrderId,
                message: msg.isNotEmpty
                    ? msg
                    : (isCancelled
                        ? 'Payment was cancelled.'
                        : 'Cashfree checkout failed.'),
              ),
            );
          }
        },
      );

      service.doPayment(payment);
      return await completer.future.timeout(
        const Duration(minutes: 10),
        onTimeout: () => CashfreeCheckoutOutcome(
          status: CashfreeCheckoutStatus.failed,
          orderId: cleanOrderId,
          message: 'Payment checkout timed out.',
        ),
      );
    } catch (e) {
      return CashfreeCheckoutOutcome(
        status: CashfreeCheckoutStatus.failed,
        orderId: cleanOrderId,
        message: e.toString(),
      );
    }
  }

  final isSandbox = mode.trim().toLowerCase() == 'sandbox';
  final host = isSandbox ? 'payments-test.cashfree.com' : 'payments.cashfree.com';
  final uri = Uri.parse('https://$host/order/#$cleanSession');
  final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
  return CashfreeCheckoutOutcome(
    status: launched
        ? CashfreeCheckoutStatus.verified
        : CashfreeCheckoutStatus.failed,
    orderId: cleanOrderId,
    message: launched ? null : 'Could not open Cashfree checkout.',
  );
}
