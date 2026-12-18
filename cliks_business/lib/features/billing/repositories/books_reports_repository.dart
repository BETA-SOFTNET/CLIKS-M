import '../../../core/network/api_client.dart';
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
  });

  const BooksReportsData.empty() : this();
}

/// Repository that aggregates `/books` consolidated financial reports in parallel
/// using `ApiClient.requestCliksJson` (`https://api.cliksbusiness.com/api/v1`).
class BooksReportsRepository {
  const BooksReportsRepository();

  static double toDouble(dynamic value, [double fallback = 0.0]) {
    if (value == null) return fallback;
    if (value is num) return value.toDouble();
    return double.tryParse(value.toString().trim()) ?? fallback;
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
    if (iso != null) return iso;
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

  Future<List<Map<String, dynamic>>> _fetchList(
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
        return raw.whereType<Map>().map((m) => Map<String, dynamic>.from(m)).toList();
      }
      if (raw is Map<String, dynamic>) {
        final nested = raw['items'] ?? raw['records'] ?? raw['list'] ?? raw['data'];
        if (nested is List) {
          return nested
              .whereType<Map>()
              .map((m) => Map<String, dynamic>.from(m))
              .toList();
        }
        return [raw];
      }
      return const [];
    } catch (_) {
      return const [];
    }
  }

  Future<BooksReportsData> fetchAll({required String accountKey}) async {
    final normalizedKey = accountKey.trim().toLowerCase();
    if (normalizedKey.isEmpty) {
      return const BooksReportsData.empty();
    }

    final results = await Future.wait<List<Map<String, dynamic>>>([
      _fetchList('/accounts', normalizedKey), // 0
      _fetchList('/budgets', normalizedKey), // 1
      _fetchList('/debts', normalizedKey), // 2
      _fetchList('/savings', normalizedKey), // 3
      _fetchList('/expenses', normalizedKey), // 4
      _fetchList('/income', normalizedKey), // 5
      _fetchList('/transactions', normalizedKey), // 6
      _fetchList('/planned-payments', normalizedKey), // 7
      _fetchList('/investments', normalizedKey), // 8
      _fetchList('/finance-plus/properties', normalizedKey), // 9
      _fetchList('/finance-plus/tax', normalizedKey), // 10
      _fetchList('/finance-plus/goals', normalizedKey), // 11
      _fetchList('/renewals', normalizedKey), // 12
      _fetchList('/purchases', normalizedKey), // 13
      _fetchList('/split-expenses', normalizedKey), // 14
      _fetchList('/people/transactions', normalizedKey), // 15
    ]);

    final expenses = results[4].map((row) {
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

    final incomes = results[5].map((row) {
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

    return BooksReportsData(
      accounts: results[0],
      budgets: results[1],
      debts: results[2],
      savings: results[3],
      expenses: expenses,
      incomes: incomes,
      transactions: results[6],
      plannedPayments: results[7],
      investments: results[8],
      properties: results[9],
      taxes: results[10],
      goals: results[11],
      renewals: results[12],
      purchases: results[13],
      splitExpenses: results[14],
      peopleTransactions: results[15],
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
