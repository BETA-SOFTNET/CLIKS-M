import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../core/theme/app_colors.dart';
import '../../data/account_provider.dart';
import '../../data/expense_provider.dart';
import '../../data/income_provider.dart';
import '../../features/payments/models/transaction_models.dart';
import '../../features/payments/providers/transaction_providers.dart';

enum TransactionType { income, expense }

class AddTransactionModal extends ConsumerStatefulWidget {
  final TransactionType initialType;
  final ExpenseRecord? expenseToEdit;
  final bool isTransactionEntry;

  const AddTransactionModal({
    super.key,
    this.initialType = TransactionType.income,
    this.expenseToEdit,
  }) : isTransactionEntry = false;

  const AddTransactionModal.forTransactions({super.key})
    : initialType = TransactionType.income,
      expenseToEdit = null,
      isTransactionEntry = true;

  @override
  ConsumerState<AddTransactionModal> createState() =>
      _AddTransactionModalState();
}

class _AddTransactionModalState extends ConsumerState<AddTransactionModal> {
  late TransactionType _currentType;
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();

  DateTime _selectedDate = DateTime.now();
  String? _selectedCategory;
  String _selectedPaymentMode = 'UPI';
  bool _savingExpense = false;
  bool _transactionOutcomeUnknown = false;
  String? _saveError;
  ExpenseRepository? _editingRepository;
  String? _openedAccountKey;

  String? _activeAccountKey() {
    final account = ref.read(activeAccountProvider);
    if (account.id == 'loading') return null;
    final email = account.email.trim();
    final key = (email.isEmpty ? account.id.trim() : email).toLowerCase();
    return key.isEmpty ? null : key;
  }

  final List<String> _incomeCategories = [
    'Sales & Revenue',
    'Client Retainer',
    'Investment Return',
    'Consulting',
    'Salary',
    'Other Income',
  ];

  final List<String> _expenseCategories = [
    'Office Rent',
    'Utilities',
    'Hardware Supplies',
    'Travel',
    'Software & Tools',
    'Food & Tea',
    'Other Expense',
  ];

  final List<String> _paymentModes = [
    'UPI',
    'Bank Transfer',
    'Cash',
    'Card',
    'Cheque',
  ];

  String? get _defaultCategory => widget.isTransactionEntry
      ? null
      : (_currentType == TransactionType.income
            ? _incomeCategories.first
            : _expenseCategories.first);

  @override
  void initState() {
    super.initState();
    _openedAccountKey = _activeAccountKey();
    final expense = widget.expenseToEdit;
    _currentType = expense == null
        ? widget.initialType
        : TransactionType.expense;
    _selectedCategory = _defaultCategory;
    if (expense != null) {
      _editingRepository = ref.read(expenseRepositoryProvider);
      _titleController.text = expense.notes ?? '';
      _amountController.text = expense.amount?.toString() ?? '';
      _selectedDate = expense.date ?? _selectedDate;
      if (expense.category.isNotEmpty) {
        _selectedCategory = expense.category;
        if (!_expenseCategories.contains(expense.category)) {
          _expenseCategories.add(expense.category);
        }
      }
      if (expense.paymentMode.isNotEmpty) {
        _selectedPaymentMode = expense.paymentMode;
        if (!_paymentModes.contains(expense.paymentMode)) {
          _paymentModes.add(expense.paymentMode);
        }
      }
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _switchType(TransactionType newType) {
    if (_currentType == newType) return;
    setState(() {
      _currentType = newType;
      _saveError = null;
      _selectedCategory = _defaultCategory;
    });
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(
        _selectedDate.year < 2020 ? _selectedDate.year : 2020,
      ),
      lastDate: DateTime(
        _selectedDate.year > 2035 ? _selectedDate.year : 2035,
        12,
        31,
      ),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: _currentType == TransactionType.income
                  ? const Color(0xFF059669)
                  : const Color(0xFFDC2626),
            ),
          ),
          child: child!,
        );
      },
    );
    if (mounted && picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Future<void> _saveEntry() async {
    if (_savingExpense || _transactionOutcomeUnknown) return;
    final title = _titleController.text.trim();
    final notes = _notesController.text.trim();
    final amount = double.tryParse(_amountController.text.trim()) ?? 0.0;
    final category = _selectedCategory;

    if ((_currentType == TransactionType.income || widget.isTransactionEntry) &&
        title.isEmpty) {
      setState(() => _saveError = 'Please enter a description');
      return;
    }

    if (!amount.isFinite || amount <= 0) {
      setState(() => _saveError = 'Please enter a valid amount');
      return;
    }
    if (category == null) {
      setState(() => _saveError = 'Please select a category');
      return;
    }

    final accountKey = _activeAccountKey();
    if (_openedAccountKey != null && _openedAccountKey != accountKey) {
      setState(
        () =>
            _saveError = 'The active account changed. Reopen the form to save.',
      );
      return;
    }

    if (widget.isTransactionEntry) {
      final active = ref.read(transactionAccountContextProvider);
      final paise = MoneyAmount.tryParseInputToPaise(_amountController.text);
      if (!active.isAccountSelected || active.userAccountKey != accountKey) {
        setState(
          () => _saveError =
              'Select a signed-in account to record a transaction.',
        );
        return;
      }
      if (paise == null || paise <= 0) {
        setState(
          () => _saveError =
              'Enter a positive amount with up to two decimal places.',
        );
        return;
      }
      await _saveRecordedPayment(
        active.userAccountKey,
        title,
        paise,
        category,
        notes,
      );
      return;
    }

    if (_currentType == TransactionType.income) {
      final active = ref.read(transactionAccountContextProvider);
      final paise = MoneyAmount.tryParseInputToPaise(_amountController.text);
      if (!active.isAccountSelected || active.userAccountKey != accountKey) {
        setState(
          () => _saveError =
              'Select a signed-in account to record a transaction.',
        );
        return;
      }
      if (paise == null || paise <= 0) {
        setState(
          () => _saveError =
              'Enter a positive amount with up to two decimal places.',
        );
        return;
      }
      await _saveRecordedPayment(
        active.userAccountKey,
        title,
        paise,
        category,
        notes,
      );
      if (!mounted) return;
      final newRecord = IncomeRecord(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        sourceName: title,
        amount: amount,
        category: category,
        date: _selectedDate,
        paymentMode: _selectedPaymentMode,
        notes: notes.isEmpty ? null : notes,
        isRecurring: category == 'Client Retainer' || category == 'Salary',
        accountKey: accountKey,
      );
      ref.read(incomeEntriesProvider.notifier).addRecord(newRecord);
      return;
    }

    setState(() {
      _savingExpense = true;
      _saveError = null;
    });
    try {
      final repository = ref.read(expenseRepositoryProvider);
      if (_editingRepository != null &&
          !identical(_editingRepository, repository)) {
        setState(
          () => _saveError =
              'The active account changed. Reopen the expense to edit it.',
        );
        return;
      }
      await repository.save(
        id: widget.expenseToEdit?.id,
        amount: amount,
        category: category,
        date: _selectedDate,
        paymentMode: _selectedPaymentMode,
        notes: title,
      );
      if (!mounted) return;
      ref.invalidate(expenseEntriesProvider);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            widget.expenseToEdit == null
                ? 'Expense added.'
                : 'Expense updated.',
          ),
        ),
      );
      Navigator.of(context).pop();
    } catch (error) {
      if (mounted) {
        setState(
          () => _saveError = expenseErrorMessage(
            error,
            'Could not save the expense.',
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _savingExpense = false);
    }
  }

  Future<void> _saveRecordedPayment(
    String accountKey,
    String title,
    int paise,
    String category,
    String notes,
  ) async {
    final isIncome = _currentType == TransactionType.income;
    setState(() {
      _savingExpense = true;
      _saveError = null;
    });
    try {
      final id = await ref
          .read(paymentsRepositoryProvider)
          .createRecordedPayment(
            accountKey: accountKey,
            isIncome: isIncome,
            description: title,
            amountPaise: paise,
            date: _selectedDate,
            category: category,
            paymentMode: _selectedPaymentMode,
            notes: notes,
          );
      if (!mounted) return;
      final active = ref.read(transactionAccountContextProvider);
      if (active.isAccountSelected && active.userAccountKey == accountKey) {
        ref.invalidate(recordedPaymentsProvider);
        ref.read(paymentReportProvider.notifier).refresh();
        ref.read(recordedPaymentCreatedProvider.notifier).state = (
          id: id,
          isIncome: isIncome,
        );
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(isIncome ? 'Income recorded.' : 'Expense recorded.'),
          ),
        );
      }
      Navigator.of(context).pop();
    } on PaymentSubmissionException catch (error) {
      if (!mounted) return;
      final uncertain = error.statusCode == 408 || error.statusCode >= 500;
      if (uncertain && _activeAccountKey() == accountKey) {
        ref.invalidate(recordedPaymentsProvider);
        ref.invalidate(paymentReportProvider);
      }
      setState(() {
        _transactionOutcomeUnknown = uncertain;
        _saveError = uncertain
            ? '${error.message} Close this form and check the transaction list before submitting again.'
            : error.message;
      });
    } finally {
      if (mounted) setState(() => _savingExpense = false);
    }
  }

  Widget _buildTypeTab({
    required TransactionType type,
    required String label,
    required IconData icon,
    required Color activeColor,
  }) {
    final selected = _currentType == type;
    final foreground = selected ? Colors.white : const Color(0xFF475569);
    return Expanded(
      child: Semantics(
        button: true,
        selected: selected,
        child: InkWell(
          onTap: () => _switchType(type),
          borderRadius: BorderRadius.circular(10),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            constraints: BoxConstraints(
              minHeight: widget.isTransactionEntry ? 42 : 34,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
            decoration: BoxDecoration(
              color: selected ? activeColor : Colors.transparent,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: 15, color: foreground),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    label,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: foreground,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isIncome = _currentType == TransactionType.income;
    final isEditing = widget.expenseToEdit != null;
    final isTransactionEntry = widget.isTransactionEntry;
    final incomeColor = isTransactionEntry
        ? const Color(0xFF0FB681)
        : const Color(0xFF059669);
    final fieldHeight = isTransactionEntry ? 50.0 : 44.0;
    final fieldPadding = EdgeInsets.symmetric(
      horizontal: 14,
      vertical: isTransactionEntry ? 15 : 12,
    );
    final categories = isIncome
        ? _incomeCategories
        : <String>{
            ..._expenseCategories,
            if (!widget.isTransactionEntry)
              ...?ref
                  .watch(expenseEntriesProvider)
                  .valueOrNull
                  ?.map((expense) => expense.category)
                  .where((category) => category.isNotEmpty),
          };
    final primaryColor = isIncome ? incomeColor : const Color(0xFFDC2626);
    final headerTextColor = isIncome || isTransactionEntry
        ? const Color(0xFF064E3B)
        : const Color(0xFFDC2626);
    final title = isTransactionEntry
        ? 'Add Transaction'
        : isEditing
        ? 'Edit Expense'
        : isIncome
        ? 'Add Income'
        : 'Add Expense';

    final dateStr = [
      _selectedDate.day.toString().padLeft(2, '0'),
      _selectedDate.month.toString().padLeft(2, '0'),
      _selectedDate.year.toString(),
    ].join(isTransactionEntry ? '-' : '/');

    final dialog = Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(isTransactionEntry ? 26 : 20),
      ),
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: isTransactionEntry ? 512 : 480),
        child: SingleChildScrollView(
          padding: EdgeInsets.all(
            isTransactionEntry && MediaQuery.sizeOf(context).width >= 560
                ? 32
                : 24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Header Row (Icon + Title + Close Button)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        if (!isTransactionEntry) ...[
                          Icon(
                            isIncome
                                ? LucideIcons.arrowDownRight
                                : LucideIcons.arrowUpRight,
                            size: 20,
                            color: headerTextColor,
                          ),
                          const SizedBox(width: 8),
                        ],
                        Flexible(
                          child: Text(
                            title,
                            style: TextStyle(
                              fontSize: isTransactionEntry ? 22 : 18,
                              fontWeight: FontWeight.w800,
                              color: headerTextColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Tooltip(
                    message: 'Close dialog',
                    child: InkWell(
                      onTap: _savingExpense
                          ? null
                          : () => Navigator.of(context).pop(),
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        width: isTransactionEntry ? 36 : 28,
                        height: isTransactionEntry ? 36 : 28,
                        decoration: BoxDecoration(
                          color: const Color(0xFFF1F5F9),
                          borderRadius: BorderRadius.circular(
                            isTransactionEntry ? 12 : 16,
                          ),
                        ),
                        child: const Icon(
                          LucideIcons.x,
                          size: 16,
                          color: Color(0xFF64748B),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),

              // 2. Toggle Tabs (Income / Expense)
              if (!isEditing)
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1F5F9),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      _buildTypeTab(
                        type: TransactionType.income,
                        label: isTransactionEntry
                            ? 'Income (Money In)'
                            : 'Income',
                        icon: LucideIcons.arrowDownRight,
                        activeColor: incomeColor,
                      ),
                      const SizedBox(width: 4),
                      _buildTypeTab(
                        type: TransactionType.expense,
                        label: isTransactionEntry
                            ? 'Expense (Money Out)'
                            : 'Expense',
                        icon: LucideIcons.arrowUpRight,
                        activeColor: const Color(0xFFDC2626),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 18),

              // 3. Field 1: Source / Paid To Description
              Text(
                isTransactionEntry
                    ? (isIncome
                          ? 'Received From / Description'
                          : 'Paid To / Description')
                    : (isIncome
                          ? 'Income Source / Received From *'
                          : 'Description / Notes (Optional)'),
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: AppColors.darkText,
                ),
              ),
              const SizedBox(height: 6),
              TextField(
                controller: _titleController,
                style: const TextStyle(fontSize: 13.5),
                decoration: InputDecoration(
                  hintText: isIncome
                      ? (isTransactionEntry
                            ? 'e.g. Acme Corp, Salary, Project Payment'
                            : 'e.g. Client Payment, Product Sales, Salary')
                      : 'e.g. Office Rent, Hardware Supplies, Tea',
                  hintStyle: TextStyle(
                    fontSize: 13,
                    color: Colors.grey.shade400,
                  ),
                  contentPadding: fieldPadding,
                  filled: true,
                  fillColor: Colors.white,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: primaryColor, width: 1.5),
                  ),
                ),
              ),
              const SizedBox(height: 14),

              // 4. Field 2: Amount & Date
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Amount
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          isTransactionEntry ? 'Amount (₹)' : 'Amount (₹) *',
                          style: const TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                            color: AppColors.darkText,
                          ),
                        ),
                        const SizedBox(height: 6),
                        TextField(
                          controller: _amountController,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          style: const TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                          ),
                          decoration: InputDecoration(
                            hintText: '0.00',
                            hintStyle: TextStyle(
                              fontSize: 13,
                              color: Colors.grey.shade400,
                            ),
                            contentPadding: fieldPadding,
                            filled: true,
                            fillColor: Colors.white,
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: const BorderSide(
                                color: Color(0xFFE2E8F0),
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                color: primaryColor,
                                width: 1.5,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 14),
                  // Date
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          isTransactionEntry ? 'Date' : 'Date *',
                          style: const TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                            color: AppColors.darkText,
                          ),
                        ),
                        const SizedBox(height: 6),
                        InkWell(
                          onTap: _pickDate,
                          borderRadius: BorderRadius.circular(10),
                          child: Container(
                            height: fieldHeight,
                            padding: const EdgeInsets.symmetric(horizontal: 14),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: const Color(0xFFE2E8F0),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Flexible(
                                  child: FittedBox(
                                    fit: BoxFit.scaleDown,
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      dateStr,
                                      style: const TextStyle(
                                        fontSize: 13.5,
                                        color: AppColors.darkText,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 6),
                                const Icon(
                                  LucideIcons.calendar,
                                  size: 16,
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

              // 5. Field 3: Category & Payment Mode
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Category Dropdown
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Category',
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                            color: AppColors.darkText,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Container(
                          height: fieldHeight,
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: const Color(0xFFE2E8F0)),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: _selectedCategory,
                              isExpanded: true,
                              hint: const Text(
                                'Select Category',
                                overflow: TextOverflow.ellipsis,
                              ),
                              icon: const Icon(
                                LucideIcons.chevronDown,
                                size: 14,
                                color: Color(0xFF64748B),
                              ),
                              style: const TextStyle(
                                fontSize: 13,
                                color: AppColors.darkText,
                                fontWeight: FontWeight.w500,
                              ),
                              items: categories.map((cat) {
                                return DropdownMenuItem<String>(
                                  value: cat,
                                  child: Text(
                                    cat,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                );
                              }).toList(),
                              onChanged: (val) {
                                if (val != null) {
                                  setState(() {
                                    _selectedCategory = val;
                                    _saveError = null;
                                  });
                                }
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 14),
                  // Payment Mode Dropdown
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Payment Mode',
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                            color: AppColors.darkText,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Container(
                          height: fieldHeight,
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: const Color(0xFFE2E8F0)),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: _selectedPaymentMode,
                              isExpanded: true,
                              icon: const Icon(
                                LucideIcons.chevronDown,
                                size: 14,
                                color: Color(0xFF64748B),
                              ),
                              style: const TextStyle(
                                fontSize: 13,
                                color: AppColors.darkText,
                                fontWeight: FontWeight.w500,
                              ),
                              items: _paymentModes.map((mode) {
                                return DropdownMenuItem<String>(
                                  value: mode,
                                  child: Text(mode),
                                );
                              }).toList(),
                              onChanged: (val) {
                                if (val != null) {
                                  setState(() => _selectedPaymentMode = val);
                                }
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),

              // 6. Field 4: Notes / Reference
              if (isIncome || isTransactionEntry) ...[
                const Text(
                  'Notes / Reference (Optional)',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.darkText,
                  ),
                ),
                const SizedBox(height: 6),
                TextField(
                  controller: _notesController,
                  style: const TextStyle(fontSize: 13.5),
                  decoration: InputDecoration(
                    hintText: 'e.g. Transaction ID, receipt #, or remark',
                    hintStyle: TextStyle(
                      fontSize: 13,
                      color: Colors.grey.shade400,
                    ),
                    contentPadding: fieldPadding,
                    filled: true,
                    fillColor: Colors.white,
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: primaryColor, width: 1.5),
                    ),
                  ),
                ),
              ],
              if (_saveError case final message?) ...[
                const SizedBox(height: 12),
                Text(message, style: const TextStyle(color: Color(0xFFB91C1C))),
              ],
              const SizedBox(height: 24),

              // 7. Bottom Actions (Cancel + Save Entry Button)
              Row(
                children: [
                  if (!isTransactionEntry) ...[
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.of(context).pop(),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFF475569),
                          side: const BorderSide(color: Color(0xFFE2E8F0)),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text(
                          'Cancel',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                  ],
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: _savingExpense || _transactionOutcomeUnknown
                          ? null
                          : _saveEntry,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        minimumSize: isTransactionEntry
                            ? const Size(0, 50)
                            : null,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      icon: isTransactionEntry
                          ? const Icon(LucideIcons.plus, size: 16)
                          : null,
                      label: Text(
                        _savingExpense
                            ? 'Saving…'
                            : (isIncome
                                  ? 'Save Income Entry'
                                  : 'Save Expense Entry'),
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
    return PopScope(
      canPop: !_savingExpense,
      child: AbsorbPointer(absorbing: _savingExpense, child: dialog),
    );
  }
}
