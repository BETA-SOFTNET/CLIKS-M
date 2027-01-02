import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/navigation/navigation_provider.dart';
import '../../core/theme/app_colors.dart';
import 'viewmodels/books_console_view_model.dart';
import 'widgets/books_console_widgets.dart';
import 'widgets/financial_analytics_cards.dart';

/// Books Console Dashboard View (MVVM + Riverpod 2).
/// Reads all state and dispatches all user intents through [booksConsoleViewModelProvider].
class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

  Future<void> _openAddCardsDialog(BuildContext context, WidgetRef ref) async {
    final currentIds = ref.read(booksConsoleViewModelProvider).addedInsightCardIds;
    final picked = await showDialog<List<String>>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.35),
      builder: (_) => AddFinancialAnalyticsCardsDialog(
        alreadyAddedIds: currentIds,
      ),
    );
    if (picked != null && picked.isNotEmpty) {
      ref.read(booksConsoleViewModelProvider.notifier).addInsightCards(picked);
    }
  }

  void _openCustomizeDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (_) => Consumer(
        builder: (context, ref, _) => BooksConsoleCustomizeDialog(
          state: ref.watch(booksConsoleViewModelProvider),
          viewModel: ref.read(booksConsoleViewModelProvider.notifier),
        ),
      ),
    );
  }

  void _openManageShortcutsDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (_) => Consumer(
        builder: (context, ref, _) => BooksConsoleShortcutsDialog(
          state: ref.watch(booksConsoleViewModelProvider),
          viewModel: ref.read(booksConsoleViewModelProvider.notifier),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(booksConsoleViewModelProvider);
    final viewModel = ref.read(booksConsoleViewModelProvider.notifier);
    final nav = ref.read(navigationProvider.notifier);

    return Scaffold(
      backgroundColor: Theme.of(context).brightness == Brightness.dark
          ? AppColors.of(context).background
          : Colors.white,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth < 760;
          final padding = isMobile ? 14.0 : 22.0;

          return SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              padding,
              14,
              padding,
              isMobile
                  ? math.max(20.0, MediaQuery.paddingOf(context).bottom + 12.0)
                  : 28.0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BooksConsoleHeaderBanner(
                  selectedTimeframe: state.timeframe,
                  customFromDate: state.customFromDate,
                  customToDate: state.customToDate,
                  onSelectTimeframe: viewModel.selectTimeframe,
                  onSelectCustomRange: viewModel.setCustomDateRange,
                  onCustomiseDashboard: () => _openCustomizeDialog(context),
                ),
                if (state.errorMessage != null) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFEF2F2),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: const Color(0xFFFECACA)),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.error_outline,
                          size: 16,
                          color: Color(0xFFB91C1C),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            state.isStale
                                ? '${state.errorMessage!} (showing last loaded data)'
                                : state.errorMessage!,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFF991B1B),
                            ),
                          ),
                        ),
                        TextButton(
                          onPressed: viewModel.refresh,
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  ),
                ],
                if (state.showKpiRow &&
                    (state.hasLoadedOnce || state.errorMessage == null)) ...[
                  SizedBox(height: isMobile ? 12 : 16),
                  BooksConsoleKpiRow(
                    kpis: state.data.kpis,
                    onTapIncome: () => nav.setRoute(AppRoute.income),
                    onTapExpenses: () => nav.setRoute(AppRoute.expenses),
                    onTapNetBalance: () => nav.setRoute(AppRoute.accounting),
                    onTapInvestments: () => nav.setRoute(AppRoute.fintech),
                    onTapPeople: () => nav.setRoute(AppRoute.people),
                    onTapSegregations: () => nav.setRoute(AppRoute.segregation),
                  ),
                ],
                if (state.showQuickActions) ...[
                  SizedBox(height: isMobile ? 14 : 20),
                  BooksConsoleQuickActionCenter(
                    shortcuts: state.visibleShortcuts,
                    onTapShortcut: (item) => nav.setRoute(item.route),
                    onManageShortcuts: () =>
                        _openManageShortcutsDialog(context),
                  ),
                ],
                SizedBox(height: isMobile ? 14 : 22),
                BooksConsoleFinancialInsights(
                  data: state.data,
                  availableYears: state.availableYears,
                  seriesFilter: state.seriesFilter,
                  hoveredMonthIndex: state.hoveredMonthIndex,
                  showIncomeVsExpense: state.showIncomeVsExpense,
                  onSelectYear: viewModel.selectYear,
                  onSelectFilter: viewModel.selectSeriesFilter,
                  onHoverMonth: viewModel.setHoveredMonth,
                  onAddCards: () => _openAddCardsDialog(context, ref),
                ),
                if (state.addedInsightCardIds.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  FinancialInsightAddedCardsGrid(
                    addedCardIds: state.addedInsightCardIds,
                    data: state.data,
                    onRemoveCard: viewModel.removeInsightCard,
                  ),
                ],
                if (state.showFundSegregation) ...[
                  const SizedBox(height: 18),
                  BooksConsoleFundSegregationCard(
                    summary: state.data.fundSegregation,
                    onManage: () => nav.setRoute(AppRoute.segregation),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}
