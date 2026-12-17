import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../models/split_models.dart';
import '../providers/split_providers.dart';

class CreateSplitTicketDialog extends ConsumerStatefulWidget {
  const CreateSplitTicketDialog({super.key});

  @override
  ConsumerState<CreateSplitTicketDialog> createState() =>
      _CreateSplitTicketDialogState();
}

class _CreateSplitTicketDialogState
    extends ConsumerState<CreateSplitTicketDialog> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _participantNameController = TextEditingController();
  final _participantEmailController = TextEditingController();

  String _selectedCurrency = 'INR (₹)';
  String _selectedRole = 'Edit Access';
  bool _isSubmitting = false;
  String? _submitError;

  final List<Map<String, String>> _participants = [];

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _participantNameController.dispose();
    _participantEmailController.dispose();
    super.dispose();
  }

  void _addParticipant() {
    final name = _participantNameController.text.trim();
    final email = _participantEmailController.text.trim();
    if (name.isEmpty || email.isEmpty) {
      setState(
        () => _submitError =
            'Enter both participant name and @bnxmail.com email.',
      );
      return;
    }

    setState(() {
      _submitError = null;
      _participants.add({
        'name': name,
        'bnxmail': email,
        'role': _selectedRole,
      });
      _participantNameController.clear();
      _participantEmailController.clear();
    });
  }

  Future<void> _submit() async {
    if (_isSubmitting) return;

    final title = _titleController.text.trim();
    if (title.isEmpty) {
      setState(() => _submitError = 'Please enter a ticket title.');
      return;
    }

    setState(() {
      _isSubmitting = true;
      _submitError = null;
    });

    final payloadParticipants = _participants
        .map(
          (p) => <String, String>{
            'name': p['name'] ?? '',
            'bnxmail': p['bnxmail'] ?? '',
          },
        )
        .toList();

    try {
      final SplitGroup created = await ref
          .read(splitMutationProvider)
          .createSplit(title: title, participants: payloadParticipants);
      if (!mounted) return;
      Navigator.of(context).pop(created);
    } on SplitMutationException catch (e) {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _submitError = e.message;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _submitError = 'Failed to create split ticket. Please try again.';
      });
    }
  }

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
          constraints: BoxConstraints(
            maxWidth: 460,
            maxHeight: MediaQuery.sizeOf(context).height * 0.88,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(22, 20, 18, 14),
                child: Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Create Split Ticket',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF07543D),
                        ),
                      ),
                    ),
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
                        onPressed: _isSubmitting
                            ? null
                            : () => Navigator.of(context).pop(),
                        icon: const Icon(
                          LucideIcons.x,
                          size: 16,
                          color: Color(0xFF64748B),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Flexible(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(22, 4, 22, 22),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (_submitError != null) ...[
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(10),
                          margin: const EdgeInsets.only(bottom: 12),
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
                      _buildLabel('TICKET TITLE'),
                      TextField(
                        controller: _titleController,
                        enabled: !_isSubmitting,
                        style: const TextStyle(fontSize: 13),
                        decoration: _inputDecoration(
                          'e.g. Goa Trip, Office lunch split',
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
                                _buildLabel('GROUP CURRENCY'),
                                Container(
                                  height: 42,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                      color: const Color(0xFFE5E7EB),
                                    ),
                                  ),
                                  child: DropdownButtonHideUnderline(
                                    child: DropdownButton<String>(
                                      value: _selectedCurrency,
                                      isExpanded: true,
                                      icon: const Icon(
                                        LucideIcons.chevronDown,
                                        size: 15,
                                        color: Color(0xFF64748B),
                                      ),
                                      style: const TextStyle(
                                        fontSize: 13,
                                        color: Color(0xFF0F172A),
                                      ),
                                      items: const [
                                        DropdownMenuItem(
                                          value: 'INR (₹)',
                                          child: Text('INR (₹)'),
                                        ),
                                        DropdownMenuItem(
                                          value: 'USD (\$)',
                                          child: Text('USD (\$)'),
                                        ),
                                        DropdownMenuItem(
                                          value: 'EUR (€)',
                                          child: Text('EUR (€)'),
                                        ),
                                      ],
                                      onChanged: _isSubmitting
                                          ? null
                                          : (val) {
                                              if (val != null) {
                                                setState(
                                                  () => _selectedCurrency = val,
                                                );
                                              }
                                            },
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildLabel('DESCRIPTION'),
                                TextField(
                                  controller: _descriptionController,
                                  enabled: !_isSubmitting,
                                  style: const TextStyle(fontSize: 13),
                                  decoration: _inputDecoration(
                                    'Optional details',
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              'PARTICIPANTS (${_participants.length + 1})',
                              style: const TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.3,
                                color: Color(0xFF475569),
                              ),
                            ),
                          ),
                          const Text(
                            'Strictly @bnxmail.com',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF17633D),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _participantNameController,
                        enabled: !_isSubmitting,
                        style: const TextStyle(fontSize: 13),
                        decoration: _inputDecoration(
                          'Participant Name (e.g. Karthik)',
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _participantEmailController,
                              enabled: !_isSubmitting,
                              style: const TextStyle(fontSize: 12.5),
                              decoration: _inputDecoration(
                                'member@bnxmail.com',
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            height: 40,
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: const Color(0xFFE5E7EB),
                              ),
                            ),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                value: _selectedRole,
                                icon: const Icon(
                                  LucideIcons.chevronDown,
                                  size: 14,
                                  color: Color(0xFF64748B),
                                ),
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF334155),
                                ),
                                items: const [
                                  DropdownMenuItem(
                                    value: 'Edit Access',
                                    child: Text('Edit Access'),
                                  ),
                                  DropdownMenuItem(
                                    value: 'View Only',
                                    child: Text('View Only'),
                                  ),
                                  DropdownMenuItem(
                                    value: 'Admin',
                                    child: Text('Admin'),
                                  ),
                                ],
                                onChanged: _isSubmitting
                                    ? null
                                    : (val) {
                                        if (val != null) {
                                          setState(() => _selectedRole = val);
                                        }
                                      },
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          ElevatedButton(
                            onPressed: _isSubmitting ? null : _addParticipant,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFE8F7EE),
                              foregroundColor: const Color(0xFF17633D),
                              elevation: 0,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 11,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              textStyle: const TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            child: const Text('+ Add'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Container(
                        margin: const EdgeInsets.only(bottom: 6),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 9,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF1FAF4),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: const Color(0xFFD1FAE5)),
                        ),
                        child: Row(
                          children: [
                            const Expanded(
                              child: Text(
                                'You',
                                style: TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF17633D),
                                ),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 9,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFF17633D),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Text(
                                'Owner & Admin',
                                style: TextStyle(
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      ...List<Widget>.generate(_participants.length, (i) {
                        final p = _participants[i];
                        return Container(
                          margin: const EdgeInsets.only(bottom: 6),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 9,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF1FAF4),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: const Color(0xFFD1FAE5)),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  '${p['name']} (${p['bnxmail']})',
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF17633D),
                                  ),
                                ),
                              ),
                              InkWell(
                                onTap: _isSubmitting
                                    ? null
                                    : () => setState(
                                        () => _participants.removeAt(i),
                                      ),
                                child: const Icon(
                                  LucideIcons.x,
                                  size: 14,
                                  color: Color(0xFF64748B),
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        height: 44,
                        child: ElevatedButton(
                          onPressed: _isSubmitting ? null : _submit,
                          style: ElevatedButton.styleFrom(
                            elevation: 0,
                            backgroundColor: const Color(0xFF17633D),
                            foregroundColor: Colors.white,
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
                              : const Text(
                                  'Create Ticket',
                                  style: TextStyle(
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
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 10.5,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.3,
          color: Color(0xFF475569),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(fontSize: 12.5, color: Color(0xFF9CA3AF)),
      filled: true,
      fillColor: Colors.white,
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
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
}
