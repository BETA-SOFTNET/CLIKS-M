import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../../core/localization/l10n_ext.dart';
import '../../../../../widgets/app_ui_kit.dart';
import '../../../models/split_models.dart';
import '../../../models/transaction_models.dart';
import '../../../providers/split_providers.dart';
import '../../../viewmodels/split_collect_view_model.dart';
import '../shared/split_shared_widgets.dart';
import 'split_tickets_list_section.dart';

class SplitDetailViewSection extends ConsumerWidget {
  const SplitDetailViewSection({
    super.key,
    required this.group,
    required this.isMobile,
    required this.simplifiedDebtsKey,
    required this.onInviteMember,
    required this.onAddExpense,
    required this.onEditExpense,
    required this.onSettleDebtFull,
    required this.onOpenCustomSettlement,
    required this.onOpenPairCombine,
    required this.onShareSummary,
    required this.onDownloadPdf,
    required this.onRunBusyAction,
  });

  final SplitGroup group;
  final bool isMobile;
  final GlobalKey simplifiedDebtsKey;
  final VoidCallback onInviteMember;
  final VoidCallback onAddExpense;
  final void Function(SplitExpenseEntry expense) onEditExpense;
  final Future<void> Function(SimplifiedDebt debt) onSettleDebtFull;
  final void Function(SimplifiedDebt debt, SplitBalanceSummary summary)
  onOpenCustomSettlement;
  final VoidCallback onOpenPairCombine;
  final VoidCallback onShareSummary;
  final VoidCallback onDownloadPdf;
  final SplitBusyActionCallback onRunBusyAction;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = Localizations.of<AppLocalizations>(context, AppLocalizations);
    final vmState = ref.watch(splitCollectViewModelProvider);
    final vm = ref.read(splitCollectViewModelProvider.notifier);
    final currency = (group.currency ?? 'INR').toUpperCase();
    final summary = group.computeBalanceSummary(
      pairs: vmState.groupPairs[group.id] ?? const [],
    );
    final filteredExpenses = summary.regularExpenses.where((e) {
      if (vmState.expenseSearchQuery.trim().isEmpty) return true;
      return e.description.toLowerCase().contains(
            vmState.expenseSearchQuery.trim().toLowerCase(),
          );
    }).toList();

    final actionBar = Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      runSpacing: 10,
      spacing: 10,
      children: [
        InkWell(
          onTap: () => vm.selectSplit(null),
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
              onPressed: onInviteMember,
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
              onPressed: onAddExpense,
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
                  SplitPillBadge(
                    l?.splitCurrencyGroupUpper(currency) ?? '$currency GROUP',
                    bg: const Color(0xFFF1F5F9),
                    fg: const Color(0xFF475569),
                  ),
                  SplitPillBadge(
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
            SplitPillBadge(
              l?.splitSessionsCount(summary.regularExpenses.length) ??
                  '${summary.regularExpenses.length} Sessions',
              bg: const Color(0xFFF1F5F9),
              fg: const Color(0xFF475569),
            ),
            const Spacer(),
            SplitSmallSquareIconBtn(
              icon: LucideIcons.search,
              onTap: vm.toggleExpenseSearch,
            ),
            const SizedBox(width: 6),
            SplitSmallSquareIconBtn(
              icon: LucideIcons.share2,
              onTap: onShareSummary,
            ),
            const SizedBox(width: 6),
            SplitSmallSquareIconBtn(
              icon: LucideIcons.download,
              onTap: onDownloadPdf,
            ),
          ],
        ),
        if (vmState.showExpenseSearch) ...[
          const SizedBox(height: 10),
          TextField(
            onChanged: vm.setExpenseSearchQuery,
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
              final isExpanded = vmState.selectedExpenseId == e.id;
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
                      onTap: () => vm.selectExpense(isExpanded ? null : e.id),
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
                                onPressed: () => onEditExpense(e),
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
                                onPressed: () => onRunBusyAction(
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
                                      splitFormatRupeesDecimal(net),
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
                                      splitFormatRupeesDecimal(share),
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
                                    vmState.busyKeys.contains(settleBusyKey);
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
                                            : () => onOpenCustomSettlement(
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
                                            : () => onSettleDebtFull(debt),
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
                        SplitPillBadge(
                          currency,
                          bg: const Color(0xFFEFF6FF),
                          fg: const Color(0xFF2563EB),
                        ),
                      ],
                    ),
                  ),
                  OutlinedButton.icon(
                    onPressed: onInviteMember,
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
                    onTap: () => vm.setMembersExpanded(!vmState.membersExpanded),
                    child: Icon(
                      vmState.membersExpanded
                          ? LucideIcons.chevronDown
                          : LucideIcons.chevronRight,
                      size: 16,
                      color: const Color(0xFF64748B),
                    ),
                  ),
                ],
              ),
              if (vmState.membersExpanded) ...[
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
                      if (context.mounted) {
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
                                    SplitPillBadge(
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
                                    SplitPillBadge(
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
                                      SplitPillBadge(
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
                                      onTap: () => onRunBusyAction(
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
                                        onTap: () => onRunBusyAction(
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
                                      onTap: () => onRunBusyAction(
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
          key: simplifiedDebtsKey,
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
                      onPressed: onOpenPairCombine,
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
                  final isBusy = vmState.busyKeys.contains(settleBusyKey);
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
                              : () => onOpenCustomSettlement(debt, summary),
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
                              : () => onSettleDebtFull(debt),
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
                color: Color(0xFF16A34A),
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
                    onPressed: () => onRunBusyAction(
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
}
