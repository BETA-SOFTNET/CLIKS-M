import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../core/localization/l10n_ext.dart';
import '../../../core/theme/app_colors.dart';
import '../../../widgets/app_ui_kit.dart';
import '../models/segregation_models.dart';
import '../models/transaction_models.dart';
import '../providers/segregation_providers.dart';
import '../providers/transaction_providers.dart';
import 'setup_target_wallet_dialog.dart';

class SegregationPage extends ConsumerStatefulWidget {
  const SegregationPage({super.key});

  @override
  ConsumerState<SegregationPage> createState() => _SegregationPageState();
}

class _SegregationPageState extends ConsumerState<SegregationPage> {
  AppLocalizations? get _l10n =>
      Localizations.of<AppLocalizations>(context, AppLocalizations);

  String _searchQuery = '';
  bool _searchOpen = false;
  String _selectedFilter = 'all'; // 'all', 'growing', 'met', 'claimed'
  final Set<int> _busyWalletIds = <int>{};
  final Set<int> _claimedWalletIds = <int>{};

  @override
  void initState() {
    super.initState();
  }

  bool _isClaimed(GoalWallet w) =>
      w.isClaimed || _claimedWalletIds.contains(w.id);

  void _resetForContextSwitch() {
    setState(() {
      _searchQuery = '';
      _searchOpen = false;
      _selectedFilter = 'all';
      _busyWalletIds.clear();
    });
  }

  Future<void> _showSetupWallet() async {
    final accountCtx = ref.read(transactionAccountContextProvider);
    if (!accountCtx.isAccountSelected) {
      AppSnackbar.show(
        context,
        _l10n?.peopleSelectAccountFirst ?? 'Select an account first.',
        type: SnackType.warning,
      );
      return;
    }

    final created = await showDialog<GoalWallet>(
      context: context,
      barrierColor: const Color(0x66064E3B),
      builder: (_) => const SetupTargetWalletDialog(),
    );
    if (created != null && mounted) {
      AppSnackbar.show(
        context,
        _l10n?.segWalletCreated(created.name) ??
            "Wallet '${created.name}' created.",
        type: SnackType.success,
      );
    }
  }

  Future<void> _openFundSegregationDialog(GoalWallet wallet) async {
    final accountKey = ref
        .read(transactionAccountContextProvider)
        .userAccountKey;
    final navigator = Navigator.of(context, rootNavigator: true);
    final route = DialogRoute<bool>(
      context: context,
      builder: (_) => _FundSegregationDialog(
        wallet: wallet,
        accountKey: accountKey,
        ref: ref,
      ),
    );
    final ok = await navigator.push(route);
    await route.completed;
    if (ok == true && mounted) {
      AppSnackbar.show(
        context,
        _l10n?.segFundsAddedTo(wallet.name) ?? 'Funds added to ${wallet.name}.',
        type: SnackType.success,
      );
    }
  }

  Future<void> _claimGoal(GoalWallet wallet) async {
    if (_busyWalletIds.contains(wallet.id)) return;
    if (wallet.currentAmountPaise <= 0) {
      AppSnackbar.show(
        context,
        _l10n?.segNoAllocatedFunds ?? 'No allocated funds to claim.',
        type: SnackType.warning,
      );
      return;
    }
    final accountKey = ref
        .read(transactionAccountContextProvider)
        .userAccountKey;
    final formattedAmt = MoneyAmount.formatRupees(
      wallet.currentAmountPaise,
      withSpace: false,
    );
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        title: Text(_l10n?.segClaimGoalTitle ?? 'Claim Goal Funds?'),
        content: Text(
          _l10n?.segClaimGoalConfirm(formattedAmt, wallet.name) ??
              'Claim $formattedAmt from "${wallet.name}" back to your standard balance?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogCtx).pop(false),
            child: Text(_l10n?.actionCancel ?? 'Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(dialogCtx).pop(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFC25E00),
              foregroundColor: Colors.white,
            ),
            child: Text(_l10n?.segClaimGoalBtn ?? 'Claim Goal!'),
          ),
        ],
      ),
    );
    if (!mounted ||
        confirmed != true ||
        ref.read(transactionAccountContextProvider).userAccountKey !=
            accountKey) {
      return;
    }

    setState(() => _busyWalletIds.add(wallet.id));
    try {
      await ref.read(segregationMutationProvider).claimWallet(wallet.id);
      if (mounted) {
        setState(() => _claimedWalletIds.add(wallet.id));
        AppSnackbar.show(
          context,
          _l10n?.segClaimedFromSuccess(formattedAmt, wallet.name) ??
              'Claimed $formattedAmt from ${wallet.name}.',
          type: SnackType.success,
        );
      }
    } on SegregationMutationException catch (e) {
      if (mounted) {
        AppSnackbar.show(context, e.message, type: SnackType.error);
      }
    } catch (_) {
      if (mounted) {
        AppSnackbar.show(
          context,
          _l10n?.segClaimGoalFailed ?? 'Failed to claim goal. Please try again.',
          type: SnackType.error,
        );
      }
    } finally {
      if (mounted) setState(() => _busyWalletIds.remove(wallet.id));
    }
  }

  Future<void> _openEditWalletDialog(GoalWallet wallet) async {
    final accountKey = ref
        .read(transactionAccountContextProvider)
        .userAccountKey;
    final navigator = Navigator.of(context, rootNavigator: true);
    final route = DialogRoute<bool>(
      context: context,
      builder: (_) => _EditWalletDialog(
        wallet: wallet,
        accountKey: accountKey,
        ref: ref,
      ),
    );
    final ok = await navigator.push(route);
    await route.completed;
    if (ok == true && mounted) {
      AppSnackbar.show(
        context,
        _l10n?.segWalletUpdated ?? 'Wallet updated.',
        type: SnackType.success,
      );
    }
  }

  String _formatLedgerTimestamp(String raw) {
    final dt = DateTime.tryParse(raw);
    if (dt == null) return raw.isEmpty ? (_l10n?.segRecorded ?? 'Recorded') : raw;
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
    final local = dt.toLocal();
    final h12 = local.hour % 12 == 0 ? 12 : local.hour % 12;
    final amPm = local.hour >= 12 ? 'PM' : 'AM';
    final min = local.minute.toString().padLeft(2, '0');
    return '${months[local.month - 1]} ${local.day.toString().padLeft(2, '0')}, ${local.year}, ${h12.toString().padLeft(2, '0')}:$min $amPm';
  }

  void _showWalletHistoryDialog(GoalWallet wallet) {
    final detailFuture = ref
        .read(segregationRepositoryProvider)
        .fetchWalletDetail(wallet.id);

    final dialogTheme = AppColors.of(context);
    showDialog<void>(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor:
            dialogTheme.isDark ? dialogTheme.cardSurface : Colors.white,
        insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: 420,
            maxHeight: MediaQuery.sizeOf(ctx).height * 0.82,
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: FutureBuilder<GoalWallet>(
              future: detailFuture,
              builder: (context, snapshot) {
                final resolvedWallet = snapshot.data ?? wallet;
                final entries = resolvedWallet.history.isNotEmpty
                    ? resolvedWallet.history
                    : (snapshot.connectionState == ConnectionState.done &&
                              resolvedWallet.currentAmountPaise > 0
                          ? [
                              GoalAllocationEntry(
                                amountPaise: resolvedWallet.currentAmountPaise,
                                type: 'IN / CREDIT',
                                dateLabel: _formatLedgerTimestamp(
                                  resolvedWallet.targetDate ?? '',
                                ),
                              ),
                            ]
                          : const <GoalAllocationEntry>[]);

                return Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          LucideIcons.history,
                          size: 18,
                          color: Color(0xFF14532D),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            _l10n?.segAllocationLedger ?? 'Allocation Ledger',
                            style: const TextStyle(
                              fontSize: 16.5,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF14532D),
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: () => Navigator.of(ctx).pop(),
                          borderRadius: BorderRadius.circular(8),
                          child: Container(
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              color: const Color(0xFFF1F5F9),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(
                              LucideIcons.x,
                              size: 15,
                              color: Color(0xFF64748B),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _l10n?.segSelectedWalletUpper ?? 'SELECTED WALLET',
                            style: const TextStyle(
                              fontSize: 9.5,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.4,
                              color: Color(0xFF64748B),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            resolvedWallet.name,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF0F172A),
                            ),
                          ),
                          const Divider(height: 18, color: Color(0xFFE2E8F0)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                _l10n?.segTotalIsolated ?? 'Total Isolated',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF64748B),
                                ),
                              ),
                              Text(
                                MoneyAmount.formatRupees(
                                  resolvedWallet.currentAmountPaise,
                                  withSpace: false,
                                ),
                                style: const TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF16A34A),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      _l10n?.segAllocationHistoryUpper ?? 'ALLOCATION HISTORY',
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.5,
                        color: Color(0xFF64748B),
                      ),
                    ),
                    const SizedBox(height: 10),
                    if (snapshot.connectionState == ConnectionState.waiting)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 24),
                        child: Center(
                          child: SizedBox(
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.2,
                              color: Color(0xFF14532D),
                            ),
                          ),
                        ),
                      )
                    else if (snapshot.hasError && entries.isEmpty)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 18,
                        ),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFEF2F2),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: const Color(0xFFFECACA)),
                        ),
                        child: Text(
                          _l10n?.segUnableLoadHistory ??
                              'Unable to load allocation history.',
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFFB91C1C),
                          ),
                        ),
                      )
                    else if (entries.isEmpty)
                      Container(
                        padding: const EdgeInsets.symmetric(vertical: 22),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: const Color(0xFFF8FAFC),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: const Color(0xFFE2E8F0)),
                        ),
                        child: Text(
                          _l10n?.segNoAllocationsYet ??
                              'No allocations recorded yet.',
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xFF64748B),
                          ),
                        ),
                      )
                    else
                      Flexible(
                        child: ListView.separated(
                          shrinkWrap: true,
                          itemCount: entries.length,
                          separatorBuilder: (_, _) => const SizedBox(height: 8),
                          itemBuilder: (_, index) {
                            final item = entries[index];
                            final isCredit =
                                !item.type.contains('DEBIT') &&
                                !item.type.contains('OUT');
                            return Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 12,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: const Color(0xFFE2E8F0),
                                ),
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Icon(
                                              Icons.diamond,
                                              size: 10,
                                              color: isCredit
                                                  ? const Color(0xFF2563EB)
                                                  : const Color(0xFFDC2626),
                                            ),
                                            const SizedBox(width: 5),
                                            Text(
                                              item.type,
                                              style: TextStyle(
                                                fontSize: 10.5,
                                                fontWeight: FontWeight.w800,
                                                color: isCredit
                                                    ? const Color(0xFF16A34A)
                                                    : const Color(0xFFDC2626),
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          _formatLedgerTimestamp(
                                            item.dateLabel,
                                          ),
                                          style: const TextStyle(
                                            fontSize: 11,
                                            color: Color(0xFF64748B),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Text(
                                    '${isCredit ? '+' : '-'} ${MoneyAmount.formatRupees(item.amountPaise, withSpace: false)}',
                                    style: TextStyle(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w800,
                                      color: isCredit
                                          ? const Color(0xFF0F172A)
                                          : const Color(0xFFDC2626),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _deleteWallet(GoalWallet wallet) async {
    if (_busyWalletIds.contains(wallet.id)) return;
    final accountKey = ref
        .read(transactionAccountContextProvider)
        .userAccountKey;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(_l10n?.segDeleteWalletTitle ?? 'Delete goal wallet?'),
        content: Text(
          _l10n?.segDeleteWalletConfirm(wallet.name) ??
              'Delete "${wallet.name}"? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(_l10n?.actionCancel ?? 'Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(_l10n?.actionDelete ?? 'Delete'),
          ),
        ],
      ),
    );
    if (!mounted ||
        confirmed != true ||
        _busyWalletIds.contains(wallet.id) ||
        ref.read(transactionAccountContextProvider).userAccountKey !=
            accountKey) {
      return;
    }
    setState(() => _busyWalletIds.add(wallet.id));
    try {
      await ref.read(segregationMutationProvider).deleteWallet(wallet.id);
      if (mounted) {
        AppSnackbar.show(
          context,
          _l10n?.segWalletDeleted(wallet.name) ??
              "Wallet '${wallet.name}' deleted.",
          type: SnackType.info,
        );
      }
    } on SegregationMutationException catch (e) {
      if (mounted) {
        AppSnackbar.show(context, e.message, type: SnackType.error);
      }
    } catch (_) {
      if (mounted) {
        AppSnackbar.show(
          context,
          _l10n?.segFailedDeleteWallet ?? 'Failed to delete wallet.',
          type: SnackType.error,
        );
      }
    } finally {
      if (mounted) {
        setState(() => _busyWalletIds.remove(wallet.id));
      }
    }
  }

  List<GoalWallet> _applyFilters(List<GoalWallet> wallets) {
    return wallets.where((w) {
      final matchesFilter = switch (_selectedFilter) {
        'growing' => !w.isTargetMet && !_isClaimed(w),
        'met' => w.isTargetMet && !_isClaimed(w),
        'claimed' => _isClaimed(w),
        _ => true,
      };
      final q = _searchQuery.toLowerCase();
      final matchesSearch =
          q.isEmpty ||
          w.name.toLowerCase().contains(q) ||
          (w.notes ?? '').toLowerCase().contains(q);
      return matchesFilter && matchesSearch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<TransactionAccountContext>(transactionAccountContextProvider, (
      prev,
      next,
    ) {
      if (prev?.userAccountKey != next.userAccountKey ||
          prev?.isAccountSelected != next.isAccountSelected) {
        _resetForContextSwitch();
      }
    });

    final accountCtx = ref.watch(transactionAccountContextProvider);
    final walletsState = ref.watch(goalWalletsProvider);

    final theme = AppColors.of(context);
    return Scaffold(
      backgroundColor: theme.isDark
          ? theme.background
          : const Color(0xFFF7FAF8),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth < 760;
          final availableWidth = constraints.maxWidth - (isMobile ? 32 : 48);

          if (!accountCtx.isAccountSelected) {
            return SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.fromLTRB(
                isMobile ? 16 : 24,
                isMobile ? 16 : 24,
                isMobile ? 16 : 24,
                isMobile ? 112 : 24,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildPageHeader(isMobile, hasAccount: false),
                  const SizedBox(height: 20),
                  _buildSelectAccountCard(),
                ],
              ),
            );
          }

          final filtered = _applyFilters(walletsState.wallets);

          return SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.fromLTRB(
              isMobile ? 16 : 24,
              isMobile ? 14 : 20,
              isMobile ? 16 : 24,
              isMobile ? 112 : 32,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (isMobile) ...[
                  _buildSegregationEngineBanner(
                    isMobile: true,
                    state: walletsState,
                  ),
                  const SizedBox(height: 12),
                  _buildPageHeader(true, hasAccount: true),
                ] else
                  _buildPageHeader(false, hasAccount: true),
                if (_searchOpen) ...[
                  const SizedBox(height: 12),
                  TextField(
                    autofocus: true,
                    onChanged: (value) =>
                        setState(() => _searchQuery = value.trim()),
                    style: TextStyle(fontSize: 13, color: theme.primaryText),
                    decoration: InputDecoration(
                      hintText:
                          _l10n?.segSearchWalletsHint ??
                          'Search purpose wallets',
                      hintStyle: TextStyle(
                        fontSize: 12.5,
                        color: theme.secondaryText,
                      ),
                      prefixIcon: Icon(
                        LucideIcons.search,
                        size: 16,
                        color: theme.secondaryText,
                      ),
                      filled: true,
                      fillColor:
                          theme.isDark ? theme.cardSurface : Colors.white,
                      isDense: true,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 11,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: theme.border),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: theme.border),
                      ),
                    ),
                  ),
                ],
                if (!isMobile) ...[
                  const SizedBox(height: 20),
                  _buildSummaryGrid(availableWidth, walletsState),
                  const SizedBox(height: 20),
                ] else
                  const SizedBox(height: 12),
                _buildFilterBar(walletsState.wallets),
                const SizedBox(height: 16),
                if (walletsState.status == SegregationDataStatus.loading)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 64),
                    child: Center(
                      child: CircularProgressIndicator(
                        color: Color(0xFF17633D),
                      ),
                    ),
                  )
                else if (walletsState.status == SegregationDataStatus.error)
                  _buildErrorCard(
                    walletsState.errorMessage ??
                        (_l10n?.segFailedLoadWallets ??
                            'Failed to load segregated wallets.'),
                  )
                else if (filtered.isEmpty)
                  _buildEmptyStateCard(
                    isMobile,
                    hasAnyWallets: walletsState.wallets.isNotEmpty,
                  )
                else
                  _buildWalletCardsSection(isMobile, filtered),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildPageHeader(bool isMobile, {required bool hasAccount}) {
    final heading = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: const Color(0xFF17633D),
                borderRadius: BorderRadius.circular(11),
              ),
              child: const Icon(
                LucideIcons.target,
                color: Colors.white,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Flexible(
              child: Text(
                _l10n?.segTitle ?? 'Segregation Wallets',
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: isMobile ? 20 : 22,
                  fontWeight: FontWeight.w800,
                  color: AppColors.of(context).isDark
                      ? AppColors.of(context).primaryText
                      : const Color(0xFF07543D),
                  letterSpacing: -0.3,
                ),
              ),
            ),
            const SizedBox(width: 4),
            IconButton(
              tooltip: _searchOpen
                  ? (_l10n?.segCloseWalletSearchTooltip ??
                      'Close wallet search')
                  : (_l10n?.segSearchWalletsTooltip ?? 'Search wallets'),
              onPressed: () => setState(() {
                _searchOpen = !_searchOpen;
                if (!_searchOpen) _searchQuery = '';
              }),
              visualDensity: VisualDensity.compact,
              icon: Icon(
                _searchOpen ? LucideIcons.x : LucideIcons.search,
                color: const Color(0xFF64748B),
                size: 16,
              ),
            ),
          ],
        ),
        if (!isMobile) ...[
          const SizedBox(height: 6),
          Text(
            _l10n?.segSubtitle ??
                'Create target-based wallets to isolate and secure funds for specific business needs.',
            style: const TextStyle(
              fontSize: 12.5,
              height: 1.4,
              color: Color(0xFF64748B),
            ),
          ),
        ],
      ],
    );
    final button = ElevatedButton.icon(
      onPressed: hasAccount ? _showSetupWallet : null,
      icon: const Icon(LucideIcons.plus, size: 15),
      label: Text(
        _l10n?.segSetupPurposeWallet ?? 'Setup Purpose Wallet',
        style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF17633D),
        foregroundColor: Colors.white,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
    if (isMobile) {
      final theme = AppColors.of(context);
      return Row(
        children: [
          Expanded(child: button),
          const SizedBox(width: 8),
          Container(
            decoration: BoxDecoration(
              color: theme.isDark ? theme.cardSurface : Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: theme.border),
            ),
            child: IconButton(
              tooltip: _searchOpen
                  ? (_l10n?.segCloseWalletSearchTooltip ??
                      'Close wallet search')
                  : (_l10n?.segSearchWalletsTooltip ?? 'Search wallets'),
              onPressed: () => setState(() {
                _searchOpen = !_searchOpen;
                if (!_searchOpen) _searchQuery = '';
              }),
              visualDensity: VisualDensity.compact,
              icon: Icon(
                _searchOpen ? LucideIcons.x : LucideIcons.search,
                color: theme.secondaryText,
                size: 16,
              ),
            ),
          ),
        ],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(child: heading),
        const SizedBox(width: 16),
        button,
      ],
    );
  }

  Widget _buildSegregationEngineBanner({
    required bool isMobile,
    required GoalWalletsState state,
  }) {
    final isLoading = state.status == SegregationDataStatus.loading;
    final hasError = state.status == SegregationDataStatus.error;
    final wallets = state.wallets;
    final activeWallets = wallets.where((w) => !_isClaimed(w)).toList();
    final savedPaise = activeWallets.fold<int>(
      0,
      (s, w) => s + w.currentAmountPaise,
    );
    final targetPaise = activeWallets.fold<int>(
      0,
      (s, w) => s + w.targetAmountPaise,
    );
    final progress = targetPaise > 0
        ? ((savedPaise / targetPaise).clamp(0.0, 1.0) * 100).round()
        : 0;

    final l = _l10n;
    final tiles = [
      (
        label: l?.segTargetWalletsActive ?? 'Target Wallets Active',
        value: isLoading
            ? '...'
            : hasError
            ? '-'
            : (l?.segWalletsCount(activeWallets.length) ??
                '${activeWallets.length} Wallets'),
        icon: LucideIcons.wallet,
      ),
      (
        label: l?.segTotalIsolatedFunds ?? 'Total Isolated Funds',
        value: isLoading
            ? '...'
            : hasError
            ? '-'
            : MoneyAmount.formatRupees(savedPaise, withSpace: false),
        icon: LucideIcons.shieldCheck,
      ),
      (
        label: l?.segGoalCompletionTarget ?? 'Goal Completion Target',
        value: isLoading
            ? '...'
            : hasError
            ? '-'
            : MoneyAmount.formatRupees(targetPaise, withSpace: false),
        icon: LucideIcons.target,
      ),
      (
        label: l?.segTargetAccomplishment ?? 'Target Accomplishment',
        value: isLoading
            ? '...'
            : hasError
            ? '-'
            : '$progress%',
        icon: LucideIcons.trendingUp,
      ),
    ];

    Widget buildTile(({String label, String value, IconData icon}) tile) {
      return Expanded(
        child: Container(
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
        ),
      );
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
                    LucideIcons.shieldCheck,
                    size: 13,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    _l10n?.segEngineBannerUpper ?? 'PURPOSE WALLETS & RESERVES',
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
                        _l10n?.segTreasuryActiveUpper ?? 'TREASURY ACTIVE',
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
                buildTile(tiles[i]),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryGrid(double availableWidth, GoalWalletsState state) {
    final isLoading = state.status == SegregationDataStatus.loading;
    final hasError = state.status == SegregationDataStatus.error;
    final wallets = state.wallets;
    final activeWallets = wallets.where((w) => !_isClaimed(w)).toList();
    final savedPaise = activeWallets.fold<int>(
      0,
      (s, w) => s + w.currentAmountPaise,
    );
    final targetPaise = activeWallets.fold<int>(
      0,
      (s, w) => s + w.targetAmountPaise,
    );
    final progress = targetPaise > 0
        ? ((savedPaise / targetPaise).clamp(0.0, 1.0) * 100).round()
        : 0;

    final l = _l10n;
    final stats = <(String, String, IconData, Color, Color)>[
      (
        l?.segTargetWalletsActiveUpper ?? 'TARGET WALLETS ACTIVE',
        isLoading
            ? '...'
            : hasError
            ? '-'
            : '${activeWallets.length}',
        LucideIcons.target,
        const Color(0xFF17633D),
        const Color(0xFFE8F7EE),
      ),
      (
        l?.segTotalIsolatedFundsUpper ?? 'TOTAL ISOLATED FUNDS',
        isLoading
            ? '...'
            : hasError
            ? '-'
            : MoneyAmount.formatRupees(savedPaise, withSpace: false),
        LucideIcons.indianRupee,
        const Color(0xFF10B981),
        const Color(0xFFDCFCE7),
      ),
      (
        l?.segGoalCompletionTargetUpper ?? 'GOAL COMPLETION TARGET',
        isLoading
            ? '...'
            : hasError
            ? '-'
            : MoneyAmount.formatRupees(targetPaise, withSpace: false),
        LucideIcons.trendingUp,
        const Color(0xFF2563EB),
        const Color(0xFFEFF6FF),
      ),
      (
        l?.segTargetAccomplishmentUpper ?? 'TARGET ACCOMPLISHMENT',
        isLoading
            ? '...'
            : hasError
            ? '-'
            : '$progress%',
        LucideIcons.sparkles,
        const Color(0xFFD97706),
        const Color(0xFFFEF3C7),
      ),
    ];
    final columns = availableWidth >= 900
        ? 4
        : availableWidth >= 340
        ? 2
        : 1;
    final width = (availableWidth - (columns - 1) * 14) / columns;
    final theme = AppColors.of(context);
    return Wrap(
      spacing: 14,
      runSpacing: 12,
      children: stats
          .map(
            (s) => Container(
              width: width,
              constraints: const BoxConstraints(minHeight: 78),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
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
                          s.$1,
                          style: TextStyle(
                            fontSize: 10.5,
                            height: 1.35,
                            letterSpacing: 0.4,
                            fontWeight: FontWeight.w700,
                            color: theme.secondaryText,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          s.$2,
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.w800,
                            color: theme.primaryText,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: theme.isDark
                          ? s.$4.withValues(alpha: 0.16)
                          : s.$5,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(s.$3, size: 18, color: s.$4),
                  ),
                ],
              ),
            ),
          )
          .toList(),
    );
  }

  Widget _buildFilterBar(List<GoalWallet> wallets) {
    final growingCount = wallets
        .where((w) => !w.isTargetMet && !_isClaimed(w))
        .length;
    final metCount = wallets.where((w) => w.isTargetMet && !_isClaimed(w)).length;
    final claimedCount = wallets.where((w) => _isClaimed(w)).length;

    final l = _l10n;
    final filters = [
      {
        'id': 'all',
        'label': l?.segFilterAllContainers ?? 'All Containers',
        'count': wallets.length,
      },
      {
        'id': 'growing',
        'label': l?.segFilterInProgress ?? 'In Progress',
        'count': growingCount,
      },
      {
        'id': 'met',
        'label': l?.segFilterTargetMet ?? 'Target Met',
        'count': metCount,
      },
      {
        'id': 'claimed',
        'label': l?.segFilterClaimed ?? 'Claimed',
        'count': claimedCount,
      },
    ];

    final theme = AppColors.of(context);
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: filters.map((f) {
          final isSelected = _selectedFilter == f['id'];
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: InkWell(
              onTap: () => setState(() => _selectedFilter = f['id'] as String),
              borderRadius: BorderRadius.circular(20),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: isSelected
                      ? const Color(0xFF17633D)
                      : (theme.isDark ? theme.cardSurface : Colors.white),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSelected ? const Color(0xFF17633D) : theme.border,
                  ),
                ),
                child: Text(
                  "${f['label']} [${f['count']}]",
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
                    color: isSelected ? Colors.white : theme.primaryText,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  String _formatWalletTargetText(GoalWallet w) {
    final l = _l10n;
    final raw = (w.targetDate ?? '').trim();
    if (raw.isEmpty) {
      return w.isTargetMet
          ? (l?.segFilterTargetMet ?? 'Target Met')
          : (l?.segFilterInProgress ?? 'In Progress');
    }
    final parsed = DateTime.tryParse(raw);
    if (parsed == null) {
      return w.isTargetMet
          ? (l?.segTargetDateMet(raw) ?? 'Target Date: $raw · Target Met')
          : (l?.segTargetDateLabel(raw) ?? 'Target Date: $raw');
    }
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
    final dateStr = '${months[parsed.month - 1]} ${parsed.day}, ${parsed.year}';
    if (w.isTargetMet) {
      return l?.segTargetDateMet(dateStr) ??
          'Target Date: $dateStr · Target Met';
    }
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final targetDay = DateTime(parsed.year, parsed.month, parsed.day);
    final days = targetDay.difference(today).inDays;
    if (days > 0) {
      return l?.segTargetDateDaysRemaining(dateStr, days) ??
          'Target Date: $dateStr · $days days remaining';
    } else if (days == 0) {
      return l?.segTargetDateDueToday(dateStr) ??
          'Target Date: $dateStr · Due today';
    }
    return l?.segTargetDateLabel(dateStr) ?? 'Target Date: $dateStr';
  }

  String _formatShortTargetDate(GoalWallet w) {
    final raw = (w.targetDate ?? '').trim();
    if (raw.isEmpty) return '';
    final parsed = DateTime.tryParse(raw);
    if (parsed == null) return raw;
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
    return '${months[parsed.month - 1]} ${parsed.day.toString().padLeft(2, '0')}, ${parsed.year}';
  }

  Widget _buildWalletCardsSection(bool isMobile, List<GoalWallet> wallets) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final cardWidth = isMobile
            ? constraints.maxWidth
            : (constraints.maxWidth - 32) / 3 > 280
            ? (constraints.maxWidth - 32) / 3
            : (constraints.maxWidth - 16) / 2;
        return Wrap(
          spacing: 16,
          runSpacing: isMobile ? 10 : 16,
          children: wallets.map((w) {
            final isBusy = _busyWalletIds.contains(w.id);
            final isClaimed = _isClaimed(w);
            final isMet = w.isTargetMet && !isClaimed;
            final isTargetReached = w.isTargetMet || isClaimed;
            final topBarColor = isMet || isClaimed
                ? const Color(0xFF17633D)
                : const Color(0xFFCBD5E1);
            final badgeText = isClaimed
                ? (_l10n?.segBadgeClaimedUpper ?? 'CLAIMED')
                : isMet
                ? (_l10n?.segBadgeTargetMetUpper ?? '🎯 TARGET MET')
                : (_l10n?.segBadgeGrowingUpper ?? '🌱 GROWING');

            if (isMobile) {
              final shortDate = _formatShortTargetDate(w);
              final savedStr = MoneyAmount.formatRupees(
                w.currentAmountPaise,
                withSpace: false,
              );
              final targetStr = MoneyAmount.formatRupees(
                w.targetAmountPaise,
                withSpace: false,
              );

              final theme = AppColors.of(context);
              return Container(
                width: cardWidth,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: theme.isDark ? theme.cardSurface : Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: theme.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            w.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w700,
                              color: theme.primaryText,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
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
                            badgeText,
                            style: const TextStyle(
                              fontSize: 9.5,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF166534),
                            ),
                          ),
                        ),
                        const Spacer(),
                        if (shortDate.isNotEmpty) ...[
                          Text(
                            shortDate,
                            style: const TextStyle(
                              fontSize: 10.5,
                              color: Color(0xFF64748B),
                            ),
                          ),
                          const SizedBox(width: 6),
                        ],
                        InkWell(
                          onTap: () => _showWalletHistoryDialog(w),
                          borderRadius: BorderRadius.circular(6),
                          child: const Padding(
                            padding: EdgeInsets.all(2),
                            child: Icon(
                              LucideIcons.history,
                              size: 14,
                              color: Color(0xFF17633D),
                            ),
                          ),
                        ),
                        PopupMenuButton<String>(
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(
                            minWidth: 24,
                            minHeight: 24,
                          ),
                          icon: const Icon(
                            LucideIcons.ellipsisVertical,
                            size: 14,
                            color: Color(0xFF64748B),
                          ),
                          color: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          onSelected: (action) {
                            if (action == 'edit') {
                              _openEditWalletDialog(w);
                            } else if (action == 'delete' && !isBusy) {
                              _deleteWallet(w);
                            }
                          },
                          itemBuilder: (_) => [
                            PopupMenuItem(
                              value: 'edit',
                              child: Row(
                                children: [
                                  const Icon(
                                    LucideIcons.pencil,
                                    size: 14,
                                    color: Color(0xFF17633D),
                                  ),
                                  const SizedBox(width: 10),
                                  Text(
                                    _l10n?.segEditWallet ?? 'Edit Wallet',
                                    style: const TextStyle(fontSize: 13),
                                  ),
                                ],
                              ),
                            ),
                            PopupMenuItem(
                              value: 'delete',
                              child: Row(
                                children: [
                                  const Icon(
                                    LucideIcons.trash2,
                                    size: 14,
                                    color: Color(0xFFDC2626),
                                  ),
                                  const SizedBox(width: 10),
                                  Text(
                                    _l10n?.actionDelete ?? 'Delete',
                                    style: const TextStyle(
                                      fontSize: 13,
                                      color: Color(0xFFDC2626),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    if ((w.notes ?? '').isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        w.notes!,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 11.5,
                          color: Color(0xFF64748B),
                        ),
                      ),
                    ],
                    const SizedBox(height: 5),
                    Text(
                      _l10n?.segSavedProgress(savedStr, targetStr) ??
                          'Saved: $savedStr / $targetStr',
                      style: const TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(6),
                            child: LinearProgressIndicator(
                              value: w.progressRatio,
                              minHeight: 5,
                              backgroundColor: const Color(0xFFE2E8F0),
                              color: const Color(0xFF17633D),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '${w.progressPercent}%',
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF17633D),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: SizedBox(
                            height: 32,
                            child: ElevatedButton.icon(
                              onPressed: (isBusy || isTargetReached)
                                  ? null
                                  : () => _openFundSegregationDialog(w),
                              icon: const Icon(LucideIcons.plus, size: 13),
                              label: Text(_l10n?.segAddCash ?? 'Add Cash'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFF0FDF4),
                                foregroundColor: const Color(0xFF17633D),
                                disabledBackgroundColor: const Color(
                                  0xFFF7FEF9,
                                ),
                                disabledForegroundColor: const Color(
                                  0xFFCBD5E1,
                                ),
                                side: isTargetReached
                                    ? const BorderSide(
                                        color: Color(0xFFE2F5EA),
                                      )
                                    : BorderSide.none,
                                elevation: 0,
                                padding: EdgeInsets.zero,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                textStyle: const TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: SizedBox(
                            height: 32,
                            child: isMet
                                ? ElevatedButton(
                                    onPressed: isBusy
                                        ? null
                                        : () => _claimGoal(w),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFFC25E00),
                                      foregroundColor: Colors.white,
                                      elevation: 0,
                                      padding: EdgeInsets.zero,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      textStyle: const TextStyle(
                                        fontSize: 11.5,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                    child: Text(
                                      _l10n?.segClaimGoalBtn ?? 'Claim Goal!',
                                    ),
                                  )
                                : OutlinedButton.icon(
                                    onPressed: null,
                                    icon: Icon(
                                      isClaimed
                                          ? LucideIcons.circleCheck
                                          : LucideIcons.lock,
                                      size: isClaimed ? 13 : 12,
                                      color: isClaimed
                                          ? const Color(0xFF16A34A)
                                          : null,
                                    ),
                                    label: Text(
                                      isClaimed
                                          ? (_l10n?.segFilterClaimed ??
                                              'Claimed')
                                          : (_l10n?.segLocked ?? 'Locked'),
                                    ),
                                    style: OutlinedButton.styleFrom(
                                      disabledBackgroundColor: const Color(
                                        0xFFF8FAFC,
                                      ),
                                      disabledForegroundColor: const Color(
                                        0xFF94A3B8,
                                      ),
                                      side: const BorderSide(
                                        color: Color(0xFFE2E8F0),
                                      ),
                                      padding: EdgeInsets.zero,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      textStyle: const TextStyle(
                                        fontSize: 11.5,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            }

            return Container(
              width: cardWidth,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFE5ECE7)),
              ),
              clipBehavior: Clip.antiAlias,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(height: 5, color: topBarColor),
                  Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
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
                                    w.name,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w800,
                                      color: Color(0xFF0F172A),
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 9,
                                      vertical: 3,
                                    ),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFDCFCE7),
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Text(
                                      badgeText,
                                      style: const TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w800,
                                        color: Color(0xFF166534),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              tooltip:
                                  _l10n?.segWalletDetailsTooltip ??
                                  'Wallet Details',
                              onPressed: () => _showWalletHistoryDialog(w),
                              icon: const Icon(
                                LucideIcons.history,
                                size: 16,
                                color: Color(0xFF17633D),
                              ),
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(
                                minWidth: 30,
                                minHeight: 30,
                              ),
                            ),
                            PopupMenuButton<String>(
                              padding: EdgeInsets.zero,
                              icon: const Icon(
                                LucideIcons.ellipsisVertical,
                                size: 16,
                                color: Color(0xFF64748B),
                              ),
                              color: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              onSelected: (action) {
                                if (action == 'edit') {
                                  _openEditWalletDialog(w);
                                } else if (action == 'delete' && !isBusy) {
                                  _deleteWallet(w);
                                }
                              },
                              itemBuilder: (_) => [
                                PopupMenuItem(
                                  value: 'edit',
                                  child: Row(
                                    children: [
                                      const Icon(
                                        LucideIcons.pencil,
                                        size: 14,
                                        color: Color(0xFF17633D),
                                      ),
                                      const SizedBox(width: 10),
                                      Text(
                                        _l10n?.segEditWallet ?? 'Edit Wallet',
                                        style: const TextStyle(fontSize: 13),
                                      ),
                                    ],
                                  ),
                                ),
                                PopupMenuItem(
                                  value: 'delete',
                                  child: Row(
                                    children: [
                                      const Icon(
                                        LucideIcons.trash2,
                                        size: 14,
                                        color: Color(0xFFDC2626),
                                      ),
                                      const SizedBox(width: 10),
                                      Text(
                                        _l10n?.actionDelete ?? 'Delete',
                                        style: const TextStyle(
                                          fontSize: 13,
                                          color: Color(0xFFDC2626),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        if ((w.notes ?? '').isNotEmpty) ...[
                          const SizedBox(height: 10),
                          Text(
                            w.notes!,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 12.5,
                              color: Color(0xFF64748B),
                            ),
                          ),
                        ],
                        const SizedBox(height: 14),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF8FAFC),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    _l10n?.segSavedAllocated ??
                                        'Saved Allocated',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Color(0xFF64748B),
                                    ),
                                  ),
                                  Text(
                                    MoneyAmount.formatRupees(
                                      w.currentAmountPaise,
                                      withSpace: false,
                                    ),
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w800,
                                      color: Color(0xFF0F172A),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    _l10n?.segTargetCeiling ?? 'Target Ceiling',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Color(0xFF64748B),
                                    ),
                                  ),
                                  Text(
                                    MoneyAmount.formatRupees(
                                      w.targetAmountPaise,
                                      withSpace: false,
                                    ),
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w800,
                                      color: Color(0xFF0F172A),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 14),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                _formatWalletTargetText(w),
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF0F172A),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '${w.progressPercent}%',
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF17633D),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: LinearProgressIndicator(
                            value: w.progressRatio,
                            minHeight: 7,
                            backgroundColor: const Color(0xFFE2E8F0),
                            color: const Color(0xFF17633D),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: (isBusy || isTargetReached)
                                    ? null
                                    : () => _openFundSegregationDialog(w),
                                icon: const Icon(LucideIcons.plus, size: 14),
                                label: Text(_l10n?.segAddCash ?? 'Add Cash'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFFECFDF5),
                                  foregroundColor: const Color(0xFF17633D),
                                  disabledBackgroundColor: const Color(
                                    0xFFF7FEF9,
                                  ),
                                  disabledForegroundColor: const Color(
                                    0xFFCBD5E1,
                                  ),
                                  side: isTargetReached
                                      ? const BorderSide(
                                          color: Color(0xFFE2F5EA),
                                        )
                                      : BorderSide.none,
                                  elevation: 0,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 11,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  textStyle: const TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: isMet
                                  ? ElevatedButton(
                                      onPressed: isBusy
                                          ? null
                                          : () => _claimGoal(w),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: const Color(
                                          0xFFC25E00,
                                        ),
                                        foregroundColor: Colors.white,
                                        elevation: 0,
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 11,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                        ),
                                        textStyle: const TextStyle(
                                          fontSize: 12.5,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                      child: Text(
                                      _l10n?.segClaimGoalBtn ?? 'Claim Goal!',
                                    ),
                                    )
                                  : ElevatedButton.icon(
                                      onPressed: null,
                                      icon: Icon(
                                        isClaimed
                                            ? LucideIcons.circleCheck
                                            : LucideIcons.lock,
                                        size: isClaimed ? 14 : 13,
                                        color: isClaimed
                                            ? const Color(0xFF16A34A)
                                            : null,
                                      ),
                                      label: Text(
                                        isClaimed ? 'Claimed' : 'Locked',
                                      ),
                                      style: ElevatedButton.styleFrom(
                                        disabledBackgroundColor: const Color(
                                          0xFFF1F5F9,
                                        ),
                                        disabledForegroundColor: const Color(
                                          0xFF94A3B8,
                                        ),
                                        elevation: 0,
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 11,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                        ),
                                        textStyle: const TextStyle(
                                          fontSize: 12.5,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        );
      },
    );
  }

  Widget _buildEmptyStateCard(bool isMobile, {required bool hasAnyWallets}) {
    final theme = AppColors.of(context);
    return Container(
      width: double.infinity,
      constraints: BoxConstraints(minHeight: isMobile ? 240 : 280),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 32,
        vertical: 44,
      ),
      decoration: BoxDecoration(
        color: theme.isDark ? theme.cardSurface : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.border),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: theme.isDark
                  ? theme.primaryGreen.withValues(alpha: 0.16)
                  : const Color(0xFFE8F7EE),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              LucideIcons.wallet,
              color: theme.isDark
                  ? theme.primaryGreen
                  : const Color(0xFF17633D),
              size: 22,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            hasAnyWallets
                ? (_l10n?.segNoMatchingWallets ?? 'No Matching Wallets')
                : (_l10n?.segNoSegregatedWallets ?? 'No Segregated Wallets'),
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: theme.primaryText,
            ),
          ),
          const SizedBox(height: 8),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Text(
              hasAnyWallets
                  ? (_l10n?.segNoWalletsMatchFilter ??
                      'No segregated wallets match this filter.')
                  : (_l10n?.segEmptyWalletsDesc ??
                      'Setup isolated purpose-driven buckets! For example, reserve money sequentially to buy future equipment, specialized stationery, or tax deposits.'),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12.5,
                height: 1.5,
                color: theme.secondaryText,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorCard(String message) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFFEF2F2),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFFECACA)),
      ),
      child: Column(
        children: [
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 13, color: Color(0xFFB91C1C)),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: () => ref.read(goalWalletsProvider.notifier).refresh(),
            icon: const Icon(LucideIcons.refreshCw, size: 14),
            label: Text(_l10n?.actionRetry ?? 'Retry'),
          ),
        ],
      ),
    );
  }

  Widget _buildSelectAccountCard() {
    final theme = AppColors.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: theme.isDark ? theme.cardSurface : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.border),
      ),
      child: Column(
        children: [
          Icon(
            LucideIcons.shieldAlert,
            size: 28,
            color: theme.isDark ? theme.primaryGreen : const Color(0xFF17633D),
          ),
          const SizedBox(height: 12),
          Text(
            _l10n?.incomeSelectAccountTitle ?? 'Select an account',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: theme.primaryText,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            _l10n?.segSelectAccountBody ??
                'Choose an active account in the top bar to load and manage segregated goal wallets.',
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12.5, color: Color(0xFF64748B)),
          ),
        ],
      ),
    );
  }
}

class _FundSegregationDialog extends StatefulWidget {
  const _FundSegregationDialog({
    required this.wallet,
    required this.accountKey,
    required this.ref,
  });

  final GoalWallet wallet;
  final String? accountKey;
  final WidgetRef ref;

  @override
  State<_FundSegregationDialog> createState() => _FundSegregationDialogState();
}

class _FundSegregationDialogState extends State<_FundSegregationDialog> {
  AppLocalizations? get _l10n =>
      Localizations.of<AppLocalizations>(context, AppLocalizations);

  final TextEditingController _amountCtrl = TextEditingController();
  String? _err;
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    _amountCtrl.addListener(() {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _amountCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final paise = MoneyAmount.tryParseInputToPaise(_amountCtrl.text);
    if (widget.ref.read(transactionAccountContextProvider).userAccountKey !=
        widget.accountKey) {
      setState(
        () => _err =
            _l10n?.peopleErrAccountChanged ??
            'The active account changed. Reopen this form to continue.',
      );
      return;
    }
    if (paise == null || paise <= 0) {
      setState(
        () => _err =
            _l10n?.segErrValidAmountPositive ?? 'Enter a valid amount > ₹0',
      );
      return;
    }

    setState(() {
      _isSubmitting = true;
      _err = null;
    });

    try {
      await widget.ref
          .read(segregationMutationProvider)
          .recordTransaction(
            walletId: widget.wallet.id,
            type: 'deposit',
            amountPaise: paise,
            notes: 'Fund Segregation',
          );
      if (!mounted) return;
      Navigator.of(context).pop(true);
    } on SegregationMutationException catch (e) {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _err = e.message;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _err =
            _l10n?.segTransactionFailed ??
            'Transaction failed. Please try again.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final maxHeight =
        (MediaQuery.sizeOf(context).height -
                MediaQuery.viewInsetsOf(context).bottom -
                40)
            .clamp(240.0, 560.0);
    final paise = MoneyAmount.tryParseInputToPaise(_amountCtrl.text) ?? 0;
    final canSubmit = paise > 0 && !_isSubmitting;

    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 420, maxHeight: maxHeight),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      _l10n?.segFundSegregationTitle ?? 'Fund Segregation',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF14532D),
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: _isSubmitting
                        ? null
                        : () => Navigator.of(context).pop(false),
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF1F5F9),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(
                        LucideIcons.x,
                        size: 15,
                        color: Color(0xFF334155),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: const Color(0xFFDCFCE7),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(
                        LucideIcons.target,
                        size: 17,
                        color: Color(0xFF17633D),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _l10n?.segTargetingWalletUpper ??
                                'TARGETING WALLET',
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.4,
                              color: Color(0xFF64748B),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            widget.wallet.name,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF0F172A),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              if (_err != null) ...[
                const SizedBox(height: 10),
                Text(
                  _err!,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFFDC2626),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
              const SizedBox(height: 16),
              Text(
                _l10n?.segAllocationValueUpper ?? 'ALLOCATION VALUE (INR)',
                style: const TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF475569),
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _amountCtrl,
                enabled: !_isSubmitting,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                inputFormatters: [
                  const CurrencyInputFormatter(
                    integerDigits: 12,
                    decimalDigits: 2,
                  ),
                  LengthLimitingTextInputFormatter(15),
                ],
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF0F172A),
                ),
                decoration: InputDecoration(
                  hintText: '100',
                  prefixText: '₹ ',
                  prefixStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF0F172A),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 14,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Color(0xFF17633D)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(
                      color: Color(0xFF17633D),
                      width: 1.3,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(
                      color: Color(0xFF17633D),
                      width: 1.6,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(
                    LucideIcons.circleAlert,
                    size: 13,
                    color: Color(0xFF64748B),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      _l10n?.segTransferredFromStandard ??
                          'Money is transferred from standard balances.',
                      style: const TextStyle(
                        fontSize: 11.5,
                        color: Color(0xFF64748B),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                height: 46,
                child: ElevatedButton.icon(
                  onPressed: canSubmit ? _submit : null,
                  icon: _isSubmitting
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(LucideIcons.arrowRight, size: 16),
                  iconAlignment: IconAlignment.end,
                  label: Text(
                    _isSubmitting
                        ? (_l10n?.segProcessing ?? 'Processing...')
                        : (_l10n?.segExecutePush ?? 'Execute Push'),
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF17633D),
                    foregroundColor: Colors.white,
                    disabledBackgroundColor: const Color(0xFFCBD5E1),
                    disabledForegroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EditWalletDialog extends StatefulWidget {
  const _EditWalletDialog({
    required this.wallet,
    required this.accountKey,
    required this.ref,
  });

  final GoalWallet wallet;
  final String? accountKey;
  final WidgetRef ref;

  @override
  State<_EditWalletDialog> createState() => _EditWalletDialogState();
}

class _EditWalletDialogState extends State<_EditWalletDialog> {
  AppLocalizations? get _l10n =>
      Localizations.of<AppLocalizations>(context, AppLocalizations);

  late final TextEditingController _nameCtrl;
  late final TextEditingController _targetCtrl;
  late final TextEditingController _descCtrl;
  String? _err;
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.wallet.name);
    _targetCtrl = TextEditingController(
      text: (widget.wallet.targetAmountPaise / 100).toStringAsFixed(0),
    );
    _descCtrl = TextEditingController(text: widget.wallet.notes ?? '');
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _targetCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final name = _nameCtrl.text.trim();
    final targetPaise = MoneyAmount.tryParseInputToPaise(_targetCtrl.text);
    if (name.isEmpty) {
      setState(
        () => _err = _l10n?.segErrEnterWalletName ?? 'Enter a wallet name.',
      );
      return;
    }
    if (targetPaise == null || targetPaise <= 0) {
      setState(
        () => _err =
            _l10n?.segErrValidTargetAmount ??
            'Enter a valid target amount > ₹0.',
      );
      return;
    }
    if (widget.ref.read(transactionAccountContextProvider).userAccountKey !=
        widget.accountKey) {
      setState(
        () => _err =
            _l10n?.peopleErrAccountChanged ??
            'The active account changed. Reopen this form to continue.',
      );
      return;
    }

    setState(() {
      _isSubmitting = true;
      _err = null;
    });

    try {
      await widget.ref
          .read(segregationMutationProvider)
          .updateWallet(
            walletId: widget.wallet.id,
            name: name,
            targetAmountPaise: targetPaise,
            description: _descCtrl.text.trim(),
          );
      if (!mounted) return;
      Navigator.of(context).pop(true);
    } on SegregationMutationException catch (e) {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _err = e.message;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _err = _l10n?.segFailedUpdateWallet ?? 'Failed to update wallet.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final maxHeight =
        (MediaQuery.sizeOf(context).height -
                MediaQuery.viewInsetsOf(context).bottom -
                40)
            .clamp(260.0, 620.0);

    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 440, maxHeight: maxHeight),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      _l10n?.segEditGoalWallet ?? 'Edit Goal Wallet',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF14532D),
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: _isSubmitting
                        ? null
                        : () => Navigator.of(context).pop(false),
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF1F5F9),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(
                        LucideIcons.x,
                        size: 15,
                        color: Color(0xFF334155),
                      ),
                    ),
                  ),
                ],
              ),
              if (_err != null) ...[
                const SizedBox(height: 10),
                Text(
                  _err!,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFFDC2626),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
              const SizedBox(height: 16),
              Text(
                _l10n?.segWalletNameUpper ?? 'WALLET NAME',
                style: const TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF475569),
                ),
              ),
              const SizedBox(height: 6),
              TextField(
                controller: _nameCtrl,
                enabled: !_isSubmitting,
                decoration: InputDecoration(
                  isDense: true,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                _l10n?.segTargetAmountUpper ?? 'TARGET AMOUNT (₹)',
                style: const TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF475569),
                ),
              ),
              const SizedBox(height: 6),
              TextField(
                controller: _targetCtrl,
                enabled: !_isSubmitting,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                inputFormatters: const [
                  CurrencyInputFormatter(integerDigits: 12, decimalDigits: 2),
                ],
                decoration: InputDecoration(
                  prefixText: '₹ ',
                  isDense: true,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                _l10n?.segDescriptionOptionalUpper ?? 'DESCRIPTION (OPTIONAL)',
                style: const TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF475569),
                ),
              ),
              const SizedBox(height: 6),
              TextField(
                controller: _descCtrl,
                enabled: !_isSubmitting,
                maxLines: 2,
                decoration: InputDecoration(
                  isDense: true,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: _isSubmitting
                        ? null
                        : () => Navigator.of(context).pop(false),
                    child: Text(_l10n?.actionCancel ?? 'Cancel'),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: _isSubmitting ? null : _submit,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF14532D),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text(
                      _isSubmitting
                          ? (_l10n?.actionSaving ?? 'Saving...')
                          : (_l10n?.actionSaveChanges ?? 'Save Changes'),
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
  }
}
