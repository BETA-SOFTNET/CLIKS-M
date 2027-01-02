import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../../core/localization/l10n_ext.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../models/split_collect_state.dart';
import '../../../models/split_models.dart';
import '../../../models/transaction_models.dart';
import '../../../providers/split_providers.dart';
import '../../../providers/transaction_providers.dart';
import '../../../viewmodels/split_collect_view_model.dart';
import '../shared/split_shared_widgets.dart';

typedef SplitBusyActionCallback =
    Future<void> Function(
      String key,
      Future<void> Function() action, {
      String? successMessage,
    });

class SplitTicketsListSection extends ConsumerWidget {
  const SplitTicketsListSection({
    super.key,
    required this.state,
    required this.isMobile,
    required this.onEditTicket,
    required this.onRunBusyAction,
  });

  final SplitGroupsState state;
  final bool isMobile;
  final void Function(SplitGroup group) onEditTicket;
  final SplitBusyActionCallback onRunBusyAction;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = Localizations.of<AppLocalizations>(context, AppLocalizations);
    final vmState = ref.watch(splitCollectViewModelProvider);
    final vm = ref.read(splitCollectViewModelProvider.notifier);
    final currentEmail =
        ref.watch(transactionAccountContextProvider).userAccountKey;

    final counts = vmState.computeCounts(state.groups, currentEmail);
    final allCount = counts.all;
    final activeCount = counts.active;
    final pendingCount = counts.pending;
    final declinedCount = counts.declined;
    final pinnedCount = counts.pinned;
    final settledCount = counts.settled;

    final filtered = vmState.filterAndSortGroups(
      state.groups,
      currentEmail: currentEmail,
      isMobile: isMobile,
    );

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

    void cycleSort() => vm.cycleSortBy();

    void openFilterSheet() {
      final sheetTheme = AppColors.of(context);
      showModalBottomSheet<void>(
        context: context,
        backgroundColor: sheetTheme.isDark
            ? sheetTheme.cardSurface
            : Colors.white,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        builder: (sheetCtx) {
          return StatefulBuilder(
            builder: (context, setSheetState) {
              final sheetVmState = ref.read(splitCollectViewModelProvider);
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
                              vm.resetFilters();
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
                          final selected = sheetVmState.statusFilter == chip.key;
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
                              vm.setStatusFilter(chip.key);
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
                          final selected = sheetVmState.sortBy == sort;
                          return ChoiceChip(
                            label: Text(splitSortLabel(l, sort)),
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
                              vm.setSortBy(sort);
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

    final theme = AppColors.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: isMobile ? double.infinity : 290,
          child: TextField(
            onChanged: vm.setSearchQuery,
            decoration: InputDecoration(
              hintText: isMobile
                  ? (l?.splitSearchGroupsHint(allCount) ??
                        'Search $allCount groups, tickets...')
                  : (l?.splitSearchTicketsHint ?? 'Search split tickets...'),
              hintStyle: TextStyle(
                color: theme.secondaryText,
                fontSize: 12.5,
              ),
              prefixIcon: Icon(
                LucideIcons.search,
                color: theme.secondaryText,
                size: 15,
              ),
              suffixIcon: isMobile
                  ? IconButton(
                      tooltip: l?.splitFilterSortTooltip ?? 'Filter & Sort',
                      onPressed: openFilterSheet,
                      icon: Icon(
                        Icons.filter_list,
                        size: 18,
                        color: (vmState.statusFilter != 'All' ||
                                vmState.sortBy != 'Recent')
                            ? (theme.isDark
                                  ? theme.primaryGreen
                                  : const Color(0xFF17633D))
                            : theme.secondaryText,
                      ),
                    )
                  : null,
              filled: true,
              fillColor: theme.isDark ? theme.cardSurface : Colors.white,
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 11,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: theme.border),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: theme.border),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: theme.isDark
                      ? theme.primaryGreen
                      : const Color(0xFF17633D),
                  width: 1.4,
                ),
              ),
            ),
            style: TextStyle(
              fontSize: 12.5,
              color: theme.primaryText,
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
                    onTap: () => vm.setStatusFilter(filterChips[i].key),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 11,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: vmState.statusFilter == filterChips[i].key
                            ? const Color(0xFF17633D)
                            : (theme.isDark
                                  ? theme.cardSurface
                                  : const Color(0xFFF1F5F9)),
                        borderRadius: BorderRadius.circular(20),
                        border: theme.isDark &&
                                vmState.statusFilter != filterChips[i].key
                            ? Border.all(color: theme.border)
                            : null,
                      ),
                      child: Text(
                        filterChips[i].label,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: vmState.statusFilter == filterChips[i].key
                              ? Colors.white
                              : theme.primaryText,
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 10),
          Divider(height: 1, color: theme.border),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l?.splitGroupsCount(filtered.length) ??
                    '${filtered.length} Groups',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: theme.secondaryText,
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
                        splitSortLabel(l, vmState.sortBy),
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
          SplitErrorCard(
            state: state,
            onRetry: () => ref.read(splitGroupsProvider.notifier).refresh(),
          )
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
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 15.5,
                      color: theme.primaryText,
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
          _buildMobileGroupsList(context, ref, l, filtered, currentEmail, vmState, vm)
        else
          LayoutBuilder(
            builder: (context, constraints) {
              final cardWidth = isMobile
                  ? constraints.maxWidth
                  : (constraints.maxWidth - 32) / 3 > 280
                  ? (constraints.maxWidth - 32) / 3
                  : (constraints.maxWidth - 16) / 2;

              return Wrap(
                spacing: 16,
                runSpacing: 16,
                children: filtered.map((g) {
                  final isPinned = vmState.pinnedIds.contains(g.id);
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
                    onTap: () => vm.selectSplit(g.id),
                    borderRadius: BorderRadius.circular(14),
                    child: Container(
                      width: cardWidth,
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: theme.isDark ? theme.cardSurface : Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: isPending
                              ? const Color(0xFFF59E0B)
                              : isPinned
                              ? (theme.isDark
                                    ? theme.primaryGreen
                                    : const Color(0xFF17633D))
                              : theme.border,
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
                                    vm.togglePin(g.id);
                                  } else if (action == 'edit') {
                                    onEditTicket(g);
                                  } else if (action == 'delete') {
                                    onRunBusyAction(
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
                              SplitPillBadge(
                                currency,
                                bg: const Color(0xFFF1F5F9),
                                fg: const Color(0xFF475569),
                              ),
                              if (isAdminRole)
                                SplitPillBadge(
                                  l?.peopleRoleAdmin ?? 'Admin',
                                  icon: LucideIcons.crown,
                                  bg: const Color(0xFFF3E8FF),
                                  fg: const Color(0xFF7C3AED),
                                )
                              else if (isEditRole)
                                SplitPillBadge(
                                  l?.splitEditAccess ?? 'Edit Access',
                                  icon: LucideIcons.pencil,
                                  bg: const Color(0xFFEFF6FF),
                                  fg: const Color(0xFF2563EB),
                                )
                              else
                                SplitPillBadge(
                                  l?.peopleRoleViewer ?? 'Viewer',
                                  icon: LucideIcons.eye,
                                  bg: const Color(0xFFFEF3C7),
                                  fg: const Color(0xFFB45309),
                                ),
                              if (isDeclined)
                                SplitPillBadge(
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
                                                splitFormatRoleLabel(
                                                  l,
                                                  effectiveRole,
                                                ),
                                              ) ??
                                              'Split Request: ${splitFormatRoleLabel(l, effectiveRole)}',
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
                                          onPressed: () => onRunBusyAction(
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
                                        onPressed: () => onRunBusyAction(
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

  Widget _buildMobileGroupsList(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations? l,
    List<SplitGroup> groups,
    String currentEmail,
    SplitCollectState vmState,
    SplitCollectViewModel vm,
  ) {
    final theme = AppColors.of(context);
    return Column(
      children: List.generate(groups.length, (index) {
        final g = groups[index];
        final isPinned = vmState.pinnedIds.contains(g.id);
        final desc = (g.description ?? '').trim();
        final isPending = g.isPendingForEmail(currentEmail);
        final isDeclined = g.isDeclinedForEmail(currentEmail);
        final effectiveRole = g.roleForEmail(currentEmail);
        final roleLower = (effectiveRole ?? '').trim().toLowerCase();
        final isAdminRole =
            roleLower.contains('admin') || roleLower.contains('creator');
        final isEditRole = roleLower.contains('edit');
        final emojiStyle = splitGroupEmojiStyle(g.title);

        return Column(
          children: [
            InkWell(
              onTap: () => vm.selectSplit(g.id),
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
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700,
                                        color: theme.primaryText,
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
                                        ? '${g.participants.length} ${g.participants.length == 1 ? (l?.splitMemberSingular ?? 'member') : (l?.splitMemberPlural ?? 'members')} • $desc'
                                        : '${g.participants.length} ${g.participants.length == 1 ? (l?.splitMemberSingular ?? 'member') : (l?.splitMemberPlural ?? 'members')}',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 11.5,
                                      color: theme.secondaryText,
                                    ),
                                  ),
                                  if (isDeclined)
                                    SplitPillBadge(
                                      l?.peopleDeclined ?? 'Declined',
                                      icon: LucideIcons.xCircle,
                                      bg: const Color(0xFFFEE2E2),
                                      fg: const Color(0xFFDC2626),
                                    )
                                  else if (isAdminRole)
                                    SplitPillBadge(
                                      l?.peopleRoleAdmin ?? 'Admin',
                                      icon: LucideIcons.crown,
                                      bg: const Color(0xFFF3E8FF),
                                      fg: const Color(0xFF7C3AED),
                                    )
                                  else if (isEditRole)
                                    SplitPillBadge(
                                      l?.splitEditAccess ?? 'Edit Access',
                                      icon: LucideIcons.pencil,
                                      bg: const Color(0xFFEFF6FF),
                                      fg: const Color(0xFF2563EB),
                                    )
                                  else
                                    SplitPillBadge(
                                      l?.peopleRoleViewer ?? 'Viewer',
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
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                                color: theme.primaryText,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              l?.splitTotalSpentUpper ?? 'TOTAL SPENT',
                              style: TextStyle(
                                fontSize: 9,
                                fontWeight: FontWeight.w700,
                                color: theme.secondaryText,
                                letterSpacing: 0.4,
                              ),
                            ),
                          ],
                        ),
                        PopupMenuButton<String>(
                          padding: EdgeInsets.zero,
                          icon: Icon(
                            LucideIcons.ellipsisVertical,
                            size: 16,
                            color: theme.secondaryText,
                          ),
                          color: theme.isDark ? theme.cardSurface : Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          onSelected: (action) {
                            if (action == 'pin') {
                              vm.togglePin(g.id);
                            } else if (action == 'edit') {
                              onEditTicket(g);
                            } else if (action == 'delete') {
                              onRunBusyAction(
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
                                      l?.splitDeleteTicket ?? 'Delete Ticket',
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
                                    l?.splitRequestRole(
                                          splitFormatRoleLabel(l, effectiveRole),
                                        ) ??
                                        'Split Request: ${splitFormatRoleLabel(l, effectiveRole)}',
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
                                    onPressed: () => onRunBusyAction(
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
                                    icon: const Icon(LucideIcons.check, size: 13),
                                    label: Text(
                                      l?.splitAcceptAndJoin ??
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
                                  onPressed: () => onRunBusyAction(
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
                                    l?.peopleDecline ?? 'Decline',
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
}
