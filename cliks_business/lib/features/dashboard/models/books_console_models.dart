import 'package:flutter/material.dart';
import '../../../core/localization/l10n_ext.dart';
import '../../../core/navigation/navigation_provider.dart';

/// Timeframe filters displayed in the Books Console header pill bar.
enum BooksConsoleTimeframe {
  today('Today'),
  thisMonth('This Month'),
  fy2026_27('FY 2026-27'),
  allTime('All Time'),
  calendar('Calendar');

  const BooksConsoleTimeframe(this.label);
  final String label;

  String localizedLabel(AppLocalizations l10n) {
    switch (this) {
      case BooksConsoleTimeframe.today:
        return l10n.incomeDateToday;
      case BooksConsoleTimeframe.thisMonth:
        return l10n.incomeDateThisMonth;
      case BooksConsoleTimeframe.fy2026_27:
        return label;
      case BooksConsoleTimeframe.allTime:
        return l10n.dashAllTime;
      case BooksConsoleTimeframe.calendar:
        return l10n.dashCalendar;
    }
  }
}

/// Series visibility filter for the Income vs Expense chart.
enum InsightSeriesFilter {
  incomeAndExpenses('Income and expenses'),
  incomeOnly('Income only'),
  expensesOnly('Expenses only');

  const InsightSeriesFilter(this.label);
  final String label;

  String localizedLabel(AppLocalizations l10n) {
    switch (this) {
      case InsightSeriesFilter.incomeAndExpenses:
        return l10n.reportIncomeAndExpensesOpt;
      case InsightSeriesFilter.incomeOnly:
        return l10n.reportIncomeOnlyOpt;
      case InsightSeriesFilter.expensesOnly:
        return l10n.reportExpensesOnlyOpt;
    }
  }
}

/// Immutable KPI summary metrics shown in the top 6-card strip.
@immutable
class BooksConsoleKpis {
  final double totalIncome;
  final double totalExpenses;
  final double netBalance;
  final double activeInvestments;
  final int activePeopleCount;
  final int activeSegregationsCount;

  const BooksConsoleKpis({
    required this.totalIncome,
    required this.totalExpenses,
    required this.netBalance,
    required this.activeInvestments,
    required this.activePeopleCount,
    required this.activeSegregationsCount,
  });
}

/// Single monthly data point for the Income vs Expense chart.
@immutable
class MonthlyIncomeExpensePoint {
  final int monthIndex;
  final String monthName;
  final String shortLabel;
  final double income;
  final double expense;

  const MonthlyIncomeExpensePoint({
    required this.monthIndex,
    required this.monthName,
    required this.shortLabel,
    required this.income,
    required this.expense,
  });
}

/// Summary metrics for the Fund Segregation bottom card.
@immutable
class FundSegregationSummary {
  final int activeWalletsCount;
  final double targetSavedAmount;

  const FundSegregationSummary({
    required this.activeWalletsCount,
    required this.targetSavedAmount,
  });
}

/// Quick Action shortcut definition in the Quick Action Center.
@immutable
class DashboardShortcutItem {
  final String id;
  final String label;
  final IconData icon;
  final Color iconColor;
  final Color iconBackground;
  final AppRoute route;

  const DashboardShortcutItem({
    required this.id,
    required this.label,
    required this.icon,
    required this.iconColor,
    required this.iconBackground,
    required this.route,
  });
}

/// Normalized income or expense record used by Financial Analytics Cards.
@immutable
class DashboardTransactionItem {
  final String id;
  final String title;
  final String category;
  final String accountOrMethod;
  final double amount;
  final bool isIncome;
  final DateTime? date;
  final String nature; // 'must', 'need', 'want', 'unclassified'

  const DashboardTransactionItem({
    required this.id,
    required this.title,
    required this.category,
    required this.accountOrMethod,
    required this.amount,
    required this.isIncome,
    required this.date,
    this.nature = 'unclassified',
  });
}

/// Upcoming scheduled payment or renewal item for Upcoming Financial Commitments.
@immutable
class DashboardCommitmentItem {
  final String id;
  final String title;
  final String typeLabel;
  final double amount;
  final DateTime? dueDate;
  final String status;

  const DashboardCommitmentItem({
    required this.id,
    required this.title,
    required this.typeLabel,
    required this.amount,
    required this.dueDate,
    required this.status,
  });
}

/// Complete immutable dashboard payload returned by [BooksConsoleRepository].
@immutable
class BooksConsoleDashboardData {
  final BooksConsoleTimeframe timeframe;
  final int selectedYear;
  final BooksConsoleKpis kpis;
  final List<MonthlyIncomeExpensePoint> monthlySeries;
  final bool hasTransactionsForYear;
  final FundSegregationSummary fundSegregation;
  final double availableAccountBalance;
  final double? monthlyBudgetAmount;
  final List<DashboardTransactionItem> records;
  final List<DashboardCommitmentItem> commitments;

  const BooksConsoleDashboardData({
    required this.timeframe,
    required this.selectedYear,
    required this.kpis,
    required this.monthlySeries,
    required this.hasTransactionsForYear,
    required this.fundSegregation,
    this.availableAccountBalance = 0.0,
    this.monthlyBudgetAmount,
    this.records = const [],
    this.commitments = const [],
  });
}

/// Catalog metadata for the 12 selectable Financial Analytics Cards.
@immutable
class FinancialAnalyticsCardSpec {
  final String id;
  final String title;
  final String description;
  final IconData icon;

  const FinancialAnalyticsCardSpec({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
  });
}
