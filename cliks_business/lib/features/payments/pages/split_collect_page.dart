import 'dart:math' as math;

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/localization/l10n_ext.dart';
import '../../../widgets/app_ui_kit.dart';
import '../models/split_models.dart';
import '../models/transaction_models.dart';
import '../providers/split_providers.dart';
import '../providers/transaction_providers.dart';
import '../widgets/create_split_ticket_dialog.dart';

class SplitCollectPage extends ConsumerStatefulWidget {
  const SplitCollectPage({super.key});

  @override
  ConsumerState<SplitCollectPage> createState() => _SplitCollectPageState();
}

class _SplitCollectPageState extends ConsumerState<SplitCollectPage> {
  String _searchQuery = '';
  String _statusFilter = 'All';
  String _sortBy = 'Recent';
  String? _selectedSplitId;
  final Set<String> _busyKeys = <String>{};
  final Set<String> _pinnedIds = <String>{};
  final Map<String, List<SplitMemberPair>> _groupPairs = {};
  bool _membersExpanded = true;
  bool _showExpenseSearch = false;
  String _expenseSearchQuery = '';
  String? _selectedExpenseId;
  final GlobalKey _simplifiedDebtsKey = GlobalKey();

  AppLocalizations? get _l10n =>
      Localizations.of<AppLocalizations>(context, AppLocalizations);

  String _sortLabel(AppLocalizations? l, String sort) => switch (sort) {
    'Amount' => l?.splitSortAmount ?? 'Amount',
    'Name' => l?.splitSortName ?? 'Name',
    _ => l?.splitSortRecent ?? 'Recent',
  };

  void _resetForContextSwitch() {
    setState(() {
      _searchQuery = '';
      _statusFilter = 'All';
      _sortBy = 'Recent';
      _selectedSplitId = null;
      _busyKeys.clear();
      _pinnedIds.clear();
      _groupPairs.clear();
      _showExpenseSearch = false;
      _expenseSearchQuery = '';
      _selectedExpenseId = null;
    });
  }

  Future<void> _createNewTicket() async {
    final l = _l10n;
    final accountCtx = ref.read(transactionAccountContextProvider);
    if (!accountCtx.isAccountSelected) {
      AppSnackbar.show(
        context,
        l?.peopleSelectAccountFirst ?? 'Select an account first.',
        type: SnackType.warning,
      );
      return;
    }

    final created = await showDialog<SplitGroup>(
      context: context,
      builder: (_) => const CreateSplitTicketDialog(),
    );
    if (created != null && mounted) {
      AppSnackbar.show(
        context,
        l?.splitTicketCreated(created.title) ??
            "Split ticket '${created.title}' created.",
        type: SnackType.success,
      );
    }
  }

  Future<void> _runBusyAction(
    String key,
    Future<void> Function() action, {
    String? successMessage,
  }) async {
    if (_busyKeys.contains(key)) return;
    setState(() => _busyKeys.add(key));
    try {
      await action();
      if (mounted && successMessage != null) {
        AppSnackbar.show(context, successMessage, type: SnackType.success);
      }
    } on SplitMutationException catch (e) {
      if (mounted) {
        AppSnackbar.show(context, e.message, type: SnackType.error);
      }
    } catch (_) {
      if (mounted) {
        AppSnackbar.show(
          context,
          _l10n?.peopleActionFailed ?? 'Action failed. Please try again.',
          type: SnackType.error,
        );
      }
    } finally {
      if (mounted) {
        setState(() => _busyKeys.remove(key));
      }
    }
  }

  Future<void> _openAddExpenseDialog(SplitGroup group) async {
    final l = _l10n;
    final accountKey = ref
        .read(transactionAccountContextProvider)
        .userAccountKey;
    final payers = <String, String>{
      for (final participant in group.participants)
        if ((participant.id ?? participant.bnxmail ?? participant.name)
            .trim()
            .isNotEmpty)
          (participant.id ?? participant.bnxmail ?? participant.name).trim():
              participant.name,
    };
    if (payers.isEmpty) {
      AppSnackbar.show(
        context,
        l?.splitAddParticipantFirst ??
            'Add a participant to this ticket before recording an expense.',
        type: SnackType.error,
      );
      return;
    }
    final navigator = Navigator.of(context, rootNavigator: true);
    final route = DialogRoute<bool>(
      context: context,
      builder: (_) => _RecordExpenseDialog(
        group: group,
        accountKey: accountKey,
        ref: ref,
      ),
    );
    final added = await navigator.push(route);
    await route.completed;
    if (added == true && mounted) {
      AppSnackbar.show(
        context,
        l?.splitExpenseAdded ?? 'Expense added.',
        type: SnackType.success,
      );
    }
  }

  Future<void> _openInviteDialog(SplitGroup group) async {
    final l = _l10n;
    final navigator = Navigator.of(context, rootNavigator: true);
    final route = DialogRoute<Map<String, String>>(
      context: context,
      builder: (_) => _InviteMemberDialog(groupTitle: group.title),
    );
    final result = await navigator.push(route);
    await route.completed;
    final email = result?['email']?.trim() ?? '';
    if (!mounted || email.isEmpty) return;
    await _runBusyAction(
      'invite_${group.id}',
      () => ref.read(splitMutationProvider).inviteParticipant(
            splitId: group.id,
            bnxmail: email,
            name: result?['name'],
            role: result?['role'],
          ),
      successMessage:
          l?.peopleInvitationSentTo(email) ?? 'Invitation sent to $email.',
    );
  }

  Future<void> _openEditTicketDialog(SplitGroup group) async {
    final l = _l10n;
    final accountKey = ref
        .read(transactionAccountContextProvider)
        .userAccountKey;
    final navigator = Navigator.of(context, rootNavigator: true);
    final route = DialogRoute<bool>(
      context: context,
      builder: (_) => _EditSplitTicketDialog(
        group: group,
        accountKey: accountKey,
        ref: ref,
      ),
    );
    final saved = await navigator.push(route);
    await route.completed;
    if (saved == true && mounted) {
      AppSnackbar.show(
        context,
        l?.splitTicketUpdated ?? 'Ticket updated.',
        type: SnackType.success,
      );
    }
  }

  Future<void> _settleDebtFull(SplitGroup group, SimplifiedDebt debt) async {
    final l = _l10n;
    final now = DateTime.now();
    final isoDate =
        '${now.year.toString().padLeft(4, '0')}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
    final payerKey = group.participantKey(debt.from);
    await _runBusyAction(
      'settle_${payerKey}_${group.participantKey(debt.to)}',
      () => ref.read(splitMutationProvider).addExpense(
            splitId: group.id,
            description: 'Settlement: ${debt.from.name} paid ${debt.to.name}',
            amountPaise: debt.amountPaise,
            paidBy: debt.from.name,
            splitType: 'custom',
            date: isoDate,
            shares: {
              debt.to.name: MoneyAmount.toJsonNumber(debt.amountPaise)
                  .toDouble(),
            },
          ),
      successMessage:
          l?.splitRecordedSettlementOf(
            MoneyAmount.formatRupees(debt.amountPaise, withSpace: false),
          ) ??
          'Recorded settlement of ${MoneyAmount.formatRupees(debt.amountPaise, withSpace: false)}.',
    );
  }

  Future<void> _openCustomSettlementDialog(
    SplitGroup group,
    SimplifiedDebt debt,
    SplitBalanceSummary summary,
  ) async {
    final l = _l10n;
    final accountKey =
        ref.read(transactionAccountContextProvider).userAccountKey;
    final navigator = Navigator.of(context, rootNavigator: true);
    final route = DialogRoute<bool>(
      context: context,
      builder: (_) => _CustomSettlementDialog(
        group: group,
        debt: debt,
        summary: summary,
        accountKey: accountKey,
        ref: ref,
      ),
    );
    final recorded = await navigator.push(route);
    await route.completed;
    if (recorded == true && mounted) {
      AppSnackbar.show(
        context,
        l?.splitSettlementRecorded ?? 'Settlement recorded.',
        type: SnackType.success,
      );
    }
  }

  Future<void> _openPairCombineDialog(SplitGroup group) async {
    final l = _l10n;
    final existing = _groupPairs[group.id] ?? const <SplitMemberPair>[];
    final navigator = Navigator.of(context, rootNavigator: true);
    final route = DialogRoute<SplitMemberPair>(
      context: context,
      builder: (_) => _PairCombineDialog(
        group: group,
        initialPair: existing.isNotEmpty ? existing.first : null,
      ),
    );
    final savedPair = await navigator.push(route);
    await route.completed;
    if (savedPair != null && mounted) {
      setState(() {
        _groupPairs[group.id] = [savedPair];
      });
      AppSnackbar.show(
        context,
        l?.splitPairSaved ?? 'Pair / Combine saved.',
        type: SnackType.success,
      );
    }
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
    final splitsState = ref.watch(splitGroupsProvider);
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 950;
    final paddingVal = isMobile ? 16.0 : 24.0;

    if (!accountCtx.isAccountSelected) {
      return Scaffold(
        backgroundColor: const Color(0xFFF7FAF8),
        body: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.fromLTRB(
            paddingVal,
            paddingVal,
            paddingVal,
            isMobile ? 112 : paddingVal,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTopHeader(isMobile, hasAccount: false),
              const SizedBox(height: 20),
              _buildSelectAccountCard(),
            ],
          ),
        ),
      );
    }

    SplitGroup? selectedGroup;
    if (_selectedSplitId != null) {
      for (final g in splitsState.groups) {
        if (g.id == _selectedSplitId) {
          selectedGroup = g;
          break;
        }
      }
    }

    return Scaffold(
      backgroundColor: isMobile ? Colors.white : const Color(0xFFF7FAF8),
      floatingActionButton: (isMobile && selectedGroup == null)
          ? Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.paddingOf(context).bottom > 0
                    ? MediaQuery.paddingOf(context).bottom
                    : 84.0,
              ),
              child: FloatingActionButton(
                onPressed: _createNewTicket,
                backgroundColor: const Color(0xFF17633D),
                foregroundColor: Colors.white,
                elevation: 4,
                shape: const CircleBorder(),
                child: const Icon(LucideIcons.plus, size: 24),
              ),
            )
          : null,
      body: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(
          paddingVal,
          isMobile ? 12 : 20,
          paddingVal,
          isMobile
              ? math.max(20.0, MediaQuery.paddingOf(context).bottom + 12.0)
              : 36,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if ((!isMobile || screenWidth >= 600) && selectedGroup == null) ...[
              _buildTopHeader(
                isMobile,
                hasAccount: true,
                showCreateButton: true,
              ),
              const SizedBox(height: 18),
            ],
            if (selectedGroup != null)
              _buildDetailView(selectedGroup, isMobile)
            else
              _buildTicketsListView(splitsState, isMobile),
          ],
        ),
      ),
    );
  }

  Widget _buildTopHeader(
    bool isMobile, {
    required bool hasAccount,
    bool showCreateButton = true,
  }) {
    final titleRow = Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: const Color(0xFF17633D),
            borderRadius: BorderRadius.circular(11),
          ),
          child: const Icon(
            LucideIcons.creditCard,
            color: Colors.white,
            size: 19,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _l10n?.splitTitle ?? 'Splitwise & Collect',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF07543D),
                  letterSpacing: -0.3,
                ),
              ),
              if (!isMobile) ...[
                const SizedBox(height: 3),
                Text(
                  _l10n?.splitSubtitle ??
                      'Divide collaborative bills, track expenses, and simplify balances with team members.',
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: Color(0xFF64748B),
                  ),
                ),
              ],
            ],
          ),
        ),
        if (!isMobile && showCreateButton)
          ElevatedButton.icon(
            onPressed: hasAccount ? _createNewTicket : null,
            icon: const Icon(LucideIcons.plus, size: 15),
            label: Text(
              _l10n?.splitNewTicket ?? 'New Split Ticket',
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12.5),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF17633D),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              elevation: 0,
            ),
          ),
      ],
    );

    if (isMobile && showCreateButton) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          titleRow,
          const SizedBox(height: 12),
          ElevatedButton.icon(
            onPressed: hasAccount ? _createNewTicket : null,
            icon: const Icon(LucideIcons.plus, size: 15),
            label: Text(
              _l10n?.splitNewTicket ?? 'New Split Ticket',
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12.5),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF17633D),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              elevation: 0,
            ),
          ),
        ],
      );
    }

    return titleRow;
  }

  Widget _buildTicketsListView(SplitGroupsState state, bool isMobile) {
    final q = _searchQuery.toLowerCase();
    final currentEmail =
        ref.watch(transactionAccountContextProvider).userAccountKey;

    final allCount = state.groups.length;
    final activeCount = state.groups
        .where(
          (g) =>
              !g.isPendingForEmail(currentEmail) &&
              !g.isDeclinedForEmail(currentEmail),
        )
        .length;
    final pendingCount =
        state.groups.where((g) => g.isPendingForEmail(currentEmail)).length;
    final declinedCount =
        state.groups.where((g) => g.isDeclinedForEmail(currentEmail)).length;
    final pinnedCount =
        state.groups.where((g) => _pinnedIds.contains(g.id)).length;
    final settledCount = state.groups
        .where((g) => g.totalAmountPaise == 0 && !g.isPendingForEmail(currentEmail))
        .length;

    final filtered = state.groups.where((g) {
      if (isMobile) {
        switch (_statusFilter) {
          case 'Active':
            if (g.isPendingForEmail(currentEmail) ||
                g.isDeclinedForEmail(currentEmail)) {
              return false;
            }
            break;
          case 'Pending':
            if (!g.isPendingForEmail(currentEmail)) return false;
            break;
          case 'Declined':
            if (!g.isDeclinedForEmail(currentEmail)) return false;
            break;
          case 'Pinned':
            if (!_pinnedIds.contains(g.id)) return false;
            break;
          case 'Settled':
            if (g.totalAmountPaise != 0 ||
                g.isPendingForEmail(currentEmail)) {
              return false;
            }
            break;
        }
      }
      if (q.isEmpty) return true;
      return g.title.toLowerCase().contains(q) ||
          (g.description ?? '').toLowerCase().contains(q);
    }).toList()
      ..sort((a, b) {
        final aPinned = _pinnedIds.contains(a.id) ? 0 : 1;
        final bPinned = _pinnedIds.contains(b.id) ? 0 : 1;
        if (aPinned != bPinned) return aPinned.compareTo(bPinned);
        if (isMobile) {
          if (_sortBy == 'Amount') {
            return b.totalAmountPaise.compareTo(a.totalAmountPaise);
          }
          if (_sortBy == 'Name') {
            return a.title.toLowerCase().compareTo(b.title.toLowerCase());
          }
        }
        return 0;
      });

    final l = _l10n;
    final filterChips = [
      (key: 'All', label: l?.splitAllCount(allCount) ?? 'All ($allCount)'),
      (
        key: 'Active',
        label: l?.splitActiveParenCount(activeCount) ?? 'Active ($activeCount)',
      ),
      (
        key: 'Pending',
        label: l?.splitPendingCount(pendingCount) ?? 'Pending ($pendingCount)',
      ),
      (
        key: 'Declined',
        label:
            l?.splitDeclinedCount(declinedCount) ?? 'Declined ($declinedCount)',
      ),
      (
        key: 'Pinned',
        label: l?.splitPinnedCount(pinnedCount) ?? 'Pinned ($pinnedCount)',
      ),
      (
        key: 'Settled',
        label: l?.splitSettledCount(settledCount) ?? 'Settled ($settledCount)',
      ),
    ];

    void cycleSort() {
      setState(() {
        _sortBy = switch (_sortBy) {
          'Recent' => 'Amount',
          'Amount' => 'Name',
          _ => 'Recent',
        };
      });
    }

    void openFilterSheet() {
      showModalBottomSheet<void>(
        context: context,
        backgroundColor: Colors.white,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        builder: (sheetCtx) {
          return StatefulBuilder(
            builder: (context, setSheetState) {
              return SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(18, 16, 18, 20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              l?.splitFilterSortGroups ?? 'Filter & Sort Groups',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF0F172A),
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              setState(() {
                                _statusFilter = 'All';
                                _sortBy = 'Recent';
                              });
                              Navigator.pop(sheetCtx);
                            },
                            child: Text(l?.splitReset ?? 'Reset'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        l?.splitStatus ?? 'Status',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF64748B),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: filterChips.map((chip) {
                          final selected = _statusFilter == chip.key;
                          return ChoiceChip(
                            label: Text(chip.label),
                            selected: selected,
                            selectedColor: const Color(0xFF17633D),
                            labelStyle: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: selected
                                  ? Colors.white
                                  : const Color(0xFF334155),
                            ),
                            onSelected: (_) {
                              setState(() => _statusFilter = chip.key);
                              setSheetState(() {});
                            },
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        l?.splitSortBy ?? 'Sort By',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF64748B),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        children: ['Recent', 'Amount', 'Name'].map((sort) {
                          final selected = _sortBy == sort;
                          return ChoiceChip(
                            label: Text(_sortLabel(l, sort)),
                            selected: selected,
                            selectedColor: const Color(0xFF17633D),
                            labelStyle: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: selected
                                  ? Colors.white
                                  : const Color(0xFF334155),
                            ),
                            onSelected: (_) {
                              setState(() => _sortBy = sort);
                              setSheetState(() {});
                            },
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: isMobile ? double.infinity : 290,
          child: TextField(
            onChanged: (v) => setState(() => _searchQuery = v),
            decoration: InputDecoration(
              hintText: isMobile
                  ? (l?.splitSearchGroupsHint(allCount) ??
                        'Search $allCount groups, tickets...')
                  : (l?.splitSearchTicketsHint ?? 'Search split tickets...'),
              hintStyle: const TextStyle(
                color: Color(0xFF94A3B8),
                fontSize: 12.5,
              ),
              prefixIcon: const Icon(
                LucideIcons.search,
                color: Color(0xFF94A3B8),
                size: 15,
              ),
              suffixIcon: isMobile
                  ? IconButton(
                      tooltip: l?.splitFilterSortTooltip ?? 'Filter & Sort',
                      onPressed: openFilterSheet,
                      icon: Icon(
                        Icons.filter_list,
                        size: 18,
                        color: (_statusFilter != 'All' || _sortBy != 'Recent')
                            ? const Color(0xFF17633D)
                            : const Color(0xFF475569),
                      ),
                    )
                  : null,
              filled: true,
              fillColor: Colors.white,
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 11,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(
                  color: Color(0xFF17633D),
                  width: 1.4,
                ),
              ),
            ),
            style: const TextStyle(
              fontSize: 12.5,
              color: Color(0xFF0F172A),
            ),
          ),
        ),
        if (isMobile) ...[
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            child: Row(
              children: [
                for (var i = 0; i < filterChips.length; i++) ...[
                  if (i > 0) const SizedBox(width: 8),
                  GestureDetector(
                    onTap: () =>
                        setState(() => _statusFilter = filterChips[i].key),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 11,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: _statusFilter == filterChips[i].key
                            ? const Color(0xFF17633D)
                            : const Color(0xFFF1F5F9),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        filterChips[i].label,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: _statusFilter == filterChips[i].key
                              ? Colors.white
                              : const Color(0xFF334155),
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 10),
          const Divider(height: 1, color: Color(0xFFE2E8F0)),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l?.splitGroupsCount(filtered.length) ??
                    '${filtered.length} Groups',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF475569),
                ),
              ),
              InkWell(
                onTap: cycleSort,
                borderRadius: BorderRadius.circular(6),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        l?.splitSortedByPrefix ?? 'Sorted by: ',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF64748B),
                        ),
                      ),
                      Text(
                        _sortLabel(l, _sortBy),
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF17633D),
                        ),
                      ),
                      const SizedBox(width: 3),
                      const Icon(
                        LucideIcons.arrowDown,
                        size: 13,
                        color: Color(0xFF17633D),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
        ] else
          const SizedBox(height: 20),
        if (state.status == SplitDataStatus.loading)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 80),
            child: Center(
              child: CircularProgressIndicator(color: Color(0xFF17633D)),
            ),
          )
        else if (state.status == SplitDataStatus.error)
          _buildErrorCard(state)
        else if (filtered.isEmpty)
          SizedBox(
            width: double.infinity,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 90, horizontal: 20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    LucideIcons.users,
                    size: 40,
                    color: Color(0xFFCBD5E1),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    l?.splitNoActiveTickets ?? 'No Active Split Tickets',
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 15.5,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                  const SizedBox(height: 6),
                  SizedBox(
                    width: 340,
                    child: Text(
                      l?.splitNoActiveTicketsDesc ??
                          'Create a new split ticket to begin tracking collaborative expenses with your co-workers.',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 12.5,
                        color: Color(0xFF64748B),
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          )
        else if (isMobile)
          _buildMobileGroupsList(filtered, currentEmail)
        else
          LayoutBuilder(
            builder: (context, constraints) {
              final cardWidth = isMobile
                  ? constraints.maxWidth
                  : (constraints.maxWidth - 32) / 3 > 280
                  ? (constraints.maxWidth - 32) / 3
                  : (constraints.maxWidth - 16) / 2;

              final currentEmail =
                  ref.watch(transactionAccountContextProvider).userAccountKey;

              return Wrap(
                spacing: 16,
                runSpacing: 16,
                children: filtered.map((g) {
                  final isPinned = _pinnedIds.contains(g.id);
                  final currency = (g.currency ?? 'INR').toUpperCase();
                  final desc = (g.description ?? '').trim();
                  final isPending = g.isPendingForEmail(currentEmail);
                  final isDeclined = g.isDeclinedForEmail(currentEmail);
                  final effectiveRole = g.roleForEmail(currentEmail);
                  final roleLower = (effectiveRole ?? '').trim().toLowerCase();
                  final isAdminRole =
                      roleLower.contains('admin') ||
                      roleLower.contains('creator');
                  final isEditRole = roleLower.contains('edit');

                  return InkWell(
                    onTap: () => setState(() {
                      _selectedSplitId = g.id;
                      _showExpenseSearch = false;
                      _expenseSearchQuery = '';
                    }),
                    borderRadius: BorderRadius.circular(14),
                    child: Container(
                      width: cardWidth,
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: isPending
                              ? const Color(0xFFF59E0B)
                              : isPinned
                              ? const Color(0xFF17633D)
                              : const Color(0xFFE5ECE7),
                          width: isPending ? 1.5 : 1,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              if (isPinned) ...[
                                const Icon(
                                  LucideIcons.pin,
                                  size: 13,
                                  color: Color(0xFF17633D),
                                ),
                                const SizedBox(width: 6),
                              ],
                              Expanded(
                                child: Text(
                                  g.title,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 15.5,
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xFF0F172A),
                                  ),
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
                                  if (action == 'pin') {
                                    setState(() {
                                      if (isPinned) {
                                        _pinnedIds.remove(g.id);
                                      } else {
                                        _pinnedIds.add(g.id);
                                      }
                                    });
                                  } else if (action == 'edit') {
                                    _openEditTicketDialog(g);
                                  } else if (action == 'delete') {
                                    _runBusyAction(
                                      'del_split_${g.id}',
                                      () => ref
                                          .read(splitMutationProvider)
                                          .deleteSplit(g.id),
                                      successMessage:
                                          l?.splitTicketDeleted ??
                                          'Ticket deleted.',
                                    );
                                  }
                                },
                                itemBuilder: (_) => [
                                  PopupMenuItem(
                                    value: 'pin',
                                    child: Row(
                                      children: [
                                        const Icon(
                                          LucideIcons.pin,
                                          size: 14,
                                          color: Color(0xFF2563EB),
                                        ),
                                        const SizedBox(width: 10),
                                        Text(
                                          isPinned
                                              ? (l?.splitUnpinTicket ??
                                                    'Unpin Ticket')
                                              : (l?.splitPinToTop ??
                                                    'Pin to top'),
                                          style: const TextStyle(fontSize: 13),
                                        ),
                                      ],
                                    ),
                                  ),
                                  PopupMenuItem(
                                    value: 'edit',
                                    child: Row(
                                      children: [
                                        const Icon(
                                          LucideIcons.pencil,
                                          size: 14,
                                          color: Color(0xFF475569),
                                        ),
                                        const SizedBox(width: 10),
                                        Text(
                                          l?.splitEditTicket ?? 'Edit Ticket',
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
                                          l?.splitDeleteTicket ??
                                              'Delete Ticket',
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
                          const SizedBox(height: 6),
                          Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: [
                              _pillBadge(
                                currency,
                                bg: const Color(0xFFF1F5F9),
                                fg: const Color(0xFF475569),
                              ),
                              if (isAdminRole)
                                _pillBadge(
                                  l?.peopleRoleAdmin ?? 'Admin',
                                  icon: LucideIcons.crown,
                                  bg: const Color(0xFFF3E8FF),
                                  fg: const Color(0xFF7C3AED),
                                )
                              else if (isEditRole)
                                _pillBadge(
                                  l?.splitEditAccess ?? 'Edit Access',
                                  icon: LucideIcons.pencil,
                                  bg: const Color(0xFFEFF6FF),
                                  fg: const Color(0xFF2563EB),
                                )
                              else
                                _pillBadge(
                                  l?.peopleRoleViewer ?? 'Viewer',
                                  icon: LucideIcons.eye,
                                  bg: const Color(0xFFFEF3C7),
                                  fg: const Color(0xFFB45309),
                                ),
                              if (isDeclined)
                                _pillBadge(
                                  l?.peopleDeclined ?? 'Declined',
                                  icon: LucideIcons.xCircle,
                                  bg: const Color(0xFFFEE2E2),
                                  fg: const Color(0xFFDC2626),
                                ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Text(
                            desc.isEmpty
                                ? (l?.splitNoDescProvided ??
                                      'No description provided.')
                                : desc,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 12.5,
                              color: Color(0xFF64748B),
                            ),
                          ),
                          if (isPending) ...[
                            const SizedBox(height: 14),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFEF9C3),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: const Color(0xFFFCD34D),
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      const Icon(
                                        LucideIcons.mail,
                                        size: 14,
                                        color: Color(0xFFB45309),
                                      ),
                                      const SizedBox(width: 6),
                                      Expanded(
                                        child: Text(
                                          l?.splitRequestRole(
                                                _formatRoleLabel(effectiveRole),
                                              ) ??
                                              'Split Request: ${_formatRoleLabel(effectiveRole)}',
                                          style: const TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w800,
                                            color: Color(0xFF92400E),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 10),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: ElevatedButton.icon(
                                          onPressed: () => _runBusyAction(
                                            'resp_accept_${g.id}',
                                            () => ref
                                                .read(splitMutationProvider)
                                                .respondToInvitation(
                                                  splitId: g.id,
                                                  action: 'accepted',
                                                ),
                                            successMessage:
                                                l?.splitJoinedTitle(g.title) ??
                                                'Joined "${g.title}".',
                                          ),
                                          icon: const Icon(
                                            LucideIcons.check,
                                            size: 14,
                                          ),
                                          label: Text(
                                            l?.splitAcceptAndJoin ??
                                                'Accept & Join',
                                          ),
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: const Color(
                                              0xFF17633D,
                                            ),
                                            foregroundColor: Colors.white,
                                            elevation: 0,
                                            padding: const EdgeInsets.symmetric(
                                              vertical: 10,
                                            ),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                            ),
                                            textStyle: const TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      OutlinedButton(
                                        onPressed: () => _runBusyAction(
                                          'resp_decline_${g.id}',
                                          () => ref
                                              .read(splitMutationProvider)
                                              .respondToInvitation(
                                                splitId: g.id,
                                                action: 'declined',
                                              ),
                                          successMessage:
                                              l?.splitDeclinedTitle(g.title) ??
                                              'Declined "${g.title}".',
                                        ),
                                        style: OutlinedButton.styleFrom(
                                          backgroundColor: Colors.white,
                                          foregroundColor: const Color(
                                            0xFFDC2626,
                                          ),
                                          side: const BorderSide(
                                            color: Color(0xFFFECACA),
                                          ),
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 14,
                                            vertical: 10,
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          textStyle: const TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        child: Text(
                                          l?.peopleDecline ?? 'Decline',
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                          const SizedBox(height: 14),
                          const Divider(height: 1, color: Color(0xFFF1F5F9)),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Row(
                                children: [
                                  const Icon(
                                    LucideIcons.users,
                                    size: 14,
                                    color: Color(0xFF17633D),
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    l?.splitMembersCount(
                                          g.participants.length,
                                        ) ??
                                        '${g.participants.length} Members',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF17633D),
                                    ),
                                  ),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    l?.splitTotalSpentUpper ?? 'TOTAL SPENT',
                                    style: const TextStyle(
                                      fontSize: 9.5,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 0.4,
                                      color: Color(0xFF94A3B8),
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    MoneyAmount.formatRupees(
                                      g.totalAmountPaise,
                                      withSpace: false,
                                    ),
                                    style: const TextStyle(
                                      fontSize: 16.5,
                                      fontWeight: FontWeight.w800,
                                      color: Color(0xFF0F172A),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              );
            },
          ),
      ],
    );
  }

  ({String emoji, Color bg}) _groupEmojiStyle(String title) {
    final t = title.toLowerCase();
    if (t.contains('goa') || t.contains('trip') || t.contains('flight') || t.contains('travel')) {
      return (emoji: '✈️', bg: const Color(0xFFEFF6FF));
    }
    if (t.contains('tour') || t.contains('beach') || t.contains('holiday')) {
      return (emoji: '🏖️', bg: const Color(0xFFFEF3C7));
    }
    if (t.contains('flat') || t.contains('home') || t.contains('rent') || t.contains('house')) {
      return (emoji: '🏠', bg: const Color(0xFFFFEDD5));
    }
    if (t.contains('dinner') || t.contains('food') || t.contains('lunch') || t.contains('cafe')) {
      return (emoji: '🍕', bg: const Color(0xFFFCE7F3));
    }
    if (t.contains('road') || t.contains('car') || t.contains('fuel')) {
      return (emoji: '🚗', bg: const Color(0xFFFEE2E2));
    }
    if (t.contains('party') || t.contains('birthday') || t.contains('bash')) {
      return (emoji: '🎂', bg: const Color(0xFFF3E8FF));
    }
    if (t.contains('grocer') || t.contains('shop') || t.contains('mart')) {
      return (emoji: '🛒', bg: const Color(0xFFDCFCE7));
    }
    return (emoji: '🧾', bg: const Color(0xFFF1F5F9));
  }

  Widget _buildMobileGroupsList(
    List<SplitGroup> groups,
    String currentEmail,
  ) {
    return Column(
      children: List.generate(groups.length, (index) {
        final g = groups[index];
        final isPinned = _pinnedIds.contains(g.id);
        final desc = (g.description ?? '').trim();
        final isPending = g.isPendingForEmail(currentEmail);
        final isDeclined = g.isDeclinedForEmail(currentEmail);
        final effectiveRole = g.roleForEmail(currentEmail);
        final roleLower = (effectiveRole ?? '').trim().toLowerCase();
        final isAdminRole =
            roleLower.contains('admin') || roleLower.contains('creator');
        final isEditRole = roleLower.contains('edit');
        final emojiStyle = _groupEmojiStyle(g.title);

        return Column(
          children: [
            InkWell(
              onTap: () => setState(() {
                _selectedSplitId = g.id;
                _showExpenseSearch = false;
                _expenseSearchQuery = '';
              }),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          width: 38,
                          height: 38,
                          decoration: BoxDecoration(
                            color: emojiStyle.bg,
                            shape: BoxShape.circle,
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            emojiStyle.emoji,
                            style: const TextStyle(fontSize: 18),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  if (isPinned) ...[
                                    const Icon(
                                      LucideIcons.pin,
                                      size: 12,
                                      color: Color(0xFF17633D),
                                    ),
                                    const SizedBox(width: 4),
                                  ],
                                  Flexible(
                                    child: Text(
                                      g.title,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700,
                                        color: Color(0xFF0F172A),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 3),
                              Wrap(
                                spacing: 6,
                                runSpacing: 4,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  Text(
                                    desc.isNotEmpty
                                        ? '${g.participants.length} ${g.participants.length == 1 ? (_l10n?.splitMemberSingular ?? 'member') : (_l10n?.splitMemberPlural ?? 'members')} • $desc'
                                        : '${g.participants.length} ${g.participants.length == 1 ? (_l10n?.splitMemberSingular ?? 'member') : (_l10n?.splitMemberPlural ?? 'members')}',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 11.5,
                                      color: Color(0xFF64748B),
                                    ),
                                  ),
                                  if (isDeclined)
                                    _pillBadge(
                                      _l10n?.peopleDeclined ?? 'Declined',
                                      icon: LucideIcons.xCircle,
                                      bg: const Color(0xFFFEE2E2),
                                      fg: const Color(0xFFDC2626),
                                    )
                                  else if (isAdminRole)
                                    _pillBadge(
                                      _l10n?.peopleRoleAdmin ?? 'Admin',
                                      icon: LucideIcons.crown,
                                      bg: const Color(0xFFF3E8FF),
                                      fg: const Color(0xFF7C3AED),
                                    )
                                  else if (isEditRole)
                                    _pillBadge(
                                      _l10n?.splitEditAccess ?? 'Edit Access',
                                      icon: LucideIcons.pencil,
                                      bg: const Color(0xFFEFF6FF),
                                      fg: const Color(0xFF2563EB),
                                    )
                                  else
                                    _pillBadge(
                                      _l10n?.peopleRoleViewer ?? 'Viewer',
                                      icon: LucideIcons.eye,
                                      bg: const Color(0xFFFEF3C7),
                                      fg: const Color(0xFFB45309),
                                    ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              MoneyAmount.formatRupees(
                                g.totalAmountPaise,
                                withSpace: false,
                              ),
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF0F172A),
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              _l10n?.splitTotalSpentUpper ?? 'TOTAL SPENT',
                              style: const TextStyle(
                                fontSize: 9,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF94A3B8),
                                letterSpacing: 0.4,
                              ),
                            ),
                          ],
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
                            if (action == 'pin') {
                              setState(() {
                                if (isPinned) {
                                  _pinnedIds.remove(g.id);
                                } else {
                                  _pinnedIds.add(g.id);
                                }
                              });
                            } else if (action == 'edit') {
                              _openEditTicketDialog(g);
                            } else if (action == 'delete') {
                              _runBusyAction(
                                'del_split_${g.id}',
                                () => ref
                                    .read(splitMutationProvider)
                                    .deleteSplit(g.id),
                                successMessage:
                                    _l10n?.splitTicketDeleted ??
                                    'Ticket deleted.',
                              );
                            }
                          },
                          itemBuilder: (_) => [
                            PopupMenuItem(
                              value: 'pin',
                              child: Row(
                                children: [
                                  const Icon(
                                    LucideIcons.pin,
                                    size: 14,
                                    color: Color(0xFF2563EB),
                                  ),
                                  const SizedBox(width: 10),
                                  Text(
                                    isPinned
                                        ? (_l10n?.splitUnpinTicket ??
                                              'Unpin Ticket')
                                        : (_l10n?.splitPinToTop ??
                                              'Pin to top'),
                                    style: const TextStyle(fontSize: 13),
                                  ),
                                ],
                              ),
                            ),
                            PopupMenuItem(
                              value: 'edit',
                              child: Row(
                                children: [
                                  const Icon(
                                    LucideIcons.pencil,
                                    size: 14,
                                    color: Color(0xFF475569),
                                  ),
                                  const SizedBox(width: 10),
                                  Text(
                                    _l10n?.splitEditTicket ?? 'Edit Ticket',
                                    style: const TextStyle(fontSize: 13),
                                  ),
                                ],
                              ),
                            ),
                            if (isAdminRole)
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
                                    _l10n?.splitDeleteTicket ?? 'Delete Ticket',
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
                    if (isPending) ...[
                      const SizedBox(height: 10),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFEF9C3),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: const Color(0xFFFCD34D)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(
                                  LucideIcons.mail,
                                  size: 13,
                                  color: Color(0xFFB45309),
                                ),
                                const SizedBox(width: 6),
                                Expanded(
                                  child: Text(
                                    _l10n?.splitRequestRole(
                                          _formatRoleLabel(effectiveRole),
                                        ) ??
                                        'Split Request: ${_formatRoleLabel(effectiveRole)}',
                                    style: const TextStyle(
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w800,
                                      color: Color(0xFF92400E),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Expanded(
                                  child: ElevatedButton.icon(
                                    onPressed: () => _runBusyAction(
                                      'resp_accept_${g.id}',
                                      () => ref
                                          .read(splitMutationProvider)
                                          .respondToInvitation(
                                            splitId: g.id,
                                            action: 'accepted',
                                          ),
                                      successMessage:
                                          _l10n?.splitJoinedTitle(g.title) ??
                                          'Joined "${g.title}".',
                                    ),
                                    icon: const Icon(LucideIcons.check, size: 13),
                                    label: Text(
                                      _l10n?.splitAcceptAndJoin ??
                                          'Accept & Join',
                                    ),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFF17633D),
                                      foregroundColor: Colors.white,
                                      elevation: 0,
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 8,
                                      ),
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
                                const SizedBox(width: 8),
                                OutlinedButton(
                                  onPressed: () => _runBusyAction(
                                    'resp_decline_${g.id}',
                                    () => ref
                                        .read(splitMutationProvider)
                                        .respondToInvitation(
                                          splitId: g.id,
                                          action: 'declined',
                                        ),
                                    successMessage:
                                        _l10n?.splitDeclinedTitle(g.title) ??
                                        'Declined "${g.title}".',
                                  ),
                                  style: OutlinedButton.styleFrom(
                                    backgroundColor: Colors.white,
                                    foregroundColor: const Color(0xFFDC2626),
                                    side: const BorderSide(
                                      color: Color(0xFFFECACA),
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 8,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    textStyle: const TextStyle(
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  child: Text(
                                    _l10n?.peopleDecline ?? 'Decline',
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            if (index < groups.length - 1)
              const Divider(height: 1, color: Color(0xFFF1F5F9)),
          ],
        );
      }),
    );
  }

  String _formatRoleLabel(String? role) {
    final l = _l10n;
    final r = (role ?? '').trim().toLowerCase();
    if (r.contains('admin') || r.contains('creator')) {
      return l?.peopleRoleAdmin ?? 'Admin';
    }
    if (r.contains('edit')) {
      return l?.splitEditAccess ?? 'Edit Access';
    }
    return l?.splitViewOnly ?? 'View Only';
  }

  Widget _pillBadge(
    String label, {
    IconData? icon,
    required Color bg,
    required Color fg,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 11, color: fg),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
              color: fg,
            ),
          ),
        ],
      ),
    );
  }

  String _formatRupeesDecimal(int paise) {
    final isNeg = paise < 0;
    final abs = paise.abs();
    final whole = abs ~/ 100;
    final dec = (abs % 100).toString().padLeft(2, '0');
    final wholeFormatted = MoneyAmount.formatRupees(
      whole * 100,
      withSpace: false,
    ).replaceFirst('?', '');
    return isNeg ? '?-$wholeFormatted.$dec' : '?$wholeFormatted.$dec';
  }

  Future<void> _openEditExpenseDialog(
    SplitGroup group,
    SplitExpenseEntry expense,
  ) async {
    final descCtrl = TextEditingController(text: expense.description);
    final amtCtrl = TextEditingController(
      text: (expense.amountPaise / 100).toStringAsFixed(
        expense.amountPaise % 100 == 0 ? 0 : 2,
      ),
    );
    String? err;
    var saving = false;

    final l = _l10n;
    final updated = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) => StatefulBuilder(
        builder: (dialogCtx, setModalState) => AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Text(
            l?.splitEditExpenseTitle ?? 'Edit Expense',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: descCtrl,
                decoration: InputDecoration(
                  labelText: l?.splitDescriptionLabel ?? 'Description',
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: amtCtrl,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: l?.splitAmountInrLabel ?? 'Amount (₹)',
                  border: const OutlineInputBorder(),
                ),
              ),
              if (err != null) ...[
                const SizedBox(height: 8),
                Text(
                  err!,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFFDC2626),
                  ),
                ),
              ],
            ],
          ),
          actions: [
            TextButton(
              onPressed: saving
                  ? null
                  : () => Navigator.of(dialogCtx).pop(false),
              child: Text(l?.actionCancel ?? 'Cancel'),
            ),
            ElevatedButton(
              onPressed: saving
                  ? null
                  : () async {
                      final desc = descCtrl.text.trim();
                      final paise =
                          MoneyAmount.tryParseInputToPaise(amtCtrl.text);
                      if (desc.isEmpty) {
                        setModalState(
                          () => err =
                              l?.splitErrEnterDesc ?? 'Enter a description.',
                        );
                        return;
                      }
                      if (paise == null || paise <= 0) {
                        setModalState(
                          () => err =
                              l?.splitErrEnterValidAmount ??
                              'Enter a valid amount.',
                        );
                        return;
                      }
                      setModalState(() {
                        saving = true;
                        err = null;
                      });
                      try {
                        await ref.read(splitRepositoryProvider).updateExpense(
                              splitId: group.id,
                              expenseId: expense.id,
                              description: desc,
                              amountPaise: paise,
                            );
                        ref.invalidate(splitGroupsProvider);
                        if (dialogCtx.mounted) {
                          Navigator.of(dialogCtx).pop(true);
                        }
                      } catch (_) {
                        setModalState(() {
                          saving = false;
                          err =
                              l?.splitErrUpdateExpense ??
                              'Could not update expense.';
                        });
                      }
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF17633D),
                foregroundColor: Colors.white,
              ),
              child: Text(l?.incomeActionSave ?? 'Save'),
            ),
          ],
        ),
      ),
    );
    descCtrl.dispose();
    amtCtrl.dispose();
    if (updated == true && mounted) {
      AppSnackbar.show(
        context,
        l?.splitExpenseUpdated ?? 'Expense updated.',
        type: SnackType.success,
      );
    }
  }

  Widget _buildDetailView(SplitGroup group, bool isMobile) {
    final l = _l10n;
    final currency = (group.currency ?? 'INR').toUpperCase();
    final summary = group.computeBalanceSummary(
      pairs: _groupPairs[group.id] ?? const [],
    );
    final filteredExpenses = summary.regularExpenses.where((e) {
      if (_expenseSearchQuery.trim().isEmpty) return true;
      return e.description.toLowerCase().contains(
            _expenseSearchQuery.trim().toLowerCase(),
          );
    }).toList();

    final actionBar = Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      runSpacing: 10,
      spacing: 10,
      children: [
        InkWell(
          onTap: () => setState(() => _selectedSplitId = null),
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  LucideIcons.chevronLeft,
                  size: 16,
                  color: Color(0xFF17633D),
                ),
                const SizedBox(width: 4),
                Text(
                  l?.splitBackToAllTickets ?? 'Back to all tickets',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF17633D),
                  ),
                ),
              ],
            ),
          ),
        ),
        Wrap(
          spacing: 10,
          runSpacing: 8,
          children: [
            OutlinedButton.icon(
              onPressed: () => _openInviteDialog(group),
              icon: const Icon(LucideIcons.userPlus, size: 15),
              label: Text(l?.splitInviteMemberBtn ?? '+ Invite Member'),
              style: OutlinedButton.styleFrom(
                backgroundColor: const Color(0xFFECFDF5),
                foregroundColor: const Color(0xFF17633D),
                side: const BorderSide(color: Color(0xFFA7F3D0)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 11,
                ),
              ),
            ),
            ElevatedButton.icon(
              onPressed: () => _openAddExpenseDialog(group),
              icon: const Icon(LucideIcons.plus, size: 15),
              label: Text(l?.splitAddExpenseBtn ?? 'Add Expense'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF17633D),
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 11,
                ),
              ),
            ),
          ],
        ),
      ],
    );

    final summaryBanner = Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5ECE7)),
      ),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        runSpacing: 14,
        spacing: 14,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  _pillBadge(
                    l?.splitCurrencyGroupUpper(currency) ?? '$currency GROUP',
                    bg: const Color(0xFFF1F5F9),
                    fg: const Color(0xFF475569),
                  ),
                  _pillBadge(
                    l?.splitAdminCreatorUpper ?? 'ADMIN / CREATOR',
                    icon: LucideIcons.crown,
                    bg: const Color(0xFFF3E8FF),
                    fg: const Color(0xFF7C3AED),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                group.title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF0F172A),
                ),
              ),
              if ((group.description ?? '').isNotEmpty) ...[
                const SizedBox(height: 4),
                Text(
                  group.description!,
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: Color(0xFF64748B),
                  ),
                ),
              ],
            ],
          ),
          Column(
            crossAxisAlignment: isMobile
                ? CrossAxisAlignment.start
                : CrossAxisAlignment.end,
            children: [
              Text(
                l?.splitTotalGroupOutlayUpper ?? 'TOTAL GROUP OUTLAY',
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.5,
                  color: Color(0xFF94A3B8),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                MoneyAmount.formatRupees(
                  group.totalAmountPaise,
                  withSpace: false,
                ),
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF17633D),
                ),
              ),
            ],
          ),
        ],
      ),
    );

    final loggedExpensesSection = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              l?.splitLoggedExpensesUpper ?? 'LOGGED EXPENSES',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.4,
                color: Color(0xFF0F172A),
              ),
            ),
            const SizedBox(width: 8),
            _pillBadge(
              l?.splitSessionsCount(summary.regularExpenses.length) ??
                  '${summary.regularExpenses.length} Sessions',
              bg: const Color(0xFFF1F5F9),
              fg: const Color(0xFF475569),
            ),
            const Spacer(),
            _smallSquareIconBtn(
              icon: LucideIcons.search,
              onTap: () => setState(() => _showExpenseSearch = !_showExpenseSearch),
            ),
            const SizedBox(width: 6),
            _smallSquareIconBtn(
              icon: LucideIcons.share2,
              onTap: () => _shareSplitSummary(group),
            ),
            const SizedBox(width: 6),
            _smallSquareIconBtn(
              icon: LucideIcons.download,
              onTap: () => _downloadSplitPdf(group),
            ),
          ],
        ),
        if (_showExpenseSearch) ...[
          const SizedBox(height: 10),
          TextField(
            onChanged: (v) => setState(() => _expenseSearchQuery = v),
            decoration: InputDecoration(
              hintText: l?.splitFilterExpensesHint ?? 'Filter expenses...',
              isDense: true,
              filled: true,
              fillColor: Colors.white,
              prefixIcon: const Icon(LucideIcons.search, size: 15),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
              ),
            ),
          ),
        ],
        const SizedBox(height: 12),
        if (filteredExpenses.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 44),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: const Color(0xFFCBD5E1),
                style: BorderStyle.solid,
              ),
            ),
            child: Column(
              children: [
                const Icon(
                  LucideIcons.receiptText,
                  size: 30,
                  color: Color(0xFFCBD5E1),
                ),
                const SizedBox(height: 12),
                Text(
                  l?.splitNoExpensesFound ?? 'No Expenses Found',
                  style: const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF0F172A),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  l?.splitNoExpensesDesc ??
                      'Click "+ Add Expense" to record dinners, travel costs, or team bills in this split ticket.',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF64748B),
                  ),
                ),
              ],
            ),
          )
        else
          Column(
            children: filteredExpenses.map((e) {
              final isExpanded = _selectedExpenseId == e.id;
              final payer = group.resolvePayer(e);
              final payerLabel = payer?.name ?? e.paidBy ?? '-';
              final splitRaw = (e.splitType ?? 'equal').trim().toLowerCase();
              final splitLabel = splitRaw == 'equal' || splitRaw.isEmpty
                  ? (l?.splitEqualSplit ?? 'Equal Split')
                  : '${splitRaw[0].toUpperCase()}${splitRaw.substring(1)} ${l?.splitTypeLabel ?? 'Split'}';

              final participantCount = group.participants.isEmpty
                  ? 1
                  : group.participants.length;
              final baseShare = e.amountPaise ~/ participantCount;
              var rem = e.amountPaise % participantCount;

              final splitBadge = Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFEFF6FF),
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(
                    color: const Color(0xFFBFDBFE),
                  ),
                ),
                child: Text(
                  splitLabel,
                  style: const TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF2563EB),
                  ),
                ),
              );

              final metaWrap = Wrap(
                spacing: 6,
                runSpacing: 4,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  if (isMobile) splitBadge,
                  Text(
                    l?.splitPaidBy(payerLabel) ?? 'Paid by $payerLabel',
                    style: const TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF475569),
                    ),
                  ),
                  const Text(
                    '\u2022',
                    style: TextStyle(
                      fontSize: 11,
                      color: Color(0xFF94A3B8),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 7,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(
                        color: const Color(0xFFE2E8F0),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          LucideIcons.calendar,
                          size: 11,
                          color: Color(0xFF64748B),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          e.date ?? '-',
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );

              return Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 12),
                padding: EdgeInsets.all(isMobile ? 12 : 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: isExpanded
                        ? const Color(0xFFCBD5E1)
                        : const Color(0xFFE5ECE7),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InkWell(
                      borderRadius: BorderRadius.circular(10),
                      onTap: () {
                        setState(() {
                          _selectedExpenseId = isExpanded ? null : e.id;
                        });
                      },
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                isExpanded
                                    ? LucideIcons.chevronDown
                                    : LucideIcons.chevronRight,
                                size: 16,
                                color: const Color(0xFF64748B),
                              ),
                              SizedBox(width: isMobile ? 6 : 10),
                              Container(
                                width: isMobile ? 32 : 36,
                                height: isMobile ? 32 : 36,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF8FAFC),
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: const Color(0xFFE2E8F0),
                                  ),
                                ),
                                child: const Icon(
                                  LucideIcons.receiptText,
                                  size: 16,
                                  color: Color(0xFF475569),
                                ),
                              ),
                              SizedBox(width: isMobile ? 8 : 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Wrap(
                                      spacing: 8,
                                      runSpacing: 4,
                                      crossAxisAlignment:
                                          WrapCrossAlignment.center,
                                      children: [
                                        Text(
                                          e.description,
                                          style: const TextStyle(
                                            fontSize: 14.5,
                                            fontWeight: FontWeight.w800,
                                            color: Color(0xFF0F172A),
                                          ),
                                        ),
                                        if (!isMobile) splitBadge,
                                      ],
                                    ),
                                    if (!isMobile) ...[
                                      const SizedBox(height: 5),
                                      metaWrap,
                                    ],
                                  ],
                                ),
                              ),
                              SizedBox(width: isMobile ? 6 : 10),
                              Text(
                                MoneyAmount.formatRupees(
                                  e.amountPaise,
                                  withSpace: false,
                                ),
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF0F172A),
                                ),
                              ),
                              const SizedBox(width: 2),
                              IconButton(
                                icon: const Icon(
                                  LucideIcons.pencil,
                                  size: 14,
                                  color: Color(0xFF94A3B8),
                                ),
                                padding: EdgeInsets.zero,
                                constraints: const BoxConstraints(
                                  minWidth: 24,
                                  minHeight: 24,
                                ),
                                onPressed: () =>
                                    _openEditExpenseDialog(group, e),
                              ),
                              IconButton(
                                icon: const Icon(
                                  LucideIcons.x,
                                  size: 15,
                                  color: Color(0xFF94A3B8),
                                ),
                                padding: EdgeInsets.zero,
                                constraints: const BoxConstraints(
                                  minWidth: 24,
                                  minHeight: 24,
                                ),
                                onPressed: () => _runBusyAction(
                                  'del_exp_${e.id}',
                                  () => ref
                                      .read(splitMutationProvider)
                                      .deleteExpense(
                                        splitId: group.id,
                                        expenseId: e.id,
                                      ),
                                  successMessage:
                                      l?.splitExpenseRemoved ??
                                      'Expense removed.',
                                ),
                              ),
                            ],
                          ),
                          if (isMobile) ...[
                            const SizedBox(height: 8),
                            Padding(
                              padding: const EdgeInsets.only(left: 22),
                              child: metaWrap,
                            ),
                          ],
                        ],
                      ),
                    ),
                    if (isExpanded) ...[
                      const Divider(height: 24, color: Color(0xFFF1F5F9)),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFAFBFD),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: const Color(0xFFE2E8F0)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l?.splitIndividualBalancesUpper ??
                                  'INDIVIDUAL BALANCES',
                              style: const TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.5,
                                color: Color(0xFF64748B),
                              ),
                            ),
                            const SizedBox(height: 10),
                            ...group.participants.map((p) {
                              final bal = summary
                                  .balancesByKey[group.participantKey(p)];
                              final net = bal?.netBalancePaise ?? 0;
                              return Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 5,
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      p.name,
                                      style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w700,
                                        color: Color(0xFF0F172A),
                                      ),
                                    ),
                                    Text(
                                      _formatRupeesDecimal(net),
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w800,
                                        color: net < 0
                                            ? const Color(0xFFDC2626)
                                            : (net > 0
                                                  ? const Color(0xFF15803D)
                                                  : const Color(0xFF64748B)),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFAFBFD),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: const Color(0xFFE2E8F0)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  l?.splitShareAllocationsUpper ??
                                      'SHARE ALLOCATIONS',
                                  style: const TextStyle(
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 0.5,
                                    color: Color(0xFF64748B),
                                  ),
                                ),
                                Text(
                                  splitLabel,
                                  style: const TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF475569),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            ...group.participants.map((p) {
                              final extra = rem > 0 ? 1 : 0;
                              if (rem > 0) rem--;
                              final share = baseShare + extra;
                              return Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 5,
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      p.name,
                                      style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w700,
                                        color: Color(0xFF0F172A),
                                      ),
                                    ),
                                    Text(
                                      _formatRupeesDecimal(share),
                                      style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w800,
                                        color: Color(0xFF0F172A),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: const Color(0xFF0B1221),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l?.splitSimplifiedDebtsUpper ??
                                  'SIMPLIFIED DEBTS',
                              style: const TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.5,
                                color: Color(0xFF94A3B8),
                              ),
                            ),
                            const SizedBox(height: 12),
                            if (summary.simplifiedDebts.isEmpty)
                              Text(
                                l?.splitAllSettledForExpense ??
                                    'All balances settled for this expense',
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF34D399),
                                ),
                              )
                            else
                              ...summary.simplifiedDebts.map((debt) {
                                final settleBusyKey =
                                    'settle_${group.participantKey(debt.from)}_${group.participantKey(debt.to)}';
                                final isBusy =
                                    _busyKeys.contains(settleBusyKey);
                                return Container(
                                  margin: const EdgeInsets.only(bottom: 8),
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF131E33),
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                      color: const Color(0xFF1E293B),
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              l?.splitOwes(
                                                    debt.from.name,
                                                    debt.to.name,
                                                  ) ??
                                                  '${debt.from.name} owes ${debt.to.name}',
                                              style: const TextStyle(
                                                fontSize: 12.5,
                                                fontWeight: FontWeight.w700,
                                                color: Colors.white,
                                              ),
                                            ),
                                            const SizedBox(height: 3),
                                            Text(
                                              MoneyAmount.formatRupees(
                                                debt.amountPaise,
                                                withSpace: false,
                                              ),
                                              style: const TextStyle(
                                                fontSize: 15,
                                                fontWeight: FontWeight.w800,
                                                color: Color(0xFF38BDF8),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      OutlinedButton(
                                        onPressed: isBusy
                                            ? null
                                            : () =>
                                                _openCustomSettlementDialog(
                                                  group,
                                                  debt,
                                                  summary,
                                                ),
                                        style: OutlinedButton.styleFrom(
                                          backgroundColor:
                                              const Color(0xFF1E293B),
                                          foregroundColor: Colors.white,
                                          side: const BorderSide(
                                            color: Color(0xFF334155),
                                          ),
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 10,
                                            vertical: 7,
                                          ),
                                          minimumSize: Size.zero,
                                          tapTargetSize:
                                              MaterialTapTargetSize.shrinkWrap,
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                          textStyle: const TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        child: Text(
                                          l?.splitCustomPay ?? 'Custom Pay',
                                        ),
                                      ),
                                      const SizedBox(width: 6),
                                      ElevatedButton(
                                        onPressed: isBusy
                                            ? null
                                            : () =>
                                                _settleDebtFull(group, debt),
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor:
                                              const Color(0xFF10B981),
                                          foregroundColor: Colors.white,
                                          elevation: 0,
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 12,
                                            vertical: 7,
                                          ),
                                          minimumSize: Size.zero,
                                          tapTargetSize:
                                              MaterialTapTargetSize.shrinkWrap,
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                          textStyle: const TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        child: Text(l?.splitSettle ?? 'Settle'),
                                      ),
                                    ],
                                  ),
                                );
                              }),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              );
            }).toList(),
          ),
      ],
    );

    final rightPanel = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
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
                    child: Wrap(
                      spacing: 8,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          l?.splitMembersBalancesCount(
                                group.participants.length,
                              ) ??
                              'Members & Balances (${group.participants.length})',
                          style: const TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF0F172A),
                          ),
                        ),
                        _pillBadge(
                          currency,
                          bg: const Color(0xFFEFF6FF),
                          fg: const Color(0xFF2563EB),
                        ),
                      ],
                    ),
                  ),
                  OutlinedButton.icon(
                    onPressed: () => _openInviteDialog(group),
                    icon: const Icon(LucideIcons.userPlus, size: 13),
                    label: Text(l?.splitInviteShort ?? '+ Invite'),
                    style: OutlinedButton.styleFrom(
                      backgroundColor: const Color(0xFFECFDF5),
                      foregroundColor: const Color(0xFF17633D),
                      side: const BorderSide(color: Color(0xFFA7F3D0)),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      textStyle: const TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(width: 4),
                  InkWell(
                    onTap: () =>
                        setState(() => _membersExpanded = !_membersExpanded),
                    child: Icon(
                      _membersExpanded
                          ? LucideIcons.chevronDown
                          : LucideIcons.chevronRight,
                      size: 16,
                      color: const Color(0xFF64748B),
                    ),
                  ),
                ],
              ),
              if (_membersExpanded) ...[
                const SizedBox(height: 14),
                ...group.participants.asMap().entries.map((entry) {
                  final idx = entry.key;
                  final p = entry.value;
                  final roleLower = (p.role ?? '').trim().toLowerCase();
                  final isCreator =
                      idx == 0 || roleLower.contains('creator');
                  final isMemberAdmin =
                      p.isAdmin || roleLower.contains('admin');
                  final isEditAccess =
                      !isMemberAdmin && roleLower.contains('edit');
                  final statusLower = (p.status ?? '').trim().toLowerCase();
                  final isPendingInvite = statusLower == 'pending';

                  final Color roleBg;
                  final Color roleBorder;
                  final Color roleFg;
                  final IconData roleIcon;
                  final String roleLabel;
                  if (isMemberAdmin) {
                    roleBg = const Color(0xFFECFDF5);
                    roleBorder = const Color(0xFF6EE7B7);
                    roleFg = const Color(0xFF065F46);
                    roleIcon = LucideIcons.crown;
                    roleLabel = l?.peopleRoleAdmin ?? 'Admin';
                  } else if (isEditAccess) {
                    roleBg = const Color(0xFFEFF6FF);
                    roleBorder = const Color(0xFF93C5FD);
                    roleFg = const Color(0xFF1D4ED8);
                    roleIcon = LucideIcons.pencil;
                    roleLabel = l?.splitEditAccess ?? 'Edit Access';
                  } else {
                    roleBg = const Color(0xFFFFFBEB);
                    roleBorder = const Color(0xFFFCD34D);
                    roleFg = const Color(0xFFB45309);
                    roleIcon = LucideIcons.eye;
                    roleLabel = l?.splitViewOnly ?? 'View Only';
                  }

                  Future<void> changeRole(String newRole) async {
                    final memberId = (p.id ?? '').trim();
                    final memberEmail = (p.bnxmail ?? '').trim();
                    if (memberId.isEmpty && memberEmail.isEmpty) return;
                    try {
                      await ref
                          .read(splitMutationProvider)
                          .updateMemberRole(
                            splitId: group.id,
                            memberId: memberId,
                            email: memberEmail,
                            role: newRole,
                          );
                      if (mounted) {
                        AppSnackbar.show(
                          context,
                          l?.splitMemberPermsUpdated ??
                              'Member permissions updated.',
                          type: SnackType.success,
                        );
                      }
                    } catch (e) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(e.toString()),
                            backgroundColor: const Color(0xFFDC2626),
                          ),
                        );
                      }
                    }
                  }

                  final memberBalance =
                      summary.balancesByKey[group.participantKey(p)];
                  final chargedPaise = memberBalance?.chargedPaise ?? 0;
                  final paidPaise = memberBalance?.paidPaise ?? 0;
                  final netPaise = memberBalance?.netBalancePaise ?? 0;
                  final isMemberSettled =
                      group.expenses.isNotEmpty && netPaise == 0;

                  return Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isPendingInvite
                          ? const Color(0xFFFFFDF7)
                          : const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: isPendingInvite
                            ? const Color(0xFFF59E0B)
                            : const Color(0xFFE2E8F0),
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Wrap(
                                spacing: 6,
                                runSpacing: 6,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  Text(
                                    p.name,
                                    style: const TextStyle(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w800,
                                      color: Color(0xFF0F172A),
                                    ),
                                  ),
                                  if (isCreator)
                                    _pillBadge(
                                      l?.splitCreatorAdmin ?? 'Creator & Admin',
                                      icon: LucideIcons.crown,
                                      bg: const Color(0xFF17633D),
                                      fg: Colors.white,
                                    )
                                  else ...[
                                    PopupMenuButton<String>(
                                      color: Colors.white,
                                      elevation: 6,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                        side: const BorderSide(
                                          color: Color(0xFFE2E8F0),
                                        ),
                                      ),
                                      onSelected: changeRole,
                                      itemBuilder: (context) => [
                                        PopupMenuItem<String>(
                                          value: 'Admin',
                                          padding: EdgeInsets.zero,
                                          child: Container(
                                            width: double.infinity,
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 14,
                                              vertical: 10,
                                            ),
                                            color: isMemberAdmin
                                                ? const Color(0xFF1D4ED8)
                                                : Colors.transparent,
                                            child: Row(
                                              children: [
                                                Icon(
                                                  LucideIcons.crown,
                                                  size: 14,
                                                  color: isMemberAdmin
                                                      ? Colors.white
                                                      : const Color(0xFFD97706),
                                                ),
                                                const SizedBox(width: 8),
                                                Text(
                                                  l?.peopleRoleAdmin ?? 'Admin',
                                                  style: TextStyle(
                                                    fontSize: 13,
                                                    fontWeight: FontWeight.w600,
                                                    color: isMemberAdmin
                                                        ? Colors.white
                                                        : const Color(
                                                            0xFF0F172A,
                                                          ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        PopupMenuItem<String>(
                                          value: 'Edit Access',
                                          padding: EdgeInsets.zero,
                                          child: Container(
                                            width: double.infinity,
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 14,
                                              vertical: 10,
                                            ),
                                            color: isEditAccess
                                                ? const Color(0xFF1D4ED8)
                                                : Colors.transparent,
                                            child: Row(
                                              children: [
                                                Icon(
                                                  LucideIcons.pencil,
                                                  size: 14,
                                                  color: isEditAccess
                                                      ? Colors.white
                                                      : const Color(0xFFEA580C),
                                                ),
                                                const SizedBox(width: 8),
                                                Text(
                                                  'Edit Access',
                                                  style: TextStyle(
                                                    fontSize: 13,
                                                    fontWeight: FontWeight.w600,
                                                    color: isEditAccess
                                                        ? Colors.white
                                                        : const Color(
                                                            0xFF0369A1,
                                                          ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        PopupMenuItem<String>(
                                          value: 'View Only',
                                          padding: EdgeInsets.zero,
                                          child: Container(
                                            width: double.infinity,
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 14,
                                              vertical: 10,
                                            ),
                                            color:
                                                (!isMemberAdmin &&
                                                    !isEditAccess)
                                                ? const Color(0xFF1D4ED8)
                                                : Colors.transparent,
                                            child: Row(
                                              children: [
                                                Icon(
                                                  LucideIcons.eye,
                                                  size: 14,
                                                  color:
                                                      (!isMemberAdmin &&
                                                          !isEditAccess)
                                                      ? Colors.white
                                                      : const Color(0xFF64748B),
                                                ),
                                                const SizedBox(width: 8),
                                                Text(
                                                  l?.splitViewOnly ??
                                                      'View Only',
                                                  style: TextStyle(
                                                    fontSize: 13,
                                                    fontWeight: FontWeight.w600,
                                                    color:
                                                        (!isMemberAdmin &&
                                                            !isEditAccess)
                                                        ? Colors.white
                                                        : const Color(
                                                            0xFF0369A1,
                                                          ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 9,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: roleBg,
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          border:
                                              Border.all(color: roleBorder),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Icon(
                                              roleIcon,
                                              size: 12,
                                              color: roleFg,
                                            ),
                                            const SizedBox(width: 5),
                                            Text(
                                              roleLabel,
                                              style: TextStyle(
                                                fontSize: 11,
                                                fontWeight: FontWeight.w700,
                                                color: roleFg,
                                              ),
                                            ),
                                            const SizedBox(width: 4),
                                            Icon(
                                              LucideIcons.chevronDown,
                                              size: 12,
                                              color: roleFg,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    if (!isMemberAdmin)
                                      InkWell(
                                        borderRadius:
                                            BorderRadius.circular(8),
                                        onTap: () => changeRole('Admin'),
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 9,
                                            vertical: 4,
                                          ),
                                          decoration: BoxDecoration(
                                            color: const Color(0xFFECFDF5),
                                            borderRadius:
                                                BorderRadius.circular(8),
                                            border: Border.all(
                                              color: const Color(0xFFA7F3D0),
                                            ),
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              const Icon(
                                                LucideIcons.crown,
                                                size: 12,
                                                color: Color(0xFF065F46),
                                              ),
                                              const SizedBox(width: 4),
                                              Text(
                                                l?.splitMakeAdmin ??
                                                    'Make Admin',
                                                style: const TextStyle(
                                                  fontSize: 11,
                                                  fontWeight: FontWeight.w700,
                                                  color: Color(0xFF065F46),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    _pillBadge(
                                      isPendingInvite
                                          ? (l?.peoplePendingInvite ??
                                                'Pending Invite')
                                          : (l?.splitJoined ?? 'Joined'),
                                      icon: isPendingInvite
                                          ? LucideIcons.clock
                                          : LucideIcons.check,
                                      bg: isPendingInvite
                                          ? const Color(0xFFFFFBEB)
                                          : const Color(0xFFECFDF5),
                                      fg: isPendingInvite
                                          ? const Color(0xFFB45309)
                                          : const Color(0xFF15803D),
                                    ),
                                    if (!isPendingInvite && isMemberSettled)
                                      _pillBadge(
                                        l?.peopleSettled ?? 'Settled',
                                        icon: LucideIcons.check,
                                        bg: const Color(0xFFECFDF5),
                                        fg: const Color(0xFF15803D),
                                      ),
                                  ],
                                ],
                              ),
                              if ((p.bnxmail ?? '').isNotEmpty) ...[
                                const SizedBox(height: 2),
                                Text(
                                  p.bnxmail!,
                                  style: const TextStyle(
                                    fontSize: 11.5,
                                    color: Color(0xFF64748B),
                                  ),
                                ),
                              ],
                              if (isPendingInvite) ...[
                                const SizedBox(height: 8),
                                Wrap(
                                  spacing: 8,
                                  runSpacing: 6,
                                  children: [
                                    InkWell(
                                      borderRadius: BorderRadius.circular(8),
                                      onTap: () => _runBusyAction(
                                        'accept_behalf_${group.participantKey(p)}',
                                        () => ref
                                            .read(splitMutationProvider)
                                            .respondToInvitation(
                                              splitId: group.id,
                                              action: 'accepted',
                                              email: p.bnxmail,
                                              memberId: p.id,
                                            ),
                                        successMessage:
                                            l?.splitAcceptedInviteFor(p.name) ??
                                            'Accepted invite for ${p.name}.',
                                      ),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 5,
                                        ),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFFECFDF5),
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            const Icon(
                                              LucideIcons.check,
                                              size: 12,
                                              color: Color(0xFF15803D),
                                            ),
                                            const SizedBox(width: 5),
                                            Text(
                                              l?.splitAcceptOnBehalf ??
                                                  'Accept on Behalf',
                                              style: const TextStyle(
                                                fontSize: 11,
                                                fontWeight: FontWeight.w700,
                                                color: Color(0xFF15803D),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    if ((p.bnxmail ?? '').trim().isNotEmpty)
                                      InkWell(
                                        borderRadius: BorderRadius.circular(8),
                                        onTap: () => _runBusyAction(
                                          'resend_inv_${group.participantKey(p)}',
                                          () => ref
                                              .read(splitMutationProvider)
                                              .inviteParticipant(
                                                splitId: group.id,
                                                bnxmail: p.bnxmail!.trim(),
                                              ),
                                          successMessage:
                                              l?.splitInvitationResentTo(
                                                p.bnxmail!,
                                              ) ??
                                              'Invitation resent to ${p.bnxmail}.',
                                        ),
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 10,
                                            vertical: 5,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius:
                                                BorderRadius.circular(8),
                                            border: Border.all(
                                              color: const Color(0xFFE2E8F0),
                                            ),
                                          ),
                                          child: Text(
                                            l?.splitResendInvite ??
                                                'Resend Invite',
                                            style: const TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.w700,
                                              color: Color(0xFF0F172A),
                                            ),
                                          ),
                                        ),
                                      ),
                                    InkWell(
                                      borderRadius: BorderRadius.circular(8),
                                      onTap: () => _runBusyAction(
                                        'remove_mem_${group.participantKey(p)}',
                                        () => ref
                                            .read(splitMutationProvider)
                                            .removeParticipant(
                                              splitId: group.id,
                                              participantId:
                                                  group.participantKey(p),
                                            ),
                                        successMessage:
                                            l?.splitRemovedFromTicket(p.name) ??
                                            'Removed ${p.name} from ticket.',
                                      ),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 5,
                                        ),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFFFEF2F2),
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                        child: Text(
                                          l?.peopleRemove ?? 'Remove',
                                          style: const TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w700,
                                            color: Color(0xFFDC2626),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                              const SizedBox(height: 6),
                              Text(
                                l?.splitChargedPaidLine(
                                      MoneyAmount.formatRupees(
                                        chargedPaise,
                                        withSpace: false,
                                      ),
                                      MoneyAmount.formatRupees(
                                        paidPaise,
                                        withSpace: false,
                                      ),
                                    ) ??
                                    'Charged ${MoneyAmount.formatRupees(chargedPaise, withSpace: false)}, Paid ${MoneyAmount.formatRupees(paidPaise, withSpace: false)}',
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: Color(0xFF64748B),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          netPaise > 0
                              ? '+${MoneyAmount.formatRupees(netPaise, withSpace: false)}'
                              : (netPaise < 0
                                    ? '-${MoneyAmount.formatRupees(-netPaise, withSpace: false)}'
                                    : '₹0'),
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                            color: netPaise > 0
                                ? const Color(0xFF15803D)
                                : (netPaise < 0
                                      ? const Color(0xFFDC2626)
                                      : const Color(0xFF475569)),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ],
            ],
          ),
        ),
        const SizedBox(height: 14),
        Container(
          key: _simplifiedDebtsKey,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFF0B1221),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    l?.splitSimplifiedDebtsUpper ?? 'SIMPLIFIED DEBTS',
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.5,
                      color: Color(0xFF94A3B8),
                    ),
                  ),
                  if (group.participants.length >= 2)
                    OutlinedButton.icon(
                      onPressed: () => _openPairCombineDialog(group),
                      icon: const Icon(
                        LucideIcons.users,
                        size: 13,
                        color: Color(0xFF34D399),
                      ),
                      label: Text(
                        l?.splitPairCombine ?? 'Pair / Combine',
                        style: const TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF34D399),
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        backgroundColor: const Color(0xFF0F2422),
                        side: const BorderSide(color: Color(0xFF065F46)),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              if (summary.simplifiedDebts.isEmpty) ...[
                const SizedBox(height: 8),
                Center(
                  child: Column(
                    children: [
                      Container(
                        width: 34,
                        height: 34,
                        decoration: BoxDecoration(
                          color: const Color(0xFF064E3B),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: const Icon(
                          LucideIcons.check,
                          size: 16,
                          color: Color(0xFF34D399),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        summary.regularExpenses.isEmpty
                            ? (l?.splitNoExpensesRecordedYet ??
                                  'No expenses recorded yet')
                            : (l?.splitAllBalancesSimplified(
                                    summary.regularExpenses.length,
                                  ) ??
                                  'All balances simplified for ${summary.regularExpenses.length} expenses'),
                        style: const TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
              ] else
                ...summary.simplifiedDebts.map((debt) {
                  final settleBusyKey =
                      'settle_${group.participantKey(debt.from)}_${group.participantKey(debt.to)}';
                  final isBusy = _busyKeys.contains(settleBusyKey);
                  return Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFF131E33),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFF1E293B)),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l?.splitOwes(debt.from.name, debt.to.name) ??
                                    '${debt.from.name} owes ${debt.to.name}',
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                MoneyAmount.formatRupees(
                                  debt.amountPaise,
                                  withSpace: false,
                                ),
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF38BDF8),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        OutlinedButton(
                          onPressed: isBusy
                              ? null
                              : () => _openCustomSettlementDialog(
                                  group,
                                  debt,
                                  summary,
                                ),
                          style: OutlinedButton.styleFrom(
                            backgroundColor: const Color(0xFF1E293B),
                            foregroundColor: Colors.white,
                            side: const BorderSide(color: Color(0xFF334155)),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            textStyle: const TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          child: Text(l?.splitCustomPay ?? 'Custom Pay'),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: isBusy
                              ? null
                              : () => _settleDebtFull(group, debt),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF10B981),
                            foregroundColor: Colors.white,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 8,
                            ),
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            textStyle: const TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          child: isBusy
                              ? const SizedBox(
                                  width: 12,
                                  height: 12,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                              : Text(l?.splitSettle ?? 'Settle'),
                        ),
                      ],
                    ),
                  );
                }),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                const Icon(
                  LucideIcons.check,
                  size: 14,
                  color: Color(0xFF16A34A),
                ),
                const SizedBox(width: 6),
                Text(
                  l?.splitSettlementsCountUpper(summary.settlements.length) ??
                      'SETTLEMENTS (${summary.settlements.length})',
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF0F172A),
                  ),
                ),
              ],
            ),
            Text(
              l?.splitSettledAmount(
                    MoneyAmount.formatRupees(
                      summary.totalSettledPaise,
                      withSpace: false,
                    ),
                  ) ??
                  'Settled: ${MoneyAmount.formatRupees(summary.totalSettledPaise, withSpace: false)}',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: Color(0xFF17633D),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        if (summary.settlements.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
            decoration: BoxDecoration(
              color: const Color(0xFFF0FDF4),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFBBF7D0)),
            ),
            child: Center(
              child: Text(
                l?.splitNoSettlementsYet ?? 'No settlements recorded yet',
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF17633D),
                ),
              ),
            ),
          )
        else
          ...summary.settlements.map((s) {
            final payerName = group.resolvePayer(s)?.name ?? s.paidBy ?? '-';
            return Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xFFF0FDF4),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFBBF7D0)),
              ),
              child: Row(
                children: [
                  Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: const Color(0xFFDCFCE7),
                      borderRadius: BorderRadius.circular(9),
                    ),
                    child: const Icon(
                      LucideIcons.check,
                      size: 16,
                      color: Color(0xFF16A34A),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Wrap(
                          spacing: 6,
                          runSpacing: 4,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Text(
                              s.description,
                              style: const TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF0F172A),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 7,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFDCFCE7),
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(
                                  color: const Color(0xFF86EFAC),
                                ),
                              ),
                              child: Text(
                                l?.splitSettlementBadge ?? 'Settlement',
                                style: const TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF15803D),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 3),
                        Text(
                          '${l?.splitPaidBy(payerName) ?? 'Paid by $payerName'} • ${s.date ?? '-'}',
                          style: const TextStyle(
                            fontSize: 11,
                            color: Color(0xFF15803D),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '+${MoneyAmount.formatRupees(s.amountPaise, withSpace: false)}',
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF15803D),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(
                      LucideIcons.x,
                      size: 15,
                      color: Color(0xFF64748B),
                    ),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(
                      minWidth: 28,
                      minHeight: 28,
                    ),
                    onPressed: () => _runBusyAction(
                      'del_exp_${s.id}',
                      () => ref.read(splitMutationProvider).deleteExpense(
                            splitId: group.id,
                            expenseId: s.id,
                          ),
                      successMessage:
                          l?.splitSettlementRemoved ?? 'Settlement removed.',
                    ),
                  ),
                ],
              ),
            );
          }),
      ],
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        actionBar,
        const SizedBox(height: 14),
        summaryBanner,
        const SizedBox(height: 18),
        if (!isMobile)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 6, child: loggedExpensesSection),
              const SizedBox(width: 18),
              Expanded(flex: 5, child: rightPanel),
            ],
          )
        else ...[
          loggedExpensesSection,
          const SizedBox(height: 18),
          rightPanel,
        ],
      ],
    );
  }

  String _buildSplitSummaryText(SplitGroup group) {
    final buf = StringBuffer()
      ..writeln('${group.title} (${(group.currency ?? 'INR').toUpperCase()})')
      ..writeln(
        'Total Group Outlay: ${MoneyAmount.formatRupees(group.totalAmountPaise, withSpace: false)}',
      )
      ..writeln(
        'Members (${group.participants.length}): '
        '${group.participants.map((p) => p.name).join(', ')}',
      );
    if (group.expenses.isNotEmpty) {
      buf.writeln('\nLogged Expenses:');
      for (final e in group.expenses) {
        buf.writeln(
          '- ${e.description}: ${MoneyAmount.formatRupees(e.amountPaise, withSpace: false)} (Paid by ${e.paidBy ?? '-'}, ${e.date ?? '-'})',
        );
      }
    }
    return buf.toString().trim();
  }

  Future<Uint8List> _buildSplitPdfBytes(SplitGroup group) async {
    final doc = pw.Document();
    doc.addPage(
      pw.MultiPage(
        build: (_) => [
          pw.Text(
            group.title,
            style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 6),
          pw.Text(
            'Total Group Outlay: ${MoneyAmount.formatRupees(group.totalAmountPaise, withSpace: false)}',
            style: const pw.TextStyle(fontSize: 13),
          ),
          pw.SizedBox(height: 4),
          pw.Text(
            'Members (${group.participants.length}): ${group.participants.map((p) => p.name).join(', ')}',
            style: const pw.TextStyle(fontSize: 11),
          ),
          pw.SizedBox(height: 16),
          pw.Text(
            'Logged Expenses (${group.expenses.length})',
            style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 8),
          if (group.expenses.isEmpty)
            pw.Text('No expenses recorded yet.')
          else
            pw.TableHelper.fromTextArray(
              headers: const ['Description', 'Paid By', 'Date', 'Amount'],
              data: group.expenses
                  .map(
                    (e) => [
                      e.description,
                      e.paidBy ?? '-',
                      e.date ?? '-',
                      MoneyAmount.formatRupees(
                        e.amountPaise,
                        withSpace: false,
                      ),
                    ],
                  )
                  .toList(),
            ),
        ],
      ),
    );
    return doc.save();
  }

  String _statementFileName(SplitGroup group) {
    final safeName = group.title
        .trim()
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]+'), '_');
    return '${safeName.isEmpty ? 'split' : safeName}_Statement.pdf';
  }

  Future<void> _shareSplitSummary(SplitGroup group) async {
    final summary = _buildSplitSummaryText(group);
    final navigator = Navigator.of(context, rootNavigator: true);
    final route = DialogRoute<void>(
      context: context,
      builder: (_) => _ShareStatementDialog(
        group: group,
        summaryText: summary,
        onMoreOptions: () async {
          final bytes = await _buildSplitPdfBytes(group);
          await Printing.sharePdf(
            bytes: bytes,
            filename: _statementFileName(group),
          );
        },
        onCopied: () {
          if (mounted) {
            AppSnackbar.show(
              context,
              _l10n?.splitStatementCopied ??
                  'Statement summary copied to clipboard!',
              type: SnackType.success,
            );
          }
        },
      ),
    );
    await navigator.push(route);
    await route.completed;
  }

  Future<void> _downloadSplitPdf(SplitGroup group) async {
    final filename = _statementFileName(group);
    final navigator = Navigator.of(context, rootNavigator: true);
    final route = DialogRoute<void>(
      context: context,
      builder: (_) => _DownloadDocumentDialog(
        filename: filename,
        onDownload: () async {
          final bytes = await _buildSplitPdfBytes(group);
          await Printing.sharePdf(bytes: bytes, filename: filename);
        },
      ),
    );
    await navigator.push(route);
    await route.completed;
  }

  Widget _smallSquareIconBtn({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: Icon(icon, size: 14, color: const Color(0xFF475569)),
      ),
    );
  }

  Widget _buildErrorCard(SplitGroupsState state) {
    final l = _l10n;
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
            state.errorMessage ??
                (l?.splitFailedLoadTickets ?? 'Failed to load split tickets.'),
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 13, color: Color(0xFFB91C1C)),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: () => ref.read(splitGroupsProvider.notifier).refresh(),
            icon: const Icon(LucideIcons.refreshCw, size: 14),
            label: Text(l?.actionRetry ?? 'Retry'),
          ),
        ],
      ),
    );
  }

  Widget _buildSelectAccountCard() {
    final l = _l10n;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5ECE7)),
      ),
      child: Column(
        children: [
          const Icon(
            LucideIcons.shieldAlert,
            size: 28,
            color: Color(0xFF17633D),
          ),
          const SizedBox(height: 12),
          Text(
            l?.incomeSelectAccountTitle ?? 'Select an account',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xFF0F172A),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            l?.splitSelectAccountBody ??
                'Choose an active account in the top bar to load and manage split expenses.',
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12.5, color: Color(0xFF64748B)),
          ),
        ],
      ),
    );
  }
}

class _InviteMemberDialog extends StatefulWidget {
  const _InviteMemberDialog({required this.groupTitle});

  final String groupTitle;

  @override
  State<_InviteMemberDialog> createState() => _InviteMemberDialogState();
}

class _InviteMemberDialogState extends State<_InviteMemberDialog> {
  final TextEditingController _emailCtrl = TextEditingController();
  final TextEditingController _nameCtrl = TextEditingController();
  String _permission = 'view'; // 'edit', 'view', 'admin'
  String? _err;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _nameCtrl.dispose();
    super.dispose();
  }

  AppLocalizations? get _l10n =>
      Localizations.of<AppLocalizations>(context, AppLocalizations);

  void _submit() {
    final l = _l10n;
    final email = _emailCtrl.text.trim();
    if (!email.contains('@')) {
      setState(
        () => _err =
            l?.splitErrValidBnxEmail ??
            'Enter a valid @bnxmail.com email address.',
      );
      return;
    }
    final name = _nameCtrl.text.trim();
    final role = switch (_permission) {
      'admin' => 'admin',
      'edit' => 'editor',
      _ => 'viewer',
    };
    Navigator.of(context).pop(<String, String>{
      'email': email,
      if (name.isNotEmpty) 'name': name,
      'role': role,
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = _l10n;
    final maxHeight =
        (MediaQuery.sizeOf(context).height -
                MediaQuery.viewInsetsOf(context).bottom -
                40)
            .clamp(260.0, 760.0);

    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 500, maxHeight: maxHeight),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: const Color(0xFFECFDF5),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      LucideIcons.userPlus,
                      size: 16,
                      color: Color(0xFF17633D),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      l?.splitInviteMemberTitle ?? 'Invite Member to Split',
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF14532D),
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () => Navigator.of(context).pop(),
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
              const SizedBox(height: 18),
              Text(
                l?.splitMemberEmailUpper ??
                    'MEMBER EMAIL ADDRESS (@BNXMAIL.COM STRICTLY REQUIRED)',
                style: const TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF475569),
                ),
              ),
              const SizedBox(height: 6),
              TextField(
                controller: _emailCtrl,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  hintText: 'colleague@bnxmail.com',
                  errorText: _err,
                  isDense: true,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                l?.splitMemberNameOptionalUpper ?? 'MEMBER NAME (OPTIONAL)',
                style: const TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF475569),
                ),
              ),
              const SizedBox(height: 6),
              TextField(
                controller: _nameCtrl,
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _submit(),
                decoration: InputDecoration(
                  hintText: l?.splitHintRahulSharma ?? 'e.g. Rahul Sharma',
                  isDense: true,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                l?.splitDesignatedPermissionUpper ??
                    'DESIGNATED ACCESS PERMISSION',
                style: const TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF475569),
                ),
              ),
              const SizedBox(height: 8),
              LayoutBuilder(
                builder: (context, constraints) {
                  final stackCards = constraints.maxWidth < 380;
                  final options = [
                    (
                      'edit',
                      LucideIcons.pencil,
                      l?.splitEditAccess ?? 'Edit Access',
                      l?.splitPermEditDesc ?? 'Can record & add expenses',
                    ),
                    (
                      'view',
                      LucideIcons.eye,
                      l?.splitViewOnly ?? 'View Only',
                      l?.splitPermViewDesc ?? 'Can view expenses & balances',
                    ),
                    (
                      'admin',
                      LucideIcons.crown,
                      l?.peopleRoleAdmin ?? 'Admin',
                      l?.splitPermAdminDesc ?? 'Full admin access & controls',
                    ),
                  ];

                  Widget card((String, IconData, String, String) opt) {
                    final selected = _permission == opt.$1;
                    return InkWell(
                      onTap: () => setState(() => _permission = opt.$1),
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: selected
                              ? const Color(0xFFF0FDF4)
                              : Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: selected
                                ? const Color(0xFF17633D)
                                : const Color(0xFFE2E8F0),
                            width: selected ? 1.4 : 1,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  opt.$2,
                                  size: 13,
                                  color: selected
                                      ? const Color(0xFF17633D)
                                      : const Color(0xFF334155),
                                ),
                                const SizedBox(width: 5),
                                Expanded(
                                  child: Text(
                                    opt.$3,
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w800,
                                      color: selected
                                          ? const Color(0xFF14532D)
                                          : const Color(0xFF0F172A),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              opt.$4,
                              style: const TextStyle(
                                fontSize: 10.5,
                                color: Color(0xFF64748B),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  if (stackCards) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (int i = 0; i < options.length; i++) ...[
                          if (i > 0) const SizedBox(height: 8),
                          card(options[i]),
                        ],
                      ],
                    );
                  }

                  return IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(child: card(options[0])),
                        const SizedBox(width: 8),
                        Expanded(child: card(options[1])),
                        const SizedBox(width: 8),
                        Expanded(child: card(options[2])),
                      ],
                    ),
                  );
                },
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      style: TextButton.styleFrom(
                        backgroundColor: const Color(0xFFF1F5F9),
                        foregroundColor: const Color(0xFF334155),
                        padding: const EdgeInsets.symmetric(vertical: 13),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text(
                        l?.actionCancel ?? 'Cancel',
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    flex: 3,
                    child: ElevatedButton.icon(
                      onPressed: _submit,
                      icon: const Icon(LucideIcons.send, size: 15),
                      label: Text(
                        l?.splitSendInvitation ?? 'Send Invitation',
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF14532D),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 13),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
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

class _RecordExpenseDialog extends StatefulWidget {
  const _RecordExpenseDialog({
    required this.group,
    required this.accountKey,
    required this.ref,
  });

  final SplitGroup group;
  final String? accountKey;
  final WidgetRef ref;

  @override
  State<_RecordExpenseDialog> createState() => _RecordExpenseDialogState();
}

class _RecordExpenseDialogState extends State<_RecordExpenseDialog> {
  final TextEditingController _descCtrl = TextEditingController();
  final TextEditingController _amountCtrl = TextEditingController();
  final Map<String, TextEditingController> _shareCtrls = {};

  DateTime _selectedDate = DateTime.now();
  String? _selectedPaidBy;
  bool _splitEqually = true;
  String? _attachmentName;
  String? _err;
  bool _isSubmitting = false;

  String _participantKey(SplitParticipant p) =>
      (p.id ?? p.bnxmail ?? p.name).trim();

  AppLocalizations? get _l10n =>
      Localizations.of<AppLocalizations>(context, AppLocalizations);

  @override
  void initState() {
    super.initState();
    final validParticipants = widget.group.participants
        .where((p) => _participantKey(p).isNotEmpty)
        .toList();
    if (validParticipants.isNotEmpty) {
      _selectedPaidBy = _participantKey(validParticipants.first);
    }
    for (final p in validParticipants) {
      _shareCtrls[_participantKey(p)] = TextEditingController(text: '0.00');
    }
    _amountCtrl.addListener(_syncEqualShares);
  }

  void _syncEqualShares() {
    if (!mounted) return;
    if (_splitEqually) {
      final total = double.tryParse(_amountCtrl.text.trim()) ?? 0;
      final count = _shareCtrls.length;
      final each = count > 0 ? total / count : 0.0;
      for (final ctrl in _shareCtrls.values) {
        ctrl.text = each.toStringAsFixed(2);
      }
    }
    setState(() {});
  }

  @override
  void dispose() {
    _descCtrl.dispose();
    _amountCtrl.dispose();
    for (final c in _shareCtrls.values) {
      c.dispose();
    }
    super.dispose();
  }

  String _formatDate(DateTime d) {
    final dd = d.day.toString().padLeft(2, '0');
    final mm = d.month.toString().padLeft(2, '0');
    return '$dd-$mm-${d.year}';
  }

  Future<void> _pickAttachment() async {
    try {
      final file = await FilePicker.pickFile(
        type: FileType.custom,
        allowedExtensions: const ['png', 'jpg', 'jpeg', 'webp', 'pdf'],
      );
      if (file != null && mounted) {
        setState(() => _attachmentName = file.name);
      }
    } catch (_) {}
  }

  Future<void> _submit() async {
    final desc = _descCtrl.text.trim();
    if (widget.ref.read(transactionAccountContextProvider).userAccountKey !=
        widget.accountKey) {
      setState(
        () => _err =
            _l10n?.peopleErrAccountChanged ??
            'The active account changed. Reopen this form to continue.',
      );
      return;
    }
    final paise = MoneyAmount.tryParseInputToPaise(_amountCtrl.text);
    if (desc.isEmpty) {
      setState(
        () => _err =
            _l10n?.splitErrEnterExpenseDesc ?? 'Enter an expense description.',
      );
      return;
    }
    if (paise == null || paise <= 0) {
      setState(
        () => _err =
            _l10n?.splitErrValidAmountGtZero ?? 'Enter a valid amount > ₹0.',
      );
      return;
    }
    final payerId = _selectedPaidBy;
    if (payerId == null) {
      setState(
        () => _err = _l10n?.splitErrSelectWhoPaid ?? 'Select who paid.',
      );
      return;
    }

    setState(() {
      _isSubmitting = true;
      _err = null;
    });

    final yyyy = _selectedDate.year.toString().padLeft(4, '0');
    final mm = _selectedDate.month.toString().padLeft(2, '0');
    final dd = _selectedDate.day.toString().padLeft(2, '0');
    final isoDate = '$yyyy-$mm-$dd';

    final shares = <String, double>{};
    for (final p in widget.group.participants) {
      final key = _participantKey(p);
      final ctrl = _shareCtrls[key];
      final val = double.tryParse(ctrl?.text.trim() ?? '');
      if (val != null && val > 0) {
        shares[p.name] = val;
      }
    }

    String paidByValue = payerId;
    for (final p in widget.group.participants) {
      if (_participantKey(p) == payerId) {
        paidByValue = p.name;
        break;
      }
    }

    try {
      await widget.ref
          .read(splitMutationProvider)
          .addExpense(
            splitId: widget.group.id,
            description: desc,
            amountPaise: paise,
            paidBy: paidByValue,
            splitType: _splitEqually ? 'equal' : 'custom',
            date: isoDate,
            shares: shares.isNotEmpty ? shares : null,
            documentName: _attachmentName,
          );
      if (!mounted) return;
      Navigator.of(context).pop(true);
    } on SplitMutationException catch (e) {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _err = e.message;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _err = _l10n?.splitErrFailedAddExpense ?? 'Failed to add expense.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = _l10n;
    final maxHeight =
        (MediaQuery.sizeOf(context).height -
                MediaQuery.viewInsetsOf(context).bottom -
                40)
            .clamp(300.0, 820.0);

    final participants = widget.group.participants
        .where((p) => _participantKey(p).isNotEmpty)
        .toList();
    final totalRupees = double.tryParse(_amountCtrl.text.trim()) ?? 0.0;
    final allocatedRupees = _shareCtrls.values.fold<double>(
      0.0,
      (sum, c) => sum + (double.tryParse(c.text.trim()) ?? 0.0),
    );
    final diff = (totalRupees - allocatedRupees).abs();
    final matchesPerfectly = diff < 0.02;

    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 520, maxHeight: maxHeight),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final twoCol = constraints.maxWidth >= 380;

              return Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        LucideIcons.plus,
                        size: 18,
                        color: Color(0xFF17633D),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          l?.splitRecordExpenseTitle ?? 'Record Expense',
                          style: const TextStyle(
                            fontSize: 17.5,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF17633D),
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
                        color: Color(0xFFDC2626),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                  const SizedBox(height: 16),
                  Text(
                    l?.splitExpenseDescription ?? 'Expense Description',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _descCtrl,
                    enabled: !_isSubmitting,
                    decoration: _deco(
                      hint:
                          l?.splitHintDinnerUber ??
                          'e.g. Dinner, Uber, Flight ticket',
                    ),
                  ),
                  const SizedBox(height: 14),
                  if (twoCol)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: _amountField()),
                        const SizedBox(width: 12),
                        Expanded(child: _dateField()),
                      ],
                    )
                  else ...[
                    _amountField(),
                    const SizedBox(height: 12),
                    _dateField(),
                  ],
                  const SizedBox(height: 14),
                  Text(
                    l?.splitWhoPaid ?? 'Who Paid?',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                  const SizedBox(height: 6),
                  DropdownButtonFormField<String>(
                    initialValue: _selectedPaidBy,
                    isExpanded: true,
                    decoration: _deco(),
                    items: participants
                        .map(
                          (p) => DropdownMenuItem<String>(
                            value: _participantKey(p),
                            child: Text(
                              (p.bnxmail ?? '').isNotEmpty
                                  ? '${p.name} (${p.bnxmail})'
                                  : p.name,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: _isSubmitting
                        ? null
                        : (v) => setState(() => _selectedPaidBy = v),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    l?.splitAttachExpensesUpper ?? 'ATTACH YOUR EXPENSES',
                    style: const TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF475569),
                    ),
                  ),
                  const SizedBox(height: 6),
                  InkWell(
                    onTap: _isSubmitting ? null : _pickAttachment,
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        vertical: 16,
                        horizontal: 14,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFFCBD5E1)),
                      ),
                      child: Column(
                        children: [
                          const Icon(
                            LucideIcons.upload,
                            size: 18,
                            color: Color(0xFF17633D),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            _attachmentName ??
                                (l?.splitUploadReceiptPrompt ??
                                    'Click to upload invoice / receipt copy'),
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF0F172A),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            l?.splitSupportsFormats ??
                                'Supports PNG, JPG, WEBP, or PDF (up to 20MB)',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 10.5,
                              color: Color(0xFF64748B),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    l?.splitSplittingProtocol ?? 'Splitting Protocol',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: _protocolBtn(
                          label: l?.splitEquallyBtn ?? 'Split Equally',
                          selected: _splitEqually,
                          onTap: () {
                            setState(() => _splitEqually = true);
                            _syncEqualShares();
                          },
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _protocolBtn(
                          label: l?.splitCustomizeSharesBtn ?? 'Customize Shares',
                          selected: !_splitEqually,
                          onTap: () => setState(() => _splitEqually = false),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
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
                          l?.splitSharesAllocationsUpper ?? 'SHARES ALLOCATIONS',
                          style: const TextStyle(
                            fontSize: 10.5,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF475569),
                          ),
                        ),
                        const SizedBox(height: 10),
                        ...participants.map((p) {
                          final ctrl = _shareCtrls[_participantKey(p)]!;
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    (p.bnxmail ?? '').isNotEmpty
                                        ? '${p.name} (${p.bnxmail})'
                                        : p.name,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF0F172A),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                const Text(
                                  '₹',
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    color: Color(0xFF64748B),
                                  ),
                                ),
                                const SizedBox(width: 6),
                                SizedBox(
                                  width: 88,
                                  child: TextField(
                                    controller: ctrl,
                                    enabled: !_splitEqually && !_isSubmitting,
                                    onChanged: (_) => setState(() {}),
                                    textAlign: TextAlign.right,
                                    keyboardType:
                                        const TextInputType.numberWithOptions(
                                          decimal: true,
                                        ),
                                    decoration: _deco(),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                        const Divider(height: 14, color: Color(0xFFE2E8F0)),
                        Row(
                          children: [
                            Icon(
                              matchesPerfectly
                                  ? LucideIcons.circleAlert
                                  : LucideIcons.triangleAlert,
                              size: 13,
                              color: matchesPerfectly
                                  ? const Color(0xFF17633D)
                                  : const Color(0xFFD97706),
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                matchesPerfectly
                                    ? (l?.splitAllAllocationsMatch ??
                                          'All allocations match total perfectly!')
                                    : (l?.splitRemainingToAllocate(
                                            math.max(
                                                  0,
                                                  totalRupees - allocatedRupees,
                                                ).toStringAsFixed(2),
                                          ) ??
                                          'Remaining to allocate: ₹${math.max(0, totalRupees - allocatedRupees).toStringAsFixed(2)}'),
                                style: TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w700,
                                  color: matchesPerfectly
                                      ? const Color(0xFF17633D)
                                      : const Color(0xFFB45309),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: TextButton(
                          onPressed: _isSubmitting
                              ? null
                              : () => Navigator.of(context).pop(false),
                          style: TextButton.styleFrom(
                            backgroundColor: const Color(0xFFF1F5F9),
                            foregroundColor: const Color(0xFF334155),
                            padding: const EdgeInsets.symmetric(vertical: 13),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: Text(
                            l?.actionCancel ?? 'Cancel',
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        flex: 3,
                        child: ElevatedButton(
                          onPressed: _isSubmitting ? null : _submit,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF17633D),
                            foregroundColor: Colors.white,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(vertical: 13),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: Text(
                            _isSubmitting
                                ? (l?.actionSaving ?? 'Saving...')
                                : (l?.splitLogExpense ?? 'Log Expense'),
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _amountField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _l10n?.splitAmountInrLabel ?? 'Amount (₹)',
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: Color(0xFF0F172A),
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: _amountCtrl,
          enabled: !_isSubmitting,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          inputFormatters: const [
            CurrencyInputFormatter(integerDigits: 12, decimalDigits: 2),
          ],
          decoration: _deco(hint: '0.00'),
        ),
      ],
    );
  }

  Widget _dateField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _l10n?.incomeFieldDate ?? 'Date',
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: Color(0xFF0F172A),
          ),
        ),
        const SizedBox(height: 6),
        InkWell(
          onTap: _isSubmitting
              ? null
              : () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: _selectedDate,
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2050),
                  );
                  if (picked != null && mounted) {
                    setState(() => _selectedDate = picked);
                  }
                },
          borderRadius: BorderRadius.circular(10),
          child: Container(
            height: 44,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _formatDate(_selectedDate),
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF0F172A),
                  ),
                ),
                const Icon(LucideIcons.calendar, size: 15),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _protocolBtn({
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 11),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: selected
                ? const Color(0xFF17633D)
                : const Color(0xFFE2E8F0),
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: selected
                  ? const Color(0xFF17633D)
                  : const Color(0xFF334155),
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration _deco({String? hint}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(fontSize: 13, color: Color(0xFF94A3B8)),
      filled: true,
      fillColor: Colors.white,
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFF17633D), width: 1.3),
      ),
    );
  }
}

class _EditSplitTicketDialog extends StatefulWidget {
  const _EditSplitTicketDialog({
    required this.group,
    required this.accountKey,
    required this.ref,
  });

  final SplitGroup group;
  final String? accountKey;
  final WidgetRef ref;

  @override
  State<_EditSplitTicketDialog> createState() => _EditSplitTicketDialogState();
}

class _EditSplitTicketDialogState extends State<_EditSplitTicketDialog> {
  late final TextEditingController _titleCtrl;
  late final TextEditingController _descCtrl;
  final TextEditingController _partNameCtrl = TextEditingController();
  final TextEditingController _partEmailCtrl = TextEditingController();

  late String _currency;
  String _accessRole = 'Edit Access';
  late List<SplitParticipant> _participants;
  final List<String> _pendingInvites = [];
  String? _err;
  bool _isSubmitting = false;

  static const List<(String, String)> _currencies = [
    ('INR', 'INR (₹)'),
    ('USD', 'USD (\$)'),
    ('EUR', 'EUR (€)'),
    ('GBP', 'GBP (£)'),
  ];

  @override
  void initState() {
    super.initState();
    _titleCtrl = TextEditingController(text: widget.group.title);
    _descCtrl = TextEditingController(text: widget.group.description ?? '');
    final curr = (widget.group.currency ?? 'INR').toUpperCase();
    _currency = _currencies.any((c) => c.$1 == curr) ? curr : 'INR';
    _participants = List<SplitParticipant>.from(widget.group.participants);
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    _partNameCtrl.dispose();
    _partEmailCtrl.dispose();
    super.dispose();
  }

  AppLocalizations? get _l10n =>
      Localizations.of<AppLocalizations>(context, AppLocalizations);

  void _addParticipantLocally() {
    final l = _l10n;
    final email = _partEmailCtrl.text.trim().toLowerCase();
    final name = _partNameCtrl.text.trim();
    if (!RegExp(
      r'^[a-zA-Z0-9._%+-]+@bnxmail\.com$',
      caseSensitive: false,
    ).hasMatch(email)) {
      setState(
        () => _err =
            l?.splitOnlyBnxAllowed ??
            'Only @bnxmail.com email addresses are allowed.',
      );
      return;
    }
    if (_participants.any(
      (p) => (p.bnxmail ?? '').toLowerCase() == email.toLowerCase(),
    )) {
      setState(
        () => _err =
            l?.splitParticipantAlreadyAdded ?? 'Participant already added.',
      );
      return;
    }
    setState(() {
      _err = null;
      _pendingInvites.add(email);
      _participants.add(
        SplitParticipant(
          name: name.isEmpty ? email.split('@').first : name,
          bnxmail: email,
          role: _accessRole,
        ),
      );
      _partNameCtrl.clear();
      _partEmailCtrl.clear();
    });
  }

  Future<void> _saveChanges() async {
    final l = _l10n;
    final title = _titleCtrl.text.trim();
    if (title.isEmpty) {
      setState(
        () => _err =
            l?.splitErrTicketTitleRequired ?? 'Ticket title is required.',
      );
      return;
    }
    if (widget.ref.read(transactionAccountContextProvider).userAccountKey !=
        widget.accountKey) {
      setState(
        () => _err =
            l?.peopleErrAccountChanged ??
            'The active account changed. Reopen this form to continue.',
      );
      return;
    }

    setState(() {
      _isSubmitting = true;
      _err = null;
    });

    try {
      final mutation = widget.ref.read(splitMutationProvider);
      await mutation.updateSplit(
        splitId: widget.group.id,
        title: title,
        description: _descCtrl.text.trim(),
      );
      for (final email in _pendingInvites) {
        await mutation.inviteParticipant(
          splitId: widget.group.id,
          bnxmail: email,
        );
      }
      if (!mounted) return;
      Navigator.of(context).pop(true);
    } on SplitMutationException catch (e) {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _err = e.message;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _err = _l10n?.splitErrUpdateTicket ?? 'Failed to update ticket.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = _l10n;
    final screenSize = MediaQuery.sizeOf(context);
    final isMobile = screenSize.width < 600;
    final keyboardInset = MediaQuery.viewInsetsOf(context).bottom;
    final maxHeight =
        (screenSize.height - keyboardInset - (isMobile ? 24 : 40))
            .clamp(280.0, 820.0);

    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: EdgeInsets.symmetric(
        horizontal: isMobile ? 12 : 16,
        vertical: isMobile ? 12 : 20,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 500, maxHeight: maxHeight),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 20, 22, 12),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      l?.splitEditSplitTicket ?? 'Edit Split Ticket',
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
            ),
            const Divider(height: 1, color: Color(0xFFE5ECE7)),
            Flexible(
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                padding: EdgeInsets.fromLTRB(
                  22,
                  16,
                  22,
                  22 + (isMobile ? keyboardInset : 0),
                ),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final twoCol = constraints.maxWidth >= 380;

                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (_err != null) ...[
                          Text(
                            _err!,
                            style: const TextStyle(
                              color: Color(0xFFDC2626),
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 12),
                        ],
                  Text(
                    l?.splitTicketTitleUpper ?? 'TICKET TITLE',
                    style: const TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF475569),
                    ),
                  ),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _titleCtrl,
                    enabled: !_isSubmitting,
                    decoration: _deco(
                      hint: l?.splitTicketTitleHint ?? 'Ticket title',
                    ),
                  ),
                  const SizedBox(height: 14),
                  if (twoCol)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: _currencyField()),
                        const SizedBox(width: 12),
                        Expanded(child: _descField()),
                      ],
                    )
                  else ...[
                    _currencyField(),
                    const SizedBox(height: 12),
                    _descField(),
                  ],
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        l?.splitParticipantsCountUpper(_participants.length) ??
                            'PARTICIPANTS (${_participants.length})',
                        style: const TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF475569),
                        ),
                      ),
                      Text(
                        l?.splitStrictlyBnxmail ?? 'Strictly @bnxmail.com',
                        style: const TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF17633D),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _partNameCtrl,
                    enabled: !_isSubmitting,
                    decoration: _deco(
                      hint:
                          l?.splitHintParticipantJohn ??
                          'Participant Name (e.g. John Doe)',
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      SizedBox(
                        width: twoCol ? 190 : constraints.maxWidth,
                        child: TextField(
                          controller: _partEmailCtrl,
                          enabled: !_isSubmitting,
                          keyboardType: TextInputType.emailAddress,
                          decoration: _deco(hint: 'member@bnxmail.com'),
                        ),
                      ),
                      SizedBox(
                        width: twoCol ? 148 : constraints.maxWidth * 0.58,
                        child: DropdownButtonFormField<String>(
                          initialValue: _accessRole,
                          isExpanded: true,
                          decoration: _deco(),
                          items: const [
                            'Edit Access',
                            'View Only',
                            'Admin',
                          ]
                              .map(
                                (r) => DropdownMenuItem(
                                  value: r,
                                  child: Text(
                                    switch (r) {
                                      'Admin' => l?.peopleRoleAdmin ?? 'Admin',
                                      'View Only' =>
                                        l?.splitViewOnly ?? 'View Only',
                                      _ => l?.splitEditAccess ?? 'Edit Access',
                                    },
                                    style: const TextStyle(fontSize: 12.5),
                                  ),
                                ),
                              )
                              .toList(),
                          onChanged: _isSubmitting
                              ? null
                              : (v) {
                                  if (v != null) {
                                    setState(() => _accessRole = v);
                                  }
                                },
                        ),
                      ),
                      ElevatedButton.icon(
                        onPressed:
                            _isSubmitting ? null : _addParticipantLocally,
                        icon: const Icon(LucideIcons.plus, size: 14),
                        label: Text(l?.peopleAdd ?? 'Add'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFECFDF5),
                          foregroundColor: const Color(0xFF17633D),
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 12,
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
                    ],
                  ),
                  const SizedBox(height: 12),
                  ..._participants.asMap().entries.map((entry) {
                    final idx = entry.key;
                    final p = entry.value;
                    final isCreator = idx == 0;
                    return Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF0FDF4),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: const Color(0xFFBBF7D0)),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: RichText(
                              overflow: TextOverflow.ellipsis,
                              text: TextSpan(
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  color: Color(0xFF0F172A),
                                ),
                                children: [
                                  TextSpan(
                                    text: p.name,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w800,
                                      color: Color(0xFF14532D),
                                    ),
                                  ),
                                  if ((p.bnxmail ?? '').isNotEmpty)
                                    TextSpan(
                                      text: ' (${p.bnxmail})',
                                      style: const TextStyle(
                                        color: Color(0xFF64748B),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 9,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFF17633D),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (isCreator) ...[
                                  const Icon(
                                    LucideIcons.crown,
                                    size: 11,
                                    color: Colors.white,
                                  ),
                                  const SizedBox(width: 4),
                                ],
                                Text(
                                  isCreator
                                      ? (l?.splitCreatorAdmin ??
                                            'Creator & Admin')
                                      : (p.role ??
                                            (l?.peopleRoleMember ?? 'Member')),
                                  style: const TextStyle(
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    height: 46,
                    child: ElevatedButton(
                      onPressed: _isSubmitting ? null : _saveChanges,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF14532D),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        _isSubmitting
                            ? (l?.actionSaving ?? 'Saving...')
                            : (l?.actionSaveChanges ?? 'Save Changes'),
                        style: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
          ],
        ),
      ),
    );
  }

  Widget _currencyField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _l10n?.splitGroupCurrencyUpper ?? 'GROUP CURRENCY',
          style: const TextStyle(
            fontSize: 10.5,
            fontWeight: FontWeight.w700,
            color: Color(0xFF475569),
          ),
        ),
        const SizedBox(height: 6),
        DropdownButtonFormField<String>(
          initialValue: _currency,
          isExpanded: true,
          decoration: _deco(),
          items: _currencies
              .map(
                (c) => DropdownMenuItem<String>(
                  value: c.$1,
                  child: Text(c.$2),
                ),
              )
              .toList(),
          onChanged: _isSubmitting
              ? null
              : (v) {
                  if (v != null) setState(() => _currency = v);
                },
        ),
      ],
    );
  }

  Widget _descField() {
    final l = _l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l?.splitDescriptionUpper ?? 'DESCRIPTION',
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
          decoration: _deco(
            hint: l?.splitOptionalDetails ?? 'Optional details',
          ),
        ),
      ],
    );
  }

  InputDecoration _deco({String? hint}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(fontSize: 13, color: Color(0xFF94A3B8)),
      filled: true,
      fillColor: Colors.white,
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFF17633D), width: 1.3),
      ),
    );
  }
}

class _DownloadDocumentDialog extends StatefulWidget {
  const _DownloadDocumentDialog({
    required this.filename,
    required this.onDownload,
  });

  final String filename;
  final Future<void> Function() onDownload;

  @override
  State<_DownloadDocumentDialog> createState() =>
      _DownloadDocumentDialogState();
}

class _DownloadDocumentDialogState extends State<_DownloadDocumentDialog> {
  bool _passwordProtected = false;
  bool _obscurePass = true;
  bool _obscureConfirm = true;
  bool _isBusy = false;
  String? _err;

  final TextEditingController _passCtrl = TextEditingController();
  final TextEditingController _confirmCtrl = TextEditingController();

  @override
  void dispose() {
    _passCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  AppLocalizations? get _l10n =>
      Localizations.of<AppLocalizations>(context, AppLocalizations);

  Future<void> _handleDownload() async {
    final l = _l10n;
    if (_passwordProtected) {
      final p1 = _passCtrl.text;
      final p2 = _confirmCtrl.text;
      if (p1.length < 4) {
        setState(
          () => _err =
              l?.splitErrPasswordMin4 ??
              'Password must be at least 4 characters.',
        );
        return;
      }
      if (p1 != p2) {
        setState(
          () => _err =
              l?.splitErrPasswordsMismatch ?? 'Passwords do not match.',
        );
        return;
      }
    }
    setState(() {
      _isBusy = true;
      _err = null;
    });
    try {
      await widget.onDownload();
      if (mounted) Navigator.of(context).pop();
    } catch (_) {
      if (mounted) {
        setState(() {
          _isBusy = false;
          _err = l?.splitErrDownloadPdf ?? 'Failed to download PDF.';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = _l10n;
    final maxHeight =
        (MediaQuery.sizeOf(context).height -
                MediaQuery.viewInsetsOf(context).bottom -
                40)
            .clamp(280.0, 760.0);

    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 460, maxHeight: maxHeight),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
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
                      color: const Color(0xFFECFDF5),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      LucideIcons.fileText,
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
                          l?.splitDownloadDocument ?? 'Download Document',
                          style: const TextStyle(
                            fontSize: 16.5,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF14532D),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          widget.filename,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 11.5,
                            color: Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                  ),
                  InkWell(
                    onTap: _isBusy ? null : () => Navigator.of(context).pop(),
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
              const SizedBox(height: 18),
              _optionTile(
                selected: !_passwordProtected,
                icon: LucideIcons.download,
                title: l?.splitNormalDownload ?? 'Normal Download',
                subtitle:
                    l?.splitNormalDownloadSub ??
                    'Download the original document.',
                onTap: () => setState(() {
                  _passwordProtected = false;
                  _err = null;
                }),
              ),
              const SizedBox(height: 10),
              _optionTile(
                selected: _passwordProtected,
                icon: LucideIcons.lock,
                title:
                    l?.splitPasswordProtectedDownload ??
                    'Password Protected Download',
                subtitle:
                    l?.splitPasswordProtectedSub ??
                    'Encrypt locally in your browser. Requires this password to open.',
                onTap: () => setState(() => _passwordProtected = true),
              ),
              if (_passwordProtected) ...[
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF0FDF4),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFDCFCE7)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l?.splitSetPasswordUpper ?? 'SET PASSWORD *',
                        style: const TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF475569),
                        ),
                      ),
                      const SizedBox(height: 6),
                      TextField(
                        controller: _passCtrl,
                        obscureText: _obscurePass,
                        decoration: InputDecoration(
                          hintText:
                              l?.splitHintMin4Chars ??
                              'Enter at least 4 characters',
                          filled: true,
                          fillColor: Colors.white,
                          isDense: true,
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscurePass
                                  ? LucideIcons.eye
                                  : LucideIcons.eyeOff,
                              size: 16,
                            ),
                            onPressed: () =>
                                setState(() => _obscurePass = !_obscurePass),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: const BorderSide(
                              color: Color(0xFFE2E8F0),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        l?.splitConfirmPasswordUpper ?? 'CONFIRM PASSWORD *',
                        style: const TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF475569),
                        ),
                      ),
                      const SizedBox(height: 6),
                      TextField(
                        controller: _confirmCtrl,
                        obscureText: _obscureConfirm,
                        decoration: InputDecoration(
                          hintText:
                              l?.splitHintReenterPass ?? 'Re-enter password',
                          filled: true,
                          fillColor: Colors.white,
                          isDense: true,
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscureConfirm
                                  ? LucideIcons.eye
                                  : LucideIcons.eyeOff,
                              size: 16,
                            ),
                            onPressed: () => setState(
                              () => _obscureConfirm = !_obscureConfirm,
                            ),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: const BorderSide(
                              color: Color(0xFFE2E8F0),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          const Icon(
                            LucideIcons.shieldCheck,
                            size: 14,
                            color: Color(0xFF17633D),
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              l?.splitAesNote ??
                                  'Encrypted locally with AES-256. Passwords are never saved or sent to any server.',
                              style: const TextStyle(
                                fontSize: 11,
                                color: Color(0xFF14532D),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
              if (_err != null) ...[
                const SizedBox(height: 10),
                Text(
                  _err!,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFDC2626),
                  ),
                ),
              ],
              const SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: _isBusy ? null : () => Navigator.of(context).pop(),
                    style: TextButton.styleFrom(
                      backgroundColor: const Color(0xFFF1F5F9),
                      foregroundColor: const Color(0xFF334155),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text(
                      l?.actionCancel ?? 'Cancel',
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton.icon(
                    onPressed: _isBusy ? null : _handleDownload,
                    icon: Icon(
                      _passwordProtected
                          ? LucideIcons.lock
                          : LucideIcons.download,
                      size: 15,
                    ),
                    label: Text(
                      _isBusy
                          ? (l?.splitPreparing ?? 'Preparing...')
                          : _passwordProtected
                          ? (l?.splitSecureDownload ?? 'Secure Download')
                          : (l?.actionDownloadPdf ?? 'Download PDF'),
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF14532D),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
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

  Widget _optionTile({
    required bool selected,
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFF0FDF4) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected
                ? const Color(0xFF17633D)
                : const Color(0xFFE2E8F0),
            width: selected ? 1.4 : 1,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              selected ? LucideIcons.circleDot : LucideIcons.circle,
              size: 17,
              color: selected
                  ? const Color(0xFF17633D)
                  : const Color(0xFF94A3B8),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(icon, size: 14, color: const Color(0xFF14532D)),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          title,
                          style: const TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF14532D),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 11.5,
                      color: Color(0xFF64748B),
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
}

class _ShareStatementDialog extends StatelessWidget {
  const _ShareStatementDialog({
    required this.group,
    required this.summaryText,
    required this.onMoreOptions,
    required this.onCopied,
  });

  final SplitGroup group;
  final String summaryText;
  final Future<void> Function() onMoreOptions;
  final VoidCallback onCopied;

  @override
  Widget build(BuildContext context) {
    final maxHeight =
        (MediaQuery.sizeOf(context).height -
                MediaQuery.viewInsetsOf(context).bottom -
                40)
            .clamp(240.0, 640.0);
    final l = Localizations.of<AppLocalizations>(context, AppLocalizations);

    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 400, maxHeight: maxHeight),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  const Icon(
                    LucideIcons.share2,
                    size: 18,
                    color: Color(0xFF14532D),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      l?.splitShareStatement ?? 'Share Statement',
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF14532D),
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () => Navigator.of(context).pop(),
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
              _shareTile(
                icon: LucideIcons.messageCircle,
                label: l?.splitShareWhatsApp ?? 'Share via WhatsApp',
                onTap: () async {
                  Navigator.of(context).pop();
                  final uri = Uri.parse(
                    'https://wa.me/?text=${Uri.encodeComponent(summaryText)}',
                  );
                  await launchUrl(uri, mode: LaunchMode.externalApplication);
                },
              ),
              const SizedBox(height: 10),
              _shareTile(
                icon: LucideIcons.mail,
                label: l?.splitShareEmail ?? 'Share via Email',
                onTap: () async {
                  Navigator.of(context).pop();
                  final uri = Uri(
                    scheme: 'mailto',
                    queryParameters: {
                      'subject': '${group.title} - Split Statement',
                      'body': summaryText,
                    },
                  );
                  await launchUrl(uri);
                },
              ),
              const SizedBox(height: 10),
              _shareTile(
                icon: LucideIcons.copy,
                label: l?.splitCopyStatementSummary ?? 'Copy Statement Summary',
                onTap: () async {
                  await Clipboard.setData(ClipboardData(text: summaryText));
                  if (context.mounted) Navigator.of(context).pop();
                  onCopied();
                },
              ),
              const SizedBox(height: 10),
              _shareTile(
                icon: LucideIcons.ellipsis,
                label: l?.splitMoreSharingOptions ?? 'More Sharing Options',
                onTap: () async {
                  Navigator.of(context).pop();
                  await onMoreOptions();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _shareTile({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: Row(
          children: [
            Icon(icon, size: 17, color: const Color(0xFF14532D)),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF14532D),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CustomSettlementDialog extends StatefulWidget {
  const _CustomSettlementDialog({
    required this.group,
    required this.debt,
    required this.summary,
    required this.accountKey,
    required this.ref,
  });

  final SplitGroup group;
  final SimplifiedDebt debt;
  final SplitBalanceSummary summary;
  final String? accountKey;
  final WidgetRef ref;

  @override
  State<_CustomSettlementDialog> createState() =>
      _CustomSettlementDialogState();
}

class _CustomSettlementDialogState extends State<_CustomSettlementDialog> {
  final TextEditingController _amountCtrl = TextEditingController();
  late List<SplitExpenseEntry> _candidateExpenses;
  String? _selectedExpenseId;
  String? _err;
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    final creditorKey = widget.group.participantKey(widget.debt.to);
    final paidByCreditor = widget.summary.regularExpenses.where((e) {
      final payer = widget.group.resolvePayer(e);
      if (payer == null) return false;
      return widget.group.participantKey(payer) == creditorKey;
    }).toList();
    _candidateExpenses = paidByCreditor.isNotEmpty
        ? paidByCreditor
        : widget.summary.regularExpenses;
    if (_candidateExpenses.isNotEmpty) {
      _selectedExpenseId = _candidateExpenses.first.id;
    }
    _amountCtrl.text = _formatRupeesInput(widget.debt.amountPaise);
  }

  @override
  void dispose() {
    _amountCtrl.dispose();
    super.dispose();
  }

  String _formatRupeesInput(int paise) {
    if (paise % 100 == 0) return (paise ~/ 100).toString();
    return (paise / 100).toStringAsFixed(2);
  }

  int _memberSharePaise(SplitExpenseEntry entry) {
    if (entry.sharesPaise.isNotEmpty) {
      final debtor = widget.debt.from;
      final candidates = [
        debtor.name.trim().toLowerCase(),
        (debtor.bnxmail ?? '').trim().toLowerCase(),
        (debtor.id ?? '').trim().toLowerCase(),
      ];
      for (final s in entry.sharesPaise.entries) {
        if (candidates.contains(s.key.trim().toLowerCase())) {
          return s.value;
        }
      }
    }
    final count = widget.group.participants.isEmpty
        ? 1
        : widget.group.participants.length;
    return entry.amountPaise ~/ count;
  }

  void _fillShareAmount() {
    SplitExpenseEntry? selected;
    for (final e in _candidateExpenses) {
      if (e.id == _selectedExpenseId) {
        selected = e;
        break;
      }
    }
    final targetPaise = selected != null
        ? math.min(_memberSharePaise(selected), widget.debt.amountPaise)
        : widget.debt.amountPaise;
    setState(() {
      _amountCtrl.text = _formatRupeesInput(targetPaise);
      _err = null;
    });
  }

  AppLocalizations? get _l10n =>
      Localizations.of<AppLocalizations>(context, AppLocalizations);

  Future<void> _submit() async {
    final l = _l10n;
    if (widget.ref.read(transactionAccountContextProvider).userAccountKey !=
        widget.accountKey) {
      setState(
        () => _err =
            l?.peopleErrAccountChanged ??
            'The active account changed. Reopen this form to continue.',
      );
      return;
    }
    final paise = MoneyAmount.tryParseInputToPaise(_amountCtrl.text);
    if (paise == null || paise <= 0) {
      setState(
        () => _err =
            l?.splitErrSettlementPositive ??
            'Enter a valid settlement amount > ₹0.',
      );
      return;
    }
    if (paise > widget.debt.amountPaise) {
      setState(
        () => _err =
            l?.splitErrExceedsDebt(
              MoneyAmount.formatRupees(
                widget.debt.amountPaise,
                withSpace: false,
              ),
            ) ??
            'Amount cannot exceed outstanding debt (${MoneyAmount.formatRupees(widget.debt.amountPaise, withSpace: false)}).',
      );
      return;
    }

    SplitExpenseEntry? selected;
    for (final e in _candidateExpenses) {
      if (e.id == _selectedExpenseId) {
        selected = e;
        break;
      }
    }
    final desc = selected != null
        ? 'Settlement for ${selected.description}: ${widget.debt.from.name} paid ${widget.debt.to.name}'
        : 'Settlement: ${widget.debt.from.name} paid ${widget.debt.to.name}';

    setState(() {
      _err = null;
      _isSubmitting = true;
    });
    final now = DateTime.now();
    final isoDate =
        '${now.year.toString().padLeft(4, '0')}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
    try {
      await widget.ref.read(splitMutationProvider).addExpense(
            splitId: widget.group.id,
            description: desc,
            amountPaise: paise,
            paidBy: widget.debt.from.name,
            splitType: 'custom',
            date: isoDate,
            shares: {
              widget.debt.to.name: MoneyAmount.toJsonNumber(paise).toDouble(),
            },
          );
      if (mounted) Navigator.of(context).pop(true);
    } on SplitMutationException catch (e) {
      if (mounted) {
        setState(() {
          _err = e.message;
          _isSubmitting = false;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _err =
              l?.splitErrRecordSettlement ??
              'Could not record settlement. Please try again.';
          _isSubmitting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = _l10n;
    final debtFormatted = MoneyAmount.formatRupees(
      widget.debt.amountPaise,
      withSpace: false,
    );
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 460),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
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
                          l?.splitCustomSettlementTitle ??
                              'Custom Expense Settlement',
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF0F172A),
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          l?.splitCustomSettlementSub ??
                              'Settle debt linked to a specific purchase',
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                  ),
                  InkWell(
                    onTap: _isSubmitting
                        ? null
                        : () => Navigator.of(context).pop(false),
                    borderRadius: BorderRadius.circular(999),
                    child: Container(
                      width: 30,
                      height: 30,
                      decoration: const BoxDecoration(
                        color: Color(0xFFF1F5F9),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        LucideIcons.x,
                        size: 16,
                        color: Color(0xFF475569),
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
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l?.splitSettlementFlowUpper ?? 'SETTLEMENT FLOW',
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF64748B),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Wrap(
                            spacing: 6,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              Text(
                                widget.debt.from.name,
                                style: const TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFFDC2626),
                                ),
                              ),
                              const Icon(
                                LucideIcons.arrowRight,
                                size: 14,
                                color: Color(0xFF64748B),
                              ),
                              Text(
                                widget.debt.to.name,
                                style: const TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF15803D),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          l?.splitOutstandingDebtUpper ?? 'OUTSTANDING DEBT',
                          style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF64748B),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          debtFormatted,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF0284C7),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              if (_candidateExpenses.isNotEmpty) ...[
                const SizedBox(height: 16),
                Text(
                  l?.splitSelectExpensePaidByUpper(
                        widget.debt.to.name.toUpperCase(),
                      ) ??
                      'SELECT EXPENSE PAID BY ${widget.debt.to.name.toUpperCase()}',
                  style: const TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.4,
                    color: Color(0xFF475569),
                  ),
                ),
                const SizedBox(height: 8),
                ..._candidateExpenses.map((e) {
                  final selected = _selectedExpenseId == e.id;
                  final share = _memberSharePaise(e);
                  return InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () {
                      setState(() {
                        _selectedExpenseId = e.id;
                        _amountCtrl.text = _formatRupeesInput(
                          math.min(share, widget.debt.amountPaise),
                        );
                        _err = null;
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: selected
                            ? const Color(0xFFF0FDF4)
                            : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: selected
                              ? const Color(0xFF16A34A)
                              : const Color(0xFFE2E8F0),
                          width: selected ? 1.5 : 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            selected
                                ? Icons.radio_button_checked
                                : Icons.radio_button_off,
                            size: 18,
                            color: selected
                                ? const Color(0xFF16A34A)
                                : const Color(0xFF94A3B8),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  e.description,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xFF0F172A),
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  l?.splitTotalWithDate(
                                        MoneyAmount.formatRupees(
                                          e.amountPaise,
                                          withSpace: false,
                                        ),
                                        e.date ?? '-',
                                      ) ??
                                      'Total: ${MoneyAmount.formatRupees(e.amountPaise, withSpace: false)} • ${e.date ?? '-'}',
                                  style: const TextStyle(
                                    fontSize: 11,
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
                                l?.splitMemberShareUpper ?? 'MEMBER SHARE',
                                style: const TextStyle(
                                  fontSize: 9.5,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF15803D),
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                MoneyAmount.formatRupees(
                                  share,
                                  withSpace: false,
                                ),
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF15803D),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ],
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    l?.splitSettlementAmountUpper ?? 'SETTLEMENT AMOUNT (₹)',
                    style: const TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.4,
                      color: Color(0xFF475569),
                    ),
                  ),
                  InkWell(
                    onTap: _fillShareAmount,
                    child: Text(
                      l?.splitFillShareAmount ?? 'Fill Share Amount',
                      style: const TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF059669),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _amountCtrl,
                onChanged: (_) => setState(() => _err = null),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF0F172A),
                ),
                decoration: InputDecoration(
                  prefixText: '₹ ',
                  prefixStyle: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF94A3B8),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  isDense: true,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(
                      color: Color(0xFF16A34A),
                      width: 1.5,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                l?.splitCappedAtDebt(debtFormatted) ??
                    "Capped at debtor's net outstanding debt ($debtFormatted)",
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF059669),
                ),
              ),
              if (_err != null) ...[
                const SizedBox(height: 10),
                Text(
                  _err!,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFDC2626),
                  ),
                ),
              ],
              const SizedBox(height: 18),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _isSubmitting
                          ? null
                          : () => Navigator.of(context).pop(false),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFF0F172A),
                        side: const BorderSide(color: Color(0xFFE2E8F0)),
                        padding: const EdgeInsets.symmetric(vertical: 13),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        textStyle: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      child: Text(l?.actionCancel ?? 'Cancel'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: Builder(
                      builder: (context) {
                        final enteredPaise =
                            MoneyAmount.tryParseInputToPaise(_amountCtrl.text);
                        final isValidAmount = enteredPaise != null &&
                            enteredPaise > 0 &&
                            enteredPaise <= widget.debt.amountPaise;
                        return ElevatedButton(
                          onPressed:
                              (_isSubmitting || !isValidAmount) ? null : _submit,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF059669),
                            disabledBackgroundColor: const Color(0xFF94A3B8),
                            foregroundColor: Colors.white,
                            disabledForegroundColor: Colors.white,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(vertical: 13),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            textStyle: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          child: _isSubmitting
                              ? const SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                              : Text(
                                  l?.splitRecordSettlement ??
                                      'Record Settlement',
                                ),
                        );
                      },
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

class _PairCombineDialog extends StatefulWidget {
  const _PairCombineDialog({
    required this.group,
    this.initialPair,
  });

  final SplitGroup group;
  final SplitMemberPair? initialPair;

  @override
  State<_PairCombineDialog> createState() => _PairCombineDialogState();
}

class _PairCombineDialogState extends State<_PairCombineDialog> {
  final TextEditingController _nameCtrl = TextEditingController();
  final Set<String> _selectedKeys = <String>{};
  String? _handlerKey;
  String? _err;

  @override
  void initState() {
    super.initState();
    final initial = widget.initialPair;
    if (initial != null) {
      _nameCtrl.text = initial.name ?? '';
      _selectedKeys.addAll(initial.memberKeys);
      _handlerKey = initial.handlerKey;
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  void _toggleMember(String key, bool checked) {
    setState(() {
      if (checked) {
        _selectedKeys.add(key);
        _handlerKey ??= key;
      } else {
        _selectedKeys.remove(key);
        if (_handlerKey == key) {
          _handlerKey = _selectedKeys.isNotEmpty ? _selectedKeys.first : null;
        }
      }
      _err = null;
    });
  }

  AppLocalizations? get _l10n =>
      Localizations.of<AppLocalizations>(context, AppLocalizations);

  void _save() {
    final l = _l10n;
    if (_selectedKeys.length < 2) {
      setState(
        () => _err =
            l?.splitErrSelect2Members ??
            'Select 2 or more members to combine.',
      );
      return;
    }
    final handler = _handlerKey;
    if (handler == null || !_selectedKeys.contains(handler)) {
      setState(
        () => _err = l?.splitErrSelectHandler ?? 'Select a payment handler.',
      );
      return;
    }
    Navigator.of(context).pop(
      SplitMemberPair(
        name: _nameCtrl.text.trim().isEmpty ? null : _nameCtrl.text.trim(),
        memberKeys: _selectedKeys.toList(),
        handlerKey: handler,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = _l10n;
    final selectedParticipants = widget.group.participants
        .where((p) => _selectedKeys.contains(widget.group.participantKey(p)))
        .toList();

    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 440),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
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
                          l?.splitPairCombineMembersTitle ??
                              'Pair / Combine Members',
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF064E3B),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          l?.splitPairCombineDesc ??
                              'One person handles payments for 2+ members; final split divides equally among them.',
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF64748B),
                            height: 1.35,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  InkWell(
                    onTap: () => Navigator.of(context).pop(),
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF1F5F9),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        LucideIcons.x,
                        size: 16,
                        color: Color(0xFF17633D),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                l?.splitPairCombineNameOptional ??
                    'Pair / Combine Name (Optional)',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1E293B),
                ),
              ),
              const SizedBox(height: 6),
              TextField(
                controller: _nameCtrl,
                decoration: InputDecoration(
                  hintText:
                      l?.splitHintFamilyCouple ??
                      'e.g. Family, Couple, Roommates',
                  hintStyle: const TextStyle(
                    fontSize: 12.5,
                    color: Color(0xFF94A3B8),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  isDense: true,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(
                      color: Color(0xFF16A34A),
                      width: 1.5,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                l?.splitSelect2MoreMembers ??
                    'Select 2 or more members to combine *',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1E293B),
                ),
              ),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Column(
                  children: widget.group.participants.map((p) {
                    final key = widget.group.participantKey(p);
                    final checked = _selectedKeys.contains(key);
                    return InkWell(
                      onTap: () => _toggleMember(key, !checked),
                      borderRadius: BorderRadius.circular(8),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 4,
                          vertical: 5,
                        ),
                        child: Row(
                          children: [
                            SizedBox(
                              width: 20,
                              height: 20,
                              child: Checkbox(
                                value: checked,
                                activeColor: const Color(0xFF2563EB),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                onChanged: (v) =>
                                    _toggleMember(key, v ?? false),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                p.name,
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF0F172A),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                l?.splitPaymentHandlerRequired ??
                    'Payment Handler (Handles combined payments) *',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1E293B),
                ),
              ),
              const SizedBox(height: 6),
              DropdownButtonFormField<String>(
                value: selectedParticipants.any(
                        (p) => widget.group.participantKey(p) == _handlerKey,
                      )
                    ? _handlerKey
                    : null,
                hint: Text(
                  l?.splitSelectMembersFirst ?? 'Select members first',
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: Color(0xFF94A3B8),
                  ),
                ),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  isDense: true,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 11,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(
                      color: Color(0xFF16A34A),
                      width: 1.5,
                    ),
                  ),
                ),
                items: selectedParticipants.map((p) {
                  final key = widget.group.participantKey(p);
                  return DropdownMenuItem<String>(
                    value: key,
                    child: Text(
                      p.name,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF064E3B),
                      ),
                    ),
                  );
                }).toList(),
                onChanged: selectedParticipants.length < 2
                    ? null
                    : (v) => setState(() {
                        _handlerKey = v;
                        _err = null;
                      }),
              ),
              if (_err != null) ...[
                const SizedBox(height: 10),
                Text(
                  _err!,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFDC2626),
                  ),
                ),
              ],
              const SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF0F172A),
                      side: const BorderSide(color: Color(0xFFE2E8F0)),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      textStyle: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    child: Text(l?.actionCancel ?? 'Cancel'),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: _save,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF059669),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      textStyle: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    child: Text(
                      l?.splitSavePairCombine ?? 'Save Pair / Combine',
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
