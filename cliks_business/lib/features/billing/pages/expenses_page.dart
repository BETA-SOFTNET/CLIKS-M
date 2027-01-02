import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/localization/l10n_ext.dart';
import '../../../core/network/token_service.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/expense_provider.dart';
import '../../../widgets/app_inline_dropdown.dart';
import '../../../widgets/modals/add_transaction_modal.dart';
import '../../dashboard/analytics/dashboard_analytics_aggregator.dart';
import '../../dashboard/viewmodels/books_console_view_model.dart';
import '../models/income_models.dart';
import '../providers/books_reports_provider.dart';
import '../providers/income_api_provider.dart';

/// Books **Expenses** page matching `cliks.beta-softnet.com/books/expenses`:
/// - Mint-green top banner with red Expenses badge, subtitle, and `+ Add Expense` CTA
/// - Three live KPI cards (`Total Spend`, `Daily Average`, `Total Transactions`)
/// - Search bar + Category & Date filters
/// - Expenses table (`DESCRIPTION`, `CATEGORY`, `DATE`, `METHOD`, `AMOUNT`, `ACTION`)
class ExpensesPage extends ConsumerStatefulWidget {
  const ExpensesPage({super.key});

  @override
  ConsumerState<ExpensesPage> createState() => _ExpensesPageState();
}

class _ExpensesPageState extends ConsumerState<ExpensesPage> {
  static const _actionsColumnWidth = 96.0;
  final TextEditingController _searchController = TextEditingController();
  int _activeTab = 0;
  bool _showSearch = false;
  String _selectedCategory = 'All categories';
  String _selectedDateFilter = 'All dates';
  final Set<String> _deletingIds = {};
  final List<_ScheduledExpenseItem> _fixedExpenses = [];
  final List<_ScheduledExpenseItem> _additionalExpenses = [];
  final List<_SpendWiseProductItem> _spendWiseProducts = [];
  String? _loadedScheduledAccountKey;

  static const List<String> _defaultCategories = [
    'All categories',
    'Office Rent',
    'Utilities',
    'Hardware Supplies',
    'Travel',
    'Software & Tools',
    'Food & Tea',
    'Other Expense',
  ];

  static const List<String> _dateFilters = [
    'All dates',
    'Today',
    'Last 7 Days',
    'This Month',
    'This Quarter',
    'This Year',
  ];

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      final key = (ref.read(incomeAccountKeyProvider) ?? '').trim().toLowerCase();
      if (key.isNotEmpty) {
        _loadScheduledExpenses(key);
      }
    });
  }

  Future<void> _loadScheduledExpenses(String accountKey) async {
    final cleanKey = accountKey.trim().toLowerCase();
    if (cleanKey.isEmpty || _loadedScheduledAccountKey == cleanKey) return;
    _loadedScheduledAccountKey = cleanKey;
    if (mounted) {
      setState(() {
        _fixedExpenses.clear();
        _additionalExpenses.clear();
      });
    }
    try {
      final raw = await TokenService.getScheduledExpensesJson(cleanKey);
      if (raw == null || raw.isEmpty) return;
      final decoded = jsonDecode(raw);
      if (decoded is! Map) return;

      List<_ScheduledExpenseItem> parseList(dynamic rawList) {
        if (rawList is! List) return const [];
        final out = <_ScheduledExpenseItem>[];
        for (final row in rawList) {
          if (row is! Map) continue;
          final id = row['id']?.toString() ?? '';
          final name = row['name']?.toString() ?? '';
          if (id.isEmpty || name.isEmpty) continue;
          out.add(
            _ScheduledExpenseItem(
              id: id,
              name: name,
              description: row['description']?.toString() ?? '',
              dateLabel: row['dateLabel']?.toString() ?? '',
              timeLabel: row['timeLabel']?.toString() ?? '',
              schedule: row['schedule']?.toString() ?? 'Monthly',
              amount: (row['amount'] as num?)?.toDouble() ?? 0.0,
            ),
          );
        }
        return out;
      }

      final fixed = parseList(decoded['fixed']);
      final additional = parseList(decoded['additional']);
      if (!mounted) return;
      setState(() {
        _fixedExpenses
          ..clear()
          ..addAll(fixed);
        _additionalExpenses
          ..clear()
          ..addAll(additional);
      });
    } catch (_) {}
  }

  Future<void> _persistScheduledExpenses() async {
    try {
      final accountKey = (ref.read(incomeAccountKeyProvider) ?? 'default')
          .trim()
          .toLowerCase();
      _loadedScheduledAccountKey = accountKey;
      Map<String, dynamic> toMap(_ScheduledExpenseItem e) => {
            'id': e.id,
            'name': e.name,
            'description': e.description,
            'dateLabel': e.dateLabel,
            'timeLabel': e.timeLabel,
            'schedule': e.schedule,
            'amount': e.amount,
          };
      await TokenService.setScheduledExpensesJson(
        accountKey,
        jsonEncode({
          'fixed': _fixedExpenses.map(toMap).toList(),
          'additional': _additionalExpenses.map(toMap).toList(),
        }),
      );
    } catch (_) {}
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openExpenseModal([ExpenseRecord? expense]) {
    showDialog<void>(
      context: context,
      builder: (_) => AddTransactionModal(
        initialType: TransactionType.expense,
        expenseToEdit: expense,
        showTypeTabs: false,
      ),
    );
  }

  AppLocalizations? get _l10n =>
      Localizations.of<AppLocalizations>(context, AppLocalizations);

  String _localizedCategory(String raw) {
    final l = _l10n;
    if (l == null) return raw;
    switch (raw) {
      case 'All categories':
        return l.incomeCatAll;
      case 'Office Rent':
        return l.expenseCatOfficeRent;
      case 'Utilities':
        return l.expenseCatUtilities;
      case 'Utilities & Bills':
        return l.expenseCatUtilitiesBills;
      case 'Hardware Supplies':
        return l.expenseCatHardwareSupplies;
      case 'Supplies & Hardware':
        return l.expenseCatSuppliesHardware;
      case 'Staff & Payroll':
        return l.expenseCatStaffPayroll;
      case 'Travel':
        return l.expenseCatTravel;
      case 'Travel & Fuel':
        return l.expenseCatTravelFuel;
      case 'Software & Tools':
        return l.expenseCatSoftwareTools;
      case 'Food & Tea':
        return l.expenseCatFoodTea;
      case 'Food & Refreshments':
        return l.expenseCatFoodRefreshments;
      case 'Other Expense':
        return l.expenseCatOther;
      case 'General':
        return l.expenseCatGeneral;
      case 'Food':
        return l.expenseCatFood;
      case 'Shopping':
        return l.expenseCatShopping;
      case 'Rent':
        return l.expenseCatRent;
      case 'Education':
        return l.expenseCatEducation;
      case 'Medical':
        return l.expenseCatMedical;
      case 'Entertainment':
        return l.expenseCatEntertainment;
      case 'Fuel':
        return l.expenseCatFuel;
      case 'Bills':
        return l.expenseCatBills;
      case 'Other':
        return l.incomeCatOther;
      default:
        return raw;
    }
  }

  String _localizedDateFilter(String raw) {
    final l = _l10n;
    if (l == null) return raw;
    switch (raw) {
      case 'All dates':
        return l.incomeDateAll;
      case 'Today':
        return l.incomeDateToday;
      case 'Last 7 Days':
        return l.expenseDateLast7Days;
      case 'This Month':
        return l.incomeDateThisMonth;
      case 'This Quarter':
        return l.expenseDateThisQuarter;
      case 'This Year':
        return l.incomeDateThisYear;
      default:
        return raw;
    }
  }

  String _localizedSchedule(String raw) {
    final l = _l10n;
    if (l == null) return raw;
    switch (raw) {
      case 'Daily':
        return l.incomeScheduleDaily;
      case 'Weekly':
        return l.incomeScheduleWeekly;
      case 'Monthly':
        return l.incomeScheduleMonthly;
      case 'Yearly':
        return l.incomeScheduleYearly;
      case 'One-time':
        return l.incomeScheduleOneTime;
      default:
        return raw;
    }
  }

  String _localizedPaymentMode(String raw) {
    final l = _l10n;
    if (l == null) return raw;
    switch (raw) {
      case 'UPI':
        return l.incomePayUpi;
      case 'Bank Transfer':
        return l.incomePayBankTransfer;
      case 'Cash':
        return l.incomePayCash;
      case 'Card':
        return l.incomePayCard;
      case 'Cheque':
        return l.incomePayCheque;
      case 'Net Banking':
        return l.incomePayNetBanking;
      case 'Other':
        return l.incomeCatOther;
      default:
        return raw;
    }
  }

  Future<bool> _confirmDeleteExpense({
    required String title,
    String? amountText,
  }) async {
    final confirmTheme = AppColors.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        backgroundColor:
            confirmTheme.isDark ? confirmTheme.cardSurface : Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          _l10n?.expenseDeleteConfirmTitle ?? 'Delete Expense?',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w800,
            color: confirmTheme.primaryText,
          ),
        ),
        content: Text(
          _l10n?.expenseDeleteConfirmMessage(
                title,
                amountText != null && amountText.isNotEmpty ? amountText : '—',
              ) ??
              (amountText != null && amountText.isNotEmpty
                  ? 'Are you sure you want to delete "$title" ($amountText)? This action cannot be undone.'
                  : 'Are you sure you want to delete "$title"? This action cannot be undone.'),
          style: TextStyle(
            fontSize: 13.5,
            color: confirmTheme.secondaryText,
            height: 1.4,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogCtx).pop(false),
            child: Text(
              _l10n?.actionCancel ?? 'Cancel',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                color: confirmTheme.secondaryText,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(dialogCtx).pop(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFDC2626),
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: Text(
              _l10n?.actionDelete ?? 'Delete',
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
    return confirmed == true;
  }

  Future<void> _deleteExpense(ExpenseRecord expense) async {
    if (_deletingIds.contains(expense.id)) return;
    final label = (expense.title ?? '').trim().isNotEmpty
        ? expense.title!.trim()
        : expense.category;
    final confirmed = await _confirmDeleteExpense(
      title: label,
      amountText: expense.amount != null
          ? '₹${_formatAmount(expense.amount!)}'
          : null,
    );
    if (!confirmed || !mounted) return;
    setState(() => _deletingIds.add(expense.id));
    try {
      await ref
          .read(expenseRepositoryProvider)
          .delete(expense.id, record: expense);
      if (mounted) {
        ref.invalidate(expenseEntriesProvider);
        ref.invalidate(booksReportsProvider);
        ref.read(booksConsoleViewModelProvider.notifier).refresh();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(_l10n?.expenseDeletedSuccess ?? 'Expense deleted.'),
          ),
        );
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              expenseErrorMessage(
                error,
                _l10n?.expenseDeleteError ?? 'Could not delete the expense.',
              ),
            ),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _deletingIds.remove(expense.id));
    }
  }

  bool _matchesDateFilter(DateTime? date, DateTime now) {
    if (date == null) return _selectedDateFilter == 'All dates';
    final normalized = DateTime(date.year, date.month, date.day);
    final today = DateTime(now.year, now.month, now.day);
    switch (_selectedDateFilter) {
      case 'Today':
        return normalized == today;
      case 'Last 7 Days':
        final cutoff = today.subtract(const Duration(days: 6));
        return !normalized.isBefore(cutoff) && !normalized.isAfter(today);
      case 'This Month':
        return date.year == now.year && date.month == now.month;
      case 'This Quarter':
        final currentQuarter = ((now.month - 1) ~/ 3) + 1;
        final itemQuarter = ((date.month - 1) ~/ 3) + 1;
        return date.year == now.year && itemQuarter == currentQuarter;
      case 'This Year':
        return date.year == now.year;
      case 'All dates':
      default:
        return true;
    }
  }

  List<String> _buildCategoryOptions(List<ExpenseRecord> expenses) {
    final options = <String>[..._defaultCategories];
    for (final item in expenses) {
      if (item.category.trim().isNotEmpty && !options.contains(item.category)) {
        options.add(item.category);
      }
    }
    return options;
  }

  @override
  Widget build(BuildContext context) {
    final activeAccountKey =
        (ref.watch(incomeAccountKeyProvider) ?? '').trim().toLowerCase();
    if (activeAccountKey.isNotEmpty &&
        _loadedScheduledAccountKey != activeAccountKey) {
      Future.microtask(() => _loadScheduledExpenses(activeAccountKey));
    }
    final expenses = ref.watch(expenseEntriesProvider);
    final expenseList = expenses.valueOrNull ?? const <ExpenseRecord>[];
    final screenWidth = MediaQuery.sizeOf(context).width;
    final isMobile = screenWidth < 850;
    final horizontalPadding = screenWidth < 600 ? 14.0 : 28.0;

    final now = DateTime.now();
    final query = _searchController.text.trim().toLowerCase();
    final filteredList = expenseList.where((item) {
      final matchesQuery =
          query.isEmpty ||
          item.category.toLowerCase().contains(query) ||
          item.paymentMode.toLowerCase().contains(query) ||
          (item.notes?.toLowerCase().contains(query) ?? false);

      final matchesCategory =
          _selectedCategory == 'All categories' ||
          item.category == _selectedCategory;

      final matchesDate = _matchesDateFilter(item.date, now);
      return matchesQuery && matchesCategory && matchesDate;
    }).toList();

    final totalSpend = expenseList.fold<double>(
      0.0,
      (sum, item) => sum + (item.amount ?? 0),
    );
    final dailyTotals = <DateTime, double>{};
    for (final expense in expenseList) {
      final date = expense.date;
      final amount = expense.amount;
      if (date != null && amount != null) {
        final day = DateUtils.dateOnly(date);
        dailyTotals.update(
          day,
          (total) => total + amount,
          ifAbsent: () => amount,
        );
      }
    }
    final dailyAverage = dailyTotals.isEmpty
        ? 0.0
        : dailyTotals.values.fold(0.0, (sum, amount) => sum + amount) /
              dailyTotals.length;
    final totalTransactions = expenseList.length;
    final uniqueCategoriesCount = expenseList
        .map((e) => e.category)
        .where((category) => category.isNotEmpty)
        .toSet()
        .length;
    final incompleteCount = expenseList
        .where((item) => item.hasMissingDetails)
        .length;

    final categories = _buildCategoryOptions(expenseList);

    final theme = AppColors.of(context);
    return Scaffold(
      backgroundColor: theme.isDark
          ? theme.background
          : (isMobile ? const Color(0xFFF8FAFC) : AppColors.background),
      body: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (!isMobile) _buildMintHeaderBanner(horizontalPadding, screenWidth),
            Padding(
              padding: EdgeInsets.fromLTRB(
                isMobile ? 14 : horizontalPadding,
                isMobile ? 14 : 22,
                isMobile ? 14 : horizontalPadding,
                isMobile
                    ? math.max(20.0, MediaQuery.paddingOf(context).bottom + 12.0)
                    : 36,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1320),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: isMobile
                        ? [
                            _buildMobileHeroCard(
                              totalSpend: totalSpend,
                              dailyAverage: dailyAverage,
                              totalTransactions: totalTransactions,
                              categories: categories,
                              isLoading: expenses.isLoading,
                            ),
                            const SizedBox(height: 12),
                            _buildMobileActionRow(categories: categories),
                            const SizedBox(height: 12),
                            _buildMobileTabAndSearchRow(),
                            if (_showSearch) ...[
                              const SizedBox(height: 8),
                              TextField(
                                controller: _searchController,
                                style: TextStyle(
                                  fontSize: 12.5,
                                  color: theme.primaryText,
                                ),
                                onChanged: (_) => setState(() {}),
                                decoration: InputDecoration(
                                  hintText:
                                      _l10n?.expenseSearchHint ??
                                      'Search expenses...',
                                  hintStyle: TextStyle(
                                    fontSize: 12,
                                    color: theme.secondaryText,
                                  ),
                                  prefixIcon: Icon(
                                    Icons.search,
                                    size: 16,
                                    color: theme.secondaryText,
                                  ),
                                  isDense: true,
                                  filled: true,
                                  fillColor: theme.isDark
                                      ? theme.cardSurface
                                      : Colors.white,
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 10,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                    borderSide: BorderSide(color: theme.border),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                    borderSide: BorderSide(color: theme.border),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                    borderSide: BorderSide(
                                      color: theme.isDark
                                          ? theme.primaryGreen
                                          : const Color(0xFF14532D),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                            const SizedBox(height: 14),
                            if (expenses.isLoading)
                              const Padding(
                                padding: EdgeInsets.symmetric(vertical: 48),
                                child: Center(
                                  child: CircularProgressIndicator(
                                    color: Color(0xFF14532D),
                                  ),
                                ),
                              )
                            else if (expenses.hasError) ...[
                              Text(
                                expenseErrorMessage(
                                  expenses.error!,
                                  _l10n?.expenseLoadError ??
                                      'Could not load expenses.',
                                ),
                              ),
                              Align(
                                alignment: Alignment.centerLeft,
                                child: TextButton(
                                  onPressed: () =>
                                      ref.invalidate(expenseEntriesProvider),
                                  child: Text(_l10n?.actionRetry ?? 'Retry'),
                                ),
                              ),
                            ] else if (expenses.hasError && !expenses.hasValue) ...[
                              Text(
                                expenseErrorMessage(
                                  expenses.error!,
                                  _l10n?.expenseLoadError ??
                                      'Could not load expenses.',
                                ),
                              ),
                              Align(
                                alignment: Alignment.centerLeft,
                                child: TextButton(
                                  onPressed: () =>
                                      ref.invalidate(expenseEntriesProvider),
                                  child: Text(_l10n?.actionRetry ?? 'Retry'),
                                ),
                              ),
                            ] else ...[
                              if (expenses.hasError && expenses.hasValue) ...[
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        '${expenseErrorMessage(expenses.error!, _l10n?.expenseLoadError ?? 'Could not load expenses.')} (showing last loaded data)',
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: Color(0xFFB91C1C),
                                        ),
                                      ),
                                    ),
                                    TextButton(
                                      onPressed: () => ref.invalidate(
                                        expenseEntriesProvider,
                                      ),
                                      child: Text(
                                        _l10n?.actionRetry ?? 'Retry',
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                              ],
                              if (_activeTab == 0)
                                _buildMobileExpenseList(filteredList)
                              else
                                _buildActiveTabContent(
                                  context: context,
                                  filteredList: filteredList,
                                  screenWidth: screenWidth,
                                ),
                            ],
                          ]
                        : [
                            if (expenses.isLoading && !expenses.hasValue)
                              const Center(child: CircularProgressIndicator())
                            else if (expenses.hasError && !expenses.hasValue) ...[
                              Text(
                                expenseErrorMessage(
                                  expenses.error!,
                                  _l10n?.expenseLoadError ??
                                      'Could not load expenses.',
                                ),
                              ),
                              Align(
                                alignment: Alignment.centerLeft,
                                child: TextButton(
                                  onPressed: () =>
                                      ref.invalidate(expenseEntriesProvider),
                                  child: Text(_l10n?.actionRetry ?? 'Retry'),
                                ),
                              ),
                            ] else ...[
                              if (expenses.hasError && expenses.hasValue) ...[
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        '${expenseErrorMessage(expenses.error!, _l10n?.expenseLoadError ?? 'Could not load expenses.')} (showing last loaded data)',
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: Color(0xFFB91C1C),
                                        ),
                                      ),
                                    ),
                                    TextButton(
                                      onPressed: () => ref.invalidate(
                                        expenseEntriesProvider,
                                      ),
                                      child: Text(
                                        _l10n?.actionRetry ?? 'Retry',
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                              ],
                              if (incompleteCount > 0) ...[
                                Text(
                                  _l10n?.expenseIncompleteWarning(
                                        incompleteCount,
                                      ) ??
                                      '$incompleteCount expense records have missing details. Missing amounts are excluded from totals.',
                                ),
                                const SizedBox(height: 12),
                              ],
                              _buildStatCards(
                                screenWidth: screenWidth,
                                totalSpend: totalSpend,
                                dailyAverage: dailyAverage,
                                totalTransactions: totalTransactions,
                                uniqueCategoriesCount: uniqueCategoriesCount,
                              ),
                              SizedBox(height: screenWidth < 850 ? 12 : 20),
                              _buildSearchAndFilters(
                                screenWidth: screenWidth,
                                categories: categories,
                              ),
                              const SizedBox(height: 16),
                              _buildExpenseTabs(isMobile),
                              const SizedBox(height: 16),
                              _buildActiveTabContent(
                                context: context,
                                filteredList: filteredList,
                                screenWidth: screenWidth,
                              ),
                            ],
                          ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMobileHeroCard({
    required double totalSpend,
    required double dailyAverage,
    required int totalTransactions,
    required List<String> categories,
    required bool isLoading,
  }) {
    const primaryGreen = Color(0xFF14532D);
    const primaryGreenLight = Color(0xFF166534);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [primaryGreen, primaryGreenLight],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: primaryGreen.withValues(alpha: 0.18),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _buildMobileHeroStatTile(
                  icon: Icons.currency_rupee_rounded,
                  label: _l10n?.expenseTotalSpend ?? 'Total Spend',
                  value: isLoading ? '—' : '₹${_formatAmount(totalSpend)}',
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildMobileHeroStatTile(
                  icon: Icons.calendar_today_outlined,
                  label: _l10n?.expenseDailyAvgShort ?? 'Daily Avg',
                  value: isLoading ? '—' : '₹${_formatAmount(dailyAverage)}',
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildMobileHeroStatTile(
                  icon: Icons.receipt_long_outlined,
                  label: _l10n?.expenseRecordsLabel ?? 'Records',
                  value: isLoading
                      ? '—'
                      : (_l10n?.incomeActiveCountLabel(totalTransactions) ??
                            '$totalTransactions Active'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMobileHeroStatTile({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 9),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(11),
        border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 12, color: Colors.white70),
              const SizedBox(width: 3),
              Flexible(
                child: Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 9.5,
                    color: Colors.white70,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _openMobileFilterSheet(List<String> categories) {
    final sheetTheme = AppColors.of(context);
    showModalBottomSheet<void>(
      context: context,
      backgroundColor:
          sheetTheme.isDark ? sheetTheme.cardSurface : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (context, setSheetState) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          _l10n?.expenseFilterTitle ?? 'Filter Expenses',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: sheetTheme.primaryText,
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          setState(() {
                            _selectedCategory = 'All categories';
                            _selectedDateFilter = 'All dates';
                          });
                          Navigator.pop(ctx);
                        },
                        child: Text(_l10n?.incomeReset ?? 'Reset'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _l10n?.incomeCategoryLabel ?? 'Category',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: sheetTheme.secondaryText,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: categories.map((cat) {
                      final selected = _selectedCategory == cat;
                      return ChoiceChip(
                        label: Text(_localizedCategory(cat)),
                        selected: selected,
                        backgroundColor: sheetTheme.isDark
                            ? sheetTheme.secondarySurface
                            : null,
                        selectedColor: const Color(0xFF14532D),
                        labelStyle: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                          color: selected
                              ? Colors.white
                              : sheetTheme.primaryText,
                        ),
                        onSelected: (_) {
                          setState(() => _selectedCategory = cat);
                          setSheetState(() {});
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    _l10n?.incomeDateRangeLabel ?? 'Date Range',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _dateFilters.map((df) {
                      final selected = _selectedDateFilter == df;
                      return ChoiceChip(
                        label: Text(_localizedDateFilter(df)),
                        selected: selected,
                        backgroundColor: sheetTheme.isDark
                            ? sheetTheme.secondarySurface
                            : null,
                        selectedColor: const Color(0xFF14532D),
                        labelStyle: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                          color: selected
                              ? Colors.white
                              : sheetTheme.primaryText,
                        ),
                        onSelected: (_) {
                          setState(() => _selectedDateFilter = df);
                          setSheetState(() {});
                        },
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMobileActionRow({required List<String> categories}) {
    final theme = AppColors.of(context);
    const primaryGreen = Color(0xFF14532D);
    final cardBg = theme.isDark ? theme.cardSurface : Colors.white;
    final cardBorder = theme.border;
    final textPrimary = theme.primaryText;
    return Row(
      children: [
        InkWell(
          onTap: () => ref.invalidate(expenseEntriesProvider),
          borderRadius: BorderRadius.circular(10),
          child: Container(
            height: 38,
            width: 38,
            decoration: BoxDecoration(
              color: cardBg,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: cardBorder),
            ),
            child: Icon(
              Icons.refresh_rounded,
              size: 18,
              color: textPrimary,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: SizedBox(
            height: 38,
            child: OutlinedButton.icon(
              onPressed: () => _openMobileFilterSheet(categories),
              style: OutlinedButton.styleFrom(
                backgroundColor: cardBg,
                foregroundColor: textPrimary,
                side: BorderSide(color: cardBorder),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              icon: const Icon(Icons.tune_rounded, size: 15),
              label: Text(
                _l10n?.incomeFilter ?? 'Filter',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: SizedBox(
            height: 38,
            child: ElevatedButton.icon(
              onPressed: _handleAddAction,
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryGreen,
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              icon: const Icon(Icons.add_rounded, size: 16),
              label: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  _addButtonLabel,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMobileTabAndSearchRow() {
    final theme = AppColors.of(context);
    const primaryGreen = Color(0xFF14532D);
    final cardBg = theme.isDark ? theme.cardSurface : Colors.white;
    final cardBorder = theme.border;
    final textPrimary = theme.primaryText;
    final tabs = [
      _l10n?.expenseTabExpenses ?? 'Expenses',
      _l10n?.expenseTabFixed ?? 'Fixed Expense',
      _l10n?.expenseTabAdditional ?? 'Additional Expense',
      _l10n?.expenseTabSpendWise ?? 'SpendWise',
    ];
    return Row(
      children: [
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(tabs.length, (index) {
                final isSelected = _activeTab == index;
                return Padding(
                  padding: EdgeInsets.only(right: index == tabs.length - 1 ? 0 : 6),
                  child: InkWell(
                    onTap: () => setState(() => _activeTab = index),
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected ? primaryGreen : cardBg,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isSelected ? primaryGreen : cardBorder,
                        ),
                      ),
                      child: Text(
                        tabs[index],
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                          color: isSelected ? Colors.white : textPrimary,
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
        const SizedBox(width: 8),
        InkWell(
          onTap: () => setState(() {
            _showSearch = !_showSearch;
            if (!_showSearch) {
              _searchController.clear();
            }
          }),
          borderRadius: BorderRadius.circular(20),
          child: Container(
            height: 32,
            width: 32,
            decoration: BoxDecoration(
              color: _showSearch ? primaryGreen : cardBg,
              shape: BoxShape.circle,
              border: Border.all(
                color: _showSearch ? primaryGreen : cardBorder,
              ),
            ),
            child: Icon(
              _showSearch ? Icons.close_rounded : Icons.search_rounded,
              size: 16,
              color: _showSearch ? Colors.white : textPrimary,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMobileExpenseList(List<ExpenseRecord> list) {
    final theme = AppColors.of(context);
    final cardBg = theme.isDark ? theme.cardSurface : Colors.white;
    final cardBorder = theme.border;
    final textPrimary = theme.primaryText;
    final textMuted = theme.secondaryText;

    if (list.isEmpty) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 36),
        decoration: BoxDecoration(
          color: cardBg,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: cardBorder),
        ),
        child: Center(
          child: Text(
            _l10n?.expenseNoExpensesFound ?? 'No expenses found.',
            style: TextStyle(fontSize: 12, color: textMuted),
          ),
        ),
      );
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: list.length,
      separatorBuilder: (_, _) => const SizedBox(height: 8),
      itemBuilder: (_, index) {
        final item = list[index];
        final date = item.date;
        final dateLabel = date == null
            ? '—'
            : '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
        final title = item.notes?.isNotEmpty == true
            ? item.notes!
            : (item.category.isNotEmpty
                  ? _localizedCategory(item.category)
                  : (_l10n?.navExpense ?? 'Expense'));
        final deleting = _deletingIds.contains(item.id);

        return InkWell(
          onTap: () => _showExpenseDetails(item),
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: cardBg,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: cardBorder),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.025),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  height: 36,
                  width: 36,
                  decoration: BoxDecoration(
                    color: theme.isDark
                        ? const Color(0xFFDC2626).withValues(alpha: 0.16)
                        : const Color(0xFFFEF2F2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    Icons.trending_down_rounded,
                    size: 17,
                    color: theme.isDark
                        ? theme.error
                        : const Color(0xFFDC2626),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: textPrimary,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${item.category.isEmpty ? (_l10n?.expenseCatGeneral ?? 'General') : _localizedCategory(item.category)} • $dateLabel',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 10.5,
                          color: textMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      item.amount == null
                          ? '—'
                          : '-₹${_formatAmount(item.amount!)}',
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFFDC2626),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      item.paymentMode.isEmpty
                          ? '—'
                          : _localizedPaymentMode(item.paymentMode),
                      style: TextStyle(
                        fontSize: 9.5,
                        color: textMuted,
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 8),
                InkWell(
                  onTap: deleting ? null : () => _deleteExpense(item),
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFEF2F2),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: const Color(0xFFFECACA)),
                    ),
                    child: Icon(
                      LucideIcons.trash2,
                      size: 14,
                      color: deleting
                          ? const Color(0xFF94A3B8)
                          : const Color(0xFFEF4444),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  String _formatAmount(double value) {
    final fixed = value.toStringAsFixed(value.truncateToDouble() == value ? 0 : 2);
    final parts = fixed.split('.');
    final intPart = parts[0];
    if (intPart.length <= 3) return fixed;
    final lastThree = intPart.substring(intPart.length - 3);
    var rest = intPart.substring(0, intPart.length - 3);
    final chunks = <String>[];
    while (rest.length > 2) {
      chunks.insert(0, rest.substring(rest.length - 2));
      rest = rest.substring(0, rest.length - 2);
    }
    if (rest.isNotEmpty) chunks.insert(0, rest);
    final formattedInt = '${chunks.join(',')},$lastThree';
    return parts.length > 1 ? '$formattedInt.${parts[1]}' : formattedInt;
  }

  String get _addButtonLabel => switch (_activeTab) {
    1 => _l10n?.expenseAddFixedButton ?? 'Add Fixed Expense',
    2 => _l10n?.expenseAddAdditionalButton ?? 'Add Additional Expense',
    3 => _l10n?.expenseAddSpendWiseButton ?? 'Add SpendWise Product',
    _ => _l10n?.actionAddExpense ?? 'Add Expense',
  };

  void _handleAddAction() {
    switch (_activeTab) {
      case 1:
        _openScheduledExpenseDialog(isFixed: true);
        break;
      case 2:
        _openScheduledExpenseDialog(isFixed: false);
        break;
      case 3:
        _openSpendWiseProductDialog();
        break;
      default:
        _openExpenseModal();
    }
  }

  Widget _buildMintHeaderBanner(double horizontalPadding, double screenWidth) {
    final compact = screenWidth < 600;
    final addBtn = ElevatedButton.icon(
      onPressed: _handleAddAction,
      icon: const Icon(LucideIcons.plus, size: 15),
      label: Text(
        _addButtonLabel,
        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF166534),
        foregroundColor: Colors.white,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(9)),
      ),
    );

    final theme = AppColors.of(context);
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding,
        vertical: compact ? 14 : 18,
      ),
      decoration: BoxDecoration(
        color: theme.isDark ? theme.cardSurface : const Color(0xFFEFFAF3),
        border: Border(
          bottom: BorderSide(
            color: theme.isDark ? theme.border : const Color(0xFFD1FAE5),
          ),
        ),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1320),
          child: compact
              ? SizedBox(width: double.infinity, child: addBtn)
              : Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 36,
                                height: 36,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFDC2626),
                                  borderRadius: BorderRadius.circular(9),
                                ),
                                alignment: Alignment.center,
                                child: const Icon(
                                  LucideIcons.trendingDown,
                                  size: 19,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Flexible(
                                child: Text(
                                  _l10n?.expenseTitle ?? 'Expenses',
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.w800,
                                    color: theme.isDark
                                        ? theme.primaryText
                                        : const Color(0xFF064E3B),
                                    letterSpacing: -0.3,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            _l10n?.expenseSubtitle ??
                                'Monitor and control your spending habits',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: theme.secondaryText,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    addBtn,
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildStatCards({
    required double screenWidth,
    required double totalSpend,
    required double dailyAverage,
    required int totalTransactions,
    required int uniqueCategoriesCount,
  }) {
    final c1 = _ExpenseStatCard(
      title: _l10n?.expenseTotalSpend ?? 'Total Spend',
      value: formatInrCurrency(totalSpend),
      subtext: _l10n?.expenseUpdatedLive ?? 'Updated live',
      subtextColor: const Color(0xFF059669),
      iconBg: const Color(0xFFFEE2E2),
      icon: const Icon(
        LucideIcons.trendingDown,
        size: 18,
        color: Color(0xFFDC2626),
      ),
    );

    final c2 = _ExpenseStatCard(
      title: _l10n?.expenseDailyAverage ?? 'Daily Average',
      value: formatInrCurrency(dailyAverage),
      subtext: _l10n?.expensePerDayAnalysis ?? 'Per day analysis',
      subtextColor: const Color(0xFF64748B),
      iconBg: const Color(0xFFFEF3C7),
      icon: const Icon(
        LucideIcons.calendar,
        size: 18,
        color: Color(0xFFD97706),
      ),
    );

    final c3 = _ExpenseStatCard(
      title: _l10n?.expenseTotalTransactions ?? 'Total Transactions',
      value: '$totalTransactions',
      subtext:
          _l10n?.expenseAcrossCategories(uniqueCategoriesCount) ??
          'Across $uniqueCategoriesCount categories',
      subtextColor: const Color(0xFF64748B),
      iconBg: const Color(0xFFDBEAFE),
      icon: const Icon(LucideIcons.receipt, size: 18, color: Color(0xFF2563EB)),
    );

    if (screenWidth >= 850) {
      return Row(
        children: [
          Expanded(child: c1),
          const SizedBox(width: 16),
          Expanded(child: c2),
          const SizedBox(width: 16),
          Expanded(child: c3),
        ],
      );
    }

    return GridView.count(
      padding: EdgeInsets.zero,
      crossAxisCount: screenWidth >= 280 ? 2 : 1,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: screenWidth >= 420
          ? 1.55
          : (screenWidth >= 360 ? 1.32 : 1.15),
      children: [c1, c2, c3],
    );
  }

  Widget _buildSearchAndFilters({
    required double screenWidth,
    required List<String> categories,
  }) {
    final theme = AppColors.of(context);
    final searchField = SizedBox(
      height: 42,
      child: TextField(
        controller: _searchController,
        onChanged: (_) => setState(() {}),
        style: TextStyle(fontSize: 13.5, color: theme.primaryText),
        decoration: InputDecoration(
          hintText: _l10n?.expenseSearchHint ?? 'Search expenses...',
          hintStyle: TextStyle(fontSize: 13, color: theme.secondaryText),
          prefixIcon: Icon(
            LucideIcons.search,
            size: 16,
            color: theme.secondaryText,
          ),
          suffixIcon: _searchController.text.isEmpty
              ? null
              : IconButton(
                  icon: const Icon(LucideIcons.x, size: 15),
                  onPressed: () {
                    _searchController.clear();
                    setState(() {});
                  },
                ),
          contentPadding: const EdgeInsets.symmetric(vertical: 8),
          filled: true,
          fillColor: theme.isDark ? theme.cardSurface : Colors.white,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: theme.border),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(
              color: theme.isDark
                  ? theme.primaryGreen
                  : AppColors.primaryGreen,
            ),
          ),
        ),
      ),
    );

    final categoryBtn = _FilterChipPopup(
      icon: LucideIcons.filter,
      label: _localizedCategory(_selectedCategory),
      options: categories,
      optionLabelBuilder: _localizedCategory,
      onSelected: (val) => setState(() => _selectedCategory = val),
    );

    final dateBtn = _FilterChipPopup(
      icon: LucideIcons.calendar,
      label: _localizedDateFilter(_selectedDateFilter),
      options: _dateFilters,
      optionLabelBuilder: _localizedDateFilter,
      onSelected: (val) => setState(() => _selectedDateFilter = val),
    );

    if (screenWidth < 850) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          searchField,
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(child: categoryBtn),
              const SizedBox(width: 10),
              Expanded(child: dateBtn),
            ],
          ),
        ],
      );
    }

    return Row(
      children: [
        Expanded(
          child: Align(
            alignment: Alignment.centerLeft,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: searchField,
            ),
          ),
        ),
        const SizedBox(width: 16),
        categoryBtn,
        const SizedBox(width: 10),
        dateBtn,
      ],
    );
  }

  Widget _buildExpenseTabs(bool isMobile) {
    final theme = AppColors.of(context);
    final tabs = [
      _l10n?.expenseTabExpenses ?? 'Expenses',
      _l10n?.expenseTabFixed ?? 'Fixed Expense',
      _l10n?.expenseTabAdditional ?? 'Additional Expense',
      _l10n?.expenseTabSpendWise ?? 'SpendWise',
    ];
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: theme.isDark ? theme.secondarySurface : const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.border),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(tabs.length, (index) {
            final selected = _activeTab == index;
            return GestureDetector(
              onTap: () => setState(() => _activeTab = index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 160),
                padding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 12 : 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: selected ? const Color(0xFF166534) : Colors.transparent,
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Text(
                  tabs[index],
                  style: TextStyle(
                    fontSize: isMobile ? 12 : 13,
                    fontWeight: FontWeight.w700,
                    color: selected ? Colors.white : const Color(0xFF475569),
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  List<_ScheduledExpenseItem> _mergedScheduledExpenses({
    required List<ExpenseRecord> apiExpenses,
    required bool isFixed,
  }) {
    final local = isFixed ? _fixedExpenses : _additionalExpenses;
    final byId = <String, _ScheduledExpenseItem>{
      for (final item in local) item.id: item,
    };
    const months = [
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
    for (final exp in apiExpenses) {
      final recType = (exp.recurringType ?? '').trim().toLowerCase();
      final scheduleLower = (exp.schedule ?? '').trim().toLowerCase();
      final notesLower = (exp.notes ?? '').trim().toLowerCase();
      final titleLower = (exp.title ?? '').trim().toLowerCase();
      final refLower = (exp.transactionReference ?? '').trim().toLowerCase();
      const fixedSchedules = {
        'daily',
        'weekly',
        'monthly',
        'quarterly',
        'yearly',
      };
      final matchesFixed = exp.isRecurring ||
          (recType.isNotEmpty && recType != 'additional') ||
          fixedSchedules.contains(scheduleLower) ||
          notesLower.startsWith('[fixed]') ||
          titleLower.startsWith('[fixed]') ||
          refLower.startsWith('[fixed]');
      final matchesAdditional = !matchesFixed &&
          (recType == 'additional' ||
              recType == 'one-time' ||
              scheduleLower == 'one-time' ||
              scheduleLower == 'additional' ||
              notesLower.startsWith('[add]') ||
              titleLower.startsWith('[add]') ||
              refLower.startsWith('[add]'));
      if (isFixed ? !matchesFixed : !matchesAdditional) continue;

      final dt = exp.date ?? DateTime.now();
      final dateLabel =
          '${dt.day.toString().padLeft(2, '0')} ${months[dt.month - 1]} ${dt.year}';
      final rawName =
          exp.title ?? exp.payeeName ?? exp.description ?? exp.notes ?? exp.category;
      final cleanName = rawName
          .replaceFirst(RegExp(r'^\[(Fixed|Add)\]\s*', caseSensitive: false), '')
          .trim();
      final rawSchedule =
          (exp.schedule ?? exp.recurringType ?? (isFixed ? 'Monthly' : 'One-time'))
              .trim();
      final formattedSchedule = rawSchedule.isEmpty
          ? (isFixed ? 'Monthly' : 'One-time')
          : '${rawSchedule[0].toUpperCase()}${rawSchedule.substring(1).toLowerCase()}';
      byId[exp.id] = _ScheduledExpenseItem(
        id: exp.id,
        name: cleanName.isNotEmpty ? cleanName : 'Expense',
        description: exp.description ?? '',
        dateLabel: dateLabel,
        timeLabel: exp.time ?? '00:00',
        schedule: formattedSchedule,
        amount: exp.amount ?? 0,
      );
    }
    return byId.values.toList(growable: false);
  }

  Widget _buildActiveTabContent({
    required BuildContext context,
    required List<ExpenseRecord> filteredList,
    required double screenWidth,
  }) {
    final allApiExpenses =
        ref.watch(expenseEntriesProvider).valueOrNull ?? const <ExpenseRecord>[];
    switch (_activeTab) {
      case 1:
        return _buildScheduledExpenseTable(
          items: _mergedScheduledExpenses(
            apiExpenses: allApiExpenses,
            isFixed: true,
          ),
          isFixed: true,
          screenWidth: screenWidth,
        );
      case 2:
        return _buildScheduledExpenseTable(
          items: _mergedScheduledExpenses(
            apiExpenses: allApiExpenses,
            isFixed: false,
          ),
          isFixed: false,
          screenWidth: screenWidth,
        );
      case 3:
        return _buildSpendWiseSection(screenWidth);
      default:
        return _buildExpensesTableCard(
          context: context,
          filteredList: filteredList,
          screenWidth: screenWidth,
        );
    }
  }

  Widget _buildScheduledExpenseTable({
    required List<_ScheduledExpenseItem> items,
    required bool isFixed,
    required double screenWidth,
  }) {
    final q = _searchController.text.trim().toLowerCase();
    final filtered = items.where((e) {
      if (q.isEmpty) return true;
      return e.name.toLowerCase().contains(q) ||
          e.description.toLowerCase().contains(q);
    }).toList();

    if (screenWidth < 850) {
      if (filtered.isEmpty) {
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 34),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE5E7EB)),
          ),
          child: Center(
            child: Text(
              _l10n?.expenseNoExpensesFound ??
                  (isFixed
                      ? 'No fixed expense entries found.'
                      : 'No additional expense entries found.'),
              style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
            ),
          ),
        );
      }

      return ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: filtered.length,
        separatorBuilder: (_, _) => const SizedBox(height: 8),
        itemBuilder: (_, index) {
          final item = filtered[index];
          final subtitleLeft = item.description.trim().isNotEmpty
              ? item.description.trim()
              : (isFixed
                    ? _localizedSchedule(item.schedule)
                    : (_l10n?.expenseTypeAdditional ?? 'Additional'));
          final theme = AppColors.of(context);
          final primaryGreen =
              theme.isDark ? theme.primaryGreen : const Color(0xFF14532D);
          return InkWell(
            onTap: () => _showScheduledExpenseDetails(item),
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: theme.isDark ? theme.cardSurface : Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: theme.border),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.025),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    height: 36,
                    width: 36,
                    decoration: BoxDecoration(
                      color: primaryGreen.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      isFixed
                          ? Icons.repeat_rounded
                          : Icons.receipt_long_outlined,
                      size: 17,
                      color: primaryGreen,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                            color: theme.primaryText,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '$subtitleLeft • ${item.dateLabel}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 10.5,
                            color: theme.secondaryText,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        '₹${_formatAmount(item.amount)}',
                        style: const TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFFDC2626),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        isFixed
                            ? (_l10n?.expenseTypeFixed ?? 'Fixed')
                            : (_l10n?.expenseTypeAdditional ?? 'Additional'),
                        style: const TextStyle(
                          fontSize: 9.5,
                          color: Color(0xFF6B7280),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 8),
                  InkWell(
                    onTap: () async {
                      final confirmed = await _confirmDeleteExpense(
                        title: item.name,
                        amountText: '₹${_formatAmount(item.amount)}',
                      );
                      if (!confirmed || !mounted) return;
                      setState(() {
                        if (isFixed) {
                          _fixedExpenses.removeWhere((e) => e.id == item.id);
                        } else {
                          _additionalExpenses
                              .removeWhere((e) => e.id == item.id);
                        }
                      });
                      await _persistScheduledExpenses();
                      if (int.tryParse(item.id) != null ||
                          item.id.startsWith('tx:')) {
                        try {
                          await ref
                              .read(expenseRepositoryProvider)
                              .delete(item.id);
                          if (mounted) {
                            ref.invalidate(expenseEntriesProvider);
                            ref.invalidate(booksReportsProvider);
                            ref
                                .read(booksConsoleViewModelProvider.notifier)
                                .refresh();
                          }
                        } catch (error) {
                          if (mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  expenseErrorMessage(
                                    error,
                                    _l10n?.expenseDeleteError ??
                                        'Could not delete the expense.',
                                  ),
                                ),
                              ),
                            );
                          }
                        }
                      }
                    },
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFEF2F2),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: const Color(0xFFFECACA)),
                      ),
                      child: const Icon(
                        LucideIcons.trash2,
                        size: 14,
                        color: Color(0xFFEF4444),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );
    }

    final minWidth = isFixed ? 760.0 : 660.0;
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final tableWidth = constraints.maxWidth < minWidth
              ? minWidth
              : constraints.maxWidth;
          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              width: tableWidth,
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 14,
                    ),
                    decoration: const BoxDecoration(
                      color: Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(14),
                      ),
                      border: Border(
                        bottom: BorderSide(color: Color(0xFFE2E8F0)),
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: Text(
                            '${_l10n?.incomeColName ?? 'NAME'} ↑↓',
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF64748B),
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 3,
                          child: Text(
                            _l10n?.incomeColDescription ?? 'DESCRIPTION',
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF64748B),
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(
                            '${_l10n?.incomeColDate ?? 'DATE'} ↑↓',
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF64748B),
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(
                            _l10n?.incomeColTime ?? 'TIME',
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF64748B),
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                        if (isFixed)
                          Expanded(
                            flex: 2,
                            child: Text(
                              _l10n?.incomeColSchedule ?? 'SCHEDULE',
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF64748B),
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                        Expanded(
                          flex: 2,
                          child: Text(
                            '${_l10n?.incomeColAmount ?? 'AMOUNT'} ↑↓',
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF64748B),
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 128,
                          child: Text(
                            _l10n?.incomeColActions ?? 'ACTIONS',
                            textAlign: TextAlign.right,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF64748B),
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (filtered.isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 48,
                      ),
                      child: Center(
                        child: Text(
                          _l10n?.expenseNoRecordsCreate ??
                              'No records found. Click the add button above to create one.',
                          style: const TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF64748B),
                          ),
                        ),
                      ),
                    )
                  else
                    ListView.separated(
                      padding: EdgeInsets.zero,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: filtered.length,
                      separatorBuilder: (_, _) => const Divider(
                        height: 1,
                        thickness: 1,
                        color: Color(0xFFF1F5F9),
                      ),
                      itemBuilder: (context, index) {
                        final item = filtered[index];
                        return Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 14,
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                flex: 2,
                                child: Text(
                                  item.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFFDC2626),
                                  ),
                                ),
                              ),
                              Expanded(
                                flex: 3,
                                child: Text(
                                  item.description.isEmpty
                                      ? '—'
                                      : item.description,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: Color(0xFF334155),
                                  ),
                                ),
                              ),
                              Expanded(
                                flex: 2,
                                child: Text(
                                  item.dateLabel,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: Color(0xFF334155),
                                  ),
                                ),
                              ),
                              Expanded(
                                flex: 2,
                                child: Text(
                                  item.timeLabel,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: Color(0xFF334155),
                                  ),
                                ),
                              ),
                              if (isFixed)
                                Expanded(
                                  flex: 2,
                                  child: Text(
                                    _localizedSchedule(item.schedule),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      color: Color(0xFF334155),
                                    ),
                                  ),
                                ),
                              Expanded(
                                flex: 2,
                                child: Text(
                                  '₹${_formatAmount(item.amount)}',
                                  style: const TextStyle(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFFDC2626),
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: 128,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    IconButton(
                                      tooltip: _l10n?.incomeActionView ?? 'View',
                                      padding: EdgeInsets.zero,
                                      constraints: const BoxConstraints(
                                        minWidth: 32,
                                        minHeight: 32,
                                      ),
                                      style: IconButton.styleFrom(
                                        tapTargetSize:
                                            MaterialTapTargetSize.shrinkWrap,
                                      ),
                                      visualDensity: VisualDensity.compact,
                                      onPressed: () =>
                                          _showScheduledExpenseDetails(item),
                                      icon: const Icon(
                                        LucideIcons.eye,
                                        size: 15,
                                        color: Color(0xFF475569),
                                      ),
                                    ),
                                    IconButton(
                                      tooltip: _l10n?.actionEdit ?? 'Edit',
                                      padding: EdgeInsets.zero,
                                      constraints: const BoxConstraints(
                                        minWidth: 32,
                                        minHeight: 32,
                                      ),
                                      style: IconButton.styleFrom(
                                        tapTargetSize:
                                            MaterialTapTargetSize.shrinkWrap,
                                      ),
                                      visualDensity: VisualDensity.compact,
                                      onPressed: () =>
                                          _openScheduledExpenseDialog(
                                            isFixed: isFixed,
                                            existing: item,
                                          ),
                                      icon: const Icon(
                                        LucideIcons.pencil,
                                        size: 15,
                                        color: Color(0xFF475569),
                                      ),
                                    ),
                                    IconButton(
                                      tooltip: _l10n?.actionDelete ?? 'Delete',
                                      padding: EdgeInsets.zero,
                                      constraints: const BoxConstraints(
                                        minWidth: 32,
                                        minHeight: 32,
                                      ),
                                      style: IconButton.styleFrom(
                                        tapTargetSize:
                                            MaterialTapTargetSize.shrinkWrap,
                                      ),
                                      visualDensity: VisualDensity.compact,
                                      onPressed: () async {
                                        final confirmed =
                                            await _confirmDeleteExpense(
                                          title: item.name,
                                          amountText:
                                              '₹${_formatAmount(item.amount)}',
                                        );
                                        if (!confirmed || !mounted) return;
                                        setState(() {
                                          if (isFixed) {
                                            _fixedExpenses.removeWhere(
                                              (e) => e.id == item.id,
                                            );
                                          } else {
                                            _additionalExpenses.removeWhere(
                                              (e) => e.id == item.id,
                                            );
                                          }
                                        });
                                        await _persistScheduledExpenses();
                                        if (int.tryParse(item.id) != null ||
                          item.id.startsWith('tx:')) {
                                          try {
                                            await ref
                                                .read(expenseRepositoryProvider)
                                                .delete(item.id);
                                            if (mounted) {
                                              ref.invalidate(
                                                expenseEntriesProvider,
                                              );
                                              ref
                                                  .read(
                                                    booksConsoleViewModelProvider
                                                        .notifier,
                                                  )
                                                  .refresh();
                                            }
                                          } catch (error) {
                                            if (mounted) {
                                              ScaffoldMessenger.of(
                                                context,
                                              ).showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    expenseErrorMessage(
                                                      error,
                                                      _l10n?.expenseDeleteError ??
                                                          'Could not delete the expense.',
                                                    ),
                                                  ),
                                                ),
                                              );
                                            }
                                          }
                                        }
                                      },
                                      icon: const Icon(
                                        LucideIcons.trash2,
                                        size: 15,
                                        color: Color(0xFFDC2626),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSpendWiseSection(double screenWidth) {
    final isMobile = screenWidth < 768;
    final theme = AppColors.of(context);
    final totalPurchase = _spendWiseProducts.fold<double>(
      0,
      (s, p) => s + p.purchaseValue,
    );
    final totalAdditional = _spendWiseProducts.fold<double>(
      0,
      (s, p) => s + p.additionalExpenses,
    );

    Widget buildCard(
      String label,
      String value,
      IconData icon,
      Color bg,
      Color fg,
    ) {
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: theme.isDark ? theme.cardSurface : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: theme.border),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                      color: theme.secondaryText,
                      letterSpacing: 0.4,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    value,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: theme.primaryText,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: theme.isDark ? fg.withValues(alpha: 0.16) : bg,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, size: 18, color: fg),
            ),
          ],
        ),
      );
    }

    final cards = [
      buildCard(
        _l10n?.expenseSpendWiseTotalProducts ?? 'TOTAL PRODUCTS',
        '${_spendWiseProducts.length}',
        LucideIcons.package,
        const Color(0xFFDCFCE7),
        const Color(0xFF166534),
      ),
      buildCard(
        _l10n?.expenseSpendWiseTotalPurchase ?? 'TOTAL PURCHASE VALUE',
        '₹${_formatAmount(totalPurchase)}',
        LucideIcons.indianRupee,
        const Color(0xFFDBEAFE),
        const Color(0xFF2563EB),
      ),
      buildCard(
        _l10n?.expenseSpendWiseTotalAdditional ?? 'TOTAL ADDITIONAL EXPENSES',
        '₹${_formatAmount(totalAdditional)}',
        LucideIcons.wrench,
        const Color(0xFFFEF3C7),
        const Color(0xFFD97706),
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _l10n?.expenseTabSpendWise ?? 'SpendWise',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: theme.primaryText,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          _l10n?.expenseSpendWiseSubtitle ??
              'Track owned products, warranties, and actual lifecycle maintenance or running expenses.',
          style: TextStyle(fontSize: 12.5, color: theme.secondaryText),
        ),
        const SizedBox(height: 16),
        if (isMobile)
          Column(
            children: [
              for (var i = 0; i < cards.length; i++) ...[
                if (i > 0) const SizedBox(height: 10),
                cards[i],
              ],
            ],
          )
        else
          Row(
            children: [
              for (var i = 0; i < cards.length; i++) ...[
                if (i > 0) const SizedBox(width: 14),
                Expanded(child: cards[i]),
              ],
            ],
          ),
        const SizedBox(height: 16),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: theme.isDark ? theme.cardSurface : Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: theme.border),
          ),
          child: _spendWiseProducts.isEmpty
              ? Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 44,
                  ),
                  child: Center(
                    child: Text(
                      _l10n?.expenseSpendWiseEmpty ??
                          'No SpendWise products yet. Click + Add SpendWise Product above to add one.',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF64748B),
                      ),
                    ),
                  ),
                )
              : ListView.separated(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _spendWiseProducts.length,
                  separatorBuilder: (_, _) => const Divider(
                    height: 1,
                    thickness: 1,
                    color: Color(0xFFF1F5F9),
                  ),
                  itemBuilder: (context, index) {
                    final p = _spendWiseProducts[index];
                    return ListTile(
                      title: Text(
                        p.name,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                      subtitle: Text(
                        _l10n?.expenseSpendWiseRowSummary(
                              '₹${_formatAmount(p.purchaseValue)}',
                              '₹${_formatAmount(p.additionalExpenses)}',
                            ) ??
                            'Purchase: ₹${_formatAmount(p.purchaseValue)} • Additional: ₹${_formatAmount(p.additionalExpenses)}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF64748B),
                        ),
                      ),
                      trailing: IconButton(
                        tooltip: _l10n?.actionDelete ?? 'Delete',
                        onPressed: () => setState(
                          () => _spendWiseProducts.removeWhere(
                            (e) => e.id == p.id,
                          ),
                        ),
                        icon: const Icon(
                          LucideIcons.trash2,
                          size: 16,
                          color: Color(0xFFDC2626),
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  void _showExpenseDetails(ExpenseRecord item) {
    final title = item.notes?.isNotEmpty == true
        ? item.notes!
        : (item.category.isNotEmpty
              ? _localizedCategory(item.category)
              : (_l10n?.navExpense ?? 'Expense'));
    final date = item.date;
    final dateLabel = date == null
        ? '-'
        : '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
    final timeLabel = (item.time != null && item.time!.trim().isNotEmpty)
        ? item.time!.trim()
        : (date == null
              ? '00:00'
              : '${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}');

    _showExpenseDetailPreviewDialog(
      title: title,
      subtitle: item.category.isNotEmpty
          ? _localizedCategory(item.category)
          : (_l10n?.navExpense ?? 'Expense'),
      rows: [
        (
          label: _l10n?.incomeFieldAmount ?? 'Amount',
          value: '₹${_formatAmount(item.amount ?? 0)}',
          isAmount: true,
        ),
        (
          label: _l10n?.incomeFieldPaymentMode ?? 'Payment Mode',
          value: item.paymentMode.isNotEmpty
              ? _localizedPaymentMode(item.paymentMode)
              : '-',
          isAmount: false,
        ),
        (
          label: _l10n?.incomeFieldDate ?? 'Date',
          value: dateLabel,
          isAmount: false,
        ),
        (
          label: _l10n?.incomeFieldTime ?? 'Time',
          value: timeLabel,
          isAmount: false,
        ),
        (
          label: _l10n?.expenseSourceNameLabel ?? 'Source Name',
          value: (item.notes != null && item.notes!.trim().isNotEmpty)
              ? item.notes!.trim()
              : '-',
          isAmount: false,
        ),
      ],
      onEdit: () => _openExpenseModal(item),
    );
  }

  void _showScheduledExpenseDetails(_ScheduledExpenseItem item) {
    _showExpenseDetailPreviewDialog(
      title: item.name,
      subtitle: _localizedSchedule(item.schedule),
      rows: [
        (
          label: _l10n?.incomeFieldAmount ?? 'Amount',
          value: '₹${_formatAmount(item.amount)}',
          isAmount: true,
        ),
        (
          label: _l10n?.incomeFieldSchedule ?? 'Schedule',
          value: _localizedSchedule(item.schedule),
          isAmount: false,
        ),
        (
          label: _l10n?.incomeFieldDate ?? 'Date',
          value: item.dateLabel,
          isAmount: false,
        ),
        (
          label: _l10n?.incomeFieldTime ?? 'Time',
          value: item.timeLabel,
          isAmount: false,
        ),
        (
          label: _l10n?.incomeFieldDescription ?? 'Description',
          value: item.description.trim().isNotEmpty
              ? item.description.trim()
              : '-',
          isAmount: false,
        ),
      ],
      onEdit: () => _openScheduledExpenseDialog(
        isFixed: _activeTab == 1,
        existing: item,
      ),
    );
  }

  void _showExpenseDetailPreviewDialog({
    required String title,
    required String subtitle,
    required List<({String label, String value, bool isAmount})> rows,
    required VoidCallback onEdit,
  }) {
    final dialogTheme = AppColors.of(context);
    showDialog<void>(
      context: context,
      builder: (dialogContext) => Dialog(
        backgroundColor:
            dialogTheme.isDark ? dialogTheme.cardSurface : Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 460),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: dialogTheme.isDark
                            ? const Color(0xFFDC2626).withValues(alpha: 0.16)
                            : const Color(0xFFFEF2F2),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      alignment: Alignment.center,
                      child: const Icon(
                        LucideIcons.trendingDown,
                        size: 18,
                        color: Color(0xFFDC2626),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                              color: dialogTheme.primaryText,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            subtitle,
                            style: TextStyle(
                              fontSize: 12.5,
                              color: dialogTheme.secondaryText,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.of(dialogContext).pop(),
                      icon: const Icon(LucideIcons.x, size: 18),
                      color: dialogTheme.secondaryText,
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Divider(height: 1, color: dialogTheme.border),
                const SizedBox(height: 16),
                for (final row in rows)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 110,
                          child: Text(
                            row.label,
                            style: TextStyle(
                              fontSize: 13,
                              color: dialogTheme.secondaryText,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            row.value,
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: row.isAmount
                                  ? FontWeight.w800
                                  : FontWeight.w600,
                              color: row.isAmount
                                  ? (dialogTheme.isDark
                                        ? dialogTheme.error
                                        : const Color(0xFFDC2626))
                                  : dialogTheme.primaryText,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    OutlinedButton.icon(
                      onPressed: () {
                        Navigator.of(dialogContext).pop();
                        onEdit();
                      },
                      icon: const Icon(LucideIcons.pencil, size: 15),
                      label: Text(_l10n?.actionEdit ?? 'Edit'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: dialogTheme.primaryText,
                        side: BorderSide(color: dialogTheme.border),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: () => Navigator.of(dialogContext).pop(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF14532D),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text(_l10n?.actionClose ?? 'Close'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _openScheduledExpenseDialog({
    required bool isFixed,
    _ScheduledExpenseItem? existing,
  }) async {
    final nameCtrl = TextEditingController(text: existing?.name ?? '');
    final descCtrl = TextEditingController(text: existing?.description ?? '');
    final amountCtrl = TextEditingController(
      text: existing != null ? existing.amount.toStringAsFixed(0) : '',
    );
    const scheduleOptions = ['Daily', 'Weekly', 'Monthly', 'Yearly'];
    const categoryOptions = [
      'Food',
      'Travel',
      'Shopping',
      'Rent',
      'Education',
      'Medical',
      'Entertainment',
      'Fuel',
      'Bills',
      'Other',
    ];
    const noWalletValue = '__no_wallet__';

    var schedule = existing?.schedule ?? (isFixed ? 'Monthly' : 'One-time');
    if (isFixed && !scheduleOptions.contains(schedule)) {
      schedule = 'Monthly';
    }
    var category = 'Other';
    var selectedWallet = noWalletValue;
    var selectedDate = DateTime.now();
    TimeOfDay? selectedTime;

    final accountKey = ref.read(incomeAccountKeyProvider);
    final accounts = accountKey == null
        ? const <IncomeAccountOption>[]
        : (ref.read(incomeAccountsProvider(accountKey)).valueOrNull ??
              const <IncomeAccountOption>[]);

    String formatDateDmy(DateTime d) =>
        '${d.day.toString().padLeft(2, '0')}-${d.month.toString().padLeft(2, '0')}-${d.year}';

    String formatTimeHm(TimeOfDay? t) {
      if (t == null) return '--:--';
      return '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';
    }

    final dialogTheme = AppColors.of(context);
    InputDecoration fieldDecoration(String hint) => InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(fontSize: 13, color: dialogTheme.secondaryText),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      filled: true,
      fillColor:
          dialogTheme.isDark ? dialogTheme.secondarySurface : Colors.white,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: dialogTheme.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(
          color: dialogTheme.isDark
              ? dialogTheme.primaryGreen
              : const Color(0xFF14532D),
          width: 1.5,
        ),
      ),
    );

    Widget fieldLabel(String text) => Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: dialogTheme.primaryText,
        ),
      ),
    );

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setModalState) {
          final keyboardInset = MediaQuery.viewInsetsOf(context).bottom;
          final maxHeight =
              (MediaQuery.sizeOf(context).height - keyboardInset - 32)
                  .clamp(280.0, 760.0);

          return Dialog(
            backgroundColor:
                dialogTheme.isDark ? dialogTheme.cardSurface : Colors.white,
            insetPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 16,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 480, maxHeight: maxHeight),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            existing != null
                                ? (isFixed
                                      ? (_l10n?.expenseEditFixedTitle ??
                                            'Edit Fixed Expense')
                                      : (_l10n?.expenseEditAdditionalTitle ??
                                            'Edit Additional Expense'))
                                : (isFixed
                                      ? (_l10n?.expenseAddFixedTitle ??
                                            'Add Fixed Expense')
                                      : (_l10n?.expenseAddAdditionalTitle ??
                                            'Add Additional Expense')),
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              color: dialogTheme.primaryText,
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: () => Navigator.pop(ctx),
                          borderRadius: BorderRadius.circular(10),
                          child: Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: dialogTheme.isDark
                                  ? dialogTheme.secondarySurface
                                  : const Color(0xFFECFDF5),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(
                              LucideIcons.x,
                              size: 16,
                              color: dialogTheme.secondaryText,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    fieldLabel(
                      _l10n?.expenseFieldNameRequired ?? 'Expense Name *',
                    ),
                    TextField(
                      controller: nameCtrl,
                      decoration: fieldDecoration(
                        _l10n?.expenseHintHouseRent ??
                            'e.g. House Rent, Internet Bill',
                      ),
                    ),
                    const SizedBox(height: 14),
                    fieldLabel(_l10n?.incomeFieldDescription ?? 'Description'),
                    TextField(
                      controller: descCtrl,
                      decoration: fieldDecoration(
                        _l10n?.incomeHintDescription ?? 'Optional details...',
                      ),
                    ),
                    const SizedBox(height: 14),
                    if (isFixed)
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                fieldLabel(
                                  _l10n?.incomeFieldAmountRequired ??
                                      'Amount (₹) *',
                                ),
                                TextField(
                                  controller: amountCtrl,
                                  keyboardType:
                                      const TextInputType.numberWithOptions(
                                        decimal: true,
                                      ),
                                  decoration: fieldDecoration('0.00'),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                fieldLabel(
                                  _l10n?.incomeFieldSchedule ?? 'Schedule',
                                ),
                                AppInlineDropdown<String>(
                                  value: schedule,
                                  items: scheduleOptions
                                      .map(
                                        (s) => DropdownMenuItem<String>(
                                          value: s,
                                          child: Text(_localizedSchedule(s)),
                                        ),
                                      )
                                      .toList(),
                                  onChanged: (v) {
                                    if (v != null) {
                                      setModalState(() => schedule = v);
                                    }
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      )
                    else ...[
                      fieldLabel(
                        _l10n?.incomeFieldAmountRequired ?? 'Amount (₹) *',
                      ),
                      TextField(
                        controller: amountCtrl,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: fieldDecoration('0.00'),
                      ),
                    ],
                    const SizedBox(height: 14),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              fieldLabel(
                                _l10n?.incomeCategoryLabel ?? 'Category',
                              ),
                              AppInlineDropdown<String>(
                                value: category,
                                items: categoryOptions
                                    .map(
                                      (c) => DropdownMenuItem<String>(
                                        value: c,
                                        child: Text(
                                          _localizedCategory(c),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    )
                                    .toList(),
                                onChanged: (v) {
                                  if (v != null) {
                                    setModalState(() => category = v);
                                  }
                                },
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              fieldLabel(
                                _l10n?.incomeAssociatedWallet ??
                                    'Associated Wallet',
                              ),
                              AppInlineDropdown<String>(
                                value: selectedWallet,
                                items: [
                                  DropdownMenuItem<String>(
                                    value: noWalletValue,
                                    child: Text(
                                      _l10n?.incomeNoWallet ?? 'No Wallet',
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  ...accounts.map(
                                    (acc) => DropdownMenuItem<String>(
                                      value: acc.id,
                                      child: Text(
                                        acc.balance != null
                                            ? '${acc.name} (₹${acc.balance!.toStringAsFixed(0)})'
                                            : acc.name,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ),
                                ],
                                onChanged: (v) {
                                  if (v != null) {
                                    setModalState(() => selectedWallet = v);
                                  }
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              fieldLabel(_l10n?.incomeFieldDate ?? 'Date'),
                              InkWell(
                                onTap: () async {
                                  final picked = await showDatePicker(
                                    context: context,
                                    initialDate: selectedDate,
                                    firstDate: DateTime(2020),
                                    lastDate: DateTime(2035),
                                  );
                                  if (picked != null) {
                                    setModalState(() => selectedDate = picked);
                                  }
                                },
                                borderRadius: BorderRadius.circular(10),
                                child: Container(
                                  height: 44,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                  ),
                                  decoration: BoxDecoration(
                                    color: dialogTheme.isDark
                                        ? dialogTheme.secondarySurface
                                        : Colors.white,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                      color: dialogTheme.border,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Flexible(
                                        child: FittedBox(
                                          fit: BoxFit.scaleDown,
                                          alignment: Alignment.centerLeft,
                                          child: Text(
                                            formatDateDmy(selectedDate),
                                            style: TextStyle(
                                              fontSize: 13,
                                              color: dialogTheme.primaryText,
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 4),
                                      Icon(
                                        LucideIcons.calendar,
                                        size: 16,
                                        color: dialogTheme.secondaryText,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              fieldLabel(_l10n?.incomeFieldTime ?? 'Time'),
                              InkWell(
                                onTap: () async {
                                  final picked = await showTimePicker(
                                    context: context,
                                    initialTime:
                                        selectedTime ?? TimeOfDay.now(),
                                  );
                                  if (picked != null) {
                                    setModalState(() => selectedTime = picked);
                                  }
                                },
                                borderRadius: BorderRadius.circular(10),
                                child: Container(
                                  height: 44,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                  ),
                                  decoration: BoxDecoration(
                                    color: dialogTheme.isDark
                                        ? dialogTheme.secondarySurface
                                        : Colors.white,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                      color: dialogTheme.border,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Flexible(
                                        child: FittedBox(
                                          fit: BoxFit.scaleDown,
                                          alignment: Alignment.centerLeft,
                                          child: Text(
                                            formatTimeHm(selectedTime),
                                            style: TextStyle(
                                              fontSize: 13,
                                              color: dialogTheme.primaryText,
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 4),
                                      Icon(
                                        LucideIcons.clock,
                                        size: 16,
                                        color: dialogTheme.secondaryText,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        OutlinedButton(
                          onPressed: () => Navigator.pop(ctx),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: dialogTheme.primaryText,
                            side: BorderSide(color: dialogTheme.border),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 11,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: Text(
                            _l10n?.actionCancel ?? 'Cancel',
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                        const SizedBox(width: 10),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF14532D),
                            foregroundColor: Colors.white,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 22,
                              vertical: 11,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          onPressed: () async {
                            final name = nameCtrl.text.trim();
                            final amt =
                                double.tryParse(amountCtrl.text.trim()) ?? 0;
                            if (name.isEmpty || amt <= 0) return;
                            final desc = descCtrl.text.trim();
                            const months = [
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
                            final dateLabel =
                                existing?.dateLabel ??
                                '${selectedDate.day.toString().padLeft(2, '0')} ${months[selectedDate.month - 1]} ${selectedDate.year}';
                            final effectiveTime =
                                selectedTime ?? TimeOfDay.now();
                            final hour12 = effectiveTime.hour % 12 == 0
                                ? 12
                                : effectiveTime.hour % 12;
                            final amPm = effectiveTime.hour >= 12 ? 'pm' : 'am';
                            final timeLabel =
                                existing?.timeLabel ??
                                '${hour12.toString().padLeft(2, '0')}:${effectiveTime.minute.toString().padLeft(2, '0')} $amPm';
                            final item = _ScheduledExpenseItem(
                              id:
                                  existing?.id ??
                                  DateTime.now().microsecondsSinceEpoch
                                      .toString(),
                              name: name,
                              description: desc,
                              dateLabel: dateLabel,
                              timeLabel: timeLabel,
                              schedule: schedule,
                              amount: amt,
                            );
                            setState(() {
                              final list = isFixed
                                  ? _fixedExpenses
                                  : _additionalExpenses;
                              if (existing != null) {
                                final idx = list.indexWhere(
                                  (e) => e.id == existing.id,
                                );
                                if (idx != -1) {
                                  list[idx] = item;
                                } else {
                                  list.insert(0, item);
                                }
                              } else {
                                list.insert(0, item);
                              }
                            });
                            await _persistScheduledExpenses();
                            if (ctx.mounted) Navigator.pop(ctx);
                            try {
                              final saved =
                                  await ref.read(expenseRepositoryProvider).save(
                                        id: existing != null &&
                                                (int.tryParse(existing.id) !=
                                                        null ||
                                                    existing.id
                                                        .startsWith('tx:'))
                                            ? existing.id
                                            : null,
                                        category: category,
                                        amount: amt,
                                        date: selectedDate,
                                        paymentMode: 'Bank Transfer',
                                        notes: isFixed
                                            ? '[Fixed] $name'
                                            : '[Add] $name',
                                        description: desc.isEmpty ? name : desc,
                                        payeeName: name,
                                        subcategory: name,
                                        accountId: selectedWallet == noWalletValue
                                            ? null
                                            : selectedWallet,
                                        isRecurring: isFixed,
                                        recurringType:
                                            isFixed ? schedule : 'additional',
                                        time: timeLabel,
                                        expenseStatus: 'paid',
                                      );
                              if (saved != null && mounted) {
                                setState(() {
                                  final list = isFixed
                                      ? _fixedExpenses
                                      : _additionalExpenses;
                                  list.removeWhere((e) => e.id == item.id);
                                });
                                await _persistScheduledExpenses();
                              }
                              if (mounted) {
                                ref.invalidate(expenseEntriesProvider);
                                ref
                                    .read(booksConsoleViewModelProvider.notifier)
                                    .refresh();
                              }
                            } catch (e) {
                              if (mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      expenseErrorMessage(
                                        e,
                                        _l10n?.expenseSyncError ??
                                            'Saved locally; could not sync expense to server.',
                                      ),
                                    ),
                                  ),
                                );
                              }
                            }
                          },
                          child: Text(
                            _l10n?.incomeActionSave ?? 'Save',
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> _openSpendWiseProductDialog() async {
    final nameCtrl = TextEditingController();
    final purchaseCtrl = TextEditingController();
    final additionalCtrl = TextEditingController(text: '0');

    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          _l10n?.expenseAddSpendWiseButton ?? 'Add SpendWise Product',
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameCtrl,
                decoration: InputDecoration(
                  labelText:
                      _l10n?.expenseSpendWiseFieldName ?? 'Product Name *',
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: purchaseCtrl,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText:
                      _l10n?.expenseSpendWiseFieldPurchase ??
                      'Purchase Value (₹) *',
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: additionalCtrl,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText:
                      _l10n?.expenseSpendWiseFieldAdditional ??
                      'Additional Expenses (₹)',
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(_l10n?.actionCancel ?? 'Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF166534),
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              final name = nameCtrl.text.trim();
              final purchase = double.tryParse(purchaseCtrl.text.trim()) ?? 0;
              final additional =
                  double.tryParse(additionalCtrl.text.trim()) ?? 0;
              if (name.isEmpty || purchase <= 0) return;
              setState(() {
                _spendWiseProducts.insert(
                  0,
                  _SpendWiseProductItem(
                    id: DateTime.now().microsecondsSinceEpoch.toString(),
                    name: name,
                    purchaseValue: purchase,
                    additionalExpenses: additional,
                  ),
                );
              });
              Navigator.pop(ctx);
            },
            child: Text(_l10n?.incomeActionSave ?? 'Save'),
          ),
        ],
      ),
    );
  }

  Widget _buildExpensesTableCard({
    required BuildContext context,
    required List<ExpenseRecord> filteredList,
    required double screenWidth,
  }) {
    final isNarrow = screenWidth < 720;

    final headerRow = Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
      decoration: const BoxDecoration(
        color: Color(0xFFF8FAFC),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(15),
          topRight: Radius.circular(15),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(
              (_l10n?.expenseSourceNameLabel ?? 'SOURCE NAME').toUpperCase(),
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: Color(0xFF64748B),
                letterSpacing: 0.5,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              (_l10n?.incomeCategoryLabel ?? 'CATEGORY').toUpperCase(),
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: Color(0xFF64748B),
                letterSpacing: 0.5,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              _l10n?.incomeColDate ?? 'DATE',
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: Color(0xFF64748B),
                letterSpacing: 0.5,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              (_l10n?.incomeFieldPaymentMode ?? 'METHOD').toUpperCase(),
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: Color(0xFF64748B),
                letterSpacing: 0.5,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              _l10n?.incomeColAmount ?? 'AMOUNT',
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: Color(0xFF64748B),
                letterSpacing: 0.5,
              ),
            ),
          ),
          SizedBox(
            width: _actionsColumnWidth,
            child: Text(
              _l10n?.incomeColActions ?? 'ACTION',
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: Color(0xFF64748B),
                letterSpacing: 0.5,
              ),
            ),
          ),
        ],
      ),
    );

    final Widget bodyContent;
    if (filteredList.isEmpty) {
      bodyContent = Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 54),
        child: Center(
          child: Text(
            _l10n?.expenseNoExpensesFound ?? 'No expenses found.',
            style: const TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w500,
              color: Color(0xFF94A3B8),
            ),
          ),
        ),
      );
    } else {
      bodyContent = ListView.separated(
        padding: EdgeInsets.zero,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: filteredList.length,
        separatorBuilder: (_, _) =>
            const Divider(height: 1, thickness: 1, color: Color(0xFFF1F5F9)),
        itemBuilder: (context, index) {
          final item = filteredList[index];
          final date = item.date;
          final dateLabel = date == null
              ? '—'
              : '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
          final deleting = _deletingIds.contains(item.id);
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            child: Row(
              children: [
                Expanded(
                  flex: 3,
                  child: Text(
                    item.notes?.isNotEmpty == true ? item.notes! : '—',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: AppColors.darkText,
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFEF2F2),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        item.category.isEmpty
                            ? '—'
                            : _localizedCategory(item.category),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFFDC2626),
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    dateLabel,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF475569),
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF1F5F9),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        item.paymentMode.isEmpty
                            ? '—'
                            : _localizedPaymentMode(item.paymentMode),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF334155),
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    item.amount == null ? '—' : formatInrCurrency(item.amount!),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFFDC2626),
                    ),
                  ),
                ),
                SizedBox(
                  width: _actionsColumnWidth,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      IconButton(
                        tooltip: _l10n?.expenseTooltipEdit ?? 'Edit expense',
                        onPressed: deleting
                            ? null
                            : () => _openExpenseModal(item),
                        icon: const Icon(LucideIcons.pencil, size: 16),
                      ),
                      IconButton(
                        tooltip:
                            _l10n?.expenseTooltipDelete ?? 'Delete expense',
                        onPressed: deleting ? null : () => _deleteExpense(item),
                        icon: deleting
                            ? const SizedBox.square(
                                dimension: 16,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(LucideIcons.trash2, size: 16),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      );
    }

    final tableInner = Column(
      children: [
        headerRow,
        const Divider(height: 1, thickness: 1, color: AppColors.border),
        bodyContent,
      ],
    );

    return Container(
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
      child: isNarrow
          ? SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SizedBox(width: 660, child: tableInner),
            )
          : tableInner,
    );
  }
}

class _ExpenseStatCard extends StatelessWidget {
  final String title;
  final String value;
  final String subtext;
  final Color subtextColor;
  final Color iconBg;
  final Icon icon;

  const _ExpenseStatCard({
    required this.title,
    required this.value,
    required this.subtext,
    required this.subtextColor,
    required this.iconBg,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final isCompact = MediaQuery.sizeOf(context).width < 850;
    final theme = AppColors.of(context);
    return Container(
      padding: EdgeInsets.all(isCompact ? 14 : 20),
      decoration: BoxDecoration(
        color: theme.isDark ? theme.cardSurface : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.border),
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
        mainAxisAlignment: isCompact
            ? MainAxisAlignment.spaceBetween
            : MainAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: isCompact ? 12 : 13.5,
                    fontWeight: FontWeight.w500,
                    color: theme.secondaryText,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: theme.isDark
                      ? theme.secondarySurface
                      : iconBg,
                  borderRadius: BorderRadius.circular(10),
                ),
                alignment: Alignment.center,
                child: icon,
              ),
            ],
          ),
          SizedBox(height: isCompact ? 8 : 12),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              style: TextStyle(
                fontSize: isCompact ? 22 : 28,
                fontWeight: FontWeight.w800,
                color: theme.primaryText,
                letterSpacing: -0.5,
              ),
            ),
          ),
          SizedBox(height: isCompact ? 6 : 8),
          Text(
            subtext,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: isCompact ? 11 : 12,
              fontWeight: FontWeight.w600,
              color: subtextColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChipPopup extends StatelessWidget {
  final IconData icon;
  final String label;
  final List<String> options;
  final String Function(String)? optionLabelBuilder;
  final ValueChanged<String> onSelected;

  const _FilterChipPopup({
    required this.icon,
    required this.label,
    required this.options,
    this.optionLabelBuilder,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final theme = AppColors.of(context);
    return PopupMenuButton<String>(
      onSelected: onSelected,
      itemBuilder: (context) => options
          .map(
            (opt) => PopupMenuItem<String>(
              value: opt,
              child: Text(
                optionLabelBuilder?.call(opt) ?? opt,
                style: const TextStyle(fontSize: 13),
              ),
            ),
          )
          .toList(),
      child: Container(
        height: 42,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: theme.isDark ? theme.cardSurface : Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: theme.border),
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 15, color: theme.secondaryText),
              const SizedBox(width: 7),
              Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: theme.primaryText,
                ),
              ),
              const SizedBox(width: 6),
              Icon(
                LucideIcons.chevronDown,
                size: 14,
                color: theme.secondaryText,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ScheduledExpenseItem {
  final String id;
  final String name;
  final String description;
  final String dateLabel;
  final String timeLabel;
  final String schedule;
  final double amount;

  const _ScheduledExpenseItem({
    required this.id,
    required this.name,
    required this.description,
    required this.dateLabel,
    required this.timeLabel,
    required this.schedule,
    required this.amount,
  });
}

class _SpendWiseProductItem {
  final String id;
  final String name;
  final double purchaseValue;
  final double additionalExpenses;

  const _SpendWiseProductItem({
    required this.id,
    required this.name,
    required this.purchaseValue,
    required this.additionalExpenses,
  });
}
