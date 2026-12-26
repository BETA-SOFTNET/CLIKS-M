import 'package:http/http.dart' as http;

import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../models/income_models.dart';

/// Repository for Books -> Income (`/income` and `/accounts`).
class IncomeRepository {
  final http.Client? httpClient;
  final Future<String?> Function()? tokenReader;
  final Future<bool> Function()? refreshHandler;
  final String? baseUrlOverride;

  const IncomeRepository({
    this.httpClient,
    this.tokenReader,
    this.refreshHandler,
    this.baseUrlOverride,
  });

  Future<Map<String, dynamic>> _request({
    required String method,
    required String path,
    required String accountKey,
    Map<String, String>? queryParams,
    Map<String, dynamic>? body,
  }) async {
    final normalizedKey = accountKey.trim().toLowerCase();
    if (normalizedKey.isEmpty) {
      throw const ApiException(
        statusCode: 401,
        message: 'Select an account to access Income records.',
      );
    }

    final response = await ApiClient.requestCliksJson(
      method: method,
      path: path,
      queryParams: queryParams,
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
            : 'Income request was rejected by the server.',
      );
    }
    return response;
  }

  /// Lists income entries via `GET /income`.
  Future<List<IncomeApiEntry>> listIncome({
    required String accountKey,
  }) async {
    final response = await _request(
      method: 'GET',
      path: '/income',
      accountKey: accountKey,
    );
    final rawData = response['data'];
    if (rawData is! List) {
      throw const FormatException(
        'Invalid income list returned by the server.',
      );
    }

    final entries = <IncomeApiEntry>[];
    for (final row in rawData) {
      if (row is! Map<String, dynamic>) {
        throw const FormatException(
          'Malformed income item returned by the server.',
        );
      }
      entries.add(IncomeApiEntry.fromJson(row));
    }
    return entries;
  }

  /// Creates an income entry via `POST /income`.
  Future<IncomeApiEntry?> createIncome({
    required String accountKey,
    required IncomeMutationPayload payload,
  }) async {
    final response = await _request(
      method: 'POST',
      path: '/income',
      accountKey: accountKey,
      body: payload.toJson(),
    );
    final rawData = response['data'];
    if (rawData is Map) {
      final map = rawData is Map<String, dynamic>
          ? rawData
          : Map<String, dynamic>.from(rawData);
      if (map['source'] != null && map['date'] != null) {
        return IncomeApiEntry.fromJson(map);
      }
      final rawId = map['id'] ?? map['_id'] ?? map['income_id'];
      if (rawId != null && rawId.toString().trim().isNotEmpty) {
        return IncomeApiEntry(
          id: rawId.toString().trim(),
          source: payload.source,
          amount: payload.amount,
          date: payload.date,
          accountId: payload.accountId,
          notes: payload.notes,
          category: payload.category ?? 'Other Income',
          paymentMode: payload.paymentMode ?? 'Bank Transfer',
          incomeType: payload.incomeType ?? 'income',
          isRecurring:
              payload.isRecurring ?? (payload.incomeType == 'fixed'),
        );
      }
    }
    return null;
  }

  /// Updates an existing income entry via `PUT /income/:id`.
  Future<void> updateIncome({
    required String accountKey,
    required String id,
    required IncomeMutationPayload payload,
  }) async {
    final trimmedId = id.trim();
    if (trimmedId.isEmpty) {
      throw const ApiException(
        statusCode: 400,
        message: 'Income ID is required to update this record.',
      );
    }
    await _request(
      method: 'PUT',
      path: '/income/${Uri.encodeComponent(trimmedId)}',
      accountKey: accountKey,
      body: payload.toJson(),
    );
  }

  /// Deletes an existing income entry via `DELETE /income/:id`.
  Future<void> deleteIncome({
    required String accountKey,
    required String id,
  }) async {
    final trimmedId = id.trim();
    if (trimmedId.isEmpty) {
      throw const ApiException(
        statusCode: 400,
        message: 'Income ID is required to delete this record.',
      );
    }
    await _request(
      method: 'DELETE',
      path: '/income/${Uri.encodeComponent(trimmedId)}',
      accountKey: accountKey,
    );
  }

  /// Lists bank/cash accounts via `GET /accounts`.
  /// Returns an empty list if `/accounts` is not exposed (404) on the server.
  Future<List<IncomeAccountOption>> listAccounts({
    required String accountKey,
  }) async {
    try {
      final response = await _request(
        method: 'GET',
        path: '/accounts',
        accountKey: accountKey,
      );
      final rawData = response['data'];
      if (rawData is! List) return const <IncomeAccountOption>[];
      return rawData
          .whereType<Map<String, dynamic>>()
          .map(IncomeAccountOption.fromJson)
          .toList(growable: false);
    } on ApiException catch (e) {
      if (e.statusCode == 404 || e.statusCode == 405) {
        return const <IncomeAccountOption>[];
      }
      rethrow;
    }
  }
}
