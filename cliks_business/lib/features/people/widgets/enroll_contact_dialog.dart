import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../core/localization/l10n_ext.dart';
import '../../../core/theme/app_colors.dart';
import '../models/people_models.dart';
import '../providers/people_providers.dart';

class EnrollContactDialog extends ConsumerStatefulWidget {
  final PeopleContact? existingContact;
  final ValueChanged<PeopleContact>? onSaved;
  final Function(Map<String, dynamic>)? onContactCreated;

  const EnrollContactDialog({
    super.key,
    this.existingContact,
    this.onSaved,
    this.onContactCreated,
  });

  @override
  ConsumerState<EnrollContactDialog> createState() =>
      _EnrollContactDialogState();
}

class _EnrollContactDialogState extends ConsumerState<EnrollContactDialog> {
  AppLocalizations? get _l10n =>
      Localizations.of<AppLocalizations>(context, AppLocalizations);

  String _localizedRole(String raw) {
    final l = _l10n;
    if (l == null) return raw;
    switch (raw) {
      case 'Friend':
        return l.peopleRoleFriend;
      case 'Family':
        return l.peopleRoleFamily;
      case 'Colleague':
        return l.peopleRoleColleague;
      case 'Business Partner':
        return l.peopleRoleBusinessPartner;
      case 'Client':
        return l.peopleRoleClient;
      case 'Vendor':
        return l.peopleRoleVendor;
      case 'Other':
        return l.incomeCatOther;
      default:
        return raw;
    }
  }

  static const List<String> _roleOptions = <String>[
    'Friend',
    'Family',
    'Colleague',
    'Business Partner',
    'Client',
    'Vendor',
    'Other',
  ];

  late final TextEditingController _nameController;
  late final TextEditingController _companyController;
  late final TextEditingController _phoneController;
  late final TextEditingController _bnxmailController;

  late String _roleType;
  String? _nameError;
  String? _phoneError;
  String? _emailError;
  String? _submitError;
  bool _isSubmitting = false;

  bool get _isEditing => widget.existingContact != null;

  @override
  void initState() {
    super.initState();
    final existing = widget.existingContact;
    _nameController = TextEditingController(text: existing?.name ?? '');
    _companyController = TextEditingController(text: existing?.company ?? '');
    _phoneController = TextEditingController(
      text: (existing?.phone ?? '').replaceAll(RegExp(r'\D'), ''),
    );
    _bnxmailController = TextEditingController(
      text: existing?.displayEmail ?? '',
    );
    final existingRole = existing?.classification?.trim();
    if (existingRole != null && existingRole.isNotEmpty) {
      final matched = _roleOptions.firstWhere(
        (r) => r.toLowerCase() == existingRole.toLowerCase(),
        orElse: () => existingRole,
      );
      _roleType = matched;
    } else {
      _roleType = _roleOptions.first;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _companyController.dispose();
    _phoneController.dispose();
    _bnxmailController.dispose();
    super.dispose();
  }

  Future<void> _validateAndSubmit() async {
    if (_isSubmitting) return;

    bool isValid = true;
    String? nameErr;
    String? phoneErr;
    String? emailErr;

    final rawName = _nameController.text.trim();
    if (rawName.isEmpty) {
      nameErr =
          _l10n?.peopleErrNameRequired ?? 'Full identity name is required';
      isValid = false;
    } else if (rawName.length < 2) {
      nameErr =
          _l10n?.peopleErrNameMin ?? 'Name must be at least 2 characters';
      isValid = false;
    }

    final rawPhone = _phoneController.text.trim();
    final phoneDigits = rawPhone.replaceAll(RegExp(r'\D'), '');
    if (rawPhone.isEmpty) {
      phoneErr = _l10n?.peopleErrPhoneRequired ?? 'Mobile number is required';
      isValid = false;
    } else if (phoneDigits.length < 7 || phoneDigits.length > 15) {
      phoneErr = _l10n?.peopleErrPhoneInvalid ?? 'Enter a valid phone number';
      isValid = false;
    }

    final rawEmail = _bnxmailController.text.trim().toLowerCase();
    final emailRegex = RegExp(r'^[\w\.-]+@bnxmail\.com$');
    if (rawEmail.isEmpty) {
      emailErr =
          _l10n?.peopleErrEmailRequired ??
          'E-mail (@bnxmail.com) address is required';
      isValid = false;
    } else if (!emailRegex.hasMatch(rawEmail)) {
      emailErr =
          _l10n?.peopleErrEmailBnx ??
          'Only @bnxmail.com accepted (e.g. name@bnxmail.com)';
      isValid = false;
    }

    setState(() {
      _nameError = nameErr;
      _phoneError = phoneErr;
      _emailError = emailErr;
      _submitError = null;
    });

    if (!isValid) return;

    setState(() => _isSubmitting = true);

    final rawCompany = _companyController.text.trim();
    try {
      final mutation = ref.read(peopleMutationProvider);
      final PeopleContact saved = _isEditing
          ? await mutation.updatePerson(
              personId: widget.existingContact!.id,
              name: rawName,
              roleType: _roleType,
              company: rawCompany.isEmpty ? null : rawCompany,
              phone: rawPhone,
              bnxmail: rawEmail,
            )
          : await mutation.createPerson(
              name: rawName,
              roleType: _roleType,
              company: rawCompany.isEmpty ? null : rawCompany,
              phone: rawPhone,
              bnxmail: rawEmail,
            );

      if (!mounted) return;
      widget.onSaved?.call(saved);
      widget.onContactCreated?.call(<String, dynamic>{
        'id': saved.id,
        'name': saved.name,
        'role_type': saved.classification ?? _roleType.toLowerCase(),
        'company': saved.company ?? rawCompany,
        'phone': saved.phone ?? rawPhone,
        'email': saved.displayEmail.isEmpty ? rawEmail : saved.displayEmail,
        'bnxmail': saved.displayEmail.isEmpty ? rawEmail : saved.displayEmail,
        'status': saved.status ?? 'pending',
      });
      Navigator.of(context).pop(saved);
    } on PeopleMutationException catch (e) {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _submitError = e.message;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _submitError =
            _l10n?.peopleErrSaveContact ??
            'Failed to save contact. Please try again.';
      });
    }
  }

  Future<void> _pickNetworkRoleMobile(List<String> roleItems) async {
    FocusScope.of(context).unfocus();
    final selected = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetCtx) {
        return SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 14),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 4,
                  ),
                  child: Text(
                    _l10n?.peopleSelectNetworkRole ?? 'Select Network Role',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF07543D),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                ...roleItems.map((role) {
                  final isSelected = role == _roleType;
                  return InkWell(
                    onTap: () => Navigator.of(sheetCtx).pop(role),
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 13,
                      ),
                      margin: const EdgeInsets.only(bottom: 4),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFFE8F7EE)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              _localizedRole(role),
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: isSelected
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                                color: isSelected
                                    ? const Color(0xFF17633D)
                                    : AppColors.darkText,
                              ),
                            ),
                          ),
                          if (isSelected)
                            const Icon(
                              LucideIcons.check,
                              size: 18,
                              color: Color(0xFF17633D),
                            ),
                        ],
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
        );
      },
    );
    if (selected != null && mounted) {
      setState(() => _roleType = selected);
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final keyboardInset = MediaQuery.viewInsetsOf(context).bottom;
    final isMobile = screenWidth < 600;
    final roleItems = _roleOptions.contains(_roleType)
        ? _roleOptions
        : <String>[_roleType, ..._roleOptions];

    return Dialog(
      backgroundColor: Colors.white,
      alignment: isMobile ? Alignment.bottomCenter : Alignment.center,
      shape: RoundedRectangleBorder(
        borderRadius: isMobile
            ? const BorderRadius.only(
                topLeft: Radius.circular(28),
                topRight: Radius.circular(28),
              )
            : BorderRadius.circular(20),
      ),
      insetPadding: isMobile
          ? EdgeInsets.zero
          : const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: isMobile ? double.infinity : 480,
          maxHeight: isMobile
              ? (screenHeight - keyboardInset).clamp(280.0, screenHeight * 0.92)
              : screenHeight * 0.9,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isMobile)
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(top: 10, bottom: 4),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 18, 16, 12),
              child: Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE8F7EE),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      LucideIcons.userPlus,
                      size: 18,
                      color: Color(0xFF17633D),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _isEditing
                              ? (_l10n?.peopleUpdateContactTitle ??
                                    'Update People Contact')
                              : (_l10n?.peopleEnrollContactTitle ??
                                    'Enroll New Contact'),
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF07543D),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          _l10n?.peopleEnrollSubtitle ??
                              'Connect using their verified @bnxmail.com address.',
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: _isSubmitting
                        ? null
                        : () => Navigator.of(context).pop(),
                    icon: const Icon(LucideIcons.x, size: 18),
                    color: AppColors.secondaryText,
                  ),
                ],
              ),
            ),
            const Divider(height: 1, color: AppColors.border),
            Flexible(
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                padding: const EdgeInsets.all(22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (_submitError != null) ...[
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        margin: const EdgeInsets.only(bottom: 16),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFEF2F2),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: const Color(0xFFFECACA)),
                        ),
                        child: Text(
                          _submitError!,
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: Color(0xFFB91C1C),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                    _buildFieldLabel(
                      _l10n?.peopleFullIdentityNameRequired ??
                          'Full Identity Name *',
                    ),
                    _buildTextField(
                      controller: _nameController,
                      hint: _l10n?.peopleHintIdentityName ?? 'e.g. Karthik',
                      errorText: _nameError,
                      onChanged: (_) {
                        if (_nameError != null) {
                          setState(() => _nameError = null);
                        }
                      },
                    ),
                    const SizedBox(height: 14),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildFieldLabel(
                                _l10n?.peopleNetworkRoleRequired ??
                                    'Network Role *',
                              ),
                              if (isMobile)
                                InkWell(
                                  onTap: _isSubmitting
                                      ? null
                                      : () => _pickNetworkRoleMobile(roleItems),
                                  borderRadius: BorderRadius.circular(10),
                                  child: Container(
                                    width: double.infinity,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 12,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(
                                        color: AppColors.border,
                                      ),
                                    ),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            _localizedRole(_roleType),
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              fontSize: 13,
                                              color: AppColors.darkText,
                                            ),
                                          ),
                                        ),
                                        const Icon(
                                          LucideIcons.chevronDown,
                                          size: 16,
                                          color: Color(0xFF64748B),
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                              else
                                DropdownButtonFormField<String>(
                                  initialValue: _roleType,
                                  isExpanded: true,
                                  borderRadius: BorderRadius.circular(12),
                                  decoration: InputDecoration(
                                    filled: true,
                                    fillColor: Colors.white,
                                    isDense: true,
                                    contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 11,
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10),
                                      borderSide: const BorderSide(
                                        color: AppColors.border,
                                      ),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10),
                                      borderSide: const BorderSide(
                                        color: AppColors.border,
                                      ),
                                    ),
                                  ),
                                  items: roleItems
                                      .map(
                                        (role) => DropdownMenuItem<String>(
                                          value: role,
                                          child: Text(
                                            _localizedRole(role),
                                            style: const TextStyle(
                                              fontSize: 13,
                                            ),
                                          ),
                                        ),
                                      )
                                      .toList(),
                                  onChanged: _isSubmitting
                                      ? null
                                      : (val) {
                                          if (val != null) {
                                            setState(() => _roleType = val);
                                          }
                                        },
                                ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildFieldLabel(
                                _l10n?.peopleCompanyLabel ?? 'Company Label',
                              ),
                              _buildTextField(
                                controller: _companyController,
                                hint:
                                    _l10n?.peopleHintCompany ??
                                    'e.g. Dunder Mifflin',
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    _buildFieldLabel(
                      _l10n?.peoplePhoneContactRequired ?? 'Phone Contact *',
                    ),
                    _buildTextField(
                      controller: _phoneController,
                      hint: '+91 ...',
                      errorText: _phoneError,
                      keyboardType: TextInputType.phone,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(15),
                      ],
                      onChanged: (_) {
                        if (_phoneError != null) {
                          setState(() => _phoneError = null);
                        }
                      },
                    ),
                    const SizedBox(height: 14),
                    _buildFieldLabel(
                      _l10n?.peopleEmailBnxRequired ??
                          'E-Mail Address (bnxmail) *',
                    ),
                    _buildTextField(
                      controller: _bnxmailController,
                      hint: 'username@bnxmail.com',
                      errorText: _emailError,
                      keyboardType: TextInputType.emailAddress,
                      onChanged: (_) {
                        if (_emailError != null) {
                          setState(() => _emailError = null);
                        }
                      },
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(
                          LucideIcons.mail,
                          size: 13,
                          color: Color(0xFF64748B),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            _l10n?.peopleOnlyBnxAcceptedNote ??
                                'Only @bnxmail.com accepted. Request will be sent for approval.',
                            style: const TextStyle(
                              fontSize: 11.5,
                              color: Color(0xFF64748B),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 22),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _isSubmitting ? null : _validateAndSubmit,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF17633D),
                          foregroundColor: Colors.white,
                          disabledBackgroundColor: const Color(
                            0xFF17633D,
                          ).withValues(alpha: 0.6),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          elevation: 0,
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
                                _isEditing
                                    ? (_l10n?.actionSaveChanges ??
                                          'Save Changes')
                                    : (_l10n?.peopleCreateContactNode ??
                                          'Create Contact Node'),
                                style: const TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFieldLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: Color(0xFF334155),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    String? errorText,
    TextInputType? keyboardType,
    List<TextInputFormatter>? inputFormatters,
    ValueChanged<String>? onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: controller,
          autofocus: false,
          enabled: !_isSubmitting,
          keyboardType: keyboardType,
          inputFormatters: inputFormatters,
          onChanged: onChanged,
          style: const TextStyle(fontSize: 13.5, color: AppColors.darkText),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(fontSize: 13, color: Color(0xFF94A3B8)),
            filled: true,
            fillColor: Colors.white,
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 12,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(
                color: errorText != null
                    ? const Color(0xFFEF4444)
                    : AppColors.border,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(
                color: errorText != null
                    ? const Color(0xFFEF4444)
                    : AppColors.border,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(
                color: errorText != null
                    ? const Color(0xFFEF4444)
                    : const Color(0xFF17633D),
                width: 1.5,
              ),
            ),
          ),
        ),
        if (errorText != null) ...[
          const SizedBox(height: 5),
          Text(
            errorText,
            style: const TextStyle(
              fontSize: 11.5,
              color: Color(0xFFDC2626),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ],
    );
  }
}
