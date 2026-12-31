import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/localization/l10n_ext.dart';
import '../../../core/theme/app_colors.dart';
import '../../dashboard/analytics/dashboard_analytics_aggregator.dart';
import 'reports_aggregator.dart';

/// Top **Finance Analytics** card (`Income vs Expense comparison` across Jan–Dec).
class FinanceAnalyticsCard extends StatefulWidget {
  final ReportsViewSnapshot snapshot;
  final List<int> availableYears;
  final ValueChanged<int> onYearChanged;
  final ValueChanged<FinanceAnalyticsFilter> onFilterChanged;

  const FinanceAnalyticsCard({
    super.key,
    required this.snapshot,
    required this.availableYears,
    required this.onYearChanged,
    required this.onFilterChanged,
  });

  @override
  State<FinanceAnalyticsCard> createState() => _FinanceAnalyticsCardState();
}

class _FinanceAnalyticsCardState extends State<FinanceAnalyticsCard> {
  int? _activeMonthIndex;

  @override
  Widget build(BuildContext context) {
    final buckets = widget.snapshot.monthlyBuckets;
    final filter = widget.snapshot.analyticsFilter;

    double maxVal = 0.0;
    for (final b in buckets) {
      if (filter != FinanceAnalyticsFilter.expensesOnly) {
        maxVal = math.max(maxVal, b.income);
      }
      if (filter != FinanceAnalyticsFilter.incomeOnly) {
        maxVal = math.max(maxVal, b.expense);
      }
    }
    final ceiling = maxVal <= 0 ? 50000.0 : (maxVal * 1.15);

    final activeBucket =
        (_activeMonthIndex != null &&
            _activeMonthIndex! >= 0 &&
            _activeMonthIndex! < buckets.length)
        ? buckets[_activeMonthIndex!]
        : null;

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
              final l = Localizations.of<AppLocalizations>(
                context,
                AppLocalizations,
              );
              final narrow = constraints.maxWidth < 560;
              final titleBlock = Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l?.reportFinanceAnalytics ?? 'Finance Analytics',
                    style: const TextStyle(
                      fontSize: 16.5,
                      fontWeight: FontWeight.w800,
                      color: AppColors.darkText,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    l?.reportIncomeVsExpenseComp ??
                        'Income vs Expense comparison',
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: AppColors.secondaryText,
                    ),
                  ),
                ],
              );

              final controls = Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _YearDropdownChip(
                    value: widget.snapshot.analyticsYear,
                    years: widget.availableYears,
                    onChanged: widget.onYearChanged,
                  ),
                  _FilterDropdownChip(
                    value: filter,
                    onChanged: widget.onFilterChanged,
                  ),
                ],
              );

              if (narrow) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [titleBlock, const SizedBox(height: 10), controls],
                );
              }
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(child: titleBlock),
                  const SizedBox(width: 12),
                  controls,
                ],
              );
            },
          ),
          if (activeBucket != null) ...[
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              decoration: BoxDecoration(
                color: const Color(0xFF0F172A),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Wrap(
                spacing: 14,
                runSpacing: 4,
                children: [
                  Text(
                    '${activeBucket.label} ${widget.snapshot.analyticsYear}',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    '${Localizations.of<AppLocalizations>(context, AppLocalizations)?.navIncome ?? 'Income'}: ${formatInrCurrency(activeBucket.income)}',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF34D399),
                    ),
                  ),
                  Text(
                    '${Localizations.of<AppLocalizations>(context, AppLocalizations)?.navExpense ?? 'Expense'}: ${formatInrCurrency(activeBucket.expense)}',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFFFCA5A5),
                    ),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 18),
          SizedBox(
            height: 220,
            child: Row(
              children: [
                SizedBox(
                  width: 56,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      _axisText(ceiling.round().toString()),
                      _axisText((ceiling * 0.8).round().toString()),
                      _axisText((ceiling * 0.6).round().toString()),
                      _axisText((ceiling * 0.4).round().toString()),
                      _axisText((ceiling * 0.2).round().toString()),
                      _axisText('₹0'),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      void pickMonth(double dx) {
                        if (constraints.maxWidth <= 0) return;
                        final idx = ((dx / constraints.maxWidth) * 12)
                            .floor()
                            .clamp(0, 11);
                        if (_activeMonthIndex != idx) {
                          setState(() => _activeMonthIndex = idx);
                        }
                      }

                      return MouseRegion(
                        onHover: (e) => pickMonth(e.localPosition.dx),
                        onExit: (_) => setState(() => _activeMonthIndex = null),
                        child: GestureDetector(
                          onTapDown: (d) => pickMonth(d.localPosition.dx),
                          child: CustomPaint(
                            size: Size(constraints.maxWidth, 220),
                            painter: _MonthlyBarsPainter(
                              buckets: buckets,
                              maxY: ceiling,
                              filter: filter,
                              activeIndex: _activeMonthIndex,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.only(left: 66),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final veryNarrow = constraints.maxWidth < 340;
                return Row(
                  children: buckets.map((b) {
                    final label = veryNarrow
                        ? b.label.substring(0, 1)
                        : b.label;
                    return Expanded(
                      child: Center(
                        child: Text(
                          label,
                          maxLines: 1,
                          overflow: TextOverflow.clip,
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                            color: AppColors.secondaryText,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _axisText(String text) {
    return Text(
      text,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: const TextStyle(
        fontSize: 10.5,
        fontWeight: FontWeight.w500,
        color: AppColors.secondaryText,
      ),
    );
  }
}

class _YearDropdownChip extends StatelessWidget {
  final int value;
  final List<int> years;
  final ValueChanged<int> onChanged;

  const _YearDropdownChip({
    required this.value,
    required this.years,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(9),
        border: Border.all(color: AppColors.border),
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerLeft,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              LucideIcons.calendar,
              size: 13.5,
              color: AppColors.secondaryText,
            ),
            const SizedBox(width: 6),
            DropdownButtonHideUnderline(
              child: DropdownButton<int>(
                value: value,
                isDense: true,
                icon: const Icon(
                  LucideIcons.chevronDown,
                  size: 14,
                  color: AppColors.secondaryText,
                ),
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: AppColors.darkText,
                ),
                items: years
                    .map(
                      (y) => DropdownMenuItem<int>(value: y, child: Text('$y')),
                    )
                    .toList(),
                onChanged: (v) {
                  if (v != null) onChanged(v);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterDropdownChip extends StatelessWidget {
  final FinanceAnalyticsFilter value;
  final ValueChanged<FinanceAnalyticsFilter> onChanged;

  const _FilterDropdownChip({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(9),
        border: Border.all(color: AppColors.border),
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerLeft,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              LucideIcons.filter,
              size: 13.5,
              color: AppColors.secondaryText,
            ),
            const SizedBox(width: 6),
            DropdownButtonHideUnderline(
              child: DropdownButton<FinanceAnalyticsFilter>(
                value: value,
                isDense: true,
                icon: const Icon(
                  LucideIcons.chevronDown,
                  size: 14,
                  color: AppColors.secondaryText,
                ),
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: AppColors.darkText,
                ),
                items: FinanceAnalyticsFilter.values
                    .map(
                      (f) => DropdownMenuItem<FinanceAnalyticsFilter>(
                        value: f,
                        child: Text(switch (f) {
                          FinanceAnalyticsFilter.incomeAndExpenses =>
                            Localizations.of<AppLocalizations>(
                                  context,
                                  AppLocalizations,
                                )?.reportIncomeAndExpensesOpt ??
                                f.label,
                          FinanceAnalyticsFilter.incomeOnly =>
                            Localizations.of<AppLocalizations>(
                                  context,
                                  AppLocalizations,
                                )?.reportIncomeOnlyOpt ??
                                f.label,
                          FinanceAnalyticsFilter.expensesOnly =>
                            Localizations.of<AppLocalizations>(
                                  context,
                                  AppLocalizations,
                                )?.reportExpensesOnlyOpt ??
                                f.label,
                        }),
                      ),
                    )
                    .toList(),
                onChanged: (v) {
                  if (v != null) onChanged(v);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MonthlyBarsPainter extends CustomPainter {
  final List<ReportMonthlyBucket> buckets;
  final double maxY;
  final FinanceAnalyticsFilter filter;
  final int? activeIndex;

  const _MonthlyBarsPainter({
    required this.buckets,
    required this.maxY,
    required this.filter,
    this.activeIndex,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = const Color(0xFFF1F5F9)
      ..strokeWidth = 1;

    for (int i = 0; i <= 5; i++) {
      final y = (size.height / 5) * i;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final slotWidth = size.width / 12.0;
    final singleWidth = math.min(18.0, math.max(8.0, slotWidth * 0.24));
    final safeMaxY = math.max(1.0, maxY);

    for (int i = 0; i < buckets.length; i++) {
      final b = buckets[i];
      final centerX = slotWidth * i + slotWidth / 2;

      if (activeIndex == i) {
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(slotWidth * i + 2, 0, slotWidth - 4, size.height),
            const Radius.circular(8),
          ),
          Paint()..color = const Color(0xFFF8FAFC),
        );
      }

      if (filter == FinanceAnalyticsFilter.incomeAndExpenses) {
        final hasInc = b.income > 0;
        final hasExp = b.expense > 0;
        if (hasInc && hasExp) {
          final pairedW = math.min(12.0, math.max(5.0, slotWidth * 0.17));
          _drawPillBar(
            canvas,
            centerX - pairedW - 1.5,
            pairedW,
            (b.income / safeMaxY).clamp(0.0, 1.0) * size.height,
            size.height,
            const Color(0xFF059669),
          );
          _drawPillBar(
            canvas,
            centerX + 1.5,
            pairedW,
            (b.expense / safeMaxY).clamp(0.0, 1.0) * size.height,
            size.height,
            const Color(0xFF1E293B),
          );
        } else if (hasInc) {
          _drawPillBar(
            canvas,
            centerX - singleWidth / 2,
            singleWidth,
            (b.income / safeMaxY).clamp(0.0, 1.0) * size.height,
            size.height,
            const Color(0xFF1E293B),
          );
        } else if (hasExp) {
          _drawPillBar(
            canvas,
            centerX - singleWidth / 2,
            singleWidth,
            (b.expense / safeMaxY).clamp(0.0, 1.0) * size.height,
            size.height,
            const Color(0xFF1E293B),
          );
        }
      } else if (filter == FinanceAnalyticsFilter.incomeOnly && b.income > 0) {
        _drawPillBar(
          canvas,
          centerX - singleWidth / 2,
          singleWidth,
          (b.income / safeMaxY).clamp(0.0, 1.0) * size.height,
          size.height,
          const Color(0xFF059669),
        );
      } else if (filter == FinanceAnalyticsFilter.expensesOnly &&
          b.expense > 0) {
        _drawPillBar(
          canvas,
          centerX - singleWidth / 2,
          singleWidth,
          (b.expense / safeMaxY).clamp(0.0, 1.0) * size.height,
          size.height,
          const Color(0xFFEF4444),
        );
      }
    }
  }

  void _drawPillBar(
    Canvas canvas,
    double left,
    double width,
    double barHeight,
    double totalHeight,
    Color color,
  ) {
    final h = math.max(barHeight, 4.0);
    final rect = Rect.fromLTWH(left, totalHeight - h, width, h);
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, const Radius.circular(6)),
      Paint()..color = color,
    );
  }

  @override
  bool shouldRepaint(covariant _MonthlyBarsPainter oldDelegate) {
    return oldDelegate.buckets != buckets ||
        oldDelegate.maxY != maxY ||
        oldDelegate.filter != filter ||
        oldDelegate.activeIndex != activeIndex;
  }
}
