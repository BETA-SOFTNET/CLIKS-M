import 'package:http/http.dart' as http;

import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';

class FinanceRepository {
  final http.Client? httpClient;
  final Future<String?> Function()? tokenReader;
  final Future<bool> Function()? refreshHandler;
  final String? baseUrlOverride;

  const FinanceRepository({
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
    final normalized = accountKey.trim().toLowerCase();
    if (normalized.isEmpty) {
      throw const ApiException(
        statusCode: 401,
        message: 'Select an account to access Finance.',
      );
    }
    final res = await ApiClient.requestCliksJson(
      method: method,
      path: path,
      body: body,
      baseUrlOverride: baseUrlOverride,
      httpClient: httpClient,
      tokenReader: tokenReader,
      accountKey: normalized,
      refreshHandler: refreshHandler,
    );
    if (res['success'] == false) {
      final msg = res['message']?.toString().trim();
      throw ApiException(
        statusCode: 400,
        message: (msg != null && msg.isNotEmpty)
            ? msg
            : 'Finance request failed.',
      );
    }
    return res;
  }

  List<Map<String, dynamic>> _extractList(Map<String, dynamic> res) {
    final raw = res['data'];
    final list = raw is List
        ? raw
        : (raw is Map
              ? (raw['transactions'] ??
                    raw['items'] ??
                    raw['records'] ??
                    raw['rows'])
              : null);
    if (list is! List) return const <Map<String, dynamic>>[];
    return list
        .whereType<Map>()
        .map((m) => m is Map<String, dynamic> ? m : Map<String, dynamic>.from(m))
        .toList(growable: false);
  }

  Future<List<Map<String, dynamic>>> _getTransactions({
    required String accountKey,
  }) async {
    try {
      final res = await _request(
        method: 'GET',
        path: '/transactions',
        accountKey: accountKey,
      );
      return _extractList(res);
    } on ApiException catch (e) {
      if (e.statusCode == 404 || e.statusCode == 405) return const [];
      rethrow;
    }
  }

  bool _isIncomeTx(Map<String, dynamic> tx) {
    final type = (tx['type'] ?? '').toString().trim().toLowerCase();
    return type == 'income' || type == 'inflow' || type == 'credit';
  }

  String _ymd(DateTime d) {
    final y = d.year.toString().padLeft(4, '0');
    final m = d.month.toString().padLeft(2, '0');
    final day = d.day.toString().padLeft(2, '0');
    return '$y-$m-$day';
  }

  double _sumAmount(List<Map<String, dynamic>> rows, List<String> keys) {
    var total = 0.0;
    for (final row in rows) {
      for (final k in keys) {
        final v = double.tryParse(row[k]?.toString().trim() ?? '');
        if (v != null && v.isFinite) {
          total += v;
          break;
        }
      }
    }
    return total;
  }

  Future<double> getIncomeTotal({required String accountKey}) async {
    var incomeFromEndpoint = 0.0;
    try {
      final res = await _request(
        method: 'GET',
        path: '/income',
        accountKey: accountKey,
      );
      incomeFromEndpoint = _sumAmount(_extractList(res), const ['amount']);
    } on ApiException catch (e) {
      if (e.statusCode != 404 && e.statusCode != 405) rethrow;
    }

    final txs = await _getTransactions(accountKey: accountKey);
    final txIncome = _sumAmount(
      txs.where(_isIncomeTx).toList(growable: false),
      const ['amount'],
    );
    return incomeFromEndpoint + txIncome;
  }

  Future<double> getExpensesTotal({required String accountKey}) async {
    var expensesFromEndpoint = 0.0;
    try {
      final res = await _request(
        method: 'GET',
        path: '/expenses',
        accountKey: accountKey,
      );
      expensesFromEndpoint = _sumAmount(
        _extractList(res),
        const ['amount', 'expense_amount'],
      );
    } on ApiException catch (e) {
      if (e.statusCode != 404 && e.statusCode != 405) rethrow;
    }

    final txs = await _getTransactions(accountKey: accountKey);
    final txExpenses = _sumAmount(
      txs.where((tx) => !_isIncomeTx(tx)).toList(growable: false),
      const ['amount', 'expense_amount'],
    );
    return expensesFromEndpoint + txExpenses;
  }

  // --- Segregation Goals (`/goal-wallets`) ---
  Future<List<Map<String, dynamic>>> getGoals({
    required String accountKey,
  }) async {
    try {
      final res = await _request(
        method: 'GET',
        path: '/goal-wallets',
        accountKey: accountKey,
      );
      return _extractList(res);
    } on ApiException catch (e) {
      if (e.statusCode == 404 || e.statusCode == 405) return const [];
      rethrow;
    }
  }

  Future<void> createGoal({
    required String accountKey,
    required String name,
    required double targetAmount,
    required DateTime targetDate,
  }) async {
    await _request(
      method: 'POST',
      path: '/goal-wallets',
      accountKey: accountKey,
      body: {
        'name': name.trim(),
        'target_amount': targetAmount,
        'target_date': _ymd(targetDate),
      },
    );
  }

  Future<void> deleteGoal({
    required String accountKey,
    required String id,
  }) async {
    await _request(
      method: 'DELETE',
      path: '/goal-wallets/${Uri.encodeComponent(id)}',
      accountKey: accountKey,
    );
  }

  // --- Investments (`/investments`) ---
  Future<List<Map<String, dynamic>>> getInvestments({
    required String accountKey,
  }) async {
    try {
      final res = await _request(
        method: 'GET',
        path: '/investments',
        accountKey: accountKey,
      );
      return _extractList(res);
    } on ApiException catch (e) {
      if (e.statusCode == 404 || e.statusCode == 405) return const [];
      rethrow;
    }
  }

  Future<void> createInvestment({
    required String accountKey,
    required String name,
    required String type,
    required double amount,
    double? currentValue,
    required DateTime date,
    String? notes,
  }) async {
    await _request(
      method: 'POST',
      path: '/investments',
      accountKey: accountKey,
      body: {
        'name': name.trim(),
        'type': type.trim(),
        'amount_invested': amount,
        'current_value': currentValue ?? amount,
        'purchase_date': _ymd(date),
        if (notes != null && notes.trim().isNotEmpty) 'notes': notes.trim(),
      },
    );
  }

  Future<void> deleteInvestment({
    required String accountKey,
    required String id,
  }) async {
    await _request(
      method: 'DELETE',
      path: '/investments/${Uri.encodeComponent(id)}',
      accountKey: accountKey,
    );
  }

  // --- Salary & Pension (`/finance-plus/salary`, `/finance-plus/pension`) ---
  Future<List<Map<String, dynamic>>> getSalaries({
    required String accountKey,
  }) async {
    try {
      final res = await _request(
        method: 'GET',
        path: '/finance-plus/salary',
        accountKey: accountKey,
      );
      return _extractList(res);
    } on ApiException catch (e) {
      if (e.statusCode == 404 || e.statusCode == 405) return const [];
      rethrow;
    }
  }

  Future<void> createSalary({
    required String accountKey,
    required String employer,
    required double amount,
    required DateTime date,
    String? notes,
  }) async {
    await _request(
      method: 'POST',
      path: '/finance-plus/salary',
      accountKey: accountKey,
      body: {
        'employer': employer.trim(),
        'amount': amount,
        'date': _ymd(date),
        if (notes != null && notes.trim().isNotEmpty) 'notes': notes.trim(),
      },
    );
  }

  Future<List<Map<String, dynamic>>> getPensions({
    required String accountKey,
  }) async {
    try {
      final res = await _request(
        method: 'GET',
        path: '/finance-plus/pension',
        accountKey: accountKey,
      );
      return _extractList(res);
    } on ApiException catch (e) {
      if (e.statusCode == 404 || e.statusCode == 405) return const [];
      rethrow;
    }
  }

  Future<void> createPension({
    required String accountKey,
    required String fundName,
    required double amount,
    required DateTime date,
  }) async {
    await _request(
      method: 'POST',
      path: '/finance-plus/pension',
      accountKey: accountKey,
      body: {
        'fund_name': fundName.trim(),
        'amount': amount,
        'date': _ymd(date),
      },
    );
  }

  // --- Rent (`/finance-plus/rent`) ---
  Future<void> recordRent({
    required String accountKey,
    required String propertyId,
    required double amount,
    required DateTime date,
    required String type,
  }) async {
    final numericId = int.tryParse(propertyId.trim());
    await _request(
      method: 'POST',
      path: '/finance-plus/rent',
      accountKey: accountKey,
      body: {
        'property_id': numericId ?? propertyId.trim(),
        'amount': amount,
        'date': _ymd(date),
        'type': type.trim(),
      },
    );
  }

  // --- Bills & Reminders (`/planned-payments`) ---
  Future<List<Map<String, dynamic>>> getBills({
    required String accountKey,
  }) async {
    try {
      final res = await _request(
        method: 'GET',
        path: '/planned-payments',
        accountKey: accountKey,
      );
      return _extractList(res);
    } on ApiException catch (e) {
      if (e.statusCode == 404 || e.statusCode == 405) return const [];
      rethrow;
    }
  }

  Future<void> createBill({
    required String accountKey,
    required String name,
    required double amount,
    required DateTime dueDate,
    required String frequency,
  }) async {
    await _request(
      method: 'POST',
      path: '/planned-payments',
      accountKey: accountKey,
      body: {
        'name': name.trim(),
        'title': name.trim(),
        'amount': amount,
        'due_date': _ymd(dueDate),
        'frequency': frequency.trim().toLowerCase(),
        'type': 'send',
      },
    );
  }

  Future<void> deleteBill({
    required String accountKey,
    required String id,
  }) async {
    await _request(
      method: 'DELETE',
      path: '/planned-payments/${Uri.encodeComponent(id)}',
      accountKey: accountKey,
    );
  }

  // --- Settings (`PUT` / `PATCH /finance-plus/settings`) ---
  Future<double?> fetchMonthlyBudgetLimit({
    required String accountKey,
  }) async {
    try {
      final res = await _request(
        method: 'GET',
        path: '/home',
        accountKey: accountKey,
      );
      final data = res['data'];
      if (data is Map) {
        final settings = data['settings'] is Map
            ? data['settings'] as Map
            : data;
        final raw = data['globalBudget'] ??
            settings['globalBudget'] ??
            data['global_budget'] ??
            settings['global_budget'] ??
            settings['monthly_budget_limit'] ??
            settings['monthly_budget'] ??
            settings['budget_limit'] ??
            data['monthly_budget_limit'] ??
            data['monthly_budget'];
        if (raw is num) return raw.toDouble();
        if (raw != null) return double.tryParse(raw.toString().trim());
      }
    } catch (_) {}
    return null;
  }

  Future<void> updateMonthlyBudgetLimit({
    required String accountKey,
    required double monthlyBudgetLimit,
    String? currency,
    String? fiscalYearStart,
  }) async {
    await _request(
      method: 'PUT',
      path: '/finance-plus/settings',
      accountKey: accountKey,
      body: {
        'global_budget': monthlyBudgetLimit,
        if (currency != null && currency.trim().isNotEmpty)
          'currency': currency.trim(),
        if (fiscalYearStart != null && fiscalYearStart.trim().isNotEmpty)
          'fiscal_year_start': fiscalYearStart.trim(),
      },
    );
  }

  Future<void> updateSettings({
    required String accountKey,
    required String currency,
    required String fiscalYearStart,
  }) async {
    await _request(
      method: 'PATCH',
      path: '/finance-plus/settings',
      accountKey: accountKey,
      body: {
        'currency': currency.trim(),
        'fiscal_year_start': fiscalYearStart.trim(),
      },
    );
  }
}
