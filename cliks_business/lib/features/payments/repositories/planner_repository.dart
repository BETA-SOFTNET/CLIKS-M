import 'package:http/http.dart' as http;
import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../models/planner_models.dart';
import '../models/transaction_models.dart';

typedef PlannerTokenReader = Future<String?> Function();
typedef PlannerRefreshHandler = Future<bool> Function();

class PlannerRepository {
  final http.Client? _httpClient;
  final String? _baseUrlOverride;
  final PlannerTokenReader? _tokenReader;
  final PlannerRefreshHandler? _refreshHandler;

  final String? accountKey;

  const PlannerRepository({
    this.accountKey,
    http.Client? httpClient,
    String? baseUrlOverride,
    PlannerTokenReader? tokenReader,
    PlannerRefreshHandler? refreshHandler,
  }) : _httpClient = httpClient,
       _baseUrlOverride = baseUrlOverride,
       _tokenReader = tokenReader,
       _refreshHandler = refreshHandler;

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

  Future<List<PlannedPaymentRecord>> listPlannedPayments() async {
    final json = await _request(method: 'GET', path: '/planned-payments');
    dynamic rawList = json['data'];
    if (rawList is Map) {
      rawList = rawList['payments'] ?? rawList['items'] ?? rawList['data'];
    }
    if (rawList == null) return <PlannedPaymentRecord>[];
    if (rawList is! List) {
      throw const ApiException(
        statusCode: 0,
        message: 'Malformed planned payments list in server response.',
      );
    }
    try {
      return rawList
          .whereType<Map>()
          .map(
            (m) => PlannedPaymentRecord.fromJson(
              m is Map<String, dynamic> ? m : Map<String, dynamic>.from(m),
            ),
          )
          .toList();
    } on FormatException catch (e) {
      throw ApiException(statusCode: 0, message: e.message);
    }
  }

  Future<PlannedPaymentRecord> createPlannedPayment({
    required String title,
    required int amountPaise,
    required String dueDate,
    String frequency = 'monthly',
    String? type,
  }) async {
    final json = await _request(
      method: 'POST',
      path: '/planned-payments',
      body: <String, dynamic>{
        'name': title.trim(),
        'title': title.trim(),
        'amount': MoneyAmount.toJsonNumber(amountPaise),
        'due_date': dueDate,
        'frequency': frequency,
        if (type != null) 'type': type,
      },
    );
    try {
      final raw = json['data'];
      if (raw is Map) {
        final map = raw is Map<String, dynamic>
            ? raw
            : Map<String, dynamic>.from(raw);
        map.putIfAbsent('name', () => title.trim());
        map.putIfAbsent('amount', () => MoneyAmount.toJsonNumber(amountPaise));
        map.putIfAbsent('due_date', () => dueDate);
        map.putIfAbsent('frequency', () => frequency);
        if (type != null) map.putIfAbsent('type', () => type);
        return PlannedPaymentRecord.fromJson(map);
      }
      throw const ApiException(
        statusCode: 0,
        message: 'Malformed planned payment response.',
      );
    } on FormatException catch (e) {
      throw ApiException(statusCode: 0, message: e.message);
    }
  }

  Future<void> updatePlannedPayment({
    required int paymentId,
    String? title,
    int? amountPaise,
    String? dueDate,
    String? status,
    String? type,
  }) async {
    await _request(
      method: 'PUT',
      path: '/planned-payments/$paymentId',
      body: <String, dynamic>{
        if (title != null) 'name': title.trim(),
        if (title != null) 'title': title.trim(),
        if (amountPaise != null)
          'amount': MoneyAmount.toJsonNumber(amountPaise),
        if (dueDate != null) 'due_date': dueDate,
        if (status != null) 'status': status,
        if (type != null) 'type': type,
      },
    );
  }

  Future<void> deletePlannedPayment(int paymentId) async {
    await _request(method: 'DELETE', path: '/planned-payments/$paymentId');
  }

  Future<List<FinancialGoalRecord>> listFinancialGoals() async {
    final json = await _request(method: 'GET', path: '/finance-plus/goals');
    dynamic rawList = json['data'];
    if (rawList is Map) {
      rawList = rawList['goals'] ?? rawList['items'] ?? rawList['data'];
    }
    if (rawList == null) return <FinancialGoalRecord>[];
    if (rawList is! List) {
      throw const ApiException(
        statusCode: 0,
        message: 'Malformed financial goals list in server response.',
      );
    }
    try {
      return rawList
          .whereType<Map>()
          .map(
            (m) => FinancialGoalRecord.fromJson(
              m is Map<String, dynamic> ? m : Map<String, dynamic>.from(m),
            ),
          )
          .toList();
    } on FormatException catch (e) {
      throw ApiException(statusCode: 0, message: e.message);
    }
  }

  Future<FinancialGoalRecord> createFinancialGoal({
    required String title,
    int? targetAmountPaise,
    String? targetDate,
  }) async {
    final json = await _request(
      method: 'POST',
      path: '/finance-plus/goals',
      body: <String, dynamic>{
        'name': title.trim(),
        'title': title.trim(),
        if (targetAmountPaise != null)
          'target_amount': MoneyAmount.toJsonNumber(targetAmountPaise),
        if (targetDate != null && targetDate.trim().isNotEmpty)
          'target_date': targetDate.trim(),
      },
    );
    try {
      final raw = json['data'];
      if (raw is Map) {
        final map = raw is Map<String, dynamic>
            ? raw
            : Map<String, dynamic>.from(raw);
        map.putIfAbsent('title', () => title.trim());
        return FinancialGoalRecord.fromJson(map);
      }
      return FinancialGoalRecord(
        id: 0,
        title: title.trim(),
        targetAmountPaise: targetAmountPaise,
        targetDate: targetDate,
      );
    } on FormatException catch (e) {
      throw ApiException(statusCode: 0, message: e.message);
    }
  }

  Future<void> deleteFinancialGoal(int goalId) async {
    await _request(method: 'DELETE', path: '/finance-plus/goals/$goalId');
  }
}
