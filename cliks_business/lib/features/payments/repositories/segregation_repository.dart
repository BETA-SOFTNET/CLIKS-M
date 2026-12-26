import 'package:http/http.dart' as http;
import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../models/segregation_models.dart';
import '../models/transaction_models.dart';

typedef SegregationTokenReader = Future<String?> Function();
typedef SegregationRefreshHandler = Future<bool> Function();

class SegregationRepository {
  final http.Client? _httpClient;
  final String? _baseUrlOverride;
  final SegregationTokenReader? _tokenReader;
  final SegregationRefreshHandler? _refreshHandler;

  final String? accountKey;

  const SegregationRepository({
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

  Future<List<GoalWallet>> listWallets() async {
    final json = await _request(method: 'GET', path: '/goal-wallets');
    dynamic rawList = json['data'];
    if (rawList is Map) {
      rawList = rawList['wallets'] ?? rawList['items'] ?? rawList['data'];
    }
    if (rawList == null) return <GoalWallet>[];
    if (rawList is! List) {
      throw const ApiException(
        statusCode: 0,
        message: 'Malformed goal wallets list in server response.',
      );
    }
    try {
      return rawList
          .whereType<Map>()
          .map(
            (m) => GoalWallet.fromJson(
              m is Map<String, dynamic> ? m : Map<String, dynamic>.from(m),
            ),
          )
          .toList();
    } on FormatException catch (e) {
      throw ApiException(statusCode: 0, message: e.message);
    }
  }

  Future<GoalWallet> createWallet({
    required String name,
    required int targetAmountPaise,
    required String targetDate,
    String? description,
  }) async {
    final trimmedDescription = description?.trim();
    final json = await _request(
      method: 'POST',
      path: '/goal-wallets',
      body: <String, dynamic>{
        'name': name.trim(),
        'target_amount': MoneyAmount.toJsonNumber(targetAmountPaise),
        'target_date': targetDate,
        if (trimmedDescription != null && trimmedDescription.isNotEmpty)
          'description': trimmedDescription,
      },
    );
    try {
      final raw = json['data'];
      if (raw is Map) {
        final map = raw is Map<String, dynamic>
            ? raw
            : Map<String, dynamic>.from(raw);
        if (!map.containsKey('target_amount')) {
          map['target_amount'] = MoneyAmount.toJsonNumber(targetAmountPaise);
        }
        if (!map.containsKey('target_date')) {
          map['target_date'] = targetDate;
        }
        if (!map.containsKey('description') &&
            !map.containsKey('notes') &&
            trimmedDescription != null &&
            trimmedDescription.isNotEmpty) {
          map['description'] = trimmedDescription;
        }
        return GoalWallet.fromJson(map);
      }
      throw const ApiException(
        statusCode: 0,
        message: 'Malformed wallet response from server.',
      );
    } on FormatException catch (e) {
      throw ApiException(statusCode: 0, message: e.message);
    }
  }

  Future<GoalWallet> fetchWalletDetail(int walletId) async {
    final json = await _request(
      method: 'GET',
      path: '/goal-wallets/$walletId',
    );
    try {
      final raw = json['data'];
      if (raw is Map) {
        final map = raw is Map<String, dynamic>
            ? raw
            : Map<String, dynamic>.from(raw);
        return GoalWallet.fromJson(map);
      }
      throw const ApiException(
        statusCode: 0,
        message: 'Malformed wallet detail response from server.',
      );
    } on FormatException catch (e) {
      throw ApiException(statusCode: 0, message: e.message);
    }
  }

  Future<GoalWallet> updateWallet({
    required int walletId,
    required String name,
    required int targetAmountPaise,
    String? description,
  }) async {
    final json = await _request(
      method: 'PATCH',
      path: '/goal-wallets/$walletId',
      body: <String, dynamic>{
        'name': name.trim(),
        'target_amount': MoneyAmount.toJsonNumber(targetAmountPaise),
        if (description != null && description.trim().isNotEmpty)
          'description': description.trim(),
      },
    );
    try {
      final raw = json['data'];
      if (raw is Map) {
        final map = raw is Map<String, dynamic>
            ? raw
            : Map<String, dynamic>.from(raw);
        return GoalWallet.fromJson(map);
      }
      throw const ApiException(
        statusCode: 0,
        message: 'Malformed wallet response from server.',
      );
    } on FormatException catch (e) {
      throw ApiException(statusCode: 0, message: e.message);
    }
  }

  Future<int?> recordTransaction({
    required int walletId,
    required String type, // 'deposit' | 'withdraw'
    required int amountPaise,
    String? notes,
  }) async {
    if (type == 'withdraw') {
      return claimWallet(walletId);
    }
    final json = await _request(
      method: 'POST',
      path: '/goal-wallets/$walletId/add-money',
      body: <String, dynamic>{
        'amount': MoneyAmount.toJsonNumber(amountPaise),
      },
    );
    try {
      final data = json['data'];
      if (data is Map && data['current_amount'] != null) {
        return MoneyAmount.parseJsonNullablePaise(
          data['current_amount'],
          fieldName: 'current_amount',
        );
      }
      return null;
    } on FormatException catch (e) {
      throw ApiException(statusCode: 0, message: e.message);
    }
  }

  Future<int?> claimWallet(int walletId) async {
    final json = await _request(
      method: 'POST',
      path: '/goal-wallets/$walletId/claim',
    );
    try {
      final data = json['data'];
      if (data is Map && data['claimed_amount'] != null) {
        return MoneyAmount.parseJsonNullablePaise(
          data['claimed_amount'],
          fieldName: 'claimed_amount',
        );
      }
      return null;
    } on FormatException catch (e) {
      throw ApiException(statusCode: 0, message: e.message);
    }
  }

  Future<void> deleteWallet(int walletId) async {
    await _request(method: 'DELETE', path: '/goal-wallets/$walletId');
  }
}
