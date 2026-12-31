import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../core/localization/l10n_ext.dart';
import '../../../core/navigation/navigation_provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../widgets/app_ui_kit.dart';
import '../../payments/models/transaction_models.dart';
import '../models/people_models.dart';
import '../providers/people_providers.dart';

class ScheduleReturnReminderPanel extends ConsumerStatefulWidget {
  final int? initialPersonId;
  final VoidCallback? onClose;

  const ScheduleReturnReminderPanel({
    super.key,
    this.initialPersonId,
    this.onClose,
  });

  @override
  ConsumerState<ScheduleReturnReminderPanel> createState() =>
      _ScheduleReturnReminderPanelState();
}

class _ScheduleReturnReminderPanelState
    extends ConsumerState<ScheduleReturnReminderPanel> {
  AppLocalizations? get _l10n =>
      Localizations.of<AppLocalizations>(context, AppLocalizations);

  int? _selectedPersonId;
  final TextEditingController _noteController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  DateTime _dueDate = DateTime.now().add(const Duration(days: 7));

  String? _personError;
  String? _amountError;
  String? _noteError;
  String? _submitError;
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    _selectedPersonId = widget.initialPersonId;
  }

  @override
  void dispose() {
    _noteController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  String _formatIsoDate(DateTime date) {
    final y = date.year.toString().padLeft(4, '0');
    final m = date.month.toString().padLeft(2, '0');
    final d = date.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  void _close() {
    if (widget.onClose != null) {
      widget.onClose!();
    } else {
      ref.read(navigationProvider.notifier).setRoute(AppRoute.people);
    }
  }

  Future<void> _submit(List<PeopleContact> contacts) async {
    if (_isSubmitting) return;

    String? personErr;
    String? amountErr;
    String? noteErr;

    final personId = _selectedPersonId;
    if (personId == null || !contacts.any((c) => c.id == personId)) {
      personErr =
          _l10n?.peopleErrSelectValidContact ??
          'Select a contact from your People directory';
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

    final note = _noteController.text.trim();
    if (note.isEmpty) {
      noteErr = _l10n?.peopleErrEnterMemo ?? 'Enter a reminder memo or note';
    }

    setState(() {
      _personError = personErr;
      _amountError = amountErr;
      _noteError = noteErr;
      _submitError = null;
    });

    if (personErr != null ||
        amountErr != null ||
        noteErr != null ||
        personId == null ||
        paise == null) {
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      await ref
          .read(peopleMutationProvider)
          .createReminder(
            personId: personId,
            amountPaise: paise,
            dueDate: _formatIsoDate(_dueDate),
            note: note,
          );
      if (!mounted) return;
      AppSnackbar.show(
        context,
        _l10n?.peopleReminderScheduled ??
            'Repayment alert scheduled successfully.',
        type: SnackType.success,
      );
      _close();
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
            _l10n?.peopleErrScheduleReminder ??
            'Failed to schedule reminder. Please try again.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final contactsState = ref.watch(peopleContactsProvider);
    final contacts = contactsState.items;
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isMobile = screenWidth < 768;
    final isMacOS = Theme.of(context).platform == TargetPlatform.macOS;

    final hasValidSelection =
        _selectedPersonId != null &&
        contacts.any((c) => c.id == _selectedPersonId);

    final keyboardInset = MediaQuery.viewInsetsOf(context).bottom;
    final panelContent = Container(
      constraints: BoxConstraints(
        maxWidth: isMobile ? double.infinity : 540,
        maxHeight: isMobile
            ? (screenHeight - keyboardInset - 24).clamp(280.0, screenHeight * 0.85)
            : 560,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: isMobile
            ? const BorderRadius.only(
                topLeft: Radius.circular(28),
                topRight: Radius.circular(28),
              )
            : BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 30,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isMobile)
            Align(
              alignment: Alignment.topCenter,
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
            padding: const EdgeInsets.fromLTRB(22, 18, 16, 10),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    _l10n?.peopleScheduleReturnReminder ??
                        'Schedule Return Reminder',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF07543D),
                    ),
                  ),
                ),
                IconButton(
                  onPressed: _isSubmitting ? null : _close,
                  icon: const Icon(
                    LucideIcons.x,
                    size: 18,
                    color: AppColors.secondaryText,
                  ),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.grey.shade100,
                    shape: const CircleBorder(),
                    padding: const EdgeInsets.all(8),
                  ),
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
                        ),
                      ),
                    ),
                  ],
                  _buildLabel(
                    _l10n?.peopleTargetContactRequired ?? 'Target Contact *',
                  ),
                  if (contactsState.status == PeopleDataStatus.loading)
                    const LinearProgressIndicator(color: Color(0xFF17633D))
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
                          : (val) => setState(() {
                              _selectedPersonId = val;
                              _personError = null;
                            }),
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
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 3,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildLabel(
                              _l10n?.peopleMemoLabelRequired ??
                                  'Memo Label / Note *',
                            ),
                            TextField(
                              controller: _noteController,
                              enabled: !_isSubmitting,
                              onChanged: (_) {
                                if (_noteError != null) {
                                  setState(() => _noteError = null);
                                }
                              },
                              style: const TextStyle(
                                fontSize: 13,
                                color: AppColors.darkText,
                              ),
                              decoration: InputDecoration(
                                hintText:
                                    _l10n?.peopleHintFollowUpAdvance ??
                                    'e.g. Follow up on advance',
                                hintStyle: const TextStyle(
                                  color: Colors.grey,
                                  fontSize: 13,
                                ),
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 12,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(
                                    color: _noteError != null
                                        ? const Color(0xFFEF4444)
                                        : AppColors.border,
                                  ),
                                ),
                                isDense: true,
                              ),
                            ),
                            if (_noteError != null) ...[
                              const SizedBox(height: 5),
                              Text(
                                _noteError!,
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
                        flex: 2,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildLabel(
                              _l10n?.peopleClaimCapRequired ?? 'Claim Cap (₹) *',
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
                              style: const TextStyle(
                                fontSize: 13,
                                color: AppColors.darkText,
                              ),
                              decoration: InputDecoration(
                                hintText: '0.00',
                                prefixText: '₹ ',
                                hintStyle: const TextStyle(
                                  color: Colors.grey,
                                  fontSize: 13,
                                ),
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
                                isDense: true,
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
                    ],
                  ),
                  const SizedBox(height: 16),
                  _buildLabel(
                    _l10n?.peopleMaturityDueDateRequired ??
                        'Maturity / Due Date *',
                  ),
                  InkWell(
                    onTap: _isSubmitting
                        ? null
                        : () async {
                            final picked = await showDatePicker(
                              context: context,
                              initialDate: _dueDate,
                              firstDate: DateTime(2000),
                              lastDate: DateTime(2100),
                            );
                            if (picked != null) {
                              setState(() => _dueDate = picked);
                            }
                          },
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              _formatIsoDate(_dueDate),
                              style: const TextStyle(
                                fontSize: 13,
                                color: AppColors.darkText,
                              ),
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
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: (_isSubmitting || contacts.isEmpty)
                          ? null
                          : () => _submit(contacts),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF17633D),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 15),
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
                              _l10n?.peopleDispatchAlert ?? 'Dispatch Alert',
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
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
    );

    if (widget.onClose != null) {
      return Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: isMobile
            ? EdgeInsets.zero
            : const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
        alignment: isMobile ? Alignment.bottomCenter : Alignment.center,
        child: panelContent,
      );
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Align(
        alignment: isMobile ? Alignment.bottomCenter : Alignment.center,
        child: isMacOS
            ? panelContent
            : panelContent
                  .animate()
                  .fadeIn(duration: 300.ms)
                  .scale(
                    begin: const Offset(0.95, 0.95),
                    end: const Offset(1.0, 1.0),
                    duration: 300.ms,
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
}
