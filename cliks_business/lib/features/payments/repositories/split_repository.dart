import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';
import 'package:http/http.dart' as http;
import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../models/split_models.dart';
import '../models/transaction_models.dart';

typedef SplitTokenReader = Future<String?> Function();
typedef SplitRefreshHandler = Future<bool> Function();

class SplitRepository {
  final http.Client? _httpClient;
  final String? _baseUrlOverride;
  final SplitTokenReader? _tokenReader;
  final SplitRefreshHandler? _refreshHandler;

  final String? accountKey;

  const SplitRepository({
    this.accountKey,
    this._httpClient,
    this._baseUrlOverride,
    this._tokenReader,
    this._refreshHandler,
  });

  Future<Map<String, dynamic>> _request({
    required String method,
    required String path,
    Map<String, dynamic>? body,
  }) {
    return ApiClient.requestCliksJson(
      method: method,
      path: path,
      body: body,
      baseUrlOverride: _baseUrlOverride,
      httpClient: _httpClient,
      accountKey: accountKey,
      tokenReader: _tokenReader,
      refreshHandler: _refreshHandler,
    );
  }

  Future<List<SplitGroup>> listSplits() async {
    final json = await _request(method: 'GET', path: '/split-expenses');
    dynamic rawList = json['data'];
    if (rawList is Map) {
      rawList =
          rawList['splits'] ??
          rawList['tickets'] ??
          rawList['items'] ??
          rawList['rows'] ??
          rawList['data'];
    } else {
      rawList ??= json['splits'] ?? json['tickets'] ?? json['items'];
    }
    if (rawList == null) return <SplitGroup>[];
    if (rawList is! List) {
      throw const ApiException(
        statusCode: 0,
        message: 'Malformed split expenses list in server response.',
      );
    }
    try {
      return rawList
          .whereType<Map>()
          .map(
            (m) => SplitGroup.fromJson(
              m is Map<String, dynamic> ? m : Map<String, dynamic>.from(m),
            ),
          )
          .toList();
    } on FormatException catch (e) {
      throw ApiException(statusCode: 0, message: e.message);
    }
  }

  Future<SplitGroup> createSplit({
    required String title,
    required List<Map<String, String>> participants,
  }) async {
    final json = await _request(
      method: 'POST',
      path: '/split-expenses',
      body: <String, dynamic>{
        'title': title.trim(),
        'participants': participants,
      },
    );
    try {
      final raw = json['data'] ?? json['split'] ?? json['ticket'] ?? json;
      if (raw is Map) {
        final map = raw is Map<String, dynamic>
            ? raw
            : Map<String, dynamic>.from(raw);
        return SplitGroup.fromJson(map);
      }
      throw const ApiException(
        statusCode: 0,
        message: 'Malformed split group response.',
      );
    } on FormatException catch (e) {
      throw ApiException(statusCode: 0, message: e.message);
    }
  }

  Future<void> updateSplit({
    required String splitId,
    required String title,
    String? description,
  }) async {
    final body = <String, dynamic>{
      'title': title.trim(),
      if (description != null) 'description': description.trim(),
    };
    try {
      await _request(
        method: 'PUT',
        path: '/split-expenses/$splitId',
        body: body,
      );
    } on ApiException catch (e) {
      if (e.statusCode == 404) {
        await _request(
          method: 'PATCH',
          path: '/split-expenses/$splitId',
          body: body,
        );
        return;
      }
      rethrow;
    }
  }

  Future<void> deleteSplit(String splitId) async {
    await _request(method: 'DELETE', path: '/split-expenses/$splitId');
  }

  Future<SplitExpenseEntry?> addExpense({
    required String splitId,
    required String description,
    required int amountPaise,
    required dynamic paidBy,
    String splitType = 'equal',
    String? date,
    Map<String, double>? shares,
    String? documentName,
    String? documentUrl,
  }) async {
    if (paidBy == null || paidBy.toString().trim().isEmpty) {
      throw const ApiException(statusCode: 400, message: 'Select who paid.');
    }
    final json = await _request(
      method: 'POST',
      path: '/split-expenses/$splitId/expenses',
      body: <String, dynamic>{
        'title': description.trim(),
        'description': description.trim(),
        'amount': MoneyAmount.toJsonNumber(amountPaise),
        'paidBy': paidBy,
        'paid_by': paidBy,
        'splitType': splitType,
        'split_type': splitType,
        if (date != null && date.trim().isNotEmpty) 'date': date.trim(),
        if (shares != null && shares.isNotEmpty) 'shares': shares,
        'documentName': documentName ?? '',
        'documentUrl': documentUrl ?? '',
      },
    );
    final raw = json['data'];
    if (raw is Map) {
      return SplitExpenseEntry.fromJson(
        raw is Map<String, dynamic> ? raw : Map<String, dynamic>.from(raw),
      );
    }
    return null;
  }

  Future<void> updateExpense({
    required String splitId,
    required String expenseId,
    required String description,
    required int amountPaise,
  }) async {
    await _request(
      method: 'PUT',
      path: '/split-expenses/$splitId/expenses/$expenseId',
      body: <String, dynamic>{
        'title': description.trim(),
        'description': description.trim(),
        'amount': MoneyAmount.toJsonNumber(amountPaise),
      },
    );
  }

  Future<void> deleteExpense({
    required String splitId,
    required String expenseId,
  }) async {
    await _request(
      method: 'DELETE',
      path: '/split-expenses/$splitId/expenses/$expenseId',
    );
  }

  Future<SplitGroup?> inviteParticipant({
    required String splitId,
    required String bnxmail,
    String? name,
    String? role,
  }) async {
    final normalized = bnxmail.trim();
    final json = await _request(
      method: 'POST',
      path: '/split-expenses/$splitId/invite',
      body: <String, dynamic>{
        'email': normalized,
        'bnxmail': normalized,
        if (name != null && name.trim().isNotEmpty) 'name': name.trim(),
        if (role != null && role.trim().isNotEmpty) 'role': role.trim(),
      },
    );
    final raw = json['data'];
    if (raw is Map) {
      return SplitGroup.fromJson(
        raw is Map<String, dynamic> ? raw : Map<String, dynamic>.from(raw),
      );
    }
    return null;
  }

  Future<SplitGroup?> respondToInvitation({
    required String splitId,
    required String action,
    String? email,
    String? memberId,
  }) async {
    final normalized = switch (action.trim().toLowerCase()) {
      'accept' || 'accepted' => 'accepted',
      'decline' || 'declined' => 'declined',
      'reject' || 'rejected' => 'rejected',
      final other => other,
    };
    final cleanEmail = (email ?? '').trim();
    final cleanId = (memberId ?? '').trim();
    final json = await _request(
      method: 'PATCH',
      path: '/split-expenses/$splitId/respond-invite',
      body: <String, dynamic>{
        'status': normalized,
        if (cleanEmail.isNotEmpty) 'email': cleanEmail,
        if (cleanEmail.isNotEmpty) 'bnxmail': cleanEmail,
        if (cleanId.isNotEmpty) 'memberId': cleanId,
      },
    );
    final raw = json['data'];
    if (raw is Map) {
      return SplitGroup.fromJson(
        raw is Map<String, dynamic> ? raw : Map<String, dynamic>.from(raw),
      );
    }
    return null;
  }

  Future<SplitGroup?> updateMemberRole({
    required String splitId,
    String? memberId,
    String? email,
    required String role,
  }) async {
    final normalizedRole = switch (role.trim().toLowerCase()) {
      'admin' || 'make admin' => 'admin',
      'edit access' || 'editor' || 'edit' => 'editor',
      _ => 'viewer',
    };
    final cleanEmail = (email ?? '').trim();
    final cleanId = (memberId ?? '').trim();
    final json = await _request(
      method: 'PATCH',
      path: '/split-expenses/$splitId/member-role',
      body: <String, dynamic>{
        'role': normalizedRole,
        if (cleanEmail.isNotEmpty) 'email': cleanEmail,
        if (cleanEmail.isNotEmpty) 'bnxmail': cleanEmail,
        if (cleanId.isNotEmpty) 'memberId': cleanId,
      },
    );
    final raw = json['data'];
    if (raw is Map) {
      return SplitGroup.fromJson(
        raw is Map<String, dynamic> ? raw : Map<String, dynamic>.from(raw),
      );
    }
    return null;
  }

  Future<void> removeParticipant({
    required String splitId,
    required String participantId,
  }) async {
    final encodedId = Uri.encodeComponent(participantId.trim());
    await _request(
      method: 'DELETE',
      path: '/split-expenses/$splitId/participants/$encodedId',
    );
  }

  Future<String> uploadAttachment({
    required Uint8List bytes,
    required String filename,
  }) async {
    final uri = ApiClient.buildCliksPaymentsUri(
      '/split-expenses/upload',
      baseUrlOverride: _baseUrlOverride,
    );
    final client = _httpClient ?? http.Client();
    try {
      final token =
          (await (_tokenReader != null
                  ? _tokenReader()
                  : ApiClient.cliksPaymentsAccessToken(
                      accountKey: accountKey,
                      baseUrlOverride: _baseUrlOverride,
                      client: client,
                    )))
              ?.trim();
      if (token == null || token.isEmpty) {
        throw const ApiException(
          statusCode: 401,
          message: 'Sign in to Cliks to upload attachments.',
        );
      }
      final req = http.MultipartRequest('POST', uri)
        ..headers['Authorization'] = 'Bearer $token'
        ..headers['Accept'] = 'application/json'
        ..files.add(
          http.MultipartFile.fromBytes('file', bytes, filename: filename),
        );
      final response = await client
          .send(req)
          .then(http.Response.fromStream)
          .timeout(const Duration(seconds: 20));
      if (response.statusCode == 401) {
        throw const ApiException(
          statusCode: 401,
          message: 'Your Cliks session has expired. Please sign in again.',
        );
      }
      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw ApiException(
          statusCode: response.statusCode,
          message: 'Could not upload the attachment.',
        );
      }
      final decoded = jsonDecode(response.body);
      if (decoded is Map &&
          decoded['success'] != false &&
          decoded['url'] is String &&
          (decoded['url'] as String).trim().isNotEmpty) {
        return (decoded['url'] as String).trim();
      }
      throw ApiException(
        statusCode: 502,
        message: 'The server did not return the attachment URL.',
      );
    } on TimeoutException {
      throw const ApiException(
        statusCode: 408,
        message:
            'The upload timed out. Check whether it completed before trying again.',
      );
    } on FormatException {
      throw const ApiException(
        statusCode: 502,
        message: 'The server returned an invalid upload response.',
      );
    } on http.ClientException {
      throw const ApiException(
        statusCode: 503,
        message: 'Could not reach Cliks. Check your connection and try again.',
      );
    } finally {
      if (_httpClient == null) client.close();
    }
  }
}
