import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../widgets/app_ui_kit.dart';
import '../models/planner_models.dart';
import '../models/transaction_models.dart';
import '../providers/planner_providers.dart';
import '../providers/transaction_providers.dart';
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
    final accountCtx = ref.read(transactionAccountContextProvider);
    if (!accountCtx.isAccountSelected) {
      AppSnackbar.show(
        context,
        'Select an account first.',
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
            ? 'Payment scheduled successfully.'
            : 'Scheduled payment updated.',
        type: SnackType.success,
      );
    }
  }

  Future<void> _runBusy(
    int id,
    Future<void> Function() action, {
    String? successMessage,
  }) async {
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
          'Action failed. Please try again.',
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

    return Scaffold(
      backgroundColor: const Color(0xFFF7FAF8),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth < 800;
          final hPad = isMobile ? 16.0 : 24.0;
          final availableWidth = constraints.maxWidth - (hPad * 2);

          if (!accountCtx.isAccountSelected) {
            return SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(hPad, isMobile ? 16 : 20, hPad, 32),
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
            padding: EdgeInsets.fromLTRB(hPad, isMobile ? 16 : 20, hPad, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildPlannerHeader(isMobile, hasAccount: true),
                const SizedBox(height: 14),
                _buildTopTabToggle(),
                const SizedBox(height: 16),
                if (_activeTab == 0) ...[
                  _buildKpiSummaryGrid(availableWidth, paymentsState),
                  const SizedBox(height: 18),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(isMobile ? 16 : 20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: const Color(0xFFE5ECE7)),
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
                                'Failed to load scheduled payments.',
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
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Planner',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF07543D),
                  letterSpacing: -0.3,
                  height: 1.15,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'Schedule and manage upcoming transfers and collections with ease.',
                style: TextStyle(fontSize: 12.5, color: Color(0xFF64748B)),
              ),
            ],
          ),
        ),
      ],
    );

    final actionButton = ElevatedButton.icon(
      onPressed: hasAccount ? () => _openScheduleDialog() : null,
      icon: const Icon(LucideIcons.plus, size: 15),
      label: const Text(
        'Schedule Payment',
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
        children: [titleSection, const SizedBox(height: 12), actionButton],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(child: titleSection),
        const SizedBox(width: 16),
        actionButton,
      ],
    );
  }

  Widget _buildTopTabToggle() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFE5ECE7)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildTopTabItem(
            label: 'Payment Planner',
            selected: _activeTab == 0,
            onTap: () => setState(() => _activeTab = 0),
          ),
          const SizedBox(width: 4),
          _buildTopTabItem(
            label: 'My Plans',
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
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFF17633D) : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
            color: selected ? Colors.white : const Color(0xFF475569),
          ),
        ),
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
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.4,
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

  Widget _buildFilterAndSearchBar(
    bool isMobile,
    List<PlannedPaymentRecord> items,
  ) {
    final allCount = items.length;
    final sendCount = items.where((s) => !s.isReceive).length;
    final receiveCount = items.where((s) => s.isReceive).length;

    final filterStrip = Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F6F3),
        borderRadius: BorderRadius.circular(10),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildFilterChip(
              index: 0,
              label: 'All',
              count: allCount,
              icon: LucideIcons.filter,
              iconColor: const Color(0xFF17633D),
              badgeBg: const Color(0xFFE8F7EE),
              badgeText: const Color(0xFF17633D),
            ),
            const SizedBox(width: 4),
            _buildFilterChip(
              index: 1,
              label: 'Send',
              count: sendCount,
              icon: LucideIcons.arrowUpRight,
              iconColor: const Color(0xFFEF4444),
              badgeBg: const Color(0xFFFEE2E2),
              badgeText: const Color(0xFFDC2626),
            ),
            const SizedBox(width: 4),
            _buildFilterChip(
              index: 2,
              label: 'Received',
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
        style: const TextStyle(fontSize: 12.5),
        decoration: InputDecoration(
          hintText: 'Search schedules...',
          hintStyle: const TextStyle(fontSize: 12, color: Color(0xFF94A3B8)),
          prefixIcon: const Icon(
            LucideIcons.search,
            size: 15,
            color: Color(0xFF94A3B8),
          ),
          filled: true,
          fillColor: Colors.white,
          isDense: true,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 10,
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
                color: selected ? Colors.white : const Color(0xFF475569),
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
    return Column(
      children: items.map((item) {
        final isBusy = _busyIds.contains(item.id);
        final color = item.isReceive
            ? const Color(0xFF16A34A)
            : const Color(0xFFEF4444);
        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: const Color(0xFFFAFDFB),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE5ECE7)),
          ),
          child: Row(
            children: [
              Container(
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
              ),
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
                        color: const Color(0xFF0F172A),
                        decoration: item.isCompleted
                            ? TextDecoration.lineThrough
                            : null,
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
              Text(
                MoneyAmount.formatRupees(item.amountPaise, withSpace: false),
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: color,
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                tooltip: item.isCompleted ? 'Mark pending' : 'Mark completed',
                onPressed: isBusy
                    ? null
                    : () => _runBusy(
                        item.id,
                        () => ref
                            .read(plannerMutationProvider)
                            .updatePlannedPayment(
                              paymentId: item.id,
                              status: item.isCompleted
                                  ? 'pending'
                                  : 'completed',
                            ),
                        successMessage: 'Status updated.',
                      ),
                icon: Icon(
                  LucideIcons.checkCircle2,
                  size: 16,
                  color: item.isCompleted
                      ? const Color(0xFF17633D)
                      : const Color(0xFF94A3B8),
                ),
              ),
              IconButton(
                tooltip: 'Edit',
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
                tooltip: 'Delete',
                onPressed: isBusy
                    ? null
                    : () => _runBusy(
                        item.id,
                        () => ref
                            .read(plannerMutationProvider)
                            .deletePlannedPayment(item.id),
                        successMessage: 'Scheduled payment deleted.',
                      ),
                icon: const Icon(
                  LucideIcons.trash2,
                  size: 15,
                  color: Color(0xFFEF4444),
                ),
              ),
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
    if (goalsState.status == PlannerDataStatus.loading) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 64),
        child: Center(
          child: CircularProgressIndicator(color: Color(0xFF17633D)),
        ),
      );
    }
    if (goalsState.status == PlannerDataStatus.error) {
      return _buildErrorCard(
        goalsState.errorMessage ?? 'Failed to load financial goals.',
        onRetry: () => ref.read(financialGoalsProvider.notifier).refresh(),
      );
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5ECE7)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Financial Goals & Plans',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF0F172A),
                  ),
                ),
              ),
              ElevatedButton.icon(
                onPressed: _openCreateGoalDialog,
                icon: const Icon(LucideIcons.plus, size: 14),
                label: const Text('Add Goal'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF17633D),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  textStyle: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (goalsState.items.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 48),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      LucideIcons.calendar,
                      color: Color(0xFFCBD5E1),
                      size: 34,
                    ),
                    SizedBox(height: 12),
                    Text(
                      'No active plans found.',
                      style: TextStyle(
                        color: Color(0xFF94A3B8),
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            ...goalsState.items.map((goal) {
              return ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  goal.title,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Text(
                  [
                    if (goal.targetAmountPaise != null)
                      'Target: ${MoneyAmount.formatRupees(goal.targetAmountPaise!, withSpace: false)}',
                    if (goal.targetDate != null) 'Due: ${goal.targetDate}',
                  ].join(' • '),
                ),
                trailing: IconButton(
                  icon: const Icon(LucideIcons.trash2, size: 16),
                  onPressed: () => _runBusy(
                    goal.id,
                    () => ref
                        .read(plannerMutationProvider)
                        .deleteFinancialGoal(goal.id),
                    successMessage: 'Goal deleted.',
                  ),
                ),
              );
            }),
        ],
      ),
    );
  }

  Widget _buildEmptyStateCard(bool isMobile) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 32,
        vertical: 56,
      ),
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(LucideIcons.calendar, color: Color(0xFFCBD5E1), size: 34),
          SizedBox(height: 12),
          Text(
            'No scheduled payments found.',
            style: TextStyle(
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
            'Choose an active account in the top bar to load and manage scheduled payments.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12.5, color: Color(0xFF64748B)),
          ),
        ],
      ),
    );
  }
}
