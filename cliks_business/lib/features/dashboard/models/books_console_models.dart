import 'package:flutter/material.dart';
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
}

/// Series visibility filter for the Income vs Expense chart.
enum InsightSeriesFilter {
  incomeAndExpenses('Income and expenses'),
  incomeOnly('Income only'),
  expensesOnly('Expenses only');

  const InsightSeriesFilter(this.label);
  final String label;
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

/// Complete immutable dashboard payload returned by [BooksConsoleRepository].
@immutable
class BooksConsoleDashboardData {
  final BooksConsoleTimeframe timeframe;
  final int selectedYear;
  final BooksConsoleKpis kpis;
  final List<MonthlyIncomeExpensePoint> monthlySeries;
  final bool hasTransactionsForYear;
  final FundSegregationSummary fundSegregation;

  const BooksConsoleDashboardData({
    required this.timeframe,
    required this.selectedYear,
    required this.kpis,
    required this.monthlySeries,
    required this.hasTransactionsForYear,
    required this.fundSegregation,
  });
}
