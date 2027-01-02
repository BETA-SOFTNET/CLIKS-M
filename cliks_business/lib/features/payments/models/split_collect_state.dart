import 'package:flutter/foundation.dart';
import 'split_models.dart';

@immutable
class SplitTicketCounts {
  final int all;
  final int active;
  final int pending;
  final int declined;
  final int pinned;
  final int settled;

  const SplitTicketCounts({
    this.all = 0,
    this.active = 0,
    this.pending = 0,
    this.declined = 0,
    this.pinned = 0,
    this.settled = 0,
  });
}

/// Immutable state for the Split & Collect ViewModel.
/// Keeps filtering, sorting, selection, pinning, pairing, and in-flight
/// action keys separate from [SplitGroupsState] (the authoritative API list).
@immutable
class SplitCollectState {
  final String searchQuery;
  final String statusFilter;
  final String sortBy;
  final String? selectedSplitId;
  final Set<String> busyKeys;
  final Set<String> pinnedIds;
  final Map<String, List<SplitMemberPair>> groupPairs;
  final bool membersExpanded;
  final bool showExpenseSearch;
  final String expenseSearchQuery;
  final String? selectedExpenseId;

  const SplitCollectState({
    this.searchQuery = '',
    this.statusFilter = 'All',
    this.sortBy = 'Recent',
    this.selectedSplitId,
    this.busyKeys = const <String>{},
    this.pinnedIds = const <String>{},
    this.groupPairs = const <String, List<SplitMemberPair>>{},
    this.membersExpanded = true,
    this.showExpenseSearch = false,
    this.expenseSearchQuery = '',
    this.selectedExpenseId,
  });

  SplitCollectState copyWith({
    String? searchQuery,
    String? statusFilter,
    String? sortBy,
    String? selectedSplitId,
    bool clearSelectedSplitId = false,
    Set<String>? busyKeys,
    Set<String>? pinnedIds,
    Map<String, List<SplitMemberPair>>? groupPairs,
    bool? membersExpanded,
    bool? showExpenseSearch,
    String? expenseSearchQuery,
    String? selectedExpenseId,
    bool clearSelectedExpenseId = false,
  }) {
    return SplitCollectState(
      searchQuery: searchQuery ?? this.searchQuery,
      statusFilter: statusFilter ?? this.statusFilter,
      sortBy: sortBy ?? this.sortBy,
      selectedSplitId: clearSelectedSplitId
          ? null
          : (selectedSplitId ?? this.selectedSplitId),
      busyKeys: busyKeys ?? this.busyKeys,
      pinnedIds: pinnedIds ?? this.pinnedIds,
      groupPairs: groupPairs ?? this.groupPairs,
      membersExpanded: membersExpanded ?? this.membersExpanded,
      showExpenseSearch: showExpenseSearch ?? this.showExpenseSearch,
      expenseSearchQuery: expenseSearchQuery ?? this.expenseSearchQuery,
      selectedExpenseId: clearSelectedExpenseId
          ? null
          : (selectedExpenseId ?? this.selectedExpenseId),
    );
  }

  SplitTicketCounts computeCounts(
    List<SplitGroup> groups,
    String currentEmail,
  ) {
    final allCount = groups.length;
    final activeCount = groups
        .where(
          (g) =>
              !g.isPendingForEmail(currentEmail) &&
              !g.isDeclinedForEmail(currentEmail),
        )
        .length;
    final pendingCount =
        groups.where((g) => g.isPendingForEmail(currentEmail)).length;
    final declinedCount =
        groups.where((g) => g.isDeclinedForEmail(currentEmail)).length;
    final pinnedCount =
        groups.where((g) => pinnedIds.contains(g.id)).length;
    final settledCount = groups
        .where(
          (g) => g.totalAmountPaise == 0 && !g.isPendingForEmail(currentEmail),
        )
        .length;

    return SplitTicketCounts(
      all: allCount,
      active: activeCount,
      pending: pendingCount,
      declined: declinedCount,
      pinned: pinnedCount,
      settled: settledCount,
    );
  }

  List<SplitGroup> filterAndSortGroups(
    List<SplitGroup> groups, {
    required String currentEmail,
    required bool isMobile,
  }) {
    final q = searchQuery.toLowerCase();
    final filtered = groups.where((g) {
      if (isMobile) {
        switch (statusFilter) {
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
            if (!pinnedIds.contains(g.id)) return false;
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
        final aPinned = pinnedIds.contains(a.id) ? 0 : 1;
        final bPinned = pinnedIds.contains(b.id) ? 0 : 1;
        if (aPinned != bPinned) return aPinned.compareTo(bPinned);
        if (isMobile) {
          if (sortBy == 'Amount') {
            return b.totalAmountPaise.compareTo(a.totalAmountPaise);
          }
          if (sortBy == 'Name') {
            return a.title.toLowerCase().compareTo(b.title.toLowerCase());
          }
        }
        return 0;
      });
    return filtered;
  }
}
