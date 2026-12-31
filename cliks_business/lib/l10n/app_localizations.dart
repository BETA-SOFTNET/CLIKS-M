import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_bn.dart';
import 'app_localizations_en.dart';
import 'app_localizations_gu.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_kn.dart';
import 'app_localizations_ml.dart';
import 'app_localizations_mr.dart';
import 'app_localizations_or.dart';
import 'app_localizations_pa.dart';
import 'app_localizations_ta.dart';
import 'app_localizations_te.dart';
import 'app_localizations_ur.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('bn'),
    Locale('en'),
    Locale('gu'),
    Locale('hi'),
    Locale('kn'),
    Locale('ml'),
    Locale('mr'),
    Locale('or'),
    Locale('pa'),
    Locale('ta'),
    Locale('te'),
    Locale('ur'),
  ];

  /// Application title
  ///
  /// In en, this message translates to:
  /// **'Cliks'**
  String get appTitle;

  /// Top module tab: Books
  ///
  /// In en, this message translates to:
  /// **'Books'**
  String get navBooks;

  /// Top module tab: Payments
  ///
  /// In en, this message translates to:
  /// **'Payments'**
  String get navPayments;

  /// Top module tab: Social
  ///
  /// In en, this message translates to:
  /// **'Social'**
  String get navSocial;

  /// Navigation item: Dashboard
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get navDashboard;

  /// Navigation item: Accounts
  ///
  /// In en, this message translates to:
  /// **'Accounts'**
  String get navAccounts;

  /// Navigation item: Income
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get navIncome;

  /// Navigation item: Expense
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get navExpense;

  /// Navigation item: Purchases
  ///
  /// In en, this message translates to:
  /// **'Purchases'**
  String get navPurchases;

  /// Navigation item: Falc
  ///
  /// In en, this message translates to:
  /// **'Falc'**
  String get navFalc;

  /// Navigation item: Report
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get navReport;

  /// Navigation item: Settings
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// Navigation item: Help & Support
  ///
  /// In en, this message translates to:
  /// **'Help & Support'**
  String get navHelpSupport;

  /// Navigation item: Refer & Earn
  ///
  /// In en, this message translates to:
  /// **'Refer & Earn'**
  String get navReferEarn;

  /// Navigation item: Transaction
  ///
  /// In en, this message translates to:
  /// **'Transaction'**
  String get navTransaction;

  /// Navigation item: Segregation
  ///
  /// In en, this message translates to:
  /// **'Segregation'**
  String get navSegregation;

  /// Navigation item: Split & Collect
  ///
  /// In en, this message translates to:
  /// **'Split & Collect'**
  String get navSplitCollect;

  /// Navigation item: Planner
  ///
  /// In en, this message translates to:
  /// **'Planner'**
  String get navPlanner;

  /// Navigation item: People
  ///
  /// In en, this message translates to:
  /// **'People'**
  String get navPeople;

  /// Navigation item: Profile
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// Navigation item: Inventory
  ///
  /// In en, this message translates to:
  /// **'Inventory'**
  String get navInventory;

  /// Navigation item: FinPro
  ///
  /// In en, this message translates to:
  /// **'FinPro'**
  String get navFinPro;

  /// Navigation item: Subscription
  ///
  /// In en, this message translates to:
  /// **'Subscription'**
  String get navSubscription;

  /// Navigation item: Trading Docs
  ///
  /// In en, this message translates to:
  /// **'Trading Docs'**
  String get navTradingDocs;

  /// Navigation item: Partner Launch
  ///
  /// In en, this message translates to:
  /// **'Partner Launch'**
  String get navPartnerLaunch;

  /// Button: Add Income
  ///
  /// In en, this message translates to:
  /// **'+ Add Income'**
  String get actionAddIncome;

  /// Button: Add Expense
  ///
  /// In en, this message translates to:
  /// **'+ Add Expense'**
  String get actionAddExpense;

  /// Button: Save Changes
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get actionSaveChanges;

  /// Button loading state: Saving
  ///
  /// In en, this message translates to:
  /// **'Saving…'**
  String get actionSaving;

  /// Button: Cancel
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get actionCancel;

  /// Button: Close
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get actionClose;

  /// Button: Retry
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get actionRetry;

  /// Button: Edit
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get actionEdit;

  /// Button: Delete
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get actionDelete;

  /// Button: Sync Data
  ///
  /// In en, this message translates to:
  /// **'Sync Data'**
  String get actionSyncData;

  /// Button: Download PDF
  ///
  /// In en, this message translates to:
  /// **'Download PDF'**
  String get actionDownloadPdf;

  /// Settings page title
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// Settings tab: General
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get settingsTabGeneral;

  /// Settings tab: Security
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get settingsTabSecurity;

  /// Settings tab: Notifications
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get settingsTabNotifications;

  /// Settings tab: Appearance
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsTabAppearance;

  /// Settings tab: Subscription
  ///
  /// In en, this message translates to:
  /// **'Subscription'**
  String get settingsTabSubscription;

  /// Settings section: Application Settings
  ///
  /// In en, this message translates to:
  /// **'Application Settings'**
  String get settingsAppSection;

  /// Settings field: Language
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguageLabel;

  /// Settings field: Default Currency
  ///
  /// In en, this message translates to:
  /// **'Default Currency'**
  String get settingsDefaultCurrency;

  /// Settings field: Timezone
  ///
  /// In en, this message translates to:
  /// **'Timezone'**
  String get settingsTimezone;

  /// Settings field: Date Format
  ///
  /// In en, this message translates to:
  /// **'Date Format'**
  String get settingsDateFormat;

  /// Settings field: Number Format
  ///
  /// In en, this message translates to:
  /// **'Number Format'**
  String get settingsNumberFormat;

  /// Snackbar when settings saved
  ///
  /// In en, this message translates to:
  /// **'Settings saved successfully.'**
  String get settingsSavedSuccess;

  /// Error when settings fail to save
  ///
  /// In en, this message translates to:
  /// **'Changes could not be saved. Please try again.'**
  String get settingsSaveError;

  /// Dashboard header title
  ///
  /// In en, this message translates to:
  /// **'Books Console'**
  String get dashboardTitle;

  /// Dashboard KPI: Total Income
  ///
  /// In en, this message translates to:
  /// **'Total Income'**
  String get dashboardTotalIncome;

  /// Dashboard KPI: Total Expense
  ///
  /// In en, this message translates to:
  /// **'Total Expense'**
  String get dashboardTotalExpense;

  /// Dashboard KPI: Net Balance
  ///
  /// In en, this message translates to:
  /// **'Net Balance'**
  String get dashboardNetBalance;

  /// Purchases page title
  ///
  /// In en, this message translates to:
  /// **'Purchases & Loyalty Points'**
  String get purchasesTitle;

  /// Empty state for purchases
  ///
  /// In en, this message translates to:
  /// **'No purchases found for this account.'**
  String get purchasesNoRecords;

  /// People Network page title
  ///
  /// In en, this message translates to:
  /// **'People Network'**
  String get peopleTitle;

  /// Notifications header title
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsTitle;

  /// Empty state for notifications
  ///
  /// In en, this message translates to:
  /// **'You are all caught up.'**
  String get notificationsEmpty;

  /// Sign In button or heading
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get authSignIn;

  /// Sign Up button or heading
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get authSignUp;

  /// Generic loading label
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get commonLoading;

  /// Generic search input hint
  ///
  /// In en, this message translates to:
  /// **'Search…'**
  String get commonSearchHint;

  /// FALC PDF download dialog title
  ///
  /// In en, this message translates to:
  /// **'Download Document'**
  String get falcDownloadDocument;

  /// Pluralized count of items
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No items} =1{1 item} other{{count} items}}'**
  String itemCountLabel(int count);

  /// Dashboard customise button
  ///
  /// In en, this message translates to:
  /// **'Customise Dashboard'**
  String get booksCustomiseDashboard;

  /// Dashboard quick action section
  ///
  /// In en, this message translates to:
  /// **'Quick Action Center'**
  String get booksQuickActionCenter;

  /// Income vs Expense chart title
  ///
  /// In en, this message translates to:
  /// **'Income vs Expense'**
  String get booksIncomeVsExpense;

  /// Fund Segregation section title
  ///
  /// In en, this message translates to:
  /// **'Fund Segregation'**
  String get booksFundSegregation;

  /// Planner page title
  ///
  /// In en, this message translates to:
  /// **'Payment Planner'**
  String get plannerTitle;

  /// Planner tab: Payment Planner
  ///
  /// In en, this message translates to:
  /// **'Payment Planner'**
  String get plannerTabPaymentPlanner;

  /// Planner tab: My Plans
  ///
  /// In en, this message translates to:
  /// **'My Plans'**
  String get plannerTabMyPlans;

  /// Planner action: Schedule Payment
  ///
  /// In en, this message translates to:
  /// **'Schedule Payment'**
  String get plannerSchedulePayment;

  /// Filter: All
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get plannerFilterAll;

  /// Filter: Send
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get plannerFilterSend;

  /// Filter: Received
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get plannerFilterReceived;

  /// Split & Collect page title
  ///
  /// In en, this message translates to:
  /// **'Split & Collect'**
  String get splitTitle;

  /// Button: Create Split
  ///
  /// In en, this message translates to:
  /// **'Create Split'**
  String get splitCreateNew;

  /// Empty state for Split & Collect
  ///
  /// In en, this message translates to:
  /// **'No split groups yet.'**
  String get splitNoGroups;

  /// Segregation page title
  ///
  /// In en, this message translates to:
  /// **'Fund Segregation'**
  String get segregationTitle;

  /// Button: Setup Target Wallet
  ///
  /// In en, this message translates to:
  /// **'Setup Target Wallet'**
  String get segregationSetupWallet;

  /// Button: Add Funds
  ///
  /// In en, this message translates to:
  /// **'Add Funds'**
  String get segregationAddFunds;

  /// Button: Claim Goal
  ///
  /// In en, this message translates to:
  /// **'Claim Goal'**
  String get segregationClaimGoal;

  /// Empty state for Segregation
  ///
  /// In en, this message translates to:
  /// **'No goal wallets yet.'**
  String get segregationNoWallets;

  /// Transaction page title
  ///
  /// In en, this message translates to:
  /// **'Transactions'**
  String get transactionTitle;

  /// Transaction tab: Receivables
  ///
  /// In en, this message translates to:
  /// **'Receivables'**
  String get transactionTabReceivables;

  /// Transaction tab: Payables
  ///
  /// In en, this message translates to:
  /// **'Payables'**
  String get transactionTabPayables;

  /// Transaction tab: Registers
  ///
  /// In en, this message translates to:
  /// **'Registers'**
  String get transactionTabRegisters;

  /// Transaction tab: Overdue
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get transactionTabOverdue;

  /// Add transaction sheet title
  ///
  /// In en, this message translates to:
  /// **'Add transaction'**
  String get transactionAddTitle;

  /// Receive payment option
  ///
  /// In en, this message translates to:
  /// **'Receive payment'**
  String get transactionReceivePayment;

  /// Pay supplier option
  ///
  /// In en, this message translates to:
  /// **'Pay supplier'**
  String get transactionPaySupplier;

  /// Button: Add People Contact
  ///
  /// In en, this message translates to:
  /// **'Add People Contact'**
  String get peopleAddContact;

  /// Button: Log Transaction
  ///
  /// In en, this message translates to:
  /// **'Log Transaction'**
  String get peopleLogTransaction;

  /// People KPI: TO RECEIVE
  ///
  /// In en, this message translates to:
  /// **'TO RECEIVE'**
  String get peopleToReceive;

  /// People KPI: TO PAY
  ///
  /// In en, this message translates to:
  /// **'TO PAY'**
  String get peopleToPay;

  /// People tab: Contacts
  ///
  /// In en, this message translates to:
  /// **'Contacts'**
  String get peopleTabContacts;

  /// People tab: Financial Groups
  ///
  /// In en, this message translates to:
  /// **'Financial Groups'**
  String get peopleTabGroups;

  /// People tab: Requests
  ///
  /// In en, this message translates to:
  /// **'Requests'**
  String get peopleTabRequests;

  /// People tab: Global Ledger
  ///
  /// In en, this message translates to:
  /// **'Global Ledger'**
  String get peopleTabGlobalLedger;

  /// Status: Pending Request
  ///
  /// In en, this message translates to:
  /// **'Pending Request'**
  String get peoplePendingRequest;

  /// Dialog title: Enroll New Contact
  ///
  /// In en, this message translates to:
  /// **'Enroll New Contact'**
  String get peopleEnrollNewContact;

  /// Field: Full Identity Name
  ///
  /// In en, this message translates to:
  /// **'Full Identity Name *'**
  String get peopleFullName;

  /// Field: Network Role
  ///
  /// In en, this message translates to:
  /// **'Network Role'**
  String get peopleNetworkRole;

  /// Field: Company Label
  ///
  /// In en, this message translates to:
  /// **'Company Label'**
  String get peopleCompanyLabel;

  /// Field: Phone Contact
  ///
  /// In en, this message translates to:
  /// **'Phone Contact *'**
  String get peoplePhoneContact;

  /// Field: E-Mail Address
  ///
  /// In en, this message translates to:
  /// **'E-Mail Address (bnxmail) *'**
  String get peopleEmailAddress;

  /// Button: Create Contact Node
  ///
  /// In en, this message translates to:
  /// **'Create Contact Node'**
  String get peopleCreateContactNode;

  /// Dialog title: New Financial Group
  ///
  /// In en, this message translates to:
  /// **'New Financial Group'**
  String get peopleNewFinancialGroup;

  /// Field: Group Title
  ///
  /// In en, this message translates to:
  /// **'Group Title *'**
  String get peopleGroupTitle;

  /// Field: Group Financial Model
  ///
  /// In en, this message translates to:
  /// **'Group Financial Model'**
  String get peopleGroupModel;

  /// Button: Create Group
  ///
  /// In en, this message translates to:
  /// **'Create Group'**
  String get peopleCreateGroup;

  /// Button: Open Ledger
  ///
  /// In en, this message translates to:
  /// **'Open Ledger'**
  String get peopleOpenLedger;

  /// Group metric: CONTRIBUTED
  ///
  /// In en, this message translates to:
  /// **'CONTRIBUTED'**
  String get peopleContributed;

  /// Group metric: EXPENSES
  ///
  /// In en, this message translates to:
  /// **'EXPENSES'**
  String get peopleExpenses;

  /// FALC subtitle
  ///
  /// In en, this message translates to:
  /// **'Calculate, compare and plan your personal finances.'**
  String get falcSubtitle;

  /// FALC button: Reset
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get falcReset;

  /// FALC button: Export CSV
  ///
  /// In en, this message translates to:
  /// **'Export CSV'**
  String get falcExportCsv;

  /// FALC button: Print
  ///
  /// In en, this message translates to:
  /// **'Print'**
  String get falcPrint;

  /// Download modal: Normal Download
  ///
  /// In en, this message translates to:
  /// **'Normal Download'**
  String get falcNormalDownload;

  /// Download modal: Password Protected
  ///
  /// In en, this message translates to:
  /// **'Password Protected Download'**
  String get falcPasswordProtectedDownload;

  /// Download modal: Set Password
  ///
  /// In en, this message translates to:
  /// **'SET PASSWORD *'**
  String get falcSetPassword;

  /// Download modal: Confirm Password
  ///
  /// In en, this message translates to:
  /// **'CONFIRM PASSWORD *'**
  String get falcConfirmPassword;

  /// Download modal: Secure Download
  ///
  /// In en, this message translates to:
  /// **'Secure Download'**
  String get falcSecureDownload;

  /// Reports page title
  ///
  /// In en, this message translates to:
  /// **'Financial Reports'**
  String get reportTitle;

  /// Monthly Report option
  ///
  /// In en, this message translates to:
  /// **'Monthly Report'**
  String get reportMonthly;

  /// Report group: Income & Expenses
  ///
  /// In en, this message translates to:
  /// **'Income & Expenses'**
  String get reportIncomeExpenses;

  /// Report card: Income Statement
  ///
  /// In en, this message translates to:
  /// **'Income Statement'**
  String get reportIncomeStatement;

  /// Report card: Expense Statement
  ///
  /// In en, this message translates to:
  /// **'Expense Statement'**
  String get reportExpenseStatement;

  /// Purchases subtitle
  ///
  /// In en, this message translates to:
  /// **'Track your cross-store purchase bills, store-wise loyalty balances, and warranty products in one place.'**
  String get purchaseSubtitle;

  /// Card title: Active Store Integrations
  ///
  /// In en, this message translates to:
  /// **'Active Store Integrations'**
  String get purchaseActiveIntegrations;

  /// Integration status subtitle
  ///
  /// In en, this message translates to:
  /// **'Requested by merchant'**
  String get purchaseRequestedByMerchant;

  /// Button: Accept
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get purchaseAccept;

  /// Button: Reject
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get purchaseReject;

  /// Card title: Loyalty Points
  ///
  /// In en, this message translates to:
  /// **'Loyalty Points'**
  String get purchaseLoyaltyPoints;

  /// Label: AVAILABLE BALANCE
  ///
  /// In en, this message translates to:
  /// **'AVAILABLE BALANCE'**
  String get purchaseAvailableBalance;

  /// Label: LIFETIME EARNED
  ///
  /// In en, this message translates to:
  /// **'LIFETIME EARNED'**
  String get purchaseLifetimeEarned;

  /// Label: TOTAL REDEEMED
  ///
  /// In en, this message translates to:
  /// **'TOTAL REDEEMED'**
  String get purchaseTotalRedeemed;

  /// Button: Link Store
  ///
  /// In en, this message translates to:
  /// **'Link Store'**
  String get purchaseLinkStore;

  /// Purchases tab 1
  ///
  /// In en, this message translates to:
  /// **'Store Points & Balances'**
  String get purchaseTabStoreBalances;

  /// Purchases tab 2
  ///
  /// In en, this message translates to:
  /// **'Point History Ledger'**
  String get purchaseTabPointLedger;

  /// Purchases tab 3
  ///
  /// In en, this message translates to:
  /// **'Purchase Invoices'**
  String get purchaseTabInvoices;

  /// Purchases tab 4
  ///
  /// In en, this message translates to:
  /// **'Warranty Products'**
  String get purchaseTabWarranty;

  /// Empty state: No Store Loyalty Points Found
  ///
  /// In en, this message translates to:
  /// **'No Store Loyalty Points Found'**
  String get purchaseNoStoreLoyalty;

  /// Button: View Items >
  ///
  /// In en, this message translates to:
  /// **'View Items >'**
  String get purchaseViewItems;

  /// Hint: Search invoice #...
  ///
  /// In en, this message translates to:
  /// **'Search invoice #...'**
  String get purchaseSearchInvoice;

  /// Button: Filter by Shop
  ///
  /// In en, this message translates to:
  /// **'Filter by Shop'**
  String get purchaseFilterByShop;

  /// Dropdown: All accounts
  ///
  /// In en, this message translates to:
  /// **'All accounts'**
  String get purchaseAllAccounts;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'bn',
    'en',
    'gu',
    'hi',
    'kn',
    'ml',
    'mr',
    'or',
    'pa',
    'ta',
    'te',
    'ur',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'bn':
      return AppLocalizationsBn();
    case 'en':
      return AppLocalizationsEn();
    case 'gu':
      return AppLocalizationsGu();
    case 'hi':
      return AppLocalizationsHi();
    case 'kn':
      return AppLocalizationsKn();
    case 'ml':
      return AppLocalizationsMl();
    case 'mr':
      return AppLocalizationsMr();
    case 'or':
      return AppLocalizationsOr();
    case 'pa':
      return AppLocalizationsPa();
    case 'ta':
      return AppLocalizationsTa();
    case 'te':
      return AppLocalizationsTe();
    case 'ur':
      return AppLocalizationsUr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
