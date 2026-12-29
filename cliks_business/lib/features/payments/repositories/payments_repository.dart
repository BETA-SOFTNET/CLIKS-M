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

  Future<Map<String, dynamic>> _transactionsRequest({
    required String method,
    required String accountKey,
    Map<String, String>? query,
    Map<String, dynamic>? body,
  }) async {
    _requireAccountKey(accountKey);
    try {
      return await ApiClient.requestCliksJson(
        method: method,
        path: '/transactions',
        queryParams: query,
        body: body,
        baseUrlOverride: baseUrlOverride,
        httpClient: httpClient,
        tokenReader: tokenReader,
        accountKey: accountKey,
        refreshHandler: refreshHandler,
      );
    } on ApiException catch (e) {
      throw _mapApiException(e);
    }
  }

  Future<String> createRecordedPayment({
    required String accountKey,
    required bool isIncome,
    required String description,
    required int amountPaise,
    required DateTime date,
    required String category,
    required String paymentMode,
    required String notes,
  }) async {
    if (description.trim().isEmpty ||
        category.trim().isEmpty ||
        paymentMode.trim().isEmpty ||
        amountPaise <= 0 ||
        amountPaise > MoneyAmount.maxAllowedPaise) {
      throw const PaymentSubmissionException(
        statusCode: 400,
        message:
            'Enter a description, valid amount, category and payment mode.',
      );
    }
    final response = await _transactionsRequest(
      method: 'POST',
      accountKey: accountKey,
      body: {
        'type': isIncome ? 'Income' : 'Expense',
        'description': description.trim(),
        'amount': MoneyAmount.toJsonNumber(amountPaise),
        'date': DateTime(
          date.year,
          date.month,
          date.day,
        ).toIso8601String().split('T').first,
        'category': category.trim(),
        'payment_mode': paymentMode.trim(),
        'payment_method': paymentMode.trim().toLowerCase(),
        if (notes.trim().isNotEmpty) 'notes': notes.trim(),
      },
    );
    final data = response['data'];
    final id = data is Map ? data['id']?.toString().trim() : null;
    if (response['success'] != true || id == null || id.isEmpty) {
      throw const PaymentSubmissionException(
        statusCode: 502,
        message:
            'The server did not confirm the transaction. Check the transaction list before trying again.',
      );
    }
    return id;
  }

  Future<List<RecordedPayment>> fetchRecordedPayments({
    required String accountKey,
  }) async {
    const limit = 20;
    final records = <String, RecordedPayment>{};
    final seenIds = <String>{};
    try {
      for (var page = 1; ; page++) {
        final response = await _transactionsRequest(
          method: 'GET',
          accountKey: accountKey,
          query: {'page': '$page', 'limit': '$limit'},
        );
        final data = response['data'];
        final rows = data is Map
            ? data['transactions'] ??
                  data['rows'] ??
                  data['items'] ??
                  data['data']
            : data;
        if (rows is! List) {
          throw const FormatException(
            'The server returned an invalid transaction list.',
          );
        }
        var newIds = 0;
        for (final row in rows) {
          if (row is! Map<String, dynamic>) {
            throw const FormatException(
              'The server returned an invalid transaction row.',
            );
          }
          final id = row['id']?.toString().trim();
          if (id == null || id.isEmpty) {
            throw const FormatException(
              'A payment transaction is missing its ID.',
            );
          }
          if (seenIds.add(id)) newIds++;
          final record = RecordedPayment.fromJson(row);
          if (record != null) records.putIfAbsent(id, () => record);
        }
        if (rows.isEmpty) break;
        if (newIds == 0) {
          throw const FormatException(
            'The server repeated a page of transactions.',
          );
        }
        if (rows.length < limit) break;
      }
    } on FormatException catch (e) {
      throw PaymentSubmissionException(statusCode: 502, message: e.message);
    }
    return records.values.toList(growable: false);
  }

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
        accountKey: accountKey,
        refreshHandler: refreshHandler,
      );
      return PaymentReportSummary.fromResponseMap(
        response,
        accountKey: accountKey,
      );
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
        accountKey: accountKey,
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
        accountKey: accountKey,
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
