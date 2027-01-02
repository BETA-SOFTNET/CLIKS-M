import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/split_collect_state.dart';
import '../models/split_models.dart';
import '../models/transaction_models.dart';
import '../providers/split_providers.dart';
import '../providers/transaction_providers.dart';

/// Riverpod ViewModel for Split & Collect.
///
/// Coordinates view state (filters, sorting, selection, pinning, pairs, busy
/// action keys) and delegates API reads/mutations to [splitGroupsProvider] and
/// [splitMutationProvider] without duplicating server state or holding
/// [BuildContext].
class SplitCollectViewModel extends AutoDisposeNotifier<SplitCollectState> {
  @override
  SplitCollectState build() {
    // Watching account context ensures state resets cleanly on account switch
    // or sign-out, preventing cross-account data leakage.
    ref.watch(
      transactionAccountContextProvider.select(
        (ctx) => '${ctx.isAccountSelected}:${ctx.userAccountKey}',
      ),
    );
    return const SplitCollectState();
  }

  void setSearchQuery(String query) {
    if (state.searchQuery == query) return;
    state = state.copyWith(searchQuery: query);
  }

  void setStatusFilter(String filter) {
    if (state.statusFilter == filter) return;
    state = state.copyWith(statusFilter: filter);
  }

  void setSortBy(String sort) {
    if (state.sortBy == sort) return;
    state = state.copyWith(sortBy: sort);
  }

  void cycleSortBy() {
    final next = switch (state.sortBy) {
      'Recent' => 'Amount',
      'Amount' => 'Name',
      _ => 'Recent',
    };
    state = state.copyWith(sortBy: next);
  }

  void resetFilters() {
    state = state.copyWith(statusFilter: 'All', sortBy: 'Recent');
  }

  void selectSplit(String? splitId) {
    if (splitId == null) {
      state = state.copyWith(
        clearSelectedSplitId: true,
        clearSelectedExpenseId: true,
      );
      return;
    }
    state = state.copyWith(
      selectedSplitId: splitId,
      clearSelectedExpenseId: true,
    );
  }

  void togglePin(String splitId) {
    final next = Set<String>.from(state.pinnedIds);
    if (!next.add(splitId)) {
      next.remove(splitId);
    }
    state = state.copyWith(pinnedIds: Set<String>.unmodifiable(next));
  }

  void setMembersExpanded(bool expanded) {
    if (state.membersExpanded == expanded) return;
    state = state.copyWith(membersExpanded: expanded);
  }

  void toggleExpenseSearch() {
    final next = !state.showExpenseSearch;
    state = state.copyWith(
      showExpenseSearch: next,
      expenseSearchQuery: next ? state.expenseSearchQuery : '',
    );
  }

  void setExpenseSearchQuery(String query) {
    if (state.expenseSearchQuery == query) return;
    state = state.copyWith(expenseSearchQuery: query);
  }

  void selectExpense(String? expenseId) {
    if (expenseId == null) {
      state = state.copyWith(clearSelectedExpenseId: true);
      return;
    }
    state = state.copyWith(selectedExpenseId: expenseId);
  }

  void saveGroupPair(String splitId, SplitMemberPair pair) {
    final next = Map<String, List<SplitMemberPair>>.from(state.groupPairs);
    next[splitId] = List<SplitMemberPair>.unmodifiable([pair]);
    state = state.copyWith(
      groupPairs: Map<String, List<SplitMemberPair>>.unmodifiable(next),
    );
  }

  Future<void> refresh() => ref.read(splitGroupsProvider.notifier).refresh();

  Future<bool> runBusyAction(
    String key,
    Future<void> Function() action,
  ) async {
    if (state.busyKeys.contains(key)) return false;
    final nextBusy = Set<String>.from(state.busyKeys)..add(key);
    state = state.copyWith(busyKeys: Set<String>.unmodifiable(nextBusy));
    try {
      await action();
      return true;
    } finally {
      final afterBusy = Set<String>.from(state.busyKeys)..remove(key);
      state = state.copyWith(busyKeys: Set<String>.unmodifiable(afterBusy));
    }
  }

  Future<bool> settleDebtFull(SplitGroup group, SimplifiedDebt debt) {
    final now = DateTime.now();
    final isoDate =
        '${now.year.toString().padLeft(4, '0')}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
    final payerKey = group.participantKey(debt.from);
    final recipientKey = group.participantKey(debt.to);
    return runBusyAction(
      'settle_${payerKey}_$recipientKey',
      () => ref.read(splitMutationProvider).addExpense(
            splitId: group.id,
            description: 'Settlement: ${debt.from.name} paid ${debt.to.name}',
            amountPaise: debt.amountPaise,
            paidBy: debt.from.name,
            splitType: 'custom',
            date: isoDate,
            shares: {
              debt.to.name:
                  MoneyAmount.toJsonNumber(debt.amountPaise).toDouble(),
            },
          ),
    );
  }

  Future<bool> inviteParticipant({
    required String splitId,
    required String bnxmail,
    String? name,
    String? role,
  }) {
    return runBusyAction(
      'invite_$splitId',
      () => ref.read(splitMutationProvider).inviteParticipant(
            splitId: splitId,
            bnxmail: bnxmail,
            name: name,
            role: role,
          ),
    );
  }

  Future<bool> respondToInvitation({
    required String splitId,
    required String action,
    String? email,
    String? memberId,
  }) {
    return runBusyAction(
      'respond_$splitId',
      () => ref.read(splitMutationProvider).respondToInvitation(
            splitId: splitId,
            action: action,
            email: email,
            memberId: memberId,
          ),
    );
  }

  Future<bool> removeParticipant({
    required String splitId,
    required String participantId,
  }) {
    return runBusyAction(
      'remove_${splitId}_$participantId',
      () => ref.read(splitMutationProvider).removeParticipant(
            splitId: splitId,
            participantId: participantId,
          ),
    );
  }

  Future<bool> updateMemberRole({
    required String splitId,
    String? memberId,
    String? email,
    required String role,
  }) {
    return runBusyAction(
      'role_${splitId}_${memberId ?? email ?? ''}',
      () => ref.read(splitMutationProvider).updateMemberRole(
            splitId: splitId,
            memberId: memberId,
            email: email,
            role: role,
          ),
    );
  }

  Future<bool> deleteSplit(String splitId) {
    return runBusyAction(
      'delete_split_$splitId',
      () => ref.read(splitMutationProvider).deleteSplit(splitId),
    );
  }

  Future<bool> deleteExpense({
    required String splitId,
    required String expenseId,
  }) {
    return runBusyAction(
      'delete_exp_${splitId}_$expenseId',
      () => ref.read(splitMutationProvider).deleteExpense(
            splitId: splitId,
            expenseId: expenseId,
          ),
    );
  }
}

final splitCollectViewModelProvider =
    NotifierProvider.autoDispose<SplitCollectViewModel, SplitCollectState>(
      SplitCollectViewModel.new,
    );
