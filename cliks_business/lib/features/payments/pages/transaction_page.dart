import 'dart:math' as math;
import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/localization/l10n_ext.dart';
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
  AppLocalizations? get _l10n =>
      Localizations.of<AppLocalizations>(context, AppLocalizations);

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
    final sheetTheme = AppColors.of(context);
    final isSupplier = await showModalBottomSheet<bool>(
      context: context,
      backgroundColor: sheetTheme.isDark
          ? sheetTheme.cardSurface
          : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  _l10n?.txnAddTransactionLower ?? 'Add transaction',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(
                LucideIcons.arrowDownLeft,
                color: Color(0xFF17633D),
              ),
              title: Text(_l10n?.txnReceivePayment ?? 'Receive payment'),
              subtitle: Text(
                _l10n?.txnReceivePaymentDesc ??
                    'Record money received from a customer',
              ),
              onTap: () => Navigator.of(sheetContext).pop(false),
            ),
            ListTile(
              leading: const Icon(
                LucideIcons.arrowUpRight,
                color: Color(0xFF17633D),
              ),
              title: Text(_l10n?.txnPaySupplier ?? 'Pay supplier'),
              subtitle: Text(
                _l10n?.txnPaySupplierDesc ??
                    'Record a payment made to a supplier',
              ),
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

    final theme = AppColors.of(context);
    return Scaffold(
      backgroundColor: theme.isDark ? theme.background : Colors.white,
      resizeToAvoidBottomInset: true,
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          paddingVal,
          isMobile ? 12 : 20,
          paddingVal,
          isMobile
              ? math.max(20.0, MediaQuery.paddingOf(context).bottom + 12.0)
              : 32.0,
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
      return LinearProgressIndicator(
        semanticsLabel: _l10n?.txnLoadingSemantics ?? 'Loading transactions',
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
                  : (_l10n?.txnCouldNotLoadRecorded ??
                      'Could not load recorded transactions.'),
            ),
          ),
          TextButton(
            onPressed: () => ref.invalidate(recordedPaymentsProvider),
            child: Text(_l10n?.txnRetryTransactions ?? 'Retry transactions'),
          ),
        ],
      );
    }

    // All recorded entries are merged directly into the main ledger table
    // via _mergeRecordedIntoLedger so there is no separate duplicate card.
    return null;
  }

  String _formatMetricValue({
    required PaymentReportState reportState,
    required int? Function(PaymentReportSummary summary) selector,
  }) {
    switch (reportState.status) {
      case PaymentsCapabilityStatus.noAccountSelected:
        return _l10n?.txnSelectAccountShort ?? 'Select account';
      case PaymentsCapabilityStatus.loading:
        return _l10n?.purchaseLoading ?? 'Loading...';
      case PaymentsCapabilityStatus.error:
        return _l10n?.txnFailed ?? 'Failed';
      case PaymentsCapabilityStatus.unavailable:
        return _l10n?.purchaseUnavailable ?? 'Unavailable';
      case PaymentsCapabilityStatus.loaded:
        final summary = reportState.summary;
        if (summary == null) {
          return _l10n?.purchaseUnavailable ?? 'Unavailable';
        }
        final paise = selector(summary);
        if (paise == null) {
          return _l10n?.purchaseUnavailable ?? 'Unavailable';
        }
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
      label: Text(_l10n?.txnAddTransaction ?? 'Add Transaction'),
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF17633D),
        foregroundColor: Colors.white,
        disabledBackgroundColor: const Color(0xFF17633D).withValues(alpha: 0.4),
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (isMobile) ...[
          _buildPaymentsEngineBanner(
            isMobile: true,
            inflowStr: inflowStr,
            outflowStr: outflowStr,
            availableBalanceStr: availableBalanceStr,
            netCashBalanceStr: netCashBalanceStr,
          ),
          const SizedBox(height: 12),
          SizedBox(width: double.infinity, child: addButton),
        ] else ...[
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
                  LucideIcons.creditCard,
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
                      _l10n?.txnTitle ?? 'Transactions',
                      style: const TextStyle(
                        color: Color(0xFF07543D),
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.7,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      _l10n?.txnSubtitle ??
                          'Record and track all your money entries, income, expenses, and accounts.',
                      style: const TextStyle(
                        color: Color(0xFF475569),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              addButton,
            ],
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: _buildHeroChip(
                  _l10n?.txnTotalInflowUpper ?? 'TOTAL INFLOW (INCOME)',
                  inflowStr,
                  LucideIcons.arrowDownLeft,
                  const Color(0xFFDCFCE7),
                  const Color(0xFF16A34A),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: _buildHeroChip(
                  _l10n?.txnTotalOutflowUpper ?? 'TOTAL OUTFLOW (EXPENSE)',
                  outflowStr,
                  LucideIcons.arrowUpRight,
                  const Color(0xFFFEE2E2),
                  const Color(0xFFDC2626),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: _buildHeroChip(
                  _l10n?.txnAvailableBalancesUpper ?? 'AVAILABLE BALANCES',
                  availableBalanceStr,
                  LucideIcons.wallet,
                  const Color(0xFFDBEAFE),
                  const Color(0xFF2563EB),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: _buildHeroChip(
                  _l10n?.txnNetCashBalanceUpper ?? 'NET CASH BALANCE',
                  netCashBalanceStr,
                  LucideIcons.circleCheck,
                  const Color(0xFFCCFBF1),
                  const Color(0xFF0D9488),
                ),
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
            child: Row(
              children: [
                const Icon(
                  LucideIcons.userX,
                  size: 16,
                  color: Color(0xFF92400E),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    _l10n?.txnSelectAccountBanner ??
                        'Select an account to load payment reports and record transactions.',
                    style: const TextStyle(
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
        if (reportState.status == PaymentsCapabilityStatus.error) ...[
          const SizedBox(height: 12),
          _buildReportErrorBanner(reportState.errorMessage),
        ],
      ],
    );
  }

  Widget _buildPaymentsEngineBanner({
    required bool isMobile,
    required String inflowStr,
    required String outflowStr,
    required String availableBalanceStr,
    required String netCashBalanceStr,
  }) {
    final l = _l10n;
    final tiles = [
      (
        label: l?.txnInflow ?? 'Inflow',
        value: inflowStr,
        icon: LucideIcons.trendingUp,
      ),
      (
        label: l?.txnOutflow ?? 'Outflow',
        value: outflowStr,
        icon: LucideIcons.trendingDown,
      ),
      (
        label: l?.txnAvailable ?? 'Available',
        value: availableBalanceStr,
        icon: LucideIcons.wallet,
      ),
      (
        label: l?.dashboardNetBalance ?? 'Net Balance',
        value: netCashBalanceStr,
        icon: LucideIcons.circleCheck,
      ),
    ];

    Widget buildTile(
      ({String label, String value, IconData icon}) tile, {
      bool expand = false,
    }) {
      final card = Container(
        padding: EdgeInsets.symmetric(
          horizontal: isMobile ? 7 : 12,
          vertical: isMobile ? 7 : 11,
        ),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.10),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
        ),
        child: Row(
          mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
          children: [
            Icon(
              tile.icon,
              size: isMobile ? 12 : 14,
              color: Colors.white.withValues(alpha: 0.88),
            ),
            SizedBox(width: isMobile ? 5 : 8),
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    tile.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: isMobile ? 9 : 10.5,
                      fontWeight: FontWeight.w500,
                      color: Colors.white.withValues(alpha: 0.82),
                    ),
                  ),
                  const SizedBox(height: 2),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(
                      tile.value,
                      style: TextStyle(
                        fontSize: isMobile ? 11.5 : 13.5,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );

      if (expand) return Expanded(child: card);
      return card;
    }

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isMobile ? 12 : 16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF14532D), Color(0xFF17633D)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isMobile) ...[
            Row(
              children: [
                Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(7),
                  ),
                  child: const Icon(
                    LucideIcons.creditCard,
                    size: 13,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    _l10n?.txnEngineBannerUpper ??
                        'PAYMENTS & CASH FLOW ENGINE',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: isMobile ? 9.5 : 11.5,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.5,
                      color: Colors.white.withValues(alpha: 0.94),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: isMobile ? 8 : 9,
                    vertical: isMobile ? 3 : 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        LucideIcons.activity,
                        size: isMobile ? 11 : 12,
                        color: Colors.white,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        _l10n?.txnLiveUpper ?? 'LIVE',
                        style: TextStyle(
                          fontSize: isMobile ? 9 : 10,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.4,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
          ],
          Row(
            children: [
              for (var i = 0; i < tiles.length; i++) ...[
                if (i > 0) SizedBox(width: isMobile ? 6 : 10),
                buildTile(tiles[i], expand: true),
              ],
            ],
          ),
        ],
      ),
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
              message ??
                  (_l10n?.txnFailedLoadReports ??
                      'Failed to load payment reports.'),
              style: const TextStyle(
                color: Color(0xFF9B1C1C),
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          TextButton(
            onPressed: () => ref.read(paymentReportProvider.notifier).refresh(),
            child: Text(_l10n?.actionRetry ?? 'Retry'),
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
    final isCompact = MediaQuery.sizeOf(context).width < 950;
    final theme = AppColors.of(context);
    return Container(
      constraints: BoxConstraints(minHeight: isCompact ? 68 : 80),
      padding: EdgeInsets.symmetric(
        horizontal: isCompact ? 12 : 16,
        vertical: isCompact ? 10 : 12,
      ),
      decoration: BoxDecoration(
        color: theme.isDark ? theme.cardSurface : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.border),
        boxShadow: const [
          BoxShadow(
            color: Color(0x060F172A),
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: isCompact
          ? Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Text(
                        label,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 9.5,
                          fontWeight: FontWeight.w700,
                          color: theme.secondaryText,
                          height: 1.2,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        color: theme.isDark
                            ? iconColor.withValues(alpha: 0.16)
                            : iconBackground,
                        borderRadius: BorderRadius.circular(9),
                      ),
                      child: Icon(icon, size: 15, color: iconColor),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    value,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: theme.primaryText,
                    ),
                  ),
                ),
              ],
            )
          : Row(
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
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: theme.secondaryText,
                        ),
                      ),
                      const SizedBox(height: 6),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          value,
                          style: TextStyle(
                            fontSize: 21,
                            fontWeight: FontWeight.w800,
                            color: theme.primaryText,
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
    final l = _l10n;
    final tabs = [
      {
        'title': l?.txnTabIncomeInflow ?? 'Income (Inflow)',
        'icon': LucideIcons.arrowDownLeft,
      },
      {
        'title': l?.txnTabExpensesOutflow ?? 'Expenses (Outflow)',
        'icon': LucideIcons.arrowUpRight,
      },
      {
        'title': l?.txnTabBankCashRegisters ?? 'Bank & Cash Registers',
        'icon': LucideIcons.landmark,
      },
      {
        'title': l?.txnTabOverdueReminders ?? 'Overdue Reminders',
        'icon': LucideIcons.clock,
      },
    ];

    Widget buildTabPill(int index, {bool expand = false}) {
      final isSelected = _activeTab == index;
      final tabItem = tabs[index];
      final icon = tabItem['icon'] as IconData;
      final title = tabItem['title'] as String;

      final pill = GestureDetector(
        onTap: () => setState(() => _activeTab = index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 8 : 14,
            vertical: 9,
          ),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFF17633D) : Colors.transparent,
            borderRadius: BorderRadius.circular(9),
          ),
          child: Center(
            heightFactor: 1.0,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    icon,
                    size: 14,
                    color: isSelected ? Colors.white : AppColors.secondaryText,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    title,
                    maxLines: 1,
                    softWrap: false,
                    style: TextStyle(
                      color: isSelected
                          ? Colors.white
                          : AppColors.of(context).primaryText,
                      fontWeight: FontWeight.w700,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );

      if (expand) {
        return Expanded(child: pill);
      }
      return Padding(
        padding: const EdgeInsets.only(right: 4),
        child: pill,
      );
    }

    Widget buildSearchField({bool fullWidth = false}) {
      final theme = AppColors.of(context);
      return SizedBox(
        width: fullWidth ? double.infinity : (isMobile ? 160 : 220),
        height: 44,
        child: TextField(
          controller: _searchController,
          autofocus: !fullWidth,
          onChanged: (value) => setState(() => _searchQuery = value),
          style: TextStyle(color: theme.primaryText),
          decoration: InputDecoration(
            hintText: _l10n?.txnSearchRecordsHint ?? 'Search records',
            hintStyle: TextStyle(color: theme.secondaryText),
            prefixIcon: fullWidth
                ? Icon(
                    LucideIcons.search,
                    size: 17,
                    color: theme.secondaryText,
                  )
                : null,
            isDense: true,
            filled: true,
            fillColor: theme.isDark ? theme.cardSurface : Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 12,
            ),
            suffixIcon: (!fullWidth || _searchQuery.isNotEmpty)
                ? IconButton(
                    tooltip: fullWidth
                        ? (_l10n?.txnClearSearchTooltip ?? 'Clear search')
                        : (_l10n?.txnCloseSearchTooltip ?? 'Close search'),
                    onPressed: () {
                      setState(() {
                        _searchController.clear();
                        _searchQuery = '';
                        if (!fullWidth) {
                          _isSearchOpen = false;
                        }
                      });
                    },
                    icon: const Icon(LucideIcons.x, size: 16),
                  )
                : null,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(11),
              borderSide: BorderSide(color: theme.border),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(11),
              borderSide: BorderSide(color: theme.border),
            ),
          ),
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final isNarrow = constraints.maxWidth < 600;
        final tabTheme = AppColors.of(context);
        if (isNarrow) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: tabTheme.isDark
                      ? tabTheme.secondarySurface
                      : const Color(0xFFF1F7F4),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: tabTheme.border),
                ),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  child: Row(
                    children: List.generate(
                      tabs.length,
                      (index) => buildTabPill(index),
                    ),
                  ),
                ),
              ),
              if (_activeTab == 0 || _activeTab == 1) ...[
                const SizedBox(height: 10),
                buildSearchField(fullWidth: true),
              ],
            ],
          );
        }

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
                    children: List.generate(
                      tabs.length,
                      (index) => buildTabPill(index),
                    ),
                  ),
                ),
              ),
            ),
            if (_activeTab == 0 || _activeTab == 1) ...[
              const SizedBox(width: 10),
              if (_isSearchOpen)
                buildSearchField()
              else
                SizedBox(
                  width: 44,
                  height: 44,
                  child: IconButton(
                    tooltip:
                        _l10n?.txnSearchTransactionsTooltip ??
                        'Search transactions',
                    onPressed: () => setState(() => _isSearchOpen = true),
                    style: IconButton.styleFrom(
                      foregroundColor: AppColors.of(context).secondaryText,
                      backgroundColor: AppColors.of(context).isDark
                          ? AppColors.of(context).cardSurface
                          : Colors.white,
                      side: BorderSide(color: AppColors.of(context).border),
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
      },
    );
  }

  Widget _buildRecordsCard(
    bool isMobile,
    TransactionAccountContext accountContext,
  ) {
    if (_activeTab == 2) {
      return _buildBankRegistersView(isMobile);
    }

    final l = _l10n;
    if (_activeTab == 3) {
      final overdueState = ref.watch(overdueCollectionsProvider);
      return _buildLedgerSection(
        isMobile: isMobile,
        state: overdueState,
        cardTitle:
            l?.txnOverdueCardTitle ??
            'Overdue Customer Accounts Reminders (myBillBook flow)',
        columns: [
          _LedgerColumn(
            l?.txnColCustomerName ?? 'CUSTOMER NAME',
            2.0,
            showFilter: true,
          ),
          _LedgerColumn(
            l?.txnColInvoiceLinkedId ?? 'INVOICE LINKED ID',
            1.7,
            showFilter: true,
          ),
          _LedgerColumn(
            l?.txnColOverdueBalance ?? 'OVERDUE BALANCE',
            1.6,
            showFilter: true,
          ),
          _LedgerColumn(
            l?.txnColDueDate ?? 'DUE DATE',
            1.3,
            showFilter: true,
          ),
          _LedgerColumn(
            l?.txnColOverduePeriod ?? 'OVERDUE PERIOD',
            1.5,
            showFilter: true,
          ),
          _LedgerColumn(
            l?.txnColReminderStatus ?? 'REMINDER STATUS',
            1.6,
            showFilter: true,
          ),
          _LedgerColumn(
            l?.txnColActions ?? 'ACTIONS',
            1.1,
            showFilter: false,
          ),
        ],
        isOverdueLayout: true,
        unavailableTitle:
            l?.txnOverdueUnavailableTitle ?? 'Overdue Reminders Unavailable',
        emptyTitle: l?.txnNoOverdueReminders ?? 'No overdue reminders found.',
        emptySubtitle:
            l?.txnNoOverdueReceivablesDesc ??
            'No overdue receivables were returned for this account.',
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
        columns: [
          _LedgerColumn(
            l?.txnColReceiptId ?? 'RECEIPT ID',
            1.4,
            showFilter: true,
          ),
          _LedgerColumn(l?.txnColDate ?? 'DATE', 1.1, showFilter: true),
          _LedgerColumn(
            l?.txnColSupplier ?? 'SUPPLIER',
            1.7,
            showFilter: true,
          ),
          _LedgerColumn(
            l?.txnColInvoiceLinked ?? 'INVOICE LINKED',
            1.5,
            showFilter: true,
          ),
          _LedgerColumn(
            l?.txnColOriginalAmount ?? 'ORIGINAL AMOUNT',
            1.6,
            showFilter: true,
            alignEnd: true,
          ),
          _LedgerColumn(
            l?.txnColPaidAmount ?? 'PAID AMOUNT',
            1.4,
            showFilter: true,
            alignEnd: true,
          ),
          _LedgerColumn(l?.txnColMode ?? 'MODE', 1.1, showFilter: true),
          _LedgerColumn(
            l?.txnColReference ?? 'REFERENCE',
            1.4,
            showFilter: true,
          ),
        ],
        unavailableTitle:
            l?.txnSupplierRecordsUnavailable ??
            'Supplier Expense Records Unavailable',
        emptyTitle: l?.txnNoSupplierPayments ?? 'No supplier payments found.',
        emptySubtitle:
            l?.txnNoSupplierPaymentsDesc ??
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
      columns: [
        _LedgerColumn(
          l?.txnColReceiptId ?? 'RECEIPT ID',
          1.4,
          showFilter: true,
        ),
        _LedgerColumn(l?.txnColDate ?? 'DATE', 1.1, showFilter: true),
        _LedgerColumn(l?.txnColCustomer ?? 'CUSTOMER', 1.7, showFilter: true),
        _LedgerColumn(
          l?.txnColInvoiceLinked ?? 'INVOICE LINKED',
          1.5,
          showFilter: true,
        ),
        _LedgerColumn(
          l?.txnColOriginalAmount ?? 'ORIGINAL AMOUNT',
          1.6,
          showFilter: true,
          alignEnd: true,
        ),
        _LedgerColumn(
          l?.txnColPaidAmount ?? 'PAID AMOUNT',
          1.4,
          showFilter: true,
          alignEnd: true,
        ),
        _LedgerColumn(l?.txnColMode ?? 'MODE', 1.1, showFilter: true),
        _LedgerColumn(
          l?.txnColReconciliation ?? 'RECONCILIATION',
          1.6,
          showFilter: true,
        ),
      ],
      unavailableTitle:
          l?.txnCustomerRecordsUnavailable ??
          'Customer Income Records Unavailable',
      emptyTitle:
          l?.txnNoCustomerReceipts ?? 'No customer payment receipts found.',
      emptySubtitle:
          l?.txnNoCustomerReceiptsDesc ??
          'No customer payment receipts were returned for this account.',
      onRetry: () => ref.read(paymentReportProvider.notifier).refresh(),
    );
  }

  ScopedCapabilityState<PaymentLedgerRecord> _mergeRecordedIntoLedger({
    required ScopedCapabilityState<PaymentLedgerRecord> base,
    required List<RecordedPayment> recorded,
    required bool isIncome,
  }) {
    final matching = recorded.where((e) => e.isIncome == isIncome).toList();
    if (matching.isEmpty) return base;

    final undated = DateTime.fromMillisecondsSinceEpoch(0);
    matching.sort((a, b) => (b.date ?? undated).compareTo(a.date ?? undated));

    final existingIds = base.items.map((item) => item.id).toSet();
    final recordedRows = matching
        .where((e) => !existingIds.contains(e.id))
        .map((e) {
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
        })
        .toList(growable: false);

    return ScopedCapabilityState<PaymentLedgerRecord>.loaded(
      accountKey: base.accountKey,
      items: <PaymentLedgerRecord>[...recordedRows, ...base.items],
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
        : (_l10n?.txnNoMatchingRecords ?? 'No matching records');
    final visibleEmptySubtitle = query.isEmpty
        ? emptySubtitle
        : (_l10n?.txnNoTxMatchQuery(_searchQuery) ??
            'No transactions match "$_searchQuery".');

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

    final ledgerTheme = AppColors.of(context);
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: ledgerTheme.isDark ? ledgerTheme.cardSurface : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: ledgerTheme.border),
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
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: ledgerTheme.isDark
                      ? ledgerTheme.primaryText
                      : const Color(0xFF07543D),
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
                        decoration: BoxDecoration(
                          color: ledgerTheme.isDark
                              ? ledgerTheme.secondarySurface
                              : Colors.white,
                          border: Border(
                            bottom: BorderSide(color: ledgerTheme.border),
                          ),
                        ),
                        children: columns
                            .map(
                              (col) => _tableHeaderCell(
                                col.label,
                                showFilter: col.showFilter,
                                alignEnd: col.alignEnd,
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

  Widget _tableHeaderCell(
    String label, {
    bool showFilter = false,
    bool alignEnd = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
      child: Align(
        alignment: alignEnd ? Alignment.centerRight : Alignment.centerLeft,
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
    final statusText =
        tx.reconciliationStatus ??
        (_l10n?.purchaseUnavailable ?? 'Unavailable');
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
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
            child: Tooltip(
              message:
                  _l10n?.txnReadOnlyTooltip ??
                  'Reminder actions are not available in backend contract',
              child: Text(
                _l10n?.txnReadOnly ?? 'Read-only',
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.secondaryText,
                ),
              ),
            ),
          ),
        ],
      );
    }

    final cells = <Widget>[
      _tableValueCell(tx.id, bold: true, color: AppColors.primaryGreen),
      _tableValueCell(tx.date ?? '—', muted: true),
      _tableValueCell(tx.partyName ?? '—', bold: true),
      _tableValueCell(tx.invoiceLinked ?? '—'),
      _tableValueCell(totalText, alignEnd: true),
      _tableValueCell(
        paidText,
        bold: true,
        color: AppColors.primaryGreen,
        alignEnd: true,
      ),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
        child: Align(
          alignment: Alignment.center,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFECFDF5),
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: const Color(0xFFD1FAE5)),
            ),
            child: Text(
              tx.mode ?? '—',
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: Color(0xFF047857),
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
      ),
      _statusPillCell(statusText, isReconciled),
    ];

    return TableRow(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppColors.of(context).border),
        ),
      ),
      children: cells.take(columnCount).toList(),
    );
  }

  Widget _tableValueCell(
    String value, {
    bool bold = false,
    bool muted = false,
    Color? color,
    bool alignEnd = false,
  }) {
    final theme = AppColors.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
      child: Align(
        alignment: alignEnd ? Alignment.centerRight : Alignment.centerLeft,
        child: Text(
          value,
          style: TextStyle(
            fontSize: 13,
            fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
            color:
                color ?? (muted ? theme.secondaryText : theme.primaryText),
          ),
        ),
      ),
    );
  }

  Widget _statusPillCell(String statusText, bool isReconciled) {
    final theme = AppColors.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
      child: Align(
        alignment: Alignment.center,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: isReconciled
                ? (theme.isDark
                      ? theme.primaryGreen.withValues(alpha: 0.16)
                      : const Color(0xFFD1FAE5))
                : (theme.isDark
                      ? const Color(0xFF3B82F6).withValues(alpha: 0.16)
                      : const Color(0xFFEFF6FF)),
            borderRadius: BorderRadius.circular(6),
            border: Border.all(
              color: isReconciled
                  ? (theme.isDark
                        ? theme.primaryGreen.withValues(alpha: 0.35)
                        : const Color(0xFFA7F3D0))
                  : (theme.isDark
                        ? const Color(0xFF3B82F6).withValues(alpha: 0.35)
                        : const Color(0xFFDBEAFE)),
            ),
          ),
          child: Text(
            statusText.toUpperCase(),
            style: TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
              color: isReconciled
                  ? (theme.isDark
                        ? theme.primaryGreen
                        : const Color(0xFF065F46))
                  : (theme.isDark
                        ? const Color(0xFF60A5FA)
                        : const Color(0xFF2563EB)),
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
          title: _l10n?.incomeSelectAccountTitle ?? 'Select an account',
          subtitle:
              _l10n?.txnSelectAccountViewRecords ??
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
          title: _l10n?.txnUnableLoadRecords ?? 'Unable to Load Records',
          subtitle:
              state.errorMessage ??
              (_l10n?.txnRequestFailed ?? 'Request failed.'),
          actionLabel: _l10n?.actionRetry ?? 'Retry',
          onAction: onRetry,
          isError: true,
        );
      case PaymentsCapabilityStatus.unavailable:
        return _buildCapabilityBannerCard(
          icon: LucideIcons.cloudOff,
          title: unavailableTitle,
          subtitle:
              state.unavailableReason ??
              (_l10n?.txnEndpointUnavailable ??
                  'Backend endpoint is not available for this section.'),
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
    final theme = AppColors.of(context);
    if (state.status != PaymentsCapabilityStatus.loaded ||
        state.items.isEmpty) {
      return Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: theme.isDark ? theme.cardSurface : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: theme.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (cardTitle != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                child: Text(
                  cardTitle,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: theme.isDark
                        ? theme.primaryText
                        : const Color(0xFF07543D),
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
        final mode = tx.mode ?? (_l10n?.txnPaymentFallback ?? 'Payment');
        final lower = mode.toLowerCase();
        final isUPI = lower.contains('upi');
        final isBank = lower.contains('bank');
        final isCash = lower.contains('cash');
        final statusText =
            tx.reconciliationStatus ??
            (_l10n?.purchaseUnavailable ?? 'Unavailable');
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
            color: theme.isDark ? theme.cardSurface : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: theme.border),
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
                      color: iconColor.withValues(alpha: 0.14),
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
                          style: TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w800,
                            color: theme.primaryText,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '$mode • ${tx.date ?? '—'}',
                          style: TextStyle(
                            fontSize: 11.5,
                            color: theme.secondaryText,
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
                        style: TextStyle(
                          fontSize: 15.5,
                          fontWeight: FontWeight.w900,
                          color: theme.isDark
                              ? theme.primaryGreen
                              : const Color(0xFF166534),
                        ),
                      ),
                      if (totalStr != null &&
                          tx.totalOriginalPaise != tx.paidAmountPaise) ...[
                        const SizedBox(height: 1),
                        Text(
                          _l10n?.txnOfTotal(totalStr) ?? 'of $totalStr',
                          style: TextStyle(
                            fontSize: 10.5,
                            color: theme.secondaryText,
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Divider(height: 1, color: theme.border),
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
                                ? (theme.isDark
                                      ? theme.primaryGreen.withValues(
                                          alpha: 0.16,
                                        )
                                      : const Color(0xFFD1FAE5))
                                : (theme.isDark
                                      ? const Color(
                                          0xFF3B82F6,
                                        ).withValues(alpha: 0.16)
                                      : const Color(0xFFEFF6FF)),
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(
                              color: isReconciled
                                  ? (theme.isDark
                                        ? theme.primaryGreen.withValues(
                                            alpha: 0.35,
                                          )
                                        : const Color(0xFFA7F3D0))
                                  : (theme.isDark
                                        ? const Color(
                                            0xFF3B82F6,
                                          ).withValues(alpha: 0.35)
                                        : const Color(0xFFDBEAFE)),
                            ),
                          ),
                          child: Text(
                            statusText.toUpperCase(),
                            style: TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w700,
                              color: isReconciled
                                  ? (theme.isDark
                                        ? theme.primaryGreen
                                        : const Color(0xFF065F46))
                                  : (theme.isDark
                                        ? const Color(0xFF60A5FA)
                                        : const Color(0xFF2563EB)),
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: theme.isDark
                                ? theme.primaryGreen.withValues(alpha: 0.16)
                                : const Color(0xFFECFDF5),
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(
                              color: theme.isDark
                                  ? theme.primaryGreen.withValues(alpha: 0.35)
                                  : const Color(0xFFD1FAE5),
                            ),
                          ),
                          child: Text(
                            mode,
                            style: TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w700,
                              color: theme.isDark
                                  ? theme.primaryGreen
                                  : const Color(0xFF047857),
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Flexible(
                          child: Text(
                            tx.id,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: theme.isDark
                                  ? theme.primaryGreen
                                  : AppColors.primaryGreen,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    tx.invoiceLinked ?? '—',
                    style: TextStyle(
                      fontSize: 11,
                      color: theme.secondaryText,
                      fontWeight: FontWeight.w600,
                    ),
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
          title: _l10n?.incomeSelectAccountTitle ?? 'Select an account',
          subtitle:
              _l10n?.txnSelectAccountViewRegisters ??
              'Select an account to view bank and cash registers.',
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
      return _buildCapabilityBannerCard(
        icon: LucideIcons.landmark,
        title: _l10n?.txnNoRegistersTitle ?? 'No bank or cash registers',
        subtitle:
            _l10n?.txnNoRegistersDesc ??
            'The payment report contains no registers for this account.',
      );
    }

    if (registersState.status == PaymentsCapabilityStatus.loaded &&
        registersState.items.isEmpty) {
      return _buildCapabilityBannerCard(
        icon: LucideIcons.landmark,
        title: _l10n?.txnNoRegistersTitle ?? 'No bank or cash registers',
        subtitle:
            _l10n?.txnNoRegistersDesc ??
            'The payment report contains no registers for this account.',
      );
    }

    if (registersState.status == PaymentsCapabilityStatus.loaded) {
      final registerCards = registersState.items.map((reg) {
        final balanceStr = reg.currentBalancePaise != null
            ? MoneyAmount.formatRupees(reg.currentBalancePaise!)
            : (_l10n?.purchaseUnavailable ?? 'Unavailable');
        return Container(
          padding: EdgeInsets.all(isMobile ? 14 : 24),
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
              SizedBox(height: isMobile ? 12 : 24),
              Text(
                reg.name,
                style: TextStyle(
                  color: AppColors.darkText,
                  fontSize: isMobile ? 16 : 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                _l10n?.txnAccountNo(reg.accountNumber ?? '—') ??
                    'Account No: ${reg.accountNumber ?? '—'}',
                style: const TextStyle(
                  color: AppColors.secondaryText,
                  fontSize: 13,
                ),
              ),
              SizedBox(height: isMobile ? 14 : 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    _l10n?.txnCurrentBalance ?? 'Current Balance:',
                    style: const TextStyle(
                      color: AppColors.secondaryText,
                      fontSize: 13,
                    ),
                  ),
                  Text(
                    balanceStr,
                    style: TextStyle(
                      color: AppColors.primaryGreen,
                      fontSize: isMobile ? 18 : 22,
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
              children: registerCards
                  .map(
                    (c) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: c,
                    ),
                  )
                  .toList(),
            )
          : Column(
              children: registerCards
                  .map(
                    (c) => Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: c,
                    ),
                  )
                  .toList(),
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
            child: Text(
              _l10n?.txnCashUpper ?? 'CASH',
              style: const TextStyle(
                color: Color(0xFF2563EB),
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 16),
          _buildCapabilityBannerCard(
            icon: LucideIcons.landmark,
            title:
                _l10n?.txnRegistersUnavailableTitle ??
                'Bank & Cash Registers Unavailable',
            subtitle:
                registersState.unavailableReason ??
                (_l10n?.txnRegistersUnavailableDesc ??
                    'No backend endpoint is available to load bank or cash register balances.'),
            contractNote: registersState.requiredContract,
            compact: true,
          ),
        ],
      ),
    );

    return unavailableRegistersCard;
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
    bool isMobile = false,
  }) {
    final fg = isError ? const Color(0xFF9B1C1C) : const Color(0xFF0F172A);
    final iconBg = isError ? const Color(0xFFFFE4E6) : const Color(0xFFF1F5F9);
    final iconColor = isError
        ? const Color(0xFFDC2626)
        : const Color(0xFF475569);

    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: compact ? (isMobile ? 4 : 12) : 44,
        horizontal: compact ? (isMobile ? 4 : 8) : 24,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: isMobile ? 38 : 48,
                height: isMobile ? 38 : 48,
                decoration: BoxDecoration(
                  color: iconBg,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: iconColor, size: isMobile ? 18 : 22),
              ),
              SizedBox(height: isMobile ? 8 : 14),
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: isMobile ? 14 : 15,
                  fontWeight: FontWeight.bold,
                  color: fg,
                ),
              ),
              SizedBox(height: isMobile ? 4 : 6),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: const Color(0xFF64748B),
                  fontSize: isMobile ? 12 : 12.5,
                  height: 1.4,
                ),
              ),
              if (contractNote != null && contractNote.trim().isNotEmpty) ...[
                SizedBox(height: isMobile ? 8 : 12),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: isMobile ? 10 : 12,
                    vertical: isMobile ? 6 : 8,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: const Color(0xFFE2E8F0)),
                  ),
                  child: Text(
                    _l10n?.txnMissingBackendContract(contractNote) ??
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
  final bool alignEnd;

  const _LedgerColumn(
    this.label,
    this.flex, {
    this.showFilter = false,
    this.alignEnd = false,
  });
}
