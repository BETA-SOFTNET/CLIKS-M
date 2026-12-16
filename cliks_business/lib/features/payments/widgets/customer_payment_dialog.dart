import 'package:flutter/material.dart';

import 'payment_action_sheet.dart';

/// Bottom-sheet dialog for Receive Payment (`POST /payments/receive`).
class RecordCustomerPaymentDialog extends StatelessWidget {
  final VoidCallback? onCompleted;

  const RecordCustomerPaymentDialog({super.key, this.onCompleted});

  @override
  Widget build(BuildContext context) {
    return PaymentActionSheet(isSupplier: false, onCompleted: onCompleted);
  }
}
