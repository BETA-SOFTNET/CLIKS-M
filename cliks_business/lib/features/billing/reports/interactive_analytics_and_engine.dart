import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/localization/l10n_ext.dart';
import '../../../core/theme/app_colors.dart';
import '../../dashboard/analytics/dashboard_analytics_aggregator.dart';
import 'reports_aggregator.dart';

/// Middle **Interactive Analytics** section (`Income vs Expense`, `Category Breakdown`, `Monthly Savings Growth`).
class InteractiveAnalyticsCard extends StatelessWidget {
  final ReportsViewSnapshot snapshot;

  const InteractiveAnalyticsCard({super.key, required this.snapshot});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.025),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                LucideIcons.trendingUp,
                size: 17,
                color: Color(0xFF7C3AED),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  Localizations.of<AppLocalizations>(
                        context,
                        AppLocalizations,
                      )?.reportInteractiveAnalytics ??
                      'Interactive Analytics',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: AppColors.darkText,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          LayoutBuilder(
            builder: (context, constraints) {
              final stack = constraints.maxWidth < 700;
              final left = _IncomeVsExpenseMiniPanel(
                income: snapshot.analyticsTotalIncome,
                expense: snapshot.analyticsTotalExpense,
              );
              final right = _CategoryBreakdownMiniPanel(
                items: snapshot.categoryBreakdown,
              );

              if (stack) {
                return Column(
                  children: [left, const SizedBox(height: 14), right],
                );
              }
              return IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(child: left),
                    const SizedBox(width: 14),
                    Expanded(child: right),
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: 14),
          _MonthlySavingsGrowthPanel(months: snapshot.savingsGrowthMonths),
        ],
      ),
    );
  }
}

class _IncomeVsExpenseMiniPanel extends StatelessWidget {
  final double income;
  final double expense;

  const _IncomeVsExpenseMiniPanel({
    required this.income,
    required this.expense,
  });

  @override
  Widget build(BuildContext context) {
    final maxVal = math.max(1.0, math.max(income, expense));
    final incHeight = income > 0
        ? math.max(10.0, (income / maxVal) * 90.0)
        : 4.0;
    final expHeight = expense > 0
        ? math.max(10.0, (expense / maxVal) * 90.0)
        : 4.0;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                LucideIcons.barChart2,
                size: 14.5,
                color: AppColors.secondaryText,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  Localizations.of<AppLocalizations>(
                        context,
                        AppLocalizations,
                      )?.reportIncomeVsExpenseTitle ??
                      'Income vs Expense',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: AppColors.darkText,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              _barColumn(
                label:
                    Localizations.of<AppLocalizations>(
                      context,
                      AppLocalizations,
                    )?.navIncome ??
                    'Income',
                valueText: formatInrCurrency(income),
                height: incHeight,
                color: const Color(0xFF059669),
              ),
              _barColumn(
                label:
                    Localizations.of<AppLocalizations>(
                      context,
                      AppLocalizations,
                    )?.navExpense ??
                    'Expense',
                valueText: formatInrCurrency(expense),
                height: expHeight,
                color: const Color(0xFFEF4444),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _barColumn({
    required String label,
    required String valueText,
    required double height,
    required Color color,
  }) {
    return Flexible(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: 94,
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                width: 44,
                height: height,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(6),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11.5,
              color: AppColors.secondaryText,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            valueText,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w800,
              color: AppColors.darkText,
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryBreakdownMiniPanel extends StatelessWidget {
  final List<ReportCategoryItem> items;

  const _CategoryBreakdownMiniPanel({required this.items});

  @override
  Widget build(BuildContext context) {
    final visible = items.take(4).toList();
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                LucideIcons.pieChart,
                size: 14.5,
                color: AppColors.secondaryText,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  Localizations.of<AppLocalizations>(
                        context,
                        AppLocalizations,
                      )?.reportCategoryBreakdown ??
                      'Category Breakdown',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: AppColors.darkText,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (visible.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Text(
                Localizations.of<AppLocalizations>(
                      context,
                      AppLocalizations,
                    )?.reportNoCatEntriesYear ??
                    'No category entries recorded for selected year.',
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.secondaryText,
                ),
              ),
            )
          else
            ...visible.map((slice) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  color: slice.color,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Flexible(
                                child: Text(
                                  slice.category,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.darkText,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '${formatInrCurrency(slice.amount)} (${slice.percentage.round()}%)',
                          style: const TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: AppColors.darkText,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(5),
                      child: LinearProgressIndicator(
                        value: (slice.percentage / 100.0).clamp(0.0, 1.0),
                        minHeight: 6,
                        backgroundColor: const Color(0xFFF1F5F9),
                        valueColor: AlwaysStoppedAnimation<Color>(slice.color),
                      ),
                    ),
                  ],
                ),
              );
            }),
        ],
      ),
    );
  }
}

class _MonthlySavingsGrowthPanel extends StatelessWidget {
  final List<ReportMonthlyBucket> months;

  const _MonthlySavingsGrowthPanel({required this.months});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                LucideIcons.activity,
                size: 14.5,
                color: AppColors.secondaryText,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  Localizations.of<AppLocalizations>(
                        context,
                        AppLocalizations,
                      )?.reportMonthlySavingsGrowth ??
                      'Monthly Savings Growth',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: AppColors.darkText,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (months.isEmpty)
            Text(
              Localizations.of<AppLocalizations>(
                    context,
                    AppLocalizations,
                  )?.reportNoMonthlyRecordsYear ??
                  'No monthly inflow or expense records found for selected year.',
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.secondaryText,
              ),
            )
          else
            LayoutBuilder(
              builder: (context, constraints) {
                final w = constraints.maxWidth;
                final cols = w >= 680 ? math.min(3, months.length) : 1;
                const spacing = 12.0;
                final tileW = (w - spacing * (cols - 1)) / cols;

                return Wrap(
                  spacing: spacing,
                  runSpacing: spacing,
                  children: months.map((m) {
                    final net = m.netSavings;
                    final positive = net >= 0;
                    return Container(
                      width: tileW,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Column(
                        children: [
                          Text(
                            m.label.toUpperCase(),
                            style: const TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w700,
                              color: AppColors.secondaryText,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            formatInrCurrency(net, showPositiveSign: true),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w800,
                              color: positive
                                  ? const Color(0xFF059669)
                                  : const Color(0xFFEF4444),
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                );
              },
            ),
        ],
      ),
    );
  }
}

/// Bottom **Reports Engine** card with statement period selector, 4 summary boxes,
/// dynamic transaction preview / empty timeframe notice, and local Export actions.
class ReportsEngineCard extends StatelessWidget {
  final ReportsViewSnapshot snapshot;
  final List<int> availableYears;
  final ValueChanged<ReportStatementType> onStatementTypeChanged;
  final ValueChanged<int> onMonthChanged;
  final ValueChanged<int> onQuarterChanged;
  final ValueChanged<int> onYearChanged;

  const ReportsEngineCard({
    super.key,
    required this.snapshot,
    required this.availableYears,
    required this.onStatementTypeChanged,
    required this.onMonthChanged,
    required this.onQuarterChanged,
    required this.onYearChanged,
  });

  void _openExportDialog(BuildContext context, String mode) {
    final l = Localizations.of<AppLocalizations>(context, AppLocalizations);
    final csv = snapshot.toCsvString(l10n: l);
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            const Icon(
              LucideIcons.fileSpreadsheet,
              size: 18,
              color: AppColors.primaryGreen,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                '$mode — ${snapshot.statementPeriodLabel}',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
        content: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 460, maxHeight: 320),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  l?.reportLocalPreviewNote ??
                      'Generated locally from CLIKS Books records (UI-only export preview).',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.secondaryText,
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: SelectableText(
                    csv,
                    style: const TextStyle(
                      fontSize: 11.5,
                      fontFamily: 'monospace',
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Clipboard.setData(ClipboardData(text: csv));
              Navigator.of(ctx).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    l?.reportSummaryCopied(mode) ??
                        '$mode summary copied to clipboard.',
                  ),
                  behavior: SnackBarBehavior.floating,
                  backgroundColor: AppColors.primaryGreen,
                ),
              );
            },
            child: Text(l?.reportCopySummary ?? 'Copy Summary'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(ctx).pop(),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryGreen,
              foregroundColor: Colors.white,
            ),
            child: Text(l?.actionClose ?? 'Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = Localizations.of<AppLocalizations>(context, AppLocalizations);
    final summaryHeading = switch (snapshot.statementType) {
      ReportStatementType.monthly =>
        l?.reportMonthlyStmtSummary ?? 'Monthly Statement Summary',
      ReportStatementType.quarterly =>
        l?.reportQuarterlyStmtSummary ?? 'Quarterly Statement Summary',
      ReportStatementType.annual =>
        l?.reportAnnualStmtSummary ?? 'Annual Statement Summary',
    };

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.025),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              final narrow = constraints.maxWidth < 560;
              final titleWidget = Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    LucideIcons.fileText,
                    size: 17,
                    color: Color(0xFF7C3AED),
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      l?.reportReportsEngine ?? 'Reports Engine',
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: AppColors.darkText,
                      ),
                    ),
                  ),
                ],
              );

              final pickers = Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _greenPillDropdown<ReportStatementType>(
                    value: snapshot.statementType,
                    items: ReportStatementType.values
                        .map(
                          (t) => DropdownMenuItem<ReportStatementType>(
                            value: t,
                            child: Text(switch (t) {
                              ReportStatementType.monthly =>
                                l?.reportMonthlyReport ?? t.label,
                              ReportStatementType.quarterly =>
                                l?.reportQuarterlyReport ?? t.label,
                              ReportStatementType.annual =>
                                l?.reportAnnualReport ?? t.label,
                            }),
                          ),
                        )
                        .toList(),
                    onChanged: onStatementTypeChanged,
                  ),
                  if (snapshot.statementType == ReportStatementType.monthly)
                    _neutralDropdown<int>(
                      value: snapshot.statementMonth,
                      items: List.generate(
                        12,
                        (i) => DropdownMenuItem<int>(
                          value: i + 1,
                          child: Text(ReportsAggregator.monthShortNames[i]),
                        ),
                      ),
                      onChanged: onMonthChanged,
                    ),
                  if (snapshot.statementType == ReportStatementType.quarterly)
                    _neutralDropdown<int>(
                      value: snapshot.statementQuarter,
                      items: const [1, 2, 3, 4]
                          .map(
                            (q) => DropdownMenuItem<int>(
                              value: q,
                              child: Text('Q$q'),
                            ),
                          )
                          .toList(),
                      onChanged: onQuarterChanged,
                    ),
                  _neutralDropdown<int>(
                    value: snapshot.statementYear,
                    items: availableYears
                        .map(
                          (y) => DropdownMenuItem<int>(
                            value: y,
                            child: Text('$y'),
                          ),
                        )
                        .toList(),
                    onChanged: onYearChanged,
                  ),
                ],
              );

              if (narrow) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [titleWidget, const SizedBox(height: 10), pickers],
                );
              }
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [titleWidget, pickers],
              );
            },
          ),
          const SizedBox(height: 16),

          // Inner Statement Summary box
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: const Color(0xFFFDFEFE),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 10,
                  runSpacing: 6,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          summaryHeading,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: AppColors.darkText,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              LucideIcons.calendar,
                              size: 12.5,
                              color: AppColors.secondaryText,
                            ),
                            const SizedBox(width: 5),
                            Flexible(
                              child: Text(
                                snapshot.statementPeriodLabel,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.secondaryText,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Text(
                      l?.reportGeneratedDynamic ??
                          'Generated dynamically via CLIKS Books',
                      style: const TextStyle(
                        fontSize: 11.5,
                        color: AppColors.secondaryText,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // 4 Summary boxes
                LayoutBuilder(
                  builder: (context, constraints) {
                    final w = constraints.maxWidth;
                    final int cols;
                    if (w >= 760) {
                      cols = 4;
                    } else if (w >= 440) {
                      cols = 2;
                    } else {
                      cols = 1;
                    }
                    const spacing = 12.0;
                    final itemW = (w - spacing * (cols - 1)) / cols;

                    final boxes = [
                      _summaryBox(
                        label: l?.reportIncomeSummaryUpper ?? 'INCOME SUMMARY',
                        value: formatInrCurrency(snapshot.statementIncome),
                        color: const Color(0xFF059669),
                      ),
                      _summaryBox(
                        label:
                            l?.reportExpenseSummaryUpper ?? 'EXPENSE SUMMARY',
                        value: formatInrCurrency(snapshot.statementExpense),
                        color: const Color(0xFFEF4444),
                      ),
                      _summaryBox(
                        label:
                            l?.reportSavingsSummaryUpper ?? 'SAVINGS SUMMARY',
                        value: formatInrCurrency(snapshot.statementSavings),
                        color: const Color(0xFF7C3AED),
                      ),
                      _summaryBox(
                        label: l?.reportBudgetSummaryUpper ?? 'BUDGET SUMMARY',
                        value: formatInrCurrency(snapshot.statementBudget),
                        color: AppColors.darkText,
                      ),
                    ];

                    return Wrap(
                      spacing: spacing,
                      runSpacing: spacing,
                      children: boxes
                          .map((b) => SizedBox(width: itemW, child: b))
                          .toList(),
                    );
                  },
                ),
                const SizedBox(height: 18),

                if (snapshot.statementTransactions.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: Center(
                      child: Text(
                        l?.reportNoTxnHistory ??
                            'No transaction history found for selected timeframe.',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 12.5,
                          color: AppColors.secondaryText,
                        ),
                      ),
                    ),
                  )
                else
                  Column(
                    children: snapshot.statementTransactions.take(6).map((tx) {
                      final d =
                          '${tx.date.day.toString().padLeft(2, '0')}-${tx.date.month.toString().padLeft(2, '0')}-${tx.date.year}';
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                        margin: const EdgeInsets.only(bottom: 6),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF8FAFC),
                          borderRadius: BorderRadius.circular(9),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    tx.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.darkText,
                                    ),
                                  ),
                                  Text(
                                    '${tx.category} · $d · ${tx.paymentMode}',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: AppColors.secondaryText,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '${tx.isIncome ? '+' : '-'}${formatInrCurrency(tx.amount)}',
                              style: TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w800,
                                color: tx.isIncome
                                    ? const Color(0xFF059669)
                                    : const Color(0xFFEF4444),
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Export action buttons
          Align(
            alignment: Alignment.centerRight,
            child: Wrap(
              spacing: 10,
              runSpacing: 10,
              alignment: WrapAlignment.end,
              children: [
                OutlinedButton.icon(
                  onPressed: () => _openExportDialog(
                    context,
                    l?.reportExportCsv ?? 'Export CSV',
                  ),
                  icon: const Icon(LucideIcons.download, size: 14),
                  label: Text(
                    l?.reportExportCsv ?? 'Export CSV',
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.darkText,
                    side: const BorderSide(color: AppColors.border),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 11,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                OutlinedButton.icon(
                  onPressed: () => _openExportDialog(
                    context,
                    l?.reportExportExcel ?? 'Export Excel',
                  ),
                  icon: const Icon(LucideIcons.download, size: 14),
                  label: Text(
                    l?.reportExportExcel ?? 'Export Excel',
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.darkText,
                    side: const BorderSide(color: AppColors.border),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 11,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: () => _openExportDialog(
                    context,
                    l?.reportExportPdfPrint ?? 'Export PDF / Print',
                  ),
                  icon: const Icon(LucideIcons.printer, size: 14),
                  label: Text(
                    l?.reportExportPdfPrint ?? 'Export PDF / Print',
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryGreen,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 11,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _summaryBox({
    required String label,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(11),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
              color: AppColors.secondaryText,
              letterSpacing: 0.3,
            ),
          ),
          const SizedBox(height: 6),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w800,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _greenPillDropdown<T>({
    required T value,
    required List<DropdownMenuItem<T>> items,
    required ValueChanged<T> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 2),
      decoration: BoxDecoration(
        color: const Color(0xFFECFDF5),
        borderRadius: BorderRadius.circular(9),
        border: Border.all(
          color: AppColors.primaryGreen.withValues(alpha: 0.28),
        ),
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerLeft,
        child: DropdownButtonHideUnderline(
          child: DropdownButton<T>(
            value: value,
            isDense: true,
            icon: const Icon(
              LucideIcons.chevronDown,
              size: 14,
              color: AppColors.primaryGreen,
            ),
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: AppColors.primaryGreen,
            ),
            items: items,
            onChanged: (v) {
              if (v != null) onChanged(v);
            },
          ),
        ),
      ),
    );
  }

  Widget _neutralDropdown<T>({
    required T value,
    required List<DropdownMenuItem<T>> items,
    required ValueChanged<T> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(9),
        border: Border.all(color: AppColors.border),
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerLeft,
        child: DropdownButtonHideUnderline(
          child: DropdownButton<T>(
            value: value,
            isDense: true,
            icon: const Icon(
              LucideIcons.chevronDown,
              size: 14,
              color: AppColors.secondaryText,
            ),
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.darkText,
            ),
            items: items,
            onChanged: (v) {
              if (v != null) onChanged(v);
            },
          ),
        ),
      ),
    );
  }
}
