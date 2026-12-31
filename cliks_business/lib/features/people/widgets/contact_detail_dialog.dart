import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/localization/l10n_ext.dart';
import '../../payments/models/transaction_models.dart';
import '../models/people_models.dart';
import '../providers/people_providers.dart';

enum _RightPanelMode { alerts, transactionForm, reminderForm }

class ContactDetailDialog extends ConsumerStatefulWidget {
  final PeopleContact contact;

  const ContactDetailDialog({super.key, required this.contact});

  @override
  ConsumerState<ContactDetailDialog> createState() =>
      _ContactDetailDialogState();
}

class _ContactDetailDialogState extends ConsumerState<ContactDetailDialog> {
  AppLocalizations? get _l10n =>
      Localizations.of<AppLocalizations>(context, AppLocalizations);

  static const Color _primaryGreen = Color(0xFF17633D);
  static const Color _darkGreenText = Color(0xFF07543D);

  _RightPanelMode _rightMode = _RightPanelMode.alerts;
  bool _showTxSearch = false;
  bool _sortOldestFirst = false;
  final TextEditingController _txSearchCtrl = TextEditingController();

  // Transaction form state
  PeopleTransactionRecord? _editingTx;
  String _txDirection = 'gave';
  final TextEditingController _txAmountCtrl = TextEditingController();
  final TextEditingController _txMemoCtrl = TextEditingController();
  DateTime _txDate = DateTime.now();

  // Reminder form state
  PeopleReminderRecord? _editingReminder;
  final TextEditingController _remPurposeCtrl = TextEditingController();
  final TextEditingController _remAmountCtrl = TextEditingController();
  DateTime _remDueDate = DateTime.now();

  bool _isSubmitting = false;
  String? _busyItemKey;
  String? _inlineError;

  @override
  void dispose() {
    _txSearchCtrl.dispose();
    _txAmountCtrl.dispose();
    _txMemoCtrl.dispose();
    _remPurposeCtrl.dispose();
    _remAmountCtrl.dispose();
    super.dispose();
  }

  void _openNewTransactionForm() {
    setState(() {
      _editingTx = null;
      _txDirection = 'gave';
      _txAmountCtrl.clear();
      _txMemoCtrl.clear();
      _txDate = DateTime.now();
      _inlineError = null;
      _rightMode = _RightPanelMode.transactionForm;
    });
  }

  void _openEditTransactionForm(PeopleTransactionRecord tx) {
    final rupees = (tx.amountPaise / 100.0).toStringAsFixed(
      tx.amountPaise % 100 == 0 ? 0 : 2,
    );
    setState(() {
      _editingTx = tx;
      _txDirection = tx.isOutflowOrLent ? 'gave' : 'took';
      _txAmountCtrl.text = rupees;
      _txMemoCtrl.text = tx.notes ?? '';
      _txDate = _tryParseDate(tx.date) ?? DateTime.now();
      _inlineError = null;
      _rightMode = _RightPanelMode.transactionForm;
    });
  }

  void _openNewReminderForm() {
    setState(() {
      _editingReminder = null;
      _remPurposeCtrl.clear();
      _remAmountCtrl.clear();
      _remDueDate = DateTime.now();
      _inlineError = null;
      _rightMode = _RightPanelMode.reminderForm;
    });
  }

  void _openEditReminderForm(PeopleReminderRecord rem) {
    final paise = rem.amountPaise ?? 0;
    final rupees = paise > 0
        ? (paise / 100.0).toStringAsFixed(paise % 100 == 0 ? 0 : 2)
        : '';
    setState(() {
      _editingReminder = rem;
      _remPurposeCtrl.text = rem.note ?? '';
      _remAmountCtrl.text = rupees;
      _remDueDate = _tryParseDate(rem.dueDate) ?? DateTime.now();
      _inlineError = null;
      _rightMode = _RightPanelMode.reminderForm;
    });
  }

  DateTime? _tryParseDate(String? raw) {
    if (raw == null || raw.trim().isEmpty) return null;
    final clean = raw.trim().split('T').first;
    final parsed = DateTime.tryParse(clean);
    if (parsed != null) return parsed;
    final parts = clean.split(RegExp(r'[-/]'));
    if (parts.length == 3 && parts[2].length == 4) {
      final d = int.tryParse(parts[0]);
      final m = int.tryParse(parts[1]);
      final y = int.tryParse(parts[2]);
      if (d != null && m != null && y != null) {
        return DateTime(y, m, d);
      }
    }
    return null;
  }

  String _formatApiDate(DateTime d) {
    final y = d.year.toString().padLeft(4, '0');
    final m = d.month.toString().padLeft(2, '0');
    final day = d.day.toString().padLeft(2, '0');
    return '$y-$m-$day';
  }

  String _formatDisplayDate(DateTime d) {
    final day = d.day.toString().padLeft(2, '0');
    final m = d.month.toString().padLeft(2, '0');
    final y = d.year.toString().padLeft(4, '0');
    return '$day-$m-$y';
  }

  String _formatSlashDate(String? raw) {
    final d = _tryParseDate(raw);
    if (d == null) return raw ?? '-';
    final day = d.day.toString().padLeft(2, '0');
    final m = d.month.toString().padLeft(2, '0');
    final y = d.year.toString().padLeft(4, '0');
    return '$day/$m/$y';
  }

  Future<void> _pickDate({
    required DateTime initial,
    required ValueChanged<DateTime> onPicked,
  }) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null && mounted) {
      onPicked(picked);
    }
  }

  Future<void> _submitTransaction() async {
    final rawAmt = _txAmountCtrl.text.replaceAll(',', '').trim();
    final amountVal = double.tryParse(rawAmt);
    if (amountVal == null || amountVal <= 0) {
      setState(
        () => _inlineError =
            _l10n?.peopleErrAmountPositive ??
            'Enter a valid amount greater than 0.',
      );
      return;
    }
    final amountPaise = (amountVal * 100).round();
    final dateStr = _formatApiDate(_txDate);
    final memo = _txMemoCtrl.text.trim();

    setState(() {
      _isSubmitting = true;
      _inlineError = null;
    });

    try {
      final mutation = ref.read(peopleMutationProvider);
      final wasEditing = _editingTx != null;
      if (_editingTx != null) {
        await mutation.updateTransaction(
          transactionId: _editingTx!.id,
          personId: widget.contact.id,
          type: _txDirection,
          amountPaise: amountPaise,
          date: dateStr,
          notes: memo,
        );
      } else {
        await mutation.createPersonTransaction(
          personId: widget.contact.id,
          type: _txDirection,
          amountPaise: amountPaise,
          date: dateStr,
          notes: memo.isEmpty ? null : memo,
        );
      }
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _editingTx = null;
        _rightMode = _RightPanelMode.alerts;
      });
      _showToast(
        wasEditing
            ? (_l10n?.peopleTxUpdated ?? 'Transaction updated.')
            : (_l10n?.peopleTxRecorded ?? 'Transaction recorded.'),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _inlineError = e.toString();
      });
    }
  }

  Future<void> _submitReminder() async {
    final purpose = _remPurposeCtrl.text.trim();
    if (purpose.isEmpty) {
      setState(
        () => _inlineError =
            _l10n?.peopleErrAlarmPurpose ??
            'Enter purpose / details for the alarm.',
      );
      return;
    }
    final rawAmt = _remAmountCtrl.text.replaceAll(',', '').trim();
    final amountVal = double.tryParse(rawAmt);
    if (amountVal == null || amountVal <= 0) {
      setState(
        () => _inlineError =
            _l10n?.peopleErrExpectedAmount ?? 'Enter a valid expected amount.',
      );
      return;
    }
    final amountPaise = (amountVal * 100).round();
    final dueStr = _formatApiDate(_remDueDate);

    setState(() {
      _isSubmitting = true;
      _inlineError = null;
    });

    try {
      final mutation = ref.read(peopleMutationProvider);
      final wasEditing = _editingReminder != null;
      if (_editingReminder != null) {
        await mutation.updateReminder(
          reminderId: _editingReminder!.id,
          amountPaise: amountPaise,
          dueDate: dueStr,
          note: purpose,
        );
      } else {
        await mutation.createReminder(
          personId: widget.contact.id,
          amountPaise: amountPaise,
          dueDate: dueStr,
          note: purpose,
        );
      }
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _editingReminder = null;
        _rightMode = _RightPanelMode.alerts;
      });
      _showToast(
        wasEditing
            ? (_l10n?.peopleAlarmUpdated ?? 'Maturity alarm updated.')
            : (_l10n?.peopleAlarmEnabled ?? 'Maturity alarm enabled.'),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _inlineError = e.toString();
      });
    }
  }

  Future<void> _deleteTransaction(PeopleTransactionRecord tx) async {
    setState(() => _busyItemKey = 'tx_${tx.id}');
    try {
      await ref.read(peopleMutationProvider).deleteTransaction(
            transactionId: tx.id,
            personId: widget.contact.id,
          );
      if (!mounted) return;
      setState(() => _busyItemKey = null);
      _showToast(_l10n?.peopleTransactionDeleted ?? 'Transaction deleted.');
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _busyItemKey = null;
        _inlineError = e.toString();
      });
    }
  }

  Future<void> _deleteReminder(PeopleReminderRecord rem) async {
    setState(() => _busyItemKey = 'rem_${rem.id}');
    try {
      await ref.read(peopleMutationProvider).deleteReminder(rem.id);
      if (!mounted) return;
      setState(() => _busyItemKey = null);
      _showToast(_l10n?.peopleAlarmRemoved ?? 'Maturity alarm removed.');
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _busyItemKey = null;
        _inlineError = e.toString();
      });
    }
  }

  Future<void> _shareLedgerSummary(int netPaise, int txCount) async {
    final balStr = netPaise < 0
        ? '-${MoneyAmount.formatRupees(netPaise.abs(), withSpace: false)}'
        : MoneyAmount.formatRupees(netPaise, withSpace: false);
    final summary = StringBuffer()
      ..writeln('${widget.contact.name} (${widget.contact.classification ?? 'Contact'})')
      ..writeln('Consolidated Ledger Stand: $balStr')
      ..writeln('Logged Transactions: $txCount');
    if ((widget.contact.phone ?? '').isNotEmpty) {
      summary.writeln('Phone: ${widget.contact.phone}');
    }
    if (widget.contact.displayEmail.isNotEmpty) {
      summary.writeln('Email: ${widget.contact.displayEmail}');
    }

    await Clipboard.setData(ClipboardData(text: summary.toString().trim()));
    if (!mounted) return;
    _showToast(
      _l10n?.peopleLedgerSummaryCopied ?? 'Ledger summary copied to clipboard.',
    );
  }

  void _showToast(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: _primaryGreen,
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final contact = widget.contact;
    final txAsync = ref.watch(personTransactionsProvider(contact.id));
    final remindersState = ref.watch(peopleRemindersProvider);
    final isMobile = MediaQuery.of(context).size.width < 680;

    final contactReminders = remindersState.items
        .where((r) => r.personId == contact.id)
        .toList();

    final txList = txAsync.valueOrNull ?? const <PeopleTransactionRecord>[];
    final int netPaise = txAsync.hasValue
        ? txList.fold<int>(
            0,
            (sum, tx) =>
                sum + (tx.isOutflowOrLent ? tx.amountPaise : -tx.amountPaise),
          )
        : (contact.netBalancePaise ?? 0);

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(
        horizontal: isMobile ? 12 : 24,
        vertical: isMobile ? 16 : 24,
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: 740,
          maxHeight: (MediaQuery.of(context).size.height -
                  MediaQuery.viewInsetsOf(context).bottom -
                  (isMobile ? 24 : 48))
              .clamp(280.0, MediaQuery.of(context).size.height * 0.9),
        ),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.14),
                blurRadius: 28,
                offset: const Offset(0, 12),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header
              Padding(
                padding: EdgeInsets.fromLTRB(
                  isMobile ? 16 : 24,
                  isMobile ? 16 : 20,
                  isMobile ? 16 : 24,
                  14,
                ),
                child: _buildHeader(contact, netPaise, txList.length),
              ),
              // Scrollable body
              Flexible(
                child: SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(
                    isMobile ? 16 : 24,
                    0,
                    isMobile ? 16 : 24,
                    18,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLedgerStandCard(netPaise),
                      if (_inlineError != null) ...[
                        const SizedBox(height: 12),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFEF2F2),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: const Color(0xFFFECACA)),
                          ),
                          child: Text(
                            _inlineError!,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFFB91C1C),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                      const SizedBox(height: 18),
                      if (isMobile) ...[
                        _buildActivityColumn(txAsync, contact),
                        const SizedBox(height: 16),
                        _buildRightColumn(contactReminders),
                      ] else
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 11,
                              child: _buildActivityColumn(txAsync, contact),
                            ),
                            const SizedBox(width: 18),
                            Expanded(
                              flex: 10,
                              child: _buildRightColumn(contactReminders),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              ),
              // Footer
              Container(
                width: double.infinity,
                padding: EdgeInsets.fromLTRB(
                  isMobile ? 16 : 24,
                  12,
                  isMobile ? 16 : 24,
                  16,
                ),
                decoration: const BoxDecoration(
                  color: Color(0xFFFAFAFA),
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(20),
                  ),
                  border: Border(
                    top: BorderSide(color: Color(0xFFF1F5F9)),
                  ),
                ),
                child: _buildFooter(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(PeopleContact contact, int netPaise, int txCount) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 22,
          backgroundColor: const Color(0xFFE8F7EE),
          child: Text(
            contact.name.isEmpty ? '?' : contact.name[0].toUpperCase(),
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: _primaryGreen,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 4,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    contact.name.toUpperCase(),
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                      color: _darkGreenText,
                      letterSpacing: 0.2,
                    ),
                  ),
                  if ((contact.classification ?? '').trim().isNotEmpty)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEEF2FF),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        contact.classification!.trim().toUpperCase(),
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF4338CA),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 5),
              Wrap(
                spacing: 12,
                runSpacing: 4,
                children: [
                  if ((contact.company ?? '').trim().isNotEmpty)
                    _metaChip(LucideIcons.building2, contact.company!.trim()),
                  if ((contact.phone ?? '').trim().isNotEmpty)
                    _metaChip(LucideIcons.phone, contact.phone!.trim()),
                  if (contact.displayEmail.trim().isNotEmpty)
                    _metaChip(LucideIcons.mail, contact.displayEmail.trim()),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        _headerIconButton(
          icon: LucideIcons.share2,
          tooltip: _l10n?.peopleShareSummaryTooltip ?? 'Share summary',
          onTap: () => _shareLedgerSummary(netPaise, txCount),
        ),
        const SizedBox(width: 8),
        _headerIconButton(
          icon: LucideIcons.x,
          tooltip: _l10n?.actionClose ?? 'Close',
          onTap: () => Navigator.of(context).pop(),
        ),
      ],
    );
  }

  Widget _metaChip(IconData icon, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 12, color: const Color(0xFF64748B)),
        const SizedBox(width: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Color(0xFF475569),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _headerIconButton({
    required IconData icon,
    required String tooltip,
    required VoidCallback onTap,
  }) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: Icon(icon, size: 16, color: const Color(0xFF475569)),
        ),
      ),
    );
  }

  Widget _buildLedgerStandCard(int netPaise) {
    final bool isNegative = netPaise < 0;
    final Color bg =
        isNegative ? const Color(0xFFFEF2F2) : const Color(0xFFF0FDF4);
    final Color border =
        isNegative ? const Color(0xFFFECACA) : const Color(0xFFBBF7D0);
    final Color accent =
        isNegative ? const Color(0xFFB91C1C) : _primaryGreen;
    final String amountText = isNegative
        ? '-${MoneyAmount.formatRupees(netPaise.abs(), withSpace: false)}'
        : MoneyAmount.formatRupees(netPaise, withSpace: false);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: border),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _l10n?.peopleConsolidatedLedgerUpper ??
                      'CONSOLIDATED LEDGER STAND',
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                    color: accent,
                    letterSpacing: 0.4,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  amountText,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    color: accent,
                    height: 1.1,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Icon(
              isNegative ? LucideIcons.trendingDown : LucideIcons.trendingUp,
              size: 18,
              color: accent,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActivityColumn(
    AsyncValue<List<PeopleTransactionRecord>> txAsync,
    PeopleContact contact,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                _l10n?.peopleDirectLedgerUpper ?? 'DIRECT LEDGER ACTIVITY',
                style: const TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF0F172A),
                  letterSpacing: 0.3,
                ),
              ),
            ),
            InkWell(
              onTap: () => setState(() => _showTxSearch = !_showTxSearch),
              borderRadius: BorderRadius.circular(6),
              child: Padding(
                padding: const EdgeInsets.all(4),
                child: Icon(
                  LucideIcons.search,
                  size: 14,
                  color: _showTxSearch
                      ? _primaryGreen
                      : const Color(0xFF94A3B8),
                ),
              ),
            ),
            const SizedBox(width: 4),
            InkWell(
              onTap: () => setState(() => _sortOldestFirst = !_sortOldestFirst),
              borderRadius: BorderRadius.circular(6),
              child: Padding(
                padding: const EdgeInsets.all(4),
                child: Icon(
                  LucideIcons.arrowLeftRight,
                  size: 14,
                  color: _sortOldestFirst
                      ? _primaryGreen
                      : const Color(0xFF94A3B8),
                ),
              ),
            ),
          ],
        ),
        if (_showTxSearch) ...[
          const SizedBox(height: 8),
          TextField(
            controller: _txSearchCtrl,
            onChanged: (_) => setState(() {}),
            style: const TextStyle(fontSize: 12.5),
            decoration: InputDecoration(
              hintText: _l10n?.peopleSearchEntriesHint ?? 'Search entries...',
              isDense: true,
              prefixIcon: const Icon(LucideIcons.search, size: 14),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 8,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
              ),
            ),
          ),
        ],
        const SizedBox(height: 10),
        txAsync.when(
          loading: () => const Padding(
            padding: EdgeInsets.symmetric(vertical: 28),
            child: Center(
              child: CircularProgressIndicator(
                strokeWidth: 2.2,
                color: _primaryGreen,
              ),
            ),
          ),
          error: (err, _) => Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFFEF2F2),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFFECACA)),
            ),
            child: Column(
              children: [
                Text(
                  err.toString(),
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFFB91C1C),
                  ),
                ),
                const SizedBox(height: 8),
                TextButton(
                  onPressed: () =>
                      ref.invalidate(personTransactionsProvider(contact.id)),
                  child: Text(_l10n?.actionRetry ?? 'Retry'),
                ),
              ],
            ),
          ),
          data: (items) {
            final q = _txSearchCtrl.text.trim().toLowerCase();
            var filtered = items.where((tx) {
              if (q.isEmpty) return true;
              return (tx.notes ?? '').toLowerCase().contains(q) ||
                  (tx.date ?? '').toLowerCase().contains(q) ||
                  tx.type.toLowerCase().contains(q);
            }).toList();

            if (_sortOldestFirst) {
              filtered = filtered.reversed.toList();
            }

            if (filtered.isEmpty) {
              return Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 28,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFFAFAFA),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Center(
                  child: Text(
                    _l10n?.peopleZeroFinancialAssets ??
                        'Zero financial assets logged.',
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontStyle: FontStyle.italic,
                      color: Color(0xFF94A3B8),
                    ),
                  ),
                ),
              );
            }

            return Column(
              children: filtered.map((tx) {
                final isLent = tx.isOutflowOrLent;
                final Color amtColor =
                    isLent ? _primaryGreen : const Color(0xFFDC2626);
                final String amtStr =
                    '${isLent ? '+' : '-'}${MoneyAmount.formatRupees(tx.amountPaise, withSpace: false)}';
                final bool isBusy = _busyItemKey == 'tx_${tx.id}';

                return Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFE2E8F0)),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              (tx.notes ?? '').trim().isNotEmpty
                                  ? tx.notes!.trim()
                                  : (isLent
                                      ? (_l10n?.peopleLent ?? 'Lent')
                                      : (_l10n?.peopleBorrowed ?? 'Borrowed')),
                              style: const TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF0F172A),
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              _formatSlashDate(tx.date),
                              style: const TextStyle(
                                fontSize: 11.5,
                                color: Color(0xFF94A3B8),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            amtStr,
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w800,
                              color: amtColor,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            isLent
                                ? (_l10n?.peopleLentUpper ?? 'LENT')
                                : (_l10n?.peopleBorrowedUpper ?? 'BORROWED'),
                            style: TextStyle(
                              fontSize: 9.5,
                              fontWeight: FontWeight.w800,
                              color: amtColor,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 8),
                      if (isBusy)
                        const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      else ...[
                        IconButton(
                          tooltip: _l10n?.peopleEditEntryTooltip ?? 'Edit entry',
                          visualDensity: VisualDensity.compact,
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(
                            minWidth: 28,
                            minHeight: 28,
                          ),
                          icon: const Icon(
                            LucideIcons.pencil,
                            size: 14,
                            color: Color(0xFF64748B),
                          ),
                          onPressed: () => _openEditTransactionForm(tx),
                        ),
                        IconButton(
                          tooltip:
                              _l10n?.peopleDeleteEntryTooltip ?? 'Delete entry',
                          visualDensity: VisualDensity.compact,
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(
                            minWidth: 28,
                            minHeight: 28,
                          ),
                          icon: const Icon(
                            LucideIcons.trash2,
                            size: 14,
                            color: Color(0xFF94A3B8),
                          ),
                          onPressed: () => _deleteTransaction(tx),
                        ),
                      ],
                    ],
                  ),
                );
              }).toList(),
            );
          },
        ),
      ],
    );
  }

  Widget _buildRightColumn(List<PeopleReminderRecord> reminders) {
    if (_rightMode == _RightPanelMode.transactionForm) {
      return _buildTransactionFormCard();
    }
    if (_rightMode == _RightPanelMode.reminderForm) {
      return _buildReminderFormCard();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                _l10n?.peopleMaturityDueAlertsUpper ?? 'MATURITY DUE ALERTS',
                style: const TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF0F172A),
                  letterSpacing: 0.3,
                ),
              ),
            ),
            const Icon(LucideIcons.bell, size: 14, color: Color(0xFF94A3B8)),
          ],
        ),
        const SizedBox(height: 10),
        if (reminders.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 28),
            decoration: BoxDecoration(
              color: const Color(0xFFFAFAFA),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: Center(
              child: Text(
                _l10n?.peopleAllAccountsCleared ?? 'All accounts cleared.',
                style: const TextStyle(
                  fontSize: 12.5,
                  fontStyle: FontStyle.italic,
                  color: Color(0xFF94A3B8),
                ),
              ),
            ),
          )
        else
          Column(
            children: reminders.map((rem) {
              final bool isBusy = _busyItemKey == 'rem_${rem.id}';
              return Container(
                margin: const EdgeInsets.only(bottom: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                clipBehavior: Clip.antiAlias,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  decoration: const BoxDecoration(
                    border: Border(
                      left: BorderSide(color: Color(0xFFF59E0B), width: 3.5),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              (rem.note ?? '').trim().isNotEmpty
                                  ? rem.note!.trim()
                                  : (_l10n?.peopleMaturityReminder ??
                                      'Maturity Reminder'),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF0F172A),
                              ),
                            ),
                          ),
                          if (rem.amountPaise != null) ...[
                            const SizedBox(width: 8),
                            Text(
                              MoneyAmount.formatRupees(
                                rem.amountPaise!,
                                withSpace: false,
                              ),
                              style: const TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF0F172A),
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Icon(
                            LucideIcons.calendar,
                            size: 12.5,
                            color: Color(0xFFDC2626),
                          ),
                          const SizedBox(width: 5),
                          Expanded(
                            child: Text(
                              _l10n?.peopleMaturesDate(
                                    _formatSlashDate(rem.dueDate),
                                  ) ??
                                  'Matures: ${_formatSlashDate(rem.dueDate)}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFFDC2626),
                              ),
                            ),
                          ),
                          if (isBusy)
                            const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          else ...[
                            IconButton(
                              tooltip:
                                  _l10n?.peopleEditAlarmTooltip ?? 'Edit alarm',
                              visualDensity: VisualDensity.compact,
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(
                                minWidth: 28,
                                minHeight: 28,
                              ),
                              icon: const Icon(
                                LucideIcons.pencil,
                                size: 14,
                                color: Color(0xFF94A3B8),
                              ),
                              onPressed: () => _openEditReminderForm(rem),
                            ),
                            IconButton(
                              tooltip:
                                  _l10n?.peopleDeleteAlarmTooltip ??
                                  'Delete alarm',
                              visualDensity: VisualDensity.compact,
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(
                                minWidth: 28,
                                minHeight: 28,
                              ),
                              icon: const Icon(
                                LucideIcons.trash2,
                                size: 14,
                                color: Color(0xFF94A3B8),
                              ),
                              onPressed: () => _deleteReminder(rem),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
      ],
    );
  }

  Widget _buildTransactionFormCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  _editingTx != null
                      ? (_l10n?.peopleEditEntryUpper ?? 'EDIT ENTRY')
                      : (_l10n?.peopleLogNewEntryUpper ?? 'LOG NEW ENTRY'),
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    color: _darkGreenText,
                    letterSpacing: 0.3,
                  ),
                ),
              ),
              InkWell(
                onTap: () => setState(() {
                  _editingTx = null;
                  _rightMode = _RightPanelMode.alerts;
                }),
                child: const Icon(
                  LucideIcons.x,
                  size: 15,
                  color: Color(0xFF64748B),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            _l10n?.peopleDirectionUpper ?? 'DIRECTION',
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: Color(0xFF64748B),
            ),
          ),
          const SizedBox(height: 6),
          DropdownButtonFormField<String>(
            initialValue: _txDirection,
            isExpanded: true,
            decoration: _inputDecoration(),
            items: [
              DropdownMenuItem(
                value: 'gave',
                child: Text(
                  _l10n?.peopleILentMoney ?? 'I Lent Money (+)',
                  style: const TextStyle(fontSize: 13),
                ),
              ),
              DropdownMenuItem(
                value: 'took',
                child: Text(
                  _l10n?.peopleIBorrowedMoney ?? 'I Borrowed Money (-)',
                  style: const TextStyle(fontSize: 13),
                ),
              ),
            ],
            onChanged: (v) {
              if (v != null) setState(() => _txDirection = v);
            },
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                flex: 4,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _l10n?.peopleAmountUpper ?? 'AMOUNT (₹)',
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF64748B),
                      ),
                    ),
                    const SizedBox(height: 6),
                    TextField(
                      controller: _txAmountCtrl,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(
                          RegExp(r'^\d*\.?\d{0,2}'),
                        ),
                      ],
                      style: const TextStyle(fontSize: 13),
                      decoration: _inputDecoration(hint: '0.00'),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                flex: 5,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _l10n?.peopleDateUpper ?? 'DATE',
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF64748B),
                      ),
                    ),
                    const SizedBox(height: 6),
                    InkWell(
                      onTap: () => _pickDate(
                        initial: _txDate,
                        onPicked: (d) => setState(() => _txDate = d),
                      ),
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        height: 42,
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: const Color(0xFFCBD5E1)),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                _formatDisplayDate(_txDate),
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  color: Color(0xFF0F172A),
                                ),
                              ),
                            ),
                            const Icon(
                              LucideIcons.calendar,
                              size: 14,
                              color: Color(0xFF64748B),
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
          const SizedBox(height: 12),
          Text(
            _l10n?.peopleMemoNarrativeUpper ?? 'MEMO / NARRATIVE',
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: Color(0xFF64748B),
            ),
          ),
          const SizedBox(height: 6),
          TextField(
            controller: _txMemoCtrl,
            style: const TextStyle(fontSize: 13),
            decoration: _inputDecoration(
              hint: _l10n?.peopleHintRegistryNote ?? 'Registry note...',
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            height: 42,
            child: ElevatedButton(
              onPressed: _isSubmitting ? null : _submitTransaction,
              style: ElevatedButton.styleFrom(
                backgroundColor: _primaryGreen,
                foregroundColor: Colors.white,
                elevation: 0,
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
                  : Text(
                      _editingTx != null
                          ? (_l10n?.peopleUpdateEntry ?? 'Update Entry')
                          : (_l10n?.peopleSubmitEntry ?? 'Submit Entry'),
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReminderFormCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFBEB),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFFDE68A)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  _editingReminder != null
                      ? (_l10n?.peopleEditMaturityAlarmUpper ??
                          'EDIT MATURITY ALARM')
                      : (_l10n?.peopleSetMaturityAlarmUpper ??
                          'SET MATURITY ALARM'),
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFFB45309),
                    letterSpacing: 0.3,
                  ),
                ),
              ),
              InkWell(
                onTap: () => setState(() {
                  _editingReminder = null;
                  _rightMode = _RightPanelMode.alerts;
                }),
                child: const Icon(
                  LucideIcons.x,
                  size: 15,
                  color: Color(0xFFB45309),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            _l10n?.peoplePurposeDetailsUpper ?? 'PURPOSE / DETAILS',
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: Color(0xFF92400E),
            ),
          ),
          const SizedBox(height: 6),
          TextField(
            controller: _remPurposeCtrl,
            style: const TextStyle(fontSize: 13),
            decoration: _inputDecoration(
              hint:
                  _l10n?.peopleHintHandloanDate ??
                  'e.g. Handloan Repayment Date',
              borderColor: const Color(0xFFFCD34D),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                flex: 4,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _l10n?.peopleExpectedUpper ?? 'EXPECTED (₹)',
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF92400E),
                      ),
                    ),
                    const SizedBox(height: 6),
                    TextField(
                      controller: _remAmountCtrl,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(
                          RegExp(r'^\d*\.?\d{0,2}'),
                        ),
                      ],
                      style: const TextStyle(fontSize: 13),
                      decoration: _inputDecoration(
                        hint: '0.00',
                        borderColor: const Color(0xFFFCD34D),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                flex: 5,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _l10n?.peopleDueMaturityUpper ?? 'DUE MATURITY',
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF92400E),
                      ),
                    ),
                    const SizedBox(height: 6),
                    InkWell(
                      onTap: () => _pickDate(
                        initial: _remDueDate,
                        onPicked: (d) => setState(() => _remDueDate = d),
                      ),
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        height: 42,
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: const Color(0xFFFCD34D)),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                _formatDisplayDate(_remDueDate),
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  color: Color(0xFF0F172A),
                                ),
                              ),
                            ),
                            const Icon(
                              LucideIcons.calendar,
                              size: 14,
                              color: Color(0xFF64748B),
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
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            height: 42,
            child: ElevatedButton.icon(
              onPressed: _isSubmitting ? null : _submitReminder,
              icon: const Icon(LucideIcons.bell, size: 15),
              label: _isSubmitting
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : Text(
                      _editingReminder != null
                          ? (_l10n?.peopleUpdateAlarm ?? 'Update Alarm')
                          : (_l10n?.peopleEnableAlarm ?? 'Enable Alarm'),
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFD97706),
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  InputDecoration _inputDecoration({String? hint, Color? borderColor}) {
    final c = borderColor ?? const Color(0xFFCBD5E1);
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(fontSize: 12.5, color: Color(0xFF94A3B8)),
      filled: true,
      fillColor: Colors.white,
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: c),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: _primaryGreen, width: 1.4),
      ),
    );
  }

  Widget _buildFooter() {
    if (_rightMode == _RightPanelMode.transactionForm) {
      return Align(
        alignment: Alignment.centerRight,
        child: TextButton(
          onPressed: () => setState(() {
            _editingTx = null;
            _rightMode = _RightPanelMode.alerts;
          }),
          style: TextButton.styleFrom(
            backgroundColor: const Color(0xFFFEE2E2),
            foregroundColor: const Color(0xFFB91C1C),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: Text(
            _l10n?.peopleCancelEntry ?? 'Cancel Entry',
            style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700),
          ),
        ),
      );
    }

    if (_rightMode == _RightPanelMode.reminderForm) {
      return Align(
        alignment: Alignment.centerRight,
        child: TextButton(
          onPressed: () => setState(() {
            _editingReminder = null;
            _rightMode = _RightPanelMode.alerts;
          }),
          style: TextButton.styleFrom(
            backgroundColor: const Color(0xFFFEE2E2),
            foregroundColor: const Color(0xFFB91C1C),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: Text(
            _l10n?.peopleCancelAlarm ?? 'Cancel Alarm',
            style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700),
          ),
        ),
      );
    }

    return Wrap(
      alignment: WrapAlignment.end,
      spacing: 10,
      runSpacing: 8,
      children: [
        OutlinedButton.icon(
          onPressed: _openNewTransactionForm,
          icon: const Icon(LucideIcons.plus, size: 14),
          label: Text(
            _l10n?.peopleRecordTransaction ?? 'Record Transaction',
            style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700),
          ),
          style: OutlinedButton.styleFrom(
            foregroundColor: const Color(0xFF1E293B),
            backgroundColor: const Color(0xFFF8FAFC),
            side: const BorderSide(color: Color(0xFFE2E8F0)),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        ElevatedButton.icon(
          onPressed: _openNewReminderForm,
          icon: const Icon(LucideIcons.bell, size: 14),
          label: Text(
            _l10n?.peopleSetMaturityDue ?? 'Set Maturity Due',
            style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFFEF3C7),
            foregroundColor: const Color(0xFFB45309),
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
      ],
    );
  }
}
