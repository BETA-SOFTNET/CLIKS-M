import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../core/localization/l10n_ext.dart';
import '../../../core/theme/app_colors.dart';
import '../../../widgets/app_ui_kit.dart';
import '../../navigation/shell_layout.dart';
import '../models/planner_models.dart';
import '../models/transaction_models.dart';
import '../providers/planner_providers.dart';
import '../providers/transaction_providers.dart';
import '../widgets/my_plans_section.dart';
import '../widgets/schedule_payment_dialog.dart';

class PlannerPage extends ConsumerStatefulWidget {
  const PlannerPage({super.key});

  @override
  ConsumerState<PlannerPage> createState() => _PlannerPageState();
}

class _PlannerPageState extends ConsumerState<PlannerPage> {
  int _activeTab = 0; // 0: Payment Planner, 1: My Plans
  int _activeFilter = 0; // 0: All, 1: Send, 2: Received
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();
  final Set<int> _busyIds = <int>{};

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _resetForContextSwitch() {
    _searchController.clear();
    setState(() {
      _activeFilter = 0;
      _searchQuery = '';
      _busyIds.clear();
    });
  }

  Future<void> _openScheduleDialog({PlannedPaymentRecord? existing}) async {
    final l10n = context.l10n;
    final accountCtx = ref.read(transactionAccountContextProvider);
    if (!accountCtx.isAccountSelected) {
      AppSnackbar.show(
        context,
        l10n.plannerSelectAccountFirst,
        type: SnackType.warning,
      );
      return;
    }

    final saved = await showDialog<bool>(
      context: context,
      builder: (_) => SchedulePaymentDialog(existingPayment: existing),
    );
    if (saved == true && mounted) {
      AppSnackbar.show(
        context,
        existing == null
            ? l10n.plannerPaymentScheduledSuccess
            : l10n.plannerPaymentUpdatedSuccess,
        type: SnackType.success,
      );
    }
  }

  Future<void> _runBusy(
    int id,
    Future<void> Function() action, {
    String? successMessage,
  }) async {
    final l10n = context.l10n;
    if (_busyIds.contains(id)) return;
    setState(() => _busyIds.add(id));
    try {
      await action();
      if (mounted && successMessage != null) {
        AppSnackbar.show(context, successMessage, type: SnackType.success);
      }
    } on PlannerMutationException catch (e) {
      if (mounted) {
        AppSnackbar.show(context, e.message, type: SnackType.error);
      }
    } catch (_) {
      if (mounted) {
        AppSnackbar.show(
          context,
          l10n.plannerActionFailed,
          type: SnackType.error,
        );
      }
    } finally {
      if (mounted) {
        setState(() => _busyIds.remove(id));
      }
    }
  }

  List<PlannedPaymentRecord> _applyFilter(List<PlannedPaymentRecord> items) {
    final q = _searchQuery.trim().toLowerCase();
    return items.where((s) {
      if (_activeFilter == 1 && s.isReceive) return false;
      if (_activeFilter == 2 && !s.isReceive) return false;
      if (q.isEmpty) return true;
      return s.title.toLowerCase().contains(q) ||
          (s.dueDate ?? '').toLowerCase().contains(q) ||
          s.status.toLowerCase().contains(q);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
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
    final paymentsState = ref.watch(plannedPaymentsProvider);
    final goalsState = ref.watch(financialGoalsProvider);

    final isMobileScreen = MediaQuery.sizeOf(context).width < 800;

    final theme = AppColors.of(context);
    return Scaffold(
      backgroundColor: theme.isDark
          ? theme.background
          : const Color(0xFFF7FAF8),
      floatingActionButton:
          (isMobileScreen && accountCtx.isAccountSelected && _activeTab == 0)
          ? Padding(
              padding: EdgeInsets.only(
                bottom: mobileFloatingNavBarClearance(context),
              ),
              child: FloatingActionButton.extended(
                onPressed: _openScheduleDialog,
                backgroundColor: const Color(0xFF17633D),
                foregroundColor: Colors.white,
                elevation: 3,
                icon: const Icon(LucideIcons.plus, size: 18),
                label: Text(
                  l10n.plannerSchedulePayment,
                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
                ),
              ),
            )
          : null,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth < 800;
          final isCompactMobile = constraints.maxWidth < 560;
          final hPad = isCompactMobile ? 16.0 : 24.0;

          if (!accountCtx.isAccountSelected) {
            return SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.fromLTRB(
                hPad,
                isMobile ? 16 : 20,
                hPad,
                isMobile ? 112 : 32,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildPlannerHeader(isMobile, hasAccount: false),
                  const SizedBox(height: 20),
                  _buildSelectAccountCard(),
                ],
              ),
            );
          }

          final filtered = _applyFilter(paymentsState.items);

          return SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.fromLTRB(
              hPad,
              isMobile ? 14 : 20,
              hPad,
              isMobile ? 112 : 32,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (isCompactMobile) ...[
                  _buildPlannerEngineBanner(
                    isMobile: true,
                    state: paymentsState,
                    goalsCount: goalsState.items.length,
                  ),
                  const SizedBox(height: 12),
                  _buildTopTabToggle(isMobile: true),
                  const SizedBox(height: 12),
                ] else ...[
                  _buildPlannerHeader(false, hasAccount: true),
                  const SizedBox(height: 16),
                  _buildTopTabToggle(isMobile: isMobile),
                  const SizedBox(height: 16),
                  if (_activeTab == 0) ...[
                    _buildDesktopKpiRow(
                      state: paymentsState,
                      isNarrow: isMobile,
                    ),
                    const SizedBox(height: 16),
                  ],
                ],
                if (_activeTab == 0) ...[
                  Container(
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
                        _buildFilterAndSearchBar(isMobile, paymentsState.items),
                        const SizedBox(height: 18),
                        if (paymentsState.status == PlannerDataStatus.loading)
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 64),
                            child: Center(
                              child: CircularProgressIndicator(
                                color: Color(0xFF17633D),
                              ),
                            ),
                          )
                        else if (paymentsState.status ==
                            PlannerDataStatus.error)
                          _buildErrorCard(
                            paymentsState.errorMessage ??
                                l10n.plannerFailedToLoad,
                            onRetry: () => ref
                                .read(plannedPaymentsProvider.notifier)
                                .refresh(),
                          )
                        else if (filtered.isEmpty)
                          _buildEmptyStateCard(isMobile)
                        else
                          _buildSchedulesList(filtered),
                      ],
                    ),
                  ),
                ] else
                  _buildMyPlansTab(goalsState),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildPlannerHeader(bool isMobile, {required bool hasAccount}) {
    final l10n = context.l10n;
    final actionButton = ElevatedButton.icon(
      onPressed: hasAccount ? () => _openScheduleDialog() : null,
      icon: const Icon(LucideIcons.plus, size: 15),
      label: Text(
        l10n.plannerSchedulePayment,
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
      return SizedBox(width: double.infinity, child: actionButton);
    }

    final titleSection = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: const Color(0xFF17633D),
            borderRadius: BorderRadius.circular(11),
          ),
          child: const Icon(
            LucideIcons.calendar,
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
                l10n.navPlanner,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: AppColors.of(context).isDark
                      ? AppColors.of(context).primaryText
                      : const Color(0xFF07543D),
                  letterSpacing: -0.3,
                  height: 1.15,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                l10n.plannerSubtitle,
                style: TextStyle(
                  fontSize: 12.5,
                  color: AppColors.of(context).secondaryText,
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
        actionButton,
      ],
    );
  }

  Widget _buildTopTabToggle({required bool isMobile}) {
    final l10n = context.l10n;
    final theme = AppColors.of(context);
    return Container(
      width: isMobile ? double.infinity : null,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: theme.isDark ? theme.cardSurface : Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: theme.border),
      ),
      child: Row(
        mainAxisSize: isMobile ? MainAxisSize.max : MainAxisSize.min,
        children: [
          if (isMobile)
            Expanded(
              child: _buildTopTabItem(
                label: l10n.plannerTabPaymentPlanner,
                selected: _activeTab == 0,
                onTap: () => setState(() => _activeTab = 0),
              ),
            )
          else
            _buildTopTabItem(
              label: l10n.plannerTabPaymentPlanner,
              selected: _activeTab == 0,
              onTap: () => setState(() => _activeTab = 0),
            ),
          const SizedBox(width: 4),
          if (isMobile)
            Expanded(
              child: _buildTopTabItem(
                label: l10n.plannerTabMyPlans,
                selected: _activeTab == 1,
                onTap: () => setState(() => _activeTab = 1),
              ),
            )
          else
            _buildTopTabItem(
              label: l10n.plannerTabMyPlans,
              selected: _activeTab == 1,
              onTap: () => setState(() => _activeTab = 1),
            ),
        ],
      ),
    );
  }

  Widget _buildTopTabItem({
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFF17633D) : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 12,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
            color: selected
                ? Colors.white
                : AppColors.of(context).secondaryText,
          ),
        ),
      ),
    );
  }

  Widget _buildDesktopKpiRow({
    required PlannerListState<PlannedPaymentRecord> state,
    required bool isNarrow,
  }) {
    final l10n = context.l10n;
    final isLoading = state.status == PlannerDataStatus.loading;
    final hasError = state.status == PlannerDataStatus.error;
    final items = state.items;

    final totalScheduled = items.length;
    final sendPaise = items
        .where((s) => !s.isReceive && !s.isCompleted)
        .fold<int>(0, (sum, s) => sum + s.amountPaise);
    final receivePaise = items
        .where((s) => s.isReceive && !s.isCompleted)
        .fold<int>(0, (sum, s) => sum + s.amountPaise);
    final pendingTasks = items.where((s) => !s.isCompleted).length;

    Widget card({
      required String label,
      required String value,
      required IconData icon,
      required Color iconBg,
      required Color iconColor,
    }) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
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
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF64748B),
                      letterSpacing: 0.4,
                    ),
                  ),
                  const SizedBox(height: 6),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(
                      value,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: iconBg,
                borderRadius: BorderRadius.circular(11),
              ),
              child: Icon(icon, size: 18, color: iconColor),
            ),
          ],
        ),
      );
    }

    final c1 = card(
      label: l10n.plannerTotalScheduledUpper,
      value: isLoading ? '...' : hasError ? '-' : '$totalScheduled',
      icon: LucideIcons.calendar,
      iconBg: const Color(0xFFDCFCE7),
      iconColor: const Color(0xFF16A34A),
    );
    final c2 = card(
      label: l10n.plannerTotalSendedUpper,
      value: isLoading
          ? '...'
          : hasError
          ? '-'
          : MoneyAmount.formatRupees(sendPaise, withSpace: false),
      icon: LucideIcons.arrowUpRight,
      iconBg: const Color(0xFFFEE2E2),
      iconColor: const Color(0xFFDC2626),
    );
    final c3 = card(
      label: l10n.plannerTotalReceivedUpper,
      value: isLoading
          ? '...'
          : hasError
          ? '-'
          : MoneyAmount.formatRupees(receivePaise, withSpace: false),
      icon: LucideIcons.arrowDownLeft,
      iconBg: const Color(0xFFDCFCE7),
      iconColor: const Color(0xFF16A34A),
    );
    final c4 = card(
      label: l10n.plannerPendingTaskUpper,
      value: isLoading ? '...' : hasError ? '-' : '$pendingTasks',
      icon: LucideIcons.clock,
      iconBg: const Color(0xFFFEF3C7),
      iconColor: const Color(0xFFD97706),
    );

    if (isNarrow) {
      return Column(
        children: [
          Row(
            children: [
              Expanded(child: c1),
              const SizedBox(width: 12),
              Expanded(child: c2),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: c3),
              const SizedBox(width: 12),
              Expanded(child: c4),
            ],
          ),
        ],
      );
    }

    return Row(
      children: [
        Expanded(child: c1),
        const SizedBox(width: 14),
        Expanded(child: c2),
        const SizedBox(width: 14),
        Expanded(child: c3),
        const SizedBox(width: 14),
        Expanded(child: c4),
      ],
    );
  }

  Widget _buildPlannerEngineBanner({
    required bool isMobile,
    required PlannerListState<PlannedPaymentRecord> state,
    required int goalsCount,
  }) {
    final l10n = context.l10n;
    final isLoading = state.status == PlannerDataStatus.loading;
    final hasError = state.status == PlannerDataStatus.error;
    final items = state.items;

    final totalScheduled = items.length;
    final sendPaise = items
        .where((s) => !s.isReceive && !s.isCompleted)
        .fold<int>(0, (sum, s) => sum + s.amountPaise);
    final receivePaise = items
        .where((s) => s.isReceive && !s.isCompleted)
        .fold<int>(0, (sum, s) => sum + s.amountPaise);

    final tiles = [
      (
        label: l10n.plannerTotalScheduled,
        value: isLoading
            ? '...'
            : hasError
            ? '-'
            : l10n.plannerNPlans(totalScheduled),
        icon: LucideIcons.calendar,
      ),
      (
        label: l10n.plannerTotalSended,
        value: isLoading
            ? '...'
            : hasError
            ? '-'
            : MoneyAmount.formatRupees(sendPaise, withSpace: false),
        icon: LucideIcons.arrowUpRight,
      ),
      (
        label: l10n.plannerTotalReceived,
        value: isLoading
            ? '...'
            : hasError
            ? '-'
            : MoneyAmount.formatRupees(receivePaise, withSpace: false),
        icon: LucideIcons.arrowDownLeft,
      ),
      (
        label: l10n.plannerPendingTask,
        value: l10n.plannerNActive(goalsCount),
        icon: LucideIcons.repeat,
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
                    LucideIcons.calendar,
                    size: 13,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.plannerBannerUpper,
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
                        l10n.plannerAutoScheduleUpper,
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

  Widget _buildKpiSummaryGrid(
    double availableWidth,
    PlannerListState<PlannedPaymentRecord> state,
  ) {
    final isLoading = state.status == PlannerDataStatus.loading;
    final hasError = state.status == PlannerDataStatus.error;
    final items = state.items;

    final totalScheduled = items.length;
    final sendPaise = items
        .where((s) => !s.isReceive && !s.isCompleted)
        .fold<int>(0, (sum, s) => sum + s.amountPaise);
    final receivePaise = items
        .where((s) => s.isReceive && !s.isCompleted)
        .fold<int>(0, (sum, s) => sum + s.amountPaise);
    final pendingCount = items.where((s) => !s.isCompleted).length;

    final stats = <(String, String, IconData, Color, Color)>[
      (
        'TOTAL SCHEDULED',
        isLoading
            ? '...'
            : hasError
            ? '-'
            : '$totalScheduled',
        LucideIcons.calendar,
        const Color(0xFF17633D),
        const Color(0xFFE8F7EE),
      ),
      (
        'TOTAL SENDED',
        isLoading
            ? '...'
            : hasError
            ? '-'
            : MoneyAmount.formatRupees(sendPaise, withSpace: false),
        LucideIcons.arrowUpRight,
        const Color(0xFFEF4444),
        const Color(0xFFFEECEE),
      ),
      (
        'TOTAL RECEIVED',
        isLoading
            ? '...'
            : hasError
            ? '-'
            : MoneyAmount.formatRupees(receivePaise, withSpace: false),
        LucideIcons.arrowDownRight,
        const Color(0xFF16A34A),
        const Color(0xFFDCFCE7),
      ),
      (
        'PENDING TASK',
        isLoading
            ? '...'
            : hasError
            ? '-'
            : '$pendingCount',
        LucideIcons.clock,
        const Color(0xFFD97706),
        const Color(0xFFFEF3C7),
      ),
    ];

    final columns = availableWidth >= 960
        ? 4
        : availableWidth >= 500
        ? 2
        : 1;
    final cardWidth = (availableWidth - (columns - 1) * 14) / columns;

    final theme = AppColors.of(context);
    return Wrap(
      spacing: 14,
      runSpacing: 12,
      children: stats
          .map(
            (s) => Container(
              width: cardWidth,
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
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.4,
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

  Widget _buildFilterAndSearchBar(
    bool isMobile,
    List<PlannedPaymentRecord> items,
  ) {
    final l10n = context.l10n;
    final allCount = items.length;
    final sendCount = items.where((s) => !s.isReceive).length;
    final receiveCount = items.where((s) => s.isReceive).length;

    final theme = AppColors.of(context);
    final filterStrip = Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: theme.isDark ? theme.secondarySurface : const Color(0xFFF1F6F3),
        borderRadius: BorderRadius.circular(10),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildFilterChip(
              index: 0,
              label: l10n.plannerFilterAll,
              count: allCount,
              icon: LucideIcons.filter,
              iconColor: const Color(0xFF17633D),
              badgeBg: const Color(0xFFE8F7EE),
              badgeText: const Color(0xFF17633D),
            ),
            const SizedBox(width: 4),
            _buildFilterChip(
              index: 1,
              label: l10n.plannerFilterSend,
              count: sendCount,
              icon: LucideIcons.arrowUpRight,
              iconColor: const Color(0xFFEF4444),
              badgeBg: const Color(0xFFFEE2E2),
              badgeText: const Color(0xFFDC2626),
            ),
            const SizedBox(width: 4),
            _buildFilterChip(
              index: 2,
              label: l10n.plannerFilterReceived,
              count: receiveCount,
              icon: LucideIcons.arrowDownRight,
              iconColor: const Color(0xFF16A34A),
              badgeBg: const Color(0xFFDCFCE7),
              badgeText: const Color(0xFF16A34A),
            ),
          ],
        ),
      ),
    );

    final searchBox = SizedBox(
      width: isMobile ? double.infinity : 230,
      height: 38,
      child: TextField(
        controller: _searchController,
        onChanged: (val) => setState(() => _searchQuery = val),
        style: TextStyle(fontSize: 12.5, color: theme.primaryText),
        decoration: InputDecoration(
          hintText: l10n.plannerSearchSchedules,
          hintStyle: TextStyle(fontSize: 12, color: theme.secondaryText),
          prefixIcon: Icon(
            LucideIcons.search,
            size: 15,
            color: theme.secondaryText,
          ),
          filled: true,
          fillColor: theme.isDark ? theme.secondarySurface : Colors.white,
          isDense: true,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 10,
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
    );

    if (isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [filterStrip, const SizedBox(height: 12), searchBox],
      );
    }

    return Row(children: [filterStrip, const Spacer(), searchBox]);
  }

  Widget _buildFilterChip({
    required int index,
    required String label,
    required int count,
    required IconData icon,
    required Color iconColor,
    required Color badgeBg,
    required Color badgeText,
  }) {
    final selected = _activeFilter == index;
    return InkWell(
      onTap: () => setState(() => _activeFilter = index),
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFF17633D) : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 13, color: selected ? Colors.white : iconColor),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: selected
                    ? Colors.white
                    : AppColors.of(context).primaryText,
              ),
            ),
            const SizedBox(width: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
              decoration: BoxDecoration(
                color: selected
                    ? Colors.white.withValues(alpha: 0.22)
                    : badgeBg,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                '$count',
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w700,
                  color: selected ? Colors.white : badgeText,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSchedulesList(List<PlannedPaymentRecord> items) {
    final l10n = context.l10n;
    final isMobile = MediaQuery.sizeOf(context).width < 600;
    return Column(
      children: items.map((item) {
        final isBusy = _busyIds.contains(item.id);
        final color = item.isReceive
            ? const Color(0xFF16A34A)
            : const Color(0xFFEF4444);

        final iconBox = Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(9),
          ),
          child: Icon(
            item.isReceive
                ? LucideIcons.arrowDownRight
                : LucideIcons.arrowUpRight,
            size: 16,
            color: color,
          ),
        );

        final amountText = Text(
          MoneyAmount.formatRupees(item.amountPaise, withSpace: false),
          style: TextStyle(
            fontSize: 14.5,
            fontWeight: FontWeight.w800,
            color: color,
          ),
        );

        final actionButtons = Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              tooltip: item.isCompleted ? l10n.plannerMarkPending : l10n.plannerMarkCompleted,
              visualDensity: VisualDensity.compact,
              onPressed: isBusy
                  ? null
                  : () => _runBusy(
                      item.id,
                      () => ref
                          .read(plannerMutationProvider)
                          .updatePlannedPayment(
                            paymentId: item.id,
                            status: item.isCompleted ? 'pending' : 'completed',
                          ),
                      successMessage: l10n.plannerStatusUpdated,
                    ),
              icon: Icon(
                LucideIcons.checkCircle2,
                size: 17,
                color: item.isCompleted
                    ? const Color(0xFF17633D)
                    : const Color(0xFF94A3B8),
              ),
            ),
            IconButton(
              tooltip: l10n.actionEdit,
              visualDensity: VisualDensity.compact,
              onPressed: isBusy
                  ? null
                  : () => _openScheduleDialog(existing: item),
              icon: const Icon(
                LucideIcons.pencil,
                size: 15,
                color: Color(0xFF2563EB),
              ),
            ),
            IconButton(
              tooltip: l10n.actionDelete,
              visualDensity: VisualDensity.compact,
              onPressed: isBusy
                  ? null
                  : () => _runBusy(
                      item.id,
                      () => ref
                          .read(plannerMutationProvider)
                          .deletePlannedPayment(item.id),
                      successMessage: l10n.plannerPaymentDeleted,
                    ),
              icon: const Icon(
                LucideIcons.trash2,
                size: 15,
                color: Color(0xFFEF4444),
              ),
            ),
          ],
        );

        final theme = AppColors.of(context);
        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 14 : 16,
            vertical: 12,
          ),
          decoration: BoxDecoration(
            color: theme.isDark ? theme.cardSurface : const Color(0xFFFAFDFB),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: theme.border),
          ),
          child: isMobile
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        iconBox,
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.title,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w700,
                                  color: theme.primaryText,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                item.dueDate ?? '-',
                                style: TextStyle(
                                  fontSize: 11.5,
                                  color: theme.secondaryText,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 10),
                        amountText,
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: item.isCompleted
                                ? (theme.isDark
                                      ? theme.primaryGreen.withValues(
                                          alpha: 0.16,
                                        )
                                      : const Color(0xFFDCFCE7))
                                : (theme.isDark
                                      ? const Color(
                                          0xFFF59E0B,
                                        ).withValues(alpha: 0.16)
                                      : const Color(0xFFFEF3C7)),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            item.status.toUpperCase(),
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: item.isCompleted
                                  ? (theme.isDark
                                        ? theme.primaryGreen
                                        : const Color(0xFF15803D))
                                  : (theme.isDark
                                        ? const Color(0xFFFBBF24)
                                        : const Color(0xFFB45309)),
                            ),
                          ),
                        ),
                        const Spacer(),
                        actionButtons,
                      ],
                    ),
                  ],
                )
              : Row(
                  children: [
                    iconBox,
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.title,
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w700,
                              color: theme.primaryText,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${item.dueDate ?? '-'} • ${item.status.toUpperCase()}',
                            style: const TextStyle(
                              fontSize: 11.5,
                              color: Color(0xFF64748B),
                            ),
                          ),
                        ],
                      ),
                    ),
                    amountText,
                    const SizedBox(width: 8),
                    actionButtons,
                  ],
                ),
        );
      }).toList(),
    );
  }

  Future<void> _openCreateGoalDialog() async {
    final titleCtrl = TextEditingController();
    final amountCtrl = TextEditingController();
    final dateCtrl = TextEditingController();
    String? err;
    bool isSubmitting = false;

    await showDialog<void>(
      context: context,
      builder: (dialogCtx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: const Text('Add Financial Goal'),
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
                controller: titleCtrl,
                enabled: !isSubmitting,
                decoration: const InputDecoration(
                  labelText: 'Goal Title',
                  hintText: 'e.g. Office Expansion',
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: amountCtrl,
                enabled: !isSubmitting,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Target Amount (₹, optional)',
                  prefixText: '₹ ',
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: dateCtrl,
                enabled: !isSubmitting,
                decoration: InputDecoration(
                  labelText: 'Target Date (YYYY-MM-DD, optional)',
                  hintText: '2027-06-01',
                  suffixIcon: IconButton(
                    icon: const Icon(LucideIcons.calendar, size: 16),
                    onPressed: isSubmitting
                        ? null
                        : () async {
                            final now = DateTime.now();
                            final picked = await showDatePicker(
                              context: dialogCtx,
                              initialDate: now.add(const Duration(days: 30)),
                              firstDate: now,
                              lastDate: DateTime(now.year + 30),
                            );
                            if (picked != null) {
                              dateCtrl.text =
                                  '${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}';
                            }
                          },
                  ),
                ),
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
                      final title = titleCtrl.text.trim();
                      if (title.isEmpty) {
                        setDialogState(() => err = 'Enter a goal title.');
                        return;
                      }
                      int? targetPaise;
                      if (amountCtrl.text.trim().isNotEmpty) {
                        targetPaise = MoneyAmount.tryParseInputToPaise(
                          amountCtrl.text,
                        );
                        if (targetPaise == null || targetPaise <= 0) {
                          setDialogState(
                            () => err = 'Enter a valid positive amount.',
                          );
                          return;
                        }
                      }
                      setDialogState(() {
                        isSubmitting = true;
                        err = null;
                      });
                      try {
                        await ref
                            .read(plannerMutationProvider)
                            .createFinancialGoal(
                              title: title,
                              targetAmountPaise: targetPaise,
                              targetDate: dateCtrl.text.trim(),
                            );
                        if (!dialogCtx.mounted) return;
                        Navigator.of(dialogCtx).pop();
                        if (mounted) {
                          AppSnackbar.show(
                            context,
                            'Financial goal created.',
                            type: SnackType.success,
                          );
                        }
                      } on PlannerMutationException catch (e) {
                        setDialogState(() {
                          isSubmitting = false;
                          err = e.message;
                        });
                      } catch (_) {
                        setDialogState(() {
                          isSubmitting = false;
                          err = 'Failed to create financial goal.';
                        });
                      }
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF17633D),
                foregroundColor: Colors.white,
              ),
              child: const Text('Save Goal'),
            ),
          ],
        ),
      ),
    );
    titleCtrl.dispose();
    amountCtrl.dispose();
    dateCtrl.dispose();
  }

  Widget _buildMyPlansTab(PlannerListState<FinancialGoalRecord> goalsState) {
    return const MyPlansSection();
  }

  Widget _buildEmptyStateCard(bool isMobile) {
    final l10n = context.l10n;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 32,
        vertical: 56,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(LucideIcons.calendar, color: Color(0xFFCBD5E1), size: 34),
          const SizedBox(height: 12),
          Text(
            l10n.plannerNoScheduledPayments,
            style: const TextStyle(
              color: Color(0xFF94A3B8),
              fontSize: 13.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorCard(String message, {required VoidCallback onRetry}) {
    final l10n = context.l10n;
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
            onPressed: onRetry,
            icon: const Icon(LucideIcons.refreshCw, size: 14),
            label: Text(l10n.actionRetry),
          ),
        ],
      ),
    );
  }

  Widget _buildSelectAccountCard() {
    final l10n = context.l10n;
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
          const Icon(LucideIcons.shieldAlert, size: 28, color: Color(0xFF17633D)),
          const SizedBox(height: 12),
          Text(
            l10n.plannerSelectAccountTitle,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xFF0F172A),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            l10n.plannerSelectAccountBody,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12.5, color: Color(0xFF64748B)),
          ),
        ],
      ),
    );
  }
}
