import 'package:flutter/material.dart';

import '../../../core/localization/l10n_ext.dart';
import '../../../data/income_provider.dart';
import '../../dashboard/analytics/dashboard_analytics_aggregator.dart';
import '../providers/accounting_provider.dart';

/// Series filter options in the **Finance Analytics** header.
enum FinanceAnalyticsFilter {
  incomeAndExpenses('Income and expenses'),
  incomeOnly('Income only'),
  expensesOnly('Expenses only');

  final String label;

  const FinanceAnalyticsFilter(this.label);
}

/// Timeframe granularity supported by **Reports Engine**.
enum ReportStatementType {
  monthly('Monthly Report'),
  quarterly('Quarterly Report'),
  annual('Annual Report');

  final String label;

  const ReportStatementType(this.label);
}

/// Single monthly data bucket across `Jan`..`Dec` for a selected year.
class ReportMonthlyBucket {
  final int month;
  final String label;
  final double income;
  final double expense;

  const ReportMonthlyBucket({
    required this.month,
    required this.label,
    required this.income,
    required this.expense,
  });

  double get netSavings => income - expense;

  bool get hasActivity => income > 0 || expense > 0;
}

/// Category spend/inflow slice rendered in **Interactive Analytics -> Category Breakdown**.
class ReportCategoryItem {
  final String category;
  final double amount;
  final double percentage;
  final Color color;

  const ReportCategoryItem({
    required this.category,
    required this.amount,
    required this.percentage,
    required this.color,
  });
}

/// Unified transaction row shown inside **Reports Engine** when data matches.
class ReportStatementTransaction {
  final String title;
  final String category;
  final String paymentMode;
  final DateTime date;
  final double amount;
  final bool isIncome;

  const ReportStatementTransaction({
    required this.title,
    required this.category,
    required this.paymentMode,
    required this.date,
    required this.amount,
    required this.isIncome,
  });
}

/// Aggregated snapshot driving the **Finance Analytics**, **Interactive Analytics**,
/// and **Reports Engine** cards on the Books Reports page.
class ReportsViewSnapshot {
  final int analyticsYear;
  final FinanceAnalyticsFilter analyticsFilter;
  final List<ReportMonthlyBucket> monthlyBuckets;
  final double analyticsTotalIncome;
  final double analyticsTotalExpense;
  final List<ReportCategoryItem> categoryBreakdown;
  final List<ReportMonthlyBucket> savingsGrowthMonths;

  final ReportStatementType statementType;
  final int statementMonth;
  final int statementQuarter;
  final int statementYear;
  final String statementPeriodLabel;
  final double statementIncome;
  final double statementExpense;
  final double statementSavings;
  final double statementBudget;
  final List<ReportStatementTransaction> statementTransactions;

  const ReportsViewSnapshot({
    required this.analyticsYear,
    required this.analyticsFilter,
    required this.monthlyBuckets,
    required this.analyticsTotalIncome,
    required this.analyticsTotalExpense,
    required this.categoryBreakdown,
    required this.savingsGrowthMonths,
    required this.statementType,
    required this.statementMonth,
    required this.statementQuarter,
    required this.statementYear,
    required this.statementPeriodLabel,
    required this.statementIncome,
    required this.statementExpense,
    required this.statementSavings,
    required this.statementBudget,
    required this.statementTransactions,
  });

  /// Builds a clean CSV representation of the current **Reports Engine** statement.
  String toCsvString({AppLocalizations? l10n}) {
    final stmtLabel = l10n?.reportCsvBooksStatement ?? 'CLIKS Books Statement';
    final incSumLabel = l10n?.reportCsvIncomeSummary ?? 'Income Summary';
    final expSumLabel = l10n?.reportCsvExpenseSummary ?? 'Expense Summary';
    final savSumLabel = l10n?.reportCsvSavingsSummary ?? 'Savings Summary';
    final budSumLabel = l10n?.reportCsvBudgetSummary ?? 'Budget Summary';
    final dateCol = l10n?.incomeFieldDate ?? 'Date';
    final typeCol = l10n?.reportColType ?? 'Type';
    final titleCol = l10n?.reportCsvColTitle ?? 'Title';
    final catCol = l10n?.incomeCategoryLabel ?? 'Category';
    final modeCol = l10n?.reportCsvColPaymentMode ?? 'Payment Mode';
    final amtCol = l10n?.reportCsvColAmountInr ?? 'Amount (INR)';
    final incType = l10n?.navIncome ?? 'Income';
    final expType = l10n?.navExpense ?? 'Expense';

    final buf = StringBuffer()
      ..writeln('$stmtLabel,$statementPeriodLabel')
      ..writeln('$incSumLabel,${statementIncome.toStringAsFixed(2)}')
      ..writeln('$expSumLabel,${statementExpense.toStringAsFixed(2)}')
      ..writeln('$savSumLabel,${statementSavings.toStringAsFixed(2)}')
      ..writeln('$budSumLabel,${statementBudget.toStringAsFixed(2)}')
      ..writeln('')
      ..writeln('$dateCol,$typeCol,$titleCol,$catCol,$modeCol,$amtCol');

    for (final tx in statementTransactions) {
      final d =
          '${tx.date.day.toString().padLeft(2, '0')}-${tx.date.month.toString().padLeft(2, '0')}-${tx.date.year}';
      final type = tx.isIncome ? incType : expType;
      final safeTitle = _csvCell(tx.title);
      final safeCat = _csvCell(tx.category);
      final safeMode = _csvCell(tx.paymentMode);
      buf.writeln(
        '$d,$type,$safeTitle,$safeCat,$safeMode,${tx.amount.toStringAsFixed(2)}',
      );
    }
    return buf.toString();
  }

  static String _csvCell(String raw) {
    final clean = raw.replaceAll('"', '""');
    return '"$clean"';
  }
}

/// Pure local aggregator combining existing Books state providers without network calls.
class ReportsAggregator {
  ReportsAggregator._();

  static const List<String> monthShortNames = [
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

  static const List<Color> _palette = [
    Color(0xFF7C3AED),
    Color(0xFF059669),
    Color(0xFF2563EB),
    Color(0xFFD97706),
    Color(0xFF0D9488),
    Color(0xFFE11D48),
  ];

  static ReportsViewSnapshot aggregate({
    required List<IncomeRecord> incomeRecords,
    required List<AccountingEntry> accountingEntries,
    required List<Map<String, dynamic>> rawBudgets,
    required int analyticsYear,
    required FinanceAnalyticsFilter analyticsFilter,
    required ReportStatementType statementType,
    required int statementMonth,
    required int statementQuarter,
    required int statementYear,
  }) {
    final allTx = _normalizeTransactions(incomeRecords, accountingEntries);

    final monthlyIncome = List<double>.filled(12, 0.0);
    final monthlyExpense = List<double>.filled(12, 0.0);
    final categoryTotals = <String, double>{};

    double yearIncome = 0.0;
    double yearExpense = 0.0;

    for (final tx in allTx) {
      if (tx.date.year != analyticsYear) continue;
      final idx = tx.date.month - 1;
      if (tx.isIncome) {
        monthlyIncome[idx] += tx.amount;
        yearIncome += tx.amount;
        if (analyticsFilter == FinanceAnalyticsFilter.incomeOnly) {
          categoryTotals[tx.category] =
              (categoryTotals[tx.category] ?? 0.0) + tx.amount;
        }
      } else {
        monthlyExpense[idx] += tx.amount;
        yearExpense += tx.amount;
        if (analyticsFilter != FinanceAnalyticsFilter.incomeOnly) {
          categoryTotals[tx.category] =
              (categoryTotals[tx.category] ?? 0.0) + tx.amount;
        }
      }
    }

    final buckets = List<ReportMonthlyBucket>.generate(12, (i) {
      return ReportMonthlyBucket(
        month: i + 1,
        label: monthShortNames[i],
        income: monthlyIncome[i],
        expense: monthlyExpense[i],
      );
    });

    final totalCategoryAmount = categoryTotals.values.fold<double>(
      0.0,
      (sum, v) => sum + v,
    );
    final sortedCategories = categoryTotals.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    final categorySlices = <ReportCategoryItem>[];
    for (int i = 0; i < sortedCategories.length; i++) {
      final e = sortedCategories[i];
      categorySlices.add(
        ReportCategoryItem(
          category: e.key,
          amount: e.value,
          percentage: totalCategoryAmount > 0
              ? (e.value / totalCategoryAmount) * 100.0
              : 0.0,
          color: _palette[i % _palette.length],
        ),
      );
    }

    final activeSavingsMonths = buckets.where((b) => b.hasActivity).toList();

    // Reports Engine Statement Filtering
    final matchingStatementTx = allTx.where((tx) {
      if (tx.date.year != statementYear) return false;
      switch (statementType) {
        case ReportStatementType.monthly:
          return tx.date.month == statementMonth;
        case ReportStatementType.quarterly:
          final q = ((tx.date.month - 1) ~/ 3) + 1;
          return q == statementQuarter;
        case ReportStatementType.annual:
          return true;
      }
    }).toList();

    double stmtIncome = 0.0;
    double stmtExpense = 0.0;
    for (final tx in matchingStatementTx) {
      if (tx.isIncome) {
        stmtIncome += tx.amount;
      } else {
        stmtExpense += tx.amount;
      }
    }
    final stmtSavings = stmtIncome - stmtExpense;

    final totalBudget = rawBudgets.fold<double>(0.0, (sum, row) {
      final parsed = parseInrString(row['limit']);
      return sum + (parsed ?? 0.0);
    });

    final periodLabel = switch (statementType) {
      ReportStatementType.monthly =>
        '${monthShortNames[statementMonth - 1]} $statementYear',
      ReportStatementType.quarterly => 'Q$statementQuarter $statementYear',
      ReportStatementType.annual => 'Year $statementYear',
    };

    return ReportsViewSnapshot(
      analyticsYear: analyticsYear,
      analyticsFilter: analyticsFilter,
      monthlyBuckets: buckets,
      analyticsTotalIncome: yearIncome,
      analyticsTotalExpense: yearExpense,
      categoryBreakdown: categorySlices,
      savingsGrowthMonths: activeSavingsMonths,
      statementType: statementType,
      statementMonth: statementMonth,
      statementQuarter: statementQuarter,
      statementYear: statementYear,
      statementPeriodLabel: periodLabel,
      statementIncome: stmtIncome,
      statementExpense: stmtExpense,
      statementSavings: stmtSavings,
      statementBudget: matchingStatementTx.isEmpty ? 0.0 : totalBudget,
      statementTransactions: matchingStatementTx,
    );
  }

  static List<ReportStatementTransaction> _normalizeTransactions(
    List<IncomeRecord> incomeRecords,
    List<AccountingEntry> accountingEntries,
  ) {
    final result = <ReportStatementTransaction>[];

    for (final inc in incomeRecords) {
      result.add(
        ReportStatementTransaction(
          title: inc.sourceName,
          category: inc.category.trim().isEmpty ? 'Income' : inc.category,
          paymentMode: inc.paymentMode,
          date: DateTime(inc.date.year, inc.date.month, inc.date.day),
          amount: inc.amount,
          isIncome: true,
        ),
      );
    }

    for (final entry in accountingEntries) {
      final lowerType = entry.entryType.trim().toLowerCase();
      final isIncome = lowerType.contains('income');
      final isExpense = lowerType.contains('expense');
      if (!isIncome && !isExpense) continue;

      final parsedDate = parseDashboardDate(entry.date);
      if (parsedDate == null) continue;

      result.add(
        ReportStatementTransaction(
          title: entry.title,
          category: entry.category.trim().isEmpty ? 'Other' : entry.category,
          paymentMode: entry.paymentMode,
          date: parsedDate,
          amount: entry.amount,
          isIncome: isIncome,
        ),
      );
    }

    result.sort((a, b) => b.date.compareTo(a.date));
    return result;
  }
}
