import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/localization/l10n_ext.dart';
import '../../../widgets/app_inline_dropdown.dart';

/// Statutory ICAI credential verification dialog opened from Settings -> FIN-PRO.
class IcaiVerificationDialog extends StatefulWidget {
  const IcaiVerificationDialog({
    super.key,
    required this.onSubmit,
    this.initialFullName = '',
    this.initialMembershipNo = '',
    this.initialFirmName = '',
    this.initialEmail = '',
    this.initialCopStatus = '',
    this.initialDesignation = '',
    this.initialRegion = '',
    this.initialAddress = '',
  });

  final Future<void> Function({
    required String fullName,
    required String membershipNo,
    required String firmName,
    required String email,
    required String copStatus,
    required String designation,
    required String regionalCouncil,
    required String officeAddress,
  }) onSubmit;

  final String initialFullName;
  final String initialMembershipNo;
  final String initialFirmName;
  final String initialEmail;
  final String initialCopStatus;
  final String initialDesignation;
  final String initialRegion;
  final String initialAddress;

  @override
  State<IcaiVerificationDialog> createState() => _IcaiVerificationDialogState();
}

class _IcaiVerificationDialogState extends State<IcaiVerificationDialog> {
  late final TextEditingController _nameController;
  late final TextEditingController _regNoController;
  late final TextEditingController _firmController;
  late final TextEditingController _emailController;
  late final TextEditingController _addressController;

  String _copStatus = 'Active (Holding Valid COP)';
  String _designation = 'Associate Member (ACA)';
  String _regionalCouncil = 'Southern India Regional Council (SIRC)';

  bool _submitting = false;
  String? _errorText;

  static const _copOptions = <String>[
    'Active (Holding Valid COP)',
    'Inactive / Under Transfer',
  ];

  static const _designationOptions = <String>[
    'Associate Member (ACA)',
    'Fellow Member (FCA)',
  ];

  static const _councilOptions = <String>[
    'Southern India Regional Council (SIRC)',
    'Western India Regional Council (WIRC)',
    'Northern India Regional Council (NIRC)',
    'Eastern India Regional Council (EIRC)',
    'Central India Regional Council (CIRC)',
  ];

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.initialFullName);
    _regNoController = TextEditingController(text: widget.initialMembershipNo);
    _firmController = TextEditingController(text: widget.initialFirmName);
    _emailController = TextEditingController(text: widget.initialEmail);
    _addressController = TextEditingController(text: widget.initialAddress);
    if (widget.initialCopStatus.toUpperCase().contains('INACTIVE')) {
      _copStatus = 'Inactive / Under Transfer';
    }
    if (_designationOptions.contains(widget.initialDesignation)) {
      _designation = widget.initialDesignation;
    }
    if (_councilOptions.contains(widget.initialRegion)) {
      _regionalCouncil = widget.initialRegion;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _regNoController.dispose();
    _firmController.dispose();
    _emailController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  Future<void> _handleSubmit() async {
    if (_submitting) return;
    final l10n = context.l10n;
    final fullName = _nameController.text.trim();
    final regNo = _regNoController.text.trim();
    final firmName = _firmController.text.trim();
    final email = _emailController.text.trim();

    if (fullName.isEmpty) {
      setState(() => _errorText = l10n.finProErrFullName);
      return;
    }
    if (!RegExp(r'^\d{6}$').hasMatch(regNo)) {
      setState(
        () => _errorText = l10n.finProErrRegNo,
      );
      return;
    }
    if (firmName.isEmpty) {
      setState(() => _errorText = l10n.finProErrFirmName);
      return;
    }
    if (email.isEmpty || !email.contains('@')) {
      setState(
        () => _errorText = l10n.finProErrProfEmail,
      );
      return;
    }

    setState(() {
      _submitting = true;
      _errorText = null;
    });

    try {
      await widget.onSubmit(
        fullName: fullName,
        membershipNo: regNo,
        firmName: firmName,
        email: email,
        copStatus: _copStatus,
        designation: _designation,
        regionalCouncil: _regionalCouncil,
        officeAddress: _addressController.text.trim(),
      );
      if (mounted) Navigator.of(context).pop(true);
    } catch (e) {
      if (mounted) {
        setState(() {
          _submitting = false;
          _errorText = e.toString().replaceFirst('Exception: ', '');
        });
      }
    }
  }

  Widget _fieldLabel(String label, {String? requiredSuffix}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: RichText(
        text: TextSpan(
          text: label,
          style: const TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w700,
            color: Color(0xFF14532D),
            fontFamily: 'Inter',
          ),
          children: requiredSuffix == null
              ? null
              : [
                  TextSpan(
                    text: requiredSuffix,
                    style: const TextStyle(
                      color: Color(0xFFDC2626),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String hintText) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: const TextStyle(
        color: Color(0xFF94A3B8),
        fontSize: 13,
        fontWeight: FontWeight.w400,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 13, vertical: 11),
      filled: true,
      fillColor: Colors.white,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFCBD5E1), width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFF2456E4), width: 1.4),
      ),
    );
  }

  Widget _dropdown({
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
    String Function(String)? labelBuilder,
  }) {
    return AppInlineDropdown<String>(
      value: value,
      height: 44,
      borderColor: const Color(0xFFCBD5E1),
      activeBorderColor: const Color(0xFF2456E4),
      items: items
          .map(
            (item) => DropdownMenuItem<String>(
              value: item,
              child: Text(
                labelBuilder != null ? labelBuilder(item) : item,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 13,
                  color: Color(0xFF1E293B),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          )
          .toList(),
      onChanged: onChanged,
    );
  }

  Widget _twoColOrStack({
    required bool isMobile,
    required Widget left,
    required Widget right,
  }) {
    if (isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          left,
          const SizedBox(height: 14),
          right,
        ],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: left),
        const SizedBox(width: 16),
        Expanded(child: right),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final screenSize = MediaQuery.sizeOf(context);
    final isMobile = screenSize.width < 600;
    final keyboardInset = MediaQuery.viewInsetsOf(context).bottom;
    final maxHeight =
        (screenSize.height - keyboardInset - (isMobile ? 24 : 48))
            .clamp(280.0, 800.0);

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(
        horizontal: isMobile ? 12 : 20,
        vertical: isMobile ? 12 : 20,
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 660, maxHeight: maxHeight),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.22),
                blurRadius: 28,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Dark Navy Header
              Container(
                color: const Color(0xFF0B162C),
                padding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 16 : 22,
                  vertical: isMobile ? 14 : 18,
                ),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E293B),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.1),
                        ),
                      ),
                      alignment: Alignment.center,
                      child: const Icon(
                        LucideIcons.award,
                        color: Color(0xFFF59E0B),
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.finProIcaiAuditTitle,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: isMobile ? 15 : 17,
                              fontWeight: FontWeight.w800,
                              height: 1.25,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            l10n.finProIcaiAuditSubtitle,
                            style: const TextStyle(
                              color: Color(0xFF94A3B8),
                              fontSize: 11.5,
                              height: 1.3,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    InkWell(
                      onTap: _submitting
                          ? null
                          : () => Navigator.of(context).pop(),
                      borderRadius: BorderRadius.circular(16),
                      child: const Padding(
                        padding: EdgeInsets.all(6),
                        child: Icon(
                          LucideIcons.x,
                          size: 18,
                          color: Color(0xFF94A3B8),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Scrollable Form Body
              Flexible(
                child: SingleChildScrollView(
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  padding: EdgeInsets.fromLTRB(
                    isMobile ? 16 : 24,
                    isMobile ? 16 : 20,
                    isMobile ? 16 : 24,
                    16,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (_errorText != null) ...[
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 10,
                          ),
                          margin: const EdgeInsets.only(bottom: 14),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFEF2F2),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: const Color(0xFFFECACA),
                            ),
                          ),
                          child: Text(
                            _errorText!,
                            style: const TextStyle(
                              color: Color(0xFFB91C1C),
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                      _twoColOrStack(
                        isMobile: isMobile,
                        left: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _fieldLabel(l10n.finProIcaiFullName, requiredSuffix: ' *'),
                            TextField(
                              controller: _nameController,
                              textCapitalization: TextCapitalization.words,
                              style: const TextStyle(
                                fontSize: 13,
                                color: Color(0xFF0F172A),
                              ),
                              decoration: _inputDecoration(
                                l10n.finProIcaiFullNameHint,
                              ),
                            ),
                          ],
                        ),
                        right: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _fieldLabel(
                              l10n.finProIcaiMembershipNo,
                              requiredSuffix: ' * (6 Digits)',
                            ),
                            TextField(
                              controller: _regNoController,
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                                LengthLimitingTextInputFormatter(6),
                              ],
                              style: const TextStyle(
                                fontSize: 13,
                                color: Color(0xFF0F172A),
                                letterSpacing: 0.6,
                                fontFamily: 'monospace',
                              ),
                              decoration: _inputDecoration('e.g. 084921'),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      _twoColOrStack(
                        isMobile: isMobile,
                        left: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _fieldLabel(
                              l10n.finProIcaiFirmName,
                              requiredSuffix: ' *',
                            ),
                            TextField(
                              controller: _firmController,
                              textCapitalization: TextCapitalization.words,
                              style: const TextStyle(
                                fontSize: 13,
                                color: Color(0xFF0F172A),
                              ),
                              decoration: _inputDecoration(
                                l10n.finProIcaiFirmNameHint,
                              ),
                            ),
                          ],
                        ),
                        right: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _fieldLabel(
                              l10n.finProIcaiEmail,
                              requiredSuffix: ' *',
                            ),
                            TextField(
                              controller: _emailController,
                              keyboardType: TextInputType.emailAddress,
                              style: const TextStyle(
                                fontSize: 13,
                                color: Color(0xFF0F172A),
                              ),
                              decoration: _inputDecoration(
                                'e.g. ca.sharma@bnxmail.com',
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      _twoColOrStack(
                        isMobile: isMobile,
                        left: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _fieldLabel(l10n.finProIcaiCopStatusLabel),
                            _dropdown(
                              value: _copStatus,
                              items: _copOptions,
                              labelBuilder: (v) => v == 'Active (Holding Valid COP)'
                                  ? l10n.finProCopActiveValid
                                  : l10n.finProCopInactiveTransfer,
                              onChanged: (val) {
                                if (val != null) {
                                  setState(() => _copStatus = val);
                                }
                              },
                            ),
                          ],
                        ),
                        right: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _fieldLabel(l10n.finProIcaiDesigClassLabel),
                            _dropdown(
                              value: _designation,
                              items: _designationOptions,
                              labelBuilder: (v) => v == 'Associate Member (ACA)'
                                  ? l10n.finProDesigAca
                                  : l10n.finProDesigFca,
                              onChanged: (val) {
                                if (val != null) {
                                  setState(() => _designation = val);
                                }
                              },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      _fieldLabel(l10n.finProIcaiJurisdictionLabel),
                      _dropdown(
                        value: _regionalCouncil,
                        items: _councilOptions,
                        onChanged: (val) {
                          if (val != null) {
                            setState(() => _regionalCouncil = val);
                          }
                        },
                      ),
                      const SizedBox(height: 14),
                      _fieldLabel(l10n.finProIcaiRegOfficeLabel),
                      TextField(
                        controller: _addressController,
                        minLines: 3,
                        maxLines: 4,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Color(0xFF0F172A),
                          height: 1.4,
                        ),
                        decoration: _inputDecoration(
                          l10n.finProIcaiRegOfficeHint,
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Action Buttons
                      if (isMobile)
                        Row(
                          children: [
                            Expanded(
                              flex: 2,
                              child: OutlinedButton(
                                onPressed: _submitting
                                    ? null
                                    : () => Navigator.of(context).pop(),
                                style: OutlinedButton.styleFrom(
                                  backgroundColor: const Color(0xFFF1F5F9),
                                  foregroundColor: const Color(0xFF334155),
                                  side: const BorderSide(
                                    color: Color(0xFFE2E8F0),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 12,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                child: Text(
                                  l10n.finProCancel,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              flex: 5,
                              child: ElevatedButton(
                                onPressed: _submitting ? null : _handleSubmit,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF2456E4),
                                  foregroundColor: Colors.white,
                                  elevation: 0,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 12,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                child: _submitting
                                    ? const SizedBox(
                                        width: 18,
                                        height: 18,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: Colors.white,
                                        ),
                                      )
                                    : FittedBox(
                                        fit: BoxFit.scaleDown,
                                        child: Text(
                                          l10n.finProIcaiSubmitInstitutional,
                                          style: const TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ),
                              ),
                            ),
                          ],
                        )
                      else
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            OutlinedButton(
                              onPressed: _submitting
                                  ? null
                                  : () => Navigator.of(context).pop(),
                              style: OutlinedButton.styleFrom(
                                backgroundColor: const Color(0xFFF1F5F9),
                                foregroundColor: const Color(0xFF334155),
                                side: const BorderSide(
                                  color: Color(0xFFE2E8F0),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 12,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: Text(
                                l10n.finProCancel,
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            ElevatedButton(
                              onPressed: _submitting ? null : _handleSubmit,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF2456E4),
                                foregroundColor: Colors.white,
                                elevation: 0,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 12,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: _submitting
                                  ? const SizedBox(
                                      width: 18,
                                      height: 18,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: Colors.white,
                                      ),
                                    )
                                  : Text(
                                      l10n.finProIcaiSubmitInstitutional,
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
