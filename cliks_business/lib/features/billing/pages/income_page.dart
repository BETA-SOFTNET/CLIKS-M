import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/theme/app_colors.dart';
import '../models/income_models.dart';
import '../providers/income_api_provider.dart';

enum _IncomeTab { income, fixed, additional }

enum _SortColumn { name, date, amount }

class IncomePage extends ConsumerStatefulWidget {
  const IncomePage({super.key});

  @override
  ConsumerState<IncomePage> createState() => _IncomePageState();
}

class _IncomePageState extends ConsumerState<IncomePage> {
  final TextEditingController _searchController = TextEditingController();

  _IncomeTab _selectedTab = _IncomeTab.income;
  String _selectedCategory = 'All categories';
  String _selectedDateFilter = 'All dates';
  _SortColumn _sortColumn = _SortColumn.date;
  bool _sortAscending = false;

  static const List<String> _categories = [
    'All categories',
    'Sales & Revenue',
    'Client Retainer',
    'Freelance',
    'Investment Return',
    'Consulting',
    'Salary',
    'Other Income',
  ];

  static const List<String> _dateFilters = [
    'All dates',
    'Today',
    'This Week',
    'This Month',
    'Last Month',
    'This Year',
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  String _tabKey(_IncomeTab tab) {
    switch (tab) {
      case _IncomeTab.income:
        return 'income';
      case _IncomeTab.fixed:
        return 'fixed';
      case _IncomeTab.additional:
        return 'additional';
    }
  }

  String _tabLabel(_IncomeTab tab) {
    switch (tab) {
      case _IncomeTab.income:
        return 'Income';
      case _IncomeTab.fixed:
        return 'Fixed Income';
      case _IncomeTab.additional:
        return 'Additional Income';
    }
  }

  String _addButtonLabel() {
    switch (_selectedTab) {
      case _IncomeTab.income:
        return 'Add Income';
      case _IncomeTab.fixed:
        return 'Add Fixed Income';
      case _IncomeTab.additional:
        return 'Add Additional Income';
    }
  }

  void _toggleSort(_SortColumn column) {
    setState(() {
      if (_sortColumn == column) {
        _sortAscending = !_sortAscending;
      } else {
        _sortColumn = column;
        _sortAscending = column == _SortColumn.name;
      }
    });
  }

  bool _matchesDateFilter(DateTime date, String filter) {
    if (filter == 'All dates') return true;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final d = DateTime(date.year, date.month, date.day);

    switch (filter) {
      case 'Today':
        return d == today;
      case 'This Week':
        final weekStart = today.subtract(Duration(days: today.weekday - 1));
        final weekEnd = weekStart.add(const Duration(days: 7));
        return !d.isBefore(weekStart) && d.isBefore(weekEnd);
      case 'This Month':
        return date.year == now.year && date.month == now.month;
      case 'Last Month':
        final lastMonth = DateTime(now.year, now.month - 1, 1);
        return date.year == lastMonth.year && date.month == lastMonth.month;
      case 'This Year':
        return date.year == now.year;
      default:
        return true;
    }
  }

  Future<void> _openAddOrEditDialog({
    required String accountKey,
    required List<IncomeAccountOption> accounts,
    required String? selectedFinancialAccountId,
    IncomeApiEntry? existing,
  }) async {
    final notifier = ref.read(incomeNotifierProvider(accountKey).notifier);
    final saved = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (_) => _IncomeApiFormDialog(
        initialEntry: existing,
        accounts: accounts,
        initialAccountId: existing?.accountId ?? selectedFinancialAccountId,
        onSubmit: (payload) async {
          if (existing == null) {
            await notifier.createIncome(payload);
          } else {
            await notifier.updateIncome(existing.id, payload);
          }
        },
      ),
    );
    if (saved == true && mounted) {
      _showFeedback(
        existing == null ? 'Income added.' : 'Income updated.',
      );
    }
  }

  void _openViewDialog({
    required IncomeApiEntry item,
    required String accountKey,
    required List<IncomeAccountOption> accounts,
    required String? selectedFinancialAccountId,
  }) {
    final accountName = accounts
            .where((a) => a.id == item.accountId)
            .map((a) => a.name)
            .firstOrNull ??
        (item.accountId != null ? 'Account #${item.accountId}' : '-');

    showDialog(
      context: context,
      builder: (dialogContext) => Dialog(
        backgroundColor: Colors.white,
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
                        color: const Color(0xFFECFDF5),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      alignment: Alignment.center,
                      child: const Icon(
                        LucideIcons.trendingUp,
                        size: 18,
                        color: Color(0xFF14532D),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.source,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                              color: AppColors.darkText,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            item.category,
                            style: const TextStyle(
                              fontSize: 12.5,
                              color: Color(0xFF64748B),
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.of(dialogContext).pop(),
                      icon: const Icon(LucideIcons.x, size: 18),
                      color: const Color(0xFF64748B),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                const Divider(height: 1, color: Color(0xFFE2E8F0)),
                const SizedBox(height: 16),
                _detailRow(
                  'Amount',
                  '₹${_formatCurrency(item.amount)}',
                  valueColor: const Color(0xFF16A34A),
                  isBold: true,
                ),
                _detailRow('Account', accountName),
                _detailRow('Date', _formatDate(item.date)),
                _detailRow('Time', _formatTime(item.date)),
                _detailRow(
                  'Notes',
                  (item.notes != null && item.notes!.trim().isNotEmpty)
                      ? item.notes!.trim()
                      : '-',
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    OutlinedButton.icon(
                      onPressed: () {
                        Navigator.of(dialogContext).pop();
                        _openAddOrEditDialog(
                          accountKey: accountKey,
                          accounts: accounts,
                          selectedFinancialAccountId:
                              selectedFinancialAccountId,
                          existing: item,
                        );
                      },
                      icon: const Icon(LucideIcons.pencil, size: 15),
                      label: const Text('Edit'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFF14532D),
                        side: const BorderSide(color: Color(0xFFD1D5DB)),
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
                      child: const Text('Close'),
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

  Widget _detailRow(
    String label,
    String value, {
    Color? valueColor,
    bool isBold = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 115,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 13,
                color: Color(0xFF64748B),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 13.5,
                color: valueColor ?? AppColors.darkText,
                fontWeight: isBold ? FontWeight.w700 : FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmAndDelete({
    required String accountKey,
    required IncomeApiEntry item,
  }) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          'Delete Income Entry',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
        ),
        content: Text(
          'Are you sure you want to delete "${item.source}" (₹${_formatCurrency(item.amount)})?',
          style: const TextStyle(fontSize: 13.5, color: Color(0xFF475569)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFDC2626),
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    try {
      await ref
          .read(incomeNotifierProvider(accountKey).notifier)
          .deleteIncome(item.id);
      if (mounted) {
        _showFeedback('${item.source} deleted.');
      }
    } catch (e) {
      if (mounted) {
        final msg = e is ApiException
            ? e.message
            : 'Unable to delete income entry.';
        _showFeedback(msg, isError: true);
      }
    }
  }

  void _showFeedback(String message, {bool isError = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        backgroundColor:
            isError ? const Color(0xFFDC2626) : const Color(0xFF14532D),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final accountKey = ref.watch(incomeAccountKeyProvider);
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 850;
    final paddingVal = isMobile ? 16.0 : 28.0;

    if (accountKey == null) {
      return Scaffold(
        backgroundColor: const Color(0xFFF8FAF9),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: const [
                Icon(
                  LucideIcons.wallet,
                  size: 40,
                  color: Color(0xFF64748B),
                ),
                SizedBox(height: 12),
                Text(
                  'Select an account',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.darkText,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Sign in and select an active account to view and manage income entries.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 13.5, color: Color(0xFF64748B)),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final incomeState = ref.watch(incomeNotifierProvider(accountKey));
    final accountsAsync = ref.watch(incomeAccountsProvider(accountKey));
    final accounts = accountsAsync.valueOrNull ?? const <IncomeAccountOption>[];
    final selectedFinancialAccountId = ref.watch(
      selectedIncomeFinancialAccountProvider(accountKey),
    );

    final scopedList = incomeState.scopedEntries;
    final selectedTabKey = _tabKey(_selectedTab);
    final query = _searchController.text.trim().toLowerCase();

    final filteredList = scopedList.where((item) {
      final matchesTab = selectedTabKey == 'income'
          ? (item.incomeType == 'income' ||
                (item.incomeType != 'fixed' &&
                    item.incomeType != 'additional'))
          : item.incomeType == selectedTabKey;
      final matchesQuery = query.isEmpty ||
          item.source.toLowerCase().contains(query) ||
          item.category.toLowerCase().contains(query) ||
          (item.notes ?? '').toLowerCase().contains(query);
      final matchesCategory = _selectedCategory == 'All categories' ||
          item.category == _selectedCategory;
      final matchesDate = _matchesDateFilter(item.date, _selectedDateFilter);
      return matchesTab && matchesQuery && matchesCategory && matchesDate;
    }).toList();

    filteredList.sort((a, b) {
      int cmp;
      switch (_sortColumn) {
        case _SortColumn.name:
          cmp = a.source.toLowerCase().compareTo(b.source.toLowerCase());
          break;
        case _SortColumn.date:
          cmp = a.date.compareTo(b.date);
          break;
        case _SortColumn.amount:
          cmp = a.amount.compareTo(b.amount);
          break;
      }
      return _sortAscending ? cmp : -cmp;
    });

    final totalIncome =
        scopedList.fold<double>(0.0, (sum, item) => sum + item.amount);
    final recurringRevenue = scopedList
        .where((item) => item.isRecurring || item.incomeType == 'fixed')
        .fold<double>(0.0, (sum, item) => sum + item.amount);
    final activeSourcesCount = scopedList.length;
    final uniqueCategoriesCount =
        scopedList.map((item) => item.category).toSet().length;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAF9),
      body: RefreshIndicator(
        onRefresh: () =>
            ref.read(incomeNotifierProvider(accountKey).notifier).refresh(),
        color: const Color(0xFF14532D),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.fromLTRB(paddingVal, 24, paddingVal, paddingVal),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(
                isMobile: isMobile,
                isMutating: incomeState.isMutating,
                onAddTap: () => _openAddOrEditDialog(
                  accountKey: accountKey,
                  accounts: accounts,
                  selectedFinancialAccountId: selectedFinancialAccountId,
                ),
              ).animate().fadeIn(duration: 350.ms),
              const SizedBox(height: 22),
              _buildStatCards(
                screenWidth,
                totalIncome,
                recurringRevenue,
                activeSourcesCount,
                uniqueCategoriesCount,
                isLoading: incomeState.isLoading && scopedList.isEmpty,
              ).animate().fadeIn(duration: 400.ms, delay: 80.ms),
              const SizedBox(height: 22),
              _buildSearchBar(
                isMobile: isMobile,
                accountKey: accountKey,
                accounts: accounts,
                selectedFinancialAccountId: selectedFinancialAccountId,
              ).animate().fadeIn(duration: 450.ms, delay: 120.ms),
              const SizedBox(height: 18),
              _buildTabSwitcher()
                  .animate()
                  .fadeIn(duration: 450.ms, delay: 150.ms),
              const SizedBox(height: 16),
              _buildIncomeTable(
                context: context,
                accountKey: accountKey,
                accounts: accounts,
                selectedFinancialAccountId: selectedFinancialAccountId,
                incomeState: incomeState,
                list: filteredList,
                isMobile: isMobile,
              ).animate().fadeIn(duration: 500.ms, delay: 180.ms),
              SizedBox(height: isMobile ? 110 : 36),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // 1. Top Header Row
  // ---------------------------------------------------------------------------
  Widget _buildHeader({
    required bool isMobile,
    required bool isMutating,
    required VoidCallback onAddTap,
  }) {
    final titleSection = Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: const Color(0xFF14532D),
            borderRadius: BorderRadius.circular(11),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF14532D).withValues(alpha: 0.18),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          alignment: Alignment.center,
          child: const Icon(
            LucideIcons.trendingUp,
            size: 20,
            color: Colors.white,
          ),
        ),
        const SizedBox(width: 14),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Income',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF0F3F2B),
                  letterSpacing: -0.4,
                  height: 1.15,
                ),
              ),
              SizedBox(height: 2),
              Text(
                'Track and manage your revenue streams',
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFF64748B),
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );

    final addButton = ElevatedButton.icon(
      onPressed: isMutating ? null : onAddTap,
      icon: const Icon(LucideIcons.plus, size: 16),
      label: Text(
        _addButtonLabel(),
        style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF14532D),
        foregroundColor: Colors.white,
        elevation: 2,
        shadowColor: const Color(0xFF14532D).withValues(alpha: 0.25),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );

    if (isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          titleSection,
          const SizedBox(height: 14),
          SizedBox(width: double.infinity, child: addButton),
        ],
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(child: titleSection),
        const SizedBox(width: 16),
        addButton,
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // 2. Three Stat Cards
  // ---------------------------------------------------------------------------
  Widget _buildStatCards(
    double screenWidth,
    double totalIncome,
    double recurringRevenue,
    int activeSources,
    int uniqueCategories, {
    required bool isLoading,
  }) {
    final c1 = _IncomeStatCard(
      title: 'Total Income',
      value: isLoading ? '—' : '₹${_formatIndianNumber(totalIncome)}',
      subtext: isLoading
          ? 'Loading from server...'
          : '$activeSources recorded entries',
      subtextColor: const Color(0xFF16A34A),
      iconWidget: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: const Color(0xFFDCFCE7),
          borderRadius: BorderRadius.circular(10),
        ),
        alignment: Alignment.center,
        child: const Text(
          '₹',
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.bold,
            color: Color(0xFF16A34A),
          ),
        ),
      ),
    );

    final c2 = _IncomeStatCard(
      title: 'Recurring Revenue',
      value: isLoading ? '—' : '₹${_formatIndianNumber(recurringRevenue)}',
      subtext: 'Monthly stable income',
      subtextColor: const Color(0xFF16A34A),
      iconWidget: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: const Color(0xFFEFF6FF),
          borderRadius: BorderRadius.circular(10),
        ),
        alignment: Alignment.center,
        child: const Icon(
          LucideIcons.calendar,
          size: 19,
          color: Color(0xFF3B82F6),
        ),
      ),
    );

    final c3 = _IncomeStatCard(
      title: 'Active Sources',
      value: isLoading ? '—' : '$activeSources',
      subtext: 'Across $uniqueCategories categories',
      subtextColor: const Color(0xFF16A34A),
      iconWidget: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: const Color(0xFFF5F3FF),
          borderRadius: BorderRadius.circular(10),
        ),
        alignment: Alignment.center,
        child: const Icon(
          LucideIcons.pieChart,
          size: 19,
          color: Color(0xFFA855F7),
        ),
      ),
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

  // ---------------------------------------------------------------------------
  // 3. Search & Filter Controls
  // ---------------------------------------------------------------------------
  Widget _buildSearchBar({
    required bool isMobile,
    required String accountKey,
    required List<IncomeAccountOption> accounts,
    required String? selectedFinancialAccountId,
  }) {
    final searchField = SizedBox(
      height: 42,
      child: TextField(
        controller: _searchController,
        onChanged: (_) => setState(() {}),
        style: const TextStyle(fontSize: 13.5),
        decoration: InputDecoration(
          hintText: 'Search income sources...',
          hintStyle: TextStyle(fontSize: 13, color: Colors.grey.shade400),
          prefixIcon: Icon(
            LucideIcons.search,
            size: 16,
            color: Colors.grey.shade400,
          ),
          suffixIcon: _searchController.text.isNotEmpty
              ? IconButton(
                  icon: const Icon(LucideIcons.x, size: 15),
                  onPressed: () {
                    _searchController.clear();
                    setState(() {});
                  },
                )
              : null,
          contentPadding: const EdgeInsets.symmetric(vertical: 8),
          filled: true,
          fillColor: Colors.white,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Color(0xFF14532D)),
          ),
        ),
      ),
    );

    final selectedAccountLabel = selectedFinancialAccountId == null
        ? 'All accounts'
        : (accounts
                  .where((a) => a.id == selectedFinancialAccountId)
                  .map((a) => a.name)
                  .firstOrNull ??
              'Account #$selectedFinancialAccountId');

    final accountButton = accounts.isEmpty
        ? null
        : PopupMenuButton<String>(
            onSelected: (val) {
              final nextId = val == '__all__' ? null : val;
              ref
                  .read(
                    selectedIncomeFinancialAccountProvider(accountKey).notifier,
                  )
                  .state = nextId;
              ref
                  .read(incomeNotifierProvider(accountKey).notifier)
                  .setFinancialAccount(nextId);
            },
            itemBuilder: (context) => [
              const PopupMenuItem<String>(
                value: '__all__',
                child: Text('All accounts', style: TextStyle(fontSize: 13)),
              ),
              ...accounts.map(
                (acc) => PopupMenuItem<String>(
                  value: acc.id,
                  child: Text(acc.name, style: const TextStyle(fontSize: 13)),
                ),
              ),
            ],
            child: Container(
              height: 42,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: const Color(0xFFE5E7EB)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    LucideIcons.wallet,
                    size: 15,
                    color: Color(0xFF475569),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    selectedAccountLabel,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF334155),
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(
                    LucideIcons.chevronDown,
                    size: 14,
                    color: Color(0xFF64748B),
                  ),
                ],
              ),
            ),
          );

    final categoryButton = PopupMenuButton<String>(
      onSelected: (val) => setState(() => _selectedCategory = val),
      itemBuilder: (context) => _categories.map((cat) {
        return PopupMenuItem<String>(
          value: cat,
          child: Text(cat, style: const TextStyle(fontSize: 13)),
        );
      }).toList(),
      child: Container(
        height: 42,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color(0xFFE5E7EB)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(LucideIcons.filter, size: 15, color: Color(0xFF475569)),
            const SizedBox(width: 8),
            Text(
              _selectedCategory,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: Color(0xFF334155),
              ),
            ),
            const SizedBox(width: 8),
            const Icon(
              LucideIcons.chevronDown,
              size: 14,
              color: Color(0xFF64748B),
            ),
          ],
        ),
      ),
    );

    final dateButton = PopupMenuButton<String>(
      onSelected: (val) => setState(() => _selectedDateFilter = val),
      itemBuilder: (context) => _dateFilters.map((period) {
        return PopupMenuItem<String>(
          value: period,
          child: Text(period, style: const TextStyle(fontSize: 13)),
        );
      }).toList(),
      child: Container(
        height: 42,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color(0xFFE5E7EB)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              LucideIcons.calendar,
              size: 15,
              color: Color(0xFF475569),
            ),
            const SizedBox(width: 8),
            Text(
              _selectedDateFilter,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: Color(0xFF334155),
              ),
            ),
            const SizedBox(width: 8),
            const Icon(
              LucideIcons.chevronDown,
              size: 14,
              color: Color(0xFF64748B),
            ),
          ],
        ),
      ),
    );

    if (isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          searchField,
          const SizedBox(height: 10),
          if (accountButton != null) ...[
            accountButton,
            const SizedBox(height: 10),
          ],
          Row(
            children: [
              Expanded(child: categoryButton),
              const SizedBox(width: 10),
              Expanded(child: dateButton),
            ],
          ),
        ],
      );
    }

    return Row(
      children: [
        Expanded(flex: 3, child: searchField),
        const Spacer(flex: 1),
        if (accountButton != null) ...[
          accountButton,
          const SizedBox(width: 12),
        ],
        categoryButton,
        const SizedBox(width: 12),
        dateButton,
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // 4. Segmented Tab Switcher (Income | Fixed Income | Additional Income)
  // ---------------------------------------------------------------------------
  Widget _buildTabSwitcher() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: _IncomeTab.values.map((tab) {
            final isSelected = tab == _selectedTab;
            return GestureDetector(
              onTap: () => setState(() => _selectedTab = tab),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected
                      ? const Color(0xFF14532D)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  _tabLabel(tab),
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                    color:
                        isSelected ? Colors.white : const Color(0xFF334155),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // 5. Income Records Table
  // ---------------------------------------------------------------------------
  Widget _buildIncomeTable({
    required BuildContext context,
    required String accountKey,
    required List<IncomeAccountOption> accounts,
    required String? selectedFinancialAccountId,
    required IncomeState incomeState,
    required List<IncomeApiEntry> list,
    required bool isMobile,
  }) {
    final tableCard = Container(
      constraints: BoxConstraints(minWidth: isMobile ? 760 : 0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE5E7EB)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            decoration: const BoxDecoration(
              color: Color(0xFFF8FAFC),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(14),
                topRight: Radius.circular(14),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  flex: 2,
                  child: _sortableHeader('NAME', _SortColumn.name),
                ),
                const Expanded(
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
                  child: _sortableHeader('DATE', _SortColumn.date),
                ),
                const Expanded(
                  flex: 1,
                  child: Text(
                    'TIME',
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
                  child: _sortableHeader('AMOUNT', _SortColumn.amount),
                ),
                const SizedBox(
                  width: 116,
                  child: Text(
                    'ACTIONS',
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
          ),
          const Divider(height: 1, thickness: 1, color: Color(0xFFE2E8F0)),
          if (incomeState.isLoading)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 56),
              child: Center(
                child: CircularProgressIndicator(color: Color(0xFF14532D)),
              ),
            )
          else if (incomeState.errorMessage != null)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 20),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      LucideIcons.circleAlert,
                      size: 28,
                      color: Color(0xFFDC2626),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      incomeState.errorMessage!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 13.5,
                        color: Color(0xFFDC2626),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: () => ref
                          .read(incomeNotifierProvider(accountKey).notifier)
                          .refresh(),
                      icon: const Icon(LucideIcons.refreshCw, size: 15),
                      label: const Text('Retry'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFF14532D),
                      ),
                    ),
                  ],
                ),
              ),
            )
          else if (list.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 56, horizontal: 20),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'No income entries found for this account.',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade500,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextButton.icon(
                      onPressed: () => _openAddOrEditDialog(
                        accountKey: accountKey,
                        accounts: accounts,
                        selectedFinancialAccountId: selectedFinancialAccountId,
                      ),
                      icon: const Icon(LucideIcons.plus, size: 15),
                      label: Text(_addButtonLabel()),
                      style: TextButton.styleFrom(
                        foregroundColor: const Color(0xFF14532D),
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: list.length,
              separatorBuilder: (_, __) => const Divider(
                height: 1,
                thickness: 1,
                color: Color(0xFFF1F5F9),
              ),
              itemBuilder: (context, index) {
                final item = list[index];
                final description =
                    (item.notes != null && item.notes!.trim().isNotEmpty)
                        ? item.notes!.trim()
                        : item.category;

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
                          item.source,
                          style: const TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF16A34A),
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Expanded(
                        flex: 3,
                        child: Text(
                          description,
                          style: const TextStyle(
                            fontSize: 13,
                            color: Color(0xFF475569),
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(
                          _formatDate(item.date),
                          style: const TextStyle(
                            fontSize: 13,
                            color: Color(0xFF475569),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Text(
                          _formatTime(item.date),
                          style: const TextStyle(
                            fontSize: 13,
                            color: Color(0xFF475569),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(
                          '₹${_formatCurrency(item.amount)}',
                          style: const TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF16A34A),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 116,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            _actionIconButton(
                              icon: LucideIcons.eye,
                              tooltip: 'View',
                              color: const Color(0xFF475569),
                              borderColor: const Color(0xFFE2E8F0),
                              onTap: () => _openViewDialog(
                                item: item,
                                accountKey: accountKey,
                                accounts: accounts,
                                selectedFinancialAccountId:
                                    selectedFinancialAccountId,
                              ),
                            ),
                            const SizedBox(width: 6),
                            _actionIconButton(
                              icon: LucideIcons.pencil,
                              tooltip: 'Edit',
                              color: const Color(0xFF475569),
                              borderColor: const Color(0xFFE2E8F0),
                              onTap: () => _openAddOrEditDialog(
                                accountKey: accountKey,
                                accounts: accounts,
                                selectedFinancialAccountId:
                                    selectedFinancialAccountId,
                                existing: item,
                              ),
                            ),
                            const SizedBox(width: 6),
                            _actionIconButton(
                              icon: LucideIcons.trash2,
                              tooltip: 'Delete',
                              color: const Color(0xFFEF4444),
                              borderColor: const Color(0xFFFECACA),
                              onTap: () => _confirmAndDelete(
                                accountKey: accountKey,
                                item: item,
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
    );

    if (isMobile) {
      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: SizedBox(
          width: 780,
          child: tableCard,
        ),
      );
    }
    return tableCard;
  }

  Widget _sortableHeader(String label, _SortColumn column) {
    final isActive = _sortColumn == column;
    return InkWell(
      onTap: () => _toggleSort(column),
      borderRadius: BorderRadius.circular(4),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: isActive
                  ? const Color(0xFF14532D)
                  : const Color(0xFF64748B),
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(width: 4),
          Icon(
            isActive
                ? (_sortAscending
                    ? LucideIcons.arrowUp
                    : LucideIcons.arrowDown)
                : LucideIcons.arrowUpDown,
            size: 12,
            color: isActive
                ? const Color(0xFF14532D)
                : const Color(0xFF94A3B8),
          ),
        ],
      ),
    );
  }

  Widget _actionIconButton({
    required IconData icon,
    required String tooltip,
    required Color color,
    required Color borderColor,
    required VoidCallback onTap,
  }) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: borderColor),
          ),
          alignment: Alignment.center,
          child: Icon(icon, size: 14, color: color),
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sept',
      'Oct',
      'Nov',
      'Dec',
    ];
    final day = date.day.toString().padLeft(2, '0');
    final month = months[date.month - 1];
    return '$day $month ${date.year}';
  }

  String _formatTime(DateTime date) {
    final hh = date.hour.toString().padLeft(2, '0');
    final mm = date.minute.toString().padLeft(2, '0');
    return '$hh:$mm';
  }

  String _formatCurrency(double val) {
    if (val == 0) return '0';
    if (val == val.roundToDouble()) {
      return _formatIndianInt(val.toInt());
    }
    return val.toStringAsFixed(2);
  }

  String _formatIndianNumber(double val) {
    if (val == 0) return '0';
    if (val == val.roundToDouble()) {
      return _formatIndianInt(val.toInt());
    }
    final parts = val.toStringAsFixed(2).split('.');
    return '${_formatIndianInt(int.parse(parts[0]))}.${parts[1]}';
  }

  String _formatIndianInt(int number) {
    final isNeg = number < 0;
    final str = number.abs().toString();
    if (str.length <= 3) return '${isNeg ? '-' : ''}$str';
    final lastThree = str.substring(str.length - 3);
    final remaining = str.substring(0, str.length - 3);
    final formattedRemaining = remaining.replaceAllMapped(
      RegExp(r'(\d)(?=(\d{2})+$)'),
      (m) => '${m[1]},',
    );
    return '${isNeg ? '-' : ''}$formattedRemaining,$lastThree';
  }
}

// -----------------------------------------------------------------------------
// Add / Edit Income Dialog (API-backed)
// -----------------------------------------------------------------------------
class _IncomeApiFormDialog extends StatefulWidget {
  final IncomeApiEntry? initialEntry;
  final List<IncomeAccountOption> accounts;
  final String? initialAccountId;
  final Future<void> Function(IncomeMutationPayload payload) onSubmit;

  const _IncomeApiFormDialog({
    this.initialEntry,
    required this.accounts,
    this.initialAccountId,
    required this.onSubmit,
  });

  @override
  State<_IncomeApiFormDialog> createState() => _IncomeApiFormDialogState();
}

class _IncomeApiFormDialogState extends State<_IncomeApiFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _sourceController;
  late final TextEditingController _amountController;
  late final TextEditingController _notesController;

  late DateTime _selectedDate;
  String? _selectedAccountId;
  bool _isSaving = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    final e = widget.initialEntry;
    _sourceController = TextEditingController(text: e?.source ?? '');
    _amountController = TextEditingController(
      text: e != null
          ? (e.amount == e.amount.roundToDouble()
              ? e.amount.toInt().toString()
              : e.amount.toStringAsFixed(2))
          : '',
    );
    _notesController = TextEditingController(text: e?.notes ?? '');
    _selectedDate = e?.date ?? DateTime.now();
    _selectedAccountId = e?.accountId ?? widget.initialAccountId;
  }

  @override
  void dispose() {
    _sourceController.dispose();
    _amountController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );
    if (picked == null) return;
    setState(() {
      _selectedDate = DateTime(
        picked.year,
        picked.month,
        picked.day,
        _selectedDate.hour,
        _selectedDate.minute,
      );
    });
  }

  Future<void> _handleSave() async {
    if (_isSaving) return;
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final parsedAmount = double.parse(_amountController.text.trim());
    final payload = IncomeMutationPayload(
      source: _sourceController.text.trim(),
      amount: parsedAmount,
      date: _selectedDate,
      accountId: _selectedAccountId,
      notes: _notesController.text.trim(),
    );

    setState(() {
      _isSaving = true;
      _errorMessage = null;
    });

    try {
      await widget.onSubmit(payload);
      if (mounted) {
        Navigator.of(context).pop(true);
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isSaving = false;
          _errorMessage = e is ApiException
              ? e.message
              : 'Failed to save income entry. Please try again.';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.initialEntry != null;
    final dateStr =
        '${_selectedDate.year}-${_selectedDate.month.toString().padLeft(2, '0')}-${_selectedDate.day.toString().padLeft(2, '0')}';

    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 460),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: const Color(0xFF14532D),
                        borderRadius: BorderRadius.circular(9),
                      ),
                      alignment: Alignment.center,
                      child: const Icon(
                        LucideIcons.trendingUp,
                        size: 18,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        isEditing ? 'Edit Income' : 'Add Income',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: AppColors.darkText,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed:
                          _isSaving ? null : () => Navigator.of(context).pop(),
                      icon: const Icon(LucideIcons.x, size: 18),
                      color: const Color(0xFF64748B),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                if (_errorMessage != null) ...[
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFEF2F2),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: const Color(0xFFFECACA)),
                    ),
                    child: Text(
                      _errorMessage!,
                      style: const TextStyle(
                        fontSize: 12.5,
                        color: Color(0xFFDC2626),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                ],
                TextFormField(
                  controller: _sourceController,
                  enabled: !_isSaving,
                  decoration: _inputDecoration(
                    'Income Source *',
                    hint: 'e.g. Salary, Freelance',
                  ),
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? 'Income source is required'
                      : null,
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _amountController,
                  enabled: !_isSaving,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: _inputDecoration('Amount (₹) *', hint: '15000'),
                  validator: (v) {
                    final parsed = double.tryParse((v ?? '').trim());
                    if (parsed == null || parsed <= 0) {
                      return 'Enter a valid positive amount';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 14),
                InkWell(
                  onTap: _isSaving ? null : _pickDate,
                  borderRadius: BorderRadius.circular(10),
                  child: InputDecorator(
                    decoration: _inputDecoration('Date *'),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(dateStr, style: const TextStyle(fontSize: 13.5)),
                        const Icon(
                          LucideIcons.calendar,
                          size: 16,
                          color: Color(0xFF64748B),
                        ),
                      ],
                    ),
                  ),
                ),
                if (widget.accounts.isNotEmpty) ...[
                  const SizedBox(height: 14),
                  DropdownButtonFormField<String>(
                    initialValue: widget.accounts.any(
                      (a) => a.id == _selectedAccountId,
                    )
                        ? _selectedAccountId
                        : null,
                    decoration: _inputDecoration('Account *'),
                    items: widget.accounts
                        .map(
                          (acc) => DropdownMenuItem<String>(
                            value: acc.id,
                            child: Text(acc.name),
                          ),
                        )
                        .toList(),
                    onChanged: _isSaving
                        ? null
                        : (val) => setState(() => _selectedAccountId = val),
                    validator: (v) => (v == null || v.trim().isEmpty)
                        ? 'Select an account'
                        : null,
                  ),
                ],
                const SizedBox(height: 14),
                TextFormField(
                  controller: _notesController,
                  enabled: !_isSaving,
                  maxLines: 2,
                  decoration: _inputDecoration(
                    'Notes',
                    hint: 'Optional details...',
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed:
                          _isSaving ? null : () => Navigator.of(context).pop(),
                      child: const Text('Cancel'),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: _isSaving ? null : _handleSave,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF14532D),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: _isSaving
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : Text(isEditing ? 'Save Changes' : 'Save Income'),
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

  InputDecoration _inputDecoration(String label, {String? hint}) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      labelStyle: const TextStyle(fontSize: 13, color: Color(0xFF64748B)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFF14532D)),
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// Income Stat Card Widget
// -----------------------------------------------------------------------------
class _IncomeStatCard extends StatelessWidget {
  final String title;
  final String value;
  final String subtext;
  final Color subtextColor;
  final Widget iconWidget;

  const _IncomeStatCard({
    required this.title,
    required this.value,
    required this.subtext,
    required this.subtextColor,
    required this.iconWidget,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFE5E7EB).withValues(alpha: 0.7),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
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
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey.shade600,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              iconWidget,
            ],
          ),
          const SizedBox(height: 12),
          FittedBox(
            alignment: Alignment.centerLeft,
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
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
