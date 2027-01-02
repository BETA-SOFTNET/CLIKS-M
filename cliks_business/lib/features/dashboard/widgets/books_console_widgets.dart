import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/localization/l10n_ext.dart';
import '../../../core/navigation/navigation_provider.dart';
import '../../../core/theme/app_colors.dart';
import '../models/books_console_models.dart';
import '../viewmodels/books_console_view_model.dart';

String _localizedShortcutLabel(
  AppLocalizations l10n,
  DashboardShortcutItem shortcut,
) {
  if (shortcut.id == 'loan_map') {
    return shortcut.label;
  }
  switch (shortcut.route) {
    case AppRoute.accounting:
      return l10n.navAccounts;
    case AppRoute.purchase:
    case AppRoute.purchaseDetails:
      return l10n.navPurchases;
    case AppRoute.income:
      return l10n.navIncome;
    case AppRoute.expenses:
      return l10n.expenseTitle;
    case AppRoute.people:
      return l10n.navPeople;
    case AppRoute.segregation:
      return l10n.navSegregation;
    case AppRoute.planner:
      return l10n.navPlanner;
    case AppRoute.splitCollect:
      return l10n.navSplitCollect;
    case AppRoute.falc:
      return l10n.navFalc;
    case AppRoute.reports:
      return l10n.navReport;
    case AppRoute.transaction:
      return l10n.txnTitle;
    case AppRoute.settings:
      return l10n.navSettings;
    case AppRoute.auditHub:
      return l10n.navFinPro;
    default:
      return shortcut.label;
  }
}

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
  final DateTime? customFromDate;
  final DateTime? customToDate;
  final ValueChanged<BooksConsoleTimeframe> onSelectTimeframe;
  final void Function({DateTime? from, DateTime? to})? onSelectCustomRange;
  final VoidCallback onCustomiseDashboard;

  const BooksConsoleHeaderBanner({
    super.key,
    required this.selectedTimeframe,
    this.customFromDate,
    this.customToDate,
    required this.onSelectTimeframe,
    this.onSelectCustomRange,
    required this.onCustomiseDashboard,
  });

  String get _timeframeLabel => selectedTimeframe.label;

  String _formatDmy(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}-${d.month.toString().padLeft(2, '0')}-${d.year}';

  Widget _buildDateRangeBar(BuildContext context) {
    final now = DateTime.now();
    final from = customFromDate ?? DateTime(now.year, now.month, 1);
    final to = customToDate ?? DateTime(now.year, now.month, now.day);

    Widget datePill(DateTime date, VoidCallback onTap) {
      return InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: const Color(0xFFD5E3DA)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                _formatDmy(date),
                style: const TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF0F172A),
                ),
              ),
              const SizedBox(width: 6),
              const Icon(
                LucideIcons.calendar,
                size: 12,
                color: Color(0xFF475569),
              ),
            ],
          ),
        ),
      );
    }

    return Container(
      margin: const EdgeInsets.only(top: 10),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF166534)),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              LucideIcons.calendar,
              size: 14,
              color: Color(0xFF166534),
            ),
            const SizedBox(width: 6),
            Text(
              context.l10n.dashFromLabel,
              style: const TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
                color: Color(0xFF475569),
              ),
            ),
            const SizedBox(width: 6),
            datePill(from, () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: from,
                firstDate: DateTime(2020),
                lastDate: DateTime(2035),
              );
              if (picked != null) {
                onSelectCustomRange?.call(from: picked);
              }
            }),
            const SizedBox(width: 8),
            Text(
              context.l10n.dashToLabel,
              style: const TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
                color: Color(0xFF475569),
              ),
            ),
            const SizedBox(width: 6),
            datePill(to, () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: to,
                firstDate: DateTime(2020),
                lastDate: DateTime(2035),
              );
              if (picked != null) {
                onSelectCustomRange?.call(to: picked);
              }
            }),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = AppColors.of(context);
    return LayoutBuilder(
      builder: (context, constraints) {
        final isCompact = constraints.maxWidth < 960;
        final titleBlock = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              l10n.dashboardTitle,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: theme.isDark
                    ? theme.primaryText
                    : const Color(0xFF064E3B),
                letterSpacing: -0.3,
                height: 1.2,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              l10n.dashSubtitle,
              style: TextStyle(
                fontSize: 12.5,
                color: theme.isDark
                    ? theme.secondaryText
                    : const Color(0xFF64748B),
                height: 1.35,
              ),
            ),
          ],
        );

        final timeframePills = Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: theme.isDark
                ? theme.cardSurface
                : Colors.white.withValues(alpha: 0.92),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: theme.isDark ? theme.border : const Color(0xFFD5E3DA),
            ),
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final tf in BooksConsoleTimeframe.values)
                  InkWell(
                    onTap: () => onSelectTimeframe(tf),
                    borderRadius: BorderRadius.circular(20),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 160),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 13,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: tf == selectedTimeframe
                            ? const Color(0xFF17633D)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (tf == BooksConsoleTimeframe.calendar) ...[
                            Icon(
                              LucideIcons.calendar,
                              size: 13,
                              color: tf == selectedTimeframe
                                  ? Colors.white
                                  : (theme.isDark
                                        ? theme.secondaryText
                                        : const Color(0xFF334155)),
                            ),
                            const SizedBox(width: 5),
                          ],
                          Text(
                            tf.localizedLabel(l10n),
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: tf == selectedTimeframe
                                  ? FontWeight.w700
                                  : FontWeight.w600,
                              color: tf == selectedTimeframe
                                  ? Colors.white
                                  : (theme.isDark
                                        ? theme.secondaryText
                                        : const Color(0xFF334155)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );

        final customiseButton = ElevatedButton.icon(
          onPressed: onCustomiseDashboard,
          icon: const Icon(LucideIcons.slidersHorizontal, size: 13.5),
          label: Text(l10n.dashCustomiseDashboard),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF156B45),
            foregroundColor: Colors.white,
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
            minimumSize: const Size(0, 36),
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            textStyle: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(9),
            ),
          ),
        );

        return LayoutBuilder(
          builder: (context, constraints2) {
            final isMobileCard = constraints.maxWidth < 760;
            if (isMobileCard) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF14532D), Color(0xFF166534)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF14532D).withValues(alpha: 0.16),
                      blurRadius: 10,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: PopupMenuButton<BooksConsoleTimeframe>(
                        initialValue: selectedTimeframe,
                        onSelected: onSelectTimeframe,
                        color: const Color(0xFFF6F7F5),
                        offset: const Offset(0, 40),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        itemBuilder: (context) => [
                          for (final tf in BooksConsoleTimeframe.values)
                            PopupMenuItem<BooksConsoleTimeframe>(
                              value: tf,
                              height: 44,
                              child: Text(
                                tf.label,
                                style: TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: tf == selectedTimeframe
                                      ? FontWeight.w700
                                      : FontWeight.w500,
                                  color: const Color(0xFF0F172A),
                                ),
                              ),
                            ),
                        ],
                        child: Container(
                          height: 36,
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.22),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                LucideIcons.calendar,
                                size: 14,
                                color: Colors.white,
                              ),
                              const SizedBox(width: 7),
                              Flexible(
                                child: Text(
                                  _timeframeLabel,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 6),
                              const Icon(
                                LucideIcons.chevronDown,
                                size: 14,
                                color: Colors.white,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: InkWell(
                        onTap: onCustomiseDashboard,
                        borderRadius: BorderRadius.circular(10),
                        child: Container(
                          height: 36,
                          padding: const EdgeInsets.symmetric(horizontal: 13),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.22),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                LucideIcons.slidersHorizontal,
                                size: 14,
                                color: Colors.white,
                              ),
                              const SizedBox(width: 7),
                              Flexible(
                                child: Text(
                                  l10n.dashCustomize,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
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
              if (selectedTimeframe == BooksConsoleTimeframe.calendar)
                _buildDateRangeBar(context),
            ],
          );
        }

            return Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(
                horizontal: isCompact ? 18 : 24,
                vertical: isCompact ? 16 : 20,
              ),
              decoration: BoxDecoration(
                color: const Color(0xFFEEF7F2),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (isCompact) ...[
                    titleBlock,
                    const SizedBox(height: 14),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        timeframePills,
                        customiseButton,
                      ],
                    ),
                  ] else
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(top: 2),
                            child: titleBlock,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            timeframePills,
                            const SizedBox(height: 10),
                            customiseButton,
                          ],
                        ),
                      ],
                    ),
                  if (selectedTimeframe == BooksConsoleTimeframe.calendar)
                    Align(
                      alignment: Alignment.centerRight,
                      child: _buildDateRangeBar(context),
                    ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}



/// 6-card KPI summary row with colored top accent strips (desktop) and
/// horizontally scrollable cards with dot indicators (mobile).
class BooksConsoleKpiRow extends StatefulWidget {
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
  State<BooksConsoleKpiRow> createState() => _BooksConsoleKpiRowState();
}

class _BooksConsoleKpiRowState extends State<BooksConsoleKpiRow> {
  final ScrollController _scrollController = ScrollController();
  int _activeDot = 0;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final maxExtent = _scrollController.position.maxScrollExtent;
    if (maxExtent <= 0) return;
    final ratio = (_scrollController.offset / maxExtent).clamp(0.0, 1.0);
    final idx = (ratio * 5).round().clamp(0, 5);
    if (idx != _activeDot) {
      setState(() => _activeDot = idx);
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final kpis = widget.kpis;
    final items = <_KpiCardSpec>[
      _KpiCardSpec(
        label: l10n.dashboardTotalIncome.toUpperCase(),
        value: formatBooksInr(kpis.totalIncome),
        subtitle: l10n.dashIncomeRecorded,
        subtitleColor: const Color(0xFF16A34A),
        accentColor: const Color(0xFF16A34A),
        iconBg: const Color(0xFFDCFCE7),
        icon: LucideIcons.arrowUpRight,
        onTap: widget.onTapIncome,
      ),
      _KpiCardSpec(
        label: l10n.acctTotalExpensesUpper,
        value: formatBooksInr(kpis.totalExpenses),
        subtitle: l10n.dashRecordedSpend,
        subtitleColor: const Color(0xFF6B7280),
        accentColor: const Color(0xFFEF4444),
        iconBg: const Color(0xFFFEE2E2),
        icon: LucideIcons.arrowDownLeft,
        onTap: widget.onTapExpenses,
      ),
      _KpiCardSpec(
        label: l10n.dashboardNetBalance.toUpperCase(),
        value: formatBooksInr(kpis.netBalance),
        subtitle: kpis.netBalance >= 0
            ? l10n.dashSafeToSpend
            : l10n.dashDeficitBalance,
        subtitleColor: kpis.netBalance >= 0
            ? const Color(0xFF16A34A)
            : const Color(0xFFDC2626),
        accentColor: const Color(0xFF059669),
        iconBg: const Color(0xFFDCFCE7),
        icon: LucideIcons.wallet,
        onTap: widget.onTapNetBalance,
      ),
      _KpiCardSpec(
        label: l10n.dashActiveInvestmentsUpper,
        value: formatBooksInr(kpis.activeInvestments),
        subtitle: l10n.dashPortfolioValue,
        subtitleColor: const Color(0xFF2563EB),
        accentColor: const Color(0xFF2563EB),
        iconBg: const Color(0xFFEFF6FF),
        icon: LucideIcons.landmark,
        onTap: widget.onTapInvestments,
      ),
      _KpiCardSpec(
        label: l10n.dashActivePeopleUpper,
        value: l10n.dashContactsCount(kpis.activePeopleCount),
        subtitle: l10n.dashSavedContacts,
        subtitleColor: const Color(0xFFD97706),
        accentColor: const Color(0xFFF59E0B),
        iconBg: const Color(0xFFFEF3C7),
        icon: LucideIcons.users,
        onTap: widget.onTapPeople,
      ),
      _KpiCardSpec(
        label: l10n.dashActiveSegregationsUpper,
        value: l10n.dashRecordsCount(kpis.activeSegregationsCount),
        subtitle: l10n.dashActiveGoals,
        subtitleColor: const Color(0xFF059669),
        accentColor: const Color(0xFF10B981),
        iconBg: const Color(0xFFECFDF5),
        icon: LucideIcons.layers,
        onTap: widget.onTapSegregations,
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        if (width < 760) {
          return Column(
            children: [
              SizedBox(
                height: 88,
                child: ListView.separated(
                  controller: _scrollController,
                  scrollDirection: Axis.horizontal,
                  itemCount: items.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 8),
                  itemBuilder: (_, index) {
                    final item = items[index];
                    final isDark =
                        Theme.of(context).brightness == Brightness.dark;
                    final themeColors = AppColors.of(context);
                    return InkWell(
                      onTap: item.onTap,
                      borderRadius: BorderRadius.circular(11),
                      child: Container(
                        width: 132,
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: isDark
                              ? themeColors.cardSurface
                              : Colors.white,
                          borderRadius: BorderRadius.circular(11),
                          border: Border.all(
                            color: isDark
                                ? themeColors.border
                                : const Color(0xFFE5E7EB),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.02),
                              blurRadius: 6,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    item.label.replaceAll('\n', ' '),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 9,
                                      fontWeight: FontWeight.w700,
                                      color: isDark
                                          ? themeColors.secondaryText
                                          : const Color(0xFF6B7280),
                                      letterSpacing: 0.3,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Container(
                                  width: 22,
                                  height: 22,
                                  decoration: BoxDecoration(
                                    color: isDark
                                        ? item.accentColor.withValues(
                                            alpha: 0.18,
                                          )
                                        : item.iconBg,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    item.icon,
                                    size: 12,
                                    color: item.accentColor,
                                  ),
                                ),
                              ],
                            ),
                            FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: Alignment.centerLeft,
                              child: Text(
                                item.value,
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                  color: isDark
                                      ? themeColors.primaryText
                                      : const Color(0xFF111827),
                                ),
                              ),
                            ),
                            Text(
                              item.subtitle,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                                color: item.subtitleColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(items.length, (i) {
                  final active = i == _activeDot;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    width: active ? 18 : 5,
                    height: 5,
                    decoration: BoxDecoration(
                      color: active
                          ? const Color(0xFF14532D)
                          : const Color(0xFFCBD5E1),
                      borderRadius: BorderRadius.circular(99),
                    ),
                  );
                }),
              ),
            ],
          );
        }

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
  final String subtitle;
  final Color subtitleColor;
  final Color accentColor;
  final Color iconBg;
  final IconData icon;
  final VoidCallback onTap;

  const _KpiCardSpec({
    required this.label,
    required this.value,
    required this.subtitle,
    required this.subtitleColor,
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
          child: Builder(
            builder: (context) {
              final theme = AppColors.of(context);
              return Container(
                constraints: const BoxConstraints(minHeight: 84),
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: theme.isDark ? theme.cardSurface : Colors.white,
                  borderRadius: BorderRadius.circular(11),
                  border: Border.all(
                    color: _hovered
                        ? widget.spec.accentColor.withValues(alpha: 0.45)
                        : (theme.isDark
                              ? theme.border
                              : const Color(0xFFE5E7EB)),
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
                                  style: TextStyle(
                                    fontSize: 9.5,
                                    fontWeight: FontWeight.w700,
                                    color: theme.isDark
                                        ? theme.secondaryText
                                        : const Color(0xFF475569),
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
                                  color: theme.isDark
                                      ? widget.spec.accentColor.withValues(
                                          alpha: 0.16,
                                        )
                                      : widget.spec.iconBg,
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
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              color: theme.isDark
                                  ? theme.primaryText
                                  : const Color(0xFF0F172A),
                              height: 1.15,
                              fontFeatures: const [
                                FontFeature.tabularFigures(),
                              ],
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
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
    final isMobile = MediaQuery.sizeOf(context).width < 760;

    if (isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: const Color(0xFFDCFCE7),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  LucideIcons.zap,
                  size: 14,
                  color: Color(0xFF16A34A),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  context.l10n.dashQuickActionCenter,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w800,
                    color: Theme.of(context).brightness == Brightness.dark
                        ? AppColors.of(context).primaryText
                        : const Color(0xFF0F172A),
                  ),
                ),
              ),
              InkWell(
                onTap: onManageShortcuts,
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 11,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Theme.of(context).brightness == Brightness.dark
                        ? AppColors.of(context).cardSurface
                        : const Color(0xFFECFDF5),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: Theme.of(context).brightness == Brightness.dark
                          ? AppColors.of(context).border
                          : const Color(0xFFBBF7D0),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        LucideIcons.layoutGrid,
                        size: 13,
                        color: Theme.of(context).brightness == Brightness.dark
                            ? AppColors.of(context).primaryText
                            : const Color(0xFF166534),
                      ),
                      const SizedBox(width: 5),
                      Text(
                        context.l10n.dashManage,
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                          color: Theme.of(context).brightness == Brightness.dark
                              ? AppColors.of(context).primaryText
                              : const Color(0xFF166534),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          if (shortcuts.isNotEmpty) ...[
            const SizedBox(height: 10),
            GridView.builder(
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: shortcuts.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                childAspectRatio: 0.98,
              ),
              itemBuilder: (context, index) {
                final shortcut = shortcuts[index];
                final isDark = Theme.of(context).brightness == Brightness.dark;
                return InkWell(
                  onTap: () => onTapShortcut(shortcut),
                  borderRadius: BorderRadius.circular(12),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: isDark
                              ? shortcut.iconColor.withValues(alpha: 0.16)
                              : shortcut.iconBackground,
                          borderRadius: BorderRadius.circular(13),
                        ),
                        child: Icon(
                          shortcut.icon,
                          size: 19,
                          color: shortcut.iconColor,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        _localizedShortcutLabel(context.l10n, shortcut),
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w600,
                          color: isDark
                              ? AppColors.of(context).primaryText
                              : const Color(0xFF334155),
                          height: 1.15,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.l10n.dashQuickActionCenter,
          style: TextStyle(
            fontSize: 13.5,
            fontWeight: FontWeight.w700,
            color: AppColors.of(context).isDark
                ? AppColors.of(context).primaryText
                : const Color(0xFF0F172A),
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
              label: context.l10n.dashManageShortcuts,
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
    final theme = AppColors.of(context);
    return Material(
      color: theme.isDark ? theme.cardSurface : Colors.white,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: theme.isDark ? theme.border : const Color(0xFFE5E7EB),
            ),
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
                  color: theme.isDark
                      ? shortcut.iconColor.withValues(alpha: 0.16)
                      : shortcut.iconBackground,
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
                _localizedShortcutLabel(context.l10n, shortcut),
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: theme.isDark
                      ? theme.primaryText
                      : const Color(0xFF1E293B),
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
    final l10n = context.l10n;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final themeColors = AppColors.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                l10n.dashFinancialInsights,
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  color: isDark
                      ? themeColors.primaryText
                      : const Color(0xFF0F172A),
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 8),
            _DashedActionButton(
              label: l10n.dashAddCards,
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
              color: isDark ? themeColors.cardSurface : Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isDark ? themeColors.border : const Color(0xFFE5E7EB),
              ),
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isCompact = constraints.maxWidth < 640;
                final headerLeft = Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.reportIncomeVsExpenseTitle,
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: isDark
                            ? themeColors.primaryGreen
                            : const Color(0xFF064E3B),
                      ),
                    ),
                  ],
                );

                final minTopYear = DateTime.now().year > 2027
                    ? DateTime.now().year
                    : 2027;
                final effectiveYears = <int>{
                  for (var y = minTopYear; y >= 2024; y--) y,
                  ...availableYears,
                  data.selectedYear,
                }.toList()
                  ..sort((a, b) => b.compareTo(a));

                final controls = Row(
                  mainAxisSize: isCompact ? MainAxisSize.max : MainAxisSize.min,
                  children: [
                    _CompactDropdownChip<int>(
                      icon: LucideIcons.calendar,
                      value: data.selectedYear,
                      labelBuilder: (y) => '$y',
                      items: effectiveYears,
                      onSelected: onSelectYear,
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: _CompactDropdownChip<InsightSeriesFilter>(
                        icon: LucideIcons.filter,
                        value: seriesFilter,
                        labelBuilder: (f) => f.localizedLabel(l10n),
                        items: InsightSeriesFilter.values,
                        onSelected: onSelectFilter,
                      ),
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
    final theme = AppColors.of(context);
    return PopupMenuButton<T>(
      initialValue: value,
      onSelected: onSelected,
      color: theme.isDark ? theme.cardSurface : Colors.white,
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
                    ? (theme.isDark
                          ? theme.primaryGreen
                          : const Color(0xFF064E3B))
                    : (theme.isDark
                          ? theme.primaryText
                          : const Color(0xFF334155)),
              ),
            ),
          ),
      ],
      child: Container(
        height: 32,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: theme.isDark ? theme.secondarySurface : Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: theme.isDark ? theme.border : const Color(0xFFE2E8F0),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 13,
              color: theme.isDark
                  ? theme.secondaryText
                  : const Color(0xFF475569),
            ),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                labelBuilder(value),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w500,
                  color: theme.isDark
                      ? theme.primaryText
                      : const Color(0xFF1E293B),
                ),
              ),
            ),
            const SizedBox(width: 5),
            Icon(
              LucideIcons.chevronDown,
              size: 13,
              color: theme.isDark
                  ? theme.secondaryText
                  : const Color(0xFF64748B),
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
    final theme = AppColors.of(context);
    final maxY = _computeMaxY();
    final chartHeight = isCompact ? 220.0 : 270.0;
    final yAxisWidth = isCompact ? 48.0 : 64.0;
    const bottomAxisHeight = 26.0;
    const tickRowHeight = 14.0;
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
                      SizedBox(
                        height: tickRowHeight,
                        child: Row(
                          children: [
                            SizedBox(
                              width: yAxisWidth - 6,
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  formatBooksInr((maxY / 5) * i),
                                  maxLines: 1,
                                  softWrap: false,
                                  textAlign: TextAlign.left,
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: theme.isDark
                                        ? theme.secondaryText
                                        : const Color(0xFF64748B),
                                    fontFeatures: const [
                                      FontFeature.tabularFigures(),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: CustomPaint(
                                size: const Size(double.infinity, 1),
                                painter: _HorizontalDashedLinePainter(
                                  color: theme.isDark
                                      ? theme.border
                                      : (i == 0
                                            ? const Color(0xFFE2E8F0)
                                            : const Color(0xFFF1F5F9)),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),

              // Bars & interactive month hit columns
              Positioned(
                left: yAxisWidth,
                right: 0,
                top: 0,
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
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: tickRowHeight / 2,
                                    ),
                                    child: Align(
                                      alignment: Alignment.bottomCenter,
                                      child: _MonthBarPair(
                                        point: series[i],
                                        maxY: maxY,
                                        maxBarHeight: plotHeight - tickRowHeight,
                                        seriesFilter: seriesFilter,
                                        isHighlighted: activeIndex == i,
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  height: bottomAxisHeight,
                                  child: Center(
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 1,
                                      ),
                                      child: FittedBox(
                                        fit: BoxFit.scaleDown,
                                        child: Text(
                                          isCompact
                                              ? series[i].shortLabel
                                              : series[i].monthName,
                                          maxLines: 1,
                                          softWrap: false,
                                          style: TextStyle(
                                            fontSize: isCompact ? 9.5 : 10,
                                            fontWeight: activeIndex == i
                                                ? FontWeight.w700
                                                : FontWeight.w400,
                                            color: activeIndex == i
                                                ? const Color(0xFF064E3B)
                                                : const Color(0xFF64748B),
                                          ),
                                        ),
                                      ),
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
    final theme = AppColors.of(context);
    return Container(
      width: 124,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: theme.isDark ? theme.secondarySurface : Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: theme.isDark ? theme.border : const Color(0xFFF1F5F9),
        ),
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
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: theme.isDark
                  ? theme.primaryGreen
                  : const Color(0xFF064E3B),
            ),
          ),
          const SizedBox(height: 6),
          if (seriesFilter != InsightSeriesFilter.expensesOnly)
            _TooltipRow(
              dotColor: const Color(0xFF064E3B),
              label: context.l10n.dashIncShort(formatBooksInr(point.income)),
            ),
          if (seriesFilter == InsightSeriesFilter.incomeAndExpenses)
            const SizedBox(height: 3),
          if (seriesFilter != InsightSeriesFilter.incomeOnly)
            _TooltipRow(
              dotColor: const Color(0xFFD1FAE5),
              label: context.l10n.dashExpShort(formatBooksInr(point.expense)),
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
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: AppColors.of(context).isDark
                  ? AppColors.of(context).primaryText
                  : const Color(0xFF334155),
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
    final theme = AppColors.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: theme.isDark ? theme.cardSurface : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: theme.isDark ? theme.border : const Color(0xFFE5E7EB),
        ),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final l10n = context.l10n;
          final isCompact = constraints.maxWidth < 560;
          final tiles = [
            _SegregationMetricTile(
              icon: LucideIcons.wallet,
              iconColor: const Color(0xFF7C3AED),
              iconBg: const Color(0xFFF3E8FF),
              label: l10n.dashActiveWalletsUpper,
              value: l10n.dashEstablishedCount(summary.activeWalletsCount),
            ),
            _SegregationMetricTile(
              icon: LucideIcons.plus,
              iconColor: const Color(0xFF15803D),
              iconBg: const Color(0xFFDCFCE7),
              label: l10n.dashTargetSavedUpper,
              value: formatBooksInr(summary.targetSavedAmount),
            ),
          ];

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      l10n.segFundSegregationTitle,
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: theme.isDark
                            ? theme.primaryText
                            : const Color(0xFF0F172A),
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  TextButton(
                    onPressed: onManage,
                    style: TextButton.styleFrom(
                      foregroundColor: theme.isDark
                          ? theme.primaryGreen
                          : const Color(0xFF15803D),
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
                    child: Text(l10n.dashManage),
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
    final theme = AppColors.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: theme.isDark ? theme.secondarySurface : const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: theme.isDark ? theme.border : const Color(0xFFF1F5F9),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: theme.isDark
                  ? iconColor.withValues(alpha: 0.16)
                  : iconBg,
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
                  style: TextStyle(
                    fontSize: 9.5,
                    fontWeight: FontWeight.w600,
                    color: theme.isDark
                        ? theme.secondaryText
                        : const Color(0xFF64748B),
                    letterSpacing: 0.3,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: theme.isDark
                        ? theme.primaryText
                        : const Color(0xFF0F172A),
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
    final theme = AppColors.of(context);
    return CustomPaint(
      painter: _DashedRoundedBorderPainter(
        color: theme.isDark ? theme.border : const Color(0xFFCBD5E1),
        radius: 9,
      ),
      child: Material(
        color: theme.isDark ? theme.cardSurface : Colors.white,
        borderRadius: BorderRadius.circular(9),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(9),
          child: Padding(
            padding: padding,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  icon,
                  size: 13,
                  color: theme.isDark
                      ? theme.secondaryText
                      : const Color(0xFF475569),
                ),
                const SizedBox(width: 6),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    color: theme.isDark
                        ? theme.primaryText
                        : const Color(0xFF334155),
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
    final l10n = context.l10n;
    return AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      title: Text(
        l10n.dashCustomiseDashboard,
        style: const TextStyle(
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
              title: Text(
                l10n.dashSummaryKpiCards,
                style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
              ),
              value: state.showKpiRow,
              onChanged: (v) => viewModel.updateSectionVisibility(showKpiRow: v),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              activeThumbColor: const Color(0xFF156B45),
              title: Text(
                l10n.dashQuickActionCenter,
                style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
              ),
              value: state.showQuickActions,
              onChanged: (v) =>
                  viewModel.updateSectionVisibility(showQuickActions: v),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              activeThumbColor: const Color(0xFF156B45),
              title: Text(
                l10n.dashIncomeVsExpenseChart,
                style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
              ),
              value: state.showIncomeVsExpense,
              onChanged: (v) =>
                  viewModel.updateSectionVisibility(showIncomeVsExpense: v),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              activeThumbColor: const Color(0xFF156B45),
              title: Text(
                l10n.dashFundSegregationCard,
                style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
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
          child: Text(l10n.peopleDone),
        ),
      ],
    );
  }
}

/// Interactive dialog for toggling Quick Action Center shortcuts.
class BooksConsoleShortcutsDialog extends StatefulWidget {
  final BooksConsoleState state;
  final BooksConsoleViewModel viewModel;

  const BooksConsoleShortcutsDialog({
    super.key,
    required this.state,
    required this.viewModel,
  });

  @override
  State<BooksConsoleShortcutsDialog> createState() =>
      _BooksConsoleShortcutsDialogState();
}

class _BooksConsoleShortcutsDialogState
    extends State<BooksConsoleShortcutsDialog> {
  late Set<String> _selectedIds;

  @override
  void initState() {
    super.initState();
    _selectedIds = Set<String>.from(widget.state.enabledShortcutIds);
  }

  void _toggle(String id) {
    setState(() {
      if (_selectedIds.contains(id)) {
        _selectedIds.remove(id);
      } else {
        _selectedIds.add(id);
      }
    });
  }

  void _save() {
    for (final shortcut in defaultDashboardShortcuts) {
      final wasEnabled =
          widget.state.enabledShortcutIds.contains(shortcut.id);
      final isEnabled = _selectedIds.contains(shortcut.id);
      if (wasEnabled != isEnabled) {
        widget.viewModel.toggleShortcut(shortcut.id);
      }
    }
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.sizeOf(context);
    final isMobile = screenSize.width < 600;
    final maxHeight = (screenSize.height - 40).clamp(320.0, 640.0);

    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: EdgeInsets.symmetric(
        horizontal: isMobile ? 14 : 24,
        vertical: 20,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 440, maxHeight: maxHeight),
        child: Padding(
          padding: EdgeInsets.all(isMobile ? 18 : 22),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          context.l10n.dashConfigureQuickActions,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF064E3B),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          context.l10n.dashConfigureQuickActionsSub,
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: Color(0xFF64748B),
                            height: 1.35,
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
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF1F5F9),
                        borderRadius: BorderRadius.circular(10),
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
              const SizedBox(height: 14),
              Flexible(
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: defaultDashboardShortcuts.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (context, idx) {
                    final shortcut = defaultDashboardShortcuts[idx];
                    final isSelected = _selectedIds.contains(shortcut.id);
                    return InkWell(
                      onTap: () => _toggle(shortcut.id),
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? shortcut.iconBackground.withValues(alpha: 0.28)
                              : const Color(0xFF0F2922),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected
                                ? shortcut.iconColor
                                : const Color(0xFF0F2922),
                            width: 1.2,
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? shortcut.iconBackground
                                    : Colors.white.withValues(alpha: 0.08),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Icon(
                                shortcut.icon,
                                size: 16,
                                color: isSelected
                                    ? shortcut.iconColor
                                    : const Color(0xFF94A3B8),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                _localizedShortcutLabel(context.l10n, shortcut),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w700,
                                  color: isSelected
                                      ? const Color(0xFF0F172A)
                                      : Colors.white,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            if (isSelected)
                              Container(
                                width: 22,
                                height: 22,
                                decoration: BoxDecoration(
                                  color: shortcut.iconColor,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: const Icon(
                                  LucideIcons.x,
                                  size: 13,
                                  color: Colors.white,
                                ),
                              )
                            else
                              Container(
                                width: 22,
                                height: 22,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(6),
                                  border: Border.all(
                                    color: Colors.white.withValues(alpha: 0.7),
                                    width: 1.4,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: TextButton.styleFrom(
                      backgroundColor: const Color(0xFFF0FDF4),
                      foregroundColor: const Color(0xFF15803D),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text(
                      context.l10n.actionCancel,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _save,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF14532D),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 13),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text(
                        context.l10n.dashSaveConfiguration,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
