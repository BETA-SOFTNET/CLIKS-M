import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../widgets/app_ui_kit.dart';
import '../../payments/models/transaction_models.dart';
import '../../payments/providers/transaction_providers.dart';
import '../models/people_models.dart';
import '../providers/people_providers.dart';
import '../widgets/create_group_dialog.dart';
import '../widgets/enroll_contact_dialog.dart';
import '../widgets/record_transaction_dialog.dart';
import '../widgets/schedule_reminder_panel.dart';

class PeoplePage extends ConsumerStatefulWidget {
  const PeoplePage({super.key});

  @override
  ConsumerState<PeoplePage> createState() => _PeoplePageState();
}

class _PeoplePageState extends ConsumerState<PeoplePage> {
  static const Color _primaryGreen = Color(0xFF17633D);
  static const Color _darkGreenText = Color(0xFF07543D);
  static const Color _softGreenBg = Color(0xFFF1FAF4);
  static const Color _softGreenBorder = Color(0xFFBCE3CA);
  static const Color _cardBorder = Color(0xFFE5ECE7);
  static const Color _tabBarBg = Color(0xFFF1F6F3);

  int _activeTab = 0;
  bool _searchExpanded = false;
  String _searchQuery = '';
  String _contactFilter = 'All';
  final TextEditingController _searchController = TextEditingController();

  PeopleContact? _selectedContact;
  FinancialGroup? _selectedGroup;
  final Set<String> _busyActionKeys = <String>{};

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _resetForContextSwitch() {
    _searchController.clear();
    setState(() {
      _selectedContact = null;
      _selectedGroup = null;
      _searchQuery = '';
      _searchExpanded = false;
      _contactFilter = 'All';
      _busyActionKeys.clear();
    });
  }

  Future<void> _openAddContactDialog({PeopleContact? existing}) async {
    final accountCtx = ref.read(transactionAccountContextProvider);
    if (!accountCtx.isAccountSelected) {
      AppSnackbar.show(
        context,
        'Select an account first.',
        type: SnackType.warning,
      );
      return;
    }

    final result = await showDialog<PeopleContact>(
      context: context,
      barrierColor: existing == null ? const Color(0x6007543D) : null,
      builder: (_) {
        final dialog = EnrollContactDialog(existingContact: existing);
        return existing == null
            ? BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
                child: dialog,
              )
            : dialog;
      },
    );
    if (result != null && mounted) {
      if (_selectedContact?.id == result.id) {
        setState(() => _selectedContact = result);
      }
      AppSnackbar.show(
        context,
        existing == null
            ? "Contact '${result.name}' added."
            : "Contact '${result.name}' updated.",
        type: SnackType.success,
      );
    }
  }

  Future<void> _openLogTransactionDialog({int? initialPersonId}) async {
    final accountCtx = ref.read(transactionAccountContextProvider);
    if (!accountCtx.isAccountSelected) {
      AppSnackbar.show(
        context,
        'Select an account first.',
        type: SnackType.warning,
      );
      return;
    }

    final created = await showDialog<PeopleTransactionRecord>(
      context: context,
      builder: (_) => RecordTransactionDialog(initialPersonId: initialPersonId),
    );
    if (created != null && mounted) {
      AppSnackbar.show(
        context,
        'Transaction logged successfully.',
        type: SnackType.success,
      );
    }
  }

  Future<void> _openCreateGroupDialog() async {
    final accountCtx = ref.read(transactionAccountContextProvider);
    if (!accountCtx.isAccountSelected) {
      AppSnackbar.show(
        context,
        'Select an account first.',
        type: SnackType.warning,
      );
      return;
    }

    final created = await showDialog<FinancialGroup>(
      context: context,
      barrierColor: const Color(0x6007543D),
      builder: (_) => BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
        child: const CreateGroupDialog(),
      ),
    );
    if (created != null && mounted) {
      AppSnackbar.show(
        context,
        "Group '${created.name}' created.",
        type: SnackType.success,
      );
    }
  }

  Future<void> _openDispatchAlertDialog({int? initialPersonId}) async {
    final accountCtx = ref.read(transactionAccountContextProvider);
    if (!accountCtx.isAccountSelected) {
      AppSnackbar.show(
        context,
        'Select an account first.',
        type: SnackType.warning,
      );
      return;
    }

    await showDialog<void>(
      context: context,
      builder: (dialogCtx) => ScheduleReturnReminderPanel(
        initialPersonId: initialPersonId,
        onClose: () => Navigator.of(dialogCtx).pop(),
      ),
    );
  }

  Future<void> _runBusyAction(
    String key,
    Future<void> Function() action, {
    String? successMessage,
  }) async {
    if (_busyActionKeys.contains(key)) return;
    setState(() => _busyActionKeys.add(key));
    try {
      await action();
      if (mounted && successMessage != null) {
        AppSnackbar.show(context, successMessage, type: SnackType.success);
      }
    } on PeopleMutationException catch (e) {
      if (mounted) {
        AppSnackbar.show(context, e.message, type: SnackType.error);
      }
    } catch (_) {
      if (mounted) {
        AppSnackbar.show(
          context,
          'Action failed. Please try again.',
          type: SnackType.error,
        );
      }
    } finally {
      if (mounted) {
        setState(() => _busyActionKeys.remove(key));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<TransactionAccountContext>(transactionAccountContextProvider, (
      previous,
      next,
    ) {
      if (previous?.userAccountKey != next.userAccountKey ||
          previous?.isAccountSelected != next.isAccountSelected) {
        _resetForContextSwitch();
      }
    });

    final accountContext = ref.watch(transactionAccountContextProvider);
    final contactsState = ref.watch(peopleContactsProvider);
    final groupsState = ref.watch(peopleGroupsProvider);
    final requestsState = ref.watch(peopleIncomingRequestsProvider);
    final transactionsState = ref.watch(peopleTransactionsProvider);
    final remindersState = ref.watch(peopleRemindersProvider);

    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 760;

    if (!accountContext.isAccountSelected) {
      return Scaffold(
        backgroundColor: const Color(0xFFF7FAF8),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(isMobile ? 16 : 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(isMobile: isMobile, hasAccount: false),
              const SizedBox(height: 24),
              _buildSelectAccountCard(),
            ],
          ),
        ),
      );
    }

    if (_selectedContact != null) {
      return Scaffold(
        backgroundColor: const Color(0xFFF7FAF8),
        body: _buildContactDetailView(_selectedContact!, isMobile: isMobile),
      );
    }

    if (_selectedGroup != null) {
      return Scaffold(
        backgroundColor: const Color(0xFFF7FAF8),
        body: _buildGroupDetailView(_selectedGroup!, isMobile: isMobile),
      );
    }

    final summary = PeopleSummaryMetrics.compute(
      contacts: contactsState.items,
      transactions: transactionsState.items,
    );

    return Scaffold(
      backgroundColor: const Color(0xFFF7FAF8),
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          isMobile ? 14 : 24,
          isMobile ? 14 : 20,
          isMobile ? 14 : 24,
          32,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(isMobile: isMobile, hasAccount: true),
            const SizedBox(height: 16),
            _buildKpiCards(
              isMobile: isMobile,
              summary: summary,
              contactsState: contactsState,
              transactionsState: transactionsState,
            ),
            const SizedBox(height: 16),
            _buildTabAndFilterBar(
              isMobile: isMobile,
              contactsCount: contactsState.items.length,
              pendingRequestsCount: requestsState.items.length,
            ),
            if (_searchExpanded) ...[
              const SizedBox(height: 10),
              _buildInlineSearchField(),
            ],
            const SizedBox(height: 14),
            _buildActiveTabBody(
              isMobile: isMobile,
              contactsState: contactsState,
              groupsState: groupsState,
              requestsState: requestsState,
              transactionsState: transactionsState,
              remindersState: remindersState,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader({required bool isMobile, required bool hasAccount}) {
    final titleSection = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: _primaryGreen,
            borderRadius: BorderRadius.circular(11),
          ),
          child: const Icon(LucideIcons.users, color: Colors.white, size: 20),
        ),
        const SizedBox(width: 12),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'People Network',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: _darkGreenText,
                  letterSpacing: -0.3,
                  height: 1.15,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'Track peer-to-peer relationships, log personal advances, track friendly loans, and set ledger alerts.',
                style: TextStyle(
                  fontSize: 12.5,
                  color: Color(0xFF64748B),
                  height: 1.35,
                ),
              ),
            ],
          ),
        ),
      ],
    );

    final actionButtons = Wrap(
      spacing: 10,
      runSpacing: 10,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        if (hasAccount)
          IconButton(
            tooltip: 'Refresh People data',
            onPressed: () {
              ref.read(peopleContactsProvider.notifier).refresh();
              ref.read(peopleGroupsProvider.notifier).refresh();
              ref.read(peopleIncomingRequestsProvider.notifier).refresh();
              ref.read(peopleTransactionsProvider.notifier).refresh();
              ref.read(peopleRemindersProvider.notifier).refresh();
            },
            icon: const Icon(
              LucideIcons.refreshCw,
              size: 16,
              color: _primaryGreen,
            ),
            style: IconButton.styleFrom(
              backgroundColor: Colors.white,
              side: const BorderSide(color: _cardBorder),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        OutlinedButton.icon(
          onPressed: hasAccount ? () => _openLogTransactionDialog() : null,
          icon: const Icon(LucideIcons.arrowLeftRight, size: 15),
          label: const Text('Log Transaction'),
          style: OutlinedButton.styleFrom(
            backgroundColor: _softGreenBg,
            foregroundColor: _primaryGreen,
            side: const BorderSide(color: _softGreenBorder),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            textStyle: const TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        ElevatedButton.icon(
          onPressed: hasAccount ? () => _openAddContactDialog() : null,
          icon: const Icon(LucideIcons.plus, size: 16),
          label: const Text('Add People Contact'),
          style: ElevatedButton.styleFrom(
            backgroundColor: _primaryGreen,
            foregroundColor: Colors.white,
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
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
    );

    if (isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [titleSection, const SizedBox(height: 14), actionButtons],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(child: titleSection),
        const SizedBox(width: 16),
        actionButtons,
      ],
    );
  }

  Widget _buildKpiCards({
    required bool isMobile,
    required PeopleSummaryMetrics summary,
    required PeopleListState<PeopleContact> contactsState,
    required PeopleListState<PeopleTransactionRecord> transactionsState,
  }) {
    final isLoading = contactsState.status == PeopleDataStatus.loading;
    final hasError = contactsState.status == PeopleDataStatus.error;

    final toReceiveCard = _buildKpiCard(
      icon: LucideIcons.trendingUp,
      iconBg: const Color(0xFFE8F7EE),
      iconColor: _primaryGreen,
      label: 'TO RECEIVE',
      pillText: '${summary.collectedPercent}% Collected',
      pillBg: const Color(0xFFDCFCE7),
      pillTextColor: const Color(0xFF166534),
      mainValue: isLoading
          ? '...'
          : hasError
          ? 'Unavailable'
          : MoneyAmount.formatRupees(summary.toReceivePaise, withSpace: false),
      topRightLabel: 'Total',
      topRightValue: isLoading || hasError
          ? '-'
          : MoneyAmount.formatRupees(summary.totalLentPaise, withSpace: false),
      bottomRightLabel: 'Received',
      bottomRightValue:
          isLoading || transactionsState.status == PeopleDataStatus.error
          ? '-'
          : MoneyAmount.formatRupees(
              summary.receivedBackPaise,
              withSpace: false,
            ),
      bottomRightColor: _primaryGreen,
    );

    final toPayCard = _buildKpiCard(
      icon: LucideIcons.trendingDown,
      iconBg: const Color(0xFFFEECEE),
      iconColor: const Color(0xFFEF4444),
      label: 'TO PAY',
      pillText: '${summary.settledPercent}% Settled',
      pillBg: const Color(0xFFFEE2E2),
      pillTextColor: const Color(0xFFDC2626),
      mainValue: isLoading
          ? '...'
          : hasError
          ? 'Unavailable'
          : MoneyAmount.formatRupees(summary.toPayPaise, withSpace: false),
      topRightLabel: 'Total',
      topRightValue: isLoading || hasError
          ? '-'
          : MoneyAmount.formatRupees(
              summary.totalBorrowedPaise,
              withSpace: false,
            ),
      bottomRightLabel: 'Paid',
      bottomRightValue:
          isLoading || transactionsState.status == PeopleDataStatus.error
          ? '-'
          : MoneyAmount.formatRupees(summary.paidBackPaise, withSpace: false),
      bottomRightColor: const Color(0xFFEF4444),
    );

    if (isMobile) {
      return Column(
        children: [toReceiveCard, const SizedBox(height: 10), toPayCard],
      );
    }

    return Row(
      children: [
        Expanded(child: toReceiveCard),
        const SizedBox(width: 14),
        Expanded(child: toPayCard),
      ],
    );
  }

  Widget _buildKpiCard({
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    required String label,
    required String pillText,
    required Color pillBg,
    required Color pillTextColor,
    required String mainValue,
    required String topRightLabel,
    required String topRightValue,
    required String bottomRightLabel,
    required String bottomRightValue,
    required Color bottomRightColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _cardBorder),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 17, color: iconColor),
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
                      label,
                      style: const TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF475569),
                        letterSpacing: 0.4,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 7,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: pillBg,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        pillText,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: pillTextColor,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                Text(
                  mainValue,
                  style: const TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF0F172A),
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '$topRightLabel: $topRightValue',
                style: const TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF334155),
                ),
              ),
              const SizedBox(height: 3),
              Text(
                '$bottomRightLabel: $bottomRightValue',
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                  color: bottomRightColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTabAndFilterBar({
    required bool isMobile,
    required int contactsCount,
    required int pendingRequestsCount,
  }) {
    final tabs = [
      (label: 'Contacts', icon: LucideIcons.users),
      (label: 'Financial Groups', icon: LucideIcons.folderKanban),
      (
        label: pendingRequestsCount > 0
            ? 'Requests ($pendingRequestsCount)'
            : 'Requests',
        icon: LucideIcons.userPlus,
      ),
      (label: 'Global Ledger', icon: LucideIcons.arrowLeftRight),
      (label: 'Repayment Alerts', icon: LucideIcons.bell),
    ];

    final tabStrip = Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: _tabBarBg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: List<Widget>.generate(tabs.length, (index) {
            final tab = tabs[index];
            final selected = _activeTab == index;
            return Padding(
              padding: EdgeInsets.only(right: index == tabs.length - 1 ? 0 : 6),
              child: InkWell(
                onTap: () => setState(() => _activeTab = index),
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 9,
                  ),
                  decoration: BoxDecoration(
                    color: selected ? _primaryGreen : Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: selected
                        ? null
                        : Border.all(color: const Color(0xFFE2E8F0)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        tab.icon,
                        size: 14,
                        color: selected
                            ? Colors.white
                            : const Color(0xFF475569),
                      ),
                      const SizedBox(width: 7),
                      Text(
                        tab.label,
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: selected
                              ? Colors.white
                              : const Color(0xFF334155),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );

    final rightControls = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (_activeTab == 0) ...[
          Container(
            height: 40,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: _contactFilter,
                icon: const Icon(
                  LucideIcons.chevronDown,
                  size: 15,
                  color: Color(0xFF64748B),
                ),
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1E293B),
                ),
                items: [
                  DropdownMenuItem(
                    value: 'All',
                    child: Text('All Contacts ($contactsCount)'),
                  ),
                  const DropdownMenuItem(
                    value: 'Receivable',
                    child: Text('To Receive'),
                  ),
                  const DropdownMenuItem(
                    value: 'Payable',
                    child: Text('To Pay'),
                  ),
                  const DropdownMenuItem(
                    value: 'Settled',
                    child: Text('Settled'),
                  ),
                ],
                onChanged: (val) {
                  if (val != null) {
                    setState(() => _contactFilter = val);
                  }
                },
              ),
            ),
          ),
          const SizedBox(width: 8),
        ],
        InkWell(
          onTap: () {
            setState(() {
              _searchExpanded = !_searchExpanded;
              if (!_searchExpanded) {
                _searchController.clear();
                _searchQuery = '';
              }
            });
          },
          borderRadius: BorderRadius.circular(10),
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: _searchExpanded ? _softGreenBg : Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: _searchExpanded
                    ? _softGreenBorder
                    : const Color(0xFFE2E8F0),
              ),
            ),
            child: Icon(
              LucideIcons.search,
              size: 16,
              color: _searchExpanded ? _primaryGreen : const Color(0xFF475569),
            ),
          ),
        ),
        if (_activeTab == 4) ...[
          const SizedBox(width: 8),
          OutlinedButton.icon(
            onPressed: () => _openDispatchAlertDialog(),
            icon: const Icon(LucideIcons.bell, size: 15),
            label: const Text('Dispatch Alert'),
            style: OutlinedButton.styleFrom(
              backgroundColor: _softGreenBg,
              foregroundColor: _primaryGreen,
              side: const BorderSide(color: _softGreenBorder),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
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
      ],
    );

    if (isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          tabStrip,
          const SizedBox(height: 10),
          Align(alignment: Alignment.centerRight, child: rightControls),
        ],
      );
    }

    return Row(
      children: [
        Expanded(child: tabStrip),
        const SizedBox(width: 12),
        rightControls,
      ],
    );
  }

  Widget _buildInlineSearchField() {
    return TextField(
      controller: _searchController,
      onChanged: (val) => setState(() => _searchQuery = val.trim()),
      decoration: InputDecoration(
        hintText: 'Search contacts, groups, ledger memos, or alerts...',
        hintStyle: const TextStyle(fontSize: 12.5, color: Color(0xFF94A3B8)),
        prefixIcon: const Icon(
          LucideIcons.search,
          size: 16,
          color: Color(0xFF64748B),
        ),
        suffixIcon: _searchQuery.isEmpty
            ? null
            : IconButton(
                icon: const Icon(LucideIcons.x, size: 15),
                onPressed: () {
                  _searchController.clear();
                  setState(() => _searchQuery = '');
                },
              ),
        filled: true,
        fillColor: Colors.white,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 11,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: _cardBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: _cardBorder),
        ),
      ),
    );
  }

  Widget _buildActiveTabBody({
    required bool isMobile,
    required PeopleListState<PeopleContact> contactsState,
    required PeopleListState<FinancialGroup> groupsState,
    required PeopleListState<PeopleConnectionRequest> requestsState,
    required PeopleListState<PeopleTransactionRecord> transactionsState,
    required PeopleListState<PeopleReminderRecord> remindersState,
  }) {
    switch (_activeTab) {
      case 0:
        return _buildContactsTab(contactsState);
      case 1:
        return _buildGroupsTab(groupsState, isMobile: isMobile);
      case 2:
        return _buildRequestsTab(requestsState);
      case 3:
        return _buildGlobalLedgerTab(transactionsState);
      case 4:
        return _buildRepaymentAlertsTab(remindersState);
      default:
        return _buildContactsTab(contactsState);
    }
  }

  // ---------------------------------------------------------------------------
  // Tab 0: Contacts
  // ---------------------------------------------------------------------------
  Widget _buildContactsTab(PeopleListState<PeopleContact> state) {
    final query = _searchQuery.toLowerCase();
    final filtered = state.items.where((c) {
      if (_contactFilter == 'Receivable' && (c.netBalancePaise ?? 0) <= 0) {
        return false;
      }
      if (_contactFilter == 'Payable' && (c.netBalancePaise ?? 0) >= 0) {
        return false;
      }
      if (_contactFilter == 'Settled' && (c.netBalancePaise ?? 0) != 0) {
        return false;
      }
      if (query.isEmpty) return true;
      return c.name.toLowerCase().contains(query) ||
          c.displayEmail.toLowerCase().contains(query) ||
          (c.phone ?? '').toLowerCase().contains(query) ||
          (c.company ?? '').toLowerCase().contains(query);
    }).toList();

    return _buildTableCard(
      columns: const [
        _TableColumnSpec('PROFILE CONTACT', flex: 3),
        _TableColumnSpec('CLASSIFICATION', flex: 2),
        _TableColumnSpec('COMPANY / LINK', flex: 2),
        _TableColumnSpec('PHONE / EMAIL', flex: 3),
        _TableColumnSpec('NET EXPOSURE', flex: 2, alignEnd: true),
      ],
      stateStatus: state.status,
      errorMessage: state.errorMessage,
      onRetry: () => ref.read(peopleContactsProvider.notifier).refresh(),
      emptyMessage: 'No matching contacts found.',
      isEmpty: filtered.isEmpty,
      rows: filtered.map((contact) {
        final bal = contact.netBalancePaise;
        final Color balColor;
        final String balText;
        if (bal == null) {
          balColor = const Color(0xFF64748B);
          balText = '-';
        } else if (bal > 0) {
          balColor = _primaryGreen;
          balText = '+${MoneyAmount.formatRupees(bal, withSpace: false)}';
        } else if (bal < 0) {
          balColor = const Color(0xFFDC2626);
          balText = MoneyAmount.formatRupees(bal, withSpace: false);
        } else {
          balColor = const Color(0xFF475569);
          balText = '₹0';
        }

        return InkWell(
          onTap: () => setState(() => _selectedContact = contact),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            child: Row(
              children: [
                Expanded(
                  flex: 3,
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 16,
                        backgroundColor: const Color(0xFFE8F7EE),
                        child: Text(
                          contact.name.isEmpty
                              ? '?'
                              : contact.name[0].toUpperCase(),
                          style: const TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            color: _primaryGreen,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          contact.name,
                          overflow: TextOverflow.ellipsis,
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
                Expanded(
                  flex: 2,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF1F5F9),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        (contact.classification ?? 'CONTACT').toUpperCase(),
                        style: const TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF475569),
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    contact.company ?? '-',
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: Color(0xFF475569),
                    ),
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if ((contact.phone ?? '').isNotEmpty)
                        Text(
                          contact.phone!,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF334155),
                          ),
                        ),
                      if (contact.displayEmail.isNotEmpty)
                        Text(
                          contact.displayEmail,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 11.5,
                            color: Color(0xFF64748B),
                          ),
                        ),
                    ],
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      balText,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color: balColor,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  // ---------------------------------------------------------------------------
  // Tab 1: Financial Groups
  // ---------------------------------------------------------------------------
  Widget _buildGroupsTab(
    PeopleListState<FinancialGroup> state, {
    required bool isMobile,
  }) {
    final query = _searchQuery.toLowerCase();
    final filtered = state.items.where((g) {
      if (query.isEmpty) return true;
      return g.name.toLowerCase().contains(query) ||
          (g.description ?? '').toLowerCase().contains(query);
    }).toList();

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isMobile ? 16 : 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            runAlignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 12,
            runSpacing: 12,
            children: [
              SizedBox(
                width: isMobile ? double.infinity : 580,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          LucideIcons.folderKanban,
                          size: 18,
                          color: _darkGreenText,
                        ),
                        const SizedBox(width: 8),
                        const Expanded(
                          child: Text(
                            'Financial Groups & Syndicates',
                            style: TextStyle(
                              fontSize: 15.5,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF0F172A),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Collaborative ledgers, joint business pools, and shared credit circles with verified @bnxmail.com partners.',
                      style: TextStyle(fontSize: 12, color: Color(0xFF64748B)),
                    ),
                  ],
                ),
              ),
              ElevatedButton.icon(
                onPressed: _openCreateGroupDialog,
                icon: const Icon(LucideIcons.plus, size: 15),
                label: const Text('Create Group'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _primaryGreen,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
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
            ],
          ),
          const SizedBox(height: 18),
          if (state.status == PeopleDataStatus.loading)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 48),
              child: Center(
                child: CircularProgressIndicator(color: _primaryGreen),
              ),
            )
          else if (state.status == PeopleDataStatus.error)
            _buildInlineErrorState(
              state.errorMessage ?? 'Unable to load financial groups.',
              onRetry: () => ref.read(peopleGroupsProvider.notifier).refresh(),
            )
          else if (filtered.isEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 44),
              decoration: BoxDecoration(
                color: const Color(0xFFFAFDFB),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: _cardBorder),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE8F7EE),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      LucideIcons.folderKanban,
                      size: 22,
                      color: _primaryGreen,
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'No Financial Groups Yet',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                  const SizedBox(height: 6),
                  const SizedBox(
                    width: 380,
                    child: Text(
                      'Create a joint syndicate, savings circle, or project outlay pool. Invite partners using their @bnxmail.com address.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12.5,
                        color: Color(0xFF64748B),
                        height: 1.4,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: _openCreateGroupDialog,
                    icon: const Icon(LucideIcons.plus, size: 15),
                    label: const Text('Create Your First Group'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _primaryGreen,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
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
            )
          else
            Wrap(
              spacing: 14,
              runSpacing: 14,
              children: filtered.map((group) {
                return InkWell(
                  onTap: () => setState(() => _selectedGroup = group),
                  borderRadius: BorderRadius.circular(14),
                  child: Container(
                    width: isMobile ? double.infinity : 310,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFAFDFB),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: _cardBorder),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 34,
                              height: 34,
                              decoration: BoxDecoration(
                                color: const Color(0xFFE8F7EE),
                                borderRadius: BorderRadius.circular(9),
                              ),
                              child: const Icon(
                                LucideIcons.folderKanban,
                                size: 17,
                                color: _primaryGreen,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                group.name,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 14.5,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF0F172A),
                                ),
                              ),
                            ),
                            const Icon(
                              LucideIcons.chevronRight,
                              size: 16,
                              color: Color(0xFF64748B),
                            ),
                          ],
                        ),
                        if ((group.description ?? '').isNotEmpty) ...[
                          const SizedBox(height: 8),
                          Text(
                            group.description!,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFF64748B),
                            ),
                          ),
                        ],
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '${group.effectiveMemberCount} member${group.effectiveMemberCount == 1 ? '' : 's'}',
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: _primaryGreen,
                              ),
                            ),
                            if (group.totalPoolPaise != null)
                              Text(
                                MoneyAmount.formatRupees(
                                  group.totalPoolPaise!,
                                  withSpace: false,
                                ),
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF0F172A),
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Tab 2: Requests
  // ---------------------------------------------------------------------------
  Widget _buildRequestsTab(PeopleListState<PeopleConnectionRequest> state) {
    final query = _searchQuery.toLowerCase();
    final filtered = state.items.where((r) {
      if (query.isEmpty) return true;
      return r.senderName.toLowerCase().contains(query) ||
          (r.senderBnxmail ?? '').toLowerCase().contains(query) ||
          (r.groupName ?? '').toLowerCase().contains(query);
    }).toList();

    final pendingCount = state.items.length;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Incoming Requests & Invitations',
                      style: TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Contact connections and financial group invitations sent to your @bnxmail.com address.',
                      style: TextStyle(fontSize: 12, color: Color(0xFF64748B)),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFEFF6FF),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '$pendingCount Pending',
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF2563EB),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              const Icon(LucideIcons.users, size: 15, color: Color(0xFF334155)),
              const SizedBox(width: 7),
              Expanded(
                child: Text(
                  'Contact Connections (${filtered.length})',
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1E293B),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (state.status == PeopleDataStatus.loading)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 48),
              child: Center(
                child: CircularProgressIndicator(color: _primaryGreen),
              ),
            )
          else if (state.status == PeopleDataStatus.error)
            _buildInlineErrorState(
              state.errorMessage ?? 'Unable to load incoming requests.',
              onRetry: () =>
                  ref.read(peopleIncomingRequestsProvider.notifier).refresh(),
            )
          else if (filtered.isEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 44),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: Column(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE2E8F0),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      LucideIcons.userPlus,
                      size: 20,
                      color: Color(0xFF64748B),
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'No Pending Contact Requests',
                    style: TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                  const SizedBox(height: 6),
                  const SizedBox(
                    width: 430,
                    child: Text(
                      'When someone adds your @bnxmail.com address to their directory, you can accept or decline their connection request here.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12,
                        color: Color(0xFF64748B),
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            )
          else
            Column(
              children: filtered.map((req) {
                final busyAccept = _busyActionKeys.contains(
                  'req_accept_${req.id}',
                );
                final busyReject = _busyActionKeys.contains(
                  'req_reject_${req.id}',
                );
                final isBusy = busyAccept || busyReject;
                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFE2E8F0)),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 18,
                        backgroundColor: const Color(0xFFE8F7EE),
                        child: Text(
                          req.senderName.isEmpty
                              ? '?'
                              : req.senderName[0].toUpperCase(),
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            color: _primaryGreen,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              req.isGroupInvite && req.groupName != null
                                  ? '${req.senderName} • Group: ${req.groupName}'
                                  : req.senderName,
                              style: const TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF0F172A),
                              ),
                            ),
                            if ((req.senderBnxmail ?? '').isNotEmpty)
                              Text(
                                req.senderBnxmail!,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF64748B),
                                ),
                              ),
                          ],
                        ),
                      ),
                      OutlinedButton(
                        onPressed: isBusy
                            ? null
                            : () => _runBusyAction(
                                'req_reject_${req.id}',
                                () => ref
                                    .read(peopleMutationProvider)
                                    .respondToRequest(
                                      requestId: req.id,
                                      action: 'reject',
                                    ),
                                successMessage: 'Request declined.',
                              ),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFFDC2626),
                          side: const BorderSide(color: Color(0xFFFECACA)),
                        ),
                        child: const Text('Decline'),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: isBusy
                            ? null
                            : () => _runBusyAction(
                                'req_accept_${req.id}',
                                () => ref
                                    .read(peopleMutationProvider)
                                    .respondToRequest(
                                      requestId: req.id,
                                      action: 'accept',
                                    ),
                                successMessage: 'Request accepted.',
                              ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _primaryGreen,
                          foregroundColor: Colors.white,
                          elevation: 0,
                        ),
                        child: const Text('Accept'),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Tab 3: Global Ledger
  // ---------------------------------------------------------------------------
  Widget _buildGlobalLedgerTab(PeopleListState<PeopleTransactionRecord> state) {
    final query = _searchQuery.toLowerCase();
    final filtered = state.items.where((tx) {
      if (query.isEmpty) return true;
      return (tx.personName ?? '').toLowerCase().contains(query) ||
          (tx.notes ?? '').toLowerCase().contains(query) ||
          tx.type.toLowerCase().contains(query);
    }).toList();

    return _buildTableCard(
      columns: const [
        _TableColumnSpec('EXECUTION DATE', flex: 2),
        _TableColumnSpec('NETWORK CONTACT', flex: 2),
        _TableColumnSpec('ACTIVITY DESCRIPTION', flex: 3),
        _TableColumnSpec('CLASSIFICATION', flex: 2),
        _TableColumnSpec('LEDGER FLOW', flex: 2, alignEnd: true),
      ],
      stateStatus: state.status,
      errorMessage: state.errorMessage,
      onRetry: () => ref.read(peopleTransactionsProvider.notifier).refresh(),
      emptyMessage: 'No logged P2P activities found.',
      isEmpty: filtered.isEmpty,
      rows: filtered.map((tx) {
        final isOut = tx.isOutflowOrLent;
        final amountText =
            '${isOut ? '-' : '+'}${MoneyAmount.formatRupees(tx.amountPaise, withSpace: false)}';
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
          child: Row(
            children: [
              Expanded(
                flex: 2,
                child: Text(
                  tx.date ?? '-',
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: Color(0xFF475569),
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: Text(
                  tx.personName ??
                      (tx.personId != null ? 'Contact #${tx.personId}' : '-'),
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF0F172A),
                  ),
                ),
              ),
              Expanded(
                flex: 3,
                child: Text(
                  tx.notes ?? '-',
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: Color(0xFF475569),
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: isOut
                          ? const Color(0xFFFEE2E2)
                          : const Color(0xFFDCFCE7),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      tx.type.toUpperCase(),
                      style: TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                        color: isOut
                            ? const Color(0xFFDC2626)
                            : const Color(0xFF166534),
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      amountText,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color: isOut ? const Color(0xFFDC2626) : _primaryGreen,
                      ),
                    ),
                    const SizedBox(width: 6),
                    IconButton(
                      tooltip: 'Delete transaction',
                      icon: const Icon(
                        LucideIcons.trash2,
                        size: 14,
                        color: Color(0xFF94A3B8),
                      ),
                      onPressed: () => _runBusyAction(
                        'del_tx_${tx.id}',
                        () => ref
                            .read(peopleMutationProvider)
                            .deleteTransaction(
                              transactionId: tx.id,
                              personId: tx.personId,
                            ),
                        successMessage: 'Transaction deleted.',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  // ---------------------------------------------------------------------------
  // Tab 4: Repayment Alerts
  // ---------------------------------------------------------------------------
  Widget _buildRepaymentAlertsTab(PeopleListState<PeopleReminderRecord> state) {
    final query = _searchQuery.toLowerCase();
    final filtered = state.items.where((r) {
      if (query.isEmpty) return true;
      return (r.personName ?? '').toLowerCase().contains(query) ||
          (r.note ?? '').toLowerCase().contains(query);
    }).toList();

    return _buildTableCard(
      columns: const [
        _TableColumnSpec('MATURITY / DUE DATE', flex: 2),
        _TableColumnSpec('TARGET CONTACT', flex: 2),
        _TableColumnSpec('MEMO LABEL', flex: 3),
        _TableColumnSpec('CLAIM CAP', flex: 2, alignEnd: true),
      ],
      stateStatus: state.status,
      errorMessage: state.errorMessage,
      onRetry: () => ref.read(peopleRemindersProvider.notifier).refresh(),
      emptyMessage: 'Zero pending alerts scheduled.',
      isEmpty: filtered.isEmpty,
      rows: filtered.map((rem) {
        final capText = rem.amountPaise == null
            ? '-'
            : MoneyAmount.formatRupees(rem.amountPaise!, withSpace: false);
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
          child: Row(
            children: [
              Expanded(
                flex: 2,
                child: Text(
                  rem.dueDate ?? '-',
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: Color(0xFF475569),
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: Text(
                  rem.personName ??
                      (rem.personId != null ? 'Contact #${rem.personId}' : '-'),
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF0F172A),
                  ),
                ),
              ),
              Expanded(
                flex: 3,
                child: Text(
                  rem.note ?? '-',
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: Color(0xFF475569),
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      capText,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                    const SizedBox(width: 6),
                    IconButton(
                      tooltip: 'Delete reminder',
                      icon: const Icon(
                        LucideIcons.trash2,
                        size: 14,
                        color: Color(0xFF94A3B8),
                      ),
                      onPressed: () => _runBusyAction(
                        'del_rem_${rem.id}',
                        () => ref
                            .read(peopleMutationProvider)
                            .deleteReminder(rem.id),
                        successMessage: 'Reminder removed.',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  // ---------------------------------------------------------------------------
  // Shared Table Card Matching Screenshots 1, 5, 6
  // ---------------------------------------------------------------------------
  Widget _buildTableCard({
    required List<_TableColumnSpec> columns,
    required PeopleDataStatus stateStatus,
    required String? errorMessage,
    required VoidCallback onRetry,
    required String emptyMessage,
    required bool isEmpty,
    required List<Widget> rows,
  }) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _cardBorder),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final tableWidth = constraints.maxWidth < 740
              ? 740.0
              : constraints.maxWidth;

          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              width: tableWidth,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 14,
                    ),
                    child: Row(
                      children: columns.map((col) {
                        return Expanded(
                          flex: col.flex,
                          child: Row(
                            mainAxisAlignment: col.alignEnd
                                ? MainAxisAlignment.end
                                : MainAxisAlignment.start,
                            children: [
                              Flexible(
                                child: Text(
                                  col.title,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF64748B),
                                    letterSpacing: 0.4,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 6),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 5,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(5),
                                  border: Border.all(
                                    color: const Color(0xFFE2E8F0),
                                  ),
                                ),
                                child: const Icon(
                                  LucideIcons.filter,
                                  size: 10,
                                  color: Color(0xFF94A3B8),
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const Divider(height: 1, color: Color(0xFFF1F5F9)),
                  if (stateStatus == PeopleDataStatus.loading)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 64),
                      child: Center(
                        child: CircularProgressIndicator(color: _primaryGreen),
                      ),
                    )
                  else if (stateStatus == PeopleDataStatus.error)
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 42,
                      ),
                      child: _buildInlineErrorState(
                        errorMessage ?? 'Failed to load records.',
                        onRetry: onRetry,
                      ),
                    )
                  else if (isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 72),
                      child: Center(
                        child: Text(
                          emptyMessage,
                          style: const TextStyle(
                            fontSize: 13,
                            color: Color(0xFF64748B),
                          ),
                        ),
                      ),
                    )
                  else
                    Column(
                      children: [
                        for (int i = 0; i < rows.length; i++) ...[
                          rows[i],
                          if (i != rows.length - 1)
                            const Divider(height: 1, color: Color(0xFFF1F5F9)),
                        ],
                      ],
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Contact Detail View (GET /people/:id/transactions, Edit, Delete, Reminder)
  // ---------------------------------------------------------------------------
  Widget _buildContactDetailView(
    PeopleContact contact, {
    required bool isMobile,
  }) {
    final txAsync = ref.watch(personTransactionsProvider(contact.id));
    final bal = contact.netBalancePaise;

    return SingleChildScrollView(
      padding: EdgeInsets.all(isMobile ? 16 : 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              OutlinedButton.icon(
                onPressed: () => setState(() => _selectedContact = null),
                icon: const Icon(LucideIcons.arrowLeft, size: 15),
                label: const Text('Back to People'),
              ),
              const Spacer(),
              OutlinedButton.icon(
                onPressed: () => _openAddContactDialog(existing: contact),
                icon: const Icon(LucideIcons.pencil, size: 14),
                label: const Text('Edit'),
              ),
              const SizedBox(width: 8),
              OutlinedButton.icon(
                onPressed: () =>
                    _runBusyAction('del_contact_${contact.id}', () async {
                      await ref
                          .read(peopleMutationProvider)
                          .deletePerson(contact.id);
                      if (mounted) {
                        setState(() => _selectedContact = null);
                      }
                    }, successMessage: 'Contact deleted.'),
                icon: const Icon(LucideIcons.trash2, size: 14),
                label: const Text('Delete'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFFDC2626),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: _cardBorder),
            ),
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 16,
              runSpacing: 14,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      contact.name,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: _darkGreenText,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      [
                        if ((contact.phone ?? '').isNotEmpty) contact.phone!,
                        if (contact.displayEmail.isNotEmpty)
                          contact.displayEmail,
                      ].join('  •  '),
                      style: const TextStyle(
                        fontSize: 12.5,
                        color: Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Text(
                      'NET BALANCE',
                      style: TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF64748B),
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      bal == null
                          ? '-'
                          : MoneyAmount.formatRupees(bal, withSpace: false),
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: (bal ?? 0) >= 0
                            ? _primaryGreen
                            : const Color(0xFFDC2626),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              ElevatedButton.icon(
                onPressed: () =>
                    _openLogTransactionDialog(initialPersonId: contact.id),
                icon: const Icon(LucideIcons.plus, size: 15),
                label: const Text('Log Transaction'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _primaryGreen,
                  foregroundColor: Colors.white,
                  elevation: 0,
                ),
              ),
              OutlinedButton.icon(
                onPressed: () =>
                    _openDispatchAlertDialog(initialPersonId: contact.id),
                icon: const Icon(LucideIcons.bell, size: 15),
                label: const Text('Schedule Reminder'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: _cardBorder),
            ),
            child: txAsync.when(
              loading: () => const Padding(
                padding: EdgeInsets.symmetric(vertical: 32),
                child: Center(
                  child: CircularProgressIndicator(color: _primaryGreen),
                ),
              ),
              error: (err, _) => _buildInlineErrorState(
                err.toString(),
                onRetry: () =>
                    ref.invalidate(personTransactionsProvider(contact.id)),
              ),
              data: (items) {
                if (items.isEmpty) {
                  return const Padding(
                    padding: EdgeInsets.symmetric(vertical: 36),
                    child: Center(
                      child: Text(
                        'No transactions recorded for this contact yet.',
                        style: TextStyle(color: Color(0xFF64748B)),
                      ),
                    ),
                  );
                }
                return Column(
                  children: items.map((tx) {
                    final isOut = tx.isOutflowOrLent;
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(
                        tx.notes ?? tx.type.toUpperCase(),
                        style: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      subtitle: Text(
                        '${tx.date ?? '-'} • ${tx.type.toUpperCase()}',
                        style: const TextStyle(fontSize: 12),
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '${isOut ? '-' : '+'}${MoneyAmount.formatRupees(tx.amountPaise, withSpace: false)}',
                            style: TextStyle(
                              fontWeight: FontWeight.w800,
                              color: isOut
                                  ? const Color(0xFFDC2626)
                                  : _primaryGreen,
                            ),
                          ),
                          IconButton(
                            icon: const Icon(LucideIcons.trash2, size: 15),
                            onPressed: () => _runBusyAction(
                              'del_ptx_${tx.id}',
                              () => ref
                                  .read(peopleMutationProvider)
                                  .deleteTransaction(
                                    transactionId: tx.id,
                                    personId: contact.id,
                                  ),
                              successMessage: 'Transaction deleted.',
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Group Detail View (GET /people/groups/:id, Invite, Group Tx, Notes)
  // ---------------------------------------------------------------------------
  Widget _buildGroupDetailView(FinancialGroup group, {required bool isMobile}) {
    final detailAsync = ref.watch(peopleGroupDetailProvider(group.id));

    return SingleChildScrollView(
      padding: EdgeInsets.all(isMobile ? 16 : 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              OutlinedButton.icon(
                onPressed: () => setState(() => _selectedGroup = null),
                icon: const Icon(LucideIcons.arrowLeft, size: 15),
                label: const Text('Back to Groups'),
              ),
              const Spacer(),
              OutlinedButton.icon(
                onPressed: () =>
                    _runBusyAction('del_group_${group.id}', () async {
                      await ref
                          .read(peopleMutationProvider)
                          .deleteGroup(group.id);
                      if (mounted) {
                        setState(() => _selectedGroup = null);
                      }
                    }, successMessage: 'Group deleted.'),
                icon: const Icon(LucideIcons.trash2, size: 14),
                label: const Text('Delete Group'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFFDC2626),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          detailAsync.when(
            loading: () => const Padding(
              padding: EdgeInsets.symmetric(vertical: 48),
              child: Center(
                child: CircularProgressIndicator(color: _primaryGreen),
              ),
            ),
            error: (err, _) => _buildInlineErrorState(
              err.toString(),
              onRetry: () =>
                  ref.invalidate(peopleGroupDetailProvider(group.id)),
            ),
            data: (detail) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: _cardBorder),
                    ),
                    child: Wrap(
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              detail.name,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                                color: _darkGreenText,
                              ),
                            ),
                            if ((detail.description ?? '').isNotEmpty) ...[
                              const SizedBox(height: 4),
                              Text(
                                detail.description!,
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  color: Color(0xFF64748B),
                                ),
                              ),
                            ],
                          ],
                        ),
                        Wrap(
                          spacing: 8,
                          children: [
                            OutlinedButton.icon(
                              onPressed: () => _openInviteMemberDialog(detail),
                              icon: const Icon(LucideIcons.userPlus, size: 14),
                              label: const Text('Invite Member'),
                            ),
                            ElevatedButton.icon(
                              onPressed: () => _openGroupTxDialog(detail),
                              icon: const Icon(LucideIcons.plus, size: 14),
                              label: const Text('Add Group Expense'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: _primaryGreen,
                                foregroundColor: Colors.white,
                                elevation: 0,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: _cardBorder),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Members (${detail.members.length})',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 8),
                        if (detail.members.isEmpty)
                          const Text(
                            'No members yet. Invite partners using @bnxmail.com.',
                            style: TextStyle(color: Color(0xFF64748B)),
                          )
                        else
                          ...detail.members.map(
                            (m) => ListTile(
                              contentPadding: EdgeInsets.zero,
                              title: Text(m.name),
                              subtitle: Text(
                                [
                                  if ((m.bnxmail ?? '').isNotEmpty) m.bnxmail!,
                                  if ((m.note ?? '').isNotEmpty)
                                    'Note: ${m.note}',
                                ].join(' • '),
                              ),
                              trailing: IconButton(
                                icon: const Icon(
                                  LucideIcons.userMinus,
                                  size: 16,
                                ),
                                onPressed: () => _runBusyAction(
                                  'rm_member_${m.id}',
                                  () => ref
                                      .read(peopleMutationProvider)
                                      .removeGroupMember(
                                        groupId: detail.id,
                                        memberId: m.id,
                                      ),
                                  successMessage: 'Member removed.',
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: _cardBorder),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Group Transactions (${detail.transactions.length})',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 8),
                        if (detail.transactions.isEmpty)
                          const Text(
                            'No group transactions recorded yet.',
                            style: TextStyle(color: Color(0xFF64748B)),
                          )
                        else
                          ...detail.transactions.map(
                            (tx) => ListTile(
                              contentPadding: EdgeInsets.zero,
                              title: Text(tx.description ?? 'Group expense'),
                              subtitle: Text(
                                'Paid by ${tx.paidBy ?? '-'} • ${tx.date ?? '-'}',
                              ),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    MoneyAmount.formatRupees(
                                      tx.amountPaise,
                                      withSpace: false,
                                    ),
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  IconButton(
                                    icon: const Icon(
                                      LucideIcons.trash2,
                                      size: 15,
                                    ),
                                    onPressed: () => _runBusyAction(
                                      'del_gtx_${tx.id}',
                                      () => ref
                                          .read(peopleMutationProvider)
                                          .deleteGroupTransaction(
                                            groupId: detail.id,
                                            transactionId: tx.id,
                                          ),
                                      successMessage:
                                          'Group transaction deleted.',
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Future<void> _openInviteMemberDialog(FinancialGroup group) async {
    final controller = TextEditingController();
    String? errorText;
    await showDialog<void>(
      context: context,
      builder: (dialogCtx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: Text('Invite to ${group.name}'),
          content: TextField(
            controller: controller,
            decoration: InputDecoration(
              labelText: 'Partner @bnxmail.com',
              hintText: 'partner@bnxmail.com',
              errorText: errorText,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogCtx).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                final email = controller.text.trim();
                if (!email.contains('@')) {
                  setDialogState(() => errorText = 'Enter a valid email');
                  return;
                }
                Navigator.of(dialogCtx).pop();
                await _runBusyAction(
                  'invite_${group.id}',
                  () => ref
                      .read(peopleMutationProvider)
                      .inviteGroupMember(groupId: group.id, bnxmail: email),
                  successMessage: 'Invitation sent to $email.',
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: _primaryGreen,
                foregroundColor: Colors.white,
              ),
              child: const Text('Send Invite'),
            ),
          ],
        ),
      ),
    );
    controller.dispose();
  }

  Future<void> _openGroupTxDialog(FinancialGroup group) async {
    final accountKey = ref
        .read(transactionAccountContextProvider)
        .userAccountKey;
    final payers = {
      for (final member in group.members)
        if (member.id > 0) member.id: member.name,
    };
    if (payers.isEmpty) {
      AppSnackbar.show(
        context,
        'Add a group member before recording an expense.',
        type: SnackType.error,
      );
      return;
    }
    final amountCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    int? selectedPayer = payers.length == 1 ? payers.keys.single : null;
    String? err;
    var isSubmitting = false;

    final navigator = Navigator.of(context, rootNavigator: true);
    final route = DialogRoute<void>(
      context: context,
      builder: (dialogCtx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: Text('Add Expense • ${group.name}'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (err != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    err!,
                    style: const TextStyle(
                      color: Color(0xFFDC2626),
                      fontSize: 12,
                    ),
                  ),
                ),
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
                ],
                decoration: const InputDecoration(labelText: 'Amount (₹)'),
              ),
              TextField(
                controller: descCtrl,
                enabled: !isSubmitting,
                decoration: const InputDecoration(labelText: 'Description'),
              ),
              DropdownButtonFormField<int>(
                initialValue: selectedPayer,
                decoration: const InputDecoration(labelText: 'Paid By'),
                items: [
                  for (final payer in payers.entries)
                    DropdownMenuItem(
                      value: payer.key,
                      child: Text(payer.value),
                    ),
                ],
                onChanged: isSubmitting
                    ? null
                    : (value) => setDialogState(() => selectedPayer = value),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: isSubmitting
                  ? null
                  : () => Navigator.of(dialogCtx).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: isSubmitting
                  ? null
                  : () async {
                      final paise = MoneyAmount.tryParseInputToPaise(
                        amountCtrl.text,
                      );
                      final description = descCtrl.text.trim();
                      final payerId = selectedPayer;
                      if (ref
                              .read(transactionAccountContextProvider)
                              .userAccountKey !=
                          accountKey) {
                        setDialogState(
                          () => err =
                              'The active account changed. Reopen this form to continue.',
                        );
                        return;
                      }
                      if (paise == null || paise <= 0) {
                        setDialogState(
                          () => err = 'Enter a valid positive amount',
                        );
                        return;
                      }
                      if (description.isEmpty || payerId == null) {
                        setDialogState(
                          () => err = 'Description and Paid By are required',
                        );
                        return;
                      }
                      setDialogState(() {
                        isSubmitting = true;
                        err = null;
                      });
                      try {
                        await ref
                            .read(peopleMutationProvider)
                            .createGroupTransaction(
                              groupId: group.id,
                              amountPaise: paise,
                              description: description,
                              paidBy: payerId,
                            );
                        if (!dialogCtx.mounted ||
                            ModalRoute.of(dialogCtx)?.isCurrent != true) {
                          return;
                        }
                        Navigator.of(dialogCtx).pop();
                        if (mounted) {
                          AppSnackbar.show(
                            context,
                            'Group transaction added.',
                            type: SnackType.success,
                          );
                        }
                      } on PeopleMutationException catch (error) {
                        if (!ctx.mounted) return;
                        setDialogState(() {
                          isSubmitting = false;
                          err = error.message;
                        });
                      } catch (_) {
                        if (!ctx.mounted) return;
                        setDialogState(() {
                          isSubmitting = false;
                          err =
                              'Could not add the group transaction. Please try again.';
                        });
                      }
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: _primaryGreen,
                foregroundColor: Colors.white,
              ),
              child: Text(isSubmitting ? 'Saving…' : 'Save'),
            ),
          ],
        ),
      ),
    );
    await navigator.push(route);
    await route.completed;
    amountCtrl.dispose();
    descCtrl.dispose();
  }

  Widget _buildSelectAccountCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _cardBorder),
      ),
      child: const Column(
        children: [
          Icon(LucideIcons.shieldAlert, size: 28, color: _primaryGreen),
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
            'Choose an active account in the top bar to load People Network contacts, groups, requests, and ledger records.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12.5, color: Color(0xFF64748B)),
          ),
        ],
      ),
    );
  }

  Widget _buildInlineErrorState(
    String message, {
    required VoidCallback onRetry,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFFEF2F2),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFFECACA)),
      ),
      child: Column(
        children: [
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 13,
              color: Color(0xFFB91C1C),
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: onRetry,
            icon: const Icon(LucideIcons.refreshCw, size: 14),
            label: const Text('Retry'),
          ),
        ],
      ),
    );
  }
}

class _TableColumnSpec {
  final String title;
  final int flex;
  final bool alignEnd;

  const _TableColumnSpec(this.title, {this.flex = 1, this.alignEnd = false});
}
