import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/localization/l10n_ext.dart';
import '../../../core/navigation/navigation_provider.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/network/token_service.dart';
import '../../../core/theme/app_colors.dart';
import '../../navigation/shell_layout.dart';
import '../providers/finance_provider.dart';
import '../repositories/finance_repository.dart';

class AccountingPage extends ConsumerStatefulWidget {
  const AccountingPage({super.key});

  @override
  ConsumerState<AccountingPage> createState() => _AccountingPageState();
}

class _AccountingPageState extends ConsumerState<AccountingPage> {
  double _monthlyBudgetLimit = 0.0;
  String? _budgetStatusMessage;
  bool _isEditingBudget = false;
  bool _savingBudget = false;
  final TextEditingController _budgetInlineController = TextEditingController();
  final double _estimatedTaxDue = 0.0;
  final double _totalTaxPaid = 0.0;

  // Loan Map (no backend endpoint in contract; kept interactive in UI)
  final List<Map<String, dynamic>> _loans = [];
  bool _useSnowball = true;
  final TextEditingController _extraRepaymentController =
      TextEditingController();

  // Bills & Reminders inline form & local cache
  bool _showAddBillForm = false;
  final TextEditingController _billNameController = TextEditingController();
  final TextEditingController _billAmountController = TextEditingController();
  DateTime? _billDueDate;
  String _billRepeatCycle = 'Monthly';
  String? _loadedBillsAccountKey;
  List<Map<String, dynamic>> _cachedBills = [];

  Future<void> _ensureBillsLoaded(String accountKey) async {
    final clean = accountKey.trim().toLowerCase();
    if (clean.isEmpty || _loadedBillsAccountKey == clean) return;
    _loadedBillsAccountKey = clean;
    final loaded = await TokenService.getCachedBills(clean);
    final serverLimit = await ref
        .read(financeRepositoryProvider)
        .fetchMonthlyBudgetLimit(accountKey: clean);
    if (!mounted || _loadedBillsAccountKey != clean) return;
    setState(() {
      _cachedBills = loaded;
      if (serverLimit != null && serverLimit >= 0) {
        _monthlyBudgetLimit = serverLimit;
      }
    });
  }

  Future<void> _saveCachedBills(
    String accountKey,
    List<Map<String, dynamic>> next,
  ) async {
    final clean = accountKey.trim().toLowerCase();
    setState(() => _cachedBills = next);
    await TokenService.saveCachedBills(clean, next);
  }

  List<Map<String, dynamic>> _mergedBills(
    List<Map<String, dynamic>> apiBills,
  ) {
    final byId = <String, Map<String, dynamic>>{};
    for (final b in apiBills) {
      final id = (b['id'] ?? '').toString();
      if (id.isNotEmpty) byId[id] = Map<String, dynamic>.from(b);
    }
    for (final b in _cachedBills) {
      final id = (b['id'] ?? '').toString();
      if (id.isNotEmpty) byId[id] = Map<String, dynamic>.from(b);
    }
    return byId.values.toList();
  }

  DateTime? _parseBillDate(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return null;
    return DateTime.tryParse(trimmed);
  }

  bool _isBillOverdue(Map<String, dynamic> bill) {
    final status = (bill['status'] ?? 'pending').toString().toLowerCase();
    if (status == 'paid') return false;
    final dt = _parseBillDate((bill['due_date'] ?? '').toString());
    if (dt == null) return false;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final dueDay = DateTime(dt.year, dt.month, dt.day);
    return dueDay.isBefore(today);
  }

  String _formatBillDate(String raw) {
    final dt = _parseBillDate(raw);
    if (dt == null) return raw.isEmpty ? '-' : raw;
    const months = [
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
    return '${dt.day.toString().padLeft(2, '0')} ${months[dt.month - 1]} ${dt.year}';
  }

  // Settings
  String _currency = 'INR';
  String _fiscalYearStart = '04';
  String _selectedMobileTab = 'Overview';

  final ScrollController _scrollController = ScrollController();
  final GlobalKey _portfolioSectionKey = GlobalKey();

  String _formatINR(double value) {
    final isNeg = value < 0;
    final rounded = value.abs().round();
    final str = rounded.toString();
    if (str.length <= 3) return '${isNeg ? '-' : ''}₹$str';
    final lastThree = str.substring(str.length - 3);
    final rest = str.substring(0, str.length - 3);
    final formattedRest = rest.replaceAllMapped(
      RegExp(r'(\d)(?=(\d{2})+$)'),
      (m) => '${m[1]},',
    );
    return '${isNeg ? '-' : ''}₹$formattedRest,$lastThree';
  }

  @override
  void dispose() {
    _budgetInlineController.dispose();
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
            sum +
            _numVal(
              a['current_value'] ??
                  a['currentValue'] ??
                  a['amount_invested'] ??
                  a['amount'],
            ),
      );

  double _costBasis(List<Map<String, dynamic>> investments) =>
      investments.fold<double>(
        0.0,
        (sum, a) =>
            sum +
            _numVal(
              a['amount_invested'] ??
                  a['invested_amount'] ??
                  a['investedAmount'] ??
                  a['amount'],
            ),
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

  AppLocalizations? get _l10n =>
      Localizations.of<AppLocalizations>(context, AppLocalizations);

  String _localizedAssetType(String raw) {
    final l = _l10n;
    if (l == null) return raw;
    switch (raw) {
      case 'Mutual Fund':
        return l.acctAssetMutualFund;
      case 'Stocks':
        return l.acctAssetStocks;
      case 'ETF':
        return l.acctAssetEtf;
      case 'Bonds':
        return l.acctAssetBonds;
      case 'Gold':
        return l.acctAssetGold;
      case 'Real Estate':
        return l.acctAssetRealEstate;
      default:
        return raw;
    }
  }

  String _localizedPropType(String raw) {
    final l = _l10n;
    if (l == null) return raw;
    switch (raw) {
      case 'Residential':
        return l.acctPropResidential;
      case 'Commercial':
        return l.acctPropCommercial;
      case 'Land':
        return l.acctPropLand;
      default:
        return raw;
    }
  }

  String _localizedLoanType(String raw) {
    final l = _l10n;
    if (l == null) return raw;
    switch (raw) {
      case 'Personal Loan':
        return l.acctLoanPersonal;
      case 'Home Loan':
        return l.acctLoanHome;
      case 'Vehicle Loan':
        return l.acctLoanVehicle;
      case 'Education Loan':
        return l.acctLoanEducation;
      case 'Business Loan':
        return l.acctLoanBusiness;
      case 'Credit Card':
        return l.acctLoanCreditCard;
      case 'Other':
        return l.incomeCatOther;
      default:
        return raw;
    }
  }

  String _localizedRepeatCycle(String raw) {
    final l = _l10n;
    if (l == null) return raw;
    switch (raw) {
      case 'Daily':
        return l.incomeScheduleDaily;
      case 'Weekly':
        return l.incomeScheduleWeekly;
      case 'Monthly':
        return l.incomeScheduleMonthly;
      case 'Quarterly':
        return l.incomeScheduleQuarterly;
      case 'Yearly':
        return l.incomeScheduleYearly;
      case 'One-time':
        return l.incomeScheduleOneTime;
      default:
        return raw;
    }
  }

  String _localizedMobileTab(String raw) {
    final l = _l10n;
    if (l == null) return raw;
    switch (raw) {
      case 'Overview':
        return l.acctMobileTabOverview;
      case 'Budget & Goals':
        return l.acctMobileTabBudgetGoals;
      case 'Loans & Debt':
        return l.acctMobileTabLoansDebt;
      case 'Bills & Taxes':
        return l.acctMobileTabBillsTaxes;
      default:
        return raw;
    }
  }

  String _errText(Object e) => e is ApiException
      ? e.message
      : (_l10n?.acctRequestFailed ?? 'Request failed. Please try again.');

  // ---------------------------------------------------------------------------
  // Dialogs wired to real APIs
  // ---------------------------------------------------------------------------

  void _startInlineBudgetEdit() {
    _budgetInlineController.text = _monthlyBudgetLimit == 0
        ? '0'
        : _monthlyBudgetLimit.toStringAsFixed(0);
    setState(() {
      _isEditingBudget = true;
      _budgetStatusMessage = null;
    });
  }

  Future<void> _saveInlineBudget() async {
    if (_savingBudget) return;
    final parsed = double.tryParse(_budgetInlineController.text.trim());
    if (parsed == null || parsed < 0) {
      _showFeedback(
        _l10n?.acctInvalidBudgetError ?? 'Enter a valid monthly budget amount.',
      );
      return;
    }
    final accountKey = (ref.read(financeAccountKeyProvider) ?? '').trim();
    setState(() => _savingBudget = true);
    try {
      await ref
          .read(financeRepositoryProvider)
          .updateMonthlyBudgetLimit(
            accountKey: accountKey,
            monthlyBudgetLimit: parsed,
            currency: _currency,
            fiscalYearStart: _fiscalYearStart,
          );
      if (!mounted) return;
      final updatedMsg =
          _l10n?.acctMonthlyBudgetUpdated ?? 'Monthly budget updated.';
      setState(() {
        _monthlyBudgetLimit = parsed;
        _isEditingBudget = false;
        _savingBudget = false;
        _budgetStatusMessage = updatedMsg;
      });
      _showFeedback(updatedMsg);
    } catch (e) {
      if (!mounted) return;
      setState(() => _savingBudget = false);
      _showFeedback(e.toString().replaceFirst('Exception: ', ''));
    }
  }

  void _showEditBudgetDialog() {
    final controller = TextEditingController(
      text: _monthlyBudgetLimit == 0
          ? ''
          : _monthlyBudgetLimit.toStringAsFixed(0),
    );
    var saving = false;
    String? err;
    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Text(
            _l10n?.acctSetMonthlyBudgetLimit ?? 'Set Monthly Budget Limit',
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: controller,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  prefixText: '₹ ',
                  labelText: _l10n?.acctMonthlyLimitLabel ?? 'Monthly Limit',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              if (err != null) ...[
                const SizedBox(height: 8),
                Text(
                  err!,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFFDC2626),
                  ),
                ),
              ],
            ],
          ),
          actions: [
            TextButton(
              onPressed: saving ? null : () => Navigator.pop(ctx),
              child: Text(_l10n?.actionCancel ?? 'Cancel'),
            ),
            ElevatedButton(
              onPressed: saving
                  ? null
                  : () async {
                      final parsed = double.tryParse(controller.text.trim());
                      if (parsed == null || parsed < 0) {
                        setModalState(
                          () => err =
                              _l10n?.acctInvalidBudgetError ??
                              'Enter a valid monthly budget amount.',
                        );
                        return;
                      }
                      final accountKey =
                          (ref.read(financeAccountKeyProvider) ?? '').trim();
                      setModalState(() {
                        saving = true;
                        err = null;
                      });
                      try {
                        await ref
                            .read(financeRepositoryProvider)
                            .updateMonthlyBudgetLimit(
                              accountKey: accountKey,
                              monthlyBudgetLimit: parsed,
                              currency: _currency,
                              fiscalYearStart: _fiscalYearStart,
                            );
                        if (!mounted) return;
                        final updatedMsg =
                            _l10n?.acctMonthlyBudgetUpdated ??
                            'Monthly budget updated.';
                        setState(() {
                          _monthlyBudgetLimit = parsed;
                          _budgetStatusMessage = updatedMsg;
                        });
                        if (ctx.mounted) Navigator.pop(ctx);
                        _showFeedback(updatedMsg);
                      } catch (e) {
                        setModalState(() {
                          saving = false;
                          err = e.toString().replaceFirst('Exception: ', '');
                        });
                      }
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF14532D),
                foregroundColor: Colors.white,
              ),
              child: saving
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : Text(_l10n?.incomeActionSave ?? 'Save'),
            ),
          ],
        ),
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
          title: Text(
            _l10n?.acctFinanceSettings ?? 'Finance Settings',
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<String>(
                initialValue: selectedCurrency,
                decoration: _modalInputDecoration(
                  label: _l10n?.acctCurrency ?? 'Currency',
                ),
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
                decoration: _modalInputDecoration(
                  label: _l10n?.acctFiscalYearStart ?? 'Fiscal Year Start',
                ),
                items: [
                  DropdownMenuItem(
                    value: '01',
                    child: Text(_l10n?.acctMonthJan01 ?? 'January (01)'),
                  ),
                  DropdownMenuItem(
                    value: '04',
                    child: Text(_l10n?.acctMonthApr04 ?? 'April (04)'),
                  ),
                  DropdownMenuItem(
                    value: '07',
                    child: Text(_l10n?.acctMonthJul07 ?? 'July (07)'),
                  ),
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
              child: Text(_l10n?.actionCancel ?? 'Cancel'),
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
                        _showFeedback(
                          _l10n?.acctFinanceSettingsUpdated ??
                              'Finance settings updated.',
                        );
                      } catch (e) {
                        setModalState(() => saving = false);
                        _showFeedback(_errText(e), isError: true);
                      }
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF14532D),
                foregroundColor: Colors.white,
              ),
              child: Text(
                saving
                    ? (_l10n?.actionSaving ?? 'Saving...')
                    : (_l10n?.incomeActionSave ?? 'Save'),
              ),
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
          title: Text(
            _l10n?.acctAddSegregationGoal ?? 'Add Segregation Goal',
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: _modalInputDecoration(
                  label: _l10n?.acctGoalNameRequired ?? 'Goal Name *',
                  hint: _l10n?.acctHintGoalName ?? 'e.g. Emergency Fund',
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: targetController,
                keyboardType: TextInputType.number,
                decoration: _modalInputDecoration(
                  label:
                      _l10n?.acctTargetAmountRequired ?? 'Target Amount (₹) *',
                ),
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
              child: Text(_l10n?.actionCancel ?? 'Cancel'),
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
                          _l10n?.acctInvalidGoalError ??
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
                        _showFeedback(
                          _l10n?.acctGoalCreated(name) ??
                              'Goal "$name" created.',
                        );
                      } catch (e) {
                        setModalState(() => saving = false);
                        _showFeedback(_errText(e), isError: true);
                      }
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF4F46E5),
                foregroundColor: Colors.white,
              ),
              child: Text(
                saving
                    ? (_l10n?.actionSaving ?? 'Saving...')
                    : (_l10n?.acctAddGoal ?? 'Add Goal'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddAssetDialog(String accountKey, FinanceRepository repo) {
    final nameController = TextEditingController();
    final amountController = TextEditingController();
    final currentValueController = TextEditingController();
    final notesController = TextEditingController();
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
                      Expanded(
                        child: Text(
                          _l10n?.acctAddAssetToPortfolio ??
                              'Add Asset to Portfolio',
                          style: const TextStyle(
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
                      label: _l10n?.acctAssetNameRequired ?? 'ASSET NAME *',
                      hint: _l10n?.acctHintAssetName ?? 'e.g. Nifty 50 Index',
                    ),
                  ),
                  const SizedBox(height: 14),
                  DropdownButtonFormField<String>(
                    initialValue: type,
                    decoration: _modalInputDecoration(
                      label: _l10n?.acctAssetTypeUpper ?? 'ASSET TYPE',
                    ),
                    items: const [
                      'Mutual Fund',
                      'Stocks',
                      'ETF',
                      'Bonds',
                      'Gold',
                      'Real Estate',
                    ]
                        .map(
                          (c) => DropdownMenuItem(
                            value: c,
                            child: Text(_localizedAssetType(c)),
                          ),
                        )
                        .toList(),
                    onChanged: saving
                        ? null
                        : (v) {
                            if (v != null) setModalState(() => type = v);
                          },
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: amountController,
                          keyboardType: TextInputType.number,
                          decoration: _modalInputDecoration(
                            label:
                                _l10n?.acctAmountInvestedRequired ??
                                'AMOUNT INVESTED (₹) *',
                            hint: '5000',
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: currentValueController,
                          keyboardType: TextInputType.number,
                          decoration: _modalInputDecoration(
                            label:
                                _l10n?.acctCurrentValueLabel ??
                                'CURRENT VALUE (₹)',
                            hint: '6000',
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  _labeledField(
                    _l10n?.acctPurchaseDateUpper ?? 'PURCHASE DATE',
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
                  const SizedBox(height: 14),
                  TextField(
                    controller: notesController,
                    decoration: _modalInputDecoration(
                      label: _l10n?.acctNotesOptionalUpper ?? 'NOTES (OPTIONAL)',
                      hint: _l10n?.acctHintLongTermSip ?? 'e.g. Long-term SIP',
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
                              final currentVal = double.tryParse(
                                currentValueController.text.trim(),
                              );
                              if (name.isEmpty || amount <= 0) {
                                _showFeedback(
                                  _l10n?.acctInvalidAssetError ??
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
                                  currentValue: currentVal,
                                  date: purchaseDate,
                                  notes: notesController.text.trim(),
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
                        saving
                            ? (_l10n?.actionSaving ?? 'Saving...')
                            : (_l10n?.acctConfirmAssetAddition ??
                                  'Confirm Asset Addition'),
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
          title: Text(
            _l10n?.acctAddSalaryRecord ?? 'Add Salary Record',
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: employerCtrl,
                  decoration: _modalInputDecoration(
                    label: _l10n?.acctEmployerRequired ?? 'Employer *',
                    hint: _l10n?.acctHintEmployer ?? 'e.g. Tech Corp',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: amountCtrl,
                  keyboardType: TextInputType.number,
                  decoration: _modalInputDecoration(
                    label: _l10n?.incomeFieldAmountRequired ?? 'Amount (₹) *',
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
                  decoration: _modalInputDecoration(
                    label: _l10n?.incomeFieldNotes ?? 'Notes',
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: saving ? null : () => Navigator.pop(ctx),
              child: Text(_l10n?.actionCancel ?? 'Cancel'),
            ),
            ElevatedButton(
              onPressed: saving
                  ? null
                  : () async {
                      final employer = employerCtrl.text.trim();
                      final amt = double.tryParse(amountCtrl.text.trim()) ?? 0;
                      if (employer.isEmpty || amt <= 0) {
                        _showFeedback(
                          _l10n?.acctInvalidSalaryError ??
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
                        _showFeedback(
                          _l10n?.acctSalarySaved ?? 'Salary record saved.',
                        );
                      } catch (e) {
                        setModalState(() => saving = false);
                        _showFeedback(_errText(e), isError: true);
                      }
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF14532D),
                foregroundColor: Colors.white,
              ),
              child: Text(
                saving
                    ? (_l10n?.actionSaving ?? 'Saving...')
                    : (_l10n?.acctSaveSalary ?? 'Save Salary'),
              ),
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
          title: Text(
            _l10n?.acctRecordPensionContribution ??
                'Record Pension Contribution',
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: fundCtrl,
                decoration: _modalInputDecoration(
                  label: _l10n?.acctFundNameRequired ?? 'Fund Name *',
                  hint: _l10n?.acctHintFundName ?? 'e.g. NPS',
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: amountCtrl,
                keyboardType: TextInputType.number,
                decoration: _modalInputDecoration(
                  label: _l10n?.incomeFieldAmountRequired ?? 'Amount (₹) *',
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
              child: Text(_l10n?.actionCancel ?? 'Cancel'),
            ),
            ElevatedButton(
              onPressed: saving
                  ? null
                  : () async {
                      final fund = fundCtrl.text.trim();
                      final amt = double.tryParse(amountCtrl.text.trim()) ?? 0;
                      if (fund.isEmpty || amt <= 0) {
                        _showFeedback(
                          _l10n?.acctInvalidPensionError ??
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
                        _showFeedback(
                          _l10n?.acctPensionSaved ??
                              'Pension contribution saved.',
                        );
                      } catch (e) {
                        setModalState(() => saving = false);
                        _showFeedback(_errText(e), isError: true);
                      }
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF14532D),
                foregroundColor: Colors.white,
              ),
              child: Text(
                saving
                    ? (_l10n?.actionSaving ?? 'Saving...')
                    : (_l10n?.acctSavePension ?? 'Save Pension'),
              ),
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
          title: Text(
            _l10n?.acctAddProperty ?? 'Add Property',
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameCtrl,
                  decoration: _modalInputDecoration(
                    label: _l10n?.acctPropertyNameRequired ?? 'Property Name *',
                    hint: _l10n?.acctHintPropertyName ?? 'e.g. 2BHK Flat',
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: propType,
                  decoration: _modalInputDecoration(
                    label: _l10n?.acctTypeLabel ?? 'Type',
                  ),
                  items: const ['Residential', 'Commercial', 'Land']
                      .map(
                        (t) => DropdownMenuItem(
                          value: t,
                          child: Text(_localizedPropType(t)),
                        ),
                      )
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
                    label:
                        _l10n?.acctPropertyValueRequired ??
                        'Property Value (₹) *',
                    hint: '4500000',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: rentCtrl,
                  keyboardType: TextInputType.number,
                  decoration: _modalInputDecoration(
                    label:
                        _l10n?.acctMonthlyRentRequired ?? 'Monthly Rent (₹) *',
                    hint: '18000',
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: saving ? null : () => Navigator.pop(ctx),
              child: Text(_l10n?.actionCancel ?? 'Cancel'),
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
                          _l10n?.acctInvalidPropertyError ??
                              'Enter property name and value.',
                          isError: true,
                        );
                        return;
                      }
                      setModalState(() => saving = false);
                      if (ctx.mounted) Navigator.pop(ctx);
                      _showFeedback(
                        _l10n?.acctPropertyApiUnavailable ??
                            'Property API is currently unavailable.',
                        isError: true,
                      );
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF14532D),
                foregroundColor: Colors.white,
              ),
              child: Text(
                saving
                    ? (_l10n?.actionSaving ?? 'Saving...')
                    : (_l10n?.acctSaveProperty ?? 'Save Property'),
              ),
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
            '${_l10n?.acctRecordRent ?? 'Record Rent'} (${property['name']})',
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: amountCtrl,
                keyboardType: TextInputType.number,
                decoration: _modalInputDecoration(
                  label: _l10n?.incomeFieldAmountRequired ?? 'Amount (₹) *',
                ),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: rentType,
                decoration: _modalInputDecoration(
                  label: _l10n?.acctTypeLabel ?? 'Type',
                ),
                items: [
                  DropdownMenuItem(
                    value: 'received',
                    child: Text(_l10n?.acctRentReceived ?? 'Received'),
                  ),
                  DropdownMenuItem(
                    value: 'paid',
                    child: Text(_l10n?.acctRentPaid ?? 'Paid'),
                  ),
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
              child: Text(_l10n?.actionCancel ?? 'Cancel'),
            ),
            ElevatedButton(
              onPressed: saving
                  ? null
                  : () async {
                      final amt = double.tryParse(amountCtrl.text.trim()) ?? 0;
                      if (amt <= 0) {
                        _showFeedback(
                          _l10n?.acctInvalidAmountError ??
                              'Enter a valid amount.',
                          isError: true,
                        );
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
                        _showFeedback(
                          _l10n?.acctRentRecorded ?? 'Rent recorded.',
                        );
                      } catch (e) {
                        setModalState(() => saving = false);
                        _showFeedback(_errText(e), isError: true);
                      }
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF14532D),
                foregroundColor: Colors.white,
              ),
              child: Text(
                saving
                    ? (_l10n?.actionSaving ?? 'Saving...')
                    : (_l10n?.acctSaveRent ?? 'Save Rent'),
              ),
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
              _l10n?.acctLoanNameUpper ?? 'LOAN NAME',
              TextField(controller: nameCtrl, decoration: cleanFieldDeco()),
            ),
            _labeledField(
              _l10n?.acctLoanTypeUpper ?? 'LOAN TYPE',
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
                    .map(
                      (t) => DropdownMenuItem(
                        value: t,
                        child: Text(_localizedLoanType(t)),
                      ),
                    )
                    .toList(),
                onChanged: (v) {
                  if (v != null) setModalState(() => loanType = v);
                },
              ),
            ),
            _labeledField(
              _l10n?.acctLenderNameUpper ?? 'LENDER NAME',
              TextField(controller: lenderCtrl, decoration: cleanFieldDeco()),
            ),
            _labeledField(
              _l10n?.acctOriginalLoanAmountUpper ?? 'ORIGINAL LOAN AMOUNT',
              TextField(
                controller: originalAmtCtrl,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: cleanFieldDeco(),
              ),
            ),
            _labeledField(
              _l10n?.acctOutstandingPrincipalUpper ??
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
              _l10n?.acctAnnualInterestRateUpper ?? 'ANNUAL INTEREST RATE (%)',
              TextField(
                controller: rateCtrl,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: cleanFieldDeco(),
              ),
            ),
            _labeledField(
              _l10n?.acctMonthlyEmiUpper ?? 'MONTHLY EMI',
              TextField(
                controller: emiCtrl,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: cleanFieldDeco(),
              ),
            ),
            _labeledField(
              _l10n?.acctRemainingTenureUpper ?? 'REMAINING TENURE (MONTHS)',
              TextField(
                controller: tenureCtrl,
                keyboardType: TextInputType.number,
                decoration: cleanFieldDeco(),
              ),
            ),
            _labeledField(
              _l10n?.acctLoanStartDateUpper ?? 'LOAN START DATE',
              _datePickerTile(
                date: startDate,
                onPick: () => pickDate(isStart: true),
              ),
            ),
            _labeledField(
              _l10n?.acctNextEmiDueDateUpper ?? 'NEXT EMI DUE DATE',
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
                            Expanded(
                              child: Text(
                                _l10n?.acctAddLoan ?? 'Add Loan',
                                style: const TextStyle(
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
                                  Text(
                                    _l10n?.acctEnableEmiReminders ??
                                        'Enable EMI reminders',
                                    style: const TextStyle(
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
                                  Text(
                                    _l10n?.acctRemindMe ?? 'Remind me',
                                    style: const TextStyle(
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
                                                child: Text(
                                                  _l10n?.acctDaysBefore(d) ??
                                                      '$d days before',
                                                ),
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
                          _l10n?.acctNotesOptionalUpper ?? 'NOTES (OPTIONAL)',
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
                              child: Text(
                                _l10n?.actionCancel ?? 'Cancel',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                ),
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
                                    _l10n?.acctInvalidLoanError ??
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
                                _showFeedback(
                                  _l10n?.acctLoanSaved(name) ??
                                      'Loan "$name" saved.',
                                );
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
                              child: Text(
                                _l10n?.acctSaveLoan ?? 'Save Loan',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                ),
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
      return Scaffold(
        backgroundColor: AppColors.of(context).isDark
            ? AppColors.of(context).background
            : const Color(0xFFF8FAF9),
        body: Center(
          child: Text(
            _l10n?.acctSelectAccountBody ?? 'Select an account to view Finance.',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: AppColors.of(context).primaryText,
            ),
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

    if (isMobile) {
      return _buildMobileFintechPage(
        context: context,
        accountKey: accountKey,
        state: state,
        notifier: notifier,
        repo: repo,
        marketVal: marketVal,
        costVal: costVal,
        goalSaved: goalSaved,
        netWorth: netWorth,
      );
    }

    final theme = AppColors.of(context);
    return Scaffold(
      backgroundColor: theme.isDark
          ? theme.background
          : const Color(0xFFF8FAF9),
      body: RefreshIndicator(
        notificationPredicate: (_) => false,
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
                        child: Text(_l10n?.actionRetry ?? 'Retry'),
                      ),
                    ],
                  ),
                ),
              ],
              SizedBox(height: isMobile ? 12 : 20),
              _buildTop4Kpis(
                width,
                state.totalIncome,
                state.totalExpenses,
                netWorth,
              ),
              SizedBox(height: isMobile ? 12 : 16),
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
      label: Text(
        _l10n?.acctTaxDeductions ?? 'Tax & Deductions',
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: Color(0xFFDC2626),
        ),
      ),
      style: OutlinedButton.styleFrom(
        backgroundColor: const Color(0xFFFEF2F2),
        side: const BorderSide(color: Color(0xFFFECACA)),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );

    if (isMobile) {
      return SizedBox(width: double.infinity, child: taxButton);
    }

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
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _l10n?.acctTitle ?? 'Finance',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: AppColors.of(context).isDark
                      ? AppColors.of(context).primaryText
                      : const Color(0xFF0F3F2B),
                  letterSpacing: -0.4,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                _l10n?.acctSubtitle ??
                    'Track your income, fixed costs, and daily spending in one place.',
                style: const TextStyle(fontSize: 13, color: Color(0xFF64748B)),
              ),
            ],
          ),
        ),
      ],
    );

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(child: titleSection),
        const SizedBox(width: 16),
        taxButton,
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
        _l10n?.acctTotalIncomeUpper ?? 'TOTAL INCOME',
        '₹${_formatCommaDouble(totalIncome)}',
        const Color(0xFFECFDF5),
        const Color(0xFFD1FAE5),
        const Color(0xFF16A34A),
      ),
      _kpiBox(
        _l10n?.acctTotalExpensesUpper ?? 'TOTAL EXPENSES',
        '₹${_formatCommaDouble(totalExpenses)}',
        const Color(0xFFFEFCE8),
        const Color(0xFFFEF08A),
        const Color(0xFFD97706),
      ),
      _kpiBox(
        _l10n?.acctMonthlySavingsUpper ?? 'MONTHLY SAVINGS',
        '${savings < 0 ? '-' : ''}₹${_formatCommaDouble(savings.abs())}',
        const Color(0xFFFEF2F2),
        const Color(0xFFFECACA),
        savings < 0 ? const Color(0xFFEF4444) : const Color(0xFF16A34A),
      ),
      _kpiBox(
        _l10n?.acctNetWorthUpper ?? 'NET WORTH',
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
      padding: EdgeInsets.zero,
      crossAxisCount: screenWidth >= 280 ? 2 : 1,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: screenWidth >= 540
          ? 2.5
          : (screenWidth >= 360 ? 1.85 : 1.6),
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
    final theme = AppColors.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: theme.isDark ? theme.cardSurface : bg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: theme.isDark ? theme.border : border),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
              color: theme.secondaryText,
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
    final theme = AppColors.of(context);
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
          color: theme.isDark ? theme.cardSurface : const Color(0xFFEEF2FF),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: theme.isDark ? theme.border : const Color(0xFFE0E7FF),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _l10n?.acctInvestmentPortfolioUpper ?? 'INVESTMENT PORTFOLIO',
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF4338CA),
                  ),
                ),
                const Icon(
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
                    Text(
                      _l10n?.acctAllTimePL ?? 'All-time P/L',
                      style: const TextStyle(
                        fontSize: 11,
                        color: Color(0xFF64748B),
                      ),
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
          color: theme.isDark ? theme.cardSurface : const Color(0xFFFEF2F2),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: theme.isDark ? theme.border : const Color(0xFFFECACA),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _l10n?.acctEstimatedTaxDueUpper ?? 'ESTIMATED TAX DUE',
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFFB91C1C),
                  ),
                ),
                const Icon(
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
                    Text(
                      _l10n?.acctTotalTaxPaid ?? 'Total Tax Paid',
                      style: const TextStyle(
                        fontSize: 11,
                        color: Color(0xFF64748B),
                      ),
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
    final theme = AppColors.of(context);
    final remaining = _monthlyBudgetLimit - totalExpenses;
    final exceeded = remaining < 0;
    final usagePct = _monthlyBudgetLimit > 0
        ? (totalExpenses / _monthlyBudgetLimit).clamp(0.0, 1.0)
        : 0.0;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.isDark ? theme.cardSurface : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: exceeded
              ? (theme.isDark ? theme.error : const Color(0xFFFECACA))
              : theme.border,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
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
              Expanded(
                child: Text(
                  _l10n?.acctBudgetPlanner ?? 'Budget Planner',
                  style: const TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w800,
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
                  Text(
                    _l10n?.acctMonthlyBudgetLimitUpper ??
                        'MONTHLY BUDGET LIMIT',
                    style: const TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF64748B),
                    ),
                  ),
                  const SizedBox(height: 4),
                  if (_isEditingBudget)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          '₹',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF0F172A),
                          ),
                        ),
                        const SizedBox(width: 6),
                        SizedBox(
                          width: 112,
                          height: 36,
                          child: TextField(
                            controller: _budgetInlineController,
                            autofocus: true,
                            enabled: !_savingBudget,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            onSubmitted: (_) => _saveInlineBudget(),
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF0F172A),
                            ),
                            decoration: InputDecoration(
                              isDense: true,
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 8,
                              ),
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: const BorderSide(
                                  color: Color(0xFF16A34A),
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: const BorderSide(
                                  color: Color(0xFF16A34A),
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: const BorderSide(
                                  color: Color(0xFF16A34A),
                                  width: 1.5,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        InkWell(
                          onTap: _savingBudget ? null : _saveInlineBudget,
                          borderRadius: BorderRadius.circular(8),
                          child: Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: const Color(0xFF10B981),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: _savingBudget
                                ? const Padding(
                                    padding: EdgeInsets.all(8),
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Colors.white,
                                    ),
                                  )
                                : const Icon(
                                    LucideIcons.check,
                                    size: 16,
                                    color: Colors.white,
                                  ),
                          ),
                        ),
                        const SizedBox(width: 4),
                        InkWell(
                          onTap: _savingBudget
                              ? null
                              : () => setState(() => _isEditingBudget = false),
                          borderRadius: BorderRadius.circular(8),
                          child: Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: const Color(0xFFEF4444),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(
                              LucideIcons.x,
                              size: 16,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    )
                  else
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
                          onPressed: _startInlineBudgetEdit,
                          icon: const Icon(LucideIcons.pencil, size: 14),
                        ),
                      ],
                    ),
                  if (_budgetStatusMessage != null && !_isEditingBudget)
                    Text(
                      _budgetStatusMessage!,
                      style: const TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF15803D),
                      ),
                    ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _l10n?.acctExpensesUpper ?? 'EXPENSES',
                    style: const TextStyle(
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
                  Text(
                    _l10n?.acctRemainingUpper ?? 'REMAINING',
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
      (_l10n?.acctGoalsCreated ?? 'Goals Created', '${goals.length}'),
      (
        _l10n?.acctTotalGoalValue ?? 'Total Goal Value',
        '₹${_formatCommaDouble(targetTotal)}',
      ),
      (
        _l10n?.acctTotalAmountSaved ?? 'Total Amount Saved',
        '₹${_formatCommaDouble(savedTotal)}',
      ),
      (
        _l10n?.acctRemainingAmount ?? 'Remaining Amount',
        '₹${_formatCommaDouble(remaining)}',
      ),
      (_l10n?.acctMonthlyContributionRequired ?? 'Monthly Contribution Required', '₹0'),
      (
        _l10n?.acctOverallProgressPct ?? 'Overall Progress (%)',
        '${progressPct.toStringAsFixed(0)}%',
      ),
    ];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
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
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _l10n?.acctSegregationGoals ?? 'Segregation Goals',
                      style: const TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      _l10n?.acctGoalsSubtitle ??
                          'Track your financial goals and overall savings progress.',
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
              ),
              OutlinedButton.icon(
                onPressed: () => _showAddGoalDialog(accountKey, repo),
                icon: const Icon(LucideIcons.plus, size: 15),
                label: Text(_l10n?.acctAddGoal ?? 'Add Goal'),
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
            padding: EdgeInsets.zero,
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
        mainAxisSize: MainAxisSize.min,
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
              Expanded(
                child: Text(
                  _l10n?.acctInvestmentPortfolio ?? 'Investment Portfolio',
                  style: const TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              ElevatedButton.icon(
                onPressed: () => _showAddAssetDialog(accountKey, repo),
                icon: const Icon(LucideIcons.plus, size: 15),
                label: Text(_l10n?.acctAddInvestment ?? 'Add Investment'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4F46E5),
                  foregroundColor: Colors.white,
                  elevation: 0,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _portfolioStatCard(
                    _l10n?.acctMarketValueUpper ?? 'MARKET VALUE',
                    '₹${_formatCommaDouble(marketVal)}',
                    '${pnlPct.toStringAsFixed(0)}% (₹${_formatCommaDouble(pnl)})',
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: _portfolioStatCard(
                    _l10n?.acctCostBasisUpper ?? 'COST BASIS',
                    '₹${_formatCommaDouble(costVal)}',
                    _l10n?.acctTotalPrincipalInvested ??
                        'Total Principal Invested',
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          if (investments.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Center(
                child: Text(
                  _l10n?.acctEmptyPortfolio ??
                      'Your portfolio is empty. Add your first asset!',
                  style: const TextStyle(color: Color(0xFF64748B)),
                ),
              ),
            )
          else
            ...investments.map((asset) {
              final id = asset['id']?.toString() ?? '';
              final amt = _numVal(
                asset['current_value'] ??
                    asset['amount_invested'] ??
                    asset['amount'],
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
                            _showFeedback(
                              _l10n?.acctInvestmentRemoved ??
                                  'Investment removed.',
                            );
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
        mainAxisSize: MainAxisSize.min,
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
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 10,
            runSpacing: 10,
            children: [
              Text(
                _l10n?.acctSalaryPensionRecords ?? 'Salary & Pension Records',
                style: const TextStyle(
                  fontSize: 15.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
              Wrap(
                spacing: 8,
                children: [
                  OutlinedButton.icon(
                    onPressed: () => _showAddSalaryDialog(accountKey, repo),
                    icon: const Icon(LucideIcons.plus, size: 14),
                    label: Text(_l10n?.acctAddSalary ?? 'Add Salary'),
                  ),
                  ElevatedButton.icon(
                    onPressed: () => _showAddPensionDialog(accountKey, repo),
                    icon: const Icon(LucideIcons.plus, size: 14),
                    label: Text(_l10n?.acctRecordPension ?? 'Record Pension'),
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
            Text(
              _l10n?.acctNoSalaryPension ??
                  'No salary or pension records found.',
              style: const TextStyle(color: Color(0xFF64748B)),
            )
          else ...[
            ...salaries.map(
              (s) => ListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                title: Text(
                  (s['employer'] ?? (_l10n?.acctSalary ?? 'Salary')).toString(),
                ),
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
                title: Text(
                  (p['fund_name'] ?? (_l10n?.acctPension ?? 'Pension'))
                      .toString(),
                ),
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
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  _l10n?.acctPropertyRentRecords ?? 'Property & Rent Records',
                  style: const TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              ElevatedButton.icon(
                onPressed: () => _showAddPropertyDialog(accountKey, repo),
                icon: const Icon(LucideIcons.plus, size: 14),
                label: Text(_l10n?.acctAddProperty ?? 'Add Property'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF14532D),
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (properties.isEmpty)
            Text(
              _l10n?.acctNoPropertyRecords ?? 'No property records found.',
              style: const TextStyle(color: Color(0xFF64748B)),
            )
          else
            ...properties.map(
              (prop) => ListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                title: Text(
                  (prop['name'] ?? (_l10n?.acctProperty ?? 'Property'))
                      .toString(),
                ),
                subtitle: Text(
                  '${prop['type'] ?? ''} • Value: ₹${_formatCommaDouble(_numVal(prop['value']))}',
                ),
                trailing: TextButton(
                  onPressed: () =>
                      _showRecordRentDialog(accountKey, repo, prop),
                  child: Text(_l10n?.acctRecordRent ?? 'Record Rent'),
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
        mainAxisSize: MainAxisSize.min,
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
                  Flexible(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _l10n?.acctLoanMap ?? 'Loan Map',
                          style: const TextStyle(
                            fontSize: 16.5,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF0F172A),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          _l10n?.acctLoanMapSubtitle ??
                              'Manage multiple loans, track outstanding balances and plan faster debt repayment.',
                          style: const TextStyle(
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
                label: Text(_l10n?.acctAddLoan ?? 'Add Loan'),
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
                      _l10n?.acctTotalOutstandingDebtUpper ??
                          'TOTAL OUTSTANDING DEBT',
                      '₹${_formatCommaDouble(_totalOutstandingDebt)}',
                      _l10n?.acctCurrentPrincipalDesc ??
                          'Current principal and settled charges',
                      LucideIcons.shieldCheck,
                    ),
                  ),
                  SizedBox(
                    width: cardW,
                    child: kpiCard(
                      _l10n?.acctTotalMonthlyEmiUpper ?? 'TOTAL MONTHLY EMI',
                      '₹${_formatCommaDouble(_totalMonthlyEmi)}',
                      _l10n?.acctActiveLoanMinPayments ??
                          'Active loan minimum payments',
                      LucideIcons.calendar,
                    ),
                  ),
                  SizedBox(
                    width: cardW,
                    child: kpiCard(
                      _l10n?.acctActiveLoansUpper ?? 'ACTIVE LOANS',
                      '${_loans.length}',
                      _l10n?.acctLoansNotSettled ?? 'Loans not fully settled',
                      LucideIcons.landmark,
                    ),
                  ),
                  SizedBox(
                    width: cardW,
                    child: kpiCard(
                      _l10n?.acctEstimatedDebtFreeDateUpper ??
                          'ESTIMATED DEBT-FREE DATE',
                      debtFreeLabel,
                      _l10n?.acctEstimateBasedOnPlan ??
                          'Estimate based on current plan',
                      LucideIcons.checkCircle2,
                    ),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 18),

          if (_loans.isNotEmpty) ...[
            Text(
              _l10n?.acctYourLoans ?? 'Your Loans',
              style: const TextStyle(
                fontSize: 14.5,
                fontWeight: FontWeight.w800,
                color: Color(0xFF0F172A),
              ),
            ),
            const SizedBox(height: 10),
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
                          tooltip:
                              _l10n?.acctRemoveLoanTooltip ?? 'Remove loan',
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
          ],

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
                Row(
                  children: [
                    const Icon(
                      LucideIcons.calendar,
                      size: 16,
                      color: Color(0xFF14532D),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      _l10n?.acctUpcomingEmiReminders ??
                          'Upcoming EMI Reminders',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                if (upcomingReminders.isEmpty)
                  Text(
                    _l10n?.acctNoUpcomingEmi ??
                        'No upcoming EMI dates are available.',
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: Color(0xFF64748B),
                    ),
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
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _l10n?.acctDebtPayoffPlanner ?? 'Debt Payoff Planner',
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF0F172A),
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          _l10n?.acctDebtPayoffDisclaimer ??
                              'Projected results are estimates using monthly reducing-balance interest.',
                          style: const TextStyle(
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
                          Text(
                            _l10n?.acctAdditionalMonthlyRepaymentUpper ??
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
                        label: Text(_l10n?.acctDebtSnowball ?? 'Debt Snowball'),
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
                        label: Text(
                          _l10n?.acctDebtAvalanche ?? 'Debt Avalanche',
                        ),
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
                            _l10n?.acctEstimatedRemainingInterestUpper ??
                                'ESTIMATED REMAINING INTEREST',
                            '₹${_formatCommaDouble(payoff.totalInterest)}',
                          ),
                        ),
                        SizedBox(
                          width: tileW,
                          child: plannerMetricTile(
                            _l10n?.acctEstimatedInterestSavingsUpper ??
                                'ESTIMATED INTEREST SAVINGS',
                            '₹${_formatCommaDouble(payoff.interestSavings)}',
                          ),
                        ),
                        SizedBox(
                          width: tileW,
                          child: plannerMetricTile(
                            _l10n?.acctEstimatedDebtFreeDateUpper ??
                                'ESTIMATED DEBT-FREE DATE',
                            debtFreeLabel,
                          ),
                        ),
                        SizedBox(
                          width: tileW,
                          child: plannerMetricTile(
                            _l10n?.acctEstimatedMonthsSavedUpper ??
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
                        Text(
                          _l10n?.acctRecommendedOrder ?? 'Recommended order',
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF0F172A),
                          ),
                        ),
                        const SizedBox(height: 6),
                        if (payoff.orderedLoans.isEmpty)
                          Text(
                            _l10n?.acctNoLoansToPrioritize ??
                                'No loans to prioritize.',
                            style: const TextStyle(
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
                        Text(
                          _l10n?.acctMonthlyPaymentAllocation ??
                              'Monthly payment allocation',
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF0F172A),
                          ),
                        ),
                        const SizedBox(height: 6),
                        if (payoff.orderedLoans.isEmpty)
                          Text(
                            _l10n?.acctNoPaymentsToAllocate ??
                                'No payments to allocate.',
                            style: const TextStyle(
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
        mainAxisSize: MainAxisSize.min,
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
              Expanded(
                child: Text(
                  _l10n?.acctBillsReminders ?? 'Bills & Reminders',
                  style: const TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              ElevatedButton.icon(
                onPressed: () =>
                    setState(() => _showAddBillForm = !_showAddBillForm),
                icon: const Icon(LucideIcons.plus, size: 15),
                label: Text(_l10n?.acctAddBill ?? 'Add Bill'),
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
                    decoration: _modalInputDecoration(
                      label: _l10n?.acctBillNameUpper ?? 'BILL NAME',
                    ),
                  ),
                ),
                SizedBox(
                  width: 150,
                  child: TextField(
                    controller: _billAmountController,
                    keyboardType: TextInputType.number,
                    decoration: _modalInputDecoration(
                      label: _l10n?.acctAmountUpper ?? 'AMOUNT',
                    ),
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
                    decoration: _modalInputDecoration(
                      label: _l10n?.acctCycleUpper ?? 'CYCLE',
                    ),
                    items: const [
                      'Monthly',
                      'Weekly',
                      'Quarterly',
                      'Yearly',
                      'One-time',
                    ]
                        .map(
                          (c) => DropdownMenuItem(
                            value: c,
                            child: Text(_localizedRepeatCycle(c)),
                          ),
                        )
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
                        _l10n?.acctInvalidBillError ??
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
                      _showFeedback(
                        _l10n?.acctBillCreated(name) ?? 'Bill "$name" created.',
                      );
                    } catch (e) {
                      _showFeedback(_errText(e), isError: true);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF14532D),
                    foregroundColor: Colors.white,
                  ),
                  child: Text(_l10n?.acctCreateBill ?? 'Create Bill'),
                ),
              ],
            ),
          ],
          const SizedBox(height: 14),
          if (bills.isEmpty)
            Text(
              _l10n?.acctNoRecurringBills ??
                  'No recurring bills set up. Add your first bill reminder!',
              style: const TextStyle(color: Color(0xFF64748B)),
            )
          else
            ...bills.map((b) {
              final id = b['id']?.toString() ?? '';
              return ListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                title: Text(
                  (b['name'] ??
                          b['title'] ??
                          (_l10n?.acctBillDefaultName ?? 'Bill'))
                      .toString(),
                ),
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
                            _showFeedback(
                              _l10n?.acctBillDeleted ?? 'Bill deleted.',
                            );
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

  // ---------------------------------------------------------------------------
  // Mobile Unified Fintech UI
  // ---------------------------------------------------------------------------

  static const Color _mPrimaryGreen = Color(0xFF14532D);
  static const Color _mAccentGreen = Color(0xFF16A34A);
  static const Color _mPageBg = Color(0xFFF8FAFC);
  static const Color _mBorder = Color(0xFFE5E7EB);
  static const Color _mInnerFill = Color(0xFFF3F4F6);
  static const Color _mTextPrimary = Color(0xFF111827);
  static const Color _mTextMuted = Color(0xFF6B7280);
  static const Color _mAlertBg = Color(0xFFFEF2F2);
  static const Color _mAlertBorder = Color(0xFFFECACA);
  static const Color _mAlertText = Color(0xFF991B1B);

  static const List<String> _mobileTabs = [
    'Overview',
    'Budget & Goals',
    'Loans & Debt',
    'Bills & Taxes',
  ];

  Widget _buildMobileFintechPage({
    required BuildContext context,
    required String accountKey,
    required FinanceState state,
    required FinanceNotifier notifier,
    required FinanceRepository repo,
    required double marketVal,
    required double costVal,
    required double goalSaved,
    required double netWorth,
  }) {
    final savings = state.totalIncome - state.totalExpenses;
    final showOverview = _selectedMobileTab == 'Overview';
    final showBudgetGoals =
        showOverview || _selectedMobileTab == 'Budget & Goals';
    final showInvestments = showOverview;
    final showLoans = showOverview || _selectedMobileTab == 'Loans & Debt';
    final showBills = showOverview || _selectedMobileTab == 'Bills & Taxes';

    final theme = AppColors.of(context);
    return Scaffold(
      backgroundColor: theme.isDark ? theme.background : _mPageBg,
      floatingActionButton: Padding(
        padding: EdgeInsets.only(
          bottom: mobileFloatingNavBarClearance(context),
        ),
        child: FloatingActionButton.extended(
          heroTag: 'accounts_tax_deductions_fab',
          onPressed: () => ref
              .read(navigationProvider.notifier)
              .setRoute(AppRoute.taxDeductions),
          backgroundColor: _mPrimaryGreen,
          foregroundColor: Colors.white,
          elevation: 4,
          icon: const Icon(Icons.verified_user_outlined, size: 18),
          label: Text(
            _l10n?.acctTaxDeductions ?? 'Tax & Deductions',
            style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700),
          ),
        ),
      ),
      body: RefreshIndicator(
        notificationPredicate: (_) => false,
        onRefresh: notifier.loadAll,
        color: _mPrimaryGreen,
        child: SingleChildScrollView(
          controller: _scrollController,
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.fromLTRB(
            14,
            14,
            14,
            84 + mobileFloatingNavBarClearance(context),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (state.errorMessage != null) ...[
                Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 9,
                  ),
                  decoration: BoxDecoration(
                    color: _mAlertBg,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: _mAlertBorder),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          state.errorMessage!,
                          style: const TextStyle(
                            fontSize: 11.5,
                            color: _mAlertText,
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: notifier.loadAll,
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: Text(
                          _l10n?.actionRetry ?? 'Retry',
                          style: const TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: _mAlertText,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              _buildMobileKpiGrid(
                income: state.totalIncome,
                expenses: state.totalExpenses,
                savings: savings,
                netWorth: netWorth,
              ),
              const SizedBox(height: 12),
              _buildMobileTabBar(),
              const SizedBox(height: 12),
              if (showBudgetGoals) ...[
                _buildMobileBudgetCard(state.totalExpenses),
                const SizedBox(height: 12),
              ],
              if (showInvestments) ...[
                _buildMobileInvestmentCard(
                  accountKey,
                  repo,
                  state.investments,
                  marketVal,
                  costVal,
                ),
                const SizedBox(height: 12),
              ],
              if (showBudgetGoals) ...[
                _buildMobileGoalsCard(accountKey, repo, state.goals),
                const SizedBox(height: 12),
              ],
              if (showLoans) ...[
                _buildMobileLoanCard(),
                const SizedBox(height: 12),
              ],
              if (showBills) ...[
                _buildMobileBillsCard(accountKey, repo, state.bills),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMobileKpiGrid({
    required double income,
    required double expenses,
    required double savings,
    required double netWorth,
  }) {
    final theme = AppColors.of(context);
    Color semanticColor(double val, {bool isExpense = false}) {
      if (val == 0) return theme.primaryText;
      if (isExpense) return theme.isDark ? theme.error : const Color(0xFFDC2626);
      return val > 0
          ? (theme.isDark ? theme.primaryGreen : _mAccentGreen)
          : (theme.isDark ? theme.error : const Color(0xFFDC2626));
    }

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _buildMobileKpiCard(
                label: _l10n?.acctTotalIncomeUpper ?? 'TOTAL INCOME',
                value: _formatINR(income),
                valueColor: semanticColor(income),
                icon: Icons.trending_up_rounded,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _buildMobileKpiCard(
                label: _l10n?.acctTotalExpensesUpper ?? 'TOTAL EXPENSES',
                value: _formatINR(expenses),
                valueColor: semanticColor(expenses, isExpense: true),
                icon: Icons.trending_down_rounded,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: _buildMobileKpiCard(
                label: _l10n?.acctMonthlySavingsUpper ?? 'MONTHLY SAVINGS',
                value: _formatINR(savings),
                valueColor: semanticColor(savings),
                icon: savings >= 0
                    ? Icons.savings_outlined
                    : Icons.warning_amber_rounded,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _buildMobileKpiCard(
                label: _l10n?.acctNetWorthUpper ?? 'NET WORTH',
                value: _formatINR(netWorth),
                valueColor: semanticColor(netWorth),
                icon: Icons.account_balance_wallet_outlined,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildMobileKpiCard({
    required String label,
    required String value,
    required Color valueColor,
    required IconData icon,
  }) {
    final theme = AppColors.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
      decoration: BoxDecoration(
        color: theme.isDark ? theme.cardSurface : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 9.5,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.4,
                    color: theme.secondaryText,
                  ),
                ),
              ),
              Icon(icon, size: 13, color: valueColor),
            ],
          ),
          const SizedBox(height: 6),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              style: TextStyle(
                fontSize: 16.5,
                fontWeight: FontWeight.w800,
                color: valueColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileTabBar() {
    return SizedBox(
      height: 32,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _mobileTabs.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (_, index) {
          final tab = _mobileTabs[index];
          final active = _selectedMobileTab == tab;
          final theme = AppColors.of(context);
          return InkWell(
            onTap: () => setState(() => _selectedMobileTab = tab),
            borderRadius: BorderRadius.circular(20),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 13),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: active
                    ? _mPrimaryGreen
                    : (theme.isDark ? theme.cardSurface : Colors.white),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: active ? _mPrimaryGreen : theme.border,
                ),
              ),
              child: Text(
                _localizedMobileTab(tab),
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: active ? Colors.white : theme.primaryText,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildMobileSectionCard({
    required IconData icon,
    required String title,
    Widget? titleBadge,
    required String actionLabel,
    required VoidCallback onAction,
    required Widget child,
  }) {
    final theme = AppColors.of(context);
    final green = theme.isDark ? theme.primaryGreen : _mPrimaryGreen;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: theme.isDark ? theme.cardSurface : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: green),
              const SizedBox(width: 7),
              Flexible(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: theme.primaryText,
                  ),
                ),
              ),
              if (titleBadge != null) ...[
                const SizedBox(width: 7),
                titleBadge,
              ],
              const Spacer(),
              const SizedBox(width: 8),
              InkWell(
                onTap: onAction,
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: theme.isDark ? theme.secondarySurface : Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: theme.border),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.add_rounded,
                        size: 13,
                        color: green,
                      ),
                      const SizedBox(width: 3),
                      Text(
                        actionLabel,
                        style: TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w600,
                          color: green,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }

  Widget _buildMobileBudgetCard(double totalExpenses) {
    final hasLimit = _monthlyBudgetLimit > 0;
    final ratio = hasLimit
        ? (totalExpenses / _monthlyBudgetLimit).clamp(0.0, 1.0)
        : 0.0;
    final pct = hasLimit
        ? ((totalExpenses / _monthlyBudgetLimit) * 100).round()
        : 0;
    final diff = _monthlyBudgetLimit - totalExpenses;
    final isOver = hasLimit && diff < 0;

    return _buildMobileSectionCard(
      icon: LucideIcons.target,
      title: _l10n?.acctBudgetPlanner ?? 'Budget Planner',
      actionLabel: _isEditingBudget
          ? (_l10n?.actionCancel ?? 'Cancel')
          : (_l10n?.acctEditLimit ?? 'Edit Limit'),
      onAction: _isEditingBudget
          ? () => setState(() => _isEditingBudget = false)
          : _startInlineBudgetEdit,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _l10n?.acctMonthlyBudgetLimitUpper ?? 'MONTHLY BUDGET LIMIT',
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: Color(0xFF64748B),
            ),
          ),
          const SizedBox(height: 4),
          if (_isEditingBudget)
            Row(
              children: [
                const Text(
                  '₹',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF0F172A),
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: SizedBox(
                    height: 36,
                    child: TextField(
                      controller: _budgetInlineController,
                      autofocus: true,
                      enabled: !_savingBudget,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      onSubmitted: (_) => _saveInlineBudget(),
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF0F172A),
                      ),
                      decoration: InputDecoration(
                        isDense: true,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 8,
                        ),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                            color: Color(0xFF16A34A),
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                            color: Color(0xFF16A34A),
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                            color: Color(0xFF16A34A),
                            width: 1.5,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                InkWell(
                  onTap: _savingBudget ? null : _saveInlineBudget,
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: const Color(0xFF10B981),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: _savingBudget
                        ? const Padding(
                            padding: EdgeInsets.all(8),
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Icon(
                            LucideIcons.check,
                            size: 16,
                            color: Colors.white,
                          ),
                  ),
                ),
                const SizedBox(width: 4),
                InkWell(
                  onTap: _savingBudget
                      ? null
                      : () => setState(() => _isEditingBudget = false),
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: const Color(0xFFEF4444),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      LucideIcons.x,
                      size: 16,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            )
          else
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '₹${_formatCommaDouble(_monthlyBudgetLimit)}',
                  style: const TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF0F172A),
                  ),
                ),
                IconButton(
                  onPressed: _startInlineBudgetEdit,
                  padding: const EdgeInsets.all(6),
                  constraints: const BoxConstraints(),
                  icon: const Icon(LucideIcons.pencil, size: 14),
                ),
              ],
            ),
          if (_budgetStatusMessage != null && !_isEditingBudget) ...[
            const SizedBox(height: 2),
            Text(
              _budgetStatusMessage!,
              style: const TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
                color: Color(0xFF15803D),
              ),
            ),
          ],
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _l10n?.acctExpensesUpper ?? 'EXPENSES',
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF64748B),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '₹${_formatCommaDouble(totalExpenses)}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _l10n?.acctRemainingUpper ?? 'REMAINING',
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF64748B),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${diff < 0 ? '-' : ''}₹${_formatCommaDouble(diff.abs())}',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: isOver
                            ? const Color(0xFFDC2626)
                            : const Color(0xFF10B981),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                _l10n?.acctUsage ?? 'Usage',
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF475569),
                ),
              ),
              Text(
                '$pct%',
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                  color: isOver ? const Color(0xFFDC2626) : _mTextPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(99),
            child: LinearProgressIndicator(
              value: ratio,
              minHeight: 6,
              backgroundColor: _mInnerFill,
              valueColor: AlwaysStoppedAnimation<Color>(
                isOver ? const Color(0xFFDC2626) : _mPrimaryGreen,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileInvestmentCard(
    String accountKey,
    FinanceRepository repo,
    List<Map<String, dynamic>> investments,
    double marketVal,
    double costVal,
  ) {
    final returnPct = costVal > 0
        ? (((marketVal - costVal) / costVal) * 100).round()
        : 0;

    return _buildMobileSectionCard(
      icon: LucideIcons.trendingUp,
      title: _l10n?.acctInvestmentPortfolio ?? 'Investment Portfolio',
      actionLabel: _l10n?.acctAddInvestment ?? 'Add Investment',
      onAction: () => _showAddAssetDialog(accountKey, repo),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 9,
                  ),
                  decoration: BoxDecoration(
                    color: _mInnerFill,
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _l10n?.acctMarketValue ?? 'Market Value',
                        style: const TextStyle(
                          fontSize: 10,
                          color: _mTextMuted,
                        ),
                      ),
                      const SizedBox(height: 2),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          '${_formatINR(marketVal)} ($returnPct%)',
                          style: const TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            color: _mTextPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 9,
                  ),
                  decoration: BoxDecoration(
                    color: _mInnerFill,
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _l10n?.acctCostBasis ?? 'Cost Basis',
                        style: const TextStyle(
                          fontSize: 10,
                          color: _mTextMuted,
                        ),
                      ),
                      const SizedBox(height: 2),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          _formatINR(costVal),
                          style: const TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            color: _mTextPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (investments.isEmpty)
            Text(
              _l10n?.acctNoHoldingsMobile ??
                  'No holdings recorded yet. Tap + Add Investment to start tracking.',
              style: const TextStyle(fontSize: 11, color: _mTextMuted),
            )
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: investments.length,
              separatorBuilder: (_, _) => const Divider(
                height: 14,
                color: _mBorder,
              ),
              itemBuilder: (_, index) {
                final a = investments[index];
                final id = (a['id'] ?? '').toString();
                final name = (a['name'] ?? 'Asset').toString();
                final assetType = (a['type'] ?? 'Investment').toString();
                final invested = _numVal(
                  a['amount_invested'] ??
                      a['invested_amount'] ??
                      a['amount'],
                );
                final current = _numVal(
                  a['current_value'] ??
                      a['currentValue'] ??
                      a['amount_invested'] ??
                      a['amount'],
                );
                return Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                              color: _mTextPrimary,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '$assetType • Invested ${_formatINR(invested)}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 10.5,
                              color: _mTextMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      _formatINR(current),
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: _mAccentGreen,
                      ),
                    ),
                    if (id.isNotEmpty) ...[
                      const SizedBox(width: 8),
                      InkWell(
                        onTap: () async {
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
                            _showFeedback('$name removed.');
                          } catch (e) {
                            _showFeedback(_errText(e), isError: true);
                          }
                        },
                        borderRadius: BorderRadius.circular(8),
                        child: Container(
                          padding: const EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFEF2F2),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: const Color(0xFFFECACA),
                            ),
                          ),
                          child: const Icon(
                            LucideIcons.trash2,
                            size: 13,
                            color: Color(0xFFDC2626),
                          ),
                        ),
                      ),
                    ],
                  ],
                );
              },
            ),
        ],
      ),
    );
  }

  Widget _buildMobileGoalsCard(
    String accountKey,
    FinanceRepository repo,
    List<Map<String, dynamic>> goals,
  ) {
    final totalTarget = _totalGoalValue(goals);
    final totalSaved = _totalGoalSaved(goals);
    final remaining = (totalTarget - totalSaved).clamp(0.0, double.infinity);
    final progress = totalTarget > 0
        ? (totalSaved / totalTarget).clamp(0.0, 1.0)
        : 0.0;
    final pct = (progress * 100).round();

    final firstGoalName = goals.isNotEmpty
        ? (goals.first['name'] ?? goals.first['title'] ?? 'Goal').toString()
        : null;
    final summaryLine = goals.isEmpty
        ? (_l10n?.acctNoGoalsMobile ??
              'No segregation goals yet. Tap + Add Goal to create a target.')
        : '$firstGoalName: ${_formatINR(totalSaved)} / ${_formatINR(totalTarget)} • $pct% complete';

    return _buildMobileSectionCard(
      icon: LucideIcons.target,
      title: _l10n?.acctSegregationGoals ?? 'Segregation Goals',
      actionLabel: _l10n?.acctAddGoal ?? 'Add Goal',
      onAction: () => _showAddGoalDialog(accountKey, repo),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            summaryLine,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              color: _mTextPrimary,
            ),
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(99),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 6,
              backgroundColor: _mInnerFill,
              valueColor: const AlwaysStoppedAnimation<Color>(_mAccentGreen),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: Text(
                  '${goals.length} Goal${goals.length == 1 ? '' : 's'}',
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: _mTextMuted,
                  ),
                ),
              ),
              Expanded(
                child: Text(
                  'Saved: ${_formatINR(totalSaved)}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: _mAccentGreen,
                  ),
                ),
              ),
              Expanded(
                child: Text(
                  _l10n?.acctRemainingPrefix(_formatINR(remaining)) ??
                      'Remaining: ${_formatINR(remaining)}',
                  textAlign: TextAlign.end,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: _mTextMuted,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMobileLoanCard() {
    final debt = _totalOutstandingDebt;
    final emi = _totalMonthlyEmi;
    final estMonths = (debt > 0 && emi > 0) ? (debt / emi).ceil() : 0;

    return _buildMobileSectionCard(
      icon: LucideIcons.landmark,
      title: _l10n?.acctLoanMapDebt ?? 'Loan Map & Debt',
      actionLabel: _l10n?.acctAddLoan ?? 'Add Loan',
      onAction: _showAddLoanDialog,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            decoration: BoxDecoration(
              color: _mInnerFill,
              borderRadius: BorderRadius.circular(9),
            ),
            child: Row(
              children: [
                Expanded(
                  child: _buildMobileMiniMetric(
                    _l10n?.acctOutstanding ?? 'Outstanding',
                    _formatINR(debt),
                  ),
                ),
                Expanded(
                  child: _buildMobileMiniMetric(
                    _l10n?.acctMonthlyEmi ?? 'Monthly EMI',
                    _formatINR(emi),
                  ),
                ),
                Expanded(
                  child: _buildMobileMiniMetric(
                    _l10n?.acctActive ?? 'Active',
                    '${_loans.length}',
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _loans.isEmpty
                ? (_l10n?.acctDebtFreeStatusEmpty ??
                      'Debt-free status • Add a loan to calculate payoff timeline.')
                : estMonths > 0
                    ? (_l10n?.acctEstimatedDebtFreeMonths(estMonths) ??
                          'Estimated debt-free in ~$estMonths month${estMonths == 1 ? '' : 's'}.')
                    : (_l10n?.acctLoansTrackedUnderPlan(
                            _useSnowball
                                ? (_l10n?.acctSnowball ?? 'Snowball')
                                : (_l10n?.acctAvalanche ?? 'Avalanche'),
                          ) ??
                          'Active loans tracked under ${_useSnowball ? 'Snowball' : 'Avalanche'} plan.'),
            style: const TextStyle(fontSize: 11, color: _mTextMuted),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileMiniMetric(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 9.5, color: _mTextMuted),
        ),
        const SizedBox(height: 2),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: _mTextPrimary,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMobileBillsCard(
    String accountKey,
    FinanceRepository repo,
    List<Map<String, dynamic>> apiBills,
  ) {
    _ensureBillsLoaded(accountKey);
    final bills = _mergedBills(apiBills);
    final overdueCount = bills.where(_isBillOverdue).length;

    return _buildMobileSectionCard(
      icon: LucideIcons.bell,
      title: _l10n?.acctBillsReminders ?? 'Bills & Reminders',
      titleBadge: overdueCount > 0
          ? Container(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
              decoration: BoxDecoration(
                color: const Color(0xFFFEE2E2),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFFFECACA)),
              ),
              child: Text(
                '$overdueCount ${_l10n?.acctStatusOverdue ?? 'Overdue'}',
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFFB91C1C),
                ),
              ),
            )
          : null,
      actionLabel: _l10n?.acctAddBill ?? 'Add Bill',
      onAction: () => _showMobileAddBillSheet(accountKey, repo, bills),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (overdueCount > 0) ...[
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
              decoration: BoxDecoration(
                color: const Color(0xFFFEF2F2),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: const Color(0xFFFECACA)),
              ),
              child: Row(
                children: [
                  const Icon(
                    LucideIcons.triangleAlert,
                    size: 14,
                    color: Color(0xFFB91C1C),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'You have $overdueCount outstanding overdue bill/payment(s) that require attention!',
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFFB91C1C),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
          ],
          if (bills.isEmpty)
            Text(
              _l10n?.acctNoRecurringBillsMobile ??
                  'No recurring bills set up. Tap + Add Bill to create a reminder.',
              style: const TextStyle(fontSize: 11.5, color: _mTextMuted),
            )
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: bills.length,
              separatorBuilder: (_, _) => const Divider(
                height: 18,
                color: _mBorder,
              ),
              itemBuilder: (_, index) {
                final b = bills[index];
                final id = b['id']?.toString() ?? '';
                final name = (b['name'] ?? b['title'] ?? 'Bill').toString();
                final dueRaw = (b['due_date'] ?? '').toString();
                final dueFormatted = _formatBillDate(dueRaw);
                final repeatRaw = (b['frequency'] ?? 'Monthly').toString();
                final repeatLabel = repeatRaw.isEmpty
                    ? 'Monthly'
                    : '${repeatRaw[0].toUpperCase()}${repeatRaw.substring(1)}';
                final paymentType = (b['type'] ?? 'send').toString().toLowerCase();
                final isToReceive = paymentType == 'receive';
                final status =
                    (b['status'] ?? 'pending').toString().toLowerCase();
                final isPaid = status == 'paid';
                final isOverdue = _isBillOverdue(b);
                final amount = _numVal(b['amount']);

                final statusBg = isPaid
                    ? const Color(0xFFDCFCE7)
                    : isOverdue
                        ? const Color(0xFFFEE2E2)
                        : const Color(0xFFFEF3C7);
                final statusFg = isPaid
                    ? const Color(0xFF14532D)
                    : isOverdue
                        ? const Color(0xFFB91C1C)
                        : const Color(0xFF92400E);
                final statusLabel = isPaid
                    ? (_l10n?.acctStatusPaid ?? 'Paid')
                    : isOverdue
                        ? (_l10n?.acctStatusOverdue ?? 'Overdue')
                        : (_l10n?.acctStatusPending ?? 'Pending');

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: _mTextPrimary,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          _formatINR(amount),
                          style: const TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w800,
                            color: _mTextPrimary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 7,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: isToReceive
                                ? const Color(0xFFDCFCE7)
                                : const Color(0xFFFEF2F2),
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(
                              color: isToReceive
                                  ? const Color(0xFFBBF7D0)
                                  : const Color(0xFFFECACA),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                isToReceive
                                    ? LucideIcons.arrowDownLeft
                                    : LucideIcons.arrowUpRight,
                                size: 11,
                                color: isToReceive
                                    ? const Color(0xFF15803D)
                                    : const Color(0xFFB91C1C),
                              ),
                              const SizedBox(width: 3),
                              Text(
                                isToReceive
                                    ? (_l10n?.acctToReceive ?? 'To Receive')
                                    : (_l10n?.acctToPay ?? 'To Pay'),
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  color: isToReceive
                                      ? const Color(0xFF15803D)
                                      : const Color(0xFFB91C1C),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              LucideIcons.calendar,
                              size: 11.5,
                              color: isOverdue
                                  ? const Color(0xFFDC2626)
                                  : _mTextMuted,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              dueFormatted,
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: isOverdue
                                    ? const Color(0xFFDC2626)
                                    : _mTextMuted,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              LucideIcons.repeat,
                              size: 11.5,
                              color: _mTextMuted,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              repeatLabel,
                              style: const TextStyle(
                                fontSize: 11,
                                color: _mTextMuted,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: statusBg,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (isPaid) ...[
                                const Icon(
                                  Icons.check_circle_outline_rounded,
                                  size: 11.5,
                                  color: Color(0xFF14532D),
                                ),
                                const SizedBox(width: 4),
                              ],
                              Text(
                                statusLabel,
                                style: TextStyle(
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w700,
                                  color: statusFg,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Spacer(),
                        InkWell(
                          onTap: () async {
                            final nextStatus = isPaid ? 'pending' : 'paid';
                            final next = bills.map((item) {
                              if (item['id']?.toString() == id) {
                                return {
                                  ...item,
                                  'status': nextStatus,
                                };
                              }
                              return item;
                            }).toList();
                            await _saveCachedBills(accountKey, next);
                          },
                          borderRadius: BorderRadius.circular(8),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: isPaid
                                  ? const Color(0xFFF0FDF4)
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: const Color(0xFF16A34A),
                              ),
                            ),
                            child: Text(
                              isPaid
                                  ? (_l10n?.acctPaidCheck ?? 'Paid ✓')
                                  : (_l10n?.acctMarkPaid ?? 'Mark Paid'),
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF16A34A),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        InkWell(
                          onTap: () async {
                            final next = bills
                                .where((item) => item['id']?.toString() != id)
                                .toList();
                            await _saveCachedBills(accountKey, next);
                            _showFeedback(
                              _l10n?.acctBillNamedDeleted(name) ??
                                  'Bill "$name" deleted.',
                            );
                          },
                          borderRadius: BorderRadius.circular(8),
                          child: Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFEF2F2),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: const Color(0xFFFECACA),
                              ),
                            ),
                            child: const Icon(
                              LucideIcons.trash2,
                              size: 14,
                              color: Color(0xFFDC2626),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),
        ],
      ),
    );
  }

  void _showMobileAddBillSheet(
    String accountKey,
    FinanceRepository repo,
    List<Map<String, dynamic>> currentBills,
  ) {
    final nameCtrl = TextEditingController();
    final amtCtrl = TextEditingController();
    DateTime dueDate = DateTime.now();
    String cycle = 'Monthly';
    String paymentType = 'send';
    bool saving = false;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => Padding(
          padding: EdgeInsets.fromLTRB(
            16,
            16,
            16,
            MediaQuery.of(ctx).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                _l10n?.acctAddBillReminder ?? 'Add Bill Reminder',
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: _mTextPrimary,
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: nameCtrl,
                decoration: _modalInputDecoration(
                  label:
                      _l10n?.acctReferenceNameRequired ?? 'Reference Name *',
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: amtCtrl,
                keyboardType: TextInputType.number,
                decoration: _modalInputDecoration(
                  label: _l10n?.incomeFieldAmountRequired ?? 'Amount (₹) *',
                ),
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                initialValue: paymentType,
                decoration: _modalInputDecoration(
                  label: _l10n?.acctPaymentType ?? 'Payment Type',
                ),
                items: [
                  DropdownMenuItem(
                    value: 'send',
                    child: Text(_l10n?.acctToPay ?? 'To Pay'),
                  ),
                  DropdownMenuItem(
                    value: 'receive',
                    child: Text(_l10n?.acctToReceive ?? 'To Receive'),
                  ),
                ],
                onChanged: saving
                    ? null
                    : (v) {
                        if (v != null) setModalState(() => paymentType = v);
                      },
              ),
              const SizedBox(height: 10),
              _datePickerTile(
                date: dueDate,
                onPick: () async {
                  final picked = await showDatePicker(
                    context: ctx,
                    initialDate: dueDate,
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2040),
                  );
                  if (picked != null) setModalState(() => dueDate = picked);
                },
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                initialValue: cycle,
                decoration: _modalInputDecoration(
                  label: _l10n?.acctRepeatCycle ?? 'Repeat Cycle',
                ),
                items: const [
                  'Monthly',
                  'Weekly',
                  'Quarterly',
                  'Yearly',
                  'One-time',
                ]
                    .map(
                      (c) => DropdownMenuItem(
                        value: c,
                        child: Text(_localizedRepeatCycle(c)),
                      ),
                    )
                    .toList(),
                onChanged: saving
                    ? null
                    : (v) {
                        if (v != null) setModalState(() => cycle = v);
                      },
              ),
              const SizedBox(height: 14),
              ElevatedButton(
                onPressed: saving
                    ? null
                    : () async {
                        final name = nameCtrl.text.trim();
                        final amt = double.tryParse(amtCtrl.text.trim()) ?? 0;
                        if (name.isEmpty || amt <= 0) {
                          _showFeedback(
                            _l10n?.acctInvalidReferenceBillError ??
                                'Enter reference name and valid amount.',
                            isError: true,
                          );
                          return;
                        }
                        setModalState(() => saving = true);
                        final ymd =
                            '${dueDate.year.toString().padLeft(4, '0')}-${dueDate.month.toString().padLeft(2, '0')}-${dueDate.day.toString().padLeft(2, '0')}';
                        final newBill = <String, dynamic>{
                          'id': 'local_${DateTime.now().millisecondsSinceEpoch}',
                          'name': name,
                          'title': name,
                          'amount': amt,
                          'type': paymentType,
                          'due_date': ymd,
                          'frequency': cycle,
                          'status': 'pending',
                        };
                        await _saveCachedBills(
                          accountKey,
                          [newBill, ...currentBills],
                        );
                        if (ctx.mounted) Navigator.pop(ctx);
                        _showFeedback(
                          _l10n?.acctBillSaved(name) ?? 'Bill "$name" saved.',
                        );
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: _mPrimaryGreen,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(0, 44),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(
                  saving
                      ? (_l10n?.actionSaving ?? 'Saving...')
                      : (_l10n?.acctCreateBill ?? 'Create Bill'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
