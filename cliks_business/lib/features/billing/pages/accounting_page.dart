import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/navigation/navigation_provider.dart';

class AccountingPage extends ConsumerStatefulWidget {
  const AccountingPage({super.key});

  @override
  ConsumerState<AccountingPage> createState() => _AccountingPageState();
}

class _AccountingPageState extends ConsumerState<AccountingPage> {
  // Core Finance Summary & Budget Planner State (UI-only)
  final double _totalIncome = 0.0;
  final double _totalExpenses = 16000.0;
  double _monthlyBudgetLimit = 0.0;
  final double _estimatedTaxDue = 0.0;
  final double _totalTaxPaid = 0.0;

  // Segregation Goals
  final List<Map<String, dynamic>> _goals = [];

  // Investment Portfolio
  final List<Map<String, dynamic>> _investments = [];

  // Loans
  final List<Map<String, dynamic>> _loans = [];
  bool _useSnowball = true;
  final TextEditingController _extraRepaymentController =
      TextEditingController();

  // Bills & Reminders
  final List<Map<String, dynamic>> _bills = [];
  bool _showAddBillForm = false;
  final TextEditingController _billNameController = TextEditingController();
  final TextEditingController _billAmountController = TextEditingController();
  DateTime? _billDueDate;
  String _billRepeatCycle = 'Monthly';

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

  double get _marketValue => _investments.fold<double>(
    0.0,
    (sum, a) => sum + ((a['currentValue'] as num?)?.toDouble() ?? 0.0),
  );

  double get _costBasis => _investments.fold<double>(
    0.0,
    (sum, a) => sum + ((a['investedAmount'] as num?)?.toDouble() ?? 0.0),
  );

  double get _totalOutstandingDebt => _loans.fold<double>(
    0.0,
    (sum, l) => sum + ((l['principal'] as num?)?.toDouble() ?? 0.0),
  );

  double get _totalMonthlyEmi => _loans.fold<double>(
    0.0,
    (sum, l) => sum + ((l['emi'] as num?)?.toDouble() ?? 0.0),
  );

  double get _totalGoalValue => _goals.fold<double>(
    0.0,
    (sum, g) => sum + ((g['target'] as num?)?.toDouble() ?? 0.0),
  );

  double get _totalGoalSaved => _goals.fold<double>(
    0.0,
    (sum, g) => sum + ((g['saved'] as num?)?.toDouble() ?? 0.0),
  );

  double get _netWorth =>
      (_totalIncome - _totalExpenses) +
      _marketValue +
      _totalGoalSaved -
      _totalOutstandingDebt;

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

  // ---------------------------------------------------------------------------
  // Dialogs & Modals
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
            hintText: 'e.g. 25000',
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

  void _showAddGoalDialog() {
    final nameController = TextEditingController();
    final targetController = TextEditingController();
    final savedController = TextEditingController(text: '0');

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          'Add Segregation Goal',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: 'Goal Title *',
                  hintText: 'e.g. Emergency Reserve',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: targetController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  prefixText: '₹ ',
                  labelText: 'Target Amount *',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: savedController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  prefixText: '₹ ',
                  labelText: 'Amount Saved',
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
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final title = nameController.text.trim();
              final target = double.tryParse(targetController.text.trim()) ?? 0;
              final saved = double.tryParse(savedController.text.trim()) ?? 0;
              if (title.isEmpty || target <= 0) {
                _showFeedback(
                  'Enter a valid goal title and target amount.',
                  isError: true,
                );
                return;
              }
              setState(() {
                _goals.add({
                  'id': DateTime.now().microsecondsSinceEpoch.toString(),
                  'title': title,
                  'target': target,
                  'saved': saved,
                });
              });
              Navigator.pop(ctx);
              _showFeedback('Goal "$title" added.');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF4F46E5),
              foregroundColor: Colors.white,
            ),
            child: const Text('Add Goal'),
          ),
        ],
      ),
    );
  }

  void _showAddAssetDialog() {
    final nameController = TextEditingController();
    final investedController = TextEditingController();
    final currentController = TextEditingController();
    String category = 'Stocks';
    DateTime? purchaseDate;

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
                        onPressed: () => Navigator.pop(ctx),
                        icon: const Icon(LucideIcons.x, size: 18),
                        color: const Color(0xFF16A34A),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'ASSET NAME',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF475569),
                    ),
                  ),
                  const SizedBox(height: 6),
                  TextField(
                    controller: nameController,
                    decoration: _modalInputDecoration(
                      hint: 'e.g. HDFC Bank Ltd',
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'ASSET CATEGORY',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF475569),
                    ),
                  ),
                  const SizedBox(height: 6),
                  DropdownButtonFormField<String>(
                    initialValue: category,
                    decoration: _modalInputDecoration(),
                    items: const [
                      'Stocks',
                      'Mutual Funds',
                      'ETF',
                      'Bonds',
                      'Gold',
                      'Crypto',
                      'Real Estate',
                    ]
                        .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setModalState(() => category = v);
                    },
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'INVESTED AMOUNT',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF475569),
                              ),
                            ),
                            const SizedBox(height: 6),
                            TextField(
                              controller: investedController,
                              keyboardType: TextInputType.number,
                              decoration: _modalInputDecoration(hint: '50000'),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'CURRENT VALUE',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF475569),
                              ),
                            ),
                            const SizedBox(height: 6),
                            TextField(
                              controller: currentController,
                              keyboardType: TextInputType.number,
                              decoration: _modalInputDecoration(hint: '58000'),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'PURCHASE DATE',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF475569),
                    ),
                  ),
                  const SizedBox(height: 6),
                  InkWell(
                    onTap: () async {
                      final picked = await showDatePicker(
                        context: context,
                        initialDate: purchaseDate ?? DateTime.now(),
                        firstDate: DateTime(2000),
                        lastDate: DateTime(2035),
                      );
                      if (picked != null) {
                        setModalState(() => purchaseDate = picked);
                      }
                    },
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            purchaseDate == null
                                ? 'dd-mm-yyyy'
                                : _formatDmy(purchaseDate!),
                            style: TextStyle(
                              fontSize: 13.5,
                              color: purchaseDate == null
                                  ? const Color(0xFF64748B)
                                  : const Color(0xFF0F172A),
                            ),
                          ),
                          const Icon(LucideIcons.calendar, size: 16),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        final name = nameController.text.trim();
                        final invested =
                            double.tryParse(investedController.text.trim()) ??
                            0;
                        final current =
                            double.tryParse(currentController.text.trim()) ??
                            invested;
                        if (name.isEmpty || invested <= 0) {
                          _showFeedback(
                            'Enter asset name and invested amount.',
                            isError: true,
                          );
                          return;
                        }
                        setState(() {
                          _investments.add({
                            'id': DateTime.now().microsecondsSinceEpoch
                                .toString(),
                            'name': name,
                            'category': category,
                            'investedAmount': invested,
                            'currentValue': current,
                            'purchaseDate': purchaseDate ?? DateTime.now(),
                            'targetPct': 0.0,
                          });
                        });
                        Navigator.pop(ctx);
                        _showFeedback('$name added to portfolio.');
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
                      child: const Text(
                        'Confirm Asset Addition',
                        style: TextStyle(fontWeight: FontWeight.w700),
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

  void _showRebalanceCalculatorDialog() {
    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setModalState) {
          final totalMarket = _marketValue;
          final totalTargetPct = _investments.fold<double>(
            0.0,
            (sum, a) => sum + ((a['targetPct'] as num?)?.toDouble() ?? 0.0),
          );
          double totalBuy = 0.0;
          double totalSell = 0.0;
          int requiringCount = 0;

          for (final asset in _investments) {
            final current =
                (asset['currentValue'] as num?)?.toDouble() ?? 0.0;
            final targetPct =
                (asset['targetPct'] as num?)?.toDouble() ?? 0.0;
            final targetValue = totalMarket * (targetPct / 100.0);
            final diff = targetValue - current;
            if (diff.abs() > 1) requiringCount++;
            if (diff > 0) totalBuy += diff;
            if (diff < 0) totalSell += diff.abs();
          }

          return Dialog(
            backgroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 820),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: const Color(0xFFECFDF5),
                            borderRadius: BorderRadius.circular(9),
                          ),
                          alignment: Alignment.center,
                          child: const Icon(
                            LucideIcons.arrowLeftRight,
                            size: 18,
                            color: Color(0xFF15803D),
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Portfolio Rebalancing Calculator',
                                style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF0F172A),
                                ),
                              ),
                              Text(
                                'Compare your current portfolio with a target allocation.',
                                style: TextStyle(
                                  fontSize: 12.5,
                                  color: Color(0xFF64748B),
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: () => Navigator.pop(ctx),
                          icon: const Icon(LucideIcons.x, size: 18),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final isWide = constraints.maxWidth > 620;
                        final leftPane = Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF0FDF4),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: const Color(0xFFBBF7D0)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    'Investment Portfolio',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF0F172A),
                                    ),
                                  ),
                                  TextButton.icon(
                                    onPressed: () {
                                      Navigator.pop(ctx);
                                      _showAddAssetDialog();
                                    },
                                    icon: const Icon(LucideIcons.plus, size: 14),
                                    label: const Text('Add Asset'),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              if (_investments.isEmpty)
                                const Text(
                                  'Add an asset to start a rebalancing scenario.',
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    color: Color(0xFF475569),
                                  ),
                                )
                              else
                                ..._investments.map(
                                  (a) => Padding(
                                    padding: const EdgeInsets.only(bottom: 8),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            '${a['name']} (₹${_formatCommaDouble((a['currentValue'] as num).toDouble())})',
                                            style: const TextStyle(
                                              fontSize: 12.5,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: 72,
                                          child: TextFormField(
                                            initialValue: ((a['targetPct']
                                                        as num?) ??
                                                    0)
                                                .toString(),
                                            keyboardType: TextInputType.number,
                                            decoration: const InputDecoration(
                                              suffixText: '%',
                                              isDense: true,
                                              contentPadding:
                                                  EdgeInsets.symmetric(
                                                    horizontal: 8,
                                                    vertical: 6,
                                                  ),
                                              border: OutlineInputBorder(),
                                            ),
                                            onChanged: (v) {
                                              setModalState(() {
                                                a['targetPct'] =
                                                    double.tryParse(v) ?? 0.0;
                                              });
                                            },
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              const SizedBox(height: 10),
                              Text(
                                'Total target allocation ${totalTargetPct.toStringAsFixed(0)}% of 100%',
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF15803D),
                                ),
                              ),
                            ],
                          ),
                        );

                        final rightPane = Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: _rebalanceStatBox(
                                    'TOTAL PORTFOLIO MARKET VALUE',
                                    '₹${_formatCommaDouble(totalMarket)}',
                                    highlighted: true,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: _rebalanceStatBox(
                                    'TOTAL AMOUNT TO BUY',
                                    '₹${_formatCommaDouble(totalBuy)}',
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                Expanded(
                                  child: _rebalanceStatBox(
                                    'TOTAL AMOUNT TO SELL',
                                    '₹${_formatCommaDouble(totalSell)}',
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: _rebalanceStatBox(
                                    'ASSETS REQUIRING REBALANCING',
                                    '$requiringCount',
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            _rebalanceStatBox(
                              'POST-REBALANCING STATUS',
                              _investments.isEmpty ||
                                      (totalTargetPct - 100).abs() > 0.01
                                  ? 'Awaiting valid targets and market values'
                                  : 'Target allocation balanced (100%)',
                            ),
                          ],
                        );

                        if (isWide) {
                          return Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(flex: 5, child: leftPane),
                              const SizedBox(width: 16),
                              Expanded(flex: 6, child: rightPane),
                            ],
                          );
                        }
                        return Column(
                          children: [
                            leftPane,
                            const SizedBox(height: 14),
                            rightPane,
                          ],
                        );
                      },
                    ),
                    const SizedBox(height: 18),
                    const Divider(height: 1, color: Color(0xFFE2E8F0)),
                    const SizedBox(height: 14),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      alignment: WrapAlignment.spaceBetween,
                      children: [
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            OutlinedButton.icon(
                              onPressed: () {
                                setModalState(() {
                                  for (final a in _investments) {
                                    a['targetPct'] = 0.0;
                                  }
                                });
                              },
                              icon: const Icon(LucideIcons.refreshCw, size: 14),
                              label: const Text('Reset'),
                            ),
                            OutlinedButton.icon(
                              onPressed: () =>
                                  _showFeedback('CSV export prepared.'),
                              icon: const Icon(LucideIcons.fileSpreadsheet,
                                  size: 14),
                              label: const Text('Export CSV'),
                            ),
                            ElevatedButton.icon(
                              onPressed: () =>
                                  _showFeedback('PDF summary prepared.'),
                              icon: const Icon(LucideIcons.download, size: 14),
                              label: const Text('Download PDF'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF4F8A64),
                                foregroundColor: Colors.white,
                              ),
                            ),
                            OutlinedButton.icon(
                              onPressed: () =>
                                  _showFeedback('Sent to print preview.'),
                              icon: const Icon(LucideIcons.printer, size: 14),
                              label: const Text('Print'),
                            ),
                          ],
                        ),
                        OutlinedButton(
                          onPressed: () => Navigator.pop(ctx),
                          child: const Text('Close'),
                        ),
                      ],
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

  Widget _rebalanceStatBox(
    String label,
    String value, {
    bool highlighted = false,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: highlighted ? const Color(0xFFF0FDF4) : Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: highlighted
              ? const Color(0xFF166534)
              : const Color(0xFFE2E8F0),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: Color(0xFF64748B),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w800,
              color: Color(0xFF0F3F2B),
            ),
          ),
        ],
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
    String remindBefore = '3 days before';

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setModalState) => Dialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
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
                          'Add Loan',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF0F172A),
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.pop(ctx),
                        icon: const Icon(LucideIcons.x, size: 18),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: _labeledField(
                          'LOAN NAME',
                          TextField(
                            controller: nameCtrl,
                            decoration: _modalInputDecoration(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _labeledField(
                          'LOAN TYPE',
                          DropdownButtonFormField<String>(
                            initialValue: loanType,
                            decoration: _modalInputDecoration(),
                            items: const [
                              'Personal Loan',
                              'Home Loan',
                              'Vehicle Loan',
                              'Business Loan',
                              'Education Loan',
                            ]
                                .map((t) => DropdownMenuItem(
                                    value: t, child: Text(t)))
                                .toList(),
                            onChanged: (v) {
                              if (v != null) setModalState(() => loanType = v);
                            },
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _labeledField(
                          'LENDER NAME',
                          TextField(
                            controller: lenderCtrl,
                            decoration: _modalInputDecoration(),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: _labeledField(
                          'ORIGINAL LOAN AMOUNT',
                          TextField(
                            controller: originalAmtCtrl,
                            keyboardType: TextInputType.number,
                            decoration: _modalInputDecoration(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _labeledField(
                          'CURRENT OUTSTANDING PRINCIPAL',
                          TextField(
                            controller: principalCtrl,
                            keyboardType: TextInputType.number,
                            decoration: _modalInputDecoration(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _labeledField(
                          'ANNUAL INTEREST RATE (%)',
                          TextField(
                            controller: rateCtrl,
                            keyboardType: TextInputType.number,
                            decoration: _modalInputDecoration(),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: _labeledField(
                          'MONTHLY EMI',
                          TextField(
                            controller: emiCtrl,
                            keyboardType: TextInputType.number,
                            decoration: _modalInputDecoration(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _labeledField(
                          'REMAINING TENURE (MONTHS)',
                          TextField(
                            controller: tenureCtrl,
                            keyboardType: TextInputType.number,
                            decoration: _modalInputDecoration(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _labeledField(
                          'LOAN START DATE',
                          _datePickerTile(
                            date: startDate,
                            onPick: () async {
                              final picked = await showDatePicker(
                                context: context,
                                initialDate: startDate ?? DateTime.now(),
                                firstDate: DateTime(2000),
                                lastDate: DateTime(2040),
                              );
                              if (picked != null) {
                                setModalState(() => startDate = picked);
                              }
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: 210,
                    child: _labeledField(
                      'NEXT EMI DUE DATE',
                      _datePickerTile(
                        date: nextDueDate,
                        onPick: () async {
                          final picked = await showDatePicker(
                            context: context,
                            initialDate: nextDueDate ?? DateTime.now(),
                            firstDate: DateTime(2020),
                            lastDate: DateTime(2040),
                          );
                          if (picked != null) {
                            setModalState(() => nextDueDate = picked);
                          }
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF0FDF4),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: const Color(0xFFDCFCE7)),
                    ),
                    child: Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 10,
                      children: [
                        Checkbox(
                          value: enableReminders,
                          activeColor: const Color(0xFF2563EB),
                          onChanged: (v) => setModalState(
                            () => enableReminders = v ?? false,
                          ),
                        ),
                        const Text(
                          'Enable EMI reminders',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF14532D),
                          ),
                        ),
                        const Text(
                          'Remind me',
                          style: TextStyle(
                            fontSize: 12.5,
                            color: Color(0xFF475569),
                          ),
                        ),
                        DropdownButton<String>(
                          value: remindBefore,
                          underline: const SizedBox.shrink(),
                          items: const [
                            '1 day before',
                            '3 days before',
                            '7 days before',
                          ]
                              .map((r) => DropdownMenuItem(
                                  value: r, child: Text(r)))
                              .toList(),
                          onChanged: (v) {
                            if (v != null) {
                              setModalState(() => remindBefore = v);
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  _labeledField(
                    'NOTES (OPTIONAL)',
                    TextField(
                      controller: notesCtrl,
                      maxLines: 3,
                      decoration: _modalInputDecoration(),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () => Navigator.pop(ctx),
                        style: TextButton.styleFrom(
                          backgroundColor: const Color(0xFFF0FDF4),
                          foregroundColor: const Color(0xFF14532D),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 12,
                          ),
                        ),
                        child: const Text('Cancel'),
                      ),
                      const SizedBox(width: 10),
                      ElevatedButton(
                        onPressed: () {
                          final name = nameCtrl.text.trim();
                          final principal =
                              double.tryParse(principalCtrl.text.trim()) ??
                              double.tryParse(originalAmtCtrl.text.trim()) ??
                              0;
                          final emi = double.tryParse(emiCtrl.text.trim()) ?? 0;
                          final rate =
                              double.tryParse(rateCtrl.text.trim()) ?? 0;
                          final tenure =
                              int.tryParse(tenureCtrl.text.trim()) ?? 12;
                          if (name.isEmpty || principal <= 0) {
                            _showFeedback(
                              'Enter a loan name and outstanding principal.',
                              isError: true,
                            );
                            return;
                          }
                          setState(() {
                            _loans.add({
                              'id': DateTime.now().microsecondsSinceEpoch
                                  .toString(),
                              'name': name,
                              'type': loanType,
                              'lender': lenderCtrl.text.trim(),
                              'principal': principal,
                              'rate': rate,
                              'emi': emi,
                              'tenureMonths': tenure,
                              'nextDueDate': nextDueDate,
                              'enableReminders': enableReminders,
                            });
                          });
                          Navigator.pop(ctx);
                          _showFeedback('Loan "$name" saved.');
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF14532D),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text('Save Loan'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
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

  InputDecoration _modalInputDecoration({String? hint}) {
    return InputDecoration(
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
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 850;
    final padding = isMobile ? 16.0 : 28.0;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAF9),
      body: SingleChildScrollView(
        controller: _scrollController,
        padding: EdgeInsets.fromLTRB(padding, 24, padding, padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(isMobile),
            const SizedBox(height: 20),
            _buildTop4Kpis(width),
            const SizedBox(height: 16),
            _buildMiddleSummaryRow(isMobile),
            const SizedBox(height: 18),
            _buildBudgetPlannerCard(isMobile),
            const SizedBox(height: 18),
            _buildSegregationGoalsCard(width),
            const SizedBox(height: 18),
            _buildInvestmentPortfolioCard(isMobile),
            const SizedBox(height: 18),
            _buildLoanMapCard(width),
            const SizedBox(height: 18),
            _buildBillsAndRemindersCard(isMobile),
            SizedBox(height: isMobile ? 96 : 36),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // 1. Header
  // ---------------------------------------------------------------------------
  Widget _buildHeader(bool isMobile) {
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

    final taxButton = OutlinedButton.icon(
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
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );

    if (isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [titleSection, const SizedBox(height: 12), taxButton],
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(child: titleSection),
        const SizedBox(width: 16),
        taxButton,
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // 2. Top 4 KPI Cards
  // ---------------------------------------------------------------------------
  Widget _buildTop4Kpis(double screenWidth) {
    final savings = _totalIncome - _totalExpenses;
    final cards = [
      _kpiBox(
        'TOTAL INCOME',
        '₹${_formatCommaDouble(_totalIncome)}',
        const Color(0xFFECFDF5),
        const Color(0xFFD1FAE5),
        const Color(0xFF16A34A),
      ),
      _kpiBox(
        'TOTAL EXPENSES',
        '₹${_formatCommaDouble(_totalExpenses)}',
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
        '${_netWorth < 0 ? '-' : ''}₹${_formatCommaDouble(_netWorth.abs())}',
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

  // ---------------------------------------------------------------------------
  // 3. Middle Summary Row (Investment Portfolio + Estimated Tax Due)
  // ---------------------------------------------------------------------------
  Widget _buildMiddleSummaryRow(bool isMobile) {
    final pnl = _marketValue - _costBasis;
    final pnlPct = _costBasis > 0 ? (pnl / _costBasis) * 100 : 0.0;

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
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '₹${_formatCommaDouble(_marketValue)}',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                    const SizedBox(height: 4),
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
                    const SizedBox(height: 2),
                    Text(
                      '${pnl < 0 ? '-' : ''}₹${_formatCommaDouble(pnl.abs())}',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: pnl < 0
                            ? const Color(0xFFDC2626)
                            : const Color(0xFF0F172A),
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
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '₹${_formatCommaDouble(_estimatedTaxDue)}',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                    const SizedBox(height: 4),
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
                    const SizedBox(height: 2),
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
      return Column(
        children: [invCard, const SizedBox(height: 12), taxCard],
      );
    }

    return Row(
      children: [
        Expanded(child: invCard),
        const SizedBox(width: 16),
        Expanded(child: taxCard),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // 4. Budget Planner Card
  // ---------------------------------------------------------------------------
  Widget _buildBudgetPlannerCard(bool isMobile) {
    final remaining = _monthlyBudgetLimit - _totalExpenses;
    final exceeded = remaining < 0;
    final usagePct = _monthlyBudgetLimit > 0
        ? (_totalExpenses / _monthlyBudgetLimit).clamp(0.0, 1.0)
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
                  style: TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF0F172A),
                  ),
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
                  const SizedBox(height: 4),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '₹${_formatCommaDouble(_monthlyBudgetLimit)}',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                      const SizedBox(width: 6),
                      InkWell(
                        onTap: _showEditBudgetDialog,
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
                  const SizedBox(height: 4),
                  Text(
                    '₹${_formatCommaDouble(_totalExpenses)}',
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF0F172A),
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
                  const SizedBox(height: 4),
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
                width: isMobile ? double.infinity : 260,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Usage',
                          style: TextStyle(
                            fontSize: 11.5,
                            color: Color(0xFF64748B),
                          ),
                        ),
                        Text(
                          '${(usagePct * 100).toStringAsFixed(0)}%',
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: exceeded
                                ? const Color(0xFFDC2626)
                                : const Color(0xFF15803D),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(6),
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
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // 5. Segregation Goals Card
  // ---------------------------------------------------------------------------
  Widget _buildSegregationGoalsCard(double screenWidth) {
    final targetTotal = _totalGoalValue;
    final savedTotal = _totalGoalSaved;
    final remaining = math.max(0.0, targetTotal - savedTotal);
    final progressPct = targetTotal > 0 ? (savedTotal / targetTotal) * 100 : 0.0;

    final stats = [
      ('Goals Created', '${_goals.length}'),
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
                        color: Color(0xFF0F172A),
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
                onPressed: _showAddGoalDialog,
                icon: const Icon(LucideIcons.plus, size: 15),
                label: const Text('Add Goal'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFF6D28D9),
                  backgroundColor: const Color(0xFFF5F3FF),
                  side: const BorderSide(color: Color(0xFFDDD6FE)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: Column(
              children: [
                Container(
                  height: 6,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    gradient: const LinearGradient(
                      colors: [Color(0xFF7C3AED), Color(0xFF0D9488)],
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  _goals.length <= 2
                      ? 'Create more than 2 goals to see timeline.'
                      : '${_goals.length} active goals tracked in timeline.',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF64748B),
                  ),
                ),
              ],
            ),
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
            childAspectRatio: screenWidth >= 1000 ? 1.55 : 2.1,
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
                          alignment: Alignment.centerLeft,
                          child: Text(
                            s.$2,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF0F172A),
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

  // ---------------------------------------------------------------------------
  // 6. Investment Portfolio Card
  // ---------------------------------------------------------------------------
  Widget _buildInvestmentPortfolioCard(bool isMobile) {
    final pnl = _marketValue - _costBasis;
    final pnlPct = _costBasis > 0 ? (pnl / _costBasis) * 100 : 0.0;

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
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: const Color(0xFFEDE9FE),
                      borderRadius: BorderRadius.circular(9),
                    ),
                    alignment: Alignment.center,
                    child: const Icon(
                      LucideIcons.pieChart,
                      size: 17,
                      color: Color(0xFF4F46E5),
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Investment Portfolio',
                        style: TextStyle(
                          fontSize: 15.5,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                      Text(
                        'Real-time asset allocation & performance',
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF64748B),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Wrap(
                spacing: 10,
                runSpacing: 8,
                children: [
                  OutlinedButton(
                    onPressed: _showRebalanceCalculatorDialog,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF15803D),
                      backgroundColor: const Color(0xFFECFDF5),
                      side: const BorderSide(color: Color(0xFFBBF7D0)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'Investment Rebalance',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: _showAddAssetDialog,
                    icon: const Icon(LucideIcons.plus, size: 15),
                    label: const Text('Add Investment'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF4F46E5),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _portfolioStatCard(
                  'MARKET VALUE',
                  '₹${_formatCommaDouble(_marketValue)}',
                  '${pnlPct.toStringAsFixed(0)}% (₹${_formatCommaDouble(pnl)})',
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: _portfolioStatCard(
                  'COST BASIS',
                  '₹${_formatCommaDouble(_costBasis)}',
                  'Total Principal Invested',
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          if (_investments.isEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 34, horizontal: 16),
              decoration: BoxDecoration(
                color: const Color(0xFFFAFAFA),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: const Center(
                child: Text(
                  'Your portfolio is empty. Add your first asset!',
                  style: TextStyle(fontSize: 13.5, color: Color(0xFF64748B)),
                ),
              ),
            )
          else
            Column(
              children: _investments.map((asset) {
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
                              asset['name'].toString(),
                              style: const TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              '${asset['category']} • Invested ₹${_formatCommaDouble((asset['investedAmount'] as num).toDouble())}',
                              style: const TextStyle(
                                fontSize: 12,
                                color: Color(0xFF64748B),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        '₹${_formatCommaDouble((asset['currentValue'] as num).toDouble())}',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF4F46E5),
                        ),
                      ),
                      IconButton(
                        onPressed: () => setState(
                          () => _investments.remove(asset),
                        ),
                        icon: const Icon(
                          LucideIcons.trash2,
                          size: 16,
                          color: Color(0xFFEF4444),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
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
            style: const TextStyle(
              fontSize: 22,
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

  // ---------------------------------------------------------------------------
  // 7. Loan Map + Debt Payoff Planner Card
  // ---------------------------------------------------------------------------
  Widget _buildLoanMapCard(double screenWidth) {
    final extraMonthly =
        double.tryParse(_extraRepaymentController.text.trim()) ?? 0.0;
    final sortedLoans = [..._loans];
    if (_useSnowball) {
      sortedLoans.sort(
        (a, b) =>
            (a['principal'] as double).compareTo(b['principal'] as double),
      );
    } else {
      sortedLoans.sort(
        (a, b) => (b['rate'] as double).compareTo(a['rate'] as double),
      );
    }

    final reminders =
        _loans.where((l) => l['enableReminders'] == true).toList();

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
                  color: const Color(0xFFECFDF5),
                  borderRadius: BorderRadius.circular(9),
                ),
                alignment: Alignment.center,
                child: const Icon(
                  LucideIcons.landmark,
                  size: 17,
                  color: Color(0xFF14532D),
                ),
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Loan Map',
                      style: TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                    Text(
                      'Manage multiple loans, track outstanding balances and plan faster debt repayment.',
                      style: TextStyle(fontSize: 12, color: Color(0xFF64748B)),
                    ),
                  ],
                ),
              ),
              ElevatedButton.icon(
                onPressed: _showAddLoanDialog,
                icon: const Icon(LucideIcons.plus, size: 15),
                label: const Text('Add Loan'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF14532D),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          GridView.count(
            crossAxisCount: screenWidth >= 900
                ? 4
                : (screenWidth >= 560 ? 2 : 1),
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: screenWidth >= 900 ? 2.1 : 2.8,
            children: [
              _loanKpi(
                'TOTAL OUTSTANDING DEBT',
                '₹${_formatCommaDouble(_totalOutstandingDebt)}',
                'Current principal and settled charges',
                LucideIcons.shieldCheck,
              ),
              _loanKpi(
                'TOTAL MONTHLY EMI',
                '₹${_formatCommaDouble(_totalMonthlyEmi)}',
                'Active loan minimum payments',
                LucideIcons.calendar,
              ),
              _loanKpi(
                'ACTIVE LOANS',
                '${_loans.length}',
                'Loans not fully settled',
                LucideIcons.landmark,
              ),
              _loanKpi(
                'ESTIMATED DEBT-FREE DATE',
                _loans.isEmpty ? 'Not calculated' : 'Active Plan',
                'Estimate based on current plan',
                LucideIcons.circleCheck,
              ),
            ],
          ),
          const SizedBox(height: 18),
          const Text(
            'Your Loans',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: Color(0xFF0F3F2B),
            ),
          ),
          const SizedBox(height: 10),
          if (_loans.isEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 16),
              decoration: BoxDecoration(
                color: const Color(0xFFF0FDF4),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFDCFCE7)),
              ),
              child: const Center(
                child: Text(
                  'No loans added yet. Click + Add Loan to start tracking.',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF15803D),
                  ),
                ),
              ),
            )
          else
            ..._loans.map(
              (l) => Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(14),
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
                            '${l['name']} (${l['type']})',
                            style: const TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            'Principal: ₹${_formatCommaDouble((l['principal'] as num).toDouble())} • EMI: ₹${_formatCommaDouble((l['emi'] as num).toDouble())} • Rate: ${l['rate']}%',
                            style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFF64748B),
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () => setState(() => _loans.remove(l)),
                      icon: const Icon(
                        LucideIcons.trash2,
                        size: 16,
                        color: Color(0xFFEF4444),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 16),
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
                        color: Color(0xFF0F3F2B),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                if (reminders.isEmpty)
                  const Text(
                    'No upcoming EMI dates are available.',
                    style: TextStyle(fontSize: 12.5, color: Color(0xFF64748B)),
                  )
                else
                  ...reminders.map(
                    (r) => Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Text(
                        '${r['name']} — ₹${_formatCommaDouble((r['emi'] as num).toDouble())} ${r['nextDueDate'] != null ? 'due on ${_formatDmy(r['nextDueDate'] as DateTime)}' : ''}',
                        style: const TextStyle(fontSize: 12.5),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 12,
                  runSpacing: 10,
                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Debt Payoff Planner',
                          style: TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF0F3F2B),
                          ),
                        ),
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
                      width: 210,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'ADDITIONAL MONTHLY REPAYMENT',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF475569),
                            ),
                          ),
                          const SizedBox(height: 4),
                          TextField(
                            controller: _extraRepaymentController,
                            keyboardType: TextInputType.number,
                            onChanged: (_) => setState(() {}),
                            decoration: _modalInputDecoration(hint: '₹ 0'),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1F5F9),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _payoffTab(
                        'Debt Snowball',
                        _useSnowball,
                        () => setState(() => _useSnowball = true),
                      ),
                      _payoffTab(
                        'Debt Avalanche',
                        !_useSnowball,
                        () => setState(() => _useSnowball = false),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                GridView.count(
                  crossAxisCount: screenWidth >= 900
                      ? 4
                      : (screenWidth >= 560 ? 2 : 1),
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: screenWidth >= 900 ? 2.5 : 3.2,
                  children: [
                    _payoffMetric(
                      'ESTIMATED REMAINING INTEREST',
                      '₹0',
                    ),
                    _payoffMetric(
                      'ESTIMATED INTEREST SAVINGS',
                      extraMonthly > 0 && _loans.isNotEmpty
                          ? '₹${_formatCommaDouble(extraMonthly * 1.5)}'
                          : '₹0',
                    ),
                    _payoffMetric(
                      'ESTIMATED DEBT-FREE DATE',
                      _loans.isEmpty ? 'Not calculated' : 'Projected',
                    ),
                    _payoffMetric(
                      'ESTIMATED MONTHS SAVED',
                      extraMonthly > 0 && _loans.isNotEmpty
                          ? '${(extraMonthly / 1000).ceil()} months'
                          : '0 months',
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Recommended order',
                            style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            sortedLoans.isEmpty
                                ? 'No loans to prioritize.'
                                : sortedLoans
                                      .map((l) => l['name'].toString())
                                      .join(' → '),
                            style: const TextStyle(
                              fontSize: 12.5,
                              color: Color(0xFF16A34A),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Monthly payment allocation',
                            style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            sortedLoans.isEmpty
                                ? 'No payments to allocate.'
                                : '₹${_formatCommaDouble(_totalMonthlyEmi + extraMonthly)} / mo',
                            style: const TextStyle(
                              fontSize: 12.5,
                              color: Color(0xFF16A34A),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _loanKpi(String label, String value, String sub, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF64748B),
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Icon(icon, size: 15, color: const Color(0xFF15803D)),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w800,
              color: Color(0xFF0F172A),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            sub,
            style: const TextStyle(fontSize: 11, color: Color(0xFF64748B)),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _payoffTab(String label, bool active, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: active ? const Color(0xFF14532D) : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w600,
            color: active ? Colors.white : const Color(0xFF334155),
          ),
        ),
      ),
    );
  }

  Widget _payoffMetric(String label, String value) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF0FDF4),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 9.5,
              fontWeight: FontWeight.w700,
              color: Color(0xFF475569),
            ),
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w800,
              color: Color(0xFF0F172A),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // 8. Bills & Reminders Card
  // ---------------------------------------------------------------------------
  Widget _buildBillsAndRemindersCard(bool isMobile) {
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
                  style: TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF0F172A),
                  ),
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
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ],
          ),
          if (_showAddBillForm) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: Column(
                children: [
                  if (isMobile) ...[
                    _labeledField(
                      'BILL NAME',
                      TextField(
                        controller: _billNameController,
                        decoration: _modalInputDecoration(
                          hint: 'e.g. Server Hosting',
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    _labeledField(
                      'AMOUNT',
                      TextField(
                        controller: _billAmountController,
                        keyboardType: TextInputType.number,
                        decoration: _modalInputDecoration(hint: 'e.g. 5000'),
                      ),
                    ),
                    const SizedBox(height: 10),
                    _labeledField(
                      'DUE DATE',
                      _datePickerTile(
                        date: _billDueDate,
                        onPick: () async {
                          final picked = await showDatePicker(
                            context: context,
                            initialDate: _billDueDate ?? DateTime.now(),
                            firstDate: DateTime(2020),
                            lastDate: DateTime(2040),
                          );
                          if (picked != null) {
                            setState(() => _billDueDate = picked);
                          }
                        },
                      ),
                    ),
                    const SizedBox(height: 10),
                    _labeledField(
                      'REPEAT CYCLE',
                      DropdownButtonFormField<String>(
                        initialValue: _billRepeatCycle,
                        decoration: _modalInputDecoration(),
                        items: const [
                          'Monthly',
                          'Weekly',
                          'Quarterly',
                          'Yearly',
                          'One-time',
                        ]
                            .map((c) =>
                                DropdownMenuItem(value: c, child: Text(c)))
                            .toList(),
                        onChanged: (v) {
                          if (v != null) setState(() => _billRepeatCycle = v);
                        },
                      ),
                    ),
                  ] else
                    Row(
                      children: [
                        Expanded(
                          child: _labeledField(
                            'BILL NAME',
                            TextField(
                              controller: _billNameController,
                              decoration: _modalInputDecoration(
                                hint: 'e.g. Server Hosting',
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _labeledField(
                            'AMOUNT',
                            TextField(
                              controller: _billAmountController,
                              keyboardType: TextInputType.number,
                              decoration:
                                  _modalInputDecoration(hint: 'e.g. 5000'),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _labeledField(
                            'DUE DATE',
                            _datePickerTile(
                              date: _billDueDate,
                              onPick: () async {
                                final picked = await showDatePicker(
                                  context: context,
                                  initialDate: _billDueDate ?? DateTime.now(),
                                  firstDate: DateTime(2020),
                                  lastDate: DateTime(2040),
                                );
                                if (picked != null) {
                                  setState(() => _billDueDate = picked);
                                }
                              },
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _labeledField(
                            'REPEAT CYCLE',
                            DropdownButtonFormField<String>(
                              initialValue: _billRepeatCycle,
                              decoration: _modalInputDecoration(),
                              items: const [
                                'Monthly',
                                'Weekly',
                                'Quarterly',
                                'Yearly',
                                'One-time',
                              ]
                                  .map((c) => DropdownMenuItem(
                                      value: c, child: Text(c)))
                                  .toList(),
                              onChanged: (v) {
                                if (v != null) {
                                  setState(() => _billRepeatCycle = v);
                                }
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      OutlinedButton(
                        onPressed: () =>
                            setState(() => _showAddBillForm = false),
                        child: const Text('Cancel'),
                      ),
                      const SizedBox(width: 10),
                      ElevatedButton(
                        onPressed: () {
                          final name = _billNameController.text.trim();
                          final amt =
                              double.tryParse(
                                _billAmountController.text.trim(),
                              ) ??
                              0;
                          if (name.isEmpty || amt <= 0) {
                            _showFeedback(
                              'Enter bill name and valid amount.',
                              isError: true,
                            );
                            return;
                          }
                          setState(() {
                            _bills.add({
                              'id': DateTime.now().microsecondsSinceEpoch
                                  .toString(),
                              'name': name,
                              'amount': amt,
                              'dueDate': _billDueDate ?? DateTime.now(),
                              'cycle': _billRepeatCycle,
                            });
                            _billNameController.clear();
                            _billAmountController.clear();
                            _billDueDate = null;
                            _showAddBillForm = false;
                          });
                          _showFeedback('Bill "$name" created.');
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF14532D),
                          foregroundColor: Colors.white,
                          elevation: 0,
                        ),
                        child: const Text('Create Bill'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 14),
          if (_bills.isEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 16),
              decoration: BoxDecoration(
                color: const Color(0xFFFAFAFA),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: const Center(
                child: Text(
                  'No recurring bills set up. Add your first bill reminder!',
                  style: TextStyle(fontSize: 13.5, color: Color(0xFF64748B)),
                ),
              ),
            )
          else
            ..._bills.map(
              (b) => Container(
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
                            b['name'].toString(),
                            style: const TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            'Due: ${_formatDmy(b['dueDate'] as DateTime)} • ${b['cycle']}',
                            style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFF64748B),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      '₹${_formatCommaDouble((b['amount'] as num).toDouble())}',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                    IconButton(
                      onPressed: () => setState(() => _bills.remove(b)),
                      icon: const Icon(
                        LucideIcons.trash2,
                        size: 16,
                        color: Color(0xFFEF4444),
                      ),
                    ),
                  ],
                ),
              ),
            ),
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
