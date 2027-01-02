import 'dart:math' as math;

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../../../core/localization/l10n_ext.dart';
import '../../../../../widgets/app_ui_kit.dart';
import '../../../models/split_models.dart';
import '../../../models/transaction_models.dart';
import '../../../providers/split_providers.dart';
import '../../../providers/transaction_providers.dart';

class RecordExpenseDialog extends StatefulWidget {
  const RecordExpenseDialog({
    super.key,
    required this.group,
    required this.accountKey,
    required this.ref,
  });

  final SplitGroup group;
  final String? accountKey;
  final WidgetRef ref;

  @override
  State<RecordExpenseDialog> createState() => _RecordExpenseDialogState();
}

class _RecordExpenseDialogState extends State<RecordExpenseDialog> {
  final TextEditingController _descCtrl = TextEditingController();
  final TextEditingController _amountCtrl = TextEditingController();
  final Map<String, TextEditingController> _shareCtrls = {};

  DateTime _selectedDate = DateTime.now();
  String? _selectedPaidBy;
  bool _splitEqually = true;
  String? _attachmentName;
  String? _err;
  bool _isSubmitting = false;

  String _participantKey(SplitParticipant p) =>
      (p.id ?? p.bnxmail ?? p.name).trim();

  AppLocalizations? get _l10n =>
      Localizations.of<AppLocalizations>(context, AppLocalizations);

  @override
  void initState() {
    super.initState();
    final validParticipants = widget.group.participants
        .where((p) => _participantKey(p).isNotEmpty)
        .toList();
    if (validParticipants.isNotEmpty) {
      _selectedPaidBy = _participantKey(validParticipants.first);
    }
    for (final p in validParticipants) {
      _shareCtrls[_participantKey(p)] = TextEditingController(text: '0.00');
    }
    _amountCtrl.addListener(_syncEqualShares);
  }

  void _syncEqualShares() {
    if (!mounted) return;
    if (_splitEqually) {
      final total = double.tryParse(_amountCtrl.text.trim()) ?? 0;
      final count = _shareCtrls.length;
      final each = count > 0 ? total / count : 0.0;
      for (final ctrl in _shareCtrls.values) {
        ctrl.text = each.toStringAsFixed(2);
      }
    }
    setState(() {});
  }

  @override
  void dispose() {
    _descCtrl.dispose();
    _amountCtrl.dispose();
    for (final c in _shareCtrls.values) {
      c.dispose();
    }
    super.dispose();
  }

  String _formatDate(DateTime d) {
    final dd = d.day.toString().padLeft(2, '0');
    final mm = d.month.toString().padLeft(2, '0');
    return '$dd-$mm-${d.year}';
  }

  Future<void> _pickAttachment() async {
    try {
      final file = await FilePicker.pickFile(
        type: FileType.custom,
        allowedExtensions: const ['png', 'jpg', 'jpeg', 'webp', 'pdf'],
      );
      if (file != null && mounted) {
        setState(() => _attachmentName = file.name);
      }
    } catch (_) {}
  }

  Future<void> _submit() async {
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
    final paise = MoneyAmount.tryParseInputToPaise(_amountCtrl.text);
    if (desc.isEmpty) {
      setState(
        () => _err =
            _l10n?.splitErrEnterExpenseDesc ?? 'Enter an expense description.',
      );
      return;
    }
    if (paise == null || paise <= 0) {
      setState(
        () => _err =
            _l10n?.splitErrValidAmountGtZero ?? 'Enter a valid amount > ₹0.',
      );
      return;
    }
    final payerId = _selectedPaidBy;
    if (payerId == null) {
      setState(
        () => _err = _l10n?.splitErrSelectWhoPaid ?? 'Select who paid.',
      );
      return;
    }

    setState(() {
      _isSubmitting = true;
      _err = null;
    });

    final yyyy = _selectedDate.year.toString().padLeft(4, '0');
    final mm = _selectedDate.month.toString().padLeft(2, '0');
    final dd = _selectedDate.day.toString().padLeft(2, '0');
    final isoDate = '$yyyy-$mm-$dd';

    final shares = <String, double>{};
    for (final p in widget.group.participants) {
      final key = _participantKey(p);
      final ctrl = _shareCtrls[key];
      final val = double.tryParse(ctrl?.text.trim() ?? '');
      if (val != null && val > 0) {
        shares[p.name] = val;
      }
    }

    String paidByValue = payerId;
    for (final p in widget.group.participants) {
      if (_participantKey(p) == payerId) {
        paidByValue = p.name;
        break;
      }
    }

    try {
      await widget.ref
          .read(splitMutationProvider)
          .addExpense(
            splitId: widget.group.id,
            description: desc,
            amountPaise: paise,
            paidBy: paidByValue,
            splitType: _splitEqually ? 'equal' : 'custom',
            date: isoDate,
            shares: shares.isNotEmpty ? shares : null,
            documentName: _attachmentName,
          );
      if (!mounted) return;
      Navigator.of(context).pop(true);
    } on SplitMutationException catch (e) {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _err = e.message;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _err = _l10n?.splitErrFailedAddExpense ?? 'Failed to add expense.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = _l10n;
    final maxHeight =
        (MediaQuery.sizeOf(context).height -
                MediaQuery.viewInsetsOf(context).bottom -
                40)
            .clamp(300.0, 820.0);

    final participants = widget.group.participants
        .where((p) => _participantKey(p).isNotEmpty)
        .toList();
    final totalRupees = double.tryParse(_amountCtrl.text.trim()) ?? 0.0;
    final allocatedRupees = _shareCtrls.values.fold<double>(
      0.0,
      (sum, c) => sum + (double.tryParse(c.text.trim()) ?? 0.0),
    );
    final diff = (totalRupees - allocatedRupees).abs();
    final matchesPerfectly = diff < 0.02;

    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 520, maxHeight: maxHeight),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final twoCol = constraints.maxWidth >= 380;

              return Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        LucideIcons.plus,
                        size: 18,
                        color: Color(0xFF17633D),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          l?.splitRecordExpenseTitle ?? 'Record Expense',
                          style: const TextStyle(
                            fontSize: 17.5,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF17633D),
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
                    l?.splitExpenseDescription ?? 'Expense Description',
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
                          l?.splitHintDinnerUber ??
                          'e.g. Dinner, Uber, Flight ticket',
                    ),
                  ),
                  const SizedBox(height: 14),
                  if (twoCol)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: _amountField()),
                        const SizedBox(width: 12),
                        Expanded(child: _dateField()),
                      ],
                    )
                  else ...[
                    _amountField(),
                    const SizedBox(height: 12),
                    _dateField(),
                  ],
                  const SizedBox(height: 14),
                  Text(
                    l?.splitWhoPaid ?? 'Who Paid?',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                  const SizedBox(height: 6),
                  DropdownButtonFormField<String>(
                    initialValue: _selectedPaidBy,
                    isExpanded: true,
                    decoration: _deco(),
                    items: participants
                        .map(
                          (p) => DropdownMenuItem<String>(
                            value: _participantKey(p),
                            child: Text(
                              (p.bnxmail ?? '').isNotEmpty
                                  ? '${p.name} (${p.bnxmail})'
                                  : p.name,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: _isSubmitting
                        ? null
                        : (v) => setState(() => _selectedPaidBy = v),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    l?.splitAttachExpensesUpper ?? 'ATTACH YOUR EXPENSES',
                    style: const TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF475569),
                    ),
                  ),
                  const SizedBox(height: 6),
                  InkWell(
                    onTap: _isSubmitting ? null : _pickAttachment,
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        vertical: 16,
                        horizontal: 14,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFFCBD5E1)),
                      ),
                      child: Column(
                        children: [
                          const Icon(
                            LucideIcons.upload,
                            size: 18,
                            color: Color(0xFF17633D),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            _attachmentName ??
                                (l?.splitUploadReceiptPrompt ??
                                    'Click to upload invoice / receipt copy'),
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF0F172A),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            l?.splitSupportsFormats ??
                                'Supports PNG, JPG, WEBP, or PDF (up to 20MB)',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 10.5,
                              color: Color(0xFF64748B),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    l?.splitSplittingProtocol ?? 'Splitting Protocol',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: _protocolBtn(
                          label: l?.splitEquallyBtn ?? 'Split Equally',
                          selected: _splitEqually,
                          onTap: () {
                            setState(() => _splitEqually = true);
                            _syncEqualShares();
                          },
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _protocolBtn(
                          label: l?.splitCustomizeSharesBtn ?? 'Customize Shares',
                          selected: !_splitEqually,
                          onTap: () => setState(() => _splitEqually = false),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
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
                          l?.splitSharesAllocationsUpper ?? 'SHARES ALLOCATIONS',
                          style: const TextStyle(
                            fontSize: 10.5,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF475569),
                          ),
                        ),
                        const SizedBox(height: 10),
                        ...participants.map((p) {
                          final ctrl = _shareCtrls[_participantKey(p)]!;
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    (p.bnxmail ?? '').isNotEmpty
                                        ? '${p.name} (${p.bnxmail})'
                                        : p.name,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF0F172A),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                const Text(
                                  '₹',
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    color: Color(0xFF64748B),
                                  ),
                                ),
                                const SizedBox(width: 6),
                                SizedBox(
                                  width: 88,
                                  child: TextField(
                                    controller: ctrl,
                                    enabled: !_splitEqually && !_isSubmitting,
                                    onChanged: (_) => setState(() {}),
                                    textAlign: TextAlign.right,
                                    keyboardType:
                                        const TextInputType.numberWithOptions(
                                          decimal: true,
                                        ),
                                    decoration: _deco(),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                        const Divider(height: 14, color: Color(0xFFE2E8F0)),
                        Row(
                          children: [
                            Icon(
                              matchesPerfectly
                                  ? LucideIcons.circleAlert
                                  : LucideIcons.triangleAlert,
                              size: 13,
                              color: matchesPerfectly
                                  ? const Color(0xFF17633D)
                                  : const Color(0xFFD97706),
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                matchesPerfectly
                                    ? (l?.splitAllAllocationsMatch ??
                                          'All allocations match total perfectly!')
                                    : (l?.splitRemainingToAllocate(
                                            math.max(
                                                  0,
                                                  totalRupees - allocatedRupees,
                                                ).toStringAsFixed(2),
                                          ) ??
                                          'Remaining to allocate: ₹${math.max(0, totalRupees - allocatedRupees).toStringAsFixed(2)}'),
                                style: TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w700,
                                  color: matchesPerfectly
                                      ? const Color(0xFF17633D)
                                      : const Color(0xFFB45309),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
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
                            foregroundColor: const Color(0xFF334155),
                            padding: const EdgeInsets.symmetric(vertical: 13),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: Text(
                            l?.actionCancel ?? 'Cancel',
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
                                ? (l?.actionSaving ?? 'Saving...')
                                : (l?.splitLogExpense ?? 'Log Expense'),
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

  Widget _amountField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _l10n?.splitAmountInrLabel ?? 'Amount (₹)',
          style: const TextStyle(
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
          inputFormatters: const [
            CurrencyInputFormatter(integerDigits: 12, decimalDigits: 2),
          ],
          decoration: _deco(hint: '0.00'),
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
                    initialDate: _selectedDate,
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2050),
                  );
                  if (picked != null && mounted) {
                    setState(() => _selectedDate = picked);
                  }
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
                Text(
                  _formatDate(_selectedDate),
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF0F172A),
                  ),
                ),
                const Icon(LucideIcons.calendar, size: 15),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _protocolBtn({
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 11),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: selected
                ? const Color(0xFF17633D)
                : const Color(0xFFE2E8F0),
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: selected
                  ? const Color(0xFF17633D)
                  : const Color(0xFF334155),
            ),
          ),
        ),
      ),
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
