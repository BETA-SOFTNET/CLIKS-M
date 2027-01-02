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
    DateTime? customFromDate,
    DateTime? customToDate,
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

  Future<Map<String, dynamic>?> _safeGet(
    String path, {
    bool allowNotFound = true,
  }) async {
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
      if (allowNotFound && (e.statusCode == 404 || e.statusCode == 405)) {
        return null;
      }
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

  DateTime? _parseDate(dynamic raw) {
    if (raw == null) return null;
    final s = raw.toString().trim();
    if (s.isEmpty) return null;
    final iso = DateTime.tryParse(s);
    if (iso != null) return iso;
    final dmy = RegExp(r'^(\d{2})[-/](\d{2})[-/](\d{4})$').firstMatch(s);
    if (dmy != null) {
      final d = int.tryParse(dmy.group(1)!);
      final m = int.tryParse(dmy.group(2)!);
      final y = int.tryParse(dmy.group(3)!);
      if (d != null && m != null && y != null) {
        return DateTime(y, m, d);
      }
    }
    return null;
  }

  Future<List<Map<String, dynamic>>> _fetchPaginatedList(
    String path, {
    bool allowNotFound = true,
  }) async {
    final firstRes = await _safeGet(path, allowNotFound: allowNotFound);
    final items = List<Map<String, dynamic>>.from(_extractList(firstRes));
    if (firstRes == null) return items;

    int? totalPages;
    int currentPage = 1;
    final meta = firstRes['pagination'] ?? firstRes['meta'] ?? firstRes['data'];
    if (meta is Map) {
      totalPages = int.tryParse(
        (meta['totalPages'] ?? meta['total_pages'] ?? meta['last_page'] ?? '')
            .toString(),
      );
      currentPage =
          int.tryParse(
            (meta['currentPage'] ?? meta['current_page'] ?? meta['page'] ?? '1')
                .toString(),
          ) ??
          1;
    }
    totalPages ??= int.tryParse(
      (firstRes['totalPages'] ?? firstRes['total_pages'] ?? '').toString(),
    );

    if (totalPages != null && totalPages > currentPage) {
      final maxPages = totalPages.clamp(1, 50);
      for (var page = currentPage + 1; page <= maxPages; page++) {
        final sep = path.contains('?') ? '&' : '?';
        final nextRes = await _safeGet('$path${sep}page=$page');
        final nextItems = _extractList(nextRes);
        if (nextItems.isEmpty) break;
        items.addAll(nextItems);
      }
    }
    return items;
  }

  double _numVal(dynamic raw) {
    if (raw == null) return 0.0;
    if (raw is num) return raw.isFinite ? raw.toDouble() : 0.0;
    final parsed = double.tryParse(raw.toString().trim().replaceAll(',', ''));
    return (parsed != null && parsed.isFinite) ? parsed : 0.0;
  }

  bool _matchesTimeframe(
    DateTime? dt,
    BooksConsoleTimeframe timeframe,
    DateTime? customFromDate,
    DateTime? customToDate,
  ) {
    if (timeframe == BooksConsoleTimeframe.allTime) return true;
    if (dt == null) return false;
    final local = dt.toLocal();
    final now = DateTime.now();
    switch (timeframe) {
      case BooksConsoleTimeframe.today:
        return local.year == now.year &&
            local.month == now.month &&
            local.day == now.day;
      case BooksConsoleTimeframe.thisMonth:
        return local.year == now.year && local.month == now.month;
      case BooksConsoleTimeframe.fy2026_27:
        final fyStart = DateTime(2026, 4, 1);
        final fyEnd = DateTime(2027, 4, 1);
        return !local.isBefore(fyStart) && local.isBefore(fyEnd);
      case BooksConsoleTimeframe.allTime:
        return true;
      case BooksConsoleTimeframe.calendar:
        if (customFromDate == null && customToDate == null) return true;
        final from = customFromDate ?? customToDate!;
        final to = customToDate ?? customFromDate!;
        final startDay = DateTime(from.year, from.month, from.day);
        final endDay = DateTime(to.year, to.month, to.day, 23, 59, 59, 999);
        return !local.isBefore(startDay) && !local.isAfter(endDay);
    }
  }

  @override
  Future<BooksConsoleDashboardData> fetchDashboardData({
    required BooksConsoleTimeframe timeframe,
    required int year,
    DateTime? customFromDate,
    DateTime? customToDate,
  }) async {
    final key = accountKey?.trim().toLowerCase() ?? '';
    if (key.isEmpty) {
      return getInitialData(timeframe: timeframe, year: year);
    }

    // /home/books-dashboard returns 404 on the backend; aggregate from live
    // endpoints.
    final listResults = await Future.wait([
      _fetchPaginatedList('/transactions'), // 0
      _fetchPaginatedList('/goal-wallets'), // 1
      _fetchPaginatedList('/investments'), // 2
      _fetchPaginatedList('/people'), // 3
      _fetchPaginatedList('/expenses', allowNotFound: false), // 4
      _fetchPaginatedList('/income', allowNotFound: false), // 5
      _fetchPaginatedList('/accounts'), // 6
      _fetchPaginatedList('/budgets'), // 7
      _fetchPaginatedList('/planned-payments'), // 8
    ]);

    final Map<String, dynamic>? summaryRes = null;
    final transactions = listResults[0];
    final wallets = listResults[1];
    final investments = listResults[2];
    final people = listResults[3];
    final expenses = listResults[4];
    final incomes = listResults[5];
    final accounts = listResults[6];
    final budgets = listResults[7];
    final plannedPayments = listResults[8];
    const renewals = <Map<String, dynamic>>[];

    final monthlyIncome = List<double>.filled(12, 0.0);
    final monthlyExpense = List<double>.filled(12, 0.0);
    var txIncomeTotal = 0.0;
    var txExpenseTotal = 0.0;
    var hasTxForYear = false;

    final records = <DashboardTransactionItem>[];

    String strVal(dynamic raw, [String fallback = '']) {
      if (raw == null) return fallback;
      final s = raw.toString().trim();
      return s.isEmpty ? fallback : s;
    }

    String normalizeNature(dynamic raw) {
      final n = strVal(raw).toLowerCase();
      if (n == 'must' || n == 'need' || n == 'want') return n;
      return 'unclassified';
    }

    bool matchesMonthlySeries(DateTime? dt) {
      if (dt == null) return false;
      return dt.toLocal().year == year;
    }

    String compositeKey({
      required bool isIncome,
      required DateTime? dt,
      required double amt,
      required String label,
    }) {
      final local = dt?.toLocal();
      final datePart = local == null
          ? 'nodate'
          : '${local.year.toString().padLeft(4, '0')}-${local.month.toString().padLeft(2, '0')}-${local.day.toString().padLeft(2, '0')}';
      final prefix = isIncome ? 'inc' : 'exp';
      return '$prefix|$datePart|${amt.toStringAsFixed(2)}|${label.trim().toLowerCase()}';
    }

    final seenIncomeIds = <String>{};
    final seenExpenseIds = <String>{};
    final linkedTxIds = <String>{};
    final seenCompositeCounts = <String, int>{};

    // 1. Aggregate dedicated /income records.
    for (final inc in incomes) {
      final incId = strVal(inc['id']);
      if (incId.isNotEmpty && !seenIncomeIds.add(incId)) continue;
      final linkedTxId = strVal(inc['transaction_id'] ?? inc['transactionId']);
      if (linkedTxId.isNotEmpty) linkedTxIds.add(linkedTxId);

      final rawAmt = _numVal(inc['amount']);
      final amt = rawAmt > 0 ? rawAmt : _numVal(inc['income_amount']);
      if (amt <= 0) continue;
      final rawDate = inc['income_date'] ?? inc['date'] ?? inc['created_at'];
      final dt = _parseDate(rawDate);
      final title = strVal(
        inc['description'] ?? inc['source'] ?? inc['title'] ?? inc['notes'],
        'Income',
      );
      final cKey = compositeKey(
        isIncome: true,
        dt: dt,
        amt: amt,
        label: title,
      );
      seenCompositeCounts[cKey] = (seenCompositeCounts[cKey] ?? 0) + 1;
      if (_matchesTimeframe(dt, timeframe, customFromDate, customToDate)) {
        txIncomeTotal += amt;
      }
      records.add(
        DashboardTransactionItem(
          id: incId.isNotEmpty ? 'inc:$incId' : '',
          title: title,
          category: strVal(
            inc['category_name'] ?? inc['category'],
            'Sales & Revenue',
          ),
          accountOrMethod: strVal(
            inc['account_name'] ?? inc['payment_mode'] ?? inc['payment_method'],
            'Bank/Cash',
          ),
          amount: amt,
          isIncome: true,
          date: dt,
        ),
      );
      if (matchesMonthlySeries(dt)) {
        hasTxForYear = true;
        final idx = dt!.toLocal().month - 1;
        if (idx >= 0 && idx < 12) {
          monthlyIncome[idx] += amt;
        }
      }
    }

    // 2. Aggregate dedicated /expenses records.
    for (final exp in expenses) {
      final expId = strVal(exp['id']);
      if (expId.isNotEmpty && !seenExpenseIds.add(expId)) continue;
      final linkedTxId = strVal(exp['transaction_id'] ?? exp['transactionId']);
      if (linkedTxId.isNotEmpty) linkedTxIds.add(linkedTxId);

      final rawAmt = _numVal(exp['amount']);
      final amt = rawAmt > 0 ? rawAmt : _numVal(exp['expense_amount']);
      if (amt < 0) continue;
      final rawDate = exp['expense_date'] ?? exp['date'] ?? exp['created_at'];
      final dt = _parseDate(rawDate);
      final title = strVal(
        exp['description'] ??
            exp['payee_name'] ??
            exp['title'] ??
            exp['notes'],
        'Expense',
      );
      if (amt > 0) {
        final cKey = compositeKey(
          isIncome: false,
          dt: dt,
          amt: amt,
          label: title,
        );
        seenCompositeCounts[cKey] = (seenCompositeCounts[cKey] ?? 0) + 1;
      }
      records.add(
        DashboardTransactionItem(
          id: expId.isNotEmpty ? 'exp:$expId' : '',
          title: title,
          category: strVal(exp['category_name'] ?? exp['category'], 'General'),
          accountOrMethod: strVal(
            exp['account_name'] ?? exp['payment_mode'] ?? exp['payment_method'],
            'Bank/Cash',
          ),
          amount: amt,
          isIncome: false,
          date: dt,
          nature: normalizeNature(
            exp['nature'] ?? exp['spending_nature'] ?? exp['classification'],
          ),
        ),
      );
      if (amt > 0) {
        if (_matchesTimeframe(dt, timeframe, customFromDate, customToDate)) {
          txExpenseTotal += amt;
        }
        if (matchesMonthlySeries(dt)) {
          hasTxForYear = true;
          final idx = dt!.toLocal().month - 1;
          if (idx >= 0 && idx < 12) {
            monthlyExpense[idx] += amt;
          }
        }
      }
    }

    // 3. Merge standalone /transactions entries while deduplicating any
    //    records already mirrored in /income or /expenses.
    final seenTxIds = <String>{};
    for (final tx in transactions) {
      final txId = strVal(tx['id']);
      if (txId.isNotEmpty) {
        if (!seenTxIds.add(txId)) continue;
        if (linkedTxIds.contains(txId)) continue;
      }

      final type = (tx['type'] ?? '').toString().trim().toLowerCase();
      if (type == 'transfer' ||
          type == 'internal_transfer' ||
          type == 'wallet_transfer') {
        continue;
      }

      final isIncome = type == 'income' || type == 'inflow' || type == 'credit';
      final refIncomeId = strVal(tx['income_id'] ?? tx['incomeId']);
      final refExpenseId = strVal(tx['expense_id'] ?? tx['expenseId']);
      final refId = strVal(
        tx['reference_id'] ?? tx['ref_id'] ?? tx['source_id'],
      );
      final sourceTable = strVal(tx['source_table']).toLowerCase();

      if (isIncome) {
        if (refIncomeId.isNotEmpty && seenIncomeIds.contains(refIncomeId)) {
          continue;
        }
        if (refId.isNotEmpty &&
            (sourceTable.isEmpty || sourceTable.contains('income')) &&
            seenIncomeIds.contains(refId)) {
          continue;
        }
      } else {
        if (refExpenseId.isNotEmpty && seenExpenseIds.contains(refExpenseId)) {
          continue;
        }
        if (refId.isNotEmpty &&
            (sourceTable.isEmpty || sourceTable.contains('expense')) &&
            seenExpenseIds.contains(refId)) {
          continue;
        }
      }

      final rawAmt = _numVal(tx['amount']);
      final amount = rawAmt > 0 ? rawAmt : _numVal(tx['transaction_amount']);
      if (amount <= 0) continue;

      final rawDate = tx['date'] ?? tx['transaction_date'] ?? tx['created_at'];
      final dt = _parseDate(rawDate);
      final txTitle = strVal(
        tx['description'] ?? tx['title'] ?? tx['notes'],
        isIncome ? 'Income' : 'Expense',
      );
      final cKey = compositeKey(
        isIncome: isIncome,
        dt: dt,
        amt: amount,
        label: txTitle,
      );
      final remainingCount = seenCompositeCounts[cKey] ?? 0;
      if (remainingCount > 0) {
        seenCompositeCounts[cKey] = remainingCount - 1;
        continue;
      }

      final inTimeframe = _matchesTimeframe(
        dt,
        timeframe,
        customFromDate,
        customToDate,
      );

      if (isIncome) {
        if (inTimeframe) txIncomeTotal += amount;
        records.add(
          DashboardTransactionItem(
            id: txId.isNotEmpty ? 'tx:$txId' : '',
            title: strVal(
              tx['description'] ?? tx['title'] ?? tx['notes'],
              'Income',
            ),
            category: strVal(tx['category_name'] ?? tx['category'], 'Income'),
            accountOrMethod: strVal(
              tx['account_name'] ??
                  tx['payment_mode'] ??
                  tx['payment_method'],
              'Bank/Cash',
            ),
            amount: amount,
            isIncome: true,
            date: dt,
          ),
        );
      } else {
        if (inTimeframe) txExpenseTotal += amount;
        records.add(
          DashboardTransactionItem(
            id: txId.isNotEmpty ? 'tx:$txId' : '',
            title: strVal(
              tx['description'] ?? tx['title'] ?? tx['notes'],
              'Expense',
            ),
            category: strVal(
              tx['category_name'] ?? tx['category'],
              'General',
            ),
            accountOrMethod: strVal(
              tx['account_name'] ??
                  tx['payment_mode'] ??
                  tx['payment_method'],
              'Bank/Cash',
            ),
            amount: amount,
            isIncome: false,
            date: dt,
            nature: normalizeNature(
              tx['nature'] ?? tx['spending_nature'] ?? tx['classification'],
            ),
          ),
        );
      }

      if (matchesMonthlySeries(dt)) {
        hasTxForYear = true;
        final idx = dt!.toLocal().month - 1;
        if (idx >= 0 && idx < 12) {
          if (isIncome) {
            monthlyIncome[idx] += amount;
          } else {
            monthlyExpense[idx] += amount;
          }
        }
      }
    }

    records.sort((a, b) {
      final ad = a.date ?? DateTime.fromMillisecondsSinceEpoch(0);
      final bd = b.date ?? DateTime.fromMillisecondsSinceEpoch(0);
      return bd.compareTo(ad);
    });

    final availableAccountBalance = accounts.fold<double>(
      0.0,
      (sum, a) =>
          sum +
          _numVal(
            a['current_balance'] ?? a['balance'] ?? a['available_balance'],
          ),
    );

    double? monthlyBudgetAmount;
    for (final b in budgets) {
      final amt = _numVal(
        b['monthly_limit'] ?? b['limit'] ?? b['amount'] ?? b['budget_amount'],
      );
      if (amt > 0) {
        monthlyBudgetAmount = (monthlyBudgetAmount ?? 0.0) + amt;
      }
    }

    final commitments = <DashboardCommitmentItem>[];
    for (final p in plannedPayments) {
      final amt = _numVal(p['amount']);
      if (amt <= 0) continue;
      final status = strVal(p['status'], 'pending').toLowerCase();
      if (status == 'paid' || status == 'completed' || status == 'cancelled') {
        continue;
      }
      final dueDt = DateTime.tryParse(
        strVal(p['due_date'] ?? p['next_due_date'] ?? p['date']),
      );
      commitments.add(
        DashboardCommitmentItem(
          id: strVal(p['id']),
          title: strVal(p['title'] ?? p['description'] ?? p['name'], 'Payment'),
          typeLabel: strVal(p['type_label'] ?? p['category'], 'Scheduled Payment'),
          amount: amt,
          dueDate: dueDt,
          status: status,
        ),
      );
    }
    for (final r in renewals) {
      final amt = _numVal(r['amount'] ?? r['cost']);
      if (amt <= 0) continue;
      final status = strVal(r['status'], 'pending').toLowerCase();
      if (status == 'paid' || status == 'cancelled') continue;
      final dueDt = DateTime.tryParse(
        strVal(r['renewal_date'] ?? r['due_date'] ?? r['next_due_date']),
      );
      commitments.add(
        DashboardCommitmentItem(
          id: strVal(r['id']),
          title: strVal(r['title'] ?? r['service_name'] ?? r['name'], 'Renewal'),
          typeLabel: 'Renewal',
          amount: amt,
          dueDate: dueDt,
          status: status,
        ),
      );
    }
    commitments.sort((a, b) {
      final ad = a.dueDate ?? DateTime(2099);
      final bd = b.dueDate ?? DateTime(2099);
      return ad.compareTo(bd);
    });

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

    final activeWallets = wallets.where((w) {
      final status = (w['status'] ?? '').toString().trim().toLowerCase();
      final isClaimed =
          w['is_claimed'] == true ||
          w['claimed'] == true ||
          w['claimed_at'] != null ||
          status.contains('claim') ||
          status == 'completed';
      return !isClaimed;
    }).toList();

    final targetSavedAmount = activeWallets.fold<double>(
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
        activeSegregationsCount: activeWallets.length,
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
        activeWalletsCount: activeWallets.length,
        targetSavedAmount: targetSavedAmount,
      ),
      availableAccountBalance: availableAccountBalance,
      monthlyBudgetAmount: monthlyBudgetAmount,
      records: records,
      commitments: commitments,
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
