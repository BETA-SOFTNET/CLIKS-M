import 'package:http/http.dart' as http;

import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../models/purchase_details_models.dart';

/// Repository for Books -> Purchase Details (`/finance-plus/*` & `/customer-loyalty/*`).
class PurchaseDetailsRepository {
  final http.Client? httpClient;
  final Future<String?> Function()? tokenReader;
  final Future<bool> Function()? refreshHandler;
  final String? baseUrlOverride;

  const PurchaseDetailsRepository({
    this.httpClient,
    this.tokenReader,
    this.refreshHandler,
    this.baseUrlOverride,
  });

  Future<Map<String, dynamic>> _request({
    required String method,
    required String path,
    required String accountKey,
    Map<String, dynamic>? body,
  }) async {
    final normalizedKey = accountKey.trim().toLowerCase();
    if (normalizedKey.isEmpty) {
      throw const ApiException(
        statusCode: 401,
        message: 'Select an account to access Purchase Details.',
      );
    }

    final response = await ApiClient.requestCliksJson(
      method: method,
      path: path,
      body: body,
      baseUrlOverride: baseUrlOverride,
      httpClient: httpClient,
      tokenReader: tokenReader,
      accountKey: normalizedKey,
      refreshHandler: refreshHandler,
    );

    if (response['success'] == false) {
      final msg = response['message']?.toString().trim();
      throw ApiException(
        statusCode: 400,
        message: (msg != null && msg.isNotEmpty)
            ? msg
            : 'Purchase request was rejected by the server.',
      );
    }
    return response;
  }

  /// `GET /finance-plus/purchases`
  Future<List<PurchaseRecord>> getPurchases({
    required String accountKey,
  }) async {
    final response = await _request(
      method: 'GET',
      path: '/finance-plus/purchases',
      accountKey: accountKey,
    );
    final rawData = response['data'];
    if (rawData is! List) {
      throw const FormatException(
        'Invalid purchases list returned by the server.',
      );
    }
    final list = <PurchaseRecord>[];
    for (final row in rawData) {
      if (row is! Map<String, dynamic>) {
        throw const FormatException(
          'Malformed purchase item returned by the server.',
        );
      }
      list.add(PurchaseRecord.fromJson(row));
    }
    return list;
  }

  /// `GET /finance-plus/invoices/:id`
  Future<PurchaseInvoiceDetail> getInvoiceDetails({
    required String accountKey,
    required String purchaseId,
  }) async {
    final trimmedId = purchaseId.trim();
    if (trimmedId.isEmpty) {
      throw const ApiException(
        statusCode: 400,
        message: 'Purchase ID is required to load invoice details.',
      );
    }
    final response = await _request(
      method: 'GET',
      path: '/finance-plus/invoices/${Uri.encodeComponent(trimmedId)}',
      accountKey: accountKey,
    );
    final rawData = response['data'];
    if (rawData is! Map<String, dynamic>) {
      throw const FormatException(
        'Invalid invoice detail object returned by the server.',
      );
    }
    return PurchaseInvoiceDetail.fromJson(rawData);
  }

  /// `GET /customer/loyalty-wallet` (with fallback to `/customer-loyalty/wallet`)
  Future<LoyaltyWalletSummary> getLoyaltyWallet({
    required String accountKey,
  }) async {
    Map<String, dynamic> response;
    try {
      response = await _request(
        method: 'GET',
        path: '/customer/loyalty-wallet',
        accountKey: accountKey,
      );
    } on ApiException catch (e) {
      if (e.statusCode != 404) rethrow;
      response = await _request(
        method: 'GET',
        path: '/customer-loyalty/wallet',
        accountKey: accountKey,
      );
    }
    final rawData = response['data'];
    if (rawData is! Map<String, dynamic>) {
      throw const FormatException(
        'Invalid loyalty wallet object returned by the server.',
      );
    }
    return LoyaltyWalletSummary.fromJson(rawData);
  }

  /// `GET /finance-plus/loyalty`
  Future<LoyaltyStatsSummary> getLoyaltyStats({
    required String accountKey,
  }) async {
    final response = await _request(
      method: 'GET',
      path: '/finance-plus/loyalty',
      accountKey: accountKey,
    );
    final rawData = response['data'];
    if (rawData is! Map<String, dynamic>) {
      throw const FormatException(
        'Invalid loyalty stats object returned by the server.',
      );
    }
    return LoyaltyStatsSummary.fromJson(rawData);
  }

  /// `GET /customer/merchants` (with fallback to `/customer-loyalty/merchants`)
  Future<List<LoyaltyMerchant>> getMerchants({
    required String accountKey,
  }) async {
    Map<String, dynamic> response;
    try {
      response = await _request(
        method: 'GET',
        path: '/customer/merchants',
        accountKey: accountKey,
      );
    } on ApiException catch (e) {
      if (e.statusCode != 404) rethrow;
      response = await _request(
        method: 'GET',
        path: '/customer-loyalty/merchants',
        accountKey: accountKey,
      );
    }
    final rawData = response['data'];
    if (rawData is! List) {
      throw const FormatException(
        'Invalid merchants list returned by the server.',
      );
    }
    final list = <LoyaltyMerchant>[];
    for (final row in rawData) {
      if (row is! Map<String, dynamic>) {
        throw const FormatException(
          'Malformed merchant item returned by the server.',
        );
      }
      list.add(LoyaltyMerchant.fromJson(row));
    }
    return list;
  }

  /// `GET /finance-plus/integrations`
  Future<List<B2cIntegration>> getIntegrations({
    required String accountKey,
  }) async {
    final response = await _request(
      method: 'GET',
      path: '/finance-plus/integrations',
      accountKey: accountKey,
    );
    final rawData = response['data'];
    if (rawData is! List) {
      throw const FormatException(
        'Invalid integrations list returned by the server.',
      );
    }
    final list = <B2cIntegration>[];
    for (final row in rawData) {
      if (row is! Map<String, dynamic>) {
        throw const FormatException(
          'Malformed integration item returned by the server.',
        );
      }
      list.add(B2cIntegration.fromJson(row));
    }
    return list;
  }

  /// `POST /finance-plus/integrations/:id/respond`
  Future<void> respondToIntegration({
    required String accountKey,
    required String id,
    required String action,
  }) async {
    final trimmedId = id.trim();
    if (trimmedId.isEmpty) {
      throw const ApiException(
        statusCode: 400,
        message: 'Integration ID is required.',
      );
    }
    await _request(
      method: 'POST',
      path: '/finance-plus/integrations/${Uri.encodeComponent(trimmedId)}/respond',
      accountKey: accountKey,
      body: {'action': action.trim().toLowerCase()},
    );
  }

  /// `GET /accounts` (gracefully returns empty if 404/405).
  Future<List<PurchaseAccountOption>> listAccounts({
    required String accountKey,
  }) async {
    try {
      final response = await _request(
        method: 'GET',
        path: '/accounts',
        accountKey: accountKey,
      );
      final rawData = response['data'];
      if (rawData is! List) return const <PurchaseAccountOption>[];
      return rawData
          .whereType<Map<String, dynamic>>()
          .map(PurchaseAccountOption.fromJson)
          .toList(growable: false);
    } on ApiException catch (e) {
      if (e.statusCode == 404 || e.statusCode == 405) {
        return const <PurchaseAccountOption>[];
      }
      rethrow;
    }
  }
}
