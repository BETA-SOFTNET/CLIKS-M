import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../core/localization/l10n_ext.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/theme/app_colors.dart';
import '../../../widgets/app_inline_dropdown.dart';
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
  bool _showSearch = false;
  String _selectedCategory = 'All categories';
  String _selectedDateFilter = 'All dates';
  _SortColumn _sortColumn = _SortColumn.date;
  bool _sortAscending = false;

  static const List<String> _categories = [
    'All categories',
    'Sales & Revenue',
    'Client Retainer',
    'Business',
    'Freelance',
    'Investment Return',
    'Investment',
    'Consulting',
    'Salary',
    'Rent Income',
    'Dividends',
    'Gift',
    'Bonus',
    'Other Income',
    'Other',
  ];

  String _formatScheduleLabel(String? raw, [AppLocalizations? l10n]) {
    final trimmed = raw?.trim() ?? '';
    if (trimmed.isEmpty) return l10n?.incomeScheduleMonthly ?? 'Monthly';
    switch (trimmed.toLowerCase()) {
      case 'monthly':
        return l10n?.incomeScheduleMonthly ?? 'Monthly';
      case 'weekly':
        return l10n?.incomeScheduleWeekly ?? 'Weekly';
      case 'quarterly':
        return l10n?.incomeScheduleQuarterly ?? 'Quarterly';
      case 'yearly':
        return l10n?.incomeScheduleYearly ?? 'Yearly';
      case 'daily':
        return l10n?.incomeScheduleDaily ?? 'Daily';
      case 'one-time':
      case 'onetime':
        return l10n?.incomeScheduleOneTime ?? 'One-time';
      default:
        final lower = trimmed.toLowerCase();
        return '${lower[0].toUpperCase()}${lower.substring(1)}';
    }
  }

  String _localizedCategory(AppLocalizations? l10n, String raw) {
    switch (raw) {
      case 'All categories':
        return l10n?.incomeCatAll ?? raw;
      case 'Sales & Revenue':
        return l10n?.incomeCatSalesRevenue ?? raw;
      case 'Client Retainer':
        return l10n?.incomeCatClientRetainer ?? raw;
      case 'Business':
        return l10n?.incomeCatBusiness ?? raw;
      case 'Freelance':
        return l10n?.incomeCatFreelance ?? raw;
      case 'Investment Return':
        return l10n?.incomeCatInvestmentReturn ?? raw;
      case 'Investment':
        return l10n?.incomeCatInvestment ?? raw;
      case 'Consulting':
        return l10n?.incomeCatConsulting ?? raw;
      case 'Salary':
        return l10n?.incomeCatSalary ?? raw;
      case 'Rent Income':
        return l10n?.incomeCatRentIncome ?? raw;
      case 'Dividends':
        return l10n?.incomeCatDividends ?? raw;
      case 'Gift':
        return l10n?.incomeCatGift ?? raw;
      case 'Bonus':
        return l10n?.incomeCatBonus ?? raw;
      case 'Other Income':
        return l10n?.incomeCatOtherIncome ?? raw;
      case 'Other':
        return l10n?.incomeCatOther ?? raw;
      default:
        return raw;
    }
  }

  String _localizedDateFilter(AppLocalizations? l10n, String raw) {
    switch (raw) {
      case 'All dates':
        return l10n?.incomeDateAll ?? raw;
      case 'Today':
        return l10n?.incomeDateToday ?? raw;
      case 'This Week':
        return l10n?.incomeDateThisWeek ?? raw;
      case 'This Month':
        return l10n?.incomeDateThisMonth ?? raw;
      case 'Last Month':
        return l10n?.incomeDateLastMonth ?? raw;
      case 'This Year':
        return l10n?.incomeDateThisYear ?? raw;
      default:
        return raw;
    }
  }

  String _localizedPaymentMode(AppLocalizations? l10n, String raw) {
    switch (raw) {
      case 'UPI':
        return l10n?.incomePayUpi ?? raw;
      case 'Bank Transfer':
        return l10n?.incomePayBankTransfer ?? raw;
      case 'Cash':
        return l10n?.incomePayCash ?? raw;
      case 'Card':
        return l10n?.incomePayCard ?? raw;
      case 'Cheque':
        return l10n?.incomePayCheque ?? raw;
      case 'Net Banking':
        return l10n?.incomePayNetBanking ?? raw;
      case 'Other':
        return l10n?.incomeCatOther ?? raw;
      default:
        return raw;
    }
  }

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

  void _selectTab(_IncomeTab tab) {
    setState(() => _selectedTab = tab);
    if (tab == _IncomeTab.fixed || tab == _IncomeTab.additional) {
      final accountKey = ref.read(incomeAccountKeyProvider);
      if (accountKey != null && accountKey.trim().isNotEmpty) {
        ref.invalidate(incomeGoalWalletsProvider(accountKey));
      }
    }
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

  String _tabLabel(_IncomeTab tab, AppLocalizations? l10n) {
    switch (tab) {
      case _IncomeTab.income:
        return l10n?.navIncome ?? 'Income';
      case _IncomeTab.fixed:
        return l10n?.incomeTabFixed ?? 'Fixed Income';
      case _IncomeTab.additional:
        return l10n?.incomeTabAdditional ?? 'Additional Income';
    }
  }

  String _addButtonLabel(AppLocalizations? l10n) {
    switch (_selectedTab) {
      case _IncomeTab.income:
        return l10n?.incomeAdd ?? 'Add Income';
      case _IncomeTab.fixed:
        return l10n?.incomeAddFixed ?? 'Add Fixed Income';
      case _IncomeTab.additional:
        return l10n?.incomeAddAdditional ?? 'Add Additional Income';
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
    final _IncomeFormMode formMode;
    if (existing != null) {
      if (existing.incomeType == 'fixed' || existing.isRecurring) {
        formMode = _IncomeFormMode.fixed;
      } else if (existing.incomeType == 'additional') {
        formMode = _IncomeFormMode.additional;
      } else {
        formMode = _IncomeFormMode.standard;
      }
    } else if (_selectedTab == _IncomeTab.fixed) {
      formMode = _IncomeFormMode.fixed;
    } else if (_selectedTab == _IncomeTab.additional) {
      formMode = _IncomeFormMode.additional;
    } else {
      formMode = _IncomeFormMode.standard;
    }
    final saved = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (_) => _IncomeApiFormDialog(
        initialEntry: existing,
        accounts: accounts,
        initialAccountId: existing?.accountId ?? selectedFinancialAccountId,
        formMode: formMode,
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
      final l10n = Localizations.of<AppLocalizations>(context, AppLocalizations);
      _showFeedback(
        existing == null
            ? (l10n?.incomeAddedSuccess ?? 'Income added.')
            : (l10n?.incomeUpdatedSuccess ?? 'Income updated.'),
      );
    }
  }

  void _openViewDialog({
    required IncomeApiEntry item,
    required String accountKey,
    required List<IncomeAccountOption> accounts,
    required String? selectedFinancialAccountId,
  }) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        final theme = AppColors.of(dialogContext);
        return Dialog(
          backgroundColor: theme.isDark ? theme.cardSurface : Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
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
                          color: theme.isDark
                              ? theme.primaryGreen.withValues(alpha: 0.16)
                              : const Color(0xFFECFDF5),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        alignment: Alignment.center,
                        child: Icon(
                          LucideIcons.trendingUp,
                          size: 18,
                          color: theme.isDark
                              ? theme.primaryGreen
                              : const Color(0xFF14532D),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.displaySource,
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                                color: theme.primaryText,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              item.category,
                              style: TextStyle(
                                fontSize: 12.5,
                                color: theme.secondaryText,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.of(dialogContext).pop(),
                        icon: const Icon(LucideIcons.x, size: 18),
                        color: theme.secondaryText,
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Divider(height: 1, color: theme.border),
                const SizedBox(height: 16),
                _detailRow(
                  Localizations.of<AppLocalizations>(
                        dialogContext,
                        AppLocalizations,
                      )?.incomeFieldAmount ??
                      'Amount',
                  '₹${_formatCurrency(item.amount)}',
                  valueColor: const Color(0xFF16A34A),
                  isBold: true,
                ),
                _detailRow(
                  Localizations.of<AppLocalizations>(
                        dialogContext,
                        AppLocalizations,
                      )?.incomeFieldDate ??
                      'Date',
                  _formatDate(item.date),
                ),
                if (item.isRecurring ||
                    item.incomeType == 'fixed' ||
                    item.displaySchedule != null)
                  _detailRow(
                    Localizations.of<AppLocalizations>(
                          dialogContext,
                          AppLocalizations,
                        )?.incomeFieldSchedule ??
                        'Schedule',
                    _formatScheduleLabel(
                      item.displaySchedule,
                      Localizations.of<AppLocalizations>(
                        dialogContext,
                        AppLocalizations,
                      ),
                    ),
                  )
                else
                  _detailRow(
                    Localizations.of<AppLocalizations>(
                          dialogContext,
                          AppLocalizations,
                        )?.incomeFieldTime ??
                        'Time',
                    item.time ?? _formatTime(item.date),
                  ),
                _detailRow(
                  Localizations.of<AppLocalizations>(
                        dialogContext,
                        AppLocalizations,
                      )?.incomeCategoryLabel ??
                      'Category',
                  _localizedCategory(
                    Localizations.of<AppLocalizations>(
                      dialogContext,
                      AppLocalizations,
                    ),
                    item.category,
                  ),
                ),
                _detailRow(
                  Localizations.of<AppLocalizations>(
                        dialogContext,
                        AppLocalizations,
                      )?.incomeFieldPaymentMode ??
                      'Payment Mode',
                  _localizedPaymentMode(
                    Localizations.of<AppLocalizations>(
                      dialogContext,
                      AppLocalizations,
                    ),
                    item.paymentMode,
                  ),
                ),
                _detailRow(
                  Localizations.of<AppLocalizations>(
                        dialogContext,
                        AppLocalizations,
                      )?.incomeFieldNotes ??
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
                      label: Text(
                        Localizations.of<AppLocalizations>(
                              dialogContext,
                              AppLocalizations,
                            )?.actionEdit ??
                            'Edit',
                      ),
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
                      child: Text(
                        Localizations.of<AppLocalizations>(
                              dialogContext,
                              AppLocalizations,
                            )?.actionClose ??
                            'Close',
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
    final l10n = Localizations.of<AppLocalizations>(context, AppLocalizations);
    final formattedAmount = _formatCurrency(item.amount);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        final dL10n = Localizations.of<AppLocalizations>(
          dialogContext,
          AppLocalizations,
        );
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: Text(
            dL10n?.incomeDeleteDialogTitle ?? 'Delete Income Entry',
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
          ),
          content: Text(
            dL10n?.incomeDeleteConfirm(item.displaySource, formattedAmount) ??
                'Are you sure you want to delete "${item.displaySource}" (₹$formattedAmount)?',
            style: const TextStyle(fontSize: 13.5, color: Color(0xFF475569)),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(dL10n?.actionCancel ?? 'Cancel'),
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
              child: Text(dL10n?.actionDelete ?? 'Delete'),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !mounted) return;

    try {
      await ref
          .read(incomeNotifierProvider(accountKey).notifier)
          .deleteIncome(item.id);
      if (mounted) {
        _showFeedback(
          l10n?.incomeDeletedSuccess(item.displaySource) ??
              '${item.displaySource} deleted.',
        );
      }
    } catch (e) {
      if (mounted) {
        final msg = e is ApiException
            ? e.message
            : (l10n?.incomeDeleteError ?? 'Unable to delete income entry.');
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
    final l10n = Localizations.of<AppLocalizations>(context, AppLocalizations);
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
              children: [
                const Icon(
                  LucideIcons.wallet,
                  size: 40,
                  color: Color(0xFF64748B),
                ),
                const SizedBox(height: 12),
                Text(
                  l10n?.incomeSelectAccountTitle ?? 'Select an account',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.darkText,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  l10n?.incomeSelectAccountBody ??
                      'Sign in and select an active account to view and manage income entries.',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 13.5,
                    color: Color(0xFF64748B),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final incomeState = ref.watch(incomeNotifierProvider(accountKey));
    final goalWalletsAsync =
        (_selectedTab == _IncomeTab.fixed ||
                _selectedTab == _IncomeTab.additional)
            ? ref.watch(incomeGoalWalletsProvider(accountKey))
            : null;
    final accountsAsync = ref.watch(incomeAccountsProvider(accountKey));
    final baseAccounts =
        accountsAsync.valueOrNull ?? const <IncomeAccountOption>[];
    final goalWallets = goalWalletsAsync?.valueOrNull ?? const <Map<String, dynamic>>[];
    final accounts = <IncomeAccountOption>[
      ...baseAccounts,
      for (final w in goalWallets)
        if ((w['id'] ?? '').toString().trim().isNotEmpty &&
            !baseAccounts.any((a) => a.id == w['id'].toString().trim()))
          IncomeAccountOption(
            id: w['id'].toString().trim(),
            name: (w['name'] ?? w['title'] ?? 'Wallet').toString().trim(),
            balance: double.tryParse(
              (w['current_amount'] ?? w['balance'] ?? '').toString(),
            ),
          ),
    ];
    final selectedFinancialAccountId = ref.watch(
      selectedIncomeFinancialAccountProvider(accountKey),
    );

    final scopedList = incomeState.scopedEntries;
    final selectedTabKey = _tabKey(_selectedTab);
    final query = _searchController.text.trim().toLowerCase();

    final filteredList = scopedList.where((item) {
      final matchesTab = selectedTabKey == 'income'
          ? true
          : selectedTabKey == 'fixed'
              ? (item.incomeType == 'fixed' || item.isRecurring)
              : item.incomeType == 'additional';
      final matchesQuery = query.isEmpty ||
          item.displaySource.toLowerCase().contains(query) ||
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
          cmp = a.displaySource.toLowerCase().compareTo(
            b.displaySource.toLowerCase(),
          );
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

    final summaryBaseList = scopedList.where((item) {
      final matchesCategory = _selectedCategory == 'All categories' ||
          item.category == _selectedCategory;
      final matchesDate = _matchesDateFilter(item.date, _selectedDateFilter);
      return matchesCategory && matchesDate;
    }).toList(growable: false);

    final totalIncome =
        summaryBaseList.fold<double>(0.0, (sum, item) => sum + item.amount);
    final recurringRevenue = summaryBaseList
        .where((item) => item.isRecurring || item.incomeType == 'fixed')
        .fold<double>(0.0, (sum, item) => sum + item.amount);
    final activeSourcesCount = summaryBaseList.length;
    final uniqueCategoriesCount =
        summaryBaseList.map((item) => item.category).toSet().length;

    final theme = AppColors.of(context);
    return Scaffold(
      backgroundColor: theme.isDark
          ? theme.background
          : const Color(0xFFF8FAF9),
      body: RefreshIndicator(
        notificationPredicate: (_) => false,
        onRefresh: () =>
            ref.read(incomeNotifierProvider(accountKey).notifier).refresh(),
        color: const Color(0xFF14532D),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.fromLTRB(
            paddingVal,
            isMobile ? 14 : 24,
            paddingVal,
            isMobile
                ? math.max(20.0, MediaQuery.paddingOf(context).bottom + 12.0)
                : paddingVal,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: isMobile
                ? [
                    if (incomeState.errorMessage != null &&
                        scopedList.isNotEmpty) ...[
                      _buildStaleDataBanner(
                        message: incomeState.errorMessage!,
                        accountKey: accountKey,
                        l10n: l10n,
                      ),
                      const SizedBox(height: 10),
                    ],
                    _buildMobileHeroCard(
                      totalIncome: totalIncome,
                      recurringRevenue: recurringRevenue,
                      activeSourcesCount: activeSourcesCount,
                      isLoading: incomeState.isLoading && scopedList.isEmpty,
                    ),
                    const SizedBox(height: 12),
                    _buildMobileActionRow(
                      accountKey: accountKey,
                      accounts: accounts,
                      selectedFinancialAccountId: selectedFinancialAccountId,
                      isMutating: incomeState.isMutating,
                    ),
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
                              l10n?.incomeSearchHint ?? 'Search income sources...',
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
                          fillColor:
                              theme.isDark ? theme.cardSurface : Colors.white,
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
                    _buildMobileIncomeList(
                      accountKey: accountKey,
                      accounts: accounts,
                      selectedFinancialAccountId: selectedFinancialAccountId,
                      incomeState: incomeState,
                      list: filteredList,
                    ),
                  ]
                : [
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
                    if (incomeState.errorMessage != null &&
                        scopedList.isNotEmpty) ...[
                      _buildStaleDataBanner(
                        message: incomeState.errorMessage!,
                        accountKey: accountKey,
                        l10n: l10n,
                      ),
                      const SizedBox(height: 14),
                    ],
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
                    const SizedBox(height: 36),
                  ],
          ),
        ),
      ),
    );
  }

  Widget _buildStaleDataBanner({
    required String message,
    required String accountKey,
    AppLocalizations? l10n,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFFEF2F2),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFFECACA)),
      ),
      child: Row(
        children: [
          const Icon(Icons.error_outline, size: 16, color: Color(0xFFB91C1C)),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              '$message (showing last loaded data)',
              style: const TextStyle(fontSize: 12, color: Color(0xFF991B1B)),
            ),
          ),
          TextButton(
            onPressed: () =>
                ref.read(incomeNotifierProvider(accountKey).notifier).refresh(),
            child: Text(l10n?.actionRetry ?? 'Retry'),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileHeroCard({
    required double totalIncome,
    required double recurringRevenue,
    required int activeSourcesCount,
    required bool isLoading,
  }) {
    final l10n = Localizations.of<AppLocalizations>(context, AppLocalizations);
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
                  label: l10n?.dashboardTotalIncome ?? 'Total Income',
                  value: isLoading
                      ? '—'
                      : '₹${_formatIndianNumber(totalIncome)}',
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildMobileHeroStatTile(
                  icon: Icons.repeat_rounded,
                  label: l10n?.incomeRecurringShort ?? 'Recurring',
                  value: isLoading
                      ? '—'
                      : '₹${_formatIndianNumber(recurringRevenue)}',
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildMobileHeroStatTile(
                  icon: Icons.pie_chart_outline_rounded,
                  label: l10n?.incomeSourcesShort ?? 'Sources',
                  value: isLoading
                      ? '—'
                      : (l10n?.incomeActiveCountLabel(activeSourcesCount) ??
                          '$activeSourcesCount Active'),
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

  void _openMobileFilterSheet() {
    final sheetTheme = AppColors.of(context);
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: sheetTheme.isDark ? sheetTheme.cardSurface : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (context, setSheetState) {
          final l10n = Localizations.of<AppLocalizations>(
            context,
            AppLocalizations,
          );
          final theme = AppColors.of(context);
          return SafeArea(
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
                            l10n?.incomeFilterTitle ?? 'Filter Income',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: theme.primaryText,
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
                          child: Text(l10n?.incomeReset ?? 'Reset'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      l10n?.incomeCategoryLabel ?? 'Category',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: theme.secondaryText,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _categories.map((cat) {
                        final selected = _selectedCategory == cat;
                        return ChoiceChip(
                          label: Text(_localizedCategory(l10n, cat)),
                          selected: selected,
                          backgroundColor: theme.isDark
                              ? theme.secondarySurface
                              : null,
                          selectedColor: const Color(0xFF14532D),
                          labelStyle: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                            color: selected ? Colors.white : theme.primaryText,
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
                      l10n?.incomeDateRangeLabel ?? 'Date Range',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: theme.secondaryText,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _dateFilters.map((df) {
                        final selected = _selectedDateFilter == df;
                        return ChoiceChip(
                          label: Text(_localizedDateFilter(l10n, df)),
                          selected: selected,
                          backgroundColor: theme.isDark
                              ? theme.secondarySurface
                              : null,
                          selectedColor: const Color(0xFF14532D),
                          labelStyle: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                            color: selected ? Colors.white : theme.primaryText,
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
          );
        },
      ),
    );
  }

  Widget _buildMobileActionRow({
    required String accountKey,
    required List<IncomeAccountOption> accounts,
    required String? selectedFinancialAccountId,
    required bool isMutating,
  }) {
    final l10n = Localizations.of<AppLocalizations>(context, AppLocalizations);
    final theme = AppColors.of(context);
    const primaryGreen = Color(0xFF14532D);
    final cardBg = theme.isDark ? theme.cardSurface : Colors.white;
    final cardBorder = theme.border;
    final textPrimary = theme.primaryText;
    return Row(
      children: [
        InkWell(
          onTap: () =>
              ref.read(incomeNotifierProvider(accountKey).notifier).refresh(),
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
              onPressed: _openMobileFilterSheet,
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
                l10n?.incomeFilter ?? 'Filter',
                overflow: TextOverflow.ellipsis,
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
              onPressed: isMutating
                  ? null
                  : () => _openAddOrEditDialog(
                      accountKey: accountKey,
                      accounts: accounts,
                      selectedFinancialAccountId: selectedFinancialAccountId,
                    ),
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
                  _addButtonLabel(l10n),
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
    final l10n = Localizations.of<AppLocalizations>(context, AppLocalizations);
    final theme = AppColors.of(context);
    const primaryGreen = Color(0xFF14532D);
    final cardBg = theme.isDark ? theme.cardSurface : Colors.white;
    final cardBorder = theme.border;
    final textPrimary = theme.primaryText;
    return Row(
      children: [
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildMobilePillTab(
                  _IncomeTab.income,
                  l10n?.incomeMobileTabAll ?? 'All',
                ),
                const SizedBox(width: 6),
                _buildMobilePillTab(
                  _IncomeTab.fixed,
                  l10n?.incomeMobileTabFixed ?? 'Fixed',
                ),
                const SizedBox(width: 6),
                _buildMobilePillTab(
                  _IncomeTab.additional,
                  l10n?.incomeMobileTabAdditional ?? 'Additional',
                ),
              ],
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

  Widget _buildMobilePillTab(_IncomeTab tab, String label) {
    final theme = AppColors.of(context);
    const primaryGreen = Color(0xFF14532D);
    final cardBg = theme.isDark ? theme.cardSurface : Colors.white;
    final cardBorder = theme.border;
    final textPrimary = theme.primaryText;
    final isSelected = _selectedTab == tab;
    return InkWell(
      onTap: () => _selectTab(tab),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: isSelected ? primaryGreen : cardBg,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: isSelected ? primaryGreen : cardBorder),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w600,
            color: isSelected ? Colors.white : textPrimary,
          ),
        ),
      ),
    );
  }

  Widget _buildMobileIncomeList({
    required String accountKey,
    required List<IncomeAccountOption> accounts,
    required String? selectedFinancialAccountId,
    required IncomeState incomeState,
    required List<IncomeApiEntry> list,
  }) {
    final l10n = Localizations.of<AppLocalizations>(context, AppLocalizations);
    final theme = AppColors.of(context);
    final primaryGreen =
        theme.isDark ? theme.primaryGreen : const Color(0xFF14532D);
    final cardBg = theme.isDark ? theme.cardSurface : Colors.white;
    final cardBorder = theme.border;
    final textPrimary = theme.primaryText;
    final textMuted = theme.secondaryText;
    final accentGreen =
        theme.isDark ? theme.primaryGreen : const Color(0xFF15803D);

    if (incomeState.isLoading && list.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 48),
        child: Center(
          child: CircularProgressIndicator(color: primaryGreen),
        ),
      );
    }

    if (incomeState.errorMessage != null && list.isEmpty) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: cardBg,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: cardBorder),
        ),
        child: Column(
          children: [
            Text(
              incomeState.errorMessage!,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12.5, color: theme.error),
            ),
            const SizedBox(height: 10),
            OutlinedButton(
              onPressed: () =>
                  ref.read(incomeNotifierProvider(accountKey).notifier).refresh(),
              child: Text(l10n?.actionRetry ?? 'Retry'),
            ),
          ],
        ),
      );
    }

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
            l10n?.incomeEmpty ?? 'No income entries found.',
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
        final isFixed = item.isRecurring || item.incomeType == 'fixed';
        return InkWell(
          onTap: () => _openViewDialog(
            item: item,
            accountKey: accountKey,
            accounts: accounts,
            selectedFinancialAccountId: selectedFinancialAccountId,
          ),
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
                    color: primaryGreen.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    isFixed
                        ? Icons.repeat_rounded
                        : Icons.account_balance_wallet_outlined,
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
                        item.displaySource,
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
                        '${_localizedCategory(l10n, item.category)} • ${_formatDate(item.date)}',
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
                      '₹${_formatCurrency(item.amount)}',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: accentGreen,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      isFixed
                          ? '${l10n?.incomeMobileTabFixed ?? 'Fixed'} • ${_formatScheduleLabel(item.displaySchedule, l10n)}'
                          : (l10n?.incomeMobileTabAdditional ?? 'Additional'),
                      style: TextStyle(
                        fontSize: 9.5,
                        color: textMuted,
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 8),
                _actionIconButton(
                  icon: LucideIcons.trash2,
                  tooltip: l10n?.actionDelete ?? 'Delete',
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
        );
      },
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
    final l10n = Localizations.of<AppLocalizations>(context, AppLocalizations);
    final addButton = ElevatedButton.icon(
      onPressed: isMutating ? null : onAddTap,
      icon: const Icon(LucideIcons.plus, size: 16),
      label: Text(
        _addButtonLabel(l10n),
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
      return SizedBox(width: double.infinity, child: addButton);
    }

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
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n?.navIncome ?? 'Income',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: AppColors.of(context).isDark
                      ? AppColors.of(context).primaryText
                      : const Color(0xFF0F3F2B),
                  letterSpacing: -0.4,
                  height: 1.15,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                l10n?.incomeSubtitle ?? 'Track and manage your revenue streams',
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w400,
                  color: AppColors.of(context).secondaryText,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );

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
    final l10n = Localizations.of<AppLocalizations>(context, AppLocalizations);
    final c1 = _IncomeStatCard(
      title: l10n?.dashboardTotalIncome ?? 'Total Income',
      value: isLoading ? '—' : '₹${_formatIndianNumber(totalIncome)}',
      subtext: isLoading
          ? (l10n?.incomeLoadingServer ?? 'Loading from server...')
          : (l10n?.incomeRecordedEntries(activeSources) ??
              '$activeSources recorded entries'),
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
      title: l10n?.incomeRecurringRevenue ?? 'Recurring Revenue',
      value: isLoading ? '—' : '₹${_formatIndianNumber(recurringRevenue)}',
      subtext: l10n?.incomeMonthlyStable ?? 'Monthly stable income',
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
      title: l10n?.incomeActiveSources ?? 'Active Sources',
      value: isLoading ? '—' : '$activeSources',
      subtext: l10n?.incomeAcrossCategories(uniqueCategories) ??
          'Across $uniqueCategories categories',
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

    return GridView.count(
      padding: EdgeInsets.zero,
      crossAxisCount: screenWidth >= 280 ? 2 : 1,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: screenWidth >= 420
          ? 1.45
          : (screenWidth >= 360 ? 1.2 : 1.05),
      children: [c1, c2, c3],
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
    final l10n = Localizations.of<AppLocalizations>(context, AppLocalizations);
    final theme = AppColors.of(context);
    final fieldBg = theme.isDark ? theme.cardSurface : Colors.white;
    final fieldBorder = theme.border;
    final searchField = SizedBox(
      height: 42,
      child: TextField(
        controller: _searchController,
        onChanged: (_) => setState(() {}),
        style: TextStyle(fontSize: 13.5, color: theme.primaryText),
        decoration: InputDecoration(
          hintText: l10n?.incomeSearchHint ?? 'Search income sources...',
          hintStyle: TextStyle(fontSize: 13, color: theme.secondaryText),
          prefixIcon: Icon(
            LucideIcons.search,
            size: 16,
            color: theme.secondaryText,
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
          fillColor: fieldBg,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: fieldBorder),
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
    );

    final selectedAccountLabel = selectedFinancialAccountId == null
        ? (l10n?.incomeAllAccounts ?? 'All accounts')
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
              PopupMenuItem<String>(
                value: '__all__',
                child: Text(
                  l10n?.incomeAllAccounts ?? 'All accounts',
                  style: const TextStyle(fontSize: 13),
                ),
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
                color: fieldBg,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: fieldBorder),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    LucideIcons.wallet,
                    size: 15,
                    color: theme.secondaryText,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    selectedAccountLabel,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: theme.primaryText,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    LucideIcons.chevronDown,
                    size: 14,
                    color: theme.secondaryText,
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
          child: Text(
            _localizedCategory(l10n, cat),
            style: const TextStyle(fontSize: 13),
          ),
        );
      }).toList(),
      child: Container(
        height: 42,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: fieldBg,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: fieldBorder),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(LucideIcons.filter, size: 15, color: theme.secondaryText),
            const SizedBox(width: 8),
            Text(
              _localizedCategory(l10n, _selectedCategory),
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: theme.primaryText,
              ),
            ),
            const SizedBox(width: 8),
            Icon(
              LucideIcons.chevronDown,
              size: 14,
              color: theme.secondaryText,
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
          child: Text(
            _localizedDateFilter(l10n, period),
            style: const TextStyle(fontSize: 13),
          ),
        );
      }).toList(),
      child: Container(
        height: 42,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: fieldBg,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: fieldBorder),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              LucideIcons.calendar,
              size: 15,
              color: theme.secondaryText,
            ),
            const SizedBox(width: 8),
            Text(
              _localizedDateFilter(l10n, _selectedDateFilter),
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: theme.primaryText,
              ),
            ),
            const SizedBox(width: 8),
            Icon(
              LucideIcons.chevronDown,
              size: 14,
              color: theme.secondaryText,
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
    final l10n = Localizations.of<AppLocalizations>(context, AppLocalizations);
    final theme = AppColors.of(context);
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: theme.isDark ? theme.secondarySurface : const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: theme.border),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: _IncomeTab.values.map((tab) {
            final isSelected = tab == _selectedTab;
            return GestureDetector(
              onTap: () => _selectTab(tab),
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
                  _tabLabel(tab, l10n),
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                    color: isSelected ? Colors.white : theme.primaryText,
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
    final l10n = Localizations.of<AppLocalizations>(context, AppLocalizations);
    final theme = AppColors.of(context);
    final tableCard = Container(
      constraints: BoxConstraints(minWidth: isMobile ? 760 : 0),
      decoration: BoxDecoration(
        color: theme.isDark ? theme.cardSurface : Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: theme.border),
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
            decoration: BoxDecoration(
              color: theme.isDark
                  ? theme.secondarySurface
                  : const Color(0xFFF8FAFC),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(14),
                topRight: Radius.circular(14),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  flex: 2,
                  child: _sortableHeader(
                    l10n?.incomeColName ?? 'NAME',
                    _SortColumn.name,
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Text(
                    l10n?.incomeColDescription ?? 'DESCRIPTION',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: theme.secondaryText,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: _sortableHeader(
                    l10n?.incomeColDate ?? 'DATE',
                    _SortColumn.date,
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Text(
                    _selectedTab == _IncomeTab.fixed
                        ? (l10n?.incomeColSchedule ?? 'SCHEDULE')
                        : (l10n?.incomeColTime ?? 'TIME'),
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: theme.secondaryText,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: _sortableHeader(
                    l10n?.incomeColAmount ?? 'AMOUNT',
                    _SortColumn.amount,
                  ),
                ),
                SizedBox(
                  width: 116,
                  child: Text(
                    l10n?.incomeColActions ?? 'ACTIONS',
                    textAlign: TextAlign.end,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: theme.secondaryText,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Divider(height: 1, thickness: 1, color: theme.border),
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
                      label: Text(l10n?.actionRetry ?? 'Retry'),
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
                      l10n?.incomeEmptyForAccount ??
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
                      label: Text(_addButtonLabel(l10n)),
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
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: list.length,
              separatorBuilder: (_, _) => const Divider(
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
                          item.displaySource,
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
                          _selectedTab == _IncomeTab.fixed
                              ? _formatScheduleLabel(item.displaySchedule, l10n)
                              : (item.time ?? _formatTime(item.date)),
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
                              tooltip: l10n?.incomeActionView ?? 'View',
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
                              tooltip: l10n?.actionEdit ?? 'Edit',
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
                              tooltip: l10n?.actionDelete ?? 'Delete',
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
    final theme = AppColors.of(context);
    final activeColor =
        theme.isDark ? theme.primaryGreen : const Color(0xFF14532D);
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
              color: isActive ? activeColor : theme.secondaryText,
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
            color: isActive ? activeColor : theme.secondaryText,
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
    final theme = AppColors.of(context);
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            color: theme.isDark ? theme.secondarySurface : Colors.white,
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
enum _IncomeFormMode { standard, fixed, additional }

class _IncomeApiFormDialog extends StatefulWidget {
  final IncomeApiEntry? initialEntry;
  final List<IncomeAccountOption> accounts;
  final String? initialAccountId;
  final _IncomeFormMode formMode;
  final Future<void> Function(IncomeMutationPayload payload) onSubmit;

  const _IncomeApiFormDialog({
    this.initialEntry,
    required this.accounts,
    this.initialAccountId,
    this.formMode = _IncomeFormMode.standard,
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

  static const List<String> _categoryOptions = [
    'Sales & Revenue',
    'Client Retainer',
    'Freelance',
    'Investment Return',
    'Consulting',
    'Salary',
    'Other Income',
  ];

  static const List<String> _paymentModeOptions = [
    'UPI',
    'Bank Transfer',
    'Cash',
    'Card',
    'Cheque',
    'Net Banking',
    'Other',
  ];

  static const List<String> _fixedCategoryOptions = [
    'Salary',
    'Business',
    'Freelance',
    'Rent Income',
    'Investment',
    'Dividends',
    'Gift',
    'Bonus',
    'Other',
  ];

  static const List<String> _scheduleOptions = [
    'Monthly',
    'Weekly',
    'Quarterly',
    'Yearly',
    'Daily',
    'One-time',
  ];

  String _localizedScheduleOption(AppLocalizations? l10n, String raw) {
    switch (raw.toLowerCase()) {
      case 'monthly':
        return l10n?.incomeScheduleMonthly ?? raw;
      case 'weekly':
        return l10n?.incomeScheduleWeekly ?? raw;
      case 'quarterly':
        return l10n?.incomeScheduleQuarterly ?? raw;
      case 'yearly':
        return l10n?.incomeScheduleYearly ?? raw;
      case 'daily':
        return l10n?.incomeScheduleDaily ?? raw;
      case 'one-time':
        return l10n?.incomeScheduleOneTime ?? raw;
      default:
        return raw;
    }
  }

  String _localizedCategoryOption(AppLocalizations? l10n, String raw) {
    switch (raw) {
      case 'Sales & Revenue':
        return l10n?.incomeCatSalesRevenue ?? raw;
      case 'Client Retainer':
        return l10n?.incomeCatClientRetainer ?? raw;
      case 'Business':
        return l10n?.incomeCatBusiness ?? raw;
      case 'Freelance':
        return l10n?.incomeCatFreelance ?? raw;
      case 'Investment Return':
        return l10n?.incomeCatInvestmentReturn ?? raw;
      case 'Investment':
        return l10n?.incomeCatInvestment ?? raw;
      case 'Consulting':
        return l10n?.incomeCatConsulting ?? raw;
      case 'Salary':
        return l10n?.incomeCatSalary ?? raw;
      case 'Rent Income':
        return l10n?.incomeCatRentIncome ?? raw;
      case 'Dividends':
        return l10n?.incomeCatDividends ?? raw;
      case 'Gift':
        return l10n?.incomeCatGift ?? raw;
      case 'Bonus':
        return l10n?.incomeCatBonus ?? raw;
      case 'Other Income':
        return l10n?.incomeCatOtherIncome ?? raw;
      case 'Other':
        return l10n?.incomeCatOther ?? raw;
      default:
        return raw;
    }
  }

  String _localizedPaymentOption(AppLocalizations? l10n, String raw) {
    switch (raw) {
      case 'UPI':
        return l10n?.incomePayUpi ?? raw;
      case 'Bank Transfer':
        return l10n?.incomePayBankTransfer ?? raw;
      case 'Cash':
        return l10n?.incomePayCash ?? raw;
      case 'Card':
        return l10n?.incomePayCard ?? raw;
      case 'Cheque':
        return l10n?.incomePayCheque ?? raw;
      case 'Net Banking':
        return l10n?.incomePayNetBanking ?? raw;
      case 'Other':
        return l10n?.incomeCatOther ?? raw;
      default:
        return raw;
    }
  }

  static const String _noWalletValue = '__no_wallet__';

  late DateTime _selectedDate;
  TimeOfDay? _selectedTime;
  String? _selectedAccountId;
  late String _selectedCategory;
  late String _selectedPaymentMode;
  late String _selectedSchedule;
  bool _isSaving = false;
  String? _errorMessage;

  bool get _isSpecialMode => widget.formMode != _IncomeFormMode.standard;
  bool get _isFixedMode => widget.formMode == _IncomeFormMode.fixed;
  bool get _isAdditionalMode => widget.formMode == _IncomeFormMode.additional;

  List<String> get _activeCategoryOptions =>
      _isSpecialMode ? _fixedCategoryOptions : _categoryOptions;

  @override
  void initState() {
    super.initState();
    final e = widget.initialEntry;
    _sourceController = TextEditingController(text: e?.displaySource ?? '');
    _amountController = TextEditingController(
      text: e != null
          ? (e.amount == e.amount.roundToDouble()
              ? e.amount.toInt().toString()
              : e.amount.toStringAsFixed(2))
          : '',
    );
    _notesController = TextEditingController(text: e?.notes ?? '');
    _selectedDate = e?.date ?? DateTime.now();
    _selectedTime = _parseInitialTime(e?.time);
    _selectedAccountId = _isSpecialMode
        ? (e?.accountId ?? _noWalletValue)
        : (e?.accountId ?? widget.initialAccountId);
    _selectedCategory = (e != null && e.category.trim().isNotEmpty)
        ? e.category.trim()
        : _activeCategoryOptions.first;
    _selectedPaymentMode = (e != null && e.paymentMode.trim().isNotEmpty)
        ? e.paymentMode.trim()
        : (_isSpecialMode ? 'Bank Transfer' : _paymentModeOptions.first);
    final rawSched = e?.displaySchedule?.trim().toLowerCase() ?? '';
    _selectedSchedule = _scheduleOptions.firstWhere(
      (opt) => opt.toLowerCase() == rawSched,
      orElse: () => _scheduleOptions.first,
    );
  }

  @override
  void dispose() {
    _sourceController.dispose();
    _amountController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  static TimeOfDay? _parseInitialTime(String? rawTime) {
    if (rawTime == null) return null;
    final parts = rawTime.trim().split(':');
    if (parts.length < 2) return null;
    final h = int.tryParse(parts[0]);
    final m = int.tryParse(parts[1]);
    if (h == null || m == null || h < 0 || h > 23 || m < 0 || m > 59) {
      return null;
    }
    return TimeOfDay(hour: h, minute: m);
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

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime ?? TimeOfDay.now(),
    );
    if (picked == null) return;
    setState(() => _selectedTime = picked);
  }

  String _formatTime(TimeOfDay? t) {
    if (t == null) return '--:--';
    final h = t.hour.toString().padLeft(2, '0');
    final m = t.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }

  Future<void> _handleSave() async {
    if (_isSaving) return;
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final parsedAmount = double.parse(_amountController.text.trim());
    final effectiveAccountId =
        _selectedAccountId == _noWalletValue ? null : _selectedAccountId;
    final payload = IncomeMutationPayload(
      source: _sourceController.text.trim(),
      amount: parsedAmount,
      date: _selectedDate,
      accountId: effectiveAccountId,
      notes: _notesController.text.trim(),
      category: _selectedCategory,
      paymentMode: _selectedPaymentMode,
      incomeType: _isFixedMode
          ? 'fixed'
          : (_isAdditionalMode ? 'additional' : null),
      isRecurring: _isFixedMode ? true : (_isAdditionalMode ? false : null),
      schedule: _isFixedMode ? _selectedSchedule : null,
      time: (_isSpecialMode && _selectedTime != null)
          ? _formatTime(_selectedTime)
          : null,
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
        final l10n = Localizations.of<AppLocalizations>(
          context,
          AppLocalizations,
        );
        setState(() {
          _isSaving = false;
          _errorMessage = e is ApiException
              ? e.message
              : (l10n?.incomeSaveError ??
                  'Failed to save income entry. Please try again.');
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = Localizations.of<AppLocalizations>(context, AppLocalizations);
    final isEditing = widget.initialEntry != null;
    final dateStr =
        '${_selectedDate.year}-${_selectedDate.month.toString().padLeft(2, '0')}-${_selectedDate.day.toString().padLeft(2, '0')}';
    final keyboardInset = MediaQuery.viewInsetsOf(context).bottom;
    final maxHeight = (MediaQuery.sizeOf(context).height - keyboardInset - 32)
        .clamp(260.0, 760.0);

    final theme = AppColors.of(context);
    return Dialog(
      backgroundColor: theme.isDark ? theme.cardSurface : Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 460, maxHeight: maxHeight),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    if (!_isSpecialMode) ...[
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
                    ],
                    Expanded(
                      child: Text(
                        _isFixedMode
                            ? (isEditing
                                ? (l10n?.incomeEditFixed ?? 'Edit Fixed Income')
                                : (l10n?.incomeAddFixed ?? 'Add Fixed Income'))
                            : _isAdditionalMode
                                ? (isEditing
                                    ? (l10n?.incomeEditAdditional ??
                                        'Edit Additional Income')
                                    : (l10n?.incomeAddAdditional ??
                                        'Add Additional Income'))
                                : (isEditing
                                    ? (l10n?.incomeEdit ?? 'Edit Income')
                                    : (l10n?.incomeAdd ?? 'Add Income')),
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: _isSpecialMode
                              ? (theme.isDark
                                    ? theme.primaryGreen
                                    : const Color(0xFF14532D))
                              : theme.primaryText,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed:
                          _isSaving ? null : () => Navigator.of(context).pop(),
                      icon: const Icon(LucideIcons.x, size: 18),
                      color: theme.secondaryText,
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
                if (_isSpecialMode) ...[
                  TextFormField(
                    controller: _sourceController,
                    enabled: !_isSaving,
                    decoration: _inputDecoration(
                      l10n?.incomeFieldSourceRequired ?? 'Source Name *',
                      hint: l10n?.incomeHintFixedSource ??
                          'e.g. Monthly Salary, Bonus',
                    ),
                    validator: (v) => (v == null || v.trim().isEmpty)
                        ? (l10n?.incomeValidationSourceRequired ??
                            'Source name is required')
                        : null,
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _notesController,
                    enabled: !_isSaving,
                    decoration: _inputDecoration(
                      l10n?.incomeFieldDescription ?? 'Description',
                      hint: l10n?.incomeHintDescription ?? 'Optional details...',
                    ),
                  ),
                  const SizedBox(height: 14),
                  if (_isFixedMode)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: _amountController,
                            enabled: !_isSaving,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            decoration: _inputDecoration(
                              l10n?.incomeFieldAmountRequired ?? 'Amount (₹) *',
                              hint: '0.00',
                            ),
                            validator: (v) {
                              final parsed = double.tryParse((v ?? '').trim());
                              if (parsed == null || parsed <= 0) {
                                return l10n?.incomeValidationAmountInvalid ??
                                    'Enter valid amount';
                              }
                              return null;
                            },
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n?.incomeFieldSchedule ?? 'Schedule',
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF475569),
                                ),
                              ),
                              const SizedBox(height: 6),
                              AppInlineDropdown<String>(
                                value: _selectedSchedule,
                                hint: l10n?.incomeFieldSchedule ?? 'Schedule',
                                items: _scheduleOptions
                                    .map(
                                      (s) => DropdownMenuItem<String>(
                                        value: s,
                                        child: Text(
                                          _localizedScheduleOption(l10n, s),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    )
                                    .toList(),
                                onChanged: _isSaving
                                    ? null
                                    : (val) {
                                        if (val != null) {
                                          setState(
                                            () => _selectedSchedule = val,
                                          );
                                        }
                                      },
                              ),
                            ],
                          ),
                        ),
                      ],
                    )
                  else
                    TextFormField(
                      controller: _amountController,
                      enabled: !_isSaving,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: _inputDecoration(
                        l10n?.incomeFieldAmountRequired ?? 'Amount (₹) *',
                        hint: '0.00',
                      ),
                      validator: (v) {
                        final parsed = double.tryParse((v ?? '').trim());
                        if (parsed == null || parsed <= 0) {
                          return l10n?.incomeValidationAmountInvalid ??
                              'Enter valid amount';
                        }
                        return null;
                      },
                    ),
                  const SizedBox(height: 14),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n?.incomeCategoryLabel ?? 'Category',
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF475569),
                              ),
                            ),
                            const SizedBox(height: 6),
                            AppInlineDropdown<String>(
                              value: _selectedCategory,
                              hint: l10n?.incomeCategoryLabel ?? 'Category',
                              items: {
                                ..._fixedCategoryOptions,
                                _selectedCategory,
                              }
                                  .map(
                                    (cat) => DropdownMenuItem<String>(
                                      value: cat,
                                      child: Text(
                                        _localizedCategoryOption(l10n, cat),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  )
                                  .toList(),
                              onChanged: _isSaving
                                  ? null
                                  : (val) {
                                      if (val != null) {
                                        setState(() => _selectedCategory = val);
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
                            Text(
                              l10n?.incomeAssociatedWallet ??
                                  'Associated Wallet',
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF475569),
                              ),
                            ),
                            const SizedBox(height: 6),
                            AppInlineDropdown<String>(
                              value: (_selectedAccountId == _noWalletValue ||
                                      widget.accounts.any(
                                        (a) => a.id == _selectedAccountId,
                                      ))
                                  ? _selectedAccountId
                                  : _noWalletValue,
                              hint: l10n?.incomeNoWallet ?? 'No Wallet',
                              items: [
                                DropdownMenuItem<String>(
                                  value: _noWalletValue,
                                  child: Text(
                                    l10n?.incomeNoWallet ?? 'No Wallet',
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                ...widget.accounts.map(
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
                              onChanged: _isSaving
                                  ? null
                                  : (val) => setState(
                                        () => _selectedAccountId = val,
                                      ),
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
                        child: InkWell(
                          onTap: _isSaving ? null : _pickDate,
                          borderRadius: BorderRadius.circular(10),
                          child: InputDecorator(
                            decoration: _inputDecoration(
                              l10n?.incomeFieldDate ?? 'Date',
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Flexible(
                                  child: Text(
                                    '${_selectedDate.day.toString().padLeft(2, '0')}-${_selectedDate.month.toString().padLeft(2, '0')}-${_selectedDate.year}',
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(fontSize: 13.5),
                                  ),
                                ),
                                const Icon(
                                  LucideIcons.calendar,
                                  size: 16,
                                  color: Color(0xFF64748B),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: InkWell(
                          onTap: _isSaving ? null : _pickTime,
                          borderRadius: BorderRadius.circular(10),
                          child: InputDecorator(
                            decoration: _inputDecoration(
                              l10n?.incomeFieldTime ?? 'Time',
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Flexible(
                                  child: Text(
                                    _formatTime(_selectedTime),
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(fontSize: 13.5),
                                  ),
                                ),
                                const Icon(
                                  LucideIcons.clock,
                                  size: 16,
                                  color: Color(0xFF64748B),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ] else ...[
                TextFormField(
                  controller: _sourceController,
                  enabled: !_isSaving,
                  decoration: _inputDecoration(
                    l10n?.incomeFieldSourceRequired ?? 'Source Name *',
                    hint: l10n?.incomeHintSource ??
                        'e.g. Client Payment, Product Sales, Salary',
                  ),
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? (l10n?.incomeValidationIncomeSourceRequired ??
                          'Income source is required')
                      : null,
                ),
                const SizedBox(height: 14),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _amountController,
                        enabled: !_isSaving,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: _inputDecoration(
                          l10n?.incomeFieldAmountRequired ?? 'Amount (₹) *',
                          hint: '0.00',
                        ),
                        validator: (v) {
                          final parsed = double.tryParse((v ?? '').trim());
                          if (parsed == null || parsed <= 0) {
                            return l10n?.incomeValidationAmountInvalid ??
                                'Enter valid amount';
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: InkWell(
                        onTap: _isSaving ? null : _pickDate,
                        borderRadius: BorderRadius.circular(10),
                        child: InputDecorator(
                          decoration: _inputDecoration(
                            l10n?.incomeFieldDateRequired ?? 'Date *',
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Flexible(
                                child: Text(
                                  dateStr,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(fontSize: 13.5),
                                ),
                              ),
                              const Icon(
                                LucideIcons.calendar,
                                size: 16,
                                color: Color(0xFF64748B),
                              ),
                            ],
                          ),
                        ),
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
                          Text(
                            l10n?.incomeCategoryLabel ?? 'Category',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF475569),
                            ),
                          ),
                          const SizedBox(height: 6),
                          AppInlineDropdown<String>(
                            value: _selectedCategory,
                            hint: l10n?.incomeCategoryLabel ?? 'Category',
                            items: {
                              ..._categoryOptions,
                              _selectedCategory,
                            }
                                .map(
                                  (cat) => DropdownMenuItem<String>(
                                    value: cat,
                                    child: Text(
                                      _localizedCategoryOption(l10n, cat),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                )
                                .toList(),
                            onChanged: _isSaving
                                ? null
                                : (val) {
                                    if (val != null) {
                                      setState(() => _selectedCategory = val);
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
                          Text(
                            l10n?.incomeFieldPaymentMode ?? 'Payment Mode',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF475569),
                            ),
                          ),
                          const SizedBox(height: 6),
                          AppInlineDropdown<String>(
                            value: _selectedPaymentMode,
                            hint:
                                l10n?.incomeFieldPaymentMode ?? 'Payment Mode',
                            items: {
                              ..._paymentModeOptions,
                              _selectedPaymentMode,
                            }
                                .map(
                                  (mode) => DropdownMenuItem<String>(
                                    value: mode,
                                    child: Text(
                                      _localizedPaymentOption(l10n, mode),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                )
                                .toList(),
                            onChanged: _isSaving
                                ? null
                                : (val) {
                                    if (val != null) {
                                      setState(
                                        () => _selectedPaymentMode = val,
                                      );
                                    }
                                  },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                if (widget.accounts.isNotEmpty) ...[
                  const SizedBox(height: 14),
                  Text(
                    l10n?.incomeFieldAccountRequired ?? 'Account *',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF475569),
                    ),
                  ),
                  const SizedBox(height: 6),
                  AppInlineDropdown<String>(
                    value: widget.accounts.any(
                      (a) => a.id == _selectedAccountId,
                    )
                        ? _selectedAccountId
                        : null,
                    hint: l10n?.incomeSelectAccountHint ?? 'Select an account',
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
                  ),
                ],
                const SizedBox(height: 14),
                TextFormField(
                  controller: _notesController,
                  enabled: !_isSaving,
                  maxLines: 2,
                  decoration: _inputDecoration(
                    l10n?.incomeFieldNotesOptional ??
                        'Notes / Reference (Optional)',
                    hint: l10n?.incomeHintNotes ??
                        'e.g. Transaction ID, receipt #, or remark',
                  ),
                ),
                ],
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed:
                          _isSaving ? null : () => Navigator.of(context).pop(),
                      child: Text(l10n?.actionCancel ?? 'Cancel'),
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
                          : Text(
                              _isSpecialMode
                                  ? (l10n?.incomeActionSave ?? 'Save')
                                  : (isEditing
                                      ? (l10n?.actionSaveChanges ??
                                          'Save Changes')
                                      : (l10n?.incomeActionSaveIncome ??
                                          'Save Income')),
                            ),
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
    final theme = AppColors.of(context);
    return InputDecoration(
      labelText: label,
      hintText: hint,
      labelStyle: TextStyle(fontSize: 13, color: theme.secondaryText),
      hintStyle: TextStyle(color: theme.secondaryText),
      filled: theme.isDark,
      fillColor: theme.isDark ? theme.secondarySurface : null,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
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
    final isCompact = MediaQuery.sizeOf(context).width < 850;
    final theme = AppColors.of(context);
    return Container(
      padding: EdgeInsets.all(isCompact ? 12 : 20),
      decoration: BoxDecoration(
        color: theme.isDark ? theme.cardSurface : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: theme.isDark
              ? theme.border
              : const Color(0xFFE5E7EB).withValues(alpha: 0.7),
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
                  style: TextStyle(
                    fontSize: isCompact ? 11.5 : 13.5,
                    fontWeight: FontWeight.w500,
                    color: theme.secondaryText,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 6),
              iconWidget,
            ],
          ),
          SizedBox(height: isCompact ? 4 : 12),
          FittedBox(
            alignment: Alignment.centerLeft,
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              style: TextStyle(
                fontSize: isCompact ? 20 : 28,
                fontWeight: FontWeight.bold,
                color: theme.primaryText,
                letterSpacing: -0.5,
              ),
            ),
          ),
          SizedBox(height: isCompact ? 3 : 8),
          Text(
            subtext,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: isCompact ? 10.5 : 12,
              fontWeight: FontWeight.w600,
              color: subtextColor,
            ),
          ),
        ],
      ),
    );
  }
}
