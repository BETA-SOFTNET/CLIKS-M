import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../widgets/app_ui_kit.dart';
import '../widgets/create_split_ticket_dialog.dart';
import '../../../widgets/bento/bento.dart';

// Persistent In-Memory Store for Split Expenses across navigation tabs
class SplitExpenseStore {
  static List<Map<String, dynamic>> tickets = [];

  static String? selectedTicketId;
}

class SplitCollectPage extends StatefulWidget {
  const SplitCollectPage({super.key});

  @override
  State<SplitCollectPage> createState() => _SplitCollectPageState();
}

class _SplitCollectPageState extends State<SplitCollectPage> {
  String _searchQuery = '';
  String _expenseSearchQuery = '';
  bool _isExpenseSearchVisible = false;
  bool _isSummaryExpanded = true;

  List<Map<String, dynamic>> get _tickets => SplitExpenseStore.tickets;
  String? get _selectedTicketId => SplitExpenseStore.selectedTicketId;
  set _selectedTicketId(String? id) => SplitExpenseStore.selectedTicketId = id;

  String _formatAmount(double amt) {
    if (amt % 1 == 0) {
      return amt.toInt().toString().replaceAllMapped(
        RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
        (m) => '${m[1]},',
      );
    } else {
      return amt
          .toStringAsFixed(2)
          .replaceAllMapped(
            RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
            (m) => '${m[1]},',
          );
    }
  }

  Map<String, dynamic>? get _selectedTicket {
    if (_selectedTicketId == null) return null;
    try {
      return _tickets.firstWhere((t) => t['id'] == _selectedTicketId);
    } catch (_) {
      return null;
    }
  }

  void _createNewTicket() async {
    final result = await showDialog<Map<String, dynamic>>(
      context: context,
      builder: (context) => const CreateSplitTicketDialog(),
    );

    if (result != null) {
      setState(() {
        _tickets.add(result);
        _selectedTicketId = result['id'] as String;
      });
      AppSnackbar.show(
        context,
        "Split ticket '${result['title']}' created successfully!",
        type: SnackType.success,
      );
    }
  }

  void _deleteTicket(String ticketId) {
    final ticket = _tickets.firstWhere(
      (t) => t['id'] == ticketId,
      orElse: () => {},
    );
    setState(() {
      _tickets.removeWhere((t) => t['id'] == ticketId);
      if (_selectedTicketId == ticketId) {
        _selectedTicketId = null;
      }
    });
    if (ticket.isNotEmpty) {
      AppSnackbar.show(
        context,
        "Ticket '${ticket['title']}' deleted.",
        type: SnackType.info,
      );
    }
  }

  void _deleteExpense(Map<String, dynamic> ticket, String expenseId) {
    setState(() {
      (ticket['expenses'] as List<Map<String, dynamic>>).removeWhere(
        (e) => e['id'] == expenseId,
      );
    });
    AppSnackbar.show(context, "Expense deleted.", type: SnackType.info);
  }

  void _deleteSettlement(Map<String, dynamic> ticket, String settlementId) {
    setState(() {
      (ticket['settlements'] as List<Map<String, dynamic>>).removeWhere(
        (s) => s['id'] == settlementId,
      );
    });
    AppSnackbar.show(context, "Settlement removed.", type: SnackType.info);
  }

  void _settleDebt(
    Map<String, dynamic> ticket,
    String debtor,
    String creditor,
    double amount,
  ) {
    setState(() {
      (ticket['settlements'] as List<Map<String, dynamic>>).add({
        'id': 'settle_${DateTime.now().millisecondsSinceEpoch}',
        'debtor': debtor,
        'creditor': creditor,
        'amount': amount,
        'date': DateTime.now().toString().split(' ')[0],
        'note': 'debt : $debtor paid $creditor',
      });
    });
    AppSnackbar.show(
      context,
      "Settled ₹${_formatAmount(amount)} from $debtor to $creditor!",
      type: SnackType.success,
    );
  }

  void _showCustomPayDialog(
    Map<String, dynamic> ticket,
    Map<String, dynamic> debt,
  ) {
    final debtor = debt['from'] as String;
    final creditor = debt['to'] as String;
    final maxAmount = (debt['amount'] as num).toDouble();
    final controller = TextEditingController(
      text: maxAmount % 1 == 0
          ? maxAmount.toInt().toString()
          : maxAmount.toStringAsFixed(2),
    );

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: const BoxDecoration(
                color: Color(0xFFD1FAE5),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                LucideIcons.banknote,
                color: Color(0xFF059669),
                size: 20,
              ),
            ),
            const SizedBox(width: 10),
            const Text(
              'Custom Pay',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: Color(0xFF0F172A),
              ),
            ),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Enter amount to settle from $debtor to $creditor (Max ₹${_formatAmount(maxAmount)})',
                style: const TextStyle(fontSize: 13, color: Color(0xFF64748B)),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: controller,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                inputFormatters: [
                  const CurrencyInputFormatter(
                    integerDigits: 12,
                    decimalDigits: 2,
                  ),
                  LengthLimitingTextInputFormatter(15),
                ],
                decoration: InputDecoration(
                  prefixText: '₹ ',
                  prefixStyle: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF0F172A),
                  ),
                  labelText: 'Payment Amount',
                  filled: true,
                  fillColor: const Color(0xFFF8FAFC),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            onPressed: () {
              final amt =
                  double.tryParse(controller.text.trim().replaceAll(',', '')) ??
                  0.0;
              if (amt <= 0) {
                AppSnackbar.show(
                  context,
                  'Please enter a valid amount',
                  type: SnackType.warning,
                );
                return;
              }
              if (amt > maxAmount + 0.005) {
                AppSnackbar.show(
                  context,
                  'Amount cannot exceed ₹${_formatAmount(maxAmount)}',
                  type: SnackType.warning,
                );
                return;
              }
              Navigator.pop(ctx);
              _settleDebt(ticket, debtor, creditor, amt);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF10B981),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text(
              'Confirm Settle',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  // Calculate Net Balances for each participant in a ticket
  Map<String, double> _calculateBalances(Map<String, dynamic> ticket) {
    final participants = List<String>.from(ticket['participants'] as List);
    final balances = <String, double>{for (var p in participants) p: 0.0};

    final expenses = List<Map<String, dynamic>>.from(
      ticket['expenses'] as List,
    );
    for (var exp in expenses) {
      final paidBy = exp['paidBy'] as String;
      final amount = (exp['amount'] as num).toDouble();
      final shares = Map<String, dynamic>.from(exp['shares'] as Map? ?? {});

      balances.putIfAbsent(paidBy, () => 0.0);
      balances[paidBy] = balances[paidBy]! + amount;

      for (var p in participants) {
        final shareVal = shares.containsKey(p)
            ? (shares[p] as num).toDouble()
            : (amount / participants.length);
        balances.putIfAbsent(p, () => 0.0);
        balances[p] = balances[p]! - shareVal;
      }
    }

    // Adjust settlements
    final settlements = List<Map<String, dynamic>>.from(
      ticket['settlements'] as List,
    );
    for (var st in settlements) {
      final debtor = st['debtor'] as String;
      final creditor = st['creditor'] as String;
      final amt = (st['amount'] as num).toDouble();

      balances.putIfAbsent(debtor, () => 0.0);
      balances.putIfAbsent(creditor, () => 0.0);
      balances[debtor] = balances[debtor]! + amt;
      balances[creditor] = balances[creditor]! - amt;
    }

    return balances;
  }

  // Calculate Simplified Debts using optimal Minimum Cash Flow
  List<Map<String, dynamic>> _calculateSimplifiedDebts(
    Map<String, double> balances,
  ) {
    final debtors = <String, double>{};
    final creditors = <String, double>{};

    balances.forEach((person, bal) {
      final roundedBal = (bal * 100).roundToDouble() / 100.0;
      if (roundedBal < -0.005) {
        debtors[person] = -roundedBal;
      } else if (roundedBal > 0.005) {
        creditors[person] = roundedBal;
      }
    });

    final debts = <Map<String, dynamic>>[];

    // Standard Minimized Cash-Flow (Simplified Debts) algorithm:
    // Resolves debts in the minimum number of transactions with zero redundant repetitions.
    while (debtors.isNotEmpty && creditors.isNotEmpty) {
      String? bestDebtor;
      String? bestCreditor;
      double matchAmount = 0.0;

      // 1. Exact match priority: If a debtor owes exactly what a creditor is owed, match them directly.
      for (final d in debtors.entries) {
        for (final c in creditors.entries) {
          if ((d.value - c.value).abs() < 0.005) {
            bestDebtor = d.key;
            bestCreditor = c.key;
            matchAmount = d.value;
            break;
          }
        }
        if (bestDebtor != null) break;
      }

      // 2. Greedy match: Match the person with the largest debt to the person owed the most.
      if (bestDebtor == null || bestCreditor == null) {
        bestDebtor = debtors.entries
            .reduce((a, b) => a.value > b.value ? a : b)
            .key;
        bestCreditor = creditors.entries
            .reduce((a, b) => a.value > b.value ? a : b)
            .key;
        final dVal = debtors[bestDebtor]!;
        final cVal = creditors[bestCreditor]!;
        matchAmount = dVal < cVal ? dVal : cVal;
      }

      if (matchAmount > 0.005) {
        debts.add({
          'from': bestDebtor,
          'to': bestCreditor,
          'amount': matchAmount,
        });

        debtors[bestDebtor] = debtors[bestDebtor]! - matchAmount;
        creditors[bestCreditor] = creditors[bestCreditor]! - matchAmount;
      }

      if (debtors[bestDebtor]! < 0.005) {
        debtors.remove(bestDebtor);
      }
      if (creditors[bestCreditor]! < 0.005) {
        creditors.remove(bestCreditor);
      }
    }

    // Sort debts descending by amount for clean, predictable presentation
    debts.sort((a, b) => (b['amount'] as num).compareTo(a['amount'] as num));

    return debts;
  }

  // RECORD EXPENSE MODAL DIALOG (Matches Image 5)
  void _showRecordExpenseDialog(
    Map<String, dynamic> ticket, [
    Map<String, dynamic>? existingExpense,
  ]) {
    final participants = List<String>.from(ticket['participants'] as List);

    final descController = TextEditingController(
      text: existingExpense != null ? existingExpense['description'] : '',
    );
    final amountController = TextEditingController(
      text: existingExpense != null
          ? (existingExpense['amount'] as num).toInt().toString()
          : '',
    );
    final dateController = TextEditingController(
      text: existingExpense != null ? existingExpense['date'] : '26/09/2026',
    );
    String paidBy = existingExpense != null
        ? existingExpense['paidBy']
        : (participants.contains('You') ? 'You' : participants.first);
    bool isCustomSplit = existingExpense != null
        ? existingExpense['splitMode'] == 'Customize Shares'
        : false;

    final customShareControllers = <String, TextEditingController>{};
    for (var p in participants) {
      double initialShare = 0.0;
      if (existingExpense != null && existingExpense['shares'] != null) {
        initialShare =
            (existingExpense['shares'][p] as num?)?.toDouble() ?? 0.0;
      }
      customShareControllers[p] = TextEditingController(
        text: initialShare > 0 ? initialShare.toStringAsFixed(2) : '0.00',
      );
    }

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setModalState) {
          final totalAmount =
              double.tryParse(
                amountController.text.trim().replaceAll(',', ''),
              ) ??
              0.0;
          final equalShare = participants.isNotEmpty
              ? (totalAmount / participants.length)
              : 0.0;

          double sumCustomShares = 0.0;
          for (var p in participants) {
            sumCustomShares +=
                double.tryParse(
                  customShareControllers[p]!.text.trim().replaceAll(',', ''),
                ) ??
                0.0;
          }
          final diff = totalAmount - sumCustomShares;

          return Dialog(
            backgroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            insetPadding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 24,
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(28, 24, 28, 28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          existingExpense != null
                              ? 'Edit Expense'
                              : 'Record Expense',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF064E3B),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(
                            LucideIcons.x,
                            size: 18,
                            color: Color(0xFF64748B),
                          ),
                          onPressed: () => Navigator.pop(ctx),
                          style: IconButton.styleFrom(
                            backgroundColor: const Color(0xFFF1F5F9),
                            shape: const CircleBorder(),
                            padding: const EdgeInsets.all(6),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Row 1: EXPENSE DESCRIPTION & AMOUNT
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 3,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildDialogInputLabel('EXPENSE DESCRIPTION'),
                              TextFormField(
                                controller: descController,
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF0F172A),
                                  fontWeight: FontWeight.w500,
                                ),
                                decoration: _dialogInputDecoration(
                                  'e.g. Dinner, Uber, Flight ticket',
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          flex: 2,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildDialogInputLabel('AMOUNT (₹)'),
                              TextFormField(
                                controller: amountController,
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
                                onChanged: (_) => setModalState(() {}),
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF0F172A),
                                  fontWeight: FontWeight.bold,
                                ),
                                decoration: _dialogInputDecoration('0.00'),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),

                    // Row 2: WHO PAID? & DATE
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildDialogInputLabel('WHO PAID?'),
                              Container(
                                height: 44,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: const Color(0xFFCBD5E1),
                                  ),
                                ),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton<String>(
                                    value: paidBy,
                                    isExpanded: true,
                                    icon: const Icon(
                                      LucideIcons.chevronDown,
                                      size: 16,
                                      color: Color(0xFF64748B),
                                    ),
                                    items: participants.map((p) {
                                      return DropdownMenuItem(
                                        value: p,
                                        child: Text(
                                          p,
                                          style: const TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w600,
                                            color: Color(0xFF0F172A),
                                          ),
                                        ),
                                      );
                                    }).toList(),
                                    onChanged: (v) {
                                      if (v != null)
                                        setModalState(() => paidBy = v);
                                    },
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildDialogInputLabel('DATE'),
                              TextFormField(
                                controller: dateController,
                                readOnly: true,
                                onTap: () async {
                                  final now = DateTime.now();
                                  final picked = await showDatePicker(
                                    context: context,
                                    initialDate: now,
                                    firstDate: DateTime(2020),
                                    lastDate: DateTime(2030),
                                  );
                                  if (picked != null) {
                                    final d = picked.day.toString().padLeft(
                                      2,
                                      '0',
                                    );
                                    final m = picked.month.toString().padLeft(
                                      2,
                                      '0',
                                    );
                                    final y = picked.year.toString();
                                    dateController.text = '$d/$m/$y';
                                    setModalState(() {});
                                  }
                                },
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF0F172A),
                                ),
                                decoration: _dialogInputDecoration('26/09/2026')
                                    .copyWith(
                                      suffixIcon: const Icon(
                                        LucideIcons.calendar,
                                        size: 16,
                                        color: Color(0xFF0F172A),
                                      ),
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),

                    // Section 3: ATTACH YOUR EXPENSES
                    _buildDialogInputLabel('ATTACH YOUR EXPENSES'),
                    InkWell(
                      onTap: () {
                        AppSnackbar.show(
                          context,
                          "Receipt attached successfully.",
                          type: SnackType.info,
                        );
                      },
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          vertical: 18,
                          horizontal: 16,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF8FAFC),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: const Color(0xFF93C5FD),
                            style: BorderStyle.solid,
                            width: 1.2,
                          ),
                        ),
                        child: const Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              LucideIcons.upload,
                              size: 20,
                              color: Color(0xFF059669),
                            ),
                            SizedBox(height: 6),
                            Text(
                              'Click to upload invoice / receipt copy',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF0F172A),
                              ),
                            ),
                            SizedBox(height: 3),
                            Text(
                              'Supports PNG, JPG, WEBP, or PDF (up to 20MB)',
                              style: TextStyle(
                                fontSize: 11,
                                color: Color(0xFF64748B),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Section 4: SPLITTING PROTOCOL
                    _buildDialogInputLabel('SPLITTING PROTOCOL'),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () =>
                                setModalState(() => isCustomSplit = false),
                            style: OutlinedButton.styleFrom(
                              backgroundColor: Colors.white,
                              side: BorderSide(
                                color: !isCustomSplit
                                    ? const Color(0xFF0284C7)
                                    : const Color(0xFFE2E8F0),
                                width: !isCustomSplit ? 2 : 1,
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: Text(
                              'Split Equally',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 13,
                                color: !isCustomSplit
                                    ? const Color(0xFF0284C7)
                                    : const Color(0xFF64748B),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () =>
                                setModalState(() => isCustomSplit = true),
                            style: OutlinedButton.styleFrom(
                              backgroundColor: Colors.white,
                              side: BorderSide(
                                color: isCustomSplit
                                    ? const Color(0xFF0284C7)
                                    : const Color(0xFFE2E8F0),
                                width: isCustomSplit ? 2 : 1,
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: Text(
                              'Customize Shares',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 13,
                                color: isCustomSplit
                                    ? const Color(0xFF0284C7)
                                    : const Color(0xFF64748B),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),

                    // Section 5: SHARES ALLOCATIONS
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'SHARES ALLOCATIONS',
                            style: TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF64748B),
                              letterSpacing: 0.5,
                            ),
                          ),
                          const SizedBox(height: 14),
                          ...participants.map((p) {
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 10.0),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      p,
                                      style: const TextStyle(
                                        fontSize: 13.5,
                                        fontWeight: FontWeight.w700,
                                        color: Color(0xFF0F172A),
                                      ),
                                    ),
                                  ),
                                  if (isCustomSplit)
                                    SizedBox(
                                      width: 110,
                                      height: 36,
                                      child: TextFormField(
                                        controller: customShareControllers[p],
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
                                        onChanged: (_) => setModalState(() {}),
                                        textAlign: TextAlign.end,
                                        style: const TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        decoration: InputDecoration(
                                          prefixText: '₹ ',
                                          prefixStyle: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 13,
                                          ),
                                          contentPadding:
                                              const EdgeInsets.symmetric(
                                                horizontal: 10,
                                                vertical: 8,
                                              ),
                                          filled: true,
                                          fillColor: Colors.white,
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                            borderSide: const BorderSide(
                                              color: Color(0xFFCBD5E1),
                                            ),
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                            borderSide: const BorderSide(
                                              color: Color(0xFFCBD5E1),
                                            ),
                                          ),
                                        ),
                                      ),
                                    )
                                  else
                                    Text(
                                      '₹${equalShare.toStringAsFixed(2)}',
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w800,
                                        color: Color(0xFF0F172A),
                                      ),
                                    ),
                                ],
                              ),
                            );
                          }),
                          if (isCustomSplit) ...[
                            const SizedBox(height: 8),
                            Builder(
                              builder: (context) {
                                String formatAmt(double val) {
                                  final s = val.toStringAsFixed(2);
                                  final parts = s.split('.');
                                  final intPart = parts[0];
                                  final decPart = parts[1];
                                  if (intPart.length > 3) {
                                    final last3 = intPart.substring(
                                      intPart.length - 3,
                                    );
                                    final rest = intPart.substring(
                                      0,
                                      intPart.length - 3,
                                    );
                                    return '$rest,$last3.$decPart';
                                  }
                                  return s;
                                }

                                final String allocText;
                                final bool isMatched = diff.abs() < 0.01;
                                if (isMatched) {
                                  allocText =
                                      'Allocated: ₹${formatAmt(sumCustomShares)} (100% matched)';
                                } else if (diff < 0) {
                                  allocText =
                                      'Allocated: ₹${formatAmt(sumCustomShares)} (Over: ₹${formatAmt(-diff)})';
                                } else {
                                  allocText =
                                      'Allocated: ₹${formatAmt(sumCustomShares)} (Remaining: ₹${formatAmt(diff)})';
                                }

                                return Row(
                                  children: [
                                    Icon(
                                      isMatched
                                          ? LucideIcons.checkCircle
                                          : LucideIcons.alertCircle,
                                      size: 14,
                                      color: isMatched
                                          ? const Color(0xFF10B981)
                                          : const Color(0xFFDC2626),
                                    ),
                                    const SizedBox(width: 6),
                                    Expanded(
                                      child: Text(
                                        allocText,
                                        style: TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.bold,
                                          color: isMatched
                                              ? const Color(0xFF10B981)
                                              : const Color(0xFFDC2626),
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Section 6: Log Expense Button
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          if (descController.text.trim().isEmpty) {
                            AppSnackbar.show(
                              context,
                              "Please enter an expense description.",
                              type: SnackType.error,
                            );
                            return;
                          }
                          if (totalAmount <= 0) {
                            AppSnackbar.show(
                              context,
                              "Please enter a valid amount.",
                              type: SnackType.error,
                            );
                            return;
                          }
                          if (totalAmount > kMaxAllowedAmount) {
                            AppSnackbar.show(
                              context,
                              "Amount cannot exceed $kMaxAllowedAmountText",
                              type: SnackType.error,
                            );
                            return;
                          }

                          if (isCustomSplit && diff.abs() >= 0.01) {
                            showDialog(
                              context: context,
                              builder: (ctx2) => Dialog(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(24),
                                ),
                                backgroundColor: Colors.white,
                                child: Container(
                                  width: 380,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 26,
                                    vertical: 28,
                                  ),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Container(
                                        width: 52,
                                        height: 52,
                                        decoration: const BoxDecoration(
                                          color: Color(0xFFEFF6FF),
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Icon(
                                          LucideIcons.alertCircle,
                                          color: Color(0xFF2563EB),
                                          size: 26,
                                        ),
                                      ),
                                      const SizedBox(height: 18),
                                      Text(
                                        'The sum of custom shares (₹${sumCustomShares.toStringAsFixed(2)}) must exactly match the total expense amount (₹${totalAmount.toStringAsFixed(2)})!',
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          fontSize: 15.5,
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFF0F172A),
                                          height: 1.45,
                                        ),
                                      ),
                                      const SizedBox(height: 24),
                                      SizedBox(
                                        width: double.infinity,
                                        height: 46,
                                        child: ElevatedButton(
                                          onPressed: () => Navigator.pop(ctx2),
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: const Color(
                                              0xFF2563EB,
                                            ),
                                            foregroundColor: Colors.white,
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                            elevation: 0,
                                          ),
                                          child: const Text(
                                            'Got it',
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 14.5,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                            return;
                          }

                          final Map<String, double> finalShares = {};
                          if (isCustomSplit) {
                            for (var p in participants) {
                              final shareVal =
                                  double.tryParse(
                                    customShareControllers[p]!.text
                                        .trim()
                                        .replaceAll(',', ''),
                                  ) ??
                                  0.0;
                              finalShares[p] = shareVal;
                            }
                          } else {
                            for (var p in participants) {
                              finalShares[p] = equalShare;
                            }
                          }

                          final newExp = {
                            'id': existingExpense != null
                                ? existingExpense['id']
                                : DateTime.now().millisecondsSinceEpoch
                                      .toString(),
                            'description': descController.text.trim(),
                            'amount': totalAmount,
                            'paidBy': paidBy,
                            'date': dateController.text.trim().replaceAll(
                              '/',
                              '-',
                            ),
                            'splitMode': isCustomSplit
                                ? 'Customize Shares'
                                : 'Equal Split',
                            'shares': finalShares,
                          };

                          setState(() {
                            final exps =
                                ticket['expenses']
                                    as List<Map<String, dynamic>>;
                            if (existingExpense != null) {
                              final idx = exps.indexWhere(
                                (e) => e['id'] == existingExpense['id'],
                              );
                              if (idx != -1) exps[idx] = newExp;
                            } else {
                              exps.add(newExp);
                            }
                          });

                          Navigator.pop(ctx);
                          AppSnackbar.show(
                            context,
                            existingExpense != null
                                ? "Expense updated!"
                                : "Expense logged successfully!",
                            type: SnackType.success,
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF0E4D34),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          existingExpense != null
                              ? 'Update Expense'
                              : 'Log Expense',
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  InputDecoration _dialogInputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Color(0xFF94A3B8), fontSize: 13),
      filled: true,
      fillColor: Colors.white,
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFCBD5E1)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFCBD5E1)),
      ),
      focusedBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(10)),
        borderSide: BorderSide(color: Color(0xFF0E4D34), width: 1.5),
      ),
    );
  }

  Widget _buildDialogInputLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6.0, left: 2),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w800,
          color: Color(0xFF64748B),
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 950;
    final paddingVal = isMobile ? 16.0 : 24.0;

    return Scaffold(
      backgroundColor: const Color(0xFFF7FAF8),
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          paddingVal,
          isMobile ? 16 : 20,
          paddingVal,
          isMobile ? 80 : 36,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTopHeader(context, isMobile),
            const SizedBox(height: 18),
            _selectedTicket != null
                ? _buildTicketDetailView(context, isMobile, _selectedTicket!)
                : _buildTicketsListView(context, isMobile),
          ],
        ),
      ),
    );
  }

  Widget _buildMacOsBentoHero(BuildContext context, bool isMobile) {
    double totalBudget = _tickets.fold(
      0.0,
      (sum, t) => sum + ((t['budget'] as num?)?.toDouble() ?? 0.0),
    );
    double totalSpent = 0.0;
    int totalExpensesCount = 0;
    for (final t in _tickets) {
      final exps = (t['expenses'] as List<dynamic>?) ?? [];
      totalExpensesCount += exps.length;
      for (final e in exps) {
        totalSpent += ((e['amount'] as num?)?.toDouble() ?? 0.0);
      }
    }
    final totalSpentFmt = totalSpent.toInt().toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (m) => '${m[1]},',
    );
    final totalBudgetFmt = totalBudget.toInt().toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (m) => '${m[1]},',
    );

    return MacOsSoftUiBentoHero(
      margin: EdgeInsets.zero,
      title: 'Splitwise & Team Disbursements',
      mainValue: '₹ $totalSpentFmt',
      subtitle:
          'Collaborative expense sharing, settlement tracking & group reconciliation',
      badgeText: 'SHARED EXPENSES LIVE',
      badgeIcon: LucideIcons.split,
      isMobile: isMobile,
      chips: [
        MacOsBentoHeroChip(
          label: 'Active Split Tickets',
          value: '${_tickets.length} Groups',
          icon: LucideIcons.receipt,
          accentColor: const Color(0xFF166534),
        ),
        MacOsBentoHeroChip(
          label: 'Total Group Budget',
          value: '₹ $totalBudgetFmt',
          icon: LucideIcons.wallet,
          accentColor: const Color(0xFF2563EB),
        ),
        MacOsBentoHeroChip(
          label: 'Recorded Expenses',
          value: '$totalExpensesCount Entries',
          icon: LucideIcons.badgePercent,
          accentColor: const Color(0xFFD97706),
        ),
      ],
      trailingAction: ElevatedButton.icon(
        onPressed: _createNewTicket,
        icon: const Icon(LucideIcons.plus, size: 14),
        label: const Text(
          'New Split Ticket',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF166534),
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }

  // TOP HEADER: Splitwise & Collect with icon and + New Split Ticket
  Widget _buildTopHeader(BuildContext context, bool isMobile) {
    if (isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: const Color(0xFF0E4D34),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  LucideIcons.creditCard,
                  color: Colors.white,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Splitwise & Collect',
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF0F172A),
                        letterSpacing: -0.2,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Divide collaborative bills, track expenses, and balance debts.',
                      style: TextStyle(
                        fontSize: 12,
                        color: Color(0xFF64748B),
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (_selectedTicket == null) ...[
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _createNewTicket,
                icon: const Icon(LucideIcons.plus, size: 16),
                label: const Text(
                  'New Split Ticket',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0E4D34),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  elevation: 0,
                ),
              ),
            ),
          ],
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: const Color(0xFF17633D),
            borderRadius: BorderRadius.circular(11),
          ),
          child: const Icon(
            LucideIcons.creditCard,
            color: Colors.white,
            size: 19,
          ),
        ),
        const SizedBox(width: 12),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Splitwise & Collect',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF07543D),
                  letterSpacing: -0.3,
                ),
              ),
              SizedBox(height: 3),
              Text(
                'Divide collaborative bills, track expenses, and simplify balances with team members.',
                style: TextStyle(fontSize: 12.5, color: Color(0xFF64748B)),
              ),
            ],
          ),
        ),
        if (_selectedTicket == null)
          ElevatedButton.icon(
            onPressed: _createNewTicket,
            icon: const Icon(LucideIcons.plus, size: 15),
            label: const Text(
              'New Split Ticket',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12.5),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF17633D),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              elevation: 0,
            ),
          ),
      ],
    );
  }

  // MAIN TICKETS GRID VIEW (Matches Image 1)
  Widget _buildTicketsListView(BuildContext context, bool isMobile) {
    final filteredTickets = _tickets.where((t) {
      final title = (t['title'] as String).toLowerCase();
      final desc = (t['description'] as String).toLowerCase();
      return title.contains(_searchQuery.toLowerCase()) ||
          desc.contains(_searchQuery.toLowerCase());
    }).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Search Input Bar
        Container(
          width: isMobile ? double.infinity : 290,
          height: 40,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: Row(
            children: [
              const Icon(
                LucideIcons.search,
                color: Color(0xFF94A3B8),
                size: 15,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: TextField(
                  onChanged: (v) => setState(() => _searchQuery = v),
                  decoration: const InputDecoration(
                    hintText: 'Search split tickets...',
                    hintStyle: TextStyle(
                      color: Color(0xFF94A3B8),
                      fontSize: 12.5,
                    ),
                    border: InputBorder.none,
                    isDense: true,
                  ),
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: Color(0xFF0F172A),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),

        if (filteredTickets.isEmpty)
          SizedBox(
            width: double.infinity,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 90, horizontal: 20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(LucideIcons.users, size: 40, color: Color(0xFFCBD5E1)),
                  SizedBox(height: 14),
                  Text(
                    'No Active Split Tickets',
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 15.5,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                  SizedBox(height: 6),
                  SizedBox(
                    width: 340,
                    child: Text(
                      'Create a new split ticket to begin tracking collaborative expenses with your co-workers.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12.5,
                        color: Color(0xFF64748B),
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          )
        else
          LayoutBuilder(
            builder: (context, constraints) {
              final double cardWidth = isMobile
                  ? constraints.maxWidth
                  : (constraints.maxWidth - 40) / 3 > 300
                  ? (constraints.maxWidth - 40) / 3
                  : 340;

              return Wrap(
                spacing: 20,
                runSpacing: 20,
                children: filteredTickets
                    .map((t) => _buildTicketCard(context, cardWidth, t))
                    .toList(),
              );
            },
          ),
      ],
    );
  }

  // TICKET CARD (Matches Image 1)
  Widget _buildTicketCard(
    BuildContext context,
    double width,
    Map<String, dynamic> ticket,
  ) {
    final participants = List<String>.from(
      ticket['participants'] as List? ?? [],
    );
    final expenses = List<Map<String, dynamic>>.from(
      ticket['expenses'] as List? ?? [],
    );

    double totalSpent = 0.0;
    for (var e in expenses) {
      totalSpent += (e['amount'] as num).toDouble();
    }
    final totalSpentStr = totalSpent.toInt().toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (m) => '${m[1]},',
    );

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => setState(() => _selectedTicketId = ticket['id'] as String),
        child: Container(
          width: width,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFE5E7EB)),
            boxShadow: const [],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title & 3-dots Menu
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      ticket['title'] as String,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF0F172A),
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  PopupMenuButton<String>(
                    icon: const Icon(
                      LucideIcons.moreVertical,
                      size: 16,
                      color: Color(0xFF94A3B8),
                    ),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    onSelected: (val) {
                      if (val == 'view') {
                        setState(
                          () => _selectedTicketId = ticket['id'] as String,
                        );
                      } else if (val == 'delete') {
                        _deleteTicket(ticket['id'] as String);
                      }
                    },
                    itemBuilder: (context) => [
                      const PopupMenuItem(
                        value: 'view',
                        child: Text('View Details'),
                      ),
                      const PopupMenuItem(
                        value: 'delete',
                        child: Text(
                          'Delete Ticket',
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 6),

              // Currency Chip (INR)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  ticket['currency'] as String? ?? 'INR',
                  style: const TextStyle(
                    color: Color(0xFF64748B),
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Description
              Text(
                ticket['description'] as String? ?? '',
                style: const TextStyle(
                  fontSize: 12.5,
                  color: Color(0xFF64748B),
                  fontWeight: FontWeight.w400,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 28),

              // Divider
              const Divider(height: 1, color: Color(0xFFF1F5F9)),
              const SizedBox(height: 16),

              // Footer: Members count & Total Spent
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(
                        LucideIcons.users,
                        size: 15,
                        color: Color(0xFF0E4D34),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '${participants.length} Members',
                        style: const TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF0E4D34),
                        ),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const Text(
                        'TOTAL SPENT',
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF64748B),
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '₹$totalSpentStr',
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // TICKET DETAIL VIEW (Matches Images 2, 3, 4)
  Widget _buildTicketDetailView(
    BuildContext context,
    bool isMobile,
    Map<String, dynamic> ticket,
  ) {
    final expenses = List<Map<String, dynamic>>.from(
      ticket['expenses'] as List? ?? [],
    );
    final filteredExpenses = expenses.where((e) {
      final desc = (e['description'] as String).toLowerCase();
      final paid = (e['paidBy'] as String).toLowerCase();
      return desc.contains(_expenseSearchQuery.toLowerCase()) ||
          paid.contains(_expenseSearchQuery.toLowerCase());
    }).toList();

    double totalOutlay = 0.0;
    for (var e in expenses) {
      totalOutlay += (e['amount'] as num).toDouble();
    }
    final totalOutlayStr = totalOutlay.toInt().toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (m) => '${m[1]},',
    );

    final balances = _calculateBalances(ticket);
    final debts = _calculateSimplifiedDebts(balances);
    final settlements = List<Map<String, dynamic>>.from(
      ticket['settlements'] as List? ?? [],
    );

    double totalSettled = 0.0;
    for (var s in settlements) {
      totalSettled += (s['amount'] as num).toDouble();
    }
    final totalSettledStr = totalSettled.toInt().toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (m) => '${m[1]},',
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Sub-navigation: Back to all tickets & + Add Expense Button (Image 2)
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: InkWell(
                onTap: () => setState(() => _selectedTicketId = null),
                child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 4.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        LucideIcons.chevronLeft,
                        size: 16,
                        color: Color(0xFF0E4D34),
                      ),
                      SizedBox(width: 4),
                      Flexible(
                        child: Text(
                          'Back to all tickets',
                          style: TextStyle(
                            color: Color(0xFF0E4D34),
                            fontWeight: FontWeight.w700,
                            fontSize: 13,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            ElevatedButton.icon(
              onPressed: () => _showRecordExpenseDialog(ticket),
              icon: const Icon(LucideIcons.plus, size: 15),
              label: const Text(
                'Add Expense',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12.5),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0E4D34),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                elevation: 0,
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),

        // Group Banner Outlay Card (Image 2)
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(isMobile ? 16 : 22),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFE5E7EB)),
            boxShadow: const [],
          ),
          child: isMobile
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFECFDF5),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '${ticket['currency'] ?? 'INR'} GROUP',
                            style: const TextStyle(
                              color: Color(0xFF059669),
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              const Text(
                                'TOTAL GROUP OUTLAY',
                                style: TextStyle(
                                  fontSize: 9,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF64748B),
                                  letterSpacing: 0.5,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 2),
                              FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  '₹$totalOutlayStr',
                                  style: const TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xFF0F172A),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      ticket['title'] as String,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                    if ((ticket['description'] as String? ?? '')
                        .isNotEmpty) ...[
                      const SizedBox(height: 3),
                      Text(
                        ticket['description'] as String,
                        style: const TextStyle(
                          fontSize: 12.5,
                          color: Color(0xFF64748B),
                        ),
                      ),
                    ],
                  ],
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFECFDF5),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              '${ticket['currency'] ?? 'INR'} GROUP',
                              style: const TextStyle(
                                color: Color(0xFF059669),
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            ticket['title'] as String,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF0F172A),
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            ticket['description'] as String? ?? '',
                            style: const TextStyle(
                              fontSize: 12.5,
                              color: Color(0xFF64748B),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const Text(
                          'TOTAL GROUP OUTLAY',
                          style: TextStyle(
                            fontSize: 9.5,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF64748B),
                            letterSpacing: 0.5,
                          ),
                        ),
                        const SizedBox(height: 4),
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            '₹$totalOutlayStr',
                            style: const TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF0F172A),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
        ),
        const SizedBox(height: 24),

        // 2-Column Layout (Left: Logged Expenses, Right: Summary, Simplified Debts, Settlements)
        isMobile
            ? Column(
                children: [
                  _buildLoggedExpensesColumn(
                    context,
                    isMobile,
                    ticket,
                    filteredExpenses,
                  ),
                  const SizedBox(height: 24),
                  _buildRightDetailColumn(
                    context,
                    isMobile,
                    ticket,
                    balances,
                    debts,
                    settlements,
                    totalSettledStr,
                  ),
                ],
              )
            : Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 6,
                    child: _buildLoggedExpensesColumn(
                      context,
                      isMobile,
                      ticket,
                      filteredExpenses,
                    ),
                  ),
                  const SizedBox(width: 24),
                  Expanded(
                    flex: 5,
                    child: _buildRightDetailColumn(
                      context,
                      isMobile,
                      ticket,
                      balances,
                      debts,
                      settlements,
                      totalSettledStr,
                    ),
                  ),
                ],
              ),
      ],
    );
  }

  // LEFT COLUMN: LOGGED EXPENSES
  Widget _buildLoggedExpensesColumn(
    BuildContext context,
    bool isMobile,
    Map<String, dynamic> ticket,
    List<Map<String, dynamic>> expenses,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header Row: LOGGED EXPENSES, Sessions chip, search, share, download
        Row(
          children: [
            Flexible(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Flexible(
                    child: Text(
                      'LOGGED EXPENSES',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF0F172A),
                        letterSpacing: 0.5,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 7,
                      vertical: 2.5,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF1F5F9),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '${expenses.length} Sessions',
                      style: const TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF64748B),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 4),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(
                    LucideIcons.search,
                    size: 16,
                    color: Color(0xFF64748B),
                  ),
                  padding: const EdgeInsets.all(5),
                  constraints: const BoxConstraints(),
                  onPressed: () {
                    setState(() {
                      _isExpenseSearchVisible = !_isExpenseSearchVisible;
                      if (!_isExpenseSearchVisible) _expenseSearchQuery = '';
                    });
                  },
                ),
                const SizedBox(width: 2),
                IconButton(
                  icon: const Icon(
                    LucideIcons.share2,
                    size: 16,
                    color: Color(0xFF64748B),
                  ),
                  padding: const EdgeInsets.all(5),
                  constraints: const BoxConstraints(),
                  onPressed: () => AppSnackbar.show(
                    context,
                    "Exporting expense breakdown...",
                    type: SnackType.info,
                  ),
                ),
                const SizedBox(width: 2),
                IconButton(
                  icon: const Icon(
                    LucideIcons.download,
                    size: 16,
                    color: Color(0xFF64748B),
                  ),
                  padding: const EdgeInsets.all(5),
                  constraints: const BoxConstraints(),
                  onPressed: () => AppSnackbar.show(
                    context,
                    "Downloading PDF report...",
                    type: SnackType.info,
                  ),
                ),
              ],
            ),
          ],
        ),
        if (_isExpenseSearchVisible) ...[
          const SizedBox(height: 12),
          Container(
            height: 38,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: TextField(
              onChanged: (v) => setState(() => _expenseSearchQuery = v),
              decoration: const InputDecoration(
                hintText: 'Filter logged expenses...',
                hintStyle: TextStyle(fontSize: 12, color: Color(0xFF94A3B8)),
                border: InputBorder.none,
                isDense: true,
              ),
              style: const TextStyle(fontSize: 12),
            ),
          ),
        ],
        const SizedBox(height: 16),

        if (expenses.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: const Column(
              children: [
                Icon(LucideIcons.receipt, size: 36, color: Color(0xFF94A3B8)),
                SizedBox(height: 10),
                Text(
                  'No expenses logged yet',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                    color: Color(0xFF64748B),
                  ),
                ),
              ],
            ),
          )
        else
          Column(
            children: expenses.map((exp) {
              final amt = (exp['amount'] as num).toDouble();
              final amtFormatted = amt.toInt().toString().replaceAllMapped(
                RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
                (m) => '${m[1]},',
              );

              if (isMobile) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFFE5E7EB)),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          color: const Color(0xFFF8FAFC),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: const Color(0xFFE2E8F0)),
                        ),
                        child: const Icon(
                          LucideIcons.receipt,
                          size: 18,
                          color: Color(0xFF0E4D34),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              exp['description'] as String,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF0F172A),
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 3),
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFEFF6FF),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    exp['splitMode'] as String? ??
                                        'Equal Split',
                                    style: const TextStyle(
                                      color: Color(0xFF2563EB),
                                      fontSize: 9.5,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Flexible(
                                  child: Text(
                                    'Paid by ${exp['paidBy']}',
                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: Color(0xFF64748B),
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '₹$amtFormatted',
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF0F172A),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              InkWell(
                                onTap: () =>
                                    _showRecordExpenseDialog(ticket, exp),
                                borderRadius: BorderRadius.circular(6),
                                child: const Padding(
                                  padding: EdgeInsets.all(4),
                                  child: Icon(
                                    LucideIcons.pencil,
                                    size: 14,
                                    color: Color(0xFF64748B),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 6),
                              InkWell(
                                onTap: () =>
                                    _deleteExpense(ticket, exp['id'] as String),
                                borderRadius: BorderRadius.circular(6),
                                child: const Padding(
                                  padding: EdgeInsets.all(4),
                                  child: Icon(
                                    LucideIcons.trash2,
                                    size: 14,
                                    color: Color(0xFFEF4444),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              }

              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFE5E7EB)),
                  boxShadow: const [],
                ),
                child: Row(
                  children: [
                    const Icon(
                      LucideIcons.chevronRight,
                      size: 16,
                      color: Color(0xFF94A3B8),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      child: const Icon(
                        LucideIcons.receipt,
                        size: 16,
                        color: Color(0xFF64748B),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  exp['description'] as String,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xFF0F172A),
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFEFF6FF),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  exp['splitMode'] as String? ?? 'Equal Split',
                                  style: const TextStyle(
                                    color: Color(0xFF2563EB),
                                    fontSize: 9.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 3),
                          Text(
                            'Paid by ${exp['paidBy']} • ${exp['date']}',
                            style: const TextStyle(
                              fontSize: 11.5,
                              color: Color(0xFF64748B),
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    Text(
                      '₹$amtFormatted',
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                    const SizedBox(width: 10),
                    IconButton(
                      icon: const Icon(
                        LucideIcons.pencil,
                        size: 15,
                        color: Color(0xFF94A3B8),
                      ),
                      padding: const EdgeInsets.all(4),
                      constraints: const BoxConstraints(),
                      onPressed: () => _showRecordExpenseDialog(ticket, exp),
                    ),
                    const SizedBox(width: 6),
                    IconButton(
                      icon: const Icon(
                        LucideIcons.x,
                        size: 15,
                        color: Color(0xFF94A3B8),
                      ),
                      padding: const EdgeInsets.all(4),
                      constraints: const BoxConstraints(),
                      onPressed: () =>
                          _deleteExpense(ticket, exp['id'] as String),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
      ],
    );
  }

  // RIGHT COLUMN: SUMMARY, SIMPLIFIED DEBTS, SETTLEMENTS
  Widget _buildRightDetailColumn(
    BuildContext context,
    bool isMobile,
    Map<String, dynamic> ticket,
    Map<String, double> balances,
    List<Map<String, dynamic>> debts,
    List<Map<String, dynamic>> settlements,
    String totalSettledStr,
  ) {
    final participants = List<String>.from(
      ticket['participants'] as List? ?? [],
    );
    final expenses = List<Map<String, dynamic>>.from(
      ticket['expenses'] as List? ?? [],
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 1. SUMMARY CARD (Image 2)
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFFE2E8F0)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.01),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Row: Summary, INR chip, chevron
              Row(
                children: [
                  const Text(
                    'Summary',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEFF6FF),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      ticket['currency'] as String? ?? 'INR',
                      style: const TextStyle(
                        color: Color(0xFF2563EB),
                        fontSize: 9.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const Spacer(),
                  InkWell(
                    onTap: () => setState(
                      () => _isSummaryExpanded = !_isSummaryExpanded,
                    ),
                    child: Icon(
                      _isSummaryExpanded
                          ? LucideIcons.chevronUp
                          : LucideIcons.chevronDown,
                      size: 16,
                      color: const Color(0xFF64748B),
                    ),
                  ),
                ],
              ),
              if (_isSummaryExpanded) ...[
                const SizedBox(height: 14),
                ...participants.map((p) {
                  // Compute charged & paid for p
                  double paidVal = 0.0;
                  double chargedVal = 0.0;
                  for (var exp in expenses) {
                    final expAmt = (exp['amount'] as num).toDouble();
                    if (exp['paidBy'] == p) {
                      paidVal += expAmt;
                    }
                    final shares = Map<String, dynamic>.from(
                      exp['shares'] as Map? ?? {},
                    );
                    if (shares.containsKey(p)) {
                      chargedVal += (shares[p] as num).toDouble();
                    } else {
                      chargedVal += (expAmt / participants.length);
                    }
                  }

                  final net = balances[p] ?? 0.0;
                  final isPositive = net >= 0;
                  final netStr = net
                      .abs()
                      .toStringAsFixed(2)
                      .replaceAllMapped(
                        RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
                        (m) => '${m[1]},',
                      );
                  final chargedStr = chargedVal
                      .toInt()
                      .toString()
                      .replaceAllMapped(
                        RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
                        (m) => '${m[1]},',
                      );
                  final paidStr = paidVal.toInt().toString().replaceAllMapped(
                    RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
                    (m) => '${m[1]},',
                  );

                  return Container(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(color: Color(0xFFF1F5F9), width: 1),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                p,
                                style: const TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF0F172A),
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Charged ₹$chargedStr, Paid ₹$paidStr',
                                style: const TextStyle(
                                  fontSize: 11.5,
                                  color: Color(0xFF64748B),
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '${isPositive ? '+' : '-'}₹$netStr',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                            color: isPositive
                                ? const Color(0xFF059669)
                                : const Color(0xFFEF4444),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ],
            ],
          ),
        ),
        const SizedBox(height: 16),

        // 2. SIMPLIFIED DEBTS CARD (Images 3 & 4)
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFF0F172A), // Dark navy theme
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'SIMPLIFIED DEBTS',
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF94A3B8),
                  letterSpacing: 0.8,
                ),
              ),
              const SizedBox(height: 14),

              if (debts.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 12.0),
                  child: Row(
                    children: [
                      Icon(
                        LucideIcons.checkCircle2,
                        color: Color(0xFF10B981),
                        size: 16,
                      ),
                      SizedBox(width: 8),
                      Text(
                        'All balances are settled!',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                )
              else
                Column(
                  children: debts.map((d) {
                    final debtor = d['from'] as String;
                    final creditor = d['to'] as String;
                    final amt = (d['amount'] as num).toDouble();
                    final amtFormatted = _formatAmount(amt);

                    if (isMobile) {
                      return Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1E293B),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: const Color(0xFF334155)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: RichText(
                                    text: TextSpan(
                                      style: const TextStyle(
                                        fontSize: 13,
                                        color: Colors.white,
                                      ),
                                      children: [
                                        TextSpan(
                                          text: debtor,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        const TextSpan(text: ' owes '),
                                        TextSpan(
                                          text: creditor,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  '₹$amtFormatted',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xFF38BDF8),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                Expanded(
                                  child: OutlinedButton(
                                    onPressed: () =>
                                        _showCustomPayDialog(ticket, d),
                                    style: OutlinedButton.styleFrom(
                                      backgroundColor: const Color(0xFF1E293B),
                                      side: const BorderSide(
                                        color: Color(0xFF475569),
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 9,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                    child: const Text(
                                      'Custom Pay',
                                      style: TextStyle(
                                        fontSize: 11.5,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: ElevatedButton(
                                    onPressed: () => _settleDebt(
                                      ticket,
                                      debtor,
                                      creditor,
                                      amt,
                                    ),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFF10B981),
                                      foregroundColor: Colors.white,
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 9,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      elevation: 0,
                                    ),
                                    child: const Text(
                                      'Settle',
                                      style: TextStyle(
                                        fontSize: 11.5,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    }

                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E293B),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFF334155)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                RichText(
                                  text: TextSpan(
                                    style: const TextStyle(
                                      fontSize: 13,
                                      color: Colors.white,
                                    ),
                                    children: [
                                      TextSpan(
                                        text: debtor,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      const TextSpan(text: ' owes '),
                                      TextSpan(
                                        text: creditor,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '₹$amtFormatted',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xFF38BDF8),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Row(
                            children: [
                              OutlinedButton(
                                onPressed: () =>
                                    _showCustomPayDialog(ticket, d),
                                style: OutlinedButton.styleFrom(
                                  backgroundColor: const Color(0xFF1E293B),
                                  side: const BorderSide(
                                    color: Color(0xFF475569),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 8,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                child: const Text(
                                  'Custom Pay',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              ElevatedButton(
                                onPressed: () =>
                                    _settleDebt(ticket, debtor, creditor, amt),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF10B981),
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 8,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  elevation: 0,
                                ),
                                child: const Text(
                                  'Settle',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // 3. SETTLEMENTS SECTION (Images 3 & 4)
        Row(
          children: [
            const Icon(LucideIcons.check, size: 15, color: Color(0xFF059669)),
            const SizedBox(width: 6),
            Text(
              'SETTLEMENTS (${settlements.length})',
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w800,
                color: Color(0xFF065F46),
                letterSpacing: 0.5,
              ),
            ),
            const Spacer(),
            Text(
              'Settled: ₹$totalSettledStr',
              style: const TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w800,
                color: Color(0xFF059669),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),

        if (settlements.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: const Center(
              child: Text(
                'No settlements logged yet',
                style: TextStyle(fontSize: 12, color: Color(0xFF64748B)),
              ),
            ),
          )
        else
          Column(
            children: settlements.map((st) {
              final amt = (st['amount'] as num).toDouble();
              final amtFormatted = _formatAmount(amt);
              final note =
                  st['note'] as String? ??
                  '${st['debtor']} paid ${st['creditor']}';

              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFECFDF5),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFA7F3D0)),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 26,
                      height: 26,
                      decoration: BoxDecoration(
                        color: const Color(0xFFD1FAE5),
                        shape: BoxShape.circle,
                        border: Border.all(color: const Color(0xFF6EE7B7)),
                      ),
                      child: const Icon(
                        LucideIcons.check,
                        size: 14,
                        color: Color(0xFF059669),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  'Settlement for $note',
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF065F46),
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFD1FAE5),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: const Text(
                                  'Settlement',
                                  style: TextStyle(
                                    color: Color(0xFF047857),
                                    fontSize: 9,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Paid by ${st['debtor']} • ${st['date']}',
                            style: const TextStyle(
                              fontSize: 11,
                              color: Color(0xFF047857),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      '+₹$amtFormatted',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF059669),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      icon: const Icon(
                        LucideIcons.x,
                        size: 14,
                        color: Color(0xFF64748B),
                      ),
                      padding: const EdgeInsets.all(4),
                      constraints: const BoxConstraints(),
                      onPressed: () =>
                          _deleteSettlement(ticket, st['id'] as String),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
      ],
    );
  }
}
