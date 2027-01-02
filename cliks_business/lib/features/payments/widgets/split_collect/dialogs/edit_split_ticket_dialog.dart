import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../../../core/localization/l10n_ext.dart';
import '../../../models/split_models.dart';
import '../../../providers/split_providers.dart';
import '../../../providers/transaction_providers.dart';

class EditSplitTicketDialog extends StatefulWidget {
  const EditSplitTicketDialog({
    super.key,
    required this.group,
    required this.accountKey,
    required this.ref,
  });

  final SplitGroup group;
  final String? accountKey;
  final WidgetRef ref;

  @override
  State<EditSplitTicketDialog> createState() => _EditSplitTicketDialogState();
}

class _EditSplitTicketDialogState extends State<EditSplitTicketDialog> {
  late final TextEditingController _titleCtrl;
  late final TextEditingController _descCtrl;
  final TextEditingController _partNameCtrl = TextEditingController();
  final TextEditingController _partEmailCtrl = TextEditingController();

  late String _currency;
  String _accessRole = 'Edit Access';
  late List<SplitParticipant> _participants;
  final List<String> _pendingInvites = [];
  String? _err;
  bool _isSubmitting = false;

  static const List<(String, String)> _currencies = [
    ('INR', 'INR (₹)'),
    ('USD', 'USD (\$)'),
    ('EUR', 'EUR (€)'),
    ('GBP', 'GBP (£)'),
  ];

  @override
  void initState() {
    super.initState();
    _titleCtrl = TextEditingController(text: widget.group.title);
    _descCtrl = TextEditingController(text: widget.group.description ?? '');
    final curr = (widget.group.currency ?? 'INR').toUpperCase();
    _currency = _currencies.any((c) => c.$1 == curr) ? curr : 'INR';
    _participants = List<SplitParticipant>.from(widget.group.participants);
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    _partNameCtrl.dispose();
    _partEmailCtrl.dispose();
    super.dispose();
  }

  AppLocalizations? get _l10n =>
      Localizations.of<AppLocalizations>(context, AppLocalizations);

  void _addParticipantLocally() {
    final l = _l10n;
    final email = _partEmailCtrl.text.trim().toLowerCase();
    final name = _partNameCtrl.text.trim();
    if (!RegExp(
      r'^[a-zA-Z0-9._%+-]+@bnxmail\.com$',
      caseSensitive: false,
    ).hasMatch(email)) {
      setState(
        () => _err =
            l?.splitOnlyBnxAllowed ??
            'Only @bnxmail.com email addresses are allowed.',
      );
      return;
    }
    if (_participants.any(
      (p) => (p.bnxmail ?? '').toLowerCase() == email.toLowerCase(),
    )) {
      setState(
        () => _err =
            l?.splitParticipantAlreadyAdded ?? 'Participant already added.',
      );
      return;
    }
    setState(() {
      _err = null;
      _pendingInvites.add(email);
      _participants.add(
        SplitParticipant(
          name: name.isEmpty ? email.split('@').first : name,
          bnxmail: email,
          role: _accessRole,
        ),
      );
      _partNameCtrl.clear();
      _partEmailCtrl.clear();
    });
  }

  Future<void> _saveChanges() async {
    final l = _l10n;
    final title = _titleCtrl.text.trim();
    if (title.isEmpty) {
      setState(
        () => _err =
            l?.splitErrTicketTitleRequired ?? 'Ticket title is required.',
      );
      return;
    }
    if (widget.ref.read(transactionAccountContextProvider).userAccountKey !=
        widget.accountKey) {
      setState(
        () => _err =
            l?.peopleErrAccountChanged ??
            'The active account changed. Reopen this form to continue.',
      );
      return;
    }

    setState(() {
      _isSubmitting = true;
      _err = null;
    });

    try {
      final mutation = widget.ref.read(splitMutationProvider);
      await mutation.updateSplit(
        splitId: widget.group.id,
        title: title,
        description: _descCtrl.text.trim(),
      );
      for (final email in _pendingInvites) {
        await mutation.inviteParticipant(
          splitId: widget.group.id,
          bnxmail: email,
        );
      }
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
        _err = _l10n?.splitErrUpdateTicket ?? 'Failed to update ticket.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = _l10n;
    final screenSize = MediaQuery.sizeOf(context);
    final isMobile = screenSize.width < 600;
    final keyboardInset = MediaQuery.viewInsetsOf(context).bottom;
    final maxHeight =
        (screenSize.height - keyboardInset - (isMobile ? 24 : 40))
            .clamp(280.0, 820.0);

    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: EdgeInsets.symmetric(
        horizontal: isMobile ? 12 : 16,
        vertical: isMobile ? 12 : 20,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 500, maxHeight: maxHeight),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 20, 22, 12),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      l?.splitEditSplitTicket ?? 'Edit Split Ticket',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF14532D),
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
            ),
            const Divider(height: 1, color: Color(0xFFE5ECE7)),
            Flexible(
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                padding: EdgeInsets.fromLTRB(
                  22,
                  16,
                  22,
                  22 + (isMobile ? keyboardInset : 0),
                ),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final twoCol = constraints.maxWidth >= 380;

                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (_err != null) ...[
                          Text(
                            _err!,
                            style: const TextStyle(
                              color: Color(0xFFDC2626),
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 12),
                        ],
                        Text(
                          l?.splitTicketTitleUpper ?? 'TICKET TITLE',
                          style: const TextStyle(
                            fontSize: 10.5,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF475569),
                          ),
                        ),
                        const SizedBox(height: 6),
                        TextField(
                          controller: _titleCtrl,
                          enabled: !_isSubmitting,
                          decoration: _deco(
                            hint: l?.splitTicketTitleHint ?? 'Ticket title',
                          ),
                        ),
                        const SizedBox(height: 14),
                        if (twoCol)
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(child: _currencyField()),
                              const SizedBox(width: 12),
                              Expanded(child: _descField()),
                            ],
                          )
                        else ...[
                          _currencyField(),
                          const SizedBox(height: 12),
                          _descField(),
                        ],
                        const SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              l?.splitParticipantsCountUpper(
                                    _participants.length,
                                  ) ??
                                  'PARTICIPANTS (${_participants.length})',
                              style: const TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF475569),
                              ),
                            ),
                            Text(
                              l?.splitStrictlyBnxmail ??
                                  'Strictly @bnxmail.com',
                              style: const TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF17633D),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        TextField(
                          controller: _partNameCtrl,
                          enabled: !_isSubmitting,
                          decoration: _deco(
                            hint:
                                l?.splitHintParticipantJohn ??
                                'Participant Name (e.g. John Doe)',
                          ),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            SizedBox(
                              width: twoCol ? 190 : constraints.maxWidth,
                              child: TextField(
                                controller: _partEmailCtrl,
                                enabled: !_isSubmitting,
                                keyboardType: TextInputType.emailAddress,
                                decoration: _deco(hint: 'member@bnxmail.com'),
                              ),
                            ),
                            SizedBox(
                              width: twoCol ? 148 : constraints.maxWidth * 0.58,
                              child: DropdownButtonFormField<String>(
                                initialValue: _accessRole,
                                isExpanded: true,
                                decoration: _deco(),
                                items: const [
                                  'Edit Access',
                                  'View Only',
                                  'Admin',
                                ]
                                    .map(
                                      (r) => DropdownMenuItem(
                                        value: r,
                                        child: Text(
                                          switch (r) {
                                            'Admin' =>
                                              l?.peopleRoleAdmin ?? 'Admin',
                                            'View Only' =>
                                              l?.splitViewOnly ?? 'View Only',
                                            _ =>
                                              l?.splitEditAccess ??
                                                  'Edit Access',
                                          },
                                          style: const TextStyle(
                                            fontSize: 12.5,
                                          ),
                                        ),
                                      ),
                                    )
                                    .toList(),
                                onChanged: _isSubmitting
                                    ? null
                                    : (v) {
                                        if (v != null) {
                                          setState(() => _accessRole = v);
                                        }
                                      },
                              ),
                            ),
                            ElevatedButton.icon(
                              onPressed:
                                  _isSubmitting ? null : _addParticipantLocally,
                              icon: const Icon(LucideIcons.plus, size: 14),
                              label: Text(l?.peopleAdd ?? 'Add'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFECFDF5),
                                foregroundColor: const Color(0xFF17633D),
                                elevation: 0,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 12,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                textStyle: const TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        ..._participants.asMap().entries.map((entry) {
                          final idx = entry.key;
                          final p = entry.value;
                          final isCreator = idx == 0;
                          return Container(
                            margin: const EdgeInsets.only(bottom: 8),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF0FDF4),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: const Color(0xFFBBF7D0),
                              ),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: RichText(
                                    overflow: TextOverflow.ellipsis,
                                    text: TextSpan(
                                      style: const TextStyle(
                                        fontSize: 12.5,
                                        color: Color(0xFF0F172A),
                                      ),
                                      children: [
                                        TextSpan(
                                          text: p.name,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w800,
                                            color: Color(0xFF14532D),
                                          ),
                                        ),
                                        if ((p.bnxmail ?? '').isNotEmpty)
                                          TextSpan(
                                            text: ' (${p.bnxmail})',
                                            style: const TextStyle(
                                              color: Color(0xFF64748B),
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 9,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF17633D),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      if (isCreator) ...[
                                        const Icon(
                                          LucideIcons.crown,
                                          size: 11,
                                          color: Colors.white,
                                        ),
                                        const SizedBox(width: 4),
                                      ],
                                      Text(
                                        isCreator
                                            ? (l?.splitCreatorAdmin ??
                                                  'Creator & Admin')
                                            : (p.role ??
                                                  (l?.peopleRoleMember ??
                                                      'Member')),
                                        style: const TextStyle(
                                          fontSize: 10.5,
                                          fontWeight: FontWeight.w700,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          height: 46,
                          child: ElevatedButton(
                            onPressed: _isSubmitting ? null : _saveChanges,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF14532D),
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: Text(
                              _isSubmitting
                                  ? (l?.actionSaving ?? 'Saving...')
                                  : (l?.actionSaveChanges ?? 'Save Changes'),
                              style: const TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _currencyField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _l10n?.splitGroupCurrencyUpper ?? 'GROUP CURRENCY',
          style: const TextStyle(
            fontSize: 10.5,
            fontWeight: FontWeight.w700,
            color: Color(0xFF475569),
          ),
        ),
        const SizedBox(height: 6),
        DropdownButtonFormField<String>(
          initialValue: _currency,
          isExpanded: true,
          decoration: _deco(),
          items: _currencies
              .map(
                (c) => DropdownMenuItem<String>(
                  value: c.$1,
                  child: Text(c.$2),
                ),
              )
              .toList(),
          onChanged: _isSubmitting
              ? null
              : (v) {
                  if (v != null) setState(() => _currency = v);
                },
        ),
      ],
    );
  }

  Widget _descField() {
    final l = _l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l?.splitDescriptionUpper ?? 'DESCRIPTION',
          style: const TextStyle(
            fontSize: 10.5,
            fontWeight: FontWeight.w700,
            color: Color(0xFF475569),
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: _descCtrl,
          enabled: !_isSubmitting,
          decoration: _deco(
            hint: l?.splitOptionalDetails ?? 'Optional details',
          ),
        ),
      ],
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
