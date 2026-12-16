import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Presentation-only wallet creation, matching the existing page's map callback.
/// Persistence remains the responsibility of the caller's existing integration.
class SetupTargetWalletDialog extends StatefulWidget {
  const SetupTargetWalletDialog({super.key, required this.onWalletCreated});

  final ValueChanged<Map<String, dynamic>> onWalletCreated;

  @override
  State<SetupTargetWalletDialog> createState() =>
      _SetupTargetWalletDialogState();
}

class _SetupTargetWalletDialogState extends State<SetupTargetWalletDialog> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _amount = TextEditingController();
  final _date = TextEditingController();
  final _notes = TextEditingController();
  DateTime? _targetDate;
  bool _submitted = false;

  double? get _target => double.tryParse(_amount.text.trim());

  bool get _canSubmit =>
      !_submitted &&
      _name.text.trim().isNotEmpty &&
      _target != null &&
      _target!.isFinite &&
      _target! > 0 &&
      _target! <= 999999999999.99 &&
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
          ).colorScheme.copyWith(primary: const Color(0xFF195E38)),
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

  void _activate() {
    if (!_canSubmit || !_formKey.currentState!.validate()) return;
    final date = _targetDate!;
    final wallet = <String, dynamic>{
      'id': DateTime.now().microsecondsSinceEpoch.toString(),
      'title': _name.text.trim(),
      'saved': 0.0,
      'target': _target!,
      'notes': _notes.text.trim(),
      'targetDate':
          '${date.year}-${date.month.toString().padLeft(2, '0')}-'
          '${date.day.toString().padLeft(2, '0')}',
      'status': 'IN PROGRESS',
      'statusColor': const Color(0xFF059669),
      'isClaimed': false,
    };
    setState(() => _submitted = true);
    try {
      widget.onWalletCreated(wallet);
      if (mounted) Navigator.of(context).pop();
    } catch (_) {
      if (mounted) {
        setState(() => _submitted = false);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Unable to create the wallet. Please try again.'),
          ),
        );
      }
    }
  }

  InputDecoration _decoration(String hint, {Widget? prefix, Widget? suffix}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(fontSize: 13, color: Color(0xFF9CA3AF)),
      filled: true,
      fillColor: Colors.white,
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      prefixIcon: prefix,
      suffixIcon: suffix,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFF17633D), width: 1.5),
      ),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
    );
  }

  Widget _label(String label) => Padding(
    padding: const EdgeInsets.only(bottom: 6),
    child: Text(
      label,
      style: const TextStyle(
        fontSize: 10.5,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.3,
        color: Color(0xFF475569),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final compact = MediaQuery.sizeOf(context).width < 600;
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 7, sigmaY: 7),
      child: Dialog(
        backgroundColor: Colors.white,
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
                      const Expanded(
                        child: Text(
                          'Setup Target Wallet',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF07543D),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: const Color(0xFFF1F5F9),
                          borderRadius: BorderRadius.circular(9),
                        ),
                        child: IconButton(
                          tooltip: 'Close',
                          padding: EdgeInsets.zero,
                          onPressed: () => Navigator.of(context).pop(),
                          icon: const Icon(
                            LucideIcons.x,
                            size: 16,
                            color: Color(0xFF64748B),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  _label('PURPOSE / ITEM NAME'),
                  TextFormField(
                    controller: _name,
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
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF1E293B),
                    ),
                    decoration: _decoration(
                      'e.g. Office Printer, Future Stock, Buy a Pen',
                    ),
                    validator: (v) => v == null || v.trim().isEmpty
                        ? 'Enter a purpose or item name.'
                        : null,
                  ),
                  const SizedBox(height: 14),
                  _label('TARGET CAP AMOUNT (INR)'),
                  TextFormField(
                    controller: _amount,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    inputFormatters: [_WalletAmountFormatter()],
                    onChanged: (_) => setState(() {}),
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1E293B),
                    ),
                    decoration:
                        _decoration(
                          '0',
                          prefix: const Padding(
                            padding: EdgeInsets.only(left: 14, right: 8),
                            child: Text(
                              '₹',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF111827),
                              ),
                            ),
                          ),
                        ).copyWith(
                          prefixIconConstraints: const BoxConstraints(
                            minWidth: 32,
                            minHeight: 20,
                          ),
                        ),
                    validator: (_) =>
                        _target == null ||
                            !_target!.isFinite ||
                            _target! <= 0 ||
                            _target! > 999999999999.99
                        ? 'Enter a valid positive amount.'
                        : null,
                  ),
                  const SizedBox(height: 14),
                  _label('TARGET DATE (EXPIRY DATE)'),
                  TextFormField(
                    controller: _date,
                    readOnly: true,
                    onTap: _pickDate,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF475569),
                    ),
                    decoration: _decoration(
                      'dd-mm-yyyy',
                      suffix: IconButton(
                        tooltip: 'Choose target date',
                        onPressed: _pickDate,
                        icon: const Icon(
                          LucideIcons.calendar,
                          size: 16,
                          color: Color(0xFF475569),
                        ),
                      ),
                    ),
                    validator: (_) =>
                        _targetDate == null ? 'Choose a target date.' : null,
                  ),
                  const SizedBox(height: 14),
                  _label('DESCRIPTIVE NOTES'),
                  TextFormField(
                    controller: _notes,
                    minLines: 3,
                    maxLines: 4,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF1E293B),
                    ),
                    decoration: _decoration(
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
                        disabledBackgroundColor: const Color(0xFFCBD0DA),
                        disabledForegroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        'Activate Isolated Container',
                        style: TextStyle(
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
