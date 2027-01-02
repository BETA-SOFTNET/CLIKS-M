import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/localization/l10n_ext.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/theme/app_colors.dart';
import '../models/purchase_details_models.dart';
import '../providers/purchase_details_provider.dart';

class PurchaseDetailsPage extends ConsumerStatefulWidget {
  const PurchaseDetailsPage({super.key});

  @override
  ConsumerState<PurchaseDetailsPage> createState() =>
      _PurchaseDetailsPageState();
}

class _PurchaseDetailsPageState extends ConsumerState<PurchaseDetailsPage> {
  int _activeTabIndex = 0; // 0: Merchants, 1: Stats & Ledger, 2: Invoices, 3: Warranty
  String _selectedMerchantFilter = 'All Stores';

  AppLocalizations? get _l10n =>
      Localizations.of<AppLocalizations>(context, AppLocalizations);

  String _localizedIntegrationStatus(String raw) {
    final l = _l10n;
    if (l == null) return raw.toUpperCase();
    switch (raw.trim().toLowerCase()) {
      case 'accepted':
      case 'active':
        return l.purchaseStatusAccepted;
      case 'rejected':
        return l.purchaseStatusRejected;
      case 'pending':
        return l.purchaseStatusPending;
      default:
        return raw.toUpperCase();
    }
  }

  String _localizedPurchaseStatus(String raw) {
    final l = _l10n;
    if (l == null) return raw.toUpperCase();
    switch (raw.trim().toLowerCase()) {
      case 'paid':
        return l.purchaseStatusPaid;
      case 'pending':
        return l.purchaseStatusPending;
      default:
        return raw.toUpperCase();
    }
  }

  final TextEditingController _invoiceSearchController = TextEditingController();

  @override
  void dispose() {
    _invoiceSearchController.dispose();
    super.dispose();
  }

  void _showFeedback(String message, {bool isError = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor:
            isError ? const Color(0xFFDC2626) : const Color(0xFF14532D),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  Future<void> _respondToIntegration(
    String accountKey,
    B2cIntegration integration,
    String action,
  ) async {
    try {
      await ref
          .read(purchaseDetailsNotifierProvider(accountKey).notifier)
          .respondToIntegration(integration.id, action);
      _showFeedback(
        action == 'accept'
            ? (_l10n?.purchaseIntegrationAccepted(integration.name) ??
                  'Integration "${integration.name}" accepted.')
            : (_l10n?.purchaseIntegrationUpdated(integration.name) ??
                  'Integration "${integration.name}" updated.'),
      );
    } catch (e) {
      final msg = e is ApiException
          ? e.message
          : (_l10n?.purchaseIntegrationUpdateError ??
                'Failed to update integration.');
      _showFeedback(msg, isError: true);
    }
  }

  void _showPointsRulesDialog(LoyaltyWalletSummary? wallet) {
    final amountController = TextEditingController();
    const earningRate = 0.0;
    const redemptionRate = 0.0;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) {
          final parsedAmt =
              double.tryParse(amountController.text.trim()) ?? 0.0;
          final earnedPts = earningRate > 0 ? (parsedAmt / earningRate).floor() : 0;
          final cashbackValue = earnedPts * redemptionRate;

          final dialogTheme = AppColors.of(ctx);
          return Dialog(
            backgroundColor:
                dialogTheme.isDark ? dialogTheme.cardSurface : Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: const Color(0xFFF1F5F9),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          alignment: Alignment.center,
                          child: const Icon(
                            LucideIcons.calculator,
                            size: 16,
                            color: Color(0xFF0F172A),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _l10n?.purchaseRulesTitle ??
                                    'Loyalty Points Rules & Calculator',
                                style: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF0F172A),
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                _l10n?.purchaseRulesSubtitle ??
                                    'Controlled dynamically by store settings in CLIKS Business',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF64748B),
                                ),
                              ),
                            ],
                          ),
                        ),
                        InkWell(
                          onTap: () => Navigator.pop(ctx),
                          borderRadius: BorderRadius.circular(8),
                          child: Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: const Color(0xFFE2E8F0),
                              ),
                            ),
                            alignment: Alignment.center,
                            child: const Icon(
                              LucideIcons.x,
                              size: 16,
                              color: Color(0xFF64748B),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF0FDF4),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: const Color(0xFFDCFCE7),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _l10n?.purchaseRulesEarningTitle ??
                                      '1. EARNING RATIO',
                                  style: const TextStyle(
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xFF166534),
                                  ),
                                ),
                                const SizedBox(height: 6),
                                const Text(
                                  '₹0 = 1 Pt',
                                  style: TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xFF15803D),
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  _l10n?.purchaseRulesEarningDesc ??
                                      'Dynamic store earning rate configured in CLIKS Business.',
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: Color(0xFF166534),
                                    height: 1.35,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFAF5FF),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: const Color(0xFFF3E8FF),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _l10n?.purchaseRulesRedemptionTitle ??
                                      '2. REDEMPTION RATIO',
                                  style: const TextStyle(
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xFF6B21A8),
                                  ),
                                ),
                                const SizedBox(height: 6),
                                const Text(
                                  '1 Pt = ₹0',
                                  style: TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xFF7C3AED),
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  _l10n?.purchaseRulesRedemptionDesc ??
                                      'Points convert into cash discounts at checkout.',
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: Color(0xFF6B21A8),
                                    height: 1.35,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _l10n?.purchaseRulesCalcLabel ??
                                'Calculate for a Purchase Amount (₹):',
                            style: const TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF0F172A),
                            ),
                          ),
                          const SizedBox(height: 10),
                          TextField(
                            controller: amountController,
                            keyboardType: TextInputType.number,
                            onChanged: (_) => setModalState(() {}),
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: Colors.white,
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 12,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: const BorderSide(
                                  color: Color(0xFFCBD5E1),
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: const BorderSide(
                                  color: Color(0xFFCBD5E1),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          const Divider(color: Color(0xFFE2E8F0)),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                _l10n?.purchaseRulesPointsEarned ??
                                    'Points Earned:',
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  color: Color(0xFF475569),
                                ),
                              ),
                              Text(
                                _l10n?.purchasePointsValue('$earnedPts') ??
                                    '$earnedPts pts',
                                style: const TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF16A34A),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                _l10n?.purchaseRulesRedemptionValue ??
                                    'Redemption Cash Value:',
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  color: Color(0xFF475569),
                                ),
                              ),
                              Text(
                                '₹${_formatCommaDouble(cashbackValue)}',
                                style: const TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF7C3AED),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    ).then((_) => amountController.dispose());
  }

  Widget _ruleTile(String title, String subtitle) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1E293B),
            ),
          ),
          const SizedBox(height: 3),
          Text(
            subtitle,
            style: const TextStyle(fontSize: 12.5, color: Color(0xFF64748B)),
          ),
        ],
      ),
    );
  }

  void _showSelectConnectedStoreModal(List<LoyaltyMerchant> merchants) {
    final storeTheme = AppColors.of(context);
    showDialog(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor:
            storeTheme.isDark ? storeTheme.cardSurface : Colors.white,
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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _l10n?.purchaseSelectStoreTitle ??
                                'Select Connected Store',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              color: storeTheme.primaryText,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _l10n?.purchaseSelectStoreSubtitle ??
                                'Filter invoices and loyalty points for a specific store',
                            style: TextStyle(
                              fontSize: 12.5,
                              color: storeTheme.secondaryText,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(ctx),
                      icon: const Icon(LucideIcons.x, size: 18),
                      color: storeTheme.secondaryText,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                InkWell(
                  onTap: () {
                    setState(() => _selectedMerchantFilter = 'All Stores');
                    Navigator.pop(ctx);
                  },
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    decoration: BoxDecoration(
                      color: _selectedMerchantFilter == 'All Stores'
                          ? (storeTheme.isDark
                                ? storeTheme.primaryGreen.withValues(
                                    alpha: 0.16,
                                  )
                                : const Color(0xFFF0FDF4))
                          : (storeTheme.isDark
                                ? storeTheme.secondarySurface
                                : Colors.white),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _selectedMerchantFilter == 'All Stores'
                            ? (storeTheme.isDark
                                  ? storeTheme.primaryGreen
                                  : const Color(0xFF166534))
                            : storeTheme.border,
                        width: 1.4,
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _l10n?.purchaseAllStoresCombined ??
                                    'All Stores (Combined)',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: storeTheme.isDark
                                      ? storeTheme.primaryText
                                      : const Color(0xFF14532D),
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                _l10n?.purchaseAllStoresCombinedDesc ??
                                    'Show purchase bills and points across all merchants',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: storeTheme.secondaryText,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Icon(
                          LucideIcons.chevronRight,
                          size: 16,
                          color: Color(0xFF14532D),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                if (merchants.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: Text(
                      _l10n?.purchaseNoMerchantsAvailable ??
                          'No merchants available.',
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF64748B),
                      ),
                    ),
                  )
                else
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxHeight: 280),
                    child: ListView.separated(
                      shrinkWrap: true,
                      itemCount: merchants.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 8),
                      itemBuilder: (_, index) {
                        final m = merchants[index];
                        final isSelected = _selectedMerchantFilter == m.name;
                        return InkWell(
                          onTap: () {
                            setState(() => _selectedMerchantFilter = m.name);
                            Navigator.pop(ctx);
                          },
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? const Color(0xFFF0FDF4)
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: isSelected
                                    ? const Color(0xFF166534)
                                    : const Color(0xFFE2E8F0),
                              ),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    m.name,
                                    style: const TextStyle(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF0F172A),
                                    ),
                                  ),
                                ),
                                Text(
                                  _l10n?.purchaseSelectArrow ?? 'Select →',
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF14532D),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _openInvoiceDetailsModal(
    String accountKey,
    PurchaseRecord purchase,
  ) {
    showDialog(
      context: context,
      builder: (ctx) => _InvoiceDetailDialog(
        purchase: purchase,
        loadInvoice: () => ref
            .read(purchaseDetailsNotifierProvider(accountKey).notifier)
            .fetchInvoiceDetails(purchase.id),
        formatCommaDouble: _formatCommaDouble,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final accountKey = ref.watch(purchaseAccountKeyProvider);
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 850;
    final padding = isMobile ? 16.0 : 28.0;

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
                  LucideIcons.shoppingCart,
                  size: 40,
                  color: Color(0xFF64748B),
                ),
                const SizedBox(height: 12),
                Text(
                  _l10n?.incomeSelectAccountTitle ?? 'Select an account',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF0F172A),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  _l10n?.purchaseSelectAccountBody ??
                      'Sign in and select an active account to view purchases and loyalty details.',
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

    final state = ref.watch(purchaseDetailsNotifierProvider(accountKey));
    final notifier =
        ref.read(purchaseDetailsNotifierProvider(accountKey).notifier);
    final accountsAsync = ref.watch(purchaseFinancialAccountsProvider(accountKey));
    final accounts =
        accountsAsync.valueOrNull ?? const <PurchaseAccountOption>[];
    final selectedFinancialAccountId = ref.watch(
      selectedPurchaseFinancialAccountProvider(accountKey),
    );

    final isAnyLoading = state.purchases.isLoading ||
        state.wallet.isLoading ||
        state.loyaltyStats.isLoading ||
        state.merchants.isLoading ||
        state.integrations.isLoading;

    final theme = AppColors.of(context);
    return Scaffold(
      backgroundColor: theme.isDark
          ? theme.background
          : const Color(0xFFF8FAF9),
      body: RefreshIndicator(
        notificationPredicate: (_) => false,
        onRefresh: notifier.loadAll,
        color: const Color(0xFF14532D),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.fromLTRB(
            padding,
            isMobile ? 14 : 24,
            padding,
            padding,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(
                isMobile: isMobile,
                isSyncing: isAnyLoading,
                onSync: notifier.loadAll,
                onLinkStore: () => _showSelectConnectedStoreModal(
                  state.merchants.data ?? const <LoyaltyMerchant>[],
                ),
              ),
              SizedBox(height: isMobile ? 14 : 22),
              _buildTopCards(
                isMobile: isMobile,
                accountKey: accountKey,
                state: state,
                notifier: notifier,
              ),
              const SizedBox(height: 22),
              _buildTabBar(state),
              const SizedBox(height: 18),
              if (_activeTabIndex == 0)
                _buildMerchantsTab(width, state, notifier),
              if (_activeTabIndex == 1)
                _buildLoyaltyStatsAndLedgerTab(isMobile, state, accountKey),
              if (_activeTabIndex == 2)
                _buildPurchaseInvoicesTab(
                  isMobile: isMobile,
                  accountKey: accountKey,
                  state: state,
                  notifier: notifier,
                  accounts: accounts,
                  selectedFinancialAccountId: selectedFinancialAccountId,
                ),
              if (_activeTabIndex == 3) _buildWarrantyUnavailableTab(),
              SizedBox(height: isMobile ? 96 : 32),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // 1. Header
  // ---------------------------------------------------------------------------
  Widget _buildHeader({
    required bool isMobile,
    required bool isSyncing,
    required Future<void> Function() onSync,
    required VoidCallback onLinkStore,
  }) {
    final theme = AppColors.of(context);
    final syncBtn = SizedBox(
      height: 44,
      width: isMobile ? null : 148,
      child: OutlinedButton.icon(
        onPressed: isSyncing ? null : () => onSync(),
        icon: isSyncing
            ? const SizedBox(
                width: 14,
                height: 14,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : const Icon(LucideIcons.refreshCw, size: 15),
        label: Text(
          isSyncing
              ? (_l10n?.purchaseSyncing ?? 'Syncing...')
              : (_l10n?.purchaseSyncData ?? 'Sync Data'),
        ),
        style: OutlinedButton.styleFrom(
          foregroundColor: theme.primaryText,
          backgroundColor: theme.isDark ? theme.cardSurface : Colors.white,
          side: BorderSide(color: theme.border),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 0),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );

    final linkStoreBtn = SizedBox(
      height: 44,
      width: isMobile ? null : 148,
      child: ElevatedButton.icon(
        onPressed: onLinkStore,
        icon: const Icon(LucideIcons.externalLink, size: 15),
        label: Text(_l10n?.purchaseLinkStore ?? 'Link Store'),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF14532D),
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 0),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );

    if (isMobile) {
      return Row(
        children: [
          Expanded(child: syncBtn),
          const SizedBox(width: 10),
          Expanded(child: linkStoreBtn),
        ],
      );
    }

    final titleRow = Row(
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: const Color(0xFF14532D),
            borderRadius: BorderRadius.circular(11),
          ),
          alignment: Alignment.center,
          child: const Icon(
            LucideIcons.shoppingCart,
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
                Localizations.of<AppLocalizations>(
                      context,
                      AppLocalizations,
                    )?.purchasesTitle ??
                    'Purchases & Loyalty Points',
                style: const TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF0F3F2B),
                  letterSpacing: -0.4,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                _l10n?.purchaseSubtitle ??
                    'Track your cross-store purchase bills, store-wise loyalty balances, and warranty products in one place.',
                style: const TextStyle(fontSize: 13, color: Color(0xFF64748B)),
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
        Expanded(child: titleRow),
        const SizedBox(width: 16),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [syncBtn, linkStoreBtn],
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // 2. Top Cards (Active Store Integrations + Overall Loyalty Points Wallet)
  // ---------------------------------------------------------------------------
  Widget _buildTopCards({
    required bool isMobile,
    required String accountKey,
    required PurchaseDetailsState state,
    required PurchaseDetailsNotifier notifier,
  }) {
    final theme = AppColors.of(context);
    final integrationsList =
        state.integrations.data ?? const <B2cIntegration>[];
    final activeIntegrationsCount =
        integrationsList.where((item) => item.isActive).length;

    final integrationsCard = Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.isDark ? theme.cardSurface : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                LucideIcons.store,
                size: 18,
                color: theme.isDark
                    ? theme.primaryGreen
                    : const Color(0xFF14532D),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  _l10n?.purchaseActiveStoreIntegrations ??
                      'Active Store Integrations',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: theme.primaryText,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: activeIntegrationsCount == 0
                      ? (theme.isDark
                            ? theme.secondarySurface
                            : const Color(0xFFF1F5F9))
                      : (theme.isDark
                            ? theme.primaryGreen.withValues(alpha: 0.16)
                            : const Color(0xFFDCFCE7)),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: activeIntegrationsCount == 0
                            ? theme.secondaryText
                            : const Color(0xFF16A34A),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      _l10n?.purchaseActiveStoresCount(activeIntegrationsCount) ??
                          '$activeIntegrationsCount Active Stores',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: activeIntegrationsCount == 0
                            ? theme.secondaryText
                            : (theme.isDark
                                  ? theme.primaryGreen
                                  : const Color(0xFF166534)),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          if (state.integrations.isLoading && integrationsList.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 28),
              child: Center(
                child: CircularProgressIndicator(color: Color(0xFF14532D)),
              ),
            )
          else if (state.integrations.errorMessage != null &&
              integrationsList.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Center(
                child: Column(
                  children: [
                    Text(
                      state.integrations.errorMessage!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFFDC2626),
                      ),
                    ),
                    const SizedBox(height: 10),
                    OutlinedButton.icon(
                      onPressed: () => notifier.refreshIntegrations(),
                      icon: const Icon(LucideIcons.refreshCw, size: 14),
                      label: Text(_l10n?.actionRetry ?? 'Retry'),
                    ),
                  ],
                ),
              ),
            )
          else if (integrationsList.isEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 22, horizontal: 16),
              decoration: BoxDecoration(
                color: const Color(0xFFF4F6F8),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    LucideIcons.store,
                    size: 26,
                    color: Color(0xFF94A3B8),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    _l10n?.purchaseNoStoresLinked ??
                        'No stores linked yet. Tap Link Store to connect.',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF475569),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            )
          else
            ...integrationsList.map((item) {
              final isPending = item.isPending;
              final isRejected = item.status.trim().toLowerCase() == 'rejected';
              final isResponding =
                  state.respondingIntegrationIds.contains(item.id);
              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: theme.isDark
                      ? theme.secondarySurface
                      : const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: theme.border),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.name,
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w700,
                              color: theme.primaryText,
                            ),
                          ),
                          if (item.subtitle != null) ...[
                            const SizedBox(height: 2),
                            Text(
                              item.subtitle!,
                              style: TextStyle(
                                fontSize: 11.5,
                                color: theme.secondaryText,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    if (isPending) ...[
                      ElevatedButton(
                        onPressed: isResponding
                            ? null
                            : () => _respondToIntegration(
                                accountKey,
                                item,
                                'accept',
                              ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF16A34A),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: isResponding
                            ? const SizedBox(
                                width: 12,
                                height: 12,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : Text(
                                _l10n?.purchaseAccept ?? 'Accept',
                                style: const TextStyle(fontSize: 11.5),
                              ),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: isResponding
                            ? null
                            : () => _respondToIntegration(
                                accountKey,
                                item,
                                'reject',
                              ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFEF4444),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Text(
                          _l10n?.purchaseReject ?? 'Reject',
                          style: const TextStyle(fontSize: 11.5),
                        ),
                      ),
                    ] else
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: isRejected
                              ? const Color(0xFFFEE2E2)
                              : const Color(0xFFDCFCE7),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          _localizedIntegrationStatus(item.status),
                          style: TextStyle(
                            fontSize: 10.5,
                            fontWeight: FontWeight.w700,
                            color: isRejected
                                ? const Color(0xFFDC2626)
                                : const Color(0xFF15803D),
                          ),
                        ),
                      ),
                  ],
                ),
              );
            }),
        ],
      ),
    );

    final wallet = state.wallet.data;
    final stats = state.loyaltyStats.data;
    final availablePoints = wallet?.pointsBalance ?? stats?.availablePoints;
    final earnedPoints = stats?.lifetimeEarned ?? wallet?.totalEarned;
    final redeemedPoints = stats?.totalRedeemed ?? wallet?.totalRedeemed;

    final walletCard = Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.isDark ? theme.cardSurface : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                LucideIcons.star,
                size: 18,
                color: theme.isDark
                    ? theme.primaryGreen
                    : const Color(0xFF14532D),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  _l10n?.purchaseLoyaltyPoints ?? 'Loyalty Points',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: theme.primaryText,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          if (state.wallet.isLoading &&
              wallet == null &&
              state.loyaltyStats.isLoading &&
              stats == null)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 28),
              child: Center(
                child: CircularProgressIndicator(color: Color(0xFF14532D)),
              ),
            )
          else
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: theme.isDark
                    ? theme.secondarySurface
                    : const Color(0xFFEBF7F0),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: theme.isDark
                      ? theme.border
                      : const Color(0xFFD1FAE5),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _l10n?.purchaseAvailableBalanceUpper ??
                                  'AVAILABLE BALANCE',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: theme.isDark
                                    ? theme.primaryGreen
                                    : const Color(0xFF15803D),
                                letterSpacing: 0.4,
                              ),
                            ),
                            const SizedBox(height: 6),
                            FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: Alignment.centerLeft,
                              child: Text(
                                _l10n?.purchasePointsValue(
                                      availablePoints == null
                                          ? '0'
                                          : _formatCommaInt(availablePoints),
                                    ) ??
                                    (availablePoints == null
                                        ? '0 pts'
                                        : '${_formatCommaInt(availablePoints)} pts'),
                                style: TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.w800,
                                  color: theme.primaryText,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: theme.isDark
                              ? theme.primaryGreen.withValues(alpha: 0.16)
                              : const Color(0xFFDDF3E6),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        alignment: Alignment.center,
                        child: Icon(
                          LucideIcons.wallet,
                          size: 20,
                          color: theme.isDark
                              ? theme.primaryGreen
                              : const Color(0xFF15803D),
                        ),
                      ),
                    ],
                  ),
                  if (earnedPoints != null && redeemedPoints != null) ...[
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: theme.isDark
                                  ? theme.cardSurface
                                  : Colors.white.withValues(alpha: 0.7),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: theme.isDark
                                    ? theme.border
                                    : const Color(0xFFD1FAE5),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _l10n?.purchaseLifetimeEarnedUpper ??
                                      'LIFETIME EARNED',
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    color: theme.isDark
                                        ? theme.primaryGreen
                                        : const Color(0xFF15803D),
                                    letterSpacing: 0.3,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  _l10n?.purchasePointsValue(
                                        _formatCommaInt(earnedPoints),
                                      ) ??
                                      '${_formatCommaInt(earnedPoints)} pts',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w800,
                                    color: theme.primaryText,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: theme.isDark
                                  ? theme.cardSurface
                                  : Colors.white.withValues(alpha: 0.7),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: theme.isDark
                                    ? theme.border
                                    : const Color(0xFFD1FAE5),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _l10n?.purchaseTotalRedeemedUpper ??
                                      'TOTAL REDEEMED',
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    color: theme.isDark
                                        ? const Color(0xFFFBBF24)
                                        : const Color(0xFFB45309),
                                    letterSpacing: 0.3,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  _l10n?.purchasePointsValue(
                                        _formatCommaInt(redeemedPoints),
                                      ) ??
                                      '${_formatCommaInt(redeemedPoints)} pts',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w800,
                                    color: theme.primaryText,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
        ],
      ),
    );

    if (isMobile) {
      return Column(
        children: [
          integrationsCard,
          const SizedBox(height: 16),
          walletCard,
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: integrationsCard),
        const SizedBox(width: 18),
        Expanded(child: walletCard),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // 3. 4-Tab Bar
  // ---------------------------------------------------------------------------
  Widget _buildTabBar(PurchaseDetailsState state) {
    final tabs = [
      (
        icon: LucideIcons.store,
        label: _l10n?.purchaseTabStoreBalances ?? 'Store Points & Balances',
      ),
      (
        icon: LucideIcons.scrollText,
        label: _l10n?.purchaseTabPointLedger ?? 'Point History Ledger',
      ),
      (
        icon: LucideIcons.receipt,
        label: _l10n?.purchaseTabInvoices ?? 'Purchase Invoices',
      ),
      (
        icon: LucideIcons.shieldCheck,
        label: _l10n?.purchaseTabWarranty ?? 'Warranty Products',
      ),
    ];

    final theme = AppColors.of(context);
    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: theme.isDark ? theme.cardSurface : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.border),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(tabs.length, (i) {
            final t = tabs[i];
            final active = i == _activeTabIndex;
            return GestureDetector(
              onTap: () => setState(() => _activeTabIndex = i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 160),
                margin: const EdgeInsets.only(right: 4),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 9,
                ),
                decoration: BoxDecoration(
                  color: active ? const Color(0xFF14532D) : Colors.transparent,
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Row(
                  children: [
                    Icon(
                      t.icon,
                      size: 15,
                      color: active ? Colors.white : theme.secondaryText,
                    ),
                    const SizedBox(width: 7),
                    Text(
                      t.label,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: active ? FontWeight.w600 : FontWeight.w500,
                        color: active ? Colors.white : theme.primaryText,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // 4. Tab 1: Connected Merchants
  // ---------------------------------------------------------------------------
  Widget _buildMerchantsTab(
    double screenWidth,
    PurchaseDetailsState state,
    PurchaseDetailsNotifier notifier,
  ) {
    final merchants = state.merchants.data ?? const <LoyaltyMerchant>[];
    final purchases = state.scopedPurchases;
    final crossAxisCount = screenWidth >= 1150
        ? 3
        : (screenWidth >= 720 ? 2 : 1);

    final theme = AppColors.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              LucideIcons.store,
              size: 18,
              color: theme.isDark
                  ? theme.primaryGreen
                  : const Color(0xFF14532D),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                _l10n?.purchasePointsAcrossStores ??
                    'Points Earned Across Stores',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: theme.primaryText,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 3),
        Text(
          _l10n?.purchasePointsAcrossStoresDesc ??
              'View how many loyalty points you have collected in each CLIKS Business store and their redeemable value.',
          style: TextStyle(fontSize: 12.5, color: theme.secondaryText),
        ),
        const SizedBox(height: 16),
        if (state.merchants.isLoading && merchants.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 48),
            child: Center(
              child: CircularProgressIndicator(color: Color(0xFF14532D)),
            ),
          )
        else if (state.merchants.errorMessage != null && merchants.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFFECACA)),
            ),
            child: Column(
              children: [
                Text(
                  state.merchants.errorMessage!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 13.5,
                    color: Color(0xFFDC2626),
                  ),
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: () => notifier.refreshMerchants(),
                  icon: const Icon(LucideIcons.refreshCw, size: 14),
                  label: Text(_l10n?.actionRetry ?? 'Retry'),
                ),
              ],
            ),
          )
        else if (merchants.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 36),
            decoration: BoxDecoration(
              color: theme.isDark ? theme.cardSurface : Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: theme.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: Icon(
                    LucideIcons.store,
                    size: 36,
                    color: theme.secondaryText,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _l10n?.purchaseNoStoreLoyaltyPoints ??
                      'No Store Loyalty Points Found',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: theme.primaryText,
                  ),
                ),
                const SizedBox(height: 6),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: Text(
                    _l10n?.purchaseNoStoreLoyaltyPointsDesc ??
                        'Whenever you purchase items from any store using CLIKS Business for billing, your loyalty points for that shop will appear here automatically.',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: Color(0xFF64748B),
                      height: 1.4,
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                ElevatedButton(
                  onPressed: () => _showSelectConnectedStoreModal(merchants),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF14532D),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 22,
                      vertical: 13,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    _l10n?.purchaseLinkAStore ?? 'Link A Store',
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
          )
        else
          LayoutBuilder(
            builder: (context, constraints) {
              const spacing = 16.0;
              final cardWidth =
                  (constraints.maxWidth - (spacing * (crossAxisCount - 1))) /
                      crossAxisCount;
              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: merchants.map((m) {
                  final billsCount =
                      purchases.where((p) => p.merchant == m.name).length;
                  return SizedBox(
                    width: cardWidth,
                    child: _buildMerchantCard(m, billsCount),
                  );
                }).toList(),
              );
            },
          ),
      ],
    );
  }

  Widget _buildMerchantCard(LoyaltyMerchant merchant, int billsCount) {
    final initial = merchant.name.isNotEmpty
        ? merchant.name[0].toUpperCase()
        : 'M';

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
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
                child: Text(
                  initial,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF14532D),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      merchant.name,
                      style: const TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF0F172A),
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 3),
                    Text(
                      _l10n?.purchaseMerchantIdLabel(merchant.id) ??
                          'Merchant ID: ${merchant.id}',
                      style: const TextStyle(
                        fontSize: 11.5,
                        color: Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
              ),
              if (merchant.availablePoints != null)
                Text(
                  _l10n?.purchasePointsValue(
                        _formatCommaInt(merchant.availablePoints!),
                      ) ??
                      '${_formatCommaInt(merchant.availablePoints!)} pts',
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF14532D),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () {
                setState(() {
                  _selectedMerchantFilter = merchant.name;
                  _activeTabIndex = 2;
                });
              },
              icon: const Icon(LucideIcons.receipt, size: 14),
              label: Text(
                _l10n?.purchaseViewStoreBills(billsCount) ??
                    'View Store Bills ($billsCount)',
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF15803D),
                backgroundColor: const Color(0xFFF0FDF4),
                side: const BorderSide(color: Color(0xFFBBF7D0)),
                padding: const EdgeInsets.symmetric(vertical: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(9),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // 5. Tab 2: Loyalty Statistics & Purchase Points History
  // ---------------------------------------------------------------------------
  Widget _buildLoyaltyStatsAndLedgerTab(
    bool isMobile,
    PurchaseDetailsState state,
    String accountKey,
  ) {
    final purchases = state.scopedPurchases;
    final stats = state.loyaltyStats.data;
    final wallet = state.wallet.data;
    final availablePoints = stats?.availablePoints ?? wallet?.pointsBalance;
    final earnedPoints = stats?.lifetimeEarned ?? wallet?.totalEarned;
    final redeemedPoints = stats?.totalRedeemed ?? wallet?.totalRedeemed;
    final isStatsLoading =
        state.loyaltyStats.isLoading && state.wallet.isLoading;

    final theme = AppColors.of(context);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.isDark ? theme.cardSurface : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                LucideIcons.history,
                size: 18,
                color: theme.isDark
                    ? theme.primaryGreen
                    : const Color(0xFF14532D),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  _l10n?.purchaseSummaryTitle ??
                      'Loyalty Points & Purchase Summary',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: theme.primaryText,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _statChip(
                _l10n?.purchaseAvailablePoints ?? 'Available Points',
                availablePoints == null
                    ? (isStatsLoading
                          ? (_l10n?.purchaseLoading ?? 'Loading...')
                          : (_l10n?.purchaseUnavailable ?? 'Unavailable'))
                    : (_l10n?.purchasePointsValue(
                            _formatCommaInt(availablePoints),
                          ) ??
                          '${_formatCommaInt(availablePoints)} pts'),
                const Color(0xFF14532D),
              ),
              _statChip(
                _l10n?.purchaseLifetimeEarned ?? 'Lifetime Earned',
                earnedPoints == null
                    ? (isStatsLoading
                          ? (_l10n?.purchaseLoading ?? 'Loading...')
                          : (_l10n?.purchaseUnavailable ?? 'Unavailable'))
                    : (_l10n?.purchasePointsValue(
                            _formatCommaInt(earnedPoints),
                          ) ??
                          '${_formatCommaInt(earnedPoints)} pts'),
                const Color(0xFF16A34A),
              ),
              _statChip(
                _l10n?.purchaseTotalRedeemed ?? 'Total Redeemed',
                redeemedPoints == null
                    ? (isStatsLoading
                          ? (_l10n?.purchaseLoading ?? 'Loading...')
                          : (_l10n?.purchaseUnavailable ?? 'Unavailable'))
                    : (_l10n?.purchasePointsValue(
                            _formatCommaInt(redeemedPoints),
                          ) ??
                          '${_formatCommaInt(redeemedPoints)} pts'),
                const Color(0xFFD97706),
              ),
            ],
          ),
          const SizedBox(height: 18),
          if (state.purchases.isLoading && purchases.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 28),
              child: Center(
                child: CircularProgressIndicator(color: Color(0xFF14532D)),
              ),
            )
          else if (state.purchases.errorMessage != null && purchases.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 28),
              child: Center(
                child: Column(
                  children: [
                    Text(
                      state.purchases.errorMessage!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 13.5,
                        color: Color(0xFFDC2626),
                      ),
                    ),
                    const SizedBox(height: 10),
                    OutlinedButton.icon(
                      onPressed: () => ref
                          .read(
                            purchaseDetailsNotifierProvider(accountKey).notifier,
                          )
                          .refreshPurchases(),
                      icon: const Icon(LucideIcons.refreshCw, size: 14),
                      label: Text(_l10n?.actionRetry ?? 'Retry'),
                    ),
                  ],
                ),
              ),
            )
          else if (purchases.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 28),
              child: Center(
                child: Text(
                  _l10n?.purchasesNoRecords ??
                      'No purchases found for this account.',
                  style: TextStyle(
                    fontSize: 13.5,
                    color: theme.secondaryText,
                  ),
                ),
              ),
            )
          else
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SizedBox(
                width: isMobile ? 680 : 940,
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 11,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: _HeaderCell(_l10n?.incomeColDate ?? 'DATE'),
                          ),
                          Expanded(
                            flex: 3,
                            child: _HeaderCell(
                              _l10n?.purchaseColMerchant ?? 'MERCHANT',
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: _HeaderCell(
                              _l10n?.purchaseColPointsEarned ?? 'POINTS EARNED',
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Align(
                              alignment: Alignment.centerRight,
                              child: _HeaderCell(
                                _l10n?.purchaseColInvoiceRef ?? 'INVOICE REF',
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Divider(height: 1, color: Color(0xFFE2E8F0)),
                    ...purchases.map(
                      (p) => Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 12,
                        ),
                        decoration: const BoxDecoration(
                          border: Border(
                            bottom: BorderSide(color: Color(0xFFF1F5F9)),
                          ),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 2,
                              child: Text(
                                _formatDate(p.date),
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  color: Color(0xFF475569),
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 3,
                              child: Text(
                                p.merchant,
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF0F172A),
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 2,
                              child: Text(
                                '+${_l10n?.purchasePointsValue('${p.pointsEarned}') ?? '${p.pointsEarned} pts'}',
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF7C3AED),
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 2,
                              child: Align(
                                alignment: Alignment.centerRight,
                                child: OutlinedButton(
                                  onPressed: () =>
                                      _openInvoiceDetailsModal(accountKey, p),
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: const Color(0xFF2563EB),
                                    backgroundColor: const Color(0xFFEFF6FF),
                                    side: const BorderSide(
                                      color: Color(0xFFBFDBFE),
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 6,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                  child: Text(
                                    '#${p.id} >',
                                    style: const TextStyle(
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _statChip(String label, String value, Color valueColor) {
    final theme = AppColors.of(context);
    final resolvedValueColor = theme.isDark &&
            (valueColor == const Color(0xFF14532D) ||
                valueColor == const Color(0xFF16A34A))
        ? theme.primaryGreen
        : valueColor;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: theme.isDark ? theme.secondarySurface : const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: theme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(fontSize: 11, color: theme.secondaryText),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: resolvedValueColor,
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // 6. Tab 3: Purchase Invoices
  // ---------------------------------------------------------------------------
  Widget _buildPurchaseInvoicesTab({
    required bool isMobile,
    required String accountKey,
    required PurchaseDetailsState state,
    required PurchaseDetailsNotifier notifier,
    required List<PurchaseAccountOption> accounts,
    required String? selectedFinancialAccountId,
  }) {
    final q = _invoiceSearchController.text.trim().toLowerCase();
    final filtered = state.scopedPurchases.where((p) {
      final matchesStore = _selectedMerchantFilter == 'All Stores' ||
          p.merchant == _selectedMerchantFilter;
      final matchesSearch = q.isEmpty ||
          p.id.toLowerCase().contains(q) ||
          p.merchant.toLowerCase().contains(q);
      return matchesStore && matchesSearch;
    }).toList();

    final merchants = state.merchants.data ?? const <LoyaltyMerchant>[];

    final selectedAccountLabel = selectedFinancialAccountId == null
        ? (_l10n?.incomeAllAccounts ?? 'All accounts')
        : (accounts
                  .where((a) => a.id == selectedFinancialAccountId)
                  .map((a) => a.name)
                  .firstOrNull ??
              (_l10n?.purchaseAccountLabel(selectedFinancialAccountId) ??
                  'Account #$selectedFinancialAccountId'));

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 12,
            runSpacing: 12,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        LucideIcons.receipt,
                        size: 18,
                        color: Color(0xFF14532D),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        _selectedMerchantFilter == 'All Stores'
                            ? (_l10n?.purchaseAllStoreInvoices(
                                    filtered.length,
                                  ) ??
                                  'All Store Invoices (${filtered.length})')
                            : (_l10n?.purchaseStoreInvoices(
                                    _selectedMerchantFilter,
                                    filtered.length,
                                  ) ??
                                  '$_selectedMerchantFilter Invoices (${filtered.length})'),
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(
                    _l10n?.purchaseInvoicesSubtitle ??
                        'Showing digital purchase bills returned by the server',
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: Color(0xFF64748B),
                    ),
                  ),
                ],
              ),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  if (accounts.isNotEmpty)
                    PopupMenuButton<String>(
                      onSelected: (val) {
                        final nextId = val == '__all__' ? null : val;
                        ref
                            .read(
                              selectedPurchaseFinancialAccountProvider(
                                accountKey,
                              ).notifier,
                            )
                            .state = nextId;
                        notifier.setFinancialAccount(nextId);
                      },
                      itemBuilder: (_) => [
                        PopupMenuItem<String>(
                          value: '__all__',
                          child: Text(
                            _l10n?.incomeAllAccounts ?? 'All accounts',
                          ),
                        ),
                        ...accounts.map(
                          (a) => PopupMenuItem<String>(
                            value: a.id,
                            child: Text(a.name),
                          ),
                        ),
                      ],
                      child: Container(
                        height: 38,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: const Color(0xFFE2E8F0)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              LucideIcons.wallet,
                              size: 14,
                              color: Color(0xFF475569),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              selectedAccountLabel,
                              style: const TextStyle(fontSize: 12.5),
                            ),
                            const SizedBox(width: 4),
                            const Icon(LucideIcons.chevronDown, size: 14),
                          ],
                        ),
                      ),
                    ),
                  SizedBox(
                    width: isMobile ? 180 : 220,
                    height: 38,
                    child: TextField(
                      controller: _invoiceSearchController,
                      onChanged: (_) => setState(() {}),
                      style: const TextStyle(fontSize: 13),
                      decoration: InputDecoration(
                        hintText:
                            _l10n?.purchaseSearchInvoiceHint ??
                            'Search invoice #...',
                        hintStyle: const TextStyle(
                          fontSize: 12.5,
                          color: Color(0xFF94A3B8),
                        ),
                        prefixIcon: const Icon(
                          LucideIcons.search,
                          size: 15,
                          color: Color(0xFF94A3B8),
                        ),
                        contentPadding: const EdgeInsets.symmetric(vertical: 8),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(
                            color: Color(0xFFE2E8F0),
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(
                            color: Color(0xFFE2E8F0),
                          ),
                        ),
                      ),
                    ),
                  ),
                  OutlinedButton(
                    onPressed: () => _showSelectConnectedStoreModal(merchants),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF0F172A),
                      side: const BorderSide(color: Color(0xFFE2E8F0)),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 11,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text(
                      _selectedMerchantFilter == 'All Stores'
                          ? (_l10n?.purchaseFilterByShop ?? 'Filter by Shop')
                          : _selectedMerchantFilter,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (state.purchases.isLoading && filtered.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 48),
              child: Center(
                child: CircularProgressIndicator(color: Color(0xFF14532D)),
              ),
            )
          else if (state.purchases.errorMessage != null && filtered.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 48),
              child: Center(
                child: Column(
                  children: [
                    Text(
                      state.purchases.errorMessage!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFFDC2626),
                      ),
                    ),
                    const SizedBox(height: 10),
                    OutlinedButton.icon(
                      onPressed: () => notifier.refreshPurchases(),
                      icon: const Icon(LucideIcons.refreshCw, size: 14),
                      label: Text(_l10n?.actionRetry ?? 'Retry'),
                    ),
                  ],
                ),
              ),
            )
          else if (filtered.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 48),
              child: Center(
                child: Text(
                  _l10n?.purchasesNoRecords ??
                      'No purchases found for this account.',
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF64748B),
                  ),
                ),
              ),
            )
          else
            ...filtered.map(
              (inv) => Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: const Color(0xFFECFDF5),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          alignment: Alignment.center,
                          child: const Icon(
                            LucideIcons.receipt,
                            size: 16,
                            color: Color(0xFF15803D),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Wrap(
                                spacing: 8,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  Text(
                                    '#${inv.id}',
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w800,
                                      color: Color(0xFF0F172A),
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFF1F5F9),
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Text(
                                      inv.merchant,
                                      style: const TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFF475569),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 2),
                              Text(
                                _formatDate(inv.date),
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF64748B),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              '₹${_formatCommaDouble(inv.amount)}',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF16A34A),
                              ),
                            ),
                            const SizedBox(height: 3),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 7,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFDCFCE7),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                _localizedPurchaseStatus(inv.status),
                                style: const TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF15803D),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Divider(height: 1, color: Color(0xFFF1F5F9)),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: Wrap(
                            spacing: 20,
                            runSpacing: 8,
                            children: [
                              if (inv.gstAmount != null)
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      _l10n?.purchaseGstTaxUpper ?? 'GST TAX',
                                      style: const TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w700,
                                        color: Color(0xFF64748B),
                                      ),
                                    ),
                                    Text(
                                      '₹${_formatCommaDouble(inv.gstAmount!)}',
                                      style: const TextStyle(
                                        fontSize: 12.5,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFF0F172A),
                                      ),
                                    ),
                                  ],
                                ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    _l10n?.purchaseColPointsEarned ??
                                        'POINTS EARNED',
                                    style: const TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF64748B),
                                    ),
                                  ),
                                  Text(
                                    '+${_l10n?.purchasePointsValue('${inv.pointsEarned}') ?? '${inv.pointsEarned} pts'}',
                                    style: const TextStyle(
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF7C3AED),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 10),
                        OutlinedButton(
                          onPressed: () =>
                              _openInvoiceDetailsModal(accountKey, inv),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: const Color(0xFF2563EB),
                            side: const BorderSide(color: Color(0xFFBFDBFE)),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 8,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text(
                            _l10n?.purchaseViewItems ?? 'View Items >',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // 7. Tab 4: Warranty Products (No backend endpoint in contract)
  // ---------------------------------------------------------------------------
  Widget _buildWarrantyUnavailableTab() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        children: [
          const Icon(
            LucideIcons.shieldAlert,
            size: 32,
            color: Color(0xFF64748B),
          ),
          const SizedBox(height: 10),
          Text(
            _l10n?.purchaseWarrantyUnavailableTitle ??
                'Warranty Tracking Unavailable',
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: Color(0xFF0F172A),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            _l10n?.purchaseWarrantyUnavailableDesc ??
                'No warranty tracking endpoint is defined in the current Books Purchases API contract.',
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 13, color: Color(0xFF64748B)),
          ),
        ],
      ),
    );
  }

  Widget _inlineErrorBox({
    required String message,
    required Future<void> Function() onRetry,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFEF2F2),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFFECACA)),
      ),
      child: Row(
        children: [
          const Icon(
            LucideIcons.circleAlert,
            size: 18,
            color: Color(0xFFDC2626),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(fontSize: 13, color: Color(0xFFDC2626)),
            ),
          ),
          TextButton(
            onPressed: onRetry,
            child: Text(_l10n?.actionRetry ?? 'Retry'),
          ),
        ],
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
    return '$day ${months[date.month - 1]} ${date.year}';
  }

  String _formatCommaInt(int number) {
    final isNeg = number < 0;
    final str = number.abs().toString();
    final formatted = str.replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (m) => '${m[1]},',
    );
    return isNeg ? '-$formatted' : formatted;
  }

  String _formatCommaDouble(double val) {
    if (val == val.roundToDouble()) {
      return _formatCommaInt(val.toInt());
    }
    final parts = val.toStringAsFixed(2).split('.');
    return '${_formatCommaInt(int.parse(parts[0]))}.${parts[1]}';
  }
}

class _InvoiceDetailDialog extends StatefulWidget {
  final PurchaseRecord purchase;
  final Future<PurchaseInvoiceDetail> Function() loadInvoice;
  final String Function(double) formatCommaDouble;

  const _InvoiceDetailDialog({
    required this.purchase,
    required this.loadInvoice,
    required this.formatCommaDouble,
  });

  @override
  State<_InvoiceDetailDialog> createState() => _InvoiceDetailDialogState();
}

class _InvoiceDetailDialogState extends State<_InvoiceDetailDialog> {
  late Future<PurchaseInvoiceDetail> _future;

  @override
  void initState() {
    super.initState();
    _future = widget.loadInvoice();
  }

  void _retry() {
    setState(() {
      _future = widget.loadInvoice();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 480),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: FutureBuilder<PurchaseInvoiceDetail>(
            future: _future,
            builder: (context, snapshot) {
              return Column(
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
                          LucideIcons.receipt,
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
                              Localizations.of<AppLocalizations>(
                                    context,
                                    AppLocalizations,
                                  )?.purchaseInvoiceNumber(
                                    widget.purchase.id,
                                  ) ??
                                  'Invoice #${widget.purchase.id}',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF0F172A),
                              ),
                            ),
                            Text(
                              widget.purchase.merchant,
                              style: const TextStyle(
                                fontSize: 12,
                                color: Color(0xFF64748B),
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(LucideIcons.x, size: 18),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Divider(height: 1, color: Color(0xFFE2E8F0)),
                  const SizedBox(height: 14),
                  if (snapshot.connectionState == ConnectionState.waiting)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 28),
                      child: Center(
                        child: CircularProgressIndicator(
                          color: Color(0xFF14532D),
                        ),
                      ),
                    )
                  else if (snapshot.hasError)
                    Column(
                      children: [
                        Text(
                          snapshot.error is ApiException
                              ? (snapshot.error as ApiException).message
                              : (Localizations.of<AppLocalizations>(
                                      context,
                                      AppLocalizations,
                                    )?.purchaseUnableLoadInvoice ??
                                    'Unable to load invoice details.'),
                          style: const TextStyle(
                            fontSize: 13,
                            color: Color(0xFFDC2626),
                          ),
                        ),
                        const SizedBox(height: 10),
                        OutlinedButton(
                          onPressed: _retry,
                          child: Text(
                            Localizations.of<AppLocalizations>(
                                  context,
                                  AppLocalizations,
                                )?.actionRetry ??
                                'Retry',
                          ),
                        ),
                      ],
                    )
                  else if (snapshot.hasData) ...[
                    if (snapshot.data!.items.isEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        child: Text(
                          Localizations.of<AppLocalizations>(
                                context,
                                AppLocalizations,
                              )?.purchaseNoLineItems ??
                              'No line items available for this invoice.',
                          style: const TextStyle(
                            fontSize: 13,
                            color: Color(0xFF64748B),
                          ),
                        ),
                      )
                    else
                      ...snapshot.data!.items.map(
                        (item) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.name,
                                      style: const TextStyle(
                                        fontSize: 13.5,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFF0F172A),
                                      ),
                                    ),
                                    Text(
                                      Localizations.of<AppLocalizations>(
                                            context,
                                            AppLocalizations,
                                          )?.purchaseQtyRate(
                                            '${item.quantity}',
                                            widget.formatCommaDouble(
                                              item.price,
                                            ),
                                          ) ??
                                          'Qty: ${item.quantity} × ₹${widget.formatCommaDouble(item.price)}',
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: Color(0xFF64748B),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                '₹${widget.formatCommaDouble(item.total)}',
                                style: const TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF0F172A),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    const SizedBox(height: 8),
                    const Divider(height: 1, color: Color(0xFFE2E8F0)),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          Localizations.of<AppLocalizations>(
                                context,
                                AppLocalizations,
                              )?.purchaseGrandTotal ??
                              'Grand Total',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF0F172A),
                          ),
                        ),
                        Text(
                          '₹${widget.formatCommaDouble(snapshot.data!.grandTotal)}',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF16A34A),
                          ),
                        ),
                      ],
                    ),
                  ],
                  const SizedBox(height: 18),
                  Align(
                    alignment: Alignment.centerRight,
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(context),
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
                              context,
                              AppLocalizations,
                            )?.actionClose ??
                            'Close',
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _HeaderCell extends StatelessWidget {
  final String text;
  const _HeaderCell(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        color: Color(0xFF64748B),
        letterSpacing: 0.4,
      ),
    );
  }
}
