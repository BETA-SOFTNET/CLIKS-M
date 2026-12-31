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
  String get booksCustomiseDashboard => 'Customise Dashboard';

  @override
  String get booksQuickActionCenter => 'Quick Action Center';

  @override
  String get booksIncomeVsExpense => 'Income vs Expense';

  @override
  String get booksFundSegregation => 'Fund Segregation';

  @override
  String get plannerTitle => 'Payment Planner';

  @override
  String get plannerTabPaymentPlanner => 'Payment Planner';

  @override
  String get plannerTabMyPlans => 'My Plans';

  @override
  String get plannerSchedulePayment => 'Schedule Payment';

  @override
  String get plannerFilterAll => 'All';

  @override
  String get plannerFilterSend => 'Send';

  @override
  String get plannerFilterReceived => 'Received';

  @override
  String get splitTitle => 'Split & Collect';

  @override
  String get splitCreateNew => 'Create Split';

  @override
  String get splitNoGroups => 'No split groups yet.';

  @override
  String get segregationTitle => 'Fund Segregation';

  @override
  String get segregationSetupWallet => 'Setup Target Wallet';

  @override
  String get segregationAddFunds => 'Add Funds';

  @override
  String get segregationClaimGoal => 'Claim Goal';

  @override
  String get segregationNoWallets => 'No goal wallets yet.';

  @override
  String get transactionTitle => 'Transactions';

  @override
  String get transactionTabReceivables => 'Receivables';

  @override
  String get transactionTabPayables => 'Payables';

  @override
  String get transactionTabRegisters => 'Registers';

  @override
  String get transactionTabOverdue => 'Overdue';

  @override
  String get transactionAddTitle => 'Add transaction';

  @override
  String get transactionReceivePayment => 'Receive payment';

  @override
  String get transactionPaySupplier => 'Pay supplier';

  @override
  String get peopleAddContact => 'Add People Contact';

  @override
  String get peopleLogTransaction => 'Log Transaction';

  @override
  String get peopleToReceive => 'TO RECEIVE';

  @override
  String get peopleToPay => 'TO PAY';

  @override
  String get peopleTabContacts => 'Contacts';

  @override
  String get peopleTabGroups => 'Financial Groups';

  @override
  String get peopleTabRequests => 'Requests';

  @override
  String get peopleTabGlobalLedger => 'Global Ledger';

  @override
  String get peoplePendingRequest => 'Pending Request';

  @override
  String get peopleEnrollNewContact => 'Enroll New Contact';

  @override
  String get peopleFullName => 'Full Identity Name *';

  @override
  String get peopleNetworkRole => 'Network Role';

  @override
  String get peopleCompanyLabel => 'Company Label';

  @override
  String get peoplePhoneContact => 'Phone Contact *';

  @override
  String get peopleEmailAddress => 'E-Mail Address (bnxmail) *';

  @override
  String get peopleCreateContactNode => 'Create Contact Node';

  @override
  String get peopleNewFinancialGroup => 'New Financial Group';

  @override
  String get peopleGroupTitle => 'Group Title *';

  @override
  String get peopleGroupModel => 'Group Financial Model';

  @override
  String get peopleCreateGroup => 'Create Group';

  @override
  String get peopleOpenLedger => 'Open Ledger';

  @override
  String get peopleContributed => 'CONTRIBUTED';

  @override
  String get peopleExpenses => 'EXPENSES';

  @override
  String get falcSubtitle =>
      'Calculate, compare and plan your personal finances.';

  @override
  String get falcReset => 'Reset';

  @override
  String get falcExportCsv => 'Export CSV';

  @override
  String get falcPrint => 'Print';

  @override
  String get falcNormalDownload => 'Normal Download';

  @override
  String get falcPasswordProtectedDownload => 'Password Protected Download';

  @override
  String get falcSetPassword => 'SET PASSWORD *';

  @override
  String get falcConfirmPassword => 'CONFIRM PASSWORD *';

  @override
  String get falcSecureDownload => 'Secure Download';

  @override
  String get reportTitle => 'Financial Reports';

  @override
  String get reportMonthly => 'Monthly Report';

  @override
  String get reportIncomeExpenses => 'Income & Expenses';

  @override
  String get reportIncomeStatement => 'Income Statement';

  @override
  String get reportExpenseStatement => 'Expense Statement';

  @override
  String get purchaseSubtitle =>
      'Track your cross-store purchase bills, store-wise loyalty balances, and warranty products in one place.';

  @override
  String get purchaseActiveIntegrations => 'Active Store Integrations';

  @override
  String get purchaseRequestedByMerchant => 'Requested by merchant';

  @override
  String get purchaseAccept => 'Accept';

  @override
  String get purchaseReject => 'Reject';

  @override
  String get purchaseLoyaltyPoints => 'Loyalty Points';

  @override
  String get purchaseAvailableBalance => 'AVAILABLE BALANCE';

  @override
  String get purchaseLifetimeEarned => 'LIFETIME EARNED';

  @override
  String get purchaseTotalRedeemed => 'TOTAL REDEEMED';

  @override
  String get purchaseLinkStore => 'Link Store';

  @override
  String get purchaseTabStoreBalances => 'Store Points & Balances';

  @override
  String get purchaseTabPointLedger => 'Point History Ledger';

  @override
  String get purchaseTabInvoices => 'Purchase Invoices';

  @override
  String get purchaseTabWarranty => 'Warranty Products';

  @override
  String get purchaseNoStoreLoyalty => 'No Store Loyalty Points Found';

  @override
  String get purchaseViewItems => 'View Items >';

  @override
  String get purchaseSearchInvoice => 'Search invoice #...';

  @override
  String get purchaseFilterByShop => 'Filter by Shop';

  @override
  String get purchaseAllAccounts => 'All accounts';
}
