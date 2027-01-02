import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../core/localization/l10n_ext.dart';
import '../../../core/theme/app_colors.dart';
import '../../../widgets/app_inline_dropdown.dart';
import '../../../widgets/app_ui_kit.dart';
import '../../payments/models/transaction_models.dart';
import '../../payments/providers/transaction_providers.dart';
import '../models/people_models.dart';
import '../providers/people_providers.dart';

class GroupLedgerView extends ConsumerStatefulWidget {
  const GroupLedgerView({
    super.key,
    required this.group,
    required this.isMobile,
    required this.onBack,
    required this.onInviteMember,
    required this.onRecordEntry,
    required this.onRemoveMember,
    required this.onDeleteTransaction,
    required this.onSavePrivateNote,
    this.onDeletePrivateNote,
  });

  final FinancialGroup group;
  final bool isMobile;
  final VoidCallback onBack;
  final VoidCallback onInviteMember;
  final VoidCallback onRecordEntry;
  final Future<void> Function(FinancialGroupMember member) onRemoveMember;
  final Future<void> Function(FinancialGroupTransaction tx) onDeleteTransaction;
  final Future<void> Function(
    FinancialGroupMember member,
    double amount,
    String notes,
  )
  onSavePrivateNote;
  final Future<void> Function(FinancialGroupMember member)? onDeletePrivateNote;

  @override
  ConsumerState<GroupLedgerView> createState() => _GroupLedgerViewState();
}

class _GroupLedgerViewState extends ConsumerState<GroupLedgerView> {
  AppLocalizations? get _l10n =>
      Localizations.of<AppLocalizations>(context, AppLocalizations);

  int _activeSubTab = 0; // 0: Overview, 1: Transactions, 2: Members

  @override
  Widget build(BuildContext context) {
    final detail = widget.group;
    final totalContributed =
        detail.totalContributedPaise ?? detail.totalPoolPaise ?? 0;
    final totalExpenses = detail.totalExpensesPaise ??
        detail.transactions.fold<int>(
          0,
          (sum, t) => sum + t.amountPaise,
        );
    final netFundInHand = totalContributed - totalExpenses;

    final theme = AppColors.of(context);
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: theme.isDark ? theme.cardSurface : Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: theme.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(widget.isMobile ? 16 : 20),
            color: const Color(0xFF17633D),
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 12,
              runSpacing: 12,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(
                        LucideIcons.folderKanban,
                        size: 18,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 12),
                    ConstrainedBox(
                      constraints: BoxConstraints(
                        maxWidth: widget.isMobile ? 220 : 380,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Wrap(
                            spacing: 8,
                            runSpacing: 4,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              Text(
                                detail.name,
                                style: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white,
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.18),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  _l10n?.peopleSyndicateUpper ?? 'SYNDICATE',
                                  style: const TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w800,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          if ((detail.description ?? '').isNotEmpty) ...[
                            const SizedBox(height: 3),
                            Text(
                              detail.description!,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.white.withValues(alpha: 0.8),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    ElevatedButton.icon(
                      onPressed: widget.onRecordEntry,
                      icon: const Icon(LucideIcons.plus, size: 14),
                      label: Text(_l10n?.peopleRecordEntry ?? 'Record Entry'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF10B981),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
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
                    OutlinedButton.icon(
                      onPressed: widget.onInviteMember,
                      icon: const Icon(LucideIcons.userPlus, size: 14),
                      label: Text(_l10n?.peopleInviteMember ?? 'Invite Member'),
                      style: OutlinedButton.styleFrom(
                        backgroundColor: Colors.white.withValues(alpha: 0.12),
                        foregroundColor: Colors.white,
                        side: BorderSide(
                          color: Colors.white.withValues(alpha: 0.28),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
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
                    InkWell(
                      onTap: widget.onBack,
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          LucideIcons.x,
                          size: 16,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: Color(0xFFE2E8F0))),
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  _subTab(
                    index: 0,
                    icon: LucideIcons.pieChart,
                    label:
                        _l10n?.peopleNetBalancesOverview ??
                        'Net Balances & Overview',
                  ),
                  _subTab(
                    index: 1,
                    icon: LucideIcons.arrowLeftRight,
                    label:
                        _l10n?.peopleTransactionsCount(
                          detail.transactions.length,
                        ) ??
                        'Transactions (${detail.transactions.length})',
                  ),
                  _subTab(
                    index: 2,
                    icon: LucideIcons.users,
                    label:
                        _l10n?.peopleMembersCount(detail.members.length) ??
                        'Members (${detail.members.length})',
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(widget.isMobile ? 16 : 20),
            child: switch (_activeSubTab) {
              0 => _buildOverviewTab(
                detail,
                totalContributed: totalContributed,
                totalExpenses: totalExpenses,
                netFundInHand: netFundInHand,
              ),
              1 => _buildTransactionsTab(detail),
              _ => _buildMembersTab(detail),
            },
          ),
        ],
      ),
    );
  }

  Widget _subTab({
    required int index,
    required IconData icon,
    required String label,
  }) {
    final active = _activeSubTab == index;
    final theme = AppColors.of(context);
    final activeColor =
        theme.isDark ? theme.primaryGreen : const Color(0xFF17633D);
    return InkWell(
      onTap: () => setState(() => _activeSubTab = index),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: active ? activeColor : Colors.transparent,
              width: 2.2,
            ),
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 14,
              color: active ? activeColor : theme.secondaryText,
            ),
            const SizedBox(width: 7),
            Text(
              label,
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: active ? FontWeight.w800 : FontWeight.w600,
                color: active ? activeColor : theme.secondaryText,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOverviewTab(
    FinancialGroup detail, {
    required int totalContributed,
    required int totalExpenses,
    required int netFundInHand,
  }) {
    final theme = AppColors.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            final cols = constraints.maxWidth >= 760
                ? 4
                : (constraints.maxWidth >= 420 ? 2 : 1);
            final cardW =
                (constraints.maxWidth - (cols - 1) * 12) / cols;

            return Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _metricTile(
                  width: cardW,
                  label:
                      _l10n?.peopleTotalContributedUpper ?? 'TOTAL CONTRIBUTED',
                  value: MoneyAmount.formatRupees(
                    totalContributed,
                    withSpace: false,
                  ),
                  bg: theme.isDark
                      ? theme.secondarySurface
                      : const Color(0xFFECFDF5),
                  labelColor: theme.isDark
                      ? theme.primaryGreen
                      : const Color(0xFF17633D),
                  valueColor: theme.isDark
                      ? theme.primaryText
                      : const Color(0xFF14532D),
                ),
                _metricTile(
                  width: cardW,
                  label: _l10n?.peopleTotalExpensesUpper ?? 'TOTAL EXPENSES',
                  value: MoneyAmount.formatRupees(
                    totalExpenses,
                    withSpace: false,
                  ),
                  bg: theme.isDark
                      ? theme.secondarySurface
                      : const Color(0xFFFEF2F2),
                  labelColor: theme.isDark
                      ? theme.error
                      : const Color(0xFFB91C1C),
                  valueColor: theme.isDark
                      ? theme.error
                      : const Color(0xFF991B1B),
                ),
                _metricTile(
                  width: cardW,
                  label:
                      _l10n?.peopleNetFundInHandUpper ?? 'NET FUND IN HAND',
                  value: MoneyAmount.formatRupees(
                    netFundInHand,
                    withSpace: false,
                  ),
                  bg: theme.isDark
                      ? theme.secondarySurface
                      : const Color(0xFFEFF6FF),
                  labelColor: theme.isDark
                      ? const Color(0xFF60A5FA)
                      : const Color(0xFF1D4ED8),
                  valueColor: theme.isDark
                      ? theme.primaryText
                      : const Color(0xFF1E40AF),
                ),
                _metricTile(
                  width: cardW,
                  label: _l10n?.peopleTargetPoolUpper ?? 'TARGET POOL',
                  value: detail.totalPoolPaise != null &&
                          detail.totalPoolPaise! > 0
                      ? MoneyAmount.formatRupees(
                          detail.totalPoolPaise!,
                          withSpace: false,
                        )
                      : (_l10n?.peopleOpenPool ?? 'Open Pool'),
                  bg: theme.isDark
                      ? theme.secondarySurface
                      : const Color(0xFFF8FAFC),
                  labelColor: theme.secondaryText,
                  valueColor: theme.primaryText,
                ),
              ],
            );
          },
        ),
        const SizedBox(height: 12),
        Container(
          width: widget.isMobile ? double.infinity : 260,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: theme.isDark
                ? theme.secondarySurface
                : const Color(0xFFF0FDF4),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: theme.isDark
                  ? theme.border
                  : const Color(0xFFBBF7D0),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 6,
                runSpacing: 4,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    _l10n?.peopleToGivePrivateUpper ?? 'TO GIVE (PRIVATE)',
                    style: TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w800,
                      color: theme.isDark
                          ? theme.primaryGreen
                          : const Color(0xFF17633D),
                    ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        LucideIcons.lock,
                        size: 11,
                        color: theme.isDark
                            ? theme.primaryGreen
                            : const Color(0xFF17633D),
                      ),
                      const SizedBox(width: 3),
                      Text(
                        _l10n?.peopleOnlyYou ?? 'Only You',
                        style: TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          color: theme.isDark
                              ? theme.primaryGreen
                              : const Color(0xFF17633D),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                '₹0',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: theme.isDark
                      ? theme.primaryText
                      : const Color(0xFF14532D),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Icon(
              LucideIcons.shieldCheck,
              size: 16,
              color: theme.isDark
                  ? theme.primaryGreen
                  : const Color(0xFF17633D),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                _l10n?.peopleMemberPositionsTitle ??
                    'Member Financial Positions & Net Dues',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: theme.primaryText,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        if (detail.members.isEmpty)
          Text(
            _l10n?.peopleNoMembersInvite ??
                'No members yet. Invite partners using @bnxmail.com.',
            style: const TextStyle(color: Color(0xFF64748B)),
          )
        else
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minWidth: 720),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      decoration: const BoxDecoration(
                        color: Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(12),
                        ),
                      ),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 170,
                            child: Text(
                              _l10n?.peopleColMember ?? 'Member',
                              style: const TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF475569),
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 120,
                            child: Text(
                              _l10n?.peopleColRoleStatus ?? 'Role / Status',
                              style: const TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF475569),
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 90,
                            child: Text(
                              _l10n?.peopleColTotalPaid ?? 'Total Paid',
                              style: const TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF475569),
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 90,
                            child: Text(
                              _l10n?.peopleColContributed ?? 'Contributed',
                              style: const TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF475569),
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 75,
                            child: Text(
                              _l10n?.peopleColOwed ?? 'Owed',
                              style: const TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF475569),
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 95,
                            child: Text(
                              _l10n?.peopleColNetBalance ?? 'Net Balance',
                              style: const TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF475569),
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 120,
                            child: Text(
                              _l10n?.peopleColMoneyToGive ?? 'Money to Give',
                              style: const TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF17633D),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    ...detail.members.asMap().entries.map((entry) {
                      final idx = entry.key;
                      final m = entry.value;
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 12,
                        ),
                        decoration: const BoxDecoration(
                          border: Border(
                            top: BorderSide(color: Color(0xFFE2E8F0)),
                          ),
                        ),
                        child: Row(
                          children: [
                            SizedBox(
                              width: 170,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    m.name,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w800,
                                      color: Color(0xFF0F172A),
                                    ),
                                  ),
                                  if ((m.bnxmail ?? '').isNotEmpty)
                                    Text(
                                      m.bnxmail!,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 11,
                                        color: Color(0xFF64748B),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                            SizedBox(
                              width: 120,
                              child: Wrap(
                                spacing: 4,
                                children: [
                                  _miniPill(
                                    idx == 0 ? 'admin' : (m.role ?? 'member'),
                                    bg: const Color(0xFFF1F5F9),
                                    fg: const Color(0xFF334155),
                                  ),
                                  _miniPill(
                                    'Active',
                                    bg: const Color(0xFFECFDF5),
                                    fg: const Color(0xFF17633D),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(
                              width: 90,
                              child: Text(
                                '₹0',
                                style: TextStyle(fontWeight: FontWeight.w700),
                              ),
                            ),
                            const SizedBox(
                              width: 90,
                              child: Text(
                                '₹0',
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF17633D),
                                ),
                              ),
                            ),
                            const SizedBox(
                              width: 75,
                              child: Text(
                                '₹0',
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFFDC2626),
                                ),
                              ),
                            ),
                            const SizedBox(
                              width: 95,
                              child: Text(
                                '₹0',
                                style: TextStyle(fontWeight: FontWeight.w700),
                              ),
                            ),
                            SizedBox(
                              width: 120,
                              child: OutlinedButton.icon(
                                onPressed: () => _openNoteDialog(m),
                                icon: const Icon(LucideIcons.lock, size: 12),
                                label: Text(
                                  (m.note ?? '').isNotEmpty
                                      ? (_l10n?.peopleEditNote ?? 'Edit Note')
                                      : (_l10n?.peopleAddNoteToGive ??
                                          '+ Note to Give'),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                style: OutlinedButton.styleFrom(
                                  backgroundColor: const Color(0xFFF0FDF4),
                                  foregroundColor: const Color(0xFF17633D),
                                  side: const BorderSide(
                                    color: Color(0xFFBBF7D0),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 6,
                                  ),
                                  minimumSize: Size.zero,
                                  tapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                  textStyle: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildTransactionsTab(FinancialGroup detail) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                _l10n?.peopleSharedEntriesTitle ?? 'Shared Financial Entries',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF0F172A),
                ),
              ),
            ),
            const SizedBox(width: 8),
            ElevatedButton.icon(
              onPressed: widget.onRecordEntry,
              icon: const Icon(LucideIcons.plus, size: 14),
              label: Text(_l10n?.peopleRecordEntry ?? 'Record Entry'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF17633D),
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        if (detail.transactions.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 34),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: Center(
              child: Text(
                _l10n?.peopleNoGroupTxYet ??
                    'No financial transactions logged yet. Click "Record Entry" to log contributions, expenditures, or settlements.',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 12.5,
                  color: Color(0xFF64748B),
                ),
              ),
            ),
          )
        else
          ...detail.transactions.map((tx) {
            final rawType = (tx.type ?? 'ENTRY').trim().toUpperCase();
            final isLoan = rawType == 'LOAN';
            final isIncome = rawType == 'INCOME' ||
                rawType == 'CONTRIBUTION' ||
                rawType == 'CREDIT';
            final badgeBg = isLoan
                ? const Color(0xFFEFF6FF)
                : isIncome
                    ? const Color(0xFFDCFCE7)
                    : const Color(0xFFFEF2F2);
            final badgeFg = isLoan
                ? const Color(0xFF1D4ED8)
                : isIncome
                    ? const Color(0xFF15803D)
                    : const Color(0xFFB91C1C);
            final amountColor = isIncome
                ? const Color(0xFF17633D)
                : const Color(0xFFB91C1C);
            final categoryText = (tx.category ?? '').trim();
            final payerText = (tx.paidBy ?? '').trim();
            final subtitleParts = <String>[
              if (categoryText.isNotEmpty) categoryText,
              if (payerText.isNotEmpty) 'By $payerText',
            ];

            return Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFE5E7EB)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.025),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: badgeBg,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          rawType,
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.4,
                            color: badgeFg,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          tx.date ?? '-',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 11,
                            color: Color(0xFF6B7280),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        MoneyAmount.formatRupees(
                          tx.amountPaise,
                          withSpace: false,
                        ),
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          color: amountColor,
                        ),
                      ),
                      const SizedBox(width: 8),
                      InkWell(
                        onTap: () => widget.onDeleteTransaction(tx),
                        borderRadius: BorderRadius.circular(8),
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFEF2F2),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: const Color(0xFFFECACA),
                            ),
                          ),
                          child: const Icon(
                            LucideIcons.trash2,
                            size: 14,
                            color: Color(0xFFDC2626),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    tx.description ?? (_l10n?.peopleGroupEntry ?? 'Group Entry'),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF111827),
                    ),
                  ),
                  if (subtitleParts.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(
                      subtitleParts.join(' • '),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 11.5,
                        color: Color(0xFF6B7280),
                      ),
                    ),
                  ],
                ],
              ),
            );
          }),
      ],
    );
  }

  Widget _buildMembersTab(FinancialGroup detail) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 12,
          runSpacing: 10,
          children: [
            Text(
              _l10n?.peopleGroupGovernanceTitle ??
                  'Group Governance & Participants',
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w800,
                color: Color(0xFF0F172A),
              ),
            ),
            ElevatedButton.icon(
              onPressed: widget.onInviteMember,
              icon: const Icon(LucideIcons.userPlus, size: 14),
              label: Text(_l10n?.peopleInvitePartner ?? 'Invite Partner'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF14532D),
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        if (detail.members.isEmpty)
          const Text(
            'No members yet. Invite partners using @bnxmail.com.',
            style: TextStyle(color: Color(0xFF64748B)),
          )
        else
          Wrap(
            spacing: 14,
            runSpacing: 14,
            children: detail.members.asMap().entries.map((entry) {
              final idx = entry.key;
              final m = entry.value;
              final roleUpper = (m.role ?? '').trim().toUpperCase();
              final isAdmin = roleUpper == 'ADMIN' || (roleUpper.isEmpty && idx == 0);
              final statusLower = (m.status ?? '').trim().toLowerCase();
              final isPendingInvite =
                  statusLower == 'pending' || statusLower == 'invited';
              return Container(
                width: widget.isMobile ? double.infinity : 285,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            m.name,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF0F172A),
                            ),
                          ),
                        ),
                        _miniPill(
                          roleUpper.isNotEmpty
                              ? roleUpper
                              : (isAdmin ? 'ADMIN' : 'MEMBER'),
                          bg: const Color(0xFFF1F5F9),
                          fg: const Color(0xFF334155),
                        ),
                      ],
                    ),
                    if ((m.bnxmail ?? '').isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(
                            LucideIcons.mail,
                            size: 12,
                            color: Color(0xFF64748B),
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              m.bnxmail!,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 11.5,
                                color: Color(0xFF64748B),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                    const SizedBox(height: 12),
                    Builder(
                      builder: (context) {
                        final hasNote =
                            m.privateNoteAmount != null ||
                            (m.privateNoteText ?? '').isNotEmpty ||
                            (m.note ?? '').isNotEmpty;
                        final noteMemo = m.privateNoteText ?? m.note ?? '';
                        return Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF0FDF4),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: const Color(0xFFBBF7D0)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Icon(
                                    LucideIcons.lock,
                                    size: 12,
                                    color: Color(0xFF17633D),
                                  ),
                                  const SizedBox(width: 6),
                                  Expanded(
                                    child: Text(
                                      _l10n?.peopleMyPrivateNote ??
                                          'My Private Note (Only for me)',
                                      style: const TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w800,
                                        color: Color(0xFF14532D),
                                      ),
                                    ),
                                  ),
                                  InkWell(
                                    onTap: () => _openNoteDialog(m),
                                    child: Text(
                                      hasNote
                                          ? (_l10n?.actionEdit ?? 'Edit')
                                          : (_l10n?.peopleAddNoteToGive ??
                                              '+ Note to Give'),
                                      style: const TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w800,
                                        color: Color(0xFF17633D),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              if (m.privateNoteAmount != null) ...[
                                Text(
                                  'I will give: ₹${_formatPrivateAmount(m.privateNoteAmount!)}',
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xFF0F172A),
                                  ),
                                ),
                                if (noteMemo.isNotEmpty) ...[
                                  const SizedBox(height: 2),
                                  Text(
                                    '"$noteMemo"',
                                    style: const TextStyle(
                                      fontSize: 11.5,
                                      fontStyle: FontStyle.italic,
                                      color: Color(0xFF15803D),
                                    ),
                                  ),
                                ],
                              ] else
                                Text(
                                  noteMemo.isNotEmpty
                                      ? noteMemo
                                      : (_l10n?.peopleNoPrivateCommitment ??
                                          'No private commitment set yet'),
                                  style: const TextStyle(
                                    fontSize: 11.5,
                                    color: Color(0xFF17633D),
                                  ),
                                ),
                            ],
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 12),
                    const Divider(height: 1, color: Color(0xFFF1F5F9)),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              isPendingInvite
                                  ? LucideIcons.clock
                                  : LucideIcons.check,
                              size: 13,
                              color: isPendingInvite
                                  ? const Color(0xFFB45309)
                                  : const Color(0xFF17633D),
                            ),
                            const SizedBox(width: 5),
                            Text(
                              isPendingInvite
                                  ? (_l10n?.peoplePendingInvite ??
                                      'Pending Invite')
                                  : (_l10n?.peopleActiveMember ??
                                      'Active Member'),
                              style: TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                                color: isPendingInvite
                                    ? const Color(0xFFB45309)
                                    : const Color(0xFF17633D),
                              ),
                            ),
                          ],
                        ),
                        if (!isAdmin)
                          InkWell(
                            onTap: () => widget.onRemoveMember(m),
                            borderRadius: BorderRadius.circular(6),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                                vertical: 2,
                              ),
                              child: Text(
                                _l10n?.peopleRemove ?? 'Remove',
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFFEF4444),
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
      ],
    );
  }

  String _formatPrivateAmount(double amount) {
    final isWhole = amount == amount.roundToDouble();
    final fixed = isWhole ? amount.toInt().toString() : amount.toStringAsFixed(2);
    final parts = fixed.split('.');
    final intPart = parts[0];
    if (intPart.length <= 3) return fixed;
    final last3 = intPart.substring(intPart.length - 3);
    final rest = intPart.substring(0, intPart.length - 3);
    final formattedRest = rest.replaceAllMapped(
      RegExp(r'(\d)(?=(\d{2})+$)'),
      (m) => '${m[1]},',
    );
    return parts.length > 1 ? '$formattedRest,$last3.${parts[1]}' : '$formattedRest,$last3';
  }

  Future<void> _openNoteDialog(FinancialGroupMember m) async {
    final result = await showDialog<({bool delete, double amount, String notes})>(
      context: context,
      barrierDismissible: false,
      builder: (_) => _PrivateMemberNoteDialog(
        member: m,
        canDelete: widget.onDeletePrivateNote != null,
      ),
    );
    if (!mounted || result == null) return;
    if (result.delete) {
      await widget.onDeletePrivateNote?.call(m);
    } else {
      await widget.onSavePrivateNote(m, result.amount, result.notes);
    }
  }

  Widget _metricTile({
    required double width,
    required String label,
    required String value,
    required Color bg,
    required Color labelColor,
    required Color valueColor,
  }) {
    return Container(
      width: width,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w800,
              color: labelColor,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: valueColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _miniPill(String text, {required Color bg, required Color fg}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700, color: fg),
      ),
    );
  }
}

class RecordGroupTransactionDialog extends StatefulWidget {
  const RecordGroupTransactionDialog({
    super.key,
    required this.group,
    required this.accountKey,
    required this.ref,
  });

  final FinancialGroup group;
  final String? accountKey;
  final WidgetRef ref;

  @override
  State<RecordGroupTransactionDialog> createState() =>
      _RecordGroupTransactionDialogState();
}

class _RecordGroupTransactionDialogState
    extends State<RecordGroupTransactionDialog> {
  AppLocalizations? get _l10n =>
      Localizations.of<AppLocalizations>(context, AppLocalizations);

  String _localizedEntryType(String t) {
    final l = _l10n;
    if (l == null) return t;
    return switch (t) {
      'Group Expense' => l.peopleEntryGroupExpense,
      'Member Deposit' => l.peopleEntryMemberDeposit,
      'Member Loan' => l.peopleEntryMemberLoan,
      'Settlement' => l.peopleEntrySettlement,
      _ => t,
    };
  }

  final TextEditingController _amountCtrl = TextEditingController();
  final TextEditingController _descCtrl = TextEditingController();
  final TextEditingController _catCtrl = TextEditingController(text: 'General');

  String _entryType = 'Group Expense';
  DateTime _date = DateTime.now();
  String? _err;
  bool _isSubmitting = false;

  static const List<String> _entryTypes = [
    'Group Expense',
    'Member Deposit',
    'Member Loan',
    'Settlement',
  ];

  @override
  void dispose() {
    _amountCtrl.dispose();
    _descCtrl.dispose();
    _catCtrl.dispose();
    super.dispose();
  }

  String _formatDate(DateTime d) {
    final dd = d.day.toString().padLeft(2, '0');
    final mm = d.month.toString().padLeft(2, '0');
    return '$dd-$mm-${d.year}';
  }

  Future<void> _submit() async {
    final paise = MoneyAmount.tryParseInputToPaise(_amountCtrl.text);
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
    if (paise == null || paise <= 0) {
      setState(
        () => _err =
            _l10n?.peopleErrAmountPositive ?? 'Enter a valid amount > ₹0.',
      );
      return;
    }
    if (desc.isEmpty) {
      setState(
        () => _err =
            _l10n?.peopleErrTitleDescRequired ??
            'Title / Description is required.',
      );
      return;
    }
    final firstMember =
        widget.group.members.isNotEmpty ? widget.group.members.first : null;
    final payerId = firstMember != null
        ? (firstMember.userId ?? firstMember.id)
        : 1;

    setState(() {
      _isSubmitting = true;
      _err = null;
    });

    try {
      final mappedType = switch (_entryType) {
        'Member Deposit' => 'contribution',
        'Member Loan' => 'loan',
        'Settlement' => 'settlement',
        _ => 'expense',
      };
      final apiDate =
          '${_date.year.toString().padLeft(4, '0')}-${_date.month.toString().padLeft(2, '0')}-${_date.day.toString().padLeft(2, '0')}';
      await widget.ref
          .read(peopleMutationProvider)
          .createGroupTransaction(
            groupId: widget.group.id,
            amountPaise: paise,
            description: desc,
            paidBy: payerId > 0 ? payerId : 1,
            type: mappedType,
            category: _catCtrl.text.trim(),
            date: apiDate,
          );
      if (!mounted) return;
      Navigator.of(context).pop(true);
    } on PeopleMutationException catch (e) {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _err = e.message;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _err = _l10n?.peopleErrSaveEntry ?? 'Failed to save entry.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final maxHeight =
        (MediaQuery.sizeOf(context).height -
                MediaQuery.viewInsetsOf(context).bottom -
                40)
            .clamp(280.0, 680.0);

    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 460, maxHeight: maxHeight),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final twoCol = constraints.maxWidth >= 360;
              return Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          _l10n?.peopleRecordGroupTx ??
                              'Record Group Transaction',
                          style: const TextStyle(
                            fontSize: 17.5,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF0F172A),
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
                  if (twoCol)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: _entryTypeField()),
                        const SizedBox(width: 12),
                        Expanded(child: _amountField()),
                      ],
                    )
                  else ...[
                    _entryTypeField(),
                    const SizedBox(height: 12),
                    _amountField(),
                  ],
                  const SizedBox(height: 14),
                  Text(
                    _l10n?.peopleTitleDescRequired ?? 'Title / Description *',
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
                          _l10n?.peopleHintSupplierBatch ??
                          'e.g. Supplier Batch Payment or Initial Capital',
                    ),
                  ),
                  const SizedBox(height: 14),
                  if (twoCol)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: _categoryField()),
                        const SizedBox(width: 12),
                        Expanded(child: _dateField()),
                      ],
                    )
                  else ...[
                    _categoryField(),
                    const SizedBox(height: 12),
                    _dateField(),
                  ],
                  const SizedBox(height: 20),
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
                            foregroundColor: const Color(0xFF0F172A),
                            padding: const EdgeInsets.symmetric(vertical: 13),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: Text(
                            _l10n?.actionCancel ?? 'Cancel',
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
                                ? (_l10n?.actionSaving ?? 'Saving...')
                                : (_l10n?.peopleSaveEntry ?? 'Save Entry'),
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

  Widget _entryTypeField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _l10n?.peopleEntryType ?? 'Entry Type',
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: Color(0xFF0F172A),
          ),
        ),
        const SizedBox(height: 6),
        AppInlineDropdown<String>(
          value: _entryType,
          height: 44,
          items: _entryTypes
              .map(
                (t) => DropdownMenuItem(
                  value: t,
                  child: Text(_localizedEntryType(t)),
                ),
              )
              .toList(),
          onChanged: _isSubmitting
              ? null
              : (v) {
                  if (v != null) setState(() => _entryType = v);
                },
        ),
      ],
    );
  }

  Widget _amountField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Amount *',
          style: TextStyle(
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
          inputFormatters: [
            const CurrencyInputFormatter(integerDigits: 12, decimalDigits: 2),
          ],
          decoration: _deco(hint: '0.00'),
        ),
      ],
    );
  }

  Widget _categoryField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _l10n?.incomeCategoryLabel ?? 'Category',
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: Color(0xFF0F172A),
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: _catCtrl,
          enabled: !_isSubmitting,
          decoration: _deco(),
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
                    initialDate: _date,
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2050),
                  );
                  if (picked != null && mounted) setState(() => _date = picked);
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
                Text(_formatDate(_date), style: const TextStyle(fontSize: 13)),
                const Icon(LucideIcons.calendar, size: 15),
              ],
            ),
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

class InvitePartnerGroupDialog extends StatefulWidget {
  const InvitePartnerGroupDialog({super.key});

  @override
  State<InvitePartnerGroupDialog> createState() =>
      _InvitePartnerGroupDialogState();
}

class _InvitePartnerGroupDialogState extends State<InvitePartnerGroupDialog> {
  AppLocalizations? get _l10n =>
      Localizations.of<AppLocalizations>(context, AppLocalizations);

  String _localizedRole(String r) {
    final l = _l10n;
    if (l == null) return r;
    if (r.startsWith('Manager')) return l.peopleRoleManagerDesc;
    if (r.startsWith('Auditor')) return l.peopleRoleAuditorDesc;
    return l.peopleRoleMemberDesc;
  }

  final TextEditingController _nameCtrl = TextEditingController();
  final TextEditingController _emailCtrl = TextEditingController();
  String _role = 'Member (Can view ledger & contribute)';
  String? _err;

  static const List<String> _roles = [
    'Member (Can view ledger & contribute)',
    'Manager (Can record & edit transactions)',
    'Auditor (Read-only financial auditor)',
  ];

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    final email = _emailCtrl.text.trim();
    final name = _nameCtrl.text.trim();
    if (!email.contains('@')) {
      setState(
        () => _err =
            _l10n?.peopleErrValidBnx ?? 'Enter a valid @bnxmail.com email.',
      );
      return;
    }
    final normalizedRole = switch (_role) {
      final r when r.startsWith('Manager') => 'manager',
      final r when r.startsWith('Auditor') => 'auditor',
      _ => 'member',
    };
    Navigator.of(context).pop(<String, String>{
      'email': email,
      'name': name.isEmpty ? email.split('@').first : name,
      'role': normalizedRole,
    });
  }

  @override
  Widget build(BuildContext context) {
    final maxHeight =
        (MediaQuery.sizeOf(context).height -
                MediaQuery.viewInsetsOf(context).bottom -
                40)
            .clamp(280.0, 620.0);

    final theme = AppColors.of(context);
    return Dialog(
      backgroundColor: theme.isDark ? theme.cardSurface : Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 440, maxHeight: maxHeight),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.all(22),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      _l10n?.peopleInvitePartnerToGroup ??
                          'Invite Partner to Group',
                      style: TextStyle(
                        fontSize: 17.5,
                        fontWeight: FontWeight.w800,
                        color: theme.primaryText,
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
                        color: theme.isDark
                            ? theme.secondarySurface
                            : const Color(0xFFF1F5F9),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        LucideIcons.x,
                        size: 15,
                        color: theme.secondaryText,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                _l10n?.peoplePartnerName ?? 'Partner Name',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: theme.primaryText,
                ),
              ),
              const SizedBox(height: 6),
              TextField(
                controller: _nameCtrl,
                style: TextStyle(color: theme.primaryText),
                decoration: _deco(
                  hint: _l10n?.peopleHintRamesh ?? 'e.g. Ramesh Patel',
                ),
              ),
              const SizedBox(height: 14),
              Text(
                _l10n?.peoplePartnerBnxEmailRequired ??
                    'Partner @bnxmail.com Email *',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: theme.primaryText,
                ),
              ),
              const SizedBox(height: 6),
              TextField(
                controller: _emailCtrl,
                keyboardType: TextInputType.emailAddress,
                style: TextStyle(color: theme.primaryText),
                decoration: _deco(hint: 'partner@bnxmail.com', error: _err),
              ),
              const SizedBox(height: 4),
              Text(
                _l10n?.peopleOnlyOfficialBnx ??
                    'Only official @bnxmail.com accounts can receive financial invitations',
                style: TextStyle(fontSize: 10.5, color: theme.secondaryText),
              ),
              const SizedBox(height: 14),
              Text(
                _l10n?.peopleAssignedAccessRole ?? 'Assigned Access Role',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: theme.primaryText,
                ),
              ),
              const SizedBox(height: 6),
              AppInlineDropdown<String>(
                value: _role,
                height: 44,
                items: _roles
                    .map(
                      (r) => DropdownMenuItem(
                        value: r,
                        child: Text(
                          _localizedRole(r),
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 12.5),
                        ),
                      ),
                    )
                    .toList(),
                onChanged: (v) {
                  if (v != null) setState(() => _role = v);
                },
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      style: TextButton.styleFrom(
                        backgroundColor: theme.isDark
                            ? theme.secondarySurface
                            : const Color(0xFFF1F5F9),
                        foregroundColor: theme.primaryText,
                        padding: const EdgeInsets.symmetric(vertical: 13),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text(
                        _l10n?.actionCancel ?? 'Cancel',
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    flex: 3,
                    child: ElevatedButton(
                      onPressed: _submit,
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
                        _l10n?.peopleDispatchInvitation ??
                            'Dispatch Invitation',
                        style: const TextStyle(fontWeight: FontWeight.w700),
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

  InputDecoration _deco({String? hint, String? error}) {
    final theme = AppColors.of(context);
    return InputDecoration(
      hintText: hint,
      errorText: error,
      hintStyle: TextStyle(fontSize: 13, color: theme.secondaryText),
      filled: true,
      fillColor: theme.isDark ? theme.secondarySurface : Colors.white,
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: theme.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: theme.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(
          color: theme.isDark ? theme.primaryGreen : const Color(0xFF17633D),
          width: 1.3,
        ),
      ),
    );
  }
}

class _PrivateMemberNoteDialog extends StatefulWidget {
  final FinancialGroupMember member;
  final bool canDelete;

  const _PrivateMemberNoteDialog({
    required this.member,
    required this.canDelete,
  });

  @override
  State<_PrivateMemberNoteDialog> createState() =>
      _PrivateMemberNoteDialogState();
}

class _PrivateMemberNoteDialogState extends State<_PrivateMemberNoteDialog> {
  AppLocalizations? get _l10n =>
      Localizations.of<AppLocalizations>(context, AppLocalizations);

  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _amountCtrl;
  late final TextEditingController _memoCtrl;

  bool get _hasExistingNote =>
      widget.member.privateNoteAmount != null ||
      (widget.member.privateNoteText ?? widget.member.note ?? '')
          .trim()
          .isNotEmpty;

  @override
  void initState() {
    super.initState();
    final amt = widget.member.privateNoteAmount;
    final initialAmount = amt != null
        ? (amt == amt.roundToDouble()
              ? amt.toInt().toString()
              : amt.toStringAsFixed(2))
        : '';
    final initialMemo =
        (widget.member.privateNoteText ?? widget.member.note ?? '').trim();
    _amountCtrl = TextEditingController(text: initialAmount);
    _memoCtrl = TextEditingController(text: initialMemo);
  }

  @override
  void dispose() {
    _amountCtrl.dispose();
    _memoCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final m = widget.member;
    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Form(
            key: _formKey,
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
                      alignment: Alignment.center,
                      child: const Icon(
                        LucideIcons.lock,
                        size: 16,
                        color: Color(0xFF15803D),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _l10n?.peoplePrivateMemberNote ??
                                'Private Member Note',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF0F172A),
                            ),
                          ),
                          const SizedBox(height: 1),
                          Text(
                            _l10n?.peopleOnlyVisibleToYou ??
                                'Only visible to you',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF15803D),
                            ),
                          ),
                        ],
                      ),
                    ),
                    InkWell(
                      onTap: () => Navigator.of(context).pop(),
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        width: 30,
                        height: 30,
                        decoration: const BoxDecoration(
                          color: Color(0xFFF1F5F9),
                          shape: BoxShape.circle,
                        ),
                        alignment: Alignment.center,
                        child: const Icon(
                          LucideIcons.x,
                          size: 15,
                          color: Color(0xFF475569),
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
                    border: Border.all(color: const Color(0xFFE2E8F0)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _l10n?.peopleTargetMemberUpper ?? 'TARGET MEMBER',
                        style: const TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF64748B),
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        m.name,
                        style: const TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                      if ((m.bnxmail ?? '').trim().isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(
                          m.bnxmail!.trim(),
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Text.rich(
                  TextSpan(
                    text:
                        '${_l10n?.peopleHowMuchGive ?? 'How much money will you give?'} ',
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF334155),
                    ),
                    children: const [
                      TextSpan(
                        text: '*',
                        style: TextStyle(color: Color(0xFFEF4444)),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 6),
                TextFormField(
                  controller: _amountCtrl,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF0F172A),
                  ),
                  decoration: InputDecoration(
                    hintText: 'e.g. 5000',
                    hintStyle: const TextStyle(
                      fontSize: 13.5,
                      color: Color(0xFF94A3B8),
                    ),
                    filled: true,
                    fillColor: Colors.white,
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
                        color: Color(0xFF14532D),
                        width: 1.4,
                      ),
                    ),
                  ),
                  validator: (v) {
                    final parsed = double.tryParse((v ?? '').trim());
                    if (parsed == null || parsed <= 0) {
                      return 'Enter a valid amount';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 14),
                Text(
                  _l10n?.peoplePrivateMemoOptional ??
                      'Private Memo / Reason (Optional)',
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF334155),
                  ),
                ),
                const SizedBox(height: 6),
                TextFormField(
                  controller: _memoCtrl,
                  maxLines: 3,
                  style: const TextStyle(
                    fontSize: 13.5,
                    color: Color(0xFF0F172A),
                  ),
                  decoration: InputDecoration(
                    hintText:
                        _l10n?.peopleHintRawMaterials ??
                        'e.g. For raw materials share, to be settled next Tuesday...',
                    hintStyle: const TextStyle(
                      fontSize: 12.5,
                      color: Color(0xFF94A3B8),
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.all(14),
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
                        color: Color(0xFF14532D),
                        width: 1.4,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFECFDF5),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: const Color(0xFFBBF7D0)),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        LucideIcons.lock,
                        size: 14,
                        color: Color(0xFF15803D),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          _l10n?.peoplePrivateNotePrivacy ??
                              'This note and amount will NEVER be visible to any other group member or admin.',
                          style: const TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF14532D),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    if (_hasExistingNote && widget.canDelete) ...[
                      TextButton(
                        onPressed: () => Navigator.of(context).pop((
                          delete: true,
                          amount: 0.0,
                          notes: '__DELETE_NOTE__',
                        )),
                        style: TextButton.styleFrom(
                          foregroundColor: const Color(0xFFDC2626),
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                        ),
                        child: Text(
                          _l10n?.actionDelete ?? 'Delete',
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                      const SizedBox(width: 6),
                    ],
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.of(context).pop(),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFF0F172A),
                          side: const BorderSide(color: Color(0xFFE2E8F0)),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Text(
                          _l10n?.actionCancel ?? 'Cancel',
                          style: const TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      flex: 2,
                      child: ElevatedButton(
                        onPressed: () {
                          if (!(_formKey.currentState?.validate() ?? false)) {
                            return;
                          }
                          final amt = double.parse(_amountCtrl.text.trim());
                          final memo = _memoCtrl.text.trim();
                          Navigator.of(context).pop((
                            delete: false,
                            amount: amt,
                            notes: memo,
                          ));
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF14532D),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Text(
                          _l10n?.peopleSavePrivateNote ?? 'Save Private Note',
                          style: const TextStyle(
                            fontSize: 13.5,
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
        ),
      ),
    );
  }
}
