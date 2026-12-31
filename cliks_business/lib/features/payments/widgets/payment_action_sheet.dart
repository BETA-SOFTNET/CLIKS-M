import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/localization/l10n_ext.dart';
import '../../../core/theme/app_colors.dart';
import '../../../widgets/app_ui_kit.dart';
import '../models/transaction_models.dart';
import '../providers/transaction_providers.dart';

/// Shared bottom-sheet form for Receive Payment (`POST /payments/receive`)
/// and Pay Supplier (`POST /payments/pay-supplier`).
class PaymentActionSheet extends ConsumerStatefulWidget {
  final bool isSupplier;
  final VoidCallback? onCompleted;

  const PaymentActionSheet({
    super.key,
    required this.isSupplier,
    this.onCompleted,
  });

  @override
  ConsumerState<PaymentActionSheet> createState() => _PaymentActionSheetState();
}

class _PaymentActionSheetState extends ConsumerState<PaymentActionSheet> {
  AppLocalizations? get _l10n =>
      Localizations.of<AppLocalizations>(context, AppLocalizations);

  final _amountController = TextEditingController();
  final _partyIdController = TextEditingController();

  int? _selectedPartyId;
  late String _paymentMode;
  bool _isSubmitting = false;
  String? _submitError;
  Map<String, String> _fieldErrors = const {};

  List<String> get _supportedModes => widget.isSupplier
      ? SupportedPaymentModes.supplierModes
      : SupportedPaymentModes.receiveModes;

  String get _partyFieldKey =>
      widget.isSupplier ? 'supplier_id' : 'customer_id';

  @override
  void initState() {
    super.initState();
    _paymentMode = _supportedModes.first;
  }

  @override
  void dispose() {
    _amountController.dispose();
    _partyIdController.dispose();
    super.dispose();
  }

  void _resetForm() {
    _amountController.clear();
    _partyIdController.clear();
    _selectedPartyId = null;
    _paymentMode = _supportedModes.first;
    _submitError = null;
    _fieldErrors = const {};
  }

  String? _fieldError(String key) {
    if (_fieldErrors.containsKey(key)) return _fieldErrors[key];
    if (key == 'customer_id') {
      return _fieldErrors['customer'] ?? _fieldErrors['customerId'];
    }
    if (key == 'supplier_id') {
      return _fieldErrors['supplier'] ?? _fieldErrors['supplierId'];
    }
    if (key == 'payment_mode') {
      return _fieldErrors['mode'] ?? _fieldErrors['paymentMode'];
    }
    return null;
  }

  Future<void> _handleSubmit({
    required TransactionAccountContext accountContext,
    required List<PaymentPartyOption> verifiedParties,
    required bool enterPartyId,
  }) async {
    if (_isSubmitting) return;

    if (!accountContext.isAccountSelected) {
      setState(() {
        _submitError = _l10n?.incomeSelectAccountTitle ?? 'Select an account';
        _fieldErrors = const {};
      });
      return;
    }

    final validationErrors = <String, String>{};
    final selectedId = enterPartyId
        ? int.tryParse(_partyIdController.text.trim())
        : _selectedPartyId;
    final validParty =
        selectedId != null &&
        selectedId > 0 &&
        (enterPartyId ||
            verifiedParties.any(
              (p) =>
                  p.id == selectedId &&
                  p.accountKey == accountContext.userAccountKey,
            ));

    if (!validParty) {
      validationErrors[_partyFieldKey] = enterPartyId
          ? (widget.isSupplier
              ? (_l10n?.txnErrEnterValidSupplierId ?? 'Enter a valid supplier ID.')
              : (_l10n?.txnErrEnterValidCustomerId ?? 'Enter a valid customer ID.'))
          : (widget.isSupplier
              ? (_l10n?.txnErrSelectValidSupplier ?? 'Select a valid supplier.')
              : (_l10n?.txnErrSelectValidCustomer ?? 'Select a valid customer.'));
    }

    final amountPaise = MoneyAmount.tryParseInputToPaise(
      _amountController.text,
    );
    if (amountPaise == null || amountPaise <= 0) {
      validationErrors['amount'] =
          _l10n?.txnErrValidPositiveAmount ?? 'Enter a valid positive amount.';
    } else if (amountPaise > MoneyAmount.maxAllowedPaise) {
      validationErrors['amount'] =
          _l10n?.txnErrAmountExceedsMax(kMaxAllowedAmountText) ??
          'Amount cannot exceed $kMaxAllowedAmountText';
    }

    final isModeValid = widget.isSupplier
        ? SupportedPaymentModes.isValidSupplierMode(_paymentMode)
        : SupportedPaymentModes.isValidReceiveMode(_paymentMode);
    if (!isModeValid) {
      validationErrors['payment_mode'] =
          _l10n?.txnErrSelectSupportedMode ??
          'Select a supported payment mode.';
    }

    if (validationErrors.isNotEmpty) {
      setState(() {
        _fieldErrors = validationErrors;
        _submitError =
            _l10n?.txnErrFixHighlightedFields ??
            'Please fix the highlighted fields.';
      });
      return;
    }

    final originAccountKey = accountContext.userAccountKey;
    setState(() {
      _isSubmitting = true;
      _submitError = null;
      _fieldErrors = const {};
    });

    try {
      final service = ref.read(paymentMutationServiceProvider);
      final outcome = widget.isSupplier
          ? await service.submitPaySupplier(
              originAccountKey: originAccountKey,
              request: PaySupplierRequest(
                supplierId: selectedId!,
                amountPaise: amountPaise!,
                paymentMode: _paymentMode,
              ),
            )
          : await service.submitReceivePayment(
              originAccountKey: originAccountKey,
              request: ReceivePaymentRequest(
                customerId: selectedId!,
                amountPaise: amountPaise!,
                paymentMode: _paymentMode,
              ),
            );

      if (!mounted) return;

      if (outcome.status == PaymentMutationOutcomeStatus.staleContextIgnored) {
        if (Navigator.canPop(context)) {
          Navigator.pop(context);
        }
        return;
      }

      final formattedAmt = MoneyAmount.formatRupees(amountPaise);
      final successMessage = widget.isSupplier
          ? (_l10n?.txnSupplierPaymentRecorded(formattedAmt) ??
              'Supplier payment recorded ($formattedAmt).')
          : (_l10n?.txnCustomerPaymentRecorded(formattedAmt) ??
              'Customer payment recorded ($formattedAmt).');

      _resetForm();
      widget.onCompleted?.call();
      if (Navigator.canPop(context)) {
        Navigator.pop(context);
      }
      AppSnackbar.show(context, successMessage, type: SnackType.success);
    } on PaymentSubmissionException catch (e) {
      if (!mounted) return;
      final currentCtx = ref.read(transactionAccountContextProvider);
      if (currentCtx.userAccountKey != originAccountKey) {
        if (Navigator.canPop(context)) {
          Navigator.pop(context);
        }
        return;
      }
      setState(() {
        _isSubmitting = false;
        _submitError = e.message;
        _fieldErrors = e.fieldErrors;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _submitError =
            _l10n?.txnErrSubmitPayment ??
            'Unable to submit payment right now. Please try again.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<TransactionAccountContext>(transactionAccountContextProvider, (
      prev,
      next,
    ) {
      if (prev != null &&
          (prev.userAccountKey != next.userAccountKey ||
              prev.isAccountSelected != next.isAccountSelected)) {
        _resetForm();
        if (mounted && Navigator.canPop(context)) {
          Navigator.pop(context);
        }
      }
    });

    final accountContext = ref.watch(transactionAccountContextProvider);
    final partyState = ref.watch(
      widget.isSupplier ? paymentSuppliersProvider : paymentCustomersProvider,
    );
    final verifiedParties = partyState.items
        .where((p) => p.accountKey == accountContext.userAccountKey)
        .toList();

    final hasValidSelection =
        _selectedPartyId != null &&
        verifiedParties.any((p) => p.id == _selectedPartyId);
    final dropdownValue = hasValidSelection ? _selectedPartyId : null;
    final enterPartyId =
        partyState.status == PaymentsCapabilityStatus.unavailable;

    final canSubmit =
        !_isSubmitting &&
        accountContext.isAccountSelected &&
        (enterPartyId ||
            (partyState.status == PaymentsCapabilityStatus.loaded &&
                verifiedParties.isNotEmpty));

    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;
    final keyboardInset = MediaQuery.of(context).viewInsets.bottom;

    final l = _l10n;
    final title = widget.isSupplier
        ? (l?.txnRecordSupplierDisbursement ?? 'Record Supplier Disbursement')
        : (l?.txnRecordCustomerPayment ?? 'Record Customer Payment');
    final partyLabel = enterPartyId
        ? (widget.isSupplier
            ? (l?.txnSupplierIdLabel ?? 'Supplier ID')
            : (l?.txnCustomerIdLabel ?? 'Customer ID'))
        : (widget.isSupplier
            ? (l?.txnSelectSupplierLabel ?? 'Select Supplier')
            : (l?.txnSelectCustomerLabel ?? 'Select Customer'));
    final amountLabel = widget.isSupplier
        ? (l?.txnPaidAmountOutflowLabel ?? 'Paid Amount (Outflow, ₹)')
        : (l?.txnPaidAmountReceiptLabel ?? 'Paid Amount (Receipt, ₹)');
    final modeLabel = widget.isSupplier
        ? (l?.txnDisbursementModeLabel ?? 'Disbursement Mode')
        : (l?.txnPaymentModeLabel ?? 'Payment Mode');
    final submitLabel = widget.isSupplier
        ? (l?.txnDisburseSupplierFunds ?? 'Disburse Supplier Funds')
        : (l?.txnFinalizePaymentCollection ?? 'Finalize Payment Collection');

    final screenHeight = MediaQuery.of(context).size.height;
    final availableHeight = (screenHeight - keyboardInset).clamp(
      240.0,
      screenHeight,
    );

    return Padding(
      padding: EdgeInsets.only(bottom: keyboardInset),
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(32),
            topRight: Radius.circular(32),
          ),
        ),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: isMobile ? double.infinity : 520,
            maxHeight: availableHeight * 0.9,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Align(
                alignment: Alignment.topCenter,
                child: Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(top: 8, bottom: 4),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 12, 16, 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      onPressed: _isSubmitting
                          ? null
                          : () => Navigator.pop(context),
                      icon: const Icon(
                        LucideIcons.x,
                        size: 18,
                        color: Colors.black54,
                      ),
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.grey.shade100,
                        shape: const CircleBorder(),
                        padding: const EdgeInsets.all(8),
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1, color: AppColors.border),
              Flexible(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildAccountBanner(accountContext),
                      const SizedBox(height: 16),
                      if (_submitError != null) ...[
                        _buildAlertBanner(
                          message: _submitError!,
                          icon: LucideIcons.alertCircle,
                          background: const Color(0xFFFFF1F2),
                          border: const Color(0xFFFCA5A5),
                          foreground: const Color(0xFF9B1C1C),
                        ),
                        const SizedBox(height: 16),
                      ],
                      _buildLabel(partyLabel),
                      _buildPartySelector(
                        accountContext: accountContext,
                        partyState: partyState,
                        verifiedParties: verifiedParties,
                        dropdownValue: dropdownValue,
                      ),
                      if (_fieldError(_partyFieldKey) != null)
                        _buildFieldError(_fieldError(_partyFieldKey)!),
                      const SizedBox(height: 20),
                      _buildLabel(amountLabel),
                      _buildAmountField(),
                      if (_fieldError('amount') != null)
                        _buildFieldError(_fieldError('amount')!),
                      const SizedBox(height: 20),
                      _buildLabel(modeLabel),
                      _buildModeDropdown(),
                      if (_fieldError('payment_mode') != null)
                        _buildFieldError(_fieldError('payment_mode')!),
                      const SizedBox(height: 28),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: canSubmit
                              ? () => _handleSubmit(
                                  accountContext: accountContext,
                                  verifiedParties: verifiedParties,
                                  enterPartyId: enterPartyId,
                                )
                              : null,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF084421),
                            disabledBackgroundColor: const Color(0xFFCBD5E1),
                            foregroundColor: Colors.white,
                            disabledForegroundColor: const Color(0xFF64748B),
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: _isSubmitting
                                ? Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const SizedBox(
                                        width: 18,
                                        height: 18,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: Colors.white,
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Text(
                                        _l10n?.txnSubmitting ?? 'Submitting...',
                                        style: const TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  )
                                : Text(
                                    submitLabel,
                                    maxLines: 1,
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAccountBanner(TransactionAccountContext ctx) {
    if (!ctx.isAccountSelected) {
      return _buildAlertBanner(
        message:
            _l10n?.txnSelectAccountToRecord ??
            'Select an account to record a payment.',
        icon: LucideIcons.userX,
        background: const Color(0xFFFFFBEB),
        border: const Color(0xFFFCD34D),
        foreground: const Color(0xFF92400E),
      );
    }

    final accountLabel = ctx.accountEmail.isNotEmpty
        ? ctx.accountEmail
        : ctx.accountDisplayName;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFF0FDF4),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFBBF7D0)),
      ),
      child: Row(
        children: [
          const Icon(
            LucideIcons.shieldCheck,
            size: 16,
            color: Color(0xFF166534),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              _l10n?.txnAccountPrefix(accountLabel) ?? 'Account: $accountLabel',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Color(0xFF166534),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPartySelector({
    required TransactionAccountContext accountContext,
    required ScopedCapabilityState<PaymentPartyOption> partyState,
    required List<PaymentPartyOption> verifiedParties,
    required int? dropdownValue,
  }) {
    if (!accountContext.isAccountSelected ||
        partyState.status == PaymentsCapabilityStatus.noAccountSelected) {
      return _buildDisabledBox(
        _l10n?.incomeSelectAccountTitle ?? 'Select an account',
      );
    }

    if (partyState.status == PaymentsCapabilityStatus.loading) {
      return Container(
        height: 48,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color(0xFFE5EAF4)),
        ),
        child: Row(
          children: [
            const SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                _l10n?.txnLoadingDirectory ?? 'Loading verified directory...',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 13, color: Color(0xFF64748B)),
              ),
            ),
          ],
        ),
      );
    }

    if (partyState.status == PaymentsCapabilityStatus.error) {
      return _buildAlertBanner(
        message:
            partyState.errorMessage ??
            (_l10n?.txnFailedLoadDirectory ?? 'Failed to load directory.'),
        icon: LucideIcons.alertTriangle,
        background: const Color(0xFFFFF1F2),
        border: const Color(0xFFFCA5A5),
        foreground: const Color(0xFF9B1C1C),
        trailing: TextButton(
          onPressed: () {
            ref
                .read(
                  (widget.isSupplier
                          ? paymentSuppliersProvider
                          : paymentCustomersProvider)
                      .notifier,
                )
                .refresh();
          },
          child: Text(_l10n?.actionRetry ?? 'Retry'),
        ),
      );
    }

    if (partyState.status == PaymentsCapabilityStatus.unavailable) {
      return TextField(
        controller: _partyIdController,
        enabled: !_isSubmitting,
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        decoration: InputDecoration(
          border: const OutlineInputBorder(),
          hintText:
              _l10n?.txnEnterIdHint ?? 'Enter the ID from your records',
          helperText:
              _l10n?.txnDirectoryUnavailableHelper ??
              'Directory lookup is unavailable. Verify the ID before submitting.',
          helperMaxLines: 2,
        ),
      );
    }

    if (verifiedParties.isEmpty) {
      return _buildDisabledBox(
        widget.isSupplier
            ? (_l10n?.txnNoSuppliersForAccount ??
                'No suppliers found for this account')
            : (_l10n?.txnNoCustomersForAccount ??
                'No customers found for this account'),
      );
    }

    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: _fieldError(_partyFieldKey) != null
              ? const Color(0xFFDC2626)
              : const Color(0xFFE5EAF4),
        ),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<int>(
          value: dropdownValue,
          isExpanded: true,
          hint: Text(
            widget.isSupplier
                ? (_l10n?.txnChooseSupplierHint ?? 'Choose supplier')
                : (_l10n?.txnChooseCustomerHint ?? 'Choose customer'),
            style: const TextStyle(fontSize: 13, color: Color(0xFF94A3B8)),
          ),
          icon: const Icon(
            LucideIcons.chevronDown,
            size: 16,
            color: Color(0xFF5A7184),
          ),
          items: verifiedParties.map((party) {
            final label =
                party.secondaryLabel != null &&
                    party.secondaryLabel!.trim().isNotEmpty
                ? '${party.name} (${party.secondaryLabel})'
                : party.name;
            return DropdownMenuItem<int>(
              value: party.id,
              child: Text(
                label,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 13,
                  color: AppColors.darkText,
                  fontWeight: FontWeight.w500,
                ),
              ),
            );
          }).toList(),
          onChanged: _isSubmitting
              ? null
              : (v) {
                  setState(() {
                    _selectedPartyId = v;
                    if (_fieldErrors.isNotEmpty) {
                      final updated = Map<String, String>.from(_fieldErrors);
                      updated.remove(_partyFieldKey);
                      _fieldErrors = updated;
                    }
                  });
                },
        ),
      ),
    );
  }

  Widget _buildAmountField() {
    final hasError = _fieldError('amount') != null;
    return TextFormField(
      controller: _amountController,
      enabled: !_isSubmitting,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [
        const CurrencyInputFormatter(integerDigits: 12, decimalDigits: 2),
        LengthLimitingTextInputFormatter(15),
      ],
      onChanged: (_) {
        if (_fieldError('amount') != null) {
          setState(() {
            final updated = Map<String, String>.from(_fieldErrors);
            updated.remove('amount');
            _fieldErrors = updated;
          });
        }
      },
      style: const TextStyle(
        fontSize: 14,
        color: AppColors.darkText,
        fontWeight: FontWeight.w500,
      ),
      decoration: InputDecoration(
        hintText: '0.00',
        hintStyle: const TextStyle(color: Color(0xFFC1C7D0), fontSize: 13),
        filled: true,
        fillColor: Colors.white,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: hasError ? const Color(0xFFDC2626) : const Color(0xFFE5EAF4),
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: hasError ? const Color(0xFFDC2626) : const Color(0xFFE5EAF4),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: hasError ? const Color(0xFFDC2626) : const Color(0xFF084421),
            width: 1.5,
          ),
        ),
      ),
    );
  }

  Widget _buildModeDropdown() {
    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: _fieldError('payment_mode') != null
              ? const Color(0xFFDC2626)
              : const Color(0xFFE5EAF4),
        ),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _paymentMode,
          isExpanded: true,
          icon: const Icon(
            LucideIcons.chevronDown,
            size: 16,
            color: Color(0xFF5A7184),
          ),
          items: _supportedModes.map((String item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Text(
                item,
                style: const TextStyle(
                  fontSize: 13,
                  color: AppColors.darkText,
                  fontWeight: FontWeight.w500,
                ),
              ),
            );
          }).toList(),
          onChanged: _isSubmitting
              ? null
              : (v) {
                  if (v == null) return;
                  setState(() {
                    _paymentMode = v;
                    if (_fieldError('payment_mode') != null) {
                      final updated = Map<String, String>.from(_fieldErrors);
                      updated.remove('payment_mode');
                      _fieldErrors = updated;
                    }
                  });
                },
        ),
      ),
    );
  }

  Widget _buildDisabledBox(String text) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFE5EAF4)),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 13, color: Color(0xFF64748B)),
      ),
    );
  }

  Widget _buildAlertBanner({
    required String message,
    required IconData icon,
    required Color background,
    required Color border,
    required Color foreground,
    Widget? trailing,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 1),
            child: Icon(icon, size: 16, color: foreground),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              message,
              style: TextStyle(
                fontSize: 12,
                color: foreground,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0, left: 4),
      child: Text(
        text,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.bold,
          color: Color(0xFF5A7184),
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildFieldError(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 6, left: 4),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 11.5,
          color: Color(0xFFDC2626),
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
