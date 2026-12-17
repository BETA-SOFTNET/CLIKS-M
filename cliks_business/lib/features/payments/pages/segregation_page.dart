import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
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
  String _searchQuery = '';
  bool _searchOpen = false;
  String _selectedFilter = 'all'; // 'all', 'growing', 'met', 'claimed'
  final Set<int> _busyWalletIds = <int>{};

  @override
  void initState() {
    super.initState();
  }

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
        'Select an account first.',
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
        "Wallet '${created.name}' created.",
        type: SnackType.success,
      );
    }
  }

  Future<void> _openWalletTransactionModal(
    GoalWallet wallet, {
    required String type, // 'deposit' | 'withdraw'
  }) async {
    final accountKey = ref
        .read(transactionAccountContextProvider)
        .userAccountKey;
    final amountCtrl = TextEditingController();
    final notesCtrl = TextEditingController();
    String? err;
    bool isSubmitting = false;

    final navigator = Navigator.of(context);
    final route = ModalBottomSheetRoute<void>(
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetCtx) => StatefulBuilder(
        builder: (ctx, setSheetState) {
          return Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(sheetCtx).viewInsets.bottom + 20,
              left: 22,
              right: 22,
              top: 16,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  type == 'deposit'
                      ? 'Add Funds • ${wallet.name}'
                      : 'Withdraw Funds • ${wallet.name}',
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF07543D),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Current Balance: ${MoneyAmount.formatRupees(wallet.currentAmountPaise, withSpace: false)} / ${MoneyAmount.formatRupees(wallet.targetAmountPaise, withSpace: false)}',
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: Color(0xFF64748B),
                  ),
                ),
                if (err != null) ...[
                  const SizedBox(height: 10),
                  Text(
                    err!,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFFDC2626),
                    ),
                  ),
                ],
                const SizedBox(height: 14),
                TextField(
                  controller: amountCtrl,
                  enabled: !isSubmitting,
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
                  decoration: InputDecoration(
                    labelText: 'Amount (₹)',
                    prefixText: '₹ ',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: notesCtrl,
                  enabled: !isSubmitting,
                  decoration: InputDecoration(
                    labelText: 'Notes (optional)',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  height: 44,
                  child: ElevatedButton(
                    onPressed: isSubmitting
                        ? null
                        : () async {
                            final paise = MoneyAmount.tryParseInputToPaise(
                              amountCtrl.text,
                            );
                            if (ref
                                    .read(transactionAccountContextProvider)
                                    .userAccountKey !=
                                accountKey) {
                              setSheetState(
                                () => err =
                                    'The active account changed. Reopen this form to continue.',
                              );
                              return;
                            }
                            if (paise == null || paise <= 0) {
                              setSheetState(
                                () => err = 'Enter a valid amount > ₹0',
                              );
                              return;
                            }
                            if (type == 'withdraw' &&
                                paise > wallet.currentAmountPaise) {
                              setSheetState(
                                () => err = 'Insufficient wallet balance.',
                              );
                              return;
                            }
                            setSheetState(() {
                              isSubmitting = true;
                              err = null;
                            });
                            try {
                              await ref
                                  .read(segregationMutationProvider)
                                  .recordTransaction(
                                    walletId: wallet.id,
                                    type: type,
                                    amountPaise: paise,
                                    notes: notesCtrl.text.trim(),
                                  );
                              if (!sheetCtx.mounted ||
                                  ModalRoute.of(sheetCtx)?.isCurrent != true) {
                                return;
                              }
                              Navigator.of(sheetCtx).pop();
                              if (mounted) {
                                AppSnackbar.show(
                                  context,
                                  type == 'deposit'
                                      ? 'Funds deposited to ${wallet.name}.'
                                      : 'Funds withdrawn from ${wallet.name}.',
                                  type: SnackType.success,
                                );
                              }
                            } on SegregationMutationException catch (e) {
                              if (!ctx.mounted) return;
                              setSheetState(() {
                                isSubmitting = false;
                                err = e.message;
                              });
                            } catch (_) {
                              if (!ctx.mounted) return;
                              setSheetState(() {
                                isSubmitting = false;
                                err = 'Transaction failed. Please try again.';
                              });
                            }
                          },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF17633D),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: isSubmitting
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : Text(
                            type == 'deposit' ? 'Deposit Funds' : 'Withdraw',
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
    await navigator.push(route);
    await route.completed;
    amountCtrl.dispose();
    notesCtrl.dispose();
  }

  Future<void> _deleteWallet(GoalWallet wallet) async {
    if (_busyWalletIds.contains(wallet.id)) return;
    final accountKey = ref
        .read(transactionAccountContextProvider)
        .userAccountKey;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete goal wallet?'),
        content: Text('Delete "${wallet.name}"? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Delete'),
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
          'Failed to delete wallet.',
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
        'growing' => !w.isTargetMet && !w.isClaimed,
        'met' => w.isTargetMet && !w.isClaimed,
        'claimed' => w.isClaimed,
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

    return Scaffold(
      backgroundColor: const Color(0xFFF7FAF8),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth < 760;
          final availableWidth = constraints.maxWidth - (isMobile ? 32 : 48);

          if (!accountCtx.isAccountSelected) {
            return SingleChildScrollView(
              padding: EdgeInsets.all(isMobile ? 16 : 24),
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
            padding: EdgeInsets.fromLTRB(
              isMobile ? 16 : 24,
              isMobile ? 16 : 20,
              isMobile ? 16 : 24,
              32,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildPageHeader(isMobile, hasAccount: true),
                if (_searchOpen) ...[
                  const SizedBox(height: 12),
                  TextField(
                    autofocus: true,
                    onChanged: (value) =>
                        setState(() => _searchQuery = value.trim()),
                    style: const TextStyle(fontSize: 13),
                    decoration: InputDecoration(
                      hintText: 'Search purpose wallets',
                      hintStyle: const TextStyle(
                        fontSize: 12.5,
                        color: Color(0xFF94A3B8),
                      ),
                      prefixIcon: const Icon(LucideIcons.search, size: 16),
                      filled: true,
                      fillColor: Colors.white,
                      isDense: true,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 11,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(color: Color(0xFFE5ECE7)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(color: Color(0xFFE5ECE7)),
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 18),
                _buildSummaryGrid(availableWidth, walletsState),
                const SizedBox(height: 20),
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
                        'Failed to load segregated wallets.',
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
                'Segregation Wallets',
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: isMobile ? 20 : 22,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF07543D),
                  letterSpacing: -0.3,
                ),
              ),
            ),
            const SizedBox(width: 4),
            IconButton(
              tooltip: _searchOpen ? 'Close wallet search' : 'Search wallets',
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
        const SizedBox(height: 6),
        const Text(
          'Create target-based wallets to isolate and secure funds for specific business needs.',
          style: TextStyle(
            fontSize: 12.5,
            height: 1.4,
            color: Color(0xFF64748B),
          ),
        ),
      ],
    );
    final button = ElevatedButton.icon(
      onPressed: hasAccount ? _showSetupWallet : null,
      icon: const Icon(LucideIcons.plus, size: 15),
      label: const Text(
        'Setup Purpose Wallet',
        style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700),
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
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [heading, const SizedBox(height: 14), button],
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

  Widget _buildSummaryGrid(double availableWidth, GoalWalletsState state) {
    final isLoading = state.status == SegregationDataStatus.loading;
    final hasError = state.status == SegregationDataStatus.error;
    final wallets = state.wallets;
    final savedPaise = wallets.fold<int>(0, (s, w) => s + w.currentAmountPaise);
    final targetPaise = wallets.fold<int>(0, (s, w) => s + w.targetAmountPaise);
    final progress = targetPaise > 0
        ? ((savedPaise / targetPaise).clamp(0.0, 1.0) * 100).round()
        : 0;

    final stats = <(String, String, IconData, Color, Color)>[
      (
        'TARGET WALLETS ACTIVE',
        isLoading
            ? '...'
            : hasError
            ? '-'
            : '${wallets.length}',
        LucideIcons.target,
        const Color(0xFF17633D),
        const Color(0xFFE8F7EE),
      ),
      (
        'TOTAL ISOLATED FUNDS',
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
        'GOAL COMPLETION TARGET',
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
        'TARGET ACCOMPLISHMENT',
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
    final columns = availableWidth >= 1000
        ? 4
        : availableWidth >= 520
        ? 2
        : 1;
    final width = (availableWidth - (columns - 1) * 14) / columns;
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
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFE5ECE7)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          s.$1,
                          style: const TextStyle(
                            fontSize: 10.5,
                            height: 1.35,
                            letterSpacing: 0.4,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF64748B),
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          s.$2,
                          style: const TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF0F172A),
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
                      color: s.$5,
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
        .where((w) => !w.isTargetMet && !w.isClaimed)
        .length;
    final metCount = wallets.where((w) => w.isTargetMet && !w.isClaimed).length;
    final claimedCount = wallets.where((w) => w.isClaimed).length;

    final filters = [
      {'id': 'all', 'label': 'All Containers', 'count': wallets.length},
      {'id': 'growing', 'label': 'In Progress', 'count': growingCount},
      {'id': 'met', 'label': 'Target Met', 'count': metCount},
      {'id': 'claimed', 'label': 'Claimed', 'count': claimedCount},
    ];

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
                  color: isSelected ? const Color(0xFF17633D) : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSelected
                        ? const Color(0xFF17633D)
                        : const Color(0xFFE2E8F0),
                  ),
                ),
                child: Text(
                  "${f['label']} [${f['count']}]",
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
                    color: isSelected ? Colors.white : const Color(0xFF475569),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildWalletCardsSection(bool isMobile, List<GoalWallet> wallets) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final cardWidth = isMobile
            ? constraints.maxWidth
            : (constraints.maxWidth - 16) / 2;
        return Wrap(
          spacing: 16,
          runSpacing: 16,
          children: wallets.map((w) {
            final isBusy = _busyWalletIds.contains(w.id);
            final statusColor = w.isClaimed
                ? const Color(0xFF2563EB)
                : w.isTargetMet
                ? const Color(0xFFE11D48)
                : const Color(0xFF17633D);
            final statusLabel = w.isClaimed
                ? 'CLAIMED'
                : w.isTargetMet
                ? 'TARGET MET'
                : 'IN PROGRESS';

            return Container(
              width: cardWidth,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFE5ECE7)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          w.name,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF0F172A),
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: statusColor.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          statusLabel,
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: statusColor,
                          ),
                        ),
                      ),
                      IconButton(
                        tooltip: 'Delete wallet',
                        onPressed: isBusy ? null : () => _deleteWallet(w),
                        icon: const Icon(
                          LucideIcons.trash2,
                          size: 15,
                          color: Color(0xFF94A3B8),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        MoneyAmount.formatRupees(
                          w.currentAmountPaise,
                          withSpace: false,
                        ),
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF07543D),
                        ),
                      ),
                      Text(
                        'of ${MoneyAmount.formatRupees(w.targetAmountPaise, withSpace: false)} (${w.progressPercent}%)',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF64748B),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: LinearProgressIndicator(
                      value: w.progressRatio,
                      minHeight: 7,
                      backgroundColor: const Color(0xFFF1F5F9),
                      color: statusColor,
                    ),
                  ),
                  if ((w.targetDate ?? '').isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Text(
                      'Target Date: ${w.targetDate}',
                      style: const TextStyle(
                        fontSize: 11.5,
                        color: Color(0xFF64748B),
                      ),
                    ),
                  ],
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: isBusy
                              ? null
                              : () => _openWalletTransactionModal(
                                  w,
                                  type: 'withdraw',
                                ),
                          icon: const Icon(LucideIcons.minus, size: 14),
                          label: const Text('Withdraw'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: isBusy
                              ? null
                              : () => _openWalletTransactionModal(
                                  w,
                                  type: 'deposit',
                                ),
                          icon: const Icon(LucideIcons.plus, size: 14),
                          label: const Text('Add Funds'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF17633D),
                            foregroundColor: Colors.white,
                            elevation: 0,
                          ),
                        ),
                      ),
                    ],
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
    return Container(
      width: double.infinity,
      constraints: BoxConstraints(minHeight: isMobile ? 240 : 280),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 32,
        vertical: 44,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5ECE7)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: const Color(0xFFE8F7EE),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              LucideIcons.wallet,
              color: Color(0xFF17633D),
              size: 22,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            hasAnyWallets ? 'No Matching Wallets' : 'No Segregated Wallets',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: Color(0xFF0F172A),
            ),
          ),
          const SizedBox(height: 8),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Text(
              hasAnyWallets
                  ? 'No segregated wallets match this filter.'
                  : 'Setup isolated purpose-driven buckets! For example, reserve money sequentially to buy future equipment, specialized stationery, or tax deposits.',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12.5,
                height: 1.5,
                color: Color(0xFF64748B),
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
            label: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  Widget _buildSelectAccountCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5ECE7)),
      ),
      child: const Column(
        children: [
          Icon(LucideIcons.shieldAlert, size: 28, color: Color(0xFF17633D)),
          SizedBox(height: 12),
          Text(
            'Select an account',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xFF0F172A),
            ),
          ),
          SizedBox(height: 6),
          Text(
            'Choose an active account in the top bar to load and manage segregated goal wallets.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12.5, color: Color(0xFF64748B)),
          ),
        ],
      ),
    );
  }
}
