import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/navigation/navigation_provider.dart';
import 'viewmodels/books_console_view_model.dart';
import 'widgets/books_console_widgets.dart';

/// Books Console Dashboard View (MVVM + Riverpod 2).
/// Reads all state and dispatches all user intents through [booksConsoleViewModelProvider].
class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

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
      backgroundColor: Colors.white,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth < 760;
          final padding = isMobile ? 14.0 : 22.0;

          return SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              padding,
              14,
              padding,
              isMobile ? 96 : 28,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BooksConsoleHeaderBanner(
                  selectedTimeframe: state.timeframe,
                  onSelectTimeframe: viewModel.selectTimeframe,
                  onCustomiseDashboard: () => _openCustomizeDialog(context),
                ),
                if (state.errorMessage != null) ...[
                  const SizedBox(height: 12),
                  Text(
                    state.errorMessage!,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFFB91C1C),
                    ),
                  ),
                ],
                if (state.showKpiRow) ...[
                  const SizedBox(height: 16),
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
                  const SizedBox(height: 20),
                  BooksConsoleQuickActionCenter(
                    shortcuts: state.visibleShortcuts,
                    onTapShortcut: (item) => nav.setRoute(item.route),
                    onManageShortcuts: () =>
                        _openManageShortcutsDialog(context),
                  ),
                ],
                const SizedBox(height: 22),
                BooksConsoleFinancialInsights(
                  data: state.data,
                  availableYears: state.availableYears,
                  seriesFilter: state.seriesFilter,
                  hoveredMonthIndex: state.hoveredMonthIndex,
                  showIncomeVsExpense: state.showIncomeVsExpense,
                  onSelectYear: viewModel.selectYear,
                  onSelectFilter: viewModel.selectSeriesFilter,
                  onHoverMonth: viewModel.setHoveredMonth,
                  onAddCards: () => _openCustomizeDialog(context),
                ),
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
