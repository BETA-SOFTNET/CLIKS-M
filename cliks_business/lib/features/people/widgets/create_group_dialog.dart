import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../core/theme/app_colors.dart';
import '../models/people_models.dart';
import '../providers/people_providers.dart';

class CreateGroupDialog extends ConsumerStatefulWidget {
  const CreateGroupDialog({super.key});

  @override
  ConsumerState<CreateGroupDialog> createState() => _CreateGroupDialogState();
}

class _CreateGroupDialogState extends ConsumerState<CreateGroupDialog> {
  final _nameController = TextEditingController();
  final _descController = TextEditingController();

  String? _nameError;
  String? _submitError;
  bool _isSubmitting = false;

  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_isSubmitting) return;

    final name = _nameController.text.trim();
    if (name.length < 2) {
      setState(() => _nameError = 'Group name must be at least 2 characters');
      return;
    }

    setState(() {
      _nameError = null;
      _submitError = null;
      _isSubmitting = true;
    });

    try {
      final FinancialGroup created = await ref
          .read(peopleMutationProvider)
          .createGroup(name: name, description: _descController.text.trim());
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
        _submitError = 'Failed to create financial group. Please try again.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final compact = MediaQuery.sizeOf(context).width < 600;

    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: SizedBox(
        width: 644,
        child: SingleChildScrollView(
          padding: EdgeInsets.all(compact ? 20 : 32),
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
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'New Financial Group',
                          style: TextStyle(
                            fontSize: 21,
                            fontWeight: FontWeight.w800,
                            color: AppColors.darkText,
                          ),
                        ),
                        SizedBox(height: 3),
                        Text(
                          'Create a shared syndicate or pool with '
                          'verified @bnxmail.com partners.',
                          style: TextStyle(
                            fontSize: 13,
                            color: Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    tooltip: 'Close dialog',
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
                label: 'Group Title',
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
                        'e.g. Q4 Inventory Syndicate or Retail Expansion Pool',
                    error: _nameError,
                  ),
                ),
              ),
              const SizedBox(height: 18),
              _buildFinancialFields(),
              const SizedBox(height: 18),
              _field(
                label: 'Description & Purpose',
                child: TextField(
                  controller: _descController,
                  enabled: !_isSubmitting,
                  maxLines: 2,
                  decoration: _decoration(
                    hint:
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
                      child: const Text('Cancel'),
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
                          : const Text(
                              'Create Group',
                              textAlign: TextAlign.center,
                              style: TextStyle(fontWeight: FontWeight.w800),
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
      label: 'Group Financial Model',
      child: Tooltip(
        message: 'The financial model is a preview.',
        child: _readOnlyField(
          'Business Syndicate',
          selected: true,
          showChevron: true,
        ),
      ),
    );
    final target = _field(
      label: 'Target Pool Amount (Optional)',
      child: Tooltip(
        message: 'The target pool amount is a preview.',
        child: _readOnlyField('e.g. 500000'),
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
          const Row(
            children: [
              Expanded(
                child: Text(
                  'Invite Group Partners',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.darkText,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              SizedBox(width: 8),
              Text(
                '0 invited',
                style: TextStyle(fontSize: 12, color: Color(0xFF64748B)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          LayoutBuilder(
            builder: (context, constraints) {
              const roleWidth = 94.0;
              const addWidth = 56.0;
              const gap = 8.0;
              final inputWidth = constraints.maxWidth >= 460
                  ? (constraints.maxWidth - roleWidth - addWidth - 3 * gap) / 2
                  : constraints.maxWidth;

              return Wrap(
                spacing: gap,
                runSpacing: gap,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  SizedBox(width: inputWidth, child: _readOnlyField('Name')),
                  SizedBox(
                    width: inputWidth,
                    child: _readOnlyField('partner@bnxmail.com'),
                  ),
                  SizedBox(
                    width: roleWidth,
                    child: _readOnlyField(
                      'Member',
                      selected: true,
                      showChevron: true,
                    ),
                  ),
                  SizedBox(
                    width: addWidth,
                    child: FilledButton(
                      onPressed: null,
                      style: FilledButton.styleFrom(
                        minimumSize: const Size(0, 40),
                        padding: EdgeInsets.zero,
                        disabledBackgroundColor: const Color(0xFFE1EBE5),
                        disabledForegroundColor: const Color(0xFF527563),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text('Add'),
                    ),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 8),
          const Text(
            'Invite partners with an @bnxmail.com address after creating the group.',
            style: TextStyle(fontSize: 11.5, color: Color(0xFF64748B)),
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
