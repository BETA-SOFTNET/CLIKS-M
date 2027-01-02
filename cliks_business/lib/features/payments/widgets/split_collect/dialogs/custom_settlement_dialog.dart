import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../../../core/localization/l10n_ext.dart';
import '../../../models/split_models.dart';
import '../../../models/transaction_models.dart';
import '../../../providers/split_providers.dart';
import '../../../providers/transaction_providers.dart';

class CustomSettlementDialog extends StatefulWidget {
  const CustomSettlementDialog({
    super.key,
    required this.group,
    required this.debt,
    required this.summary,
    required this.accountKey,
    required this.ref,
  });

  final SplitGroup group;
  final SimplifiedDebt debt;
  final SplitBalanceSummary summary;
  final String? accountKey;
  final WidgetRef ref;

  @override
  State<CustomSettlementDialog> createState() =>
      _CustomSettlementDialogState();
}

class _CustomSettlementDialogState extends State<CustomSettlementDialog> {
  final TextEditingController _amountCtrl = TextEditingController();
  late List<SplitExpenseEntry> _candidateExpenses;
  String? _selectedExpenseId;
  String? _err;
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    final creditorKey = widget.group.participantKey(widget.debt.to);
    final paidByCreditor = widget.summary.regularExpenses.where((e) {
      final payer = widget.group.resolvePayer(e);
      if (payer == null) return false;
      return widget.group.participantKey(payer) == creditorKey;
    }).toList();
    _candidateExpenses = paidByCreditor.isNotEmpty
        ? paidByCreditor
        : widget.summary.regularExpenses;
    if (_candidateExpenses.isNotEmpty) {
      _selectedExpenseId = _candidateExpenses.first.id;
    }
    _amountCtrl.text = _formatRupeesInput(widget.debt.amountPaise);
  }

  @override
  void dispose() {
    _amountCtrl.dispose();
    super.dispose();
  }

  String _formatRupeesInput(int paise) {
    if (paise % 100 == 0) return (paise ~/ 100).toString();
    return (paise / 100).toStringAsFixed(2);
  }

  int _memberSharePaise(SplitExpenseEntry entry) {
    if (entry.sharesPaise.isNotEmpty) {
      final debtor = widget.debt.from;
      final candidates = [
        debtor.name.trim().toLowerCase(),
        (debtor.bnxmail ?? '').trim().toLowerCase(),
        (debtor.id ?? '').trim().toLowerCase(),
      ];
      for (final s in entry.sharesPaise.entries) {
        if (candidates.contains(s.key.trim().toLowerCase())) {
          return s.value;
        }
      }
    }
    final count = widget.group.participants.isEmpty
        ? 1
        : widget.group.participants.length;
    return entry.amountPaise ~/ count;
  }

  void _fillShareAmount() {
    SplitExpenseEntry? selected;
    for (final e in _candidateExpenses) {
      if (e.id == _selectedExpenseId) {
        selected = e;
        break;
      }
    }
    final targetPaise = selected != null
        ? math.min(_memberSharePaise(selected), widget.debt.amountPaise)
        : widget.debt.amountPaise;
    setState(() {
      _amountCtrl.text = _formatRupeesInput(targetPaise);
      _err = null;
    });
  }

  AppLocalizations? get _l10n =>
      Localizations.of<AppLocalizations>(context, AppLocalizations);

  Future<void> _submit() async {
    final l = _l10n;
    if (widget.ref.read(transactionAccountContextProvider).userAccountKey !=
        widget.accountKey) {
      setState(
        () => _err =
            l?.peopleErrAccountChanged ??
            'The active account changed. Reopen this form to continue.',
      );
      return;
    }
    final paise = MoneyAmount.tryParseInputToPaise(_amountCtrl.text);
    if (paise == null || paise <= 0) {
      setState(
        () => _err =
            l?.splitErrSettlementPositive ??
            'Enter a valid settlement amount > ₹0.',
      );
      return;
    }
    if (paise > widget.debt.amountPaise) {
      setState(
        () => _err =
            l?.splitErrExceedsDebt(
              MoneyAmount.formatRupees(
                widget.debt.amountPaise,
                withSpace: false,
              ),
            ) ??
            'Amount cannot exceed outstanding debt (${MoneyAmount.formatRupees(widget.debt.amountPaise, withSpace: false)}).',
      );
      return;
    }

    SplitExpenseEntry? selected;
    for (final e in _candidateExpenses) {
      if (e.id == _selectedExpenseId) {
        selected = e;
        break;
      }
    }
    final desc = selected != null
        ? 'Settlement for ${selected.description}: ${widget.debt.from.name} paid ${widget.debt.to.name}'
        : 'Settlement: ${widget.debt.from.name} paid ${widget.debt.to.name}';

    setState(() {
      _err = null;
      _isSubmitting = true;
    });
    final now = DateTime.now();
    final isoDate =
        '${now.year.toString().padLeft(4, '0')}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
    try {
      await widget.ref.read(splitMutationProvider).addExpense(
            splitId: widget.group.id,
            description: desc,
            amountPaise: paise,
            paidBy: widget.debt.from.name,
            splitType: 'custom',
            date: isoDate,
            shares: {
              widget.debt.to.name: MoneyAmount.toJsonNumber(paise).toDouble(),
            },
          );
      if (mounted) Navigator.of(context).pop(true);
    } on SplitMutationException catch (e) {
      if (mounted) {
        setState(() {
          _err = e.message;
          _isSubmitting = false;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _err =
              l?.splitErrRecordSettlement ??
              'Could not record settlement. Please try again.';
          _isSubmitting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = _l10n;
    final debtFormatted = MoneyAmount.formatRupees(
      widget.debt.amountPaise,
      withSpace: false,
    );
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 460),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l?.splitCustomSettlementTitle ??
                              'Custom Expense Settlement',
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF0F172A),
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          l?.splitCustomSettlementSub ??
                              'Settle debt linked to a specific purchase',
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                  ),
                  InkWell(
                    onTap: _isSubmitting
                        ? null
                        : () => Navigator.of(context).pop(false),
                    borderRadius: BorderRadius.circular(999),
                    child: Container(
                      width: 30,
                      height: 30,
                      decoration: const BoxDecoration(
                        color: Color(0xFFF1F5F9),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        LucideIcons.x,
                        size: 16,
                        color: Color(0xFF475569),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l?.splitSettlementFlowUpper ?? 'SETTLEMENT FLOW',
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF64748B),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Wrap(
                            spacing: 6,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              Text(
                                widget.debt.from.name,
                                style: const TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFFDC2626),
                                ),
                              ),
                              const Icon(
                                LucideIcons.arrowRight,
                                size: 14,
                                color: Color(0xFF64748B),
                              ),
                              Text(
                                widget.debt.to.name,
                                style: const TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF15803D),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          l?.splitOutstandingDebtUpper ?? 'OUTSTANDING DEBT',
                          style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF64748B),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          debtFormatted,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF0284C7),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              if (_candidateExpenses.isNotEmpty) ...[
                const SizedBox(height: 16),
                Text(
                  l?.splitSelectExpensePaidByUpper(
                        widget.debt.to.name.toUpperCase(),
                      ) ??
                      'SELECT EXPENSE PAID BY ${widget.debt.to.name.toUpperCase()}',
                  style: const TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.4,
                    color: Color(0xFF475569),
                  ),
                ),
                const SizedBox(height: 8),
                ..._candidateExpenses.map((e) {
                  final selected = _selectedExpenseId == e.id;
                  final share = _memberSharePaise(e);
                  return InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () {
                      setState(() {
                        _selectedExpenseId = e.id;
                        _amountCtrl.text = _formatRupeesInput(
                          math.min(share, widget.debt.amountPaise),
                        );
                        _err = null;
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: selected
                            ? const Color(0xFFF0FDF4)
                            : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: selected
                              ? const Color(0xFF16A34A)
                              : const Color(0xFFE2E8F0),
                          width: selected ? 1.5 : 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            selected
                                ? Icons.radio_button_checked
                                : Icons.radio_button_off,
                            size: 18,
                            color: selected
                                ? const Color(0xFF16A34A)
                                : const Color(0xFF94A3B8),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  e.description,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xFF0F172A),
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  l?.splitTotalWithDate(
                                        MoneyAmount.formatRupees(
                                          e.amountPaise,
                                          withSpace: false,
                                        ),
                                        e.date ?? '-',
                                      ) ??
                                      'Total: ${MoneyAmount.formatRupees(e.amountPaise, withSpace: false)} • ${e.date ?? '-'}',
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: Color(0xFF64748B),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                l?.splitMemberShareUpper ?? 'MEMBER SHARE',
                                style: const TextStyle(
                                  fontSize: 9.5,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF15803D),
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                MoneyAmount.formatRupees(
                                  share,
                                  withSpace: false,
                                ),
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF15803D),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ],
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    l?.splitSettlementAmountUpper ?? 'SETTLEMENT AMOUNT (₹)',
                    style: const TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.4,
                      color: Color(0xFF475569),
                    ),
                  ),
                  InkWell(
                    onTap: _fillShareAmount,
                    child: Text(
                      l?.splitFillShareAmount ?? 'Fill Share Amount',
                      style: const TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF059669),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _amountCtrl,
                onChanged: (_) => setState(() => _err = null),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF0F172A),
                ),
                decoration: InputDecoration(
                  prefixText: '₹ ',
                  prefixStyle: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF94A3B8),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  isDense: true,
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
                      color: Color(0xFF16A34A),
                      width: 1.5,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                l?.splitCappedAtDebt(debtFormatted) ??
                    "Capped at debtor's net outstanding debt ($debtFormatted)",
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF059669),
                ),
              ),
              if (_err != null) ...[
                const SizedBox(height: 10),
                Text(
                  _err!,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFDC2626),
                  ),
                ),
              ],
              const SizedBox(height: 18),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _isSubmitting
                          ? null
                          : () => Navigator.of(context).pop(false),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFF0F172A),
                        side: const BorderSide(color: Color(0xFFE2E8F0)),
                        padding: const EdgeInsets.symmetric(vertical: 13),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        textStyle: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      child: Text(l?.actionCancel ?? 'Cancel'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: Builder(
                      builder: (context) {
                        final enteredPaise =
                            MoneyAmount.tryParseInputToPaise(_amountCtrl.text);
                        final isValidAmount = enteredPaise != null &&
                            enteredPaise > 0 &&
                            enteredPaise <= widget.debt.amountPaise;
                        return ElevatedButton(
                          onPressed:
                              (_isSubmitting || !isValidAmount) ? null : _submit,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF059669),
                            disabledBackgroundColor: const Color(0xFF94A3B8),
                            foregroundColor: Colors.white,
                            disabledForegroundColor: Colors.white,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(vertical: 13),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            textStyle: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          child: _isSubmitting
                              ? const SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                              : Text(
                                  l?.splitRecordSettlement ??
                                      'Record Settlement',
                                ),
                        );
                      },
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
}
