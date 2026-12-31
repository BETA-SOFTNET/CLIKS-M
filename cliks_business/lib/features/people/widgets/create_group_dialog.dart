import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../core/localization/l10n_ext.dart';
import '../../../core/theme/app_colors.dart';
import '../../../widgets/app_inline_dropdown.dart';
import '../models/people_models.dart';
import '../providers/people_providers.dart';

class CreateGroupDialog extends ConsumerStatefulWidget {
  const CreateGroupDialog({super.key});

  @override
  ConsumerState<CreateGroupDialog> createState() => _CreateGroupDialogState();
}

class _InvitedPartnerDraft {
  final String name;
  final String email;
  final String role;

  const _InvitedPartnerDraft({
    required this.name,
    required this.email,
    required this.role,
  });
}

class _CreateGroupDialogState extends ConsumerState<CreateGroupDialog> {
  AppLocalizations? get _l10n =>
      Localizations.of<AppLocalizations>(context, AppLocalizations);

  String _localizedModel(String model) {
    final l = _l10n;
    if (l == null) return model;
    return switch (model) {
      'Business Syndicate' => l.peopleModelSyndicate,
      'Savings & Contribution Pool' => l.peopleModelSavings,
      'Project Expenses' => l.peopleModelProject,
      'Lending & Credit Circle' => l.peopleModelLending,
      _ => model,
    };
  }

  String _localizedRole(String role) {
    final l = _l10n;
    if (l == null) return role;
    return switch (role) {
      'Member' => l.peopleRoleMember,
      'Admin' => l.peopleRoleAdmin,
      'Viewer' => l.peopleRoleViewer,
      _ => role,
    };
  }

  static const List<String> _financialModels = <String>[
    'Business Syndicate',
    'Savings & Contribution Pool',
    'Project Expenses',
    'Lending & Credit Circle',
  ];
  static const List<String> _partnerRoles = <String>[
    'Member',
    'Admin',
    'Viewer',
  ];

  final _nameController = TextEditingController();
  final _targetAmountController = TextEditingController();
  final _descController = TextEditingController();
  final _partnerNameController = TextEditingController();
  final _partnerEmailController = TextEditingController();

  String _financialModel = _financialModels.first;
  String _partnerRole = _partnerRoles.first;
  final List<_InvitedPartnerDraft> _invitedPartners = [];

  String? _nameError;
  String? _partnerError;
  String? _submitError;
  bool _isSubmitting = false;

  @override
  void dispose() {
    _nameController.dispose();
    _targetAmountController.dispose();
    _descController.dispose();
    _partnerNameController.dispose();
    _partnerEmailController.dispose();
    super.dispose();
  }

  void _addPartner() {
    final pName = _partnerNameController.text.trim();
    final pEmail = _partnerEmailController.text.trim().toLowerCase();
    if (pEmail.isEmpty || !pEmail.contains('@')) {
      setState(
        () => _partnerError =
            _l10n?.peopleErrValidBnx ?? 'Enter a valid @bnxmail.com address.',
      );
      return;
    }
    if (_invitedPartners.any((p) => p.email == pEmail)) {
      setState(
        () => _partnerError =
            _l10n?.peopleErrPartnerAdded ?? 'Partner already added.',
      );
      return;
    }
    setState(() {
      _partnerError = null;
      _invitedPartners.add(
        _InvitedPartnerDraft(
          name: pName.isEmpty ? pEmail.split('@').first : pName,
          email: pEmail,
          role: _partnerRole,
        ),
      );
      _partnerNameController.clear();
      _partnerEmailController.clear();
    });
  }

  Future<void> _submit() async {
    if (_isSubmitting) return;

    final name = _nameController.text.trim();
    if (name.length < 2) {
      setState(
        () => _nameError =
            _l10n?.peopleErrGroupNameMin ??
            'Group name must be at least 2 characters',
      );
      return;
    }

    // Auto-save any partner entered in the input fields even if "Add" wasn't tapped.
    final pendingEmail = _partnerEmailController.text.trim();
    final pendingName = _partnerNameController.text.trim();
    if (pendingEmail.isNotEmpty || pendingName.isNotEmpty) {
      _addPartner();
      if (_partnerError != null) return;
    }

    setState(() {
      _nameError = null;
      _submitError = null;
      _isSubmitting = true;
    });

    String mapFinancialModelToType(String model) {
      switch (model) {
        case 'Savings & Contribution Pool':
          return 'savings_pool';
        case 'Project Expenses':
          return 'project_expenses';
        case 'Lending & Credit Circle':
          return 'lending_circle';
        case 'Business Syndicate':
        default:
          return 'syndicate';
      }
    }

    final targetAmount = double.tryParse(
      _targetAmountController.text.trim().replaceAll(',', ''),
    );

    try {
      final mutation = ref.read(peopleMutationProvider);
      final FinancialGroup created = await mutation.createGroup(
        name: name,
        description: _descController.text.trim(),
        groupType: mapFinancialModelToType(_financialModel),
        targetAmount: targetAmount,
      );
      for (final partner in _invitedPartners) {
        try {
          await mutation.inviteGroupMember(
            groupId: created.id,
            bnxmail: partner.email,
            name: partner.name,
            role: partner.role.toLowerCase(),
          );
        } catch (_) {
          // Group is created; continue inviting remaining partners.
        }
      }
      if (!mounted) return;
      Navigator.of(context).pop(created);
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
            _l10n?.peopleErrCreateGroup ??
            'Failed to create financial group. Please try again.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.sizeOf(context);
    final compact = screenSize.width < 600;
    final keyboardInset = MediaQuery.viewInsetsOf(context).bottom;
    final maxHeight =
        (screenSize.height - keyboardInset - (compact ? 24 : 48))
            .clamp(280.0, 860.0);

    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      insetPadding: EdgeInsets.symmetric(
        horizontal: compact ? 12 : 16,
        vertical: compact ? 12 : 24,
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 644, maxHeight: maxHeight),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: EdgeInsets.fromLTRB(
            compact ? 20 : 32,
            compact ? 20 : 32,
            compact ? 20 : 32,
            (compact ? 20 : 32) + (compact ? keyboardInset : 0),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE8F9F2),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(
                      LucideIcons.folderPlus,
                      size: 21,
                      color: Color(0xFF07543D),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _l10n?.peopleNewFinancialGroup ??
                              'New Financial Group',
                          style: const TextStyle(
                            fontSize: 21,
                            fontWeight: FontWeight.w800,
                            color: AppColors.darkText,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          _l10n?.peopleNewGroupSubtitle ??
                              'Create a shared syndicate or pool with '
                                  'verified @bnxmail.com partners.',
                          style: const TextStyle(
                            fontSize: 13,
                            color: Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    tooltip: _l10n?.peopleCloseDialogTooltip ?? 'Close dialog',
                    onPressed: _isSubmitting
                        ? null
                        : () => Navigator.of(context).pop(),
                    style: IconButton.styleFrom(
                      foregroundColor: const Color(0xFF17633D),
                      backgroundColor: const Color(0xFFF0F4F8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    icon: const Icon(LucideIcons.x, size: 18),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              if (_submitError case final message?) ...[
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFEF2F2),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: const Color(0xFFFECACA)),
                  ),
                  child: Text(
                    message,
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: Color(0xFFB91C1C),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],
              _field(
                label: _l10n?.peopleGroupTitleLabel ?? 'Group Title',
                isRequired: true,
                child: TextField(
                  controller: _nameController,
                  enabled: !_isSubmitting,
                  textCapitalization: TextCapitalization.sentences,
                  onChanged: (_) {
                    if (_nameError != null) setState(() => _nameError = null);
                  },
                  decoration: _decoration(
                    hint:
                        _l10n?.peopleHintGroupTitle ??
                        'e.g. Q4 Inventory Syndicate or Retail Expansion Pool',
                    error: _nameError,
                  ),
                ),
              ),
              const SizedBox(height: 18),
              _buildFinancialFields(),
              const SizedBox(height: 18),
              _field(
                label:
                    _l10n?.peopleDescPurposeLabel ?? 'Description & Purpose',
                child: TextField(
                  controller: _descController,
                  enabled: !_isSubmitting,
                  maxLines: 2,
                  decoration: _decoration(
                    hint:
                        _l10n?.peopleHintDescPurpose ??
                        'Outline capital objectives, expense boundaries, '
                            'or settlement frequency…',
                  ),
                ),
              ),
              const SizedBox(height: 24),
              _buildInvitePreview(),
              const SizedBox(height: 26),
              Row(
                children: [
                  Expanded(
                    flex: 7,
                    child: OutlinedButton(
                      onPressed: _isSubmitting
                          ? null
                          : () => Navigator.of(context).pop(),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFF17633D),
                        side: const BorderSide(color: Color(0xFFCBD7E4)),
                        minimumSize: const Size(0, 47),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(13),
                        ),
                      ),
                      child: Text(_l10n?.actionCancel ?? 'Cancel'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 13,
                    child: ElevatedButton(
                      onPressed: _isSubmitting ? null : _submit,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF17633D),
                        foregroundColor: Colors.white,
                        minimumSize: const Size(0, 47),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(13),
                        ),
                        elevation: 0,
                      ),
                      child: _isSubmitting
                          ? const SizedBox.square(
                              dimension: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Color(0xFF17633D),
                              ),
                            )
                          : Text(
                              _l10n?.peopleCreateGroupSendInvites ??
                                  'Create Group & Send Invites',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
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

  Widget _buildFinancialFields() {
    final model = _field(
      label: _l10n?.peopleGroupFinancialModel ?? 'Group Financial Model',
      child: AppInlineDropdown<String>(
        value: _financialModel,
        height: 44,
        borderRadius: 12,
        items: _financialModels
            .map(
              (m) => DropdownMenuItem<String>(
                value: m,
                child: Text(
                  _localizedModel(m),
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF17633D),
                  ),
                ),
              ),
            )
            .toList(),
        onChanged: _isSubmitting
            ? null
            : (val) {
                if (val != null) setState(() => _financialModel = val);
              },
      ),
    );
    final target = _field(
      label:
          _l10n?.peopleTargetPoolOptional ?? 'Target Pool Amount (Optional)',
      child: TextField(
        controller: _targetAmountController,
        enabled: !_isSubmitting,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')),
        ],
        decoration: _decoration(hint: 'e.g. 500000'),
      ),
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 410) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [model, const SizedBox(height: 18), target],
          );
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: model),
            const SizedBox(width: 12),
            Expanded(child: target),
          ],
        );
      },
    );
  }

  Widget _buildInvitePreview() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F7FA),
        border: Border.all(color: const Color(0xFFDCE5ED)),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  _l10n?.peopleInviteGroupPartners ??
                      'Invite Group Partners (Strictly @bnxmail.com)',
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.darkText,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                _l10n?.peopleInvitedCount(_invitedPartners.length) ??
                    '${_invitedPartners.length} invited',
                style: const TextStyle(fontSize: 12, color: Color(0xFF64748B)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          LayoutBuilder(
            builder: (context, constraints) {
              const roleWidth = 114.0;
              const addWidth = 64.0;
              const gap = 8.0;
              final inputWidth = constraints.maxWidth >= 480
                  ? (constraints.maxWidth - roleWidth - addWidth - 3 * gap) / 2
                  : constraints.maxWidth;

              return Wrap(
                spacing: gap,
                runSpacing: gap,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  SizedBox(
                    width: inputWidth,
                    child: TextField(
                      controller: _partnerNameController,
                      enabled: !_isSubmitting,
                      decoration:
                          _decoration(
                            hint: _l10n?.peopleHintPartnerName ?? 'Name',
                          ).copyWith(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 11,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: inputWidth,
                    child: TextField(
                      controller: _partnerEmailController,
                      enabled: !_isSubmitting,
                      keyboardType: TextInputType.emailAddress,
                      onChanged: (_) {
                        if (_partnerError != null) {
                          setState(() => _partnerError = null);
                        }
                      },
                      decoration: _decoration(hint: 'partner@bnxmail.com')
                          .copyWith(
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 11,
                            ),
                          ),
                    ),
                  ),
                  SizedBox(
                    width: roleWidth,
                    child: AppInlineDropdown<String>(
                      value: _partnerRole,
                      height: 42,
                      borderRadius: 12,
                      items: _partnerRoles
                          .map(
                            (r) => DropdownMenuItem<String>(
                              value: r,
                              child: Text(
                                _localizedRole(r),
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF17633D),
                                ),
                              ),
                            ),
                          )
                          .toList(),
                      onChanged: _isSubmitting
                          ? null
                          : (val) {
                              if (val != null) {
                                setState(() => _partnerRole = val);
                              }
                            },
                    ),
                  ),
                  SizedBox(
                    width: addWidth,
                    child: FilledButton(
                      onPressed: _isSubmitting ? null : _addPartner,
                      style: FilledButton.styleFrom(
                        minimumSize: const Size(0, 42),
                        padding: EdgeInsets.zero,
                        backgroundColor: const Color(0xFF17633D),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text(
                        _l10n?.peopleAdd ?? 'Add',
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
          if (_partnerError != null) ...[
            const SizedBox(height: 8),
            Text(
              _partnerError!,
              style: const TextStyle(
                fontSize: 11.5,
                color: Color(0xFFDC2626),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
          if (_invitedPartners.isNotEmpty) ...[
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _invitedPartners.map((p) {
                return Chip(
                  backgroundColor: Colors.white,
                  side: const BorderSide(color: Color(0xFFDCE5ED)),
                  label: Text(
                    '${p.name} (${p.email}) • ${_localizedRole(p.role)}',
                    style: const TextStyle(fontSize: 11.5),
                  ),
                  deleteIcon: const Icon(LucideIcons.x, size: 13),
                  onDeleted: _isSubmitting
                      ? null
                      : () => setState(() => _invitedPartners.remove(p)),
                );
              }).toList(),
            ),
          ],
          const SizedBox(height: 8),
          Text(
            _l10n?.peoplePartnerInviteNote ??
                'Partners will receive an invitation on their @bnxmail.com address.',
            style: const TextStyle(fontSize: 11.5, color: Color(0xFF64748B)),
          ),
        ],
      ),
    );
  }

  Widget _field({
    required String label,
    required Widget child,
    bool isRequired = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text.rich(
          TextSpan(
            text: label,
            children: [
              if (isRequired)
                const TextSpan(
                  text: ' *',
                  style: TextStyle(color: Color(0xFFDC2626)),
                ),
            ],
          ),
          style: const TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w700,
            color: Color(0xFF64748B),
          ),
        ),
        const SizedBox(height: 7),
        child,
      ],
    );
  }

  Widget _readOnlyField(
    String value, {
    bool selected = false,
    bool showChevron = false,
  }) {
    return InputDecorator(
      decoration: _decoration().copyWith(
        enabled: false,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 11,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 13,
                color: selected
                    ? const Color(0xFF17633D)
                    : const Color(0xFF94A3B8),
                fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
              ),
            ),
          ),
          if (showChevron) ...[
            const SizedBox(width: 4),
            const Icon(
              LucideIcons.chevronDown,
              size: 14,
              color: Color(0xFF527563),
            ),
          ],
        ],
      ),
    );
  }

  InputDecoration _decoration({String? hint, String? error}) {
    const outline = OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(12)),
      borderSide: BorderSide(color: Color(0xFFDCE5ED)),
    );
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(fontSize: 14, color: Color(0xFF94A3B8)),
      errorText: error,
      filled: true,
      fillColor: Colors.white,
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: outline,
      enabledBorder: outline,
      disabledBorder: outline,
      focusedBorder: outline.copyWith(
        borderSide: const BorderSide(color: Color(0xFF17633D), width: 1.5),
      ),
    );
  }
}
