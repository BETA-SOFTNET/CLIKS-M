import 'dart:math' as math;
import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../core/localization/l10n_ext.dart';
import '../../../core/theme/app_colors.dart';
import '../../../widgets/app_ui_kit.dart';
import '../../payments/models/transaction_models.dart';
import '../../payments/providers/transaction_providers.dart';
import '../models/people_models.dart';
import '../providers/people_providers.dart';
import '../widgets/contact_detail_dialog.dart';
import '../widgets/create_group_dialog.dart';
import '../widgets/enroll_contact_dialog.dart';
import '../widgets/group_ledger_widgets.dart';
import '../widgets/record_transaction_dialog.dart';
import '../widgets/schedule_reminder_panel.dart';

final _pinnedContactsProvider = StateProvider<Set<int>>((ref) => <int>{});

class PeoplePage extends ConsumerStatefulWidget {
  const PeoplePage({super.key});

  @override
  ConsumerState<PeoplePage> createState() => _PeoplePageState();
}

class _PeoplePageState extends ConsumerState<PeoplePage> {
  AppLocalizations? get _l10n =>
      Localizations.of<AppLocalizations>(context, AppLocalizations);

  String _localizedFilterOption(String opt) {
    final l = _l10n;
    if (l == null) return opt;
    return switch (opt) {
      'All' => l.peopleAll,
      'Default' => l.peopleDefault,
      'Connected' => l.peopleConnected,
      'Pending' => l.acctStatusPending,
      'Declined' => l.peopleDeclined,
      'Has Company' => l.peopleHasCompany,
      'No Company' => l.peopleNoCompany,
      'Has Phone' => l.peopleHasPhone,
      'Has Email' => l.peopleHasEmail,
      'Receivable' => l.acctToReceive,
      'Payable' => l.acctToPay,
      'Settled' => l.peopleSettled,
      'Sent / Lent' => l.peopleSentLent,
      'Received / Borrowed' => l.peopleReceivedBorrowed,
      'Completed' => l.peopleCompleted,
      'High → Low' => l.peopleSortHighLow,
      'Low → High' => l.peopleSortLowHigh,
      _ => opt,
    };
  }

  static const Color _primaryGreen = Color(0xFF17633D);
  static const Color _darkGreenText = Color(0xFF07543D);
  static const Color _softGreenBg = Color(0xFFF1FAF4);
  static const Color _softGreenBorder = Color(0xFFBCE3CA);
  static const Color _cardBorder = Color(0xFFE5ECE7);
  static const Color _tabBarBg = Color(0xFFF1F6F3);

  int _activeTab = 0;
  bool _searchExpanded = false;
  bool _isFabOpen = false;
  String _searchQuery = '';
  String _contactFilter = 'All';
  String _contactSort = 'Default';
  String _contactStatusFilter = 'All';
  String _classificationFilter = 'All';
  String _companyFilter = 'All';
  String _phoneEmailFilter = 'All';
  String _ledgerFilter = 'All';
  String _ledgerSort = 'Default';
  String _reminderFilter = 'All';
  String _reminderSort = 'Default';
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
      _isFabOpen = false;
      _contactFilter = 'All';
      _contactSort = 'Default';
      _contactStatusFilter = 'All';
      _classificationFilter = 'All';
      _companyFilter = 'All';
      _phoneEmailFilter = 'All';
      _ledgerFilter = 'All';
      _ledgerSort = 'Default';
      _reminderFilter = 'All';
      _reminderSort = 'Default';
      _busyActionKeys.clear();
    });
  }

  Future<void> _openAddContactDialog({PeopleContact? existing}) async {
    final accountCtx = ref.read(transactionAccountContextProvider);
    if (!accountCtx.isAccountSelected) {
      AppSnackbar.show(
        context,
        _l10n?.peopleSelectAccountFirst ?? 'Select an account first.',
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
            ? (result.status?.toLowerCase() == 'pending'
                ? (_l10n?.peopleContactCreatedPending ??
                    'Person created and invitation request sent')
                : (_l10n?.peopleContactAdded(result.name) ??
                    "Contact '${result.name}' added."))
            : (_l10n?.peopleContactUpdated(result.name) ??
                "Contact '${result.name}' updated."),
        type: SnackType.success,
      );
    }
  }

  Future<void> _openLogTransactionDialog({int? initialPersonId}) async {
    final accountCtx = ref.read(transactionAccountContextProvider);
    if (!accountCtx.isAccountSelected) {
      AppSnackbar.show(
        context,
        _l10n?.peopleSelectAccountFirst ?? 'Select an account first.',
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
        _l10n?.peopleTransactionLogged ?? 'Transaction logged successfully.',
        type: SnackType.success,
      );
    }
  }

  Future<void> _openCreateGroupDialog() async {
    final accountCtx = ref.read(transactionAccountContextProvider);
    if (!accountCtx.isAccountSelected) {
      AppSnackbar.show(
        context,
        _l10n?.peopleSelectAccountFirst ?? 'Select an account first.',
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
        _l10n?.peopleGroupCreated(created.name) ??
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
        _l10n?.peopleSelectAccountFirst ?? 'Select an account first.',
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
          _l10n?.peopleActionFailed ?? 'Action failed. Please try again.',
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

    final theme = AppColors.of(context);
    if (!accountContext.isAccountSelected) {
      return Scaffold(
        backgroundColor: theme.isDark
            ? theme.background
            : const Color(0xFFF7FAF8),
        body: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            isMobile ? 16 : 24,
            isMobile ? 16 : 24,
            isMobile ? 16 : 24,
            isMobile
                ? math.max(20.0, MediaQuery.paddingOf(context).bottom + 12.0)
                : 24.0,
          ),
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
        backgroundColor: theme.isDark
            ? theme.background
            : const Color(0xFFF7FAF8),
        body: _buildContactDetailView(_selectedContact!, isMobile: isMobile),
      );
    }

    if (_selectedGroup != null) {
      return Scaffold(
        backgroundColor: theme.isDark
            ? theme.background
            : const Color(0xFFF7FAF8),
        body: _buildGroupDetailView(_selectedGroup!, isMobile: isMobile),
      );
    }

    final apiSummary = ref.watch(peopleSummaryProvider);
    final computedSummary = PeopleSummaryMetrics.compute(
      contacts: contactsState.items,
      transactions: transactionsState.items,
    );
    final summary = apiSummary == null
        ? computedSummary
        : PeopleSummaryMetrics(
            toReceivePaise: computedSummary.toReceivePaise != 0
                ? computedSummary.toReceivePaise
                : apiSummary.totalReceivablesPaise,
            toPayPaise: computedSummary.toPayPaise != 0
                ? computedSummary.toPayPaise
                : apiSummary.totalPayablesPaise,
            totalLentPaise: computedSummary.totalLentPaise,
            receivedBackPaise: computedSummary.receivedBackPaise,
            totalBorrowedPaise: computedSummary.totalBorrowedPaise,
            paidBackPaise: computedSummary.paidBackPaise,
          );

    return Scaffold(
      backgroundColor: theme.isDark
          ? theme.background
          : const Color(0xFFF7FAF8),
      floatingActionButton: isMobile
          ? _buildMobileSpeedDialFab(
              context,
              contactsCount: apiSummary?.totalContacts ?? contactsState.items.length,
            )
          : null,
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          isMobile ? 14 : 24,
          isMobile ? 14 : 20,
          isMobile ? 14 : 24,
          isMobile
              ? math.max(20.0, MediaQuery.paddingOf(context).bottom + 12.0)
              : 32.0,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (isMobile)
              _buildPeopleEngineBanner(
                isMobile: true,
                summary: summary,
                contactsCount: contactsState.items.length,
                groupsCount: groupsState.items.length,
              )
            else ...[
              _buildHeader(isMobile: false, hasAccount: true),
              const SizedBox(height: 18),
              _buildKpiCards(
                isMobile: false,
                summary: summary,
                contactsState: contactsState,
                transactionsState: transactionsState,
              ),
            ],
            if (_mergeIncomingAndGroupInvites(
              requestsState.items,
              groupsState.items,
              accountContext.userAccountKey,
            ) case final allRequests) ...[
              if (allRequests.isNotEmpty && _activeTab != 2) ...[
                SizedBox(height: isMobile ? 12 : 16),
                _buildPendingInvitationsBanner(
                  allRequests,
                  isMobile: isMobile,
                ),
              ],
              SizedBox(height: isMobile ? 12 : 16),
              _buildTabAndFilterBar(
                isMobile: isMobile,
                contactsCount: contactsState.items.length,
                groupsCount: groupsState.items.length,
                pendingRequestsCount: allRequests.length,
              ),
              if (_searchExpanded) ...[
                const SizedBox(height: 10),
                _buildInlineSearchField(),
              ],
              SizedBox(height: isMobile ? 10 : 14),
              _buildActiveTabBody(
                isMobile: isMobile,
                contactsState: contactsState,
                groupsState: groupsState,
                requestsState: requestsState,
                mergedRequests: allRequests,
                transactionsState: transactionsState,
                remindersState: remindersState,
              ),
            ],
          ],
        ),
      ),
    );
  }

  String _contactFilterLabel(int contactsCount) {
    final l = _l10n;
    switch (_contactFilter) {
      case 'Receivable':
        return l?.acctToReceive ?? 'To Receive';
      case 'Payable':
        return l?.acctToPay ?? 'To Pay';
      case 'Settled':
        return l?.peopleSettled ?? 'Settled';
      default:
        return l?.peopleAllContactsCount(contactsCount) ??
            'All Contacts ($contactsCount)';
    }
  }

  Future<void> _openContactFilterDialog(int contactsCount) async {
    final l = _l10n;
    final options = [
      (
        value: 'All',
        label:
            l?.peopleAllContactsCount(contactsCount) ??
            'All Contacts ($contactsCount)',
      ),
      (value: 'Receivable', label: l?.acctToReceive ?? 'To Receive'),
      (value: 'Payable', label: l?.acctToPay ?? 'To Pay'),
      (value: 'Settled', label: l?.peopleSettled ?? 'Settled'),
    ];
    final dialogTheme = AppColors.of(context);
    await showDialog<void>(
      context: context,
      barrierColor: const Color(0x6007543D),
      builder: (dialogContext) => BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
        child: Dialog(
          backgroundColor:
              dialogTheme.isDark ? dialogTheme.cardSurface : Colors.white,
          surfaceTintColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 24,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 340),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    _l10n?.peopleFilterContacts ?? 'Filter Contacts',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: dialogTheme.primaryText,
                    ),
                  ),
                  const SizedBox(height: 10),
                  ...options.map((opt) {
                    final selected = _contactFilter == opt.value;
                    return ListTile(
                      dense: true,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      tileColor: selected
                          ? (dialogTheme.isDark
                                ? dialogTheme.primaryGreen.withValues(
                                    alpha: 0.16,
                                  )
                                : _softGreenBg)
                          : null,
                      title: Text(
                        opt.label,
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight:
                              selected ? FontWeight.w700 : FontWeight.w500,
                          color: selected
                              ? (dialogTheme.isDark
                                    ? dialogTheme.primaryGreen
                                    : _primaryGreen)
                              : dialogTheme.primaryText,
                        ),
                      ),
                      trailing: selected
                          ? const Icon(
                              LucideIcons.check,
                              size: 16,
                              color: _primaryGreen,
                            )
                          : null,
                      onTap: () {
                        setState(() => _contactFilter = opt.value);
                        Navigator.of(dialogContext).pop();
                      },
                    );
                  }),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMobileSpeedDialFab(
    BuildContext context, {
    required int contactsCount,
  }) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final bottomClearance = bottomInset > 0 ? bottomInset : 84.0;

    Widget buildMiniAction({
      required IconData icon,
      required String label,
      required VoidCallback onTap,
    }) {
      final theme = AppColors.of(context);
      return Material(
        color: theme.isDark ? theme.cardSurface : Colors.white,
        elevation: 4,
        shadowColor: Colors.black26,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          onTap: () {
            setState(() => _isFabOpen = false);
            onTap();
          },
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: theme.isDark ? theme.border : _softGreenBorder,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  icon,
                  size: 16,
                  color: theme.isDark ? theme.primaryGreen : _primaryGreen,
                ),
                const SizedBox(width: 8),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: theme.primaryText,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Padding(
      padding: EdgeInsets.only(bottom: bottomClearance),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (_isFabOpen) ...[
            if (_activeTab == 0) ...[
              buildMiniAction(
                icon: LucideIcons.filter,
                label: _contactFilterLabel(contactsCount),
                onTap: () => _openContactFilterDialog(contactsCount),
              ),
              const SizedBox(height: 10),
            ],
            if (_activeTab == 4) ...[
              buildMiniAction(
                icon: LucideIcons.bell,
                label: _l10n?.peopleDispatchAlert ?? 'Dispatch Alert',
                onTap: _openDispatchAlertDialog,
              ),
              const SizedBox(height: 10),
            ],
            buildMiniAction(
              icon: LucideIcons.search,
              label: _l10n?.peopleSearch ?? 'Search',
              onTap: _openSearchDialog,
            ),
            const SizedBox(height: 10),
            buildMiniAction(
              icon: LucideIcons.arrowLeftRight,
              label: _l10n?.peopleLogTransaction ?? 'Log Transaction',
              onTap: _openLogTransactionDialog,
            ),
            const SizedBox(height: 10),
            buildMiniAction(
              icon: LucideIcons.userPlus,
              label: _l10n?.peopleAddContact ?? 'Add Contact',
              onTap: _openAddContactDialog,
            ),
            const SizedBox(height: 12),
          ],
          FloatingActionButton(
            heroTag: 'people_speed_dial_fab',
            onPressed: () => setState(() => _isFabOpen = !_isFabOpen),
            backgroundColor: _primaryGreen,
            foregroundColor: Colors.white,
            elevation: 4,
            child: Icon(
              _isFabOpen ? LucideIcons.x : LucideIcons.plus,
              size: 22,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPeopleEngineBanner({
    required bool isMobile,
    required PeopleSummaryMetrics summary,
    required int contactsCount,
    required int groupsCount,
  }) {
    final tiles = [
      (
        label: _l10n?.acctToReceive ?? 'To Receive',
        value: MoneyAmount.formatRupees(
          summary.toReceivePaise,
          withSpace: false,
        ),
        icon: LucideIcons.trendingUp,
      ),
      (
        label: _l10n?.acctToPay ?? 'To Pay',
        value: MoneyAmount.formatRupees(
          summary.toPayPaise,
          withSpace: false,
        ),
        icon: LucideIcons.trendingDown,
      ),
      (
        label: _l10n?.peopleContacts ?? 'Contacts',
        value: '$contactsCount ${_l10n?.peopleActiveMember ?? 'Active'}',
        icon: LucideIcons.user,
      ),
      (
        label: _l10n?.peopleGroups ?? 'Groups',
        value: '$groupsCount ${_l10n?.peopleGroups ?? 'Groups'}',
        icon: LucideIcons.wallet,
      ),
    ];

    Widget buildTile(({String label, String value, IconData icon}) tile) {
      return Expanded(
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 6 : 10,
            vertical: isMobile ? 6 : 9,
          ),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.10),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
          ),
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
      );
    }

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isMobile ? 8 : 12),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF14532D), Color(0xFF17633D)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          for (var i = 0; i < tiles.length; i++) ...[
            if (i > 0) SizedBox(width: isMobile ? 6 : 10),
            buildTile(tiles[i]),
          ],
        ],
      ),
    );
  }

  Widget _buildHeader({required bool isMobile, required bool hasAccount}) {
    final logBtn = SizedBox(
      height: 42,
      child: OutlinedButton.icon(
        onPressed: hasAccount ? () => _openLogTransactionDialog() : null,
        icon: const Icon(LucideIcons.arrowLeftRight, size: 15),
        label: Text(
          _l10n?.peopleLogTransaction ?? 'Log Transaction',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: const Color(0xFF0F172A),
          side: const BorderSide(color: Color(0xFFE2E8F0)),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 0),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          textStyle: const TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );

    final addBtn = SizedBox(
      height: 42,
      child: ElevatedButton.icon(
        onPressed: hasAccount ? () => _openAddContactDialog() : null,
        icon: const Icon(LucideIcons.plus, size: 16),
        label: Text(
          _l10n?.peopleAddPeopleContact ?? 'Add People Contact',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: _primaryGreen,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          textStyle: const TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );

    if (isMobile) {
      final mobileLogBtn = SizedBox(
        height: 40,
        child: OutlinedButton.icon(
          onPressed: hasAccount ? () => _openLogTransactionDialog() : null,
          icon: const Icon(LucideIcons.arrowLeftRight, size: 14),
          label: Text(
            _l10n?.peopleLogTransaction ?? 'Log Transaction',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          style: OutlinedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: const Color(0xFF0F172A),
            side: const BorderSide(color: Color(0xFFE2E8F0)),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            textStyle: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      );
      final mobileAddBtn = SizedBox(
        height: 40,
        child: ElevatedButton.icon(
          onPressed: hasAccount ? () => _openAddContactDialog() : null,
          icon: const Icon(LucideIcons.plus, size: 15),
          label: Text(
            _l10n?.peopleAddContact ?? 'Add Contact',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: _primaryGreen,
            foregroundColor: Colors.white,
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            textStyle: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      );
      return Row(
        children: [
          Expanded(child: mobileLogBtn),
          const SizedBox(width: 10),
          Expanded(child: mobileAddBtn),
        ],
      );
    }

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
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                Localizations.of<AppLocalizations>(
                      context,
                      AppLocalizations,
                    )?.peopleTitle ??
                    'People Network',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: _darkGreenText,
                  letterSpacing: -0.3,
                  height: 1.15,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                _l10n?.peopleSubtitle ??
                    'Track peer-to-peer relationships, log personal advances, track friendly loans, and set ledger alerts.',
                style: const TextStyle(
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

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(child: titleSection),
        const SizedBox(width: 16),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [logBtn, addBtn],
        ),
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
      label: _l10n?.peopleToReceiveUpper ?? 'TO RECEIVE',
      pillText:
          _l10n?.peopleCollectedPercent(summary.collectedPercent) ??
          '${summary.collectedPercent}% Collected',
      pillBg: const Color(0xFFDCFCE7),
      pillTextColor: const Color(0xFF166534),
      mainValue: isLoading
          ? '...'
          : hasError
          ? (_l10n?.peopleUnavailable ?? 'Unavailable')
          : MoneyAmount.formatRupees(summary.toReceivePaise, withSpace: false),
      topRightLabel: _l10n?.peopleTotalLabel ?? 'Total',
      topRightValue: isLoading || hasError
          ? '-'
          : MoneyAmount.formatRupees(summary.totalLentPaise, withSpace: false),
      bottomRightLabel: _l10n?.peopleReceivedLabel ?? 'Received',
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
      label: _l10n?.peopleToPayUpper ?? 'TO PAY',
      pillText: '${summary.settledPercent}% ${_l10n?.peopleSettled ?? 'Settled'}',
      pillBg: const Color(0xFFFEE2E2),
      pillTextColor: const Color(0xFFDC2626),
      mainValue: isLoading
          ? '...'
          : hasError
          ? (_l10n?.peopleUnavailable ?? 'Unavailable')
          : MoneyAmount.formatRupees(summary.toPayPaise, withSpace: false),
      topRightLabel: _l10n?.peopleTotalLabel ?? 'Total',
      topRightValue: isLoading || hasError
          ? '-'
          : MoneyAmount.formatRupees(
              summary.totalBorrowedPaise,
              withSpace: false,
            ),
      bottomRightLabel: _l10n?.peoplePaidLabel ?? 'Paid',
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

  Widget _buildPendingInvitationsBanner(
    List<PeopleConnectionRequest> requests, {
    required bool isMobile,
  }) {
    final groupCount = requests.where((r) => r.isGroupInvite).length;
    final contactCount = requests.length - groupCount;
    final String subtitle;
    if (groupCount > 0 && contactCount == 0) {
      subtitle =
          '$groupCount financial group invitation(s) sent to your @bnxmail.com address.';
    } else if (contactCount > 0 && groupCount == 0) {
      subtitle =
          '$contactCount contact request(s) sent to your @bnxmail.com address.';
    } else {
      subtitle =
          '$contactCount contact request(s) & $groupCount group invitation(s) sent to your @bnxmail.com address.';
    }

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isMobile ? 14 : 18),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F8FF),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFDBEAFE)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: const Color(0xFFEFF6FF),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: const Color(0xFFBFDBFE)),
                ),
                child: const Icon(
                  LucideIcons.userPlus,
                  size: 18,
                  color: Color(0xFF2563EB),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _l10n?.peoplePendingInvitationsCount(requests.length) ??
                          'Pending Invitations (${requests.length})',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF1E3A8A),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF475569),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              TextButton(
                onPressed: () => setState(() => _activeTab = 2),
                style: TextButton.styleFrom(
                  backgroundColor: const Color(0xFFEFF6FF),
                  foregroundColor: const Color(0xFF2563EB),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: Text(
                  _l10n?.peopleReviewAllCount(requests.length) ??
                      'Review All (${requests.length})',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: requests.map((req) {
              final isGroup = req.isGroupInvite;
              final title = isGroup
                  ? (req.groupName ?? req.senderName)
                  : req.senderName;
              final badge = req.displayBadgeLabel;

              return Container(
                width: isMobile ? double.infinity : null,
                constraints: isMobile
                    ? null
                    : const BoxConstraints(minWidth: 320, maxWidth: 420),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Wrap(
                  spacing: 12,
                  runSpacing: 10,
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (isGroup)
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: const Color(0xFF4F46E5),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Icon(
                              LucideIcons.folder,
                              size: 18,
                              color: Colors.white,
                            ),
                          )
                        else
                          CircleAvatar(
                            radius: 20,
                            backgroundColor: const Color(0xFF1E293B),
                            child: Text(
                              req.senderName.isEmpty
                                  ? '?'
                                  : req.senderName[0].toUpperCase(),
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        const SizedBox(width: 12),
                        Flexible(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (isGroup) ...[
                                Wrap(
                                  spacing: 6,
                                  runSpacing: 4,
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  children: [
                                    Text(
                                      title,
                                      style: const TextStyle(
                                        fontSize: 14,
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
                                        color: const Color(0xFFEEF2FF),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Text(
                                        badge,
                                        style: const TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.w700,
                                          color: Color(0xFF4338CA),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  _l10n?.peopleInvitedBy(req.senderName) ??
                                      'Invited by ${req.senderName}',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Color(0xFF64748B),
                                  ),
                                ),
                              ] else ...[
                                Text(
                                  req.senderName,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xFF0F172A),
                                  ),
                                ),
                                if ((req.senderBnxmail ?? '').isNotEmpty) ...[
                                  const SizedBox(height: 2),
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Icon(
                                        LucideIcons.mail,
                                        size: 12,
                                        color: Color(0xFF64748B),
                                      ),
                                      const SizedBox(width: 4),
                                      Flexible(
                                        child: Text(
                                          req.senderBnxmail!,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            fontSize: 12,
                                            color: Color(0xFF64748B),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ],
                            ],
                          ),
                        ),
                      ],
                    ),
                      Row(
                        children: [
                          if (isMobile) ...[
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: () => _runBusyAction(
                                  'banner_acc_${req.id}',
                                  () => ref
                                      .read(peopleMutationProvider)
                                      .respondToRequest(
                                        requestId: req.id,
                                        action: 'accept',
                                        groupId: req.groupId,
                                        isGroupInvite: req.isGroupInvite,
                                      ),
                                  successMessage: isGroup
                                      ? (_l10n?.peopleJoinedGroup ??
                                          'Joined group.')
                                      : (_l10n?.peopleRequestAccepted ??
                                          'Request accepted.'),
                                ),
                                icon: const Icon(LucideIcons.check, size: 14),
                                label: Text(
                                  isGroup
                                      ? (_l10n?.peopleJoin ?? 'Join')
                                      : (_l10n?.peopleAccept ?? 'Accept'),
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: isGroup
                                      ? const Color(0xFF4F46E5)
                                      : const Color(0xFF16A34A),
                                  foregroundColor: Colors.white,
                                  elevation: 0,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 11,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(9),
                                  ),
                                  textStyle: const TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: OutlinedButton.icon(
                                onPressed: () => _runBusyAction(
                                  'banner_dec_${req.id}',
                                  () => ref
                                      .read(peopleMutationProvider)
                                      .respondToRequest(
                                        requestId: req.id,
                                        action: 'reject',
                                        groupId: req.groupId,
                                        isGroupInvite: req.isGroupInvite,
                                      ),
                                  successMessage:
                                      _l10n?.peopleInvitationDeclined ??
                                      'Invitation declined.',
                                ),
                                icon: const Icon(LucideIcons.x, size: 14),
                                label: Text(
                                  _l10n?.peopleDecline ?? 'Decline',
                                ),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: const Color(0xFFDC2626),
                                  side: const BorderSide(
                                    color: Color(0xFFFECACA),
                                  ),
                                  backgroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 11,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(9),
                                  ),
                                  textStyle: const TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                          ] else ...[
                            ElevatedButton.icon(
                              onPressed: () => _runBusyAction(
                                'banner_acc_${req.id}',
                                () => ref
                                    .read(peopleMutationProvider)
                                    .respondToRequest(
                                      requestId: req.id,
                                      action: 'accept',
                                      groupId: req.groupId,
                                      isGroupInvite: req.isGroupInvite,
                                    ),
                                successMessage: isGroup
                                    ? (_l10n?.peopleJoinedGroup ??
                                        'Joined group.')
                                    : (_l10n?.peopleRequestAccepted ??
                                        'Request accepted.'),
                              ),
                              icon: const Icon(LucideIcons.check, size: 14),
                              label: Text(
                                isGroup
                                    ? (_l10n?.peopleJoin ?? 'Join')
                                    : (_l10n?.peopleAccept ?? 'Accept'),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: isGroup
                                    ? const Color(0xFF4F46E5)
                                    : const Color(0xFF16A34A),
                                foregroundColor: Colors.white,
                                elevation: 0,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 10,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(9),
                                ),
                                textStyle: const TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            OutlinedButton.icon(
                              onPressed: () => _runBusyAction(
                                'banner_dec_${req.id}',
                                () => ref
                                    .read(peopleMutationProvider)
                                    .respondToRequest(
                                      requestId: req.id,
                                      action: 'reject',
                                      groupId: req.groupId,
                                      isGroupInvite: req.isGroupInvite,
                                    ),
                                successMessage:
                                    _l10n?.peopleInvitationDeclined ??
                                    'Invitation declined.',
                              ),
                              icon: const Icon(LucideIcons.x, size: 14),
                              label: Text(_l10n?.peopleDecline ?? 'Decline'),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: const Color(0xFFDC2626),
                                side: const BorderSide(
                                  color: Color(0xFFFECACA),
                                ),
                                backgroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 10,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(9),
                                ),
                                textStyle: const TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ],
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
    final theme = AppColors.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: theme.isDark ? theme.cardSurface : Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: theme.border),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: theme.isDark
                  ? iconColor.withValues(alpha: 0.16)
                  : iconBg,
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
                      style: TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                        color: theme.secondaryText,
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
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                    color: theme.primaryText,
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
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  color: theme.secondaryText,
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

  Future<void> _openSearchDialog() async {
    _searchController.text = _searchQuery;
    _searchController.selection = TextSelection.fromPosition(
      TextPosition(offset: _searchController.text.length),
    );
    await showDialog<void>(
      context: context,
      barrierColor: const Color(0x6007543D),
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
              child: Dialog(
                backgroundColor: Colors.white,
                surfaceTintColor: Colors.transparent,
                insetPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 24,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 34,
                              height: 34,
                              decoration: BoxDecoration(
                                color: _softGreenBg,
                                borderRadius: BorderRadius.circular(9),
                              ),
                              child: const Icon(
                                LucideIcons.search,
                                size: 16,
                                color: _primaryGreen,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                _l10n?.peopleSearchModalTitle ??
                                    'Search People & Ledger',
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF0F172A),
                                ),
                              ),
                            ),
                            IconButton(
                              onPressed: () => Navigator.of(dialogContext).pop(),
                              icon: const Icon(LucideIcons.x, size: 18),
                              visualDensity: VisualDensity.compact,
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        TextField(
                          controller: _searchController,
                          autofocus: true,
                          textInputAction: TextInputAction.search,
                          onChanged: (value) {
                            setModalState(() {});
                            setState(() => _searchQuery = value);
                          },
                          onSubmitted: (_) => Navigator.of(dialogContext).pop(),
                          decoration: InputDecoration(
                            hintText:
                                _l10n?.peopleSearchModalHint ??
                                'Search contacts, groups, ledger memos...',
                            hintStyle: const TextStyle(
                              fontSize: 13,
                              color: Color(0xFF94A3B8),
                            ),
                            prefixIcon: const Icon(
                              LucideIcons.search,
                              size: 16,
                              color: Color(0xFF64748B),
                            ),
                            suffixIcon: _searchController.text.isNotEmpty
                                ? IconButton(
                                    onPressed: () {
                                      _searchController.clear();
                                      setModalState(() {});
                                      setState(() => _searchQuery = '');
                                    },
                                    icon: const Icon(LucideIcons.x, size: 16),
                                  )
                                : null,
                            filled: true,
                            fillColor: const Color(0xFFF8FAFC),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 12,
                            ),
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
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: const BorderSide(
                                color: _primaryGreen,
                                width: 1.5,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            if (_searchController.text.isNotEmpty)
                              TextButton(
                                onPressed: () {
                                  _searchController.clear();
                                  setModalState(() {});
                                  setState(() => _searchQuery = '');
                                },
                                child: Text(_l10n?.peopleClear ?? 'Clear'),
                              ),
                            const SizedBox(width: 8),
                            ElevatedButton(
                              onPressed: () =>
                                  Navigator.of(dialogContext).pop(),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: _primaryGreen,
                                foregroundColor: Colors.white,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: Text(_l10n?.peopleDone ?? 'Done'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildTabAndFilterBar({
    required bool isMobile,
    required int contactsCount,
    int groupsCount = 0,
    required int pendingRequestsCount,
  }) {
    final l = _l10n;
    final tabs = [
      (label: l?.peopleContacts ?? 'Contacts', icon: LucideIcons.users),
      (
        label: groupsCount > 0
            ? '${l?.peopleTabFinancialGroups ?? 'Financial Groups'} ($groupsCount)'
            : (l?.peopleTabFinancialGroups ?? 'Financial Groups'),
        icon: LucideIcons.folderKanban,
      ),
      (
        label: pendingRequestsCount > 0
            ? '${l?.peopleTabRequests ?? 'Requests'} ($pendingRequestsCount)'
            : (l?.peopleTabRequests ?? 'Requests'),
        icon: LucideIcons.userPlus,
      ),
      (
        label: l?.peopleTabGlobalLedger ?? 'Global Ledger',
        icon: LucideIcons.arrowLeftRight,
      ),
      (
        label: l?.peopleTabRepaymentAlerts ?? 'Repayment Alerts',
        icon: LucideIcons.bell,
      ),
    ];

    final tabTheme = AppColors.of(context);
    final tabStrip = Container(
      padding: isMobile ? EdgeInsets.zero : const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: isMobile
            ? Colors.transparent
            : (tabTheme.isDark ? tabTheme.secondarySurface : _tabBarBg),
        borderRadius: BorderRadius.circular(12),
        border: isMobile ? null : Border.all(color: tabTheme.border),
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
                  padding: EdgeInsets.symmetric(
                    horizontal: isMobile ? 10 : 14,
                    vertical: isMobile ? 7 : 9,
                  ),
                  decoration: BoxDecoration(
                    color: selected
                        ? _primaryGreen
                        : (tabTheme.isDark
                              ? tabTheme.cardSurface
                              : Colors.white),
                    borderRadius: BorderRadius.circular(8),
                    border: selected
                        ? null
                        : Border.all(color: tabTheme.border),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        tab.icon,
                        size: isMobile ? 13 : 14,
                        color: selected
                            ? Colors.white
                            : tabTheme.secondaryText,
                      ),
                      SizedBox(width: isMobile ? 5 : 7),
                      Text(
                        tab.label,
                        style: TextStyle(
                          fontSize: isMobile ? 11.5 : 12.5,
                          fontWeight: FontWeight.w600,
                          color: selected
                              ? Colors.white
                              : tabTheme.primaryText,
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
        if (_activeTab == 0 && !isMobile) ...[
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
                    child: Text(
                      _l10n?.peopleAllContactsCount(contactsCount) ??
                          'All Contacts ($contactsCount)',
                    ),
                  ),
                  DropdownMenuItem(
                    value: 'Receivable',
                    child: Text(_l10n?.acctToReceive ?? 'To Receive'),
                  ),
                  DropdownMenuItem(
                    value: 'Payable',
                    child: Text(_l10n?.acctToPay ?? 'To Pay'),
                  ),
                  DropdownMenuItem(
                    value: 'Settled',
                    child: Text(_l10n?.peopleSettled ?? 'Settled'),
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
        if (!isMobile)
          InkWell(
            onTap: _openSearchDialog,
            borderRadius: BorderRadius.circular(10),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: _searchQuery.isNotEmpty ? _softGreenBg : Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: _searchQuery.isNotEmpty
                      ? _softGreenBorder
                      : const Color(0xFFE2E8F0),
                ),
              ),
              child: Icon(
                LucideIcons.search,
                size: 16,
                color: _searchQuery.isNotEmpty
                    ? _primaryGreen
                    : const Color(0xFF475569),
              ),
            ),
          ),
        if (_activeTab == 4 && !isMobile) ...[
          const SizedBox(width: 8),
          OutlinedButton.icon(
            onPressed: () => _openDispatchAlertDialog(),
            icon: const Icon(LucideIcons.bell, size: 15),
            label: Text(_l10n?.peopleDispatchAlert ?? 'Dispatch Alert'),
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
        hintText:
            _l10n?.peopleSearchBarHint ??
            'Search contacts, groups, ledger memos, or alerts...',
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

  List<PeopleConnectionRequest> _mergeIncomingAndGroupInvites(
    List<PeopleConnectionRequest> incoming,
    List<FinancialGroup> groups,
    String? accountKey,
  ) {
    final merged = List<PeopleConnectionRequest>.from(incoming);
    final existingGroupIds = incoming
        .where((r) => r.groupId != null)
        .map((r) => r.groupId!)
        .toSet();
    for (final g in groups) {
      if (existingGroupIds.contains(g.id)) continue;
      final derived = g.toPendingInvite(currentUserEmail: accountKey);
      if (derived != null) {
        merged.add(derived);
      }
    }
    return merged;
  }

  Widget _buildActiveTabBody({
    required bool isMobile,
    required PeopleListState<PeopleContact> contactsState,
    required PeopleListState<FinancialGroup> groupsState,
    required PeopleListState<PeopleConnectionRequest> requestsState,
    required List<PeopleConnectionRequest> mergedRequests,
    required PeopleListState<PeopleTransactionRecord> transactionsState,
    required PeopleListState<PeopleReminderRecord> remindersState,
  }) {
    switch (_activeTab) {
      case 0:
        return _buildContactsTab(contactsState);
      case 1:
        return _buildGroupsTab(groupsState, isMobile: isMobile);
      case 2:
        return _buildRequestsTab(
          requestsState,
          mergedRequests,
          isMobile: isMobile,
        );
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
    final pinnedIds = ref.watch(_pinnedContactsProvider);
    final query = _searchQuery.toLowerCase();

    final classifications = state.items
        .map((c) => (c.classification ?? '').trim().toUpperCase())
        .where((s) => s.isNotEmpty)
        .toSet()
        .toList()
      ..sort();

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
      if (_contactStatusFilter != 'All') {
        final st = (c.status ?? '').toLowerCase();
        if (_contactStatusFilter == 'Connected' &&
            !st.contains('connect') &&
            st != 'accepted' &&
            st != 'active') {
          return false;
        }
        if (_contactStatusFilter == 'Pending' && !st.contains('pend')) {
          return false;
        }
        if (_contactStatusFilter == 'Declined' &&
            !st.contains('declin') &&
            !st.contains('reject')) {
          return false;
        }
      }
      if (_classificationFilter != 'All' &&
          (c.classification ?? '').trim().toUpperCase() !=
              _classificationFilter) {
        return false;
      }
      if (_companyFilter == 'Has Company' &&
          (c.company ?? '').trim().isEmpty) {
        return false;
      }
      if (_companyFilter == 'No Company' &&
          (c.company ?? '').trim().isNotEmpty) {
        return false;
      }
      if (_phoneEmailFilter == 'Has Phone' &&
          (c.phone ?? '').trim().isEmpty) {
        return false;
      }
      if (_phoneEmailFilter == 'Has Email' && c.displayEmail.trim().isEmpty) {
        return false;
      }
      if (query.isEmpty) return true;
      return c.name.toLowerCase().contains(query) ||
          c.displayEmail.toLowerCase().contains(query) ||
          (c.phone ?? '').toLowerCase().contains(query) ||
          (c.company ?? '').toLowerCase().contains(query);
    }).toList()
      ..sort((a, b) {
        final aPinned = pinnedIds.contains(a.id) ? 0 : 1;
        final bPinned = pinnedIds.contains(b.id) ? 0 : 1;
        if (aPinned != bPinned) return aPinned.compareTo(bPinned);
        switch (_contactSort) {
          case 'A → Z':
            return a.name.toLowerCase().compareTo(b.name.toLowerCase());
          case 'Z → A':
            return b.name.toLowerCase().compareTo(a.name.toLowerCase());
          case 'High → Low':
            return (b.netBalancePaise ?? 0).compareTo(a.netBalancePaise ?? 0);
          case 'Low → High':
            return (a.netBalancePaise ?? 0).compareTo(b.netBalancePaise ?? 0);
          default:
            return 0;
        }
      });

    final profileSelected = _contactStatusFilter != 'All'
        ? _contactStatusFilter
        : (_contactSort == 'A → Z' || _contactSort == 'Z → A')
        ? _contactSort
        : 'All';
    final exposureSelected = _contactFilter != 'All'
        ? _contactFilter
        : (_contactSort == 'High → Low' || _contactSort == 'Low → High')
        ? _contactSort
        : 'All';

    return _buildTableCard(
      columns: [
        _TableColumnSpec(
          _l10n?.peopleColProfileContact ?? 'PROFILE CONTACT',
          flex: 3,
          filterOptions: const [
            'All',
            'A → Z',
            'Z → A',
            'Connected',
            'Pending',
            'Declined',
          ],
          selectedFilter: profileSelected,
          onFilterSelected: (val) => setState(() {
            if (val == 'All') {
              _contactStatusFilter = 'All';
              if (_contactSort == 'A → Z' || _contactSort == 'Z → A') {
                _contactSort = 'Default';
              }
            } else if (val == 'A → Z' || val == 'Z → A') {
              _contactSort = val;
            } else {
              _contactStatusFilter = val;
            }
          }),
        ),
        _TableColumnSpec(
          _l10n?.peopleColClassification ?? 'CLASSIFICATION',
          flex: 2,
          filterOptions: ['All', ...classifications],
          selectedFilter: _classificationFilter,
          onFilterSelected: (val) =>
              setState(() => _classificationFilter = val),
        ),
        _TableColumnSpec(
          _l10n?.peopleColCompanyLink ?? 'COMPANY / LINK',
          flex: 2,
          filterOptions: const ['All', 'Has Company', 'No Company'],
          selectedFilter: _companyFilter,
          onFilterSelected: (val) => setState(() => _companyFilter = val),
        ),
        _TableColumnSpec(
          _l10n?.peopleColPhoneEmail ?? 'PHONE / EMAIL',
          flex: 3,
          filterOptions: const ['All', 'Has Phone', 'Has Email'],
          selectedFilter: _phoneEmailFilter,
          onFilterSelected: (val) => setState(() => _phoneEmailFilter = val),
        ),
        _TableColumnSpec(
          _l10n?.peopleColNetExposure ?? 'NET EXPOSURE',
          flex: 2,
          alignEnd: true,
          filterOptions: const [
            'All',
            'Receivable',
            'Payable',
            'Settled',
            'High → Low',
            'Low → High',
          ],
          selectedFilter: exposureSelected,
          onFilterSelected: (val) => setState(() {
            if (val == 'All') {
              _contactFilter = 'All';
              if (_contactSort == 'High → Low' || _contactSort == 'Low → High') {
                _contactSort = 'Default';
              }
            } else if (val == 'High → Low' || val == 'Low → High') {
              _contactSort = val;
            } else {
              _contactFilter = val;
            }
          }),
        ),
        const _TableColumnSpec('', flex: 1, alignEnd: true, showFilter: false),
      ],
      stateStatus: state.status,
      errorMessage: state.errorMessage,
      onRetry: () => ref.read(peopleContactsProvider.notifier).refresh(),
      emptyMessage:
          _l10n?.peopleNoMatchingContacts ?? 'No matching contacts found.',
      isEmpty: filtered.isEmpty,
      rows: filtered.map((contact) {
        final theme = AppColors.of(context);
        final bal = contact.netBalancePaise;
        final Color balColor;
        final String balText;
        final String? balSubtitle;
        if (bal == null) {
          balColor = theme.secondaryText;
          balText = '-';
          balSubtitle = null;
        } else if (bal > 0) {
          balColor = theme.isDark ? theme.primaryGreen : _primaryGreen;
          balText = '+${MoneyAmount.formatRupees(bal, withSpace: false)}';
          balSubtitle = _l10n?.peopleReceivableUpper ?? 'RECEIVABLE';
        } else if (bal < 0) {
          balColor = theme.isDark ? theme.error : const Color(0xFFDC2626);
          balText = MoneyAmount.formatRupees(bal, withSpace: false);
          balSubtitle = _l10n?.peoplePayableUpper ?? 'PAYABLE';
        } else {
          balColor = theme.isDark ? theme.primaryGreen : _primaryGreen;
          balText = '₹0';
          balSubtitle = _l10n?.peopleReceivableUpper ?? 'RECEIVABLE';
        }

        const avatarPalettes = [
          (bg: Color(0xFFE8F7EE), fg: Color(0xFF047857)),
          (bg: Color(0xFFFEF3C7), fg: Color(0xFFB45309)),
          (bg: Color(0xFFFFEDD5), fg: Color(0xFFC2410C)),
          (bg: Color(0xFFE0E7FF), fg: Color(0xFF3730A3)),
        ];
        final palette =
            avatarPalettes[contact.id.abs() % avatarPalettes.length];

        final isPinned = pinnedIds.contains(contact.id);
        return InkWell(
          onTap: () => _openContactDetailDialog(contact),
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
                        backgroundColor: palette.bg,
                        child: Text(
                          contact.name.isEmpty
                              ? '?'
                              : contact.name[0].toUpperCase(),
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            color: palette.fg,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Builder(
                          builder: (context) {
                            final statusBadge =
                                _buildContactStatusBadge(contact);
                            final isMobileView =
                                MediaQuery.sizeOf(context).width < 950;
                            if (isMobileView) {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Flexible(
                                        child: Text(
                                          contact.name,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w700,
                                            color: theme.primaryText,
                                          ),
                                        ),
                                      ),
                                      if (isPinned) ...[
                                        const SizedBox(width: 6),
                                        const Icon(
                                          LucideIcons.pin,
                                          size: 13,
                                          color: Color(0xFF2563EB),
                                        ),
                                      ],
                                    ],
                                  ),
                                  if (statusBadge != null) ...[
                                    const SizedBox(height: 4),
                                    statusBadge,
                                  ],
                                ],
                              );
                            }
                            return Wrap(
                              spacing: 6,
                              runSpacing: 4,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                Text(
                                  contact.name,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    color: theme.primaryText,
                                  ),
                                ),
                                if (isPinned)
                                  const Icon(
                                    LucideIcons.pin,
                                    size: 13,
                                    color: Color(0xFF2563EB),
                                  ),
                                ?statusBadge,
                              ],
                            );
                          },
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
                        color: theme.isDark
                            ? const Color(0xFF6366F1).withValues(alpha: 0.2)
                            : const Color(0xFFEEF2FF),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        (contact.classification ?? 'CONTACT').toUpperCase(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          color: theme.isDark
                              ? const Color(0xFFA5B4FC)
                              : const Color(0xFF3730A3),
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
                    style: TextStyle(
                      fontSize: 12.5,
                      color: theme.secondaryText,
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
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: theme.primaryText,
                          ),
                        ),
                      if (contact.displayEmail.isNotEmpty)
                        Text(
                          contact.displayEmail,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 11.5,
                            color: theme.secondaryText,
                          ),
                        ),
                    ],
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        balText,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                          color: balColor,
                        ),
                      ),
                      if (balSubtitle != null) ...[
                        const SizedBox(height: 2),
                        Text(
                          balSubtitle,
                          style: TextStyle(
                            fontSize: 9.5,
                            fontWeight: FontWeight.w700,
                            color: theme.secondaryText,
                            letterSpacing: 0.4,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (isPinned)
                        const Padding(
                          padding: EdgeInsets.only(right: 2),
                          child: Icon(
                            LucideIcons.pin,
                            size: 13,
                            color: Color(0xFF2563EB),
                          ),
                        ),
                      PopupMenuButton<String>(
                        padding: EdgeInsets.zero,
                        tooltip:
                            _l10n?.peopleContactActionsTooltip ??
                            'Contact actions',
                        color: theme.isDark ? theme.cardSurface : Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(6),
                          child: Icon(
                            LucideIcons.ellipsisVertical,
                            size: 16,
                            color: theme.secondaryText,
                          ),
                        ),
                        onSelected: (action) {
                          final next = {...ref.read(_pinnedContactsProvider)};
                          final currentlyPinned = next.contains(contact.id);
                          if (action == 'pin') {
                            if (currentlyPinned) {
                              next.remove(contact.id);
                            } else {
                              next.add(contact.id);
                            }
                            ref.read(_pinnedContactsProvider.notifier).state =
                                next;
                            AppSnackbar.show(
                              context,
                              currentlyPinned
                                  ? (_l10n?.peopleContactUnpinned(
                                          contact.name,
                                        ) ??
                                        '${contact.name} unpinned.')
                                  : (_l10n?.peopleContactPinned(contact.name) ??
                                        '${contact.name} pinned to top.'),
                              type: SnackType.info,
                            );
                          } else if (action == 'edit') {
                            _openEditContactDialog(contact);
                          } else if (action == 'delete') {
                            _runBusyAction(
                              'del_person_${contact.id}',
                              () => ref
                                  .read(peopleMutationProvider)
                                  .deletePerson(contact.id),
                              successMessage:
                                  _l10n?.peopleContactDeleted ??
                                  'Contact deleted.',
                            );
                          }
                        },
                        itemBuilder: (_) {
                          final currentlyPinned =
                              ref.read(_pinnedContactsProvider).contains(
                                    contact.id,
                                  );
                          return [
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
                                    currentlyPinned
                                        ? (_l10n?.peopleUnpinContact ??
                                            'Unpin Contact')
                                        : (_l10n?.peoplePinContact ??
                                            'Pin Contact'),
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
                                    _l10n?.peopleEditProfile ?? 'Edit Profile',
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
                                    _l10n?.peopleDeleteContact ??
                                        'Delete Contact',
                                    style: const TextStyle(
                                      fontSize: 13,
                                      color: Color(0xFFDC2626),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ];
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget? _buildContactStatusBadge(PeopleContact contact) {
    final s = (contact.status ?? '').trim().toLowerCase();
    if (s.isEmpty) return null;

    final bool isConnected = s.contains('connect') ||
        s.contains('accept') ||
        s == 'active';
    final bool isPending = s.contains('pend') ||
        s.contains('request') ||
        s.contains('wait');
    final bool isDeclined = s.contains('declin') || s.contains('reject');

    if (!isConnected && !isPending && !isDeclined) return null;

    final Color bg = isConnected
        ? const Color(0xFFDCFCE7)
        : isDeclined
        ? const Color(0xFFFEE2E2)
        : const Color(0xFFFEF3C7);
    final Color fg = isConnected
        ? const Color(0xFF15803D)
        : isDeclined
        ? const Color(0xFFDC2626)
        : const Color(0xFFB45309);
    final IconData icon = isConnected
        ? LucideIcons.check
        : isDeclined
        ? LucideIcons.x
        : LucideIcons.clock;
    final String label = isConnected
        ? (_l10n?.peopleConnected ?? 'Connected')
        : isDeclined
        ? (_l10n?.peopleDeclined ?? 'Declined')
        : (_l10n?.peoplePendingRequest ?? 'Pending Request');

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 11, color: fg),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w600,
                color: fg,
              ),
            ),
          ),
        ],
      ),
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

    final theme = AppColors.of(context);
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isMobile ? 16 : 20),
      decoration: BoxDecoration(
        color: theme.isDark ? theme.cardSurface : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.border),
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
                        Expanded(
                          child: Text(
                            _l10n?.peopleFinancialGroupsTitle ??
                                'Financial Groups & Syndicates',
                            style: const TextStyle(
                              fontSize: 15.5,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF0F172A),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _l10n?.peopleFinancialGroupsSubtitle ??
                          'Collaborative ledgers, joint business pools, and shared credit circles with verified @bnxmail.com partners.',
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
              ),
              ElevatedButton.icon(
                onPressed: _openCreateGroupDialog,
                icon: const Icon(LucideIcons.plus, size: 15),
                label: Text(_l10n?.peopleCreateGroup ?? 'Create Group'),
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
              state.errorMessage ??
                  _l10n?.peopleUnableLoadGroups ??
                  'Unable to load financial groups.',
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
                  Text(
                    _l10n?.peopleNoGroupsTitle ?? 'No Financial Groups Yet',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                  const SizedBox(height: 6),
                  SizedBox(
                    width: 380,
                    child: Text(
                      _l10n?.peopleNoGroupsDesc ??
                          'Create a joint syndicate, savings circle, or project outlay pool. Invite partners using their @bnxmail.com address.',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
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
                    label: Text(
                      _l10n?.peopleCreateFirstGroup ??
                          'Create Your First Group',
                    ),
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
                final contributed =
                    group.totalContributedPaise ?? group.totalPoolPaise ?? 0;
                final expensesTotal = group.totalExpensesPaise ??
                    group.transactions.fold<int>(
                      0,
                      (sum, t) => sum + t.amountPaise,
                    );
                final activeCount =
                    group.memberCount ?? group.effectiveMemberCount;
                final pendingCount = group.pendingMemberCount ?? 0;
                final rawType = (group.groupType ?? '').trim();
                final typeLabel = switch (rawType.toLowerCase()) {
                  '' || 'syndicate' || 'business_syndicate' =>
                    _l10n?.peopleModelSyndicateUpper ?? 'BUSINESS SYNDICATE',
                  'savings_pool' =>
                    _l10n?.peopleModelSavingsUpper ??
                    'SAVINGS & CONTRIBUTION POOL',
                  'project_expenses' =>
                    _l10n?.peopleModelProjectUpper ?? 'PROJECT EXPENSES',
                  'lending_circle' =>
                    _l10n?.peopleModelLendingUpper ?? 'LENDING & CREDIT CIRCLE',
                  _ => rawType.replaceAll('_', ' ').toUpperCase(),
                };
                return Container(
                  width: isMobile ? double.infinity : 310,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: theme.isDark ? theme.secondarySurface : Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: theme.border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 9,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: theme.isDark
                                  ? const Color(0xFF3B82F6).withValues(
                                      alpha: 0.16,
                                    )
                                  : const Color(0xFFEFF6FF),
                              borderRadius: BorderRadius.circular(7),
                            ),
                            child: Text(
                              typeLabel,
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                                color: theme.isDark
                                    ? const Color(0xFF60A5FA)
                                    : const Color(0xFF2563EB),
                              ),
                            ),
                          ),
                          Flexible(
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  LucideIcons.users,
                                  size: 13,
                                  color: theme.secondaryText,
                                ),
                                const SizedBox(width: 5),
                                Flexible(
                                  child: Text.rich(
                                    TextSpan(
                                      children: [
                                        TextSpan(
                                          text:
                                              _l10n?.peopleActiveCount(
                                                activeCount,
                                              ) ??
                                              '$activeCount active',
                                          style: TextStyle(
                                            fontSize: 11.5,
                                            fontWeight: FontWeight.w600,
                                            color: theme.secondaryText,
                                          ),
                                        ),
                                        if (pendingCount > 0)
                                          TextSpan(
                                            text:
                                                ' ${_l10n?.peoplePendingCountParen(pendingCount) ?? '($pendingCount pending)'}',
                                            style: const TextStyle(
                                              fontSize: 11.5,
                                              fontWeight: FontWeight.w700,
                                              color: Color(0xFFD97706),
                                            ),
                                          ),
                                      ],
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        group.name,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          color: theme.primaryText,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        (group.description ?? '').trim().isNotEmpty
                            ? group.description!
                            : (_l10n?.peopleCollaborativeGroup ??
                                'Collaborative financial group'),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          color: theme.secondaryText,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: theme.isDark
                                    ? theme.cardSurface
                                    : const Color(0xFFF8FAFC),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    _l10n?.peopleContributedUpper ??
                                        'CONTRIBUTED',
                                    style: TextStyle(
                                      fontSize: 9.5,
                                      fontWeight: FontWeight.w700,
                                      color: theme.secondaryText,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    MoneyAmount.formatRupees(
                                      contributed,
                                      withSpace: false,
                                    ),
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w800,
                                      color: theme.isDark
                                          ? theme.primaryGreen
                                          : const Color(0xFF17633D),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: theme.isDark
                                    ? theme.cardSurface
                                    : const Color(0xFFF8FAFC),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    _l10n?.acctExpensesUpper ?? 'EXPENSES',
                                    style: TextStyle(
                                      fontSize: 9.5,
                                      fontWeight: FontWeight.w700,
                                      color: theme.secondaryText,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    MoneyAmount.formatRupees(
                                      expensesTotal,
                                      withSpace: false,
                                    ),
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w800,
                                      color: theme.isDark
                                          ? theme.error
                                          : const Color(0xFFDC2626),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () =>
                                  setState(() => _selectedGroup = group),
                              icon: const Icon(
                                LucideIcons.folderOpen,
                                size: 15,
                              ),
                              label: Text(
                                _l10n?.peopleOpenLedger ?? 'Open Ledger',
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: _primaryGreen,
                                foregroundColor: Colors.white,
                                elevation: 0,
                                padding: const EdgeInsets.symmetric(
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
                          ),
                          const SizedBox(width: 8),
                          InkWell(
                            onTap: () => _runBusyAction(
                              'del_group_${group.id}',
                              () => ref
                                  .read(peopleMutationProvider)
                                  .deleteGroup(group.id),
                              successMessage:
                                  _l10n?.peopleGroupDeleted ??
                                  'Financial group deleted',
                            ),
                            borderRadius: BorderRadius.circular(10),
                            child: Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: theme.isDark
                                    ? theme.cardSurface
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: theme.isDark
                                      ? theme.error.withValues(alpha: 0.45)
                                      : const Color(0xFFFECACA),
                                ),
                              ),
                              child: const Icon(
                                LucideIcons.trash2,
                                size: 16,
                                color: Color(0xFFDC2626),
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
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Tab 2: Requests
  // ---------------------------------------------------------------------------
  Widget _buildRequestsTab(
    PeopleListState<PeopleConnectionRequest> state,
    List<PeopleConnectionRequest> allRequests, {
    required bool isMobile,
  }) {
    final query = _searchQuery.toLowerCase();
    final filtered = allRequests.where((r) {
      if (query.isEmpty) return true;
      return r.senderName.toLowerCase().contains(query) ||
          (r.senderBnxmail ?? '').toLowerCase().contains(query) ||
          (r.groupName ?? '').toLowerCase().contains(query);
    }).toList();

    final groupInvites = filtered.where((r) => r.isGroupInvite).toList();
    final contactRequests = filtered.where((r) => !r.isGroupInvite).toList();
    final pendingCount = allRequests.length;

    final reqTheme = AppColors.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: reqTheme.isDark ? reqTheme.cardSurface : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: reqTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _l10n?.peopleIncomingRequestsTitle ??
                          'Incoming Requests & Invitations',
                      style: TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w800,
                        color: reqTheme.primaryText,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _l10n?.peopleIncomingRequestsSubtitle ??
                          'Contact connections and financial group invitations sent to your @bnxmail.com address.',
                      style: TextStyle(
                        fontSize: 12,
                        color: reqTheme.secondaryText,
                      ),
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
                  '$pendingCount ${_l10n?.acctStatusPending ?? 'Pending'}',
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
          if (groupInvites.isNotEmpty) ...[
            Row(
              children: [
                const Icon(
                  LucideIcons.folder,
                  size: 15,
                  color: Color(0xFF1E3A8A),
                ),
                const SizedBox(width: 7),
                Expanded(
                  child: Text(
                    _l10n?.peopleGroupInvitesCount(groupInvites.length) ??
                        'Financial Group Invitations (${groupInvites.length})',
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF1E3A8A),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 14,
              runSpacing: 14,
              children: groupInvites.map((req) {
                final busyAccept = _busyActionKeys.contains(
                  'req_accept_${req.id}',
                );
                final busyReject = _busyActionKeys.contains(
                  'req_reject_${req.id}',
                );
                final isBusy = busyAccept || busyReject;
                final title = req.groupName ?? req.senderName;
                final badge = req.displayBadgeLabel;
                final inviterLine =
                    (req.senderBnxmail ?? '').trim().isNotEmpty
                        ? 'Invited by: ${req.senderName} (${req.senderBnxmail!.trim()})'
                        : 'Invited by: ${req.senderName}';

                return Container(
                  width: isMobile ? double.infinity : 340,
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
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 42,
                            height: 42,
                            decoration: BoxDecoration(
                              color: const Color(0xFF4F46E5),
                              borderRadius: BorderRadius.circular(11),
                            ),
                            child: const Icon(
                              LucideIcons.folder,
                              size: 20,
                              color: Colors.white,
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
                                      title,
                                      style: const TextStyle(
                                        fontSize: 15,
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
                                        color: const Color(0xFFEEF2FF),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Text(
                                        badge,
                                        style: const TextStyle(
                                          fontSize: 10.5,
                                          fontWeight: FontWeight.w700,
                                          color: Color(0xFF4338CA),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                if ((req.description ?? '').trim().isNotEmpty) ...[
                                  const SizedBox(height: 4),
                                  Text(
                                    req.description!.trim(),
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Color(0xFF64748B),
                                    ),
                                  ),
                                ],
                                const SizedBox(height: 6),
                                Text(
                                  inviterLine,
                                  style: const TextStyle(
                                    fontSize: 11.5,
                                    color: Color(0xFF475569),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF1F5F9),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              _l10n?.peopleRoleLabel(
                                    (req.role ?? 'MEMBER').toUpperCase(),
                                  ) ??
                                  'Role: ${(req.role ?? 'MEMBER').toUpperCase()}',
                              style: const TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF334155),
                              ),
                            ),
                          ),
                          if (req.poolGoalPaise != null &&
                              req.poolGoalPaise! > 0)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFE8F7EE),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                _l10n?.peoplePoolGoal(
                                      MoneyAmount.formatRupees(
                                        req.poolGoalPaise!,
                                        withSpace: false,
                                      ),
                                    ) ??
                                    'Pool Goal: ${MoneyAmount.formatRupees(req.poolGoalPaise!, withSpace: false)}',
                                style: const TextStyle(
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w700,
                                  color: _primaryGreen,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: isBusy
                                  ? null
                                  : () => _runBusyAction(
                                      'req_accept_${req.id}',
                                      () => ref
                                          .read(peopleMutationProvider)
                                          .respondToRequest(
                                            requestId: req.id,
                                            action: 'accept',
                                            groupId: req.groupId,
                                            isGroupInvite: req.isGroupInvite,
                                          ),
                                      successMessage:
                                          _l10n?.peopleJoinedGroup ??
                                          'Joined group.',
                                    ),
                              icon: const Icon(LucideIcons.check, size: 14),
                              label: Text(
                                _l10n?.peopleJoinGroup ?? 'Join Group',
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF4F46E5),
                                foregroundColor: Colors.white,
                                elevation: 0,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 11,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(9),
                                ),
                                textStyle: const TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          OutlinedButton.icon(
                            onPressed: isBusy
                                ? null
                                : () => _runBusyAction(
                                    'req_reject_${req.id}',
                                    () => ref
                                        .read(peopleMutationProvider)
                                        .respondToRequest(
                                          requestId: req.id,
                                          action: 'reject',
                                          groupId: req.groupId,
                                          isGroupInvite: req.isGroupInvite,
                                        ),
                                    successMessage:
                                        _l10n?.peopleInvitationDeclined ??
                                        'Invitation declined.',
                                  ),
                            icon: const Icon(LucideIcons.x, size: 14),
                            label: Text(_l10n?.peopleDecline ?? 'Decline'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: const Color(0xFFDC2626),
                              side: const BorderSide(color: Color(0xFFFECACA)),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 11,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(9),
                              ),
                              textStyle: const TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w700,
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
            const SizedBox(height: 22),
          ],
          Row(
            children: [
              const Icon(LucideIcons.users, size: 15, color: Color(0xFF334155)),
              const SizedBox(width: 7),
              Expanded(
                child: Text(
                  _l10n?.peopleContactConnectionsCount(
                        contactRequests.length,
                      ) ??
                      'Contact Connections (${contactRequests.length})',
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
          if (state.status == PeopleDataStatus.loading && allRequests.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 48),
              child: Center(
                child: CircularProgressIndicator(color: _primaryGreen),
              ),
            )
          else if (state.status == PeopleDataStatus.error &&
              allRequests.isEmpty)
            _buildInlineErrorState(
              state.errorMessage ??
                  _l10n?.peopleUnableLoadRequests ??
                  'Unable to load incoming requests.',
              onRetry: () =>
                  ref.read(peopleIncomingRequestsProvider.notifier).refresh(),
            )
          else if (contactRequests.isEmpty && groupInvites.isEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 44),
              decoration: BoxDecoration(
                color: reqTheme.isDark
                    ? reqTheme.secondarySurface
                    : const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: reqTheme.border),
              ),
              child: Column(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: reqTheme.isDark
                          ? reqTheme.cardSurface
                          : const Color(0xFFE2E8F0),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      LucideIcons.userPlus,
                      size: 20,
                      color: reqTheme.secondaryText,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    _l10n?.peopleNoPendingRequests ??
                        'No Pending Contact Requests',
                    style: TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w800,
                      color: reqTheme.primaryText,
                    ),
                  ),
                  const SizedBox(height: 6),
                  SizedBox(
                    width: 430,
                    child: Text(
                      _l10n?.peopleNoPendingRequestsDesc ??
                          'When someone adds your @bnxmail.com address to their directory, you can accept or decline their connection request here.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12,
                        color: reqTheme.secondaryText,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            )
          else if (contactRequests.isNotEmpty)
            Column(
              children: contactRequests.map((req) {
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
                  child: isMobile
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 18,
                                  backgroundColor: const Color(0xFF1E293B),
                                  child: Text(
                                    req.senderName.isEmpty
                                        ? '?'
                                        : req.senderName[0].toUpperCase(),
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        req.senderName,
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
                              ],
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Expanded(
                                  child: ElevatedButton.icon(
                                    onPressed: isBusy
                                        ? null
                                        : () => _runBusyAction(
                                            'req_accept_${req.id}',
                                            () => ref
                                                .read(peopleMutationProvider)
                                                .respondToRequest(
                                                  requestId: req.id,
                                                  action: 'accept',
                                                  groupId: req.groupId,
                                                  isGroupInvite:
                                                      req.isGroupInvite,
                                                ),
                                            successMessage:
                                                _l10n?.peopleRequestAccepted ??
                                                'Request accepted.',
                                          ),
                                    icon: const Icon(
                                      LucideIcons.check,
                                      size: 14,
                                    ),
                                    label: Text(
                                      _l10n?.peopleAccept ?? 'Accept',
                                    ),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFF16A34A),
                                      foregroundColor: Colors.white,
                                      elevation: 0,
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 11,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(9),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: OutlinedButton.icon(
                                    onPressed: isBusy
                                        ? null
                                        : () => _runBusyAction(
                                            'req_reject_${req.id}',
                                            () => ref
                                                .read(peopleMutationProvider)
                                                .respondToRequest(
                                                  requestId: req.id,
                                                  action: 'reject',
                                                  groupId: req.groupId,
                                                  isGroupInvite:
                                                      req.isGroupInvite,
                                                ),
                                            successMessage:
                                                _l10n?.peopleRequestDeclined ??
                                                'Request declined.',
                                          ),
                                    icon: const Icon(LucideIcons.x, size: 14),
                                    label: Text(
                                      _l10n?.peopleDecline ?? 'Decline',
                                    ),
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: const Color(0xFFDC2626),
                                      side: const BorderSide(
                                        color: Color(0xFFFECACA),
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 11,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(9),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        )
                      : Row(
                          children: [
                            CircleAvatar(
                              radius: 18,
                              backgroundColor: const Color(0xFF1E293B),
                              child: Text(
                                req.senderName.isEmpty
                                    ? '?'
                                    : req.senderName[0].toUpperCase(),
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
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
                                            groupId: req.groupId,
                                            isGroupInvite: req.isGroupInvite,
                                          ),
                                      successMessage:
                                          _l10n?.peopleRequestDeclined ??
                                          'Request declined.',
                                    ),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: const Color(0xFFDC2626),
                                side: const BorderSide(
                                  color: Color(0xFFFECACA),
                                ),
                              ),
                              child: Text(_l10n?.peopleDecline ?? 'Decline'),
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
                                            groupId: req.groupId,
                                            isGroupInvite: req.isGroupInvite,
                                          ),
                                      successMessage:
                                          _l10n?.peopleRequestAccepted ??
                                          'Request accepted.',
                                    ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: _primaryGreen,
                                foregroundColor: Colors.white,
                                elevation: 0,
                              ),
                              child: Text(_l10n?.peopleAccept ?? 'Accept'),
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
      if (_ledgerFilter == 'Sent / Lent' && !tx.isOutflowOrLent) return false;
      if (_ledgerFilter == 'Received / Borrowed' && tx.isOutflowOrLent) {
        return false;
      }
      if (query.isEmpty) return true;
      return (tx.personName ?? '').toLowerCase().contains(query) ||
          (tx.notes ?? '').toLowerCase().contains(query) ||
          tx.type.toLowerCase().contains(query);
    }).toList()
      ..sort((a, b) {
        if (_ledgerSort == 'High → Low') {
          return b.amountPaise.compareTo(a.amountPaise);
        }
        if (_ledgerSort == 'Low → High') {
          return a.amountPaise.compareTo(b.amountPaise);
        }
        return 0;
      });

    return _buildTableCard(
      columns: [
        _TableColumnSpec(
          _l10n?.peopleColExecutionDate ?? 'EXECUTION DATE',
          flex: 2,
          showFilter: false,
        ),
        _TableColumnSpec(
          _l10n?.peopleColNetworkContact ?? 'NETWORK CONTACT',
          flex: 2,
          showFilter: false,
        ),
        _TableColumnSpec(
          _l10n?.peopleColActivityDesc ?? 'ACTIVITY DESCRIPTION',
          flex: 3,
          showFilter: false,
        ),
        _TableColumnSpec(
          _l10n?.peopleColClassification ?? 'CLASSIFICATION',
          flex: 2,
          filterOptions: const ['All', 'Sent / Lent', 'Received / Borrowed'],
          selectedFilter: _ledgerFilter,
          onFilterSelected: (val) => setState(() => _ledgerFilter = val),
        ),
        _TableColumnSpec(
          _l10n?.peopleColLedgerFlow ?? 'LEDGER FLOW',
          flex: 2,
          alignEnd: true,
          filterOptions: const ['Default', 'High → Low', 'Low → High'],
          selectedFilter: _ledgerSort,
          onFilterSelected: (val) => setState(() => _ledgerSort = val),
        ),
      ],
      stateStatus: state.status,
      errorMessage: state.errorMessage,
      onRetry: () => ref.read(peopleTransactionsProvider.notifier).refresh(),
      emptyMessage:
          _l10n?.peopleNoP2pActivities ?? 'No logged P2P activities found.',
      isEmpty: filtered.isEmpty,
      rows: filtered.map((tx) {
        final isLent = tx.isOutflowOrLent;
        final isBorrowed = !isLent;
        final amountText =
            '${isLent ? '+' : '-'}${MoneyAmount.formatRupees(tx.amountPaise, withSpace: false)}';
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
                      color: isBorrowed
                          ? const Color(0xFFFEE2E2)
                          : const Color(0xFFDCFCE7),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      tx.type.toUpperCase(),
                      style: TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                        color: isBorrowed
                            ? const Color(0xFFDC2626)
                            : const Color(0xFF166534),
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: Align(
                  alignment: Alignment.centerRight,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerRight,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          amountText,
                          style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color: isBorrowed
                            ? const Color(0xFFDC2626)
                            : _primaryGreen,
                      ),
                    ),
                    const SizedBox(width: 6),
                    IconButton(
                      tooltip:
                          _l10n?.peopleDeleteTransactionTooltip ??
                          'Delete transaction',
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
                        successMessage:
                            _l10n?.peopleTransactionDeleted ??
                            'Transaction deleted.',
                      ),
                    ),
                      ],
                    ),
                  ),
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
      if (_reminderFilter == 'Pending' && r.isCompleted) return false;
      if (_reminderFilter == 'Completed' && !r.isCompleted) return false;
      if (query.isEmpty) return true;
      return (r.personName ?? '').toLowerCase().contains(query) ||
          (r.note ?? '').toLowerCase().contains(query);
    }).toList()
      ..sort((a, b) {
        if (_reminderSort == 'High → Low') {
          return (b.amountPaise ?? 0).compareTo(a.amountPaise ?? 0);
        }
        if (_reminderSort == 'Low → High') {
          return (a.amountPaise ?? 0).compareTo(b.amountPaise ?? 0);
        }
        return 0;
      });

    return _buildTableCard(
      minTableWidth: 520.0,
      columns: [
        _TableColumnSpec(
          _l10n?.peopleColDueDate ?? 'DUE DATE',
          flex: 2,
          filterOptions: const ['All', 'Pending', 'Completed'],
          selectedFilter: _reminderFilter,
          onFilterSelected: (val) => setState(() => _reminderFilter = val),
        ),
        _TableColumnSpec(
          _l10n?.peopleColContact ?? 'CONTACT',
          flex: 2,
          showFilter: false,
        ),
        _TableColumnSpec(
          _l10n?.peopleColMemo ?? 'MEMO',
          flex: 2,
          showFilter: false,
        ),
        _TableColumnSpec(
          'AMOUNT',
          flex: 2,
          alignEnd: true,
          filterOptions: const ['Default', 'High → Low', 'Low → High'],
          selectedFilter: _reminderSort,
          onFilterSelected: (val) => setState(() => _reminderSort = val),
        ),
        const _TableColumnSpec('', flex: 3, alignEnd: true, showFilter: false),
      ],
      stateStatus: state.status,
      errorMessage: state.errorMessage,
      onRetry: () => ref.read(peopleRemindersProvider.notifier).refresh(),
      emptyMessage:
          _l10n?.peopleZeroPendingAlerts ?? 'Zero pending alerts scheduled.',
      isEmpty: filtered.isEmpty,
      rows: filtered.map((rem) {
        final capText = rem.amountPaise == null
            ? '-'
            : MoneyAmount.formatRupees(rem.amountPaise!, withSpace: false);
        final formattedDate = _formatAlertDate(rem.dueDate);
        final dateColor = rem.isCompleted
            ? const Color(0xFF059669)
            : const Color(0xFFDC2626);
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            children: [
              Expanded(
                flex: 2,
                child: Row(
                  children: [
                    Icon(
                      LucideIcons.calendar,
                      size: 13,
                      color: dateColor,
                    ),
                    const SizedBox(width: 5),
                    Flexible(
                      child: Text(
                        formattedDate,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: dateColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                flex: 2,
                child: Text(
                  rem.personName ??
                      (rem.personId != null ? 'Contact #${rem.personId}' : '-'),
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.of(context).primaryText,
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: Text(
                  rem.note ?? '-',
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.of(context).secondaryText,
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    capText,
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w800,
                      color: AppColors.of(context).primaryText,
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: 3,
                child: Align(
                  alignment: Alignment.centerRight,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerRight,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                    Material(
                      color: const Color(0xFFECFDF5),
                      borderRadius: BorderRadius.circular(8),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(8),
                        onTap: () => _runBusyAction(
                          'send_rem_${rem.id}',
                          () => ref.read(peopleMutationProvider).updateReminder(
                            reminderId: rem.id,
                            status: 'sent',
                          ),
                          successMessage:
                              _l10n?.peopleAlertSent ?? 'Repayment alert sent.',
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          child: Text(
                            _l10n?.peopleSend ?? 'Send',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF059669),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 4),
                    IconButton(
                      tooltip:
                          _l10n?.peopleDeleteReminderTooltip ??
                          'Delete reminder',
                      visualDensity: VisualDensity.compact,
                      constraints: const BoxConstraints(
                        minWidth: 28,
                        minHeight: 28,
                      ),
                      padding: const EdgeInsets.all(4),
                      style: IconButton.styleFrom(
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      icon: const Icon(
                        LucideIcons.trash2,
                        size: 15,
                        color: Color(0xFF94A3B8),
                      ),
                      onPressed: () => _runBusyAction(
                        'del_rem_${rem.id}',
                        () => ref
                            .read(peopleMutationProvider)
                            .deleteReminder(rem.id),
                        successMessage:
                            _l10n?.peopleReminderRemoved ?? 'Reminder removed.',
                      ),
                    ),
                    const SizedBox(width: 2),
                    IconButton(
                      tooltip: rem.isCompleted
                          ? (_l10n?.peopleMarkPending ?? 'Mark pending')
                          : (_l10n?.peopleMarkCompleted ?? 'Mark completed'),
                      visualDensity: VisualDensity.compact,
                      constraints: const BoxConstraints(
                        minWidth: 28,
                        minHeight: 28,
                      ),
                      padding: const EdgeInsets.all(4),
                      style: IconButton.styleFrom(
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      icon: Icon(
                        rem.isCompleted
                            ? Icons.check_circle_rounded
                            : Icons.check_circle_outline_rounded,
                        size: 17,
                        color: const Color(0xFF10B981),
                      ),
                      onPressed: () => _runBusyAction(
                        'done_rem_${rem.id}',
                        () => ref.read(peopleMutationProvider).updateReminder(
                          reminderId: rem.id,
                          status: rem.isCompleted ? 'pending' : 'completed',
                        ),
                        successMessage: rem.isCompleted
                            ? (_l10n?.peopleAlertMarkedPending ??
                                'Alert marked pending.')
                            : (_l10n?.peopleAlertMarkedCompleted ??
                                'Alert marked completed.'),
                      ),
                    ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  String _formatAlertDate(String? raw) {
    if (raw == null || raw.trim().isEmpty) return '-';
    final trimmed = raw.trim();
    final parsed = DateTime.tryParse(trimmed);
    if (parsed != null) {
      final d = parsed.day.toString().padLeft(2, '0');
      final m = parsed.month.toString().padLeft(2, '0');
      final y = parsed.year.toString();
      return '$d/$m/$y';
    }
    final datePart = trimmed.split('T').first;
    final parts = datePart.split('-');
    if (parts.length == 3 && parts[0].length == 4) {
      return '${parts[2].padLeft(2, '0')}/${parts[1].padLeft(2, '0')}/${parts[0]}';
    }
    return trimmed;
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
    double minTableWidth = 740.0,
  }) {
    final tableTheme = AppColors.of(context);
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: tableTheme.isDark ? tableTheme.cardSurface : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: tableTheme.border),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final tableWidth = constraints.maxWidth < minTableWidth
              ? minTableWidth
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
                                  style: TextStyle(
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w700,
                                    color: tableTheme.secondaryText,
                                    letterSpacing: 0.4,
                                  ),
                                ),
                              ),
                              if (col.showFilter && col.title.isNotEmpty) ...[
                                const SizedBox(width: 6),
                                if (col.filterOptions.isNotEmpty &&
                                    col.onFilterSelected != null)
                                  PopupMenuButton<String>(
                                    tooltip:
                                        _l10n?.peopleFilterColumnTooltip(
                                          col.title,
                                        ) ??
                                        'Filter ${col.title}',
                                    padding: EdgeInsets.zero,
                                    color: tableTheme.isDark
                                        ? tableTheme.cardSurface
                                        : Colors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    onSelected: col.onFilterSelected,
                                    itemBuilder: (_) => col.filterOptions
                                        .map(
                                          (opt) => PopupMenuItem<String>(
                                            value: opt,
                                            height: 36,
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Icon(
                                                  col.selectedFilter == opt
                                                      ? LucideIcons.check
                                                      : null,
                                                  size: 14,
                                                  color: _primaryGreen,
                                                ),
                                                const SizedBox(width: 8),
                                                Text(
                                                  _localizedFilterOption(opt),
                                                  style: TextStyle(
                                                    fontSize: 12.5,
                                                    fontWeight:
                                                        col.selectedFilter ==
                                                            opt
                                                        ? FontWeight.w700
                                                        : FontWeight.w500,
                                                    color:
                                                        col.selectedFilter ==
                                                            opt
                                                        ? _primaryGreen
                                                        : const Color(
                                                            0xFF0F172A,
                                                          ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        )
                                        .toList(),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 5,
                                        vertical: 2,
                                      ),
                                      decoration: BoxDecoration(
                                        color: col.isFilterActive
                                            ? _softGreenBg
                                            : null,
                                        borderRadius: BorderRadius.circular(5),
                                        border: Border.all(
                                          color: col.isFilterActive
                                              ? _softGreenBorder
                                              : const Color(0xFFE2E8F0),
                                        ),
                                      ),
                                      child: Icon(
                                        LucideIcons.filter,
                                        size: 10,
                                        color: col.isFilterActive
                                            ? _primaryGreen
                                            : const Color(0xFF94A3B8),
                                      ),
                                    ),
                                  )
                                else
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
                        errorMessage ??
                            _l10n?.peopleFailedLoadRecords ??
                            'Failed to load records.',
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

  Future<void> _openContactDetailDialog(PeopleContact contact) async {
    await showDialog<void>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.35),
      builder: (_) => BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
        child: ContactDetailDialog(contact: contact),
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
      padding: EdgeInsets.fromLTRB(
        isMobile ? 16 : 24,
        isMobile ? 16 : 24,
        isMobile ? 16 : 24,
        isMobile
            ? math.max(20.0, MediaQuery.paddingOf(context).bottom + 12.0)
            : 24.0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              OutlinedButton.icon(
                onPressed: () => setState(() => _selectedContact = null),
                icon: const Icon(LucideIcons.arrowLeft, size: 15),
                label: Text(_l10n?.peopleBackToPeople ?? 'Back to People'),
              ),
              const Spacer(),
              OutlinedButton.icon(
                onPressed: () => _openAddContactDialog(existing: contact),
                icon: const Icon(LucideIcons.pencil, size: 14),
                label: Text(_l10n?.actionEdit ?? 'Edit'),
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
                    },
                    successMessage:
                        _l10n?.peopleContactDeleted ?? 'Contact deleted.'),
                icon: const Icon(LucideIcons.trash2, size: 14),
                label: Text(_l10n?.actionDelete ?? 'Delete'),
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
                    Text(
                      _l10n?.peopleNetBalanceUpper ?? 'NET BALANCE',
                      style: const TextStyle(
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
                label: Text(_l10n?.peopleLogTransaction ?? 'Log Transaction'),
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
                label: Text(
                  _l10n?.peopleScheduleReminder ?? 'Schedule Reminder',
                ),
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
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 36),
                    child: Center(
                      child: Text(
                        _l10n?.peopleNoContactTransactions ??
                            'No transactions recorded for this contact yet.',
                        style: const TextStyle(color: Color(0xFF64748B)),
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
                              successMessage:
                                  _l10n?.peopleTransactionDeleted ??
                                  'Transaction deleted.',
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
      padding: EdgeInsets.fromLTRB(
        isMobile ? 16 : 24,
        isMobile ? 16 : 24,
        isMobile ? 16 : 24,
        isMobile
            ? math.max(20.0, MediaQuery.paddingOf(context).bottom + 12.0)
            : 24.0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: double.infinity,
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8,
              runSpacing: 8,
              children: [
                OutlinedButton.icon(
                  onPressed: () => setState(() => _selectedGroup = null),
                  icon: const Icon(LucideIcons.arrowLeft, size: 15),
                  label: Text(_l10n?.peopleBackToGroups ?? 'Back to Groups'),
                ),
                OutlinedButton.icon(
                  onPressed: () =>
                      _runBusyAction('del_group_${group.id}', () async {
                        await ref
                            .read(peopleMutationProvider)
                            .deleteGroup(group.id);
                        if (mounted) {
                          setState(() => _selectedGroup = null);
                        }
                      },
                      successMessage:
                          _l10n?.peopleGroupDeleted ?? 'Group deleted.'),
                  icon: const Icon(LucideIcons.trash2, size: 14),
                  label: Text(_l10n?.peopleDeleteGroup ?? 'Delete Group'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFFDC2626),
                  ),
                ),
              ],
            ),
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
              return GroupLedgerView(
                group: detail,
                isMobile: isMobile,
                onBack: () => setState(() => _selectedGroup = null),
                onInviteMember: () => _openInviteMemberDialog(detail),
                onRecordEntry: () => _openGroupTxDialog(detail),
                onRemoveMember: (m) => _runBusyAction(
                  'rm_member_${m.id}',
                  () => ref
                      .read(peopleMutationProvider)
                      .removeGroupMember(
                        groupId: detail.id,
                        memberId: m.id,
                      ),
                  successMessage:
                      _l10n?.peopleMemberRemoved ?? 'Member removed.',
                ),
                onDeleteTransaction: (tx) => _runBusyAction(
                  'del_gtx_${tx.id}',
                  () => ref
                      .read(peopleMutationProvider)
                      .deleteGroupTransaction(
                        groupId: detail.id,
                        transactionId: tx.id,
                      ),
                  successMessage:
                      _l10n?.peopleGroupTxDeleted ??
                      'Group transaction deleted.',
                ),
                onSavePrivateNote: (m, amount, notes) => _runBusyAction(
                  'note_${m.id}',
                  () => ref
                      .read(peopleMutationProvider)
                      .saveMemberNote(
                        groupId: detail.id,
                        memberId: m.id,
                        amount: amount,
                        notes: notes,
                      ),
                  successMessage:
                      _l10n?.peoplePrivateNoteSaved ??
                      'Private note saved (only visible to you).',
                ),
                onDeletePrivateNote: (m) => _runBusyAction(
                  'del_note_${m.id}',
                  () => ref
                      .read(peopleMutationProvider)
                      .deleteMemberNote(
                        groupId: detail.id,
                        memberId: m.id,
                      ),
                  successMessage:
                      _l10n?.peoplePrivateNoteDeleted ??
                      'Private note deleted.',
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Future<void> _openInviteMemberDialog(FinancialGroup group) async {
    final navigator = Navigator.of(context, rootNavigator: true);
    final route = DialogRoute<Map<String, String>>(
      context: context,
      builder: (_) => const InvitePartnerGroupDialog(),
    );
    final result = await navigator.push(route);
    await route.completed;
    final email = result?['email'] ?? '';
    if (!mounted || email.isEmpty) return;
    await _runBusyAction(
      'invite_${group.id}',
      () => ref
          .read(peopleMutationProvider)
          .inviteGroupMember(
            groupId: group.id,
            bnxmail: email,
            name: result?['name'],
            role: result?['role'],
          ),
      successMessage:
          _l10n?.peopleInvitationSentTo(email) ?? 'Invitation sent to $email.',
    );
  }

  Future<void> _openGroupTxDialog(FinancialGroup group) async {
    final accountKey = ref
        .read(transactionAccountContextProvider)
        .userAccountKey;
    final navigator = Navigator.of(context, rootNavigator: true);
    final route = DialogRoute<bool>(
      context: context,
      builder: (_) => RecordGroupTransactionDialog(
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
        _l10n?.peopleGroupTxAdded ?? 'Group transaction added.',
        type: SnackType.success,
      );
    }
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
      child: Column(
        children: [
          const Icon(LucideIcons.shieldAlert, size: 28, color: _primaryGreen),
          const SizedBox(height: 12),
          Text(
            _l10n?.incomeSelectAccountTitle ?? 'Select an account',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xFF0F172A),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            _l10n?.peopleSelectAccountBody ??
                'Choose an active account in the top bar to load People Network contacts, groups, requests, and ledger records.',
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12.5, color: Color(0xFF64748B)),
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
            label: Text(_l10n?.actionRetry ?? 'Retry'),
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
  final bool showFilter;
  final List<String> filterOptions;
  final String? selectedFilter;
  final ValueChanged<String>? onFilterSelected;

  const _TableColumnSpec(
    this.title, {
    this.flex = 1,
    this.alignEnd = false,
    this.showFilter = true,
    this.filterOptions = const [],
    this.selectedFilter,
    this.onFilterSelected,
  });

  bool get isFilterActive =>
      selectedFilter != null &&
      selectedFilter != 'All' &&
      selectedFilter != 'Default';
}

extension on _PeoplePageState {
  Future<void> _openEditContactDialog(PeopleContact contact) async {
    final accountKey = ref
        .read(transactionAccountContextProvider)
        .userAccountKey;
    final navigator = Navigator.of(context, rootNavigator: true);
    final route = DialogRoute<bool>(
      context: context,
      builder: (_) => _EditContactProfileDialog(
        contact: contact,
        accountKey: accountKey,
        ref: ref,
      ),
    );
    final updated = await navigator.push(route);
    await route.completed;
    if (updated == true && mounted) {
      AppSnackbar.show(
        context,
        _l10n?.peopleContactProfileUpdated ?? 'Contact profile updated.',
        type: SnackType.success,
      );
    }
  }
}

class _EditContactProfileDialog extends StatefulWidget {
  const _EditContactProfileDialog({
    required this.contact,
    required this.accountKey,
    required this.ref,
  });

  final PeopleContact contact;
  final String? accountKey;
  final WidgetRef ref;

  @override
  State<_EditContactProfileDialog> createState() =>
      _EditContactProfileDialogState();
}

class _EditContactProfileDialogState extends State<_EditContactProfileDialog> {
  AppLocalizations? get _l10n =>
      Localizations.of<AppLocalizations>(context, AppLocalizations);

  String _localizedRole(String role) {
    final l = _l10n;
    if (l == null) return role;
    return switch (role) {
      'Friend' => l.peopleRoleFriend,
      'Family' => l.peopleRoleFamily,
      'Colleague' => l.peopleRoleColleague,
      'Business Partner' => l.peopleRoleBusinessPartner,
      'Others (Custom)' => l.peopleRoleOthersCustom,
      _ => role,
    };
  }

  static const List<String> _roles = [
    'Friend',
    'Family',
    'Colleague',
    'Business Partner',
    'Others (Custom)',
  ];

  late final TextEditingController _nameCtrl;
  late final TextEditingController _companyCtrl;
  late final TextEditingController _phoneCtrl;
  late final TextEditingController _emailCtrl;
  late String _role;
  String? _err;
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.contact.name);
    _companyCtrl = TextEditingController(text: widget.contact.company ?? '');
    _phoneCtrl = TextEditingController(text: widget.contact.phone ?? '');
    _emailCtrl = TextEditingController(text: widget.contact.displayEmail);
    final rawRole = (widget.contact.classification ?? '').trim();
    _role = _roles.firstWhere(
      (r) => r.toLowerCase() == rawRole.toLowerCase(),
      orElse: () => 'Friend',
    );
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _companyCtrl.dispose();
    _phoneCtrl.dispose();
    _emailCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final name = _nameCtrl.text.trim();
    final phone = _phoneCtrl.text.trim();
    final email = _emailCtrl.text.trim();
    if (name.isEmpty) {
      setState(
        () => _err =
            _l10n?.peopleErrNameRequired ?? 'Full Identity Name is required.',
      );
      return;
    }
    if (phone.isEmpty) {
      setState(
        () => _err =
            _l10n?.peopleErrPhoneRequired ?? 'Phone Contact is required.',
      );
      return;
    }
    if (!email.contains('@')) {
      setState(
        () => _err =
            _l10n?.peopleErrEmailBnx ??
            'Valid @bnxmail.com address is required.',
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
          .read(peopleMutationProvider)
          .updatePerson(
            personId: widget.contact.id,
            name: name,
            roleType: _role,
            company: _companyCtrl.text.trim(),
            phone: phone,
            bnxmail: email,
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
        _err =
            _l10n?.peopleContactProfileUpdateFailed ??
            'Failed to update contact profile.';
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
        constraints: BoxConstraints(maxWidth: 480, maxHeight: maxHeight),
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
                          _l10n?.peopleEditContactProfile ??
                              'Edit Contact Profile',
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
                        color: Color(0xFFDC2626),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                  const SizedBox(height: 16),
                  Text(
                    _l10n?.peopleFullIdentityNameRequired ??
                        'Full Identity Name *',
                    style: const TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _nameCtrl,
                    enabled: !_isSubmitting,
                    decoration: _deco(),
                  ),
                  const SizedBox(height: 14),
                  if (twoCol)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: _roleField()),
                        const SizedBox(width: 12),
                        Expanded(child: _companyField()),
                      ],
                    )
                  else ...[
                    _roleField(),
                    const SizedBox(height: 12),
                    _companyField(),
                  ],
                  const SizedBox(height: 14),
                  if (twoCol)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: _phoneField()),
                        const SizedBox(width: 12),
                        Expanded(child: _emailField()),
                      ],
                    )
                  else ...[
                    _phoneField(),
                    const SizedBox(height: 12),
                    _emailField(),
                  ],
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    height: 46,
                    child: ElevatedButton(
                      onPressed: _isSubmitting ? null : _submit,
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
                            ? (_l10n?.actionSaving ?? 'Saving...')
                            : (_l10n?.peopleSaveProfileChanges ??
                                'Save Profile Changes'),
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
    );
  }

  Widget _roleField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _l10n?.peopleNetworkRole ?? 'Network Role',
          style: const TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w700,
            color: Color(0xFF1E293B),
          ),
        ),
        const SizedBox(height: 6),
        DropdownButtonFormField<String>(
          initialValue: _role,
          isExpanded: true,
          decoration: _deco(),
          items: _roles
              .map(
                (r) => DropdownMenuItem(
                  value: r,
                  child: Text(
                    _localizedRole(r),
                    style: const TextStyle(fontSize: 13),
                  ),
                ),
              )
              .toList(),
          onChanged: _isSubmitting
              ? null
              : (v) {
                  if (v != null) setState(() => _role = v);
                },
        ),
      ],
    );
  }

  Widget _companyField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _l10n?.peopleCompanyLabel ?? 'Company Label',
          style: const TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w700,
            color: Color(0xFF1E293B),
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: _companyCtrl,
          enabled: !_isSubmitting,
          decoration: _deco(),
        ),
      ],
    );
  }

  Widget _phoneField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _l10n?.peoplePhoneContactRequired ?? 'Phone Contact *',
          style: const TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w700,
            color: Color(0xFF1E293B),
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: _phoneCtrl,
          enabled: !_isSubmitting,
          keyboardType: TextInputType.phone,
          decoration: _deco(),
        ),
      ],
    );
  }

  Widget _emailField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _l10n?.peopleEmailBnxRequired ?? 'E-Mail Address (bnxmail) *',
          style: const TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w700,
            color: Color(0xFF1E293B),
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: _emailCtrl,
          enabled: !_isSubmitting,
          keyboardType: TextInputType.emailAddress,
          decoration: _deco(),
        ),
        const SizedBox(height: 4),
        Text(
          _l10n?.peopleOnlyBnxAcceptedNote ??
              'Only @bnxmail.com accepted. Request will be sent for approval.',
          style: const TextStyle(fontSize: 10, color: Color(0xFF64748B)),
        ),
      ],
    );
  }

  InputDecoration _deco() {
    return InputDecoration(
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
        borderSide: const BorderSide(color: Color(0xFF14532D), width: 1.3),
      ),
    );
  }
}
