import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../core/localization/l10n_ext.dart';
import '../../../core/theme/app_colors.dart';
import '../../../widgets/app_ui_kit.dart';
import '../../payments/models/transaction_models.dart';
import '../models/people_models.dart';
import '../providers/people_providers.dart';

class RecordTransactionDialog extends ConsumerStatefulWidget {
  final int? initialPersonId;

  const RecordTransactionDialog({super.key, this.initialPersonId});

  @override
  ConsumerState<RecordTransactionDialog> createState() =>
      _RecordTransactionDialogState();
}

class _RecordTransactionDialogState
    extends ConsumerState<RecordTransactionDialog> {
  AppLocalizations? get _l10n =>
      Localizations.of<AppLocalizations>(context, AppLocalizations);

  final _amountController = TextEditingController();
  final _memoController = TextEditingController();

  int? _selectedPersonId;
  String _entryType = 'gave'; // 'gave' | 'got'
  DateTime _selectedDate = DateTime.now();

  String? _personError;
  String? _amountError;
  String? _submitError;
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    _selectedPersonId = widget.initialPersonId;
  }

  @override
  void dispose() {
    _amountController.dispose();
    _memoController.dispose();
    super.dispose();
  }

  String _formatIsoDate(DateTime date) {
    final y = date.year.toString().padLeft(4, '0');
    final m = date.month.toString().padLeft(2, '0');
    final d = date.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  Future<void> _selectDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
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
    if (picked != null && picked != _selectedDate) {
      setState(() => _selectedDate = picked);
    }
  }

  Future<void> _submit(List<PeopleContact> contacts) async {
    if (_isSubmitting) return;

    String? personErr;
    String? amountErr;

    final personId = _selectedPersonId;
    if (personId == null || !contacts.any((c) => c.id == personId)) {
      personErr =
          _l10n?.peopleErrSelectValidContact ??
          'Select a valid contact from your People directory';
    }

    final paise = MoneyAmount.tryParseInputToPaise(_amountController.text);
    if (paise == null || paise <= 0) {
      amountErr =
          _l10n?.peopleErrAmountPositive ??
          'Enter a valid amount greater than ₹0';
    } else if (paise > MoneyAmount.maxAllowedPaise) {
      amountErr =
          _l10n?.peopleErrAmountExceeds ??
          'Amount exceeds maximum allowed limit';
    }

    setState(() {
      _personError = personErr;
      _amountError = amountErr;
      _submitError = null;
    });

    if (personErr != null ||
        amountErr != null ||
        personId == null ||
        paise == null) {
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      final created = await ref
          .read(peopleMutationProvider)
          .createPersonTransaction(
            personId: personId,
            type: _entryType,
            amountPaise: paise,
            date: _formatIsoDate(_selectedDate),
            notes: _memoController.text.trim(),
          );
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
            _l10n?.peopleErrLogTxFailed ??
            'Failed to log transaction. Please try again.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final contactsState = ref.watch(peopleContactsProvider);
    final contacts = contactsState.items;
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isMobile = screenWidth < 600;

    final hasValidSelection =
        _selectedPersonId != null &&
        contacts.any((c) => c.id == _selectedPersonId);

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
          maxWidth: isMobile ? double.infinity : 500,
          maxHeight: (screenHeight -
                  MediaQuery.viewInsetsOf(context).bottom -
                  (isMobile ? 16 : 48))
              .clamp(280.0, screenHeight * 0.9),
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
                      LucideIcons.arrowLeftRight,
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
                          _l10n?.peopleLogP2pTitle ?? 'Log P2P Transaction',
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF07543D),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          _l10n?.peopleLogP2pSubtitle ??
                              'Record money lent or received with a People contact.',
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
                    _buildLabel(
                      _l10n?.peopleTargetContactRequired ?? 'Target Contact *',
                    ),
                    if (contactsState.status == PeopleDataStatus.loading)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 10),
                        child: LinearProgressIndicator(
                          color: Color(0xFF17633D),
                        ),
                      )
                    else if (contactsState.status ==
                        PeopleDataStatus.noAccountSelected)
                      _buildInfoBanner(
                        _l10n?.peopleSelectAccountChooseContact ??
                            'Select an account to choose a contact.',
                      )
                    else if (contactsState.status == PeopleDataStatus.error)
                      _buildInfoBanner(
                        contactsState.errorMessage ??
                            _l10n?.peopleUnableLoadContacts ??
                            'Unable to load contacts.',
                      )
                    else if (contacts.isEmpty)
                      _buildInfoBanner(
                        _l10n?.peopleNoContactsFirst ??
                            'No contacts found. Add a People contact first.',
                      )
                    else
                      DropdownButtonFormField<int>(
                        value: hasValidSelection ? _selectedPersonId : null,
                        hint: Text(
                          _l10n?.peopleSelectContactHint ?? 'Select contact...',
                          style: const TextStyle(
                            fontSize: 13,
                            color: Color(0xFF94A3B8),
                          ),
                        ),
                        isExpanded: true,
                        decoration: InputDecoration(
                          isDense: true,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 11,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(
                              color: _personError != null
                                  ? const Color(0xFFEF4444)
                                  : AppColors.border,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(
                              color: _personError != null
                                  ? const Color(0xFFEF4444)
                                  : AppColors.border,
                            ),
                          ),
                        ),
                        items: contacts
                            .map(
                              (c) => DropdownMenuItem<int>(
                                value: c.id,
                                child: Text(
                                  c.name,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(fontSize: 13),
                                ),
                              ),
                            )
                            .toList(),
                        onChanged: _isSubmitting
                            ? null
                            : (val) {
                                setState(() {
                                  _selectedPersonId = val;
                                  _personError = null;
                                });
                              },
                      ),
                    if (_personError != null) ...[
                      const SizedBox(height: 5),
                      Text(
                        _personError!,
                        style: const TextStyle(
                          fontSize: 11.5,
                          color: Color(0xFFDC2626),
                        ),
                      ),
                    ],
                    const SizedBox(height: 16),
                    _buildLabel(
                      _l10n?.peopleDirectionRequired ??
                          'Transaction Direction *',
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: _buildDirectionChip(
                            label: _l10n?.peopleIGaveLent ?? 'I Gave / Lent',
                            selected: _entryType == 'gave',
                            activeColor: const Color(0xFF17633D),
                            onTap: _isSubmitting
                                ? null
                                : () => setState(() => _entryType = 'gave'),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _buildDirectionChip(
                            label:
                                _l10n?.peopleIGotReceived ?? 'I Got / Received',
                            selected: _entryType == 'got',
                            activeColor: const Color(0xFF0F766E),
                            onTap: _isSubmitting
                                ? null
                                : () => setState(() => _entryType = 'got'),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildLabel(
                                _l10n?.incomeFieldAmountRequired ??
                                    'Amount (₹) *',
                              ),
                              TextField(
                                controller: _amountController,
                                enabled: !_isSubmitting,
                                keyboardType:
                                    const TextInputType.numberWithOptions(
                                      decimal: true,
                                    ),
                                inputFormatters: [
                                  const CurrencyInputFormatter(
                                    integerDigits: 12,
                                    decimalDigits: 2,
                                  ),
                                  LengthLimitingTextInputFormatter(15),
                                ],
                                onChanged: (_) {
                                  if (_amountError != null) {
                                    setState(() => _amountError = null);
                                  }
                                },
                                decoration: InputDecoration(
                                  hintText: '0.00',
                                  prefixText: '₹ ',
                                  isDense: true,
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 12,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                    borderSide: BorderSide(
                                      color: _amountError != null
                                          ? const Color(0xFFEF4444)
                                          : AppColors.border,
                                    ),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                    borderSide: BorderSide(
                                      color: _amountError != null
                                          ? const Color(0xFFEF4444)
                                          : AppColors.border,
                                    ),
                                  ),
                                ),
                              ),
                              if (_amountError != null) ...[
                                const SizedBox(height: 5),
                                Text(
                                  _amountError!,
                                  style: const TextStyle(
                                    fontSize: 11.5,
                                    color: Color(0xFFDC2626),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildLabel(
                                _l10n?.peopleDateRequired ?? 'Date *',
                              ),
                              InkWell(
                                onTap: _isSubmitting
                                    ? null
                                    : () => _selectDate(context),
                                borderRadius: BorderRadius.circular(10),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 11,
                                  ),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(color: AppColors.border),
                                  ),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          _formatIsoDate(_selectedDate),
                                          style: const TextStyle(fontSize: 13),
                                        ),
                                      ),
                                      const Icon(
                                        LucideIcons.calendar,
                                        size: 16,
                                        color: AppColors.secondaryText,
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
                    const SizedBox(height: 16),
                    _buildLabel(
                      _l10n?.peopleNotesDescription ?? 'Notes / Description',
                    ),
                    TextField(
                      controller: _memoController,
                      enabled: !_isSubmitting,
                      maxLines: 2,
                      decoration: InputDecoration(
                        hintText:
                            _l10n?.peopleHintLunchSplit ??
                            'e.g. Lunch split or friendly loan',
                        hintStyle: const TextStyle(
                          fontSize: 13,
                          color: Color(0xFF94A3B8),
                        ),
                        isDense: true,
                        contentPadding: const EdgeInsets.all(12),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(color: AppColors.border),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(color: AppColors.border),
                        ),
                      ),
                    ),
                    const SizedBox(height: 22),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: (_isSubmitting || contacts.isEmpty)
                            ? null
                            : () => _submit(contacts),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF17633D),
                          foregroundColor: Colors.white,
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
                                _l10n?.peopleSaveTransaction ??
                                    'Save Transaction',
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

  Widget _buildLabel(String text) {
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

  Widget _buildInfoBanner(String text) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 12.5, color: Color(0xFF64748B)),
      ),
    );
  }

  Widget _buildDirectionChip({
    required String label,
    required bool selected,
    required Color activeColor,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 12),
        decoration: BoxDecoration(
          color: selected ? activeColor : const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: selected ? activeColor : const Color(0xFFE2E8F0),
          ),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: selected ? Colors.white : const Color(0xFF475569),
            ),
          ),
        ),
      ),
    );
  }
}
