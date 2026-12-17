import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/theme/app_colors.dart';
import '../../../data/expense_provider.dart';
import '../../../widgets/modals/add_transaction_modal.dart';
import '../../dashboard/analytics/dashboard_analytics_aggregator.dart';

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
  String _selectedCategory = 'All categories';
  String _selectedDateFilter = 'All dates';
  final Set<String> _deletingIds = {};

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
      ),
    );
  }

  Future<void> _deleteExpense(ExpenseRecord expense) async {
    if (_deletingIds.contains(expense.id)) return;
    setState(() => _deletingIds.add(expense.id));
    try {
      await ref.read(expenseRepositoryProvider).delete(expense.id);
      if (mounted) ref.invalidate(expenseEntriesProvider);
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              expenseErrorMessage(error, 'Could not delete the expense.'),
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

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildMintHeaderBanner(horizontalPadding, screenWidth),
            Padding(
              padding: EdgeInsets.fromLTRB(
                horizontalPadding,
                22,
                horizontalPadding,
                isMobile ? 110 : 36,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1320),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (expenses.isLoading)
                        const Center(child: CircularProgressIndicator())
                      else if (expenses.hasError) ...[
                        Text(
                          expenseErrorMessage(
                            expenses.error!,
                            'Could not load expenses.',
                          ),
                        ),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: TextButton(
                            onPressed: () =>
                                ref.invalidate(expenseEntriesProvider),
                            child: const Text('Retry'),
                          ),
                        ),
                      ] else ...[
                        if (incompleteCount > 0) ...[
                          Text(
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
                        const SizedBox(height: 20),
                        _buildSearchAndFilters(
                          screenWidth: screenWidth,
                          categories: categories,
                        ),
                        const SizedBox(height: 18),
                        _buildExpensesTableCard(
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

  Widget _buildMintHeaderBanner(double horizontalPadding, double screenWidth) {
    final compact = screenWidth < 600;
    final leftTitle = Column(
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
            const Flexible(
              child: Text(
                'Expenses',
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF064E3B),
                  letterSpacing: -0.3,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        const Text(
          'Monitor and control your spending habits',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: Color(0xFF475569),
          ),
        ),
      ],
    );

    final addBtn = ElevatedButton.icon(
      onPressed: () => _openExpenseModal(),
      icon: const Icon(LucideIcons.plus, size: 15),
      label: const Text(
        'Add Expense',
        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF166534),
        foregroundColor: Colors.white,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(9)),
      ),
    );

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding,
        vertical: compact ? 16 : 18,
      ),
      decoration: const BoxDecoration(
        color: Color(0xFFEFFAF3),
        border: Border(bottom: BorderSide(color: Color(0xFFD1FAE5))),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1320),
          child: compact
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [leftTitle, const SizedBox(height: 12), addBtn],
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(child: leftTitle),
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
      title: 'Total Spend',
      value: formatInrCurrency(totalSpend),
      subtext: 'Updated live',
      subtextColor: const Color(0xFF059669),
      iconBg: const Color(0xFFFEE2E2),
      icon: const Icon(
        LucideIcons.trendingDown,
        size: 18,
        color: Color(0xFFDC2626),
      ),
    );

    final c2 = _ExpenseStatCard(
      title: 'Daily Average',
      value: formatInrCurrency(dailyAverage),
      subtext: 'Per day analysis',
      subtextColor: const Color(0xFF64748B),
      iconBg: const Color(0xFFFEF3C7),
      icon: const Icon(
        LucideIcons.calendar,
        size: 18,
        color: Color(0xFFD97706),
      ),
    );

    final c3 = _ExpenseStatCard(
      title: 'Total Transactions',
      value: '$totalTransactions',
      subtext: 'Across $uniqueCategoriesCount categories',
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

    return Column(
      children: [
        c1,
        const SizedBox(height: 12),
        c2,
        const SizedBox(height: 12),
        c3,
      ],
    );
  }

  Widget _buildSearchAndFilters({
    required double screenWidth,
    required List<String> categories,
  }) {
    final searchField = SizedBox(
      height: 42,
      child: TextField(
        controller: _searchController,
        onChanged: (_) => setState(() {}),
        style: const TextStyle(fontSize: 13.5, color: AppColors.darkText),
        decoration: InputDecoration(
          hintText: 'Search expenses...',
          hintStyle: const TextStyle(fontSize: 13, color: Color(0xFF94A3B8)),
          prefixIcon: const Icon(
            LucideIcons.search,
            size: 16,
            color: Color(0xFF94A3B8),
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
          fillColor: AppColors.cardBackground,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: AppColors.border),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: AppColors.primaryGreen),
          ),
        ),
      ),
    );

    final categoryBtn = _FilterChipPopup(
      icon: LucideIcons.filter,
      label: _selectedCategory,
      options: categories,
      onSelected: (val) => setState(() => _selectedCategory = val),
    );

    final dateBtn = _FilterChipPopup(
      icon: LucideIcons.calendar,
      label: _selectedDateFilter,
      options: _dateFilters,
      onSelected: (val) => setState(() => _selectedDateFilter = val),
    );

    if (screenWidth < 760) {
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
      child: const Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(
              'DESCRIPTION',
              style: TextStyle(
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
              'CATEGORY',
              style: TextStyle(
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
              'DATE',
              style: TextStyle(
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
              'METHOD',
              style: TextStyle(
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
              'AMOUNT',
              style: TextStyle(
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
              'ACTION',
              textAlign: TextAlign.right,
              style: TextStyle(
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
      bodyContent = const Padding(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 54),
        child: Center(
          child: Text(
            'No expenses found.',
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w500,
              color: Color(0xFF94A3B8),
            ),
          ),
        ),
      );
    } else {
      bodyContent = ListView.separated(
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
                        item.category.isEmpty ? '—' : item.category,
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
                        item.paymentMode.isEmpty ? '—' : item.paymentMode,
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
                        tooltip: 'Edit expense',
                        onPressed: deleting
                            ? null
                            : () => _openExpenseModal(item),
                        icon: const Icon(LucideIcons.pencil, size: 16),
                      ),
                      IconButton(
                        tooltip: 'Delete expense',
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
    return Container(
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
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF475569),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(10),
                ),
                alignment: Alignment.center,
                child: icon,
              ),
            ],
          ),
          const SizedBox(height: 12),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w800,
                color: AppColors.darkText,
                letterSpacing: -0.5,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            subtext,
            style: TextStyle(
              fontSize: 12,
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
  final ValueChanged<String> onSelected;

  const _FilterChipPopup({
    required this.icon,
    required this.label,
    required this.options,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      onSelected: onSelected,
      itemBuilder: (context) => options
          .map(
            (opt) => PopupMenuItem<String>(
              value: opt,
              child: Text(opt, style: const TextStyle(fontSize: 13)),
            ),
          )
          .toList(),
      child: Container(
        height: 42,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.border),
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 15, color: const Color(0xFF475569)),
              const SizedBox(width: 7),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF334155),
                ),
              ),
              const SizedBox(width: 6),
              const Icon(
                LucideIcons.chevronDown,
                size: 14,
                color: Color(0xFF64748B),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
