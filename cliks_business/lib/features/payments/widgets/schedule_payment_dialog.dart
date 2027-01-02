import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../core/localization/l10n_ext.dart';
import '../../../core/theme/app_colors.dart';
import '../../../widgets/app_ui_kit.dart';
import '../models/planner_models.dart';
import '../models/transaction_models.dart';
import '../providers/planner_providers.dart';
import '../providers/transaction_providers.dart';

class SchedulePaymentDialog extends ConsumerStatefulWidget {
  final PlannedPaymentRecord? existingPayment;

  const SchedulePaymentDialog({super.key, this.existingPayment});

  @override
  ConsumerState<SchedulePaymentDialog> createState() =>
      _SchedulePaymentDialogState();
}

class _SchedulePaymentDialogState extends ConsumerState<SchedulePaymentDialog> {
  late final TextEditingController _nameController;
  late final TextEditingController _amountController;
  late bool _isSending;
  late DateTime _selectedDate;
  late final String _accountKey;

  bool _isSubmitting = false;
  String? _submitError;

  bool get _canSubmit {
    final paise = MoneyAmount.tryParseInputToPaise(_amountController.text);
    return !_isSubmitting &&
        _nameController.text.trim().isNotEmpty &&
        paise != null &&
        paise > 0;
  }

  @override
  void initState() {
    super.initState();
    _accountKey = ref.read(transactionAccountContextProvider).userAccountKey;
    final existing = widget.existingPayment;
    _nameController = TextEditingController(text: existing?.title ?? '');
    _amountController = TextEditingController(
      text: existing != null
          ? MoneyAmount.toJsonNumber(existing.amountPaise).toString()
          : '',
    );
    _isSending = !(existing?.isReceive ?? false);
    _selectedDate =
        DateTime.tryParse(existing?.dueDate ?? '') ?? DateTime.now();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final firstDate = DateTime(2020);
    final lastDate = DateTime(2101);
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate.isBefore(firstDate)
          ? firstDate
          : _selectedDate.isAfter(lastDate)
          ? lastDate
          : _selectedDate,
      firstDate: firstDate,
      lastDate: lastDate,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF17633D),
              onPrimary: Colors.white,
              onSurface: AppColors.darkText,
            ),
          ),
          child: child!,
        );
      },
    );
    if (mounted && picked != null && picked != _selectedDate) {
      setState(() => _selectedDate = picked);
    }
  }

  String _formatDisplayDate(DateTime d) {
    final day = d.day.toString().padLeft(2, '0');
    final mon = d.month.toString().padLeft(2, '0');
    return '$day - $mon - ${d.year}';
  }

  String _formatIsoDate(DateTime d) {
    final day = d.day.toString().padLeft(2, '0');
    final mon = d.month.toString().padLeft(2, '0');
    return '${d.year}-$mon-$day';
  }

  Future<void> _submit() async {
    if (!_canSubmit) return;
    final l10n = context.l10n;
    if (ref.read(transactionAccountContextProvider).userAccountKey !=
        _accountKey) {
      setState(() {
        _submitError = l10n.plannerAccountChangedErr;
      });
      return;
    }
    final paise = MoneyAmount.tryParseInputToPaise(_amountController.text)!;
    final title = _nameController.text.trim();
    final dueDateIso = _formatIsoDate(_selectedDate);
    final type = _isSending ? 'send' : 'receive';

    setState(() {
      _isSubmitting = true;
      _submitError = null;
    });

    try {
      final mutation = ref.read(plannerMutationProvider);
      if (widget.existingPayment != null) {
        await mutation.updatePlannedPayment(
          paymentId: widget.existingPayment!.id,
          title: title,
          amountPaise: paise,
          dueDate: dueDateIso,
          type: type,
        );
      } else {
        await mutation.createPlannedPayment(
          title: title,
          amountPaise: paise,
          dueDate: dueDateIso,
          type: type,
        );
      }
      if (!mounted) return;
      Navigator.of(context).pop(true);
    } on PlannerMutationException catch (e) {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _submitError = e.message;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _submitError = l10n.plannerFailedToSchedule;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final compact = MediaQuery.sizeOf(context).width < 600;
    final theme = AppColors.of(context);
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 7, sigmaY: 7),
      child: Dialog(
        backgroundColor: theme.isDark ? theme.cardSurface : Colors.white,
        surfaceTintColor: Colors.transparent,
        insetPadding: EdgeInsets.symmetric(
          horizontal: compact ? 16 : 24,
          vertical: 24,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: SingleChildScrollView(
            padding: EdgeInsets.all(compact ? 20 : 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        widget.existingPayment != null
                            ? l10n.plannerEditScheduledPayment
                            : l10n.plannerScheduleNewPayment,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: theme.isDark
                              ? theme.primaryText
                              : const Color(0xFF07543D),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: theme.isDark
                            ? theme.secondarySurface
                            : const Color(0xFFF1F5F9),
                        borderRadius: BorderRadius.circular(9),
                      ),
                      child: IconButton(
                        tooltip: l10n.actionClose,
                        padding: EdgeInsets.zero,
                        onPressed: _isSubmitting
                            ? null
                            : () => Navigator.of(context).pop(),
                        icon: Icon(
                          LucideIcons.x,
                          size: 16,
                          color: theme.secondaryText,
                        ),
                      ),
                    ),
                  ],
                ),
                if (_submitError != null) ...[
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFEF2F2),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: const Color(0xFFFECACA)),
                    ),
                    child: Text(
                      _submitError!,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFFB91C1C),
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 18),
                Row(
                  children: [
                    Expanded(
                      child: _buildDirectionButton(
                        label: l10n.plannerIAmSending,
                        icon: LucideIcons.arrowUpRight,
                        selected: _isSending,
                        activeColor: theme.isDark
                            ? theme.error
                            : const Color(0xFFDC2626),
                        activeBg: theme.isDark
                            ? const Color(0xFFDC2626).withValues(alpha: 0.16)
                            : const Color(0xFFFEF2F2),
                        activeBorder: theme.isDark
                            ? theme.error.withValues(alpha: 0.5)
                            : const Color(0xFFFCA5A5),
                        onTap: _isSubmitting
                            ? () {}
                            : () => setState(() => _isSending = true),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _buildDirectionButton(
                        label: l10n.plannerIAmReceiving,
                        icon: LucideIcons.arrowDownRight,
                        selected: !_isSending,
                        activeColor: theme.isDark
                            ? theme.primaryGreen
                            : const Color(0xFF17633D),
                        activeBg: theme.isDark
                            ? theme.primaryGreen.withValues(alpha: 0.16)
                            : const Color(0xFFE8F7EE),
                        activeBorder: theme.isDark
                            ? theme.primaryGreen.withValues(alpha: 0.5)
                            : const Color(0xFF86EFAC),
                        onTap: _isSubmitting
                            ? () {}
                            : () => setState(() => _isSending = false),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _buildLabel(l10n.plannerReferenceNameUpper),
                TextField(
                  controller: _nameController,
                  enabled: !_isSubmitting,
                  onChanged: (_) => setState(() {}),
                  style: TextStyle(
                    fontSize: 13,
                    color: theme.primaryText,
                  ),
                  decoration: _inputDecoration(
                    l10n.plannerReferenceNameHint,
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildLabel(l10n.plannerAmountInrUpper),
                          TextField(
                            controller: _amountController,
                            enabled: !_isSubmitting,
                            onChanged: (_) => setState(() {}),
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            inputFormatters: [
                              const CurrencyInputFormatter(
                                integerDigits: 12,
                                decimalDigits: 2,
                              ),
                              LengthLimitingTextInputFormatter(15),
                            ],
                            style: TextStyle(
                              fontSize: 13,
                              color: theme.primaryText,
                            ),
                            decoration: _inputDecoration('0'),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildLabel(l10n.plannerScheduledDateUpper),
                          InkWell(
                            onTap: _isSubmitting
                                ? null
                                : () => _selectDate(context),
                            borderRadius: BorderRadius.circular(10),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 11,
                              ),
                              decoration: BoxDecoration(
                                color: theme.isDark
                                    ? theme.secondarySurface
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: theme.border,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      _formatDisplayDate(_selectedDate),
                                      style: TextStyle(
                                        fontSize: 12.5,
                                        color: theme.isDark
                                            ? theme.primaryGreen
                                            : const Color(0xFF17633D),
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  Icon(
                                    LucideIcons.calendar,
                                    size: 15,
                                    color: theme.secondaryText,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  height: 44,
                  child: ElevatedButton(
                    onPressed: _canSubmit ? _submit : null,
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      backgroundColor: const Color(0xFF17633D),
                      foregroundColor: Colors.white,
                      disabledBackgroundColor: theme.isDark
                          ? theme.secondarySurface
                          : const Color(0xFFCBD0DA),
                      disabledForegroundColor: theme.isDark
                          ? theme.secondaryText
                          : Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: _isSubmitting
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : Text(
                            widget.existingPayment != null
                                ? l10n.actionSaveChanges
                                : l10n.plannerSchedulePayment,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDirectionButton({
    required String label,
    required IconData icon,
    required bool selected,
    required Color activeColor,
    required Color activeBg,
    required Color activeBorder,
    required VoidCallback onTap,
  }) {
    final theme = AppColors.of(context);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 12),
        decoration: BoxDecoration(
          color: selected
              ? activeBg
              : (theme.isDark ? theme.secondarySurface : Colors.white),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: selected ? activeBorder : theme.border,
            width: selected ? 1.3 : 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 14,
              color: selected ? activeColor : theme.secondaryText,
            ),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                label,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: selected ? activeColor : theme.primaryText,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 10.5,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.3,
          color: AppColors.of(context).secondaryText,
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String hint) {
    final theme = AppColors.of(context);
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(fontSize: 13, color: theme.secondaryText),
      filled: true,
      fillColor: theme.isDark ? theme.secondarySurface : Colors.white,
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: theme.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(
          color: theme.isDark ? theme.primaryGreen : const Color(0xFF17633D),
          width: 1.5,
        ),
      ),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
    );
  }
}
