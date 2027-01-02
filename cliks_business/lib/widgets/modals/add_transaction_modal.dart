import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../core/localization/l10n_ext.dart';
import '../../core/sync/app_data_sync_service.dart';
import '../../core/theme/app_colors.dart';
import '../app_inline_dropdown.dart';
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
  final bool showTypeTabs;

  const AddTransactionModal({
    super.key,
    this.initialType = TransactionType.income,
    this.expenseToEdit,
    this.showTypeTabs = true,
  }) : isTransactionEntry = false;

  const AddTransactionModal.forTransactions({super.key})
    : initialType = TransactionType.income,
      expenseToEdit = null,
      isTransactionEntry = true,
      showTypeTabs = true;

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
    'Utilities & Bills',
    'Supplies & Hardware',
    'Staff & Payroll',
    'Travel & Fuel',
    'Food & Refreshments',
    'Other Expense',
  ];

  final List<String> _paymentModes = [
    'UPI',
    'Bank Transfer',
    'Cash',
    'Credit Card',
    'Debit Card',
    'Cheque',
    'Other',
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
      _titleController.text =
          expense.title ??
          expense.description ??
          expense.payeeName ??
          expense.notes ??
          '';
      _notesController.text = expense.transactionReference ?? '';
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

  AppLocalizations? get _l10n =>
      Localizations.of<AppLocalizations>(context, AppLocalizations);

  String _localizedCategory(String raw) {
    final l = _l10n;
    if (l == null) return raw;
    switch (raw) {
      case 'Office Rent':
        return l.expenseCatOfficeRent;
      case 'Utilities & Bills':
        return l.expenseCatUtilitiesBills;
      case 'Supplies & Hardware':
        return l.expenseCatSuppliesHardware;
      case 'Staff & Payroll':
        return l.expenseCatStaffPayroll;
      case 'Travel & Fuel':
        return l.expenseCatTravelFuel;
      case 'Food & Refreshments':
        return l.expenseCatFoodRefreshments;
      case 'Other Expense':
        return l.expenseCatOther;
      default:
        return raw;
    }
  }

  String _localizedPaymentMode(String raw) {
    final l = _l10n;
    if (l == null) return raw;
    switch (raw) {
      case 'UPI':
        return l.incomePayUpi;
      case 'Bank Transfer':
        return l.incomePayBankTransfer;
      case 'Cash':
        return l.incomePayCash;
      case 'Card':
        return l.incomePayCard;
      case 'Cheque':
        return l.incomePayCheque;
      case 'Other':
        return l.incomeCatOther;
      default:
        return raw;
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
      setState(
        () => _saveError =
            _l10n?.expenseValidationEnterDesc ?? 'Please enter a description',
      );
      return;
    }

    if (!amount.isFinite || amount <= 0) {
      setState(
        () => _saveError =
            _l10n?.expenseValidationEnterAmount ?? 'Please enter a valid amount',
      );
      return;
    }
    if (category == null) {
      setState(
        () => _saveError =
            _l10n?.expenseValidationSelectCategory ?? 'Please select a category',
      );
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
              _l10n?.expenseAccountChangedReopen ??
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
        notes: notes.isNotEmpty ? notes : title,
        description: title.isNotEmpty ? title : notes,
        payeeName: title.isNotEmpty ? title : null,
        subcategory: title.isNotEmpty ? title : null,
        transactionReference: notes.isNotEmpty ? notes : null,
        expenseStatus: 'paid',
      );
      if (!mounted) return;
      ref.invalidate(expenseEntriesProvider);
      ref.read(appDataSyncServiceProvider).invalidateFinancialSummaries();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            widget.expenseToEdit == null
                ? (_l10n?.expenseAddedSuccess ?? 'Expense added.')
                : (_l10n?.expenseUpdatedSuccess ?? 'Expense updated.'),
          ),
        ),
      );
      Navigator.of(context).pop();
    } catch (error) {
      if (mounted) {
        setState(
          () => _saveError = expenseErrorMessage(
            error,
            _l10n?.expenseSaveError ?? 'Could not save the expense.',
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
        ref.read(appDataSyncServiceProvider).invalidateFinancialSummaries();
        ref.read(recordedPaymentCreatedProvider.notifier).state = (
          id: id,
          isIncome: isIncome,
        );
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              isIncome
                  ? 'Income recorded.'
                  : (_l10n?.expenseRecordedSuccess ?? 'Expense recorded.'),
            ),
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
            if (_selectedCategory != null && _selectedCategory!.isNotEmpty)
              _selectedCategory!,
            if (!widget.isTransactionEntry)
              ...?ref
                  .watch(expenseEntriesProvider)
                  .valueOrNull
                  ?.map((expense) => expense.category)
                  .where((category) => category.isNotEmpty),
          };
    final paymentModes = <String>{
      ..._paymentModes,
      if (_selectedPaymentMode.isNotEmpty) _selectedPaymentMode,
    };
    final primaryColor = isIncome ? incomeColor : const Color(0xFFDC2626);
    final headerTextColor = isIncome || isTransactionEntry
        ? const Color(0xFF064E3B)
        : const Color(0xFFDC2626);
    final title = isTransactionEntry
        ? 'Add Transaction'
        : isEditing
        ? (_l10n?.expenseEditTitle ?? 'Edit Expense')
        : isIncome
        ? 'Add Income'
        : (_l10n?.actionAddExpense ?? 'Add Expense');

    final dateStr = [
      _selectedDate.day.toString().padLeft(2, '0'),
      _selectedDate.month.toString().padLeft(2, '0'),
      _selectedDate.year.toString(),
    ].join('-');

    final screenSize = MediaQuery.sizeOf(context);
    final isMobile = screenSize.width < 600;
    final keyboardInset = MediaQuery.viewInsetsOf(context).bottom;
    final maxHeight =
        (screenSize.height - keyboardInset - (isMobile ? 24 : 48))
            .clamp(280.0, 820.0);
    final basePad = isTransactionEntry && screenSize.width >= 560 ? 32.0 : 24.0;

    final theme = AppColors.of(context);
    final fieldFill = theme.isDark ? theme.secondarySurface : Colors.white;
    final fieldBorder = theme.border;
    final labelColor = theme.primaryText;

    final dialog = Dialog(
      backgroundColor: theme.isDark ? theme.cardSurface : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(isTransactionEntry ? 26 : 20),
      ),
      insetPadding: EdgeInsets.symmetric(
        horizontal: isMobile ? 12 : 16,
        vertical: isMobile ? 12 : 24,
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: isTransactionEntry ? 512 : 480,
          maxHeight: maxHeight,
        ),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: EdgeInsets.fromLTRB(
            basePad,
            basePad,
            basePad,
            basePad + (isMobile ? keyboardInset : 0),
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
                              color: theme.isDark
                                  ? theme.primaryText
                                  : headerTextColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Tooltip(
                    message: _l10n?.expenseCloseDialogTooltip ?? 'Close dialog',
                    child: InkWell(
                      onTap: _savingExpense
                          ? null
                          : () => Navigator.of(context).pop(),
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        width: isTransactionEntry ? 36 : 28,
                        height: isTransactionEntry ? 36 : 28,
                        decoration: BoxDecoration(
                          color: theme.isDark
                              ? theme.secondarySurface
                              : const Color(0xFFF1F5F9),
                          borderRadius: BorderRadius.circular(
                            isTransactionEntry ? 12 : 16,
                          ),
                        ),
                        child: Icon(
                          LucideIcons.x,
                          size: 16,
                          color: theme.secondaryText,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),

              // 2. Toggle Tabs (Income / Expense)
              if (!isEditing && widget.showTypeTabs) ...[
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: theme.isDark
                        ? theme.secondarySurface
                        : const Color(0xFFF1F5F9),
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
                            ? (_l10n?.expenseTabMoneyOut ??
                                  'Expense (Money Out)')
                            : (_l10n?.navExpense ?? 'Expense'),
                        icon: LucideIcons.arrowUpRight,
                        activeColor: const Color(0xFFDC2626),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
              ] else
                const SizedBox(height: 14),

              // 3. Field 1: Source / Paid To Description
              Text(
                isTransactionEntry
                    ? (isIncome
                          ? 'Received From / Description'
                          : (_l10n?.expenseFieldPaidToDesc ??
                                'Paid To / Description'))
                    : (isIncome
                          ? 'Income Source / Received From *'
                          : (_l10n?.expenseFieldSourceNameRequired ??
                                'Source Name *')),
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: labelColor,
                ),
              ),
              const SizedBox(height: 6),
              TextField(
                controller: _titleController,
                style: TextStyle(fontSize: 13.5, color: theme.primaryText),
                decoration: InputDecoration(
                  hintText: isIncome
                      ? (isTransactionEntry
                            ? 'e.g. Acme Corp, Salary, Project Payment'
                            : 'e.g. Client Payment, Product Sales, Salary')
                      : 'e.g. Office Rent, Hardware Supplies, Tea',
                  hintStyle: TextStyle(
                    fontSize: 13,
                    color: theme.secondaryText,
                  ),
                  contentPadding: fieldPadding,
                  filled: true,
                  fillColor: fieldFill,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: fieldBorder),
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
                          isTransactionEntry
                              ? (_l10n?.incomeFieldAmount ?? 'Amount (₹)')
                              : (_l10n?.incomeFieldAmountRequired ??
                                    'Amount (₹) *'),
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                            color: labelColor,
                          ),
                        ),
                        const SizedBox(height: 6),
                        TextField(
                          controller: _amountController,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                            color: theme.primaryText,
                          ),
                          decoration: InputDecoration(
                            hintText: '0.00',
                            hintStyle: TextStyle(
                              fontSize: 13,
                              color: theme.secondaryText,
                            ),
                            contentPadding: fieldPadding,
                            filled: true,
                            fillColor: fieldFill,
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                color: fieldBorder,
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
                          isTransactionEntry
                              ? (_l10n?.incomeFieldDate ?? 'Date')
                              : '${_l10n?.incomeFieldDate ?? 'Date'} *',
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                            color: labelColor,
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
                              color: fieldFill,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: fieldBorder,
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
                                      style: TextStyle(
                                        fontSize: 13.5,
                                        color: theme.primaryText,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Icon(
                                  LucideIcons.calendar,
                                  size: 16,
                                  color: theme.secondaryText,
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
                        Text(
                          _l10n?.incomeCategoryLabel ?? 'Category',
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                            color: labelColor,
                          ),
                        ),
                        const SizedBox(height: 6),
                        AppInlineDropdown<String>(
                          value: _selectedCategory,
                          height: fieldHeight,
                          hint: 'Select Category',
                          items: categories.map((cat) {
                            return DropdownMenuItem<String>(
                              value: cat,
                              child: Text(
                                _localizedCategory(cat),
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
                      ],
                    ),
                  ),
                  const SizedBox(width: 14),
                  // Payment Mode Dropdown
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _l10n?.incomeFieldPaymentMode ?? 'Payment Mode',
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                            color: labelColor,
                          ),
                        ),
                        const SizedBox(height: 6),
                        AppInlineDropdown<String>(
                          value: _selectedPaymentMode,
                          height: fieldHeight,
                          items: paymentModes.map((mode) {
                            return DropdownMenuItem<String>(
                              value: mode,
                              child: Text(
                                _localizedPaymentMode(mode),
                                overflow: TextOverflow.ellipsis,
                              ),
                            );
                          }).toList(),
                          onChanged: (val) {
                            if (val != null) {
                              setState(() => _selectedPaymentMode = val);
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),

              // 6. Field 4: Notes / Reference
              Text(
                _l10n?.expenseNotesRefLabel ?? 'Notes / Reference (Optional)',
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: labelColor,
                ),
              ),
              const SizedBox(height: 6),
              TextField(
                controller: _notesController,
                style: TextStyle(fontSize: 13.5, color: theme.primaryText),
                decoration: InputDecoration(
                  hintText:
                      _l10n?.expenseNotesRefHint ??
                      'e.g. Transaction ID, receipt #, or remark',
                  hintStyle: TextStyle(
                    fontSize: 13,
                    color: theme.secondaryText,
                  ),
                  contentPadding: fieldPadding,
                  filled: true,
                  fillColor: fieldFill,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: fieldBorder),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: primaryColor, width: 1.5),
                  ),
                ),
              ),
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
                        child: Text(
                          _l10n?.actionCancel ?? 'Cancel',
                          style: const TextStyle(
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
                            ? (_l10n?.actionSaving ?? 'Saving…')
                            : (isIncome
                                  ? 'Save Income Entry'
                                  : (_l10n?.expenseSaveEntryButton ??
                                        'Save Expense Entry')),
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
