import 'package:http/http.dart' as http;

import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../models/transaction_models.dart';

/// Repository for the Cliks Payments → Transaction section.
///
/// Connects verified endpoints:
/// - `GET /payments/reports`
/// - `POST /payments/receive`
/// - `POST /payments/pay-supplier`
///
/// Unverified list/lookup/register/overdue capabilities return explicit
/// `unavailable` states rather than guessing endpoints or returning mock data.
class PaymentsRepository {
  final http.Client? httpClient;
  final Future<String?> Function()? tokenReader;
  final Future<bool> Function()? refreshHandler;
  final String? baseUrlOverride;

  const PaymentsRepository({
    this.httpClient,
    this.tokenReader,
    this.refreshHandler,
    this.baseUrlOverride,
  });

  /// Fetches payment summary reports (`GET /payments/reports`).
  Future<PaymentReportSummary> fetchPaymentReports({
    required String accountKey,
  }) async {
    _requireAccountKey(accountKey);
    try {
      final response = await ApiClient.requestCliksJson(
        method: 'GET',
        path: '/payments/reports',
        baseUrlOverride: baseUrlOverride,
        httpClient: httpClient,
        tokenReader: tokenReader,
        refreshHandler: refreshHandler,
      );
      return PaymentReportSummary.fromResponseMap(response);
    } on ApiException catch (e) {
      throw _mapApiException(e);
    } on FormatException catch (e) {
      throw PaymentSubmissionException(statusCode: 502, message: e.message);
    }
  }

  /// Records an inward customer payment (`POST /payments/receive`).
  Future<void> receivePayment({
    required String accountKey,
    required ReceivePaymentRequest request,
  }) async {
    _requireAccountKey(accountKey);
    if (request.customerId <= 0) {
      throw const PaymentSubmissionException(
        statusCode: 400,
        message: 'Select a valid customer.',
        fieldErrors: {'customer_id': 'Select a valid customer.'},
      );
    }
    if (request.amountPaise <= 0 ||
        request.amountPaise > MoneyAmount.maxAllowedPaise) {
      throw const PaymentSubmissionException(
        statusCode: 400,
        message: 'Enter a valid positive payment amount.',
        fieldErrors: {'amount': 'Enter a valid positive payment amount.'},
      );
    }
    if (!SupportedPaymentModes.isValidReceiveMode(request.paymentMode)) {
      throw const PaymentSubmissionException(
        statusCode: 400,
        message: 'Select a supported payment mode.',
        fieldErrors: {'payment_mode': 'Select a supported payment mode.'},
      );
    }

    try {
      await ApiClient.requestCliksJson(
        method: 'POST',
        path: '/payments/receive',
        body: request.toJson(),
        baseUrlOverride: baseUrlOverride,
        httpClient: httpClient,
        tokenReader: tokenReader,
        refreshHandler: refreshHandler,
      );
    } on ApiException catch (e) {
      throw _mapApiException(e);
    }
  }

  /// Disburses an outward supplier payment (`POST /payments/pay-supplier`).
  Future<void> paySupplier({
    required String accountKey,
    required PaySupplierRequest request,
  }) async {
    _requireAccountKey(accountKey);
    if (request.supplierId <= 0) {
      throw const PaymentSubmissionException(
        statusCode: 400,
        message: 'Select a valid supplier.',
        fieldErrors: {'supplier_id': 'Select a valid supplier.'},
      );
    }
    if (request.amountPaise <= 0 ||
        request.amountPaise > MoneyAmount.maxAllowedPaise) {
      throw const PaymentSubmissionException(
        statusCode: 400,
        message: 'Enter a valid positive disbursement amount.',
        fieldErrors: {'amount': 'Enter a valid positive disbursement amount.'},
      );
    }
    if (!SupportedPaymentModes.isValidSupplierMode(request.paymentMode)) {
      throw const PaymentSubmissionException(
        statusCode: 400,
        message: 'Select a supported payment mode.',
        fieldErrors: {'payment_mode': 'Select a supported payment mode.'},
      );
    }

    try {
      await ApiClient.requestCliksJson(
        method: 'POST',
        path: '/payments/pay-supplier',
        body: request.toJson(),
        baseUrlOverride: baseUrlOverride,
        httpClient: httpClient,
        tokenReader: tokenReader,
        refreshHandler: refreshHandler,
      );
    } on ApiException catch (e) {
      throw _mapApiException(e);
    }
  }

  /// Customer lookup for Receive Payment.
  /// No verified `GET /customers` endpoint exists in the current contract.
  Future<ScopedCapabilityState<PaymentPartyOption>> fetchCustomers({
    required String accountKey,
  }) async {
    if (accountKey.trim().isEmpty) {
      return const ScopedCapabilityState.noAccountSelected();
    }
    return ScopedCapabilityState<PaymentPartyOption>.unavailable(
      accountKey: accountKey,
      unavailableReason:
          'Customer directory is unavailable because no customer lookup endpoint is defined in the backend API documentation.',
      requiredContract:
          'GET customer lookup endpoint returning [{ "id": <int>, "name": "<string>" }]',
    );
  }

  /// Supplier lookup for Pay Supplier.
  /// No verified `GET /suppliers` endpoint exists in the current contract.
  Future<ScopedCapabilityState<PaymentPartyOption>> fetchSuppliers({
    required String accountKey,
  }) async {
    if (accountKey.trim().isEmpty) {
      return const ScopedCapabilityState.noAccountSelected();
    }
    return ScopedCapabilityState<PaymentPartyOption>.unavailable(
      accountKey: accountKey,
      unavailableReason:
          'Supplier directory is unavailable because no supplier lookup endpoint is defined in the backend API documentation.',
      requiredContract:
          'GET supplier lookup endpoint returning [{ "id": <int>, "name": "<string>" }]',
    );
  }

  /// Tab 1: Customer Receivables (Inward).
  Future<ScopedCapabilityState<PaymentLedgerRecord>> fetchCustomerReceivables({
    required String accountKey,
  }) async {
    if (accountKey.trim().isEmpty) {
      return const ScopedCapabilityState.noAccountSelected();
    }
    return ScopedCapabilityState<PaymentLedgerRecord>.unavailable(
      accountKey: accountKey,
      unavailableReason:
          'Customer receivables list is unavailable because the backend API contract does not define a listing, edit, delete, or reconciliation endpoint for receipts.',
      requiredContract:
          'GET customer receivables/receipts endpoint (with pagination & account scoping) plus optional edit/delete/reconcile endpoints',
    );
  }

  /// Tab 2: Supplier Payables (Outward).
  Future<ScopedCapabilityState<PaymentLedgerRecord>> fetchSupplierPayables({
    required String accountKey,
  }) async {
    if (accountKey.trim().isEmpty) {
      return const ScopedCapabilityState.noAccountSelected();
    }
    return ScopedCapabilityState<PaymentLedgerRecord>.unavailable(
      accountKey: accountKey,
      unavailableReason:
          'Supplier payables list is unavailable because the backend API contract does not define a listing, edit, delete, or reconciliation endpoint for supplier disbursements.',
      requiredContract:
          'GET supplier payables/disbursements endpoint (with pagination & account scoping) plus optional edit/delete/reconcile endpoints',
    );
  }

  /// Tab 3: Bank & Cash Registers.
  Future<ScopedCapabilityState<BankCashRegisterRecord>> fetchBankRegisters({
    required String accountKey,
  }) async {
    if (accountKey.trim().isEmpty) {
      return const ScopedCapabilityState.noAccountSelected();
    }
    return ScopedCapabilityState<BankCashRegisterRecord>.unavailable(
      accountKey: accountKey,
      unavailableReason:
          'Bank & Cash Registers and internal transfers are unavailable because no register balance or fund transfer endpoint is defined in the backend API documentation.',
      requiredContract:
          'GET financial accounts/registers endpoint (returning account id, code, name, type, balance) and POST internal transfer endpoint',
    );
  }

  /// Tab 4: Overdue Collections & Reminders.
  Future<ScopedCapabilityState<PaymentLedgerRecord>> fetchOverdueCollections({
    required String accountKey,
  }) async {
    if (accountKey.trim().isEmpty) {
      return const ScopedCapabilityState.noAccountSelected();
    }
    return ScopedCapabilityState<PaymentLedgerRecord>.unavailable(
      accountKey: accountKey,
      unavailableReason:
          'Overdue collections and transaction reminders are unavailable because no overdue receivables or business reminder endpoint is confirmed in the backend API documentation.',
      requiredContract:
          'GET overdue receivables endpoint and POST transaction reminder endpoint',
    );
  }

  void _requireAccountKey(String accountKey) {
    if (accountKey.trim().isEmpty) {
      throw const PaymentSubmissionException(
        statusCode: 400,
        message: 'Select an account',
      );
    }
  }

  PaymentSubmissionException _mapApiException(ApiException e) {
    final fieldErrors = <String, String>{};
    final body = e.responseBody;
    if (body != null) {
      final rawErrors =
          body['errors'] ?? body['fieldErrors'] ?? body['validationErrors'];
      if (rawErrors is Map) {
        rawErrors.forEach((key, value) {
          final k = key.toString().trim();
          final v = _stringifyErrorValue(value);
          if (k.isNotEmpty && v != null && v.isNotEmpty) {
            fieldErrors[k] = v;
          }
        });
      } else if (rawErrors is List) {
        for (final item in rawErrors) {
          if (item is Map) {
            final k = (item['field'] ?? item['param'] ?? item['path'] ?? '')
                .toString()
                .trim();
            final v = _stringifyErrorValue(
              item['message'] ?? item['msg'] ?? item['error'],
            );
            if (k.isNotEmpty && v != null && v.isNotEmpty) {
              fieldErrors[k] = v;
            }
          }
        }
      }
    }
    return PaymentSubmissionException(
      statusCode: e.statusCode,
      message: e.message,
      fieldErrors: fieldErrors,
    );
  }

  String? _stringifyErrorValue(dynamic value) {
    if (value == null) return null;
    if (value is List && value.isNotEmpty) {
      return value.first?.toString().trim();
    }
    final text = value.toString().trim();
    return text.isEmpty ? null : text;
  }
}
