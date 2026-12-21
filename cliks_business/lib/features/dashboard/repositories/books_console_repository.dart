import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../../../data/account_provider.dart';
import '../../auth/notifiers/auth_notifier.dart';
import '../models/books_console_models.dart';

/// Repository contract for Books Console dashboard data.
abstract class BooksConsoleRepository {
  BooksConsoleDashboardData getInitialData({
    required BooksConsoleTimeframe timeframe,
    required int year,
  });

  Future<BooksConsoleDashboardData> fetchDashboardData({
    required BooksConsoleTimeframe timeframe,
    required int year,
  });
}

/// API-backed repository for Books Console (`/home/books-dashboard`,
/// `/transactions`, `/goal-wallets`, `/investments`, `/people`).
class ApiBooksConsoleRepository implements BooksConsoleRepository {
  final String? accountKey;
  final http.Client? httpClient;
  final Future<String?> Function()? tokenReader;
  final Future<bool> Function()? refreshHandler;
  final String? baseUrlOverride;

  const ApiBooksConsoleRepository({
    this.accountKey,
    this.httpClient,
    this.tokenReader,
    this.refreshHandler,
    this.baseUrlOverride,
  });

  static const List<(String full, String short)> _months = [
    ('January', 'Jan'),
    ('February', 'Feb'),
    ('March', 'Mar'),
    ('April', 'Apr'),
    ('May', 'May'),
    ('June', 'Jun'),
    ('July', 'Jul'),
    ('August', 'Aug'),
    ('September', 'Sep'),
    ('October', 'Oct'),
    ('November', 'Nov'),
    ('December', 'Dec'),
  ];

  @override
  BooksConsoleDashboardData getInitialData({
    required BooksConsoleTimeframe timeframe,
    required int year,
  }) {
    return BooksConsoleDashboardData(
      timeframe: timeframe,
      selectedYear: year,
      kpis: const BooksConsoleKpis(
        totalIncome: 0,
        totalExpenses: 0,
        netBalance: 0,
        activeInvestments: 0,
        activePeopleCount: 0,
        activeSegregationsCount: 0,
      ),
      monthlySeries: [
        for (var i = 0; i < _months.length; i++)
          MonthlyIncomeExpensePoint(
            monthIndex: i + 1,
            monthName: _months[i].$1,
            shortLabel: _months[i].$2,
            income: 0,
            expense: 0,
          ),
      ],
      hasTransactionsForYear: false,
      fundSegregation: const FundSegregationSummary(
        activeWalletsCount: 0,
        targetSavedAmount: 0,
      ),
    );
  }

  Future<Map<String, dynamic>?> _safeGet(String path) async {
    final key = accountKey?.trim().toLowerCase() ?? '';
    if (key.isEmpty) return null;
    try {
      final res = await ApiClient.requestCliksJson(
        method: 'GET',
        path: path,
        accountKey: key,
        baseUrlOverride: baseUrlOverride,
        httpClient: httpClient,
        tokenReader: tokenReader,
        refreshHandler: refreshHandler,
      );
      if (res['success'] == false) return null;
      return res;
    } on ApiException catch (e) {
      if (e.statusCode == 404 || e.statusCode == 405) return null;
      rethrow;
    }
  }

  List<Map<String, dynamic>> _extractList(Map<String, dynamic>? res) {
    if (res == null) return const <Map<String, dynamic>>[];
    final raw = res['data'];
    if (raw is List) {
      return raw
          .whereType<Map>()
          .map(
            (m) => m is Map<String, dynamic> ? m : Map<String, dynamic>.from(m),
          )
          .toList(growable: false);
    }
    if (raw is Map) {
      final nested =
          raw['transactions'] ??
          raw['wallets'] ??
          raw['items'] ??
          raw['rows'] ??
          raw['data'];
      if (nested is List) {
        return nested
            .whereType<Map>()
            .map(
              (m) =>
                  m is Map<String, dynamic> ? m : Map<String, dynamic>.from(m),
            )
            .toList(growable: false);
      }
    }
    return const <Map<String, dynamic>>[];
  }

  double _numVal(dynamic raw) {
    if (raw == null) return 0.0;
    if (raw is num) return raw.isFinite ? raw.toDouble() : 0.0;
    final parsed = double.tryParse(raw.toString().trim().replaceAll(',', ''));
    return (parsed != null && parsed.isFinite) ? parsed : 0.0;
  }

  @override
  Future<BooksConsoleDashboardData> fetchDashboardData({
    required BooksConsoleTimeframe timeframe,
    required int year,
  }) async {
    final key = accountKey?.trim().toLowerCase() ?? '';
    if (key.isEmpty) {
      return getInitialData(timeframe: timeframe, year: year);
    }

    // /home/books-dashboard returns 404 on the backend; aggregate from live
    // /transactions, /income, /goal-wallets, /investments, /people, and /expenses endpoints.
    final results = await Future.wait([
      _safeGet('/transactions'),
      _safeGet('/goal-wallets'),
      _safeGet('/investments'),
      _safeGet('/people'),
      _safeGet('/expenses'),
      _safeGet('/income'),
    ]);

    final Map<String, dynamic>? summaryRes = null;
    final transactions = _extractList(results[0]);
    final wallets = _extractList(results[1]);
    final investments = _extractList(results[2]);
    final people = _extractList(results[3]);
    final expenses = _extractList(results[4]);
    final incomes = _extractList(results[5]);

    final monthlyIncome = List<double>.filled(12, 0.0);
    final monthlyExpense = List<double>.filled(12, 0.0);
    var txIncomeTotal = 0.0;
    var txExpenseTotal = 0.0;
    var hasTxForYear = false;

    for (final tx in transactions) {
      final type = (tx['type'] ?? '').toString().trim().toLowerCase();
      final amount = _numVal(tx['amount']);
      final rawDate = tx['date'] ?? tx['created_at'];
      final dt = DateTime.tryParse(rawDate?.toString().trim() ?? '');
      final isIncome = type == 'income' || type == 'inflow';

      if (isIncome) {
        if (incomes.isEmpty) {
          txIncomeTotal += amount;
        }
      } else {
        txExpenseTotal += amount;
      }

      if (dt != null && dt.year == year) {
        hasTxForYear = true;
        final idx = dt.month - 1;
        if (idx >= 0 && idx < 12) {
          if (isIncome) {
            if (incomes.isEmpty) {
              monthlyIncome[idx] += amount;
            }
          } else {
            monthlyExpense[idx] += amount;
          }
        }
      }
    }

    if (incomes.isNotEmpty) {
      for (final inc in incomes) {
        final rawAmt = _numVal(inc['amount']);
        final amt = rawAmt > 0 ? rawAmt : _numVal(inc['income_amount']);
        if (amt <= 0) continue;
        txIncomeTotal += amt;
        final rawDate =
            inc['income_date'] ?? inc['date'] ?? inc['created_at'];
        final dt = DateTime.tryParse(rawDate?.toString().trim() ?? '');
        if (dt != null && dt.year == year) {
          hasTxForYear = true;
          final idx = dt.month - 1;
          if (idx >= 0 && idx < 12) {
            monthlyIncome[idx] += amt;
          }
        }
      }
    }

    if (txExpenseTotal == 0 && expenses.isNotEmpty) {
      for (final exp in expenses) {
        final rawAmt = _numVal(exp['amount']);
        final amt = rawAmt > 0 ? rawAmt : _numVal(exp['expense_amount']);
        if (amt <= 0) continue;
        txExpenseTotal += amt;
        final rawDate =
            exp['expense_date'] ?? exp['date'] ?? exp['created_at'];
        final dt = DateTime.tryParse(rawDate?.toString().trim() ?? '');
        if (dt != null && dt.year == year) {
          hasTxForYear = true;
          final idx = dt.month - 1;
          if (idx >= 0 && idx < 12) {
            monthlyExpense[idx] += amt;
          }
        }
      }
    }

    final summaryData = summaryRes?['data'] is Map
        ? Map<String, dynamic>.from(summaryRes!['data'] as Map)
        : null;

    final totalIncome = summaryData != null && summaryData['total_income'] != null
        ? _numVal(summaryData['total_income'])
        : txIncomeTotal;
    final totalExpenses =
        summaryData != null && summaryData['total_expenses'] != null
        ? _numVal(summaryData['total_expenses'])
        : txExpenseTotal;
    final netBalance = summaryData != null && summaryData['net_savings'] != null
        ? _numVal(summaryData['net_savings'])
        : (totalIncome - totalExpenses);

    final invFromList = investments.fold<double>(
      0.0,
      (sum, i) =>
          sum + _numVal(i['current_value'] ?? i['amount'] ?? i['amount_invested']),
    );
    final totalInvestments =
        summaryData != null && summaryData['total_investments'] != null
        ? _numVal(summaryData['total_investments'])
        : invFromList;

    final targetSavedAmount = wallets.fold<double>(
      0.0,
      (sum, w) => sum + _numVal(w['current_amount'] ?? w['saved_amount']),
    );

    return BooksConsoleDashboardData(
      timeframe: timeframe,
      selectedYear: year,
      kpis: BooksConsoleKpis(
        totalIncome: totalIncome,
        totalExpenses: totalExpenses,
        netBalance: netBalance,
        activeInvestments: totalInvestments,
        activePeopleCount: people.length,
        activeSegregationsCount: wallets.length,
      ),
      monthlySeries: [
        for (var i = 0; i < _months.length; i++)
          MonthlyIncomeExpensePoint(
            monthIndex: i + 1,
            monthName: _months[i].$1,
            shortLabel: _months[i].$2,
            income: monthlyIncome[i],
            expense: monthlyExpense[i],
          ),
      ],
      hasTransactionsForYear: hasTxForYear,
      fundSegregation: FundSegregationSummary(
        activeWalletsCount: wallets.length,
        targetSavedAmount: targetSavedAmount,
      ),
    );
  }
}

/// Riverpod 2 provider for the Books Console dashboard repository.
final booksConsoleRepositoryProvider = Provider<BooksConsoleRepository>((ref) {
  final isLoggedIn = ref.watch(authProvider.select((s) => s.isLoggedIn));
  final email = ref.watch(
    activeAccountProvider.select((a) => a.email.trim().toLowerCase()),
  );
  if (!isLoggedIn || email.isEmpty) {
    return const ApiBooksConsoleRepository();
  }
  return ApiBooksConsoleRepository(accountKey: email);
});
