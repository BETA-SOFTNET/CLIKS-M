import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../core/navigation/navigation_provider.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/network/token_service.dart';
import '../../../data/account_provider.dart';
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
    id: 'loan_map',
    label: 'Loan Map',
    icon: LucideIcons.landmark,
    iconColor: Color(0xFF0F766E),
    iconBackground: Color(0xFFCCFBF1),
    route: AppRoute.accounting,
  ),
  DashboardShortcutItem(
    id: 'purchases',
    label: 'Purchases',
    icon: LucideIcons.shoppingCart,
    iconColor: Color(0xFFD97706),
    iconBackground: Color(0xFFFEF3C7),
    route: AppRoute.purchaseDetails,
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
    id: 'report',
    label: 'Report',
    icon: LucideIcons.barChart3,
    iconColor: Color(0xFF4F46E5),
    iconBackground: Color(0xFFEDE9FE),
    route: AppRoute.reports,
  ),
  DashboardShortcutItem(
    id: 'refer_earn',
    label: 'Refer & Earn',
    icon: LucideIcons.gift,
    iconColor: Color(0xFF9333EA),
    iconBackground: Color(0xFFF3E8FF),
    route: AppRoute.referral,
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
    id: 'transaction',
    label: 'Transaction',
    icon: LucideIcons.creditCard,
    iconColor: Color(0xFF0284C7),
    iconBackground: Color(0xFFE0F2FE),
    route: AppRoute.transaction,
  ),
  DashboardShortcutItem(
    id: 'segregation',
    label: 'Segregation',
    icon: LucideIcons.target,
    iconColor: Color(0xFF7C3AED),
    iconBackground: Color(0xFFEDE9FE),
    route: AppRoute.segregation,
  ),
  DashboardShortcutItem(
    id: 'split_collect',
    label: 'Split & Collect',
    icon: LucideIcons.gitBranch,
    iconColor: Color(0xFF059669),
    iconBackground: Color(0xFFD1FAE5),
    route: AppRoute.splitCollect,
  ),
  DashboardShortcutItem(
    id: 'planner',
    label: 'Planner',
    icon: LucideIcons.calendar,
    iconColor: Color(0xFF0284C7),
    iconBackground: Color(0xFFE0F2FE),
    route: AppRoute.planner,
  ),
  DashboardShortcutItem(
    id: 'contacts',
    label: 'Contacts',
    icon: LucideIcons.contact,
    iconColor: Color(0xFF0D9488),
    iconBackground: Color(0xFFCCFBF1),
    route: AppRoute.customers,
  ),
  DashboardShortcutItem(
    id: 'falc',
    label: 'Falc',
    icon: LucideIcons.calculator,
    iconColor: Color(0xFF15803D),
    iconBackground: Color(0xFFDCFCE7),
    route: AppRoute.falc,
  ),
];

/// Immutable ViewModel state for the Books Console Dashboard.
@immutable
class BooksConsoleState {
  final BooksConsoleTimeframe timeframe;
  final DateTime? customFromDate;
  final DateTime? customToDate;
  final int selectedYear;
  final List<int> availableYears;
  final InsightSeriesFilter seriesFilter;
  final int? hoveredMonthIndex;
  final bool isLoading;
  final bool hasLoadedOnce;
  final bool isStale;
  final String? errorMessage;
  final BooksConsoleDashboardData data;
  final List<String> enabledShortcutIds;
  final List<String> addedInsightCardIds;
  final bool showKpiRow;
  final bool showQuickActions;
  final bool showIncomeVsExpense;
  final bool showFundSegregation;

  const BooksConsoleState({
    required this.timeframe,
    this.customFromDate,
    this.customToDate,
    required this.selectedYear,
    required this.availableYears,
    required this.seriesFilter,
    required this.hoveredMonthIndex,
    required this.isLoading,
    this.hasLoadedOnce = false,
    this.isStale = false,
    required this.errorMessage,
    required this.data,
    required this.enabledShortcutIds,
    this.addedInsightCardIds = const [],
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
    DateTime? customFromDate,
    DateTime? customToDate,
    bool clearCustomDate = false,
    int? selectedYear,
    List<int>? availableYears,
    InsightSeriesFilter? seriesFilter,
    int? hoveredMonthIndex,
    bool clearHoveredMonth = false,
    bool? isLoading,
    bool? hasLoadedOnce,
    bool? isStale,
    String? errorMessage,
    bool clearError = false,
    BooksConsoleDashboardData? data,
    List<String>? enabledShortcutIds,
    List<String>? addedInsightCardIds,
    bool? showKpiRow,
    bool? showQuickActions,
    bool? showIncomeVsExpense,
    bool? showFundSegregation,
  }) {
    return BooksConsoleState(
      timeframe: timeframe ?? this.timeframe,
      customFromDate:
          clearCustomDate ? null : (customFromDate ?? this.customFromDate),
      customToDate:
          clearCustomDate ? null : (customToDate ?? this.customToDate),
      selectedYear: selectedYear ?? this.selectedYear,
      availableYears: availableYears ?? this.availableYears,
      seriesFilter: seriesFilter ?? this.seriesFilter,
      hoveredMonthIndex: clearHoveredMonth
          ? null
          : (hoveredMonthIndex ?? this.hoveredMonthIndex),
      isLoading: isLoading ?? this.isLoading,
      hasLoadedOnce: hasLoadedOnce ?? this.hasLoadedOnce,
      isStale: isStale ?? this.isStale,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      data: data ?? this.data,
      enabledShortcutIds: enabledShortcutIds ?? this.enabledShortcutIds,
      addedInsightCardIds: addedInsightCardIds ?? this.addedInsightCardIds,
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

  String _currentAccountKey = '';
  int _generation = 0;
  Future<void>? _inFlightRefresh;

  @override
  BooksConsoleState build() {
    const initialTimeframe = BooksConsoleTimeframe.fy2026_27;
    const initialYear = 2026;
    final currentYear = DateTime.now().year;
    final maxYear = currentYear > 2027 ? currentYear : 2027;
    final years = <int>[for (var y = maxYear; y >= 2024; y--) y];
    final repo = ref.watch(booksConsoleRepositoryProvider);
    final activeAccount = ref.watch(activeAccountProvider);
    final rawEmail = activeAccount.email.trim().toLowerCase();
    final rawId = activeAccount.id.trim().toLowerCase();
    final accountKey = (rawId == 'loading')
        ? ''
        : (rawEmail.isNotEmpty ? rawEmail : rawId);
    _currentAccountKey = accountKey;

    final initialData = repo.getInitialData(
      timeframe: initialTimeframe,
      year: initialYear,
    );
    Future.microtask(() async {
      await _loadPersistedShortcuts(accountKey);
      await _reloadData();
    });

    return BooksConsoleState(
      timeframe: initialTimeframe,
      selectedYear: initialYear,
      availableYears: years,
      seriesFilter: InsightSeriesFilter.incomeAndExpenses,
      hoveredMonthIndex: null,
      isLoading: false,
      errorMessage: null,
      data: initialData,
      enabledShortcutIds: const [
        'accounts',
        'purchases',
        'income',
        'expense',
        'report',
        'people',
        'segregation',
      ],
      showKpiRow: true,
      showQuickActions: true,
      showIncomeVsExpense: true,
      showFundSegregation: true,
    );
  }

  Future<void> selectTimeframe(BooksConsoleTimeframe timeframe) async {
    if (timeframe == BooksConsoleTimeframe.calendar) {
      final now = DateTime.now();
      final from = state.customFromDate ?? DateTime(now.year, now.month, 1);
      final to = state.customToDate ?? DateTime(now.year, now.month, now.day);
      state = state.copyWith(
        timeframe: timeframe,
        selectedYear: from.year,
        customFromDate: from,
        customToDate: to,
        clearError: true,
      );
      await _reloadData();
      return;
    }
    if (state.timeframe == timeframe) return;
    final nextYear = (timeframe == BooksConsoleTimeframe.today ||
            timeframe == BooksConsoleTimeframe.thisMonth)
        ? DateTime.now().year
        : (timeframe == BooksConsoleTimeframe.fy2026_27
              ? 2026
              : state.selectedYear);
    state = state.copyWith(
      timeframe: timeframe,
      selectedYear: nextYear,
      clearCustomDate: true,
      clearError: true,
    );
    await _reloadData();
  }

  Future<void> setCustomDateRange({
    DateTime? from,
    DateTime? to,
  }) async {
    final now = DateTime.now();
    var nextFrom =
        from ?? state.customFromDate ?? DateTime(now.year, now.month, 1);
    var nextTo =
        to ?? state.customToDate ?? DateTime(now.year, now.month, now.day);
    if (nextFrom.isAfter(nextTo)) {
      if (from != null) {
        nextTo = nextFrom;
      } else {
        nextFrom = nextTo;
      }
    }
    state = state.copyWith(
      timeframe: BooksConsoleTimeframe.calendar,
      selectedYear: nextFrom.year,
      customFromDate: nextFrom,
      customToDate: nextTo,
      clearError: true,
    );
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
      next.remove(shortcutId);
    } else {
      next.add(shortcutId);
    }
    state = state.copyWith(enabledShortcutIds: next);
    _persistShortcuts(next, _currentAccountKey);
  }

  Future<void> _loadPersistedShortcuts(String accountKey) async {
    if (accountKey.isEmpty) return;
    try {
      final saved = await TokenService.getQuickActionShortcuts(
        accountKey: accountKey,
      );
      if (saved == null || _currentAccountKey != accountKey) return;
      final validIds = defaultDashboardShortcuts.map((e) => e.id).toSet();
      final filtered = saved.where(validIds.contains).toList();
      state = state.copyWith(enabledShortcutIds: filtered);
    } catch (_) {}
  }

  Future<void> _persistShortcuts(List<String> ids, String accountKey) async {
    if (accountKey.isEmpty) return;
    try {
      await TokenService.saveQuickActionShortcuts(
        ids,
        accountKey: accountKey,
      );
    } catch (_) {}
  }

  void addInsightCards(List<String> cardIds) {
    if (cardIds.isEmpty) return;
    final next = List<String>.from(state.addedInsightCardIds);
    for (final id in cardIds) {
      if (!next.contains(id)) next.add(id);
    }
    state = state.copyWith(addedInsightCardIds: next);
  }

  void removeInsightCard(String cardId) {
    final next = List<String>.from(state.addedInsightCardIds)..remove(cardId);
    state = state.copyWith(addedInsightCardIds: next);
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

  Future<void> refresh() {
    final existing = _inFlightRefresh;
    if (existing != null) return existing;
    final future = _reloadData();
    _inFlightRefresh = future;
    return future.whenComplete(() {
      if (identical(_inFlightRefresh, future)) {
        _inFlightRefresh = null;
      }
    });
  }

  Future<void> _reloadData() async {
    final gen = ++_generation;
    final requestAccountKey = _currentAccountKey;
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final fetched = await _repository.fetchDashboardData(
        timeframe: state.timeframe,
        year: state.selectedYear,
        customFromDate: state.customFromDate,
        customToDate: state.customToDate,
      );
      if (gen != _generation || _currentAccountKey != requestAccountKey) return;
      state = state.copyWith(
        isLoading: false,
        hasLoadedOnce: true,
        isStale: false,
        data: fetched,
      );
    } catch (e) {
      if (gen != _generation || _currentAccountKey != requestAccountKey) return;
      final message = e is ApiException
          ? (e.statusCode == 429
                ? 'Too many requests. Showing last loaded data — please retry shortly.'
                : e.message)
          : 'Unable to load dashboard data. Please try again.';
      state = state.copyWith(
        isLoading: false,
        isStale: state.hasLoadedOnce,
        errorMessage: message,
      );
    }
  }
}

/// Riverpod 2 NotifierProvider for Books Console Dashboard.
final booksConsoleViewModelProvider =
    NotifierProvider<BooksConsoleViewModel, BooksConsoleState>(
      BooksConsoleViewModel.new,
    );
