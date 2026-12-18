import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../core/navigation/navigation_provider.dart';
import '../models/books_console_models.dart';
import '../repositories/books_console_repository.dart';

/// Default Quick Action Center shortcuts matching the Books Console UI.
const List<DashboardShortcutItem> defaultDashboardShortcuts = [
  DashboardShortcutItem(
    id: 'accounts',
    label: 'Accounts',
    icon: LucideIcons.calculator,
    iconColor: Color(0xFF15803D),
    iconBackground: Color(0xFFDCFCE7),
    route: AppRoute.accounting,
  ),
  DashboardShortcutItem(
    id: 'purchases',
    label: 'Purchases',
    icon: LucideIcons.shoppingCart,
    iconColor: Color(0xFFD97706),
    iconBackground: Color(0xFFFEF3C7),
    route: AppRoute.purchase,
  ),
  DashboardShortcutItem(
    id: 'income',
    label: 'Income',
    icon: LucideIcons.banknote,
    iconColor: Color(0xFF16A34A),
    iconBackground: Color(0xFFDCFCE7),
    route: AppRoute.income,
  ),
  DashboardShortcutItem(
    id: 'expense',
    label: 'Expense',
    icon: LucideIcons.trendingDown,
    iconColor: Color(0xFFDC2626),
    iconBackground: Color(0xFFFEE2E2),
    route: AppRoute.expenses,
  ),
  DashboardShortcutItem(
    id: 'people',
    label: 'People',
    icon: LucideIcons.users,
    iconColor: Color(0xFF2563EB),
    iconBackground: Color(0xFFDBEAFE),
    route: AppRoute.people,
  ),
  DashboardShortcutItem(
    id: 'segregation',
    label: 'Segregation',
    icon: LucideIcons.target,
    iconColor: Color(0xFF7C3AED),
    iconBackground: Color(0xFFEDE9FE),
    route: AppRoute.segregation,
  ),
];

/// Immutable ViewModel state for the Books Console Dashboard.
@immutable
class BooksConsoleState {
  final BooksConsoleTimeframe timeframe;
  final int selectedYear;
  final List<int> availableYears;
  final InsightSeriesFilter seriesFilter;
  final int? hoveredMonthIndex;
  final bool isLoading;
  final String? errorMessage;
  final BooksConsoleDashboardData data;
  final List<String> enabledShortcutIds;
  final bool showKpiRow;
  final bool showQuickActions;
  final bool showIncomeVsExpense;
  final bool showFundSegregation;

  const BooksConsoleState({
    required this.timeframe,
    required this.selectedYear,
    required this.availableYears,
    required this.seriesFilter,
    required this.hoveredMonthIndex,
    required this.isLoading,
    required this.errorMessage,
    required this.data,
    required this.enabledShortcutIds,
    required this.showKpiRow,
    required this.showQuickActions,
    required this.showIncomeVsExpense,
    required this.showFundSegregation,
  });

  List<DashboardShortcutItem> get visibleShortcuts => defaultDashboardShortcuts
      .where((item) => enabledShortcutIds.contains(item.id))
      .toList();

  BooksConsoleState copyWith({
    BooksConsoleTimeframe? timeframe,
    int? selectedYear,
    List<int>? availableYears,
    InsightSeriesFilter? seriesFilter,
    int? hoveredMonthIndex,
    bool clearHoveredMonth = false,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
    BooksConsoleDashboardData? data,
    List<String>? enabledShortcutIds,
    bool? showKpiRow,
    bool? showQuickActions,
    bool? showIncomeVsExpense,
    bool? showFundSegregation,
  }) {
    return BooksConsoleState(
      timeframe: timeframe ?? this.timeframe,
      selectedYear: selectedYear ?? this.selectedYear,
      availableYears: availableYears ?? this.availableYears,
      seriesFilter: seriesFilter ?? this.seriesFilter,
      hoveredMonthIndex: clearHoveredMonth
          ? null
          : (hoveredMonthIndex ?? this.hoveredMonthIndex),
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      data: data ?? this.data,
      enabledShortcutIds: enabledShortcutIds ?? this.enabledShortcutIds,
      showKpiRow: showKpiRow ?? this.showKpiRow,
      showQuickActions: showQuickActions ?? this.showQuickActions,
      showIncomeVsExpense: showIncomeVsExpense ?? this.showIncomeVsExpense,
      showFundSegregation: showFundSegregation ?? this.showFundSegregation,
    );
  }
}

/// Riverpod 2 Notifier ViewModel for the Books Console Dashboard.
class BooksConsoleViewModel extends Notifier<BooksConsoleState> {
  BooksConsoleRepository get _repository =>
      ref.watch(booksConsoleRepositoryProvider);

  @override
  BooksConsoleState build() {
    const initialTimeframe = BooksConsoleTimeframe.fy2026_27;
    const initialYear = 2026;
    final repo = ref.watch(booksConsoleRepositoryProvider);
    final initialData = repo.getInitialData(
      timeframe: initialTimeframe,
      year: initialYear,
    );
    Future.microtask(_reloadData);

    return BooksConsoleState(
      timeframe: initialTimeframe,
      selectedYear: initialYear,
      availableYears: const [2026, 2025, 2024],
      seriesFilter: InsightSeriesFilter.incomeAndExpenses,
      hoveredMonthIndex: null,
      isLoading: false,
      errorMessage: null,
      data: initialData,
      enabledShortcutIds: [
        for (final item in defaultDashboardShortcuts) item.id,
      ],
      showKpiRow: true,
      showQuickActions: true,
      showIncomeVsExpense: true,
      showFundSegregation: true,
    );
  }

  Future<void> selectTimeframe(BooksConsoleTimeframe timeframe) async {
    if (state.timeframe == timeframe) return;
    state = state.copyWith(timeframe: timeframe, clearError: true);
    await _reloadData();
  }

  Future<void> selectYear(int year) async {
    if (state.selectedYear == year) return;
    state = state.copyWith(selectedYear: year, clearError: true);
    await _reloadData();
  }

  void selectSeriesFilter(InsightSeriesFilter filter) {
    if (state.seriesFilter == filter) return;
    state = state.copyWith(seriesFilter: filter);
  }

  void setHoveredMonth(int? monthIndex) {
    if (monthIndex == null) {
      if (state.hoveredMonthIndex != null) {
        state = state.copyWith(clearHoveredMonth: true);
      }
      return;
    }
    if (state.hoveredMonthIndex != monthIndex) {
      state = state.copyWith(hoveredMonthIndex: monthIndex);
    }
  }

  void toggleShortcut(String shortcutId) {
    final next = List<String>.from(state.enabledShortcutIds);
    if (next.contains(shortcutId)) {
      if (next.length == 1) return;
      next.remove(shortcutId);
    } else {
      next.add(shortcutId);
    }
    state = state.copyWith(enabledShortcutIds: next);
  }

  void updateSectionVisibility({
    bool? showKpiRow,
    bool? showQuickActions,
    bool? showIncomeVsExpense,
    bool? showFundSegregation,
  }) {
    state = state.copyWith(
      showKpiRow: showKpiRow,
      showQuickActions: showQuickActions,
      showIncomeVsExpense: showIncomeVsExpense,
      showFundSegregation: showFundSegregation,
    );
  }

  Future<void> refresh() => _reloadData();

  Future<void> _reloadData() async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final fetched = await _repository.fetchDashboardData(
        timeframe: state.timeframe,
        year: state.selectedYear,
      );
      state = state.copyWith(isLoading: false, data: fetched);
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Unable to load dashboard data. Please try again.',
      );
    }
  }
}

/// Riverpod 2 NotifierProvider for Books Console Dashboard.
final booksConsoleViewModelProvider =
    NotifierProvider<BooksConsoleViewModel, BooksConsoleState>(
      BooksConsoleViewModel.new,
    );
