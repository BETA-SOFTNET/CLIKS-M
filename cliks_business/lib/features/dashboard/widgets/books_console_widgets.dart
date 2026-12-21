import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../models/books_console_models.dart';
import '../viewmodels/books_console_view_model.dart';

/// Formats an amount using Indian grouping (`₹0`, `₹1,50,000`).
String formatBooksInr(num amount) {
  final isNegative = amount < 0;
  final rounded = amount.abs().round();
  final digits = rounded.toString();
  if (digits.length <= 3) {
    return '${isNegative ? '-' : ''}₹$digits';
  }
  final lastThree = digits.substring(digits.length - 3);
  final rest = digits.substring(0, digits.length - 3);
  final buffer = StringBuffer();
  for (var i = 0; i < rest.length; i++) {
    final posFromEnd = rest.length - i;
    buffer.write(rest[i]);
    if (posFromEnd > 1 && posFromEnd.isOdd) {
      buffer.write(',');
    }
  }
  return '${isNegative ? '-' : ''}₹$buffer,$lastThree';
}

/// Top mint header banner with title, timeframe selector, and Customise CTA.
class BooksConsoleHeaderBanner extends StatelessWidget {
  final BooksConsoleTimeframe selectedTimeframe;
  final ValueChanged<BooksConsoleTimeframe> onSelectTimeframe;
  final VoidCallback onCustomiseDashboard;

  const BooksConsoleHeaderBanner({
    super.key,
    required this.selectedTimeframe,
    required this.onSelectTimeframe,
    required this.onCustomiseDashboard,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isCompact = constraints.maxWidth < 860;
        final titleBlock = const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Books Console',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: Color(0xFF064E3B),
                letterSpacing: -0.3,
                height: 1.2,
              ),
            ),
            SizedBox(height: 3),
            Text(
              'Monitor your personal finance & operational intelligence suite.',
              style: TextStyle(
                fontSize: 12,
                color: Color(0xFF475569),
                height: 1.4,
              ),
            ),
          ],
        );

        final timeframeBar = Container(
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            color: const Color(0xFFF6FAF8),
            borderRadius: BorderRadius.circular(9),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final tf in BooksConsoleTimeframe.values)
                  _TimeframeChip(
                    timeframe: tf,
                    isSelected: tf == selectedTimeframe,
                    onTap: () => onSelectTimeframe(tf),
                  ),
              ],
            ),
          ),
        );

        final customiseButton = ElevatedButton.icon(
          onPressed: onCustomiseDashboard,
          icon: const Icon(LucideIcons.slidersHorizontal, size: 13.5),
          label: const Text('Customise Dashboard'),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF156B45),
            foregroundColor: Colors.white,
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
            minimumSize: const Size(0, 34),
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            textStyle: const TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        );

        return Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(
            horizontal: isCompact ? 16 : 22,
            vertical: isCompact ? 14 : 16,
          ),
          decoration: BoxDecoration(
            color: const Color(0xFFEEF7F2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: isCompact
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    titleBlock,
                    const SizedBox(height: 12),
                    timeframeBar,
                    const SizedBox(height: 10),
                    customiseButton,
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: titleBlock),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        timeframeBar,
                        const SizedBox(height: 8),
                        customiseButton,
                      ],
                    ),
                  ],
                ),
        );
      },
    );
  }
}

class _TimeframeChip extends StatelessWidget {
  final BooksConsoleTimeframe timeframe;
  final bool isSelected;
  final VoidCallback onTap;

  const _TimeframeChip({
    required this.timeframe,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isCalendar = timeframe == BooksConsoleTimeframe.calendar;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(7),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 140),
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF14532D) : Colors.transparent,
          borderRadius: BorderRadius.circular(7),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isCalendar) ...[
              Icon(
                LucideIcons.calendar,
                size: 12,
                color: isSelected ? Colors.white : const Color(0xFF475569),
              ),
              const SizedBox(width: 5),
            ],
            Text(
              timeframe.label,
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color: isSelected ? Colors.white : const Color(0xFF334155),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 6-card KPI summary row with colored top accent strips.
class BooksConsoleKpiRow extends StatelessWidget {
  final BooksConsoleKpis kpis;
  final VoidCallback onTapIncome;
  final VoidCallback onTapExpenses;
  final VoidCallback onTapNetBalance;
  final VoidCallback onTapInvestments;
  final VoidCallback onTapPeople;
  final VoidCallback onTapSegregations;

  const BooksConsoleKpiRow({
    super.key,
    required this.kpis,
    required this.onTapIncome,
    required this.onTapExpenses,
    required this.onTapNetBalance,
    required this.onTapInvestments,
    required this.onTapPeople,
    required this.onTapSegregations,
  });

  @override
  Widget build(BuildContext context) {
    final items = <_KpiCardSpec>[
      _KpiCardSpec(
        label: 'TOTAL INCOME',
        value: formatBooksInr(kpis.totalIncome),
        accentColor: const Color(0xFF16A34A),
        iconBg: const Color(0xFFDCFCE7),
        icon: LucideIcons.arrowUpRight,
        onTap: onTapIncome,
      ),
      _KpiCardSpec(
        label: 'TOTAL EXPENSES',
        value: formatBooksInr(kpis.totalExpenses),
        accentColor: const Color(0xFFEF4444),
        iconBg: const Color(0xFFFEE2E2),
        icon: LucideIcons.arrowDownLeft,
        onTap: onTapExpenses,
      ),
      _KpiCardSpec(
        label: 'NET BALANCE',
        value: formatBooksInr(kpis.netBalance),
        accentColor: const Color(0xFF059669),
        iconBg: const Color(0xFFDCFCE7),
        icon: LucideIcons.wallet,
        onTap: onTapNetBalance,
      ),
      _KpiCardSpec(
        label: 'ACTIVE\nINVESTMENTS',
        value: formatBooksInr(kpis.activeInvestments),
        accentColor: const Color(0xFF2563EB),
        iconBg: const Color(0xFFEFF6FF),
        icon: LucideIcons.landmark,
        onTap: onTapInvestments,
      ),
      _KpiCardSpec(
        label: 'ACTIVE PEOPLE',
        value: '${kpis.activePeopleCount} Contacts',
        accentColor: const Color(0xFFF59E0B),
        iconBg: const Color(0xFFFEF3C7),
        icon: LucideIcons.users,
        onTap: onTapPeople,
      ),
      _KpiCardSpec(
        label: 'ACTIVE\nSEGREGATIONS',
        value: '${kpis.activeSegregationsCount} Records',
        accentColor: const Color(0xFF10B981),
        iconBg: const Color(0xFFECFDF5),
        icon: LucideIcons.layers,
        onTap: onTapSegregations,
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final columns = width >= 1040
            ? 6
            : width >= 640
            ? 3
            : width >= 340
            ? 2
            : 1;
        const spacing = 12.0;
        final cardWidth = (width - (columns - 1) * spacing) / columns;

        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: [
            for (final item in items)
              SizedBox(
                width: cardWidth,
                child: _KpiSummaryCard(spec: item),
              ),
          ],
        );
      },
    );
  }
}

class _KpiCardSpec {
  final String label;
  final String value;
  final Color accentColor;
  final Color iconBg;
  final IconData icon;
  final VoidCallback onTap;

  const _KpiCardSpec({
    required this.label,
    required this.value,
    required this.accentColor,
    required this.iconBg,
    required this.icon,
    required this.onTap,
  });
}

class _KpiSummaryCard extends StatefulWidget {
  final _KpiCardSpec spec;

  const _KpiSummaryCard({required this.spec});

  @override
  State<_KpiSummaryCard> createState() => _KpiSummaryCardState();
}

class _KpiSummaryCardState extends State<_KpiSummaryCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(11),
        child: InkWell(
          onTap: widget.spec.onTap,
          borderRadius: BorderRadius.circular(11),
          child: Container(
            constraints: const BoxConstraints(minHeight: 84),
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(11),
              border: Border.all(
                color: _hovered
                    ? widget.spec.accentColor.withValues(alpha: 0.45)
                    : const Color(0xFFE5E7EB),
              ),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x050F172A),
                  blurRadius: 6,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(height: 2.5, color: widget.spec.accentColor),
                Padding(
                  padding: const EdgeInsets.fromLTRB(13, 10, 12, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              widget.spec.label,
                              style: const TextStyle(
                                fontSize: 9.5,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF475569),
                                letterSpacing: 0.35,
                                height: 1.25,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Container(
                            width: 26,
                            height: 26,
                            decoration: BoxDecoration(
                              color: widget.spec.iconBg,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              widget.spec.icon,
                              size: 13,
                              color: widget.spec.accentColor,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        widget.spec.value,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF0F172A),
                          height: 1.15,
                          fontFeatures: [FontFeature.tabularFigures()],
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Quick Action Center shortcut strip + dashed Manage Shortcuts card.
class BooksConsoleQuickActionCenter extends StatelessWidget {
  final List<DashboardShortcutItem> shortcuts;
  final ValueChanged<DashboardShortcutItem> onTapShortcut;
  final VoidCallback onManageShortcuts;

  const BooksConsoleQuickActionCenter({
    super.key,
    required this.shortcuts,
    required this.onTapShortcut,
    required this.onManageShortcuts,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Quick Action Center',
          style: TextStyle(
            fontSize: 13.5,
            fontWeight: FontWeight.w700,
            color: Color(0xFF0F172A),
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 12,
          runSpacing: 10,
          children: [
            for (final shortcut in shortcuts)
              _ShortcutPillCard(
                shortcut: shortcut,
                onTap: () => onTapShortcut(shortcut),
              ),
            _DashedActionButton(
              label: 'Manage Shortcuts',
              icon: LucideIcons.plus,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
              onTap: onManageShortcuts,
            ),
          ],
        ),
      ],
    );
  }
}

class _ShortcutPillCard extends StatelessWidget {
  final DashboardShortcutItem shortcut;
  final VoidCallback onTap;

  const _ShortcutPillCard({required this.shortcut, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0xFFE5E7EB)),
            boxShadow: const [
              BoxShadow(
                color: Color(0x040F172A),
                blurRadius: 4,
                offset: Offset(0, 1),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 26,
                height: 26,
                decoration: BoxDecoration(
                  color: shortcut.iconBackground,
                  borderRadius: BorderRadius.circular(7),
                ),
                child: Icon(
                  shortcut.icon,
                  size: 13.5,
                  color: shortcut.iconColor,
                ),
              ),
              const SizedBox(width: 9),
              Text(
                shortcut.label,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1E293B),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Financial Insights section with "+ Add Cards" and Income vs Expense chart.
class BooksConsoleFinancialInsights extends StatelessWidget {
  final BooksConsoleDashboardData data;
  final List<int> availableYears;
  final InsightSeriesFilter seriesFilter;
  final int? hoveredMonthIndex;
  final bool showIncomeVsExpense;
  final ValueChanged<int> onSelectYear;
  final ValueChanged<InsightSeriesFilter> onSelectFilter;
  final ValueChanged<int?> onHoverMonth;
  final VoidCallback onAddCards;

  const BooksConsoleFinancialInsights({
    super.key,
    required this.data,
    required this.availableYears,
    required this.seriesFilter,
    required this.hoveredMonthIndex,
    required this.showIncomeVsExpense,
    required this.onSelectYear,
    required this.onSelectFilter,
    required this.onHoverMonth,
    required this.onAddCards,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Expanded(
              child: Text(
                'Financial Insights',
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF0F172A),
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 8),
            _DashedActionButton(
              label: 'Add Cards',
              icon: LucideIcons.plus,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              onTap: onAddCards,
            ),
          ],
        ),
        if (showIncomeVsExpense) ...[
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE5E7EB)),
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isCompact = constraints.maxWidth < 640;
                final headerLeft = Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Income vs Expense',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF064E3B),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      data.hasTransactionsForYear
                          ? 'Monthly income and expense activity for ${data.selectedYear}.'
                          : 'No matching transactions for ${data.selectedYear}.',
                      style: const TextStyle(
                        fontSize: 11,
                        color: Color(0xFF64748B),
                      ),
                    ),
                  ],
                );

                final controls = Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _CompactDropdownChip<int>(
                      icon: LucideIcons.calendar,
                      value: data.selectedYear,
                      labelBuilder: (y) => '$y',
                      items: availableYears,
                      onSelected: onSelectYear,
                    ),
                    _CompactDropdownChip<InsightSeriesFilter>(
                      icon: LucideIcons.filter,
                      value: seriesFilter,
                      labelBuilder: (f) => f.label,
                      items: InsightSeriesFilter.values,
                      onSelected: onSelectFilter,
                    ),
                  ],
                );

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (isCompact) ...[
                      headerLeft,
                      const SizedBox(height: 10),
                      controls,
                    ] else
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(child: headerLeft),
                          const SizedBox(width: 12),
                          controls,
                        ],
                      ),
                    const SizedBox(height: 16),
                    _IncomeVsExpenseChart(
                      series: data.monthlySeries,
                      seriesFilter: seriesFilter,
                      hoveredMonthIndex: hoveredMonthIndex,
                      onHoverMonth: onHoverMonth,
                      isCompact: isCompact,
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ],
    );
  }
}

class _CompactDropdownChip<T> extends StatelessWidget {
  final IconData icon;
  final T value;
  final String Function(T) labelBuilder;
  final List<T> items;
  final ValueChanged<T> onSelected;

  const _CompactDropdownChip({
    required this.icon,
    required this.value,
    required this.labelBuilder,
    required this.items,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<T>(
      initialValue: value,
      onSelected: onSelected,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      itemBuilder: (context) => [
        for (final item in items)
          PopupMenuItem<T>(
            value: item,
            height: 36,
            child: Text(
              labelBuilder(item),
              style: TextStyle(
                fontSize: 12,
                fontWeight: item == value ? FontWeight.w700 : FontWeight.w500,
                color: item == value
                    ? const Color(0xFF064E3B)
                    : const Color(0xFF334155),
              ),
            ),
          ),
      ],
      child: Container(
        height: 32,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 13, color: const Color(0xFF475569)),
            const SizedBox(width: 6),
            Text(
              labelBuilder(value),
              style: const TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w500,
                color: Color(0xFF1E293B),
              ),
            ),
            const SizedBox(width: 5),
            const Icon(
              LucideIcons.chevronDown,
              size: 13,
              color: Color(0xFF64748B),
            ),
          ],
        ),
      ),
    );
  }
}

class _IncomeVsExpenseChart extends StatelessWidget {
  final List<MonthlyIncomeExpensePoint> series;
  final InsightSeriesFilter seriesFilter;
  final int? hoveredMonthIndex;
  final ValueChanged<int?> onHoverMonth;
  final bool isCompact;

  const _IncomeVsExpenseChart({
    required this.series,
    required this.seriesFilter,
    required this.hoveredMonthIndex,
    required this.onHoverMonth,
    required this.isCompact,
  });

  double _computeMaxY() {
    var peak = 0.0;
    for (final p in series) {
      if (seriesFilter != InsightSeriesFilter.expensesOnly) {
        peak = math.max(peak, p.income);
      }
      if (seriesFilter != InsightSeriesFilter.incomeOnly) {
        peak = math.max(peak, p.expense);
      }
    }
    if (peak <= 0) return 10000;
    final step = math.pow(10, (math.log(peak) / math.ln10).floor()).toDouble();
    final nice = (peak / step).ceil() * step;
    return math.max(nice, 10000);
  }

  @override
  Widget build(BuildContext context) {
    final maxY = _computeMaxY();
    final chartHeight = isCompact ? 220.0 : 270.0;
    const yAxisWidth = 54.0;
    const bottomAxisHeight = 26.0;
    final plotHeight = chartHeight - bottomAxisHeight;

    return LayoutBuilder(
      builder: (context, constraints) {
        final plotWidth = math.max(constraints.maxWidth - yAxisWidth, 120.0);
        final slotWidth = plotWidth / series.length;
        final activeIndex = hoveredMonthIndex;
        final activePoint =
            activeIndex != null &&
                activeIndex >= 0 &&
                activeIndex < series.length
            ? series[activeIndex]
            : null;

        return SizedBox(
          height: chartHeight,
          width: double.infinity,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              // Y-Axis ticks + dashed horizontal gridlines
              Positioned.fill(
                bottom: bottomAxisHeight,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    for (var i = 5; i >= 0; i--)
                      Row(
                        children: [
                          SizedBox(
                            width: yAxisWidth - 8,
                            child: Text(
                              formatBooksInr((maxY / 5) * i),
                              textAlign: TextAlign.right,
                              style: const TextStyle(
                                fontSize: 10,
                                color: Color(0xFF64748B),
                                fontFeatures: [FontFeature.tabularFigures()],
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: CustomPaint(
                              size: const Size(double.infinity, 1),
                              painter: _HorizontalDashedLinePainter(
                                color: i == 0
                                    ? const Color(0xFFE2E8F0)
                                    : const Color(0xFFF1F5F9),
                              ),
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ),

              // Bars & interactive month hit columns
              Positioned(
                left: yAxisWidth,
                right: 0,
                top: 6,
                bottom: 0,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    for (var i = 0; i < series.length; i++)
                      Expanded(
                        child: MouseRegion(
                          onEnter: (_) => onHoverMonth(i),
                          onExit: (_) => onHoverMonth(null),
                          child: GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: () =>
                                onHoverMonth(activeIndex == i ? null : i),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Expanded(
                                  child: Align(
                                    alignment: Alignment.bottomCenter,
                                    child: _MonthBarPair(
                                      point: series[i],
                                      maxY: maxY,
                                      maxBarHeight: plotHeight - 18,
                                      seriesFilter: seriesFilter,
                                      isHighlighted: activeIndex == i,
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  height: bottomAxisHeight,
                                  child: Center(
                                    child: Text(
                                      isCompact
                                          ? series[i].shortLabel
                                          : series[i].monthName,
                                      style: TextStyle(
                                        fontSize: 10,
                                        fontWeight: activeIndex == i
                                            ? FontWeight.w700
                                            : FontWeight.w400,
                                        color: activeIndex == i
                                            ? const Color(0xFF064E3B)
                                            : const Color(0xFF64748B),
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),

              // Floating hover/tap tooltip matching Screenshot 2
              if (activePoint != null && activeIndex != null)
                Positioned(
                  left: (yAxisWidth + slotWidth * (activeIndex + 0.5) - 62)
                      .clamp(yAxisWidth, constraints.maxWidth - 132),
                  top: math.max(18.0, plotHeight * 0.25),
                  child: IgnorePointer(
                    child: _ChartTooltipCard(
                      point: activePoint,
                      seriesFilter: seriesFilter,
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _MonthBarPair extends StatelessWidget {
  final MonthlyIncomeExpensePoint point;
  final double maxY;
  final double maxBarHeight;
  final InsightSeriesFilter seriesFilter;
  final bool isHighlighted;

  const _MonthBarPair({
    required this.point,
    required this.maxY,
    required this.maxBarHeight,
    required this.seriesFilter,
    required this.isHighlighted,
  });

  @override
  Widget build(BuildContext context) {
    final showIncome = seriesFilter != InsightSeriesFilter.expensesOnly;
    final showExpense = seriesFilter != InsightSeriesFilter.incomeOnly;
    final incHeight = maxY > 0
        ? (point.income / maxY).clamp(0.0, 1.0) * maxBarHeight
        : 0.0;
    final expHeight = maxY > 0
        ? (point.expense / maxY).clamp(0.0, 1.0) * maxBarHeight
        : 0.0;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 2),
      decoration: BoxDecoration(
        color: isHighlighted ? const Color(0x08064E3B) : Colors.transparent,
        borderRadius: BorderRadius.circular(6),
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.bottomCenter,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            if (showIncome && incHeight > 0)
              Container(
                width: 8,
                height: math.max(incHeight, 4),
                decoration: const BoxDecoration(
                  color: Color(0xFF064E3B),
                  borderRadius: BorderRadius.vertical(top: Radius.circular(3)),
                ),
              ),
            if (showIncome && showExpense && incHeight > 0 && expHeight > 0)
              const SizedBox(width: 3),
            if (showExpense && expHeight > 0)
              Container(
                width: 8,
                height: math.max(expHeight, 4),
                decoration: const BoxDecoration(
                  color: Color(0xFFBBF7D0),
                  borderRadius: BorderRadius.vertical(top: Radius.circular(3)),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _ChartTooltipCard extends StatelessWidget {
  final MonthlyIncomeExpensePoint point;
  final InsightSeriesFilter seriesFilter;

  const _ChartTooltipCard({required this.point, required this.seriesFilter});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 124,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFF1F5F9)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x180F172A),
            blurRadius: 14,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            point.monthName,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: Color(0xFF064E3B),
            ),
          ),
          const SizedBox(height: 6),
          if (seriesFilter != InsightSeriesFilter.expensesOnly)
            _TooltipRow(
              dotColor: const Color(0xFF064E3B),
              label: 'Inc: ${formatBooksInr(point.income)}',
            ),
          if (seriesFilter == InsightSeriesFilter.incomeAndExpenses)
            const SizedBox(height: 3),
          if (seriesFilter != InsightSeriesFilter.incomeOnly)
            _TooltipRow(
              dotColor: const Color(0xFFD1FAE5),
              label: 'Exp: ${formatBooksInr(point.expense)}',
            ),
        ],
      ),
    );
  }
}

class _TooltipRow extends StatelessWidget {
  final Color dotColor;
  final String label;

  const _TooltipRow({required this.dotColor, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 7,
          height: 7,
          decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: Color(0xFF334155),
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

/// Bottom Fund Segregation summary card matching Screenshot 2.
class BooksConsoleFundSegregationCard extends StatelessWidget {
  final FundSegregationSummary summary;
  final VoidCallback onManage;

  const BooksConsoleFundSegregationCard({
    super.key,
    required this.summary,
    required this.onManage,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isCompact = constraints.maxWidth < 560;
          final tiles = [
            _SegregationMetricTile(
              icon: LucideIcons.wallet,
              iconColor: const Color(0xFF7C3AED),
              iconBg: const Color(0xFFF3E8FF),
              label: 'ACTIVE WALLETS',
              value: '${summary.activeWalletsCount} Established',
            ),
            _SegregationMetricTile(
              icon: LucideIcons.plus,
              iconColor: const Color(0xFF15803D),
              iconBg: const Color(0xFFDCFCE7),
              label: 'TARGET SAVED',
              value: formatBooksInr(summary.targetSavedAmount),
            ),
          ];

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Expanded(
                    child: Text(
                      'Fund Segregation',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF0F172A),
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  TextButton(
                    onPressed: onManage,
                    style: TextButton.styleFrom(
                      foregroundColor: const Color(0xFF15803D),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      textStyle: const TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    child: const Text('Manage'),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              if (isCompact) ...[
                tiles[0],
                const SizedBox(height: 10),
                tiles[1],
              ] else
                Row(
                  children: [
                    Expanded(child: tiles[0]),
                    const SizedBox(width: 14),
                    Expanded(child: tiles[1]),
                  ],
                ),
            ],
          );
        },
      ),
    );
  }
}

class _SegregationMetricTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final Color iconBg;
  final String label;
  final String value;

  const _SegregationMetricTile({
    required this.icon,
    required this.iconColor,
    required this.iconBg,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFF1F5F9)),
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 15, color: iconColor),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 9.5,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF64748B),
                    letterSpacing: 0.3,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF0F172A),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DashedActionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final EdgeInsetsGeometry padding;
  final VoidCallback onTap;

  const _DashedActionButton({
    required this.label,
    required this.icon,
    required this.padding,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: const _DashedRoundedBorderPainter(
        color: Color(0xFFCBD5E1),
        radius: 9,
      ),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(9),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(9),
          child: Padding(
            padding: padding,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 13, color: const Color(0xFF475569)),
                const SizedBox(width: 6),
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF334155),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DashedRoundedBorderPainter extends CustomPainter {
  final Color color;
  final double radius;

  const _DashedRoundedBorderPainter({
    required this.color,
    required this.radius,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          (Offset.zero & size).deflate(0.5),
          Radius.circular(radius),
        ),
      );
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1
      ..color = color;
    for (final metric in path.computeMetrics()) {
      for (double dist = 0; dist < metric.length; dist += 7) {
        canvas.drawPath(metric.extractPath(dist, dist + 4), paint);
      }
    }
  }

  @override
  bool shouldRepaint(_DashedRoundedBorderPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.radius != radius;
}

class _HorizontalDashedLinePainter extends CustomPainter {
  final Color color;

  const _HorizontalDashedLinePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1;
    for (double x = 0; x < size.width; x += 6) {
      canvas.drawLine(
        Offset(x, size.height / 2),
        Offset(math.min(x + 3, size.width), size.height / 2),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_HorizontalDashedLinePainter oldDelegate) =>
      oldDelegate.color != color;
}

/// Interactive dialog for Customise Dashboard & + Add Cards.
class BooksConsoleCustomizeDialog extends StatelessWidget {
  final BooksConsoleState state;
  final BooksConsoleViewModel viewModel;

  const BooksConsoleCustomizeDialog({
    super.key,
    required this.state,
    required this.viewModel,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      title: const Text(
        'Customise Dashboard',
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: Color(0xFF064E3B),
        ),
      ),
      content: SizedBox(
        width: 380,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              activeThumbColor: const Color(0xFF156B45),
              title: const Text(
                'Summary KPI Cards',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
              ),
              value: state.showKpiRow,
              onChanged: (v) => viewModel.updateSectionVisibility(showKpiRow: v),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              activeThumbColor: const Color(0xFF156B45),
              title: const Text(
                'Quick Action Center',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
              ),
              value: state.showQuickActions,
              onChanged: (v) =>
                  viewModel.updateSectionVisibility(showQuickActions: v),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              activeThumbColor: const Color(0xFF156B45),
              title: const Text(
                'Income vs Expense Chart',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
              ),
              value: state.showIncomeVsExpense,
              onChanged: (v) =>
                  viewModel.updateSectionVisibility(showIncomeVsExpense: v),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              activeThumbColor: const Color(0xFF156B45),
              title: const Text(
                'Fund Segregation Card',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
              ),
              value: state.showFundSegregation,
              onChanged: (v) =>
                  viewModel.updateSectionVisibility(showFundSegregation: v),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Done'),
        ),
      ],
    );
  }
}

/// Interactive dialog for toggling Quick Action Center shortcuts.
class BooksConsoleShortcutsDialog extends StatelessWidget {
  final BooksConsoleState state;
  final BooksConsoleViewModel viewModel;

  const BooksConsoleShortcutsDialog({
    super.key,
    required this.state,
    required this.viewModel,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      title: const Text(
        'Manage Shortcuts',
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: Color(0xFF064E3B),
        ),
      ),
      content: SizedBox(
        width: 380,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final shortcut in defaultDashboardShortcuts)
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                activeColor: const Color(0xFF156B45),
                title: Text(
                  shortcut.label,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                secondary: Icon(
                  shortcut.icon,
                  size: 16,
                  color: shortcut.iconColor,
                ),
                value: state.enabledShortcutIds.contains(shortcut.id),
                onChanged: (_) => viewModel.toggleShortcut(shortcut.id),
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Done'),
        ),
      ],
    );
  }
}
