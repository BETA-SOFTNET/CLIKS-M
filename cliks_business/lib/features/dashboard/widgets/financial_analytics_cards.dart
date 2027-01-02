import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/localization/l10n_ext.dart';
import '../models/books_console_models.dart';

String _localizedCardTitle(AppLocalizations l10n, String id, String fallback) {
  switch (id) {
    case 'financial_overview':
      return l10n.reportPdfFinancialOverview;
    case 'balance_trend':
      return l10n.dashCardBalanceTrend;
    case 'expenses_structure':
      return l10n.dashCardExpensesStructure;
    case 'cash_flow_trend':
      return l10n.dashCardCashFlowTrend;
    case 'expense_category_trend':
      return l10n.dashCardExpCatTrend;
    case 'nature_of_spending':
      return l10n.dashCardNatureOfSpending;
    case 'last_records':
      return l10n.dashCardLastRecords;
    case 'daily_spending_allowance':
      return l10n.dashCardDailyAllowance;
    case 'no_spend_streak':
      return l10n.dashCardNoSpendStreak;
    case 'upcoming_commitments':
      return l10n.dashCardUpcomingCommitments;
    case 'spending_calendar':
      return l10n.dashCardSpendingCalendar;
    case 'savings_rate':
      return l10n.falcLblSavingsRate;
    default:
      return fallback;
  }
}

String _localizedCardDesc(AppLocalizations l10n, String id, String fallback) {
  switch (id) {
    case 'financial_overview':
      return l10n.dashCardFinancialOverviewDesc;
    case 'balance_trend':
      return l10n.dashCardBalanceTrendDesc;
    case 'expenses_structure':
      return l10n.dashCardExpensesStructureDesc;
    case 'cash_flow_trend':
      return l10n.dashCardCashFlowTrendDesc;
    case 'expense_category_trend':
      return l10n.dashCardExpCatTrendDesc;
    case 'nature_of_spending':
      return l10n.dashCardNatureOfSpendingDesc;
    case 'last_records':
      return l10n.dashCardLastRecordsDesc;
    case 'daily_spending_allowance':
      return l10n.dashCardDailyAllowanceDesc;
    case 'no_spend_streak':
      return l10n.dashCardNoSpendStreakDesc;
    case 'upcoming_commitments':
      return l10n.dashCardUpcomingCommitmentsDesc;
    case 'spending_calendar':
      return l10n.dashCardSpendingCalendarDesc;
    case 'savings_rate':
      return l10n.dashCardSavingsRateDesc;
    default:
      return fallback;
  }
}

String _localizedPeriodLabel(AppLocalizations l10n, String period) {
  switch (period) {
    case '7 Days':
      return l10n.dash7Days;
    case '30 Days':
      return l10n.dash30Days;
    case '90 Days':
      return l10n.dash90Days;
    case 'This Month':
      return l10n.incomeDateThisMonth;
    case 'This Year':
      return l10n.incomeDateThisYear;
    case 'All Time':
      return l10n.dashAllTime;
    case 'Monthly':
      return l10n.incomeScheduleMonthly;
    default:
      return period;
  }
}

List<String> _localizedShortDays(AppLocalizations l10n) => [
  l10n.dashDayMon,
  l10n.dashDayTue,
  l10n.dashDayWed,
  l10n.dashDayThu,
  l10n.dashDayFri,
  l10n.dashDaySat,
  l10n.dashDaySun,
];

List<String> _localizedShortMonths(AppLocalizations l10n) => [
  l10n.dashMonthJanShort,
  l10n.dashMonthFebShort,
  l10n.dashMonthMarShort,
  l10n.dashMonthAprShort,
  l10n.dashMonthMayShort,
  l10n.dashMonthJunShort,
  l10n.dashMonthJulShort,
  l10n.dashMonthAugShort,
  l10n.dashMonthSepShort,
  l10n.dashMonthOctShort,
  l10n.dashMonthNovShort,
  l10n.dashMonthDecShort,
];

const List<FinancialAnalyticsCardSpec> kFinancialAnalyticsCatalog = [
  FinancialAnalyticsCardSpec(
    id: 'financial_overview',
    title: 'Financial Overview',
    description:
        'Gauge meters for Balance, Cash Flow, and Spending against your budget.',
    icon: LucideIcons.gauge,
  ),
  FinancialAnalyticsCardSpec(
    id: 'balance_trend',
    title: 'Balance Trend',
    description:
        'Account balance trend over time with previous period comparison.',
    icon: LucideIcons.trendingUp,
  ),
  FinancialAnalyticsCardSpec(
    id: 'expenses_structure',
    title: 'Expenses Structure',
    description:
        'Donut breakdown of total expenses across categories and percentages.',
    icon: LucideIcons.pieChart,
  ),
  FinancialAnalyticsCardSpec(
    id: 'cash_flow_trend',
    title: 'Cash Flow Trend',
    description:
        'Combined bar & line chart comparing income, expenses, and net cash flow.',
    icon: LucideIcons.barChart2,
  ),
  FinancialAnalyticsCardSpec(
    id: 'expense_category_trend',
    title: 'Expense Category Trend',
    description:
        'Stacked bar chart showing date-wise spending across expense categories.',
    icon: LucideIcons.layers,
  ),
  FinancialAnalyticsCardSpec(
    id: 'nature_of_spending',
    title: 'Nature of Spending',
    description:
        'Classify and analyze expenses across Must, Need, and Want.',
    icon: LucideIcons.tag,
  ),
  FinancialAnalyticsCardSpec(
    id: 'last_records',
    title: 'Last Records',
    description:
        'Latest income and expense entries sorted by date and time.',
    icon: LucideIcons.clock,
  ),
  FinancialAnalyticsCardSpec(
    id: 'daily_spending_allowance',
    title: 'Daily Spending Allowance',
    description:
        'Daily budget allowance based on remaining monthly budget and days.',
    icon: LucideIcons.wallet,
  ),
  FinancialAnalyticsCardSpec(
    id: 'no_spend_streak',
    title: 'No-Spend Streak',
    description:
        'Track consecutive days without recorded expenses and weekly progress.',
    icon: LucideIcons.flame,
  ),
  FinancialAnalyticsCardSpec(
    id: 'upcoming_commitments',
    title: 'Upcoming Financial Commitments',
    description:
        'Pending bills, scheduled payments, renewals, and loan/EMI dues.',
    icon: LucideIcons.calendarClock,
  ),
  FinancialAnalyticsCardSpec(
    id: 'spending_calendar',
    title: 'Spending Calendar',
    description:
        'Monthly calendar heatmap showing daily spending intensity and details.',
    icon: LucideIcons.calendarDays,
  ),
  FinancialAnalyticsCardSpec(
    id: 'savings_rate',
    title: 'Savings Rate',
    description:
        'Percentage of income saved during the selected reporting period.',
    icon: LucideIcons.piggyBank,
  ),
];

String _formatCompactInr(double value) {
  final abs = value.abs();
  final sign = value < 0 ? '-' : '';
  if (abs >= 100000) {
    return '$sign₹${(abs / 100000).toStringAsFixed(1)}L';
  }
  if (abs >= 1000) {
    return '$sign₹${(abs / 1000).toStringAsFixed(1)}k';
  }
  return '$sign₹${abs.toStringAsFixed(0)}';
}

/// Modal dialog for selecting any of the 12 Financial Analytics Cards.
class AddFinancialAnalyticsCardsDialog extends StatefulWidget {
  final List<String> alreadyAddedIds;

  const AddFinancialAnalyticsCardsDialog({
    super.key,
    required this.alreadyAddedIds,
  });

  @override
  State<AddFinancialAnalyticsCardsDialog> createState() =>
      _AddFinancialAnalyticsCardsDialogState();
}

class _AddFinancialAnalyticsCardsDialogState
    extends State<AddFinancialAnalyticsCardsDialog> {
  final Set<String> _selectedIds = <String>{};

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.sizeOf(context);
    final isMobile = screen.width < 640;

    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: EdgeInsets.symmetric(
        horizontal: isMobile ? 12 : 24,
        vertical: isMobile ? 16 : 24,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: 980,
          maxHeight: screen.height * 0.9,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Padding(
              padding: EdgeInsets.fromLTRB(
                isMobile ? 16 : 24,
                isMobile ? 16 : 20,
                isMobile ? 16 : 24,
                14,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          context.l10n.dashAddAnalyticsCardsTitle,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF064E3B),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          context.l10n.dashAddAnalyticsCardsSub,
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  InkWell(
                    onTap: () => Navigator.of(context).pop(),
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      child: const Icon(
                        LucideIcons.x,
                        size: 16,
                        color: Color(0xFF475569),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1, color: Color(0xFFE2E8F0)),

            // 12-card grid
            Flexible(
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: EdgeInsets.all(isMobile ? 14 : 22),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final w = constraints.maxWidth;
                    final cols = w >= 840 ? 3 : (w >= 540 ? 2 : 1);
                    const gap = 14.0;
                    final cardW = (w - gap * (cols - 1)) / cols;

                    return Wrap(
                      spacing: gap,
                      runSpacing: gap,
                      children: kFinancialAnalyticsCatalog.map((spec) {
                        final alreadyAdded =
                            widget.alreadyAddedIds.contains(spec.id);
                        final isSelected = _selectedIds.contains(spec.id);

                        return SizedBox(
                          width: cardW,
                          child: InkWell(
                            onTap: alreadyAdded
                                ? null
                                : () {
                                    setState(() {
                                      if (isSelected) {
                                        _selectedIds.remove(spec.id);
                                      } else {
                                        _selectedIds.add(spec.id);
                                      }
                                    });
                                  },
                            borderRadius: BorderRadius.circular(14),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 140),
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? const Color(0xFFF0FDF4)
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: isSelected
                                      ? const Color(0xFF17633D)
                                      : const Color(0xFFE2E8F0),
                                  width: isSelected ? 1.6 : 1.0,
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        width: 28,
                                        height: 28,
                                        decoration: BoxDecoration(
                                          color: const Color(0xFFECFDF5),
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                        child: Icon(
                                          spec.icon,
                                          size: 14,
                                          color: const Color(0xFF15803D),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: Text(
                                          _localizedCardTitle(
                                            context.l10n,
                                            spec.id,
                                            spec.title,
                                          ),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w700,
                                            color: Color(0xFF0F172A),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 6),
                                      if (alreadyAdded)
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 8,
                                            vertical: 3,
                                          ),
                                          decoration: BoxDecoration(
                                            color: const Color(0xFFDCFCE7),
                                            borderRadius:
                                                BorderRadius.circular(20),
                                          ),
                                          child: Text(
                                            context.l10n.dashAlreadyAdded,
                                            style: const TextStyle(
                                              fontSize: 10,
                                              fontWeight: FontWeight.w700,
                                              color: Color(0xFF15803D),
                                            ),
                                          ),
                                        )
                                      else
                                        Container(
                                          width: 20,
                                          height: 20,
                                          decoration: BoxDecoration(
                                            color: isSelected
                                                ? const Color(0xFF17633D)
                                                : Colors.white,
                                            borderRadius:
                                                BorderRadius.circular(6),
                                            border: Border.all(
                                              color: isSelected
                                                  ? const Color(0xFF17633D)
                                                  : const Color(0xFFCBD5E1),
                                            ),
                                          ),
                                          child: isSelected
                                              ? const Icon(
                                                  LucideIcons.check,
                                                  size: 13,
                                                  color: Colors.white,
                                                )
                                              : null,
                                        ),
                                    ],
                                  ),
                                  const SizedBox(height: 10),
                                  Container(
                                    width: double.infinity,
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFF8FAFC),
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(
                                        color: const Color(0xFFE2E8F0),
                                      ),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          context.l10n.dashSamplePreview,
                                          style: const TextStyle(
                                            fontSize: 9,
                                            fontWeight: FontWeight.w700,
                                            color: Color(0xFF94A3B8),
                                            letterSpacing: 0.4,
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        _buildSamplePreview(spec.id),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  Text(
                                    _localizedCardDesc(
                                      context.l10n,
                                      spec.id,
                                      spec.description,
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 11.5,
                                      color: Color(0xFF64748B),
                                      height: 1.35,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    );
                  },
                ),
              ),
            ),

            // Footer
            const Divider(height: 1, color: Color(0xFFE2E8F0)),
            Padding(
              padding: EdgeInsets.fromLTRB(
                isMobile ? 16 : 24,
                12,
                isMobile ? 16 : 24,
                14,
              ),
              child: SizedBox(
                width: double.infinity,
                child: Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 12,
                  runSpacing: 10,
                  children: [
                    Text(
                      context.l10n.dashCardsSelectedCount(_selectedIds.length),
                      style: const TextStyle(
                        fontSize: 12.5,
                        color: Color(0xFF475569),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Wrap(
                      alignment: WrapAlignment.end,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 10,
                      runSpacing: 8,
                      children: [
                        OutlinedButton(
                          onPressed: () => Navigator.of(context).pop(),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: const Color(0xFF334155),
                            side: const BorderSide(color: Color(0xFFE2E8F0)),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 11,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: Text(
                            context.l10n.actionCancel,
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ),
                        ElevatedButton.icon(
                          onPressed: _selectedIds.isEmpty
                              ? null
                              : () => Navigator.of(context)
                                  .pop(_selectedIds.toList()),
                          icon: const Icon(LucideIcons.plus, size: 15),
                          label: Text(
                            context.l10n.dashAddSelectedCards,
                            overflow: TextOverflow.ellipsis,
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF17633D),
                            foregroundColor: Colors.white,
                            disabledBackgroundColor:
                                const Color(0xFF17633D).withValues(alpha: 0.45),
                            disabledForegroundColor: Colors.white,
                            elevation: 0,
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
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSamplePreview(String id) {
    switch (id) {
      case 'financial_overview':
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _ringStat('₹85k', 'Income', const Color(0xFF16A34A)),
            _ringStat('₹52k', 'Expenses', const Color(0xFFDC2626)),
            _ringStat('₹33k', 'Savings', const Color(0xFF2563EB)),
          ],
        );
      case 'balance_trend':
        return const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '₹1,42,500',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800),
                ),
                Text(
                  '+12.4%',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF16A34A),
                  ),
                ),
              ],
            ),
            SizedBox(height: 8),
            SizedBox(
              height: 28,
              width: double.infinity,
              child: CustomPaint(painter: _SparklinePainter(Color(0xFF2563EB))),
            ),
          ],
        );
      case 'expenses_structure':
        return const Row(
          children: [
            SizedBox(
              width: 44,
              height: 44,
              child: CustomPaint(painter: _MiniDonutPainter()),
            ),
            SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _LegendRow(Color(0xFFDC2626), 'Rent', '42%'),
                  _LegendRow(Color(0xFFF59E0B), 'Food', '30%'),
                  _LegendRow(Color(0xFF2563EB), 'Travel', '18%'),
                ],
              ),
            ),
          ],
        );
      case 'cash_flow_trend':
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: const [
            _MiniBarPair(26, 14, 'Sep'),
            _MiniBarPair(24, 18, 'Oct'),
            _MiniBarPair(18, 22, 'Nov'),
            _MiniBarPair(30, 12, 'Dec'),
          ],
        );
      case 'expense_category_trend':
        return const Column(
          children: [
            _StackedBarRow('Sep', 0.45, 0.25, 0.15),
            SizedBox(height: 4),
            _StackedBarRow('Oct', 0.50, 0.20, 0.20),
            SizedBox(height: 4),
            _StackedBarRow('Nov', 0.35, 0.30, 0.15),
          ],
        );
      case 'nature_of_spending':
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: const SizedBox(
                height: 10,
                child: Row(
                  children: [
                    Expanded(flex: 50, child: ColoredBox(color: Color(0xFFDC2626))),
                    Expanded(flex: 32, child: ColoredBox(color: Color(0xFFF59E0B))),
                    Expanded(flex: 18, child: ColoredBox(color: Color(0xFF16A34A))),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Must: 50%  •  Need: 32%  •  Want: 18%',
              style: TextStyle(fontSize: 10, color: Color(0xFF475569)),
            ),
          ],
        );
      case 'last_records':
        return const Column(
          children: [
            _SampleRecordRow('Salary Credit', '+₹85,000', Color(0xFF16A34A)),
            SizedBox(height: 4),
            _SampleRecordRow('Supermarket', '-₹2,450', Color(0xFFDC2626)),
            SizedBox(height: 4),
            _SampleRecordRow('Electricity Bill', '-₹1,820', Color(0xFFDC2626)),
          ],
        );
      case 'daily_spending_allowance':
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '₹1,250 / day',
              style: TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w800,
                color: Color(0xFF0F172A),
              ),
            ),
            const SizedBox(height: 6),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: const LinearProgressIndicator(
                value: 0.56,
                minHeight: 7,
                backgroundColor: Color(0xFFE2E8F0),
                color: Color(0xFF16A34A),
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Budget ₹45k  •  Spent ₹25k',
              style: TextStyle(fontSize: 10, color: Color(0xFF64748B)),
            ),
          ],
        );
      case 'no_spend_streak':
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '4 days streak  •  Best 9 days',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: Color(0xFF15803D),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: ['M', 'T', 'W', 'T', 'F', 'S', 'S']
                  .asMap()
                  .entries
                  .map(
                    (e) => Container(
                      width: 22,
                      height: 22,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: e.key == 1
                            ? const Color(0xFFFEE2E2)
                            : const Color(0xFFDCFCE7),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        e.value,
                        style: TextStyle(
                          fontSize: 9.5,
                          fontWeight: FontWeight.w700,
                          color: e.key == 1
                              ? const Color(0xFFDC2626)
                              : const Color(0xFF15803D),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ],
        );
      case 'upcoming_commitments':
        return const Column(
          children: [
            _SampleRecordRow('Rent Due', '₹18,000', Color(0xFFDC2626)),
            SizedBox(height: 4),
            _SampleRecordRow('Broadband', '₹999', Color(0xFF475569)),
            SizedBox(height: 4),
            _SampleRecordRow('Car EMI', '₹12,400', Color(0xFF475569)),
          ],
        );
      case 'spending_calendar':
        return Wrap(
          spacing: 3,
          runSpacing: 3,
          children: List.generate(
            14,
            (i) => Container(
              width: 14,
              height: 14,
              decoration: BoxDecoration(
                color: i % 4 == 0
                    ? const Color(0xFF15803D)
                    : (i % 3 == 0
                          ? const Color(0xFF86EFAC)
                          : const Color(0xFFDCFCE7)),
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ),
        );
      case 'savings_rate':
      default:
        return const Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: Color(0xFFFEF3C7),
              child: Text(
                '38.8%',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFFB45309),
                ),
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _SampleRecordRow('Income', '₹85,000', Color(0xFF0F172A)),
                  _SampleRecordRow('Net Savings', '₹33,000', Color(0xFF16A34A)),
                ],
              ),
            ),
          ],
        );
    }
  }

  Widget _ringStat(String val, String label, Color color) {
    return Column(
      children: [
        Container(
          width: 38,
          height: 38,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: color, width: 3.5),
          ),
          child: Text(
            val,
            style: TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(fontSize: 9.5, color: Color(0xFF64748B)),
        ),
      ],
    );
  }
}

/// Renders the user's added Financial Analytics Cards under Financial Insights.
class FinancialInsightAddedCardsGrid extends StatefulWidget {
  final List<String> addedCardIds;
  final BooksConsoleDashboardData data;
  final ValueChanged<String> onRemoveCard;

  const FinancialInsightAddedCardsGrid({
    super.key,
    required this.addedCardIds,
    required this.data,
    required this.onRemoveCard,
  });

  @override
  State<FinancialInsightAddedCardsGrid> createState() =>
      _FinancialInsightAddedCardsGridState();
}

class _FinancialInsightAddedCardsGridState
    extends State<FinancialInsightAddedCardsGrid> {
  int _commitmentDaysFilter = 2; // 0: 7D, 1: 15D, 2: 30D
  int _natureFilter = 0; // 0: All, 1: Must, 2: Need, 3: Want, 4: Unclassified
  final Map<String, String> _localNatureOverrides = {};
  final Map<String, String> _cardPeriods = {};
  late DateTime _calendarMonth = DateTime(
    DateTime.now().year,
    DateTime.now().month,
    1,
  );

  static const List<String> _standardPeriods = [
    '7 Days',
    'This Month',
    '30 Days',
    '90 Days',
    'This Year',
    'All Time',
  ];

  static const List<String> _cashFlowPeriods = [
    'Monthly',
    'Quarterly',
    'Yearly',
  ];

  static const List<Color> _catPalette = [
    Color(0xFF15803D),
    Color(0xFF2563EB),
    Color(0xFFF59E0B),
    Color(0xFFDC2626),
    Color(0xFF7C3AED),
  ];

  static const List<String> _monthNames = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  static const List<String> _shortMonths = [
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

  static const List<String> _shortDays = [
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun',
  ];

  String _formatDateShort(DateTime? dt) {
    if (dt == null) return '—';
    final d = dt.day.toString().padLeft(2, '0');
    final m = _shortMonths[dt.month - 1];
    return '$d $m';
  }

  String _formatIsoDate(DateTime? dt) {
    if (dt == null) return '—';
    final m = dt.month.toString().padLeft(2, '0');
    final d = dt.day.toString().padLeft(2, '0');
    return '${dt.year}-$m-$d';
  }

  String _effectiveNature(DashboardTransactionItem item) {
    return _localNatureOverrides[item.id] ?? item.nature;
  }

  String _formatInrWhole(double v) {
    final neg = v < 0;
    final abs = v.abs().round();
    final s = abs.toString();
    final buf = StringBuffer();
    if (s.length <= 3) {
      buf.write(s);
    } else {
      final last3 = s.substring(s.length - 3);
      var rest = s.substring(0, s.length - 3);
      final parts = <String>[];
      while (rest.length > 2) {
        parts.insert(0, rest.substring(rest.length - 2));
        rest = rest.substring(0, rest.length - 2);
      }
      if (rest.isNotEmpty) parts.insert(0, rest);
      buf.write('${parts.join(',')},$last3');
    }
    return '${neg ? '-' : ''}₹$buf';
  }

  @override
  Widget build(BuildContext context) {
    if (widget.addedCardIds.isEmpty) return const SizedBox.shrink();

    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final cols = w >= 760 ? 2 : 1;
        const gap = 14.0;
        final cardW = (w - gap * (cols - 1)) / cols;

        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: widget.addedCardIds.map((id) {
            final spec = kFinancialAnalyticsCatalog.firstWhere(
              (c) => c.id == id,
              orElse: () => kFinancialAnalyticsCatalog.first,
            );
            return SizedBox(
              width: cardW,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          LucideIcons.gripVertical,
                          size: 14,
                          color: Color(0xFF94A3B8),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          width: 28,
                          height: 28,
                          decoration: BoxDecoration(
                            color: const Color(0xFFECFDF5),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(
                            spec.icon,
                            size: 14,
                            color: const Color(0xFF15803D),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            _localizedCardTitle(
                              context.l10n,
                              spec.id,
                              spec.title,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF064E3B),
                            ),
                          ),
                        ),
                        if (_periodTagFor(id) case final tag?) ...[
                          PopupMenuButton<String>(
                            tooltip: context.l10n.dashSelectPeriod,
                            padding: EdgeInsets.zero,
                            offset: const Offset(0, 30),
                            color: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                              side: const BorderSide(color: Color(0xFFE2E8F0)),
                            ),
                            onSelected: (val) =>
                                setState(() => _cardPeriods[id] = val),
                            itemBuilder: (ctx) => _periodOptionsFor(id)
                                .map(
                                  (opt) => PopupMenuItem<String>(
                                    value: opt,
                                    height: 36,
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            _localizedPeriodLabel(
                                              ctx.l10n,
                                              opt,
                                            ),
                                            style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: opt == tag
                                                  ? FontWeight.w700
                                                  : FontWeight.w500,
                                              color: opt == tag
                                                  ? const Color(0xFF15803D)
                                                  : const Color(0xFF0F172A),
                                            ),
                                          ),
                                        ),
                                        if (opt == tag)
                                          const Icon(
                                            LucideIcons.check,
                                            size: 13,
                                            color: Color(0xFF15803D),
                                          ),
                                      ],
                                    ),
                                  ),
                                )
                                .toList(),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF8FAFC),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: const Color(0xFFE2E8F0),
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    _localizedPeriodLabel(context.l10n, tag),
                                    style: const TextStyle(
                                      fontSize: 10.5,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFF334155),
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  const Icon(
                                    LucideIcons.chevronDown,
                                    size: 12,
                                    color: Color(0xFF64748B),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                        ],
                        InkWell(
                          onTap: () => widget.onRemoveCard(id),
                          borderRadius: BorderRadius.circular(8),
                          child: Container(
                            width: 26,
                            height: 26,
                            decoration: BoxDecoration(
                              color: const Color(0xFFF8FAFC),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: const Color(0xFFE2E8F0),
                              ),
                            ),
                            child: const Icon(
                              LucideIcons.x,
                              size: 13,
                              color: Color(0xFF64748B),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    _buildLiveCardBody(id),
                  ],
                ),
              ),
            );
          }).toList(),
        );
      },
    );
  }

  List<String> _periodOptionsFor(String id) {
    if (id == 'cash_flow_trend') return _cashFlowPeriods;
    return _standardPeriods;
  }

  String? _defaultPeriodFor(String id) {
    switch (id) {
      case 'balance_trend':
        return '30 Days';
      case 'financial_overview':
      case 'expenses_structure':
      case 'savings_rate':
      case 'nature_of_spending':
        return 'This Month';
      case 'cash_flow_trend':
        return 'Monthly';
      case 'expense_category_trend':
        return '7 Days';
      default:
        return null;
    }
  }

  String? _periodTagFor(String id) {
    final def = _defaultPeriodFor(id);
    if (def == null) return null;
    return _cardPeriods[id] ?? def;
  }

  List<DashboardTransactionItem> _filterByPeriod(
    List<DashboardTransactionItem> items,
    String? period,
  ) {
    if (period == null || period == 'All Time') return items;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return items.where((item) {
      final d = item.date;
      if (d == null) return period == 'This Month' || period == 'This Year';
      final dayOnly = DateTime(d.year, d.month, d.day);
      switch (period) {
        case '7 Days':
          return !dayOnly.isBefore(today.subtract(const Duration(days: 6)));
        case '30 Days':
          return !dayOnly.isBefore(today.subtract(const Duration(days: 29)));
        case '90 Days':
          return !dayOnly.isBefore(today.subtract(const Duration(days: 89)));
        case 'This Month':
          return d.year == now.year && d.month == now.month;
        case 'This Year':
          return d.year == now.year;
        default:
          return true;
      }
    }).toList();
  }

  Widget _buildLiveCardBody(String id) {
    final k = widget.data.kpis;
    final accountBal = widget.data.availableAccountBalance;
    final allRecords = widget.data.records;
    final selectedPeriod = _periodTagFor(id);
    final records = (id == 'last_records' ||
            id == 'daily_spending_allowance' ||
            id == 'upcoming_commitments' ||
            id == 'no_spend_streak' ||
            id == 'spending_calendar' ||
            id == 'cash_flow_trend')
        ? allRecords
        : _filterByPeriod(allRecords, selectedPeriod);
    final expenseRecords = records.where((r) => !r.isIncome).toList();
    final double income;
    final double expenses;
    if (allRecords.isEmpty) {
      income = k.totalIncome;
      expenses = k.totalExpenses;
    } else {
      income = records
          .where((r) => r.isIncome)
          .fold<double>(0.0, (s, r) => s + r.amount);
      expenses = expenseRecords.fold<double>(0.0, (s, r) => s + r.amount);
    }
    final net = income - expenses;
    final savingsPct = income > 0
        ? ((net / income) * 100).clamp(0.0, 100.0)
        : 0.0;
    final expPct = income > 0
        ? ((expenses / income) * 100).clamp(0.0, 100.0)
        : 0.0;

    switch (id) {
      case 'balance_trend':
        final now = DateTime.now();
        final cutoff = DateTime(now.year, now.month, now.day)
            .subtract(const Duration(days: 30));
        double netLast30 = 0.0;
        final dailyNet = List<double>.filled(30, 0.0);
        for (final r in records) {
          final d = r.date;
          if (d == null) continue;
          final dayOnly = DateTime(d.year, d.month, d.day);
          final diff = dayOnly.difference(cutoff).inDays;
          if (diff >= 0 && diff < 30) {
            final signed = r.isIncome ? r.amount : -r.amount;
            netLast30 += signed;
            dailyNet[diff] += signed;
          }
        }
        final prevBal = accountBal - netLast30;
        final pctChange = prevBal.abs() > 0.01
            ? ((accountBal - prevBal) / prevBal.abs()) * 100
            : (netLast30 != 0 ? 100.0 : 0.0);
        final sparkPoints = <double>[];
        var running = prevBal;
        for (final delta in dailyNet) {
          running += delta;
          sparkPoints.add(running);
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l10n.dashCurrentBalance,
                      style: const TextStyle(fontSize: 11, color: Color(0xFF64748B)),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      _formatInrWhole(accountBal),
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      context.l10n.dashPrevAmount(_formatInrWhole(prevBal)),
                      style: const TextStyle(
                        fontSize: 11,
                        color: Color(0xFF64748B),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${pctChange >= 0 ? '+' : ''}${pctChange.toStringAsFixed(1)}%',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w800,
                        color: pctChange >= 0
                            ? const Color(0xFF16A34A)
                            : const Color(0xFFDC2626),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 14),
            SizedBox(
              height: 48,
              width: double.infinity,
              child: CustomPaint(
                painter: _LiveSparklinePainter(
                  const Color(0xFF2563EB),
                  sparkPoints,
                ),
              ),
            ),
          ],
        );

      case 'financial_overview':
        return Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Expanded(
                  child: _overviewRing(
                    _formatInrWhole(income),
                    '${income > 0 ? 100 : 0}%',
                    context.l10n.navIncome,
                    const Color(0xFF10B981),
                  ),
                ),
                Expanded(
                  child: _overviewRing(
                    _formatInrWhole(expenses),
                    '${expPct.toStringAsFixed(0)}%',
                    context.l10n.expenseTitle,
                    const Color(0xFFEF4444),
                  ),
                ),
                Expanded(
                  child: _overviewRing(
                    _formatInrWhole(net),
                    '${savingsPct.toStringAsFixed(0)}%',
                    context.l10n.falcSavings,
                    const Color(0xFF2563EB),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(
                      context.l10n.dashAvailableAccountBalance,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF475569),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    _formatInrWhole(accountBal),
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );

      case 'expenses_structure':
        final catTotals = <String, double>{};
        for (final e in expenseRecords) {
          if (e.amount <= 0) continue;
          final cat = e.category.trim().isEmpty ? 'General' : e.category.trim();
          catTotals[cat] = (catTotals[cat] ?? 0.0) + e.amount;
        }
        final sortedCats = catTotals.entries.toList()
          ..sort((a, b) => b.value.compareTo(a.value));
        final totalExpCats = sortedCats.fold<double>(
          0.0,
          (s, e) => s + e.value,
        );
        final displayTotal = totalExpCats > 0 ? totalExpCats : expenses;
        final topCats = sortedCats.take(4).toList();
        final donutSegs = <(double, Color)>[
          if (topCats.isEmpty || totalExpCats <= 0)
            (1.0, const Color(0xFF15803D))
          else
            for (var i = 0; i < topCats.length; i++)
              (
                (topCats[i].value / totalExpCats).clamp(0.0, 1.0),
                _catPalette[i % _catPalette.length],
              ),
        ];
        return Wrap(
          spacing: 16,
          runSpacing: 12,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            SizedBox(
              width: 90,
              height: 90,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox.expand(
                    child: CustomPaint(
                      painter: _LiveDonutPainter(donutSegs),
                    ),
                  ),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      _formatInrWhole(displayTotal),
                      style: const TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              width: 210,
              child: topCats.isEmpty
                  ? Column(
                      children: [
                        _LegendRow(
                          const Color(0xFF15803D),
                          'General',
                          '100.0% (${_formatInrWhole(expenses)})',
                        ),
                      ],
                    )
                  : Column(
                      children: [
                        for (var i = 0; i < topCats.length; i++) ...[
                          if (i > 0) const SizedBox(height: 6),
                          _LegendRow(
                            _catPalette[i % _catPalette.length],
                            topCats[i].key,
                            '${((topCats[i].value / totalExpCats) * 100).toStringAsFixed(1)}% (${_formatInrWhole(topCats[i].value)})',
                          ),
                        ],
                      ],
                    ),
            ),
          ],
        );

      case 'cash_flow_trend':
        final activePts = widget.data.monthlySeries
            .where((p) => p.income > 0 || p.expense > 0)
            .take(6)
            .toList();
        final pts = activePts.isNotEmpty
            ? activePts
            : widget.data.monthlySeries.take(4).toList();
        final maxVal = pts.fold<double>(
          1.0,
          (m, p) => math.max(m, math.max(p.income, p.expense)),
        );
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 12,
              runSpacing: 6,
              children: [
                _DotLabel(const Color(0xFF10B981), context.l10n.dashIncomeAboveZero),
                _DotLabel(const Color(0xFFEF4444), context.l10n.dashExpensesBelowZero),
                _DotLabel(const Color(0xFF2563EB), context.l10n.dashNetCashFlow),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 86,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: pts.map((p) {
                  final incH = ((p.income / maxVal) * 56).clamp(4.0, 56.0);
                  final expH = ((p.expense / maxVal) * 56).clamp(2.0, 56.0);
                  return _MiniBarPair(incH, expH, p.shortLabel);
                }).toList(),
              ),
            ),
          ],
        );

      case 'expense_category_trend':
        final catTotals = <String, double>{};
        for (final e in expenseRecords) {
          if (e.amount <= 0) continue;
          final cat = e.category.trim().isEmpty ? 'General' : e.category.trim();
          catTotals[cat] = (catTotals[cat] ?? 0.0) + e.amount;
        }
        final topCats = catTotals.entries.toList()
          ..sort((a, b) => b.value.compareTo(a.value));
        final legendCats = topCats.take(3).toList();
        final monthBuckets = <String, Map<String, double>>{};
        for (final e in expenseRecords) {
          if (e.amount <= 0 || e.date == null) continue;
          final key =
              '${e.date!.year}-${e.date!.month.toString().padLeft(2, '0')}';
          final cat = e.category.trim().isEmpty ? 'General' : e.category.trim();
          monthBuckets.putIfAbsent(key, () => {});
          monthBuckets[key]![cat] = (monthBuckets[key]![cat] ?? 0.0) + e.amount;
        }
        final bucketEntries = monthBuckets.entries.toList()
          ..sort((a, b) => b.key.compareTo(a.key));
        final showBuckets = bucketEntries.take(3).toList();
        final maxBucketTotal = showBuckets.fold<double>(
          1.0,
          (m, b) => math.max(
            m,
            b.value.values.fold<double>(0.0, (s, v) => s + v),
          ),
        );
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 12,
              runSpacing: 6,
              children: legendCats.isEmpty
                  ? const [_DotLabel(Color(0xFF15803D), 'General')]
                  : [
                      for (var i = 0; i < legendCats.length; i++)
                        _DotLabel(
                          _catPalette[i % _catPalette.length],
                          legendCats[i].key,
                        ),
                    ],
            ),
            const SizedBox(height: 12),
            if (showBuckets.isEmpty)
              Row(
                children: [
                  Text(
                    '${widget.data.selectedYear}',
                    style: const TextStyle(
                      fontSize: 11,
                      color: Color(0xFF64748B),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: Container(
                        height: 10,
                        color: const Color(0xFFE2E8F0),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    _formatInrWhole(expenses),
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                ],
              )
            else
              Column(
                children: [
                  for (var bIdx = 0; bIdx < showBuckets.length; bIdx++) ...[
                    if (bIdx > 0) const SizedBox(height: 8),
                    Builder(
                      builder: (context) {
                        final b = showBuckets[bIdx];
                        final total = b.value.values.fold<double>(
                          0.0,
                          (s, v) => s + v,
                        );
                        final fillRatio = (total / maxBucketTotal).clamp(
                          0.05,
                          1.0,
                        );
                        return Row(
                          children: [
                            SizedBox(
                              width: 56,
                              child: Text(
                                b.key,
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: Color(0xFF64748B),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: LayoutBuilder(
                                builder: (context, bc) {
                                  return Align(
                                    alignment: Alignment.centerLeft,
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(6),
                                      child: SizedBox(
                                        height: 10,
                                        width: bc.maxWidth * fillRatio,
                                        child: Row(
                                          children: [
                                            for (var i = 0;
                                                i < legendCats.length;
                                                i++)
                                              if ((b.value[legendCats[i].key] ??
                                                      0) >
                                                  0)
                                                Expanded(
                                                  flex: math.max(
                                                    1,
                                                    ((b.value[legendCats[i]
                                                                    .key]! /
                                                                total) *
                                                            100)
                                                        .round(),
                                                  ),
                                                  child: ColoredBox(
                                                    color: _catPalette[i %
                                                        _catPalette.length],
                                                  ),
                                                ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              _formatInrWhole(total),
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF0F172A),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ],
                ],
              ),
          ],
        );

      case 'last_records':
        final latest = records.take(4).toList();
        if (latest.isEmpty) {
          return Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              context.l10n.dashNoRecordsFound,
              style: const TextStyle(fontSize: 12, color: Color(0xFF64748B)),
            ),
          );
        }
        return Column(
          children: [
            for (var i = 0; i < latest.length; i++) ...[
              if (i > 0) const SizedBox(height: 8),
              _recordTile(
                icon: latest[i].isIncome
                    ? LucideIcons.arrowUpRight
                    : LucideIcons.arrowDownRight,
                iconBg: latest[i].isIncome
                    ? const Color(0xFFDCFCE7)
                    : const Color(0xFFFEE2E2),
                iconColor: latest[i].isIncome
                    ? const Color(0xFF16A34A)
                    : const Color(0xFFDC2626),
                title: latest[i].title,
                sub:
                    '${latest[i].category} • ${latest[i].accountOrMethod} • ${_formatDateShort(latest[i].date)}',
                amt:
                    '${latest[i].isIncome ? '+' : '-'}${_formatInrWhole(latest[i].amount)}',
                amtColor: latest[i].isIncome
                    ? const Color(0xFF16A34A)
                    : const Color(0xFFDC2626),
              ),
            ],
          ],
        );

      case 'daily_spending_allowance':
        final budget = widget.data.monthlyBudgetAmount;
        if (budget == null || budget <= 0) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.l10n.dashNoMonthlyBudget,
                style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFF475569),
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: null,
                style: ElevatedButton.styleFrom(
                  disabledBackgroundColor: const Color(0xFF17633D),
                  disabledForegroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(9),
                  ),
                ),
                child: Text(
                  context.l10n.dashSetBudget,
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                ),
              ),
            ],
          );
        }
        final now = DateTime.now();
        final daysInMonth = DateTime(now.year, now.month + 1, 0).day;
        final daysLeft = math.max(1, daysInMonth - now.day + 1);
        final spentThisMonth = expenseRecords
            .where(
              (e) =>
                  e.date != null &&
                  e.date!.year == now.year &&
                  e.date!.month == now.month,
            )
            .fold<double>(0.0, (s, e) => s + e.amount);
        final remaining = (budget - spentThisMonth).clamp(0.0, budget);
        final dailyAllowance = remaining / daysLeft;
        final ratio = (spentThisMonth / budget).clamp(0.0, 1.0);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    context.l10n.dashPerDayAmount(_formatInrWhole(dailyAllowance)),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF15803D),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    context.l10n.dashDaysLeftInclToday(daysLeft),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 11,
                      color: Color(0xFF64748B),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: LinearProgressIndicator(
                value: ratio,
                minHeight: 8,
                backgroundColor: const Color(0xFFE2E8F0),
                valueColor: AlwaysStoppedAnimation<Color>(
                  ratio > 0.85
                      ? const Color(0xFFDC2626)
                      : const Color(0xFF15803D),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: _streakBox(
                    context.l10n.dashBudget,
                    _formatInrWhole(budget),
                    const Color(0xFFF8FAFC),
                    const Color(0xFF0F172A),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _streakBox(
                    context.l10n.dashSpent,
                    _formatInrWhole(spentThisMonth),
                    const Color(0xFFFEF2F2),
                    const Color(0xFFDC2626),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _streakBox(
                    context.l10n.acctRemainingUpper,
                    _formatInrWhole(remaining),
                    const Color(0xFFECFDF5),
                    const Color(0xFF15803D),
                  ),
                ),
              ],
            ),
          ],
        );

      case 'upcoming_commitments':
        final windowDays = _commitmentDaysFilter == 0
            ? 7
            : (_commitmentDaysFilter == 1 ? 15 : 30);
        final now = DateTime.now();
        final today = DateTime(now.year, now.month, now.day);
        final maxDate = today.add(Duration(days: windowDays));
        final filteredCommitments = widget.data.commitments.where((c) {
          if (c.dueDate == null) return true;
          final d = DateTime(c.dueDate!.year, c.dueDate!.month, c.dueDate!.day);
          return !d.isAfter(maxDate);
        }).toList();
        final commitmentTotal = filteredCommitments.fold<double>(
          0.0,
          (s, c) => s + c.amount,
        );
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 6,
              runSpacing: 6,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                for (var i = 0; i < 3; i++)
                  InkWell(
                    onTap: () => setState(() => _commitmentDaysFilter = i),
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: _commitmentDaysFilter == i
                            ? const Color(0xFF17633D)
                            : const Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: _commitmentDaysFilter == i
                              ? const Color(0xFF17633D)
                              : const Color(0xFFE2E8F0),
                        ),
                      ),
                      child: Text(
                        i == 0
                            ? context.l10n.dashNext7D
                            : (i == 1
                                ? context.l10n.dashNext15D
                                : context.l10n.dashNext30D),
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: _commitmentDaysFilter == i
                              ? Colors.white
                              : const Color(0xFF475569),
                        ),
                      ),
                    ),
                  ),
                Text(
                  context.l10n.dashTotalColonAmount(
                    _formatInrWhole(commitmentTotal),
                  ),
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFFDC2626),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            if (filteredCommitments.isEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  context.l10n.dashNoPendingCommitments(windowDays),
                  style: const TextStyle(
                    fontSize: 11.5,
                    color: Color(0xFF64748B),
                  ),
                ),
              )
            else
              Column(
                children: [
                  for (var i = 0;
                      i < math.min(4, filteredCommitments.length);
                      i++) ...[
                    if (i > 0) const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.circular(9),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  filteredCommitments[i].title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF0F172A),
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  '${filteredCommitments[i].typeLabel} • ${context.l10n.dashDuePrefix} ${_formatIsoDate(filteredCommitments[i].dueDate)} • ${filteredCommitments[i].status}',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 10.5,
                                    color: Color(0xFF64748B),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            _formatInrWhole(filteredCommitments[i].amount),
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF0F172A),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
          ],
        );

      case 'no_spend_streak':
        final now = DateTime.now();
        final today = DateTime(now.year, now.month, now.day);
        final spendByDay = <DateTime, double>{};
        for (final e in expenseRecords) {
          if (e.date == null || e.amount <= 0) continue;
          final d = DateTime(e.date!.year, e.date!.month, e.date!.day);
          spendByDay[d] = (spendByDay[d] ?? 0.0) + e.amount;
        }
        var currentStreak = 0;
        for (var i = 0; i < 365; i++) {
          final d = today.subtract(Duration(days: i));
          if ((spendByDay[d] ?? 0.0) > 0) break;
          currentStreak++;
        }
        var longestStreak = 0;
        var runningStreak = 0;
        for (var i = 89; i >= 0; i--) {
          final d = today.subtract(Duration(days: i));
          if ((spendByDay[d] ?? 0.0) == 0) {
            runningStreak++;
            if (runningStreak > longestStreak) longestStreak = runningStreak;
          } else {
            runningStreak = 0;
          }
        }
        var thisMonthNoSpend = 0;
        for (var day = 1; day <= today.day; day++) {
          final d = DateTime(today.year, today.month, day);
          if ((spendByDay[d] ?? 0.0) == 0) thisMonthNoSpend++;
        }
        final last7Days = List.generate(
          7,
          (i) => today.subtract(Duration(days: 6 - i)),
        );
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: _streakBox(
                    context.l10n.dashCurrentStreak,
                    context.l10n.dashDaysCount(currentStreak),
                    const Color(0xFFECFDF5),
                    const Color(0xFF15803D),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _streakBox(
                    context.l10n.dashLongest,
                    context.l10n.dashDaysCount(longestStreak),
                    const Color(0xFFF8FAFC),
                    const Color(0xFF0F172A),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _streakBox(
                    context.l10n.incomeDateThisMonth,
                    context.l10n.dashDaysCount(thisMonthNoSpend),
                    const Color(0xFFF8FAFC),
                    const Color(0xFF15803D),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                for (var i = 0; i < last7Days.length; i++) ...[
                  if (i > 0) const SizedBox(width: 4),
                  Expanded(
                    child: Builder(
                      builder: (context) {
                        final d = last7Days[i];
                        final spent = (spendByDay[d] ?? 0.0) > 0;
                        return Container(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          decoration: BoxDecoration(
                            color: spent
                                ? const Color(0xFFFEF2F2)
                                : const Color(0xFFECFDF5),
                            borderRadius: BorderRadius.circular(7),
                          ),
                          child: Column(
                            children: [
                              Text(
                                _localizedShortDays(context.l10n)[d.weekday - 1],
                                style: TextStyle(
                                  fontSize: 9.5,
                                  fontWeight: FontWeight.w700,
                                  color: spent
                                      ? const Color(0xFFDC2626)
                                      : const Color(0xFF15803D),
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                spent ? '✕' : '✓',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w800,
                                  color: spent
                                      ? const Color(0xFFDC2626)
                                      : const Color(0xFF15803D),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 8),
            Text(
              context.l10n.dashBasedOnRecordedExpenses,
              style: const TextStyle(fontSize: 10.5, color: Color(0xFF64748B)),
            ),
          ],
        );

      case 'spending_calendar':
        final year = _calendarMonth.year;
        final month = _calendarMonth.month;
        final daysInMonth = DateTime(year, month + 1, 0).day;
        final firstWeekdayOffset =
            DateTime(year, month, 1).weekday % 7; // Sun=0..Sat=6
        final daySpend = <int, double>{};
        for (final e in expenseRecords) {
          if (e.date == null || e.amount <= 0) continue;
          if (e.date!.year == year && e.date!.month == month) {
            daySpend[e.date!.day] = (daySpend[e.date!.day] ?? 0.0) + e.amount;
          }
        }
        final monthTotal = daySpend.values.fold<double>(0.0, (s, v) => s + v);
        int? highestDay;
        double highestAmt = 0.0;
        daySpend.forEach((d, amt) {
          if (amt > highestAmt) {
            highestAmt = amt;
            highestDay = d;
          }
        });
        final now = DateTime.now();
        final maxCheckDay = (year == now.year && month == now.month)
            ? now.day
            : daysInMonth;
        var noSpendDays = 0;
        for (var d = 1; d <= maxCheckDay; d++) {
          if ((daySpend[d] ?? 0.0) == 0) noSpendDays++;
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                InkWell(
                  onTap: () => setState(() {
                    _calendarMonth = DateTime(year, month - 1, 1);
                  }),
                  borderRadius: BorderRadius.circular(6),
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Icon(LucideIcons.chevronLeft, size: 13),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  '${_monthNames[month - 1]} $year',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF064E3B),
                  ),
                ),
                const SizedBox(width: 8),
                InkWell(
                  onTap: () => setState(() {
                    _calendarMonth = DateTime(year, month + 1, 1);
                  }),
                  borderRadius: BorderRadius.circular(6),
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Icon(LucideIcons.chevronRight, size: 13),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 10,
              runSpacing: 4,
              children: [
                Text(
                  context.l10n.dashTotalColonAmount(_formatInrWhole(monthTotal)),
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF0F172A),
                  ),
                ),
                if (highestDay != null)
                  Text(
                    '${context.l10n.dashHighestPrefix} $year-${month.toString().padLeft(2, '0')}-${highestDay!.toString().padLeft(2, '0')} (${_formatInrWhole(highestAmt)})',
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF15803D),
                    ),
                  ),
                Text(
                  context.l10n.dashNoSpendDaysCount(noSpendDays),
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF64748B),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(child: Center(child: Text(context.l10n.dashDaySun, style: const TextStyle(fontSize: 9.5, color: Color(0xFF64748B))))),
                Expanded(child: Center(child: Text(context.l10n.dashDayMon, style: const TextStyle(fontSize: 9.5, color: Color(0xFF64748B))))),
                Expanded(child: Center(child: Text(context.l10n.dashDayTue, style: const TextStyle(fontSize: 9.5, color: Color(0xFF64748B))))),
                Expanded(child: Center(child: Text(context.l10n.dashDayWed, style: const TextStyle(fontSize: 9.5, color: Color(0xFF64748B))))),
                Expanded(child: Center(child: Text(context.l10n.dashDayThu, style: const TextStyle(fontSize: 9.5, color: Color(0xFF64748B))))),
                Expanded(child: Center(child: Text(context.l10n.dashDayFri, style: const TextStyle(fontSize: 9.5, color: Color(0xFF64748B))))),
                Expanded(child: Center(child: Text(context.l10n.dashDaySat, style: const TextStyle(fontSize: 9.5, color: Color(0xFF64748B))))),
              ],
            ),
            const SizedBox(height: 4),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: firstWeekdayOffset + daysInMonth,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 7,
                mainAxisSpacing: 4,
                crossAxisSpacing: 4,
                childAspectRatio: 1.25,
              ),
              itemBuilder: (context, idx) {
                if (idx < firstWeekdayOffset) return const SizedBox.shrink();
                final day = idx - firstWeekdayOffset + 1;
                final amt = daySpend[day] ?? 0.0;
                final hasSpend = amt > 0;
                final isPastOrToday = DateTime(year, month, day).isBefore(
                  DateTime(now.year, now.month, now.day + 1),
                );
                return Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: hasSpend
                        ? const Color(0xFFDC2626)
                        : (isPastOrToday
                              ? const Color(0xFFECFDF5)
                              : const Color(0xFFF8FAFC)),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '$day',
                          style: TextStyle(
                            fontSize: 9.5,
                            fontWeight: FontWeight.w800,
                            color: hasSpend
                                ? Colors.white
                                : const Color(0xFF0F172A),
                          ),
                        ),
                        Text(
                          _formatInrWhole(amt),
                          style: TextStyle(
                            fontSize: 7.5,
                            color: hasSpend
                                ? Colors.white
                                : const Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        );

      case 'savings_rate':
        return Wrap(
          spacing: 16,
          runSpacing: 12,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Container(
              width: 72,
              height: 72,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFF10B981), width: 7),
              ),
              child: Text(
                '${savingsPct.toStringAsFixed(1)}%',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF0F172A),
                ),
              ),
            ),
            SizedBox(
              width: 210,
              child: Column(
                children: [
                  _SampleRecordRow(
                    context.l10n.dashboardTotalIncome,
                    _formatInrWhole(income),
                    const Color(0xFF0F172A),
                  ),
                  const SizedBox(height: 4),
                  _SampleRecordRow(
                    context.l10n.dashboardTotalExpense,
                    _formatInrWhole(expenses),
                    const Color(0xFFEF4444),
                  ),
                  const SizedBox(height: 4),
                  _SampleRecordRow(
                    context.l10n.reportNetSavings,
                    _formatInrWhole(net),
                    const Color(0xFF16A34A),
                  ),
                ],
              ),
            ),
          ],
        );

      case 'nature_of_spending':
      default:
        final l10n = context.l10n;
        final labels = [
          l10n.incomeMobileTabAll,
          l10n.dashMust,
          l10n.dashNeed,
          l10n.dashWant,
          l10n.dashUnclassified,
        ];
        const keys = ['all', 'must', 'need', 'want', 'unclassified'];
        double mustAmt = 0.0, needAmt = 0.0, wantAmt = 0.0, unclAmt = 0.0;
        for (final e in expenseRecords) {
          switch (_effectiveNature(e)) {
            case 'must':
              mustAmt += e.amount;
              break;
            case 'need':
              needAmt += e.amount;
              break;
            case 'want':
              wantAmt += e.amount;
              break;
            default:
              unclAmt += e.amount;
          }
        }
        final totalNat = mustAmt + needAmt + wantAmt + unclAmt;
        final safeTotal = totalNat > 0 ? totalNat : 1.0;
        final selectedKey = keys[_natureFilter];
        final filteredExpenses = selectedKey == 'all'
            ? expenseRecords
            : expenseRecords
                  .where((e) => _effectiveNature(e) == selectedKey)
                  .toList();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: List.generate(labels.length, (i) {
                final active = _natureFilter == i;
                return InkWell(
                  onTap: () => setState(() => _natureFilter = i),
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: active
                          ? const Color(0xFF17633D)
                          : const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: active
                            ? const Color(0xFF17633D)
                            : const Color(0xFFE2E8F0),
                      ),
                    ),
                    child: Text(
                      labels[i],
                      style: TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                        color: active
                            ? Colors.white
                            : const Color(0xFF475569),
                      ),
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: SizedBox(
                height: 9,
                child: totalNat <= 0
                    ? Container(color: const Color(0xFF94A3B8))
                    : Row(
                        children: [
                          if (mustAmt > 0)
                            Expanded(
                              flex: math.max(
                                1,
                                ((mustAmt / safeTotal) * 100).round(),
                              ),
                              child: const ColoredBox(color: Color(0xFFDC2626)),
                            ),
                          if (needAmt > 0)
                            Expanded(
                              flex: math.max(
                                1,
                                ((needAmt / safeTotal) * 100).round(),
                              ),
                              child: const ColoredBox(color: Color(0xFFF59E0B)),
                            ),
                          if (wantAmt > 0)
                            Expanded(
                              flex: math.max(
                                1,
                                ((wantAmt / safeTotal) * 100).round(),
                              ),
                              child: const ColoredBox(color: Color(0xFF16A34A)),
                            ),
                          if (unclAmt > 0)
                            Expanded(
                              flex: math.max(
                                1,
                                ((unclAmt / safeTotal) * 100).round(),
                              ),
                              child: const ColoredBox(color: Color(0xFF94A3B8)),
                            ),
                        ],
                      ),
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 10,
              runSpacing: 4,
              children: [
                _DotLabel(
                  const Color(0xFFDC2626),
                  '${l10n.dashMust}: ${_formatInrWhole(mustAmt)} (${((mustAmt / safeTotal) * 100).toStringAsFixed(1)}%)',
                ),
                _DotLabel(
                  const Color(0xFFF59E0B),
                  '${l10n.dashNeed}: ${_formatInrWhole(needAmt)} (${((needAmt / safeTotal) * 100).toStringAsFixed(1)}%)',
                ),
                _DotLabel(
                  const Color(0xFF16A34A),
                  '${l10n.dashWant}: ${_formatInrWhole(wantAmt)} (${((wantAmt / safeTotal) * 100).toStringAsFixed(1)}%)',
                ),
                _DotLabel(
                  const Color(0xFF94A3B8),
                  '${l10n.dashUnclassified}: ${_formatInrWhole(unclAmt)} (${((unclAmt / safeTotal) * 100).toStringAsFixed(1)}%)',
                ),
              ],
            ),
            if (filteredExpenses.isNotEmpty) ...[
              const SizedBox(height: 10),
              for (var i = 0; i < math.min(3, filteredExpenses.length); i++) ...[
                if (i > 0) const SizedBox(height: 6),
                Builder(
                  builder: (context) {
                    final item = filteredExpenses[i];
                    final curNat = _effectiveNature(item);
                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              item.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF0F172A),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            _formatInrWhole(item.amount),
                            style: const TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF0F172A),
                            ),
                          ),
                          const SizedBox(width: 8),
                          DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: curNat,
                              isDense: true,
                              style: const TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF334155),
                              ),
                              items: [
                                DropdownMenuItem(value: 'must', child: Text(l10n.dashMust)),
                                DropdownMenuItem(value: 'need', child: Text(l10n.dashNeed)),
                                DropdownMenuItem(value: 'want', child: Text(l10n.dashWant)),
                                DropdownMenuItem(
                                  value: 'unclassified',
                                  child: Text(l10n.dashUnclassified),
                                ),
                              ],
                              onChanged: (val) {
                                if (val == null) return;
                                setState(() {
                                  _localNatureOverrides[item.id] = val;
                                });
                              },
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ],
          ],
        );
    }
  }

  Widget _overviewRing(String val, String pct, String label, Color color) {
    return Column(
      children: [
        Container(
          width: 72,
          height: 72,
          padding: const EdgeInsets.all(6),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: color, width: 6),
          ),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  val,
                  style: const TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF0F172A),
                  ),
                ),
                Text(
                  pct,
                  style: TextStyle(
                    fontSize: 9.5,
                    fontWeight: FontWeight.w700,
                    color: color,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(fontSize: 11, color: Color(0xFF475569)),
        ),
      ],
    );
  }

  Widget _recordTile({
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    required String title,
    required String sub,
    required String amt,
    required Color amtColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 15, color: iconColor),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF0F172A),
                  ),
                ),
                Text(
                  sub,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 10.5,
                    color: Color(0xFF64748B),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            amt,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w800,
              color: amtColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _streakBox(String label, String value, Color bg, Color valColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 10, color: Color(0xFF475569)),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w800,
              color: valColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _DotLabel extends StatelessWidget {
  final Color color;
  final String label;

  const _DotLabel(this.color, this.label);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 5),
        Text(
          label,
          style: const TextStyle(fontSize: 10.5, color: Color(0xFF475569)),
        ),
      ],
    );
  }
}

class _LegendRow extends StatelessWidget {
  final Color color;
  final String label;
  final String pct;

  const _LegendRow(this.color, this.label, this.pct);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 7,
          height: 7,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 5),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(fontSize: 10, color: Color(0xFF475569)),
          ),
        ),
        Text(
          pct,
          style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700),
        ),
      ],
    );
  }
}

class _MiniBarPair extends StatelessWidget {
  final double greenH;
  final double redH;
  final String label;

  const _MiniBarPair(this.greenH, this.redH, this.label);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Container(
              width: 8,
              height: greenH,
              decoration: BoxDecoration(
                color: const Color(0xFF16A34A),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 3),
            Container(
              width: 8,
              height: redH,
              decoration: BoxDecoration(
                color: const Color(0xFFEF4444),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ],
        ),
        const SizedBox(height: 3),
        Text(
          label,
          style: const TextStyle(fontSize: 9, color: Color(0xFF64748B)),
        ),
      ],
    );
  }
}

class _StackedBarRow extends StatelessWidget {
  final String label;
  final double f1;
  final double f2;
  final double f3;

  const _StackedBarRow(this.label, this.f1, this.f2, this.f3);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 26,
          child: Text(
            label,
            style: const TextStyle(fontSize: 9.5, color: Color(0xFF64748B)),
          ),
        ),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(3),
            child: SizedBox(
              height: 8,
              child: Row(
                children: [
                  Expanded(
                    flex: (f1 * 100).round(),
                    child: const ColoredBox(color: Color(0xFF15803D)),
                  ),
                  Expanded(
                    flex: (f2 * 100).round(),
                    child: const ColoredBox(color: Color(0xFF2563EB)),
                  ),
                  Expanded(
                    flex: (f3 * 100).round(),
                    child: const ColoredBox(color: Color(0xFFF59E0B)),
                  ),
                  Expanded(
                    flex: math.max(1, ((1 - f1 - f2 - f3) * 100).round()),
                    child: const ColoredBox(color: Color(0xFFE2E8F0)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _SampleRecordRow extends StatelessWidget {
  final String title;
  final String amount;
  final Color color;

  const _SampleRecordRow(this.title, this.amount, this.color);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            title,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 10.5, color: Color(0xFF334155)),
          ),
        ),
        Text(
          amount,
          style: TextStyle(
            fontSize: 10.5,
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
      ],
    );
  }
}

class _SparklinePainter extends CustomPainter {
  final Color color;
  const _SparklinePainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke;
    final path = Path()
      ..moveTo(0, size.height * 0.78)
      ..lineTo(size.width * 0.25, size.height * 0.55)
      ..lineTo(size.width * 0.50, size.height * 0.68)
      ..lineTo(size.width * 0.75, size.height * 0.35)
      ..lineTo(size.width, size.height * 0.15);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _SparklinePainter oldDelegate) =>
      oldDelegate.color != color;
}

class _MiniDonutPainter extends CustomPainter {
  const _MiniDonutPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    const stroke = 6.0;
    final deflated = rect.deflate(stroke / 2);
    final segments = [
      (0.42, const Color(0xFFDC2626)),
      (0.30, const Color(0xFFF59E0B)),
      (0.18, const Color(0xFF2563EB)),
      (0.10, const Color(0xFF16A34A)),
    ];
    var start = -math.pi / 2;
    for (final seg in segments) {
      final sweep = seg.$1 * 2 * math.pi;
      canvas.drawArc(
        deflated,
        start,
        sweep,
        false,
        Paint()
          ..color = seg.$2
          ..strokeWidth = stroke
          ..style = PaintingStyle.stroke,
      );
      start += sweep;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _LiveSparklinePainter extends CustomPainter {
  final Color color;
  final List<double> values;

  const _LiveSparklinePainter(this.color, this.values);

  @override
  void paint(Canvas canvas, Size size) {
    if (values.isEmpty) return;
    final minVal = values.reduce(math.min);
    final maxVal = values.reduce(math.max);
    final span = (maxVal - minVal).abs();

    final paint = Paint()
      ..color = color
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke;

    if (values.length == 1 || span < 0.001) {
      final y = size.height * 0.5;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
      canvas.drawCircle(
        Offset(size.width * 0.5, y),
        3.0,
        Paint()..color = color,
      );
      return;
    }

    final path = Path();
    for (var i = 0; i < values.length; i++) {
      final x = (i / (values.length - 1)) * size.width;
      final norm = (values[i] - minVal) / span;
      final y = size.height - (norm * size.height * 0.8 + size.height * 0.1);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _LiveSparklinePainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.values != values;
}

class _LiveDonutPainter extends CustomPainter {
  final List<(double fraction, Color color)> segments;

  const _LiveDonutPainter(this.segments);

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    const stroke = 6.0;
    final deflated = rect.deflate(stroke / 2);
    var start = -math.pi / 2;
    for (final seg in segments) {
      final sweep = seg.$1 * 2 * math.pi;
      canvas.drawArc(
        deflated,
        start,
        sweep,
        false,
        Paint()
          ..color = seg.$2
          ..strokeWidth = stroke
          ..style = PaintingStyle.stroke,
      );
      start += sweep;
    }
  }

  @override
  bool shouldRepaint(covariant _LiveDonutPainter oldDelegate) =>
      oldDelegate.segments != segments;
}
