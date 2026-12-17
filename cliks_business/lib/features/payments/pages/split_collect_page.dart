import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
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
  String? _selectedSplitId;
  final Set<String> _busyKeys = <String>{};

  void _resetForContextSwitch() {
    setState(() {
      _searchQuery = '';
      _selectedSplitId = null;
      _busyKeys.clear();
    });
  }

  Future<void> _createNewTicket() async {
    final accountCtx = ref.read(transactionAccountContextProvider);
    if (!accountCtx.isAccountSelected) {
      AppSnackbar.show(
        context,
        'Select an account first.',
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
          'Action failed. Please try again.',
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
    final accountKey = ref
        .read(transactionAccountContextProvider)
        .userAccountKey;
    final payers = <String, String>{
      for (final participant in group.participants)
        if ((participant.id ?? '').trim().isNotEmpty)
          participant.id!: participant.name,
    };
    if (payers.isEmpty) {
      AppSnackbar.show(
        context,
        'Add a participant to this ticket before recording an expense.',
        type: SnackType.error,
      );
      return;
    }
    final descCtrl = TextEditingController();
    final amountCtrl = TextEditingController();
    String? selectedPaidBy = payers.length == 1 ? payers.keys.single : null;
    String? err;
    bool isSubmitting = false;

    final navigator = Navigator.of(context, rootNavigator: true);
    final route = DialogRoute<void>(
      context: context,
      builder: (dialogCtx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: Text('Add Expense • ${group.title}'),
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
                controller: descCtrl,
                enabled: !isSubmitting,
                decoration: const InputDecoration(labelText: 'Description'),
              ),
              const SizedBox(height: 10),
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
                decoration: const InputDecoration(
                  labelText: 'Amount (₹)',
                  prefixText: '₹ ',
                ),
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                value: selectedPaidBy,
                decoration: const InputDecoration(labelText: 'Paid By'),
                items: payers.entries
                    .map(
                      (payer) => DropdownMenuItem<String>(
                        value: payer.key,
                        child: Text(payer.value),
                      ),
                    )
                    .toList(),
                onChanged: isSubmitting
                    ? null
                    : (v) => setDialogState(() => selectedPaidBy = v),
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
                      final desc = descCtrl.text.trim();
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
                      final paise = MoneyAmount.tryParseInputToPaise(
                        amountCtrl.text,
                      );
                      if (desc.isEmpty) {
                        setDialogState(() => err = 'Enter a description.');
                        return;
                      }
                      if (paise == null || paise <= 0) {
                        setDialogState(
                          () => err = 'Enter a valid amount > ₹0.',
                        );
                        return;
                      }
                      final payerId = selectedPaidBy;
                      if (payerId == null) {
                        setDialogState(() => err = 'Select who paid.');
                        return;
                      }
                      setDialogState(() {
                        isSubmitting = true;
                        err = null;
                      });
                      try {
                        await ref
                            .read(splitMutationProvider)
                            .addExpense(
                              splitId: group.id,
                              description: desc,
                              amountPaise: paise,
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
                            'Expense added.',
                            type: SnackType.success,
                          );
                        }
                      } on SplitMutationException catch (e) {
                        if (!ctx.mounted) return;
                        setDialogState(() {
                          isSubmitting = false;
                          err = e.message;
                        });
                      } catch (_) {
                        if (!ctx.mounted) return;
                        setDialogState(() {
                          isSubmitting = false;
                          err = 'Failed to add expense.';
                        });
                      }
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF17633D),
                foregroundColor: Colors.white,
              ),
              child: const Text('Add Expense'),
            ),
          ],
        ),
      ),
    );
    await navigator.push(route);
    await route.completed;
    descCtrl.dispose();
    amountCtrl.dispose();
  }

  Future<void> _openInviteDialog(SplitGroup group) async {
    final emailCtrl = TextEditingController();
    String? err;
    await showDialog<void>(
      context: context,
      builder: (dialogCtx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: Text('Invite to ${group.title}'),
          content: TextField(
            controller: emailCtrl,
            decoration: InputDecoration(
              labelText: 'Participant @bnxmail.com',
              hintText: 'friend@bnxmail.com',
              errorText: err,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogCtx).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                final email = emailCtrl.text.trim();
                if (!email.contains('@')) {
                  setDialogState(() => err = 'Enter a valid email.');
                  return;
                }
                Navigator.of(dialogCtx).pop();
                await _runBusyAction(
                  'invite_${group.id}',
                  () => ref
                      .read(splitMutationProvider)
                      .inviteParticipant(splitId: group.id, bnxmail: email),
                  successMessage: 'Invitation sent to $email.',
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF17633D),
                foregroundColor: Colors.white,
              ),
              child: const Text('Invite'),
            ),
          ],
        ),
      ),
    );
    emailCtrl.dispose();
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
          padding: EdgeInsets.all(paddingVal),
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
      backgroundColor: const Color(0xFFF7FAF8),
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          paddingVal,
          isMobile ? 16 : 20,
          paddingVal,
          isMobile ? 80 : 36,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTopHeader(
              isMobile,
              hasAccount: true,
              showCreateButton: selectedGroup == null,
            ),
            const SizedBox(height: 18),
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
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Splitwise & Collect',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF07543D),
                  letterSpacing: -0.3,
                ),
              ),
              SizedBox(height: 3),
              Text(
                'Divide collaborative bills, track expenses, and simplify balances with team members.',
                style: TextStyle(fontSize: 12.5, color: Color(0xFF64748B)),
              ),
            ],
          ),
        ),
        if (!isMobile && showCreateButton)
          ElevatedButton.icon(
            onPressed: hasAccount ? _createNewTicket : null,
            icon: const Icon(LucideIcons.plus, size: 15),
            label: const Text(
              'New Split Ticket',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12.5),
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
            label: const Text(
              'New Split Ticket',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12.5),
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
    final filtered = state.groups.where((g) {
      if (q.isEmpty) return true;
      return g.title.toLowerCase().contains(q) ||
          (g.description ?? '').toLowerCase().contains(q);
    }).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: isMobile ? double.infinity : 290,
          height: 40,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: Row(
            children: [
              const Icon(
                LucideIcons.search,
                color: Color(0xFF94A3B8),
                size: 15,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: TextField(
                  onChanged: (v) => setState(() => _searchQuery = v),
                  decoration: const InputDecoration(
                    hintText: 'Search split tickets...',
                    hintStyle: TextStyle(
                      color: Color(0xFF94A3B8),
                      fontSize: 12.5,
                    ),
                    border: InputBorder.none,
                    isDense: true,
                  ),
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: Color(0xFF0F172A),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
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
          const SizedBox(
            width: double.infinity,
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 90, horizontal: 20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(LucideIcons.users, size: 40, color: Color(0xFFCBD5E1)),
                  SizedBox(height: 14),
                  Text(
                    'No Active Split Tickets',
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 15.5,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                  SizedBox(height: 6),
                  SizedBox(
                    width: 340,
                    child: Text(
                      'Create a new split ticket to begin tracking collaborative expenses with your co-workers.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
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
                  return InkWell(
                    onTap: () => setState(() => _selectedSplitId = g.id),
                    borderRadius: BorderRadius.circular(14),
                    child: Container(
                      width: cardWidth,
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
                              IconButton(
                                tooltip: 'Delete ticket',
                                icon: const Icon(
                                  LucideIcons.trash2,
                                  size: 15,
                                  color: Color(0xFF94A3B8),
                                ),
                                onPressed: () => _runBusyAction(
                                  'del_split_${g.id}',
                                  () => ref
                                      .read(splitMutationProvider)
                                      .deleteSplit(g.id),
                                  successMessage: 'Ticket deleted.',
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            MoneyAmount.formatRupees(
                              g.totalAmountPaise,
                              withSpace: false,
                            ),
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF17633D),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '${g.participants.length} participants • ${g.expenses.length} expenses',
                            style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFF64748B),
                            ),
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

  Widget _buildDetailView(SplitGroup group, bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 10,
          runSpacing: 10,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            OutlinedButton.icon(
              onPressed: () => setState(() => _selectedSplitId = null),
              icon: const Icon(LucideIcons.arrowLeft, size: 15),
              label: const Text('Back to Tickets'),
            ),
            ElevatedButton.icon(
              onPressed: () => _openAddExpenseDialog(group),
              icon: const Icon(LucideIcons.plus, size: 15),
              label: const Text('Add Expense'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF17633D),
                foregroundColor: Colors.white,
                elevation: 0,
              ),
            ),
            OutlinedButton.icon(
              onPressed: () => _openInviteDialog(group),
              icon: const Icon(LucideIcons.userPlus, size: 15),
              label: const Text('Invite Member'),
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
            border: Border.all(color: const Color(0xFFE5ECE7)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      group.title,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF07543D),
                      ),
                    ),
                    if ((group.description ?? '').isNotEmpty)
                      Text(
                        group.description!,
                        style: const TextStyle(
                          fontSize: 12.5,
                          color: Color(0xFF64748B),
                        ),
                      ),
                  ],
                ),
              ),
              Text(
                MoneyAmount.formatRupees(
                  group.totalAmountPaise,
                  withSpace: false,
                ),
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF17633D),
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
            border: Border.all(color: const Color(0xFFE5ECE7)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Expenses (${group.expenses.length})',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              if (group.expenses.isEmpty)
                const Text(
                  'No expenses added yet.',
                  style: TextStyle(color: Color(0xFF64748B)),
                )
              else
                ...group.expenses.map(
                  (e) => ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(e.description),
                    subtitle: Text(
                      'Paid by ${e.paidBy ?? '-'} • ${e.date ?? '-'}',
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          MoneyAmount.formatRupees(
                            e.amountPaise,
                            withSpace: false,
                          ),
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                        IconButton(
                          icon: const Icon(LucideIcons.trash2, size: 15),
                          onPressed: () => _runBusyAction(
                            'del_exp_${e.id}',
                            () => ref
                                .read(splitMutationProvider)
                                .deleteExpense(
                                  splitId: group.id,
                                  expenseId: e.id,
                                ),
                            successMessage: 'Expense removed.',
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
  }

  Widget _buildErrorCard(SplitGroupsState state) {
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
            state.errorMessage ?? 'Failed to load split tickets.',
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 13, color: Color(0xFFB91C1C)),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: () => ref.read(splitGroupsProvider.notifier).refresh(),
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
            'Choose an active account in the top bar to load and manage split expenses.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12.5, color: Color(0xFF64748B)),
          ),
        ],
      ),
    );
  }
}
