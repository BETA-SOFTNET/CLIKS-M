import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../../../core/localization/l10n_ext.dart';
import '../../../core/theme/app_colors.dart';
import '../../../widgets/app_ui_kit.dart';
import '../models/split_models.dart';
import '../models/transaction_models.dart';
import '../providers/split_providers.dart';
import '../providers/transaction_providers.dart';
import '../viewmodels/split_collect_view_model.dart';
import '../widgets/create_split_ticket_dialog.dart';
import '../widgets/split_collect/dialogs/custom_settlement_dialog.dart';
import '../widgets/split_collect/dialogs/download_document_dialog.dart';
import '../widgets/split_collect/dialogs/edit_split_ticket_dialog.dart';
import '../widgets/split_collect/dialogs/invite_member_dialog.dart';
import '../widgets/split_collect/dialogs/pair_combine_dialog.dart';
import '../widgets/split_collect/dialogs/record_expense_dialog.dart';
import '../widgets/split_collect/dialogs/share_statement_dialog.dart';
import '../widgets/split_collect/sections/split_detail_view_section.dart';
import '../widgets/split_collect/sections/split_tickets_list_section.dart';
import '../widgets/split_collect/shared/split_shared_widgets.dart';

class SplitCollectPage extends ConsumerStatefulWidget {
  const SplitCollectPage({super.key});

  @override
  ConsumerState<SplitCollectPage> createState() => _SplitCollectPageState();
}

class _SplitCollectPageState extends ConsumerState<SplitCollectPage> {
  final GlobalKey _simplifiedDebtsKey = GlobalKey();

  AppLocalizations? get _l10n =>
      Localizations.of<AppLocalizations>(context, AppLocalizations);

  Future<void> _createNewTicket() async {
    final l = _l10n;
    final accountCtx = ref.read(transactionAccountContextProvider);
    if (!accountCtx.isAccountSelected) {
      AppSnackbar.show(
        context,
        l?.peopleSelectAccountFirst ?? 'Select an account first.',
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
        l?.splitTicketCreated(created.title) ??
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
    try {
      final executed = await ref
          .read(splitCollectViewModelProvider.notifier)
          .runBusyAction(key, action);
      if (executed && mounted && successMessage != null) {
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
          _l10n?.peopleActionFailed ?? 'Action failed. Please try again.',
          type: SnackType.error,
        );
      }
    }
  }

  Future<void> _openAddExpenseDialog(SplitGroup group) async {
    final l = _l10n;
    final accountKey = ref
        .read(transactionAccountContextProvider)
        .userAccountKey;
    final payers = <String, String>{
      for (final participant in group.participants)
        if ((participant.id ?? participant.bnxmail ?? participant.name)
            .trim()
            .isNotEmpty)
          (participant.id ?? participant.bnxmail ?? participant.name).trim():
              participant.name,
    };
    if (payers.isEmpty) {
      AppSnackbar.show(
        context,
        l?.splitAddParticipantFirst ??
            'Add a participant to this ticket before recording an expense.',
        type: SnackType.error,
      );
      return;
    }
    final navigator = Navigator.of(context, rootNavigator: true);
    final route = DialogRoute<bool>(
      context: context,
      builder: (_) => RecordExpenseDialog(
        group: group,
        accountKey: accountKey,
        ref: ref,
      ),
    );
    final added = await navigator.push(route);
    await route.completed;
    if (added == true && mounted) {
      AppSnackbar.show(
        context,
        l?.splitExpenseAdded ?? 'Expense added.',
        type: SnackType.success,
      );
    }
  }

  Future<void> _openInviteDialog(SplitGroup group) async {
    final l = _l10n;
    final navigator = Navigator.of(context, rootNavigator: true);
    final route = DialogRoute<Map<String, String>>(
      context: context,
      builder: (_) => InviteMemberDialog(groupTitle: group.title),
    );
    final result = await navigator.push(route);
    await route.completed;
    final email = result?['email']?.trim() ?? '';
    if (!mounted || email.isEmpty) return;
    await _runBusyAction(
      'invite_${group.id}',
      () => ref.read(splitMutationProvider).inviteParticipant(
            splitId: group.id,
            bnxmail: email,
            name: result?['name'],
            role: result?['role'],
          ),
      successMessage:
          l?.peopleInvitationSentTo(email) ?? 'Invitation sent to $email.',
    );
  }

  Future<void> _openEditTicketDialog(SplitGroup group) async {
    final l = _l10n;
    final accountKey = ref
        .read(transactionAccountContextProvider)
        .userAccountKey;
    final navigator = Navigator.of(context, rootNavigator: true);
    final route = DialogRoute<bool>(
      context: context,
      builder: (_) => EditSplitTicketDialog(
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
        l?.splitTicketUpdated ?? 'Ticket updated.',
        type: SnackType.success,
      );
    }
  }

  Future<void> _openEditExpenseDialog(
    SplitGroup group,
    SplitExpenseEntry expense,
  ) async {
    final descCtrl = TextEditingController(text: expense.description);
    final amtCtrl = TextEditingController(
      text: (expense.amountPaise / 100).toStringAsFixed(
        expense.amountPaise % 100 == 0 ? 0 : 2,
      ),
    );
    String? err;
    var saving = false;

    final l = _l10n;
    final updated = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) => StatefulBuilder(
        builder: (dialogCtx, setModalState) => AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Text(
            l?.splitEditExpenseTitle ?? 'Edit Expense',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: descCtrl,
                decoration: InputDecoration(
                  labelText: l?.splitDescriptionLabel ?? 'Description',
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: amtCtrl,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: l?.splitAmountInrLabel ?? 'Amount (₹)',
                  border: const OutlineInputBorder(),
                ),
              ),
              if (err != null) ...[
                const SizedBox(height: 8),
                Text(
                  err!,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFFDC2626),
                  ),
                ),
              ],
            ],
          ),
          actions: [
            TextButton(
              onPressed: saving
                  ? null
                  : () => Navigator.of(dialogCtx).pop(false),
              child: Text(l?.actionCancel ?? 'Cancel'),
            ),
            ElevatedButton(
              onPressed: saving
                  ? null
                  : () async {
                      final desc = descCtrl.text.trim();
                      final paise =
                          MoneyAmount.tryParseInputToPaise(amtCtrl.text);
                      if (desc.isEmpty) {
                        setModalState(
                          () => err =
                              l?.splitErrEnterDesc ?? 'Enter a description.',
                        );
                        return;
                      }
                      if (paise == null || paise <= 0) {
                        setModalState(
                          () => err =
                              l?.splitErrEnterValidAmount ??
                              'Enter a valid amount.',
                        );
                        return;
                      }
                      setModalState(() {
                        saving = true;
                        err = null;
                      });
                      try {
                        await ref.read(splitRepositoryProvider).updateExpense(
                              splitId: group.id,
                              expenseId: expense.id,
                              description: desc,
                              amountPaise: paise,
                            );
                        ref.invalidate(splitGroupsProvider);
                        if (dialogCtx.mounted) {
                          Navigator.of(dialogCtx).pop(true);
                        }
                      } catch (_) {
                        setModalState(() {
                          saving = false;
                          err =
                              l?.splitErrUpdateExpense ??
                              'Could not update expense.';
                        });
                      }
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF17633D),
                foregroundColor: Colors.white,
              ),
              child: Text(l?.incomeActionSave ?? 'Save'),
            ),
          ],
        ),
      ),
    );
    descCtrl.dispose();
    amtCtrl.dispose();
    if (updated == true && mounted) {
      AppSnackbar.show(
        context,
        l?.splitExpenseUpdated ?? 'Expense updated.',
        type: SnackType.success,
      );
    }
  }

  Future<void> _settleDebtFull(SplitGroup group, SimplifiedDebt debt) async {
    final l = _l10n;
    try {
      final executed = await ref
          .read(splitCollectViewModelProvider.notifier)
          .settleDebtFull(group, debt);
      if (executed && mounted) {
        AppSnackbar.show(
          context,
          l?.splitRecordedSettlementOf(
                MoneyAmount.formatRupees(debt.amountPaise, withSpace: false),
              ) ??
              'Recorded settlement of ${MoneyAmount.formatRupees(debt.amountPaise, withSpace: false)}.',
          type: SnackType.success,
        );
      }
    } on SplitMutationException catch (e) {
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
    }
  }

  Future<void> _openCustomSettlementDialog(
    SplitGroup group,
    SimplifiedDebt debt,
    SplitBalanceSummary summary,
  ) async {
    final l = _l10n;
    final accountKey =
        ref.read(transactionAccountContextProvider).userAccountKey;
    final navigator = Navigator.of(context, rootNavigator: true);
    final route = DialogRoute<bool>(
      context: context,
      builder: (_) => CustomSettlementDialog(
        group: group,
        debt: debt,
        summary: summary,
        accountKey: accountKey,
        ref: ref,
      ),
    );
    final recorded = await navigator.push(route);
    await route.completed;
    if (recorded == true && mounted) {
      AppSnackbar.show(
        context,
        l?.splitSettlementRecorded ?? 'Settlement recorded.',
        type: SnackType.success,
      );
    }
  }

  Future<void> _openPairCombineDialog(SplitGroup group) async {
    final l = _l10n;
    final existing =
        ref.read(splitCollectViewModelProvider).groupPairs[group.id] ??
        const <SplitMemberPair>[];
    final navigator = Navigator.of(context, rootNavigator: true);
    final route = DialogRoute<SplitMemberPair>(
      context: context,
      builder: (_) => PairCombineDialog(
        group: group,
        initialPair: existing.isNotEmpty ? existing.first : null,
      ),
    );
    final savedPair = await navigator.push(route);
    await route.completed;
    if (savedPair != null && mounted) {
      ref
          .read(splitCollectViewModelProvider.notifier)
          .saveGroupPair(group.id, savedPair);
      AppSnackbar.show(
        context,
        l?.splitPairSaved ?? 'Pair / Combine saved.',
        type: SnackType.success,
      );
    }
  }

  String _buildSplitSummaryText(SplitGroup group) {
    final buf = StringBuffer()
      ..writeln('${group.title} (${(group.currency ?? 'INR').toUpperCase()})')
      ..writeln(
        'Total Group Outlay: ${MoneyAmount.formatRupees(group.totalAmountPaise, withSpace: false)}',
      )
      ..writeln(
        'Members (${group.participants.length}): '
        '${group.participants.map((p) => p.name).join(', ')}',
      );
    if (group.expenses.isNotEmpty) {
      buf.writeln('\nLogged Expenses:');
      for (final e in group.expenses) {
        buf.writeln(
          '- ${e.description}: ${MoneyAmount.formatRupees(e.amountPaise, withSpace: false)} (Paid by ${e.paidBy ?? '-'}, ${e.date ?? '-'})',
        );
      }
    }
    return buf.toString().trim();
  }

  Future<Uint8List> _buildSplitPdfBytes(SplitGroup group) async {
    final doc = pw.Document();
    doc.addPage(
      pw.MultiPage(
        build: (_) => [
          pw.Text(
            group.title,
            style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 6),
          pw.Text(
            'Total Group Outlay: ${MoneyAmount.formatRupees(group.totalAmountPaise, withSpace: false)}',
            style: const pw.TextStyle(fontSize: 13),
          ),
          pw.SizedBox(height: 4),
          pw.Text(
            'Members (${group.participants.length}): ${group.participants.map((p) => p.name).join(', ')}',
            style: const pw.TextStyle(fontSize: 11),
          ),
          pw.SizedBox(height: 16),
          pw.Text(
            'Logged Expenses (${group.expenses.length})',
            style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 8),
          if (group.expenses.isEmpty)
            pw.Text('No expenses recorded yet.')
          else
            pw.TableHelper.fromTextArray(
              headers: const ['Description', 'Paid By', 'Date', 'Amount'],
              data: group.expenses
                  .map(
                    (e) => [
                      e.description,
                      e.paidBy ?? '-',
                      e.date ?? '-',
                      MoneyAmount.formatRupees(
                        e.amountPaise,
                        withSpace: false,
                      ),
                    ],
                  )
                  .toList(),
            ),
        ],
      ),
    );
    return doc.save();
  }

  String _statementFileName(SplitGroup group) {
    final safeName = group.title
        .trim()
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]+'), '_');
    return '${safeName.isEmpty ? 'split' : safeName}_Statement.pdf';
  }

  Future<void> _shareSplitSummary(SplitGroup group) async {
    final summary = _buildSplitSummaryText(group);
    final navigator = Navigator.of(context, rootNavigator: true);
    final route = DialogRoute<void>(
      context: context,
      builder: (_) => ShareStatementDialog(
        group: group,
        summaryText: summary,
        onMoreOptions: () async {
          final bytes = await _buildSplitPdfBytes(group);
          await Printing.sharePdf(
            bytes: bytes,
            filename: _statementFileName(group),
          );
        },
        onCopied: () {
          if (mounted) {
            AppSnackbar.show(
              context,
              _l10n?.splitStatementCopied ??
                  'Statement summary copied to clipboard!',
              type: SnackType.success,
            );
          }
        },
      ),
    );
    await navigator.push(route);
    await route.completed;
  }

  Future<void> _downloadSplitPdf(SplitGroup group) async {
    final filename = _statementFileName(group);
    final navigator = Navigator.of(context, rootNavigator: true);
    final route = DialogRoute<void>(
      context: context,
      builder: (_) => DownloadDocumentDialog(
        filename: filename,
        onDownload: () async {
          final bytes = await _buildSplitPdfBytes(group);
          await Printing.sharePdf(bytes: bytes, filename: filename);
        },
      ),
    );
    await navigator.push(route);
    await route.completed;
  }

  @override
  Widget build(BuildContext context) {
    final accountCtx = ref.watch(transactionAccountContextProvider);
    final splitsState = ref.watch(splitGroupsProvider);
    final vmState = ref.watch(splitCollectViewModelProvider);
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 950;
    final paddingVal = isMobile ? 16.0 : 24.0;

    final theme = AppColors.of(context);
    if (!accountCtx.isAccountSelected) {
      return Scaffold(
        backgroundColor: theme.isDark
            ? theme.background
            : const Color(0xFFF7FAF8),
        body: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.fromLTRB(
            paddingVal,
            paddingVal,
            paddingVal,
            isMobile ? 112 : paddingVal,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTopHeader(isMobile, hasAccount: false),
              const SizedBox(height: 20),
              const SplitSelectAccountCard(),
            ],
          ),
        ),
      );
    }

    SplitGroup? selectedGroup;
    if (vmState.selectedSplitId != null) {
      for (final g in splitsState.groups) {
        if (g.id == vmState.selectedSplitId) {
          selectedGroup = g;
          break;
        }
      }
    }

    return Scaffold(
      backgroundColor: theme.isDark
          ? theme.background
          : (isMobile ? Colors.white : const Color(0xFFF7FAF8)),
      floatingActionButton: (isMobile && selectedGroup == null)
          ? Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.paddingOf(context).bottom > 0
                    ? MediaQuery.paddingOf(context).bottom
                    : 84.0,
              ),
              child: FloatingActionButton(
                onPressed: _createNewTicket,
                backgroundColor: const Color(0xFF17633D),
                foregroundColor: Colors.white,
                elevation: 4,
                shape: const CircleBorder(),
                child: const Icon(LucideIcons.plus, size: 24),
              ),
            )
          : null,
      body: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(
          paddingVal,
          isMobile ? 12 : 20,
          paddingVal,
          isMobile
              ? math.max(20.0, MediaQuery.paddingOf(context).bottom + 12.0)
              : 36,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if ((!isMobile || screenWidth >= 600) && selectedGroup == null) ...[
              _buildTopHeader(
                isMobile,
                hasAccount: true,
                showCreateButton: true,
              ),
              const SizedBox(height: 18),
            ],
            if (selectedGroup != null)
              SplitDetailViewSection(
                group: selectedGroup,
                isMobile: isMobile,
                simplifiedDebtsKey: _simplifiedDebtsKey,
                onInviteMember: () => _openInviteDialog(selectedGroup!),
                onAddExpense: () => _openAddExpenseDialog(selectedGroup!),
                onEditExpense: (e) =>
                    _openEditExpenseDialog(selectedGroup!, e),
                onSettleDebtFull: (debt) =>
                    _settleDebtFull(selectedGroup!, debt),
                onOpenCustomSettlement: (debt, summary) =>
                    _openCustomSettlementDialog(selectedGroup!, debt, summary),
                onOpenPairCombine: () =>
                    _openPairCombineDialog(selectedGroup!),
                onShareSummary: () => _shareSplitSummary(selectedGroup!),
                onDownloadPdf: () => _downloadSplitPdf(selectedGroup!),
                onRunBusyAction: _runBusyAction,
              )
            else
              SplitTicketsListSection(
                state: splitsState,
                isMobile: isMobile,
                onEditTicket: _openEditTicketDialog,
                onRunBusyAction: _runBusyAction,
              ),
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
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _l10n?.splitTitle ?? 'Splitwise & Collect',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF07543D),
                  letterSpacing: -0.3,
                ),
              ),
              if (!isMobile) ...[
                const SizedBox(height: 3),
                Text(
                  _l10n?.splitSubtitle ??
                      'Divide collaborative bills, track expenses, and simplify balances with team members.',
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: Color(0xFF64748B),
                  ),
                ),
              ],
            ],
          ),
        ),
        if (!isMobile && showCreateButton)
          ElevatedButton.icon(
            onPressed: hasAccount ? _createNewTicket : null,
            icon: const Icon(LucideIcons.plus, size: 15),
            label: Text(
              _l10n?.splitNewTicket ?? 'New Split Ticket',
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12.5),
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
            label: Text(
              _l10n?.splitNewTicket ?? 'New Split Ticket',
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12.5),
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
}
