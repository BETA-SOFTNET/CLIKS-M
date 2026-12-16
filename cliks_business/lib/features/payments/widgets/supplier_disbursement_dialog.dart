import 'package:flutter/material.dart';

import 'payment_action_sheet.dart';

/// Bottom-sheet dialog for Pay Supplier (`POST /payments/pay-supplier`).
class RecordSupplierDisbursementDialog extends StatelessWidget {
  final VoidCallback? onCompleted;

  const RecordSupplierDisbursementDialog({super.key, this.onCompleted});

  @override
  Widget build(BuildContext context) {
    return PaymentActionSheet(isSupplier: true, onCompleted: onCompleted);
  }
}
