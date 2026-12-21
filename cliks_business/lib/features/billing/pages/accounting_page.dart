import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/navigation/navigation_provider.dart';
import '../../../core/network/api_exception.dart';
import '../providers/finance_provider.dart';
import '../repositories/finance_repository.dart';

class AccountingPage extends ConsumerStatefulWidget {
  const AccountingPage({super.key});

  @override
  ConsumerState<AccountingPage> createState() => _AccountingPageState();
}

class _AccountingPageState extends ConsumerState<AccountingPage> {
  double _monthlyBudgetLimit = 0.0;
  final double _estimatedTaxDue = 0.0;
  final double _totalTaxPaid = 0.0;

  // Loan Map (no backend endpoint in contract; kept interactive in UI)
  final List<Map<String, dynamic>> _loans = [];
  bool _useSnowball = true;
  final TextEditingController _extraRepaymentController =
      TextEditingController();

  // Bills & Reminders inline form
  bool _showAddBillForm = false;
  final TextEditingController _billNameController = TextEditingController();
  final TextEditingController _billAmountController = TextEditingController();
  DateTime? _billDueDate;
  String _billRepeatCycle = 'Monthly';

  // Settings
  String _currency = 'INR';
  String _fiscalYearStart = '04';

  final ScrollController _scrollController = ScrollController();
  final GlobalKey _portfolioSectionKey = GlobalKey();

  @override
  void dispose() {
    _extraRepaymentController.dispose();
    _billNameController.dispose();
    _billAmountController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  double _numVal(dynamic raw) =>
      double.tryParse(raw?.toString().trim() ?? '') ?? 0.0;

  double _marketValue(List<Map<String, dynamic>> investments) =>
      investments.fold<double>(
        0.0,
        (sum, a) =>
            sum + _numVal(a['current_value'] ?? a['currentValue'] ?? a['amount']),
      );

  double _costBasis(List<Map<String, dynamic>> investments) =>
      investments.fold<double>(
        0.0,
        (sum, a) =>
            sum + _numVal(a['invested_amount'] ?? a['investedAmount'] ?? a['amount']),
      );

  double _totalGoalValue(List<Map<String, dynamic>> goals) => goals.fold<double>(
    0.0,
    (sum, g) => sum + _numVal(g['target_amount'] ?? g['target']),
  );

  double _totalGoalSaved(List<Map<String, dynamic>> goals) => goals.fold<double>(
    0.0,
    (sum, g) => sum + _numVal(g['current_amount'] ?? g['saved']),
  );

  double get _totalOutstandingDebt =>
      _loans.fold<double>(0.0, (sum, l) => sum + _numVal(l['principal']));

  double get _totalMonthlyEmi =>
      _loans.fold<double>(0.0, (sum, l) => sum + _numVal(l['emi']));

  void _showFeedback(String message, {bool isError = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor:
            isError ? const Color(0xFFDC2626) : const Color(0xFF14532D),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  String _errText(Object e) =>
      e is ApiException ? e.message : 'Request failed. Please try again.';

  // ---------------------------------------------------------------------------
  // Dialogs wired to real APIs
  // ---------------------------------------------------------------------------

  void _showEditBudgetDialog() {
    final controller = TextEditingController(
      text: _monthlyBudgetLimit == 0
          ? ''
          : _monthlyBudgetLimit.toStringAsFixed(0),
    );
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          'Set Monthly Budget Limit',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
        ),
        content: TextField(
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(
            prefixText: '₹ ',
            labelText: 'Monthly Limit',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final val = double.tryParse(controller.text.trim()) ?? 0.0;
              setState(() => _monthlyBudgetLimit = val < 0 ? 0.0 : val);
              Navigator.pop(ctx);
              _showFeedback('Monthly budget limit updated.');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF14532D),
              foregroundColor: Colors.white,
            ),
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showFinanceSettingsDialog(
    String accountKey,
    FinanceRepository repo,
  ) {
    String selectedCurrency = _currency;
    String selectedFiscal = _fiscalYearStart;
    bool saving = false;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setModalState) => AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text(
            'Finance Settings',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<String>(
                initialValue: selectedCurrency,
                decoration: _modalInputDecoration(label: 'Currency'),
                items: const ['INR', 'USD', 'EUR', 'GBP']
                    .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                    .toList(),
                onChanged: saving
                    ? null
                    : (v) {
                        if (v != null) {
                          setModalState(() => selectedCurrency = v);
                        }
                      },
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: selectedFiscal,
                decoration: _modalInputDecoration(label: 'Fiscal Year Start'),
                items: const [
                  DropdownMenuItem(value: '01', child: Text('January (01)')),
                  DropdownMenuItem(value: '04', child: Text('April (04)')),
                  DropdownMenuItem(value: '07', child: Text('July (07)')),
                ],
                onChanged: saving
                    ? null
                    : (v) {
                        if (v != null) setModalState(() => selectedFiscal = v);
                      },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: saving ? null : () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: saving
                  ? null
                  : () async {
                      setModalState(() => saving = true);
                      try {
                        await repo.updateSettings(
                          accountKey: accountKey,
                          currency: selectedCurrency,
                          fiscalYearStart: selectedFiscal,
                        );
                        if (!mounted) return;
                        setState(() {
                          _currency = selectedCurrency;
                          _fiscalYearStart = selectedFiscal;
                        });
                        if (ctx.mounted) Navigator.pop(ctx);
                        _showFeedback('Finance settings updated.');
                      } catch (e) {
                        setModalState(() => saving = false);
                        _showFeedback(_errText(e), isError: true);
                      }
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF14532D),
                foregroundColor: Colors.white,
              ),
              child: Text(saving ? 'Saving...' : 'Save'),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddGoalDialog(String accountKey, FinanceRepository repo) {
    final nameController = TextEditingController();
    final targetController = TextEditingController();
    DateTime targetDate = DateTime.now().add(const Duration(days: 180));
    bool saving = false;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setModalState) => AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text(
            'Add Segregation Goal',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: _modalInputDecoration(
                  label: 'Goal Name *',
                  hint: 'e.g. Emergency Fund',
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: targetController,
                keyboardType: TextInputType.number,
                decoration: _modalInputDecoration(label: 'Target Amount (₹) *'),
              ),
              const SizedBox(height: 12),
              _datePickerTile(
                date: targetDate,
                onPick: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: targetDate,
                    firstDate: DateTime.now(),
                    lastDate: DateTime(2040),
                  );
                  if (picked != null) setModalState(() => targetDate = picked);
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: saving ? null : () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: saving
                  ? null
                  : () async {
                      final name = nameController.text.trim();
                      final target =
                          double.tryParse(targetController.text.trim()) ?? 0;
                      if (name.isEmpty || target <= 0) {
                        _showFeedback(
                          'Enter a valid goal name and target amount.',
                          isError: true,
                        );
                        return;
                      }
                      setModalState(() => saving = true);
                      try {
                        await repo.createGoal(
                          accountKey: accountKey,
                          name: name,
                          targetAmount: target,
                          targetDate: targetDate,
                        );
                        await ref
                            .read(financeNotifierProvider(accountKey).notifier)
                            .loadAll();
                        if (ctx.mounted) Navigator.pop(ctx);
                        _showFeedback('Goal "$name" created.');
                      } catch (e) {
                        setModalState(() => saving = false);
                        _showFeedback(_errText(e), isError: true);
                      }
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF4F46E5),
                foregroundColor: Colors.white,
              ),
              child: Text(saving ? 'Saving...' : 'Add Goal'),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddAssetDialog(String accountKey, FinanceRepository repo) {
    final nameController = TextEditingController();
    final amountController = TextEditingController();
    String type = 'Mutual Fund';
    DateTime purchaseDate = DateTime.now();
    bool saving = false;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setModalState) => Dialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'Add Asset to Portfolio',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF0F172A),
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: saving ? null : () => Navigator.pop(ctx),
                        icon: const Icon(LucideIcons.x, size: 18),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: nameController,
                    decoration: _modalInputDecoration(
                      label: 'ASSET NAME *',
                      hint: 'e.g. Nifty 50 Index',
                    ),
                  ),
                  const SizedBox(height: 14),
                  DropdownButtonFormField<String>(
                    initialValue: type,
                    decoration: _modalInputDecoration(label: 'ASSET TYPE'),
                    items: const [
                      'Mutual Fund',
                      'Stocks',
                      'ETF',
                      'Bonds',
                      'Gold',
                      'Real Estate',
                    ]
                        .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                        .toList(),
                    onChanged: saving
                        ? null
                        : (v) {
                            if (v != null) setModalState(() => type = v);
                          },
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: amountController,
                    keyboardType: TextInputType.number,
                    decoration: _modalInputDecoration(
                      label: 'AMOUNT (₹) *',
                      hint: '10000',
                    ),
                  ),
                  const SizedBox(height: 14),
                  _labeledField(
                    'PURCHASE DATE',
                    _datePickerTile(
                      date: purchaseDate,
                      onPick: () async {
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: purchaseDate,
                          firstDate: DateTime(2000),
                          lastDate: DateTime(2035),
                        );
                        if (picked != null) {
                          setModalState(() => purchaseDate = picked);
                        }
                      },
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: saving
                          ? null
                          : () async {
                              final name = nameController.text.trim();
                              final amount =
                                  double.tryParse(
                                    amountController.text.trim(),
                                  ) ??
                                  0;
                              if (name.isEmpty || amount <= 0) {
                                _showFeedback(
                                  'Enter asset name and valid amount.',
                                  isError: true,
                                );
                                return;
                              }
                              setModalState(() => saving = true);
                              try {
                                await repo.createInvestment(
                                  accountKey: accountKey,
                                  name: name,
                                  type: type,
                                  amount: amount,
                                  date: purchaseDate,
                                );
                                await ref
                                    .read(
                                      financeNotifierProvider(
                                        accountKey,
                                      ).notifier,
                                    )
                                    .loadAll();
                                if (ctx.mounted) Navigator.pop(ctx);
                                _showFeedback('$name added to portfolio.');
                              } catch (e) {
                                setModalState(() => saving = false);
                                _showFeedback(_errText(e), isError: true);
                              }
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF4F46E5),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text(
                        saving ? 'Saving...' : 'Confirm Asset Addition',
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _showAddSalaryDialog(String accountKey, FinanceRepository repo) {
    final employerCtrl = TextEditingController();
    final amountCtrl = TextEditingController();
    final notesCtrl = TextEditingController();
    DateTime date = DateTime.now();
    bool saving = false;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setModalState) => AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text(
            'Add Salary Record',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: employerCtrl,
                  decoration: _modalInputDecoration(
                    label: 'Employer *',
                    hint: 'e.g. Tech Corp',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: amountCtrl,
                  keyboardType: TextInputType.number,
                  decoration: _modalInputDecoration(
                    label: 'Amount (₹) *',
                    hint: '85000',
                  ),
                ),
                const SizedBox(height: 12),
                _datePickerTile(
                  date: date,
                  onPick: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: date,
                      firstDate: DateTime(2000),
                      lastDate: DateTime(2035),
                    );
                    if (picked != null) setModalState(() => date = picked);
                  },
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: notesCtrl,
                  decoration: _modalInputDecoration(label: 'Notes'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: saving ? null : () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: saving
                  ? null
                  : () async {
                      final employer = employerCtrl.text.trim();
                      final amt = double.tryParse(amountCtrl.text.trim()) ?? 0;
                      if (employer.isEmpty || amt <= 0) {
                        _showFeedback(
                          'Enter employer and valid amount.',
                          isError: true,
                        );
                        return;
                      }
                      setModalState(() => saving = true);
                      try {
                        await repo.createSalary(
                          accountKey: accountKey,
                          employer: employer,
                          amount: amt,
                          date: date,
                          notes: notesCtrl.text,
                        );
                        await ref
                            .read(financeNotifierProvider(accountKey).notifier)
                            .loadAll();
                        if (ctx.mounted) Navigator.pop(ctx);
                        _showFeedback('Salary record saved.');
                      } catch (e) {
                        setModalState(() => saving = false);
                        _showFeedback(_errText(e), isError: true);
                      }
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF14532D),
                foregroundColor: Colors.white,
              ),
              child: Text(saving ? 'Saving...' : 'Save Salary'),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddPensionDialog(String accountKey, FinanceRepository repo) {
    final fundCtrl = TextEditingController();
    final amountCtrl = TextEditingController();
    DateTime date = DateTime.now();
    bool saving = false;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setModalState) => AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text(
            'Record Pension Contribution',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: fundCtrl,
                decoration: _modalInputDecoration(
                  label: 'Fund Name *',
                  hint: 'e.g. NPS',
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: amountCtrl,
                keyboardType: TextInputType.number,
                decoration: _modalInputDecoration(
                  label: 'Amount (₹) *',
                  hint: '5000',
                ),
              ),
              const SizedBox(height: 12),
              _datePickerTile(
                date: date,
                onPick: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: date,
                    firstDate: DateTime(2000),
                    lastDate: DateTime(2035),
                  );
                  if (picked != null) setModalState(() => date = picked);
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: saving ? null : () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: saving
                  ? null
                  : () async {
                      final fund = fundCtrl.text.trim();
                      final amt = double.tryParse(amountCtrl.text.trim()) ?? 0;
                      if (fund.isEmpty || amt <= 0) {
                        _showFeedback(
                          'Enter fund name and valid amount.',
                          isError: true,
                        );
                        return;
                      }
                      setModalState(() => saving = true);
                      try {
                        await repo.createPension(
                          accountKey: accountKey,
                          fundName: fund,
                          amount: amt,
                          date: date,
                        );
                        await ref
                            .read(financeNotifierProvider(accountKey).notifier)
                            .loadAll();
                        if (ctx.mounted) Navigator.pop(ctx);
                        _showFeedback('Pension contribution saved.');
                      } catch (e) {
                        setModalState(() => saving = false);
                        _showFeedback(_errText(e), isError: true);
                      }
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF14532D),
                foregroundColor: Colors.white,
              ),
              child: Text(saving ? 'Saving...' : 'Save Pension'),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddPropertyDialog(String accountKey, FinanceRepository repo) {
    final nameCtrl = TextEditingController();
    final valueCtrl = TextEditingController();
    final rentCtrl = TextEditingController();
    String propType = 'Residential';
    bool saving = false;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setModalState) => AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text(
            'Add Property',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameCtrl,
                  decoration: _modalInputDecoration(
                    label: 'Property Name *',
                    hint: 'e.g. 2BHK Flat',
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: propType,
                  decoration: _modalInputDecoration(label: 'Type'),
                  items: const ['Residential', 'Commercial', 'Land']
                      .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                      .toList(),
                  onChanged: saving
                      ? null
                      : (v) {
                          if (v != null) setModalState(() => propType = v);
                        },
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: valueCtrl,
                  keyboardType: TextInputType.number,
                  decoration: _modalInputDecoration(
                    label: 'Property Value (₹) *',
                    hint: '4500000',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: rentCtrl,
                  keyboardType: TextInputType.number,
                  decoration: _modalInputDecoration(
                    label: 'Monthly Rent (₹) *',
                    hint: '18000',
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: saving ? null : () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: saving
                  ? null
                  : () async {
                      final name = nameCtrl.text.trim();
                      final val = double.tryParse(valueCtrl.text.trim()) ?? 0;
                      final rent = double.tryParse(rentCtrl.text.trim()) ?? 0;
                      if (name.isEmpty || val <= 0) {
                        _showFeedback(
                          'Enter property name and value.',
                          isError: true,
                        );
                        return;
                      }
                      setModalState(() => saving = true);
                      try {
                        await repo.createProperty(
                          accountKey: accountKey,
                          name: name,
                          type: propType,
                          value: val,
                          monthlyRent: rent,
                        );
                        await ref
                            .read(financeNotifierProvider(accountKey).notifier)
                            .loadAll();
                        if (ctx.mounted) Navigator.pop(ctx);
                        _showFeedback('Property "$name" added.');
                      } catch (e) {
                        setModalState(() => saving = false);
                        _showFeedback(_errText(e), isError: true);
                      }
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF14532D),
                foregroundColor: Colors.white,
              ),
              child: Text(saving ? 'Saving...' : 'Save Property'),
            ),
          ],
        ),
      ),
    );
  }

  void _showRecordRentDialog(
    String accountKey,
    FinanceRepository repo,
    Map<String, dynamic> property,
  ) {
    final amountCtrl = TextEditingController(
      text: property['monthly_rent']?.toString() ?? '',
    );
    DateTime date = DateTime.now();
    String rentType = 'received';
    bool saving = false;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setModalState) => AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Text(
            'Record Rent (${property['name']})',
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: amountCtrl,
                keyboardType: TextInputType.number,
                decoration: _modalInputDecoration(label: 'Amount (₹) *'),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: rentType,
                decoration: _modalInputDecoration(label: 'Type'),
                items: const [
                  DropdownMenuItem(value: 'received', child: Text('Received')),
                  DropdownMenuItem(value: 'paid', child: Text('Paid')),
                ],
                onChanged: saving
                    ? null
                    : (v) {
                        if (v != null) setModalState(() => rentType = v);
                      },
              ),
              const SizedBox(height: 12),
              _datePickerTile(
                date: date,
                onPick: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: date,
                    firstDate: DateTime(2000),
                    lastDate: DateTime(2035),
                  );
                  if (picked != null) setModalState(() => date = picked);
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: saving ? null : () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: saving
                  ? null
                  : () async {
                      final amt = double.tryParse(amountCtrl.text.trim()) ?? 0;
                      if (amt <= 0) {
                        _showFeedback('Enter a valid amount.', isError: true);
                        return;
                      }
                      setModalState(() => saving = true);
                      try {
                        await repo.recordRent(
                          accountKey: accountKey,
                          propertyId: property['id'].toString(),
                          amount: amt,
                          date: date,
                          type: rentType,
                        );
                        await ref
                            .read(financeNotifierProvider(accountKey).notifier)
                            .loadAll();
                        if (ctx.mounted) Navigator.pop(ctx);
                        _showFeedback('Rent recorded.');
                      } catch (e) {
                        setModalState(() => saving = false);
                        _showFeedback(_errText(e), isError: true);
                      }
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF14532D),
                foregroundColor: Colors.white,
              ),
              child: Text(saving ? 'Saving...' : 'Save Rent'),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddLoanDialog() {
    final nameCtrl = TextEditingController();
    final lenderCtrl = TextEditingController();
    final originalAmtCtrl = TextEditingController();
    final principalCtrl = TextEditingController();
    final rateCtrl = TextEditingController();
    final emiCtrl = TextEditingController();
    final tenureCtrl = TextEditingController();
    final notesCtrl = TextEditingController();
    String loanType = 'Personal Loan';
    DateTime? startDate;
    DateTime? nextDueDate;
    bool enableReminders = true;
    int remindDaysBefore = 3;

    InputDecoration cleanFieldDeco() => InputDecoration(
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
            borderSide: const BorderSide(color: Color(0xFF14532D), width: 1.3),
          ),
        );

    showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setModalState) {
          final maxDialogHeight =
              (MediaQuery.sizeOf(context).height -
                      MediaQuery.viewInsetsOf(context).bottom -
                      40)
                  .clamp(280.0, 900.0);

          Future<void> pickDate({required bool isStart}) async {
            final current = isStart ? startDate : nextDueDate;
            final picked = await showDatePicker(
              context: context,
              initialDate: current ?? DateTime.now(),
              firstDate: DateTime(2000),
              lastDate: DateTime(2050),
            );
            if (picked != null) {
              setModalState(() {
                if (isStart) {
                  startDate = picked;
                } else {
                  nextDueDate = picked;
                }
              });
            }
          }

          final fields = <Widget>[
            _labeledField(
              'LOAN NAME',
              TextField(controller: nameCtrl, decoration: cleanFieldDeco()),
            ),
            _labeledField(
              'LOAN TYPE',
              DropdownButtonFormField<String>(
                initialValue: loanType,
                isExpanded: true,
                decoration: cleanFieldDeco(),
                items: const [
                  'Personal Loan',
                  'Home Loan',
                  'Vehicle Loan',
                  'Education Loan',
                  'Business Loan',
                  'Credit Card',
                  'Other',
                ]
                    .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                    .toList(),
                onChanged: (v) {
                  if (v != null) setModalState(() => loanType = v);
                },
              ),
            ),
            _labeledField(
              'LENDER NAME',
              TextField(controller: lenderCtrl, decoration: cleanFieldDeco()),
            ),
            _labeledField(
              'ORIGINAL LOAN AMOUNT',
              TextField(
                controller: originalAmtCtrl,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: cleanFieldDeco(),
              ),
            ),
            _labeledField(
              'CURRENT OUTSTANDING PRINCIPAL',
              TextField(
                controller: principalCtrl,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: cleanFieldDeco(),
              ),
            ),
            _labeledField(
              'ANNUAL INTEREST RATE (%)',
              TextField(
                controller: rateCtrl,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: cleanFieldDeco(),
              ),
            ),
            _labeledField(
              'MONTHLY EMI',
              TextField(
                controller: emiCtrl,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: cleanFieldDeco(),
              ),
            ),
            _labeledField(
              'REMAINING TENURE (MONTHS)',
              TextField(
                controller: tenureCtrl,
                keyboardType: TextInputType.number,
                decoration: cleanFieldDeco(),
              ),
            ),
            _labeledField(
              'LOAN START DATE',
              _datePickerTile(
                date: startDate,
                onPick: () => pickDate(isStart: true),
              ),
            ),
            _labeledField(
              'NEXT EMI DUE DATE',
              _datePickerTile(
                date: nextDueDate,
                onPick: () => pickDate(isStart: false),
              ),
            ),
          ];

          return Dialog(
            backgroundColor: Colors.white,
            insetPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 20,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: 760,
                maxHeight: maxDialogHeight,
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(22),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final isDesktop = constraints.maxWidth >= 560;

                    Widget buildGrid() {
                      if (!isDesktop) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            for (int i = 0; i < fields.length; i++) ...[
                              if (i > 0) const SizedBox(height: 12),
                              fields[i],
                            ],
                          ],
                        );
                      }
                      final rows = <Widget>[];
                      for (int i = 0; i < fields.length; i += 3) {
                        if (i > 0) rows.add(const SizedBox(height: 14));
                        rows.add(
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(child: fields[i]),
                              const SizedBox(width: 14),
                              Expanded(
                                child: i + 1 < fields.length
                                    ? fields[i + 1]
                                    : const SizedBox(),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: i + 2 < fields.length
                                    ? fields[i + 2]
                                    : const SizedBox(),
                              ),
                            ],
                          ),
                        );
                      }
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: rows,
                      );
                    }

                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Expanded(
                              child: Text(
                                'Add Loan',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF14532D),
                                ),
                              ),
                            ),
                            InkWell(
                              onTap: () => Navigator.pop(ctx),
                              borderRadius: BorderRadius.circular(10),
                              child: Container(
                                width: 34,
                                height: 34,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF1F5F9),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Icon(
                                  LucideIcons.x,
                                  size: 16,
                                  color: Color(0xFF334155),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 18),
                        buildGrid(),
                        const SizedBox(height: 16),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF0FDF4),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: const Color(0xFFDCFCE7),
                            ),
                          ),
                          child: Wrap(
                            crossAxisAlignment: WrapCrossAlignment.center,
                            spacing: 10,
                            runSpacing: 8,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  SizedBox(
                                    width: 22,
                                    height: 22,
                                    child: Checkbox(
                                      value: enableReminders,
                                      activeColor: const Color(0xFF2563EB),
                                      materialTapTargetSize:
                                          MaterialTapTargetSize.shrinkWrap,
                                      onChanged: (v) => setModalState(
                                        () => enableReminders = v ?? false,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  const Text(
                                    'Enable EMI reminders',
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF14532D),
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Text(
                                    'Remind me',
                                    style: TextStyle(
                                      fontSize: 12.5,
                                      color: Color(0xFF475569),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Container(
                                    height: 34,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(
                                        color: const Color(0xFFCBD5E1),
                                      ),
                                    ),
                                    child: DropdownButtonHideUnderline(
                                      child: DropdownButton<int>(
                                        value: remindDaysBefore,
                                        isDense: true,
                                        style: const TextStyle(
                                          fontSize: 12.5,
                                          color: Color(0xFF0F172A),
                                          fontWeight: FontWeight.w500,
                                        ),
                                        items: const [0, 1, 3, 5, 7, 14]
                                            .map(
                                              (d) => DropdownMenuItem<int>(
                                                value: d,
                                                child: Text('$d days before'),
                                              ),
                                            )
                                            .toList(),
                                        onChanged: enableReminders
                                            ? (v) {
                                                if (v != null) {
                                                  setModalState(
                                                    () => remindDaysBefore = v,
                                                  );
                                                }
                                              }
                                            : null,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        _labeledField(
                          'NOTES (OPTIONAL)',
                          TextField(
                            controller: notesCtrl,
                            maxLines: 3,
                            decoration: cleanFieldDeco(),
                          ),
                        ),
                        const SizedBox(height: 18),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            TextButton(
                              onPressed: () => Navigator.pop(ctx),
                              style: TextButton.styleFrom(
                                backgroundColor: const Color(0xFFF1F5F9),
                                foregroundColor: const Color(0xFF0F172A),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 18,
                                  vertical: 12,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: const Text(
                                'Cancel',
                                style: TextStyle(fontWeight: FontWeight.w700),
                              ),
                            ),
                            const SizedBox(width: 10),
                            ElevatedButton(
                              onPressed: () {
                                final name = nameCtrl.text.trim();
                                final principal =
                                    double.tryParse(principalCtrl.text.trim()) ??
                                        double.tryParse(
                                          originalAmtCtrl.text.trim(),
                                        ) ??
                                        0;
                                if (name.isEmpty || principal <= 0) {
                                  _showFeedback(
                                    'Enter loan name and principal.',
                                    isError: true,
                                  );
                                  return;
                                }
                                setState(() {
                                  _loans.add({
                                    'name': name,
                                    'type': loanType,
                                    'lender': lenderCtrl.text.trim(),
                                    'originalAmount':
                                        double.tryParse(
                                          originalAmtCtrl.text.trim(),
                                        ) ??
                                        principal,
                                    'principal': principal,
                                    'emi':
                                        double.tryParse(emiCtrl.text.trim()) ??
                                        0,
                                    'rate':
                                        double.tryParse(rateCtrl.text.trim()) ??
                                        0,
                                    'tenureMonths':
                                        int.tryParse(tenureCtrl.text.trim()) ??
                                        0,
                                    'startDate': startDate,
                                    'nextDueDate': nextDueDate,
                                    'enableReminders': enableReminders,
                                    'remindDaysBefore': remindDaysBefore,
                                    'notes': notesCtrl.text.trim(),
                                  });
                                });
                                Navigator.pop(ctx);
                                _showFeedback('Loan "$name" saved.');
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF14532D),
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 12,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: const Text(
                                'Save Loan',
                                style: TextStyle(fontWeight: FontWeight.w700),
                              ),
                            ),
                          ],
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _labeledField(String label, Widget child) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 10.5,
            fontWeight: FontWeight.w700,
            color: Color(0xFF475569),
          ),
        ),
        const SizedBox(height: 6),
        child,
      ],
    );
  }

  Widget _datePickerTile({
    required DateTime? date,
    required VoidCallback onPick,
  }) {
    return InkWell(
      onTap: onPick,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        height: 44,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              date == null ? 'dd-mm-yyyy' : _formatDmy(date),
              style: TextStyle(
                fontSize: 13,
                color: date == null
                    ? const Color(0xFF64748B)
                    : const Color(0xFF0F172A),
              ),
            ),
            const Icon(LucideIcons.calendar, size: 15),
          ],
        ),
      ),
    );
  }

  InputDecoration _modalInputDecoration({String? label, String? hint}) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final accountKey = ref.watch(financeAccountKeyProvider);
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 850;
    final padding = isMobile ? 16.0 : 28.0;

    if (accountKey == null) {
      return const Scaffold(
        backgroundColor: Color(0xFFF8FAF9),
        body: Center(
          child: Text(
            'Select an account to view Finance.',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
          ),
        ),
      );
    }

    final state = ref.watch(financeNotifierProvider(accountKey));
    final notifier = ref.read(financeNotifierProvider(accountKey).notifier);
    final repo = ref.read(financeRepositoryProvider);

    final marketVal = _marketValue(state.investments);
    final costVal = _costBasis(state.investments);
    final goalSaved = _totalGoalSaved(state.goals);
    final netWorth =
        (state.totalIncome - state.totalExpenses) +
        marketVal +
        goalSaved -
        _totalOutstandingDebt;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAF9),
      body: RefreshIndicator(
        onRefresh: notifier.loadAll,
        color: const Color(0xFF14532D),
        child: SingleChildScrollView(
          controller: _scrollController,
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.fromLTRB(padding, 24, padding, padding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(isMobile, accountKey, repo, state.isLoading, notifier),
              if (state.errorMessage != null) ...[
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFEF2F2),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: const Color(0xFFFECACA)),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          state.errorMessage!,
                          style: const TextStyle(color: Color(0xFFDC2626)),
                        ),
                      ),
                      TextButton(
                        onPressed: notifier.loadAll,
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 20),
              _buildTop4Kpis(
                width,
                state.totalIncome,
                state.totalExpenses,
                netWorth,
              ),
              const SizedBox(height: 16),
              _buildMiddleSummaryRow(isMobile, marketVal, costVal),
              const SizedBox(height: 18),
              _buildBudgetPlannerCard(isMobile, state.totalExpenses),
              const SizedBox(height: 18),
              _buildSegregationGoalsCard(
                width,
                accountKey,
                repo,
                state.goals,
              ),
              const SizedBox(height: 18),
              _buildInvestmentPortfolioCard(
                accountKey,
                repo,
                state.investments,
                marketVal,
                costVal,
              ),
              const SizedBox(height: 18),
              _buildLoanMapCard(width),
              const SizedBox(height: 18),
              _buildBillsAndRemindersCard(
                isMobile,
                accountKey,
                repo,
                state.bills,
              ),
              SizedBox(height: isMobile ? 96 : 36),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(
    bool isMobile,
    String accountKey,
    FinanceRepository repo,
    bool isLoading,
    FinanceNotifier notifier,
  ) {
    final titleSection = Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: const Color(0xFF14532D),
            borderRadius: BorderRadius.circular(10),
          ),
          alignment: Alignment.center,
          child: const Text(
            '₹',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(width: 14),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Finance',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF0F3F2B),
                  letterSpacing: -0.4,
                ),
              ),
              SizedBox(height: 2),
              Text(
                'Track your income, fixed costs, and daily spending in one place.',
                style: TextStyle(fontSize: 13, color: Color(0xFF64748B)),
              ),
            ],
          ),
        ),
      ],
    );

    final actions = Wrap(
      spacing: 10,
      runSpacing: 8,
      children: [
        OutlinedButton.icon(
          onPressed: () {
            ref
                .read(navigationProvider.notifier)
                .setRoute(AppRoute.taxDeductions);
          },
          icon: const Icon(
            LucideIcons.shieldCheck,
            size: 16,
            color: Color(0xFFDC2626),
          ),
          label: const Text(
            'Tax & Deductions',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Color(0xFFDC2626),
            ),
          ),
          style: OutlinedButton.styleFrom(
            backgroundColor: const Color(0xFFFEF2F2),
            side: const BorderSide(color: Color(0xFFFECACA)),
          ),
        ),
      ],
    );

    if (isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [titleSection, const SizedBox(height: 12), actions],
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(child: titleSection),
        const SizedBox(width: 16),
        actions,
      ],
    );
  }

  Widget _buildTop4Kpis(
    double screenWidth,
    double totalIncome,
    double totalExpenses,
    double netWorth,
  ) {
    final savings = totalIncome - totalExpenses;
    final cards = [
      _kpiBox(
        'TOTAL INCOME',
        '₹${_formatCommaDouble(totalIncome)}',
        const Color(0xFFECFDF5),
        const Color(0xFFD1FAE5),
        const Color(0xFF16A34A),
      ),
      _kpiBox(
        'TOTAL EXPENSES',
        '₹${_formatCommaDouble(totalExpenses)}',
        const Color(0xFFFEFCE8),
        const Color(0xFFFEF08A),
        const Color(0xFFD97706),
      ),
      _kpiBox(
        'MONTHLY SAVINGS',
        '${savings < 0 ? '-' : ''}₹${_formatCommaDouble(savings.abs())}',
        const Color(0xFFFEF2F2),
        const Color(0xFFFECACA),
        savings < 0 ? const Color(0xFFEF4444) : const Color(0xFF16A34A),
      ),
      _kpiBox(
        'NET WORTH',
        '${netWorth < 0 ? '-' : ''}₹${_formatCommaDouble(netWorth.abs())}',
        const Color(0xFFF8FAFC),
        const Color(0xFFE2E8F0),
        const Color(0xFF0F172A),
      ),
    ];

    if (screenWidth >= 900) {
      return Row(
        children: [
          for (int i = 0; i < cards.length; i++) ...[
            Expanded(child: cards[i]),
            if (i < cards.length - 1) const SizedBox(width: 14),
          ],
        ],
      );
    }

    return GridView.count(
      crossAxisCount: screenWidth >= 540 ? 2 : 1,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: screenWidth >= 540 ? 2.5 : 3.4,
      children: cards,
    );
  }

  Widget _kpiBox(
    String label,
    String value,
    Color bg,
    Color border,
    Color valueColor,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
              color: Color(0xFF64748B),
              letterSpacing: 0.4,
            ),
          ),
          const SizedBox(height: 6),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: valueColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMiddleSummaryRow(
    bool isMobile,
    double marketValue,
    double costBasis,
  ) {
    final pnl = marketValue - costBasis;
    final pnlPct = costBasis > 0 ? (pnl / costBasis) * 100 : 0.0;

    final invCard = InkWell(
      onTap: () {
        final ctx = _portfolioSectionKey.currentContext;
        if (ctx != null) {
          Scrollable.ensureVisible(
            ctx,
            duration: const Duration(milliseconds: 350),
          );
        }
      },
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFFEEF2FF),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFFE0E7FF)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'INVESTMENT PORTFOLIO',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF4338CA),
                  ),
                ),
                Icon(
                  LucideIcons.arrowUpRight,
                  size: 16,
                  color: Color(0xFF4F46E5),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '₹${_formatCommaDouble(marketValue)}',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      '${pnlPct.toStringAsFixed(0)}%',
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Text(
                      'All-time P/L',
                      style: TextStyle(fontSize: 11, color: Color(0xFF64748B)),
                    ),
                    Text(
                      '${pnl < 0 ? '-' : ''}₹${_formatCommaDouble(pnl.abs())}',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );

    final taxCard = InkWell(
      onTap: () => ref
          .read(navigationProvider.notifier)
          .setRoute(AppRoute.taxDeductions),
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFFFEF2F2),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFFFECACA)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'ESTIMATED TAX DUE',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFFB91C1C),
                  ),
                ),
                Icon(
                  LucideIcons.shieldCheck,
                  size: 16,
                  color: Color(0xFFDC2626),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '₹${_formatCommaDouble(_estimatedTaxDue)}',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const Text(
                      'FY 2026-27',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFFDC2626),
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Text(
                      'Total Tax Paid',
                      style: TextStyle(fontSize: 11, color: Color(0xFF64748B)),
                    ),
                    Text(
                      '₹${_formatCommaDouble(_totalTaxPaid)}',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF16A34A),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );

    if (isMobile) {
      return Column(children: [invCard, const SizedBox(height: 12), taxCard]);
    }

    return Row(
      children: [
        Expanded(child: invCard),
        const SizedBox(width: 16),
        Expanded(child: taxCard),
      ],
    );
  }

  Widget _buildBudgetPlannerCard(bool isMobile, double totalExpenses) {
    final remaining = _monthlyBudgetLimit - totalExpenses;
    final exceeded = remaining < 0;
    final usagePct = _monthlyBudgetLimit > 0
        ? (totalExpenses / _monthlyBudgetLimit).clamp(0.0, 1.0)
        : 0.0;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: exceeded ? const Color(0xFFFECACA) : const Color(0xFFE5E7EB),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                LucideIcons.target,
                size: 18,
                color: Color(0xFF6D28D9),
              ),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Budget Planner',
                  style: TextStyle(fontSize: 15.5, fontWeight: FontWeight.w800),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: exceeded
                      ? const Color(0xFFFEF2F2)
                      : const Color(0xFFECFDF5),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: exceeded
                        ? const Color(0xFFFECACA)
                        : const Color(0xFFBBF7D0),
                  ),
                ),
                child: Text(
                  exceeded
                      ? '⚠ Budget Exceeded • ₹${remaining.abs().toStringAsFixed(2)}'
                      : 'Within Budget • ₹${remaining.toStringAsFixed(2)} left',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: exceeded
                        ? const Color(0xFFDC2626)
                        : const Color(0xFF15803D),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 24,
            runSpacing: 14,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'MONTHLY BUDGET LIMIT',
                    style: TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF64748B),
                    ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '₹${_formatCommaDouble(_monthlyBudgetLimit)}',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      IconButton(
                        onPressed: _showEditBudgetDialog,
                        icon: const Icon(LucideIcons.pencil, size: 14),
                      ),
                    ],
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'EXPENSES',
                    style: TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF64748B),
                    ),
                  ),
                  Text(
                    '₹${_formatCommaDouble(totalExpenses)}',
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'REMAINING',
                    style: TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF64748B),
                    ),
                  ),
                  Text(
                    '${remaining < 0 ? '-' : ''}₹${_formatCommaDouble(remaining.abs())}',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                      color: remaining < 0
                          ? const Color(0xFFEF4444)
                          : const Color(0xFF16A34A),
                    ),
                  ),
                ],
              ),
              SizedBox(
                width: isMobile ? double.infinity : 240,
                child: LinearProgressIndicator(
                  value: exceeded ? 1.0 : usagePct,
                  minHeight: 8,
                  backgroundColor: const Color(0xFFF1F5F9),
                  valueColor: AlwaysStoppedAnimation<Color>(
                    exceeded
                        ? const Color(0xFFEF4444)
                        : const Color(0xFF16A34A),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSegregationGoalsCard(
    double screenWidth,
    String accountKey,
    FinanceRepository repo,
    List<Map<String, dynamic>> goals,
  ) {
    final targetTotal = _totalGoalValue(goals);
    final savedTotal = _totalGoalSaved(goals);
    final remaining = math.max(0.0, targetTotal - savedTotal);
    final progressPct = targetTotal > 0 ? (savedTotal / targetTotal) * 100 : 0.0;

    final stats = [
      ('Goals Created', '${goals.length}'),
      ('Total Goal Value', '₹${_formatCommaDouble(targetTotal)}'),
      ('Total Amount Saved', '₹${_formatCommaDouble(savedTotal)}'),
      ('Remaining Amount', '₹${_formatCommaDouble(remaining)}'),
      ('Monthly Contribution Required', '₹0'),
      ('Overall Progress (%)', '${progressPct.toStringAsFixed(0)}%'),
    ];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: const Color(0xFFEDE9FE),
                  borderRadius: BorderRadius.circular(9),
                ),
                alignment: Alignment.center,
                child: const Icon(
                  LucideIcons.target,
                  size: 17,
                  color: Color(0xFF6D28D9),
                ),
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Segregation Goals',
                      style: TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      'Track your financial goals and overall savings progress.',
                      style: TextStyle(fontSize: 12, color: Color(0xFF64748B)),
                    ),
                  ],
                ),
              ),
              OutlinedButton.icon(
                onPressed: () => _showAddGoalDialog(accountKey, repo),
                icon: const Icon(LucideIcons.plus, size: 15),
                label: const Text('Add Goal'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFF6D28D9),
                  backgroundColor: const Color(0xFFF5F3FF),
                  side: const BorderSide(color: Color(0xFFDDD6FE)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          GridView.count(
            crossAxisCount: screenWidth >= 1000
                ? 6
                : (screenWidth >= 600 ? 3 : 2),
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: screenWidth >= 1000
                ? 1.55
                : (screenWidth >= 600 ? 1.85 : 1.45),
            children: stats
                .map(
                  (s) => Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          s.$1,
                          style: const TextStyle(
                            fontSize: 11,
                            color: Color(0xFF64748B),
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 6),
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            s.$2,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildInvestmentPortfolioCard(
    String accountKey,
    FinanceRepository repo,
    List<Map<String, dynamic>> investments,
    double marketVal,
    double costVal,
  ) {
    final pnl = marketVal - costVal;
    final pnlPct = costVal > 0 ? (pnl / costVal) * 100 : 0.0;

    return Container(
      key: _portfolioSectionKey,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                LucideIcons.pieChart,
                size: 18,
                color: Color(0xFF4F46E5),
              ),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Investment Portfolio',
                  style: TextStyle(fontSize: 15.5, fontWeight: FontWeight.w800),
                ),
              ),
              ElevatedButton.icon(
                onPressed: () => _showAddAssetDialog(accountKey, repo),
                icon: const Icon(LucideIcons.plus, size: 15),
                label: const Text('Add Investment'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4F46E5),
                  foregroundColor: Colors.white,
                  elevation: 0,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _portfolioStatCard(
                  'MARKET VALUE',
                  '₹${_formatCommaDouble(marketVal)}',
                  '${pnlPct.toStringAsFixed(0)}% (₹${_formatCommaDouble(pnl)})',
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: _portfolioStatCard(
                  'COST BASIS',
                  '₹${_formatCommaDouble(costVal)}',
                  'Total Principal Invested',
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          if (investments.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 20),
              child: Center(
                child: Text(
                  'Your portfolio is empty. Add your first asset!',
                  style: TextStyle(color: Color(0xFF64748B)),
                ),
              ),
            )
          else
            ...investments.map((asset) {
              final id = asset['id']?.toString() ?? '';
              final amt = _numVal(
                asset['current_value'] ?? asset['amount'],
              );
              return Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            (asset['name'] ?? 'Investment').toString(),
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          Text(
                            '${asset['type'] ?? ''} • ${asset['date'] ?? ''}',
                            style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFF64748B),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      '₹${_formatCommaDouble(amt)}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF4F46E5),
                      ),
                    ),
                    if (id.isNotEmpty)
                      IconButton(
                        onPressed: () async {
                          try {
                            await repo.deleteInvestment(
                              accountKey: accountKey,
                              id: id,
                            );
                            await ref
                                .read(
                                  financeNotifierProvider(accountKey).notifier,
                                )
                                .loadAll();
                            _showFeedback('Investment removed.');
                          } catch (e) {
                            _showFeedback(_errText(e), isError: true);
                          }
                        },
                        icon: const Icon(
                          LucideIcons.trash2,
                          size: 16,
                          color: Color(0xFFEF4444),
                        ),
                      ),
                  ],
                ),
              );
            }),
        ],
      ),
    );
  }

  Widget _portfolioStatCard(String label, String value, String subtitle) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
              color: Color(0xFF64748B),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
          ),
          Text(
            subtitle,
            style: const TextStyle(fontSize: 11.5, color: Color(0xFF64748B)),
          ),
        ],
      ),
    );
  }

  Widget _buildSalaryAndPensionCard(
    bool isMobile,
    String accountKey,
    FinanceRepository repo,
    List<Map<String, dynamic>> salaries,
    List<Map<String, dynamic>> pensions,
  ) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 10,
            runSpacing: 10,
            children: [
              const Text(
                'Salary & Pension Records',
                style: TextStyle(fontSize: 15.5, fontWeight: FontWeight.w800),
              ),
              Wrap(
                spacing: 8,
                children: [
                  OutlinedButton.icon(
                    onPressed: () => _showAddSalaryDialog(accountKey, repo),
                    icon: const Icon(LucideIcons.plus, size: 14),
                    label: const Text('Add Salary'),
                  ),
                  ElevatedButton.icon(
                    onPressed: () => _showAddPensionDialog(accountKey, repo),
                    icon: const Icon(LucideIcons.plus, size: 14),
                    label: const Text('Record Pension'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF14532D),
                      foregroundColor: Colors.white,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),
          if (salaries.isEmpty && pensions.isEmpty)
            const Text(
              'No salary or pension records found.',
              style: TextStyle(color: Color(0xFF64748B)),
            )
          else ...[
            ...salaries.map(
              (s) => ListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                title: Text((s['employer'] ?? 'Salary').toString()),
                subtitle: Text((s['date'] ?? '').toString()),
                trailing: Text(
                  '₹${_formatCommaDouble(_numVal(s['amount']))}',
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF16A34A),
                  ),
                ),
              ),
            ),
            ...pensions.map(
              (p) => ListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                title: Text((p['fund_name'] ?? 'Pension').toString()),
                subtitle: Text((p['date'] ?? '').toString()),
                trailing: Text(
                  '₹${_formatCommaDouble(_numVal(p['amount']))}',
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF2563EB),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildPropertyAndRentCard(
    String accountKey,
    FinanceRepository repo,
    List<Map<String, dynamic>> properties,
  ) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Property & Rent Records',
                  style: TextStyle(fontSize: 15.5, fontWeight: FontWeight.w800),
                ),
              ),
              ElevatedButton.icon(
                onPressed: () => _showAddPropertyDialog(accountKey, repo),
                icon: const Icon(LucideIcons.plus, size: 14),
                label: const Text('Add Property'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF14532D),
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (properties.isEmpty)
            const Text(
              'No property records found.',
              style: TextStyle(color: Color(0xFF64748B)),
            )
          else
            ...properties.map(
              (prop) => ListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                title: Text((prop['name'] ?? 'Property').toString()),
                subtitle: Text(
                  '${prop['type'] ?? ''} • Value: ₹${_formatCommaDouble(_numVal(prop['value']))}',
                ),
                trailing: TextButton(
                  onPressed: () =>
                      _showRecordRentDialog(accountKey, repo, prop),
                  child: const Text('Record Rent'),
                ),
              ),
            ),
        ],
      ),
    );
  }

  ({
    double totalInterest,
    double interestSavings,
    int monthsToPayoff,
    int monthsSaved,
    List<Map<String, dynamic>> orderedLoans,
    String? debtFreeLabel,
  }) _computeDebtPayoff(double extraMonthly) {
    if (_loans.isEmpty) {
      return (
        totalInterest: 0.0,
        interestSavings: 0.0,
        monthsToPayoff: 0,
        monthsSaved: 0,
        orderedLoans: const [],
        debtFreeLabel: null,
      );
    }

    final ordered = List<Map<String, dynamic>>.from(_loans);
    ordered.sort((a, b) {
      if (_useSnowball) {
        return _numVal(a['principal']).compareTo(_numVal(b['principal']));
      }
      return _numVal(b['rate']).compareTo(_numVal(a['rate']));
    });

    ({double interest, int months}) simulate(double extra) {
      final balances = ordered.map((l) => _numVal(l['principal'])).toList();
      final rates = ordered.map((l) => _numVal(l['rate']) / 1200.0).toList();
      final emis = ordered.map((l) {
        final e = _numVal(l['emi']);
        if (e > 0) return e;
        return math.max(1000.0, _numVal(l['principal']) * 0.03);
      }).toList();

      var totalInt = 0.0;
      var months = 0;
      while (months < 600 && balances.any((b) => b > 0.01)) {
        months++;
        var extraLeft = extra;
        for (var i = 0; i < balances.length; i++) {
          if (balances[i] <= 0.01) continue;
          final interest = balances[i] * rates[i];
          totalInt += interest;
          var payment = emis[i];
          if (extraLeft > 0) {
            payment += extraLeft;
            extraLeft = 0;
          }
          final owed = balances[i] + interest;
          if (payment >= owed) {
            extraLeft += payment - owed;
            balances[i] = 0;
          } else {
            balances[i] = owed - payment;
          }
        }
      }
      return (interest: totalInt, months: months);
    }

    final base = simulate(0.0);
    final withExtra = simulate(extraMonthly > 0 ? extraMonthly : 0.0);
    final now = DateTime.now();
    final targetDate = DateTime(now.year, now.month + withExtra.months, 1);
    const monthNames = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    final label = '${monthNames[targetDate.month - 1]} ${targetDate.year}';

    return (
      totalInterest: withExtra.interest,
      interestSavings: math.max(0.0, base.interest - withExtra.interest),
      monthsToPayoff: withExtra.months,
      monthsSaved: math.max(0, base.months - withExtra.months),
      orderedLoans: ordered,
      debtFreeLabel: label,
    );
  }

  Widget _buildLoanMapCard(double screenWidth) {
    final isMobile = screenWidth < 680;
    final extraMonthly =
        double.tryParse(_extraRepaymentController.text.trim()) ?? 0.0;
    final payoff = _computeDebtPayoff(extraMonthly);
    final debtFreeLabel = payoff.debtFreeLabel ?? 'Not calculated';

    final upcomingReminders = _loans
        .where((l) => l['enableReminders'] == true && l['nextDueDate'] is DateTime)
        .toList()
      ..sort(
        (a, b) => (a['nextDueDate'] as DateTime).compareTo(
          b['nextDueDate'] as DateTime,
        ),
      );

    Widget kpiCard(
      String title,
      String value,
      String subtitle,
      IconData icon,
    ) {
      return Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF475569),
                      letterSpacing: 0.3,
                    ),
                  ),
                ),
                Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: const Color(0xFFECFDF5),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  alignment: Alignment.center,
                  child: Icon(icon, size: 15, color: const Color(0xFF14532D)),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              value,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: Color(0xFF0F172A),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: const TextStyle(fontSize: 11.5, color: Color(0xFF64748B)),
            ),
          ],
        ),
      );
    }

    Widget plannerMetricTile(String label, String value) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: const Color(0xFFF0FDF4),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: Color(0xFF475569),
                letterSpacing: 0.3,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              value,
              style: const TextStyle(
                fontSize: 15.5,
                fontWeight: FontWeight.w800,
                color: Color(0xFF0F172A),
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      padding: EdgeInsets.all(isMobile ? 16 : 22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 12,
            runSpacing: 12,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: const Color(0xFFECFDF5),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    alignment: Alignment.center,
                    child: const Icon(
                      LucideIcons.landmark,
                      size: 19,
                      color: Color(0xFF14532D),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Flexible(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Loan Map',
                          style: TextStyle(
                            fontSize: 16.5,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF0F172A),
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Manage multiple loans, track outstanding balances and plan faster debt repayment.',
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              ElevatedButton.icon(
                onPressed: _showAddLoanDialog,
                icon: const Icon(LucideIcons.plus, size: 15),
                label: const Text('Add Loan'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF14532D),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 11,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),

          // 4 KPI Cards
          LayoutBuilder(
            builder: (context, constraints) {
              final cols = constraints.maxWidth >= 820
                  ? 4
                  : constraints.maxWidth >= 460
                  ? 2
                  : 1;
              const gap = 12.0;
              final cardW = (constraints.maxWidth - (cols - 1) * gap) / cols;
              return Wrap(
                spacing: gap,
                runSpacing: gap,
                children: [
                  SizedBox(
                    width: cardW,
                    child: kpiCard(
                      'TOTAL OUTSTANDING DEBT',
                      '₹${_formatCommaDouble(_totalOutstandingDebt)}',
                      'Current principal and settled charges',
                      LucideIcons.shieldCheck,
                    ),
                  ),
                  SizedBox(
                    width: cardW,
                    child: kpiCard(
                      'TOTAL MONTHLY EMI',
                      '₹${_formatCommaDouble(_totalMonthlyEmi)}',
                      'Active loan minimum payments',
                      LucideIcons.calendar,
                    ),
                  ),
                  SizedBox(
                    width: cardW,
                    child: kpiCard(
                      'ACTIVE LOANS',
                      '${_loans.length}',
                      'Loans not fully settled',
                      LucideIcons.landmark,
                    ),
                  ),
                  SizedBox(
                    width: cardW,
                    child: kpiCard(
                      'ESTIMATED DEBT-FREE DATE',
                      debtFreeLabel,
                      'Estimate based on current plan',
                      LucideIcons.checkCircle2,
                    ),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 18),

          // Your Loans
          const Text(
            'Your Loans',
            style: TextStyle(
              fontSize: 14.5,
              fontWeight: FontWeight.w800,
              color: Color(0xFF0F172A),
            ),
          ),
          const SizedBox(height: 10),
          if (_loans.isEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 22),
              decoration: BoxDecoration(
                color: const Color(0xFFF0FDF4),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFDCFCE7)),
              ),
              child: const Center(
                child: Text(
                  'No loans added yet. Click + Add Loan to start tracking.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12.5, color: Color(0xFF475569)),
                ),
              ),
            )
          else
            Column(
              children: [
                for (var i = 0; i < _loans.length; i++)
                  Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8FAFC),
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
                                (_loans[i]['name'] ?? 'Loan').toString(),
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 13.5,
                                  color: Color(0xFF0F172A),
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '${_loans[i]['type'] ?? 'Loan'} • Rate: ${_numVal(_loans[i]['rate']).toStringAsFixed(1)}% • EMI: ₹${_formatCommaDouble(_numVal(_loans[i]['emi']))}',
                                style: const TextStyle(
                                  fontSize: 11.5,
                                  color: Color(0xFF64748B),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          '₹${_formatCommaDouble(_numVal(_loans[i]['principal']))}',
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 14,
                            color: Color(0xFF0F172A),
                          ),
                        ),
                        const SizedBox(width: 6),
                        IconButton(
                          tooltip: 'Remove loan',
                          onPressed: () => setState(() => _loans.removeAt(i)),
                          icon: const Icon(
                            LucideIcons.trash2,
                            size: 16,
                            color: Color(0xFFDC2626),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          const SizedBox(height: 16),

          // Upcoming EMI Reminders
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(
                      LucideIcons.calendar,
                      size: 16,
                      color: Color(0xFF14532D),
                    ),
                    SizedBox(width: 8),
                    Text(
                      'Upcoming EMI Reminders',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                if (upcomingReminders.isEmpty)
                  const Text(
                    'No upcoming EMI dates are available.',
                    style: TextStyle(fontSize: 12.5, color: Color(0xFF64748B)),
                  )
                else
                  ...upcomingReminders.map((l) {
                    final dt = l['nextDueDate'] as DateTime;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              '${l['name']} (${dt.day.toString().padLeft(2, '0')}/${dt.month.toString().padLeft(2, '0')}/${dt.year})',
                              style: const TextStyle(
                                fontSize: 12.5,
                                color: Color(0xFF334155),
                              ),
                            ),
                          ),
                          Text(
                            '₹${_formatCommaDouble(_numVal(l['emi']))}',
                            style: const TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF14532D),
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Debt Payoff Planner
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 16,
                  runSpacing: 12,
                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Debt Payoff Planner',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF0F172A),
                          ),
                        ),
                        SizedBox(height: 3),
                        Text(
                          'Projected results are estimates using monthly reducing-balance interest.',
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      width: isMobile ? double.infinity : 220,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'ADDITIONAL MONTHLY REPAYMENT',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF475569),
                              letterSpacing: 0.3,
                            ),
                          ),
                          const SizedBox(height: 6),
                          TextField(
                            controller: _extraRepaymentController,
                            keyboardType: TextInputType.number,
                            onChanged: (_) => setState(() {}),
                            decoration: InputDecoration(
                              hintText: '0',
                              isDense: true,
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 10,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: const BorderSide(
                                  color: Color(0xFFE2E8F0),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF0FDF4),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ChoiceChip(
                        label: const Text('Debt Snowball'),
                        selected: _useSnowball,
                        showCheckmark: false,
                        selectedColor: const Color(0xFF14532D),
                        backgroundColor: Colors.transparent,
                        side: BorderSide.none,
                        labelStyle: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: _useSnowball
                              ? Colors.white
                              : const Color(0xFF334155),
                        ),
                        onSelected: (_) => setState(() => _useSnowball = true),
                      ),
                      const SizedBox(width: 4),
                      ChoiceChip(
                        label: const Text('Debt Avalanche'),
                        selected: !_useSnowball,
                        showCheckmark: false,
                        selectedColor: const Color(0xFF14532D),
                        backgroundColor: Colors.transparent,
                        side: BorderSide.none,
                        labelStyle: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: !_useSnowball
                              ? Colors.white
                              : const Color(0xFF334155),
                        ),
                        onSelected: (_) => setState(() => _useSnowball = false),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final cols = constraints.maxWidth >= 760
                        ? 4
                        : constraints.maxWidth >= 420
                        ? 2
                        : 1;
                    const gap = 10.0;
                    final tileW =
                        (constraints.maxWidth - (cols - 1) * gap) / cols;
                    return Wrap(
                      spacing: gap,
                      runSpacing: gap,
                      children: [
                        SizedBox(
                          width: tileW,
                          child: plannerMetricTile(
                            'ESTIMATED REMAINING INTEREST',
                            '₹${_formatCommaDouble(payoff.totalInterest)}',
                          ),
                        ),
                        SizedBox(
                          width: tileW,
                          child: plannerMetricTile(
                            'ESTIMATED INTEREST SAVINGS',
                            '₹${_formatCommaDouble(payoff.interestSavings)}',
                          ),
                        ),
                        SizedBox(
                          width: tileW,
                          child: plannerMetricTile(
                            'ESTIMATED DEBT-FREE DATE',
                            debtFreeLabel,
                          ),
                        ),
                        SizedBox(
                          width: tileW,
                          child: plannerMetricTile(
                            'ESTIMATED MONTHS SAVED',
                            '${payoff.monthsSaved} months',
                          ),
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 16),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final orderCol = Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Recommended order',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF0F172A),
                          ),
                        ),
                        const SizedBox(height: 6),
                        if (payoff.orderedLoans.isEmpty)
                          const Text(
                            'No loans to prioritize.',
                            style: TextStyle(
                              fontSize: 13,
                              color: Color(0xFF16A34A),
                            ),
                          )
                        else
                          for (var i = 0; i < payoff.orderedLoans.length; i++)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 4),
                              child: Text(
                                '${i + 1}. ${payoff.orderedLoans[i]['name']} (₹${_formatCommaDouble(_numVal(payoff.orderedLoans[i]['principal']))})',
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  color: Color(0xFF14532D),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                      ],
                    );

                    final allocCol = Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Monthly payment allocation',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF0F172A),
                          ),
                        ),
                        const SizedBox(height: 6),
                        if (payoff.orderedLoans.isEmpty)
                          const Text(
                            'No payments to allocate.',
                            style: TextStyle(
                              fontSize: 13,
                              color: Color(0xFF16A34A),
                            ),
                          )
                        else
                          for (var i = 0; i < payoff.orderedLoans.length; i++)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 4),
                              child: Text(
                                '${payoff.orderedLoans[i]['name']}: ₹${_formatCommaDouble(_numVal(payoff.orderedLoans[i]['emi']) + (i == 0 ? extraMonthly : 0))}/mo',
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  color: Color(0xFF14532D),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                      ],
                    );

                    if (constraints.maxWidth < 520) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          orderCol,
                          const SizedBox(height: 14),
                          allocCol,
                        ],
                      );
                    }
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: orderCol),
                        const SizedBox(width: 24),
                        Expanded(child: allocCol),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBillsAndRemindersCard(
    bool isMobile,
    String accountKey,
    FinanceRepository repo,
    List<Map<String, dynamic>> bills,
  ) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                LucideIcons.bell,
                size: 18,
                color: Color(0xFF6D28D9),
              ),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Bills & Reminders',
                  style: TextStyle(fontSize: 15.5, fontWeight: FontWeight.w800),
                ),
              ),
              ElevatedButton.icon(
                onPressed: () =>
                    setState(() => _showAddBillForm = !_showAddBillForm),
                icon: const Icon(LucideIcons.plus, size: 15),
                label: const Text('Add Bill'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF14532D),
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
          if (_showAddBillForm) ...[
            const SizedBox(height: 14),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                SizedBox(
                  width: 200,
                  child: TextField(
                    controller: _billNameController,
                    decoration: _modalInputDecoration(label: 'BILL NAME'),
                  ),
                ),
                SizedBox(
                  width: 150,
                  child: TextField(
                    controller: _billAmountController,
                    keyboardType: TextInputType.number,
                    decoration: _modalInputDecoration(label: 'AMOUNT'),
                  ),
                ),
                SizedBox(
                  width: 170,
                  child: _datePickerTile(
                    date: _billDueDate,
                    onPick: () async {
                      final picked = await showDatePicker(
                        context: context,
                        initialDate: _billDueDate ?? DateTime.now(),
                        firstDate: DateTime(2020),
                        lastDate: DateTime(2040),
                      );
                      if (picked != null) setState(() => _billDueDate = picked);
                    },
                  ),
                ),
                SizedBox(
                  width: 150,
                  child: DropdownButtonFormField<String>(
                    initialValue: _billRepeatCycle,
                    decoration: _modalInputDecoration(label: 'CYCLE'),
                    items: const [
                      'Monthly',
                      'Weekly',
                      'Quarterly',
                      'Yearly',
                      'One-time',
                    ]
                        .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setState(() => _billRepeatCycle = v);
                    },
                  ),
                ),
                ElevatedButton(
                  onPressed: () async {
                    final name = _billNameController.text.trim();
                    final amt =
                        double.tryParse(_billAmountController.text.trim()) ?? 0;
                    if (name.isEmpty || amt <= 0) {
                      _showFeedback(
                        'Enter bill name and valid amount.',
                        isError: true,
                      );
                      return;
                    }
                    try {
                      await repo.createBill(
                        accountKey: accountKey,
                        name: name,
                        amount: amt,
                        dueDate: _billDueDate ?? DateTime.now(),
                        frequency: _billRepeatCycle,
                      );
                      _billNameController.clear();
                      _billAmountController.clear();
                      setState(() {
                        _billDueDate = null;
                        _showAddBillForm = false;
                      });
                      await ref
                          .read(financeNotifierProvider(accountKey).notifier)
                          .loadAll();
                      _showFeedback('Bill "$name" created.');
                    } catch (e) {
                      _showFeedback(_errText(e), isError: true);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF14532D),
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Create Bill'),
                ),
              ],
            ),
          ],
          const SizedBox(height: 14),
          if (bills.isEmpty)
            const Text(
              'No recurring bills set up. Add your first bill reminder!',
              style: TextStyle(color: Color(0xFF64748B)),
            )
          else
            ...bills.map((b) {
              final id = b['id']?.toString() ?? '';
              return ListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                title: Text((b['name'] ?? b['title'] ?? 'Bill').toString()),
                subtitle: Text(
                  'Due: ${b['due_date'] ?? ''} • ${b['status'] ?? 'pending'}',
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '₹${_formatCommaDouble(_numVal(b['amount']))}',
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    if (id.isNotEmpty)
                      IconButton(
                        onPressed: () async {
                          try {
                            await repo.deleteBill(
                              accountKey: accountKey,
                              id: id,
                            );
                            await ref
                                .read(
                                  financeNotifierProvider(accountKey).notifier,
                                )
                                .loadAll();
                            _showFeedback('Bill deleted.');
                          } catch (e) {
                            _showFeedback(_errText(e), isError: true);
                          }
                        },
                        icon: const Icon(
                          LucideIcons.trash2,
                          size: 16,
                          color: Color(0xFFEF4444),
                        ),
                      ),
                  ],
                ),
              );
            }),
        ],
      ),
    );
  }

  String _formatDmy(DateTime d) {
    final dd = d.day.toString().padLeft(2, '0');
    final mm = d.month.toString().padLeft(2, '0');
    return '$dd-$mm-${d.year}';
  }

  String _formatCommaInt(int number) {
    final isNeg = number < 0;
    final str = number.abs().toString();
    final formatted = str.replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (m) => '${m[1]},',
    );
    return isNeg ? '-$formatted' : formatted;
  }

  String _formatCommaDouble(double val) {
    if (val == val.roundToDouble()) {
      return _formatCommaInt(val.toInt());
    }
    final parts = val.toStringAsFixed(2).split('.');
    return '${_formatCommaInt(int.parse(parts[0]))}.${parts[1]}';
  }
}
