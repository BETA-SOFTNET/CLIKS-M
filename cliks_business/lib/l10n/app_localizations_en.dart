// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Cliks';

  @override
  String get navBooks => 'Books';

  @override
  String get navPayments => 'Payments';

  @override
  String get navSocial => 'Social';

  @override
  String get navDashboard => 'Dashboard';

  @override
  String get navAccounts => 'Accounts';

  @override
  String get navIncome => 'Income';

  @override
  String get navExpense => 'Expense';

  @override
  String get navPurchases => 'Purchases';

  @override
  String get navFalc => 'Falc';

  @override
  String get navReport => 'Report';

  @override
  String get navSettings => 'Settings';

  @override
  String get navHelpSupport => 'Help & Support';

  @override
  String get navReferEarn => 'Refer & Earn';

  @override
  String get navTransaction => 'Transaction';

  @override
  String get navSegregation => 'Segregation';

  @override
  String get navSplitCollect => 'Split & Collect';

  @override
  String get navPlanner => 'Planner';

  @override
  String get navPeople => 'People';

  @override
  String get navProfile => 'Profile';

  @override
  String get navInventory => 'Inventory';

  @override
  String get navFinPro => 'FinPro';

  @override
  String get navSubscription => 'Subscription';

  @override
  String get navTradingDocs => 'Trading Docs';

  @override
  String get navPartnerLaunch => 'Partner Launch';

  @override
  String get actionAddIncome => '+ Add Income';

  @override
  String get actionAddExpense => '+ Add Expense';

  @override
  String get actionSaveChanges => 'Save Changes';

  @override
  String get actionSaving => 'Saving…';

  @override
  String get actionCancel => 'Cancel';

  @override
  String get actionClose => 'Close';

  @override
  String get actionRetry => 'Retry';

  @override
  String get actionEdit => 'Edit';

  @override
  String get actionDelete => 'Delete';

  @override
  String get actionSyncData => 'Sync Data';

  @override
  String get actionDownloadPdf => 'Download PDF';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsTabGeneral => 'General';

  @override
  String get settingsTabSecurity => 'Security';

  @override
  String get settingsTabNotifications => 'Notifications';

  @override
  String get settingsTabAppearance => 'Appearance';

  @override
  String get settingsTabSubscription => 'Subscription';

  @override
  String get settingsAppSection => 'Application Settings';

  @override
  String get settingsLanguageLabel => 'Language';

  @override
  String get settingsDefaultCurrency => 'Default Currency';

  @override
  String get settingsTimezone => 'Timezone';

  @override
  String get settingsDateFormat => 'Date Format';

  @override
  String get settingsNumberFormat => 'Number Format';

  @override
  String get settingsSavedSuccess => 'Settings saved successfully.';

  @override
  String get settingsSaveError =>
      'Changes could not be saved. Please try again.';

  @override
  String get dashboardTitle => 'Books Console';

  @override
  String get dashboardTotalIncome => 'Total Income';

  @override
  String get dashboardTotalExpense => 'Total Expense';

  @override
  String get dashboardNetBalance => 'Net Balance';

  @override
  String get purchasesTitle => 'Purchases & Loyalty Points';

  @override
  String get purchasesNoRecords => 'No purchases found for this account.';

  @override
  String get peopleTitle => 'People Network';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsEmpty => 'You are all caught up.';

  @override
  String get authSignIn => 'Sign In';

  @override
  String get authSignUp => 'Sign Up';

  @override
  String get commonLoading => 'Loading…';

  @override
  String get commonSearchHint => 'Search…';

  @override
  String get falcDownloadDocument => 'Download Document';

  @override
  String itemCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
      zero: 'No items',
    );
    return '$_temp0';
  }

  @override
  String get incomeSubtitle => 'Track and manage your revenue streams';

  @override
  String get incomeTabFixed => 'Fixed Income';

  @override
  String get incomeTabAdditional => 'Additional Income';

  @override
  String get incomeMobileTabAll => 'All';

  @override
  String get incomeMobileTabFixed => 'Fixed';

  @override
  String get incomeMobileTabAdditional => 'Additional';

  @override
  String get incomeAdd => 'Add Income';

  @override
  String get incomeAddFixed => 'Add Fixed Income';

  @override
  String get incomeAddAdditional => 'Add Additional Income';

  @override
  String get incomeEdit => 'Edit Income';

  @override
  String get incomeEditFixed => 'Edit Fixed Income';

  @override
  String get incomeEditAdditional => 'Edit Additional Income';

  @override
  String get incomeAddedSuccess => 'Income added.';

  @override
  String get incomeUpdatedSuccess => 'Income updated.';

  @override
  String incomeDeletedSuccess(String source) {
    return '$source deleted.';
  }

  @override
  String get incomeDeleteDialogTitle => 'Delete Income Entry';

  @override
  String incomeDeleteConfirm(String source, String amount) {
    return 'Are you sure you want to delete \"$source\" (₹$amount)?';
  }

  @override
  String get incomeDeleteError => 'Unable to delete income entry.';

  @override
  String get incomeSaveError =>
      'Failed to save income entry. Please try again.';

  @override
  String get incomeSelectAccountTitle => 'Select an account';

  @override
  String get incomeSelectAccountBody =>
      'Sign in and select an active account to view and manage income entries.';

  @override
  String get incomeSearchHint => 'Search income sources...';

  @override
  String get incomeFilter => 'Filter';

  @override
  String get incomeFilterTitle => 'Filter Income';

  @override
  String get incomeReset => 'Reset';

  @override
  String get incomeCategoryLabel => 'Category';

  @override
  String get incomeDateRangeLabel => 'Date Range';

  @override
  String get incomeAllAccounts => 'All accounts';

  @override
  String get incomeRecurringRevenue => 'Recurring Revenue';

  @override
  String get incomeRecurringShort => 'Recurring';

  @override
  String get incomeMonthlyStable => 'Monthly stable income';

  @override
  String get incomeActiveSources => 'Active Sources';

  @override
  String get incomeSourcesShort => 'Sources';

  @override
  String incomeActiveCountLabel(int count) {
    return '$count Active';
  }

  @override
  String incomeRecordedEntries(int count) {
    return '$count recorded entries';
  }

  @override
  String incomeAcrossCategories(int count) {
    return 'Across $count categories';
  }

  @override
  String get incomeLoadingServer => 'Loading from server...';

  @override
  String get incomeEmpty => 'No income entries found.';

  @override
  String get incomeEmptyForAccount =>
      'No income entries found for this account.';

  @override
  String get incomeColName => 'NAME';

  @override
  String get incomeColDescription => 'DESCRIPTION';

  @override
  String get incomeColDate => 'DATE';

  @override
  String get incomeColSchedule => 'SCHEDULE';

  @override
  String get incomeColTime => 'TIME';

  @override
  String get incomeColAmount => 'AMOUNT';

  @override
  String get incomeColActions => 'ACTIONS';

  @override
  String get incomeFieldAmount => 'Amount';

  @override
  String get incomeFieldAmountRequired => 'Amount (₹) *';

  @override
  String get incomeFieldDate => 'Date';

  @override
  String get incomeFieldDateRequired => 'Date *';

  @override
  String get incomeFieldTime => 'Time';

  @override
  String get incomeFieldSchedule => 'Schedule';

  @override
  String get incomeFieldPaymentMode => 'Payment Mode';

  @override
  String get incomeFieldNotes => 'Notes';

  @override
  String get incomeFieldSourceRequired => 'Source Name *';

  @override
  String get incomeHintSource => 'e.g. Client Payment, Product Sales, Salary';

  @override
  String get incomeHintFixedSource => 'e.g. Monthly Salary, Bonus';

  @override
  String get incomeFieldDescription => 'Description';

  @override
  String get incomeHintDescription => 'Optional details...';

  @override
  String get incomeFieldNotesOptional => 'Notes / Reference (Optional)';

  @override
  String get incomeHintNotes => 'e.g. Transaction ID, receipt #, or remark';

  @override
  String get incomeFieldAccountRequired => 'Account *';

  @override
  String get incomeSelectAccountHint => 'Select an account';

  @override
  String get incomeAssociatedWallet => 'Associated Wallet';

  @override
  String get incomeNoWallet => 'No Wallet';

  @override
  String get incomeValidationSourceRequired => 'Source name is required';

  @override
  String get incomeValidationIncomeSourceRequired =>
      'Income source is required';

  @override
  String get incomeValidationAmountInvalid => 'Enter valid amount';

  @override
  String get incomeActionView => 'View';

  @override
  String get incomeActionSave => 'Save';

  @override
  String get incomeActionSaveIncome => 'Save Income';

  @override
  String get incomeScheduleMonthly => 'Monthly';

  @override
  String get incomeScheduleWeekly => 'Weekly';

  @override
  String get incomeScheduleQuarterly => 'Quarterly';

  @override
  String get incomeScheduleYearly => 'Yearly';

  @override
  String get incomeScheduleDaily => 'Daily';

  @override
  String get incomeScheduleOneTime => 'One-time';

  @override
  String get incomeDateAll => 'All dates';

  @override
  String get incomeDateToday => 'Today';

  @override
  String get incomeDateThisWeek => 'This Week';

  @override
  String get incomeDateThisMonth => 'This Month';

  @override
  String get incomeDateLastMonth => 'Last Month';

  @override
  String get incomeDateThisYear => 'This Year';

  @override
  String get incomeCatAll => 'All categories';

  @override
  String get incomeCatSalesRevenue => 'Sales & Revenue';

  @override
  String get incomeCatClientRetainer => 'Client Retainer';

  @override
  String get incomeCatBusiness => 'Business';

  @override
  String get incomeCatFreelance => 'Freelance';

  @override
  String get incomeCatInvestmentReturn => 'Investment Return';

  @override
  String get incomeCatInvestment => 'Investment';

  @override
  String get incomeCatConsulting => 'Consulting';

  @override
  String get incomeCatSalary => 'Salary';

  @override
  String get incomeCatRentIncome => 'Rent Income';

  @override
  String get incomeCatDividends => 'Dividends';

  @override
  String get incomeCatGift => 'Gift';

  @override
  String get incomeCatBonus => 'Bonus';

  @override
  String get incomeCatOtherIncome => 'Other Income';

  @override
  String get incomeCatOther => 'Other';

  @override
  String get incomePayUpi => 'UPI';

  @override
  String get incomePayBankTransfer => 'Bank Transfer';

  @override
  String get incomePayCash => 'Cash';

  @override
  String get incomePayCard => 'Card';

  @override
  String get incomePayCheque => 'Cheque';

  @override
  String get incomePayNetBanking => 'Net Banking';

  @override
  String get expenseTitle => 'Expenses';

  @override
  String get expenseSubtitle => 'Monitor and control your spending habits';

  @override
  String get expenseTotalSpend => 'Total Spend';

  @override
  String get expenseUpdatedLive => 'Updated live';

  @override
  String get expenseDailyAverage => 'Daily Average';

  @override
  String get expenseDailyAvgShort => 'Daily Avg';

  @override
  String get expensePerDayAnalysis => 'Per day analysis';

  @override
  String get expenseTotalTransactions => 'Total Transactions';

  @override
  String get expenseRecordsLabel => 'Records';

  @override
  String expenseAcrossCategories(int count) {
    return 'Across $count categories';
  }

  @override
  String get expenseSearchHint => 'Search expenses...';

  @override
  String get expenseFilterTitle => 'Filter Expenses';

  @override
  String get expenseTabExpenses => 'Expenses';

  @override
  String get expenseTabFixed => 'Fixed Expense';

  @override
  String get expenseTabAdditional => 'Additional Expense';

  @override
  String get expenseTabSpendWise => 'SpendWise';

  @override
  String get expenseNoExpensesFound => 'No expenses found.';

  @override
  String get expenseNoRecordsCreate =>
      'No records found. Click the add button above to create one.';

  @override
  String get expenseDeleteConfirmTitle => 'Delete Expense?';

  @override
  String expenseDeleteConfirmMessage(String title, String amount) {
    return 'Are you sure you want to delete \"$title\" ($amount)?';
  }

  @override
  String get expenseDeletedSuccess => 'Expense deleted.';

  @override
  String get expenseDeleteError => 'Could not delete the expense.';

  @override
  String get expenseLoadError => 'Could not load expenses.';

  @override
  String expenseIncompleteWarning(int count) {
    return '$count expense records have missing details. Missing amounts are excluded from totals.';
  }

  @override
  String get expenseCatOfficeRent => 'Office Rent';

  @override
  String get expenseCatUtilities => 'Utilities';

  @override
  String get expenseCatUtilitiesBills => 'Utilities & Bills';

  @override
  String get expenseCatHardwareSupplies => 'Hardware Supplies';

  @override
  String get expenseCatSuppliesHardware => 'Supplies & Hardware';

  @override
  String get expenseCatStaffPayroll => 'Staff & Payroll';

  @override
  String get expenseCatTravel => 'Travel';

  @override
  String get expenseCatTravelFuel => 'Travel & Fuel';

  @override
  String get expenseCatSoftwareTools => 'Software & Tools';

  @override
  String get expenseCatFoodTea => 'Food & Tea';

  @override
  String get expenseCatFoodRefreshments => 'Food & Refreshments';

  @override
  String get expenseCatOther => 'Other Expense';

  @override
  String get expenseCatGeneral => 'General';

  @override
  String get expenseDateLast7Days => 'Last 7 Days';

  @override
  String get expenseDateThisQuarter => 'This Quarter';

  @override
  String get expenseTypeFixed => 'Fixed';

  @override
  String get expenseTypeAdditional => 'Additional';

  @override
  String get expenseTooltipEdit => 'Edit expense';

  @override
  String get expenseTooltipDelete => 'Delete expense';

  @override
  String get expenseSourceNameLabel => 'Source Name';

  @override
  String get expenseAddFixedTitle => 'Add Fixed Expense';

  @override
  String get expenseEditFixedTitle => 'Edit Fixed Expense';

  @override
  String get expenseAddAdditionalTitle => 'Add Additional Expense';

  @override
  String get expenseEditAdditionalTitle => 'Edit Additional Expense';

  @override
  String get expenseAddFixedButton => 'Add Fixed Expense';

  @override
  String get expenseAddAdditionalButton => 'Add Additional Expense';

  @override
  String get expenseAddSpendWiseButton => 'Add SpendWise Product';

  @override
  String get expenseFieldNameRequired => 'Expense Name *';

  @override
  String get expenseHintFixedName => 'e.g. Office Rent';

  @override
  String get expenseHintAdditionalName => 'e.g. Emergency Laptop Repair';

  @override
  String get expenseSyncError =>
      'Saved locally; could not sync expense to server.';

  @override
  String get expenseSpendWiseSubtitle =>
      'Track owned products, warranties, and actual lifecycle maintenance or running expenses.';

  @override
  String get expenseSpendWiseTotalProducts => 'TOTAL PRODUCTS';

  @override
  String get expenseSpendWiseTotalPurchase => 'TOTAL PURCHASE VALUE';

  @override
  String get expenseSpendWiseTotalAdditional => 'TOTAL ADDITIONAL EXPENSES';

  @override
  String get expenseSpendWiseEmpty =>
      'No SpendWise products yet. Click + Add SpendWise Product above to add one.';

  @override
  String expenseSpendWiseRowSummary(String purchase, String additional) {
    return 'Purchase: $purchase • Additional: $additional';
  }

  @override
  String get expenseSpendWiseFieldName => 'Product Name *';

  @override
  String get expenseSpendWiseFieldPurchase => 'Purchase Value (₹) *';

  @override
  String get expenseSpendWiseFieldAdditional => 'Additional Expenses (₹)';

  @override
  String get expenseEditTitle => 'Edit Expense';

  @override
  String get expenseAddedSuccess => 'Expense added.';

  @override
  String get expenseUpdatedSuccess => 'Expense updated.';

  @override
  String get expenseSaveError => 'Could not save the expense.';

  @override
  String get expenseRecordedSuccess => 'Expense recorded.';

  @override
  String get expenseSaveEntryButton => 'Save Expense Entry';

  @override
  String get expenseFieldSourceNameRequired => 'Source Name *';

  @override
  String get expenseFieldPaidToDesc => 'Paid To / Description';

  @override
  String get expenseTabMoneyOut => 'Expense (Money Out)';

  @override
  String get expenseAccountChangedReopen =>
      'The active account changed. Reopen the expense to edit it.';

  @override
  String get expenseValidationEnterDesc => 'Please enter a description';

  @override
  String get expenseValidationEnterAmount => 'Please enter a valid amount';

  @override
  String get expenseValidationSelectCategory => 'Please select a category';

  @override
  String get expenseNotesRefLabel => 'Notes / Reference (Optional)';

  @override
  String get expenseNotesRefHint => 'e.g. Transaction ID, receipt #, or remark';

  @override
  String get expenseCloseDialogTooltip => 'Close dialog';

  @override
  String get expenseCatFood => 'Food';

  @override
  String get expenseCatShopping => 'Shopping';

  @override
  String get expenseCatRent => 'Rent';

  @override
  String get expenseCatEducation => 'Education';

  @override
  String get expenseCatMedical => 'Medical';

  @override
  String get expenseCatEntertainment => 'Entertainment';

  @override
  String get expenseCatFuel => 'Fuel';

  @override
  String get expenseCatBills => 'Bills';

  @override
  String get expenseHintHouseRent => 'e.g. House Rent, Internet Bill';

  @override
  String get purchaseSubtitle =>
      'Track your cross-store purchase bills, store-wise loyalty balances, and warranty products in one place.';

  @override
  String get purchaseSyncData => 'Sync Data';

  @override
  String get purchaseSyncing => 'Syncing...';

  @override
  String get purchaseLinkStore => 'Link Store';

  @override
  String get purchaseLinkAStore => 'Link A Store';

  @override
  String get purchaseSelectAccountBody =>
      'Sign in and select an active account to view purchases and loyalty details.';

  @override
  String purchaseIntegrationAccepted(String name) {
    return 'Integration \"$name\" accepted.';
  }

  @override
  String purchaseIntegrationUpdated(String name) {
    return 'Integration \"$name\" updated.';
  }

  @override
  String get purchaseIntegrationUpdateError => 'Failed to update integration.';

  @override
  String get purchaseActiveStoreIntegrations => 'Active Store Integrations';

  @override
  String purchaseActiveStoresCount(int count) {
    return '$count Active Stores';
  }

  @override
  String get purchaseNoStoresLinked =>
      'No stores linked yet. Tap Link Store to connect.';

  @override
  String get purchaseAccept => 'Accept';

  @override
  String get purchaseReject => 'Reject';

  @override
  String get purchaseStatusAccepted => 'ACCEPTED';

  @override
  String get purchaseStatusRejected => 'REJECTED';

  @override
  String get purchaseStatusPending => 'PENDING';

  @override
  String get purchaseStatusPaid => 'PAID';

  @override
  String get purchaseLoyaltyPoints => 'Loyalty Points';

  @override
  String get purchaseAvailableBalanceUpper => 'AVAILABLE BALANCE';

  @override
  String get purchaseLifetimeEarnedUpper => 'LIFETIME EARNED';

  @override
  String get purchaseTotalRedeemedUpper => 'TOTAL REDEEMED';

  @override
  String purchasePointsValue(String points) {
    return '$points pts';
  }

  @override
  String get purchaseTabStoreBalances => 'Store Points & Balances';

  @override
  String get purchaseTabPointLedger => 'Point History Ledger';

  @override
  String get purchaseTabInvoices => 'Purchase Invoices';

  @override
  String get purchaseTabWarranty => 'Warranty Products';

  @override
  String get purchasePointsAcrossStores => 'Points Earned Across Stores';

  @override
  String get purchasePointsAcrossStoresDesc =>
      'View how many loyalty points you have collected in each CLIKS Business store and their redeemable value.';

  @override
  String get purchaseNoStoreLoyaltyPoints => 'No Store Loyalty Points Found';

  @override
  String get purchaseNoStoreLoyaltyPointsDesc =>
      'Whenever you purchase items from any store using CLIKS Business for billing, your loyalty points for that shop will appear here automatically.';

  @override
  String purchaseMerchantIdLabel(String id) {
    return 'Merchant ID: $id';
  }

  @override
  String purchaseViewStoreBills(int count) {
    return 'View Store Bills ($count)';
  }

  @override
  String get purchaseSummaryTitle => 'Loyalty Points & Purchase Summary';

  @override
  String get purchaseAvailablePoints => 'Available Points';

  @override
  String get purchaseLifetimeEarned => 'Lifetime Earned';

  @override
  String get purchaseTotalRedeemed => 'Total Redeemed';

  @override
  String get purchaseLoading => 'Loading...';

  @override
  String get purchaseUnavailable => 'Unavailable';

  @override
  String get purchaseColMerchant => 'MERCHANT';

  @override
  String get purchaseColPointsEarned => 'POINTS EARNED';

  @override
  String get purchaseColInvoiceRef => 'INVOICE REF';

  @override
  String purchaseAllStoreInvoices(int count) {
    return 'All Store Invoices ($count)';
  }

  @override
  String purchaseStoreInvoices(String store, int count) {
    return '$store Invoices ($count)';
  }

  @override
  String get purchaseInvoicesSubtitle =>
      'Showing digital purchase bills returned by the server';

  @override
  String purchaseAccountLabel(String id) {
    return 'Account #$id';
  }

  @override
  String get purchaseSearchInvoiceHint => 'Search invoice #...';

  @override
  String get purchaseFilterByShop => 'Filter by Shop';

  @override
  String get purchaseGstTaxUpper => 'GST TAX';

  @override
  String get purchaseViewItems => 'View Items >';

  @override
  String get purchaseWarrantyUnavailableTitle =>
      'Warranty Tracking Unavailable';

  @override
  String get purchaseWarrantyUnavailableDesc =>
      'No warranty tracking endpoint is defined in the current Books Purchases API contract.';

  @override
  String get purchaseSelectStoreTitle => 'Select Connected Store';

  @override
  String get purchaseSelectStoreSubtitle =>
      'Filter invoices and loyalty points for a specific store';

  @override
  String get purchaseAllStoresCombined => 'All Stores (Combined)';

  @override
  String get purchaseAllStoresCombinedDesc =>
      'Show purchase bills and points across all merchants';

  @override
  String get purchaseNoMerchantsAvailable => 'No merchants available.';

  @override
  String get purchaseSelectArrow => 'Select →';

  @override
  String purchaseInvoiceNumber(String id) {
    return 'Invoice #$id';
  }

  @override
  String get purchaseUnableLoadInvoice => 'Unable to load invoice details.';

  @override
  String get purchaseNoLineItems => 'No line items available for this invoice.';

  @override
  String purchaseQtyRate(String qty, String price) {
    return 'Qty: $qty × ₹$price';
  }

  @override
  String get purchaseGrandTotal => 'Grand Total';

  @override
  String get purchaseRulesTitle => 'Loyalty Points Rules & Calculator';

  @override
  String get purchaseRulesSubtitle =>
      'Controlled dynamically by store settings in CLIKS Business';

  @override
  String get purchaseRulesEarningTitle => '1. EARNING RATIO';

  @override
  String get purchaseRulesEarningDesc =>
      'Dynamic store earning rate configured in CLIKS Business.';

  @override
  String get purchaseRulesRedemptionTitle => '2. REDEMPTION RATIO';

  @override
  String get purchaseRulesRedemptionDesc =>
      'Points convert into cash discounts at checkout.';

  @override
  String get purchaseRulesCalcLabel => 'Calculate for a Purchase Amount (₹):';

  @override
  String get purchaseRulesPointsEarned => 'Points Earned:';

  @override
  String get purchaseRulesRedemptionValue => 'Redemption Cash Value:';

  @override
  String get acctTitle => 'Finance';

  @override
  String get acctSubtitle =>
      'Track your income, fixed costs, and daily spending in one place.';

  @override
  String get acctSelectAccountBody => 'Select an account to view Finance.';

  @override
  String get acctRequestFailed => 'Request failed. Please try again.';

  @override
  String get acctTotalIncomeUpper => 'TOTAL INCOME';

  @override
  String get acctTotalExpensesUpper => 'TOTAL EXPENSES';

  @override
  String get acctMonthlySavingsUpper => 'MONTHLY SAVINGS';

  @override
  String get acctNetWorthUpper => 'NET WORTH';

  @override
  String get acctTaxDeductions => 'Tax & Deductions';

  @override
  String get acctEstimatedTaxDueUpper => 'ESTIMATED TAX DUE';

  @override
  String get acctTotalTaxPaid => 'Total Tax Paid';

  @override
  String get acctAllTimePL => 'All-time P/L';

  @override
  String get acctMobileTabOverview => 'Overview';

  @override
  String get acctMobileTabBudgetGoals => 'Budget & Goals';

  @override
  String get acctMobileTabLoansDebt => 'Loans & Debt';

  @override
  String get acctMobileTabBillsTaxes => 'Bills & Taxes';

  @override
  String get acctBudgetPlanner => 'Budget Planner';

  @override
  String get acctMonthlyBudgetLimitUpper => 'MONTHLY BUDGET LIMIT';

  @override
  String get acctSetMonthlyBudgetLimit => 'Set Monthly Budget Limit';

  @override
  String get acctMonthlyLimitLabel => 'Monthly Limit';

  @override
  String get acctInvalidBudgetError => 'Enter a valid monthly budget amount.';

  @override
  String get acctMonthlyBudgetUpdated => 'Monthly budget updated.';

  @override
  String get acctEditLimit => 'Edit Limit';

  @override
  String get acctExpensesUpper => 'EXPENSES';

  @override
  String get acctRemainingUpper => 'REMAINING';

  @override
  String get acctUsage => 'Usage';

  @override
  String get acctFinanceSettings => 'Finance Settings';

  @override
  String get acctCurrency => 'Currency';

  @override
  String get acctFiscalYearStart => 'Fiscal Year Start';

  @override
  String get acctMonthJan01 => 'January (01)';

  @override
  String get acctMonthApr04 => 'April (04)';

  @override
  String get acctMonthJul07 => 'July (07)';

  @override
  String get acctFinanceSettingsUpdated => 'Finance settings updated.';

  @override
  String get acctSegregationGoals => 'Segregation Goals';

  @override
  String get acctGoalsSubtitle =>
      'Track your financial goals and overall savings progress.';

  @override
  String get acctAddGoal => 'Add Goal';

  @override
  String get acctAddSegregationGoal => 'Add Segregation Goal';

  @override
  String get acctGoalNameRequired => 'Goal Name *';

  @override
  String get acctHintGoalName => 'e.g. Emergency Fund';

  @override
  String get acctTargetAmountRequired => 'Target Amount (₹) *';

  @override
  String get acctInvalidGoalError =>
      'Enter a valid goal name and target amount.';

  @override
  String acctGoalCreated(String name) {
    return 'Goal \"$name\" created.';
  }

  @override
  String get acctGoalsCreated => 'Goals Created';

  @override
  String get acctTotalGoalValue => 'Total Goal Value';

  @override
  String get acctTotalAmountSaved => 'Total Amount Saved';

  @override
  String get acctRemainingAmount => 'Remaining Amount';

  @override
  String get acctMonthlyContributionRequired => 'Monthly Contribution Required';

  @override
  String get acctOverallProgressPct => 'Overall Progress (%)';

  @override
  String get acctNoGoalsMobile =>
      'No segregation goals yet. Tap + Add Goal to create a target.';

  @override
  String acctRemainingPrefix(String amount) {
    return 'Remaining: $amount';
  }

  @override
  String get acctInvestmentPortfolio => 'Investment Portfolio';

  @override
  String get acctInvestmentPortfolioUpper => 'INVESTMENT PORTFOLIO';

  @override
  String get acctAddInvestment => 'Add Investment';

  @override
  String get acctAddAssetToPortfolio => 'Add Asset to Portfolio';

  @override
  String get acctAssetNameRequired => 'ASSET NAME *';

  @override
  String get acctHintAssetName => 'e.g. Nifty 50 Index';

  @override
  String get acctAssetTypeUpper => 'ASSET TYPE';

  @override
  String get acctAssetMutualFund => 'Mutual Fund';

  @override
  String get acctAssetStocks => 'Stocks';

  @override
  String get acctAssetEtf => 'ETF';

  @override
  String get acctAssetBonds => 'Bonds';

  @override
  String get acctAssetGold => 'Gold';

  @override
  String get acctAssetRealEstate => 'Real Estate';

  @override
  String get acctAmountInvestedRequired => 'AMOUNT INVESTED (₹) *';

  @override
  String get acctCurrentValueLabel => 'CURRENT VALUE (₹)';

  @override
  String get acctPurchaseDateUpper => 'PURCHASE DATE';

  @override
  String get acctNotesOptionalUpper => 'NOTES (OPTIONAL)';

  @override
  String get acctHintLongTermSip => 'e.g. Long-term SIP';

  @override
  String get acctInvalidAssetError => 'Enter asset name and valid amount.';

  @override
  String get acctConfirmAssetAddition => 'Confirm Asset Addition';

  @override
  String get acctMarketValue => 'Market Value';

  @override
  String get acctMarketValueUpper => 'MARKET VALUE';

  @override
  String get acctCostBasis => 'Cost Basis';

  @override
  String get acctCostBasisUpper => 'COST BASIS';

  @override
  String get acctTotalPrincipalInvested => 'Total Principal Invested';

  @override
  String get acctEmptyPortfolio =>
      'Your portfolio is empty. Add your first asset!';

  @override
  String get acctNoHoldingsMobile =>
      'No holdings recorded yet. Tap + Add Investment to start tracking.';

  @override
  String get acctInvestmentRemoved => 'Investment removed.';

  @override
  String get acctSalaryPensionRecords => 'Salary & Pension Records';

  @override
  String get acctAddSalary => 'Add Salary';

  @override
  String get acctAddSalaryRecord => 'Add Salary Record';

  @override
  String get acctEmployerRequired => 'Employer *';

  @override
  String get acctHintEmployer => 'e.g. Tech Corp';

  @override
  String get acctInvalidSalaryError => 'Enter employer and valid amount.';

  @override
  String get acctSalarySaved => 'Salary record saved.';

  @override
  String get acctSaveSalary => 'Save Salary';

  @override
  String get acctSalary => 'Salary';

  @override
  String get acctRecordPension => 'Record Pension';

  @override
  String get acctRecordPensionContribution => 'Record Pension Contribution';

  @override
  String get acctFundNameRequired => 'Fund Name *';

  @override
  String get acctHintFundName => 'e.g. NPS';

  @override
  String get acctInvalidPensionError => 'Enter fund name and valid amount.';

  @override
  String get acctPensionSaved => 'Pension contribution saved.';

  @override
  String get acctSavePension => 'Save Pension';

  @override
  String get acctPension => 'Pension';

  @override
  String get acctNoSalaryPension => 'No salary or pension records found.';

  @override
  String get acctPropertyRentRecords => 'Property & Rent Records';

  @override
  String get acctAddProperty => 'Add Property';

  @override
  String get acctPropertyNameRequired => 'Property Name *';

  @override
  String get acctHintPropertyName => 'e.g. 2BHK Flat';

  @override
  String get acctTypeLabel => 'Type';

  @override
  String get acctPropResidential => 'Residential';

  @override
  String get acctPropCommercial => 'Commercial';

  @override
  String get acctPropLand => 'Land';

  @override
  String get acctPropertyValueRequired => 'Property Value (₹) *';

  @override
  String get acctMonthlyRentRequired => 'Monthly Rent (₹) *';

  @override
  String get acctInvalidPropertyError => 'Enter property name and value.';

  @override
  String get acctPropertyApiUnavailable =>
      'Property API is currently unavailable.';

  @override
  String get acctSaveProperty => 'Save Property';

  @override
  String get acctProperty => 'Property';

  @override
  String get acctNoPropertyRecords => 'No property records found.';

  @override
  String get acctRecordRent => 'Record Rent';

  @override
  String get acctRentReceived => 'Received';

  @override
  String get acctRentPaid => 'Paid';

  @override
  String get acctInvalidAmountError => 'Enter a valid amount.';

  @override
  String get acctRentRecorded => 'Rent recorded.';

  @override
  String get acctSaveRent => 'Save Rent';

  @override
  String get acctLoanMap => 'Loan Map';

  @override
  String get acctLoanMapDebt => 'Loan Map & Debt';

  @override
  String get acctLoanMapSubtitle =>
      'Manage multiple loans, track outstanding balances and plan faster debt repayment.';

  @override
  String get acctAddLoan => 'Add Loan';

  @override
  String get acctSaveLoan => 'Save Loan';

  @override
  String get acctLoanNameUpper => 'LOAN NAME';

  @override
  String get acctLoanTypeUpper => 'LOAN TYPE';

  @override
  String get acctLoanPersonal => 'Personal Loan';

  @override
  String get acctLoanHome => 'Home Loan';

  @override
  String get acctLoanVehicle => 'Vehicle Loan';

  @override
  String get acctLoanEducation => 'Education Loan';

  @override
  String get acctLoanBusiness => 'Business Loan';

  @override
  String get acctLoanCreditCard => 'Credit Card';

  @override
  String get acctLenderNameUpper => 'LENDER NAME';

  @override
  String get acctOriginalLoanAmountUpper => 'ORIGINAL LOAN AMOUNT';

  @override
  String get acctOutstandingPrincipalUpper => 'CURRENT OUTSTANDING PRINCIPAL';

  @override
  String get acctAnnualInterestRateUpper => 'ANNUAL INTEREST RATE (%)';

  @override
  String get acctMonthlyEmiUpper => 'MONTHLY EMI';

  @override
  String get acctRemainingTenureUpper => 'REMAINING TENURE (MONTHS)';

  @override
  String get acctLoanStartDateUpper => 'LOAN START DATE';

  @override
  String get acctNextEmiDueDateUpper => 'NEXT EMI DUE DATE';

  @override
  String get acctEnableEmiReminders => 'Enable EMI reminders';

  @override
  String get acctRemindMe => 'Remind me';

  @override
  String acctDaysBefore(int days) {
    return '$days days before';
  }

  @override
  String get acctInvalidLoanError => 'Enter loan name and principal.';

  @override
  String acctLoanSaved(String name) {
    return 'Loan \"$name\" saved.';
  }

  @override
  String get acctTotalOutstandingDebtUpper => 'TOTAL OUTSTANDING DEBT';

  @override
  String get acctCurrentPrincipalDesc =>
      'Current principal and settled charges';

  @override
  String get acctTotalMonthlyEmiUpper => 'TOTAL MONTHLY EMI';

  @override
  String get acctActiveLoanMinPayments => 'Active loan minimum payments';

  @override
  String get acctActiveLoansUpper => 'ACTIVE LOANS';

  @override
  String get acctLoansNotSettled => 'Loans not fully settled';

  @override
  String get acctEstimatedDebtFreeDateUpper => 'ESTIMATED DEBT-FREE DATE';

  @override
  String get acctEstimateBasedOnPlan => 'Estimate based on current plan';

  @override
  String get acctNotCalculated => 'Not calculated';

  @override
  String get acctYourLoans => 'Your Loans';

  @override
  String get acctRemoveLoanTooltip => 'Remove loan';

  @override
  String get acctUpcomingEmiReminders => 'Upcoming EMI Reminders';

  @override
  String get acctNoUpcomingEmi => 'No upcoming EMI dates are available.';

  @override
  String get acctDebtPayoffPlanner => 'Debt Payoff Planner';

  @override
  String get acctDebtPayoffDisclaimer =>
      'Projected results are estimates using monthly reducing-balance interest.';

  @override
  String get acctAdditionalMonthlyRepaymentUpper =>
      'ADDITIONAL MONTHLY REPAYMENT';

  @override
  String get acctDebtSnowball => 'Debt Snowball';

  @override
  String get acctDebtAvalanche => 'Debt Avalanche';

  @override
  String get acctSnowball => 'Snowball';

  @override
  String get acctAvalanche => 'Avalanche';

  @override
  String get acctEstimatedRemainingInterestUpper =>
      'ESTIMATED REMAINING INTEREST';

  @override
  String get acctEstimatedInterestSavingsUpper => 'ESTIMATED INTEREST SAVINGS';

  @override
  String get acctEstimatedMonthsSavedUpper => 'ESTIMATED MONTHS SAVED';

  @override
  String get acctRecommendedOrder => 'Recommended order';

  @override
  String get acctNoLoansToPrioritize => 'No loans to prioritize.';

  @override
  String get acctMonthlyPaymentAllocation => 'Monthly payment allocation';

  @override
  String get acctNoPaymentsToAllocate => 'No payments to allocate.';

  @override
  String get acctOutstanding => 'Outstanding';

  @override
  String get acctMonthlyEmi => 'Monthly EMI';

  @override
  String get acctActive => 'Active';

  @override
  String get acctDebtFreeStatusEmpty =>
      'Debt-free status • Add a loan to calculate payoff timeline.';

  @override
  String acctEstimatedDebtFreeMonths(int months) {
    return 'Estimated debt-free in ~$months months.';
  }

  @override
  String acctLoansTrackedUnderPlan(String plan) {
    return 'Active loans tracked under $plan plan.';
  }

  @override
  String get acctBillsReminders => 'Bills & Reminders';

  @override
  String get acctAddBill => 'Add Bill';

  @override
  String get acctAddBillReminder => 'Add Bill Reminder';

  @override
  String get acctBillNameUpper => 'BILL NAME';

  @override
  String get acctAmountUpper => 'AMOUNT';

  @override
  String get acctCycleUpper => 'CYCLE';

  @override
  String get acctCreateBill => 'Create Bill';

  @override
  String get acctInvalidBillError => 'Enter bill name and valid amount.';

  @override
  String acctBillCreated(String name) {
    return 'Bill \"$name\" created.';
  }

  @override
  String get acctNoRecurringBills =>
      'No recurring bills set up. Add your first bill reminder!';

  @override
  String get acctNoRecurringBillsMobile =>
      'No recurring bills set up. Tap + Add Bill to create a reminder.';

  @override
  String get acctBillDeleted => 'Bill deleted.';

  @override
  String acctBillNamedDeleted(String name) {
    return 'Bill \"$name\" deleted.';
  }

  @override
  String acctBillSaved(String name) {
    return 'Bill \"$name\" saved.';
  }

  @override
  String get acctBillDefaultName => 'Bill';

  @override
  String get acctStatusPaid => 'Paid';

  @override
  String get acctStatusOverdue => 'Overdue';

  @override
  String get acctStatusPending => 'Pending';

  @override
  String get acctToPay => 'To Pay';

  @override
  String get acctToReceive => 'To Receive';

  @override
  String get acctPaidCheck => 'Paid ✓';

  @override
  String get acctMarkPaid => 'Mark Paid';

  @override
  String get acctReferenceNameRequired => 'Reference Name *';

  @override
  String get acctPaymentType => 'Payment Type';

  @override
  String get acctRepeatCycle => 'Repeat Cycle';

  @override
  String get acctInvalidReferenceBillError =>
      'Enter reference name and valid amount.';

  @override
  String get peopleSubtitle =>
      'Track peer-to-peer relationships, log personal advances, track friendly loans, and set ledger alerts.';

  @override
  String get peopleSelectAccountFirst => 'Select an account first.';

  @override
  String get peopleSelectAccountBody =>
      'Choose an active account in the top bar to load People Network contacts, groups, requests, and ledger records.';

  @override
  String get peopleActionFailed => 'Action failed. Please try again.';

  @override
  String get peopleDispatchAlert => 'Dispatch Alert';

  @override
  String get peopleSearch => 'Search';

  @override
  String get peopleLogTransaction => 'Log Transaction';

  @override
  String get peopleAddContact => 'Add Contact';

  @override
  String get peopleAddPeopleContact => 'Add People Contact';

  @override
  String get peopleContacts => 'Contacts';

  @override
  String get peopleGroups => 'Groups';

  @override
  String peopleAllContactsCount(int count) {
    return 'All Contacts ($count)';
  }

  @override
  String get peopleSettled => 'Settled';

  @override
  String get peopleFilterContacts => 'Filter Contacts';

  @override
  String get peopleToReceiveUpper => 'TO RECEIVE';

  @override
  String get peopleToPayUpper => 'TO PAY';

  @override
  String get peopleTotalLabel => 'Total';

  @override
  String get peopleReceivedLabel => 'Received';

  @override
  String get peoplePaidLabel => 'Paid';

  @override
  String get peopleUnavailable => 'Unavailable';

  @override
  String get peopleSearchModalTitle => 'Search People & Ledger';

  @override
  String get peopleSearchModalHint =>
      'Search contacts, groups, ledger memos...';

  @override
  String get peopleSearchBarHint =>
      'Search contacts, groups, ledger memos, or alerts...';

  @override
  String get peopleClear => 'Clear';

  @override
  String get peopleDone => 'Done';

  @override
  String get peopleTabFinancialGroups => 'Financial Groups';

  @override
  String get peopleTabRequests => 'Requests';

  @override
  String get peopleTabGlobalLedger => 'Global Ledger';

  @override
  String get peopleTabRepaymentAlerts => 'Repayment Alerts';

  @override
  String get peopleAll => 'All';

  @override
  String get peopleDefault => 'Default';

  @override
  String get peopleConnected => 'Connected';

  @override
  String get peopleDeclined => 'Declined';

  @override
  String get peoplePendingRequest => 'Pending Request';

  @override
  String get peopleHasCompany => 'Has Company';

  @override
  String get peopleNoCompany => 'No Company';

  @override
  String get peopleHasPhone => 'Has Phone';

  @override
  String get peopleHasEmail => 'Has Email';

  @override
  String get peopleColProfileContact => 'PROFILE CONTACT';

  @override
  String get peopleColClassification => 'CLASSIFICATION';

  @override
  String get peopleColCompanyLink => 'COMPANY / LINK';

  @override
  String get peopleColPhoneEmail => 'PHONE / EMAIL';

  @override
  String get peopleColNetExposure => 'NET EXPOSURE';

  @override
  String get peopleContactActionsTooltip => 'Contact actions';

  @override
  String get peoplePinContact => 'Pin Contact';

  @override
  String get peopleUnpinContact => 'Unpin Contact';

  @override
  String get peopleEditProfile => 'Edit Profile';

  @override
  String get peopleDeleteContact => 'Delete Contact';

  @override
  String get peopleContactDeleted => 'Contact deleted.';

  @override
  String get peopleContactCreatedPending =>
      'Person created and invitation request sent';

  @override
  String peopleContactAdded(String name) {
    return 'Contact \'$name\' added.';
  }

  @override
  String peopleContactUpdated(String name) {
    return 'Contact \'$name\' updated.';
  }

  @override
  String get peopleContactProfileUpdated => 'Contact profile updated.';

  @override
  String get peopleContactProfileUpdateFailed =>
      'Failed to update contact profile.';

  @override
  String get peopleEditContactProfile => 'Edit Contact Profile';

  @override
  String get peopleSaveProfileChanges => 'Save Profile Changes';

  @override
  String get peopleBackToPeople => 'Back to People';

  @override
  String get peopleNetBalanceUpper => 'NET BALANCE';

  @override
  String get peopleScheduleReminder => 'Schedule Reminder';

  @override
  String get peopleNoContactTransactions =>
      'No transactions recorded for this contact yet.';

  @override
  String get peopleTransactionLogged => 'Transaction logged successfully.';

  @override
  String get peopleTransactionDeleted => 'Transaction deleted.';

  @override
  String get peopleDeleteTransactionTooltip => 'Delete transaction';

  @override
  String get peopleFailedLoadRecords => 'Failed to load records.';

  @override
  String get peopleFinancialGroupsTitle => 'Financial Groups & Syndicates';

  @override
  String get peopleFinancialGroupsSubtitle =>
      'Collaborative ledgers, joint business pools, and shared credit circles with verified @bnxmail.com partners.';

  @override
  String get peopleCreateGroup => 'Create Group';

  @override
  String get peopleCreateFirstGroup => 'Create Your First Group';

  @override
  String get peopleUnableLoadGroups => 'Unable to load financial groups.';

  @override
  String get peopleNoGroupsTitle => 'No Financial Groups Yet';

  @override
  String get peopleNoGroupsDesc =>
      'Create a joint syndicate, savings circle, or project outlay pool. Invite partners using their @bnxmail.com address.';

  @override
  String get peopleModelSyndicateUpper => 'BUSINESS SYNDICATE';

  @override
  String get peopleModelSavingsUpper => 'SAVINGS & CONTRIBUTION POOL';

  @override
  String get peopleModelProjectUpper => 'PROJECT EXPENSES';

  @override
  String get peopleModelLendingUpper => 'LENDING & CREDIT CIRCLE';

  @override
  String get peopleModelSyndicate => 'Business Syndicate';

  @override
  String get peopleModelSavings => 'Savings & Contribution Pool';

  @override
  String get peopleModelProject => 'Project Expenses';

  @override
  String get peopleModelLending => 'Lending & Credit Circle';

  @override
  String get peopleCollaborativeGroup => 'Collaborative financial group';

  @override
  String get peopleContributedUpper => 'CONTRIBUTED';

  @override
  String get peopleOpenLedger => 'Open Ledger';

  @override
  String peopleGroupCreated(String name) {
    return 'Group \'$name\' created.';
  }

  @override
  String get peopleGroupDeleted => 'Group deleted.';

  @override
  String get peopleDeleteGroup => 'Delete Group';

  @override
  String get peopleBackToGroups => 'Back to Groups';

  @override
  String get peopleIncomingRequestsTitle => 'Incoming Requests & Invitations';

  @override
  String get peopleIncomingRequestsSubtitle =>
      'Contact connections and financial group invitations sent to your @bnxmail.com address.';

  @override
  String peopleRoleLabel(String role) {
    return 'Role: $role';
  }

  @override
  String get peopleJoinedGroup => 'Joined group.';

  @override
  String get peopleRequestAccepted => 'Request accepted.';

  @override
  String get peopleInvitationDeclined => 'Invitation declined.';

  @override
  String get peopleRequestDeclined => 'Request declined.';

  @override
  String get peopleJoin => 'Join';

  @override
  String get peopleJoinGroup => 'Join Group';

  @override
  String get peopleAccept => 'Accept';

  @override
  String get peopleDecline => 'Decline';

  @override
  String get peopleUnableLoadRequests => 'Unable to load incoming requests.';

  @override
  String get peopleNoPendingRequests => 'No Pending Contact Requests';

  @override
  String get peopleNoPendingRequestsDesc =>
      'When someone adds your @bnxmail.com address to their directory, you can accept or decline their connection request here.';

  @override
  String get peopleSentLent => 'Sent / Lent';

  @override
  String get peopleReceivedBorrowed => 'Received / Borrowed';

  @override
  String get peopleColExecutionDate => 'EXECUTION DATE';

  @override
  String get peopleColNetworkContact => 'NETWORK CONTACT';

  @override
  String get peopleColActivityDesc => 'ACTIVITY DESCRIPTION';

  @override
  String get peopleColLedgerFlow => 'LEDGER FLOW';

  @override
  String get peopleSortHighLow => 'High → Low';

  @override
  String get peopleSortLowHigh => 'Low → High';

  @override
  String get peopleNoP2pActivities => 'No logged P2P activities found.';

  @override
  String get peopleColDueDate => 'DUE DATE';

  @override
  String get peopleColContact => 'CONTACT';

  @override
  String get peopleColMemo => 'MEMO';

  @override
  String get peopleCompleted => 'Completed';

  @override
  String get peopleZeroPendingAlerts => 'Zero pending alerts scheduled.';

  @override
  String get peopleAlertSent => 'Repayment alert sent.';

  @override
  String get peopleSend => 'Send';

  @override
  String get peopleDeleteReminderTooltip => 'Delete reminder';

  @override
  String get peopleReminderRemoved => 'Reminder removed.';

  @override
  String get peopleMarkPending => 'Mark pending';

  @override
  String get peopleMarkCompleted => 'Mark completed';

  @override
  String get peopleAlertMarkedPending => 'Alert marked pending.';

  @override
  String get peopleAlertMarkedCompleted => 'Alert marked completed.';

  @override
  String get peopleUpdateContactTitle => 'Update People Contact';

  @override
  String get peopleEnrollContactTitle => 'Enroll New Contact';

  @override
  String get peopleEnrollSubtitle =>
      'Connect using their verified @bnxmail.com address.';

  @override
  String get peopleSelectNetworkRole => 'Select Network Role';

  @override
  String get peopleFullIdentityNameRequired => 'Full Identity Name *';

  @override
  String get peopleHintIdentityName => 'e.g. Karthik';

  @override
  String get peopleNetworkRole => 'Network Role';

  @override
  String get peopleNetworkRoleRequired => 'Network Role *';

  @override
  String get peopleCompanyLabel => 'Company Label';

  @override
  String get peopleHintCompany => 'e.g. Dunder Mifflin';

  @override
  String get peoplePhoneContactRequired => 'Phone Contact *';

  @override
  String get peopleEmailBnxRequired => 'E-Mail Address (bnxmail) *';

  @override
  String get peopleOnlyBnxAcceptedNote =>
      'Only @bnxmail.com accepted. Request will be sent for approval.';

  @override
  String get peopleCreateContactNode => 'Create Contact Node';

  @override
  String get peopleRoleFriend => 'Friend';

  @override
  String get peopleRoleFamily => 'Family';

  @override
  String get peopleRoleColleague => 'Colleague';

  @override
  String get peopleRoleBusinessPartner => 'Business Partner';

  @override
  String get peopleRoleClient => 'Client';

  @override
  String get peopleRoleVendor => 'Vendor';

  @override
  String get peopleRoleOthersCustom => 'Others (Custom)';

  @override
  String get peopleErrNameRequired => 'Full identity name is required';

  @override
  String get peopleErrNameMin => 'Name must be at least 2 characters';

  @override
  String get peopleErrPhoneRequired => 'Mobile number is required';

  @override
  String get peopleErrPhoneInvalid => 'Enter a valid phone number';

  @override
  String get peopleErrEmailRequired =>
      'E-mail (@bnxmail.com) address is required';

  @override
  String get peopleErrEmailBnx =>
      'Only @bnxmail.com accepted (e.g. name@bnxmail.com)';

  @override
  String get peopleErrSaveContact =>
      'Failed to save contact. Please try again.';

  @override
  String get peopleErrAccountChanged =>
      'The active account changed. Reopen this form to continue.';

  @override
  String get peopleNewFinancialGroup => 'New Financial Group';

  @override
  String get peopleNewGroupSubtitle =>
      'Create a shared syndicate or pool with verified @bnxmail.com partners.';

  @override
  String get peopleCloseDialogTooltip => 'Close dialog';

  @override
  String get peopleGroupTitleLabel => 'Group Title';

  @override
  String get peopleHintGroupTitle =>
      'e.g. Q4 Inventory Syndicate or Retail Expansion Pool';

  @override
  String get peopleDescPurposeLabel => 'Description & Purpose';

  @override
  String get peopleHintDescPurpose =>
      'Outline capital objectives, expense boundaries, or settlement frequency...';

  @override
  String get peopleGroupFinancialModel => 'Group Financial Model';

  @override
  String get peopleTargetPoolOptional => 'Target Pool Amount (Optional)';

  @override
  String get peopleInviteGroupPartners =>
      'Invite Group Partners (Strictly @bnxmail.com)';

  @override
  String get peopleHintPartnerName => 'Name';

  @override
  String get peopleAdd => 'Add';

  @override
  String get peoplePartnerInviteNote =>
      'Partners will receive an invitation on their @bnxmail.com address.';

  @override
  String get peopleCreateGroupSendInvites => 'Create Group & Send Invites';

  @override
  String get peopleRoleMember => 'Member';

  @override
  String get peopleRoleAdmin => 'Admin';

  @override
  String get peopleRoleViewer => 'Viewer';

  @override
  String get peopleErrValidBnx => 'Enter a valid @bnxmail.com address.';

  @override
  String get peopleErrPartnerAdded => 'Partner already added.';

  @override
  String get peopleErrGroupNameMin =>
      'Group name must be at least 2 characters';

  @override
  String get peopleErrCreateGroup =>
      'Failed to create financial group. Please try again.';

  @override
  String get peopleShareSummaryTooltip => 'Share summary';

  @override
  String get peopleLedgerSummaryCopied => 'Ledger summary copied to clipboard.';

  @override
  String get peopleConsolidatedLedgerUpper => 'CONSOLIDATED LEDGER STAND';

  @override
  String get peopleDirectLedgerUpper => 'DIRECT LEDGER ACTIVITY';

  @override
  String get peopleSearchEntriesHint => 'Search entries...';

  @override
  String get peopleZeroFinancialAssets => 'Zero financial assets logged.';

  @override
  String get peopleLent => 'Lent';

  @override
  String get peopleBorrowed => 'Borrowed';

  @override
  String get peopleLentUpper => 'LENT';

  @override
  String get peopleBorrowedUpper => 'BORROWED';

  @override
  String get peopleEditEntryTooltip => 'Edit entry';

  @override
  String get peopleDeleteEntryTooltip => 'Delete entry';

  @override
  String get peopleMaturityDueAlertsUpper => 'MATURITY DUE ALERTS';

  @override
  String get peopleAllAccountsCleared => 'All accounts cleared.';

  @override
  String get peopleMaturityReminder => 'Maturity Reminder';

  @override
  String get peopleEditAlarmTooltip => 'Edit alarm';

  @override
  String get peopleDeleteAlarmTooltip => 'Delete alarm';

  @override
  String get peopleEditEntryUpper => 'EDIT ENTRY';

  @override
  String get peopleLogNewEntryUpper => 'LOG NEW ENTRY';

  @override
  String get peopleDirectionUpper => 'DIRECTION';

  @override
  String get peopleILentMoney => 'I Lent Money (+)';

  @override
  String get peopleIBorrowedMoney => 'I Borrowed Money (-)';

  @override
  String get peopleDateUpper => 'DATE';

  @override
  String get peopleMemoNarrativeUpper => 'MEMO / NARRATIVE';

  @override
  String get peopleHintRegistryNote => 'Registry note...';

  @override
  String get peopleUpdateEntry => 'Update Entry';

  @override
  String get peopleSubmitEntry => 'Submit Entry';

  @override
  String get peopleEditMaturityAlarmUpper => 'EDIT MATURITY ALARM';

  @override
  String get peopleSetMaturityAlarmUpper => 'SET MATURITY ALARM';

  @override
  String get peoplePurposeDetailsUpper => 'PURPOSE / DETAILS';

  @override
  String get peopleHintHandloanDate => 'e.g. Handloan Repayment Date';

  @override
  String get peopleDueMaturityUpper => 'DUE MATURITY';

  @override
  String get peopleUpdateAlarm => 'Update Alarm';

  @override
  String get peopleEnableAlarm => 'Enable Alarm';

  @override
  String get peopleCancelEntry => 'Cancel Entry';

  @override
  String get peopleCancelAlarm => 'Cancel Alarm';

  @override
  String get peopleRecordTransaction => 'Record Transaction';

  @override
  String get peopleSetMaturityDue => 'Set Maturity Due';

  @override
  String get peopleErrAmountPositive => 'Enter a valid amount greater than 0.';

  @override
  String get peopleErrAlarmPurpose => 'Enter purpose / details for the alarm.';

  @override
  String get peopleErrExpectedAmount => 'Enter a valid expected amount.';

  @override
  String get peopleTxUpdated => 'Transaction updated.';

  @override
  String get peopleTxRecorded => 'Transaction recorded.';

  @override
  String get peopleAlarmUpdated => 'Maturity alarm updated.';

  @override
  String get peopleAlarmEnabled => 'Maturity alarm enabled.';

  @override
  String get peopleAlarmRemoved => 'Maturity alarm removed.';

  @override
  String get peopleLogP2pTitle => 'Log P2P Transaction';

  @override
  String get peopleLogP2pSubtitle =>
      'Record money lent or received with a People contact.';

  @override
  String get peopleTargetContactRequired => 'Target Contact *';

  @override
  String get peopleSelectAccountChooseContact =>
      'Select an account to choose a contact.';

  @override
  String get peopleUnableLoadContacts => 'Unable to load contacts.';

  @override
  String get peopleNoContactsFirst =>
      'No contacts found. Add a People contact first.';

  @override
  String get peopleSelectContactHint => 'Select contact...';

  @override
  String get peopleDirectionRequired => 'Transaction Direction *';

  @override
  String get peopleIGaveLent => 'I Gave / Lent';

  @override
  String get peopleIGotReceived => 'I Got / Received';

  @override
  String get peopleDateRequired => 'Date *';

  @override
  String get peopleNotesDescription => 'Notes / Description';

  @override
  String get peopleHintLunchSplit => 'e.g. Lunch split or friendly loan';

  @override
  String get peopleSaveTransaction => 'Save Transaction';

  @override
  String get peopleErrSelectValidContact =>
      'Select a valid contact from your People directory';

  @override
  String get peopleErrAmountExceeds => 'Amount exceeds maximum allowed limit';

  @override
  String get peopleErrLogTxFailed =>
      'Failed to log transaction. Please try again.';

  @override
  String get peopleScheduleReturnReminder => 'Schedule Return Reminder';

  @override
  String get peopleMemoLabelRequired => 'Memo Label / Note *';

  @override
  String get peopleHintFollowUpAdvance => 'e.g. Follow up on advance';

  @override
  String get peopleMaturityDueDateRequired => 'Maturity / Due Date *';

  @override
  String get peopleErrEnterMemo => 'Enter a reminder memo or note';

  @override
  String get peopleReminderScheduled =>
      'Repayment alert scheduled successfully.';

  @override
  String get peopleErrScheduleReminder =>
      'Failed to schedule reminder. Please try again.';

  @override
  String get peopleSyndicateUpper => 'SYNDICATE';

  @override
  String get peopleRecordEntry => 'Record Entry';

  @override
  String get peopleInviteMember => 'Invite Member';

  @override
  String get peopleNetBalancesOverview => 'Net Balances & Overview';

  @override
  String get peopleTotalContributedUpper => 'TOTAL CONTRIBUTED';

  @override
  String get peopleNetFundInHandUpper => 'NET FUND IN HAND';

  @override
  String get peopleTargetPoolUpper => 'TARGET POOL';

  @override
  String get peopleOpenPool => 'Open Pool';

  @override
  String get peopleToGivePrivateUpper => 'TO GIVE (PRIVATE)';

  @override
  String get peopleOnlyYou => 'Only You';

  @override
  String get peopleMemberPositionsTitle =>
      'Member Financial Positions & Net Dues';

  @override
  String get peopleNoMembersInvite =>
      'No members yet. Invite partners using @bnxmail.com.';

  @override
  String get peopleColMember => 'Member';

  @override
  String get peopleColRoleStatus => 'Role / Status';

  @override
  String get peopleColTotalPaid => 'Total Paid';

  @override
  String get peopleColContributed => 'Contributed';

  @override
  String get peopleColOwed => 'Owed';

  @override
  String get peopleColNetBalance => 'Net Balance';

  @override
  String get peopleColMoneyToGive => 'Money to Give';

  @override
  String get peopleEditNote => 'Edit Note';

  @override
  String get peopleSharedEntriesTitle => 'Shared Financial Entries';

  @override
  String get peopleNoGroupTxYet =>
      'No financial transactions logged yet. Click \"Record Entry\" to log contributions, expenditures, or settlements.';

  @override
  String get peopleGroupEntry => 'Group Entry';

  @override
  String get peopleGroupGovernanceTitle => 'Group Governance & Participants';

  @override
  String get peopleInvitePartner => 'Invite Partner';

  @override
  String get peopleMyPrivateNote => 'My Private Note (Only for me)';

  @override
  String get peopleAddNoteToGive => '+ Note to Give';

  @override
  String get peopleNoPrivateCommitment => 'No private commitment set yet';

  @override
  String get peoplePendingInvite => 'Pending Invite';

  @override
  String get peopleActiveMember => 'Active Member';

  @override
  String get peopleRemove => 'Remove';

  @override
  String get peopleMemberRemoved => 'Member removed.';

  @override
  String get peopleGroupTxDeleted => 'Group transaction deleted.';

  @override
  String get peoplePrivateNoteSaved =>
      'Private note saved (only visible to you).';

  @override
  String get peoplePrivateNoteDeleted => 'Private note deleted.';

  @override
  String get peopleGroupTxAdded => 'Group transaction added.';

  @override
  String get peopleRecordGroupTx => 'Record Group Transaction';

  @override
  String get peopleTitleDescRequired => 'Title / Description *';

  @override
  String get peopleHintSupplierBatch =>
      'e.g. Supplier Batch Payment or Initial Capital';

  @override
  String get peopleSaveEntry => 'Save Entry';

  @override
  String get peopleEntryType => 'Entry Type';

  @override
  String get peopleEntryGroupExpense => 'Group Expense';

  @override
  String get peopleEntryMemberDeposit => 'Member Deposit';

  @override
  String get peopleEntryMemberLoan => 'Member Loan';

  @override
  String get peopleEntrySettlement => 'Settlement';

  @override
  String get peopleErrTitleDescRequired => 'Title / Description is required.';

  @override
  String get peopleErrSaveEntry => 'Failed to save entry.';

  @override
  String get peopleInvitePartnerToGroup => 'Invite Partner to Group';

  @override
  String get peoplePartnerName => 'Partner Name';

  @override
  String get peopleHintRamesh => 'e.g. Ramesh Patel';

  @override
  String get peoplePartnerBnxEmailRequired => 'Partner @bnxmail.com Email *';

  @override
  String get peopleOnlyOfficialBnx =>
      'Only official @bnxmail.com accounts can receive financial invitations';

  @override
  String get peopleAssignedAccessRole => 'Assigned Access Role';

  @override
  String get peopleDispatchInvitation => 'Dispatch Invitation';

  @override
  String get peopleRoleMemberDesc => 'Member (Can view ledger & contribute)';

  @override
  String get peopleRoleManagerDesc =>
      'Manager (Can record & edit transactions)';

  @override
  String get peopleRoleAuditorDesc => 'Auditor (Read-only financial auditor)';

  @override
  String get peoplePrivateMemberNote => 'Private Member Note';

  @override
  String get peopleOnlyVisibleToYou => 'Only visible to you';

  @override
  String get peopleTargetMemberUpper => 'TARGET MEMBER';

  @override
  String get peopleHowMuchGive => 'How much money will you give? ';

  @override
  String get peoplePrivateMemoOptional => 'Private Memo / Reason (Optional)';

  @override
  String get peopleHintRawMaterials =>
      'e.g. For raw materials share, to be settled next Tuesday...';

  @override
  String get peoplePrivateNotePrivacy =>
      'This note and amount will NEVER be visible to any other group member or admin.';

  @override
  String get peopleSavePrivateNote => 'Save Private Note';

  @override
  String peopleMaturesDate(String date) {
    return 'Matures: $date';
  }

  @override
  String peopleFilterColumnTooltip(String column) {
    return 'Filter $column';
  }

  @override
  String get peopleNoMatchingContacts => 'No matching contacts found.';

  @override
  String get peopleTotalExpensesUpper => 'TOTAL EXPENSES';

  @override
  String peopleContactPinned(String name) {
    return '$name pinned to top.';
  }

  @override
  String peopleMembersCount(int count) {
    return 'Members ($count)';
  }

  @override
  String peopleTransactionsCount(int count) {
    return 'Transactions ($count)';
  }

  @override
  String get peopleAmountUpper => 'AMOUNT (₹)';

  @override
  String get peoplePayableUpper => 'PAYABLE';

  @override
  String peoplePendingCountParen(int count) {
    return '($count pending)';
  }

  @override
  String peopleContactUnpinned(String name) {
    return '$name unpinned.';
  }

  @override
  String peopleContactConnectionsCount(int count) {
    return 'Contact Connections ($count)';
  }

  @override
  String peopleInvitedBy(String name) {
    return 'Invited by $name';
  }

  @override
  String peopleInvitationSentTo(String email) {
    return 'Invitation sent to $email.';
  }

  @override
  String peopleInvitedCount(int count) {
    return '$count invited';
  }

  @override
  String peopleActiveCount(int count) {
    return '$count active';
  }

  @override
  String peoplePendingInvitationsCount(int count) {
    return 'Pending Invitations ($count)';
  }

  @override
  String get peopleExpectedUpper => 'EXPECTED (₹)';

  @override
  String peopleReviewAllCount(int count) {
    return 'Review All ($count)';
  }

  @override
  String peoplePoolGoal(String amount) {
    return 'Pool Goal: $amount';
  }

  @override
  String get peopleClaimCapRequired => 'Claim Cap (₹) *';

  @override
  String get peopleReceivableUpper => 'RECEIVABLE';

  @override
  String peopleCollectedPercent(int percent) {
    return '$percent% Collected';
  }

  @override
  String peopleGroupInvitesCount(int count) {
    return 'Financial Group Invitations ($count)';
  }

  @override
  String get txnTotalOutflowUpper => 'TOTAL OUTFLOW (EXPENSE)';

  @override
  String txnCustomerPaymentRecorded(String amount) {
    return 'Customer payment recorded ($amount).';
  }

  @override
  String txnSupplierPaymentRecorded(String amount) {
    return 'Supplier payment recorded ($amount).';
  }

  @override
  String get txnEndpointUnavailable =>
      'Backend endpoint is not available for this section.';

  @override
  String get txnDisburseSupplierFunds => 'Disburse Supplier Funds';

  @override
  String get txnSubmitting => 'Submitting...';

  @override
  String get txnAddTransaction => 'Add Transaction';

  @override
  String get txnColInvoiceLinked => 'INVOICE LINKED';

  @override
  String get txnColDueDate => 'DUE DATE';

  @override
  String get txnNoCustomerReceiptsDesc =>
      'No customer payment receipts were returned for this account.';

  @override
  String get txnReceivePaymentDesc => 'Record money received from a customer';

  @override
  String get txnFailed => 'Failed';

  @override
  String get txnColCustomerName => 'CUSTOMER NAME';

  @override
  String get txnTabIncomeInflow => 'Income (Inflow)';

  @override
  String get txnRegistersUnavailableTitle =>
      'Bank & Cash Registers Unavailable';

  @override
  String get txnOutflow => 'Outflow';

  @override
  String get txnNoOverdueReceivablesDesc =>
      'No overdue receivables were returned for this account.';

  @override
  String get txnAddTransactionLower => 'Add transaction';

  @override
  String get txnSupplierIdLabel => 'Supplier ID';

  @override
  String txnNoTxMatchQuery(String query) {
    return 'No transactions match \"$query\".';
  }

  @override
  String get txnPaidAmountOutflowLabel => 'Paid Amount (Outflow, ₹)';

  @override
  String get txnAvailableBalancesUpper => 'AVAILABLE BALANCES';

  @override
  String get txnEnterIdHint => 'Enter the ID from your records';

  @override
  String get txnOverdueUnavailableTitle => 'Overdue Reminders Unavailable';

  @override
  String get txnErrSelectSupportedMode => 'Select a supported payment mode.';

  @override
  String get txnColSupplier => 'SUPPLIER';

  @override
  String get txnSelectSupplierLabel => 'Select Supplier';

  @override
  String get txnUnableLoadRecords => 'Unable to Load Records';

  @override
  String get txnNoRegistersDesc =>
      'The payment report contains no registers for this account.';

  @override
  String get txnRequestFailed => 'Request failed.';

  @override
  String get txnPaidAmountReceiptLabel => 'Paid Amount (Receipt, ₹)';

  @override
  String get txnDisbursementModeLabel => 'Disbursement Mode';

  @override
  String get txnFailedLoadDirectory => 'Failed to load directory.';

  @override
  String get txnSearchTransactionsTooltip => 'Search transactions';

  @override
  String get txnRegistersUnavailableDesc =>
      'No backend endpoint is available to load bank or cash register balances.';

  @override
  String get txnReadOnly => 'Read-only';

  @override
  String get txnRecordSupplierDisbursement => 'Record Supplier Disbursement';

  @override
  String get txnSelectAccountViewRecords =>
      'Select or sign in to an account before viewing payment records.';

  @override
  String get txnColPaidAmount => 'PAID AMOUNT';

  @override
  String get txnSubtitle =>
      'Record and track all your money entries, income, expenses, and accounts.';

  @override
  String get txnNoMatchingRecords => 'No matching records';

  @override
  String get txnNoSupplierPaymentsDesc =>
      'No supplier payment records were returned for this account.';

  @override
  String get txnNoSupplierPayments => 'No supplier payments found.';

  @override
  String get txnNoRegistersTitle => 'No bank or cash registers';

  @override
  String get txnLiveUpper => 'LIVE';

  @override
  String get txnNoCustomerReceipts => 'No customer payment receipts found.';

  @override
  String get txnTitle => 'Transactions';

  @override
  String get txnLoadingSemantics => 'Loading transactions';

  @override
  String get txnReadOnlyTooltip =>
      'Reminder actions are not available in backend contract';

  @override
  String get txnCashUpper => 'CASH';

  @override
  String get txnClearSearchTooltip => 'Clear search';

  @override
  String get txnSearchRecordsHint => 'Search records';

  @override
  String get txnErrValidPositiveAmount => 'Enter a valid positive amount.';

  @override
  String get txnNoSuppliersForAccount => 'No suppliers found for this account';

  @override
  String get txnSelectCustomerLabel => 'Select Customer';

  @override
  String get txnRecordCustomerPayment => 'Record Customer Payment';

  @override
  String get txnCustomerRecordsUnavailable =>
      'Customer Income Records Unavailable';

  @override
  String get txnCustomerIdLabel => 'Customer ID';

  @override
  String get txnTabBankCashRegisters => 'Bank & Cash Registers';

  @override
  String get txnPaymentFallback => 'Payment';

  @override
  String get txnErrSelectValidSupplier => 'Select a valid supplier.';

  @override
  String get txnColOverduePeriod => 'OVERDUE PERIOD';

  @override
  String txnAccountPrefix(String account) {
    return 'Account: $account';
  }

  @override
  String get txnColOverdueBalance => 'OVERDUE BALANCE';

  @override
  String get txnCloseSearchTooltip => 'Close search';

  @override
  String get txnSelectAccountViewRegisters =>
      'Select an account to view bank and cash registers.';

  @override
  String txnMissingBackendContract(String contract) {
    return 'Missing backend contract: $contract';
  }

  @override
  String get txnChooseCustomerHint => 'Choose customer';

  @override
  String get txnCouldNotLoadRecorded => 'Could not load recorded transactions.';

  @override
  String txnOfTotal(String total) {
    return 'of $total';
  }

  @override
  String get txnTabOverdueReminders => 'Overdue Reminders';

  @override
  String get txnInflow => 'Inflow';

  @override
  String txnErrAmountExceedsMax(String max) {
    return 'Amount cannot exceed $max';
  }

  @override
  String get txnColOriginalAmount => 'ORIGINAL AMOUNT';

  @override
  String get txnErrFixHighlightedFields => 'Please fix the highlighted fields.';

  @override
  String get txnOverdueCardTitle =>
      'Overdue Customer Accounts Reminders (myBillBook flow)';

  @override
  String txnAccountNo(String number) {
    return 'Account No: $number';
  }

  @override
  String get txnFailedLoadReports => 'Failed to load payment reports.';

  @override
  String get txnTotalInflowUpper => 'TOTAL INFLOW (INCOME)';

  @override
  String get txnLoadingDirectory => 'Loading verified directory...';

  @override
  String get txnPaySupplierDesc => 'Record a payment made to a supplier';

  @override
  String get txnColDate => 'DATE';

  @override
  String get txnDirectoryUnavailableHelper =>
      'Directory lookup is unavailable. Verify the ID before submitting.';

  @override
  String get txnReceivePayment => 'Receive payment';

  @override
  String get txnColMode => 'MODE';

  @override
  String get txnColInvoiceLinkedId => 'INVOICE LINKED ID';

  @override
  String get txnErrSelectValidCustomer => 'Select a valid customer.';

  @override
  String get txnColReceiptId => 'RECEIPT ID';

  @override
  String get txnPaymentModeLabel => 'Payment Mode';

  @override
  String get txnColCustomer => 'CUSTOMER';

  @override
  String get txnChooseSupplierHint => 'Choose supplier';

  @override
  String get txnAvailable => 'Available';

  @override
  String get txnRetryTransactions => 'Retry transactions';

  @override
  String get txnColReconciliation => 'RECONCILIATION';

  @override
  String get txnCurrentBalance => 'Current Balance:';

  @override
  String get txnNoCustomersForAccount => 'No customers found for this account';

  @override
  String get txnTabExpensesOutflow => 'Expenses (Outflow)';

  @override
  String get txnErrEnterValidSupplierId => 'Enter a valid supplier ID.';

  @override
  String get txnSelectAccountBanner =>
      'Select an account to load payment reports and record transactions.';

  @override
  String get txnSupplierRecordsUnavailable =>
      'Supplier Expense Records Unavailable';

  @override
  String get txnErrSubmitPayment =>
      'Unable to submit payment right now. Please try again.';

  @override
  String get txnNoOverdueReminders => 'No overdue reminders found.';

  @override
  String get txnNetCashBalanceUpper => 'NET CASH BALANCE';

  @override
  String get txnColActions => 'ACTIONS';

  @override
  String get txnPaySupplier => 'Pay supplier';

  @override
  String get txnColReference => 'REFERENCE';

  @override
  String get txnSelectAccountToRecord =>
      'Select an account to record a payment.';

  @override
  String get txnSelectAccountShort => 'Select account';

  @override
  String get txnErrEnterValidCustomerId => 'Enter a valid customer ID.';

  @override
  String get txnColReminderStatus => 'REMINDER STATUS';

  @override
  String get txnFinalizePaymentCollection => 'Finalize Payment Collection';

  @override
  String get txnEngineBannerUpper => 'PAYMENTS & CASH FLOW ENGINE';

  @override
  String get segFilterTargetMet => 'Target Met';

  @override
  String get segSelectAccountBody =>
      'Choose an active account in the top bar to load and manage segregated goal wallets.';

  @override
  String segWalletCreated(String name) {
    return 'Wallet \'$name\' created.';
  }

  @override
  String get segEmptyWalletsDesc =>
      'Setup isolated purpose-driven buckets! For example, reserve money sequentially to buy future equipment, specialized stationery, or tax deposits.';

  @override
  String get segFilterInProgress => 'In Progress';

  @override
  String get segTargetAmountUpper => 'TARGET AMOUNT (₹)';

  @override
  String get segNoSegregatedWallets => 'No Segregated Wallets';

  @override
  String get segErrEnterPurposeItem => 'Enter a purpose or item name.';

  @override
  String get segFailedLoadWallets => 'Failed to load segregated wallets.';

  @override
  String get segDescriptionOptionalUpper => 'DESCRIPTION (OPTIONAL)';

  @override
  String get segNoMatchingWallets => 'No Matching Wallets';

  @override
  String get segWalletUpdated => 'Wallet updated.';

  @override
  String get segSetupPurposeWallet => 'Setup Purpose Wallet';

  @override
  String get segCloseWalletSearchTooltip => 'Close wallet search';

  @override
  String get segSavedAllocated => 'Saved Allocated';

  @override
  String get segFailedDeleteWallet => 'Failed to delete wallet.';

  @override
  String get segTargetAccomplishmentUpper => 'TARGET ACCOMPLISHMENT';

  @override
  String segWalletsCount(int count) {
    return '$count Wallets';
  }

  @override
  String get segErrValidTargetAmount => 'Enter a valid target amount > ₹0.';

  @override
  String segFundsAddedTo(String name) {
    return 'Funds added to $name.';
  }

  @override
  String segClaimedFromSuccess(String name, String amount) {
    return 'Claimed $amount from $name.';
  }

  @override
  String get segSetupTargetWallet => 'Setup Target Wallet';

  @override
  String get segNoAllocatedFunds => 'No allocated funds to claim.';

  @override
  String get segLocked => 'Locked';

  @override
  String segClaimGoalConfirm(String name, String amount) {
    return 'Claim $amount from \"$name\" back to your standard balance?';
  }

  @override
  String get segClaimGoalTitle => 'Claim Goal Funds?';

  @override
  String get segAllocationLedger => 'Allocation Ledger';

  @override
  String get segFailedUpdateWallet => 'Failed to update wallet.';

  @override
  String segTargetDateMet(String date) {
    return 'Target Date: $date · Target Met';
  }

  @override
  String get segActivateIsolatedContainer => 'Activate Isolated Container';

  @override
  String get segEditWallet => 'Edit Wallet';

  @override
  String get segAddCash => 'Add Cash';

  @override
  String get segTargetWalletsActive => 'Target Wallets Active';

  @override
  String segWalletDeleted(String name) {
    return 'Wallet \'$name\' deleted.';
  }

  @override
  String get segUnableLoadHistory => 'Unable to load allocation history.';

  @override
  String get segTargetCapAmountUpper => 'TARGET CAP AMOUNT (INR)';

  @override
  String segTargetDateDueToday(String date) {
    return 'Target Date: $date · Due today';
  }

  @override
  String get segGoalCompletionTarget => 'Goal Completion Target';

  @override
  String get segTransferredFromStandard =>
      'Money is transferred from standard balances.';

  @override
  String get segTreasuryActiveUpper => 'TREASURY ACTIVE';

  @override
  String get segExecutePush => 'Execute Push';

  @override
  String get segTargetDateExpiryUpper => 'TARGET DATE (EXPIRY DATE)';

  @override
  String get segRecorded => 'Recorded';

  @override
  String get segTitle => 'Segregation Wallets';

  @override
  String get segEditGoalWallet => 'Edit Goal Wallet';

  @override
  String get segErrEnterWalletName => 'Enter a wallet name.';

  @override
  String get segTotalIsolatedFunds => 'Total Isolated Funds';

  @override
  String get segBadgeTargetMetUpper => '🎯 TARGET MET';

  @override
  String get segBadgeGrowingUpper => '🌱 GROWING';

  @override
  String get segNoAllocationsYet => 'No allocations recorded yet.';

  @override
  String segSavedProgress(String saved, String target) {
    return 'Saved: $saved / $target';
  }

  @override
  String get segTotalIsolated => 'Total Isolated';

  @override
  String get segClaimGoalBtn => 'Claim Goal!';

  @override
  String get segErrValidAmountPositive => 'Enter a valid amount > ₹0';

  @override
  String get segDeleteWalletTitle => 'Delete goal wallet?';

  @override
  String get segTargetingWalletUpper => 'TARGETING WALLET';

  @override
  String get segSubtitle =>
      'Create target-based wallets to isolate and secure funds for specific business needs.';

  @override
  String get segHintBriefRationale => 'Brief rationale for this segregation...';

  @override
  String get segPurposeItemNameUpper => 'PURPOSE / ITEM NAME';

  @override
  String get segTargetAccomplishment => 'Target Accomplishment';

  @override
  String get segAllocationValueUpper => 'ALLOCATION VALUE (INR)';

  @override
  String get segSearchWalletsHint => 'Search purpose wallets';

  @override
  String get segHintPurposeItem =>
      'e.g. Office Printer, Future Stock, Buy a Pen';

  @override
  String get segTargetWalletsActiveUpper => 'TARGET WALLETS ACTIVE';

  @override
  String get segErrCreateWallet =>
      'Unable to create the wallet. Please try again.';

  @override
  String get segFilterAllContainers => 'All Containers';

  @override
  String segTargetDateLabel(String date) {
    return 'Target Date: $date';
  }

  @override
  String segDeleteWalletConfirm(String name) {
    return 'Delete \"$name\"? This action cannot be undone.';
  }

  @override
  String get segErrValidPositiveAmount => 'Enter a valid positive amount.';

  @override
  String get segSearchWalletsTooltip => 'Search wallets';

  @override
  String get segEngineBannerUpper => 'PURPOSE WALLETS & RESERVES';

  @override
  String get segFilterClaimed => 'Claimed';

  @override
  String get segChooseTargetDateTooltip => 'Choose target date';

  @override
  String get segTotalIsolatedFundsUpper => 'TOTAL ISOLATED FUNDS';

  @override
  String get segSelectedWalletUpper => 'SELECTED WALLET';

  @override
  String get segNoWalletsMatchFilter =>
      'No segregated wallets match this filter.';

  @override
  String get segTargetCeiling => 'Target Ceiling';

  @override
  String get segProcessing => 'Processing...';

  @override
  String get segDescriptiveNotesUpper => 'DESCRIPTIVE NOTES';

  @override
  String segTargetDateDaysRemaining(String date, int days) {
    return 'Target Date: $date · $days days remaining';
  }

  @override
  String get segClaimGoalFailed => 'Failed to claim goal. Please try again.';

  @override
  String get segTransactionFailed => 'Transaction failed. Please try again.';

  @override
  String get segFundSegregationTitle => 'Fund Segregation';

  @override
  String get segBadgeClaimedUpper => 'CLAIMED';

  @override
  String get segWalletNameUpper => 'WALLET NAME';

  @override
  String get segWalletDetailsTooltip => 'Wallet Details';

  @override
  String get segGoalCompletionTargetUpper => 'GOAL COMPLETION TARGET';

  @override
  String get segErrChooseTargetDate => 'Choose a target date.';

  @override
  String get segAllocationHistoryUpper => 'ALLOCATION HISTORY';

  @override
  String get splitPermViewDesc => 'Can view expenses & balances';

  @override
  String splitParticipantsCountUpper(int count) {
    return 'PARTICIPANTS ($count)';
  }

  @override
  String get splitDesignatedPermissionUpper => 'DESIGNATED ACCESS PERMISSION';

  @override
  String get splitPairSaved => 'Pair / Combine saved.';

  @override
  String get splitCreateTicketTitle => 'Create Split Ticket';

  @override
  String splitSettledAmount(String amount) {
    return 'Settled: $amount';
  }

  @override
  String get splitSortRecent => 'Recent';

  @override
  String get splitEditSplitTicket => 'Edit Split Ticket';

  @override
  String get splitUnpinTicket => 'Unpin Ticket';

  @override
  String get splitErrUpdateTicket => 'Failed to update ticket.';

  @override
  String splitRemovedFromTicket(String name) {
    return 'Removed $name from ticket.';
  }

  @override
  String splitSettlementsCountUpper(int count) {
    return 'SETTLEMENTS ($count)';
  }

  @override
  String get splitSupportsFormats =>
      'Supports PNG, JPG, WEBP, or PDF (up to 20MB)';

  @override
  String get splitDescriptionLabel => 'Description';

  @override
  String get splitCustomSettlementTitle => 'Custom Expense Settlement';

  @override
  String get splitPaymentHandlerRequired =>
      'Payment Handler (Handles combined payments) *';

  @override
  String splitJoinedTitle(String title) {
    return 'Joined \"$title\".';
  }

  @override
  String splitPendingCount(int count) {
    return 'Pending ($count)';
  }

  @override
  String get splitWhoPaid => 'Who Paid?';

  @override
  String get splitSettlementFlowUpper => 'SETTLEMENT FLOW';

  @override
  String splitSelectExpensePaidByUpper(String name) {
    return 'SELECT EXPENSE PAID BY $name';
  }

  @override
  String get splitTotalSpentUpper => 'TOTAL SPENT';

  @override
  String get splitDeleteTicket => 'Delete Ticket';

  @override
  String splitSearchGroupsHint(int count) {
    return 'Search $count groups, tickets...';
  }

  @override
  String get splitHintParticipantKarthik => 'Participant Name (e.g. Karthik)';

  @override
  String get splitIndividualBalancesUpper => 'INDIVIDUAL BALANCES';

  @override
  String get splitErrValidBnxEmail =>
      'Enter a valid @bnxmail.com email address.';

  @override
  String get splitErrPasswordMin4 => 'Password must be at least 4 characters.';

  @override
  String get splitBackToAllTickets => 'Back to all tickets';

  @override
  String get splitSortAmount => 'Amount';

  @override
  String get splitInviteShort => '+ Invite';

  @override
  String get splitFilterSortGroups => 'Filter & Sort Groups';

  @override
  String get splitSettlementBadge => 'Settlement';

  @override
  String get splitSearchTicketsHint => 'Search split tickets...';

  @override
  String get splitSubtitle =>
      'Divide collaborative bills, track expenses, and simplify balances with team members.';

  @override
  String get splitErrSelectHandler => 'Select a payment handler.';

  @override
  String get splitLoggedExpensesUpper => 'LOGGED EXPENSES';

  @override
  String splitRecordedSettlementOf(String amount) {
    return 'Recorded settlement of $amount.';
  }

  @override
  String get splitSharesAllocationsUpper => 'SHARES ALLOCATIONS';

  @override
  String get splitCreatorAdmin => 'Creator & Admin';

  @override
  String get splitHintFamilyCouple => 'e.g. Family, Couple, Roommates';

  @override
  String get splitPairCombineNameOptional => 'Pair / Combine Name (Optional)';

  @override
  String splitTypeLabel(String type) {
    return '$type Split';
  }

  @override
  String splitMembersCount(int count) {
    return '$count Members';
  }

  @override
  String get splitSortName => 'Name';

  @override
  String get splitErrPasswordsMismatch => 'Passwords do not match.';

  @override
  String splitTicketCreated(String title) {
    return 'Split ticket \'$title\' created.';
  }

  @override
  String splitPinnedCount(int count) {
    return 'Pinned ($count)';
  }

  @override
  String splitChargedPaidLine(String charged, String paid) {
    return 'Charged $charged, Paid $paid';
  }

  @override
  String get splitSavePairCombine => 'Save Pair / Combine';

  @override
  String get splitTicketTitleHint => 'Ticket title';

  @override
  String get splitNoActiveTicketsDesc =>
      'Create a new split ticket to begin tracking collaborative expenses with your co-workers.';

  @override
  String get splitFillShareAmount => 'Fill Share Amount';

  @override
  String get splitErrSelect2Members => 'Select 2 or more members to combine.';

  @override
  String get splitSettlementRemoved => 'Settlement removed.';

  @override
  String get splitMakeAdmin => 'Make Admin';

  @override
  String get splitInviteMemberTitle => 'Invite Member to Split';

  @override
  String get splitHintRahulSharma => 'e.g. Rahul Sharma';

  @override
  String get splitCopyStatementSummary => 'Copy Statement Summary';

  @override
  String get splitExpenseAdded => 'Expense added.';

  @override
  String get splitExpenseRemoved => 'Expense removed.';

  @override
  String get splitNoExpensesRecordedYet => 'No expenses recorded yet';

  @override
  String splitCurrencyGroupUpper(String currency) {
    return '$currency GROUP';
  }

  @override
  String get splitHintMin4Chars => 'Enter at least 4 characters';

  @override
  String get splitPinToTop => 'Pin to top';

  @override
  String get splitAllAllocationsMatch =>
      'All allocations match total perfectly!';

  @override
  String get splitTicketTitleUpper => 'TICKET TITLE';

  @override
  String get splitSelectAccountBody =>
      'Choose an active account in the top bar to load and manage split expenses.';

  @override
  String get splitNoExpensesDesc =>
      'Click \"+ Add Expense\" to record dinners, travel costs, or team bills in this split ticket.';

  @override
  String get splitSettle => 'Settle';

  @override
  String get splitErrEnterTicketTitle => 'Please enter a ticket title.';

  @override
  String get splitNormalDownload => 'Normal Download';

  @override
  String get splitMemberNameOptionalUpper => 'MEMBER NAME (OPTIONAL)';

  @override
  String get splitPermEditDesc => 'Can record & add expenses';

  @override
  String get splitPreparing => 'Preparing...';

  @override
  String get splitShareWhatsApp => 'Share via WhatsApp';

  @override
  String get splitErrFailedAddExpense => 'Failed to add expense.';

  @override
  String get splitHintGoaTrip => 'e.g. Goa Trip, Office lunch split';

  @override
  String get splitFailedLoadTickets => 'Failed to load split tickets.';

  @override
  String get splitPairCombineMembersTitle => 'Pair / Combine Members';

  @override
  String splitCappedAtDebt(String debt) {
    return 'Capped at debtor\'s net outstanding debt ($debt)';
  }

  @override
  String get splitMemberPermsUpdated => 'Member permissions updated.';

  @override
  String get splitFilterSortTooltip => 'Filter & Sort';

  @override
  String get splitEditExpenseTitle => 'Edit Expense';

  @override
  String get splitHintDinnerUber => 'e.g. Dinner, Uber, Flight ticket';

  @override
  String get splitNoSettlementsYet => 'No settlements recorded yet';

  @override
  String get splitAcceptAndJoin => 'Accept & Join';

  @override
  String get splitExpenseUpdated => 'Expense updated.';

  @override
  String splitActiveParenCount(int count) {
    return 'Active ($count)';
  }

  @override
  String get splitNoActiveTickets => 'No Active Split Tickets';

  @override
  String get splitErrEnterValidAmount => 'Enter a valid amount.';

  @override
  String get splitNewTicket => 'New Split Ticket';

  @override
  String get splitShareAllocationsUpper => 'SHARE ALLOCATIONS';

  @override
  String get splitJoined => 'Joined';

  @override
  String get splitPasswordProtectedSub =>
      'Encrypt locally in your browser. Requires this password to open.';

  @override
  String get splitSortedByPrefix => 'Sorted by: ';

  @override
  String get splitTitle => 'Splitwise & Collect';

  @override
  String splitInvitationResentTo(String email) {
    return 'Invitation resent to $email.';
  }

  @override
  String get splitPairCombineDesc =>
      'One person handles payments for 2+ members; final split divides equally among them.';

  @override
  String get splitTicketDeleted => 'Ticket deleted.';

  @override
  String get splitTicketUpdated => 'Ticket updated.';

  @override
  String splitPaidBy(String name) {
    return 'Paid by $name';
  }

  @override
  String get splitFilterExpensesHint => 'Filter expenses...';

  @override
  String get splitViewOnly => 'View Only';

  @override
  String get splitSendInvitation => 'Send Invitation';

  @override
  String splitErrExceedsDebt(String debt) {
    return 'Amount cannot exceed outstanding debt ($debt).';
  }

  @override
  String get splitMemberShareUpper => 'MEMBER SHARE';

  @override
  String get splitErrUpdateExpense => 'Could not update expense.';

  @override
  String splitAcceptedInviteFor(String name) {
    return 'Accepted invite for $name.';
  }

  @override
  String get splitErrRecordSettlement =>
      'Could not record settlement. Please try again.';

  @override
  String splitDeclinedCount(int count) {
    return 'Declined ($count)';
  }

  @override
  String get splitRecordExpenseTitle => 'Record Expense';

  @override
  String get splitEquallyBtn => 'Split Equally';

  @override
  String get splitAcceptOnBehalf => 'Accept on Behalf';

  @override
  String get splitAddExpenseBtn => 'Add Expense';

  @override
  String get splitNormalDownloadSub => 'Download the original document.';

  @override
  String get splitStrictlyBnxmail => 'Strictly @bnxmail.com';

  @override
  String get splitHintParticipantJohn => 'Participant Name (e.g. John Doe)';

  @override
  String get splitErrSelectWhoPaid => 'Select who paid.';

  @override
  String splitDeclinedTitle(String title) {
    return 'Declined \"$title\".';
  }

  @override
  String get splitRecordSettlement => 'Record Settlement';

  @override
  String get splitMemberEmailUpper =>
      'MEMBER EMAIL ADDRESS (@BNXMAIL.COM STRICTLY REQUIRED)';

  @override
  String get splitErrValidAmountGtZero => 'Enter a valid amount > ₹0.';

  @override
  String get splitCustomizeSharesBtn => 'Customize Shares';

  @override
  String get splitSimplifiedDebtsUpper => 'SIMPLIFIED DEBTS';

  @override
  String get splitSetPasswordUpper => 'SET PASSWORD *';

  @override
  String get splitOnlyBnxAllowed =>
      'Only @bnxmail.com email addresses are allowed.';

  @override
  String splitSettledCount(int count) {
    return 'Settled ($count)';
  }

  @override
  String get splitAmountInrLabel => 'Amount (₹)';

  @override
  String get splitGroupCurrencyUpper => 'GROUP CURRENCY';

  @override
  String get splitErrDownloadPdf => 'Failed to download PDF.';

  @override
  String get splitConfirmPasswordUpper => 'CONFIRM PASSWORD *';

  @override
  String get splitInviteMemberBtn => '+ Invite Member';

  @override
  String get splitPairCombine => 'Pair / Combine';

  @override
  String get splitResendInvite => 'Resend Invite';

  @override
  String splitTotalWithDate(String amount, Object date) {
    return 'Total: $amount • $date';
  }

  @override
  String get splitErrEnterBothNameEmail =>
      'Enter both participant name and @bnxmail.com email.';

  @override
  String get splitAllSettledForExpense =>
      'All balances settled for this expense';

  @override
  String get splitErrSettlementPositive =>
      'Enter a valid settlement amount > ₹0.';

  @override
  String get splitSelectMembersFirst => 'Select members first';

  @override
  String get splitErrEnterDesc => 'Enter a description.';

  @override
  String splitMembersBalancesCount(int count) {
    return 'Members & Balances ($count)';
  }

  @override
  String splitRequestRole(String role) {
    return 'Split Request: $role';
  }

  @override
  String get splitSecureDownload => 'Secure Download';

  @override
  String get splitShareStatement => 'Share Statement';

  @override
  String get splitCustomSettlementSub =>
      'Settle debt linked to a specific purchase';

  @override
  String get splitOptionalDetails => 'Optional details';

  @override
  String get splitMemberSingular => 'member';

  @override
  String get splitSelect2MoreMembers => 'Select 2 or more members to combine *';

  @override
  String splitAllBalancesSimplified(int count) {
    return 'All balances simplified for $count expenses';
  }

  @override
  String get splitPermAdminDesc => 'Full admin access & controls';

  @override
  String get splitSplittingProtocol => 'Splitting Protocol';

  @override
  String splitRemainingToAllocate(String amount) {
    return 'Remaining to allocate: ₹$amount';
  }

  @override
  String get splitShareEmail => 'Share via Email';

  @override
  String get splitOwnerAdmin => 'Owner & Admin';

  @override
  String get splitAddParticipantFirst =>
      'Add a participant to this ticket before recording an expense.';

  @override
  String get splitErrEnterExpenseDesc => 'Enter an expense description.';

  @override
  String get splitPasswordProtectedDownload => 'Password Protected Download';

  @override
  String get splitStatus => 'Status';

  @override
  String get splitTotalGroupOutlayUpper => 'TOTAL GROUP OUTLAY';

  @override
  String get splitErrCreateTicket =>
      'Failed to create split ticket. Please try again.';

  @override
  String get splitLogExpense => 'Log Expense';

  @override
  String get splitSettlementRecorded => 'Settlement recorded.';

  @override
  String get splitStatementCopied => 'Statement summary copied to clipboard!';

  @override
  String get splitMoreSharingOptions => 'More Sharing Options';

  @override
  String get splitParticipantAlreadyAdded => 'Participant already added.';

  @override
  String splitGroupsCount(int count) {
    return '$count Groups';
  }

  @override
  String get splitReset => 'Reset';

  @override
  String get splitAesNote =>
      'Encrypted locally with AES-256. Passwords are never saved or sent to any server.';

  @override
  String get splitCustomPay => 'Custom Pay';

  @override
  String get splitAdminCreatorUpper => 'ADMIN / CREATOR';

  @override
  String get splitOutstandingDebtUpper => 'OUTSTANDING DEBT';

  @override
  String get splitDownloadDocument => 'Download Document';

  @override
  String get splitEqualSplit => 'Equal Split';

  @override
  String get splitCreateTicketBtn => 'Create Ticket';

  @override
  String get splitUploadReceiptPrompt =>
      'Click to upload invoice / receipt copy';

  @override
  String get splitSettlementAmountUpper => 'SETTLEMENT AMOUNT (₹)';

  @override
  String get splitNoExpensesFound => 'No Expenses Found';

  @override
  String get splitAttachExpensesUpper => 'ATTACH YOUR EXPENSES';

  @override
  String get splitNoDescProvided => 'No description provided.';

  @override
  String get splitErrTicketTitleRequired => 'Ticket title is required.';

  @override
  String get splitMemberPlural => 'members';

  @override
  String get splitYou => 'You';

  @override
  String splitOwes(String from, String to) {
    return '$from owes $to';
  }

  @override
  String get splitEditTicket => 'Edit Ticket';

  @override
  String get splitSortBy => 'Sort By';

  @override
  String get splitHintReenterPass => 'Re-enter password';

  @override
  String splitAllCount(int count) {
    return 'All ($count)';
  }

  @override
  String splitSessionsCount(int count) {
    return '$count Sessions';
  }

  @override
  String get splitExpenseDescription => 'Expense Description';

  @override
  String get splitDescriptionUpper => 'DESCRIPTION';

  @override
  String get splitEditAccess => 'Edit Access';

  @override
  String get reportTitle => 'Financial Reports';

  @override
  String get reportSubtitle =>
      'Comprehensive insights into your personal finances, spending, savings, investments and financial commitments.';

  @override
  String get reportTotalExpenses => 'Total Expenses';

  @override
  String get reportNetSavings => 'Net Savings';

  @override
  String get reportNetSavingsUpper => 'NET SAVINGS';

  @override
  String get reportAllReports => 'All Reports';

  @override
  String get reportCatIncomeExpenses => 'Income & Expenses';

  @override
  String get reportCatFinancialPlanning => 'Financial Planning';

  @override
  String get reportCatInvestments => 'Investments';

  @override
  String get reportCatTaxDeductions => 'Tax & Deductions';

  @override
  String get reportCatPaymentsTransactions => 'Payments & Transactions';

  @override
  String get reportCatPurchasesLoyalty => 'Purchases & Loyalty';

  @override
  String get reportCatRenewalsBills => 'Renewals & Bills';

  @override
  String get reportViewReportArrow => 'View Report →';

  @override
  String get reportIncomeStatementTitle => 'Income Statement';

  @override
  String get reportIncomeStatementDesc =>
      'Detailed income records with source, category, date, payment method and amount.';

  @override
  String get reportExpenseStatementTitle => 'Expense Statement';

  @override
  String get reportExpenseStatementDesc =>
      'Detailed expense records with source, category, date, payment method and amount.';

  @override
  String get reportIncomeVsExpenseTitle => 'Income vs Expense';

  @override
  String get reportIncomeVsExpenseDesc =>
      'Compare total income, total expenses and remaining savings.';

  @override
  String get reportCategoryExpensesTitle => 'Category-wise Expenses';

  @override
  String get reportCategoryExpensesDesc =>
      'Analyze expenses grouped by category.';

  @override
  String get reportIncomeSourceTitle => 'Income Source Analysis';

  @override
  String get reportIncomeSourceDesc =>
      'Analyze income generated from different income sources.';

  @override
  String get reportAccountBalanceTitle => 'Account Balance Report';

  @override
  String get reportAccountBalanceDesc =>
      'Display account-wise balances and total available balance.';

  @override
  String get reportBudgetVsActualTitle => 'Budget vs Actual';

  @override
  String get reportBudgetVsActualDesc =>
      'Compare allocated budgets with actual expenses and remaining budget.';

  @override
  String get reportSavingsReportTitle => 'Savings Report';

  @override
  String get reportSavingsReportDesc =>
      'Analyze income, expenses, net savings and savings trends.';

  @override
  String get reportGoalsReportTitle => 'Financial Goals Report';

  @override
  String get reportGoalsReportDesc =>
      'Display goal amounts, saved amounts, remaining amounts and completion progress.';

  @override
  String get reportNetWorthReportTitle => 'Net Worth Report';

  @override
  String get reportNetWorthReportDesc =>
      'Display assets, liabilities and calculated net worth.';

  @override
  String get reportInvestmentPortfolioDesc =>
      'Display investment holdings, invested amounts and current values.';

  @override
  String get reportInvestmentPerfTitle => 'Investment Performance';

  @override
  String get reportInvestmentPerfDesc =>
      'Display investment profit, loss, returns and available historical performance.';

  @override
  String get reportTaxDeductionsTitle => 'Tax & Deductions Report';

  @override
  String get reportTaxDeductionsDesc =>
      'Display gross annual income, tax regime, eligible deductions, taxable income and estimated tax.';

  @override
  String get reportTdsTaxTitle => 'TDS & Tax Payment Report';

  @override
  String get reportTdsTaxDesc =>
      'Display TDS, advance tax, self-assessment tax, total tax paid, due amount and potential refund.';

  @override
  String get reportTransactionStatementTitle => 'Transaction Statement';

  @override
  String get reportTransactionStatementDesc =>
      'Display detailed transaction records and payment information.';

  @override
  String get reportReceivablesTitle => 'Receivables Report';

  @override
  String get reportReceivablesDesc =>
      'Display amounts to be received, received amounts and outstanding balances.';

  @override
  String get reportPayablesTitle => 'Payables Report';

  @override
  String get reportPayablesDesc =>
      'Display amounts to be paid, paid amounts and outstanding balances.';

  @override
  String get reportPersonalLendingTitle => 'Personal Lending Statement';

  @override
  String get reportPersonalLendingDesc =>
      'Display personal lending, borrowing, repayments and outstanding balances.';

  @override
  String get reportSplitCollectTitle => 'Split & Collect Report';

  @override
  String get reportSplitCollectDesc =>
      'Display shared expenses, participant contributions, collected amounts and pending settlements.';

  @override
  String get reportPurchaseHistoryTitle => 'Purchase History';

  @override
  String get reportPurchaseHistoryDesc =>
      'Display purchase records, store details, invoice information and purchase amounts.';

  @override
  String get reportLoyaltyPointsTitle => 'Loyalty Points Report';

  @override
  String get reportLoyaltyPointsDesc =>
      'Display earned, redeemed and available loyalty points.';

  @override
  String get reportRenewalStatusTitle => 'Renewal Status Report';

  @override
  String get reportRenewalStatusDesc =>
      'Display active, expiring soon and expired renewal records.';

  @override
  String get reportUpcomingRenewalTitle => 'Upcoming Renewal Costs';

  @override
  String get reportUpcomingRenewalDesc =>
      'Display upcoming renewals, renewal dates and expected renewal expenses.';

  @override
  String get reportBillsScheduledTitle => 'Bills & Scheduled Payments';

  @override
  String get reportBillsScheduledDesc =>
      'Display upcoming bills, scheduled payments, completed payments and overdue amounts.';

  @override
  String get reportFinanceAnalytics => 'Finance Analytics';

  @override
  String get reportIncomeVsExpenseComp => 'Income vs Expense comparison';

  @override
  String get reportIncomeAndExpensesOpt => 'Income and expenses';

  @override
  String get reportIncomeOnlyOpt => 'Income only';

  @override
  String get reportExpensesOnlyOpt => 'Expenses only';

  @override
  String get reportInteractiveAnalytics => 'Interactive Analytics';

  @override
  String get reportCategoryBreakdown => 'Category Breakdown';

  @override
  String get reportMonthlySavingsGrowth => 'Monthly Savings Growth';

  @override
  String get reportNoExpenseCats => 'No expense categories recorded yet.';

  @override
  String get reportNoCatEntriesYear =>
      'No category entries recorded for selected year.';

  @override
  String get reportNoMonthlyRecordsYear =>
      'No monthly inflow or expense records found for selected year.';

  @override
  String get reportReportsEngine => 'Reports Engine';

  @override
  String get reportMonthlyReport => 'Monthly Report';

  @override
  String get reportQuarterlyReport => 'Quarterly Report';

  @override
  String get reportAnnualReport => 'Annual Report';

  @override
  String get reportMonthlyStmtSummary => 'Monthly Statement Summary';

  @override
  String get reportQuarterlyStmtSummary => 'Quarterly Statement Summary';

  @override
  String get reportAnnualStmtSummary => 'Annual Statement Summary';

  @override
  String get reportGeneratedDynamic => 'Generated dynamically via CLIKS Books';

  @override
  String get reportIncomeSummaryUpper => 'INCOME SUMMARY';

  @override
  String get reportExpenseSummaryUpper => 'EXPENSE SUMMARY';

  @override
  String get reportSavingsSummaryUpper => 'SAVINGS SUMMARY';

  @override
  String get reportBudgetSummaryUpper => 'BUDGET SUMMARY';

  @override
  String get reportNoTxnHistory =>
      'No transaction history found for selected timeframe.';

  @override
  String get reportExportCsv => 'Export CSV';

  @override
  String get reportExportExcel => 'Export Excel';

  @override
  String get reportExportPdf => 'Export PDF';

  @override
  String get reportExportPdfPrint => 'Export PDF / Print';

  @override
  String get reportPrint => 'Print';

  @override
  String get reportLocalPreviewNote =>
      'Generated locally from CLIKS Books records (UI-only export preview).';

  @override
  String get reportCopySummary => 'Copy Summary';

  @override
  String reportSummaryCopied(String mode) {
    return '$mode summary copied to clipboard.';
  }

  @override
  String reportExportedFeedback(String format, String title) {
    return '$title exported ($format).';
  }

  @override
  String reportStmtCsvExported(String period) {
    return '$period CSV exported.';
  }

  @override
  String reportStmtExcelExported(String period) {
    return '$period Excel exported.';
  }

  @override
  String reportMonthlyStatementTitle(String period) {
    return 'Monthly Statement ($period)';
  }

  @override
  String reportMonthlyStatementDesc(String period) {
    return 'Monthly financial statement for $period.';
  }

  @override
  String get reportCsvBooksStatement => 'CLIKS Books Statement';

  @override
  String get reportCsvIncomeSummary => 'Income Summary';

  @override
  String get reportCsvExpenseSummary => 'Expense Summary';

  @override
  String get reportCsvSavingsSummary => 'Savings Summary';

  @override
  String get reportCsvBudgetSummary => 'Budget Summary';

  @override
  String get reportCsvColTitle => 'Title';

  @override
  String get reportCsvColPaymentMode => 'Payment Mode';

  @override
  String get reportCsvColAmountInr => 'Amount (INR)';

  @override
  String get reportCardStock => 'Stock';

  @override
  String get reportCardTotalItems => 'Total Items';

  @override
  String get reportCardTotalValue => 'Total Value';

  @override
  String get reportCardLowStock => 'Low Stock';

  @override
  String reportCardLowStockItems(int count) {
    return '$count Items';
  }

  @override
  String get reportCardPeople => 'People';

  @override
  String get reportCardTotalContacts => 'Total Contacts';

  @override
  String get reportCardToReceive => 'To Receive';

  @override
  String get reportCardToPay => 'To Pay';

  @override
  String get reportCardFinance => 'Finance';

  @override
  String get reportCardTracking => 'Tracking';

  @override
  String get reportCardActive => 'Active';

  @override
  String get reportCardUpdates => 'Updates';

  @override
  String get reportCardRealtime => 'Real-time';

  @override
  String get reportCardFinancialContacts => 'Financial Contacts';

  @override
  String get reportCardBankers => 'Bankers';

  @override
  String get reportCardAdvisors => 'Advisors';

  @override
  String get reportCardAuditors => 'Auditors';

  @override
  String get reportViewDetails => 'View Details';

  @override
  String get reportPdfFinancialOverview => 'Financial Overview';

  @override
  String get reportPdfMetric => 'Metric';

  @override
  String get reportPdfValue => 'Value';

  @override
  String get reportPdfIncomeEntries => 'Income Entries';

  @override
  String get reportPdfExpenseEntries => 'Expense Entries';

  @override
  String get reportPdfRecentIncome => 'Recent Income Records';

  @override
  String get reportPdfRecentExpense => 'Recent Expense Records';

  @override
  String get reportPdfSource => 'Source';

  @override
  String get reportPdfCategory => 'Category';

  @override
  String get reportPdfMode => 'Mode';

  @override
  String get reportPdfDescription => 'Description';

  @override
  String get reportAllCategories => 'All Categories';

  @override
  String get reportAllSources => 'All Sources';

  @override
  String get reportAllStatuses => 'All Statuses';

  @override
  String get reportAllRecords => 'All Records';

  @override
  String get reportStatusUpcoming => 'Upcoming';

  @override
  String get reportStatusCompleted => 'Completed';

  @override
  String get reportStatusOverdue => 'Overdue';

  @override
  String get reportStatusExpiringSoon => 'Expiring Soon';

  @override
  String get reportStatusExpired => 'Expired';

  @override
  String get reportAllDates => 'All Dates';

  @override
  String get reportStart => 'Start';

  @override
  String get reportEnd => 'End';

  @override
  String get reportAllFinancialYears => 'All Financial Years';

  @override
  String get reportAllRegimes => 'All Regimes';

  @override
  String get reportNewRegime => 'New Regime';

  @override
  String get reportOldRegime => 'Old Regime';

  @override
  String get reportDatePlaceholder => 'dd-mm-yyyy';

  @override
  String get reportPeriod => 'Period';

  @override
  String get reportTo => 'to';

  @override
  String get reportVisualizationView => 'Visualization view';

  @override
  String get reportTabularView => 'Tabular View';

  @override
  String get reportIntegratedGraphView => 'Integrated Graph View';

  @override
  String get reportDualSplitView => 'Dual Split View';

  @override
  String get reportTotalRecordsColon => 'Total Records:';

  @override
  String get reportTotalIncomeColon => 'Total Income:';

  @override
  String get reportTotalExpensesColon => 'Total Expenses:';

  @override
  String get reportCategoriesColon => 'Categories:';

  @override
  String get reportSourcesColon => 'Sources:';

  @override
  String get reportTotalAccountsColon => 'Total Accounts:';

  @override
  String get reportTotalAvailBalColon => 'Total Available Balance:';

  @override
  String get reportTotalProfitLossColon => 'Total Profit / Loss:';

  @override
  String get reportOverallReturnColon => 'Overall Return:';

  @override
  String get reportTaxYearsColon => 'Tax Years:';

  @override
  String get reportTotalEstTaxColon => 'Total Estimated Tax:';

  @override
  String get reportActiveColon => 'Active:';

  @override
  String get reportExpiringSoonColon => 'Expiring Soon:';

  @override
  String get reportExpiredColon => 'Expired:';

  @override
  String get reportUpcomingRenewalsColon => 'Upcoming Renewals:';

  @override
  String get reportExpectedRenewalCostColon => 'Expected Renewal Cost:';

  @override
  String get reportUpcomingColon => 'Upcoming:';

  @override
  String get reportCompletedColon => 'Completed:';

  @override
  String get reportOverdueColon => 'Overdue:';

  @override
  String get reportTotalTxnsColon => 'Total Transactions:';

  @override
  String get reportTotalVolumeColon => 'Total Volume:';

  @override
  String get reportTotalOutstandingColon => 'Total Outstanding:';

  @override
  String get reportTotalObligationsColon => 'Total Obligations:';

  @override
  String get reportTotalOutPayablesColon => 'Total Outstanding Payables:';

  @override
  String get reportTotalLentColon => 'Total Lent:';

  @override
  String get reportTotalBorrowedColon => 'Total Borrowed:';

  @override
  String get reportNetPositionColon => 'Net Position:';

  @override
  String get reportTotalSharedColon => 'Total Shared:';

  @override
  String get reportPendingSettlementsColon => 'Pending Settlements:';

  @override
  String get reportNetSavingsColon => 'Net Savings:';

  @override
  String reportPeriodLabel(String period) {
    return 'Period: $period';
  }

  @override
  String get reportChartBar => 'Bar';

  @override
  String get reportChartLine => 'Line';

  @override
  String get reportChartPie => 'Pie';

  @override
  String get reportAxisBalance => 'Balance';

  @override
  String get reportAxisInvested => 'Invested';

  @override
  String get reportAxisTaxableIncome => 'Taxable Income';

  @override
  String get reportAxisExpectedCost => 'Expected Cost';

  @override
  String get reportAxisRenewals => 'Renewals';

  @override
  String get reportAxisVolume => 'Volume';

  @override
  String get reportAxisOutstanding => 'Outstanding';

  @override
  String get reportAxisCollected => 'Collected';

  @override
  String get reportAxisCurrentValue => 'Current Value';

  @override
  String get reportAxisEstimatedTax => 'Estimated Tax';

  @override
  String get reportAxisPending => 'Pending';

  @override
  String get reportAxisAccountName => 'Account Name';

  @override
  String get reportAxisHolding => 'Holding';

  @override
  String get reportAxisRenewal => 'Renewal';

  @override
  String get reportAxisPerson => 'Person';

  @override
  String get reportAxisLender => 'Lender / Counterparty';

  @override
  String get reportAxisDirection => 'Direction';

  @override
  String get reportAxisSplit => 'Split';

  @override
  String get reportAxisFinancialYear => 'Financial Year';

  @override
  String get reportAxisStatus => 'Status';

  @override
  String get reportNoData => 'No data';

  @override
  String get reportNoRecordsPeriod =>
      'No records found for the selected period.';

  @override
  String get reportNoExpenseRecords => 'No expense records found.';

  @override
  String get reportAboutChart => 'About this chart';

  @override
  String get reportChartDescCategoryExp =>
      'See total spending in each expense category. Pie segments show each category\'s share of positive spending.';

  @override
  String get reportChartDescIncomeSrc =>
      'Compare income from each source and see how much each contributes to the total.';

  @override
  String get reportChartDescAccountBal =>
      'Compare available balances across the selected accounts.';

  @override
  String get reportChartDescInvestment =>
      'Compare the invested amount with the current value of each holding.';

  @override
  String get reportChartDescTax =>
      'Compare taxable income with estimated tax by financial year and selected regime.';

  @override
  String get reportChartDescRenewalStatus =>
      'Count renewals by active, expiring soon and expired status.';

  @override
  String get reportChartDescUpcomingRenewal =>
      'Compare expected costs across upcoming renewals in the selected period.';

  @override
  String get reportChartDescBills =>
      'Compare scheduled payment amounts by status for the selected dates.';

  @override
  String get reportChartDescTxn =>
      'Review transaction volume by month for the selected categories and date range.';

  @override
  String get reportChartDescReceivables =>
      'Compare outstanding balances owed to you by contact.';

  @override
  String get reportChartDescPayables =>
      'Compare outstanding balances you owe to lenders and other counterparties.';

  @override
  String get reportChartDescLending =>
      'Compare the total amounts lent and borrowed for the selected period and status.';

  @override
  String get reportChartDescSplit =>
      'Compare amounts collected with balances still pending for each split.';

  @override
  String get reportChartDescExpenseStmt =>
      'Monthly totals show spending in the selected categories and date range.';

  @override
  String get reportChartDescIncomeVsExp =>
      'Compare income and expenses side by side for each month.';

  @override
  String get reportChartDescIncomeStmt =>
      'Monthly totals show income from the selected sources and date range.';

  @override
  String get reportSegments => 'Segments';

  @override
  String reportNotRepresented(String amount) {
    return 'Not represented (₹$amount)';
  }

  @override
  String get reportColEntries => 'ENTRIES';

  @override
  String get reportColShare => 'SHARE';

  @override
  String get reportColTotalSpent => 'TOTAL SPENT';

  @override
  String get reportColIncomeSource => 'INCOME SOURCE';

  @override
  String get reportColTotalIncome => 'TOTAL INCOME';

  @override
  String get reportColAccountName => 'ACCOUNT NAME';

  @override
  String get reportColAccountType => 'ACCOUNT TYPE';

  @override
  String get reportColBalance => 'BALANCE';

  @override
  String get reportColHolding => 'HOLDING';

  @override
  String get reportColInvested => 'INVESTED';

  @override
  String get reportColCurrentValue => 'CURRENT VALUE';

  @override
  String get reportColProfitLoss => 'PROFIT / LOSS';

  @override
  String get reportColReturnPct => 'RETURN %';

  @override
  String get reportColFinancialYear => 'FINANCIAL YEAR';

  @override
  String get reportColRegime => 'REGIME';

  @override
  String get reportColGrossIncome => 'GROSS INCOME';

  @override
  String get reportColEligibleDeductions => 'ELIGIBLE DEDUCTIONS';

  @override
  String get reportColTaxableIncome => 'TAXABLE INCOME';

  @override
  String get reportColRenewalName => 'RENEWAL NAME';

  @override
  String get reportColExpiryDate => 'EXPIRY DATE';

  @override
  String get reportColStatus => 'STATUS';

  @override
  String get reportColRenewal => 'RENEWAL';

  @override
  String get reportColRenewalDate => 'RENEWAL DATE';

  @override
  String get reportColBillingCycle => 'BILLING CYCLE';

  @override
  String get reportColExpectedCost => 'EXPECTED COST';

  @override
  String get reportColBillPayment => 'BILL / PAYMENT';

  @override
  String get reportColDueDate => 'DUE DATE';

  @override
  String get reportColDescription => 'DESCRIPTION';

  @override
  String get reportColType => 'TYPE';

  @override
  String get reportColPerson => 'PERSON';

  @override
  String get reportColToReceive => 'TO RECEIVE';

  @override
  String get reportColReceived => 'RECEIVED';

  @override
  String get reportColOutstanding => 'OUTSTANDING';

  @override
  String get reportColLenderCounterparty => 'LENDER / COUNTERPARTY';

  @override
  String get reportColTotalPayable => 'TOTAL PAYABLE';

  @override
  String get reportColPaid => 'PAID';

  @override
  String get reportColDirection => 'DIRECTION';

  @override
  String get reportColGroupExpense => 'GROUP / EXPENSE';

  @override
  String get reportColTotalShared => 'TOTAL SHARED';

  @override
  String get reportColCollected => 'COLLECTED';

  @override
  String get reportColPending => 'PENDING';

  @override
  String get reportColPeriod => 'PERIOD';

  @override
  String get reportColIncome => 'INCOME';

  @override
  String get reportColExpenses => 'EXPENSES';

  @override
  String get reportColRemainingSavings => 'REMAINING SAVINGS';

  @override
  String get reportColDescPayee => 'DESCRIPTION / PAYEE';

  @override
  String get reportColPaymentMethod => 'PAYMENT METHOD';

  @override
  String get reportColSource => 'SOURCE';

  @override
  String get falcTitle => 'Falc';

  @override
  String get falcSubtitle =>
      'Calculate, compare and plan your personal finances.';

  @override
  String get falcSearchHint => 'Search calculators...';

  @override
  String get falcFilterByCategory => 'Filter by Category';

  @override
  String get falcAllCalculators => 'All Calculators';

  @override
  String get falcNoCalculatorsFound => 'No calculators found';

  @override
  String get falcCalculate => 'Calculate';

  @override
  String get falcCatLoanDebt => 'Loan & Debt';

  @override
  String get falcCatSavingsInvestment => 'Savings & Investment';

  @override
  String get falcCatTaxSalary => 'Tax & Salary';

  @override
  String get falcCatFinancialPlanning => 'Financial Planning';

  @override
  String get falcCatDailyFinance => 'Daily Finance';

  @override
  String get falcHintAmount => 'Enter amount';

  @override
  String get falcHintRate => 'Enter percentage';

  @override
  String get falcHintCount => 'Enter whole number';

  @override
  String get falcHintValue => 'Enter a value';

  @override
  String get falcHintYears => 'Enter years';

  @override
  String get falcHintMonths => 'Enter months';

  @override
  String get falcHintSelectOption => 'Select an option';

  @override
  String get falcDefaultAssumptions =>
      'Illustrative estimate. Actual terms may differ.';

  @override
  String get falcErrRequired => 'This field is required.';

  @override
  String get falcErrValidNumber => 'Enter a valid number.';

  @override
  String get falcErrWholeNumber => 'Enter a whole number.';

  @override
  String get falcErrValidOption => 'Choose a valid option.';

  @override
  String falcErrRange(String min, String max) {
    return 'Enter a value from $min to $max.';
  }

  @override
  String get falcErrExceedsLimits =>
      'This calculation exceeds supported limits. Reduce the input values.';

  @override
  String get falcErrOutsideRange =>
      'A calculation value is outside the supported range.';

  @override
  String get falcErrInvalidNumberFormat =>
      'A calculation contains an invalid number format.';

  @override
  String get falcErrCalcFailed =>
      'Calculation failed. Check the values and try again.';

  @override
  String get falcCalcNotAvailable => 'This calculator is not available.';

  @override
  String get falcExportError =>
      'Unable to export or print the report. Please try again.';

  @override
  String get falcFinancialBaseline => 'Financial Baseline';

  @override
  String get falcRunSimulation => 'Run Simulation';

  @override
  String get falcVisualBreakdown => 'Visual Breakdown';

  @override
  String get falcNoResultsToChart => 'No results to chart yet.';

  @override
  String get falcCsvExportCompleted => 'CSV export completed.';

  @override
  String get falcPdfProtectedExportCompleted =>
      'Password-protected PDF export completed.';

  @override
  String get falcPdfExportCompleted => 'PDF export completed.';

  @override
  String get falcPdfExportCancelled => 'PDF export cancelled.';

  @override
  String get falcPrintAccepted => 'Print request accepted.';

  @override
  String get falcPrintCancelled => 'Printing cancelled.';

  @override
  String get falcChartCashVsEmi => 'Cash vs EMI Lifetime Cost';

  @override
  String get falcChartCashBalance =>
      'Cash Balance Before and Immediately After Purchase';

  @override
  String get falcChartProjected30Day => 'Projected 30-Day Cash Flow';

  @override
  String get falcCashPurchase => 'Cash Purchase';

  @override
  String get falcEmiPurchase => 'EMI Purchase';

  @override
  String get falcBeforePurchase => 'Before Purchase';

  @override
  String get falcImmediatelyAfter => 'Immediately After';

  @override
  String get falcCashScenario => 'Cash Scenario';

  @override
  String get falcEmiScenario => 'EMI Scenario';

  @override
  String get falcPrincipal => 'Principal';

  @override
  String get falcInterest => 'Interest';

  @override
  String get falcDeposited => 'Deposited';

  @override
  String get falcOriginalInterest => 'Original Interest';

  @override
  String get falcWithPrepayment => 'With Prepayment';

  @override
  String get falcLoanATotal => 'Loan A Total';

  @override
  String get falcLoanBTotal => 'Loan B Total';

  @override
  String get falcEstReturns => 'Est. Returns';

  @override
  String get falcNeeds => 'Needs';

  @override
  String get falcWants => 'Wants';

  @override
  String get falcSavings => 'Savings';

  @override
  String get falcInterestRatePa => 'Interest Rate (p.a.)';

  @override
  String get falcInterestShare => 'Interest Share';

  @override
  String get falcParticularsUpper => 'PARTICULARS';

  @override
  String get falcCashPurchaseUpper => 'CASH PURCHASE';

  @override
  String get falcEmiPurchaseUpper => 'EMI PURCHASE';

  @override
  String get falcDifferenceUpper => 'DIFFERENCE';

  @override
  String get falcRunSimPrompt =>
      'Run a simulation to compare purchase costs and cash flow.';

  @override
  String get falcImmediatePayment => 'Immediate Payment';

  @override
  String get falcProjectedBalance30 => 'Projected Balance (30 Days)';

  @override
  String get falcRemainingAfterReserve => 'Remaining Available (After Reserve)';

  @override
  String get falcYearUpper => 'YEAR';

  @override
  String get falcAgeUpper => 'AGE';

  @override
  String get falcOpeningBalanceUpper => 'OPENING BALANCE';

  @override
  String get falcAnnualInvestmentUpper => 'ANNUAL INVESTMENT';

  @override
  String get falcCumulativeInvestmentUpper => 'CUMULATIVE INVESTMENT';

  @override
  String get falcAnnualReturnsUpper => 'ANNUAL RETURNS';

  @override
  String get falcClosingCorpusUpper => 'CLOSING CORPUS';

  @override
  String get falcEnterRetirementPrompt =>
      'Enter retirement assumptions to see the projection.';

  @override
  String get falcPeriodEndingUpper => 'PERIOD ENDING';

  @override
  String get falcContributionUpper => 'CONTRIBUTION';

  @override
  String get falcInterestReturnsUpper => 'INTEREST / RETURNS';

  @override
  String get falcAccumulatedBalanceUpper => 'ACCUMULATED BALANCE';

  @override
  String get falcNoProjections => 'No investment projections to display.';

  @override
  String falcYearN(int n) {
    return 'Year $n';
  }

  @override
  String falcMonthN(int n) {
    return 'Month $n';
  }

  @override
  String get falcPaymentUpper => 'PAYMENT';

  @override
  String get falcPrincipalPaidUpper => 'PRINCIPAL PAID';

  @override
  String get falcInterestPaidUpper => 'INTEREST PAID';

  @override
  String get falcBalanceUpper => 'BALANCE';

  @override
  String get falcNoRepayments => 'No repayments to display.';

  @override
  String get falcEmiScheduleError =>
      'Unable to generate the EMI repayment schedule.';

  @override
  String get falcEmiScheduleTitle => 'EMI Repayment Schedule';

  @override
  String get falcMonthUpper => 'MONTH';

  @override
  String get falcEmiUpper => 'EMI';

  @override
  String get falcTotalMonthsUpper => 'TOTAL MONTHS';

  @override
  String get falcMonthlyEmiUpper => 'MONTHLY EMI';

  @override
  String get falcTotalInterestUpper => 'TOTAL INTEREST';

  @override
  String get falcTotalRepaymentUpper => 'TOTAL REPAYMENT';

  @override
  String falcMonthsUnit(String count) {
    return '$count months';
  }

  @override
  String get falcPdfBrandHeading =>
      'CLIKS Personal Finance - Financial Reports';

  @override
  String get falcPdfReportDetailsUpper => 'REPORT DETAILS';

  @override
  String get falcPdfSectionUpper => 'SECTION';

  @override
  String get falcPdfMetricParamUpper => 'METRIC / PARAMETER';

  @override
  String get falcPdfValueUpper => 'VALUE';

  @override
  String get falcPdfInput => 'Input';

  @override
  String get falcPdfResult => 'Result';

  @override
  String get falcPdfBreakdown => 'Breakdown';

  @override
  String get falcPdfRepaymentSchedule => 'Repayment Schedule';

  @override
  String falcPdfFooterGenerated(String date) {
    return 'Generated $date | CLIKS Personal Finance';
  }

  @override
  String falcPdfPageOf(int page, int total) {
    return 'Page $page of $total';
  }

  @override
  String get falcPdfPeriodAllDates => 'Period: All Dates';

  @override
  String falcPdfScheduleRow(
    String emi,
    String interest,
    String principal,
    String balance,
  ) {
    return 'EMI: $emi; Principal Paid: $principal; Interest Paid: $interest; Balance: $balance';
  }

  @override
  String get falcCsvCalculator => 'Calculator';

  @override
  String get falcCsvSection => 'Section';

  @override
  String get falcCsvInputs => 'Inputs';

  @override
  String get falcCsvResults => 'Results';

  @override
  String get falcCsvExplanation => 'Explanation';

  @override
  String get falcCsvAssumptions => 'Assumptions';

  @override
  String get falcCalcEmiTitle => 'EMI Calculator';

  @override
  String get falcCalcEmiDesc =>
      'Calculate monthly loan EMI, total interest and repayment schedule.';

  @override
  String get falcCalcHomeLoanTitle => 'Home Loan Calculator';

  @override
  String get falcCalcHomeLoanDesc =>
      'Calculate home loan EMI, total interest and amortization.';

  @override
  String get falcCalcVehicleLoanTitle => 'Vehicle Loan Calculator';

  @override
  String get falcCalcVehicleLoanDesc =>
      'Calculate car and bike loan monthly EMIs and interest.';

  @override
  String get falcCalcLoanInterestTitle => 'Loan Interest Calculator';

  @override
  String get falcCalcLoanInterestDesc =>
      'Calculate total loan interest and effective borrowing cost.';

  @override
  String get falcCalcLoanEligibilityTitle => 'Loan Eligibility Calculator';

  @override
  String get falcCalcLoanEligibilityDesc =>
      'Estimate loan eligibility based on income and existing obligations.';

  @override
  String get falcCalcLoanPrepaymentTitle => 'Loan Prepayment Calculator';

  @override
  String get falcCalcLoanPrepaymentDesc =>
      'Calculate interest savings through additional monthly repayments.';

  @override
  String get falcCalcLoanComparisonTitle => 'Loan Comparison Calculator';

  @override
  String get falcCalcLoanComparisonDesc =>
      'Compare two loan offers side by side on EMI and total interest.';

  @override
  String get falcCalcLoanProcFeeTitle => 'Loan Processing Fee Calculator';

  @override
  String get falcCalcLoanProcFeeDesc =>
      'Estimate loan fees, taxes, other charges and net disbursement.';

  @override
  String get falcCalcDtiTitle => 'Debt-to-Income Calculator';

  @override
  String get falcCalcDtiDesc =>
      'Calculate the percentage of monthly income used for debt repayments.';

  @override
  String get falcCalcCreditPayoffTitle => 'Credit Card Payoff Calculator';

  @override
  String get falcCalcCreditPayoffDesc =>
      'Estimate credit card debt repayment duration and total interest.';

  @override
  String get falcCalcCreditMinTitle => 'Credit Card Minimum Payment Calculator';

  @override
  String get falcCalcCreditMinDesc =>
      'Estimate card payoff using your minimum-payment percentage and floor.';

  @override
  String get falcCalcCreditUtilTitle => 'Credit Card Utilization Calculator';

  @override
  String get falcCalcCreditUtilDesc =>
      'Calculate your credit utilization and remaining available limit.';

  @override
  String get falcCalcSipTitle => 'SIP Calculator';

  @override
  String get falcCalcSipDesc =>
      'Calculate estimated future value of monthly SIP investments.';

  @override
  String get falcCalcLumpsumTitle => 'Lumpsum Calculator';

  @override
  String get falcCalcLumpsumDesc =>
      'Calculate future value of one-time lumpsum investments.';

  @override
  String get falcCalcFdTitle => 'FD Calculator';

  @override
  String get falcCalcFdDesc =>
      'Calculate fixed deposit maturity amount and guaranteed interest.';

  @override
  String get falcCalcRdTitle => 'RD Calculator';

  @override
  String get falcCalcRdDesc =>
      'Calculate recurring deposit maturity amount and interest earned.';

  @override
  String get falcCalcPpfTitle => 'PPF Calculator';

  @override
  String get falcCalcPpfDesc =>
      'Calculate estimated Public Provident Fund maturity and tax-free returns.';

  @override
  String get falcCalcNpsTitle => 'NPS Calculator';

  @override
  String get falcCalcNpsDesc =>
      'Estimate National Pension System corpus, lumpsum and annuity.';

  @override
  String get falcCalcEpfTitle => 'EPF Calculator';

  @override
  String get falcCalcEpfDesc =>
      'Calculate estimated Employee Provident Fund retirement corpus.';

  @override
  String get falcCalcSimpleIntTitle => 'Simple Interest Calculator';

  @override
  String get falcCalcSimpleIntDesc =>
      'Calculate simple interest and total maturity value.';

  @override
  String get falcCalcCompIntTitle => 'Compound Interest Calculator';

  @override
  String get falcCalcCompIntDesc =>
      'Calculate compound interest across customizable compounding frequencies.';

  @override
  String get falcCalcCagrTitle => 'CAGR Calculator';

  @override
  String get falcCalcCagrDesc =>
      'Calculate annualized compound growth rate of investments.';

  @override
  String get falcCalcRoiTitle => 'ROI Calculator';

  @override
  String get falcCalcRoiDesc =>
      'Calculate percentage return on investment and net gain.';

  @override
  String get falcCalcSwpTitle => 'SWP Calculator';

  @override
  String get falcCalcSwpDesc =>
      'Calculate systematic monthly withdrawals and remaining corpus.';

  @override
  String get falcCalcChitTitle => 'Chit Fund Calculator';

  @override
  String get falcCalcChitDesc =>
      'Estimate chit contributions, dividend and payout using your assumptions.';

  @override
  String get falcCalcIncomeTaxTitle => 'Income Tax Calculator';

  @override
  String get falcCalcIncomeTaxDesc =>
      'Estimate annual Indian income tax using verified FY slabs.';

  @override
  String get falcCalcTaxRegimeTitle => 'Old vs New Regime Calculator';

  @override
  String get falcCalcTaxRegimeDesc =>
      'Compare Indian income tax liabilities under both regimes.';

  @override
  String get falcCalcGstTitle => 'GST Calculator';

  @override
  String get falcCalcGstDesc =>
      'Calculate GST-inclusive and GST-exclusive amounts with CGST/SGST split.';

  @override
  String get falcCalcTdsTitle => 'TDS Calculator';

  @override
  String get falcCalcTdsDesc =>
      'Estimate tax deduction at source and net payable amount.';

  @override
  String get falcCalcHraTitle => 'HRA Calculator';

  @override
  String get falcCalcHraDesc =>
      'Calculate eligible Section 10(13A) HRA tax exemption.';

  @override
  String get falcCalcSalaryTitle => 'Salary Calculator';

  @override
  String get falcCalcSalaryDesc =>
      'Calculate gross CTC and estimated monthly take-home salary.';

  @override
  String get falcCalcSalaryHikeTitle => 'Salary Hike Calculator';

  @override
  String get falcCalcSalaryHikeDesc =>
      'Calculate salary increment amount and revised CTC.';

  @override
  String get falcCalcGratuityTitle => 'Gratuity Calculator';

  @override
  String get falcCalcGratuityDesc =>
      'Calculate eligible gratuity under the Payment of Gratuity Act.';

  @override
  String get falcCalcLeaveDedTitle => 'Leave Deduction Calculator';

  @override
  String get falcCalcLeaveDedDesc =>
      'Calculate unpaid leave salary deductions using your company policy.';

  @override
  String get falcCalcRetirementTitle => 'Retirement & Future Wealth Planner';

  @override
  String get falcCalcRetirementDesc =>
      'Project your retirement savings and estimate the corpus needed to fund retirement.';

  @override
  String get falcCalcHomeAffordTitle => 'Home Affordability Calculator';

  @override
  String get falcCalcHomeAffordDesc =>
      'Estimate affordable home price based on income and down payment.';

  @override
  String get falcCalcNetWorthTitle => 'Net Worth Calculator';

  @override
  String get falcCalcNetWorthDesc =>
      'Calculate total assets minus total liabilities.';

  @override
  String get falcCalcMonthlyBudgetTitle => 'Monthly Budget Calculator';

  @override
  String get falcCalcMonthlyBudgetDesc =>
      'Analyze Needs, Wants, and Savings allocation against income.';

  @override
  String get falcCalcFinSimTitle => 'Financial Simulator';

  @override
  String get falcCalcFinSimDesc =>
      'Compare a cash purchase and EMI financing against your next 30 days of cash flow.';

  @override
  String get falcCalcPriceCompTitle => 'Price Comparison Calculator';

  @override
  String get falcCalcPriceCompDesc =>
      'Compare unit prices across two package sizes to find better value.';

  @override
  String get falcCalcElecCostTitle => 'Electricity Cost Calculator';

  @override
  String get falcCalcElecCostDesc =>
      'Calculate daily and monthly appliance electricity costs.';

  @override
  String get falcCalcFuelCostTitle => 'Fuel Cost Calculator';

  @override
  String get falcCalcFuelCostDesc =>
      'Calculate daily, monthly and annual commuting fuel expenses.';

  @override
  String get falcCalcPercentageTitle => 'Percentage Calculator';

  @override
  String get falcCalcPercentageDesc =>
      'Perform quick percentage-of and ratio percentage calculations.';

  @override
  String get falcCalcDiscountTitle => 'Discount Calculator';

  @override
  String get falcCalcDiscountDesc =>
      'Calculate final price and savings after percentage discount.';

  @override
  String get falcCalcGoldTitle => 'Gold Purchase Calculator';

  @override
  String get falcCalcGoldDesc =>
      'Estimate gold value, making and wastage charges, GST and final price.';

  @override
  String get falcCalcCurrencyTitle => 'Currency Converter';

  @override
  String get falcCalcCurrencyDesc =>
      'Convert amounts between currencies using a user-entered exchange rate.';

  @override
  String get falcOptMonths => 'Months';

  @override
  String get falcOptYears => 'Years';

  @override
  String get falcOptCash => 'Cash';

  @override
  String get falcOptPercentage => 'Percentage';

  @override
  String get falcOptFlatAmount => 'Flat Amount';

  @override
  String get falcOptDeductedFromLoan => 'Deducted from loan';

  @override
  String get falcOptPaidSeparately => 'Paid separately';

  @override
  String get falcOptYearly => 'Yearly';

  @override
  String get falcOptHalfYearly => 'Half-Yearly';

  @override
  String get falcOptQuarterly => 'Quarterly';

  @override
  String get falcOptMonthly => 'Monthly';

  @override
  String get falcOptAddGst => 'Add GST (Exclusive)';

  @override
  String get falcOptRemoveGst => 'Remove GST (Inclusive)';

  @override
  String get falcOptMetroCity => 'Metro (Delhi/Mumbai/Kolkata/Chennai)';

  @override
  String get falcOptNonMetroCity => 'Non-Metro City';

  @override
  String get falcOptPctGoldValue => 'Percentage of gold value';

  @override
  String get falcOptFixedAmount => 'Fixed amount';

  @override
  String get falcOptPctAofB => 'What is A% of B?';

  @override
  String get falcOptRatioPct => 'A is what % of B?';

  @override
  String get falcLblLoanAmount => 'Loan Amount';

  @override
  String get falcLblHomeLoanAmount => 'Home Loan Amount';

  @override
  String get falcLblVehicleLoanAmount => 'Vehicle Loan Amount';

  @override
  String get falcLblLoanPrincipal => 'Loan Principal';

  @override
  String get falcLblPrincipalAmount => 'Principal Amount';

  @override
  String get falcLblMonthlyEmi => 'Monthly EMI';

  @override
  String get falcLblTotalInterest => 'Total Interest';

  @override
  String get falcLblTotalRepayment => 'Total Repayment';

  @override
  String get falcLblTotalPayment => 'Total Payment';

  @override
  String get falcLblTotalPayments => 'Total Payments';

  @override
  String get falcLblLoanTenure => 'Loan Tenure';

  @override
  String get falcLblTenureUnit => 'Tenure Unit';

  @override
  String get falcLblTenureYears => 'Tenure (Years)';

  @override
  String get falcLblTenureMonths => 'Tenure (Months)';

  @override
  String get falcLblDurationYears => 'Duration (Years)';

  @override
  String get falcLblDurationMonths => 'Duration (Months)';

  @override
  String get falcLblTimeYears => 'Time (Years)';

  @override
  String get falcLblEffectiveCostPct => 'Effective Cost %';

  @override
  String get falcLblEligibleLoanAmount => 'Eligible Loan Amount';

  @override
  String get falcLblMaxAffordableEmi => 'Max Affordable EMI';

  @override
  String get falcLblFoirRatioApplied => 'FOIR Ratio Applied';

  @override
  String get falcLblGrossMonthlyIncome => 'Gross Monthly Income';

  @override
  String get falcLblExistingMonthlyEmis => 'Existing Monthly EMIs';

  @override
  String get falcLblFoirLimitPct => 'FOIR Limit (%)';

  @override
  String get falcLblInterestSaved => 'Interest Saved';

  @override
  String get falcLblMonthsSaved => 'Months Saved';

  @override
  String get falcLblRegularMonthlyEmi => 'Regular Monthly EMI';

  @override
  String get falcLblNewInterest => 'New Interest';

  @override
  String get falcLblOriginalLoanTenure => 'Original Loan Tenure';

  @override
  String get falcLblNewPayoffDuration => 'New Payoff Duration';

  @override
  String get falcLblExtraMonthlyPrepay => 'Extra Monthly Prepayment';

  @override
  String get falcLblBetterOption => 'Better Option';

  @override
  String get falcLblLoanA => 'Loan A';

  @override
  String get falcLblLoanB => 'Loan B';

  @override
  String get falcLblBothEqual => 'Both Equal';

  @override
  String get falcLblLoanAEmi => 'Loan A EMI';

  @override
  String get falcLblLoanBEmi => 'Loan B EMI';

  @override
  String get falcLblLoanATotalInt => 'Loan A Total Interest';

  @override
  String get falcLblLoanBTotalInt => 'Loan B Total Interest';

  @override
  String get falcLblLoanATotalRepay => 'Loan A Total Repayment';

  @override
  String get falcLblLoanBTotalRepay => 'Loan B Total Repayment';

  @override
  String get falcLblLoanAPrincipal => 'Loan A Principal';

  @override
  String get falcLblLoanARate => 'Loan A Rate (%)';

  @override
  String get falcLblLoanATenure => 'Loan A Tenure';

  @override
  String get falcLblLoanATenureUnit => 'Loan A Tenure Unit';

  @override
  String get falcLblLoanBPrincipal => 'Loan B Principal';

  @override
  String get falcLblLoanBRate => 'Loan B Rate (%)';

  @override
  String get falcLblLoanBTenure => 'Loan B Tenure';

  @override
  String get falcLblLoanBTenureUnit => 'Loan B Tenure Unit';

  @override
  String get falcLblProcessingFee => 'Processing Fee';

  @override
  String get falcLblProcessingFeeType => 'Processing Fee Type';

  @override
  String get falcLblTaxOnProcFee => 'Tax on Processing Fee';

  @override
  String get falcLblTaxOnProcFeePct => 'Tax on Processing Fee (%)';

  @override
  String get falcLblOtherCharges => 'Other Charges';

  @override
  String get falcLblFeePaymentMethod => 'Fee Payment Method';

  @override
  String get falcLblTotalCharges => 'Total Charges';

  @override
  String get falcLblNetLoanDisbursement => 'Net Loan Disbursement';

  @override
  String get falcLblDtiRatio => 'Debt-to-Income Ratio';

  @override
  String get falcLblTotalMonthlyDebtPay => 'Total Monthly Debt Payments';

  @override
  String get falcLblRemainingIncome => 'Remaining Income';

  @override
  String get falcLblMonthlyDebt => 'Monthly Debt';

  @override
  String get falcLblMonthlyIncome => 'Monthly Income';

  @override
  String get falcLblRiskBand => 'Risk Band';

  @override
  String get falcLblLowRisk => 'Low Risk';

  @override
  String get falcLblModerateRisk => 'Moderate Risk';

  @override
  String get falcLblElevatedRisk => 'Elevated Risk';

  @override
  String get falcLblHighRisk => 'High Risk';

  @override
  String get falcLblCardBalance => 'Card Balance';

  @override
  String get falcLblOutstandingCardBal => 'Outstanding Card Balance';

  @override
  String get falcLblFixedMonthlyPay => 'Fixed Monthly Payment';

  @override
  String get falcLblMonthsToPayOff => 'Months to Pay Off';

  @override
  String get falcLblEstPayoffDuration => 'Estimated Payoff Duration';

  @override
  String get falcLblMinPayPct => 'Minimum Payment (%)';

  @override
  String get falcLblMinPayAmount => 'Minimum Payment Amount';

  @override
  String get falcLblCreditUtilization => 'Credit Utilization';

  @override
  String get falcLblAvailableLimit => 'Available Limit';

  @override
  String get falcLblUsedCredit => 'Used Credit';

  @override
  String get falcLblTotalCreditLimit => 'Total Credit Limit';

  @override
  String get falcLblMonthlyInvestment => 'Monthly Investment';

  @override
  String get falcLblMonthlySipAmount => 'Monthly SIP Amount';

  @override
  String get falcLblExpectedReturnPa => 'Expected Return (% p.a.)';

  @override
  String get falcLblExpectedReturnPct => 'Expected Return (%)';

  @override
  String get falcLblMaturityAmount => 'Maturity Amount';

  @override
  String get falcLblTotalInvested => 'Total Invested';

  @override
  String get falcLblTotalInvestedAmt => 'Total Invested Amount';

  @override
  String get falcLblEstimatedReturns => 'Estimated Returns';

  @override
  String get falcLblLumpsumAmount => 'Lumpsum Amount';

  @override
  String get falcLblDepositAmount => 'Deposit Amount';

  @override
  String get falcLblCompoundingFreq => 'Compounding Frequency';

  @override
  String get falcLblMaturityGuaranteed => 'Maturity Amount (Guaranteed)';

  @override
  String get falcLblInterestEarned => 'Interest Earned';

  @override
  String get falcLblMonthlyDeposit => 'Monthly Deposit';

  @override
  String get falcLblTotalDeposited => 'Total Deposited';

  @override
  String get falcLblPrincipalDeposited => 'Principal Deposited';

  @override
  String get falcLblAnnualDepositPpf => 'Annual Deposit (Max ₹1.5L)';

  @override
  String get falcLblTenureMin15 => 'Tenure (Min 15 Years)';

  @override
  String get falcLblPpfRate => 'PPF Interest Rate (% p.a.)';

  @override
  String get falcLblPpfMaturityValue => 'PPF Maturity Value';

  @override
  String get falcLblTaxFreeInterest => 'Tax-Free Interest';

  @override
  String get falcLblMonthlyNpsContrib => 'Monthly NPS Contribution';

  @override
  String get falcLblAnnuityAllocPct => 'Annuity Allocation (%)';

  @override
  String get falcLblEstNpsCorpus => 'Estimated NPS Corpus';

  @override
  String get falcLblLumpsumWithdrawal => 'Lumpsum Withdrawal';

  @override
  String get falcLblAnnuityCorpus => 'Annuity Corpus';

  @override
  String get falcLblTotalContribution => 'Total Contribution';

  @override
  String get falcLblTotalContributions => 'Total Contributions';

  @override
  String get falcLblMonthlyBasicDa => 'Monthly Basic + DA';

  @override
  String get falcLblEmployeeSharePct => 'Employee Share (%)';

  @override
  String get falcLblEmployerEpfSharePct => 'Employer EPF Share (%)';

  @override
  String get falcLblEpfInterestRate => 'EPF Interest Rate (%)';

  @override
  String get falcLblEstEpfCorpus => 'Estimated EPF Corpus';

  @override
  String get falcLblInitialValue => 'Initial Value';

  @override
  String get falcLblFinalValue => 'Final Value';

  @override
  String get falcLblAmountInvested => 'Amount Invested';

  @override
  String get falcLblAmountReturned => 'Amount Returned';

  @override
  String get falcLblNetGainLoss => 'Net Gain / Loss';

  @override
  String get falcLblInitialCorpus => 'Initial Corpus';

  @override
  String get falcLblMonthlyWithdrawal => 'Monthly Withdrawal';

  @override
  String get falcLblTotalWithdrawn => 'Total Withdrawn';

  @override
  String get falcLblChitValue => 'Chit Value';

  @override
  String get falcLblAuctionDiscountPct => 'Auction Discount (%)';

  @override
  String get falcLblForemanCommPct => 'Foreman Commission (%)';

  @override
  String get falcLblEstNetPayout => 'Estimated Net Payout';

  @override
  String get falcLblAuctionDiscountAmt => 'Auction Discount Amount';

  @override
  String get falcLblForemanCommSep => 'Foreman Commission (shown separately)';

  @override
  String get falcLblEstDividend => 'Estimated Dividend';

  @override
  String get falcLblEstMonthlyDivMember =>
      'Estimated Monthly Dividend per Member';

  @override
  String get falcLblEstNetBenefit => 'Estimated Net Benefit';

  @override
  String get falcLblGrossAnnualSalary => 'Gross Annual Salary';

  @override
  String get falcLblEligibleViaDed => 'Eligible VI-A Deductions (Old)';

  @override
  String get falcLblTotalTaxLiability => 'Total Tax Liability';

  @override
  String get falcLblStandardDeduction => 'Standard Deduction';

  @override
  String get falcLblSlabTaxBefore87A => 'Slab Tax (Before 87A Rebate)';

  @override
  String get falcLblSection87ARebate => 'Section 87A Rebate';

  @override
  String get falcLblHealthEdCess => 'Health & Education Cess (4%)';

  @override
  String get falcLblEffectiveTaxRate => 'Effective Tax Rate';

  @override
  String get falcLblRecommendedRegime => 'Recommended Regime';

  @override
  String get falcLblTaxSaved => 'Tax Saved';

  @override
  String get falcLblNewRegimeTax => 'New Regime Tax';

  @override
  String get falcLblOldRegimeTax => 'Old Regime Tax';

  @override
  String get falcLblEligibleDed80C => 'Eligible Deductions (80C/80D/etc.)';

  @override
  String get falcLblGstSlabPct => 'GST Slab (%)';

  @override
  String get falcLblCalcMode => 'Calculation Mode';

  @override
  String get falcLblBaseAmtExclGst => 'Base Amount (Excl. GST)';

  @override
  String get falcLblTotalGst => 'Total GST';

  @override
  String get falcLblTotalAmtInclGst => 'Total Amount (Incl. GST)';

  @override
  String get falcLblCgstSgstEach => 'CGST / SGST (Each)';

  @override
  String get falcLblGrossPayment => 'Gross Payment';

  @override
  String get falcLblApplicableTdsPct => 'Applicable TDS (%)';

  @override
  String get falcLblTdsAmount => 'TDS Amount';

  @override
  String get falcLblNetPayment => 'Net Payment';

  @override
  String get falcLblAnnualBasicDa => 'Annual Basic + DA';

  @override
  String get falcLblAnnualHraReceived => 'Annual HRA Received';

  @override
  String get falcLblAnnualRentPaid => 'Annual Rent Paid';

  @override
  String get falcLblCityTier => 'City Tier';

  @override
  String get falcLblExemptHra => 'Exempt HRA (Sec 10(13A))';

  @override
  String get falcLblTaxableHra => 'Taxable HRA';

  @override
  String get falcLblRentMinus10Basic => 'Rent Paid - 10% Basic';

  @override
  String get falcLbl50OfBasic => '50% of Basic';

  @override
  String get falcLbl40OfBasic => '40% of Basic';

  @override
  String get falcLblAnnualCtc => 'Annual CTC';

  @override
  String get falcLblAnnualEmpEpf => 'Annual Employee EPF';

  @override
  String get falcLblAnnualProfTax => 'Annual Professional Tax';

  @override
  String get falcLblEstMonthlyTakeHome => 'Estimated Monthly Take-Home';

  @override
  String get falcLblAnnualTakeHome => 'Annual Take-Home';

  @override
  String get falcLblEstAnnualTaxNew => 'Estimated Annual Tax (New)';

  @override
  String get falcLblAnnualEpfPlusPt => 'Annual EPF + Prof. Tax';

  @override
  String get falcLblCurrentMonthlySalary => 'Current Monthly Salary';

  @override
  String get falcLblHikePct => 'Hike Percentage (%)';

  @override
  String get falcLblRevisedSalary => 'Revised Salary';

  @override
  String get falcLblIncrementAmount => 'Increment Amount';

  @override
  String get falcLblAnnualRevisedCtc => 'Annual Revised CTC';

  @override
  String get falcLblLastBasicDa => 'Last Drawn Monthly Basic + DA';

  @override
  String get falcLblCompletedYears => 'Completed Years of Service';

  @override
  String get falcLblEstGratuity => 'Estimated Gratuity';

  @override
  String get falcLblEligibilityStatus => 'Eligibility Status';

  @override
  String get falcLblEligible5Plus => 'Eligible (5+ yrs)';

  @override
  String get falcLblNotEligible5 => 'Not Eligible (< 5 yrs)';

  @override
  String get falcLblMonthlyGrossSalary => 'Monthly Gross Salary';

  @override
  String get falcLblPolicyWorkingDays => 'Policy Working Days / Month';

  @override
  String get falcLblUnpaidLeaveDays => 'Unpaid Leave Days';

  @override
  String get falcLblLeaveDeduction => 'Leave Deduction';

  @override
  String get falcLblNetSalaryPayable => 'Net Salary Payable';

  @override
  String get falcLblPerDayRate => 'Per-Day Rate';

  @override
  String get falcLblCurrentAge => 'Current Age';

  @override
  String get falcLblRetirementAge => 'Retirement Age';

  @override
  String get falcLblExistingRetSavings => 'Existing Retirement Savings';

  @override
  String get falcLblExpRetDurYears => 'Expected Retirement Duration (Years)';

  @override
  String get falcLblExpAnnualInvRet => 'Expected Annual Investment Return (%)';

  @override
  String get falcLblExpAnnualInflation => 'Expected Annual Inflation Rate (%)';

  @override
  String get falcLblCurrMonthlyLiving => 'Current Monthly Living Expenses';

  @override
  String get falcLblExpPostRetReturn =>
      'Expected Post-Retirement Investment Return (%)';

  @override
  String get falcLblYearsUntilRet => 'Years Until Retirement';

  @override
  String get falcLblEstRetCorpus => 'Estimated Retirement Corpus';

  @override
  String get falcLblReqRetCorpus => 'Required Retirement Corpus';

  @override
  String get falcLblEstInvReturns => 'Estimated Investment Returns';

  @override
  String get falcLblInflAdjRetExp =>
      'Inflation-Adjusted Monthly Retirement Expenses';

  @override
  String get falcLblRetSurplusShortfall =>
      'Retirement Funding Surplus or Shortfall';

  @override
  String get falcLblReqMonthlyInv => 'Required Monthly Investment';

  @override
  String get falcLblAvailDownPay => 'Available Down Payment';

  @override
  String get falcLblHomeLoanRate => 'Home Loan Rate (%)';

  @override
  String get falcLblAffordableHomePrice => 'Affordable Home Price';

  @override
  String get falcLblMaxHomeLoan => 'Max Home Loan';

  @override
  String get falcLblMaxMonthlyEmi45 => 'Max Monthly EMI (45%)';

  @override
  String get falcLblCashBankBal => 'Cash & Bank Balances';

  @override
  String get falcLblSavingsInvestments => 'Savings & Investments';

  @override
  String get falcLblPropertyAssets => 'Property & Assets';

  @override
  String get falcLblOutstandingLoans => 'Outstanding Loans';

  @override
  String get falcLblOtherLiabilities => 'Other Liabilities';

  @override
  String get falcLblTotalAssets => 'Total Assets';

  @override
  String get falcLblTotalLiabilities => 'Total Liabilities';

  @override
  String get falcLblUnallocatedBal => 'Unallocated / Balance';

  @override
  String get falcLblTotalAllocated => 'Total Allocated';

  @override
  String get falcLblSavingsRate => 'Savings Rate';

  @override
  String get falcLblPurchaseName => 'Purchase Name';

  @override
  String get falcLblPurchaseAmount => 'Purchase Amount';

  @override
  String get falcLblAvailLiquidBal => 'Available Liquid Balance';

  @override
  String get falcLblExpConfIncome30 =>
      'Expected Confirmed Income — Next 30 Days';

  @override
  String get falcLblUpcomingBills30 => 'Upcoming Bills — Next 30 Days';

  @override
  String get falcLblExistingEmis30 => 'Existing EMIs — Next 30 Days';

  @override
  String get falcLblPlannedSavings30 => 'Planned Savings — Next 30 Days';

  @override
  String get falcLblEmergencyReserve => 'Emergency Reserve';

  @override
  String get falcLblEmiDownPayment => 'EMI Down Payment';

  @override
  String get falcLblEmiAnnualRate => 'EMI Annual Rate (%)';

  @override
  String get falcLblEmiTenureMonths => 'EMI Tenure (Months)';

  @override
  String get falcLblAvailBalBefore => 'Available Balance Before Purchase';

  @override
  String get falcLblImmPurchasePay => 'Immediate Purchase Payment';

  @override
  String get falcLblTotalLoanInterest => 'Total Loan Interest';

  @override
  String get falcLblTotalPurchaseCost => 'Total Purchase Cost';

  @override
  String get falcLblSavingsImpact => 'Savings Impact';

  @override
  String get falcLblReserveImpact => 'Emergency Reserve Impact';

  @override
  String get falcLblRemainingAvailCash => 'Remaining Available Cash';

  @override
  String get falcLblBetterValue => 'Better Value';

  @override
  String get falcLblOptionA => 'Option A';

  @override
  String get falcLblOptionB => 'Option B';

  @override
  String get falcLblEqualValue => 'Equal Value';

  @override
  String get falcLblNotCalculated => 'Not calculated';

  @override
  String get falcLblOptionAPrice => 'Option A Price';

  @override
  String get falcLblOptionAQty => 'Option A Quantity / Weight';

  @override
  String get falcLblOptionBPrice => 'Option B Price';

  @override
  String get falcLblOptionBQty => 'Option B Quantity / Weight';

  @override
  String get falcLblOptionAUnitPrice => 'Option A Unit Price';

  @override
  String get falcLblOptionBUnitPrice => 'Option B Unit Price';

  @override
  String get falcLblApplianceWatts => 'Appliance Power (Watts)';

  @override
  String get falcLblUsageHoursDay => 'Usage Hours / Day';

  @override
  String get falcLblElecTariffKwh => 'Electricity Tariff / kWh';

  @override
  String get falcLblMonthlyElecCost => 'Monthly Electricity Cost';

  @override
  String get falcLblDailyUnitsKwh => 'Daily Units (kWh)';

  @override
  String get falcLblDailyCost => 'Daily Cost';

  @override
  String get falcLblAnnualCost => 'Annual Cost';

  @override
  String get falcLblDailyTravelKm => 'Daily Travel Distance (km)';

  @override
  String get falcLblFuelEfficiency => 'Fuel Efficiency (km/litre)';

  @override
  String get falcLblPricePerLitre => 'Price per Litre';

  @override
  String get falcLblCommutingDays => 'Commuting Days per Month';

  @override
  String get falcLblMonthlyFuelCost => 'Monthly Fuel Cost';

  @override
  String get falcLblDailyFuelCost => 'Daily Fuel Cost';

  @override
  String get falcLblAnnualFuelCost => 'Annual Fuel Cost';

  @override
  String get falcLblMonthlyFuelCons => 'Monthly Fuel Consumption';

  @override
  String get falcLblValuePercentage => 'Value / Percentage';

  @override
  String get falcLblBaseTotalValue => 'Base / Total Value';

  @override
  String get falcLblOriginalPrice => 'Original Price';

  @override
  String get falcLblDiscountPct => 'Discount (%)';

  @override
  String get falcLblFinalPrice => 'Final Price';

  @override
  String get falcLblYouSave => 'You Save';

  @override
  String get falcLblGoldWeightGrams => 'Gold Weight (grams)';

  @override
  String get falcLblGoldPriceGram => 'Gold Price per Gram';

  @override
  String get falcLblMakingChargesType => 'Making Charges Type';

  @override
  String get falcLblMakingCharges => 'Making Charges';

  @override
  String get falcLblWastagePct => 'Wastage (%)';

  @override
  String get falcLblGoldValue => 'Gold Value';

  @override
  String get falcLblWastageAmount => 'Wastage Amount';

  @override
  String get falcLblFinalPurchasePrice => 'Final Purchase Price';

  @override
  String get falcLblFromCurrency => 'From Currency';

  @override
  String get falcLblToCurrency => 'To Currency';

  @override
  String get falcLblExchangeRate => 'Exchange Rate';

  @override
  String falcLblConvertedCur(String cur) {
    return 'Converted ($cur)';
  }

  @override
  String falcLblManualExRate(String cur) {
    return 'Manual Exchange Rate (1 $cur)';
  }

  @override
  String get falcExpReducingEmi =>
      'Reducing balance monthly compounding EMI formula.';

  @override
  String get falcExpStdLoanInterest =>
      'Standard monthly reducing-balance loan interest computation.';

  @override
  String get falcExpPrepayment =>
      'Assumes consistent extra monthly principal prepayment with zero prepayment penalty.';

  @override
  String get falcExpLoanComp =>
      'Compares total repayment outflow across two reducing-balance loan offers.';

  @override
  String get falcExpEmiAssump =>
      'Estimated reducing-balance EMI. Actual lender charges, rate changes and rounding may differ.';

  @override
  String get falcExpMarketMonthly =>
      'Market-linked returns are estimated and not guaranteed; compounded monthly.';

  @override
  String get falcExpMarketAnnual =>
      'Market-linked returns are projected assuming annual compounding.';

  @override
  String get falcExpFdReturns =>
      'Estimated fixed deposit returns before taxes.';

  @override
  String get falcExpRdModel =>
      'Indian bank RD standard quarterly compounding model.';

  @override
  String get falcExpPpfLaw =>
      'Max ₹1,50,000/year PPF cap applied; EEE tax-exempt under Indian law.';

  @override
  String get falcExpNpsRule =>
      'Market-linked NPS projection; minimum 40% annuity allocation at age 60.';

  @override
  String get falcExpEpfNote =>
      'Illustrative EPF projection, not an official EPFO statement.';

  @override
  String get falcExpBudget =>
      'Compares allocated Needs, Wants, and Savings against monthly income.';

  @override
  String get falcExpPriceComp =>
      'Compares cost per unit (gram, ml, piece, etc.) across two options.';

  @override
  String get falcExpElec => '1 kWh = 1,000 Watt-hours across 30 days/month.';

  @override
  String get falcExpFuel =>
      'Assumes stable fuel price, travel distance and vehicle efficiency.';

  @override
  String get falcExpPct => 'Standard bidirectional percentage calculation.';

  @override
  String get falcExpGold =>
      'Making charges are calculated using the selected fixed or percentage method. Wastage is a percentage of gold value; GST is applied to gold value plus making and wastage charges.';

  @override
  String get falcExpCurrency =>
      'Manual exchange rate entry mode (no live FX feed connected; rate is user-specified).';

  @override
  String get falcExpSimNote =>
      'Simulation Only — No Real Transactions. The EMI scenario assumes one installment within 30 days. The 30-day balance subtracts planned savings once. The emergency reserve is earmarked from that balance. Difference means EMI minus Cash. Savings impact compares affordable planned savings against the baseline. Reserve impact shows any shortfall against the reserve target.';

  @override
  String get falcExpRetirementNote =>
      'Projected returns are estimates, not guaranteed. Investments are made at month-end. Required corpus assumes monthly withdrawals from retirement that rise with inflation. Tax and fees are excluded.';

  @override
  String falcExpTaxCompare(String fy) {
    return 'Side-by-side comparison for $fy using verified Indian tax slabs.';
  }

  @override
  String falcExpTaxSlabs(String fy) {
    return 'Calculated using verified Indian Income Tax slabs for $fy.';
  }

  @override
  String falcExpSalaryTax(String fy) {
    return 'Estimated under New Tax Regime ($fy) minus employee EPF and Professional Tax.';
  }

  @override
  String falcExpDiscountPct(String pct) {
    return 'Applies $pct% discount on original MRP.';
  }

  @override
  String falcExpGstMode(String rate, String mode) {
    return 'Mode: $mode at $rate% GST.';
  }

  @override
  String falcExpLeavePolicy(String days) {
    return 'Calculated using configured company policy ($days billable days/month).';
  }

  @override
  String falcExpCompoundN(String n) {
    return 'A = P × (1 + r/n)^(n×t) with n = $n compounding periods/year.';
  }

  @override
  String falcExpFoirPct(String pct) {
    return 'Assumes $pct% Fixed Obligation to Income Ratio (FOIR) net of existing EMIs.';
  }

  @override
  String get falcExpHomeAffordFoir =>
      'Allocates up to 45% of gross monthly income toward home loan EMI.';

  @override
  String get falcExpHraRule =>
      'HRA exemption is applicable under the Old Tax Regime as the minimum of the 3 statutory conditions.';

  @override
  String get falcExpGratuityFormula =>
      'Payment of Gratuity Act formula: (Last Drawn Basic + DA) × (15/26) × Completed Years (5+ yrs required).';

  @override
  String get falcExpTdsNote =>
      'Enter the appropriate tax rate; section-specific thresholds, PAN rules, and certificates are not automatically checked.';

  @override
  String get falcExpCcMinPay =>
      'Payment is the greater of the entered percentage of the statement balance or the fixed minimum amount, capped at the amount due. No new purchases are included.';

  @override
  String get falcExpSwpNote =>
      'Market-linked return assumption; withdrawals happen monthly at end of period.';

  @override
  String get falcExpChitNote =>
      'Simplified estimate: the entered monthly dividend is multiplied by the full duration and added to the chit payout after auction discount. Foreman commission is shown separately because schemes handle its collection and dividend treatment differently. Actual distributions vary by scheme and auction; payouts are not guaranteed.';

  @override
  String get falcExpCagrFormula => 'CAGR = (Final / Initial)^(1 / Years) - 1.';

  @override
  String get falcExpRoiFormula =>
      'ROI = ((Final Value - Initial Investment) / Initial Investment) × 100.';

  @override
  String get falcExpNetWorthFormula =>
      'Net Worth = Total Assets - Total Liabilities.';

  @override
  String get falcExpDtiFormula =>
      'DTI = (Total Monthly Debt Obligations / Gross Monthly Income) × 100.';

  @override
  String get tradingDocsHeroTitle => 'Social Trading & Wealth Academy';

  @override
  String get tradingDocsHeroMainValue => '4 Mastery Academies';

  @override
  String get tradingDocsHeroSubtitle =>
      'Master stock trading, automated investments, mutual funds, or safe sovereign gold bonds';

  @override
  String get tradingDocsBadgeCampus => 'INTEGRATED WEALTH CAMPUS';

  @override
  String get tradingDocsChipModulesLabel => 'Course Modules';

  @override
  String get tradingDocsChipModulesValue => '25 Lessons';

  @override
  String get tradingDocsChipSandboxLabel => 'Trading Sandbox';

  @override
  String get tradingDocsChipSandboxValue => 'Realtime Paper';

  @override
  String get tradingDocsChipCertLabel => 'Certification';

  @override
  String get tradingDocsChipCertValue => 'SEBI Aligned';

  @override
  String get tradingDocsBannerTitle => 'Social Trading & Finance Academies';

  @override
  String get tradingDocsBannerSubtitle =>
      'Start your financial learning journey today. Select a course below to master stock trading, automated investments, mutual funds, or safe gold bonds with simple, step-by-step lessons.';

  @override
  String get tradingDocsCourse1Title => 'Enterprise Trading Academy';

  @override
  String get tradingDocsCourse1Badge => 'STOCK TRADING';

  @override
  String get tradingDocsCourse1Desc =>
      'A complete 25-lesson course to master reading stock charts, analyzing company financials, and learning easy trading strategies.';

  @override
  String get tradingDocsCourse2Title => 'SIP Wealth Builder';

  @override
  String get tradingDocsCourse2Badge => 'SIP & COMPOUNDING';

  @override
  String get tradingDocsCourse2Desc =>
      'Discover how to set up systematic plans, automatically increase your savings monthly, and use compounding to reach your goals.';

  @override
  String get tradingDocsCourse3Title => 'Mutual Funds Masterclass';

  @override
  String get tradingDocsCourse3Badge => 'MUTUAL FUNDS';

  @override
  String get tradingDocsCourse3Desc =>
      'An easy-to-follow masterclass on picking top-performing funds, understanding index funds, and reducing investment fees.';

  @override
  String get tradingDocsCourse4Title => 'Alternative Assets & Debt';

  @override
  String get tradingDocsCourse4Badge => 'GOLD & SAFE BONDS';

  @override
  String get tradingDocsCourse4Desc =>
      'A professional guide to earning stable returns from secure government schemes, gold bonds, and rental real estate.';

  @override
  String get tradingDocsCourse5Title => 'Crypto & Web3 Essentials';

  @override
  String get tradingDocsCourse5Badge => 'CRYPTO & WEB3';

  @override
  String get tradingDocsCourse5Desc =>
      'An actionable 25-lesson course explaining Smart Contracts, Decentralized Exchanges, and Indian crypto tax rules.';

  @override
  String get tradingDocsCourse6Title => 'Bitcoin Masterclass';

  @override
  String get tradingDocsCourse6Badge => 'BITCOIN HARD MONEY';

  @override
  String get tradingDocsCourse6Desc =>
      'A professional 25-lesson curriculum detailing Bitcoin Mining, the 21M Hard Cap, and cold storage wallets.';

  @override
  String get tradingDocsLaunchTrack => 'Launch Learning Track';

  @override
  String get partnerLaunchTitle => 'Partner Launch Desk (PLD)';

  @override
  String get partnerLaunchComingSoon => 'Coming Soon';

  @override
  String get partnerLaunchStayTuned =>
      'Stay tuned! Something exciting is on the way.';

  @override
  String get partnerLaunchRocketSemantic =>
      'Green rocket lifting off from clouds';

  @override
  String get falcLblAnnualInterestRate => 'Annual Interest Rate (%)';

  @override
  String get falcLblAnnualRate => 'Annual Rate (%)';

  @override
  String get falcLblInterestRatePaPct => 'Interest Rate (% p.a.)';

  @override
  String get falcLblInterestRate => 'Interest Rate';

  @override
  String get falcLblCagrPct => 'CAGR %';

  @override
  String get falcLblRoiPct => 'ROI %';

  @override
  String get falcLblCompoundInterest => 'Compound Interest';

  @override
  String get falcLblSimpleInterest => 'Simple Interest';

  @override
  String get falcLblEstMarketReturns => 'Estimated Market Returns';

  @override
  String get falcLblEstMaturityValue => 'Estimated Maturity Value';

  @override
  String get falcLblEstMonthlyPayment => 'Estimated Monthly Payment';

  @override
  String get falcLblExistingEmis => 'Existing EMIs';

  @override
  String get falcLblFinancialYear => 'Financial Year';

  @override
  String get falcLblGrossAnnualIncome => 'Gross Annual Income';

  @override
  String get falcLblGstPct => 'GST (%)';

  @override
  String get falcLblGstExclusive => 'GST Exclusive';

  @override
  String get falcLblGstInclusive => 'GST Inclusive';

  @override
  String get falcLblInvestedAmount => 'Invested Amount';

  @override
  String get falcLblMonthlyContribution => 'Monthly Contribution';

  @override
  String get falcLblMonthlyNetIncome => 'Monthly Net Income';

  @override
  String get falcLblNetWorth => 'Net Worth';

  @override
  String get falcLblNewRegime => 'New Regime';

  @override
  String get falcLblOldRegime => 'Old Regime';

  @override
  String get falcLblOutstandingBalance => 'Outstanding Balance';

  @override
  String get falcLblPaymentMethod => 'Payment Method';

  @override
  String get falcLblProjBalAfter30 => 'Projected Balance After 30 Days';

  @override
  String get falcLblRemainingBalance => 'Remaining Balance';

  @override
  String get falcLblTaxAmount => 'Tax Amount';

  @override
  String get falcLblTaxRegime => 'Tax Regime';

  @override
  String get falcLblTaxableIncome => 'Taxable Income';

  @override
  String get falcLblTotalAmount => 'Total Amount';

  @override
  String get falcLblTotalGrowth => 'Total Growth';

  @override
  String get falcLblTotalInterestEarned => 'Total Interest Earned';

  @override
  String get falcLblTotalSavings => 'Total Savings';

  @override
  String get falcLblYearsToRetirement => 'Years to Retirement';

  @override
  String get falcOptDeductedFromLoanAmt => 'Deducted from loan amount';

  @override
  String get falcOptChargesPaidSep => 'Charges paid separately';

  @override
  String get falcExpAnnualDedExceedCtc =>
      'Annual deductions exceed Annual CTC.';

  @override
  String get falcExpChargesExceedLoan => 'Charges exceed the loan amount.';

  @override
  String get falcExpDiscountsExceedOrig =>
      'Discounts cannot exceed the original price.';

  @override
  String get falcExpMinPayNoCover =>
      'Minimum payment does not cover interest; balance will not reduce.';

  @override
  String get falcExpMonthlyPayExceedInt =>
      'Monthly payment must exceed the first month interest.';

  @override
  String get falcExpRetireGtCurrent =>
      'Retirement Age must be greater than Current Age.';

  @override
  String get falcExpClearWithin100Yrs =>
      'This payment will not clear the balance within 100 years.';

  @override
  String get falcExpUnpaidExceedWorking =>
      'Unpaid leave days cannot exceed working days per month.';

  @override
  String get falcExpEpfConstBasic =>
      'Assumes constant basic salary and EPFO-notified annual interest rate.';

  @override
  String get falcExpConstAprNoFees =>
      'Constant APR, no new purchases or late fees.';

  @override
  String get falcExpDirectHike =>
      'Direct percentage increment on current monthly/annual salary.';

  @override
  String get falcExpEstActualDiffer =>
      'Estimated result; actual terms and rounding may differ.';

  @override
  String get falcExpGrowthVary =>
      'Illustrative growth estimate. Actual returns may vary.';

  @override
  String get falcExpNpsVerify =>
      'Illustrative NPS calculation. Verify applicable NPS rules.';

  @override
  String get falcExpProcFeeTax =>
      'Tax is applied to the processing fee only. Other charges are added as entered; their tax treatment may differ by lender.';

  @override
  String get falcExpUtilExceed100 =>
      'Utilization can exceed 100% if the balance exceeds the assigned limit.';

  @override
  String falcExpFdCompoundedN(String n) {
    return 'Fixed deposit returns compounded ${n}x/year (before TDS if applicable).';
  }

  @override
  String get finProCancel => 'Cancel';

  @override
  String get finProSend => 'Send';

  @override
  String get finProIcaiTitle => 'Verify ICAI Member Credentials';

  @override
  String get finProIcaiSubtitle =>
      'Submit your official membership records for institutional CA accreditation.';

  @override
  String get finProIcaiSubmittedMsg =>
      'ICAI credentials submitted successfully for institutional verification.';

  @override
  String get finProIcaiFullName => 'CA Full Name';

  @override
  String get finProIcaiFullNameHint => 'e.g. CA Rajesh Sharma';

  @override
  String get finProIcaiFirmName => 'Firm / Practice Name';

  @override
  String get finProIcaiFirmNameHint => 'e.g. Sharma & Associates LLP';

  @override
  String get finProIcaiMembershipNo => 'ICAI Membership / Reg No.';

  @override
  String get finProIcaiEmail => 'Professional Email';

  @override
  String get finProIcaiCopLabel => 'Certificate of Practice (COP)';

  @override
  String get finProIcaiDesignationLabel => 'Member Designation';

  @override
  String get finProIcaiChapterLabel => 'ICAI Regional Council Chapter';

  @override
  String get finProIcaiAddressLabel => 'Professional Office Address';

  @override
  String get finProIcaiAddressHint =>
      'Enter registered practice address, city, state, and pincode...';

  @override
  String get finProIcaiSubmitShort => 'Submit Verification';

  @override
  String get finProIcaiSubmitFull => 'Submit for ICAI Verification';

  @override
  String get finProCopActive => 'Active';

  @override
  String get finProCopInactive => 'Inactive';

  @override
  String get finProCopApplied => 'Applied';

  @override
  String get finProCopUnderRenewal => 'Under Renewal';

  @override
  String get finProDesigAca => 'Associate Member (ACA)';

  @override
  String get finProDesigFca => 'Fellow Member (FCA)';

  @override
  String get finProErrFullName => 'Please enter your CA Full Name.';

  @override
  String get finProErrRegNo =>
      'Please enter a valid 6-digit ICAI Membership / Reg No.';

  @override
  String get finProErrFirmName => 'Please enter your Firm / Practice Name.';

  @override
  String get finProErrProfEmail =>
      'Please enter a valid Official Professional Email.';

  @override
  String get finProRegisterClientTitle => 'Register New Taxpayer Client';

  @override
  String get finProTaxpayerFullName => 'TAXPAYER FULL NAME';

  @override
  String get finProEmailAddressUpper => 'EMAIL ADDRESS';

  @override
  String get finProTaxRegimeUpper => 'TAX REGIME';

  @override
  String get finProNewTaxRegime => 'New Tax Regime';

  @override
  String get finProOldTaxRegime => 'Old Tax Regime';

  @override
  String get finProEstAnnualIncome => 'EST. ANNUAL INCOME (₹)';

  @override
  String get finProRegisterClientBtn => 'Register Client';

  @override
  String get finProRequestDocTitle => 'Request Document from Taxpayer';

  @override
  String get finProSelectClientUpper => 'SELECT CLIENT';

  @override
  String get finProSelectClientPlaceholder => 'Select Client...';

  @override
  String get finProRequestTitleUpper => 'REQUEST TITLE';

  @override
  String get finProRequestTitleHint => 'e.g. Form 16 Q4, Q1 GST Ledger...';

  @override
  String get finProDescInstructionsUpper => 'DESCRIPTION / INSTRUCTIONS';

  @override
  String get finProDescInstructionsHint =>
      'Please describe the instructions for the client...';

  @override
  String get finProDocCategoryUpper => 'DOCUMENT CATEGORY';

  @override
  String get finProPriorityUpper => 'PRIORITY';

  @override
  String get finProPriorityLow => 'Low';

  @override
  String get finProPriorityMedium => 'Medium';

  @override
  String get finProPriorityHigh => 'High';

  @override
  String get finProPriorityCritical => 'Critical';

  @override
  String get finProDocRequestIssued => 'Document request issued successfully.';

  @override
  String get finProIssueRequestBtn => 'Issue Request';

  @override
  String get finProVerifyInvoiceHeader => 'Verify Vendor Invoice against';

  @override
  String get finProVendorGstin => 'Vendor GSTIN';

  @override
  String get finProVendorName => 'Vendor Name';

  @override
  String get finProInvoiceTotalInr => 'Invoice Total Amount (INR)';

  @override
  String get finProGstRatePct => 'GST Rate %';

  @override
  String get finProMatchGstr2b => 'Match GSTR-2B';

  @override
  String get finProSettleReconciliationBtn => 'Settle Reconciliation Status';

  @override
  String get finProInviteTeamTitle => 'Invite New Team Member';

  @override
  String get finProEmailMailIdUpper => 'EMAIL ADDRESS (MAIL ID)';

  @override
  String get finProProposedRoleUpper => 'PROPOSED ROLE / DESIGNATION';

  @override
  String get finProSendInvitationBtn => 'Send Invitation';

  @override
  String get finProErrValidEmail => 'Please enter a valid email address.';

  @override
  String finProInvitationSentTo(String email) {
    return 'Invitation sent to $email';
  }

  @override
  String get finProAssignTaskTitle => 'Assign Practice Operation Task';

  @override
  String get finProOwnerEmailLabel =>
      'BUSINESS OWNER EMAIL (For sync & notification) *';

  @override
  String get finProTaskDescTitleUpper => 'TASK DESCRIPTION TITLE';

  @override
  String get finProTaskDescHint =>
      'Draft return, verify investment deductions...';

  @override
  String get finProDueDateUpper => 'DUE DATE';

  @override
  String get finProRequireDocUpload => 'Require document upload from client';

  @override
  String get finProAssignTaskBtn => 'Assign Task';

  @override
  String finProTaskAssignedNamed(String title, String client) {
    return 'Operation task \"$title\" assigned to $client successfully.';
  }

  @override
  String finProTaskAssignedGeneric(String client) {
    return 'Operation task assigned to $client successfully.';
  }

  @override
  String get finProFintechChecklistTitle =>
      'FIN-PRO-Assigned Compliance Checklist';

  @override
  String get finProFintechChecklistDesc =>
      'These are the live compliance and audit actions assigned to your account by your connected FIN-PRO. Mark them as \'Completed\' or \'In Progress\' to sync status in real time.';

  @override
  String get finProTaskDetailsUpper => 'TASK DETAILS';

  @override
  String get finProFilingStatusActionUpper => 'FILING STATUS / ACTION';

  @override
  String get finProUploadedLabel => 'Uploaded';

  @override
  String get finProAccountantConnection => 'Accountant\nConnection';

  @override
  String get finProConnectedBadge => 'Connected';

  @override
  String finProAuthAccountantPartner(String date) {
    return 'Authorized Accountant Partner • Connected since $date';
  }

  @override
  String get finProSecurityClearanceTitle =>
      'Security Clearance & Shared Privileges:';

  @override
  String get finProPrivGstTitle => 'Check GST & Tax Records';

  @override
  String get finProPrivGstSub => 'Validates input credit & filing status';

  @override
  String get finProPrivFraudTitle => 'Analyze Invoices & Fraud Risks';

  @override
  String get finProPrivFraudSub =>
      'Flags suspicious payments & variance scores';

  @override
  String get finProPrivIntlTitle => 'Map International Accounts';

  @override
  String get finProPrivIntlSub => 'IFRS / US GAAP layout mapping';

  @override
  String get finProPrivBankTitle => 'Reconcile Bank Feed Transactions';

  @override
  String get finProPrivBankSub => 'Matches inbound ledger payments';

  @override
  String get finProPortalCredsTitle =>
      'Government & Compliance Portal Credentials (Private Sharing)';

  @override
  String get finProPortalCredsDesc =>
      'Only your connected Chartered Accountant / Auditor can access these credentials after you choose to share them.';

  @override
  String get finProShowPassword => 'Show Password';

  @override
  String get finProStatusLabel => 'Status: ';

  @override
  String get finProSharedWithCa => 'Shared with CA';

  @override
  String get finProNotShared => 'Not Shared';

  @override
  String finProSaveSharePortal(String portal) {
    return 'Save & Share $portal with CA';
  }

  @override
  String get finProPortalsSupportedTitle =>
      'Compliance & Tax Portals Supported';

  @override
  String get finProPaymentHistoryTitle =>
      'Professional Service Payment History';

  @override
  String get finProNoPaymentHistory => 'No payment history recorded yet.';

  @override
  String get finProChatHint => 'Type your message to your FIN-PRO partner...';

  @override
  String get finProIcaiAuditTitle => 'ICAI Credential Audit & Verification';

  @override
  String get finProIcaiAuditSubtitle =>
      'Statutory Chartered Accountant registration validation for FIN-PRO Suite';

  @override
  String get finProIcaiCopStatusLabel => 'Certificate of Practice (COP) Status';

  @override
  String get finProIcaiDesigClassLabel => 'Designation / Classification';

  @override
  String get finProIcaiJurisdictionLabel => 'Regional Council Jurisdiction';

  @override
  String get finProIcaiRegOfficeLabel => 'Registered Office Address';

  @override
  String get finProIcaiRegOfficeHint =>
      'Enter firm or practice registered address as per ICAI records';

  @override
  String get finProIcaiSubmitInstitutional =>
      'Submit for Institutional Verification';

  @override
  String get finProCopActiveValid => 'Active (Holding Valid COP)';

  @override
  String get finProCopInactiveTransfer => 'Inactive / Under Transfer';

  @override
  String get finProTabHome => 'Home';

  @override
  String get finProTabClients => 'Clients';

  @override
  String get finProTabTasks => 'Tasks';

  @override
  String get finProTabTeams => 'Teams';

  @override
  String get finProTabTimeTracking => 'Time Tracking';

  @override
  String get finProTabWorkpaper => 'Workpaper';

  @override
  String get finProTabSmartVouching => 'Smart Vouching & Sampler';

  @override
  String get finProTabFixedAsset => 'Fixed Asset & Depreciation';

  @override
  String get finProTabDirectBrs => 'Direct Bank BRS Engine';

  @override
  String get finProTabRuleBook => 'Rule Book';

  @override
  String get finProTabConsult => 'Consult';

  @override
  String get finProTabReports => 'Reports';

  @override
  String get finProTabSeniorCa => 'Senior CA';

  @override
  String get finProTabTaxAuditor => 'Tax Auditor';

  @override
  String get finProHeroTitle => 'Auditor & Advisory Workspace';

  @override
  String get finProHeroSubtitle =>
      'Statutory & tax audit modules, and ICAI digital workpapers';

  @override
  String get finProBadgeIcaiVerified => 'ICAI VERIFIED';

  @override
  String get finProBadgeActivePractice => 'ACTIVE PRACTICE';

  @override
  String get finProComplianceScore => 'Compliance Score';

  @override
  String get finProStatutoryTrackers => 'Statutory Trackers';

  @override
  String get finProClientPortfolios => 'Client Portfolios';

  @override
  String get finProIcaiDetailsBtn => 'ICAI Details';

  @override
  String get finProVerifyIcaiBtn => 'Verify ICAI';

  @override
  String get finProAddClientBtn => 'Add Client';

  @override
  String get finProHeroBanner => 'FIN-PRO Firm Advisory Workspace';

  @override
  String get finProActiveAuditsLabel => 'Active Compliance Audits';

  @override
  String get finProSigningPartner => 'Signing Partner / Auditor';

  @override
  String get finProIcaiAccreditedBadge => 'ICAI ACCREDITED';

  @override
  String get finProVerificationRequiredBadge => 'VERIFICATION REQUIRED';

  @override
  String get finProVerifyIcaiPrompt =>
      'Verify ICAI membership & COP to enable automated UDIN generation & statutory e-filing.';

  @override
  String get finProVerifyIcaiCredsBtn => 'Verify ICAI Credentials';

  @override
  String get finProCredsVerifiedBtn => 'Credentials Verified';

  @override
  String get finProStatTotalClients => 'Total Practice Clients';

  @override
  String get finProStatActiveTaxpayers => 'Active Taxpayers Portal';

  @override
  String get finProStatAwaitingUploads => 'Awaiting Client Uploads';

  @override
  String get finProStatOutboundPending => 'Outbound requests pending';

  @override
  String get finProStatOpenTasks => 'Open Compliance Tasks';

  @override
  String get finProStatChecklistItems => 'Filing checklist items';

  @override
  String get finProStatTimesheetRecords => 'Timesheet Records';

  @override
  String get finProStatLoggedBlocks => 'Logged consulting blocks';

  @override
  String get finProQuickActionsTitle => 'Quick Practice Actions';

  @override
  String get finProQuickAddClient => 'Add New Practice Client';

  @override
  String get finProQuickRequestDoc => 'Request Client Document';

  @override
  String get finProQuickCreateTask => 'Create Operations Task';

  @override
  String get finProActivateFinPro => 'Activate FIN-PRO';

  @override
  String get finProSelectPlanPrompt =>
      'Select a FIN-PRO subscription plan to activate:';

  @override
  String get finProActivateBtn => 'Activate';

  @override
  String get finProRunComplianceScan => 'Run Compliance Scan';

  @override
  String get finProRunScanBtn => 'Run Scan';

  @override
  String get finProNoClientsScan =>
      'No connected clients found to run compliance scan.';

  @override
  String get finProNoIssuesDetected => 'No compliance issues detected.';

  @override
  String get finProCloseBtn => 'Close';

  @override
  String get finProBackToTeams => 'Back to Teams';

  @override
  String get finProTeamInvitationsTitle => 'Team Invitations & Requests';

  @override
  String get finProTeamInvitationsSub =>
      'Approve join requests or track pending invitations.';

  @override
  String get finProNoPendingRequests => 'No Pending Requests';

  @override
  String get finProNoPendingRequestsSub =>
      'All team invitations and member requests have been fully processed.';

  @override
  String get finProIncomingInvitations => 'Incoming Invitations';

  @override
  String get finProOutgoingInvitations => 'Outgoing Invitations';

  @override
  String get finProAcceptBtn => 'Accept';

  @override
  String get finProDeclineBtn => 'Decline';

  @override
  String get finProRevokeBtn => 'Revoke';

  @override
  String get finProInvitationAccepted => 'Invitation accepted';

  @override
  String get finProInvitationDeclined => 'Invitation declined';

  @override
  String get finProInvitationRevoked => 'Invitation revoked';

  @override
  String get finProReportsTitle => 'Filing Compliance & Master Sheets';

  @override
  String get finProCompileMasterBtn => 'Compile Master Audit Sheet';

  @override
  String get finProNoClientsInDb =>
      'No practice clients registered in workspace database.';

  @override
  String get subHeaderTitle => 'Subscription & Billing';

  @override
  String get subHeaderSubtitle =>
      'Manage your subscription, features and billing history.';

  @override
  String get subAnnualBillingCycle => 'Annual Billing Cycle';

  @override
  String get subMonthlyBillingCycle => 'Monthly Billing Cycle';

  @override
  String get subActiveUpper => 'ACTIVE';

  @override
  String get subLoading => 'Loading...';

  @override
  String get subFreePlan => 'Free Plan';

  @override
  String get subConnectAccountPrompt =>
      'Connect your account to view your active subscription details.';

  @override
  String subIncludedViaBundle(String plan, String email) {
    return 'Included via $plan bundle ($email).';
  }

  @override
  String subActiveForUser(String user, String tier) {
    return 'Active for $user ($tier).';
  }

  @override
  String get subNextRenewalUpper => 'NEXT RENEWAL';

  @override
  String get subSubscriptionUpper => 'SUBSCRIPTION';

  @override
  String get subActivePlanPrefix => 'ACTIVE PLAN:  ';

  @override
  String get subPaymentNotConfirmedTitle => 'Payment not confirmed';

  @override
  String get subOrderNotFoundDefault =>
      'Cliks could not find this order or its verification endpoint (HTTP 404). Keep your order reference and contact support before paying again.';

  @override
  String get subRecheckStatus => 'Recheck status';

  @override
  String subPlanActivated(String plan) {
    return 'Plan activated: $plan';
  }

  @override
  String subPaymentStatusPendingMsg(String orderId, String status) {
    return 'Payment for order $orderId is currently \"$status\". Tap Recheck status to verify again without creating a new charge.';
  }

  @override
  String subCouldNotConfirmOrder(String orderId, String statusSuffix) {
    return 'Cliks could not confirm order $orderId$statusSuffix. Tap Recheck status to retry verification without paying again.';
  }

  @override
  String subIncompleteCashfreeSession(String orderId) {
    return 'Server returned an incomplete Cashfree session for order $orderId.';
  }

  @override
  String get subPaymentCancelled => 'Payment cancelled.';

  @override
  String subCashfreeConnectFailed(String orderId) {
    return 'Cliks could not connect to Cashfree checkout for order $orderId. Keep your order reference and contact support before paying again.';
  }

  @override
  String subUpgradePlanTitle(String plan) {
    return 'Upgrade Plan — $plan';
  }

  @override
  String subMonthlyAmountChip(int amount) {
    return 'Monthly (₹$amount)';
  }

  @override
  String subAnnualAmountChip(int amount) {
    return 'Annual (₹$amount)';
  }

  @override
  String get subCustomerNameLabel => 'Customer Name';

  @override
  String get subCustomerEmailLabel => 'Customer Email';

  @override
  String get subCustomerPhoneLabel => 'Customer Phone (10 digits)';

  @override
  String subOrderCreated(String orderId) {
    return 'Order Created: $orderId';
  }

  @override
  String subEnvironmentLabel(String env, String mode) {
    return 'Environment: $env ($mode)';
  }

  @override
  String get subOpenCashfreePayment => 'Open Cashfree Payment';

  @override
  String get subErrFieldsRequired => 'Name, email, and phone are required.';

  @override
  String subCreateOrderAmount(int amount) {
    return 'Create Order (₹$amount)';
  }

  @override
  String subPlanVerifiedMsg(String status, String tier) {
    return 'Plan verified ($status): $tier';
  }

  @override
  String get subVerifyActivatePlan => 'Verify & Activate Plan';

  @override
  String get subAllPlansComparison => 'All Plans Comparison';

  @override
  String get subAllPlansComparisonSub =>
      'Click to expand or collapse full 10-category feature comparison.';

  @override
  String get subAnnualToggle => 'Annual';

  @override
  String get subSave20 => 'Save 20%';

  @override
  String get subMonthlyToggle => 'Monthly';

  @override
  String get subPerMonthSlash => ' / month';

  @override
  String get subPerYearSlash => ' / year';

  @override
  String get subFreeForever => 'Free forever';

  @override
  String subBilledMonthly(String price) {
    return 'Billed monthly ($price/month)';
  }

  @override
  String get subProcessing => 'Processing...';

  @override
  String get subYourCurrentPlan => 'Your current plan';

  @override
  String get subYourActivePlan => 'Your Active Plan';

  @override
  String get subSwitchToFree => 'Switch to Free';

  @override
  String get subUpgradeYourPlan => 'Upgrade your plan';

  @override
  String get subUpgradePlanBtn => 'Upgrade Plan';

  @override
  String get subDowngradeToFreeMsg =>
      'Contact support or cancel renewal to downgrade to Free.';

  @override
  String get subWhatsIncludedUpper => 'WHAT\'S INCLUDED';

  @override
  String get subBackToSubscription => 'Back to Subscription';

  @override
  String get subPlatformFeatures => 'Platform Features';

  @override
  String get subCompareQuotas => 'Compare exact quotas & parameters';

  @override
  String get subBillingHistoryTitle => 'Billing & Statement History';

  @override
  String get subInvoiceIdUpper => 'INVOICE ID';

  @override
  String get subBillingDateUpper => 'BILLING DATE';

  @override
  String get subTierDetailsUpper => 'TIER DETAILS';

  @override
  String get subStatusUpper => 'STATUS';

  @override
  String get subAmountPaidUpper => 'AMOUNT PAID';

  @override
  String get subStatusPaid => 'Paid';

  @override
  String subSaveAmount(String amount) {
    return 'Save ₹$amount';
  }

  @override
  String subEquivalentPerMonth(int amount) {
    return '(Equivalent to ₹$amount per month)';
  }

  @override
  String get subPlanFree => 'Free';

  @override
  String get subPlanStandard => 'Standard';

  @override
  String get subPlanGrowth => 'Growth';

  @override
  String get subPlanElite => 'Elite';

  @override
  String get subPlanFreeWho =>
      'For everyday shoppers and casual expense trackers.';

  @override
  String get subPlanStandardWho =>
      'For active budgeters, households and frequent bill-splitters.';

  @override
  String get subPlanGrowthWho =>
      'For growing investors, power budgeters and active deal explorers.';

  @override
  String get subPlanEliteWho =>
      'For wealth planners, active investors and SME deal participants.';

  @override
  String get subAnnualBillStandard => '₹1,188 billed annually. Save ₹600/yr.';

  @override
  String get subAnnualBillGrowth => '₹2,388 billed annually. Save ₹3,600/yr.';

  @override
  String get subAnnualBillElite => '₹3,588 billed annually. Save ₹4,800/yr.';

  @override
  String get subHeroWatchYour => 'Watch your ';

  @override
  String get subHeroMoneyWorld => 'money world';

  @override
  String get subHeroGrow => ' grow';

  @override
  String subShowCalcsLabel(String tier) {
    return 'Show $tier calculators';
  }

  @override
  String subHideCalcsLabel(String tier) {
    return 'Hide $tier calculators';
  }

  @override
  String get subCompareSubtitle =>
      'Compare 10 categories and 60 features across Free, Standard, Growth and Elite.';

  @override
  String subBilledAnnuallyAt(String price) {
    return 'Billed annually at $price / yr';
  }

  @override
  String get subCellAvailable => 'Available';

  @override
  String get subCellLocked => 'Locked';

  @override
  String get subCellBasic => 'Basic';

  @override
  String get subCellAdvanced => 'Advanced';

  @override
  String get subCellFullAccess => 'Full Access';

  @override
  String get subCellNotListed => 'Not listed';

  @override
  String get subCatDashboardTracking => 'Dashboard and tracking';

  @override
  String get subCatInvestments => 'Investments';

  @override
  String get subCatLoansDebt => 'Loans and debt';

  @override
  String get subCatBillsRenewals => 'Bills and renewals';

  @override
  String get subCatReports => 'Reports';

  @override
  String get subCatBanking => 'Banking';

  @override
  String get subCatGroupsSplits => 'Groups and splits';

  @override
  String get subCatPlannerWallets => 'Planner and wallets';

  @override
  String get subCatStoreRewards => 'Store links and rewards';

  @override
  String get subCatAnalyticsExtras => 'Analytics and extras';

  @override
  String get subCatSecuritySupport => 'Security and support';

  @override
  String get subFeatDashFree =>
      'Dashboard, Budget Planner, Basic Income/Expense Tracking';

  @override
  String get subFeatDashStandard =>
      'Dashboard, Budget Planner, Full Income/Expense Management';

  @override
  String get subFeatDashGrowth =>
      'Financial Dashboard, Budget Planner, Income, Expenses, Segregation Goals';

  @override
  String get subFeatDashElite =>
      'Complete Financial Dashboard, Budget Planner, Full Income and Expense Management';

  @override
  String get subFeatInvFree => 'Investment Portfolio (excluding rebalancing)';

  @override
  String get subFeatInvStandard => '5 Investment Comparisons';

  @override
  String get subFeatInvGrowth => '10 Investment Comparisons';

  @override
  String get subFeatInvElite =>
      'Unlimited Investment Comparisons and Segregation Goals';

  @override
  String get subFeatLoanFree => 'Basic Loan Map';

  @override
  String get subFeatLoanStandard => 'Debt Snowball Analysis';

  @override
  String get subFeatLoanGrowth =>
      'Advanced Loan Map, Debt Snowball and Avalanche';

  @override
  String get subFeatLoanElite => 'Full Loan Management and Debt Payoff Planner';

  @override
  String get subFeatBillsFree => 'Manual Bills and Renewals';

  @override
  String get subFeatBillsStandard =>
      'Manual Bills, Renewals, Point History, Warranty Vault';

  @override
  String get subFeatBillsGrowth =>
      'Automatic Bills, Renewals, Warranty Vault, SpendWise (up to 3 products)';

  @override
  String get subFeatBillsElite =>
      'Automatic Bills, Renewals, Warranty Vault, Full SpendWise';

  @override
  String get subFeatRepFree => 'Monthly Financial Reports';

  @override
  String get subFeatRepStandard => 'Custom Reports, Data Export';

  @override
  String get subFeatRepGrowth =>
      'Advanced Reports, CA Tax Pack, Point History Export';

  @override
  String get subFeatRepElite => 'Advanced Reports, CA Tax Pack, Data Export';

  @override
  String get subFeatBankFree => 'Unlimited Transactions';

  @override
  String get subFeatBankStandard => '2 Bank Accounts';

  @override
  String get subFeatBankGrowth =>
      'Manual Reconciliation, 5 Bank Accounts, Low-Balance Alerts';

  @override
  String get subFeatBankElite =>
      'Auto-Reconciliation, Bulk Voucher Audit, 10 Bank Accounts';

  @override
  String get subFeatGroupFree => '2 Financial Groups, 15 Bill Splits';

  @override
  String get subFeatGroupStandard =>
      '15 Financial Groups, Unlimited Bill Splits';

  @override
  String get subFeatGroupGrowth =>
      'Connected People Network, Unlimited Groups and Bill Splits';

  @override
  String get subFeatGroupElite =>
      'Full People Network, Unlimited Groups, Split and Collect with Document Upload and Reminders';

  @override
  String get subFeatPlanFree => 'Financial Planner, 5 Segregation Wallets';

  @override
  String get subFeatPlanStandard => 'Financial Planner, 15 Segregation Wallets';

  @override
  String get subFeatPlanGrowth =>
      'Financial Planner, Unlimited Segregation Wallets';

  @override
  String get subFeatFinProStandard =>
      'FIN-PRO Preview, Financial Tools, Auditor Invites';

  @override
  String get subFeatFinProGrowth =>
      'Full FIN-PRO, Financial Tools, Auditor Invites';

  @override
  String get subFeatFinProElite =>
      'Full FIN-PRO, Financial Tools, Document Download, Auditor Invites';

  @override
  String get subFeatStoreFree => '5 Store Links, Standard Referral Rewards';

  @override
  String get subFeatStoreStandard => '10 Store Links, 1.5× Referral Rewards';

  @override
  String get subFeatStoreGrowth =>
      '20 Store Links, 2× Referral Rewards with Deal Credits';

  @override
  String get subFeatStoreElite =>
      'Unlimited Store Links, 3× Referral Rewards with Deal Credits';

  @override
  String get subFeatAnaFree =>
      'Basic Analytics, Point History, Calendar, Notes';

  @override
  String get subFeatAnaStandard =>
      'Standard Analytics, Calendar, Notes, Ad-Free';

  @override
  String get subFeatAnaGrowth => 'Advanced Analytics, Calendar, Notes, Ad-Free';

  @override
  String get subFeatAnaElite =>
      'All Analytics Cards, Point History, Calendar, Notes, Ad-Free';

  @override
  String get subFeatSecFree => 'SSL/TLS, Basic Support';

  @override
  String get subFeatSecStandard => 'SSL/TLS, Priority Support';

  @override
  String get subFeatSecGrowthElite => 'SSL/TLS, Dedicated Support';

  @override
  String get plannerSubtitle =>
      'Schedule and manage upcoming transfers and collections with ease.';

  @override
  String get plannerTabPaymentPlanner => 'Payment Planner';

  @override
  String get plannerTabMyPlans => 'My Plans';

  @override
  String get plannerSchedulePayment => 'Schedule Payment';

  @override
  String get plannerEditScheduledPayment => 'Edit Scheduled Payment';

  @override
  String get plannerScheduleNewPayment => 'Schedule New Payment';

  @override
  String get plannerSelectAccountFirst => 'Select an account first.';

  @override
  String get plannerPaymentScheduledSuccess =>
      'Payment scheduled successfully.';

  @override
  String get plannerPaymentUpdatedSuccess => 'Scheduled payment updated.';

  @override
  String get plannerActionFailed => 'Action failed. Please try again.';

  @override
  String get plannerFailedToLoad => 'Failed to load scheduled payments.';

  @override
  String get plannerTotalScheduledUpper => 'TOTAL SCHEDULED';

  @override
  String get plannerTotalSendedUpper => 'TOTAL SENDED';

  @override
  String get plannerTotalReceivedUpper => 'TOTAL RECEIVED';

  @override
  String get plannerPendingTaskUpper => 'PENDING TASK';

  @override
  String get plannerTotalScheduled => 'Total Scheduled';

  @override
  String get plannerTotalSended => 'Total Sended';

  @override
  String get plannerTotalReceived => 'Total Received';

  @override
  String get plannerPendingTask => 'Pending Task';

  @override
  String plannerNPlans(int count) {
    return '$count Plans';
  }

  @override
  String plannerNActive(int count) {
    return '$count Active';
  }

  @override
  String get plannerBannerUpper => 'RECURRING PAYMENT PLANNER';

  @override
  String get plannerAutoScheduleUpper => 'AUTO-SCHEDULE';

  @override
  String get plannerFilterAll => 'All';

  @override
  String get plannerFilterSend => 'Send';

  @override
  String get plannerFilterReceived => 'Received';

  @override
  String get plannerSearchSchedules => 'Search schedules...';

  @override
  String get plannerMarkPending => 'Mark pending';

  @override
  String get plannerMarkCompleted => 'Mark completed';

  @override
  String get plannerStatusUpdated => 'Status updated.';

  @override
  String get plannerPaymentDeleted => 'Scheduled payment deleted.';

  @override
  String get plannerNoScheduledPayments => 'No scheduled payments found.';

  @override
  String get plannerSelectAccountTitle => 'Select an account';

  @override
  String get plannerSelectAccountBody =>
      'Choose an active account in the top bar to load and manage scheduled payments.';

  @override
  String get plannerAccountChangedErr =>
      'The active account changed. Reopen this form to continue.';

  @override
  String get plannerFailedToSchedule =>
      'Failed to schedule payment. Please try again.';

  @override
  String get plannerIAmSending => 'I am Sending';

  @override
  String get plannerIAmReceiving => 'I am Receiving';

  @override
  String get plannerReferenceNameUpper => 'REFERENCE NAME';

  @override
  String get plannerReferenceNameHint => 'e.g. Monthly Rent, Client Payment';

  @override
  String get plannerAmountInrUpper => 'AMOUNT (₹)';

  @override
  String get plannerScheduledDateUpper => 'SCHEDULED DATE';

  @override
  String get plannerAddGoalTitle => 'Add Financial Goal';

  @override
  String get plannerGoalTitleLabel => 'Goal Title';

  @override
  String get plannerSaveGoalBtn => 'Save Goal';

  @override
  String get myPlansSubtitle =>
      'Create, manage, and track your financial plans in one place.';

  @override
  String get myPlansLocalNotice => 'Plans are currently stored on this device.';

  @override
  String get myPlansAddPlan => 'Add Plan';

  @override
  String get myPlansEditPlan => 'Edit Plan';

  @override
  String get myPlansDeletePlan => 'Delete Plan';

  @override
  String get myPlansEnterPlanName => 'Please enter a plan name.';

  @override
  String get myPlansTotalPlansUpper => 'TOTAL PLANS';

  @override
  String get myPlansTotalBudgetUpper => 'TOTAL PLANNED BUDGET';

  @override
  String get myPlansTotalSavedUpper => 'TOTAL SAVED';

  @override
  String get myPlansTotalPaidUpper => 'TOTAL AMOUNT PAID';

  @override
  String get myPlansCompletedUpper => 'COMPLETED PLANS';

  @override
  String get myPlansRemainingUpper => 'REMAINING FUNDING REQUIRED';

  @override
  String get myPlansEmptyInitial =>
      'No plans yet. Select Add Plan to get started.';

  @override
  String get myPlansEmptyFiltered =>
      'No plans match your current search or filters.';

  @override
  String get myPlansSearchHint => 'Search Plans';

  @override
  String get myPlansAllCategories => 'All Categories';

  @override
  String get myPlansAllStatuses => 'All Statuses';

  @override
  String get myPlansCatEducation => 'Education';

  @override
  String get myPlansCatWedding => 'Wedding';

  @override
  String get myPlansCatTravel => 'Travel';

  @override
  String get myPlansCatHealthcare => 'Healthcare';

  @override
  String get myPlansCatHome => 'Home';

  @override
  String get myPlansStatusUpcoming => 'Upcoming';

  @override
  String get myPlansStatusInProgress => 'In Progress';

  @override
  String get myPlansStatusCompleted => 'Completed';

  @override
  String get myPlansPlannedBudget => 'Planned Budget';

  @override
  String get myPlansSaved => 'Saved';

  @override
  String get myPlansRemaining => 'Remaining';

  @override
  String myPlansPctReady(String pct) {
    return '$pct% ready';
  }

  @override
  String get myPlansReset => 'Reset';

  @override
  String get myPlansSavePlan => 'Save Plan';

  @override
  String get myPlansPlanDetails => 'Plan Details';

  @override
  String get myPlansPlanName => 'Plan Name';

  @override
  String get myPlansNameYourPlan => 'Name your plan';

  @override
  String get myPlansCategory => 'Category';

  @override
  String get myPlansTargetDate => 'Target Date';

  @override
  String get myPlansOptionalTargetDate => 'Optional target date';

  @override
  String get myPlansStatus => 'Status';

  @override
  String get myPlansNotesOptional => 'Notes (optional)';

  @override
  String get myPlansNotesHint => 'Add details about your plan';

  @override
  String get myPlansPaymentsFunding => 'Payments & Funding';

  @override
  String get myPlansCalcSummary => 'Calculation Summary';

  @override
  String get myPlansFinancialBreakdown => 'Financial Breakdown';

  @override
  String get myPlansEnterValidExpenses =>
      'Enter valid expenses to see your funding breakdown.';

  @override
  String get subTrialWorkspaceRunning =>
      'Your workspace is running the Books Trial Plan.';

  @override
  String subTrialDaysRemaining(int days) {
    return '$days days remaining';
  }

  @override
  String get topNavOpenMenu => 'Open menu';

  @override
  String get topNavGlobalSearch => 'Global Search';

  @override
  String get topNavGlobalSearchHint => 'Global Search — pages, tools, features';

  @override
  String get topNavSearchPagesHint => 'Search pages, features and tools...';

  @override
  String topNavFeaturesFound(int count) {
    return '$count Features found';
  }

  @override
  String get topNavSearchNavHint =>
      '↑↓ Navigate  •  Enter Select  •  Esc Close';

  @override
  String get topNavSearchNoMatch =>
      'No matching page. Try a menu name, or connect full Global Search to find records.';

  @override
  String get topNavQuickToolbar => 'Quick toolbar';

  @override
  String get topNavPosSettings => 'POS Settings';

  @override
  String get topNavPosMenu => 'POS Menu';

  @override
  String get topNavSelectPosWarehouse => 'Select POS Warehouse';

  @override
  String get topNavHoldCarts => 'Hold Carts';

  @override
  String get topNavSalesHistory => 'Sales History';

  @override
  String get topNavQuickAddProduct => 'Quick Add Product';

  @override
  String get topNavFinProAuditHub => 'FIN-PRO Audit Hub';

  @override
  String get topNavAccountSettings => 'Account Settings';

  @override
  String get topNavOpenToolbar => 'Open Toolbar';

  @override
  String get topNavCloseToolbar => 'Close Toolbar';

  @override
  String get topNavUserFallback => 'User';

  @override
  String get topNavPldShort => 'PLD';

  @override
  String topNavPointsLabel(String points) {
    return '$points Pts';
  }

  @override
  String topNavUnreadCount(int count) {
    return '$count unread';
  }

  @override
  String get topNavMarkAllRead => 'Mark all as read';

  @override
  String get topNavMarkAsRead => 'Mark as read';

  @override
  String get topNavRead => 'Read';

  @override
  String get topNavNoNotifications => 'No notifications yet.';

  @override
  String get topNavNotificationFallback => 'Notification';

  @override
  String get topNavLedger => 'Ledger';

  @override
  String get topNavCatSystem => 'SYSTEM';

  @override
  String get topNavCatAudit => 'AUDIT';

  @override
  String get topNavKindPage => 'Page';

  @override
  String get topNavKindModule => 'Module';

  @override
  String get topNavSearchTitleAccounting => 'Accounting & Ledger';

  @override
  String get topNavSearchDescAccounting =>
      'Double-entry general ledger, daybook & chart of accounts';

  @override
  String get topNavSearchTitleProfileKyc => 'User Profile & KYC';

  @override
  String get topNavSearchDescProfileKyc =>
      'Profile details, business name, avatar and email';

  @override
  String get topNavSearchTitleBooksWs => 'Books Workspace';

  @override
  String get topNavSearchDescBooksWs => 'Enterprise ERP, Invoicing & Accounts';

  @override
  String get topNavSearchDescFinPro =>
      'Chartered Accountant portal, Section 43B(h) MSME & Form 3CD';

  @override
  String get topNavSearchDescPlanner => 'Plan scheduled and upcoming payments';

  @override
  String get topNavSearchTitleEduPlanner => 'Education Fee & Semester Planner';

  @override
  String get topNavSearchDescEduPlanner =>
      'Plan education expenses and semester payments';

  @override
  String get topNavSearchDescDashboard => 'Overview of your books and balances';

  @override
  String get topNavSearchDescFalc =>
      'Financial calculators for savings, loans and taxes';

  @override
  String get topNavSearchDescIncome => 'Income and received payments';

  @override
  String get topNavSearchDescExpenses =>
      'Record and review your business expenses';

  @override
  String get topNavSearchDescPurchases => 'Purchase invoices and details';

  @override
  String get topNavSearchTitleReports => 'Reports & Analytics';

  @override
  String get topNavSearchDescReports =>
      'Business reports and financial insights';

  @override
  String get topNavSearchTitlePaymentsWs => 'Payments Workspace';

  @override
  String get topNavSearchDescPaymentsWs =>
      'Transactions, planning and finance tools';

  @override
  String get topNavSearchDescTransactions =>
      'Review and manage payment transactions';

  @override
  String get topNavSearchDescSegregation => 'Categorize and organize payments';

  @override
  String get topNavSearchDescSplitCollect =>
      'Split shared expenses and collect payments';

  @override
  String get topNavSearchTitleFinTools => 'Financial Tools';

  @override
  String get topNavSearchDescFinTools =>
      'Simulators, financial plans and investment tools';

  @override
  String get topNavSearchDescPeople => 'People, contacts and related records';

  @override
  String get topNavSearchDescTradingDocs =>
      'Financial learning and trading resources';

  @override
  String get topNavSearchTitlePld => 'Partner Launch Desk';

  @override
  String get topNavSearchDescPld => 'Partner Launch Desk — coming soon';

  @override
  String get topNavSearchDescReferEarn => 'Invite and refer contacts';

  @override
  String get topNavSearchDescSettings =>
      'Configure your application preferences';

  @override
  String get topNavSearchDescHelp => 'Support and guidance';

  @override
  String get acctMenuPrimaryToast => 'Account is set as Primary.';

  @override
  String get acctMenuMakePrimary => 'Make it Primary';

  @override
  String get acctMenuManageAccount => 'Manage your account';

  @override
  String get acctMenuManageBranches => 'Manage Branches';

  @override
  String get acctMenuManageSubIds => 'Manage SubIDs';

  @override
  String get acctMenuAddAnother => 'Add another account';

  @override
  String get acctMenuSignOutAll => 'Sign out of all accounts';

  @override
  String get acctMenuSignOut => 'Sign out';

  @override
  String get dashSubtitle =>
      'Monitor your personal finance & operational intelligence suite.';

  @override
  String get dashAllTime => 'All Time';

  @override
  String get dashCalendar => 'Calendar';

  @override
  String get dashCustomiseDashboard => 'Customise Dashboard';

  @override
  String get dashCustomize => 'Customize';

  @override
  String get dashFromLabel => 'From:';

  @override
  String get dashToLabel => 'To:';

  @override
  String get dashIncomeRecorded => 'Income recorded';

  @override
  String get dashRecordedSpend => 'Recorded spend';

  @override
  String get dashSafeToSpend => 'Safe to spend';

  @override
  String get dashDeficitBalance => 'Deficit balance';

  @override
  String get dashActiveInvestmentsUpper => 'ACTIVE\nINVESTMENTS';

  @override
  String get dashPortfolioValue => 'Portfolio value';

  @override
  String get dashActivePeopleUpper => 'ACTIVE PEOPLE';

  @override
  String dashContactsCount(int count) {
    return '$count Contacts';
  }

  @override
  String get dashSavedContacts => 'Saved contacts';

  @override
  String get dashActiveSegregationsUpper => 'ACTIVE\nSEGREGATIONS';

  @override
  String dashRecordsCount(int count) {
    return '$count Records';
  }

  @override
  String get dashActiveGoals => 'Active goals';

  @override
  String get dashQuickActionCenter => 'Quick Action Center';

  @override
  String get dashManage => 'Manage';

  @override
  String get dashManageShortcuts => 'Manage Shortcuts';

  @override
  String get dashFinancialInsights => 'Financial Insights';

  @override
  String get dashAddCards => 'Add Cards';

  @override
  String dashIncomeVsExpenseActivity(int year) {
    return 'Monthly income and expense activity for $year.';
  }

  @override
  String dashNoMatchingTransactionsYear(int year) {
    return 'No matching transactions for $year.';
  }

  @override
  String dashIncShort(String amount) {
    return 'Inc: $amount';
  }

  @override
  String dashExpShort(String amount) {
    return 'Exp: $amount';
  }

  @override
  String get dashActiveWalletsUpper => 'ACTIVE WALLETS';

  @override
  String dashEstablishedCount(int count) {
    return '$count Established';
  }

  @override
  String get dashTargetSavedUpper => 'TARGET SAVED';

  @override
  String get dashSummaryKpiCards => 'Summary KPI Cards';

  @override
  String get dashIncomeVsExpenseChart => 'Income vs Expense Chart';

  @override
  String get dashFundSegregationCard => 'Fund Segregation Card';

  @override
  String get dashConfigureQuickActions => 'Configure Quick Actions';

  @override
  String get dashConfigureQuickActionsSub =>
      'Pin your most frequent workflows straight to the Dashboard overview.';

  @override
  String get dashSaveConfiguration => 'Save Configuration';

  @override
  String dashShortcutsActiveCount(int active, int total) {
    return '$active of $total shortcuts active';
  }

  @override
  String dashActiveCountShort(int active, int total) {
    return '$active of $total active';
  }

  @override
  String get dashSelectAll => 'Select All';

  @override
  String get dashDeselectAll => 'Deselect All';

  @override
  String get dashScNewInvoice => 'New Invoice';

  @override
  String get dashScSalesOrders => 'Sales Orders';

  @override
  String get dashScAddProduct => 'Add Product';

  @override
  String get dashScPosBilling => 'POS Billing';

  @override
  String get dashScAttendance => 'Attendance';

  @override
  String get dashScSuppliers => 'Suppliers';

  @override
  String get dashScAddCustomer => 'Add Customer';

  @override
  String get dashScNewPurchasePo => 'New Purchase PO';

  @override
  String get dashScStaffClaim => 'Staff Claim';

  @override
  String get dashScOnboardStaff => 'Onboard Staff';

  @override
  String get dashScGstRecords => 'GST Records';

  @override
  String get dashScMarketingHub => 'Marketing Hub';

  @override
  String get dashScPurchaseBills => 'Purchase Bills';

  @override
  String get dashScNewPurchaseBill => 'New Purchase Bill';

  @override
  String get dashScPurchaseReturns => 'Purchase Returns';

  @override
  String get dashScNewPurchaseReturn => 'New Purchase Return';

  @override
  String get dashScSalesReturns => 'Sales Returns';

  @override
  String get dashScStockManagement => 'Stock Management';

  @override
  String get dashScGodownWarehouse => 'Godown/Warehouse';

  @override
  String get dashScBarcodeGenerator => 'Barcode Generator';

  @override
  String get dashScPaymentsLedger => 'Payments Ledger';

  @override
  String get dashScCompanyWallet => 'Company Wallet';

  @override
  String get dashScLoyaltyRewards => 'Loyalty Rewards';

  @override
  String get dashScStaffPayroll => 'Staff Payroll';

  @override
  String get dashScDoubleEntry => 'Double Entry Accounting';

  @override
  String get dashScDeliveryChallan => 'Delivery Challan';

  @override
  String get dashScThemeCustomization => 'Theme Customization';

  @override
  String get dashCardFinancialOverviewDesc =>
      'Gauge meters for Balance, Cash Flow, and Spending against your budget.';

  @override
  String get dashCardBalanceTrend => 'Balance Trend';

  @override
  String get dashCardBalanceTrendDesc =>
      'Account balance trend over time with previous period comparison.';

  @override
  String get dashCardExpensesStructure => 'Expenses Structure';

  @override
  String get dashCardExpensesStructureDesc =>
      'Donut breakdown of total expenses across categories and percentages.';

  @override
  String get dashCardCashFlowTrend => 'Cash Flow Trend';

  @override
  String get dashCardCashFlowTrendDesc =>
      'Combined bar & line chart comparing income, expenses, and net cash flow.';

  @override
  String get dashCardExpCatTrend => 'Expense Category Trend';

  @override
  String get dashCardExpCatTrendDesc =>
      'Stacked bar chart showing date-wise spending across expense categories.';

  @override
  String get dashCardNatureOfSpending => 'Nature of Spending';

  @override
  String get dashCardNatureOfSpendingDesc =>
      'Classify and analyze expenses across Must, Need, and Want.';

  @override
  String get dashCardLastRecords => 'Last Records';

  @override
  String get dashCardLastRecordsDesc =>
      'Latest income and expense entries sorted by date and time.';

  @override
  String get dashCardDailyAllowance => 'Daily Spending Allowance';

  @override
  String get dashCardDailyAllowanceDesc =>
      'Daily budget allowance based on remaining monthly budget and days.';

  @override
  String get dashCardNoSpendStreak => 'No-Spend Streak';

  @override
  String get dashCardNoSpendStreakDesc =>
      'Track consecutive days without recorded expenses and weekly progress.';

  @override
  String get dashCardUpcomingCommitments => 'Upcoming Financial Commitments';

  @override
  String get dashCardUpcomingCommitmentsDesc =>
      'Pending bills, scheduled payments, renewals, and loan/EMI dues.';

  @override
  String get dashCardSpendingCalendar => 'Spending Calendar';

  @override
  String get dashCardSpendingCalendarDesc =>
      'Monthly calendar heatmap showing daily spending intensity and details.';

  @override
  String get dashCardSavingsRateDesc =>
      'Percentage of income saved during the selected reporting period.';

  @override
  String get dashAddAnalyticsCardsTitle => 'Add Financial Analytics Cards';

  @override
  String get dashAddAnalyticsCardsSub =>
      'Choose widgets to add to your dashboard. Previews below show sample data.';

  @override
  String get dashAlreadyAdded => 'Already Added';

  @override
  String get dashSamplePreview => 'SAMPLE PREVIEW';

  @override
  String dashCardsSelectedCount(int count) {
    return '$count cards selected';
  }

  @override
  String get dashAddSelectedCards => 'Add Selected Cards';

  @override
  String get dashSelectPeriod => 'Select period';

  @override
  String get dash7Days => '7 Days';

  @override
  String get dash30Days => '30 Days';

  @override
  String get dash90Days => '90 Days';

  @override
  String get dashCurrentBalance => 'Current Balance';

  @override
  String dashPrevAmount(String amount) {
    return 'Prev: $amount';
  }

  @override
  String get dashAvailableAccountBalance => 'Available Account Balance';

  @override
  String get dashIncomeAboveZero => 'Income (Above Zero)';

  @override
  String get dashExpensesBelowZero => 'Expenses (Below Zero)';

  @override
  String get dashNetCashFlow => 'Net Cash Flow';

  @override
  String get dashNoRecordsFound => 'No income or expense records found yet.';

  @override
  String get dashNoMonthlyBudget =>
      'No monthly budget configured yet. Set a budget to calculate your daily spending allowance.';

  @override
  String get dashSetBudget => 'Set Budget';

  @override
  String dashPerDayAmount(String amount) {
    return '$amount / day';
  }

  @override
  String dashDaysLeftInclToday(int days) {
    return '$days days left incl. today';
  }

  @override
  String get dashBudget => 'Budget';

  @override
  String get dashSpent => 'Spent';

  @override
  String get dashNext7D => 'Next 7D';

  @override
  String get dashNext15D => 'Next 15D';

  @override
  String get dashNext30D => 'Next 30D';

  @override
  String dashTotalColonAmount(String amount) {
    return 'Total: $amount';
  }

  @override
  String dashNoPendingCommitments(int days) {
    return 'No pending commitments in the next $days days.';
  }

  @override
  String get dashDuePrefix => 'Due';

  @override
  String get dashCurrentStreak => 'Current Streak';

  @override
  String get dashLongest => 'Longest';

  @override
  String dashDaysCount(int days) {
    return '$days days';
  }

  @override
  String get dashBasedOnRecordedExpenses =>
      'Based on recorded expenses (excluding internal transfers).';

  @override
  String get dashHighestPrefix => 'Highest:';

  @override
  String dashNoSpendDaysCount(int days) {
    return 'No-Spend Days: $days';
  }

  @override
  String get dashMust => 'Must';

  @override
  String get dashNeed => 'Need';

  @override
  String get dashWant => 'Want';

  @override
  String get dashUnclassified => 'Unclassified';

  @override
  String get dashDayMon => 'Mon';

  @override
  String get dashDayTue => 'Tue';

  @override
  String get dashDayWed => 'Wed';

  @override
  String get dashDayThu => 'Thu';

  @override
  String get dashDayFri => 'Fri';

  @override
  String get dashDaySat => 'Sat';

  @override
  String get dashDaySun => 'Sun';

  @override
  String get dashMonthJanShort => 'Jan';

  @override
  String get dashMonthFebShort => 'Feb';

  @override
  String get dashMonthMarShort => 'Mar';

  @override
  String get dashMonthAprShort => 'Apr';

  @override
  String get dashMonthMayShort => 'May';

  @override
  String get dashMonthJunShort => 'Jun';

  @override
  String get dashMonthJulShort => 'Jul';

  @override
  String get dashMonthAugShort => 'Aug';

  @override
  String get dashMonthSepShort => 'Sep';

  @override
  String get dashMonthOctShort => 'Oct';

  @override
  String get dashMonthNovShort => 'Nov';

  @override
  String get dashMonthDecShort => 'Dec';

  @override
  String get subMobIndividualPlans => 'Individual plans';

  @override
  String get subMobTransparentPricingSub =>
      'Transparent annual pricing — click any plan to explore included features.';

  @override
  String get subMobBadgeGetStarted => 'GET STARTED';

  @override
  String get subMobBadgeEveryday => 'EVERYDAY FINANCE';

  @override
  String get subMobBadgeSmartInv => 'SMART INVESTING';

  @override
  String get subMobBadgePremium => 'PREMIUM ACCESS';

  @override
  String get subMobPerMoShort => '/ mo';

  @override
  String get subMobSave600 => 'Save ₹600/yr';

  @override
  String get subMobSave3600 => 'Save ₹3,600/yr';

  @override
  String get subMobSave4800 => 'Save ₹4,800/yr';

  @override
  String get subMobCalcBasicTitle => 'Basic Financial Calculators';

  @override
  String get subMobCalcStdTitle => 'Standard Financial Calculators';

  @override
  String get subMobCalcAdvTitle => 'Advanced Financial Calculators';

  @override
  String get subMobCalcFullTitle => 'Full Access to Financial Calculators';

  @override
  String get subMobFree1 =>
      'Dashboard, Budget Planner & Basic Income/Expense Tracking';

  @override
  String get subMobFree2 =>
      'Investment Portfolio (Excluding Rebalancing) & Basic Loan Map';

  @override
  String get subMobFree3 =>
      'Manual Bills, Renewals & Monthly Financial Reports';

  @override
  String get subMobFree4 =>
      'Unlimited Transactions, 2 Financial Groups & 15 Bill Splits';

  @override
  String get subMobFree6 => 'Financial Planner & 5 Segregation Wallets';

  @override
  String get subMobFree7 => '5 Store Links & Standard Referral Rewards';

  @override
  String get subMobFree8 =>
      'Basic Financial Analytics, Point History, Calendar, Notes, SSL/TLS & Basic Support';

  @override
  String get subMobStd1 =>
      'Dashboard, Budget Planner & Full Income/Expense Management';

  @override
  String get subMobStd2 => '5 Investment Comparisons & Debt Snowball Analysis';

  @override
  String get subMobStd3 =>
      'Manual Bills, Renewals, Point History & Warranty Vault';

  @override
  String get subMobStd4 => 'Custom Reports, Data Export & 2 Bank Accounts';

  @override
  String get subMobStd5 => '15 Financial Groups & Unlimited Bill Splits';

  @override
  String get subMobStd7 => 'Financial Planner & 15 Segregation Wallets';

  @override
  String get subMobStd8 => 'FIN-PRO Preview, Financial Tools & Auditor Invites';

  @override
  String get subMobStd9 => '10 Store Links & 1.5x Referral Rewards';

  @override
  String get subMobStd10 =>
      'Standard Financial Analytics, Calendar, Notes, Ad-Free Access, SSL/TLS & Priority Support';

  @override
  String get subMobGro1 =>
      'Financial Dashboard, Budget Planner, Income, Expenses & Segregation Goals';

  @override
  String get subMobGro2 => '10 Investment Comparisons & Advanced Loan Map';

  @override
  String get subMobGro3 => 'Debt Snowball & Avalanche Strategies';

  @override
  String get subMobGro4 =>
      'Automatic Bills, Renewals, Warranty Vault & SpendWise (Up to 3 Products)';

  @override
  String get subMobGro5 =>
      'Advanced Reports, CA Tax Pack & Point History Export';

  @override
  String get subMobGro6 =>
      'Manual Reconciliation, 5 Bank Accounts & Low-Balance Alerts';

  @override
  String get subMobGro7 =>
      'Connected People Network, Unlimited Groups & Bill Splits';

  @override
  String get subMobGro9 => 'Financial Planner & Unlimited Segregation Wallets';

  @override
  String get subMobGro10 => 'Full FIN-PRO, Financial Tools & Auditor Invites';

  @override
  String get subMobGro11 =>
      '20 Store Links & 2x Referral Rewards with Deal Credits';

  @override
  String get subMobGro12 =>
      'Advanced Financial Analytics, Calendar, Notes, Ad-Free Access, SSL/TLS & Dedicated Support';

  @override
  String get subMobEli1 => 'Complete Financial Dashboard & Budget Planner';

  @override
  String get subMobEli2 => 'Full Income & Expense Management';

  @override
  String get subMobEli3 =>
      'Unlimited Investment Comparisons & Segregation Goals';

  @override
  String get subMobEli4 => 'Full Loan Management & Debt Payoff Planner';

  @override
  String get subMobEli5 => 'Automatic Bills, Renewals & Warranty Vault';

  @override
  String get subMobEli6 => 'Full SpendWise Access';

  @override
  String get subMobEli7 =>
      'Advanced Financial Reports, CA Tax Pack & Data Export';

  @override
  String get subMobEli8 =>
      'Auto-Reconciliation, Bulk Voucher Audit & 10 Bank Accounts';

  @override
  String get subMobEli9 => 'Full People Network & Unlimited Financial Groups';

  @override
  String get subMobEli10 =>
      'Unlimited Split & Collect with Document Upload & Reminders';

  @override
  String get subMobEli13 =>
      'Full FIN-PRO, Financial Tools, Document Download & Auditor Invites';

  @override
  String get subMobEli14 =>
      'Unlimited Store Links & 3x Referral Rewards with Deal Credits';

  @override
  String get subMobEli15 =>
      'All Financial Analytics Cards, Point History, Calendar, Notes, Ad-Free Access, SSL/TLS & Dedicated Support';

  @override
  String get subMobCalcBasicSalary => 'Basic Salary Calculator';

  @override
  String get subMobCalcBasicDaily => 'Basic Daily Finance Calculators';

  @override
  String get subMobCalcStdDaily => 'Standard Daily Finance Calculators';

  @override
  String get subMobCalcAdvDaily => 'Advanced Daily Finance Calculators';

  @override
  String get subMobCalcAdvTaxSalary => 'Advanced Tax & Salary Calculators';

  @override
  String get subMobCalcHomeAfford => 'Home Affordability';

  @override
  String get subMobCalcLoanPrepay => 'Loan Prepayment';

  @override
  String get subMobCalcLumpsum => 'Lumpsum';

  @override
  String get subMobCalcInflation => 'Inflation Impact';

  @override
  String get subMobCalcSip => 'SIP';

  @override
  String get subMobCalcFd => 'FD';

  @override
  String get subMobCalcRd => 'RD';

  @override
  String get subMobCalcPpf => 'PPF';

  @override
  String get subMobCalcEpf => 'EPF';

  @override
  String get subMobCalcNps => 'NPS';

  @override
  String get profManageAccount => 'Manage Account';

  @override
  String get profSignOutThisAccount => 'Sign out of this account';

  @override
  String get profSignOutThisConfirm =>
      'Are you sure you want to sign out of this account?';

  @override
  String get profSignedOutSuccess => 'Signed out successfully.';

  @override
  String get profSignOutAllTitle => 'Sign out of all accounts?';

  @override
  String get profSignOutAllConfirm =>
      'Are you sure you want to sign out of all connected accounts?';

  @override
  String get profSignOutAllBtn => 'Sign Out All';

  @override
  String get profSignedOutAllSuccess => 'Signed out of all accounts.';

  @override
  String get profLocationIndia => 'IN India';

  @override
  String get profEnterpriseCoreFooter => 'CLIKS v2.4.0 • Enterprise Core';

  @override
  String get profAddAccount => 'Add account';

  @override
  String get profSignInBeta => 'Sign in with your BETA Account.';

  @override
  String get profSignIn => 'Sign in';

  @override
  String get profCreateAccount => 'Create account';

  @override
  String get profCreateAccountSub => 'Personal, child, or business account';

  @override
  String get profSecurityProtocolsUpper => 'SECURITY PROTOCOLS';

  @override
  String get profTwoFactorSoon => 'Two-Factor Authentication (Coming Soon)';

  @override
  String get profTwoFactorSub =>
      'Double-layer MFA is currently unsupported by platform';

  @override
  String get profBiometricLogin => 'Biometric Hardware Login';

  @override
  String get profBiometricSub => 'Unlock with FaceID / TouchID';

  @override
  String get profUpdateCorpPassword => 'Update Corporate Password';

  @override
  String get profUpdateCorpPasswordSub => 'Securely rotate access credentials';

  @override
  String get profNotifsPrefsUpper => 'NOTIFICATIONS & PREFERENCES';

  @override
  String get profSmsGateway => 'SMS Real-time Gateway';

  @override
  String get profSmsGatewaySub => 'Receive accounting confirmations via SMS';

  @override
  String get profEmailReportsSync => 'Email Reports Sync';

  @override
  String get profEmailReportsSyncSub =>
      'Receive monthly reconciliations dynamically';

  @override
  String get profDirectPushNotifs => 'Direct Push Notifications';

  @override
  String get profDirectPushNotifsSub =>
      'Instant alerts for invoice settlements';

  @override
  String get profSystemSupportUpper => 'SYSTEM & SUPPORT';

  @override
  String get profSettingsSub => 'Manage configurations and app settings';

  @override
  String get profHelpSub => 'View FAQs and contact support';

  @override
  String get profNotSignedIn => 'Not signed in';

  @override
  String get profIdentityAccessControl => 'Identity & Access Control';

  @override
  String get profSuperAdminUpper => 'SUPER ADMIN';

  @override
  String get profLinkedProfiles => 'Linked Profiles';

  @override
  String profActiveCount(int count) {
    return '$count Active';
  }

  @override
  String get profSecurityTier => 'Security Tier';

  @override
  String get profBiometricEnforced => 'Biometric Enforced';

  @override
  String get profStandardAuth => 'Standard Auth';

  @override
  String get profTerritoryNode => 'Territory Node';

  @override
  String get profIndiaNode => 'India (IN)';

  @override
  String get profHideProfiles => 'Hide Profiles';

  @override
  String get profSwitchProfile => 'Switch Profile';

  @override
  String get profAvailableProfiles => 'Available Identity Profiles';

  @override
  String get profNewProfile => 'New Profile';

  @override
  String get profCreatedOn => 'Created On';

  @override
  String get profSignOutSessionSub =>
      'Sign out of your active corporate session';

  @override
  String get profTerminateSessionTitle => 'Terminate Session?';

  @override
  String get profTerminateSessionBody =>
      'Are you sure you want to disconnect from the active business session? You will be signed out.';

  @override
  String get profTerminateBtn => 'Terminate';

  @override
  String get profTerminateSecureSession => 'Terminate Secure Session';

  @override
  String get profCurrentPassword => 'Current Password';

  @override
  String get profEnterCurrentPassword => 'Enter current password';

  @override
  String get profNewPassword => 'New Password';

  @override
  String get profEnterNewPassword => 'Enter new secure password';

  @override
  String get profUpdateBtn => 'Update';
}
