import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../../../core/localization/l10n_ext.dart';
import '../../../models/split_models.dart';

class PairCombineDialog extends StatefulWidget {
  const PairCombineDialog({
    super.key,
    required this.group,
    this.initialPair,
  });

  final SplitGroup group;
  final SplitMemberPair? initialPair;

  @override
  State<PairCombineDialog> createState() => _PairCombineDialogState();
}

class _PairCombineDialogState extends State<PairCombineDialog> {
  final TextEditingController _nameCtrl = TextEditingController();
  final Set<String> _selectedKeys = <String>{};
  String? _handlerKey;
  String? _err;

  @override
  void initState() {
    super.initState();
    final initial = widget.initialPair;
    if (initial != null) {
      _nameCtrl.text = initial.name ?? '';
      _selectedKeys.addAll(initial.memberKeys);
      _handlerKey = initial.handlerKey;
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  void _toggleMember(String key, bool checked) {
    setState(() {
      if (checked) {
        _selectedKeys.add(key);
        _handlerKey ??= key;
      } else {
        _selectedKeys.remove(key);
        if (_handlerKey == key) {
          _handlerKey = _selectedKeys.isNotEmpty ? _selectedKeys.first : null;
        }
      }
      _err = null;
    });
  }

  AppLocalizations? get _l10n =>
      Localizations.of<AppLocalizations>(context, AppLocalizations);

  void _save() {
    final l = _l10n;
    if (_selectedKeys.length < 2) {
      setState(
        () => _err =
            l?.splitErrSelect2Members ??
            'Select 2 or more members to combine.',
      );
      return;
    }
    final handler = _handlerKey;
    if (handler == null || !_selectedKeys.contains(handler)) {
      setState(
        () => _err = l?.splitErrSelectHandler ?? 'Select a payment handler.',
      );
      return;
    }
    Navigator.of(context).pop(
      SplitMemberPair(
        name: _nameCtrl.text.trim().isEmpty ? null : _nameCtrl.text.trim(),
        memberKeys: _selectedKeys.toList(),
        handlerKey: handler,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = _l10n;
    final selectedParticipants = widget.group.participants
        .where((p) => _selectedKeys.contains(widget.group.participantKey(p)))
        .toList();

    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 440),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l?.splitPairCombineMembersTitle ??
                              'Pair / Combine Members',
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF064E3B),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          l?.splitPairCombineDesc ??
                              'One person handles payments for 2+ members; final split divides equally among them.',
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF64748B),
                            height: 1.35,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  InkWell(
                    onTap: () => Navigator.of(context).pop(),
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF1F5F9),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        LucideIcons.x,
                        size: 16,
                        color: Color(0xFF17633D),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                l?.splitPairCombineNameOptional ??
                    'Pair / Combine Name (Optional)',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1E293B),
                ),
              ),
              const SizedBox(height: 6),
              TextField(
                controller: _nameCtrl,
                decoration: InputDecoration(
                  hintText:
                      l?.splitHintFamilyCouple ??
                      'e.g. Family, Couple, Roommates',
                  hintStyle: const TextStyle(
                    fontSize: 12.5,
                    color: Color(0xFF94A3B8),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  isDense: true,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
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
                    borderSide: const BorderSide(
                      color: Color(0xFF16A34A),
                      width: 1.5,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                l?.splitSelect2MoreMembers ??
                    'Select 2 or more members to combine *',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1E293B),
                ),
              ),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Column(
                  children: widget.group.participants.map((p) {
                    final key = widget.group.participantKey(p);
                    final checked = _selectedKeys.contains(key);
                    return InkWell(
                      onTap: () => _toggleMember(key, !checked),
                      borderRadius: BorderRadius.circular(8),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 4,
                          vertical: 5,
                        ),
                        child: Row(
                          children: [
                            SizedBox(
                              width: 20,
                              height: 20,
                              child: Checkbox(
                                value: checked,
                                activeColor: const Color(0xFF2563EB),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                onChanged: (v) =>
                                    _toggleMember(key, v ?? false),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                p.name,
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF0F172A),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                l?.splitPaymentHandlerRequired ??
                    'Payment Handler (Handles combined payments) *',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1E293B),
                ),
              ),
              const SizedBox(height: 6),
              DropdownButtonFormField<String>(
                initialValue: selectedParticipants.any(
                        (p) => widget.group.participantKey(p) == _handlerKey,
                      )
                    ? _handlerKey
                    : null,
                hint: Text(
                  l?.splitSelectMembersFirst ?? 'Select members first',
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: Color(0xFF94A3B8),
                  ),
                ),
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
                    borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(
                      color: Color(0xFF16A34A),
                      width: 1.5,
                    ),
                  ),
                ),
                items: selectedParticipants.map((p) {
                  final key = widget.group.participantKey(p);
                  return DropdownMenuItem<String>(
                    value: key,
                    child: Text(
                      p.name,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF064E3B),
                      ),
                    ),
                  );
                }).toList(),
                onChanged: selectedParticipants.length < 2
                    ? null
                    : (v) => setState(() {
                        _handlerKey = v;
                        _err = null;
                      }),
              ),
              if (_err != null) ...[
                const SizedBox(height: 10),
                Text(
                  _err!,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFDC2626),
                  ),
                ),
              ],
              const SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF0F172A),
                      side: const BorderSide(color: Color(0xFFE2E8F0)),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      textStyle: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    child: Text(l?.actionCancel ?? 'Cancel'),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: _save,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF059669),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      textStyle: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    child: Text(
                      l?.splitSavePairCombine ?? 'Save Pair / Combine',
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
}
