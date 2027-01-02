import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../core/localization/l10n_ext.dart';
import '../../../core/theme/app_colors.dart';
import '../models/segregation_models.dart';
import '../models/transaction_models.dart';
import '../providers/segregation_providers.dart';

class SetupTargetWalletDialog extends ConsumerStatefulWidget {
  const SetupTargetWalletDialog({super.key, this.onWalletCreated});

  final ValueChanged<GoalWallet>? onWalletCreated;

  @override
  ConsumerState<SetupTargetWalletDialog> createState() =>
      _SetupTargetWalletDialogState();
}

class _SetupTargetWalletDialogState
    extends ConsumerState<SetupTargetWalletDialog> {
  AppLocalizations? get _l10n =>
      Localizations.of<AppLocalizations>(context, AppLocalizations);

  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _amount = TextEditingController();
  final _date = TextEditingController();
  final _notes = TextEditingController();
  DateTime? _targetDate;
  bool _isSubmitting = false;
  String? _submitError;

  int? get _targetPaise => MoneyAmount.tryParseInputToPaise(_amount.text);

  bool get _canSubmit =>
      !_isSubmitting &&
      _name.text.trim().isNotEmpty &&
      _targetPaise != null &&
      _targetPaise! > 0 &&
      _targetDate != null;

  @override
  void dispose() {
    _name.dispose();
    _amount.dispose();
    _date.dispose();
    _notes.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateUtils.dateOnly(DateTime.now());
    final selected = await showDatePicker(
      context: context,
      initialDate: _targetDate ?? now,
      firstDate: now,
      lastDate: DateTime(now.year + 50, 12, 31),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: Theme.of(
            context,
          ).colorScheme.copyWith(primary: const Color(0xFF17633D)),
        ),
        child: child!,
      ),
    );
    if (!mounted || selected == null) return;
    setState(() {
      _targetDate = selected;
      _date.text =
          '${selected.day.toString().padLeft(2, '0')}-'
          '${selected.month.toString().padLeft(2, '0')}-${selected.year}';
    });
  }

  Future<void> _activate() async {
    if (!_canSubmit || !_formKey.currentState!.validate()) return;
    final date = _targetDate!;
    final targetDateIso =
        '${date.year}-${date.month.toString().padLeft(2, '0')}-'
        '${date.day.toString().padLeft(2, '0')}';

    setState(() {
      _isSubmitting = true;
      _submitError = null;
    });

    try {
      final created = await ref
          .read(segregationMutationProvider)
          .createWallet(
            name: _name.text.trim(),
            targetAmountPaise: _targetPaise!,
            targetDate: targetDateIso,
            description: _notes.text.trim(),
          );
      if (!mounted) return;
      widget.onWalletCreated?.call(created);
      Navigator.of(context).pop(created);
    } on SegregationMutationException catch (e) {
      if (!mounted) return;
      if (e.message.toLowerCase().contains('timed out')) {
        ref.invalidate(goalWalletsProvider);
      }
      setState(() {
        _isSubmitting = false;
        _submitError = e.message;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _submitError =
            _l10n?.segErrCreateWallet ??
            'Unable to create the wallet. Please try again.';
      });
    }
  }

  InputDecoration _decoration(String hint, {Widget? prefix, Widget? suffix}) {
    final theme = AppColors.of(context);
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(fontSize: 13, color: theme.secondaryText),
      filled: true,
      fillColor: theme.isDark ? theme.secondarySurface : Colors.white,
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      prefixIcon: prefix,
      suffixIcon: suffix,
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

  Widget _label(String label) => Padding(
    padding: const EdgeInsets.only(bottom: 6),
    child: Text(
      label,
      style: TextStyle(
        fontSize: 10.5,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.3,
        color: AppColors.of(context).secondaryText,
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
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
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          _l10n?.segSetupTargetWallet ?? 'Setup Target Wallet',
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
                          tooltip: _l10n?.actionClose ?? 'Close',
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
                    const SizedBox(height: 14),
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
                  _label(
                    _l10n?.segPurposeItemNameUpper ?? 'PURPOSE / ITEM NAME',
                  ),
                  TextFormField(
                    controller: _name,
                    enabled: !_isSubmitting,
                    textCapitalization: TextCapitalization.sentences,
                    maxLength: 120,
                    buildCounter:
                        (
                          _, {
                          required currentLength,
                          required isFocused,
                          maxLength,
                        }) => null,
                    onChanged: (_) => setState(() {}),
                    style: TextStyle(
                      fontSize: 13,
                      color: theme.primaryText,
                    ),
                    decoration: _decoration(
                      _l10n?.segHintPurposeItem ??
                          'e.g. Office Printer, Future Stock, Buy a Pen',
                    ),
                    validator: (v) => v == null || v.trim().isEmpty
                        ? (_l10n?.segErrEnterPurposeItem ??
                            'Enter a purpose or item name.')
                        : null,
                  ),
                  const SizedBox(height: 14),
                  _label(
                    _l10n?.segTargetCapAmountUpper ?? 'TARGET CAP AMOUNT (INR)',
                  ),
                  TextFormField(
                    controller: _amount,
                    enabled: !_isSubmitting,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    inputFormatters: [_WalletAmountFormatter()],
                    onChanged: (_) => setState(() {}),
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: theme.primaryText,
                    ),
                    decoration:
                        _decoration(
                          '0',
                          prefix: Padding(
                            padding: const EdgeInsets.only(left: 14, right: 8),
                            child: Text(
                              '₹',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: theme.primaryText,
                              ),
                            ),
                          ),
                        ).copyWith(
                          prefixIconConstraints: const BoxConstraints(
                            minWidth: 32,
                            minHeight: 20,
                          ),
                        ),
                    validator: (_) => _targetPaise == null || _targetPaise! <= 0
                        ? (_l10n?.segErrValidPositiveAmount ??
                            'Enter a valid positive amount.')
                        : null,
                  ),
                  const SizedBox(height: 14),
                  _label(
                    _l10n?.segTargetDateExpiryUpper ??
                        'TARGET DATE (EXPIRY DATE)',
                  ),
                  TextFormField(
                    controller: _date,
                    readOnly: true,
                    onTap: _isSubmitting ? null : _pickDate,
                    style: TextStyle(
                      fontSize: 13,
                      color: theme.primaryText,
                    ),
                    decoration: _decoration(
                      'dd-mm-yyyy',
                      suffix: IconButton(
                        tooltip:
                            _l10n?.segChooseTargetDateTooltip ??
                            'Choose target date',
                        onPressed: _isSubmitting ? null : _pickDate,
                        icon: Icon(
                          LucideIcons.calendar,
                          size: 16,
                          color: theme.secondaryText,
                        ),
                      ),
                    ),
                    validator: (_) => _targetDate == null
                        ? (_l10n?.segErrChooseTargetDate ??
                            'Choose a target date.')
                        : null,
                  ),
                  const SizedBox(height: 14),
                  _label(
                    _l10n?.segDescriptiveNotesUpper ?? 'DESCRIPTIVE NOTES',
                  ),
                  TextFormField(
                    controller: _notes,
                    enabled: !_isSubmitting,
                    minLines: 3,
                    maxLines: 4,
                    style: TextStyle(
                      fontSize: 13,
                      color: theme.primaryText,
                    ),
                    decoration: _decoration(
                      _l10n?.segHintBriefRationale ??
                          'Brief rationale for this segregation...',
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    height: 44,
                    child: ElevatedButton(
                      onPressed: _canSubmit ? _activate : null,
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
                              _l10n?.segActivateIsolatedContainer ??
                                  'Activate Isolated Container',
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
      ),
    );
  }
}

class _WalletAmountFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    return RegExp(r'^\d{0,12}(\.\d{0,2})?$').hasMatch(newValue.text)
        ? newValue
        : oldValue;
  }
}
