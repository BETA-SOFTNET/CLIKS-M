import 'dart:math' as math;
import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/theme/app_colors.dart';
import '../../../widgets/modals/add_transaction_modal.dart';
import '../models/transaction_models.dart';
import '../providers/transaction_providers.dart';
import '../widgets/customer_payment_dialog.dart';
import '../widgets/supplier_disbursement_dialog.dart';

class TransactionPage extends ConsumerStatefulWidget {
  const TransactionPage({super.key});

  @override
  ConsumerState<TransactionPage> createState() => _TransactionPageState();
}

class _TransactionPageState extends ConsumerState<TransactionPage> {
  int _activeTab = 0; // 0: Receivables, 1: Payables, 2: Registers, 3: Overdue
  final TextEditingController _searchController = TextEditingController();
  bool _isSearchOpen = false;
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openTransactionSheet({required bool isSupplier}) {
    final ctx = ref.read(transactionAccountContextProvider);
    if (!ctx.isAccountSelected) return;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => isSupplier
          ? const RecordSupplierDisbursementDialog()
          : const RecordCustomerPaymentDialog(),
    );
  }

  void _showAddTransaction() {
    showDialog<void>(
      context: context,
      barrierColor: const Color(0x6007543D),
      builder: (_) => BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
        child: const AddTransactionModal.forTransactions(),
      ),
    );
  }

  void _refreshTransactions() {
    ref.invalidate(recordedPaymentsProvider);
    ref.read(paymentReportProvider.notifier).refresh();
  }

  Future<void> _showTransactionTypePicker() async {
    final isSupplier = await showModalBottomSheet<bool>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 20, 20, 8),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Add transaction',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(
                LucideIcons.arrowDownLeft,
                color: Color(0xFF17633D),
              ),
              title: const Text('Receive payment'),
              subtitle: const Text('Record money received from a customer'),
              onTap: () => Navigator.of(sheetContext).pop(false),
            ),
            ListTile(
              leading: const Icon(
                LucideIcons.arrowUpRight,
                color: Color(0xFF17633D),
              ),
              title: const Text('Pay supplier'),
              subtitle: const Text('Record a payment made to a supplier'),
              onTap: () => Navigator.of(sheetContext).pop(true),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
    if (!mounted || isSupplier == null) return;
    _openTransactionSheet(isSupplier: isSupplier);
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(recordedPaymentCreatedProvider, (_, created) {
      if (created == null) return;
      _searchController.clear();
      setState(() {
        _activeTab = created.isIncome ? 0 : 1;
        _searchQuery = '';
      });
    });
    final accountContext = ref.watch(transactionAccountContextProvider);
    final reportState = ref.watch(paymentReportProvider);
    final recordedEntries = _buildRecordedEntries(accountContext);

    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 950;
    final isMacOS = Theme.of(context).platform == TargetPlatform.macOS;
    final paddingVal = isMobile ? 16.0 : 32.0;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          paddingVal,
          isMobile ? 12 : 20,
          paddingVal,
          isMobile ? 80 : 32,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            isMacOS
                ? _buildMacOsBentoHero(
                    context,
                    isMobile,
                    accountContext,
                    reportState,
                  )
                : _buildHeroSummary(
                        context,
                        isMobile,
                        accountContext,
                        reportState,
                      )
                      .animate()
                      .fadeIn(duration: 400.ms)
                      .slideY(begin: -0.05, end: 0),
            SizedBox(height: isMobile ? 14 : 28),
            _buildTabsRow(
              isMobile,
            ).animate().fadeIn(duration: 400.ms, delay: 100.ms),
            SizedBox(height: isMobile ? 14 : 20),
            if (recordedEntries != null) ...[
              recordedEntries,
              const SizedBox(height: 16),
            ],
            _buildRecordsCard(
              isMobile,
              accountContext,
            ).animate().fadeIn(duration: 500.ms, delay: 150.ms),
          ],
        ),
      ),
    );
  }

  Widget? _buildRecordedEntries(TransactionAccountContext account) {
    if (!account.isAccountSelected || _activeTab > 1) return null;

    final payments = ref.watch(recordedPaymentsProvider);
    if (payments.isLoading) {
      return const LinearProgressIndicator(
        semanticsLabel: 'Loading transactions',
      );
    }
    if (payments.hasError) {
      final error = payments.error;
      return Row(
        children: [
          Expanded(
            child: Text(
              error is PaymentSubmissionException
                  ? error.message
                  : 'Could not load recorded transactions.',
            ),
          ),
          TextButton(
            onPressed: () => ref.invalidate(recordedPaymentsProvider),
            child: const Text('Retry transactions'),
          ),
        ],
      );
    }

    final isIncome = _activeTab == 0;
    final entries = (payments.valueOrNull ?? const <RecordedPayment>[])
        .where((entry) => entry.isIncome == isIncome)
        .toList();
    if (entries.isEmpty) return null;

    // Entries are rendered directly inside the main table when ledger items
    // from /payments/reports are empty, avoiding a duplicate card above it.
    final ledgerState = isIncome
        ? ref.watch(customerReceivablesProvider)
        : ref.watch(supplierPayablesProvider);
    if (ledgerState.items.isEmpty) return null;
    final indexed = entries.indexed.toList();
    final undated = DateTime.fromMillisecondsSinceEpoch(0);
    indexed.sort((a, b) {
      final order = (b.$2.date ?? undated).compareTo(a.$2.date ?? undated);
      return order == 0 ? a.$1.compareTo(b.$1) : order;
    });

    final formatter = MaterialLocalizations.of(context);
    final query = _searchQuery.trim().toLowerCase();
    final rows = <Widget>[];
    for (final (_, entry) in indexed) {
      final date = entry.date;
      final details = [
        if (entry.category?.isNotEmpty == true) entry.category!,
        if (entry.paymentMode?.isNotEmpty == true) entry.paymentMode!,
        if (date != null) formatter.formatCompactDate(date),
        if (entry.status?.isNotEmpty == true) entry.status!,
      ].join(' · ');
      if (query.isNotEmpty &&
          ![
            entry.id,
            entry.description,
            details,
            entry.notes ?? '',
            if (date != null) date.toIso8601String(),
          ].any((value) => value.toLowerCase().contains(query))) {
        continue;
      }
      final amount = entry.amountPaise;
      rows.add(
        ListTile(
          key: ValueKey(entry.id),
          title: Text(entry.description.isEmpty ? entry.id : entry.description),
          subtitle: details.isEmpty ? null : Text(details),
          trailing: Text(
            amount == null
                ? '—'
                : MoneyAmount.formatRupees(amount, withSpace: false),
          ),
        ),
      );
    }
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ListTile(
            title: Text(
              isIncome ? 'Recorded income' : 'Recorded expenses',
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
          const Divider(height: 1),
          if (rows.isEmpty)
            const ListTile(title: Text('No matching recorded transactions'))
          else
            ...rows,
        ],
      ),
    );
  }

  String _formatMetricValue({
    required PaymentReportState reportState,
    required int? Function(PaymentReportSummary summary) selector,
  }) {
    switch (reportState.status) {
      case PaymentsCapabilityStatus.noAccountSelected:
        return 'Select account';
      case PaymentsCapabilityStatus.loading:
        return 'Loading...';
      case PaymentsCapabilityStatus.error:
        return 'Failed';
      case PaymentsCapabilityStatus.unavailable:
        return 'Unavailable';
      case PaymentsCapabilityStatus.loaded:
        final summary = reportState.summary;
        if (summary == null) return 'Unavailable';
        final paise = selector(summary);
        if (paise == null) return 'Unavailable';
        return MoneyAmount.formatRupees(paise);
    }
  }

  // ═══════════════════════════════════════════════════════════════
  // MACOS SOFT UI BENTO HERO
  // ═══════════════════════════════════════════════════════════════
  Widget _buildMacOsBentoHero(
    BuildContext context,
    bool isMobile,
    TransactionAccountContext accountContext,
    PaymentReportState reportState,
  ) {
    return _buildHeroSummary(context, isMobile, accountContext, reportState);
  }

  Widget _buildHeroSummary(
    BuildContext context,
    bool isMobile,
    TransactionAccountContext accountContext,
    PaymentReportState reportState,
  ) {
    final recorded =
        ref.watch(recordedPaymentsProvider).valueOrNull ??
        const <RecordedPayment>[];
    final recordedInflowPaise = recorded
        .where((e) => e.isIncome)
        .fold<int>(0, (sum, e) => sum + (e.amountPaise ?? 0));
    final recordedOutflowPaise = recorded
        .where((e) => !e.isIncome)
        .fold<int>(0, (sum, e) => sum + (e.amountPaise ?? 0));

    final inflowStr = _formatMetricValue(
      reportState: reportState,
      selector: (s) =>
          (s.totalInflowPaise ?? 0) > 0
              ? s.totalInflowPaise
              : recordedInflowPaise,
    );
    final outflowStr = _formatMetricValue(
      reportState: reportState,
      selector: (s) =>
          (s.totalOutflowPaise ?? 0) > 0
              ? s.totalOutflowPaise
              : recordedOutflowPaise,
    );
    final accounts = reportState.summary?.accounts;
    final registersBalancePaise = (accounts != null && accounts.isNotEmpty)
        ? accounts.fold<int>(
            0,
            (sum, r) => sum + (r.currentBalancePaise ?? 0),
          )
        : null;
    final availableBalanceStr = _formatMetricValue(
      reportState: reportState,
      selector: (s) {
        if (s.availableBalancePaise != null) return s.availableBalancePaise;
        if (registersBalancePaise != null) return registersBalancePaise;
        final inflow =
            (s.totalInflowPaise ?? 0) > 0
                ? s.totalInflowPaise!
                : recordedInflowPaise;
        final outflow =
            (s.totalOutflowPaise ?? 0) > 0
                ? s.totalOutflowPaise!
                : recordedOutflowPaise;
        return inflow - outflow;
      },
    );
    final netCashBalanceStr = _formatMetricValue(
      reportState: reportState,
      selector: (s) {
        if (s.netCashBalancePaise != null) return s.netCashBalancePaise;
        final inflow =
            (s.totalInflowPaise ?? 0) > 0
                ? s.totalInflowPaise!
                : recordedInflowPaise;
        final outflow =
            (s.totalOutflowPaise ?? 0) > 0
                ? s.totalOutflowPaise!
                : recordedOutflowPaise;
        return inflow - outflow;
      },
    );
    final addButton = ElevatedButton.icon(
      onPressed: accountContext.isAccountSelected ? _showAddTransaction : null,
      icon: const Icon(LucideIcons.plus, size: 18),
      label: const Text('Add Transaction'),
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF17633D),
        foregroundColor: Colors.white,
        disabledBackgroundColor: const Color(0xFF17633D).withValues(alpha: 0.4),
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
    final paymentActionsButton = IconButton(
      tooltip: 'Customer and supplier payments',
      onPressed: _showTransactionTypePicker,
      style: IconButton.styleFrom(
        foregroundColor: const Color(0xFF17633D),
        backgroundColor: const Color(0xFFF1F7F4),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(11)),
      ),
      icon: const Icon(LucideIcons.receipt, size: 17),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: const Color(0xFF17633D),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(
                LucideIcons.receipt,
                color: Colors.white,
                size: 22,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Transactions',
                    style: TextStyle(
                      color: const Color(0xFF07543D),
                      fontSize: isMobile ? 23 : 30,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.7,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    'Record and track all your money entries, income, expenses, and accounts.',
                    style: TextStyle(
                      color: const Color(0xFF475569),
                      fontSize: isMobile ? 12 : 14,
                    ),
                  ),
                ],
              ),
            ),
            if (!isMobile) ...[
              const SizedBox(width: 12),
              if (accountContext.isAccountSelected)
                IconButton(
                  tooltip: 'Refresh payment reports',
                  onPressed:
                      reportState.status == PaymentsCapabilityStatus.loading
                      ? null
                      : _refreshTransactions,
                  style: IconButton.styleFrom(
                    foregroundColor: const Color(0xFF17633D),
                    backgroundColor: const Color(0xFFF1F7F4),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(11),
                    ),
                  ),
                  icon: const Icon(LucideIcons.refreshCw, size: 17),
                ),
              const SizedBox(width: 8),
              if (accountContext.isAccountSelected) ...[
                paymentActionsButton,
                const SizedBox(width: 8),
              ],
              addButton,
            ],
          ],
        ),
        if (isMobile) ...[
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              addButton,
              if (accountContext.isAccountSelected) paymentActionsButton,
              if (accountContext.isAccountSelected)
                IconButton(
                  tooltip: 'Refresh payment reports',
                  onPressed:
                      reportState.status == PaymentsCapabilityStatus.loading
                      ? null
                      : _refreshTransactions,
                  style: IconButton.styleFrom(
                    foregroundColor: const Color(0xFF17633D),
                    backgroundColor: const Color(0xFFF1F7F4),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(11),
                    ),
                  ),
                  icon: const Icon(LucideIcons.refreshCw, size: 17),
                ),
            ],
          ),
        ],
        if (!accountContext.isAccountSelected) ...[
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: const Color(0xFFFFFBEB),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFFCD34D)),
            ),
            child: const Row(
              children: [
                Icon(LucideIcons.userX, size: 16, color: Color(0xFF92400E)),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Select an account to load payment reports and record transactions.',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF92400E),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 22),
        LayoutBuilder(
          builder: (context, constraints) {
            const spacing = 16.0;
            final columns = !isMobile
                ? 4
                : (constraints.maxWidth >= 290 ? 2 : 1);
            final width =
                (constraints.maxWidth - spacing * (columns - 1)) / columns;
            return Wrap(
              spacing: spacing,
              runSpacing: 12,
              children: [
                SizedBox(
                  width: width,
                  child: _buildHeroChip(
                    'TOTAL INFLOW (INCOME)',
                    inflowStr,
                    LucideIcons.arrowDownLeft,
                    const Color(0xFFDCF3E6),
                    const Color(0xFF17633D),
                  ),
                ),
                SizedBox(
                  width: width,
                  child: _buildHeroChip(
                    'TOTAL OUTFLOW (EXPENSE)',
                    outflowStr,
                    LucideIcons.arrowUpRight,
                    const Color(0xFFFFE1E3),
                    const Color(0xFFEF4444),
                  ),
                ),
                SizedBox(
                  width: width,
                  child: _buildHeroChip(
                    'AVAILABLE BALANCES',
                    availableBalanceStr,
                    LucideIcons.wallet,
                    const Color(0xFFDFEAFF),
                    const Color(0xFF3B82F6),
                  ),
                ),
                SizedBox(
                  width: width,
                  child: _buildHeroChip(
                    'NET CASH BALANCE',
                    netCashBalanceStr,
                    LucideIcons.circleCheck,
                    const Color(0xFFD8F7F1),
                    const Color(0xFF0F9F93),
                  ),
                ),
              ],
            );
          },
        ),
        if (reportState.status == PaymentsCapabilityStatus.error) ...[
          const SizedBox(height: 12),
          _buildReportErrorBanner(reportState.errorMessage),
        ],
      ],
    );
  }

  Widget _buildReportErrorBanner(String? message) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF1F2),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFFCA5A5)),
      ),
      child: Row(
        children: [
          const Icon(
            LucideIcons.alertCircle,
            size: 16,
            color: Color(0xFF9B1C1C),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              message ?? 'Failed to load payment reports.',
              style: const TextStyle(
                color: Color(0xFF9B1C1C),
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          TextButton(
            onPressed: () => ref.read(paymentReportProvider.notifier).refresh(),
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroChip(
    String label,
    String value,
    IconData icon,
    Color iconBackground,
    Color iconColor,
  ) {
    return Container(
      constraints: const BoxConstraints(minHeight: 80),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x060F172A),
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF64748B),
                  ),
                ),
                const SizedBox(height: 6),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    value,
                    style: const TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: iconBackground,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 21, color: iconColor),
          ),
        ],
      ),
    );
  }

  Widget _buildTabsRow(bool isMobile) {
    final tabs = [
      {'title': 'Income (Inflow)', 'icon': LucideIcons.arrowDownLeft},
      {'title': 'Expenses (Outflow)', 'icon': LucideIcons.arrowUpRight},
      {'title': 'Bank & Cash Registers', 'icon': LucideIcons.landmark},
      {'title': 'Overdue Reminders', 'icon': LucideIcons.clock},
    ];

    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: const Color(0xFFF1F7F4),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE2EEE7)),
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              child: Row(
                children: List.generate(tabs.length, (index) {
                  final isSelected = _activeTab == index;
                  final tabItem = tabs[index];
                  final icon = tabItem['icon'] as IconData;
                  final title = tabItem['title'] as String;

                  return Padding(
                    padding: const EdgeInsets.only(right: 4),
                    child: GestureDetector(
                      onTap: () => setState(() => _activeTab = index),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        padding: EdgeInsets.symmetric(
                          horizontal: isMobile ? 10 : 14,
                          vertical: 9,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color(0xFF17633D)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(9),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              icon,
                              size: 14,
                              color: isSelected
                                  ? Colors.white
                                  : AppColors.secondaryText,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              title,
                              style: TextStyle(
                                color: isSelected
                                    ? Colors.white
                                    : const Color(0xFF475569),
                                fontWeight: FontWeight.w700,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
        ),
        if (_activeTab == 0 || _activeTab == 1) ...[
          const SizedBox(width: 10),
          if (_isSearchOpen)
            SizedBox(
              width: isMobile ? 130 : 220,
              height: 44,
              child: TextField(
                controller: _searchController,
                autofocus: true,
                onChanged: (value) => setState(() => _searchQuery = value),
                decoration: InputDecoration(
                  hintText: 'Search records',
                  isDense: true,
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                  suffixIcon: IconButton(
                    tooltip: 'Close search',
                    onPressed: () {
                      setState(() {
                        _searchController.clear();
                        _searchQuery = '';
                        _isSearchOpen = false;
                      });
                    },
                    icon: const Icon(LucideIcons.x, size: 16),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(11),
                    borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(11),
                    borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                ),
              ),
            )
          else
            SizedBox(
              width: 44,
              height: 44,
              child: IconButton(
                tooltip: 'Search transactions',
                onPressed: () => setState(() => _isSearchOpen = true),
                style: IconButton.styleFrom(
                  foregroundColor: const Color(0xFF64748B),
                  backgroundColor: Colors.white,
                  side: const BorderSide(color: Color(0xFFE2E8F0)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(11),
                  ),
                ),
                icon: const Icon(LucideIcons.search, size: 18),
              ),
            ),
        ],
      ],
    );
  }

  Widget _buildRecordsCard(
    bool isMobile,
    TransactionAccountContext accountContext,
  ) {
    if (_activeTab == 2) {
      return _buildBankRegistersView(isMobile);
    }

    if (_activeTab == 3) {
      final overdueState = ref.watch(overdueCollectionsProvider);
      return _buildLedgerSection(
        isMobile: isMobile,
        state: overdueState,
        cardTitle: 'Overdue Customer Accounts Reminders (myBillBook flow)',
        columns: const [
          _LedgerColumn('CUSTOMER NAME', 2.0, showFilter: true),
          _LedgerColumn('INVOICE LINKED ID', 1.7, showFilter: true),
          _LedgerColumn('OVERDUE BALANCE', 1.6, showFilter: true),
          _LedgerColumn('DUE DATE', 1.3, showFilter: true),
          _LedgerColumn('OVERDUE PERIOD', 1.5, showFilter: true),
          _LedgerColumn('REMINDER STATUS', 1.6, showFilter: true),
          _LedgerColumn('ACTIONS', 1.1, showFilter: false),
        ],
        isOverdueLayout: true,
        unavailableTitle: 'Overdue Reminders Unavailable',
        emptyTitle: 'No overdue reminders found.',
        emptySubtitle: 'No overdue receivables were returned for this account.',
        onRetry: () => ref.read(paymentReportProvider.notifier).refresh(),
      );
    }

    final recorded =
        ref.watch(recordedPaymentsProvider).valueOrNull ??
        const <RecordedPayment>[];

    if (_activeTab == 1) {
      final rawPayables = ref.watch(supplierPayablesProvider);
      final payablesState = _mergeRecordedIntoLedger(
        base: rawPayables,
        recorded: recorded,
        isIncome: false,
      );
      return _buildLedgerSection(
        isMobile: isMobile,
        state: payablesState,
        columns: const [
          _LedgerColumn('RECEIPT ID', 1.4, showFilter: true),
          _LedgerColumn('DATE', 1.1, showFilter: true),
          _LedgerColumn('SUPPLIER', 1.7, showFilter: true),
          _LedgerColumn('INVOICE LINKED', 1.5, showFilter: true),
          _LedgerColumn('ORIGINAL AMOUNT', 1.6, showFilter: true),
          _LedgerColumn('PAID AMOUNT', 1.4, showFilter: true),
          _LedgerColumn('MODE', 1.1, showFilter: true),
          _LedgerColumn('REFERENCE', 1.4, showFilter: true),
        ],
        unavailableTitle: 'Supplier Expense Records Unavailable',
        emptyTitle: 'No supplier payments found.',
        emptySubtitle:
            'No supplier payment records were returned for this account.',
        onRetry: () => ref.read(paymentReportProvider.notifier).refresh(),
      );
    }

    final rawReceivables = ref.watch(customerReceivablesProvider);
    final receivablesState = _mergeRecordedIntoLedger(
      base: rawReceivables,
      recorded: recorded,
      isIncome: true,
    );
    return _buildLedgerSection(
      isMobile: isMobile,
      state: receivablesState,
      columns: const [
        _LedgerColumn('RECEIPT ID', 1.4, showFilter: true),
        _LedgerColumn('DATE', 1.1, showFilter: true),
        _LedgerColumn('CUSTOMER', 1.7, showFilter: true),
        _LedgerColumn('INVOICE LINKED', 1.5, showFilter: true),
        _LedgerColumn('ORIGINAL AMOUNT', 1.6, showFilter: true),
        _LedgerColumn('PAID AMOUNT', 1.4, showFilter: true),
        _LedgerColumn('MODE', 1.1, showFilter: true),
        _LedgerColumn('RECONCILIATION', 1.6, showFilter: true),
      ],
      unavailableTitle: 'Customer Income Records Unavailable',
      emptyTitle: 'No customer payment receipts found.',
      emptySubtitle:
          'No customer payment receipts were returned for this account.',
      onRetry: () => ref.read(paymentReportProvider.notifier).refresh(),
    );
  }

  ScopedCapabilityState<PaymentLedgerRecord> _mergeRecordedIntoLedger({
    required ScopedCapabilityState<PaymentLedgerRecord> base,
    required List<RecordedPayment> recorded,
    required bool isIncome,
  }) {
    if (base.items.isNotEmpty) return base;
    final matching = recorded.where((e) => e.isIncome == isIncome).toList();
    if (matching.isEmpty) return base;

    final undated = DateTime.fromMillisecondsSinceEpoch(0);
    matching.sort((a, b) => (b.date ?? undated).compareTo(a.date ?? undated));

    final rows = matching.map((e) {
      final d = e.date;
      final dateStr = d == null
          ? '—'
          : '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';
      return PaymentLedgerRecord(
        id: e.id,
        accountKey: base.accountKey,
        date: dateStr,
        partyName: e.description.isEmpty ? e.id : e.description,
        invoiceLinked: e.category?.isNotEmpty == true ? e.category! : '—',
        totalOriginalPaise: e.amountPaise,
        paidAmountPaise: e.amountPaise,
        mode: e.paymentMode?.isNotEmpty == true ? e.paymentMode! : '—',
        reconciliationStatus: e.status?.isNotEmpty == true
            ? e.status!
            : 'RECORDED',
      );
    }).toList(growable: false);

    return ScopedCapabilityState<PaymentLedgerRecord>.loaded(
      accountKey: base.accountKey,
      items: rows,
    );
  }

  Widget _buildLedgerSection({
    required bool isMobile,
    required ScopedCapabilityState<PaymentLedgerRecord> state,
    required List<_LedgerColumn> columns,
    String? cardTitle,
    bool isOverdueLayout = false,
    required String unavailableTitle,
    required String emptyTitle,
    required String emptySubtitle,
    required VoidCallback onRetry,
  }) {
    final query = _searchQuery.trim().toLowerCase();
    final filteredState =
        query.isNotEmpty && state.status == PaymentsCapabilityStatus.loaded
        ? ScopedCapabilityState<PaymentLedgerRecord>.loaded(
            accountKey: state.accountKey,
            items: state.items.where((record) {
              return <String?>[
                record.id,
                record.date,
                record.partyName,
                record.invoiceLinked,
                record.mode,
                record.reconciliationStatus,
              ].whereType<String>().any(
                (value) => value.toLowerCase().contains(query),
              );
            }).toList(),
          )
        : state;
    final visibleEmptyTitle = query.isEmpty
        ? emptyTitle
        : 'No matching records';
    final visibleEmptySubtitle = query.isEmpty
        ? emptySubtitle
        : 'No transactions match "$_searchQuery".';

    if (isMobile) {
      return _buildMobileLedgerContent(
        state: filteredState,
        cardTitle: cardTitle,
        unavailableTitle: unavailableTitle,
        emptyTitle: visibleEmptyTitle,
        emptySubtitle: visibleEmptySubtitle,
        onRetry: onRetry,
      );
    }

    final columnWidths = <int, TableColumnWidth>{
      for (var i = 0; i < columns.length; i++)
        i: FlexColumnWidth(columns[i].flex),
    };

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x080F172A),
            blurRadius: 12,
            offset: Offset(0, 3),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (cardTitle != null) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 4),
              child: Text(
                cardTitle,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF07543D),
                ),
              ),
            ),
          ],
          LayoutBuilder(
            builder: (context, constraints) {
              final tableWidth = math.max(constraints.maxWidth, 980.0);
              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                child: SizedBox(
                  width: tableWidth,
                  child: Table(
                    defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                    columnWidths: columnWidths,
                    children: [
                      TableRow(
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          border: Border(
                            bottom: BorderSide(color: Color(0xFFF1F5F9)),
                          ),
                        ),
                        children: columns
                            .map(
                              (col) => _tableHeaderCell(
                                col.label,
                                showFilter: col.showFilter,
                              ),
                            )
                            .toList(),
                      ),
                      if (filteredState.status ==
                          PaymentsCapabilityStatus.loaded)
                        ...filteredState.items.map(
                          (tx) => _buildDesktopLedgerRow(
                            tx,
                            isOverdueLayout: isOverdueLayout,
                            columnCount: columns.length,
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
          _buildLedgerStateBody(
            state: filteredState,
            unavailableTitle: unavailableTitle,
            emptyTitle: visibleEmptyTitle,
            emptySubtitle: visibleEmptySubtitle,
            onRetry: onRetry,
          ),
        ],
      ),
    );
  }

  Widget _tableHeaderCell(String label, {bool showFilter = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: Color(0xFF64748B),
                letterSpacing: 0.3,
              ),
            ),
          ),
          if (showFilter) ...[
            const SizedBox(width: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(5),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: const Icon(
                LucideIcons.filter,
                size: 10,
                color: Color(0xFF94A3B8),
              ),
            ),
          ],
        ],
      ),
    );
  }

  TableRow _buildDesktopLedgerRow(
    PaymentLedgerRecord tx, {
    required bool isOverdueLayout,
    required int columnCount,
  }) {
    final totalText = tx.totalOriginalPaise != null
        ? MoneyAmount.formatRupees(tx.totalOriginalPaise!)
        : '—';
    final paidText = tx.paidAmountPaise != null
        ? MoneyAmount.formatRupees(tx.paidAmountPaise!)
        : '—';
    final statusText = tx.reconciliationStatus ?? 'Unavailable';
    final isReconciled = statusText.toLowerCase() == 'reconciled';

    if (isOverdueLayout) {
      return TableRow(
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: Color(0xFFF1F5F9))),
        ),
        children: [
          _tableValueCell(tx.partyName ?? '—', bold: true),
          _tableValueCell(tx.invoiceLinked ?? tx.id, muted: true),
          _tableValueCell(totalText, bold: true, color: AppColors.primaryGreen),
          _tableValueCell(tx.date ?? '—'),
          _tableValueCell('—', muted: true),
          _statusPillCell(statusText, isReconciled),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 14, vertical: 16),
            child: Tooltip(
              message: 'Reminder actions are not available in backend contract',
              child: Text(
                'Read-only',
                style: TextStyle(fontSize: 12, color: AppColors.secondaryText),
              ),
            ),
          ),
        ],
      );
    }

    final cells = <Widget>[
      _tableValueCell(tx.id, bold: true),
      _tableValueCell(tx.date ?? '—'),
      _tableValueCell(tx.partyName ?? '—'),
      _tableValueCell(tx.invoiceLinked ?? '—', muted: true),
      _tableValueCell(totalText),
      _tableValueCell(paidText, bold: true, color: AppColors.primaryGreen),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
        child: Align(
          alignment: Alignment.centerLeft,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              tx.mode ?? '—',
              style: const TextStyle(fontSize: 12, color: AppColors.darkText),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
      ),
      _statusPillCell(statusText, isReconciled),
    ];

    return TableRow(
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFF1F5F9))),
      ),
      children: cells.take(columnCount).toList(),
    );
  }

  Widget _tableValueCell(
    String value, {
    bool bold = false,
    bool muted = false,
    Color? color,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
      child: Text(
        value,
        style: TextStyle(
          fontSize: 13,
          fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
          color:
              color ?? (muted ? AppColors.secondaryText : AppColors.darkText),
        ),
      ),
    );
  }

  Widget _statusPillCell(String statusText, bool isReconciled) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: isReconciled
                ? const Color(0xFFD1FAE5)
                : const Color(0xFFF1F5F9),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(
            statusText,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: isReconciled
                  ? const Color(0xFF065F46)
                  : const Color(0xFF475569),
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ),
    );
  }

  Widget _buildLedgerStateBody({
    required ScopedCapabilityState<PaymentLedgerRecord> state,
    required String unavailableTitle,
    required String emptyTitle,
    required String emptySubtitle,
    required VoidCallback onRetry,
  }) {
    switch (state.status) {
      case PaymentsCapabilityStatus.noAccountSelected:
        return _buildCapabilityBannerCard(
          icon: LucideIcons.userX,
          title: 'Select an account',
          subtitle:
              'Select or sign in to an account before viewing payment records.',
        );
      case PaymentsCapabilityStatus.loading:
        return const Padding(
          padding: EdgeInsets.symmetric(vertical: 48),
          child: Center(child: CircularProgressIndicator()),
        );
      case PaymentsCapabilityStatus.error:
        return _buildCapabilityBannerCard(
          icon: LucideIcons.alertTriangle,
          title: 'Unable to Load Records',
          subtitle: state.errorMessage ?? 'Request failed.',
          actionLabel: 'Retry',
          onAction: onRetry,
          isError: true,
        );
      case PaymentsCapabilityStatus.unavailable:
        return _buildCapabilityBannerCard(
          icon: LucideIcons.cloudOff,
          title: unavailableTitle,
          subtitle:
              state.unavailableReason ??
              'Backend endpoint is not available for this section.',
          contractNote: state.requiredContract,
        );
      case PaymentsCapabilityStatus.loaded:
        if (state.items.isNotEmpty) {
          return const SizedBox.shrink();
        }
        return _buildCapabilityBannerCard(
          icon: LucideIcons.receipt,
          title: emptyTitle,
          subtitle: emptySubtitle,
        );
    }
  }

  Widget _buildMobileLedgerContent({
    required ScopedCapabilityState<PaymentLedgerRecord> state,
    String? cardTitle,
    required String unavailableTitle,
    required String emptyTitle,
    required String emptySubtitle,
    required VoidCallback onRetry,
  }) {
    if (state.status != PaymentsCapabilityStatus.loaded ||
        state.items.isEmpty) {
      return Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE5E7EB)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (cardTitle != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                child: Text(
                  cardTitle,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF07543D),
                  ),
                ),
              ),
            _buildLedgerStateBody(
              state: state,
              unavailableTitle: unavailableTitle,
              emptyTitle: emptyTitle,
              emptySubtitle: emptySubtitle,
              onRetry: onRetry,
            ),
          ],
        ),
      );
    }

    return Column(
      children: state.items.map((tx) {
        final mode = tx.mode ?? 'Payment';
        final lower = mode.toLowerCase();
        final isUPI = lower.contains('upi');
        final isBank = lower.contains('bank');
        final isCash = lower.contains('cash');
        final statusText = tx.reconciliationStatus ?? 'Unavailable';
        final isReconciled = statusText.toLowerCase() == 'reconciled';

        final iconColor = isUPI
            ? const Color(0xFF6366F1)
            : isBank
            ? const Color(0xFF2563EB)
            : isCash
            ? const Color(0xFF059669)
            : const Color(0xFFD97706);
        final modeIcon = isUPI
            ? LucideIcons.smartphone
            : isBank
            ? LucideIcons.landmark
            : isCash
            ? LucideIcons.banknote
            : LucideIcons.creditCard;

        final paidStr = tx.paidAmountPaise != null
            ? MoneyAmount.formatRupees(tx.paidAmountPaise!)
            : '—';
        final totalStr = tx.totalOriginalPaise != null
            ? MoneyAmount.formatRupees(tx.totalOriginalPaise!)
            : null;

        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFE5E7EB)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: iconColor.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: Icon(modeIcon, size: 18, color: iconColor),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          tx.partyName ?? '—',
                          style: const TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF0F172A),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '$mode • ${tx.date ?? '—'}',
                          style: const TextStyle(
                            fontSize: 11.5,
                            color: Color(0xFF64748B),
                            fontWeight: FontWeight.w500,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        paidStr,
                        style: const TextStyle(
                          fontSize: 15.5,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF166534),
                        ),
                      ),
                      if (totalStr != null &&
                          tx.totalOriginalPaise != tx.paidAmountPaise) ...[
                        const SizedBox(height: 1),
                        Text(
                          'of $totalStr',
                          style: const TextStyle(
                            fontSize: 10.5,
                            color: Color(0xFF94A3B8),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const Divider(height: 1, color: Color(0xFFF1F5F9)),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: isReconciled
                                ? const Color(0xFFDCFCE7)
                                : const Color(0xFFF1F5F9),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            statusText,
                            style: TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w700,
                              color: isReconciled
                                  ? const Color(0xFF166534)
                                  : const Color(0xFF475569),
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Flexible(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 7,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF1F5F9),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              tx.invoiceLinked ?? tx.id,
                              style: const TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF475569),
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Read-only',
                    style: TextStyle(fontSize: 11, color: Color(0xFF94A3B8)),
                  ),
                ],
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildBankRegistersView(bool isMobile) {
    final registersState = ref.watch(bankRegistersProvider);

    if (registersState.status == PaymentsCapabilityStatus.noAccountSelected) {
      return Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.tableBorder),
        ),
        child: _buildCapabilityBannerCard(
          icon: LucideIcons.userX,
          title: 'Select an account',
          subtitle: 'Select an account to view bank and cash registers.',
        ),
      );
    }

    if (registersState.status == PaymentsCapabilityStatus.loading) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 48),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.tableBorder),
        ),
        child: const Center(child: CircularProgressIndicator()),
      );
    }

    if (registersState.status == PaymentsCapabilityStatus.error) {
      return Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.tableBorder),
        ),
        child: _buildCapabilityBannerCard(
          icon: LucideIcons.alertTriangle,
          title: 'Unable to Load Bank & Cash Registers',
          subtitle: registersState.errorMessage ?? 'Request failed.',
          actionLabel: 'Retry',
          onAction: () => ref.read(paymentReportProvider.notifier).refresh(),
          isError: true,
        ),
      );
    }

    if (registersState.status == PaymentsCapabilityStatus.loaded &&
        registersState.items.isEmpty) {
      return _buildCapabilityBannerCard(
        icon: LucideIcons.landmark,
        title: 'No bank or cash registers',
        subtitle: 'The payment report contains no registers for this account.',
      );
    }

    if (registersState.status == PaymentsCapabilityStatus.loaded) {
      final registerCards = registersState.items.map((reg) {
        final balanceStr = reg.currentBalancePaise != null
            ? MoneyAmount.formatRupees(reg.currentBalancePaise!)
            : 'Unavailable';
        return Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.tableBorder),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.hoverBackground,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      reg.code,
                      style: const TextStyle(
                        color: AppColors.primaryGreen,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.blue.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      reg.type,
                      style: const TextStyle(
                        color: AppColors.blue,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Text(
                reg.name,
                style: const TextStyle(
                  color: AppColors.darkText,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Account No: ${reg.accountNumber ?? '—'}',
                style: const TextStyle(
                  color: AppColors.secondaryText,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Current Balance:',
                    style: TextStyle(
                      color: AppColors.secondaryText,
                      fontSize: 13,
                    ),
                  ),
                  Text(
                    balanceStr,
                    style: const TextStyle(
                      color: AppColors.primaryGreen,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      }).toList();

      return isMobile
          ? Column(
              children: [
                ...registerCards.map(
                  (c) => Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: c,
                  ),
                ),
                _buildUnavailableTransferCard(),
              ],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    children: registerCards
                        .map(
                          (c) => Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: c,
                          ),
                        )
                        .toList(),
                  ),
                ),
                const SizedBox(width: 24),
                Expanded(child: _buildUnavailableTransferCard()),
              ],
            );
    }

    final unavailableRegistersCard = Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x060F172A),
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFEFF6FF),
              borderRadius: BorderRadius.circular(6),
            ),
            child: const Text(
              'CASH',
              style: TextStyle(
                color: Color(0xFF2563EB),
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 16),
          _buildCapabilityBannerCard(
            icon: LucideIcons.landmark,
            title: 'Bank & Cash Registers Unavailable',
            subtitle:
                registersState.unavailableReason ??
                'No backend endpoint is available to load bank or cash register balances.',
            contractNote: registersState.requiredContract,
            compact: true,
          ),
        ],
      ),
    );

    final transferCard = _buildUnavailableTransferCard();

    return isMobile
        ? Column(
            children: [
              unavailableRegistersCard,
              const SizedBox(height: 16),
              transferCard,
            ],
          )
        : Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: unavailableRegistersCard),
              const SizedBox(width: 24),
              Expanded(child: transferCard),
            ],
          );
  }

  Widget _buildUnavailableTransferCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x060F172A),
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: _buildCapabilityBannerCard(
        icon: LucideIcons.arrowUpRight,
        title: 'Internal Fund Transfers Unavailable',
        subtitle:
            'Moving funds between Cash-in-Hand and Bank accounts is disabled because no internal transfer endpoint is confirmed in the backend API documentation.',
        contractNote:
            'POST internal transfer endpoint (source_account_id, destination_account_id, amount)',
        compact: true,
      ),
    );
  }

  Widget _buildCapabilityBannerCard({
    required IconData icon,
    required String title,
    required String subtitle,
    String? contractNote,
    String? actionLabel,
    VoidCallback? onAction,
    bool isError = false,
    bool compact = false,
  }) {
    final fg = isError ? const Color(0xFF9B1C1C) : const Color(0xFF0F172A);
    final iconBg = isError ? const Color(0xFFFFE4E6) : const Color(0xFFF1F5F9);
    final iconColor = isError
        ? const Color(0xFFDC2626)
        : const Color(0xFF475569);

    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: compact ? 12 : 44,
        horizontal: compact ? 8 : 24,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: iconBg,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: iconColor, size: 22),
              ),
              const SizedBox(height: 14),
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: fg,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Color(0xFF64748B),
                  fontSize: 12.5,
                  height: 1.45,
                ),
              ),
              if (contractNote != null && contractNote.trim().isNotEmpty) ...[
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: const Color(0xFFE2E8F0)),
                  ),
                  child: Text(
                    'Missing backend contract: $contractNote',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF475569),
                    ),
                  ),
                ),
              ],
              if (actionLabel != null && onAction != null) ...[
                const SizedBox(height: 14),
                OutlinedButton.icon(
                  onPressed: onAction,
                  icon: const Icon(LucideIcons.refreshCw, size: 14),
                  label: Text(actionLabel),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _LedgerColumn {
  final String label;
  final double flex;
  final bool showFilter;

  const _LedgerColumn(this.label, this.flex, {this.showFilter = false});
}
