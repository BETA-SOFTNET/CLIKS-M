import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../../../data/income_provider.dart';
import '../providers/accounting_provider.dart';

/// Consolidated data aggregated across all Books report endpoints.
class BooksReportsData {
  final List<Map<String, dynamic>> accounts;
  final List<Map<String, dynamic>> budgets;
  final List<Map<String, dynamic>> debts;
  final List<Map<String, dynamic>> savings;
  final List<AccountingEntry> expenses;
  final List<IncomeRecord> incomes;
  final List<Map<String, dynamic>> transactions;
  final List<Map<String, dynamic>> plannedPayments;
  final List<Map<String, dynamic>> investments;
  final List<Map<String, dynamic>> properties;
  final List<Map<String, dynamic>> taxes;
  final List<Map<String, dynamic>> goals;
  final List<Map<String, dynamic>> renewals;
  final List<Map<String, dynamic>> purchases;
  final List<Map<String, dynamic>> splitExpenses;
  final List<Map<String, dynamic>> peopleTransactions;
  final List<String> failedEndpoints;
  final String? errorMessage;

  const BooksReportsData({
    this.accounts = const [],
    this.budgets = const [],
    this.debts = const [],
    this.savings = const [],
    this.expenses = const [],
    this.incomes = const [],
    this.transactions = const [],
    this.plannedPayments = const [],
    this.investments = const [],
    this.properties = const [],
    this.taxes = const [],
    this.goals = const [],
    this.renewals = const [],
    this.purchases = const [],
    this.splitExpenses = const [],
    this.peopleTransactions = const [],
    this.failedEndpoints = const [],
    this.errorMessage,
  });

  bool get hasPartialFailure => failedEndpoints.isNotEmpty;

  const BooksReportsData.empty() : this();
}

/// Repository that aggregates `/books` consolidated financial reports in parallel
/// using `ApiClient.requestCliksJson` (`https://api.cliksbusiness.com/api/v1`).
class BooksReportsRepository {
  const BooksReportsRepository();

  static double toDouble(dynamic value, [double fallback = 0.0]) {
    if (value == null) return fallback;
    if (value is num) return value.isFinite ? value.toDouble() : fallback;
    final cleaned = value
        .toString()
        .replaceAll(RegExp(r'[₹,\s]'), '')
        .trim();
    if (cleaned.isEmpty) return fallback;
    final parsed = double.tryParse(cleaned);
    return (parsed != null && parsed.isFinite) ? parsed : fallback;
  }

  static String toStr(dynamic value, [String fallback = '']) {
    if (value == null) return fallback;
    final s = value.toString().trim();
    return s.isEmpty ? fallback : s;
  }

  static DateTime? parseDate(dynamic value) {
    if (value == null) return null;
    final raw = value.toString().trim();
    if (raw.isEmpty) return null;
    final iso = DateTime.tryParse(raw);
    if (iso != null) return iso.isUtc ? iso.toLocal() : iso;
    final dmy = RegExp(r'^(\d{2})-(\d{2})-(\d{4})$').firstMatch(raw);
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

  Future<({List<Map<String, dynamic>> rows, Object? error})> _fetchList(
    String path,
    String accountKey,
  ) async {
    try {
      final res = await ApiClient.requestCliksJson(
        method: 'GET',
        path: path,
        accountKey: accountKey,
      );
      final raw = res['data'] ?? res['items'] ?? res['records'] ?? res;
      if (raw is List) {
        return (
          rows: raw
              .whereType<Map>()
              .map((m) => Map<String, dynamic>.from(m))
              .toList(),
          error: null,
        );
      }
      if (raw is Map<String, dynamic>) {
        final nested =
            raw['items'] ?? raw['records'] ?? raw['list'] ?? raw['data'];
        if (nested is List) {
          return (
            rows: nested
                .whereType<Map>()
                .map((m) => Map<String, dynamic>.from(m))
                .toList(),
            error: null,
          );
        }
        return (rows: [raw], error: null);
      }
      return (rows: const <Map<String, dynamic>>[], error: null);
    } on ApiException catch (e) {
      if (e.statusCode == 404 || e.statusCode == 405) {
        return (rows: const <Map<String, dynamic>>[], error: null);
      }
      return (rows: const <Map<String, dynamic>>[], error: e);
    } catch (e) {
      return (rows: const <Map<String, dynamic>>[], error: e);
    }
  }

  Future<BooksReportsData> fetchAll({required String accountKey}) async {
    final normalizedKey = accountKey.trim().toLowerCase();
    if (normalizedKey.isEmpty) {
      return const BooksReportsData.empty();
    }

    const paths = <String>[
      '/accounts', // 0
      '/budgets', // 1
      '/debts', // 2
      '/savings', // 3
      '/expenses', // 4
      '/income', // 5
      '/transactions', // 6
      '/planned-payments', // 7
      '/investments', // 8
      '/finance-plus/tax', // 9
      '/finance-plus/goals', // 10
      '/purchases', // 11
      '/split-expenses', // 12
      '/people/transactions', // 13
    ];

    final results = await Future.wait([
      for (final p in paths) _fetchList(p, normalizedKey),
    ]);

    final failedEndpoints = <String>[];
    Object? firstError;
    for (var i = 0; i < results.length; i++) {
      final err = results[i].error;
      if (err != null) {
        failedEndpoints.add(paths[i]);
        firstError ??= err;
      }
    }

    if (failedEndpoints.length == paths.length && firstError != null) {
      if (firstError is ApiException) throw firstError;
      throw ApiException(
        statusCode: 500,
        message: 'Unable to load financial reports: $firstError',
      );
    }

    final expenses = results[4].rows.map((row) {
      final rawAmt = toDouble(row['amount'], toDouble(row['expense_amount']));
      final amount = rawAmt > 0 ? rawAmt : toDouble(row['expense_amount']);
      final category = toStr(
        row['category_name'],
        toStr(row['category'], 'General'),
      );
      final title = toStr(
        row['description'],
        toStr(row['payee_name'], toStr(row['notes'], '—')),
      );
      final dateStr = toStr(
        row['expense_date'],
        toStr(row['date'], toStr(row['created_at'], '')),
      );
      final parsedDate = parseDate(dateStr);
      final displayDate = parsedDate != null
          ? '${parsedDate.day.toString().padLeft(2, '0')} ${_monthShort(parsedDate.month)} ${parsedDate.year}'
          : (dateStr.isEmpty ? '—' : dateStr);
      return AccountingEntry(
        id: toStr(row['id']),
        title: title,
        category: category,
        entryType: 'Expense',
        amount: amount,
        paymentMode: toStr(row['payment_mode'], 'Bank/Cash'),
        date: displayDate,
        notes: toStr(row['notes']),
      );
    }).toList();

    final incomes = results[5].rows.map((row) {
      final date =
          parseDate(row['date'] ?? row['income_date'] ?? row['created_at']) ??
          DateTime.now();
      return IncomeRecord(
        id: toStr(row['id']),
        sourceName: toStr(row['source'], toStr(row['source_name'], 'Income')),
        amount: toDouble(row['amount']),
        category: toStr(row['category'], 'Income'),
        date: date,
        paymentMode: toStr(row['payment_mode'], 'Bank/Cash'),
        notes: row['notes']?.toString(),
        accountKey: row['account_id']?.toString(),
      );
    }).toList();

    final String? partialErrorMessage = firstError is ApiException
        ? firstError.message
        : (firstError != null
              ? 'Some report sections could not be loaded.'
              : null);

    return BooksReportsData(
      accounts: results[0].rows,
      budgets: results[1].rows,
      debts: results[2].rows,
      savings: results[3].rows,
      expenses: expenses,
      incomes: incomes,
      transactions: results[6].rows,
      plannedPayments: results[7].rows,
      investments: results[8].rows,
      properties: const [],
      taxes: results[9].rows,
      goals: results[10].rows,
      renewals: const [],
      purchases: results[11].rows,
      splitExpenses: results[12].rows,
      peopleTransactions: results[13].rows,
      failedEndpoints: failedEndpoints,
      errorMessage: partialErrorMessage,
    );
  }

  static String _monthShort(int m) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    if (m < 1 || m > 12) return '';
    return months[m - 1];
  }
}
