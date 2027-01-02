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

  /// Income page subtitle
  ///
  /// In en, this message translates to:
  /// **'Track and manage your revenue streams'**
  String get incomeSubtitle;

  /// Income tab: Fixed Income
  ///
  /// In en, this message translates to:
  /// **'Fixed Income'**
  String get incomeTabFixed;

  /// Income tab: Additional Income
  ///
  /// In en, this message translates to:
  /// **'Additional Income'**
  String get incomeTabAdditional;

  /// Mobile pill tab: All
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get incomeMobileTabAll;

  /// Mobile pill tab: Fixed
  ///
  /// In en, this message translates to:
  /// **'Fixed'**
  String get incomeMobileTabFixed;

  /// Mobile pill tab: Additional
  ///
  /// In en, this message translates to:
  /// **'Additional'**
  String get incomeMobileTabAdditional;

  /// Button/dialog title: Add Income
  ///
  /// In en, this message translates to:
  /// **'Add Income'**
  String get incomeAdd;

  /// Button/dialog title: Add Fixed Income
  ///
  /// In en, this message translates to:
  /// **'Add Fixed Income'**
  String get incomeAddFixed;

  /// Button/dialog title: Add Additional Income
  ///
  /// In en, this message translates to:
  /// **'Add Additional Income'**
  String get incomeAddAdditional;

  /// Dialog title: Edit Income
  ///
  /// In en, this message translates to:
  /// **'Edit Income'**
  String get incomeEdit;

  /// Dialog title: Edit Fixed Income
  ///
  /// In en, this message translates to:
  /// **'Edit Fixed Income'**
  String get incomeEditFixed;

  /// Dialog title: Edit Additional Income
  ///
  /// In en, this message translates to:
  /// **'Edit Additional Income'**
  String get incomeEditAdditional;

  /// Snackbar: Income added
  ///
  /// In en, this message translates to:
  /// **'Income added.'**
  String get incomeAddedSuccess;

  /// Snackbar: Income updated
  ///
  /// In en, this message translates to:
  /// **'Income updated.'**
  String get incomeUpdatedSuccess;

  /// Snackbar: Income deleted
  ///
  /// In en, this message translates to:
  /// **'{source} deleted.'**
  String incomeDeletedSuccess(String source);

  /// Dialog title: Delete Income Entry
  ///
  /// In en, this message translates to:
  /// **'Delete Income Entry'**
  String get incomeDeleteDialogTitle;

  /// Confirmation message for deleting income
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete \"{source}\" (₹{amount})?'**
  String incomeDeleteConfirm(String source, String amount);

  /// Error deleting income entry
  ///
  /// In en, this message translates to:
  /// **'Unable to delete income entry.'**
  String get incomeDeleteError;

  /// Error saving income entry
  ///
  /// In en, this message translates to:
  /// **'Failed to save income entry. Please try again.'**
  String get incomeSaveError;

  /// Empty account heading
  ///
  /// In en, this message translates to:
  /// **'Select an account'**
  String get incomeSelectAccountTitle;

  /// Empty account subtitle
  ///
  /// In en, this message translates to:
  /// **'Sign in and select an active account to view and manage income entries.'**
  String get incomeSelectAccountBody;

  /// Search input hint for income
  ///
  /// In en, this message translates to:
  /// **'Search income sources...'**
  String get incomeSearchHint;

  /// Mobile filter button
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get incomeFilter;

  /// Mobile filter sheet title
  ///
  /// In en, this message translates to:
  /// **'Filter Income'**
  String get incomeFilterTitle;

  /// Reset filters button
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get incomeReset;

  /// Category label
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get incomeCategoryLabel;

  /// Date Range label
  ///
  /// In en, this message translates to:
  /// **'Date Range'**
  String get incomeDateRangeLabel;

  /// All accounts filter option
  ///
  /// In en, this message translates to:
  /// **'All accounts'**
  String get incomeAllAccounts;

  /// KPI title: Recurring Revenue
  ///
  /// In en, this message translates to:
  /// **'Recurring Revenue'**
  String get incomeRecurringRevenue;

  /// Mobile KPI label: Recurring
  ///
  /// In en, this message translates to:
  /// **'Recurring'**
  String get incomeRecurringShort;

  /// KPI subtext: Monthly stable income
  ///
  /// In en, this message translates to:
  /// **'Monthly stable income'**
  String get incomeMonthlyStable;

  /// KPI title: Active Sources
  ///
  /// In en, this message translates to:
  /// **'Active Sources'**
  String get incomeActiveSources;

  /// Mobile KPI label: Sources
  ///
  /// In en, this message translates to:
  /// **'Sources'**
  String get incomeSourcesShort;

  /// Mobile active sources count
  ///
  /// In en, this message translates to:
  /// **'{count} Active'**
  String incomeActiveCountLabel(int count);

  /// KPI subtext: recorded entries
  ///
  /// In en, this message translates to:
  /// **'{count} recorded entries'**
  String incomeRecordedEntries(int count);

  /// KPI subtext: across categories
  ///
  /// In en, this message translates to:
  /// **'Across {count} categories'**
  String incomeAcrossCategories(int count);

  /// KPI loading subtext
  ///
  /// In en, this message translates to:
  /// **'Loading from server...'**
  String get incomeLoadingServer;

  /// Mobile empty state
  ///
  /// In en, this message translates to:
  /// **'No income entries found.'**
  String get incomeEmpty;

  /// Table empty state
  ///
  /// In en, this message translates to:
  /// **'No income entries found for this account.'**
  String get incomeEmptyForAccount;

  /// Table header: NAME
  ///
  /// In en, this message translates to:
  /// **'NAME'**
  String get incomeColName;

  /// Table header: DESCRIPTION
  ///
  /// In en, this message translates to:
  /// **'DESCRIPTION'**
  String get incomeColDescription;

  /// Table header: DATE
  ///
  /// In en, this message translates to:
  /// **'DATE'**
  String get incomeColDate;

  /// Table header: SCHEDULE
  ///
  /// In en, this message translates to:
  /// **'SCHEDULE'**
  String get incomeColSchedule;

  /// Table header: TIME
  ///
  /// In en, this message translates to:
  /// **'TIME'**
  String get incomeColTime;

  /// Table header: AMOUNT
  ///
  /// In en, this message translates to:
  /// **'AMOUNT'**
  String get incomeColAmount;

  /// Table header: ACTIONS
  ///
  /// In en, this message translates to:
  /// **'ACTIONS'**
  String get incomeColActions;

  /// Detail label: Amount
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get incomeFieldAmount;

  /// Form label: Amount (₹) *
  ///
  /// In en, this message translates to:
  /// **'Amount (₹) *'**
  String get incomeFieldAmountRequired;

  /// Detail/form label: Date
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get incomeFieldDate;

  /// Form label: Date *
  ///
  /// In en, this message translates to:
  /// **'Date *'**
  String get incomeFieldDateRequired;

  /// Detail/form label: Time
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get incomeFieldTime;

  /// Detail/form label: Schedule
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get incomeFieldSchedule;

  /// Detail/form label: Payment Mode
  ///
  /// In en, this message translates to:
  /// **'Payment Mode'**
  String get incomeFieldPaymentMode;

  /// Detail label: Notes
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get incomeFieldNotes;

  /// Form label: Source Name *
  ///
  /// In en, this message translates to:
  /// **'Source Name *'**
  String get incomeFieldSourceRequired;

  /// Form hint: Source Name
  ///
  /// In en, this message translates to:
  /// **'e.g. Client Payment, Product Sales, Salary'**
  String get incomeHintSource;

  /// Form hint: Fixed Source Name
  ///
  /// In en, this message translates to:
  /// **'e.g. Monthly Salary, Bonus'**
  String get incomeHintFixedSource;

  /// Form label: Description
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get incomeFieldDescription;

  /// Form hint: Description
  ///
  /// In en, this message translates to:
  /// **'Optional details...'**
  String get incomeHintDescription;

  /// Form label: Notes / Reference
  ///
  /// In en, this message translates to:
  /// **'Notes / Reference (Optional)'**
  String get incomeFieldNotesOptional;

  /// Form hint: Notes
  ///
  /// In en, this message translates to:
  /// **'e.g. Transaction ID, receipt #, or remark'**
  String get incomeHintNotes;

  /// Form label: Account *
  ///
  /// In en, this message translates to:
  /// **'Account *'**
  String get incomeFieldAccountRequired;

  /// Dropdown hint: Select an account
  ///
  /// In en, this message translates to:
  /// **'Select an account'**
  String get incomeSelectAccountHint;

  /// Form label: Associated Wallet
  ///
  /// In en, this message translates to:
  /// **'Associated Wallet'**
  String get incomeAssociatedWallet;

  /// Wallet option: No Wallet
  ///
  /// In en, this message translates to:
  /// **'No Wallet'**
  String get incomeNoWallet;

  /// Validation: Source name required
  ///
  /// In en, this message translates to:
  /// **'Source name is required'**
  String get incomeValidationSourceRequired;

  /// Validation: Income source required
  ///
  /// In en, this message translates to:
  /// **'Income source is required'**
  String get incomeValidationIncomeSourceRequired;

  /// Validation: Enter valid amount
  ///
  /// In en, this message translates to:
  /// **'Enter valid amount'**
  String get incomeValidationAmountInvalid;

  /// Tooltip: View
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get incomeActionView;

  /// Button: Save
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get incomeActionSave;

  /// Button: Save Income
  ///
  /// In en, this message translates to:
  /// **'Save Income'**
  String get incomeActionSaveIncome;

  /// Schedule: Monthly
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get incomeScheduleMonthly;

  /// Schedule: Weekly
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get incomeScheduleWeekly;

  /// Schedule: Quarterly
  ///
  /// In en, this message translates to:
  /// **'Quarterly'**
  String get incomeScheduleQuarterly;

  /// Schedule: Yearly
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get incomeScheduleYearly;

  /// Schedule: Daily
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get incomeScheduleDaily;

  /// Schedule: One-time
  ///
  /// In en, this message translates to:
  /// **'One-time'**
  String get incomeScheduleOneTime;

  /// Date filter: All dates
  ///
  /// In en, this message translates to:
  /// **'All dates'**
  String get incomeDateAll;

  /// Date filter: Today
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get incomeDateToday;

  /// Date filter: This Week
  ///
  /// In en, this message translates to:
  /// **'This Week'**
  String get incomeDateThisWeek;

  /// Date filter: This Month
  ///
  /// In en, this message translates to:
  /// **'This Month'**
  String get incomeDateThisMonth;

  /// Date filter: Last Month
  ///
  /// In en, this message translates to:
  /// **'Last Month'**
  String get incomeDateLastMonth;

  /// Date filter: This Year
  ///
  /// In en, this message translates to:
  /// **'This Year'**
  String get incomeDateThisYear;

  /// Category: All categories
  ///
  /// In en, this message translates to:
  /// **'All categories'**
  String get incomeCatAll;

  /// Category: Sales & Revenue
  ///
  /// In en, this message translates to:
  /// **'Sales & Revenue'**
  String get incomeCatSalesRevenue;

  /// Category: Client Retainer
  ///
  /// In en, this message translates to:
  /// **'Client Retainer'**
  String get incomeCatClientRetainer;

  /// Category: Business
  ///
  /// In en, this message translates to:
  /// **'Business'**
  String get incomeCatBusiness;

  /// Category: Freelance
  ///
  /// In en, this message translates to:
  /// **'Freelance'**
  String get incomeCatFreelance;

  /// Category: Investment Return
  ///
  /// In en, this message translates to:
  /// **'Investment Return'**
  String get incomeCatInvestmentReturn;

  /// Category: Investment
  ///
  /// In en, this message translates to:
  /// **'Investment'**
  String get incomeCatInvestment;

  /// Category: Consulting
  ///
  /// In en, this message translates to:
  /// **'Consulting'**
  String get incomeCatConsulting;

  /// Category: Salary
  ///
  /// In en, this message translates to:
  /// **'Salary'**
  String get incomeCatSalary;

  /// Category: Rent Income
  ///
  /// In en, this message translates to:
  /// **'Rent Income'**
  String get incomeCatRentIncome;

  /// Category: Dividends
  ///
  /// In en, this message translates to:
  /// **'Dividends'**
  String get incomeCatDividends;

  /// Category: Gift
  ///
  /// In en, this message translates to:
  /// **'Gift'**
  String get incomeCatGift;

  /// Category: Bonus
  ///
  /// In en, this message translates to:
  /// **'Bonus'**
  String get incomeCatBonus;

  /// Category: Other Income
  ///
  /// In en, this message translates to:
  /// **'Other Income'**
  String get incomeCatOtherIncome;

  /// Category: Other
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get incomeCatOther;

  /// Payment mode: UPI
  ///
  /// In en, this message translates to:
  /// **'UPI'**
  String get incomePayUpi;

  /// Payment mode: Bank Transfer
  ///
  /// In en, this message translates to:
  /// **'Bank Transfer'**
  String get incomePayBankTransfer;

  /// Payment mode: Cash
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get incomePayCash;

  /// Payment mode: Card
  ///
  /// In en, this message translates to:
  /// **'Card'**
  String get incomePayCard;

  /// Payment mode: Cheque
  ///
  /// In en, this message translates to:
  /// **'Cheque'**
  String get incomePayCheque;

  /// Payment mode: Net Banking
  ///
  /// In en, this message translates to:
  /// **'Net Banking'**
  String get incomePayNetBanking;

  /// No description provided for @expenseTitle.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get expenseTitle;

  /// No description provided for @expenseSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Monitor and control your spending habits'**
  String get expenseSubtitle;

  /// No description provided for @expenseTotalSpend.
  ///
  /// In en, this message translates to:
  /// **'Total Spend'**
  String get expenseTotalSpend;

  /// No description provided for @expenseUpdatedLive.
  ///
  /// In en, this message translates to:
  /// **'Updated live'**
  String get expenseUpdatedLive;

  /// No description provided for @expenseDailyAverage.
  ///
  /// In en, this message translates to:
  /// **'Daily Average'**
  String get expenseDailyAverage;

  /// No description provided for @expenseDailyAvgShort.
  ///
  /// In en, this message translates to:
  /// **'Daily Avg'**
  String get expenseDailyAvgShort;

  /// No description provided for @expensePerDayAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Per day analysis'**
  String get expensePerDayAnalysis;

  /// No description provided for @expenseTotalTransactions.
  ///
  /// In en, this message translates to:
  /// **'Total Transactions'**
  String get expenseTotalTransactions;

  /// No description provided for @expenseRecordsLabel.
  ///
  /// In en, this message translates to:
  /// **'Records'**
  String get expenseRecordsLabel;

  /// No description provided for @expenseAcrossCategories.
  ///
  /// In en, this message translates to:
  /// **'Across {count} categories'**
  String expenseAcrossCategories(int count);

  /// No description provided for @expenseSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search expenses...'**
  String get expenseSearchHint;

  /// No description provided for @expenseFilterTitle.
  ///
  /// In en, this message translates to:
  /// **'Filter Expenses'**
  String get expenseFilterTitle;

  /// No description provided for @expenseTabExpenses.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get expenseTabExpenses;

  /// No description provided for @expenseTabFixed.
  ///
  /// In en, this message translates to:
  /// **'Fixed Expense'**
  String get expenseTabFixed;

  /// No description provided for @expenseTabAdditional.
  ///
  /// In en, this message translates to:
  /// **'Additional Expense'**
  String get expenseTabAdditional;

  /// No description provided for @expenseTabSpendWise.
  ///
  /// In en, this message translates to:
  /// **'SpendWise'**
  String get expenseTabSpendWise;

  /// No description provided for @expenseNoExpensesFound.
  ///
  /// In en, this message translates to:
  /// **'No expenses found.'**
  String get expenseNoExpensesFound;

  /// No description provided for @expenseNoRecordsCreate.
  ///
  /// In en, this message translates to:
  /// **'No records found. Click the add button above to create one.'**
  String get expenseNoRecordsCreate;

  /// No description provided for @expenseDeleteConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Expense?'**
  String get expenseDeleteConfirmTitle;

  /// No description provided for @expenseDeleteConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete \"{title}\" ({amount})?'**
  String expenseDeleteConfirmMessage(String title, String amount);

  /// No description provided for @expenseDeletedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Expense deleted.'**
  String get expenseDeletedSuccess;

  /// No description provided for @expenseDeleteError.
  ///
  /// In en, this message translates to:
  /// **'Could not delete the expense.'**
  String get expenseDeleteError;

  /// No description provided for @expenseLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load expenses.'**
  String get expenseLoadError;

  /// No description provided for @expenseIncompleteWarning.
  ///
  /// In en, this message translates to:
  /// **'{count} expense records have missing details. Missing amounts are excluded from totals.'**
  String expenseIncompleteWarning(int count);

  /// No description provided for @expenseCatOfficeRent.
  ///
  /// In en, this message translates to:
  /// **'Office Rent'**
  String get expenseCatOfficeRent;

  /// No description provided for @expenseCatUtilities.
  ///
  /// In en, this message translates to:
  /// **'Utilities'**
  String get expenseCatUtilities;

  /// No description provided for @expenseCatUtilitiesBills.
  ///
  /// In en, this message translates to:
  /// **'Utilities & Bills'**
  String get expenseCatUtilitiesBills;

  /// No description provided for @expenseCatHardwareSupplies.
  ///
  /// In en, this message translates to:
  /// **'Hardware Supplies'**
  String get expenseCatHardwareSupplies;

  /// No description provided for @expenseCatSuppliesHardware.
  ///
  /// In en, this message translates to:
  /// **'Supplies & Hardware'**
  String get expenseCatSuppliesHardware;

  /// No description provided for @expenseCatStaffPayroll.
  ///
  /// In en, this message translates to:
  /// **'Staff & Payroll'**
  String get expenseCatStaffPayroll;

  /// No description provided for @expenseCatTravel.
  ///
  /// In en, this message translates to:
  /// **'Travel'**
  String get expenseCatTravel;

  /// No description provided for @expenseCatTravelFuel.
  ///
  /// In en, this message translates to:
  /// **'Travel & Fuel'**
  String get expenseCatTravelFuel;

  /// No description provided for @expenseCatSoftwareTools.
  ///
  /// In en, this message translates to:
  /// **'Software & Tools'**
  String get expenseCatSoftwareTools;

  /// No description provided for @expenseCatFoodTea.
  ///
  /// In en, this message translates to:
  /// **'Food & Tea'**
  String get expenseCatFoodTea;

  /// No description provided for @expenseCatFoodRefreshments.
  ///
  /// In en, this message translates to:
  /// **'Food & Refreshments'**
  String get expenseCatFoodRefreshments;

  /// No description provided for @expenseCatOther.
  ///
  /// In en, this message translates to:
  /// **'Other Expense'**
  String get expenseCatOther;

  /// No description provided for @expenseCatGeneral.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get expenseCatGeneral;

  /// No description provided for @expenseDateLast7Days.
  ///
  /// In en, this message translates to:
  /// **'Last 7 Days'**
  String get expenseDateLast7Days;

  /// No description provided for @expenseDateThisQuarter.
  ///
  /// In en, this message translates to:
  /// **'This Quarter'**
  String get expenseDateThisQuarter;

  /// No description provided for @expenseTypeFixed.
  ///
  /// In en, this message translates to:
  /// **'Fixed'**
  String get expenseTypeFixed;

  /// No description provided for @expenseTypeAdditional.
  ///
  /// In en, this message translates to:
  /// **'Additional'**
  String get expenseTypeAdditional;

  /// No description provided for @expenseTooltipEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit expense'**
  String get expenseTooltipEdit;

  /// No description provided for @expenseTooltipDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete expense'**
  String get expenseTooltipDelete;

  /// No description provided for @expenseSourceNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Source Name'**
  String get expenseSourceNameLabel;

  /// No description provided for @expenseAddFixedTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Fixed Expense'**
  String get expenseAddFixedTitle;

  /// No description provided for @expenseEditFixedTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Fixed Expense'**
  String get expenseEditFixedTitle;

  /// No description provided for @expenseAddAdditionalTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Additional Expense'**
  String get expenseAddAdditionalTitle;

  /// No description provided for @expenseEditAdditionalTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Additional Expense'**
  String get expenseEditAdditionalTitle;

  /// No description provided for @expenseAddFixedButton.
  ///
  /// In en, this message translates to:
  /// **'Add Fixed Expense'**
  String get expenseAddFixedButton;

  /// No description provided for @expenseAddAdditionalButton.
  ///
  /// In en, this message translates to:
  /// **'Add Additional Expense'**
  String get expenseAddAdditionalButton;

  /// No description provided for @expenseAddSpendWiseButton.
  ///
  /// In en, this message translates to:
  /// **'Add SpendWise Product'**
  String get expenseAddSpendWiseButton;

  /// No description provided for @expenseFieldNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Expense Name *'**
  String get expenseFieldNameRequired;

  /// No description provided for @expenseHintFixedName.
  ///
  /// In en, this message translates to:
  /// **'e.g. Office Rent'**
  String get expenseHintFixedName;

  /// No description provided for @expenseHintAdditionalName.
  ///
  /// In en, this message translates to:
  /// **'e.g. Emergency Laptop Repair'**
  String get expenseHintAdditionalName;

  /// No description provided for @expenseSyncError.
  ///
  /// In en, this message translates to:
  /// **'Saved locally; could not sync expense to server.'**
  String get expenseSyncError;

  /// No description provided for @expenseSpendWiseSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Track owned products, warranties, and actual lifecycle maintenance or running expenses.'**
  String get expenseSpendWiseSubtitle;

  /// No description provided for @expenseSpendWiseTotalProducts.
  ///
  /// In en, this message translates to:
  /// **'TOTAL PRODUCTS'**
  String get expenseSpendWiseTotalProducts;

  /// No description provided for @expenseSpendWiseTotalPurchase.
  ///
  /// In en, this message translates to:
  /// **'TOTAL PURCHASE VALUE'**
  String get expenseSpendWiseTotalPurchase;

  /// No description provided for @expenseSpendWiseTotalAdditional.
  ///
  /// In en, this message translates to:
  /// **'TOTAL ADDITIONAL EXPENSES'**
  String get expenseSpendWiseTotalAdditional;

  /// No description provided for @expenseSpendWiseEmpty.
  ///
  /// In en, this message translates to:
  /// **'No SpendWise products yet. Click + Add SpendWise Product above to add one.'**
  String get expenseSpendWiseEmpty;

  /// No description provided for @expenseSpendWiseRowSummary.
  ///
  /// In en, this message translates to:
  /// **'Purchase: {purchase} • Additional: {additional}'**
  String expenseSpendWiseRowSummary(String purchase, String additional);

  /// No description provided for @expenseSpendWiseFieldName.
  ///
  /// In en, this message translates to:
  /// **'Product Name *'**
  String get expenseSpendWiseFieldName;

  /// No description provided for @expenseSpendWiseFieldPurchase.
  ///
  /// In en, this message translates to:
  /// **'Purchase Value (₹) *'**
  String get expenseSpendWiseFieldPurchase;

  /// No description provided for @expenseSpendWiseFieldAdditional.
  ///
  /// In en, this message translates to:
  /// **'Additional Expenses (₹)'**
  String get expenseSpendWiseFieldAdditional;

  /// No description provided for @expenseEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Expense'**
  String get expenseEditTitle;

  /// No description provided for @expenseAddedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Expense added.'**
  String get expenseAddedSuccess;

  /// No description provided for @expenseUpdatedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Expense updated.'**
  String get expenseUpdatedSuccess;

  /// No description provided for @expenseSaveError.
  ///
  /// In en, this message translates to:
  /// **'Could not save the expense.'**
  String get expenseSaveError;

  /// No description provided for @expenseRecordedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Expense recorded.'**
  String get expenseRecordedSuccess;

  /// No description provided for @expenseSaveEntryButton.
  ///
  /// In en, this message translates to:
  /// **'Save Expense Entry'**
  String get expenseSaveEntryButton;

  /// No description provided for @expenseFieldSourceNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Source Name *'**
  String get expenseFieldSourceNameRequired;

  /// No description provided for @expenseFieldPaidToDesc.
  ///
  /// In en, this message translates to:
  /// **'Paid To / Description'**
  String get expenseFieldPaidToDesc;

  /// No description provided for @expenseTabMoneyOut.
  ///
  /// In en, this message translates to:
  /// **'Expense (Money Out)'**
  String get expenseTabMoneyOut;

  /// No description provided for @expenseAccountChangedReopen.
  ///
  /// In en, this message translates to:
  /// **'The active account changed. Reopen the expense to edit it.'**
  String get expenseAccountChangedReopen;

  /// No description provided for @expenseValidationEnterDesc.
  ///
  /// In en, this message translates to:
  /// **'Please enter a description'**
  String get expenseValidationEnterDesc;

  /// No description provided for @expenseValidationEnterAmount.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid amount'**
  String get expenseValidationEnterAmount;

  /// No description provided for @expenseValidationSelectCategory.
  ///
  /// In en, this message translates to:
  /// **'Please select a category'**
  String get expenseValidationSelectCategory;

  /// No description provided for @expenseNotesRefLabel.
  ///
  /// In en, this message translates to:
  /// **'Notes / Reference (Optional)'**
  String get expenseNotesRefLabel;

  /// No description provided for @expenseNotesRefHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Transaction ID, receipt #, or remark'**
  String get expenseNotesRefHint;

  /// No description provided for @expenseCloseDialogTooltip.
  ///
  /// In en, this message translates to:
  /// **'Close dialog'**
  String get expenseCloseDialogTooltip;

  /// No description provided for @expenseCatFood.
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get expenseCatFood;

  /// No description provided for @expenseCatShopping.
  ///
  /// In en, this message translates to:
  /// **'Shopping'**
  String get expenseCatShopping;

  /// No description provided for @expenseCatRent.
  ///
  /// In en, this message translates to:
  /// **'Rent'**
  String get expenseCatRent;

  /// No description provided for @expenseCatEducation.
  ///
  /// In en, this message translates to:
  /// **'Education'**
  String get expenseCatEducation;

  /// No description provided for @expenseCatMedical.
  ///
  /// In en, this message translates to:
  /// **'Medical'**
  String get expenseCatMedical;

  /// No description provided for @expenseCatEntertainment.
  ///
  /// In en, this message translates to:
  /// **'Entertainment'**
  String get expenseCatEntertainment;

  /// No description provided for @expenseCatFuel.
  ///
  /// In en, this message translates to:
  /// **'Fuel'**
  String get expenseCatFuel;

  /// No description provided for @expenseCatBills.
  ///
  /// In en, this message translates to:
  /// **'Bills'**
  String get expenseCatBills;

  /// No description provided for @expenseHintHouseRent.
  ///
  /// In en, this message translates to:
  /// **'e.g. House Rent, Internet Bill'**
  String get expenseHintHouseRent;

  /// No description provided for @purchaseSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Track your cross-store purchase bills, store-wise loyalty balances, and warranty products in one place.'**
  String get purchaseSubtitle;

  /// No description provided for @purchaseSyncData.
  ///
  /// In en, this message translates to:
  /// **'Sync Data'**
  String get purchaseSyncData;

  /// No description provided for @purchaseSyncing.
  ///
  /// In en, this message translates to:
  /// **'Syncing...'**
  String get purchaseSyncing;

  /// No description provided for @purchaseLinkStore.
  ///
  /// In en, this message translates to:
  /// **'Link Store'**
  String get purchaseLinkStore;

  /// No description provided for @purchaseLinkAStore.
  ///
  /// In en, this message translates to:
  /// **'Link A Store'**
  String get purchaseLinkAStore;

  /// No description provided for @purchaseSelectAccountBody.
  ///
  /// In en, this message translates to:
  /// **'Sign in and select an active account to view purchases and loyalty details.'**
  String get purchaseSelectAccountBody;

  /// No description provided for @purchaseIntegrationAccepted.
  ///
  /// In en, this message translates to:
  /// **'Integration \"{name}\" accepted.'**
  String purchaseIntegrationAccepted(String name);

  /// No description provided for @purchaseIntegrationUpdated.
  ///
  /// In en, this message translates to:
  /// **'Integration \"{name}\" updated.'**
  String purchaseIntegrationUpdated(String name);

  /// No description provided for @purchaseIntegrationUpdateError.
  ///
  /// In en, this message translates to:
  /// **'Failed to update integration.'**
  String get purchaseIntegrationUpdateError;

  /// No description provided for @purchaseActiveStoreIntegrations.
  ///
  /// In en, this message translates to:
  /// **'Active Store Integrations'**
  String get purchaseActiveStoreIntegrations;

  /// No description provided for @purchaseActiveStoresCount.
  ///
  /// In en, this message translates to:
  /// **'{count} Active Stores'**
  String purchaseActiveStoresCount(int count);

  /// No description provided for @purchaseNoStoresLinked.
  ///
  /// In en, this message translates to:
  /// **'No stores linked yet. Tap Link Store to connect.'**
  String get purchaseNoStoresLinked;

  /// No description provided for @purchaseAccept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get purchaseAccept;

  /// No description provided for @purchaseReject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get purchaseReject;

  /// No description provided for @purchaseStatusAccepted.
  ///
  /// In en, this message translates to:
  /// **'ACCEPTED'**
  String get purchaseStatusAccepted;

  /// No description provided for @purchaseStatusRejected.
  ///
  /// In en, this message translates to:
  /// **'REJECTED'**
  String get purchaseStatusRejected;

  /// No description provided for @purchaseStatusPending.
  ///
  /// In en, this message translates to:
  /// **'PENDING'**
  String get purchaseStatusPending;

  /// No description provided for @purchaseStatusPaid.
  ///
  /// In en, this message translates to:
  /// **'PAID'**
  String get purchaseStatusPaid;

  /// No description provided for @purchaseLoyaltyPoints.
  ///
  /// In en, this message translates to:
  /// **'Loyalty Points'**
  String get purchaseLoyaltyPoints;

  /// No description provided for @purchaseAvailableBalanceUpper.
  ///
  /// In en, this message translates to:
  /// **'AVAILABLE BALANCE'**
  String get purchaseAvailableBalanceUpper;

  /// No description provided for @purchaseLifetimeEarnedUpper.
  ///
  /// In en, this message translates to:
  /// **'LIFETIME EARNED'**
  String get purchaseLifetimeEarnedUpper;

  /// No description provided for @purchaseTotalRedeemedUpper.
  ///
  /// In en, this message translates to:
  /// **'TOTAL REDEEMED'**
  String get purchaseTotalRedeemedUpper;

  /// No description provided for @purchasePointsValue.
  ///
  /// In en, this message translates to:
  /// **'{points} pts'**
  String purchasePointsValue(String points);

  /// No description provided for @purchaseTabStoreBalances.
  ///
  /// In en, this message translates to:
  /// **'Store Points & Balances'**
  String get purchaseTabStoreBalances;

  /// No description provided for @purchaseTabPointLedger.
  ///
  /// In en, this message translates to:
  /// **'Point History Ledger'**
  String get purchaseTabPointLedger;

  /// No description provided for @purchaseTabInvoices.
  ///
  /// In en, this message translates to:
  /// **'Purchase Invoices'**
  String get purchaseTabInvoices;

  /// No description provided for @purchaseTabWarranty.
  ///
  /// In en, this message translates to:
  /// **'Warranty Products'**
  String get purchaseTabWarranty;

  /// No description provided for @purchasePointsAcrossStores.
  ///
  /// In en, this message translates to:
  /// **'Points Earned Across Stores'**
  String get purchasePointsAcrossStores;

  /// No description provided for @purchasePointsAcrossStoresDesc.
  ///
  /// In en, this message translates to:
  /// **'View how many loyalty points you have collected in each CLIKS Business store and their redeemable value.'**
  String get purchasePointsAcrossStoresDesc;

  /// No description provided for @purchaseNoStoreLoyaltyPoints.
  ///
  /// In en, this message translates to:
  /// **'No Store Loyalty Points Found'**
  String get purchaseNoStoreLoyaltyPoints;

  /// No description provided for @purchaseNoStoreLoyaltyPointsDesc.
  ///
  /// In en, this message translates to:
  /// **'Whenever you purchase items from any store using CLIKS Business for billing, your loyalty points for that shop will appear here automatically.'**
  String get purchaseNoStoreLoyaltyPointsDesc;

  /// No description provided for @purchaseMerchantIdLabel.
  ///
  /// In en, this message translates to:
  /// **'Merchant ID: {id}'**
  String purchaseMerchantIdLabel(String id);

  /// No description provided for @purchaseViewStoreBills.
  ///
  /// In en, this message translates to:
  /// **'View Store Bills ({count})'**
  String purchaseViewStoreBills(int count);

  /// No description provided for @purchaseSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Loyalty Points & Purchase Summary'**
  String get purchaseSummaryTitle;

  /// No description provided for @purchaseAvailablePoints.
  ///
  /// In en, this message translates to:
  /// **'Available Points'**
  String get purchaseAvailablePoints;

  /// No description provided for @purchaseLifetimeEarned.
  ///
  /// In en, this message translates to:
  /// **'Lifetime Earned'**
  String get purchaseLifetimeEarned;

  /// No description provided for @purchaseTotalRedeemed.
  ///
  /// In en, this message translates to:
  /// **'Total Redeemed'**
  String get purchaseTotalRedeemed;

  /// No description provided for @purchaseLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get purchaseLoading;

  /// No description provided for @purchaseUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get purchaseUnavailable;

  /// No description provided for @purchaseColMerchant.
  ///
  /// In en, this message translates to:
  /// **'MERCHANT'**
  String get purchaseColMerchant;

  /// No description provided for @purchaseColPointsEarned.
  ///
  /// In en, this message translates to:
  /// **'POINTS EARNED'**
  String get purchaseColPointsEarned;

  /// No description provided for @purchaseColInvoiceRef.
  ///
  /// In en, this message translates to:
  /// **'INVOICE REF'**
  String get purchaseColInvoiceRef;

  /// No description provided for @purchaseAllStoreInvoices.
  ///
  /// In en, this message translates to:
  /// **'All Store Invoices ({count})'**
  String purchaseAllStoreInvoices(int count);

  /// No description provided for @purchaseStoreInvoices.
  ///
  /// In en, this message translates to:
  /// **'{store} Invoices ({count})'**
  String purchaseStoreInvoices(String store, int count);

  /// No description provided for @purchaseInvoicesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Showing digital purchase bills returned by the server'**
  String get purchaseInvoicesSubtitle;

  /// No description provided for @purchaseAccountLabel.
  ///
  /// In en, this message translates to:
  /// **'Account #{id}'**
  String purchaseAccountLabel(String id);

  /// No description provided for @purchaseSearchInvoiceHint.
  ///
  /// In en, this message translates to:
  /// **'Search invoice #...'**
  String get purchaseSearchInvoiceHint;

  /// No description provided for @purchaseFilterByShop.
  ///
  /// In en, this message translates to:
  /// **'Filter by Shop'**
  String get purchaseFilterByShop;

  /// No description provided for @purchaseGstTaxUpper.
  ///
  /// In en, this message translates to:
  /// **'GST TAX'**
  String get purchaseGstTaxUpper;

  /// No description provided for @purchaseViewItems.
  ///
  /// In en, this message translates to:
  /// **'View Items >'**
  String get purchaseViewItems;

  /// No description provided for @purchaseWarrantyUnavailableTitle.
  ///
  /// In en, this message translates to:
  /// **'Warranty Tracking Unavailable'**
  String get purchaseWarrantyUnavailableTitle;

  /// No description provided for @purchaseWarrantyUnavailableDesc.
  ///
  /// In en, this message translates to:
  /// **'No warranty tracking endpoint is defined in the current Books Purchases API contract.'**
  String get purchaseWarrantyUnavailableDesc;

  /// No description provided for @purchaseSelectStoreTitle.
  ///
  /// In en, this message translates to:
  /// **'Select Connected Store'**
  String get purchaseSelectStoreTitle;

  /// No description provided for @purchaseSelectStoreSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Filter invoices and loyalty points for a specific store'**
  String get purchaseSelectStoreSubtitle;

  /// No description provided for @purchaseAllStoresCombined.
  ///
  /// In en, this message translates to:
  /// **'All Stores (Combined)'**
  String get purchaseAllStoresCombined;

  /// No description provided for @purchaseAllStoresCombinedDesc.
  ///
  /// In en, this message translates to:
  /// **'Show purchase bills and points across all merchants'**
  String get purchaseAllStoresCombinedDesc;

  /// No description provided for @purchaseNoMerchantsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No merchants available.'**
  String get purchaseNoMerchantsAvailable;

  /// No description provided for @purchaseSelectArrow.
  ///
  /// In en, this message translates to:
  /// **'Select →'**
  String get purchaseSelectArrow;

  /// No description provided for @purchaseInvoiceNumber.
  ///
  /// In en, this message translates to:
  /// **'Invoice #{id}'**
  String purchaseInvoiceNumber(String id);

  /// No description provided for @purchaseUnableLoadInvoice.
  ///
  /// In en, this message translates to:
  /// **'Unable to load invoice details.'**
  String get purchaseUnableLoadInvoice;

  /// No description provided for @purchaseNoLineItems.
  ///
  /// In en, this message translates to:
  /// **'No line items available for this invoice.'**
  String get purchaseNoLineItems;

  /// No description provided for @purchaseQtyRate.
  ///
  /// In en, this message translates to:
  /// **'Qty: {qty} × ₹{price}'**
  String purchaseQtyRate(String qty, String price);

  /// No description provided for @purchaseGrandTotal.
  ///
  /// In en, this message translates to:
  /// **'Grand Total'**
  String get purchaseGrandTotal;

  /// No description provided for @purchaseRulesTitle.
  ///
  /// In en, this message translates to:
  /// **'Loyalty Points Rules & Calculator'**
  String get purchaseRulesTitle;

  /// No description provided for @purchaseRulesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Controlled dynamically by store settings in CLIKS Business'**
  String get purchaseRulesSubtitle;

  /// No description provided for @purchaseRulesEarningTitle.
  ///
  /// In en, this message translates to:
  /// **'1. EARNING RATIO'**
  String get purchaseRulesEarningTitle;

  /// No description provided for @purchaseRulesEarningDesc.
  ///
  /// In en, this message translates to:
  /// **'Dynamic store earning rate configured in CLIKS Business.'**
  String get purchaseRulesEarningDesc;

  /// No description provided for @purchaseRulesRedemptionTitle.
  ///
  /// In en, this message translates to:
  /// **'2. REDEMPTION RATIO'**
  String get purchaseRulesRedemptionTitle;

  /// No description provided for @purchaseRulesRedemptionDesc.
  ///
  /// In en, this message translates to:
  /// **'Points convert into cash discounts at checkout.'**
  String get purchaseRulesRedemptionDesc;

  /// No description provided for @purchaseRulesCalcLabel.
  ///
  /// In en, this message translates to:
  /// **'Calculate for a Purchase Amount (₹):'**
  String get purchaseRulesCalcLabel;

  /// No description provided for @purchaseRulesPointsEarned.
  ///
  /// In en, this message translates to:
  /// **'Points Earned:'**
  String get purchaseRulesPointsEarned;

  /// No description provided for @purchaseRulesRedemptionValue.
  ///
  /// In en, this message translates to:
  /// **'Redemption Cash Value:'**
  String get purchaseRulesRedemptionValue;

  /// No description provided for @acctTitle.
  ///
  /// In en, this message translates to:
  /// **'Finance'**
  String get acctTitle;

  /// No description provided for @acctSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Track your income, fixed costs, and daily spending in one place.'**
  String get acctSubtitle;

  /// No description provided for @acctSelectAccountBody.
  ///
  /// In en, this message translates to:
  /// **'Select an account to view Finance.'**
  String get acctSelectAccountBody;

  /// No description provided for @acctRequestFailed.
  ///
  /// In en, this message translates to:
  /// **'Request failed. Please try again.'**
  String get acctRequestFailed;

  /// No description provided for @acctTotalIncomeUpper.
  ///
  /// In en, this message translates to:
  /// **'TOTAL INCOME'**
  String get acctTotalIncomeUpper;

  /// No description provided for @acctTotalExpensesUpper.
  ///
  /// In en, this message translates to:
  /// **'TOTAL EXPENSES'**
  String get acctTotalExpensesUpper;

  /// No description provided for @acctMonthlySavingsUpper.
  ///
  /// In en, this message translates to:
  /// **'MONTHLY SAVINGS'**
  String get acctMonthlySavingsUpper;

  /// No description provided for @acctNetWorthUpper.
  ///
  /// In en, this message translates to:
  /// **'NET WORTH'**
  String get acctNetWorthUpper;

  /// No description provided for @acctTaxDeductions.
  ///
  /// In en, this message translates to:
  /// **'Tax & Deductions'**
  String get acctTaxDeductions;

  /// No description provided for @acctEstimatedTaxDueUpper.
  ///
  /// In en, this message translates to:
  /// **'ESTIMATED TAX DUE'**
  String get acctEstimatedTaxDueUpper;

  /// No description provided for @acctTotalTaxPaid.
  ///
  /// In en, this message translates to:
  /// **'Total Tax Paid'**
  String get acctTotalTaxPaid;

  /// No description provided for @acctAllTimePL.
  ///
  /// In en, this message translates to:
  /// **'All-time P/L'**
  String get acctAllTimePL;

  /// No description provided for @acctMobileTabOverview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get acctMobileTabOverview;

  /// No description provided for @acctMobileTabBudgetGoals.
  ///
  /// In en, this message translates to:
  /// **'Budget & Goals'**
  String get acctMobileTabBudgetGoals;

  /// No description provided for @acctMobileTabLoansDebt.
  ///
  /// In en, this message translates to:
  /// **'Loans & Debt'**
  String get acctMobileTabLoansDebt;

  /// No description provided for @acctMobileTabBillsTaxes.
  ///
  /// In en, this message translates to:
  /// **'Bills & Taxes'**
  String get acctMobileTabBillsTaxes;

  /// No description provided for @acctBudgetPlanner.
  ///
  /// In en, this message translates to:
  /// **'Budget Planner'**
  String get acctBudgetPlanner;

  /// No description provided for @acctMonthlyBudgetLimitUpper.
  ///
  /// In en, this message translates to:
  /// **'MONTHLY BUDGET LIMIT'**
  String get acctMonthlyBudgetLimitUpper;

  /// No description provided for @acctSetMonthlyBudgetLimit.
  ///
  /// In en, this message translates to:
  /// **'Set Monthly Budget Limit'**
  String get acctSetMonthlyBudgetLimit;

  /// No description provided for @acctMonthlyLimitLabel.
  ///
  /// In en, this message translates to:
  /// **'Monthly Limit'**
  String get acctMonthlyLimitLabel;

  /// No description provided for @acctInvalidBudgetError.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid monthly budget amount.'**
  String get acctInvalidBudgetError;

  /// No description provided for @acctMonthlyBudgetUpdated.
  ///
  /// In en, this message translates to:
  /// **'Monthly budget updated.'**
  String get acctMonthlyBudgetUpdated;

  /// No description provided for @acctEditLimit.
  ///
  /// In en, this message translates to:
  /// **'Edit Limit'**
  String get acctEditLimit;

  /// No description provided for @acctExpensesUpper.
  ///
  /// In en, this message translates to:
  /// **'EXPENSES'**
  String get acctExpensesUpper;

  /// No description provided for @acctRemainingUpper.
  ///
  /// In en, this message translates to:
  /// **'REMAINING'**
  String get acctRemainingUpper;

  /// No description provided for @acctUsage.
  ///
  /// In en, this message translates to:
  /// **'Usage'**
  String get acctUsage;

  /// No description provided for @acctFinanceSettings.
  ///
  /// In en, this message translates to:
  /// **'Finance Settings'**
  String get acctFinanceSettings;

  /// No description provided for @acctCurrency.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get acctCurrency;

  /// No description provided for @acctFiscalYearStart.
  ///
  /// In en, this message translates to:
  /// **'Fiscal Year Start'**
  String get acctFiscalYearStart;

  /// No description provided for @acctMonthJan01.
  ///
  /// In en, this message translates to:
  /// **'January (01)'**
  String get acctMonthJan01;

  /// No description provided for @acctMonthApr04.
  ///
  /// In en, this message translates to:
  /// **'April (04)'**
  String get acctMonthApr04;

  /// No description provided for @acctMonthJul07.
  ///
  /// In en, this message translates to:
  /// **'July (07)'**
  String get acctMonthJul07;

  /// No description provided for @acctFinanceSettingsUpdated.
  ///
  /// In en, this message translates to:
  /// **'Finance settings updated.'**
  String get acctFinanceSettingsUpdated;

  /// No description provided for @acctSegregationGoals.
  ///
  /// In en, this message translates to:
  /// **'Segregation Goals'**
  String get acctSegregationGoals;

  /// No description provided for @acctGoalsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Track your financial goals and overall savings progress.'**
  String get acctGoalsSubtitle;

  /// No description provided for @acctAddGoal.
  ///
  /// In en, this message translates to:
  /// **'Add Goal'**
  String get acctAddGoal;

  /// No description provided for @acctAddSegregationGoal.
  ///
  /// In en, this message translates to:
  /// **'Add Segregation Goal'**
  String get acctAddSegregationGoal;

  /// No description provided for @acctGoalNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Goal Name *'**
  String get acctGoalNameRequired;

  /// No description provided for @acctHintGoalName.
  ///
  /// In en, this message translates to:
  /// **'e.g. Emergency Fund'**
  String get acctHintGoalName;

  /// No description provided for @acctTargetAmountRequired.
  ///
  /// In en, this message translates to:
  /// **'Target Amount (₹) *'**
  String get acctTargetAmountRequired;

  /// No description provided for @acctInvalidGoalError.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid goal name and target amount.'**
  String get acctInvalidGoalError;

  /// No description provided for @acctGoalCreated.
  ///
  /// In en, this message translates to:
  /// **'Goal \"{name}\" created.'**
  String acctGoalCreated(String name);

  /// No description provided for @acctGoalsCreated.
  ///
  /// In en, this message translates to:
  /// **'Goals Created'**
  String get acctGoalsCreated;

  /// No description provided for @acctTotalGoalValue.
  ///
  /// In en, this message translates to:
  /// **'Total Goal Value'**
  String get acctTotalGoalValue;

  /// No description provided for @acctTotalAmountSaved.
  ///
  /// In en, this message translates to:
  /// **'Total Amount Saved'**
  String get acctTotalAmountSaved;

  /// No description provided for @acctRemainingAmount.
  ///
  /// In en, this message translates to:
  /// **'Remaining Amount'**
  String get acctRemainingAmount;

  /// No description provided for @acctMonthlyContributionRequired.
  ///
  /// In en, this message translates to:
  /// **'Monthly Contribution Required'**
  String get acctMonthlyContributionRequired;

  /// No description provided for @acctOverallProgressPct.
  ///
  /// In en, this message translates to:
  /// **'Overall Progress (%)'**
  String get acctOverallProgressPct;

  /// No description provided for @acctNoGoalsMobile.
  ///
  /// In en, this message translates to:
  /// **'No segregation goals yet. Tap + Add Goal to create a target.'**
  String get acctNoGoalsMobile;

  /// No description provided for @acctRemainingPrefix.
  ///
  /// In en, this message translates to:
  /// **'Remaining: {amount}'**
  String acctRemainingPrefix(String amount);

  /// No description provided for @acctInvestmentPortfolio.
  ///
  /// In en, this message translates to:
  /// **'Investment Portfolio'**
  String get acctInvestmentPortfolio;

  /// No description provided for @acctInvestmentPortfolioUpper.
  ///
  /// In en, this message translates to:
  /// **'INVESTMENT PORTFOLIO'**
  String get acctInvestmentPortfolioUpper;

  /// No description provided for @acctAddInvestment.
  ///
  /// In en, this message translates to:
  /// **'Add Investment'**
  String get acctAddInvestment;

  /// No description provided for @acctAddAssetToPortfolio.
  ///
  /// In en, this message translates to:
  /// **'Add Asset to Portfolio'**
  String get acctAddAssetToPortfolio;

  /// No description provided for @acctAssetNameRequired.
  ///
  /// In en, this message translates to:
  /// **'ASSET NAME *'**
  String get acctAssetNameRequired;

  /// No description provided for @acctHintAssetName.
  ///
  /// In en, this message translates to:
  /// **'e.g. Nifty 50 Index'**
  String get acctHintAssetName;

  /// No description provided for @acctAssetTypeUpper.
  ///
  /// In en, this message translates to:
  /// **'ASSET TYPE'**
  String get acctAssetTypeUpper;

  /// No description provided for @acctAssetMutualFund.
  ///
  /// In en, this message translates to:
  /// **'Mutual Fund'**
  String get acctAssetMutualFund;

  /// No description provided for @acctAssetStocks.
  ///
  /// In en, this message translates to:
  /// **'Stocks'**
  String get acctAssetStocks;

  /// No description provided for @acctAssetEtf.
  ///
  /// In en, this message translates to:
  /// **'ETF'**
  String get acctAssetEtf;

  /// No description provided for @acctAssetBonds.
  ///
  /// In en, this message translates to:
  /// **'Bonds'**
  String get acctAssetBonds;

  /// No description provided for @acctAssetGold.
  ///
  /// In en, this message translates to:
  /// **'Gold'**
  String get acctAssetGold;

  /// No description provided for @acctAssetRealEstate.
  ///
  /// In en, this message translates to:
  /// **'Real Estate'**
  String get acctAssetRealEstate;

  /// No description provided for @acctAmountInvestedRequired.
  ///
  /// In en, this message translates to:
  /// **'AMOUNT INVESTED (₹) *'**
  String get acctAmountInvestedRequired;

  /// No description provided for @acctCurrentValueLabel.
  ///
  /// In en, this message translates to:
  /// **'CURRENT VALUE (₹)'**
  String get acctCurrentValueLabel;

  /// No description provided for @acctPurchaseDateUpper.
  ///
  /// In en, this message translates to:
  /// **'PURCHASE DATE'**
  String get acctPurchaseDateUpper;

  /// No description provided for @acctNotesOptionalUpper.
  ///
  /// In en, this message translates to:
  /// **'NOTES (OPTIONAL)'**
  String get acctNotesOptionalUpper;

  /// No description provided for @acctHintLongTermSip.
  ///
  /// In en, this message translates to:
  /// **'e.g. Long-term SIP'**
  String get acctHintLongTermSip;

  /// No description provided for @acctInvalidAssetError.
  ///
  /// In en, this message translates to:
  /// **'Enter asset name and valid amount.'**
  String get acctInvalidAssetError;

  /// No description provided for @acctConfirmAssetAddition.
  ///
  /// In en, this message translates to:
  /// **'Confirm Asset Addition'**
  String get acctConfirmAssetAddition;

  /// No description provided for @acctMarketValue.
  ///
  /// In en, this message translates to:
  /// **'Market Value'**
  String get acctMarketValue;

  /// No description provided for @acctMarketValueUpper.
  ///
  /// In en, this message translates to:
  /// **'MARKET VALUE'**
  String get acctMarketValueUpper;

  /// No description provided for @acctCostBasis.
  ///
  /// In en, this message translates to:
  /// **'Cost Basis'**
  String get acctCostBasis;

  /// No description provided for @acctCostBasisUpper.
  ///
  /// In en, this message translates to:
  /// **'COST BASIS'**
  String get acctCostBasisUpper;

  /// No description provided for @acctTotalPrincipalInvested.
  ///
  /// In en, this message translates to:
  /// **'Total Principal Invested'**
  String get acctTotalPrincipalInvested;

  /// No description provided for @acctEmptyPortfolio.
  ///
  /// In en, this message translates to:
  /// **'Your portfolio is empty. Add your first asset!'**
  String get acctEmptyPortfolio;

  /// No description provided for @acctNoHoldingsMobile.
  ///
  /// In en, this message translates to:
  /// **'No holdings recorded yet. Tap + Add Investment to start tracking.'**
  String get acctNoHoldingsMobile;

  /// No description provided for @acctInvestmentRemoved.
  ///
  /// In en, this message translates to:
  /// **'Investment removed.'**
  String get acctInvestmentRemoved;

  /// No description provided for @acctSalaryPensionRecords.
  ///
  /// In en, this message translates to:
  /// **'Salary & Pension Records'**
  String get acctSalaryPensionRecords;

  /// No description provided for @acctAddSalary.
  ///
  /// In en, this message translates to:
  /// **'Add Salary'**
  String get acctAddSalary;

  /// No description provided for @acctAddSalaryRecord.
  ///
  /// In en, this message translates to:
  /// **'Add Salary Record'**
  String get acctAddSalaryRecord;

  /// No description provided for @acctEmployerRequired.
  ///
  /// In en, this message translates to:
  /// **'Employer *'**
  String get acctEmployerRequired;

  /// No description provided for @acctHintEmployer.
  ///
  /// In en, this message translates to:
  /// **'e.g. Tech Corp'**
  String get acctHintEmployer;

  /// No description provided for @acctInvalidSalaryError.
  ///
  /// In en, this message translates to:
  /// **'Enter employer and valid amount.'**
  String get acctInvalidSalaryError;

  /// No description provided for @acctSalarySaved.
  ///
  /// In en, this message translates to:
  /// **'Salary record saved.'**
  String get acctSalarySaved;

  /// No description provided for @acctSaveSalary.
  ///
  /// In en, this message translates to:
  /// **'Save Salary'**
  String get acctSaveSalary;

  /// No description provided for @acctSalary.
  ///
  /// In en, this message translates to:
  /// **'Salary'**
  String get acctSalary;

  /// No description provided for @acctRecordPension.
  ///
  /// In en, this message translates to:
  /// **'Record Pension'**
  String get acctRecordPension;

  /// No description provided for @acctRecordPensionContribution.
  ///
  /// In en, this message translates to:
  /// **'Record Pension Contribution'**
  String get acctRecordPensionContribution;

  /// No description provided for @acctFundNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Fund Name *'**
  String get acctFundNameRequired;

  /// No description provided for @acctHintFundName.
  ///
  /// In en, this message translates to:
  /// **'e.g. NPS'**
  String get acctHintFundName;

  /// No description provided for @acctInvalidPensionError.
  ///
  /// In en, this message translates to:
  /// **'Enter fund name and valid amount.'**
  String get acctInvalidPensionError;

  /// No description provided for @acctPensionSaved.
  ///
  /// In en, this message translates to:
  /// **'Pension contribution saved.'**
  String get acctPensionSaved;

  /// No description provided for @acctSavePension.
  ///
  /// In en, this message translates to:
  /// **'Save Pension'**
  String get acctSavePension;

  /// No description provided for @acctPension.
  ///
  /// In en, this message translates to:
  /// **'Pension'**
  String get acctPension;

  /// No description provided for @acctNoSalaryPension.
  ///
  /// In en, this message translates to:
  /// **'No salary or pension records found.'**
  String get acctNoSalaryPension;

  /// No description provided for @acctPropertyRentRecords.
  ///
  /// In en, this message translates to:
  /// **'Property & Rent Records'**
  String get acctPropertyRentRecords;

  /// No description provided for @acctAddProperty.
  ///
  /// In en, this message translates to:
  /// **'Add Property'**
  String get acctAddProperty;

  /// No description provided for @acctPropertyNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Property Name *'**
  String get acctPropertyNameRequired;

  /// No description provided for @acctHintPropertyName.
  ///
  /// In en, this message translates to:
  /// **'e.g. 2BHK Flat'**
  String get acctHintPropertyName;

  /// No description provided for @acctTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get acctTypeLabel;

  /// No description provided for @acctPropResidential.
  ///
  /// In en, this message translates to:
  /// **'Residential'**
  String get acctPropResidential;

  /// No description provided for @acctPropCommercial.
  ///
  /// In en, this message translates to:
  /// **'Commercial'**
  String get acctPropCommercial;

  /// No description provided for @acctPropLand.
  ///
  /// In en, this message translates to:
  /// **'Land'**
  String get acctPropLand;

  /// No description provided for @acctPropertyValueRequired.
  ///
  /// In en, this message translates to:
  /// **'Property Value (₹) *'**
  String get acctPropertyValueRequired;

  /// No description provided for @acctMonthlyRentRequired.
  ///
  /// In en, this message translates to:
  /// **'Monthly Rent (₹) *'**
  String get acctMonthlyRentRequired;

  /// No description provided for @acctInvalidPropertyError.
  ///
  /// In en, this message translates to:
  /// **'Enter property name and value.'**
  String get acctInvalidPropertyError;

  /// No description provided for @acctPropertyApiUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Property API is currently unavailable.'**
  String get acctPropertyApiUnavailable;

  /// No description provided for @acctSaveProperty.
  ///
  /// In en, this message translates to:
  /// **'Save Property'**
  String get acctSaveProperty;

  /// No description provided for @acctProperty.
  ///
  /// In en, this message translates to:
  /// **'Property'**
  String get acctProperty;

  /// No description provided for @acctNoPropertyRecords.
  ///
  /// In en, this message translates to:
  /// **'No property records found.'**
  String get acctNoPropertyRecords;

  /// No description provided for @acctRecordRent.
  ///
  /// In en, this message translates to:
  /// **'Record Rent'**
  String get acctRecordRent;

  /// No description provided for @acctRentReceived.
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get acctRentReceived;

  /// No description provided for @acctRentPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get acctRentPaid;

  /// No description provided for @acctInvalidAmountError.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid amount.'**
  String get acctInvalidAmountError;

  /// No description provided for @acctRentRecorded.
  ///
  /// In en, this message translates to:
  /// **'Rent recorded.'**
  String get acctRentRecorded;

  /// No description provided for @acctSaveRent.
  ///
  /// In en, this message translates to:
  /// **'Save Rent'**
  String get acctSaveRent;

  /// No description provided for @acctLoanMap.
  ///
  /// In en, this message translates to:
  /// **'Loan Map'**
  String get acctLoanMap;

  /// No description provided for @acctLoanMapDebt.
  ///
  /// In en, this message translates to:
  /// **'Loan Map & Debt'**
  String get acctLoanMapDebt;

  /// No description provided for @acctLoanMapSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage multiple loans, track outstanding balances and plan faster debt repayment.'**
  String get acctLoanMapSubtitle;

  /// No description provided for @acctAddLoan.
  ///
  /// In en, this message translates to:
  /// **'Add Loan'**
  String get acctAddLoan;

  /// No description provided for @acctSaveLoan.
  ///
  /// In en, this message translates to:
  /// **'Save Loan'**
  String get acctSaveLoan;

  /// No description provided for @acctLoanNameUpper.
  ///
  /// In en, this message translates to:
  /// **'LOAN NAME'**
  String get acctLoanNameUpper;

  /// No description provided for @acctLoanTypeUpper.
  ///
  /// In en, this message translates to:
  /// **'LOAN TYPE'**
  String get acctLoanTypeUpper;

  /// No description provided for @acctLoanPersonal.
  ///
  /// In en, this message translates to:
  /// **'Personal Loan'**
  String get acctLoanPersonal;

  /// No description provided for @acctLoanHome.
  ///
  /// In en, this message translates to:
  /// **'Home Loan'**
  String get acctLoanHome;

  /// No description provided for @acctLoanVehicle.
  ///
  /// In en, this message translates to:
  /// **'Vehicle Loan'**
  String get acctLoanVehicle;

  /// No description provided for @acctLoanEducation.
  ///
  /// In en, this message translates to:
  /// **'Education Loan'**
  String get acctLoanEducation;

  /// No description provided for @acctLoanBusiness.
  ///
  /// In en, this message translates to:
  /// **'Business Loan'**
  String get acctLoanBusiness;

  /// No description provided for @acctLoanCreditCard.
  ///
  /// In en, this message translates to:
  /// **'Credit Card'**
  String get acctLoanCreditCard;

  /// No description provided for @acctLenderNameUpper.
  ///
  /// In en, this message translates to:
  /// **'LENDER NAME'**
  String get acctLenderNameUpper;

  /// No description provided for @acctOriginalLoanAmountUpper.
  ///
  /// In en, this message translates to:
  /// **'ORIGINAL LOAN AMOUNT'**
  String get acctOriginalLoanAmountUpper;

  /// No description provided for @acctOutstandingPrincipalUpper.
  ///
  /// In en, this message translates to:
  /// **'CURRENT OUTSTANDING PRINCIPAL'**
  String get acctOutstandingPrincipalUpper;

  /// No description provided for @acctAnnualInterestRateUpper.
  ///
  /// In en, this message translates to:
  /// **'ANNUAL INTEREST RATE (%)'**
  String get acctAnnualInterestRateUpper;

  /// No description provided for @acctMonthlyEmiUpper.
  ///
  /// In en, this message translates to:
  /// **'MONTHLY EMI'**
  String get acctMonthlyEmiUpper;

  /// No description provided for @acctRemainingTenureUpper.
  ///
  /// In en, this message translates to:
  /// **'REMAINING TENURE (MONTHS)'**
  String get acctRemainingTenureUpper;

  /// No description provided for @acctLoanStartDateUpper.
  ///
  /// In en, this message translates to:
  /// **'LOAN START DATE'**
  String get acctLoanStartDateUpper;

  /// No description provided for @acctNextEmiDueDateUpper.
  ///
  /// In en, this message translates to:
  /// **'NEXT EMI DUE DATE'**
  String get acctNextEmiDueDateUpper;

  /// No description provided for @acctEnableEmiReminders.
  ///
  /// In en, this message translates to:
  /// **'Enable EMI reminders'**
  String get acctEnableEmiReminders;

  /// No description provided for @acctRemindMe.
  ///
  /// In en, this message translates to:
  /// **'Remind me'**
  String get acctRemindMe;

  /// No description provided for @acctDaysBefore.
  ///
  /// In en, this message translates to:
  /// **'{days} days before'**
  String acctDaysBefore(int days);

  /// No description provided for @acctInvalidLoanError.
  ///
  /// In en, this message translates to:
  /// **'Enter loan name and principal.'**
  String get acctInvalidLoanError;

  /// No description provided for @acctLoanSaved.
  ///
  /// In en, this message translates to:
  /// **'Loan \"{name}\" saved.'**
  String acctLoanSaved(String name);

  /// No description provided for @acctTotalOutstandingDebtUpper.
  ///
  /// In en, this message translates to:
  /// **'TOTAL OUTSTANDING DEBT'**
  String get acctTotalOutstandingDebtUpper;

  /// No description provided for @acctCurrentPrincipalDesc.
  ///
  /// In en, this message translates to:
  /// **'Current principal and settled charges'**
  String get acctCurrentPrincipalDesc;

  /// No description provided for @acctTotalMonthlyEmiUpper.
  ///
  /// In en, this message translates to:
  /// **'TOTAL MONTHLY EMI'**
  String get acctTotalMonthlyEmiUpper;

  /// No description provided for @acctActiveLoanMinPayments.
  ///
  /// In en, this message translates to:
  /// **'Active loan minimum payments'**
  String get acctActiveLoanMinPayments;

  /// No description provided for @acctActiveLoansUpper.
  ///
  /// In en, this message translates to:
  /// **'ACTIVE LOANS'**
  String get acctActiveLoansUpper;

  /// No description provided for @acctLoansNotSettled.
  ///
  /// In en, this message translates to:
  /// **'Loans not fully settled'**
  String get acctLoansNotSettled;

  /// No description provided for @acctEstimatedDebtFreeDateUpper.
  ///
  /// In en, this message translates to:
  /// **'ESTIMATED DEBT-FREE DATE'**
  String get acctEstimatedDebtFreeDateUpper;

  /// No description provided for @acctEstimateBasedOnPlan.
  ///
  /// In en, this message translates to:
  /// **'Estimate based on current plan'**
  String get acctEstimateBasedOnPlan;

  /// No description provided for @acctNotCalculated.
  ///
  /// In en, this message translates to:
  /// **'Not calculated'**
  String get acctNotCalculated;

  /// No description provided for @acctYourLoans.
  ///
  /// In en, this message translates to:
  /// **'Your Loans'**
  String get acctYourLoans;

  /// No description provided for @acctRemoveLoanTooltip.
  ///
  /// In en, this message translates to:
  /// **'Remove loan'**
  String get acctRemoveLoanTooltip;

  /// No description provided for @acctUpcomingEmiReminders.
  ///
  /// In en, this message translates to:
  /// **'Upcoming EMI Reminders'**
  String get acctUpcomingEmiReminders;

  /// No description provided for @acctNoUpcomingEmi.
  ///
  /// In en, this message translates to:
  /// **'No upcoming EMI dates are available.'**
  String get acctNoUpcomingEmi;

  /// No description provided for @acctDebtPayoffPlanner.
  ///
  /// In en, this message translates to:
  /// **'Debt Payoff Planner'**
  String get acctDebtPayoffPlanner;

  /// No description provided for @acctDebtPayoffDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Projected results are estimates using monthly reducing-balance interest.'**
  String get acctDebtPayoffDisclaimer;

  /// No description provided for @acctAdditionalMonthlyRepaymentUpper.
  ///
  /// In en, this message translates to:
  /// **'ADDITIONAL MONTHLY REPAYMENT'**
  String get acctAdditionalMonthlyRepaymentUpper;

  /// No description provided for @acctDebtSnowball.
  ///
  /// In en, this message translates to:
  /// **'Debt Snowball'**
  String get acctDebtSnowball;

  /// No description provided for @acctDebtAvalanche.
  ///
  /// In en, this message translates to:
  /// **'Debt Avalanche'**
  String get acctDebtAvalanche;

  /// No description provided for @acctSnowball.
  ///
  /// In en, this message translates to:
  /// **'Snowball'**
  String get acctSnowball;

  /// No description provided for @acctAvalanche.
  ///
  /// In en, this message translates to:
  /// **'Avalanche'**
  String get acctAvalanche;

  /// No description provided for @acctEstimatedRemainingInterestUpper.
  ///
  /// In en, this message translates to:
  /// **'ESTIMATED REMAINING INTEREST'**
  String get acctEstimatedRemainingInterestUpper;

  /// No description provided for @acctEstimatedInterestSavingsUpper.
  ///
  /// In en, this message translates to:
  /// **'ESTIMATED INTEREST SAVINGS'**
  String get acctEstimatedInterestSavingsUpper;

  /// No description provided for @acctEstimatedMonthsSavedUpper.
  ///
  /// In en, this message translates to:
  /// **'ESTIMATED MONTHS SAVED'**
  String get acctEstimatedMonthsSavedUpper;

  /// No description provided for @acctRecommendedOrder.
  ///
  /// In en, this message translates to:
  /// **'Recommended order'**
  String get acctRecommendedOrder;

  /// No description provided for @acctNoLoansToPrioritize.
  ///
  /// In en, this message translates to:
  /// **'No loans to prioritize.'**
  String get acctNoLoansToPrioritize;

  /// No description provided for @acctMonthlyPaymentAllocation.
  ///
  /// In en, this message translates to:
  /// **'Monthly payment allocation'**
  String get acctMonthlyPaymentAllocation;

  /// No description provided for @acctNoPaymentsToAllocate.
  ///
  /// In en, this message translates to:
  /// **'No payments to allocate.'**
  String get acctNoPaymentsToAllocate;

  /// No description provided for @acctOutstanding.
  ///
  /// In en, this message translates to:
  /// **'Outstanding'**
  String get acctOutstanding;

  /// No description provided for @acctMonthlyEmi.
  ///
  /// In en, this message translates to:
  /// **'Monthly EMI'**
  String get acctMonthlyEmi;

  /// No description provided for @acctActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get acctActive;

  /// No description provided for @acctDebtFreeStatusEmpty.
  ///
  /// In en, this message translates to:
  /// **'Debt-free status • Add a loan to calculate payoff timeline.'**
  String get acctDebtFreeStatusEmpty;

  /// No description provided for @acctEstimatedDebtFreeMonths.
  ///
  /// In en, this message translates to:
  /// **'Estimated debt-free in ~{months} months.'**
  String acctEstimatedDebtFreeMonths(int months);

  /// No description provided for @acctLoansTrackedUnderPlan.
  ///
  /// In en, this message translates to:
  /// **'Active loans tracked under {plan} plan.'**
  String acctLoansTrackedUnderPlan(String plan);

  /// No description provided for @acctBillsReminders.
  ///
  /// In en, this message translates to:
  /// **'Bills & Reminders'**
  String get acctBillsReminders;

  /// No description provided for @acctAddBill.
  ///
  /// In en, this message translates to:
  /// **'Add Bill'**
  String get acctAddBill;

  /// No description provided for @acctAddBillReminder.
  ///
  /// In en, this message translates to:
  /// **'Add Bill Reminder'**
  String get acctAddBillReminder;

  /// No description provided for @acctBillNameUpper.
  ///
  /// In en, this message translates to:
  /// **'BILL NAME'**
  String get acctBillNameUpper;

  /// No description provided for @acctAmountUpper.
  ///
  /// In en, this message translates to:
  /// **'AMOUNT'**
  String get acctAmountUpper;

  /// No description provided for @acctCycleUpper.
  ///
  /// In en, this message translates to:
  /// **'CYCLE'**
  String get acctCycleUpper;

  /// No description provided for @acctCreateBill.
  ///
  /// In en, this message translates to:
  /// **'Create Bill'**
  String get acctCreateBill;

  /// No description provided for @acctInvalidBillError.
  ///
  /// In en, this message translates to:
  /// **'Enter bill name and valid amount.'**
  String get acctInvalidBillError;

  /// No description provided for @acctBillCreated.
  ///
  /// In en, this message translates to:
  /// **'Bill \"{name}\" created.'**
  String acctBillCreated(String name);

  /// No description provided for @acctNoRecurringBills.
  ///
  /// In en, this message translates to:
  /// **'No recurring bills set up. Add your first bill reminder!'**
  String get acctNoRecurringBills;

  /// No description provided for @acctNoRecurringBillsMobile.
  ///
  /// In en, this message translates to:
  /// **'No recurring bills set up. Tap + Add Bill to create a reminder.'**
  String get acctNoRecurringBillsMobile;

  /// No description provided for @acctBillDeleted.
  ///
  /// In en, this message translates to:
  /// **'Bill deleted.'**
  String get acctBillDeleted;

  /// No description provided for @acctBillNamedDeleted.
  ///
  /// In en, this message translates to:
  /// **'Bill \"{name}\" deleted.'**
  String acctBillNamedDeleted(String name);

  /// No description provided for @acctBillSaved.
  ///
  /// In en, this message translates to:
  /// **'Bill \"{name}\" saved.'**
  String acctBillSaved(String name);

  /// No description provided for @acctBillDefaultName.
  ///
  /// In en, this message translates to:
  /// **'Bill'**
  String get acctBillDefaultName;

  /// No description provided for @acctStatusPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get acctStatusPaid;

  /// No description provided for @acctStatusOverdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get acctStatusOverdue;

  /// No description provided for @acctStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get acctStatusPending;

  /// No description provided for @acctToPay.
  ///
  /// In en, this message translates to:
  /// **'To Pay'**
  String get acctToPay;

  /// No description provided for @acctToReceive.
  ///
  /// In en, this message translates to:
  /// **'To Receive'**
  String get acctToReceive;

  /// No description provided for @acctPaidCheck.
  ///
  /// In en, this message translates to:
  /// **'Paid ✓'**
  String get acctPaidCheck;

  /// No description provided for @acctMarkPaid.
  ///
  /// In en, this message translates to:
  /// **'Mark Paid'**
  String get acctMarkPaid;

  /// No description provided for @acctReferenceNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Reference Name *'**
  String get acctReferenceNameRequired;

  /// No description provided for @acctPaymentType.
  ///
  /// In en, this message translates to:
  /// **'Payment Type'**
  String get acctPaymentType;

  /// No description provided for @acctRepeatCycle.
  ///
  /// In en, this message translates to:
  /// **'Repeat Cycle'**
  String get acctRepeatCycle;

  /// No description provided for @acctInvalidReferenceBillError.
  ///
  /// In en, this message translates to:
  /// **'Enter reference name and valid amount.'**
  String get acctInvalidReferenceBillError;

  /// No description provided for @peopleSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Track peer-to-peer relationships, log personal advances, track friendly loans, and set ledger alerts.'**
  String get peopleSubtitle;

  /// No description provided for @peopleSelectAccountFirst.
  ///
  /// In en, this message translates to:
  /// **'Select an account first.'**
  String get peopleSelectAccountFirst;

  /// No description provided for @peopleSelectAccountBody.
  ///
  /// In en, this message translates to:
  /// **'Choose an active account in the top bar to load People Network contacts, groups, requests, and ledger records.'**
  String get peopleSelectAccountBody;

  /// No description provided for @peopleActionFailed.
  ///
  /// In en, this message translates to:
  /// **'Action failed. Please try again.'**
  String get peopleActionFailed;

  /// No description provided for @peopleDispatchAlert.
  ///
  /// In en, this message translates to:
  /// **'Dispatch Alert'**
  String get peopleDispatchAlert;

  /// No description provided for @peopleSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get peopleSearch;

  /// No description provided for @peopleLogTransaction.
  ///
  /// In en, this message translates to:
  /// **'Log Transaction'**
  String get peopleLogTransaction;

  /// No description provided for @peopleAddContact.
  ///
  /// In en, this message translates to:
  /// **'Add Contact'**
  String get peopleAddContact;

  /// No description provided for @peopleAddPeopleContact.
  ///
  /// In en, this message translates to:
  /// **'Add People Contact'**
  String get peopleAddPeopleContact;

  /// No description provided for @peopleContacts.
  ///
  /// In en, this message translates to:
  /// **'Contacts'**
  String get peopleContacts;

  /// No description provided for @peopleGroups.
  ///
  /// In en, this message translates to:
  /// **'Groups'**
  String get peopleGroups;

  /// No description provided for @peopleAllContactsCount.
  ///
  /// In en, this message translates to:
  /// **'All Contacts ({count})'**
  String peopleAllContactsCount(int count);

  /// No description provided for @peopleSettled.
  ///
  /// In en, this message translates to:
  /// **'Settled'**
  String get peopleSettled;

  /// No description provided for @peopleFilterContacts.
  ///
  /// In en, this message translates to:
  /// **'Filter Contacts'**
  String get peopleFilterContacts;

  /// No description provided for @peopleToReceiveUpper.
  ///
  /// In en, this message translates to:
  /// **'TO RECEIVE'**
  String get peopleToReceiveUpper;

  /// No description provided for @peopleToPayUpper.
  ///
  /// In en, this message translates to:
  /// **'TO PAY'**
  String get peopleToPayUpper;

  /// No description provided for @peopleTotalLabel.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get peopleTotalLabel;

  /// No description provided for @peopleReceivedLabel.
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get peopleReceivedLabel;

  /// No description provided for @peoplePaidLabel.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get peoplePaidLabel;

  /// No description provided for @peopleUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get peopleUnavailable;

  /// No description provided for @peopleSearchModalTitle.
  ///
  /// In en, this message translates to:
  /// **'Search People & Ledger'**
  String get peopleSearchModalTitle;

  /// No description provided for @peopleSearchModalHint.
  ///
  /// In en, this message translates to:
  /// **'Search contacts, groups, ledger memos...'**
  String get peopleSearchModalHint;

  /// No description provided for @peopleSearchBarHint.
  ///
  /// In en, this message translates to:
  /// **'Search contacts, groups, ledger memos, or alerts...'**
  String get peopleSearchBarHint;

  /// No description provided for @peopleClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get peopleClear;

  /// No description provided for @peopleDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get peopleDone;

  /// No description provided for @peopleTabFinancialGroups.
  ///
  /// In en, this message translates to:
  /// **'Financial Groups'**
  String get peopleTabFinancialGroups;

  /// No description provided for @peopleTabRequests.
  ///
  /// In en, this message translates to:
  /// **'Requests'**
  String get peopleTabRequests;

  /// No description provided for @peopleTabGlobalLedger.
  ///
  /// In en, this message translates to:
  /// **'Global Ledger'**
  String get peopleTabGlobalLedger;

  /// No description provided for @peopleTabRepaymentAlerts.
  ///
  /// In en, this message translates to:
  /// **'Repayment Alerts'**
  String get peopleTabRepaymentAlerts;

  /// No description provided for @peopleAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get peopleAll;

  /// No description provided for @peopleDefault.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get peopleDefault;

  /// No description provided for @peopleConnected.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get peopleConnected;

  /// No description provided for @peopleDeclined.
  ///
  /// In en, this message translates to:
  /// **'Declined'**
  String get peopleDeclined;

  /// No description provided for @peoplePendingRequest.
  ///
  /// In en, this message translates to:
  /// **'Pending Request'**
  String get peoplePendingRequest;

  /// No description provided for @peopleHasCompany.
  ///
  /// In en, this message translates to:
  /// **'Has Company'**
  String get peopleHasCompany;

  /// No description provided for @peopleNoCompany.
  ///
  /// In en, this message translates to:
  /// **'No Company'**
  String get peopleNoCompany;

  /// No description provided for @peopleHasPhone.
  ///
  /// In en, this message translates to:
  /// **'Has Phone'**
  String get peopleHasPhone;

  /// No description provided for @peopleHasEmail.
  ///
  /// In en, this message translates to:
  /// **'Has Email'**
  String get peopleHasEmail;

  /// No description provided for @peopleColProfileContact.
  ///
  /// In en, this message translates to:
  /// **'PROFILE CONTACT'**
  String get peopleColProfileContact;

  /// No description provided for @peopleColClassification.
  ///
  /// In en, this message translates to:
  /// **'CLASSIFICATION'**
  String get peopleColClassification;

  /// No description provided for @peopleColCompanyLink.
  ///
  /// In en, this message translates to:
  /// **'COMPANY / LINK'**
  String get peopleColCompanyLink;

  /// No description provided for @peopleColPhoneEmail.
  ///
  /// In en, this message translates to:
  /// **'PHONE / EMAIL'**
  String get peopleColPhoneEmail;

  /// No description provided for @peopleColNetExposure.
  ///
  /// In en, this message translates to:
  /// **'NET EXPOSURE'**
  String get peopleColNetExposure;

  /// No description provided for @peopleContactActionsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Contact actions'**
  String get peopleContactActionsTooltip;

  /// No description provided for @peoplePinContact.
  ///
  /// In en, this message translates to:
  /// **'Pin Contact'**
  String get peoplePinContact;

  /// No description provided for @peopleUnpinContact.
  ///
  /// In en, this message translates to:
  /// **'Unpin Contact'**
  String get peopleUnpinContact;

  /// No description provided for @peopleEditProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get peopleEditProfile;

  /// No description provided for @peopleDeleteContact.
  ///
  /// In en, this message translates to:
  /// **'Delete Contact'**
  String get peopleDeleteContact;

  /// No description provided for @peopleContactDeleted.
  ///
  /// In en, this message translates to:
  /// **'Contact deleted.'**
  String get peopleContactDeleted;

  /// No description provided for @peopleContactCreatedPending.
  ///
  /// In en, this message translates to:
  /// **'Person created and invitation request sent'**
  String get peopleContactCreatedPending;

  /// No description provided for @peopleContactAdded.
  ///
  /// In en, this message translates to:
  /// **'Contact \'{name}\' added.'**
  String peopleContactAdded(String name);

  /// No description provided for @peopleContactUpdated.
  ///
  /// In en, this message translates to:
  /// **'Contact \'{name}\' updated.'**
  String peopleContactUpdated(String name);

  /// No description provided for @peopleContactProfileUpdated.
  ///
  /// In en, this message translates to:
  /// **'Contact profile updated.'**
  String get peopleContactProfileUpdated;

  /// No description provided for @peopleContactProfileUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to update contact profile.'**
  String get peopleContactProfileUpdateFailed;

  /// No description provided for @peopleEditContactProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit Contact Profile'**
  String get peopleEditContactProfile;

  /// No description provided for @peopleSaveProfileChanges.
  ///
  /// In en, this message translates to:
  /// **'Save Profile Changes'**
  String get peopleSaveProfileChanges;

  /// No description provided for @peopleBackToPeople.
  ///
  /// In en, this message translates to:
  /// **'Back to People'**
  String get peopleBackToPeople;

  /// No description provided for @peopleNetBalanceUpper.
  ///
  /// In en, this message translates to:
  /// **'NET BALANCE'**
  String get peopleNetBalanceUpper;

  /// No description provided for @peopleScheduleReminder.
  ///
  /// In en, this message translates to:
  /// **'Schedule Reminder'**
  String get peopleScheduleReminder;

  /// No description provided for @peopleNoContactTransactions.
  ///
  /// In en, this message translates to:
  /// **'No transactions recorded for this contact yet.'**
  String get peopleNoContactTransactions;

  /// No description provided for @peopleTransactionLogged.
  ///
  /// In en, this message translates to:
  /// **'Transaction logged successfully.'**
  String get peopleTransactionLogged;

  /// No description provided for @peopleTransactionDeleted.
  ///
  /// In en, this message translates to:
  /// **'Transaction deleted.'**
  String get peopleTransactionDeleted;

  /// No description provided for @peopleDeleteTransactionTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete transaction'**
  String get peopleDeleteTransactionTooltip;

  /// No description provided for @peopleFailedLoadRecords.
  ///
  /// In en, this message translates to:
  /// **'Failed to load records.'**
  String get peopleFailedLoadRecords;

  /// No description provided for @peopleFinancialGroupsTitle.
  ///
  /// In en, this message translates to:
  /// **'Financial Groups & Syndicates'**
  String get peopleFinancialGroupsTitle;

  /// No description provided for @peopleFinancialGroupsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Collaborative ledgers, joint business pools, and shared credit circles with verified @bnxmail.com partners.'**
  String get peopleFinancialGroupsSubtitle;

  /// No description provided for @peopleCreateGroup.
  ///
  /// In en, this message translates to:
  /// **'Create Group'**
  String get peopleCreateGroup;

  /// No description provided for @peopleCreateFirstGroup.
  ///
  /// In en, this message translates to:
  /// **'Create Your First Group'**
  String get peopleCreateFirstGroup;

  /// No description provided for @peopleUnableLoadGroups.
  ///
  /// In en, this message translates to:
  /// **'Unable to load financial groups.'**
  String get peopleUnableLoadGroups;

  /// No description provided for @peopleNoGroupsTitle.
  ///
  /// In en, this message translates to:
  /// **'No Financial Groups Yet'**
  String get peopleNoGroupsTitle;

  /// No description provided for @peopleNoGroupsDesc.
  ///
  /// In en, this message translates to:
  /// **'Create a joint syndicate, savings circle, or project outlay pool. Invite partners using their @bnxmail.com address.'**
  String get peopleNoGroupsDesc;

  /// No description provided for @peopleModelSyndicateUpper.
  ///
  /// In en, this message translates to:
  /// **'BUSINESS SYNDICATE'**
  String get peopleModelSyndicateUpper;

  /// No description provided for @peopleModelSavingsUpper.
  ///
  /// In en, this message translates to:
  /// **'SAVINGS & CONTRIBUTION POOL'**
  String get peopleModelSavingsUpper;

  /// No description provided for @peopleModelProjectUpper.
  ///
  /// In en, this message translates to:
  /// **'PROJECT EXPENSES'**
  String get peopleModelProjectUpper;

  /// No description provided for @peopleModelLendingUpper.
  ///
  /// In en, this message translates to:
  /// **'LENDING & CREDIT CIRCLE'**
  String get peopleModelLendingUpper;

  /// No description provided for @peopleModelSyndicate.
  ///
  /// In en, this message translates to:
  /// **'Business Syndicate'**
  String get peopleModelSyndicate;

  /// No description provided for @peopleModelSavings.
  ///
  /// In en, this message translates to:
  /// **'Savings & Contribution Pool'**
  String get peopleModelSavings;

  /// No description provided for @peopleModelProject.
  ///
  /// In en, this message translates to:
  /// **'Project Expenses'**
  String get peopleModelProject;

  /// No description provided for @peopleModelLending.
  ///
  /// In en, this message translates to:
  /// **'Lending & Credit Circle'**
  String get peopleModelLending;

  /// No description provided for @peopleCollaborativeGroup.
  ///
  /// In en, this message translates to:
  /// **'Collaborative financial group'**
  String get peopleCollaborativeGroup;

  /// No description provided for @peopleContributedUpper.
  ///
  /// In en, this message translates to:
  /// **'CONTRIBUTED'**
  String get peopleContributedUpper;

  /// No description provided for @peopleOpenLedger.
  ///
  /// In en, this message translates to:
  /// **'Open Ledger'**
  String get peopleOpenLedger;

  /// No description provided for @peopleGroupCreated.
  ///
  /// In en, this message translates to:
  /// **'Group \'{name}\' created.'**
  String peopleGroupCreated(String name);

  /// No description provided for @peopleGroupDeleted.
  ///
  /// In en, this message translates to:
  /// **'Group deleted.'**
  String get peopleGroupDeleted;

  /// No description provided for @peopleDeleteGroup.
  ///
  /// In en, this message translates to:
  /// **'Delete Group'**
  String get peopleDeleteGroup;

  /// No description provided for @peopleBackToGroups.
  ///
  /// In en, this message translates to:
  /// **'Back to Groups'**
  String get peopleBackToGroups;

  /// No description provided for @peopleIncomingRequestsTitle.
  ///
  /// In en, this message translates to:
  /// **'Incoming Requests & Invitations'**
  String get peopleIncomingRequestsTitle;

  /// No description provided for @peopleIncomingRequestsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Contact connections and financial group invitations sent to your @bnxmail.com address.'**
  String get peopleIncomingRequestsSubtitle;

  /// No description provided for @peopleRoleLabel.
  ///
  /// In en, this message translates to:
  /// **'Role: {role}'**
  String peopleRoleLabel(String role);

  /// No description provided for @peopleJoinedGroup.
  ///
  /// In en, this message translates to:
  /// **'Joined group.'**
  String get peopleJoinedGroup;

  /// No description provided for @peopleRequestAccepted.
  ///
  /// In en, this message translates to:
  /// **'Request accepted.'**
  String get peopleRequestAccepted;

  /// No description provided for @peopleInvitationDeclined.
  ///
  /// In en, this message translates to:
  /// **'Invitation declined.'**
  String get peopleInvitationDeclined;

  /// No description provided for @peopleRequestDeclined.
  ///
  /// In en, this message translates to:
  /// **'Request declined.'**
  String get peopleRequestDeclined;

  /// No description provided for @peopleJoin.
  ///
  /// In en, this message translates to:
  /// **'Join'**
  String get peopleJoin;

  /// No description provided for @peopleJoinGroup.
  ///
  /// In en, this message translates to:
  /// **'Join Group'**
  String get peopleJoinGroup;

  /// No description provided for @peopleAccept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get peopleAccept;

  /// No description provided for @peopleDecline.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get peopleDecline;

  /// No description provided for @peopleUnableLoadRequests.
  ///
  /// In en, this message translates to:
  /// **'Unable to load incoming requests.'**
  String get peopleUnableLoadRequests;

  /// No description provided for @peopleNoPendingRequests.
  ///
  /// In en, this message translates to:
  /// **'No Pending Contact Requests'**
  String get peopleNoPendingRequests;

  /// No description provided for @peopleNoPendingRequestsDesc.
  ///
  /// In en, this message translates to:
  /// **'When someone adds your @bnxmail.com address to their directory, you can accept or decline their connection request here.'**
  String get peopleNoPendingRequestsDesc;

  /// No description provided for @peopleSentLent.
  ///
  /// In en, this message translates to:
  /// **'Sent / Lent'**
  String get peopleSentLent;

  /// No description provided for @peopleReceivedBorrowed.
  ///
  /// In en, this message translates to:
  /// **'Received / Borrowed'**
  String get peopleReceivedBorrowed;

  /// No description provided for @peopleColExecutionDate.
  ///
  /// In en, this message translates to:
  /// **'EXECUTION DATE'**
  String get peopleColExecutionDate;

  /// No description provided for @peopleColNetworkContact.
  ///
  /// In en, this message translates to:
  /// **'NETWORK CONTACT'**
  String get peopleColNetworkContact;

  /// No description provided for @peopleColActivityDesc.
  ///
  /// In en, this message translates to:
  /// **'ACTIVITY DESCRIPTION'**
  String get peopleColActivityDesc;

  /// No description provided for @peopleColLedgerFlow.
  ///
  /// In en, this message translates to:
  /// **'LEDGER FLOW'**
  String get peopleColLedgerFlow;

  /// No description provided for @peopleSortHighLow.
  ///
  /// In en, this message translates to:
  /// **'High → Low'**
  String get peopleSortHighLow;

  /// No description provided for @peopleSortLowHigh.
  ///
  /// In en, this message translates to:
  /// **'Low → High'**
  String get peopleSortLowHigh;

  /// No description provided for @peopleNoP2pActivities.
  ///
  /// In en, this message translates to:
  /// **'No logged P2P activities found.'**
  String get peopleNoP2pActivities;

  /// No description provided for @peopleColDueDate.
  ///
  /// In en, this message translates to:
  /// **'DUE DATE'**
  String get peopleColDueDate;

  /// No description provided for @peopleColContact.
  ///
  /// In en, this message translates to:
  /// **'CONTACT'**
  String get peopleColContact;

  /// No description provided for @peopleColMemo.
  ///
  /// In en, this message translates to:
  /// **'MEMO'**
  String get peopleColMemo;

  /// No description provided for @peopleCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get peopleCompleted;

  /// No description provided for @peopleZeroPendingAlerts.
  ///
  /// In en, this message translates to:
  /// **'Zero pending alerts scheduled.'**
  String get peopleZeroPendingAlerts;

  /// No description provided for @peopleAlertSent.
  ///
  /// In en, this message translates to:
  /// **'Repayment alert sent.'**
  String get peopleAlertSent;

  /// No description provided for @peopleSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get peopleSend;

  /// No description provided for @peopleDeleteReminderTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete reminder'**
  String get peopleDeleteReminderTooltip;

  /// No description provided for @peopleReminderRemoved.
  ///
  /// In en, this message translates to:
  /// **'Reminder removed.'**
  String get peopleReminderRemoved;

  /// No description provided for @peopleMarkPending.
  ///
  /// In en, this message translates to:
  /// **'Mark pending'**
  String get peopleMarkPending;

  /// No description provided for @peopleMarkCompleted.
  ///
  /// In en, this message translates to:
  /// **'Mark completed'**
  String get peopleMarkCompleted;

  /// No description provided for @peopleAlertMarkedPending.
  ///
  /// In en, this message translates to:
  /// **'Alert marked pending.'**
  String get peopleAlertMarkedPending;

  /// No description provided for @peopleAlertMarkedCompleted.
  ///
  /// In en, this message translates to:
  /// **'Alert marked completed.'**
  String get peopleAlertMarkedCompleted;

  /// No description provided for @peopleUpdateContactTitle.
  ///
  /// In en, this message translates to:
  /// **'Update People Contact'**
  String get peopleUpdateContactTitle;

  /// No description provided for @peopleEnrollContactTitle.
  ///
  /// In en, this message translates to:
  /// **'Enroll New Contact'**
  String get peopleEnrollContactTitle;

  /// No description provided for @peopleEnrollSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Connect using their verified @bnxmail.com address.'**
  String get peopleEnrollSubtitle;

  /// No description provided for @peopleSelectNetworkRole.
  ///
  /// In en, this message translates to:
  /// **'Select Network Role'**
  String get peopleSelectNetworkRole;

  /// No description provided for @peopleFullIdentityNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Full Identity Name *'**
  String get peopleFullIdentityNameRequired;

  /// No description provided for @peopleHintIdentityName.
  ///
  /// In en, this message translates to:
  /// **'e.g. Karthik'**
  String get peopleHintIdentityName;

  /// No description provided for @peopleNetworkRole.
  ///
  /// In en, this message translates to:
  /// **'Network Role'**
  String get peopleNetworkRole;

  /// No description provided for @peopleNetworkRoleRequired.
  ///
  /// In en, this message translates to:
  /// **'Network Role *'**
  String get peopleNetworkRoleRequired;

  /// No description provided for @peopleCompanyLabel.
  ///
  /// In en, this message translates to:
  /// **'Company Label'**
  String get peopleCompanyLabel;

  /// No description provided for @peopleHintCompany.
  ///
  /// In en, this message translates to:
  /// **'e.g. Dunder Mifflin'**
  String get peopleHintCompany;

  /// No description provided for @peoplePhoneContactRequired.
  ///
  /// In en, this message translates to:
  /// **'Phone Contact *'**
  String get peoplePhoneContactRequired;

  /// No description provided for @peopleEmailBnxRequired.
  ///
  /// In en, this message translates to:
  /// **'E-Mail Address (bnxmail) *'**
  String get peopleEmailBnxRequired;

  /// No description provided for @peopleOnlyBnxAcceptedNote.
  ///
  /// In en, this message translates to:
  /// **'Only @bnxmail.com accepted. Request will be sent for approval.'**
  String get peopleOnlyBnxAcceptedNote;

  /// No description provided for @peopleCreateContactNode.
  ///
  /// In en, this message translates to:
  /// **'Create Contact Node'**
  String get peopleCreateContactNode;

  /// No description provided for @peopleRoleFriend.
  ///
  /// In en, this message translates to:
  /// **'Friend'**
  String get peopleRoleFriend;

  /// No description provided for @peopleRoleFamily.
  ///
  /// In en, this message translates to:
  /// **'Family'**
  String get peopleRoleFamily;

  /// No description provided for @peopleRoleColleague.
  ///
  /// In en, this message translates to:
  /// **'Colleague'**
  String get peopleRoleColleague;

  /// No description provided for @peopleRoleBusinessPartner.
  ///
  /// In en, this message translates to:
  /// **'Business Partner'**
  String get peopleRoleBusinessPartner;

  /// No description provided for @peopleRoleClient.
  ///
  /// In en, this message translates to:
  /// **'Client'**
  String get peopleRoleClient;

  /// No description provided for @peopleRoleVendor.
  ///
  /// In en, this message translates to:
  /// **'Vendor'**
  String get peopleRoleVendor;

  /// No description provided for @peopleRoleOthersCustom.
  ///
  /// In en, this message translates to:
  /// **'Others (Custom)'**
  String get peopleRoleOthersCustom;

  /// No description provided for @peopleErrNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Full identity name is required'**
  String get peopleErrNameRequired;

  /// No description provided for @peopleErrNameMin.
  ///
  /// In en, this message translates to:
  /// **'Name must be at least 2 characters'**
  String get peopleErrNameMin;

  /// No description provided for @peopleErrPhoneRequired.
  ///
  /// In en, this message translates to:
  /// **'Mobile number is required'**
  String get peopleErrPhoneRequired;

  /// No description provided for @peopleErrPhoneInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid phone number'**
  String get peopleErrPhoneInvalid;

  /// No description provided for @peopleErrEmailRequired.
  ///
  /// In en, this message translates to:
  /// **'E-mail (@bnxmail.com) address is required'**
  String get peopleErrEmailRequired;

  /// No description provided for @peopleErrEmailBnx.
  ///
  /// In en, this message translates to:
  /// **'Only @bnxmail.com accepted (e.g. name@bnxmail.com)'**
  String get peopleErrEmailBnx;

  /// No description provided for @peopleErrSaveContact.
  ///
  /// In en, this message translates to:
  /// **'Failed to save contact. Please try again.'**
  String get peopleErrSaveContact;

  /// No description provided for @peopleErrAccountChanged.
  ///
  /// In en, this message translates to:
  /// **'The active account changed. Reopen this form to continue.'**
  String get peopleErrAccountChanged;

  /// No description provided for @peopleNewFinancialGroup.
  ///
  /// In en, this message translates to:
  /// **'New Financial Group'**
  String get peopleNewFinancialGroup;

  /// No description provided for @peopleNewGroupSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Create a shared syndicate or pool with verified @bnxmail.com partners.'**
  String get peopleNewGroupSubtitle;

  /// No description provided for @peopleCloseDialogTooltip.
  ///
  /// In en, this message translates to:
  /// **'Close dialog'**
  String get peopleCloseDialogTooltip;

  /// No description provided for @peopleGroupTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Group Title'**
  String get peopleGroupTitleLabel;

  /// No description provided for @peopleHintGroupTitle.
  ///
  /// In en, this message translates to:
  /// **'e.g. Q4 Inventory Syndicate or Retail Expansion Pool'**
  String get peopleHintGroupTitle;

  /// No description provided for @peopleDescPurposeLabel.
  ///
  /// In en, this message translates to:
  /// **'Description & Purpose'**
  String get peopleDescPurposeLabel;

  /// No description provided for @peopleHintDescPurpose.
  ///
  /// In en, this message translates to:
  /// **'Outline capital objectives, expense boundaries, or settlement frequency...'**
  String get peopleHintDescPurpose;

  /// No description provided for @peopleGroupFinancialModel.
  ///
  /// In en, this message translates to:
  /// **'Group Financial Model'**
  String get peopleGroupFinancialModel;

  /// No description provided for @peopleTargetPoolOptional.
  ///
  /// In en, this message translates to:
  /// **'Target Pool Amount (Optional)'**
  String get peopleTargetPoolOptional;

  /// No description provided for @peopleInviteGroupPartners.
  ///
  /// In en, this message translates to:
  /// **'Invite Group Partners (Strictly @bnxmail.com)'**
  String get peopleInviteGroupPartners;

  /// No description provided for @peopleHintPartnerName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get peopleHintPartnerName;

  /// No description provided for @peopleAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get peopleAdd;

  /// No description provided for @peoplePartnerInviteNote.
  ///
  /// In en, this message translates to:
  /// **'Partners will receive an invitation on their @bnxmail.com address.'**
  String get peoplePartnerInviteNote;

  /// No description provided for @peopleCreateGroupSendInvites.
  ///
  /// In en, this message translates to:
  /// **'Create Group & Send Invites'**
  String get peopleCreateGroupSendInvites;

  /// No description provided for @peopleRoleMember.
  ///
  /// In en, this message translates to:
  /// **'Member'**
  String get peopleRoleMember;

  /// No description provided for @peopleRoleAdmin.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get peopleRoleAdmin;

  /// No description provided for @peopleRoleViewer.
  ///
  /// In en, this message translates to:
  /// **'Viewer'**
  String get peopleRoleViewer;

  /// No description provided for @peopleErrValidBnx.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid @bnxmail.com address.'**
  String get peopleErrValidBnx;

  /// No description provided for @peopleErrPartnerAdded.
  ///
  /// In en, this message translates to:
  /// **'Partner already added.'**
  String get peopleErrPartnerAdded;

  /// No description provided for @peopleErrGroupNameMin.
  ///
  /// In en, this message translates to:
  /// **'Group name must be at least 2 characters'**
  String get peopleErrGroupNameMin;

  /// No description provided for @peopleErrCreateGroup.
  ///
  /// In en, this message translates to:
  /// **'Failed to create financial group. Please try again.'**
  String get peopleErrCreateGroup;

  /// No description provided for @peopleShareSummaryTooltip.
  ///
  /// In en, this message translates to:
  /// **'Share summary'**
  String get peopleShareSummaryTooltip;

  /// No description provided for @peopleLedgerSummaryCopied.
  ///
  /// In en, this message translates to:
  /// **'Ledger summary copied to clipboard.'**
  String get peopleLedgerSummaryCopied;

  /// No description provided for @peopleConsolidatedLedgerUpper.
  ///
  /// In en, this message translates to:
  /// **'CONSOLIDATED LEDGER STAND'**
  String get peopleConsolidatedLedgerUpper;

  /// No description provided for @peopleDirectLedgerUpper.
  ///
  /// In en, this message translates to:
  /// **'DIRECT LEDGER ACTIVITY'**
  String get peopleDirectLedgerUpper;

  /// No description provided for @peopleSearchEntriesHint.
  ///
  /// In en, this message translates to:
  /// **'Search entries...'**
  String get peopleSearchEntriesHint;

  /// No description provided for @peopleZeroFinancialAssets.
  ///
  /// In en, this message translates to:
  /// **'Zero financial assets logged.'**
  String get peopleZeroFinancialAssets;

  /// No description provided for @peopleLent.
  ///
  /// In en, this message translates to:
  /// **'Lent'**
  String get peopleLent;

  /// No description provided for @peopleBorrowed.
  ///
  /// In en, this message translates to:
  /// **'Borrowed'**
  String get peopleBorrowed;

  /// No description provided for @peopleLentUpper.
  ///
  /// In en, this message translates to:
  /// **'LENT'**
  String get peopleLentUpper;

  /// No description provided for @peopleBorrowedUpper.
  ///
  /// In en, this message translates to:
  /// **'BORROWED'**
  String get peopleBorrowedUpper;

  /// No description provided for @peopleEditEntryTooltip.
  ///
  /// In en, this message translates to:
  /// **'Edit entry'**
  String get peopleEditEntryTooltip;

  /// No description provided for @peopleDeleteEntryTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete entry'**
  String get peopleDeleteEntryTooltip;

  /// No description provided for @peopleMaturityDueAlertsUpper.
  ///
  /// In en, this message translates to:
  /// **'MATURITY DUE ALERTS'**
  String get peopleMaturityDueAlertsUpper;

  /// No description provided for @peopleAllAccountsCleared.
  ///
  /// In en, this message translates to:
  /// **'All accounts cleared.'**
  String get peopleAllAccountsCleared;

  /// No description provided for @peopleMaturityReminder.
  ///
  /// In en, this message translates to:
  /// **'Maturity Reminder'**
  String get peopleMaturityReminder;

  /// No description provided for @peopleEditAlarmTooltip.
  ///
  /// In en, this message translates to:
  /// **'Edit alarm'**
  String get peopleEditAlarmTooltip;

  /// No description provided for @peopleDeleteAlarmTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete alarm'**
  String get peopleDeleteAlarmTooltip;

  /// No description provided for @peopleEditEntryUpper.
  ///
  /// In en, this message translates to:
  /// **'EDIT ENTRY'**
  String get peopleEditEntryUpper;

  /// No description provided for @peopleLogNewEntryUpper.
  ///
  /// In en, this message translates to:
  /// **'LOG NEW ENTRY'**
  String get peopleLogNewEntryUpper;

  /// No description provided for @peopleDirectionUpper.
  ///
  /// In en, this message translates to:
  /// **'DIRECTION'**
  String get peopleDirectionUpper;

  /// No description provided for @peopleILentMoney.
  ///
  /// In en, this message translates to:
  /// **'I Lent Money (+)'**
  String get peopleILentMoney;

  /// No description provided for @peopleIBorrowedMoney.
  ///
  /// In en, this message translates to:
  /// **'I Borrowed Money (-)'**
  String get peopleIBorrowedMoney;

  /// No description provided for @peopleDateUpper.
  ///
  /// In en, this message translates to:
  /// **'DATE'**
  String get peopleDateUpper;

  /// No description provided for @peopleMemoNarrativeUpper.
  ///
  /// In en, this message translates to:
  /// **'MEMO / NARRATIVE'**
  String get peopleMemoNarrativeUpper;

  /// No description provided for @peopleHintRegistryNote.
  ///
  /// In en, this message translates to:
  /// **'Registry note...'**
  String get peopleHintRegistryNote;

  /// No description provided for @peopleUpdateEntry.
  ///
  /// In en, this message translates to:
  /// **'Update Entry'**
  String get peopleUpdateEntry;

  /// No description provided for @peopleSubmitEntry.
  ///
  /// In en, this message translates to:
  /// **'Submit Entry'**
  String get peopleSubmitEntry;

  /// No description provided for @peopleEditMaturityAlarmUpper.
  ///
  /// In en, this message translates to:
  /// **'EDIT MATURITY ALARM'**
  String get peopleEditMaturityAlarmUpper;

  /// No description provided for @peopleSetMaturityAlarmUpper.
  ///
  /// In en, this message translates to:
  /// **'SET MATURITY ALARM'**
  String get peopleSetMaturityAlarmUpper;

  /// No description provided for @peoplePurposeDetailsUpper.
  ///
  /// In en, this message translates to:
  /// **'PURPOSE / DETAILS'**
  String get peoplePurposeDetailsUpper;

  /// No description provided for @peopleHintHandloanDate.
  ///
  /// In en, this message translates to:
  /// **'e.g. Handloan Repayment Date'**
  String get peopleHintHandloanDate;

  /// No description provided for @peopleDueMaturityUpper.
  ///
  /// In en, this message translates to:
  /// **'DUE MATURITY'**
  String get peopleDueMaturityUpper;

  /// No description provided for @peopleUpdateAlarm.
  ///
  /// In en, this message translates to:
  /// **'Update Alarm'**
  String get peopleUpdateAlarm;

  /// No description provided for @peopleEnableAlarm.
  ///
  /// In en, this message translates to:
  /// **'Enable Alarm'**
  String get peopleEnableAlarm;

  /// No description provided for @peopleCancelEntry.
  ///
  /// In en, this message translates to:
  /// **'Cancel Entry'**
  String get peopleCancelEntry;

  /// No description provided for @peopleCancelAlarm.
  ///
  /// In en, this message translates to:
  /// **'Cancel Alarm'**
  String get peopleCancelAlarm;

  /// No description provided for @peopleRecordTransaction.
  ///
  /// In en, this message translates to:
  /// **'Record Transaction'**
  String get peopleRecordTransaction;

  /// No description provided for @peopleSetMaturityDue.
  ///
  /// In en, this message translates to:
  /// **'Set Maturity Due'**
  String get peopleSetMaturityDue;

  /// No description provided for @peopleErrAmountPositive.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid amount greater than 0.'**
  String get peopleErrAmountPositive;

  /// No description provided for @peopleErrAlarmPurpose.
  ///
  /// In en, this message translates to:
  /// **'Enter purpose / details for the alarm.'**
  String get peopleErrAlarmPurpose;

  /// No description provided for @peopleErrExpectedAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid expected amount.'**
  String get peopleErrExpectedAmount;

  /// No description provided for @peopleTxUpdated.
  ///
  /// In en, this message translates to:
  /// **'Transaction updated.'**
  String get peopleTxUpdated;

  /// No description provided for @peopleTxRecorded.
  ///
  /// In en, this message translates to:
  /// **'Transaction recorded.'**
  String get peopleTxRecorded;

  /// No description provided for @peopleAlarmUpdated.
  ///
  /// In en, this message translates to:
  /// **'Maturity alarm updated.'**
  String get peopleAlarmUpdated;

  /// No description provided for @peopleAlarmEnabled.
  ///
  /// In en, this message translates to:
  /// **'Maturity alarm enabled.'**
  String get peopleAlarmEnabled;

  /// No description provided for @peopleAlarmRemoved.
  ///
  /// In en, this message translates to:
  /// **'Maturity alarm removed.'**
  String get peopleAlarmRemoved;

  /// No description provided for @peopleLogP2pTitle.
  ///
  /// In en, this message translates to:
  /// **'Log P2P Transaction'**
  String get peopleLogP2pTitle;

  /// No description provided for @peopleLogP2pSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Record money lent or received with a People contact.'**
  String get peopleLogP2pSubtitle;

  /// No description provided for @peopleTargetContactRequired.
  ///
  /// In en, this message translates to:
  /// **'Target Contact *'**
  String get peopleTargetContactRequired;

  /// No description provided for @peopleSelectAccountChooseContact.
  ///
  /// In en, this message translates to:
  /// **'Select an account to choose a contact.'**
  String get peopleSelectAccountChooseContact;

  /// No description provided for @peopleUnableLoadContacts.
  ///
  /// In en, this message translates to:
  /// **'Unable to load contacts.'**
  String get peopleUnableLoadContacts;

  /// No description provided for @peopleNoContactsFirst.
  ///
  /// In en, this message translates to:
  /// **'No contacts found. Add a People contact first.'**
  String get peopleNoContactsFirst;

  /// No description provided for @peopleSelectContactHint.
  ///
  /// In en, this message translates to:
  /// **'Select contact...'**
  String get peopleSelectContactHint;

  /// No description provided for @peopleDirectionRequired.
  ///
  /// In en, this message translates to:
  /// **'Transaction Direction *'**
  String get peopleDirectionRequired;

  /// No description provided for @peopleIGaveLent.
  ///
  /// In en, this message translates to:
  /// **'I Gave / Lent'**
  String get peopleIGaveLent;

  /// No description provided for @peopleIGotReceived.
  ///
  /// In en, this message translates to:
  /// **'I Got / Received'**
  String get peopleIGotReceived;

  /// No description provided for @peopleDateRequired.
  ///
  /// In en, this message translates to:
  /// **'Date *'**
  String get peopleDateRequired;

  /// No description provided for @peopleNotesDescription.
  ///
  /// In en, this message translates to:
  /// **'Notes / Description'**
  String get peopleNotesDescription;

  /// No description provided for @peopleHintLunchSplit.
  ///
  /// In en, this message translates to:
  /// **'e.g. Lunch split or friendly loan'**
  String get peopleHintLunchSplit;

  /// No description provided for @peopleSaveTransaction.
  ///
  /// In en, this message translates to:
  /// **'Save Transaction'**
  String get peopleSaveTransaction;

  /// No description provided for @peopleErrSelectValidContact.
  ///
  /// In en, this message translates to:
  /// **'Select a valid contact from your People directory'**
  String get peopleErrSelectValidContact;

  /// No description provided for @peopleErrAmountExceeds.
  ///
  /// In en, this message translates to:
  /// **'Amount exceeds maximum allowed limit'**
  String get peopleErrAmountExceeds;

  /// No description provided for @peopleErrLogTxFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to log transaction. Please try again.'**
  String get peopleErrLogTxFailed;

  /// No description provided for @peopleScheduleReturnReminder.
  ///
  /// In en, this message translates to:
  /// **'Schedule Return Reminder'**
  String get peopleScheduleReturnReminder;

  /// No description provided for @peopleMemoLabelRequired.
  ///
  /// In en, this message translates to:
  /// **'Memo Label / Note *'**
  String get peopleMemoLabelRequired;

  /// No description provided for @peopleHintFollowUpAdvance.
  ///
  /// In en, this message translates to:
  /// **'e.g. Follow up on advance'**
  String get peopleHintFollowUpAdvance;

  /// No description provided for @peopleMaturityDueDateRequired.
  ///
  /// In en, this message translates to:
  /// **'Maturity / Due Date *'**
  String get peopleMaturityDueDateRequired;

  /// No description provided for @peopleErrEnterMemo.
  ///
  /// In en, this message translates to:
  /// **'Enter a reminder memo or note'**
  String get peopleErrEnterMemo;

  /// No description provided for @peopleReminderScheduled.
  ///
  /// In en, this message translates to:
  /// **'Repayment alert scheduled successfully.'**
  String get peopleReminderScheduled;

  /// No description provided for @peopleErrScheduleReminder.
  ///
  /// In en, this message translates to:
  /// **'Failed to schedule reminder. Please try again.'**
  String get peopleErrScheduleReminder;

  /// No description provided for @peopleSyndicateUpper.
  ///
  /// In en, this message translates to:
  /// **'SYNDICATE'**
  String get peopleSyndicateUpper;

  /// No description provided for @peopleRecordEntry.
  ///
  /// In en, this message translates to:
  /// **'Record Entry'**
  String get peopleRecordEntry;

  /// No description provided for @peopleInviteMember.
  ///
  /// In en, this message translates to:
  /// **'Invite Member'**
  String get peopleInviteMember;

  /// No description provided for @peopleNetBalancesOverview.
  ///
  /// In en, this message translates to:
  /// **'Net Balances & Overview'**
  String get peopleNetBalancesOverview;

  /// No description provided for @peopleTotalContributedUpper.
  ///
  /// In en, this message translates to:
  /// **'TOTAL CONTRIBUTED'**
  String get peopleTotalContributedUpper;

  /// No description provided for @peopleNetFundInHandUpper.
  ///
  /// In en, this message translates to:
  /// **'NET FUND IN HAND'**
  String get peopleNetFundInHandUpper;

  /// No description provided for @peopleTargetPoolUpper.
  ///
  /// In en, this message translates to:
  /// **'TARGET POOL'**
  String get peopleTargetPoolUpper;

  /// No description provided for @peopleOpenPool.
  ///
  /// In en, this message translates to:
  /// **'Open Pool'**
  String get peopleOpenPool;

  /// No description provided for @peopleToGivePrivateUpper.
  ///
  /// In en, this message translates to:
  /// **'TO GIVE (PRIVATE)'**
  String get peopleToGivePrivateUpper;

  /// No description provided for @peopleOnlyYou.
  ///
  /// In en, this message translates to:
  /// **'Only You'**
  String get peopleOnlyYou;

  /// No description provided for @peopleMemberPositionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Member Financial Positions & Net Dues'**
  String get peopleMemberPositionsTitle;

  /// No description provided for @peopleNoMembersInvite.
  ///
  /// In en, this message translates to:
  /// **'No members yet. Invite partners using @bnxmail.com.'**
  String get peopleNoMembersInvite;

  /// No description provided for @peopleColMember.
  ///
  /// In en, this message translates to:
  /// **'Member'**
  String get peopleColMember;

  /// No description provided for @peopleColRoleStatus.
  ///
  /// In en, this message translates to:
  /// **'Role / Status'**
  String get peopleColRoleStatus;

  /// No description provided for @peopleColTotalPaid.
  ///
  /// In en, this message translates to:
  /// **'Total Paid'**
  String get peopleColTotalPaid;

  /// No description provided for @peopleColContributed.
  ///
  /// In en, this message translates to:
  /// **'Contributed'**
  String get peopleColContributed;

  /// No description provided for @peopleColOwed.
  ///
  /// In en, this message translates to:
  /// **'Owed'**
  String get peopleColOwed;

  /// No description provided for @peopleColNetBalance.
  ///
  /// In en, this message translates to:
  /// **'Net Balance'**
  String get peopleColNetBalance;

  /// No description provided for @peopleColMoneyToGive.
  ///
  /// In en, this message translates to:
  /// **'Money to Give'**
  String get peopleColMoneyToGive;

  /// No description provided for @peopleEditNote.
  ///
  /// In en, this message translates to:
  /// **'Edit Note'**
  String get peopleEditNote;

  /// No description provided for @peopleSharedEntriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Shared Financial Entries'**
  String get peopleSharedEntriesTitle;

  /// No description provided for @peopleNoGroupTxYet.
  ///
  /// In en, this message translates to:
  /// **'No financial transactions logged yet. Click \"Record Entry\" to log contributions, expenditures, or settlements.'**
  String get peopleNoGroupTxYet;

  /// No description provided for @peopleGroupEntry.
  ///
  /// In en, this message translates to:
  /// **'Group Entry'**
  String get peopleGroupEntry;

  /// No description provided for @peopleGroupGovernanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Group Governance & Participants'**
  String get peopleGroupGovernanceTitle;

  /// No description provided for @peopleInvitePartner.
  ///
  /// In en, this message translates to:
  /// **'Invite Partner'**
  String get peopleInvitePartner;

  /// No description provided for @peopleMyPrivateNote.
  ///
  /// In en, this message translates to:
  /// **'My Private Note (Only for me)'**
  String get peopleMyPrivateNote;

  /// No description provided for @peopleAddNoteToGive.
  ///
  /// In en, this message translates to:
  /// **'+ Note to Give'**
  String get peopleAddNoteToGive;

  /// No description provided for @peopleNoPrivateCommitment.
  ///
  /// In en, this message translates to:
  /// **'No private commitment set yet'**
  String get peopleNoPrivateCommitment;

  /// No description provided for @peoplePendingInvite.
  ///
  /// In en, this message translates to:
  /// **'Pending Invite'**
  String get peoplePendingInvite;

  /// No description provided for @peopleActiveMember.
  ///
  /// In en, this message translates to:
  /// **'Active Member'**
  String get peopleActiveMember;

  /// No description provided for @peopleRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get peopleRemove;

  /// No description provided for @peopleMemberRemoved.
  ///
  /// In en, this message translates to:
  /// **'Member removed.'**
  String get peopleMemberRemoved;

  /// No description provided for @peopleGroupTxDeleted.
  ///
  /// In en, this message translates to:
  /// **'Group transaction deleted.'**
  String get peopleGroupTxDeleted;

  /// No description provided for @peoplePrivateNoteSaved.
  ///
  /// In en, this message translates to:
  /// **'Private note saved (only visible to you).'**
  String get peoplePrivateNoteSaved;

  /// No description provided for @peoplePrivateNoteDeleted.
  ///
  /// In en, this message translates to:
  /// **'Private note deleted.'**
  String get peoplePrivateNoteDeleted;

  /// No description provided for @peopleGroupTxAdded.
  ///
  /// In en, this message translates to:
  /// **'Group transaction added.'**
  String get peopleGroupTxAdded;

  /// No description provided for @peopleRecordGroupTx.
  ///
  /// In en, this message translates to:
  /// **'Record Group Transaction'**
  String get peopleRecordGroupTx;

  /// No description provided for @peopleTitleDescRequired.
  ///
  /// In en, this message translates to:
  /// **'Title / Description *'**
  String get peopleTitleDescRequired;

  /// No description provided for @peopleHintSupplierBatch.
  ///
  /// In en, this message translates to:
  /// **'e.g. Supplier Batch Payment or Initial Capital'**
  String get peopleHintSupplierBatch;

  /// No description provided for @peopleSaveEntry.
  ///
  /// In en, this message translates to:
  /// **'Save Entry'**
  String get peopleSaveEntry;

  /// No description provided for @peopleEntryType.
  ///
  /// In en, this message translates to:
  /// **'Entry Type'**
  String get peopleEntryType;

  /// No description provided for @peopleEntryGroupExpense.
  ///
  /// In en, this message translates to:
  /// **'Group Expense'**
  String get peopleEntryGroupExpense;

  /// No description provided for @peopleEntryMemberDeposit.
  ///
  /// In en, this message translates to:
  /// **'Member Deposit'**
  String get peopleEntryMemberDeposit;

  /// No description provided for @peopleEntryMemberLoan.
  ///
  /// In en, this message translates to:
  /// **'Member Loan'**
  String get peopleEntryMemberLoan;

  /// No description provided for @peopleEntrySettlement.
  ///
  /// In en, this message translates to:
  /// **'Settlement'**
  String get peopleEntrySettlement;

  /// No description provided for @peopleErrTitleDescRequired.
  ///
  /// In en, this message translates to:
  /// **'Title / Description is required.'**
  String get peopleErrTitleDescRequired;

  /// No description provided for @peopleErrSaveEntry.
  ///
  /// In en, this message translates to:
  /// **'Failed to save entry.'**
  String get peopleErrSaveEntry;

  /// No description provided for @peopleInvitePartnerToGroup.
  ///
  /// In en, this message translates to:
  /// **'Invite Partner to Group'**
  String get peopleInvitePartnerToGroup;

  /// No description provided for @peoplePartnerName.
  ///
  /// In en, this message translates to:
  /// **'Partner Name'**
  String get peoplePartnerName;

  /// No description provided for @peopleHintRamesh.
  ///
  /// In en, this message translates to:
  /// **'e.g. Ramesh Patel'**
  String get peopleHintRamesh;

  /// No description provided for @peoplePartnerBnxEmailRequired.
  ///
  /// In en, this message translates to:
  /// **'Partner @bnxmail.com Email *'**
  String get peoplePartnerBnxEmailRequired;

  /// No description provided for @peopleOnlyOfficialBnx.
  ///
  /// In en, this message translates to:
  /// **'Only official @bnxmail.com accounts can receive financial invitations'**
  String get peopleOnlyOfficialBnx;

  /// No description provided for @peopleAssignedAccessRole.
  ///
  /// In en, this message translates to:
  /// **'Assigned Access Role'**
  String get peopleAssignedAccessRole;

  /// No description provided for @peopleDispatchInvitation.
  ///
  /// In en, this message translates to:
  /// **'Dispatch Invitation'**
  String get peopleDispatchInvitation;

  /// No description provided for @peopleRoleMemberDesc.
  ///
  /// In en, this message translates to:
  /// **'Member (Can view ledger & contribute)'**
  String get peopleRoleMemberDesc;

  /// No description provided for @peopleRoleManagerDesc.
  ///
  /// In en, this message translates to:
  /// **'Manager (Can record & edit transactions)'**
  String get peopleRoleManagerDesc;

  /// No description provided for @peopleRoleAuditorDesc.
  ///
  /// In en, this message translates to:
  /// **'Auditor (Read-only financial auditor)'**
  String get peopleRoleAuditorDesc;

  /// No description provided for @peoplePrivateMemberNote.
  ///
  /// In en, this message translates to:
  /// **'Private Member Note'**
  String get peoplePrivateMemberNote;

  /// No description provided for @peopleOnlyVisibleToYou.
  ///
  /// In en, this message translates to:
  /// **'Only visible to you'**
  String get peopleOnlyVisibleToYou;

  /// No description provided for @peopleTargetMemberUpper.
  ///
  /// In en, this message translates to:
  /// **'TARGET MEMBER'**
  String get peopleTargetMemberUpper;

  /// No description provided for @peopleHowMuchGive.
  ///
  /// In en, this message translates to:
  /// **'How much money will you give? '**
  String get peopleHowMuchGive;

  /// No description provided for @peoplePrivateMemoOptional.
  ///
  /// In en, this message translates to:
  /// **'Private Memo / Reason (Optional)'**
  String get peoplePrivateMemoOptional;

  /// No description provided for @peopleHintRawMaterials.
  ///
  /// In en, this message translates to:
  /// **'e.g. For raw materials share, to be settled next Tuesday...'**
  String get peopleHintRawMaterials;

  /// No description provided for @peoplePrivateNotePrivacy.
  ///
  /// In en, this message translates to:
  /// **'This note and amount will NEVER be visible to any other group member or admin.'**
  String get peoplePrivateNotePrivacy;

  /// No description provided for @peopleSavePrivateNote.
  ///
  /// In en, this message translates to:
  /// **'Save Private Note'**
  String get peopleSavePrivateNote;

  /// No description provided for @peopleMaturesDate.
  ///
  /// In en, this message translates to:
  /// **'Matures: {date}'**
  String peopleMaturesDate(String date);

  /// No description provided for @peopleFilterColumnTooltip.
  ///
  /// In en, this message translates to:
  /// **'Filter {column}'**
  String peopleFilterColumnTooltip(String column);

  /// No description provided for @peopleNoMatchingContacts.
  ///
  /// In en, this message translates to:
  /// **'No matching contacts found.'**
  String get peopleNoMatchingContacts;

  /// No description provided for @peopleTotalExpensesUpper.
  ///
  /// In en, this message translates to:
  /// **'TOTAL EXPENSES'**
  String get peopleTotalExpensesUpper;

  /// No description provided for @peopleContactPinned.
  ///
  /// In en, this message translates to:
  /// **'{name} pinned to top.'**
  String peopleContactPinned(String name);

  /// No description provided for @peopleMembersCount.
  ///
  /// In en, this message translates to:
  /// **'Members ({count})'**
  String peopleMembersCount(int count);

  /// No description provided for @peopleTransactionsCount.
  ///
  /// In en, this message translates to:
  /// **'Transactions ({count})'**
  String peopleTransactionsCount(int count);

  /// No description provided for @peopleAmountUpper.
  ///
  /// In en, this message translates to:
  /// **'AMOUNT (₹)'**
  String get peopleAmountUpper;

  /// No description provided for @peoplePayableUpper.
  ///
  /// In en, this message translates to:
  /// **'PAYABLE'**
  String get peoplePayableUpper;

  /// No description provided for @peoplePendingCountParen.
  ///
  /// In en, this message translates to:
  /// **'({count} pending)'**
  String peoplePendingCountParen(int count);

  /// No description provided for @peopleContactUnpinned.
  ///
  /// In en, this message translates to:
  /// **'{name} unpinned.'**
  String peopleContactUnpinned(String name);

  /// No description provided for @peopleContactConnectionsCount.
  ///
  /// In en, this message translates to:
  /// **'Contact Connections ({count})'**
  String peopleContactConnectionsCount(int count);

  /// No description provided for @peopleInvitedBy.
  ///
  /// In en, this message translates to:
  /// **'Invited by {name}'**
  String peopleInvitedBy(String name);

  /// No description provided for @peopleInvitationSentTo.
  ///
  /// In en, this message translates to:
  /// **'Invitation sent to {email}.'**
  String peopleInvitationSentTo(String email);

  /// No description provided for @peopleInvitedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} invited'**
  String peopleInvitedCount(int count);

  /// No description provided for @peopleActiveCount.
  ///
  /// In en, this message translates to:
  /// **'{count} active'**
  String peopleActiveCount(int count);

  /// No description provided for @peoplePendingInvitationsCount.
  ///
  /// In en, this message translates to:
  /// **'Pending Invitations ({count})'**
  String peoplePendingInvitationsCount(int count);

  /// No description provided for @peopleExpectedUpper.
  ///
  /// In en, this message translates to:
  /// **'EXPECTED (₹)'**
  String get peopleExpectedUpper;

  /// No description provided for @peopleReviewAllCount.
  ///
  /// In en, this message translates to:
  /// **'Review All ({count})'**
  String peopleReviewAllCount(int count);

  /// No description provided for @peoplePoolGoal.
  ///
  /// In en, this message translates to:
  /// **'Pool Goal: {amount}'**
  String peoplePoolGoal(String amount);

  /// No description provided for @peopleClaimCapRequired.
  ///
  /// In en, this message translates to:
  /// **'Claim Cap (₹) *'**
  String get peopleClaimCapRequired;

  /// No description provided for @peopleReceivableUpper.
  ///
  /// In en, this message translates to:
  /// **'RECEIVABLE'**
  String get peopleReceivableUpper;

  /// No description provided for @peopleCollectedPercent.
  ///
  /// In en, this message translates to:
  /// **'{percent}% Collected'**
  String peopleCollectedPercent(int percent);

  /// No description provided for @peopleGroupInvitesCount.
  ///
  /// In en, this message translates to:
  /// **'Financial Group Invitations ({count})'**
  String peopleGroupInvitesCount(int count);

  /// No description provided for @txnTotalOutflowUpper.
  ///
  /// In en, this message translates to:
  /// **'TOTAL OUTFLOW (EXPENSE)'**
  String get txnTotalOutflowUpper;

  /// No description provided for @txnCustomerPaymentRecorded.
  ///
  /// In en, this message translates to:
  /// **'Customer payment recorded ({amount}).'**
  String txnCustomerPaymentRecorded(String amount);

  /// No description provided for @txnSupplierPaymentRecorded.
  ///
  /// In en, this message translates to:
  /// **'Supplier payment recorded ({amount}).'**
  String txnSupplierPaymentRecorded(String amount);

  /// No description provided for @txnEndpointUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Backend endpoint is not available for this section.'**
  String get txnEndpointUnavailable;

  /// No description provided for @txnDisburseSupplierFunds.
  ///
  /// In en, this message translates to:
  /// **'Disburse Supplier Funds'**
  String get txnDisburseSupplierFunds;

  /// No description provided for @txnSubmitting.
  ///
  /// In en, this message translates to:
  /// **'Submitting...'**
  String get txnSubmitting;

  /// No description provided for @txnAddTransaction.
  ///
  /// In en, this message translates to:
  /// **'Add Transaction'**
  String get txnAddTransaction;

  /// No description provided for @txnColInvoiceLinked.
  ///
  /// In en, this message translates to:
  /// **'INVOICE LINKED'**
  String get txnColInvoiceLinked;

  /// No description provided for @txnColDueDate.
  ///
  /// In en, this message translates to:
  /// **'DUE DATE'**
  String get txnColDueDate;

  /// No description provided for @txnNoCustomerReceiptsDesc.
  ///
  /// In en, this message translates to:
  /// **'No customer payment receipts were returned for this account.'**
  String get txnNoCustomerReceiptsDesc;

  /// No description provided for @txnReceivePaymentDesc.
  ///
  /// In en, this message translates to:
  /// **'Record money received from a customer'**
  String get txnReceivePaymentDesc;

  /// No description provided for @txnFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get txnFailed;

  /// No description provided for @txnColCustomerName.
  ///
  /// In en, this message translates to:
  /// **'CUSTOMER NAME'**
  String get txnColCustomerName;

  /// No description provided for @txnTabIncomeInflow.
  ///
  /// In en, this message translates to:
  /// **'Income (Inflow)'**
  String get txnTabIncomeInflow;

  /// No description provided for @txnRegistersUnavailableTitle.
  ///
  /// In en, this message translates to:
  /// **'Bank & Cash Registers Unavailable'**
  String get txnRegistersUnavailableTitle;

  /// No description provided for @txnOutflow.
  ///
  /// In en, this message translates to:
  /// **'Outflow'**
  String get txnOutflow;

  /// No description provided for @txnNoOverdueReceivablesDesc.
  ///
  /// In en, this message translates to:
  /// **'No overdue receivables were returned for this account.'**
  String get txnNoOverdueReceivablesDesc;

  /// No description provided for @txnAddTransactionLower.
  ///
  /// In en, this message translates to:
  /// **'Add transaction'**
  String get txnAddTransactionLower;

  /// No description provided for @txnSupplierIdLabel.
  ///
  /// In en, this message translates to:
  /// **'Supplier ID'**
  String get txnSupplierIdLabel;

  /// No description provided for @txnNoTxMatchQuery.
  ///
  /// In en, this message translates to:
  /// **'No transactions match \"{query}\".'**
  String txnNoTxMatchQuery(String query);

  /// No description provided for @txnPaidAmountOutflowLabel.
  ///
  /// In en, this message translates to:
  /// **'Paid Amount (Outflow, ₹)'**
  String get txnPaidAmountOutflowLabel;

  /// No description provided for @txnAvailableBalancesUpper.
  ///
  /// In en, this message translates to:
  /// **'AVAILABLE BALANCES'**
  String get txnAvailableBalancesUpper;

  /// No description provided for @txnEnterIdHint.
  ///
  /// In en, this message translates to:
  /// **'Enter the ID from your records'**
  String get txnEnterIdHint;

  /// No description provided for @txnOverdueUnavailableTitle.
  ///
  /// In en, this message translates to:
  /// **'Overdue Reminders Unavailable'**
  String get txnOverdueUnavailableTitle;

  /// No description provided for @txnErrSelectSupportedMode.
  ///
  /// In en, this message translates to:
  /// **'Select a supported payment mode.'**
  String get txnErrSelectSupportedMode;

  /// No description provided for @txnColSupplier.
  ///
  /// In en, this message translates to:
  /// **'SUPPLIER'**
  String get txnColSupplier;

  /// No description provided for @txnSelectSupplierLabel.
  ///
  /// In en, this message translates to:
  /// **'Select Supplier'**
  String get txnSelectSupplierLabel;

  /// No description provided for @txnUnableLoadRecords.
  ///
  /// In en, this message translates to:
  /// **'Unable to Load Records'**
  String get txnUnableLoadRecords;

  /// No description provided for @txnNoRegistersDesc.
  ///
  /// In en, this message translates to:
  /// **'The payment report contains no registers for this account.'**
  String get txnNoRegistersDesc;

  /// No description provided for @txnRequestFailed.
  ///
  /// In en, this message translates to:
  /// **'Request failed.'**
  String get txnRequestFailed;

  /// No description provided for @txnPaidAmountReceiptLabel.
  ///
  /// In en, this message translates to:
  /// **'Paid Amount (Receipt, ₹)'**
  String get txnPaidAmountReceiptLabel;

  /// No description provided for @txnDisbursementModeLabel.
  ///
  /// In en, this message translates to:
  /// **'Disbursement Mode'**
  String get txnDisbursementModeLabel;

  /// No description provided for @txnFailedLoadDirectory.
  ///
  /// In en, this message translates to:
  /// **'Failed to load directory.'**
  String get txnFailedLoadDirectory;

  /// No description provided for @txnSearchTransactionsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Search transactions'**
  String get txnSearchTransactionsTooltip;

  /// No description provided for @txnRegistersUnavailableDesc.
  ///
  /// In en, this message translates to:
  /// **'No backend endpoint is available to load bank or cash register balances.'**
  String get txnRegistersUnavailableDesc;

  /// No description provided for @txnReadOnly.
  ///
  /// In en, this message translates to:
  /// **'Read-only'**
  String get txnReadOnly;

  /// No description provided for @txnRecordSupplierDisbursement.
  ///
  /// In en, this message translates to:
  /// **'Record Supplier Disbursement'**
  String get txnRecordSupplierDisbursement;

  /// No description provided for @txnSelectAccountViewRecords.
  ///
  /// In en, this message translates to:
  /// **'Select or sign in to an account before viewing payment records.'**
  String get txnSelectAccountViewRecords;

  /// No description provided for @txnColPaidAmount.
  ///
  /// In en, this message translates to:
  /// **'PAID AMOUNT'**
  String get txnColPaidAmount;

  /// No description provided for @txnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Record and track all your money entries, income, expenses, and accounts.'**
  String get txnSubtitle;

  /// No description provided for @txnNoMatchingRecords.
  ///
  /// In en, this message translates to:
  /// **'No matching records'**
  String get txnNoMatchingRecords;

  /// No description provided for @txnNoSupplierPaymentsDesc.
  ///
  /// In en, this message translates to:
  /// **'No supplier payment records were returned for this account.'**
  String get txnNoSupplierPaymentsDesc;

  /// No description provided for @txnNoSupplierPayments.
  ///
  /// In en, this message translates to:
  /// **'No supplier payments found.'**
  String get txnNoSupplierPayments;

  /// No description provided for @txnNoRegistersTitle.
  ///
  /// In en, this message translates to:
  /// **'No bank or cash registers'**
  String get txnNoRegistersTitle;

  /// No description provided for @txnLiveUpper.
  ///
  /// In en, this message translates to:
  /// **'LIVE'**
  String get txnLiveUpper;

  /// No description provided for @txnNoCustomerReceipts.
  ///
  /// In en, this message translates to:
  /// **'No customer payment receipts found.'**
  String get txnNoCustomerReceipts;

  /// No description provided for @txnTitle.
  ///
  /// In en, this message translates to:
  /// **'Transactions'**
  String get txnTitle;

  /// No description provided for @txnLoadingSemantics.
  ///
  /// In en, this message translates to:
  /// **'Loading transactions'**
  String get txnLoadingSemantics;

  /// No description provided for @txnReadOnlyTooltip.
  ///
  /// In en, this message translates to:
  /// **'Reminder actions are not available in backend contract'**
  String get txnReadOnlyTooltip;

  /// No description provided for @txnCashUpper.
  ///
  /// In en, this message translates to:
  /// **'CASH'**
  String get txnCashUpper;

  /// No description provided for @txnClearSearchTooltip.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get txnClearSearchTooltip;

  /// No description provided for @txnSearchRecordsHint.
  ///
  /// In en, this message translates to:
  /// **'Search records'**
  String get txnSearchRecordsHint;

  /// No description provided for @txnErrValidPositiveAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid positive amount.'**
  String get txnErrValidPositiveAmount;

  /// No description provided for @txnNoSuppliersForAccount.
  ///
  /// In en, this message translates to:
  /// **'No suppliers found for this account'**
  String get txnNoSuppliersForAccount;

  /// No description provided for @txnSelectCustomerLabel.
  ///
  /// In en, this message translates to:
  /// **'Select Customer'**
  String get txnSelectCustomerLabel;

  /// No description provided for @txnRecordCustomerPayment.
  ///
  /// In en, this message translates to:
  /// **'Record Customer Payment'**
  String get txnRecordCustomerPayment;

  /// No description provided for @txnCustomerRecordsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Customer Income Records Unavailable'**
  String get txnCustomerRecordsUnavailable;

  /// No description provided for @txnCustomerIdLabel.
  ///
  /// In en, this message translates to:
  /// **'Customer ID'**
  String get txnCustomerIdLabel;

  /// No description provided for @txnTabBankCashRegisters.
  ///
  /// In en, this message translates to:
  /// **'Bank & Cash Registers'**
  String get txnTabBankCashRegisters;

  /// No description provided for @txnPaymentFallback.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get txnPaymentFallback;

  /// No description provided for @txnErrSelectValidSupplier.
  ///
  /// In en, this message translates to:
  /// **'Select a valid supplier.'**
  String get txnErrSelectValidSupplier;

  /// No description provided for @txnColOverduePeriod.
  ///
  /// In en, this message translates to:
  /// **'OVERDUE PERIOD'**
  String get txnColOverduePeriod;

  /// No description provided for @txnAccountPrefix.
  ///
  /// In en, this message translates to:
  /// **'Account: {account}'**
  String txnAccountPrefix(String account);

  /// No description provided for @txnColOverdueBalance.
  ///
  /// In en, this message translates to:
  /// **'OVERDUE BALANCE'**
  String get txnColOverdueBalance;

  /// No description provided for @txnCloseSearchTooltip.
  ///
  /// In en, this message translates to:
  /// **'Close search'**
  String get txnCloseSearchTooltip;

  /// No description provided for @txnSelectAccountViewRegisters.
  ///
  /// In en, this message translates to:
  /// **'Select an account to view bank and cash registers.'**
  String get txnSelectAccountViewRegisters;

  /// No description provided for @txnMissingBackendContract.
  ///
  /// In en, this message translates to:
  /// **'Missing backend contract: {contract}'**
  String txnMissingBackendContract(String contract);

  /// No description provided for @txnChooseCustomerHint.
  ///
  /// In en, this message translates to:
  /// **'Choose customer'**
  String get txnChooseCustomerHint;

  /// No description provided for @txnCouldNotLoadRecorded.
  ///
  /// In en, this message translates to:
  /// **'Could not load recorded transactions.'**
  String get txnCouldNotLoadRecorded;

  /// No description provided for @txnOfTotal.
  ///
  /// In en, this message translates to:
  /// **'of {total}'**
  String txnOfTotal(String total);

  /// No description provided for @txnTabOverdueReminders.
  ///
  /// In en, this message translates to:
  /// **'Overdue Reminders'**
  String get txnTabOverdueReminders;

  /// No description provided for @txnInflow.
  ///
  /// In en, this message translates to:
  /// **'Inflow'**
  String get txnInflow;

  /// No description provided for @txnErrAmountExceedsMax.
  ///
  /// In en, this message translates to:
  /// **'Amount cannot exceed {max}'**
  String txnErrAmountExceedsMax(String max);

  /// No description provided for @txnColOriginalAmount.
  ///
  /// In en, this message translates to:
  /// **'ORIGINAL AMOUNT'**
  String get txnColOriginalAmount;

  /// No description provided for @txnErrFixHighlightedFields.
  ///
  /// In en, this message translates to:
  /// **'Please fix the highlighted fields.'**
  String get txnErrFixHighlightedFields;

  /// No description provided for @txnOverdueCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Overdue Customer Accounts Reminders (myBillBook flow)'**
  String get txnOverdueCardTitle;

  /// No description provided for @txnAccountNo.
  ///
  /// In en, this message translates to:
  /// **'Account No: {number}'**
  String txnAccountNo(String number);

  /// No description provided for @txnFailedLoadReports.
  ///
  /// In en, this message translates to:
  /// **'Failed to load payment reports.'**
  String get txnFailedLoadReports;

  /// No description provided for @txnTotalInflowUpper.
  ///
  /// In en, this message translates to:
  /// **'TOTAL INFLOW (INCOME)'**
  String get txnTotalInflowUpper;

  /// No description provided for @txnLoadingDirectory.
  ///
  /// In en, this message translates to:
  /// **'Loading verified directory...'**
  String get txnLoadingDirectory;

  /// No description provided for @txnPaySupplierDesc.
  ///
  /// In en, this message translates to:
  /// **'Record a payment made to a supplier'**
  String get txnPaySupplierDesc;

  /// No description provided for @txnColDate.
  ///
  /// In en, this message translates to:
  /// **'DATE'**
  String get txnColDate;

  /// No description provided for @txnDirectoryUnavailableHelper.
  ///
  /// In en, this message translates to:
  /// **'Directory lookup is unavailable. Verify the ID before submitting.'**
  String get txnDirectoryUnavailableHelper;

  /// No description provided for @txnReceivePayment.
  ///
  /// In en, this message translates to:
  /// **'Receive payment'**
  String get txnReceivePayment;

  /// No description provided for @txnColMode.
  ///
  /// In en, this message translates to:
  /// **'MODE'**
  String get txnColMode;

  /// No description provided for @txnColInvoiceLinkedId.
  ///
  /// In en, this message translates to:
  /// **'INVOICE LINKED ID'**
  String get txnColInvoiceLinkedId;

  /// No description provided for @txnErrSelectValidCustomer.
  ///
  /// In en, this message translates to:
  /// **'Select a valid customer.'**
  String get txnErrSelectValidCustomer;

  /// No description provided for @txnColReceiptId.
  ///
  /// In en, this message translates to:
  /// **'RECEIPT ID'**
  String get txnColReceiptId;

  /// No description provided for @txnPaymentModeLabel.
  ///
  /// In en, this message translates to:
  /// **'Payment Mode'**
  String get txnPaymentModeLabel;

  /// No description provided for @txnColCustomer.
  ///
  /// In en, this message translates to:
  /// **'CUSTOMER'**
  String get txnColCustomer;

  /// No description provided for @txnChooseSupplierHint.
  ///
  /// In en, this message translates to:
  /// **'Choose supplier'**
  String get txnChooseSupplierHint;

  /// No description provided for @txnAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get txnAvailable;

  /// No description provided for @txnRetryTransactions.
  ///
  /// In en, this message translates to:
  /// **'Retry transactions'**
  String get txnRetryTransactions;

  /// No description provided for @txnColReconciliation.
  ///
  /// In en, this message translates to:
  /// **'RECONCILIATION'**
  String get txnColReconciliation;

  /// No description provided for @txnCurrentBalance.
  ///
  /// In en, this message translates to:
  /// **'Current Balance:'**
  String get txnCurrentBalance;

  /// No description provided for @txnNoCustomersForAccount.
  ///
  /// In en, this message translates to:
  /// **'No customers found for this account'**
  String get txnNoCustomersForAccount;

  /// No description provided for @txnTabExpensesOutflow.
  ///
  /// In en, this message translates to:
  /// **'Expenses (Outflow)'**
  String get txnTabExpensesOutflow;

  /// No description provided for @txnErrEnterValidSupplierId.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid supplier ID.'**
  String get txnErrEnterValidSupplierId;

  /// No description provided for @txnSelectAccountBanner.
  ///
  /// In en, this message translates to:
  /// **'Select an account to load payment reports and record transactions.'**
  String get txnSelectAccountBanner;

  /// No description provided for @txnSupplierRecordsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Supplier Expense Records Unavailable'**
  String get txnSupplierRecordsUnavailable;

  /// No description provided for @txnErrSubmitPayment.
  ///
  /// In en, this message translates to:
  /// **'Unable to submit payment right now. Please try again.'**
  String get txnErrSubmitPayment;

  /// No description provided for @txnNoOverdueReminders.
  ///
  /// In en, this message translates to:
  /// **'No overdue reminders found.'**
  String get txnNoOverdueReminders;

  /// No description provided for @txnNetCashBalanceUpper.
  ///
  /// In en, this message translates to:
  /// **'NET CASH BALANCE'**
  String get txnNetCashBalanceUpper;

  /// No description provided for @txnColActions.
  ///
  /// In en, this message translates to:
  /// **'ACTIONS'**
  String get txnColActions;

  /// No description provided for @txnPaySupplier.
  ///
  /// In en, this message translates to:
  /// **'Pay supplier'**
  String get txnPaySupplier;

  /// No description provided for @txnColReference.
  ///
  /// In en, this message translates to:
  /// **'REFERENCE'**
  String get txnColReference;

  /// No description provided for @txnSelectAccountToRecord.
  ///
  /// In en, this message translates to:
  /// **'Select an account to record a payment.'**
  String get txnSelectAccountToRecord;

  /// No description provided for @txnSelectAccountShort.
  ///
  /// In en, this message translates to:
  /// **'Select account'**
  String get txnSelectAccountShort;

  /// No description provided for @txnErrEnterValidCustomerId.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid customer ID.'**
  String get txnErrEnterValidCustomerId;

  /// No description provided for @txnColReminderStatus.
  ///
  /// In en, this message translates to:
  /// **'REMINDER STATUS'**
  String get txnColReminderStatus;

  /// No description provided for @txnFinalizePaymentCollection.
  ///
  /// In en, this message translates to:
  /// **'Finalize Payment Collection'**
  String get txnFinalizePaymentCollection;

  /// No description provided for @txnEngineBannerUpper.
  ///
  /// In en, this message translates to:
  /// **'PAYMENTS & CASH FLOW ENGINE'**
  String get txnEngineBannerUpper;

  /// No description provided for @segFilterTargetMet.
  ///
  /// In en, this message translates to:
  /// **'Target Met'**
  String get segFilterTargetMet;

  /// No description provided for @segSelectAccountBody.
  ///
  /// In en, this message translates to:
  /// **'Choose an active account in the top bar to load and manage segregated goal wallets.'**
  String get segSelectAccountBody;

  /// No description provided for @segWalletCreated.
  ///
  /// In en, this message translates to:
  /// **'Wallet \'{name}\' created.'**
  String segWalletCreated(String name);

  /// No description provided for @segEmptyWalletsDesc.
  ///
  /// In en, this message translates to:
  /// **'Setup isolated purpose-driven buckets! For example, reserve money sequentially to buy future equipment, specialized stationery, or tax deposits.'**
  String get segEmptyWalletsDesc;

  /// No description provided for @segFilterInProgress.
  ///
  /// In en, this message translates to:
  /// **'In Progress'**
  String get segFilterInProgress;

  /// No description provided for @segTargetAmountUpper.
  ///
  /// In en, this message translates to:
  /// **'TARGET AMOUNT (₹)'**
  String get segTargetAmountUpper;

  /// No description provided for @segNoSegregatedWallets.
  ///
  /// In en, this message translates to:
  /// **'No Segregated Wallets'**
  String get segNoSegregatedWallets;

  /// No description provided for @segErrEnterPurposeItem.
  ///
  /// In en, this message translates to:
  /// **'Enter a purpose or item name.'**
  String get segErrEnterPurposeItem;

  /// No description provided for @segFailedLoadWallets.
  ///
  /// In en, this message translates to:
  /// **'Failed to load segregated wallets.'**
  String get segFailedLoadWallets;

  /// No description provided for @segDescriptionOptionalUpper.
  ///
  /// In en, this message translates to:
  /// **'DESCRIPTION (OPTIONAL)'**
  String get segDescriptionOptionalUpper;

  /// No description provided for @segNoMatchingWallets.
  ///
  /// In en, this message translates to:
  /// **'No Matching Wallets'**
  String get segNoMatchingWallets;

  /// No description provided for @segWalletUpdated.
  ///
  /// In en, this message translates to:
  /// **'Wallet updated.'**
  String get segWalletUpdated;

  /// No description provided for @segSetupPurposeWallet.
  ///
  /// In en, this message translates to:
  /// **'Setup Purpose Wallet'**
  String get segSetupPurposeWallet;

  /// No description provided for @segCloseWalletSearchTooltip.
  ///
  /// In en, this message translates to:
  /// **'Close wallet search'**
  String get segCloseWalletSearchTooltip;

  /// No description provided for @segSavedAllocated.
  ///
  /// In en, this message translates to:
  /// **'Saved Allocated'**
  String get segSavedAllocated;

  /// No description provided for @segFailedDeleteWallet.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete wallet.'**
  String get segFailedDeleteWallet;

  /// No description provided for @segTargetAccomplishmentUpper.
  ///
  /// In en, this message translates to:
  /// **'TARGET ACCOMPLISHMENT'**
  String get segTargetAccomplishmentUpper;

  /// No description provided for @segWalletsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} Wallets'**
  String segWalletsCount(int count);

  /// No description provided for @segErrValidTargetAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid target amount > ₹0.'**
  String get segErrValidTargetAmount;

  /// No description provided for @segFundsAddedTo.
  ///
  /// In en, this message translates to:
  /// **'Funds added to {name}.'**
  String segFundsAddedTo(String name);

  /// No description provided for @segClaimedFromSuccess.
  ///
  /// In en, this message translates to:
  /// **'Claimed {amount} from {name}.'**
  String segClaimedFromSuccess(String name, String amount);

  /// No description provided for @segSetupTargetWallet.
  ///
  /// In en, this message translates to:
  /// **'Setup Target Wallet'**
  String get segSetupTargetWallet;

  /// No description provided for @segNoAllocatedFunds.
  ///
  /// In en, this message translates to:
  /// **'No allocated funds to claim.'**
  String get segNoAllocatedFunds;

  /// No description provided for @segLocked.
  ///
  /// In en, this message translates to:
  /// **'Locked'**
  String get segLocked;

  /// No description provided for @segClaimGoalConfirm.
  ///
  /// In en, this message translates to:
  /// **'Claim {amount} from \"{name}\" back to your standard balance?'**
  String segClaimGoalConfirm(String name, String amount);

  /// No description provided for @segClaimGoalTitle.
  ///
  /// In en, this message translates to:
  /// **'Claim Goal Funds?'**
  String get segClaimGoalTitle;

  /// No description provided for @segAllocationLedger.
  ///
  /// In en, this message translates to:
  /// **'Allocation Ledger'**
  String get segAllocationLedger;

  /// No description provided for @segFailedUpdateWallet.
  ///
  /// In en, this message translates to:
  /// **'Failed to update wallet.'**
  String get segFailedUpdateWallet;

  /// No description provided for @segTargetDateMet.
  ///
  /// In en, this message translates to:
  /// **'Target Date: {date} · Target Met'**
  String segTargetDateMet(String date);

  /// No description provided for @segActivateIsolatedContainer.
  ///
  /// In en, this message translates to:
  /// **'Activate Isolated Container'**
  String get segActivateIsolatedContainer;

  /// No description provided for @segEditWallet.
  ///
  /// In en, this message translates to:
  /// **'Edit Wallet'**
  String get segEditWallet;

  /// No description provided for @segAddCash.
  ///
  /// In en, this message translates to:
  /// **'Add Cash'**
  String get segAddCash;

  /// No description provided for @segTargetWalletsActive.
  ///
  /// In en, this message translates to:
  /// **'Target Wallets Active'**
  String get segTargetWalletsActive;

  /// No description provided for @segWalletDeleted.
  ///
  /// In en, this message translates to:
  /// **'Wallet \'{name}\' deleted.'**
  String segWalletDeleted(String name);

  /// No description provided for @segUnableLoadHistory.
  ///
  /// In en, this message translates to:
  /// **'Unable to load allocation history.'**
  String get segUnableLoadHistory;

  /// No description provided for @segTargetCapAmountUpper.
  ///
  /// In en, this message translates to:
  /// **'TARGET CAP AMOUNT (INR)'**
  String get segTargetCapAmountUpper;

  /// No description provided for @segTargetDateDueToday.
  ///
  /// In en, this message translates to:
  /// **'Target Date: {date} · Due today'**
  String segTargetDateDueToday(String date);

  /// No description provided for @segGoalCompletionTarget.
  ///
  /// In en, this message translates to:
  /// **'Goal Completion Target'**
  String get segGoalCompletionTarget;

  /// No description provided for @segTransferredFromStandard.
  ///
  /// In en, this message translates to:
  /// **'Money is transferred from standard balances.'**
  String get segTransferredFromStandard;

  /// No description provided for @segTreasuryActiveUpper.
  ///
  /// In en, this message translates to:
  /// **'TREASURY ACTIVE'**
  String get segTreasuryActiveUpper;

  /// No description provided for @segExecutePush.
  ///
  /// In en, this message translates to:
  /// **'Execute Push'**
  String get segExecutePush;

  /// No description provided for @segTargetDateExpiryUpper.
  ///
  /// In en, this message translates to:
  /// **'TARGET DATE (EXPIRY DATE)'**
  String get segTargetDateExpiryUpper;

  /// No description provided for @segRecorded.
  ///
  /// In en, this message translates to:
  /// **'Recorded'**
  String get segRecorded;

  /// No description provided for @segTitle.
  ///
  /// In en, this message translates to:
  /// **'Segregation Wallets'**
  String get segTitle;

  /// No description provided for @segEditGoalWallet.
  ///
  /// In en, this message translates to:
  /// **'Edit Goal Wallet'**
  String get segEditGoalWallet;

  /// No description provided for @segErrEnterWalletName.
  ///
  /// In en, this message translates to:
  /// **'Enter a wallet name.'**
  String get segErrEnterWalletName;

  /// No description provided for @segTotalIsolatedFunds.
  ///
  /// In en, this message translates to:
  /// **'Total Isolated Funds'**
  String get segTotalIsolatedFunds;

  /// No description provided for @segBadgeTargetMetUpper.
  ///
  /// In en, this message translates to:
  /// **'🎯 TARGET MET'**
  String get segBadgeTargetMetUpper;

  /// No description provided for @segBadgeGrowingUpper.
  ///
  /// In en, this message translates to:
  /// **'🌱 GROWING'**
  String get segBadgeGrowingUpper;

  /// No description provided for @segNoAllocationsYet.
  ///
  /// In en, this message translates to:
  /// **'No allocations recorded yet.'**
  String get segNoAllocationsYet;

  /// No description provided for @segSavedProgress.
  ///
  /// In en, this message translates to:
  /// **'Saved: {saved} / {target}'**
  String segSavedProgress(String saved, String target);

  /// No description provided for @segTotalIsolated.
  ///
  /// In en, this message translates to:
  /// **'Total Isolated'**
  String get segTotalIsolated;

  /// No description provided for @segClaimGoalBtn.
  ///
  /// In en, this message translates to:
  /// **'Claim Goal!'**
  String get segClaimGoalBtn;

  /// No description provided for @segErrValidAmountPositive.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid amount > ₹0'**
  String get segErrValidAmountPositive;

  /// No description provided for @segDeleteWalletTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete goal wallet?'**
  String get segDeleteWalletTitle;

  /// No description provided for @segTargetingWalletUpper.
  ///
  /// In en, this message translates to:
  /// **'TARGETING WALLET'**
  String get segTargetingWalletUpper;

  /// No description provided for @segSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Create target-based wallets to isolate and secure funds for specific business needs.'**
  String get segSubtitle;

  /// No description provided for @segHintBriefRationale.
  ///
  /// In en, this message translates to:
  /// **'Brief rationale for this segregation...'**
  String get segHintBriefRationale;

  /// No description provided for @segPurposeItemNameUpper.
  ///
  /// In en, this message translates to:
  /// **'PURPOSE / ITEM NAME'**
  String get segPurposeItemNameUpper;

  /// No description provided for @segTargetAccomplishment.
  ///
  /// In en, this message translates to:
  /// **'Target Accomplishment'**
  String get segTargetAccomplishment;

  /// No description provided for @segAllocationValueUpper.
  ///
  /// In en, this message translates to:
  /// **'ALLOCATION VALUE (INR)'**
  String get segAllocationValueUpper;

  /// No description provided for @segSearchWalletsHint.
  ///
  /// In en, this message translates to:
  /// **'Search purpose wallets'**
  String get segSearchWalletsHint;

  /// No description provided for @segHintPurposeItem.
  ///
  /// In en, this message translates to:
  /// **'e.g. Office Printer, Future Stock, Buy a Pen'**
  String get segHintPurposeItem;

  /// No description provided for @segTargetWalletsActiveUpper.
  ///
  /// In en, this message translates to:
  /// **'TARGET WALLETS ACTIVE'**
  String get segTargetWalletsActiveUpper;

  /// No description provided for @segErrCreateWallet.
  ///
  /// In en, this message translates to:
  /// **'Unable to create the wallet. Please try again.'**
  String get segErrCreateWallet;

  /// No description provided for @segFilterAllContainers.
  ///
  /// In en, this message translates to:
  /// **'All Containers'**
  String get segFilterAllContainers;

  /// No description provided for @segTargetDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Target Date: {date}'**
  String segTargetDateLabel(String date);

  /// No description provided for @segDeleteWalletConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{name}\"? This action cannot be undone.'**
  String segDeleteWalletConfirm(String name);

  /// No description provided for @segErrValidPositiveAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid positive amount.'**
  String get segErrValidPositiveAmount;

  /// No description provided for @segSearchWalletsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Search wallets'**
  String get segSearchWalletsTooltip;

  /// No description provided for @segEngineBannerUpper.
  ///
  /// In en, this message translates to:
  /// **'PURPOSE WALLETS & RESERVES'**
  String get segEngineBannerUpper;

  /// No description provided for @segFilterClaimed.
  ///
  /// In en, this message translates to:
  /// **'Claimed'**
  String get segFilterClaimed;

  /// No description provided for @segChooseTargetDateTooltip.
  ///
  /// In en, this message translates to:
  /// **'Choose target date'**
  String get segChooseTargetDateTooltip;

  /// No description provided for @segTotalIsolatedFundsUpper.
  ///
  /// In en, this message translates to:
  /// **'TOTAL ISOLATED FUNDS'**
  String get segTotalIsolatedFundsUpper;

  /// No description provided for @segSelectedWalletUpper.
  ///
  /// In en, this message translates to:
  /// **'SELECTED WALLET'**
  String get segSelectedWalletUpper;

  /// No description provided for @segNoWalletsMatchFilter.
  ///
  /// In en, this message translates to:
  /// **'No segregated wallets match this filter.'**
  String get segNoWalletsMatchFilter;

  /// No description provided for @segTargetCeiling.
  ///
  /// In en, this message translates to:
  /// **'Target Ceiling'**
  String get segTargetCeiling;

  /// No description provided for @segProcessing.
  ///
  /// In en, this message translates to:
  /// **'Processing...'**
  String get segProcessing;

  /// No description provided for @segDescriptiveNotesUpper.
  ///
  /// In en, this message translates to:
  /// **'DESCRIPTIVE NOTES'**
  String get segDescriptiveNotesUpper;

  /// No description provided for @segTargetDateDaysRemaining.
  ///
  /// In en, this message translates to:
  /// **'Target Date: {date} · {days} days remaining'**
  String segTargetDateDaysRemaining(String date, int days);

  /// No description provided for @segClaimGoalFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to claim goal. Please try again.'**
  String get segClaimGoalFailed;

  /// No description provided for @segTransactionFailed.
  ///
  /// In en, this message translates to:
  /// **'Transaction failed. Please try again.'**
  String get segTransactionFailed;

  /// No description provided for @segFundSegregationTitle.
  ///
  /// In en, this message translates to:
  /// **'Fund Segregation'**
  String get segFundSegregationTitle;

  /// No description provided for @segBadgeClaimedUpper.
  ///
  /// In en, this message translates to:
  /// **'CLAIMED'**
  String get segBadgeClaimedUpper;

  /// No description provided for @segWalletNameUpper.
  ///
  /// In en, this message translates to:
  /// **'WALLET NAME'**
  String get segWalletNameUpper;

  /// No description provided for @segWalletDetailsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Wallet Details'**
  String get segWalletDetailsTooltip;

  /// No description provided for @segGoalCompletionTargetUpper.
  ///
  /// In en, this message translates to:
  /// **'GOAL COMPLETION TARGET'**
  String get segGoalCompletionTargetUpper;

  /// No description provided for @segErrChooseTargetDate.
  ///
  /// In en, this message translates to:
  /// **'Choose a target date.'**
  String get segErrChooseTargetDate;

  /// No description provided for @segAllocationHistoryUpper.
  ///
  /// In en, this message translates to:
  /// **'ALLOCATION HISTORY'**
  String get segAllocationHistoryUpper;

  /// No description provided for @splitPermViewDesc.
  ///
  /// In en, this message translates to:
  /// **'Can view expenses & balances'**
  String get splitPermViewDesc;

  /// No description provided for @splitParticipantsCountUpper.
  ///
  /// In en, this message translates to:
  /// **'PARTICIPANTS ({count})'**
  String splitParticipantsCountUpper(int count);

  /// No description provided for @splitDesignatedPermissionUpper.
  ///
  /// In en, this message translates to:
  /// **'DESIGNATED ACCESS PERMISSION'**
  String get splitDesignatedPermissionUpper;

  /// No description provided for @splitPairSaved.
  ///
  /// In en, this message translates to:
  /// **'Pair / Combine saved.'**
  String get splitPairSaved;

  /// No description provided for @splitCreateTicketTitle.
  ///
  /// In en, this message translates to:
  /// **'Create Split Ticket'**
  String get splitCreateTicketTitle;

  /// No description provided for @splitSettledAmount.
  ///
  /// In en, this message translates to:
  /// **'Settled: {amount}'**
  String splitSettledAmount(String amount);

  /// No description provided for @splitSortRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get splitSortRecent;

  /// No description provided for @splitEditSplitTicket.
  ///
  /// In en, this message translates to:
  /// **'Edit Split Ticket'**
  String get splitEditSplitTicket;

  /// No description provided for @splitUnpinTicket.
  ///
  /// In en, this message translates to:
  /// **'Unpin Ticket'**
  String get splitUnpinTicket;

  /// No description provided for @splitErrUpdateTicket.
  ///
  /// In en, this message translates to:
  /// **'Failed to update ticket.'**
  String get splitErrUpdateTicket;

  /// No description provided for @splitRemovedFromTicket.
  ///
  /// In en, this message translates to:
  /// **'Removed {name} from ticket.'**
  String splitRemovedFromTicket(String name);

  /// No description provided for @splitSettlementsCountUpper.
  ///
  /// In en, this message translates to:
  /// **'SETTLEMENTS ({count})'**
  String splitSettlementsCountUpper(int count);

  /// No description provided for @splitSupportsFormats.
  ///
  /// In en, this message translates to:
  /// **'Supports PNG, JPG, WEBP, or PDF (up to 20MB)'**
  String get splitSupportsFormats;

  /// No description provided for @splitDescriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get splitDescriptionLabel;

  /// No description provided for @splitCustomSettlementTitle.
  ///
  /// In en, this message translates to:
  /// **'Custom Expense Settlement'**
  String get splitCustomSettlementTitle;

  /// No description provided for @splitPaymentHandlerRequired.
  ///
  /// In en, this message translates to:
  /// **'Payment Handler (Handles combined payments) *'**
  String get splitPaymentHandlerRequired;

  /// No description provided for @splitJoinedTitle.
  ///
  /// In en, this message translates to:
  /// **'Joined \"{title}\".'**
  String splitJoinedTitle(String title);

  /// No description provided for @splitPendingCount.
  ///
  /// In en, this message translates to:
  /// **'Pending ({count})'**
  String splitPendingCount(int count);

  /// No description provided for @splitWhoPaid.
  ///
  /// In en, this message translates to:
  /// **'Who Paid?'**
  String get splitWhoPaid;

  /// No description provided for @splitSettlementFlowUpper.
  ///
  /// In en, this message translates to:
  /// **'SETTLEMENT FLOW'**
  String get splitSettlementFlowUpper;

  /// No description provided for @splitSelectExpensePaidByUpper.
  ///
  /// In en, this message translates to:
  /// **'SELECT EXPENSE PAID BY {name}'**
  String splitSelectExpensePaidByUpper(String name);

  /// No description provided for @splitTotalSpentUpper.
  ///
  /// In en, this message translates to:
  /// **'TOTAL SPENT'**
  String get splitTotalSpentUpper;

  /// No description provided for @splitDeleteTicket.
  ///
  /// In en, this message translates to:
  /// **'Delete Ticket'**
  String get splitDeleteTicket;

  /// No description provided for @splitSearchGroupsHint.
  ///
  /// In en, this message translates to:
  /// **'Search {count} groups, tickets...'**
  String splitSearchGroupsHint(int count);

  /// No description provided for @splitHintParticipantKarthik.
  ///
  /// In en, this message translates to:
  /// **'Participant Name (e.g. Karthik)'**
  String get splitHintParticipantKarthik;

  /// No description provided for @splitIndividualBalancesUpper.
  ///
  /// In en, this message translates to:
  /// **'INDIVIDUAL BALANCES'**
  String get splitIndividualBalancesUpper;

  /// No description provided for @splitErrValidBnxEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid @bnxmail.com email address.'**
  String get splitErrValidBnxEmail;

  /// No description provided for @splitErrPasswordMin4.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 4 characters.'**
  String get splitErrPasswordMin4;

  /// No description provided for @splitBackToAllTickets.
  ///
  /// In en, this message translates to:
  /// **'Back to all tickets'**
  String get splitBackToAllTickets;

  /// No description provided for @splitSortAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get splitSortAmount;

  /// No description provided for @splitInviteShort.
  ///
  /// In en, this message translates to:
  /// **'+ Invite'**
  String get splitInviteShort;

  /// No description provided for @splitFilterSortGroups.
  ///
  /// In en, this message translates to:
  /// **'Filter & Sort Groups'**
  String get splitFilterSortGroups;

  /// No description provided for @splitSettlementBadge.
  ///
  /// In en, this message translates to:
  /// **'Settlement'**
  String get splitSettlementBadge;

  /// No description provided for @splitSearchTicketsHint.
  ///
  /// In en, this message translates to:
  /// **'Search split tickets...'**
  String get splitSearchTicketsHint;

  /// No description provided for @splitSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Divide collaborative bills, track expenses, and simplify balances with team members.'**
  String get splitSubtitle;

  /// No description provided for @splitErrSelectHandler.
  ///
  /// In en, this message translates to:
  /// **'Select a payment handler.'**
  String get splitErrSelectHandler;

  /// No description provided for @splitLoggedExpensesUpper.
  ///
  /// In en, this message translates to:
  /// **'LOGGED EXPENSES'**
  String get splitLoggedExpensesUpper;

  /// No description provided for @splitRecordedSettlementOf.
  ///
  /// In en, this message translates to:
  /// **'Recorded settlement of {amount}.'**
  String splitRecordedSettlementOf(String amount);

  /// No description provided for @splitSharesAllocationsUpper.
  ///
  /// In en, this message translates to:
  /// **'SHARES ALLOCATIONS'**
  String get splitSharesAllocationsUpper;

  /// No description provided for @splitCreatorAdmin.
  ///
  /// In en, this message translates to:
  /// **'Creator & Admin'**
  String get splitCreatorAdmin;

  /// No description provided for @splitHintFamilyCouple.
  ///
  /// In en, this message translates to:
  /// **'e.g. Family, Couple, Roommates'**
  String get splitHintFamilyCouple;

  /// No description provided for @splitPairCombineNameOptional.
  ///
  /// In en, this message translates to:
  /// **'Pair / Combine Name (Optional)'**
  String get splitPairCombineNameOptional;

  /// No description provided for @splitTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'{type} Split'**
  String splitTypeLabel(String type);

  /// No description provided for @splitMembersCount.
  ///
  /// In en, this message translates to:
  /// **'{count} Members'**
  String splitMembersCount(int count);

  /// No description provided for @splitSortName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get splitSortName;

  /// No description provided for @splitErrPasswordsMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match.'**
  String get splitErrPasswordsMismatch;

  /// No description provided for @splitTicketCreated.
  ///
  /// In en, this message translates to:
  /// **'Split ticket \'{title}\' created.'**
  String splitTicketCreated(String title);

  /// No description provided for @splitPinnedCount.
  ///
  /// In en, this message translates to:
  /// **'Pinned ({count})'**
  String splitPinnedCount(int count);

  /// No description provided for @splitChargedPaidLine.
  ///
  /// In en, this message translates to:
  /// **'Charged {charged}, Paid {paid}'**
  String splitChargedPaidLine(String charged, String paid);

  /// No description provided for @splitSavePairCombine.
  ///
  /// In en, this message translates to:
  /// **'Save Pair / Combine'**
  String get splitSavePairCombine;

  /// No description provided for @splitTicketTitleHint.
  ///
  /// In en, this message translates to:
  /// **'Ticket title'**
  String get splitTicketTitleHint;

  /// No description provided for @splitNoActiveTicketsDesc.
  ///
  /// In en, this message translates to:
  /// **'Create a new split ticket to begin tracking collaborative expenses with your co-workers.'**
  String get splitNoActiveTicketsDesc;

  /// No description provided for @splitFillShareAmount.
  ///
  /// In en, this message translates to:
  /// **'Fill Share Amount'**
  String get splitFillShareAmount;

  /// No description provided for @splitErrSelect2Members.
  ///
  /// In en, this message translates to:
  /// **'Select 2 or more members to combine.'**
  String get splitErrSelect2Members;

  /// No description provided for @splitSettlementRemoved.
  ///
  /// In en, this message translates to:
  /// **'Settlement removed.'**
  String get splitSettlementRemoved;

  /// No description provided for @splitMakeAdmin.
  ///
  /// In en, this message translates to:
  /// **'Make Admin'**
  String get splitMakeAdmin;

  /// No description provided for @splitInviteMemberTitle.
  ///
  /// In en, this message translates to:
  /// **'Invite Member to Split'**
  String get splitInviteMemberTitle;

  /// No description provided for @splitHintRahulSharma.
  ///
  /// In en, this message translates to:
  /// **'e.g. Rahul Sharma'**
  String get splitHintRahulSharma;

  /// No description provided for @splitCopyStatementSummary.
  ///
  /// In en, this message translates to:
  /// **'Copy Statement Summary'**
  String get splitCopyStatementSummary;

  /// No description provided for @splitExpenseAdded.
  ///
  /// In en, this message translates to:
  /// **'Expense added.'**
  String get splitExpenseAdded;

  /// No description provided for @splitExpenseRemoved.
  ///
  /// In en, this message translates to:
  /// **'Expense removed.'**
  String get splitExpenseRemoved;

  /// No description provided for @splitNoExpensesRecordedYet.
  ///
  /// In en, this message translates to:
  /// **'No expenses recorded yet'**
  String get splitNoExpensesRecordedYet;

  /// No description provided for @splitCurrencyGroupUpper.
  ///
  /// In en, this message translates to:
  /// **'{currency} GROUP'**
  String splitCurrencyGroupUpper(String currency);

  /// No description provided for @splitHintMin4Chars.
  ///
  /// In en, this message translates to:
  /// **'Enter at least 4 characters'**
  String get splitHintMin4Chars;

  /// No description provided for @splitPinToTop.
  ///
  /// In en, this message translates to:
  /// **'Pin to top'**
  String get splitPinToTop;

  /// No description provided for @splitAllAllocationsMatch.
  ///
  /// In en, this message translates to:
  /// **'All allocations match total perfectly!'**
  String get splitAllAllocationsMatch;

  /// No description provided for @splitTicketTitleUpper.
  ///
  /// In en, this message translates to:
  /// **'TICKET TITLE'**
  String get splitTicketTitleUpper;

  /// No description provided for @splitSelectAccountBody.
  ///
  /// In en, this message translates to:
  /// **'Choose an active account in the top bar to load and manage split expenses.'**
  String get splitSelectAccountBody;

  /// No description provided for @splitNoExpensesDesc.
  ///
  /// In en, this message translates to:
  /// **'Click \"+ Add Expense\" to record dinners, travel costs, or team bills in this split ticket.'**
  String get splitNoExpensesDesc;

  /// No description provided for @splitSettle.
  ///
  /// In en, this message translates to:
  /// **'Settle'**
  String get splitSettle;

  /// No description provided for @splitErrEnterTicketTitle.
  ///
  /// In en, this message translates to:
  /// **'Please enter a ticket title.'**
  String get splitErrEnterTicketTitle;

  /// No description provided for @splitNormalDownload.
  ///
  /// In en, this message translates to:
  /// **'Normal Download'**
  String get splitNormalDownload;

  /// No description provided for @splitMemberNameOptionalUpper.
  ///
  /// In en, this message translates to:
  /// **'MEMBER NAME (OPTIONAL)'**
  String get splitMemberNameOptionalUpper;

  /// No description provided for @splitPermEditDesc.
  ///
  /// In en, this message translates to:
  /// **'Can record & add expenses'**
  String get splitPermEditDesc;

  /// No description provided for @splitPreparing.
  ///
  /// In en, this message translates to:
  /// **'Preparing...'**
  String get splitPreparing;

  /// No description provided for @splitShareWhatsApp.
  ///
  /// In en, this message translates to:
  /// **'Share via WhatsApp'**
  String get splitShareWhatsApp;

  /// No description provided for @splitErrFailedAddExpense.
  ///
  /// In en, this message translates to:
  /// **'Failed to add expense.'**
  String get splitErrFailedAddExpense;

  /// No description provided for @splitHintGoaTrip.
  ///
  /// In en, this message translates to:
  /// **'e.g. Goa Trip, Office lunch split'**
  String get splitHintGoaTrip;

  /// No description provided for @splitFailedLoadTickets.
  ///
  /// In en, this message translates to:
  /// **'Failed to load split tickets.'**
  String get splitFailedLoadTickets;

  /// No description provided for @splitPairCombineMembersTitle.
  ///
  /// In en, this message translates to:
  /// **'Pair / Combine Members'**
  String get splitPairCombineMembersTitle;

  /// No description provided for @splitCappedAtDebt.
  ///
  /// In en, this message translates to:
  /// **'Capped at debtor\'s net outstanding debt ({debt})'**
  String splitCappedAtDebt(String debt);

  /// No description provided for @splitMemberPermsUpdated.
  ///
  /// In en, this message translates to:
  /// **'Member permissions updated.'**
  String get splitMemberPermsUpdated;

  /// No description provided for @splitFilterSortTooltip.
  ///
  /// In en, this message translates to:
  /// **'Filter & Sort'**
  String get splitFilterSortTooltip;

  /// No description provided for @splitEditExpenseTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Expense'**
  String get splitEditExpenseTitle;

  /// No description provided for @splitHintDinnerUber.
  ///
  /// In en, this message translates to:
  /// **'e.g. Dinner, Uber, Flight ticket'**
  String get splitHintDinnerUber;

  /// No description provided for @splitNoSettlementsYet.
  ///
  /// In en, this message translates to:
  /// **'No settlements recorded yet'**
  String get splitNoSettlementsYet;

  /// No description provided for @splitAcceptAndJoin.
  ///
  /// In en, this message translates to:
  /// **'Accept & Join'**
  String get splitAcceptAndJoin;

  /// No description provided for @splitExpenseUpdated.
  ///
  /// In en, this message translates to:
  /// **'Expense updated.'**
  String get splitExpenseUpdated;

  /// No description provided for @splitActiveParenCount.
  ///
  /// In en, this message translates to:
  /// **'Active ({count})'**
  String splitActiveParenCount(int count);

  /// No description provided for @splitNoActiveTickets.
  ///
  /// In en, this message translates to:
  /// **'No Active Split Tickets'**
  String get splitNoActiveTickets;

  /// No description provided for @splitErrEnterValidAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid amount.'**
  String get splitErrEnterValidAmount;

  /// No description provided for @splitNewTicket.
  ///
  /// In en, this message translates to:
  /// **'New Split Ticket'**
  String get splitNewTicket;

  /// No description provided for @splitShareAllocationsUpper.
  ///
  /// In en, this message translates to:
  /// **'SHARE ALLOCATIONS'**
  String get splitShareAllocationsUpper;

  /// No description provided for @splitJoined.
  ///
  /// In en, this message translates to:
  /// **'Joined'**
  String get splitJoined;

  /// No description provided for @splitPasswordProtectedSub.
  ///
  /// In en, this message translates to:
  /// **'Encrypt locally in your browser. Requires this password to open.'**
  String get splitPasswordProtectedSub;

  /// No description provided for @splitSortedByPrefix.
  ///
  /// In en, this message translates to:
  /// **'Sorted by: '**
  String get splitSortedByPrefix;

  /// No description provided for @splitTitle.
  ///
  /// In en, this message translates to:
  /// **'Splitwise & Collect'**
  String get splitTitle;

  /// No description provided for @splitInvitationResentTo.
  ///
  /// In en, this message translates to:
  /// **'Invitation resent to {email}.'**
  String splitInvitationResentTo(String email);

  /// No description provided for @splitPairCombineDesc.
  ///
  /// In en, this message translates to:
  /// **'One person handles payments for 2+ members; final split divides equally among them.'**
  String get splitPairCombineDesc;

  /// No description provided for @splitTicketDeleted.
  ///
  /// In en, this message translates to:
  /// **'Ticket deleted.'**
  String get splitTicketDeleted;

  /// No description provided for @splitTicketUpdated.
  ///
  /// In en, this message translates to:
  /// **'Ticket updated.'**
  String get splitTicketUpdated;

  /// No description provided for @splitPaidBy.
  ///
  /// In en, this message translates to:
  /// **'Paid by {name}'**
  String splitPaidBy(String name);

  /// No description provided for @splitFilterExpensesHint.
  ///
  /// In en, this message translates to:
  /// **'Filter expenses...'**
  String get splitFilterExpensesHint;

  /// No description provided for @splitViewOnly.
  ///
  /// In en, this message translates to:
  /// **'View Only'**
  String get splitViewOnly;

  /// No description provided for @splitSendInvitation.
  ///
  /// In en, this message translates to:
  /// **'Send Invitation'**
  String get splitSendInvitation;

  /// No description provided for @splitErrExceedsDebt.
  ///
  /// In en, this message translates to:
  /// **'Amount cannot exceed outstanding debt ({debt}).'**
  String splitErrExceedsDebt(String debt);

  /// No description provided for @splitMemberShareUpper.
  ///
  /// In en, this message translates to:
  /// **'MEMBER SHARE'**
  String get splitMemberShareUpper;

  /// No description provided for @splitErrUpdateExpense.
  ///
  /// In en, this message translates to:
  /// **'Could not update expense.'**
  String get splitErrUpdateExpense;

  /// No description provided for @splitAcceptedInviteFor.
  ///
  /// In en, this message translates to:
  /// **'Accepted invite for {name}.'**
  String splitAcceptedInviteFor(String name);

  /// No description provided for @splitErrRecordSettlement.
  ///
  /// In en, this message translates to:
  /// **'Could not record settlement. Please try again.'**
  String get splitErrRecordSettlement;

  /// No description provided for @splitDeclinedCount.
  ///
  /// In en, this message translates to:
  /// **'Declined ({count})'**
  String splitDeclinedCount(int count);

  /// No description provided for @splitRecordExpenseTitle.
  ///
  /// In en, this message translates to:
  /// **'Record Expense'**
  String get splitRecordExpenseTitle;

  /// No description provided for @splitEquallyBtn.
  ///
  /// In en, this message translates to:
  /// **'Split Equally'**
  String get splitEquallyBtn;

  /// No description provided for @splitAcceptOnBehalf.
  ///
  /// In en, this message translates to:
  /// **'Accept on Behalf'**
  String get splitAcceptOnBehalf;

  /// No description provided for @splitAddExpenseBtn.
  ///
  /// In en, this message translates to:
  /// **'Add Expense'**
  String get splitAddExpenseBtn;

  /// No description provided for @splitNormalDownloadSub.
  ///
  /// In en, this message translates to:
  /// **'Download the original document.'**
  String get splitNormalDownloadSub;

  /// No description provided for @splitStrictlyBnxmail.
  ///
  /// In en, this message translates to:
  /// **'Strictly @bnxmail.com'**
  String get splitStrictlyBnxmail;

  /// No description provided for @splitHintParticipantJohn.
  ///
  /// In en, this message translates to:
  /// **'Participant Name (e.g. John Doe)'**
  String get splitHintParticipantJohn;

  /// No description provided for @splitErrSelectWhoPaid.
  ///
  /// In en, this message translates to:
  /// **'Select who paid.'**
  String get splitErrSelectWhoPaid;

  /// No description provided for @splitDeclinedTitle.
  ///
  /// In en, this message translates to:
  /// **'Declined \"{title}\".'**
  String splitDeclinedTitle(String title);

  /// No description provided for @splitRecordSettlement.
  ///
  /// In en, this message translates to:
  /// **'Record Settlement'**
  String get splitRecordSettlement;

  /// No description provided for @splitMemberEmailUpper.
  ///
  /// In en, this message translates to:
  /// **'MEMBER EMAIL ADDRESS (@BNXMAIL.COM STRICTLY REQUIRED)'**
  String get splitMemberEmailUpper;

  /// No description provided for @splitErrValidAmountGtZero.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid amount > ₹0.'**
  String get splitErrValidAmountGtZero;

  /// No description provided for @splitCustomizeSharesBtn.
  ///
  /// In en, this message translates to:
  /// **'Customize Shares'**
  String get splitCustomizeSharesBtn;

  /// No description provided for @splitSimplifiedDebtsUpper.
  ///
  /// In en, this message translates to:
  /// **'SIMPLIFIED DEBTS'**
  String get splitSimplifiedDebtsUpper;

  /// No description provided for @splitSetPasswordUpper.
  ///
  /// In en, this message translates to:
  /// **'SET PASSWORD *'**
  String get splitSetPasswordUpper;

  /// No description provided for @splitOnlyBnxAllowed.
  ///
  /// In en, this message translates to:
  /// **'Only @bnxmail.com email addresses are allowed.'**
  String get splitOnlyBnxAllowed;

  /// No description provided for @splitSettledCount.
  ///
  /// In en, this message translates to:
  /// **'Settled ({count})'**
  String splitSettledCount(int count);

  /// No description provided for @splitAmountInrLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount (₹)'**
  String get splitAmountInrLabel;

  /// No description provided for @splitGroupCurrencyUpper.
  ///
  /// In en, this message translates to:
  /// **'GROUP CURRENCY'**
  String get splitGroupCurrencyUpper;

  /// No description provided for @splitErrDownloadPdf.
  ///
  /// In en, this message translates to:
  /// **'Failed to download PDF.'**
  String get splitErrDownloadPdf;

  /// No description provided for @splitConfirmPasswordUpper.
  ///
  /// In en, this message translates to:
  /// **'CONFIRM PASSWORD *'**
  String get splitConfirmPasswordUpper;

  /// No description provided for @splitInviteMemberBtn.
  ///
  /// In en, this message translates to:
  /// **'+ Invite Member'**
  String get splitInviteMemberBtn;

  /// No description provided for @splitPairCombine.
  ///
  /// In en, this message translates to:
  /// **'Pair / Combine'**
  String get splitPairCombine;

  /// No description provided for @splitResendInvite.
  ///
  /// In en, this message translates to:
  /// **'Resend Invite'**
  String get splitResendInvite;

  /// No description provided for @splitTotalWithDate.
  ///
  /// In en, this message translates to:
  /// **'Total: {amount} • {date}'**
  String splitTotalWithDate(String amount, Object date);

  /// No description provided for @splitErrEnterBothNameEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter both participant name and @bnxmail.com email.'**
  String get splitErrEnterBothNameEmail;

  /// No description provided for @splitAllSettledForExpense.
  ///
  /// In en, this message translates to:
  /// **'All balances settled for this expense'**
  String get splitAllSettledForExpense;

  /// No description provided for @splitErrSettlementPositive.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid settlement amount > ₹0.'**
  String get splitErrSettlementPositive;

  /// No description provided for @splitSelectMembersFirst.
  ///
  /// In en, this message translates to:
  /// **'Select members first'**
  String get splitSelectMembersFirst;

  /// No description provided for @splitErrEnterDesc.
  ///
  /// In en, this message translates to:
  /// **'Enter a description.'**
  String get splitErrEnterDesc;

  /// No description provided for @splitMembersBalancesCount.
  ///
  /// In en, this message translates to:
  /// **'Members & Balances ({count})'**
  String splitMembersBalancesCount(int count);

  /// No description provided for @splitRequestRole.
  ///
  /// In en, this message translates to:
  /// **'Split Request: {role}'**
  String splitRequestRole(String role);

  /// No description provided for @splitSecureDownload.
  ///
  /// In en, this message translates to:
  /// **'Secure Download'**
  String get splitSecureDownload;

  /// No description provided for @splitShareStatement.
  ///
  /// In en, this message translates to:
  /// **'Share Statement'**
  String get splitShareStatement;

  /// No description provided for @splitCustomSettlementSub.
  ///
  /// In en, this message translates to:
  /// **'Settle debt linked to a specific purchase'**
  String get splitCustomSettlementSub;

  /// No description provided for @splitOptionalDetails.
  ///
  /// In en, this message translates to:
  /// **'Optional details'**
  String get splitOptionalDetails;

  /// No description provided for @splitMemberSingular.
  ///
  /// In en, this message translates to:
  /// **'member'**
  String get splitMemberSingular;

  /// No description provided for @splitSelect2MoreMembers.
  ///
  /// In en, this message translates to:
  /// **'Select 2 or more members to combine *'**
  String get splitSelect2MoreMembers;

  /// No description provided for @splitAllBalancesSimplified.
  ///
  /// In en, this message translates to:
  /// **'All balances simplified for {count} expenses'**
  String splitAllBalancesSimplified(int count);

  /// No description provided for @splitPermAdminDesc.
  ///
  /// In en, this message translates to:
  /// **'Full admin access & controls'**
  String get splitPermAdminDesc;

  /// No description provided for @splitSplittingProtocol.
  ///
  /// In en, this message translates to:
  /// **'Splitting Protocol'**
  String get splitSplittingProtocol;

  /// No description provided for @splitRemainingToAllocate.
  ///
  /// In en, this message translates to:
  /// **'Remaining to allocate: ₹{amount}'**
  String splitRemainingToAllocate(String amount);

  /// No description provided for @splitShareEmail.
  ///
  /// In en, this message translates to:
  /// **'Share via Email'**
  String get splitShareEmail;

  /// No description provided for @splitOwnerAdmin.
  ///
  /// In en, this message translates to:
  /// **'Owner & Admin'**
  String get splitOwnerAdmin;

  /// No description provided for @splitAddParticipantFirst.
  ///
  /// In en, this message translates to:
  /// **'Add a participant to this ticket before recording an expense.'**
  String get splitAddParticipantFirst;

  /// No description provided for @splitErrEnterExpenseDesc.
  ///
  /// In en, this message translates to:
  /// **'Enter an expense description.'**
  String get splitErrEnterExpenseDesc;

  /// No description provided for @splitPasswordProtectedDownload.
  ///
  /// In en, this message translates to:
  /// **'Password Protected Download'**
  String get splitPasswordProtectedDownload;

  /// No description provided for @splitStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get splitStatus;

  /// No description provided for @splitTotalGroupOutlayUpper.
  ///
  /// In en, this message translates to:
  /// **'TOTAL GROUP OUTLAY'**
  String get splitTotalGroupOutlayUpper;

  /// No description provided for @splitErrCreateTicket.
  ///
  /// In en, this message translates to:
  /// **'Failed to create split ticket. Please try again.'**
  String get splitErrCreateTicket;

  /// No description provided for @splitLogExpense.
  ///
  /// In en, this message translates to:
  /// **'Log Expense'**
  String get splitLogExpense;

  /// No description provided for @splitSettlementRecorded.
  ///
  /// In en, this message translates to:
  /// **'Settlement recorded.'**
  String get splitSettlementRecorded;

  /// No description provided for @splitStatementCopied.
  ///
  /// In en, this message translates to:
  /// **'Statement summary copied to clipboard!'**
  String get splitStatementCopied;

  /// No description provided for @splitMoreSharingOptions.
  ///
  /// In en, this message translates to:
  /// **'More Sharing Options'**
  String get splitMoreSharingOptions;

  /// No description provided for @splitParticipantAlreadyAdded.
  ///
  /// In en, this message translates to:
  /// **'Participant already added.'**
  String get splitParticipantAlreadyAdded;

  /// No description provided for @splitGroupsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} Groups'**
  String splitGroupsCount(int count);

  /// No description provided for @splitReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get splitReset;

  /// No description provided for @splitAesNote.
  ///
  /// In en, this message translates to:
  /// **'Encrypted locally with AES-256. Passwords are never saved or sent to any server.'**
  String get splitAesNote;

  /// No description provided for @splitCustomPay.
  ///
  /// In en, this message translates to:
  /// **'Custom Pay'**
  String get splitCustomPay;

  /// No description provided for @splitAdminCreatorUpper.
  ///
  /// In en, this message translates to:
  /// **'ADMIN / CREATOR'**
  String get splitAdminCreatorUpper;

  /// No description provided for @splitOutstandingDebtUpper.
  ///
  /// In en, this message translates to:
  /// **'OUTSTANDING DEBT'**
  String get splitOutstandingDebtUpper;

  /// No description provided for @splitDownloadDocument.
  ///
  /// In en, this message translates to:
  /// **'Download Document'**
  String get splitDownloadDocument;

  /// No description provided for @splitEqualSplit.
  ///
  /// In en, this message translates to:
  /// **'Equal Split'**
  String get splitEqualSplit;

  /// No description provided for @splitCreateTicketBtn.
  ///
  /// In en, this message translates to:
  /// **'Create Ticket'**
  String get splitCreateTicketBtn;

  /// No description provided for @splitUploadReceiptPrompt.
  ///
  /// In en, this message translates to:
  /// **'Click to upload invoice / receipt copy'**
  String get splitUploadReceiptPrompt;

  /// No description provided for @splitSettlementAmountUpper.
  ///
  /// In en, this message translates to:
  /// **'SETTLEMENT AMOUNT (₹)'**
  String get splitSettlementAmountUpper;

  /// No description provided for @splitNoExpensesFound.
  ///
  /// In en, this message translates to:
  /// **'No Expenses Found'**
  String get splitNoExpensesFound;

  /// No description provided for @splitAttachExpensesUpper.
  ///
  /// In en, this message translates to:
  /// **'ATTACH YOUR EXPENSES'**
  String get splitAttachExpensesUpper;

  /// No description provided for @splitNoDescProvided.
  ///
  /// In en, this message translates to:
  /// **'No description provided.'**
  String get splitNoDescProvided;

  /// No description provided for @splitErrTicketTitleRequired.
  ///
  /// In en, this message translates to:
  /// **'Ticket title is required.'**
  String get splitErrTicketTitleRequired;

  /// No description provided for @splitMemberPlural.
  ///
  /// In en, this message translates to:
  /// **'members'**
  String get splitMemberPlural;

  /// No description provided for @splitYou.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get splitYou;

  /// No description provided for @splitOwes.
  ///
  /// In en, this message translates to:
  /// **'{from} owes {to}'**
  String splitOwes(String from, String to);

  /// No description provided for @splitEditTicket.
  ///
  /// In en, this message translates to:
  /// **'Edit Ticket'**
  String get splitEditTicket;

  /// No description provided for @splitSortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort By'**
  String get splitSortBy;

  /// No description provided for @splitHintReenterPass.
  ///
  /// In en, this message translates to:
  /// **'Re-enter password'**
  String get splitHintReenterPass;

  /// No description provided for @splitAllCount.
  ///
  /// In en, this message translates to:
  /// **'All ({count})'**
  String splitAllCount(int count);

  /// No description provided for @splitSessionsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} Sessions'**
  String splitSessionsCount(int count);

  /// No description provided for @splitExpenseDescription.
  ///
  /// In en, this message translates to:
  /// **'Expense Description'**
  String get splitExpenseDescription;

  /// No description provided for @splitDescriptionUpper.
  ///
  /// In en, this message translates to:
  /// **'DESCRIPTION'**
  String get splitDescriptionUpper;

  /// No description provided for @splitEditAccess.
  ///
  /// In en, this message translates to:
  /// **'Edit Access'**
  String get splitEditAccess;

  /// No description provided for @reportTitle.
  ///
  /// In en, this message translates to:
  /// **'Financial Reports'**
  String get reportTitle;

  /// No description provided for @reportSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Comprehensive insights into your personal finances, spending, savings, investments and financial commitments.'**
  String get reportSubtitle;

  /// No description provided for @reportTotalExpenses.
  ///
  /// In en, this message translates to:
  /// **'Total Expenses'**
  String get reportTotalExpenses;

  /// No description provided for @reportNetSavings.
  ///
  /// In en, this message translates to:
  /// **'Net Savings'**
  String get reportNetSavings;

  /// No description provided for @reportNetSavingsUpper.
  ///
  /// In en, this message translates to:
  /// **'NET SAVINGS'**
  String get reportNetSavingsUpper;

  /// No description provided for @reportAllReports.
  ///
  /// In en, this message translates to:
  /// **'All Reports'**
  String get reportAllReports;

  /// No description provided for @reportCatIncomeExpenses.
  ///
  /// In en, this message translates to:
  /// **'Income & Expenses'**
  String get reportCatIncomeExpenses;

  /// No description provided for @reportCatFinancialPlanning.
  ///
  /// In en, this message translates to:
  /// **'Financial Planning'**
  String get reportCatFinancialPlanning;

  /// No description provided for @reportCatInvestments.
  ///
  /// In en, this message translates to:
  /// **'Investments'**
  String get reportCatInvestments;

  /// No description provided for @reportCatTaxDeductions.
  ///
  /// In en, this message translates to:
  /// **'Tax & Deductions'**
  String get reportCatTaxDeductions;

  /// No description provided for @reportCatPaymentsTransactions.
  ///
  /// In en, this message translates to:
  /// **'Payments & Transactions'**
  String get reportCatPaymentsTransactions;

  /// No description provided for @reportCatPurchasesLoyalty.
  ///
  /// In en, this message translates to:
  /// **'Purchases & Loyalty'**
  String get reportCatPurchasesLoyalty;

  /// No description provided for @reportCatRenewalsBills.
  ///
  /// In en, this message translates to:
  /// **'Renewals & Bills'**
  String get reportCatRenewalsBills;

  /// No description provided for @reportViewReportArrow.
  ///
  /// In en, this message translates to:
  /// **'View Report →'**
  String get reportViewReportArrow;

  /// No description provided for @reportIncomeStatementTitle.
  ///
  /// In en, this message translates to:
  /// **'Income Statement'**
  String get reportIncomeStatementTitle;

  /// No description provided for @reportIncomeStatementDesc.
  ///
  /// In en, this message translates to:
  /// **'Detailed income records with source, category, date, payment method and amount.'**
  String get reportIncomeStatementDesc;

  /// No description provided for @reportExpenseStatementTitle.
  ///
  /// In en, this message translates to:
  /// **'Expense Statement'**
  String get reportExpenseStatementTitle;

  /// No description provided for @reportExpenseStatementDesc.
  ///
  /// In en, this message translates to:
  /// **'Detailed expense records with source, category, date, payment method and amount.'**
  String get reportExpenseStatementDesc;

  /// No description provided for @reportIncomeVsExpenseTitle.
  ///
  /// In en, this message translates to:
  /// **'Income vs Expense'**
  String get reportIncomeVsExpenseTitle;

  /// No description provided for @reportIncomeVsExpenseDesc.
  ///
  /// In en, this message translates to:
  /// **'Compare total income, total expenses and remaining savings.'**
  String get reportIncomeVsExpenseDesc;

  /// No description provided for @reportCategoryExpensesTitle.
  ///
  /// In en, this message translates to:
  /// **'Category-wise Expenses'**
  String get reportCategoryExpensesTitle;

  /// No description provided for @reportCategoryExpensesDesc.
  ///
  /// In en, this message translates to:
  /// **'Analyze expenses grouped by category.'**
  String get reportCategoryExpensesDesc;

  /// No description provided for @reportIncomeSourceTitle.
  ///
  /// In en, this message translates to:
  /// **'Income Source Analysis'**
  String get reportIncomeSourceTitle;

  /// No description provided for @reportIncomeSourceDesc.
  ///
  /// In en, this message translates to:
  /// **'Analyze income generated from different income sources.'**
  String get reportIncomeSourceDesc;

  /// No description provided for @reportAccountBalanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Account Balance Report'**
  String get reportAccountBalanceTitle;

  /// No description provided for @reportAccountBalanceDesc.
  ///
  /// In en, this message translates to:
  /// **'Display account-wise balances and total available balance.'**
  String get reportAccountBalanceDesc;

  /// No description provided for @reportBudgetVsActualTitle.
  ///
  /// In en, this message translates to:
  /// **'Budget vs Actual'**
  String get reportBudgetVsActualTitle;

  /// No description provided for @reportBudgetVsActualDesc.
  ///
  /// In en, this message translates to:
  /// **'Compare allocated budgets with actual expenses and remaining budget.'**
  String get reportBudgetVsActualDesc;

  /// No description provided for @reportSavingsReportTitle.
  ///
  /// In en, this message translates to:
  /// **'Savings Report'**
  String get reportSavingsReportTitle;

  /// No description provided for @reportSavingsReportDesc.
  ///
  /// In en, this message translates to:
  /// **'Analyze income, expenses, net savings and savings trends.'**
  String get reportSavingsReportDesc;

  /// No description provided for @reportGoalsReportTitle.
  ///
  /// In en, this message translates to:
  /// **'Financial Goals Report'**
  String get reportGoalsReportTitle;

  /// No description provided for @reportGoalsReportDesc.
  ///
  /// In en, this message translates to:
  /// **'Display goal amounts, saved amounts, remaining amounts and completion progress.'**
  String get reportGoalsReportDesc;

  /// No description provided for @reportNetWorthReportTitle.
  ///
  /// In en, this message translates to:
  /// **'Net Worth Report'**
  String get reportNetWorthReportTitle;

  /// No description provided for @reportNetWorthReportDesc.
  ///
  /// In en, this message translates to:
  /// **'Display assets, liabilities and calculated net worth.'**
  String get reportNetWorthReportDesc;

  /// No description provided for @reportInvestmentPortfolioDesc.
  ///
  /// In en, this message translates to:
  /// **'Display investment holdings, invested amounts and current values.'**
  String get reportInvestmentPortfolioDesc;

  /// No description provided for @reportInvestmentPerfTitle.
  ///
  /// In en, this message translates to:
  /// **'Investment Performance'**
  String get reportInvestmentPerfTitle;

  /// No description provided for @reportInvestmentPerfDesc.
  ///
  /// In en, this message translates to:
  /// **'Display investment profit, loss, returns and available historical performance.'**
  String get reportInvestmentPerfDesc;

  /// No description provided for @reportTaxDeductionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Tax & Deductions Report'**
  String get reportTaxDeductionsTitle;

  /// No description provided for @reportTaxDeductionsDesc.
  ///
  /// In en, this message translates to:
  /// **'Display gross annual income, tax regime, eligible deductions, taxable income and estimated tax.'**
  String get reportTaxDeductionsDesc;

  /// No description provided for @reportTdsTaxTitle.
  ///
  /// In en, this message translates to:
  /// **'TDS & Tax Payment Report'**
  String get reportTdsTaxTitle;

  /// No description provided for @reportTdsTaxDesc.
  ///
  /// In en, this message translates to:
  /// **'Display TDS, advance tax, self-assessment tax, total tax paid, due amount and potential refund.'**
  String get reportTdsTaxDesc;

  /// No description provided for @reportTransactionStatementTitle.
  ///
  /// In en, this message translates to:
  /// **'Transaction Statement'**
  String get reportTransactionStatementTitle;

  /// No description provided for @reportTransactionStatementDesc.
  ///
  /// In en, this message translates to:
  /// **'Display detailed transaction records and payment information.'**
  String get reportTransactionStatementDesc;

  /// No description provided for @reportReceivablesTitle.
  ///
  /// In en, this message translates to:
  /// **'Receivables Report'**
  String get reportReceivablesTitle;

  /// No description provided for @reportReceivablesDesc.
  ///
  /// In en, this message translates to:
  /// **'Display amounts to be received, received amounts and outstanding balances.'**
  String get reportReceivablesDesc;

  /// No description provided for @reportPayablesTitle.
  ///
  /// In en, this message translates to:
  /// **'Payables Report'**
  String get reportPayablesTitle;

  /// No description provided for @reportPayablesDesc.
  ///
  /// In en, this message translates to:
  /// **'Display amounts to be paid, paid amounts and outstanding balances.'**
  String get reportPayablesDesc;

  /// No description provided for @reportPersonalLendingTitle.
  ///
  /// In en, this message translates to:
  /// **'Personal Lending Statement'**
  String get reportPersonalLendingTitle;

  /// No description provided for @reportPersonalLendingDesc.
  ///
  /// In en, this message translates to:
  /// **'Display personal lending, borrowing, repayments and outstanding balances.'**
  String get reportPersonalLendingDesc;

  /// No description provided for @reportSplitCollectTitle.
  ///
  /// In en, this message translates to:
  /// **'Split & Collect Report'**
  String get reportSplitCollectTitle;

  /// No description provided for @reportSplitCollectDesc.
  ///
  /// In en, this message translates to:
  /// **'Display shared expenses, participant contributions, collected amounts and pending settlements.'**
  String get reportSplitCollectDesc;

  /// No description provided for @reportPurchaseHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Purchase History'**
  String get reportPurchaseHistoryTitle;

  /// No description provided for @reportPurchaseHistoryDesc.
  ///
  /// In en, this message translates to:
  /// **'Display purchase records, store details, invoice information and purchase amounts.'**
  String get reportPurchaseHistoryDesc;

  /// No description provided for @reportLoyaltyPointsTitle.
  ///
  /// In en, this message translates to:
  /// **'Loyalty Points Report'**
  String get reportLoyaltyPointsTitle;

  /// No description provided for @reportLoyaltyPointsDesc.
  ///
  /// In en, this message translates to:
  /// **'Display earned, redeemed and available loyalty points.'**
  String get reportLoyaltyPointsDesc;

  /// No description provided for @reportRenewalStatusTitle.
  ///
  /// In en, this message translates to:
  /// **'Renewal Status Report'**
  String get reportRenewalStatusTitle;

  /// No description provided for @reportRenewalStatusDesc.
  ///
  /// In en, this message translates to:
  /// **'Display active, expiring soon and expired renewal records.'**
  String get reportRenewalStatusDesc;

  /// No description provided for @reportUpcomingRenewalTitle.
  ///
  /// In en, this message translates to:
  /// **'Upcoming Renewal Costs'**
  String get reportUpcomingRenewalTitle;

  /// No description provided for @reportUpcomingRenewalDesc.
  ///
  /// In en, this message translates to:
  /// **'Display upcoming renewals, renewal dates and expected renewal expenses.'**
  String get reportUpcomingRenewalDesc;

  /// No description provided for @reportBillsScheduledTitle.
  ///
  /// In en, this message translates to:
  /// **'Bills & Scheduled Payments'**
  String get reportBillsScheduledTitle;

  /// No description provided for @reportBillsScheduledDesc.
  ///
  /// In en, this message translates to:
  /// **'Display upcoming bills, scheduled payments, completed payments and overdue amounts.'**
  String get reportBillsScheduledDesc;

  /// No description provided for @reportFinanceAnalytics.
  ///
  /// In en, this message translates to:
  /// **'Finance Analytics'**
  String get reportFinanceAnalytics;

  /// No description provided for @reportIncomeVsExpenseComp.
  ///
  /// In en, this message translates to:
  /// **'Income vs Expense comparison'**
  String get reportIncomeVsExpenseComp;

  /// No description provided for @reportIncomeAndExpensesOpt.
  ///
  /// In en, this message translates to:
  /// **'Income and expenses'**
  String get reportIncomeAndExpensesOpt;

  /// No description provided for @reportIncomeOnlyOpt.
  ///
  /// In en, this message translates to:
  /// **'Income only'**
  String get reportIncomeOnlyOpt;

  /// No description provided for @reportExpensesOnlyOpt.
  ///
  /// In en, this message translates to:
  /// **'Expenses only'**
  String get reportExpensesOnlyOpt;

  /// No description provided for @reportInteractiveAnalytics.
  ///
  /// In en, this message translates to:
  /// **'Interactive Analytics'**
  String get reportInteractiveAnalytics;

  /// No description provided for @reportCategoryBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Category Breakdown'**
  String get reportCategoryBreakdown;

  /// No description provided for @reportMonthlySavingsGrowth.
  ///
  /// In en, this message translates to:
  /// **'Monthly Savings Growth'**
  String get reportMonthlySavingsGrowth;

  /// No description provided for @reportNoExpenseCats.
  ///
  /// In en, this message translates to:
  /// **'No expense categories recorded yet.'**
  String get reportNoExpenseCats;

  /// No description provided for @reportNoCatEntriesYear.
  ///
  /// In en, this message translates to:
  /// **'No category entries recorded for selected year.'**
  String get reportNoCatEntriesYear;

  /// No description provided for @reportNoMonthlyRecordsYear.
  ///
  /// In en, this message translates to:
  /// **'No monthly inflow or expense records found for selected year.'**
  String get reportNoMonthlyRecordsYear;

  /// No description provided for @reportReportsEngine.
  ///
  /// In en, this message translates to:
  /// **'Reports Engine'**
  String get reportReportsEngine;

  /// No description provided for @reportMonthlyReport.
  ///
  /// In en, this message translates to:
  /// **'Monthly Report'**
  String get reportMonthlyReport;

  /// No description provided for @reportQuarterlyReport.
  ///
  /// In en, this message translates to:
  /// **'Quarterly Report'**
  String get reportQuarterlyReport;

  /// No description provided for @reportAnnualReport.
  ///
  /// In en, this message translates to:
  /// **'Annual Report'**
  String get reportAnnualReport;

  /// No description provided for @reportMonthlyStmtSummary.
  ///
  /// In en, this message translates to:
  /// **'Monthly Statement Summary'**
  String get reportMonthlyStmtSummary;

  /// No description provided for @reportQuarterlyStmtSummary.
  ///
  /// In en, this message translates to:
  /// **'Quarterly Statement Summary'**
  String get reportQuarterlyStmtSummary;

  /// No description provided for @reportAnnualStmtSummary.
  ///
  /// In en, this message translates to:
  /// **'Annual Statement Summary'**
  String get reportAnnualStmtSummary;

  /// No description provided for @reportGeneratedDynamic.
  ///
  /// In en, this message translates to:
  /// **'Generated dynamically via CLIKS Books'**
  String get reportGeneratedDynamic;

  /// No description provided for @reportIncomeSummaryUpper.
  ///
  /// In en, this message translates to:
  /// **'INCOME SUMMARY'**
  String get reportIncomeSummaryUpper;

  /// No description provided for @reportExpenseSummaryUpper.
  ///
  /// In en, this message translates to:
  /// **'EXPENSE SUMMARY'**
  String get reportExpenseSummaryUpper;

  /// No description provided for @reportSavingsSummaryUpper.
  ///
  /// In en, this message translates to:
  /// **'SAVINGS SUMMARY'**
  String get reportSavingsSummaryUpper;

  /// No description provided for @reportBudgetSummaryUpper.
  ///
  /// In en, this message translates to:
  /// **'BUDGET SUMMARY'**
  String get reportBudgetSummaryUpper;

  /// No description provided for @reportNoTxnHistory.
  ///
  /// In en, this message translates to:
  /// **'No transaction history found for selected timeframe.'**
  String get reportNoTxnHistory;

  /// No description provided for @reportExportCsv.
  ///
  /// In en, this message translates to:
  /// **'Export CSV'**
  String get reportExportCsv;

  /// No description provided for @reportExportExcel.
  ///
  /// In en, this message translates to:
  /// **'Export Excel'**
  String get reportExportExcel;

  /// No description provided for @reportExportPdf.
  ///
  /// In en, this message translates to:
  /// **'Export PDF'**
  String get reportExportPdf;

  /// No description provided for @reportExportPdfPrint.
  ///
  /// In en, this message translates to:
  /// **'Export PDF / Print'**
  String get reportExportPdfPrint;

  /// No description provided for @reportPrint.
  ///
  /// In en, this message translates to:
  /// **'Print'**
  String get reportPrint;

  /// No description provided for @reportLocalPreviewNote.
  ///
  /// In en, this message translates to:
  /// **'Generated locally from CLIKS Books records (UI-only export preview).'**
  String get reportLocalPreviewNote;

  /// No description provided for @reportCopySummary.
  ///
  /// In en, this message translates to:
  /// **'Copy Summary'**
  String get reportCopySummary;

  /// No description provided for @reportSummaryCopied.
  ///
  /// In en, this message translates to:
  /// **'{mode} summary copied to clipboard.'**
  String reportSummaryCopied(String mode);

  /// No description provided for @reportExportedFeedback.
  ///
  /// In en, this message translates to:
  /// **'{title} exported ({format}).'**
  String reportExportedFeedback(String format, String title);

  /// No description provided for @reportStmtCsvExported.
  ///
  /// In en, this message translates to:
  /// **'{period} CSV exported.'**
  String reportStmtCsvExported(String period);

  /// No description provided for @reportStmtExcelExported.
  ///
  /// In en, this message translates to:
  /// **'{period} Excel exported.'**
  String reportStmtExcelExported(String period);

  /// No description provided for @reportMonthlyStatementTitle.
  ///
  /// In en, this message translates to:
  /// **'Monthly Statement ({period})'**
  String reportMonthlyStatementTitle(String period);

  /// No description provided for @reportMonthlyStatementDesc.
  ///
  /// In en, this message translates to:
  /// **'Monthly financial statement for {period}.'**
  String reportMonthlyStatementDesc(String period);

  /// No description provided for @reportCsvBooksStatement.
  ///
  /// In en, this message translates to:
  /// **'CLIKS Books Statement'**
  String get reportCsvBooksStatement;

  /// No description provided for @reportCsvIncomeSummary.
  ///
  /// In en, this message translates to:
  /// **'Income Summary'**
  String get reportCsvIncomeSummary;

  /// No description provided for @reportCsvExpenseSummary.
  ///
  /// In en, this message translates to:
  /// **'Expense Summary'**
  String get reportCsvExpenseSummary;

  /// No description provided for @reportCsvSavingsSummary.
  ///
  /// In en, this message translates to:
  /// **'Savings Summary'**
  String get reportCsvSavingsSummary;

  /// No description provided for @reportCsvBudgetSummary.
  ///
  /// In en, this message translates to:
  /// **'Budget Summary'**
  String get reportCsvBudgetSummary;

  /// No description provided for @reportCsvColTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get reportCsvColTitle;

  /// No description provided for @reportCsvColPaymentMode.
  ///
  /// In en, this message translates to:
  /// **'Payment Mode'**
  String get reportCsvColPaymentMode;

  /// No description provided for @reportCsvColAmountInr.
  ///
  /// In en, this message translates to:
  /// **'Amount (INR)'**
  String get reportCsvColAmountInr;

  /// No description provided for @reportCardStock.
  ///
  /// In en, this message translates to:
  /// **'Stock'**
  String get reportCardStock;

  /// No description provided for @reportCardTotalItems.
  ///
  /// In en, this message translates to:
  /// **'Total Items'**
  String get reportCardTotalItems;

  /// No description provided for @reportCardTotalValue.
  ///
  /// In en, this message translates to:
  /// **'Total Value'**
  String get reportCardTotalValue;

  /// No description provided for @reportCardLowStock.
  ///
  /// In en, this message translates to:
  /// **'Low Stock'**
  String get reportCardLowStock;

  /// No description provided for @reportCardLowStockItems.
  ///
  /// In en, this message translates to:
  /// **'{count} Items'**
  String reportCardLowStockItems(int count);

  /// No description provided for @reportCardPeople.
  ///
  /// In en, this message translates to:
  /// **'People'**
  String get reportCardPeople;

  /// No description provided for @reportCardTotalContacts.
  ///
  /// In en, this message translates to:
  /// **'Total Contacts'**
  String get reportCardTotalContacts;

  /// No description provided for @reportCardToReceive.
  ///
  /// In en, this message translates to:
  /// **'To Receive'**
  String get reportCardToReceive;

  /// No description provided for @reportCardToPay.
  ///
  /// In en, this message translates to:
  /// **'To Pay'**
  String get reportCardToPay;

  /// No description provided for @reportCardFinance.
  ///
  /// In en, this message translates to:
  /// **'Finance'**
  String get reportCardFinance;

  /// No description provided for @reportCardTracking.
  ///
  /// In en, this message translates to:
  /// **'Tracking'**
  String get reportCardTracking;

  /// No description provided for @reportCardActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get reportCardActive;

  /// No description provided for @reportCardUpdates.
  ///
  /// In en, this message translates to:
  /// **'Updates'**
  String get reportCardUpdates;

  /// No description provided for @reportCardRealtime.
  ///
  /// In en, this message translates to:
  /// **'Real-time'**
  String get reportCardRealtime;

  /// No description provided for @reportCardFinancialContacts.
  ///
  /// In en, this message translates to:
  /// **'Financial Contacts'**
  String get reportCardFinancialContacts;

  /// No description provided for @reportCardBankers.
  ///
  /// In en, this message translates to:
  /// **'Bankers'**
  String get reportCardBankers;

  /// No description provided for @reportCardAdvisors.
  ///
  /// In en, this message translates to:
  /// **'Advisors'**
  String get reportCardAdvisors;

  /// No description provided for @reportCardAuditors.
  ///
  /// In en, this message translates to:
  /// **'Auditors'**
  String get reportCardAuditors;

  /// No description provided for @reportViewDetails.
  ///
  /// In en, this message translates to:
  /// **'View Details'**
  String get reportViewDetails;

  /// No description provided for @reportPdfFinancialOverview.
  ///
  /// In en, this message translates to:
  /// **'Financial Overview'**
  String get reportPdfFinancialOverview;

  /// No description provided for @reportPdfMetric.
  ///
  /// In en, this message translates to:
  /// **'Metric'**
  String get reportPdfMetric;

  /// No description provided for @reportPdfValue.
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get reportPdfValue;

  /// No description provided for @reportPdfIncomeEntries.
  ///
  /// In en, this message translates to:
  /// **'Income Entries'**
  String get reportPdfIncomeEntries;

  /// No description provided for @reportPdfExpenseEntries.
  ///
  /// In en, this message translates to:
  /// **'Expense Entries'**
  String get reportPdfExpenseEntries;

  /// No description provided for @reportPdfRecentIncome.
  ///
  /// In en, this message translates to:
  /// **'Recent Income Records'**
  String get reportPdfRecentIncome;

  /// No description provided for @reportPdfRecentExpense.
  ///
  /// In en, this message translates to:
  /// **'Recent Expense Records'**
  String get reportPdfRecentExpense;

  /// No description provided for @reportPdfSource.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get reportPdfSource;

  /// No description provided for @reportPdfCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get reportPdfCategory;

  /// No description provided for @reportPdfMode.
  ///
  /// In en, this message translates to:
  /// **'Mode'**
  String get reportPdfMode;

  /// No description provided for @reportPdfDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get reportPdfDescription;

  /// No description provided for @reportAllCategories.
  ///
  /// In en, this message translates to:
  /// **'All Categories'**
  String get reportAllCategories;

  /// No description provided for @reportAllSources.
  ///
  /// In en, this message translates to:
  /// **'All Sources'**
  String get reportAllSources;

  /// No description provided for @reportAllStatuses.
  ///
  /// In en, this message translates to:
  /// **'All Statuses'**
  String get reportAllStatuses;

  /// No description provided for @reportAllRecords.
  ///
  /// In en, this message translates to:
  /// **'All Records'**
  String get reportAllRecords;

  /// No description provided for @reportStatusUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get reportStatusUpcoming;

  /// No description provided for @reportStatusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get reportStatusCompleted;

  /// No description provided for @reportStatusOverdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get reportStatusOverdue;

  /// No description provided for @reportStatusExpiringSoon.
  ///
  /// In en, this message translates to:
  /// **'Expiring Soon'**
  String get reportStatusExpiringSoon;

  /// No description provided for @reportStatusExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get reportStatusExpired;

  /// No description provided for @reportAllDates.
  ///
  /// In en, this message translates to:
  /// **'All Dates'**
  String get reportAllDates;

  /// No description provided for @reportStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get reportStart;

  /// No description provided for @reportEnd.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get reportEnd;

  /// No description provided for @reportAllFinancialYears.
  ///
  /// In en, this message translates to:
  /// **'All Financial Years'**
  String get reportAllFinancialYears;

  /// No description provided for @reportAllRegimes.
  ///
  /// In en, this message translates to:
  /// **'All Regimes'**
  String get reportAllRegimes;

  /// No description provided for @reportNewRegime.
  ///
  /// In en, this message translates to:
  /// **'New Regime'**
  String get reportNewRegime;

  /// No description provided for @reportOldRegime.
  ///
  /// In en, this message translates to:
  /// **'Old Regime'**
  String get reportOldRegime;

  /// No description provided for @reportDatePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'dd-mm-yyyy'**
  String get reportDatePlaceholder;

  /// No description provided for @reportPeriod.
  ///
  /// In en, this message translates to:
  /// **'Period'**
  String get reportPeriod;

  /// No description provided for @reportTo.
  ///
  /// In en, this message translates to:
  /// **'to'**
  String get reportTo;

  /// No description provided for @reportVisualizationView.
  ///
  /// In en, this message translates to:
  /// **'Visualization view'**
  String get reportVisualizationView;

  /// No description provided for @reportTabularView.
  ///
  /// In en, this message translates to:
  /// **'Tabular View'**
  String get reportTabularView;

  /// No description provided for @reportIntegratedGraphView.
  ///
  /// In en, this message translates to:
  /// **'Integrated Graph View'**
  String get reportIntegratedGraphView;

  /// No description provided for @reportDualSplitView.
  ///
  /// In en, this message translates to:
  /// **'Dual Split View'**
  String get reportDualSplitView;

  /// No description provided for @reportTotalRecordsColon.
  ///
  /// In en, this message translates to:
  /// **'Total Records:'**
  String get reportTotalRecordsColon;

  /// No description provided for @reportTotalIncomeColon.
  ///
  /// In en, this message translates to:
  /// **'Total Income:'**
  String get reportTotalIncomeColon;

  /// No description provided for @reportTotalExpensesColon.
  ///
  /// In en, this message translates to:
  /// **'Total Expenses:'**
  String get reportTotalExpensesColon;

  /// No description provided for @reportCategoriesColon.
  ///
  /// In en, this message translates to:
  /// **'Categories:'**
  String get reportCategoriesColon;

  /// No description provided for @reportSourcesColon.
  ///
  /// In en, this message translates to:
  /// **'Sources:'**
  String get reportSourcesColon;

  /// No description provided for @reportTotalAccountsColon.
  ///
  /// In en, this message translates to:
  /// **'Total Accounts:'**
  String get reportTotalAccountsColon;

  /// No description provided for @reportTotalAvailBalColon.
  ///
  /// In en, this message translates to:
  /// **'Total Available Balance:'**
  String get reportTotalAvailBalColon;

  /// No description provided for @reportTotalProfitLossColon.
  ///
  /// In en, this message translates to:
  /// **'Total Profit / Loss:'**
  String get reportTotalProfitLossColon;

  /// No description provided for @reportOverallReturnColon.
  ///
  /// In en, this message translates to:
  /// **'Overall Return:'**
  String get reportOverallReturnColon;

  /// No description provided for @reportTaxYearsColon.
  ///
  /// In en, this message translates to:
  /// **'Tax Years:'**
  String get reportTaxYearsColon;

  /// No description provided for @reportTotalEstTaxColon.
  ///
  /// In en, this message translates to:
  /// **'Total Estimated Tax:'**
  String get reportTotalEstTaxColon;

  /// No description provided for @reportActiveColon.
  ///
  /// In en, this message translates to:
  /// **'Active:'**
  String get reportActiveColon;

  /// No description provided for @reportExpiringSoonColon.
  ///
  /// In en, this message translates to:
  /// **'Expiring Soon:'**
  String get reportExpiringSoonColon;

  /// No description provided for @reportExpiredColon.
  ///
  /// In en, this message translates to:
  /// **'Expired:'**
  String get reportExpiredColon;

  /// No description provided for @reportUpcomingRenewalsColon.
  ///
  /// In en, this message translates to:
  /// **'Upcoming Renewals:'**
  String get reportUpcomingRenewalsColon;

  /// No description provided for @reportExpectedRenewalCostColon.
  ///
  /// In en, this message translates to:
  /// **'Expected Renewal Cost:'**
  String get reportExpectedRenewalCostColon;

  /// No description provided for @reportUpcomingColon.
  ///
  /// In en, this message translates to:
  /// **'Upcoming:'**
  String get reportUpcomingColon;

  /// No description provided for @reportCompletedColon.
  ///
  /// In en, this message translates to:
  /// **'Completed:'**
  String get reportCompletedColon;

  /// No description provided for @reportOverdueColon.
  ///
  /// In en, this message translates to:
  /// **'Overdue:'**
  String get reportOverdueColon;

  /// No description provided for @reportTotalTxnsColon.
  ///
  /// In en, this message translates to:
  /// **'Total Transactions:'**
  String get reportTotalTxnsColon;

  /// No description provided for @reportTotalVolumeColon.
  ///
  /// In en, this message translates to:
  /// **'Total Volume:'**
  String get reportTotalVolumeColon;

  /// No description provided for @reportTotalOutstandingColon.
  ///
  /// In en, this message translates to:
  /// **'Total Outstanding:'**
  String get reportTotalOutstandingColon;

  /// No description provided for @reportTotalObligationsColon.
  ///
  /// In en, this message translates to:
  /// **'Total Obligations:'**
  String get reportTotalObligationsColon;

  /// No description provided for @reportTotalOutPayablesColon.
  ///
  /// In en, this message translates to:
  /// **'Total Outstanding Payables:'**
  String get reportTotalOutPayablesColon;

  /// No description provided for @reportTotalLentColon.
  ///
  /// In en, this message translates to:
  /// **'Total Lent:'**
  String get reportTotalLentColon;

  /// No description provided for @reportTotalBorrowedColon.
  ///
  /// In en, this message translates to:
  /// **'Total Borrowed:'**
  String get reportTotalBorrowedColon;

  /// No description provided for @reportNetPositionColon.
  ///
  /// In en, this message translates to:
  /// **'Net Position:'**
  String get reportNetPositionColon;

  /// No description provided for @reportTotalSharedColon.
  ///
  /// In en, this message translates to:
  /// **'Total Shared:'**
  String get reportTotalSharedColon;

  /// No description provided for @reportPendingSettlementsColon.
  ///
  /// In en, this message translates to:
  /// **'Pending Settlements:'**
  String get reportPendingSettlementsColon;

  /// No description provided for @reportNetSavingsColon.
  ///
  /// In en, this message translates to:
  /// **'Net Savings:'**
  String get reportNetSavingsColon;

  /// No description provided for @reportPeriodLabel.
  ///
  /// In en, this message translates to:
  /// **'Period: {period}'**
  String reportPeriodLabel(String period);

  /// No description provided for @reportChartBar.
  ///
  /// In en, this message translates to:
  /// **'Bar'**
  String get reportChartBar;

  /// No description provided for @reportChartLine.
  ///
  /// In en, this message translates to:
  /// **'Line'**
  String get reportChartLine;

  /// No description provided for @reportChartPie.
  ///
  /// In en, this message translates to:
  /// **'Pie'**
  String get reportChartPie;

  /// No description provided for @reportAxisBalance.
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get reportAxisBalance;

  /// No description provided for @reportAxisInvested.
  ///
  /// In en, this message translates to:
  /// **'Invested'**
  String get reportAxisInvested;

  /// No description provided for @reportAxisTaxableIncome.
  ///
  /// In en, this message translates to:
  /// **'Taxable Income'**
  String get reportAxisTaxableIncome;

  /// No description provided for @reportAxisExpectedCost.
  ///
  /// In en, this message translates to:
  /// **'Expected Cost'**
  String get reportAxisExpectedCost;

  /// No description provided for @reportAxisRenewals.
  ///
  /// In en, this message translates to:
  /// **'Renewals'**
  String get reportAxisRenewals;

  /// No description provided for @reportAxisVolume.
  ///
  /// In en, this message translates to:
  /// **'Volume'**
  String get reportAxisVolume;

  /// No description provided for @reportAxisOutstanding.
  ///
  /// In en, this message translates to:
  /// **'Outstanding'**
  String get reportAxisOutstanding;

  /// No description provided for @reportAxisCollected.
  ///
  /// In en, this message translates to:
  /// **'Collected'**
  String get reportAxisCollected;

  /// No description provided for @reportAxisCurrentValue.
  ///
  /// In en, this message translates to:
  /// **'Current Value'**
  String get reportAxisCurrentValue;

  /// No description provided for @reportAxisEstimatedTax.
  ///
  /// In en, this message translates to:
  /// **'Estimated Tax'**
  String get reportAxisEstimatedTax;

  /// No description provided for @reportAxisPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get reportAxisPending;

  /// No description provided for @reportAxisAccountName.
  ///
  /// In en, this message translates to:
  /// **'Account Name'**
  String get reportAxisAccountName;

  /// No description provided for @reportAxisHolding.
  ///
  /// In en, this message translates to:
  /// **'Holding'**
  String get reportAxisHolding;

  /// No description provided for @reportAxisRenewal.
  ///
  /// In en, this message translates to:
  /// **'Renewal'**
  String get reportAxisRenewal;

  /// No description provided for @reportAxisPerson.
  ///
  /// In en, this message translates to:
  /// **'Person'**
  String get reportAxisPerson;

  /// No description provided for @reportAxisLender.
  ///
  /// In en, this message translates to:
  /// **'Lender / Counterparty'**
  String get reportAxisLender;

  /// No description provided for @reportAxisDirection.
  ///
  /// In en, this message translates to:
  /// **'Direction'**
  String get reportAxisDirection;

  /// No description provided for @reportAxisSplit.
  ///
  /// In en, this message translates to:
  /// **'Split'**
  String get reportAxisSplit;

  /// No description provided for @reportAxisFinancialYear.
  ///
  /// In en, this message translates to:
  /// **'Financial Year'**
  String get reportAxisFinancialYear;

  /// No description provided for @reportAxisStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get reportAxisStatus;

  /// No description provided for @reportNoData.
  ///
  /// In en, this message translates to:
  /// **'No data'**
  String get reportNoData;

  /// No description provided for @reportNoRecordsPeriod.
  ///
  /// In en, this message translates to:
  /// **'No records found for the selected period.'**
  String get reportNoRecordsPeriod;

  /// No description provided for @reportNoExpenseRecords.
  ///
  /// In en, this message translates to:
  /// **'No expense records found.'**
  String get reportNoExpenseRecords;

  /// No description provided for @reportAboutChart.
  ///
  /// In en, this message translates to:
  /// **'About this chart'**
  String get reportAboutChart;

  /// No description provided for @reportChartDescCategoryExp.
  ///
  /// In en, this message translates to:
  /// **'See total spending in each expense category. Pie segments show each category\'s share of positive spending.'**
  String get reportChartDescCategoryExp;

  /// No description provided for @reportChartDescIncomeSrc.
  ///
  /// In en, this message translates to:
  /// **'Compare income from each source and see how much each contributes to the total.'**
  String get reportChartDescIncomeSrc;

  /// No description provided for @reportChartDescAccountBal.
  ///
  /// In en, this message translates to:
  /// **'Compare available balances across the selected accounts.'**
  String get reportChartDescAccountBal;

  /// No description provided for @reportChartDescInvestment.
  ///
  /// In en, this message translates to:
  /// **'Compare the invested amount with the current value of each holding.'**
  String get reportChartDescInvestment;

  /// No description provided for @reportChartDescTax.
  ///
  /// In en, this message translates to:
  /// **'Compare taxable income with estimated tax by financial year and selected regime.'**
  String get reportChartDescTax;

  /// No description provided for @reportChartDescRenewalStatus.
  ///
  /// In en, this message translates to:
  /// **'Count renewals by active, expiring soon and expired status.'**
  String get reportChartDescRenewalStatus;

  /// No description provided for @reportChartDescUpcomingRenewal.
  ///
  /// In en, this message translates to:
  /// **'Compare expected costs across upcoming renewals in the selected period.'**
  String get reportChartDescUpcomingRenewal;

  /// No description provided for @reportChartDescBills.
  ///
  /// In en, this message translates to:
  /// **'Compare scheduled payment amounts by status for the selected dates.'**
  String get reportChartDescBills;

  /// No description provided for @reportChartDescTxn.
  ///
  /// In en, this message translates to:
  /// **'Review transaction volume by month for the selected categories and date range.'**
  String get reportChartDescTxn;

  /// No description provided for @reportChartDescReceivables.
  ///
  /// In en, this message translates to:
  /// **'Compare outstanding balances owed to you by contact.'**
  String get reportChartDescReceivables;

  /// No description provided for @reportChartDescPayables.
  ///
  /// In en, this message translates to:
  /// **'Compare outstanding balances you owe to lenders and other counterparties.'**
  String get reportChartDescPayables;

  /// No description provided for @reportChartDescLending.
  ///
  /// In en, this message translates to:
  /// **'Compare the total amounts lent and borrowed for the selected period and status.'**
  String get reportChartDescLending;

  /// No description provided for @reportChartDescSplit.
  ///
  /// In en, this message translates to:
  /// **'Compare amounts collected with balances still pending for each split.'**
  String get reportChartDescSplit;

  /// No description provided for @reportChartDescExpenseStmt.
  ///
  /// In en, this message translates to:
  /// **'Monthly totals show spending in the selected categories and date range.'**
  String get reportChartDescExpenseStmt;

  /// No description provided for @reportChartDescIncomeVsExp.
  ///
  /// In en, this message translates to:
  /// **'Compare income and expenses side by side for each month.'**
  String get reportChartDescIncomeVsExp;

  /// No description provided for @reportChartDescIncomeStmt.
  ///
  /// In en, this message translates to:
  /// **'Monthly totals show income from the selected sources and date range.'**
  String get reportChartDescIncomeStmt;

  /// No description provided for @reportSegments.
  ///
  /// In en, this message translates to:
  /// **'Segments'**
  String get reportSegments;

  /// No description provided for @reportNotRepresented.
  ///
  /// In en, this message translates to:
  /// **'Not represented (₹{amount})'**
  String reportNotRepresented(String amount);

  /// No description provided for @reportColEntries.
  ///
  /// In en, this message translates to:
  /// **'ENTRIES'**
  String get reportColEntries;

  /// No description provided for @reportColShare.
  ///
  /// In en, this message translates to:
  /// **'SHARE'**
  String get reportColShare;

  /// No description provided for @reportColTotalSpent.
  ///
  /// In en, this message translates to:
  /// **'TOTAL SPENT'**
  String get reportColTotalSpent;

  /// No description provided for @reportColIncomeSource.
  ///
  /// In en, this message translates to:
  /// **'INCOME SOURCE'**
  String get reportColIncomeSource;

  /// No description provided for @reportColTotalIncome.
  ///
  /// In en, this message translates to:
  /// **'TOTAL INCOME'**
  String get reportColTotalIncome;

  /// No description provided for @reportColAccountName.
  ///
  /// In en, this message translates to:
  /// **'ACCOUNT NAME'**
  String get reportColAccountName;

  /// No description provided for @reportColAccountType.
  ///
  /// In en, this message translates to:
  /// **'ACCOUNT TYPE'**
  String get reportColAccountType;

  /// No description provided for @reportColBalance.
  ///
  /// In en, this message translates to:
  /// **'BALANCE'**
  String get reportColBalance;

  /// No description provided for @reportColHolding.
  ///
  /// In en, this message translates to:
  /// **'HOLDING'**
  String get reportColHolding;

  /// No description provided for @reportColInvested.
  ///
  /// In en, this message translates to:
  /// **'INVESTED'**
  String get reportColInvested;

  /// No description provided for @reportColCurrentValue.
  ///
  /// In en, this message translates to:
  /// **'CURRENT VALUE'**
  String get reportColCurrentValue;

  /// No description provided for @reportColProfitLoss.
  ///
  /// In en, this message translates to:
  /// **'PROFIT / LOSS'**
  String get reportColProfitLoss;

  /// No description provided for @reportColReturnPct.
  ///
  /// In en, this message translates to:
  /// **'RETURN %'**
  String get reportColReturnPct;

  /// No description provided for @reportColFinancialYear.
  ///
  /// In en, this message translates to:
  /// **'FINANCIAL YEAR'**
  String get reportColFinancialYear;

  /// No description provided for @reportColRegime.
  ///
  /// In en, this message translates to:
  /// **'REGIME'**
  String get reportColRegime;

  /// No description provided for @reportColGrossIncome.
  ///
  /// In en, this message translates to:
  /// **'GROSS INCOME'**
  String get reportColGrossIncome;

  /// No description provided for @reportColEligibleDeductions.
  ///
  /// In en, this message translates to:
  /// **'ELIGIBLE DEDUCTIONS'**
  String get reportColEligibleDeductions;

  /// No description provided for @reportColTaxableIncome.
  ///
  /// In en, this message translates to:
  /// **'TAXABLE INCOME'**
  String get reportColTaxableIncome;

  /// No description provided for @reportColRenewalName.
  ///
  /// In en, this message translates to:
  /// **'RENEWAL NAME'**
  String get reportColRenewalName;

  /// No description provided for @reportColExpiryDate.
  ///
  /// In en, this message translates to:
  /// **'EXPIRY DATE'**
  String get reportColExpiryDate;

  /// No description provided for @reportColStatus.
  ///
  /// In en, this message translates to:
  /// **'STATUS'**
  String get reportColStatus;

  /// No description provided for @reportColRenewal.
  ///
  /// In en, this message translates to:
  /// **'RENEWAL'**
  String get reportColRenewal;

  /// No description provided for @reportColRenewalDate.
  ///
  /// In en, this message translates to:
  /// **'RENEWAL DATE'**
  String get reportColRenewalDate;

  /// No description provided for @reportColBillingCycle.
  ///
  /// In en, this message translates to:
  /// **'BILLING CYCLE'**
  String get reportColBillingCycle;

  /// No description provided for @reportColExpectedCost.
  ///
  /// In en, this message translates to:
  /// **'EXPECTED COST'**
  String get reportColExpectedCost;

  /// No description provided for @reportColBillPayment.
  ///
  /// In en, this message translates to:
  /// **'BILL / PAYMENT'**
  String get reportColBillPayment;

  /// No description provided for @reportColDueDate.
  ///
  /// In en, this message translates to:
  /// **'DUE DATE'**
  String get reportColDueDate;

  /// No description provided for @reportColDescription.
  ///
  /// In en, this message translates to:
  /// **'DESCRIPTION'**
  String get reportColDescription;

  /// No description provided for @reportColType.
  ///
  /// In en, this message translates to:
  /// **'TYPE'**
  String get reportColType;

  /// No description provided for @reportColPerson.
  ///
  /// In en, this message translates to:
  /// **'PERSON'**
  String get reportColPerson;

  /// No description provided for @reportColToReceive.
  ///
  /// In en, this message translates to:
  /// **'TO RECEIVE'**
  String get reportColToReceive;

  /// No description provided for @reportColReceived.
  ///
  /// In en, this message translates to:
  /// **'RECEIVED'**
  String get reportColReceived;

  /// No description provided for @reportColOutstanding.
  ///
  /// In en, this message translates to:
  /// **'OUTSTANDING'**
  String get reportColOutstanding;

  /// No description provided for @reportColLenderCounterparty.
  ///
  /// In en, this message translates to:
  /// **'LENDER / COUNTERPARTY'**
  String get reportColLenderCounterparty;

  /// No description provided for @reportColTotalPayable.
  ///
  /// In en, this message translates to:
  /// **'TOTAL PAYABLE'**
  String get reportColTotalPayable;

  /// No description provided for @reportColPaid.
  ///
  /// In en, this message translates to:
  /// **'PAID'**
  String get reportColPaid;

  /// No description provided for @reportColDirection.
  ///
  /// In en, this message translates to:
  /// **'DIRECTION'**
  String get reportColDirection;

  /// No description provided for @reportColGroupExpense.
  ///
  /// In en, this message translates to:
  /// **'GROUP / EXPENSE'**
  String get reportColGroupExpense;

  /// No description provided for @reportColTotalShared.
  ///
  /// In en, this message translates to:
  /// **'TOTAL SHARED'**
  String get reportColTotalShared;

  /// No description provided for @reportColCollected.
  ///
  /// In en, this message translates to:
  /// **'COLLECTED'**
  String get reportColCollected;

  /// No description provided for @reportColPending.
  ///
  /// In en, this message translates to:
  /// **'PENDING'**
  String get reportColPending;

  /// No description provided for @reportColPeriod.
  ///
  /// In en, this message translates to:
  /// **'PERIOD'**
  String get reportColPeriod;

  /// No description provided for @reportColIncome.
  ///
  /// In en, this message translates to:
  /// **'INCOME'**
  String get reportColIncome;

  /// No description provided for @reportColExpenses.
  ///
  /// In en, this message translates to:
  /// **'EXPENSES'**
  String get reportColExpenses;

  /// No description provided for @reportColRemainingSavings.
  ///
  /// In en, this message translates to:
  /// **'REMAINING SAVINGS'**
  String get reportColRemainingSavings;

  /// No description provided for @reportColDescPayee.
  ///
  /// In en, this message translates to:
  /// **'DESCRIPTION / PAYEE'**
  String get reportColDescPayee;

  /// No description provided for @reportColPaymentMethod.
  ///
  /// In en, this message translates to:
  /// **'PAYMENT METHOD'**
  String get reportColPaymentMethod;

  /// No description provided for @reportColSource.
  ///
  /// In en, this message translates to:
  /// **'SOURCE'**
  String get reportColSource;

  /// No description provided for @falcTitle.
  ///
  /// In en, this message translates to:
  /// **'Falc'**
  String get falcTitle;

  /// No description provided for @falcSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Calculate, compare and plan your personal finances.'**
  String get falcSubtitle;

  /// No description provided for @falcSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search calculators...'**
  String get falcSearchHint;

  /// No description provided for @falcFilterByCategory.
  ///
  /// In en, this message translates to:
  /// **'Filter by Category'**
  String get falcFilterByCategory;

  /// No description provided for @falcAllCalculators.
  ///
  /// In en, this message translates to:
  /// **'All Calculators'**
  String get falcAllCalculators;

  /// No description provided for @falcNoCalculatorsFound.
  ///
  /// In en, this message translates to:
  /// **'No calculators found'**
  String get falcNoCalculatorsFound;

  /// No description provided for @falcCalculate.
  ///
  /// In en, this message translates to:
  /// **'Calculate'**
  String get falcCalculate;

  /// No description provided for @falcCatLoanDebt.
  ///
  /// In en, this message translates to:
  /// **'Loan & Debt'**
  String get falcCatLoanDebt;

  /// No description provided for @falcCatSavingsInvestment.
  ///
  /// In en, this message translates to:
  /// **'Savings & Investment'**
  String get falcCatSavingsInvestment;

  /// No description provided for @falcCatTaxSalary.
  ///
  /// In en, this message translates to:
  /// **'Tax & Salary'**
  String get falcCatTaxSalary;

  /// No description provided for @falcCatFinancialPlanning.
  ///
  /// In en, this message translates to:
  /// **'Financial Planning'**
  String get falcCatFinancialPlanning;

  /// No description provided for @falcCatDailyFinance.
  ///
  /// In en, this message translates to:
  /// **'Daily Finance'**
  String get falcCatDailyFinance;

  /// No description provided for @falcHintAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter amount'**
  String get falcHintAmount;

  /// No description provided for @falcHintRate.
  ///
  /// In en, this message translates to:
  /// **'Enter percentage'**
  String get falcHintRate;

  /// No description provided for @falcHintCount.
  ///
  /// In en, this message translates to:
  /// **'Enter whole number'**
  String get falcHintCount;

  /// No description provided for @falcHintValue.
  ///
  /// In en, this message translates to:
  /// **'Enter a value'**
  String get falcHintValue;

  /// No description provided for @falcHintYears.
  ///
  /// In en, this message translates to:
  /// **'Enter years'**
  String get falcHintYears;

  /// No description provided for @falcHintMonths.
  ///
  /// In en, this message translates to:
  /// **'Enter months'**
  String get falcHintMonths;

  /// No description provided for @falcHintSelectOption.
  ///
  /// In en, this message translates to:
  /// **'Select an option'**
  String get falcHintSelectOption;

  /// No description provided for @falcDefaultAssumptions.
  ///
  /// In en, this message translates to:
  /// **'Illustrative estimate. Actual terms may differ.'**
  String get falcDefaultAssumptions;

  /// No description provided for @falcErrRequired.
  ///
  /// In en, this message translates to:
  /// **'This field is required.'**
  String get falcErrRequired;

  /// No description provided for @falcErrValidNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid number.'**
  String get falcErrValidNumber;

  /// No description provided for @falcErrWholeNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole number.'**
  String get falcErrWholeNumber;

  /// No description provided for @falcErrValidOption.
  ///
  /// In en, this message translates to:
  /// **'Choose a valid option.'**
  String get falcErrValidOption;

  /// No description provided for @falcErrRange.
  ///
  /// In en, this message translates to:
  /// **'Enter a value from {min} to {max}.'**
  String falcErrRange(String min, String max);

  /// No description provided for @falcErrExceedsLimits.
  ///
  /// In en, this message translates to:
  /// **'This calculation exceeds supported limits. Reduce the input values.'**
  String get falcErrExceedsLimits;

  /// No description provided for @falcErrOutsideRange.
  ///
  /// In en, this message translates to:
  /// **'A calculation value is outside the supported range.'**
  String get falcErrOutsideRange;

  /// No description provided for @falcErrInvalidNumberFormat.
  ///
  /// In en, this message translates to:
  /// **'A calculation contains an invalid number format.'**
  String get falcErrInvalidNumberFormat;

  /// No description provided for @falcErrCalcFailed.
  ///
  /// In en, this message translates to:
  /// **'Calculation failed. Check the values and try again.'**
  String get falcErrCalcFailed;

  /// No description provided for @falcCalcNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'This calculator is not available.'**
  String get falcCalcNotAvailable;

  /// No description provided for @falcExportError.
  ///
  /// In en, this message translates to:
  /// **'Unable to export or print the report. Please try again.'**
  String get falcExportError;

  /// No description provided for @falcFinancialBaseline.
  ///
  /// In en, this message translates to:
  /// **'Financial Baseline'**
  String get falcFinancialBaseline;

  /// No description provided for @falcRunSimulation.
  ///
  /// In en, this message translates to:
  /// **'Run Simulation'**
  String get falcRunSimulation;

  /// No description provided for @falcVisualBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Visual Breakdown'**
  String get falcVisualBreakdown;

  /// No description provided for @falcNoResultsToChart.
  ///
  /// In en, this message translates to:
  /// **'No results to chart yet.'**
  String get falcNoResultsToChart;

  /// No description provided for @falcCsvExportCompleted.
  ///
  /// In en, this message translates to:
  /// **'CSV export completed.'**
  String get falcCsvExportCompleted;

  /// No description provided for @falcPdfProtectedExportCompleted.
  ///
  /// In en, this message translates to:
  /// **'Password-protected PDF export completed.'**
  String get falcPdfProtectedExportCompleted;

  /// No description provided for @falcPdfExportCompleted.
  ///
  /// In en, this message translates to:
  /// **'PDF export completed.'**
  String get falcPdfExportCompleted;

  /// No description provided for @falcPdfExportCancelled.
  ///
  /// In en, this message translates to:
  /// **'PDF export cancelled.'**
  String get falcPdfExportCancelled;

  /// No description provided for @falcPrintAccepted.
  ///
  /// In en, this message translates to:
  /// **'Print request accepted.'**
  String get falcPrintAccepted;

  /// No description provided for @falcPrintCancelled.
  ///
  /// In en, this message translates to:
  /// **'Printing cancelled.'**
  String get falcPrintCancelled;

  /// No description provided for @falcChartCashVsEmi.
  ///
  /// In en, this message translates to:
  /// **'Cash vs EMI Lifetime Cost'**
  String get falcChartCashVsEmi;

  /// No description provided for @falcChartCashBalance.
  ///
  /// In en, this message translates to:
  /// **'Cash Balance Before and Immediately After Purchase'**
  String get falcChartCashBalance;

  /// No description provided for @falcChartProjected30Day.
  ///
  /// In en, this message translates to:
  /// **'Projected 30-Day Cash Flow'**
  String get falcChartProjected30Day;

  /// No description provided for @falcCashPurchase.
  ///
  /// In en, this message translates to:
  /// **'Cash Purchase'**
  String get falcCashPurchase;

  /// No description provided for @falcEmiPurchase.
  ///
  /// In en, this message translates to:
  /// **'EMI Purchase'**
  String get falcEmiPurchase;

  /// No description provided for @falcBeforePurchase.
  ///
  /// In en, this message translates to:
  /// **'Before Purchase'**
  String get falcBeforePurchase;

  /// No description provided for @falcImmediatelyAfter.
  ///
  /// In en, this message translates to:
  /// **'Immediately After'**
  String get falcImmediatelyAfter;

  /// No description provided for @falcCashScenario.
  ///
  /// In en, this message translates to:
  /// **'Cash Scenario'**
  String get falcCashScenario;

  /// No description provided for @falcEmiScenario.
  ///
  /// In en, this message translates to:
  /// **'EMI Scenario'**
  String get falcEmiScenario;

  /// No description provided for @falcPrincipal.
  ///
  /// In en, this message translates to:
  /// **'Principal'**
  String get falcPrincipal;

  /// No description provided for @falcInterest.
  ///
  /// In en, this message translates to:
  /// **'Interest'**
  String get falcInterest;

  /// No description provided for @falcDeposited.
  ///
  /// In en, this message translates to:
  /// **'Deposited'**
  String get falcDeposited;

  /// No description provided for @falcOriginalInterest.
  ///
  /// In en, this message translates to:
  /// **'Original Interest'**
  String get falcOriginalInterest;

  /// No description provided for @falcWithPrepayment.
  ///
  /// In en, this message translates to:
  /// **'With Prepayment'**
  String get falcWithPrepayment;

  /// No description provided for @falcLoanATotal.
  ///
  /// In en, this message translates to:
  /// **'Loan A Total'**
  String get falcLoanATotal;

  /// No description provided for @falcLoanBTotal.
  ///
  /// In en, this message translates to:
  /// **'Loan B Total'**
  String get falcLoanBTotal;

  /// No description provided for @falcEstReturns.
  ///
  /// In en, this message translates to:
  /// **'Est. Returns'**
  String get falcEstReturns;

  /// No description provided for @falcNeeds.
  ///
  /// In en, this message translates to:
  /// **'Needs'**
  String get falcNeeds;

  /// No description provided for @falcWants.
  ///
  /// In en, this message translates to:
  /// **'Wants'**
  String get falcWants;

  /// No description provided for @falcSavings.
  ///
  /// In en, this message translates to:
  /// **'Savings'**
  String get falcSavings;

  /// No description provided for @falcInterestRatePa.
  ///
  /// In en, this message translates to:
  /// **'Interest Rate (p.a.)'**
  String get falcInterestRatePa;

  /// No description provided for @falcInterestShare.
  ///
  /// In en, this message translates to:
  /// **'Interest Share'**
  String get falcInterestShare;

  /// No description provided for @falcParticularsUpper.
  ///
  /// In en, this message translates to:
  /// **'PARTICULARS'**
  String get falcParticularsUpper;

  /// No description provided for @falcCashPurchaseUpper.
  ///
  /// In en, this message translates to:
  /// **'CASH PURCHASE'**
  String get falcCashPurchaseUpper;

  /// No description provided for @falcEmiPurchaseUpper.
  ///
  /// In en, this message translates to:
  /// **'EMI PURCHASE'**
  String get falcEmiPurchaseUpper;

  /// No description provided for @falcDifferenceUpper.
  ///
  /// In en, this message translates to:
  /// **'DIFFERENCE'**
  String get falcDifferenceUpper;

  /// No description provided for @falcRunSimPrompt.
  ///
  /// In en, this message translates to:
  /// **'Run a simulation to compare purchase costs and cash flow.'**
  String get falcRunSimPrompt;

  /// No description provided for @falcImmediatePayment.
  ///
  /// In en, this message translates to:
  /// **'Immediate Payment'**
  String get falcImmediatePayment;

  /// No description provided for @falcProjectedBalance30.
  ///
  /// In en, this message translates to:
  /// **'Projected Balance (30 Days)'**
  String get falcProjectedBalance30;

  /// No description provided for @falcRemainingAfterReserve.
  ///
  /// In en, this message translates to:
  /// **'Remaining Available (After Reserve)'**
  String get falcRemainingAfterReserve;

  /// No description provided for @falcYearUpper.
  ///
  /// In en, this message translates to:
  /// **'YEAR'**
  String get falcYearUpper;

  /// No description provided for @falcAgeUpper.
  ///
  /// In en, this message translates to:
  /// **'AGE'**
  String get falcAgeUpper;

  /// No description provided for @falcOpeningBalanceUpper.
  ///
  /// In en, this message translates to:
  /// **'OPENING BALANCE'**
  String get falcOpeningBalanceUpper;

  /// No description provided for @falcAnnualInvestmentUpper.
  ///
  /// In en, this message translates to:
  /// **'ANNUAL INVESTMENT'**
  String get falcAnnualInvestmentUpper;

  /// No description provided for @falcCumulativeInvestmentUpper.
  ///
  /// In en, this message translates to:
  /// **'CUMULATIVE INVESTMENT'**
  String get falcCumulativeInvestmentUpper;

  /// No description provided for @falcAnnualReturnsUpper.
  ///
  /// In en, this message translates to:
  /// **'ANNUAL RETURNS'**
  String get falcAnnualReturnsUpper;

  /// No description provided for @falcClosingCorpusUpper.
  ///
  /// In en, this message translates to:
  /// **'CLOSING CORPUS'**
  String get falcClosingCorpusUpper;

  /// No description provided for @falcEnterRetirementPrompt.
  ///
  /// In en, this message translates to:
  /// **'Enter retirement assumptions to see the projection.'**
  String get falcEnterRetirementPrompt;

  /// No description provided for @falcPeriodEndingUpper.
  ///
  /// In en, this message translates to:
  /// **'PERIOD ENDING'**
  String get falcPeriodEndingUpper;

  /// No description provided for @falcContributionUpper.
  ///
  /// In en, this message translates to:
  /// **'CONTRIBUTION'**
  String get falcContributionUpper;

  /// No description provided for @falcInterestReturnsUpper.
  ///
  /// In en, this message translates to:
  /// **'INTEREST / RETURNS'**
  String get falcInterestReturnsUpper;

  /// No description provided for @falcAccumulatedBalanceUpper.
  ///
  /// In en, this message translates to:
  /// **'ACCUMULATED BALANCE'**
  String get falcAccumulatedBalanceUpper;

  /// No description provided for @falcNoProjections.
  ///
  /// In en, this message translates to:
  /// **'No investment projections to display.'**
  String get falcNoProjections;

  /// No description provided for @falcYearN.
  ///
  /// In en, this message translates to:
  /// **'Year {n}'**
  String falcYearN(int n);

  /// No description provided for @falcMonthN.
  ///
  /// In en, this message translates to:
  /// **'Month {n}'**
  String falcMonthN(int n);

  /// No description provided for @falcPaymentUpper.
  ///
  /// In en, this message translates to:
  /// **'PAYMENT'**
  String get falcPaymentUpper;

  /// No description provided for @falcPrincipalPaidUpper.
  ///
  /// In en, this message translates to:
  /// **'PRINCIPAL PAID'**
  String get falcPrincipalPaidUpper;

  /// No description provided for @falcInterestPaidUpper.
  ///
  /// In en, this message translates to:
  /// **'INTEREST PAID'**
  String get falcInterestPaidUpper;

  /// No description provided for @falcBalanceUpper.
  ///
  /// In en, this message translates to:
  /// **'BALANCE'**
  String get falcBalanceUpper;

  /// No description provided for @falcNoRepayments.
  ///
  /// In en, this message translates to:
  /// **'No repayments to display.'**
  String get falcNoRepayments;

  /// No description provided for @falcEmiScheduleError.
  ///
  /// In en, this message translates to:
  /// **'Unable to generate the EMI repayment schedule.'**
  String get falcEmiScheduleError;

  /// No description provided for @falcEmiScheduleTitle.
  ///
  /// In en, this message translates to:
  /// **'EMI Repayment Schedule'**
  String get falcEmiScheduleTitle;

  /// No description provided for @falcMonthUpper.
  ///
  /// In en, this message translates to:
  /// **'MONTH'**
  String get falcMonthUpper;

  /// No description provided for @falcEmiUpper.
  ///
  /// In en, this message translates to:
  /// **'EMI'**
  String get falcEmiUpper;

  /// No description provided for @falcTotalMonthsUpper.
  ///
  /// In en, this message translates to:
  /// **'TOTAL MONTHS'**
  String get falcTotalMonthsUpper;

  /// No description provided for @falcMonthlyEmiUpper.
  ///
  /// In en, this message translates to:
  /// **'MONTHLY EMI'**
  String get falcMonthlyEmiUpper;

  /// No description provided for @falcTotalInterestUpper.
  ///
  /// In en, this message translates to:
  /// **'TOTAL INTEREST'**
  String get falcTotalInterestUpper;

  /// No description provided for @falcTotalRepaymentUpper.
  ///
  /// In en, this message translates to:
  /// **'TOTAL REPAYMENT'**
  String get falcTotalRepaymentUpper;

  /// No description provided for @falcMonthsUnit.
  ///
  /// In en, this message translates to:
  /// **'{count} months'**
  String falcMonthsUnit(String count);

  /// No description provided for @falcPdfBrandHeading.
  ///
  /// In en, this message translates to:
  /// **'CLIKS Personal Finance - Financial Reports'**
  String get falcPdfBrandHeading;

  /// No description provided for @falcPdfReportDetailsUpper.
  ///
  /// In en, this message translates to:
  /// **'REPORT DETAILS'**
  String get falcPdfReportDetailsUpper;

  /// No description provided for @falcPdfSectionUpper.
  ///
  /// In en, this message translates to:
  /// **'SECTION'**
  String get falcPdfSectionUpper;

  /// No description provided for @falcPdfMetricParamUpper.
  ///
  /// In en, this message translates to:
  /// **'METRIC / PARAMETER'**
  String get falcPdfMetricParamUpper;

  /// No description provided for @falcPdfValueUpper.
  ///
  /// In en, this message translates to:
  /// **'VALUE'**
  String get falcPdfValueUpper;

  /// No description provided for @falcPdfInput.
  ///
  /// In en, this message translates to:
  /// **'Input'**
  String get falcPdfInput;

  /// No description provided for @falcPdfResult.
  ///
  /// In en, this message translates to:
  /// **'Result'**
  String get falcPdfResult;

  /// No description provided for @falcPdfBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Breakdown'**
  String get falcPdfBreakdown;

  /// No description provided for @falcPdfRepaymentSchedule.
  ///
  /// In en, this message translates to:
  /// **'Repayment Schedule'**
  String get falcPdfRepaymentSchedule;

  /// No description provided for @falcPdfFooterGenerated.
  ///
  /// In en, this message translates to:
  /// **'Generated {date} | CLIKS Personal Finance'**
  String falcPdfFooterGenerated(String date);

  /// No description provided for @falcPdfPageOf.
  ///
  /// In en, this message translates to:
  /// **'Page {page} of {total}'**
  String falcPdfPageOf(int page, int total);

  /// No description provided for @falcPdfPeriodAllDates.
  ///
  /// In en, this message translates to:
  /// **'Period: All Dates'**
  String get falcPdfPeriodAllDates;

  /// No description provided for @falcPdfScheduleRow.
  ///
  /// In en, this message translates to:
  /// **'EMI: {emi}; Principal Paid: {principal}; Interest Paid: {interest}; Balance: {balance}'**
  String falcPdfScheduleRow(
    String emi,
    String interest,
    String principal,
    String balance,
  );

  /// No description provided for @falcCsvCalculator.
  ///
  /// In en, this message translates to:
  /// **'Calculator'**
  String get falcCsvCalculator;

  /// No description provided for @falcCsvSection.
  ///
  /// In en, this message translates to:
  /// **'Section'**
  String get falcCsvSection;

  /// No description provided for @falcCsvInputs.
  ///
  /// In en, this message translates to:
  /// **'Inputs'**
  String get falcCsvInputs;

  /// No description provided for @falcCsvResults.
  ///
  /// In en, this message translates to:
  /// **'Results'**
  String get falcCsvResults;

  /// No description provided for @falcCsvExplanation.
  ///
  /// In en, this message translates to:
  /// **'Explanation'**
  String get falcCsvExplanation;

  /// No description provided for @falcCsvAssumptions.
  ///
  /// In en, this message translates to:
  /// **'Assumptions'**
  String get falcCsvAssumptions;

  /// No description provided for @falcCalcEmiTitle.
  ///
  /// In en, this message translates to:
  /// **'EMI Calculator'**
  String get falcCalcEmiTitle;

  /// No description provided for @falcCalcEmiDesc.
  ///
  /// In en, this message translates to:
  /// **'Calculate monthly loan EMI, total interest and repayment schedule.'**
  String get falcCalcEmiDesc;

  /// No description provided for @falcCalcHomeLoanTitle.
  ///
  /// In en, this message translates to:
  /// **'Home Loan Calculator'**
  String get falcCalcHomeLoanTitle;

  /// No description provided for @falcCalcHomeLoanDesc.
  ///
  /// In en, this message translates to:
  /// **'Calculate home loan EMI, total interest and amortization.'**
  String get falcCalcHomeLoanDesc;

  /// No description provided for @falcCalcVehicleLoanTitle.
  ///
  /// In en, this message translates to:
  /// **'Vehicle Loan Calculator'**
  String get falcCalcVehicleLoanTitle;

  /// No description provided for @falcCalcVehicleLoanDesc.
  ///
  /// In en, this message translates to:
  /// **'Calculate car and bike loan monthly EMIs and interest.'**
  String get falcCalcVehicleLoanDesc;

  /// No description provided for @falcCalcLoanInterestTitle.
  ///
  /// In en, this message translates to:
  /// **'Loan Interest Calculator'**
  String get falcCalcLoanInterestTitle;

  /// No description provided for @falcCalcLoanInterestDesc.
  ///
  /// In en, this message translates to:
  /// **'Calculate total loan interest and effective borrowing cost.'**
  String get falcCalcLoanInterestDesc;

  /// No description provided for @falcCalcLoanEligibilityTitle.
  ///
  /// In en, this message translates to:
  /// **'Loan Eligibility Calculator'**
  String get falcCalcLoanEligibilityTitle;

  /// No description provided for @falcCalcLoanEligibilityDesc.
  ///
  /// In en, this message translates to:
  /// **'Estimate loan eligibility based on income and existing obligations.'**
  String get falcCalcLoanEligibilityDesc;

  /// No description provided for @falcCalcLoanPrepaymentTitle.
  ///
  /// In en, this message translates to:
  /// **'Loan Prepayment Calculator'**
  String get falcCalcLoanPrepaymentTitle;

  /// No description provided for @falcCalcLoanPrepaymentDesc.
  ///
  /// In en, this message translates to:
  /// **'Calculate interest savings through additional monthly repayments.'**
  String get falcCalcLoanPrepaymentDesc;

  /// No description provided for @falcCalcLoanComparisonTitle.
  ///
  /// In en, this message translates to:
  /// **'Loan Comparison Calculator'**
  String get falcCalcLoanComparisonTitle;

  /// No description provided for @falcCalcLoanComparisonDesc.
  ///
  /// In en, this message translates to:
  /// **'Compare two loan offers side by side on EMI and total interest.'**
  String get falcCalcLoanComparisonDesc;

  /// No description provided for @falcCalcLoanProcFeeTitle.
  ///
  /// In en, this message translates to:
  /// **'Loan Processing Fee Calculator'**
  String get falcCalcLoanProcFeeTitle;

  /// No description provided for @falcCalcLoanProcFeeDesc.
  ///
  /// In en, this message translates to:
  /// **'Estimate loan fees, taxes, other charges and net disbursement.'**
  String get falcCalcLoanProcFeeDesc;

  /// No description provided for @falcCalcDtiTitle.
  ///
  /// In en, this message translates to:
  /// **'Debt-to-Income Calculator'**
  String get falcCalcDtiTitle;

  /// No description provided for @falcCalcDtiDesc.
  ///
  /// In en, this message translates to:
  /// **'Calculate the percentage of monthly income used for debt repayments.'**
  String get falcCalcDtiDesc;

  /// No description provided for @falcCalcCreditPayoffTitle.
  ///
  /// In en, this message translates to:
  /// **'Credit Card Payoff Calculator'**
  String get falcCalcCreditPayoffTitle;

  /// No description provided for @falcCalcCreditPayoffDesc.
  ///
  /// In en, this message translates to:
  /// **'Estimate credit card debt repayment duration and total interest.'**
  String get falcCalcCreditPayoffDesc;

  /// No description provided for @falcCalcCreditMinTitle.
  ///
  /// In en, this message translates to:
  /// **'Credit Card Minimum Payment Calculator'**
  String get falcCalcCreditMinTitle;

  /// No description provided for @falcCalcCreditMinDesc.
  ///
  /// In en, this message translates to:
  /// **'Estimate card payoff using your minimum-payment percentage and floor.'**
  String get falcCalcCreditMinDesc;

  /// No description provided for @falcCalcCreditUtilTitle.
  ///
  /// In en, this message translates to:
  /// **'Credit Card Utilization Calculator'**
  String get falcCalcCreditUtilTitle;

  /// No description provided for @falcCalcCreditUtilDesc.
  ///
  /// In en, this message translates to:
  /// **'Calculate your credit utilization and remaining available limit.'**
  String get falcCalcCreditUtilDesc;

  /// No description provided for @falcCalcSipTitle.
  ///
  /// In en, this message translates to:
  /// **'SIP Calculator'**
  String get falcCalcSipTitle;

  /// No description provided for @falcCalcSipDesc.
  ///
  /// In en, this message translates to:
  /// **'Calculate estimated future value of monthly SIP investments.'**
  String get falcCalcSipDesc;

  /// No description provided for @falcCalcLumpsumTitle.
  ///
  /// In en, this message translates to:
  /// **'Lumpsum Calculator'**
  String get falcCalcLumpsumTitle;

  /// No description provided for @falcCalcLumpsumDesc.
  ///
  /// In en, this message translates to:
  /// **'Calculate future value of one-time lumpsum investments.'**
  String get falcCalcLumpsumDesc;

  /// No description provided for @falcCalcFdTitle.
  ///
  /// In en, this message translates to:
  /// **'FD Calculator'**
  String get falcCalcFdTitle;

  /// No description provided for @falcCalcFdDesc.
  ///
  /// In en, this message translates to:
  /// **'Calculate fixed deposit maturity amount and guaranteed interest.'**
  String get falcCalcFdDesc;

  /// No description provided for @falcCalcRdTitle.
  ///
  /// In en, this message translates to:
  /// **'RD Calculator'**
  String get falcCalcRdTitle;

  /// No description provided for @falcCalcRdDesc.
  ///
  /// In en, this message translates to:
  /// **'Calculate recurring deposit maturity amount and interest earned.'**
  String get falcCalcRdDesc;

  /// No description provided for @falcCalcPpfTitle.
  ///
  /// In en, this message translates to:
  /// **'PPF Calculator'**
  String get falcCalcPpfTitle;

  /// No description provided for @falcCalcPpfDesc.
  ///
  /// In en, this message translates to:
  /// **'Calculate estimated Public Provident Fund maturity and tax-free returns.'**
  String get falcCalcPpfDesc;

  /// No description provided for @falcCalcNpsTitle.
  ///
  /// In en, this message translates to:
  /// **'NPS Calculator'**
  String get falcCalcNpsTitle;

  /// No description provided for @falcCalcNpsDesc.
  ///
  /// In en, this message translates to:
  /// **'Estimate National Pension System corpus, lumpsum and annuity.'**
  String get falcCalcNpsDesc;

  /// No description provided for @falcCalcEpfTitle.
  ///
  /// In en, this message translates to:
  /// **'EPF Calculator'**
  String get falcCalcEpfTitle;

  /// No description provided for @falcCalcEpfDesc.
  ///
  /// In en, this message translates to:
  /// **'Calculate estimated Employee Provident Fund retirement corpus.'**
  String get falcCalcEpfDesc;

  /// No description provided for @falcCalcSimpleIntTitle.
  ///
  /// In en, this message translates to:
  /// **'Simple Interest Calculator'**
  String get falcCalcSimpleIntTitle;

  /// No description provided for @falcCalcSimpleIntDesc.
  ///
  /// In en, this message translates to:
  /// **'Calculate simple interest and total maturity value.'**
  String get falcCalcSimpleIntDesc;

  /// No description provided for @falcCalcCompIntTitle.
  ///
  /// In en, this message translates to:
  /// **'Compound Interest Calculator'**
  String get falcCalcCompIntTitle;

  /// No description provided for @falcCalcCompIntDesc.
  ///
  /// In en, this message translates to:
  /// **'Calculate compound interest across customizable compounding frequencies.'**
  String get falcCalcCompIntDesc;

  /// No description provided for @falcCalcCagrTitle.
  ///
  /// In en, this message translates to:
  /// **'CAGR Calculator'**
  String get falcCalcCagrTitle;

  /// No description provided for @falcCalcCagrDesc.
  ///
  /// In en, this message translates to:
  /// **'Calculate annualized compound growth rate of investments.'**
  String get falcCalcCagrDesc;

  /// No description provided for @falcCalcRoiTitle.
  ///
  /// In en, this message translates to:
  /// **'ROI Calculator'**
  String get falcCalcRoiTitle;

  /// No description provided for @falcCalcRoiDesc.
  ///
  /// In en, this message translates to:
  /// **'Calculate percentage return on investment and net gain.'**
  String get falcCalcRoiDesc;

  /// No description provided for @falcCalcSwpTitle.
  ///
  /// In en, this message translates to:
  /// **'SWP Calculator'**
  String get falcCalcSwpTitle;

  /// No description provided for @falcCalcSwpDesc.
  ///
  /// In en, this message translates to:
  /// **'Calculate systematic monthly withdrawals and remaining corpus.'**
  String get falcCalcSwpDesc;

  /// No description provided for @falcCalcChitTitle.
  ///
  /// In en, this message translates to:
  /// **'Chit Fund Calculator'**
  String get falcCalcChitTitle;

  /// No description provided for @falcCalcChitDesc.
  ///
  /// In en, this message translates to:
  /// **'Estimate chit contributions, dividend and payout using your assumptions.'**
  String get falcCalcChitDesc;

  /// No description provided for @falcCalcIncomeTaxTitle.
  ///
  /// In en, this message translates to:
  /// **'Income Tax Calculator'**
  String get falcCalcIncomeTaxTitle;

  /// No description provided for @falcCalcIncomeTaxDesc.
  ///
  /// In en, this message translates to:
  /// **'Estimate annual Indian income tax using verified FY slabs.'**
  String get falcCalcIncomeTaxDesc;

  /// No description provided for @falcCalcTaxRegimeTitle.
  ///
  /// In en, this message translates to:
  /// **'Old vs New Regime Calculator'**
  String get falcCalcTaxRegimeTitle;

  /// No description provided for @falcCalcTaxRegimeDesc.
  ///
  /// In en, this message translates to:
  /// **'Compare Indian income tax liabilities under both regimes.'**
  String get falcCalcTaxRegimeDesc;

  /// No description provided for @falcCalcGstTitle.
  ///
  /// In en, this message translates to:
  /// **'GST Calculator'**
  String get falcCalcGstTitle;

  /// No description provided for @falcCalcGstDesc.
  ///
  /// In en, this message translates to:
  /// **'Calculate GST-inclusive and GST-exclusive amounts with CGST/SGST split.'**
  String get falcCalcGstDesc;

  /// No description provided for @falcCalcTdsTitle.
  ///
  /// In en, this message translates to:
  /// **'TDS Calculator'**
  String get falcCalcTdsTitle;

  /// No description provided for @falcCalcTdsDesc.
  ///
  /// In en, this message translates to:
  /// **'Estimate tax deduction at source and net payable amount.'**
  String get falcCalcTdsDesc;

  /// No description provided for @falcCalcHraTitle.
  ///
  /// In en, this message translates to:
  /// **'HRA Calculator'**
  String get falcCalcHraTitle;

  /// No description provided for @falcCalcHraDesc.
  ///
  /// In en, this message translates to:
  /// **'Calculate eligible Section 10(13A) HRA tax exemption.'**
  String get falcCalcHraDesc;

  /// No description provided for @falcCalcSalaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Salary Calculator'**
  String get falcCalcSalaryTitle;

  /// No description provided for @falcCalcSalaryDesc.
  ///
  /// In en, this message translates to:
  /// **'Calculate gross CTC and estimated monthly take-home salary.'**
  String get falcCalcSalaryDesc;

  /// No description provided for @falcCalcSalaryHikeTitle.
  ///
  /// In en, this message translates to:
  /// **'Salary Hike Calculator'**
  String get falcCalcSalaryHikeTitle;

  /// No description provided for @falcCalcSalaryHikeDesc.
  ///
  /// In en, this message translates to:
  /// **'Calculate salary increment amount and revised CTC.'**
  String get falcCalcSalaryHikeDesc;

  /// No description provided for @falcCalcGratuityTitle.
  ///
  /// In en, this message translates to:
  /// **'Gratuity Calculator'**
  String get falcCalcGratuityTitle;

  /// No description provided for @falcCalcGratuityDesc.
  ///
  /// In en, this message translates to:
  /// **'Calculate eligible gratuity under the Payment of Gratuity Act.'**
  String get falcCalcGratuityDesc;

  /// No description provided for @falcCalcLeaveDedTitle.
  ///
  /// In en, this message translates to:
  /// **'Leave Deduction Calculator'**
  String get falcCalcLeaveDedTitle;

  /// No description provided for @falcCalcLeaveDedDesc.
  ///
  /// In en, this message translates to:
  /// **'Calculate unpaid leave salary deductions using your company policy.'**
  String get falcCalcLeaveDedDesc;

  /// No description provided for @falcCalcRetirementTitle.
  ///
  /// In en, this message translates to:
  /// **'Retirement & Future Wealth Planner'**
  String get falcCalcRetirementTitle;

  /// No description provided for @falcCalcRetirementDesc.
  ///
  /// In en, this message translates to:
  /// **'Project your retirement savings and estimate the corpus needed to fund retirement.'**
  String get falcCalcRetirementDesc;

  /// No description provided for @falcCalcHomeAffordTitle.
  ///
  /// In en, this message translates to:
  /// **'Home Affordability Calculator'**
  String get falcCalcHomeAffordTitle;

  /// No description provided for @falcCalcHomeAffordDesc.
  ///
  /// In en, this message translates to:
  /// **'Estimate affordable home price based on income and down payment.'**
  String get falcCalcHomeAffordDesc;

  /// No description provided for @falcCalcNetWorthTitle.
  ///
  /// In en, this message translates to:
  /// **'Net Worth Calculator'**
  String get falcCalcNetWorthTitle;

  /// No description provided for @falcCalcNetWorthDesc.
  ///
  /// In en, this message translates to:
  /// **'Calculate total assets minus total liabilities.'**
  String get falcCalcNetWorthDesc;

  /// No description provided for @falcCalcMonthlyBudgetTitle.
  ///
  /// In en, this message translates to:
  /// **'Monthly Budget Calculator'**
  String get falcCalcMonthlyBudgetTitle;

  /// No description provided for @falcCalcMonthlyBudgetDesc.
  ///
  /// In en, this message translates to:
  /// **'Analyze Needs, Wants, and Savings allocation against income.'**
  String get falcCalcMonthlyBudgetDesc;

  /// No description provided for @falcCalcFinSimTitle.
  ///
  /// In en, this message translates to:
  /// **'Financial Simulator'**
  String get falcCalcFinSimTitle;

  /// No description provided for @falcCalcFinSimDesc.
  ///
  /// In en, this message translates to:
  /// **'Compare a cash purchase and EMI financing against your next 30 days of cash flow.'**
  String get falcCalcFinSimDesc;

  /// No description provided for @falcCalcPriceCompTitle.
  ///
  /// In en, this message translates to:
  /// **'Price Comparison Calculator'**
  String get falcCalcPriceCompTitle;

  /// No description provided for @falcCalcPriceCompDesc.
  ///
  /// In en, this message translates to:
  /// **'Compare unit prices across two package sizes to find better value.'**
  String get falcCalcPriceCompDesc;

  /// No description provided for @falcCalcElecCostTitle.
  ///
  /// In en, this message translates to:
  /// **'Electricity Cost Calculator'**
  String get falcCalcElecCostTitle;

  /// No description provided for @falcCalcElecCostDesc.
  ///
  /// In en, this message translates to:
  /// **'Calculate daily and monthly appliance electricity costs.'**
  String get falcCalcElecCostDesc;

  /// No description provided for @falcCalcFuelCostTitle.
  ///
  /// In en, this message translates to:
  /// **'Fuel Cost Calculator'**
  String get falcCalcFuelCostTitle;

  /// No description provided for @falcCalcFuelCostDesc.
  ///
  /// In en, this message translates to:
  /// **'Calculate daily, monthly and annual commuting fuel expenses.'**
  String get falcCalcFuelCostDesc;

  /// No description provided for @falcCalcPercentageTitle.
  ///
  /// In en, this message translates to:
  /// **'Percentage Calculator'**
  String get falcCalcPercentageTitle;

  /// No description provided for @falcCalcPercentageDesc.
  ///
  /// In en, this message translates to:
  /// **'Perform quick percentage-of and ratio percentage calculations.'**
  String get falcCalcPercentageDesc;

  /// No description provided for @falcCalcDiscountTitle.
  ///
  /// In en, this message translates to:
  /// **'Discount Calculator'**
  String get falcCalcDiscountTitle;

  /// No description provided for @falcCalcDiscountDesc.
  ///
  /// In en, this message translates to:
  /// **'Calculate final price and savings after percentage discount.'**
  String get falcCalcDiscountDesc;

  /// No description provided for @falcCalcGoldTitle.
  ///
  /// In en, this message translates to:
  /// **'Gold Purchase Calculator'**
  String get falcCalcGoldTitle;

  /// No description provided for @falcCalcGoldDesc.
  ///
  /// In en, this message translates to:
  /// **'Estimate gold value, making and wastage charges, GST and final price.'**
  String get falcCalcGoldDesc;

  /// No description provided for @falcCalcCurrencyTitle.
  ///
  /// In en, this message translates to:
  /// **'Currency Converter'**
  String get falcCalcCurrencyTitle;

  /// No description provided for @falcCalcCurrencyDesc.
  ///
  /// In en, this message translates to:
  /// **'Convert amounts between currencies using a user-entered exchange rate.'**
  String get falcCalcCurrencyDesc;

  /// No description provided for @falcOptMonths.
  ///
  /// In en, this message translates to:
  /// **'Months'**
  String get falcOptMonths;

  /// No description provided for @falcOptYears.
  ///
  /// In en, this message translates to:
  /// **'Years'**
  String get falcOptYears;

  /// No description provided for @falcOptCash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get falcOptCash;

  /// No description provided for @falcOptPercentage.
  ///
  /// In en, this message translates to:
  /// **'Percentage'**
  String get falcOptPercentage;

  /// No description provided for @falcOptFlatAmount.
  ///
  /// In en, this message translates to:
  /// **'Flat Amount'**
  String get falcOptFlatAmount;

  /// No description provided for @falcOptDeductedFromLoan.
  ///
  /// In en, this message translates to:
  /// **'Deducted from loan'**
  String get falcOptDeductedFromLoan;

  /// No description provided for @falcOptPaidSeparately.
  ///
  /// In en, this message translates to:
  /// **'Paid separately'**
  String get falcOptPaidSeparately;

  /// No description provided for @falcOptYearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get falcOptYearly;

  /// No description provided for @falcOptHalfYearly.
  ///
  /// In en, this message translates to:
  /// **'Half-Yearly'**
  String get falcOptHalfYearly;

  /// No description provided for @falcOptQuarterly.
  ///
  /// In en, this message translates to:
  /// **'Quarterly'**
  String get falcOptQuarterly;

  /// No description provided for @falcOptMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get falcOptMonthly;

  /// No description provided for @falcOptAddGst.
  ///
  /// In en, this message translates to:
  /// **'Add GST (Exclusive)'**
  String get falcOptAddGst;

  /// No description provided for @falcOptRemoveGst.
  ///
  /// In en, this message translates to:
  /// **'Remove GST (Inclusive)'**
  String get falcOptRemoveGst;

  /// No description provided for @falcOptMetroCity.
  ///
  /// In en, this message translates to:
  /// **'Metro (Delhi/Mumbai/Kolkata/Chennai)'**
  String get falcOptMetroCity;

  /// No description provided for @falcOptNonMetroCity.
  ///
  /// In en, this message translates to:
  /// **'Non-Metro City'**
  String get falcOptNonMetroCity;

  /// No description provided for @falcOptPctGoldValue.
  ///
  /// In en, this message translates to:
  /// **'Percentage of gold value'**
  String get falcOptPctGoldValue;

  /// No description provided for @falcOptFixedAmount.
  ///
  /// In en, this message translates to:
  /// **'Fixed amount'**
  String get falcOptFixedAmount;

  /// No description provided for @falcOptPctAofB.
  ///
  /// In en, this message translates to:
  /// **'What is A% of B?'**
  String get falcOptPctAofB;

  /// No description provided for @falcOptRatioPct.
  ///
  /// In en, this message translates to:
  /// **'A is what % of B?'**
  String get falcOptRatioPct;

  /// No description provided for @falcLblLoanAmount.
  ///
  /// In en, this message translates to:
  /// **'Loan Amount'**
  String get falcLblLoanAmount;

  /// No description provided for @falcLblHomeLoanAmount.
  ///
  /// In en, this message translates to:
  /// **'Home Loan Amount'**
  String get falcLblHomeLoanAmount;

  /// No description provided for @falcLblVehicleLoanAmount.
  ///
  /// In en, this message translates to:
  /// **'Vehicle Loan Amount'**
  String get falcLblVehicleLoanAmount;

  /// No description provided for @falcLblLoanPrincipal.
  ///
  /// In en, this message translates to:
  /// **'Loan Principal'**
  String get falcLblLoanPrincipal;

  /// No description provided for @falcLblPrincipalAmount.
  ///
  /// In en, this message translates to:
  /// **'Principal Amount'**
  String get falcLblPrincipalAmount;

  /// No description provided for @falcLblMonthlyEmi.
  ///
  /// In en, this message translates to:
  /// **'Monthly EMI'**
  String get falcLblMonthlyEmi;

  /// No description provided for @falcLblTotalInterest.
  ///
  /// In en, this message translates to:
  /// **'Total Interest'**
  String get falcLblTotalInterest;

  /// No description provided for @falcLblTotalRepayment.
  ///
  /// In en, this message translates to:
  /// **'Total Repayment'**
  String get falcLblTotalRepayment;

  /// No description provided for @falcLblTotalPayment.
  ///
  /// In en, this message translates to:
  /// **'Total Payment'**
  String get falcLblTotalPayment;

  /// No description provided for @falcLblTotalPayments.
  ///
  /// In en, this message translates to:
  /// **'Total Payments'**
  String get falcLblTotalPayments;

  /// No description provided for @falcLblLoanTenure.
  ///
  /// In en, this message translates to:
  /// **'Loan Tenure'**
  String get falcLblLoanTenure;

  /// No description provided for @falcLblTenureUnit.
  ///
  /// In en, this message translates to:
  /// **'Tenure Unit'**
  String get falcLblTenureUnit;

  /// No description provided for @falcLblTenureYears.
  ///
  /// In en, this message translates to:
  /// **'Tenure (Years)'**
  String get falcLblTenureYears;

  /// No description provided for @falcLblTenureMonths.
  ///
  /// In en, this message translates to:
  /// **'Tenure (Months)'**
  String get falcLblTenureMonths;

  /// No description provided for @falcLblDurationYears.
  ///
  /// In en, this message translates to:
  /// **'Duration (Years)'**
  String get falcLblDurationYears;

  /// No description provided for @falcLblDurationMonths.
  ///
  /// In en, this message translates to:
  /// **'Duration (Months)'**
  String get falcLblDurationMonths;

  /// No description provided for @falcLblTimeYears.
  ///
  /// In en, this message translates to:
  /// **'Time (Years)'**
  String get falcLblTimeYears;

  /// No description provided for @falcLblEffectiveCostPct.
  ///
  /// In en, this message translates to:
  /// **'Effective Cost %'**
  String get falcLblEffectiveCostPct;

  /// No description provided for @falcLblEligibleLoanAmount.
  ///
  /// In en, this message translates to:
  /// **'Eligible Loan Amount'**
  String get falcLblEligibleLoanAmount;

  /// No description provided for @falcLblMaxAffordableEmi.
  ///
  /// In en, this message translates to:
  /// **'Max Affordable EMI'**
  String get falcLblMaxAffordableEmi;

  /// No description provided for @falcLblFoirRatioApplied.
  ///
  /// In en, this message translates to:
  /// **'FOIR Ratio Applied'**
  String get falcLblFoirRatioApplied;

  /// No description provided for @falcLblGrossMonthlyIncome.
  ///
  /// In en, this message translates to:
  /// **'Gross Monthly Income'**
  String get falcLblGrossMonthlyIncome;

  /// No description provided for @falcLblExistingMonthlyEmis.
  ///
  /// In en, this message translates to:
  /// **'Existing Monthly EMIs'**
  String get falcLblExistingMonthlyEmis;

  /// No description provided for @falcLblFoirLimitPct.
  ///
  /// In en, this message translates to:
  /// **'FOIR Limit (%)'**
  String get falcLblFoirLimitPct;

  /// No description provided for @falcLblInterestSaved.
  ///
  /// In en, this message translates to:
  /// **'Interest Saved'**
  String get falcLblInterestSaved;

  /// No description provided for @falcLblMonthsSaved.
  ///
  /// In en, this message translates to:
  /// **'Months Saved'**
  String get falcLblMonthsSaved;

  /// No description provided for @falcLblRegularMonthlyEmi.
  ///
  /// In en, this message translates to:
  /// **'Regular Monthly EMI'**
  String get falcLblRegularMonthlyEmi;

  /// No description provided for @falcLblNewInterest.
  ///
  /// In en, this message translates to:
  /// **'New Interest'**
  String get falcLblNewInterest;

  /// No description provided for @falcLblOriginalLoanTenure.
  ///
  /// In en, this message translates to:
  /// **'Original Loan Tenure'**
  String get falcLblOriginalLoanTenure;

  /// No description provided for @falcLblNewPayoffDuration.
  ///
  /// In en, this message translates to:
  /// **'New Payoff Duration'**
  String get falcLblNewPayoffDuration;

  /// No description provided for @falcLblExtraMonthlyPrepay.
  ///
  /// In en, this message translates to:
  /// **'Extra Monthly Prepayment'**
  String get falcLblExtraMonthlyPrepay;

  /// No description provided for @falcLblBetterOption.
  ///
  /// In en, this message translates to:
  /// **'Better Option'**
  String get falcLblBetterOption;

  /// No description provided for @falcLblLoanA.
  ///
  /// In en, this message translates to:
  /// **'Loan A'**
  String get falcLblLoanA;

  /// No description provided for @falcLblLoanB.
  ///
  /// In en, this message translates to:
  /// **'Loan B'**
  String get falcLblLoanB;

  /// No description provided for @falcLblBothEqual.
  ///
  /// In en, this message translates to:
  /// **'Both Equal'**
  String get falcLblBothEqual;

  /// No description provided for @falcLblLoanAEmi.
  ///
  /// In en, this message translates to:
  /// **'Loan A EMI'**
  String get falcLblLoanAEmi;

  /// No description provided for @falcLblLoanBEmi.
  ///
  /// In en, this message translates to:
  /// **'Loan B EMI'**
  String get falcLblLoanBEmi;

  /// No description provided for @falcLblLoanATotalInt.
  ///
  /// In en, this message translates to:
  /// **'Loan A Total Interest'**
  String get falcLblLoanATotalInt;

  /// No description provided for @falcLblLoanBTotalInt.
  ///
  /// In en, this message translates to:
  /// **'Loan B Total Interest'**
  String get falcLblLoanBTotalInt;

  /// No description provided for @falcLblLoanATotalRepay.
  ///
  /// In en, this message translates to:
  /// **'Loan A Total Repayment'**
  String get falcLblLoanATotalRepay;

  /// No description provided for @falcLblLoanBTotalRepay.
  ///
  /// In en, this message translates to:
  /// **'Loan B Total Repayment'**
  String get falcLblLoanBTotalRepay;

  /// No description provided for @falcLblLoanAPrincipal.
  ///
  /// In en, this message translates to:
  /// **'Loan A Principal'**
  String get falcLblLoanAPrincipal;

  /// No description provided for @falcLblLoanARate.
  ///
  /// In en, this message translates to:
  /// **'Loan A Rate (%)'**
  String get falcLblLoanARate;

  /// No description provided for @falcLblLoanATenure.
  ///
  /// In en, this message translates to:
  /// **'Loan A Tenure'**
  String get falcLblLoanATenure;

  /// No description provided for @falcLblLoanATenureUnit.
  ///
  /// In en, this message translates to:
  /// **'Loan A Tenure Unit'**
  String get falcLblLoanATenureUnit;

  /// No description provided for @falcLblLoanBPrincipal.
  ///
  /// In en, this message translates to:
  /// **'Loan B Principal'**
  String get falcLblLoanBPrincipal;

  /// No description provided for @falcLblLoanBRate.
  ///
  /// In en, this message translates to:
  /// **'Loan B Rate (%)'**
  String get falcLblLoanBRate;

  /// No description provided for @falcLblLoanBTenure.
  ///
  /// In en, this message translates to:
  /// **'Loan B Tenure'**
  String get falcLblLoanBTenure;

  /// No description provided for @falcLblLoanBTenureUnit.
  ///
  /// In en, this message translates to:
  /// **'Loan B Tenure Unit'**
  String get falcLblLoanBTenureUnit;

  /// No description provided for @falcLblProcessingFee.
  ///
  /// In en, this message translates to:
  /// **'Processing Fee'**
  String get falcLblProcessingFee;

  /// No description provided for @falcLblProcessingFeeType.
  ///
  /// In en, this message translates to:
  /// **'Processing Fee Type'**
  String get falcLblProcessingFeeType;

  /// No description provided for @falcLblTaxOnProcFee.
  ///
  /// In en, this message translates to:
  /// **'Tax on Processing Fee'**
  String get falcLblTaxOnProcFee;

  /// No description provided for @falcLblTaxOnProcFeePct.
  ///
  /// In en, this message translates to:
  /// **'Tax on Processing Fee (%)'**
  String get falcLblTaxOnProcFeePct;

  /// No description provided for @falcLblOtherCharges.
  ///
  /// In en, this message translates to:
  /// **'Other Charges'**
  String get falcLblOtherCharges;

  /// No description provided for @falcLblFeePaymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Fee Payment Method'**
  String get falcLblFeePaymentMethod;

  /// No description provided for @falcLblTotalCharges.
  ///
  /// In en, this message translates to:
  /// **'Total Charges'**
  String get falcLblTotalCharges;

  /// No description provided for @falcLblNetLoanDisbursement.
  ///
  /// In en, this message translates to:
  /// **'Net Loan Disbursement'**
  String get falcLblNetLoanDisbursement;

  /// No description provided for @falcLblDtiRatio.
  ///
  /// In en, this message translates to:
  /// **'Debt-to-Income Ratio'**
  String get falcLblDtiRatio;

  /// No description provided for @falcLblTotalMonthlyDebtPay.
  ///
  /// In en, this message translates to:
  /// **'Total Monthly Debt Payments'**
  String get falcLblTotalMonthlyDebtPay;

  /// No description provided for @falcLblRemainingIncome.
  ///
  /// In en, this message translates to:
  /// **'Remaining Income'**
  String get falcLblRemainingIncome;

  /// No description provided for @falcLblMonthlyDebt.
  ///
  /// In en, this message translates to:
  /// **'Monthly Debt'**
  String get falcLblMonthlyDebt;

  /// No description provided for @falcLblMonthlyIncome.
  ///
  /// In en, this message translates to:
  /// **'Monthly Income'**
  String get falcLblMonthlyIncome;

  /// No description provided for @falcLblRiskBand.
  ///
  /// In en, this message translates to:
  /// **'Risk Band'**
  String get falcLblRiskBand;

  /// No description provided for @falcLblLowRisk.
  ///
  /// In en, this message translates to:
  /// **'Low Risk'**
  String get falcLblLowRisk;

  /// No description provided for @falcLblModerateRisk.
  ///
  /// In en, this message translates to:
  /// **'Moderate Risk'**
  String get falcLblModerateRisk;

  /// No description provided for @falcLblElevatedRisk.
  ///
  /// In en, this message translates to:
  /// **'Elevated Risk'**
  String get falcLblElevatedRisk;

  /// No description provided for @falcLblHighRisk.
  ///
  /// In en, this message translates to:
  /// **'High Risk'**
  String get falcLblHighRisk;

  /// No description provided for @falcLblCardBalance.
  ///
  /// In en, this message translates to:
  /// **'Card Balance'**
  String get falcLblCardBalance;

  /// No description provided for @falcLblOutstandingCardBal.
  ///
  /// In en, this message translates to:
  /// **'Outstanding Card Balance'**
  String get falcLblOutstandingCardBal;

  /// No description provided for @falcLblFixedMonthlyPay.
  ///
  /// In en, this message translates to:
  /// **'Fixed Monthly Payment'**
  String get falcLblFixedMonthlyPay;

  /// No description provided for @falcLblMonthsToPayOff.
  ///
  /// In en, this message translates to:
  /// **'Months to Pay Off'**
  String get falcLblMonthsToPayOff;

  /// No description provided for @falcLblEstPayoffDuration.
  ///
  /// In en, this message translates to:
  /// **'Estimated Payoff Duration'**
  String get falcLblEstPayoffDuration;

  /// No description provided for @falcLblMinPayPct.
  ///
  /// In en, this message translates to:
  /// **'Minimum Payment (%)'**
  String get falcLblMinPayPct;

  /// No description provided for @falcLblMinPayAmount.
  ///
  /// In en, this message translates to:
  /// **'Minimum Payment Amount'**
  String get falcLblMinPayAmount;

  /// No description provided for @falcLblCreditUtilization.
  ///
  /// In en, this message translates to:
  /// **'Credit Utilization'**
  String get falcLblCreditUtilization;

  /// No description provided for @falcLblAvailableLimit.
  ///
  /// In en, this message translates to:
  /// **'Available Limit'**
  String get falcLblAvailableLimit;

  /// No description provided for @falcLblUsedCredit.
  ///
  /// In en, this message translates to:
  /// **'Used Credit'**
  String get falcLblUsedCredit;

  /// No description provided for @falcLblTotalCreditLimit.
  ///
  /// In en, this message translates to:
  /// **'Total Credit Limit'**
  String get falcLblTotalCreditLimit;

  /// No description provided for @falcLblMonthlyInvestment.
  ///
  /// In en, this message translates to:
  /// **'Monthly Investment'**
  String get falcLblMonthlyInvestment;

  /// No description provided for @falcLblMonthlySipAmount.
  ///
  /// In en, this message translates to:
  /// **'Monthly SIP Amount'**
  String get falcLblMonthlySipAmount;

  /// No description provided for @falcLblExpectedReturnPa.
  ///
  /// In en, this message translates to:
  /// **'Expected Return (% p.a.)'**
  String get falcLblExpectedReturnPa;

  /// No description provided for @falcLblExpectedReturnPct.
  ///
  /// In en, this message translates to:
  /// **'Expected Return (%)'**
  String get falcLblExpectedReturnPct;

  /// No description provided for @falcLblMaturityAmount.
  ///
  /// In en, this message translates to:
  /// **'Maturity Amount'**
  String get falcLblMaturityAmount;

  /// No description provided for @falcLblTotalInvested.
  ///
  /// In en, this message translates to:
  /// **'Total Invested'**
  String get falcLblTotalInvested;

  /// No description provided for @falcLblTotalInvestedAmt.
  ///
  /// In en, this message translates to:
  /// **'Total Invested Amount'**
  String get falcLblTotalInvestedAmt;

  /// No description provided for @falcLblEstimatedReturns.
  ///
  /// In en, this message translates to:
  /// **'Estimated Returns'**
  String get falcLblEstimatedReturns;

  /// No description provided for @falcLblLumpsumAmount.
  ///
  /// In en, this message translates to:
  /// **'Lumpsum Amount'**
  String get falcLblLumpsumAmount;

  /// No description provided for @falcLblDepositAmount.
  ///
  /// In en, this message translates to:
  /// **'Deposit Amount'**
  String get falcLblDepositAmount;

  /// No description provided for @falcLblCompoundingFreq.
  ///
  /// In en, this message translates to:
  /// **'Compounding Frequency'**
  String get falcLblCompoundingFreq;

  /// No description provided for @falcLblMaturityGuaranteed.
  ///
  /// In en, this message translates to:
  /// **'Maturity Amount (Guaranteed)'**
  String get falcLblMaturityGuaranteed;

  /// No description provided for @falcLblInterestEarned.
  ///
  /// In en, this message translates to:
  /// **'Interest Earned'**
  String get falcLblInterestEarned;

  /// No description provided for @falcLblMonthlyDeposit.
  ///
  /// In en, this message translates to:
  /// **'Monthly Deposit'**
  String get falcLblMonthlyDeposit;

  /// No description provided for @falcLblTotalDeposited.
  ///
  /// In en, this message translates to:
  /// **'Total Deposited'**
  String get falcLblTotalDeposited;

  /// No description provided for @falcLblPrincipalDeposited.
  ///
  /// In en, this message translates to:
  /// **'Principal Deposited'**
  String get falcLblPrincipalDeposited;

  /// No description provided for @falcLblAnnualDepositPpf.
  ///
  /// In en, this message translates to:
  /// **'Annual Deposit (Max ₹1.5L)'**
  String get falcLblAnnualDepositPpf;

  /// No description provided for @falcLblTenureMin15.
  ///
  /// In en, this message translates to:
  /// **'Tenure (Min 15 Years)'**
  String get falcLblTenureMin15;

  /// No description provided for @falcLblPpfRate.
  ///
  /// In en, this message translates to:
  /// **'PPF Interest Rate (% p.a.)'**
  String get falcLblPpfRate;

  /// No description provided for @falcLblPpfMaturityValue.
  ///
  /// In en, this message translates to:
  /// **'PPF Maturity Value'**
  String get falcLblPpfMaturityValue;

  /// No description provided for @falcLblTaxFreeInterest.
  ///
  /// In en, this message translates to:
  /// **'Tax-Free Interest'**
  String get falcLblTaxFreeInterest;

  /// No description provided for @falcLblMonthlyNpsContrib.
  ///
  /// In en, this message translates to:
  /// **'Monthly NPS Contribution'**
  String get falcLblMonthlyNpsContrib;

  /// No description provided for @falcLblAnnuityAllocPct.
  ///
  /// In en, this message translates to:
  /// **'Annuity Allocation (%)'**
  String get falcLblAnnuityAllocPct;

  /// No description provided for @falcLblEstNpsCorpus.
  ///
  /// In en, this message translates to:
  /// **'Estimated NPS Corpus'**
  String get falcLblEstNpsCorpus;

  /// No description provided for @falcLblLumpsumWithdrawal.
  ///
  /// In en, this message translates to:
  /// **'Lumpsum Withdrawal'**
  String get falcLblLumpsumWithdrawal;

  /// No description provided for @falcLblAnnuityCorpus.
  ///
  /// In en, this message translates to:
  /// **'Annuity Corpus'**
  String get falcLblAnnuityCorpus;

  /// No description provided for @falcLblTotalContribution.
  ///
  /// In en, this message translates to:
  /// **'Total Contribution'**
  String get falcLblTotalContribution;

  /// No description provided for @falcLblTotalContributions.
  ///
  /// In en, this message translates to:
  /// **'Total Contributions'**
  String get falcLblTotalContributions;

  /// No description provided for @falcLblMonthlyBasicDa.
  ///
  /// In en, this message translates to:
  /// **'Monthly Basic + DA'**
  String get falcLblMonthlyBasicDa;

  /// No description provided for @falcLblEmployeeSharePct.
  ///
  /// In en, this message translates to:
  /// **'Employee Share (%)'**
  String get falcLblEmployeeSharePct;

  /// No description provided for @falcLblEmployerEpfSharePct.
  ///
  /// In en, this message translates to:
  /// **'Employer EPF Share (%)'**
  String get falcLblEmployerEpfSharePct;

  /// No description provided for @falcLblEpfInterestRate.
  ///
  /// In en, this message translates to:
  /// **'EPF Interest Rate (%)'**
  String get falcLblEpfInterestRate;

  /// No description provided for @falcLblEstEpfCorpus.
  ///
  /// In en, this message translates to:
  /// **'Estimated EPF Corpus'**
  String get falcLblEstEpfCorpus;

  /// No description provided for @falcLblInitialValue.
  ///
  /// In en, this message translates to:
  /// **'Initial Value'**
  String get falcLblInitialValue;

  /// No description provided for @falcLblFinalValue.
  ///
  /// In en, this message translates to:
  /// **'Final Value'**
  String get falcLblFinalValue;

  /// No description provided for @falcLblAmountInvested.
  ///
  /// In en, this message translates to:
  /// **'Amount Invested'**
  String get falcLblAmountInvested;

  /// No description provided for @falcLblAmountReturned.
  ///
  /// In en, this message translates to:
  /// **'Amount Returned'**
  String get falcLblAmountReturned;

  /// No description provided for @falcLblNetGainLoss.
  ///
  /// In en, this message translates to:
  /// **'Net Gain / Loss'**
  String get falcLblNetGainLoss;

  /// No description provided for @falcLblInitialCorpus.
  ///
  /// In en, this message translates to:
  /// **'Initial Corpus'**
  String get falcLblInitialCorpus;

  /// No description provided for @falcLblMonthlyWithdrawal.
  ///
  /// In en, this message translates to:
  /// **'Monthly Withdrawal'**
  String get falcLblMonthlyWithdrawal;

  /// No description provided for @falcLblTotalWithdrawn.
  ///
  /// In en, this message translates to:
  /// **'Total Withdrawn'**
  String get falcLblTotalWithdrawn;

  /// No description provided for @falcLblChitValue.
  ///
  /// In en, this message translates to:
  /// **'Chit Value'**
  String get falcLblChitValue;

  /// No description provided for @falcLblAuctionDiscountPct.
  ///
  /// In en, this message translates to:
  /// **'Auction Discount (%)'**
  String get falcLblAuctionDiscountPct;

  /// No description provided for @falcLblForemanCommPct.
  ///
  /// In en, this message translates to:
  /// **'Foreman Commission (%)'**
  String get falcLblForemanCommPct;

  /// No description provided for @falcLblEstNetPayout.
  ///
  /// In en, this message translates to:
  /// **'Estimated Net Payout'**
  String get falcLblEstNetPayout;

  /// No description provided for @falcLblAuctionDiscountAmt.
  ///
  /// In en, this message translates to:
  /// **'Auction Discount Amount'**
  String get falcLblAuctionDiscountAmt;

  /// No description provided for @falcLblForemanCommSep.
  ///
  /// In en, this message translates to:
  /// **'Foreman Commission (shown separately)'**
  String get falcLblForemanCommSep;

  /// No description provided for @falcLblEstDividend.
  ///
  /// In en, this message translates to:
  /// **'Estimated Dividend'**
  String get falcLblEstDividend;

  /// No description provided for @falcLblEstMonthlyDivMember.
  ///
  /// In en, this message translates to:
  /// **'Estimated Monthly Dividend per Member'**
  String get falcLblEstMonthlyDivMember;

  /// No description provided for @falcLblEstNetBenefit.
  ///
  /// In en, this message translates to:
  /// **'Estimated Net Benefit'**
  String get falcLblEstNetBenefit;

  /// No description provided for @falcLblGrossAnnualSalary.
  ///
  /// In en, this message translates to:
  /// **'Gross Annual Salary'**
  String get falcLblGrossAnnualSalary;

  /// No description provided for @falcLblEligibleViaDed.
  ///
  /// In en, this message translates to:
  /// **'Eligible VI-A Deductions (Old)'**
  String get falcLblEligibleViaDed;

  /// No description provided for @falcLblTotalTaxLiability.
  ///
  /// In en, this message translates to:
  /// **'Total Tax Liability'**
  String get falcLblTotalTaxLiability;

  /// No description provided for @falcLblStandardDeduction.
  ///
  /// In en, this message translates to:
  /// **'Standard Deduction'**
  String get falcLblStandardDeduction;

  /// No description provided for @falcLblSlabTaxBefore87A.
  ///
  /// In en, this message translates to:
  /// **'Slab Tax (Before 87A Rebate)'**
  String get falcLblSlabTaxBefore87A;

  /// No description provided for @falcLblSection87ARebate.
  ///
  /// In en, this message translates to:
  /// **'Section 87A Rebate'**
  String get falcLblSection87ARebate;

  /// No description provided for @falcLblHealthEdCess.
  ///
  /// In en, this message translates to:
  /// **'Health & Education Cess (4%)'**
  String get falcLblHealthEdCess;

  /// No description provided for @falcLblEffectiveTaxRate.
  ///
  /// In en, this message translates to:
  /// **'Effective Tax Rate'**
  String get falcLblEffectiveTaxRate;

  /// No description provided for @falcLblRecommendedRegime.
  ///
  /// In en, this message translates to:
  /// **'Recommended Regime'**
  String get falcLblRecommendedRegime;

  /// No description provided for @falcLblTaxSaved.
  ///
  /// In en, this message translates to:
  /// **'Tax Saved'**
  String get falcLblTaxSaved;

  /// No description provided for @falcLblNewRegimeTax.
  ///
  /// In en, this message translates to:
  /// **'New Regime Tax'**
  String get falcLblNewRegimeTax;

  /// No description provided for @falcLblOldRegimeTax.
  ///
  /// In en, this message translates to:
  /// **'Old Regime Tax'**
  String get falcLblOldRegimeTax;

  /// No description provided for @falcLblEligibleDed80C.
  ///
  /// In en, this message translates to:
  /// **'Eligible Deductions (80C/80D/etc.)'**
  String get falcLblEligibleDed80C;

  /// No description provided for @falcLblGstSlabPct.
  ///
  /// In en, this message translates to:
  /// **'GST Slab (%)'**
  String get falcLblGstSlabPct;

  /// No description provided for @falcLblCalcMode.
  ///
  /// In en, this message translates to:
  /// **'Calculation Mode'**
  String get falcLblCalcMode;

  /// No description provided for @falcLblBaseAmtExclGst.
  ///
  /// In en, this message translates to:
  /// **'Base Amount (Excl. GST)'**
  String get falcLblBaseAmtExclGst;

  /// No description provided for @falcLblTotalGst.
  ///
  /// In en, this message translates to:
  /// **'Total GST'**
  String get falcLblTotalGst;

  /// No description provided for @falcLblTotalAmtInclGst.
  ///
  /// In en, this message translates to:
  /// **'Total Amount (Incl. GST)'**
  String get falcLblTotalAmtInclGst;

  /// No description provided for @falcLblCgstSgstEach.
  ///
  /// In en, this message translates to:
  /// **'CGST / SGST (Each)'**
  String get falcLblCgstSgstEach;

  /// No description provided for @falcLblGrossPayment.
  ///
  /// In en, this message translates to:
  /// **'Gross Payment'**
  String get falcLblGrossPayment;

  /// No description provided for @falcLblApplicableTdsPct.
  ///
  /// In en, this message translates to:
  /// **'Applicable TDS (%)'**
  String get falcLblApplicableTdsPct;

  /// No description provided for @falcLblTdsAmount.
  ///
  /// In en, this message translates to:
  /// **'TDS Amount'**
  String get falcLblTdsAmount;

  /// No description provided for @falcLblNetPayment.
  ///
  /// In en, this message translates to:
  /// **'Net Payment'**
  String get falcLblNetPayment;

  /// No description provided for @falcLblAnnualBasicDa.
  ///
  /// In en, this message translates to:
  /// **'Annual Basic + DA'**
  String get falcLblAnnualBasicDa;

  /// No description provided for @falcLblAnnualHraReceived.
  ///
  /// In en, this message translates to:
  /// **'Annual HRA Received'**
  String get falcLblAnnualHraReceived;

  /// No description provided for @falcLblAnnualRentPaid.
  ///
  /// In en, this message translates to:
  /// **'Annual Rent Paid'**
  String get falcLblAnnualRentPaid;

  /// No description provided for @falcLblCityTier.
  ///
  /// In en, this message translates to:
  /// **'City Tier'**
  String get falcLblCityTier;

  /// No description provided for @falcLblExemptHra.
  ///
  /// In en, this message translates to:
  /// **'Exempt HRA (Sec 10(13A))'**
  String get falcLblExemptHra;

  /// No description provided for @falcLblTaxableHra.
  ///
  /// In en, this message translates to:
  /// **'Taxable HRA'**
  String get falcLblTaxableHra;

  /// No description provided for @falcLblRentMinus10Basic.
  ///
  /// In en, this message translates to:
  /// **'Rent Paid - 10% Basic'**
  String get falcLblRentMinus10Basic;

  /// No description provided for @falcLbl50OfBasic.
  ///
  /// In en, this message translates to:
  /// **'50% of Basic'**
  String get falcLbl50OfBasic;

  /// No description provided for @falcLbl40OfBasic.
  ///
  /// In en, this message translates to:
  /// **'40% of Basic'**
  String get falcLbl40OfBasic;

  /// No description provided for @falcLblAnnualCtc.
  ///
  /// In en, this message translates to:
  /// **'Annual CTC'**
  String get falcLblAnnualCtc;

  /// No description provided for @falcLblAnnualEmpEpf.
  ///
  /// In en, this message translates to:
  /// **'Annual Employee EPF'**
  String get falcLblAnnualEmpEpf;

  /// No description provided for @falcLblAnnualProfTax.
  ///
  /// In en, this message translates to:
  /// **'Annual Professional Tax'**
  String get falcLblAnnualProfTax;

  /// No description provided for @falcLblEstMonthlyTakeHome.
  ///
  /// In en, this message translates to:
  /// **'Estimated Monthly Take-Home'**
  String get falcLblEstMonthlyTakeHome;

  /// No description provided for @falcLblAnnualTakeHome.
  ///
  /// In en, this message translates to:
  /// **'Annual Take-Home'**
  String get falcLblAnnualTakeHome;

  /// No description provided for @falcLblEstAnnualTaxNew.
  ///
  /// In en, this message translates to:
  /// **'Estimated Annual Tax (New)'**
  String get falcLblEstAnnualTaxNew;

  /// No description provided for @falcLblAnnualEpfPlusPt.
  ///
  /// In en, this message translates to:
  /// **'Annual EPF + Prof. Tax'**
  String get falcLblAnnualEpfPlusPt;

  /// No description provided for @falcLblCurrentMonthlySalary.
  ///
  /// In en, this message translates to:
  /// **'Current Monthly Salary'**
  String get falcLblCurrentMonthlySalary;

  /// No description provided for @falcLblHikePct.
  ///
  /// In en, this message translates to:
  /// **'Hike Percentage (%)'**
  String get falcLblHikePct;

  /// No description provided for @falcLblRevisedSalary.
  ///
  /// In en, this message translates to:
  /// **'Revised Salary'**
  String get falcLblRevisedSalary;

  /// No description provided for @falcLblIncrementAmount.
  ///
  /// In en, this message translates to:
  /// **'Increment Amount'**
  String get falcLblIncrementAmount;

  /// No description provided for @falcLblAnnualRevisedCtc.
  ///
  /// In en, this message translates to:
  /// **'Annual Revised CTC'**
  String get falcLblAnnualRevisedCtc;

  /// No description provided for @falcLblLastBasicDa.
  ///
  /// In en, this message translates to:
  /// **'Last Drawn Monthly Basic + DA'**
  String get falcLblLastBasicDa;

  /// No description provided for @falcLblCompletedYears.
  ///
  /// In en, this message translates to:
  /// **'Completed Years of Service'**
  String get falcLblCompletedYears;

  /// No description provided for @falcLblEstGratuity.
  ///
  /// In en, this message translates to:
  /// **'Estimated Gratuity'**
  String get falcLblEstGratuity;

  /// No description provided for @falcLblEligibilityStatus.
  ///
  /// In en, this message translates to:
  /// **'Eligibility Status'**
  String get falcLblEligibilityStatus;

  /// No description provided for @falcLblEligible5Plus.
  ///
  /// In en, this message translates to:
  /// **'Eligible (5+ yrs)'**
  String get falcLblEligible5Plus;

  /// No description provided for @falcLblNotEligible5.
  ///
  /// In en, this message translates to:
  /// **'Not Eligible (< 5 yrs)'**
  String get falcLblNotEligible5;

  /// No description provided for @falcLblMonthlyGrossSalary.
  ///
  /// In en, this message translates to:
  /// **'Monthly Gross Salary'**
  String get falcLblMonthlyGrossSalary;

  /// No description provided for @falcLblPolicyWorkingDays.
  ///
  /// In en, this message translates to:
  /// **'Policy Working Days / Month'**
  String get falcLblPolicyWorkingDays;

  /// No description provided for @falcLblUnpaidLeaveDays.
  ///
  /// In en, this message translates to:
  /// **'Unpaid Leave Days'**
  String get falcLblUnpaidLeaveDays;

  /// No description provided for @falcLblLeaveDeduction.
  ///
  /// In en, this message translates to:
  /// **'Leave Deduction'**
  String get falcLblLeaveDeduction;

  /// No description provided for @falcLblNetSalaryPayable.
  ///
  /// In en, this message translates to:
  /// **'Net Salary Payable'**
  String get falcLblNetSalaryPayable;

  /// No description provided for @falcLblPerDayRate.
  ///
  /// In en, this message translates to:
  /// **'Per-Day Rate'**
  String get falcLblPerDayRate;

  /// No description provided for @falcLblCurrentAge.
  ///
  /// In en, this message translates to:
  /// **'Current Age'**
  String get falcLblCurrentAge;

  /// No description provided for @falcLblRetirementAge.
  ///
  /// In en, this message translates to:
  /// **'Retirement Age'**
  String get falcLblRetirementAge;

  /// No description provided for @falcLblExistingRetSavings.
  ///
  /// In en, this message translates to:
  /// **'Existing Retirement Savings'**
  String get falcLblExistingRetSavings;

  /// No description provided for @falcLblExpRetDurYears.
  ///
  /// In en, this message translates to:
  /// **'Expected Retirement Duration (Years)'**
  String get falcLblExpRetDurYears;

  /// No description provided for @falcLblExpAnnualInvRet.
  ///
  /// In en, this message translates to:
  /// **'Expected Annual Investment Return (%)'**
  String get falcLblExpAnnualInvRet;

  /// No description provided for @falcLblExpAnnualInflation.
  ///
  /// In en, this message translates to:
  /// **'Expected Annual Inflation Rate (%)'**
  String get falcLblExpAnnualInflation;

  /// No description provided for @falcLblCurrMonthlyLiving.
  ///
  /// In en, this message translates to:
  /// **'Current Monthly Living Expenses'**
  String get falcLblCurrMonthlyLiving;

  /// No description provided for @falcLblExpPostRetReturn.
  ///
  /// In en, this message translates to:
  /// **'Expected Post-Retirement Investment Return (%)'**
  String get falcLblExpPostRetReturn;

  /// No description provided for @falcLblYearsUntilRet.
  ///
  /// In en, this message translates to:
  /// **'Years Until Retirement'**
  String get falcLblYearsUntilRet;

  /// No description provided for @falcLblEstRetCorpus.
  ///
  /// In en, this message translates to:
  /// **'Estimated Retirement Corpus'**
  String get falcLblEstRetCorpus;

  /// No description provided for @falcLblReqRetCorpus.
  ///
  /// In en, this message translates to:
  /// **'Required Retirement Corpus'**
  String get falcLblReqRetCorpus;

  /// No description provided for @falcLblEstInvReturns.
  ///
  /// In en, this message translates to:
  /// **'Estimated Investment Returns'**
  String get falcLblEstInvReturns;

  /// No description provided for @falcLblInflAdjRetExp.
  ///
  /// In en, this message translates to:
  /// **'Inflation-Adjusted Monthly Retirement Expenses'**
  String get falcLblInflAdjRetExp;

  /// No description provided for @falcLblRetSurplusShortfall.
  ///
  /// In en, this message translates to:
  /// **'Retirement Funding Surplus or Shortfall'**
  String get falcLblRetSurplusShortfall;

  /// No description provided for @falcLblReqMonthlyInv.
  ///
  /// In en, this message translates to:
  /// **'Required Monthly Investment'**
  String get falcLblReqMonthlyInv;

  /// No description provided for @falcLblAvailDownPay.
  ///
  /// In en, this message translates to:
  /// **'Available Down Payment'**
  String get falcLblAvailDownPay;

  /// No description provided for @falcLblHomeLoanRate.
  ///
  /// In en, this message translates to:
  /// **'Home Loan Rate (%)'**
  String get falcLblHomeLoanRate;

  /// No description provided for @falcLblAffordableHomePrice.
  ///
  /// In en, this message translates to:
  /// **'Affordable Home Price'**
  String get falcLblAffordableHomePrice;

  /// No description provided for @falcLblMaxHomeLoan.
  ///
  /// In en, this message translates to:
  /// **'Max Home Loan'**
  String get falcLblMaxHomeLoan;

  /// No description provided for @falcLblMaxMonthlyEmi45.
  ///
  /// In en, this message translates to:
  /// **'Max Monthly EMI (45%)'**
  String get falcLblMaxMonthlyEmi45;

  /// No description provided for @falcLblCashBankBal.
  ///
  /// In en, this message translates to:
  /// **'Cash & Bank Balances'**
  String get falcLblCashBankBal;

  /// No description provided for @falcLblSavingsInvestments.
  ///
  /// In en, this message translates to:
  /// **'Savings & Investments'**
  String get falcLblSavingsInvestments;

  /// No description provided for @falcLblPropertyAssets.
  ///
  /// In en, this message translates to:
  /// **'Property & Assets'**
  String get falcLblPropertyAssets;

  /// No description provided for @falcLblOutstandingLoans.
  ///
  /// In en, this message translates to:
  /// **'Outstanding Loans'**
  String get falcLblOutstandingLoans;

  /// No description provided for @falcLblOtherLiabilities.
  ///
  /// In en, this message translates to:
  /// **'Other Liabilities'**
  String get falcLblOtherLiabilities;

  /// No description provided for @falcLblTotalAssets.
  ///
  /// In en, this message translates to:
  /// **'Total Assets'**
  String get falcLblTotalAssets;

  /// No description provided for @falcLblTotalLiabilities.
  ///
  /// In en, this message translates to:
  /// **'Total Liabilities'**
  String get falcLblTotalLiabilities;

  /// No description provided for @falcLblUnallocatedBal.
  ///
  /// In en, this message translates to:
  /// **'Unallocated / Balance'**
  String get falcLblUnallocatedBal;

  /// No description provided for @falcLblTotalAllocated.
  ///
  /// In en, this message translates to:
  /// **'Total Allocated'**
  String get falcLblTotalAllocated;

  /// No description provided for @falcLblSavingsRate.
  ///
  /// In en, this message translates to:
  /// **'Savings Rate'**
  String get falcLblSavingsRate;

  /// No description provided for @falcLblPurchaseName.
  ///
  /// In en, this message translates to:
  /// **'Purchase Name'**
  String get falcLblPurchaseName;

  /// No description provided for @falcLblPurchaseAmount.
  ///
  /// In en, this message translates to:
  /// **'Purchase Amount'**
  String get falcLblPurchaseAmount;

  /// No description provided for @falcLblAvailLiquidBal.
  ///
  /// In en, this message translates to:
  /// **'Available Liquid Balance'**
  String get falcLblAvailLiquidBal;

  /// No description provided for @falcLblExpConfIncome30.
  ///
  /// In en, this message translates to:
  /// **'Expected Confirmed Income — Next 30 Days'**
  String get falcLblExpConfIncome30;

  /// No description provided for @falcLblUpcomingBills30.
  ///
  /// In en, this message translates to:
  /// **'Upcoming Bills — Next 30 Days'**
  String get falcLblUpcomingBills30;

  /// No description provided for @falcLblExistingEmis30.
  ///
  /// In en, this message translates to:
  /// **'Existing EMIs — Next 30 Days'**
  String get falcLblExistingEmis30;

  /// No description provided for @falcLblPlannedSavings30.
  ///
  /// In en, this message translates to:
  /// **'Planned Savings — Next 30 Days'**
  String get falcLblPlannedSavings30;

  /// No description provided for @falcLblEmergencyReserve.
  ///
  /// In en, this message translates to:
  /// **'Emergency Reserve'**
  String get falcLblEmergencyReserve;

  /// No description provided for @falcLblEmiDownPayment.
  ///
  /// In en, this message translates to:
  /// **'EMI Down Payment'**
  String get falcLblEmiDownPayment;

  /// No description provided for @falcLblEmiAnnualRate.
  ///
  /// In en, this message translates to:
  /// **'EMI Annual Rate (%)'**
  String get falcLblEmiAnnualRate;

  /// No description provided for @falcLblEmiTenureMonths.
  ///
  /// In en, this message translates to:
  /// **'EMI Tenure (Months)'**
  String get falcLblEmiTenureMonths;

  /// No description provided for @falcLblAvailBalBefore.
  ///
  /// In en, this message translates to:
  /// **'Available Balance Before Purchase'**
  String get falcLblAvailBalBefore;

  /// No description provided for @falcLblImmPurchasePay.
  ///
  /// In en, this message translates to:
  /// **'Immediate Purchase Payment'**
  String get falcLblImmPurchasePay;

  /// No description provided for @falcLblTotalLoanInterest.
  ///
  /// In en, this message translates to:
  /// **'Total Loan Interest'**
  String get falcLblTotalLoanInterest;

  /// No description provided for @falcLblTotalPurchaseCost.
  ///
  /// In en, this message translates to:
  /// **'Total Purchase Cost'**
  String get falcLblTotalPurchaseCost;

  /// No description provided for @falcLblSavingsImpact.
  ///
  /// In en, this message translates to:
  /// **'Savings Impact'**
  String get falcLblSavingsImpact;

  /// No description provided for @falcLblReserveImpact.
  ///
  /// In en, this message translates to:
  /// **'Emergency Reserve Impact'**
  String get falcLblReserveImpact;

  /// No description provided for @falcLblRemainingAvailCash.
  ///
  /// In en, this message translates to:
  /// **'Remaining Available Cash'**
  String get falcLblRemainingAvailCash;

  /// No description provided for @falcLblBetterValue.
  ///
  /// In en, this message translates to:
  /// **'Better Value'**
  String get falcLblBetterValue;

  /// No description provided for @falcLblOptionA.
  ///
  /// In en, this message translates to:
  /// **'Option A'**
  String get falcLblOptionA;

  /// No description provided for @falcLblOptionB.
  ///
  /// In en, this message translates to:
  /// **'Option B'**
  String get falcLblOptionB;

  /// No description provided for @falcLblEqualValue.
  ///
  /// In en, this message translates to:
  /// **'Equal Value'**
  String get falcLblEqualValue;

  /// No description provided for @falcLblNotCalculated.
  ///
  /// In en, this message translates to:
  /// **'Not calculated'**
  String get falcLblNotCalculated;

  /// No description provided for @falcLblOptionAPrice.
  ///
  /// In en, this message translates to:
  /// **'Option A Price'**
  String get falcLblOptionAPrice;

  /// No description provided for @falcLblOptionAQty.
  ///
  /// In en, this message translates to:
  /// **'Option A Quantity / Weight'**
  String get falcLblOptionAQty;

  /// No description provided for @falcLblOptionBPrice.
  ///
  /// In en, this message translates to:
  /// **'Option B Price'**
  String get falcLblOptionBPrice;

  /// No description provided for @falcLblOptionBQty.
  ///
  /// In en, this message translates to:
  /// **'Option B Quantity / Weight'**
  String get falcLblOptionBQty;

  /// No description provided for @falcLblOptionAUnitPrice.
  ///
  /// In en, this message translates to:
  /// **'Option A Unit Price'**
  String get falcLblOptionAUnitPrice;

  /// No description provided for @falcLblOptionBUnitPrice.
  ///
  /// In en, this message translates to:
  /// **'Option B Unit Price'**
  String get falcLblOptionBUnitPrice;

  /// No description provided for @falcLblApplianceWatts.
  ///
  /// In en, this message translates to:
  /// **'Appliance Power (Watts)'**
  String get falcLblApplianceWatts;

  /// No description provided for @falcLblUsageHoursDay.
  ///
  /// In en, this message translates to:
  /// **'Usage Hours / Day'**
  String get falcLblUsageHoursDay;

  /// No description provided for @falcLblElecTariffKwh.
  ///
  /// In en, this message translates to:
  /// **'Electricity Tariff / kWh'**
  String get falcLblElecTariffKwh;

  /// No description provided for @falcLblMonthlyElecCost.
  ///
  /// In en, this message translates to:
  /// **'Monthly Electricity Cost'**
  String get falcLblMonthlyElecCost;

  /// No description provided for @falcLblDailyUnitsKwh.
  ///
  /// In en, this message translates to:
  /// **'Daily Units (kWh)'**
  String get falcLblDailyUnitsKwh;

  /// No description provided for @falcLblDailyCost.
  ///
  /// In en, this message translates to:
  /// **'Daily Cost'**
  String get falcLblDailyCost;

  /// No description provided for @falcLblAnnualCost.
  ///
  /// In en, this message translates to:
  /// **'Annual Cost'**
  String get falcLblAnnualCost;

  /// No description provided for @falcLblDailyTravelKm.
  ///
  /// In en, this message translates to:
  /// **'Daily Travel Distance (km)'**
  String get falcLblDailyTravelKm;

  /// No description provided for @falcLblFuelEfficiency.
  ///
  /// In en, this message translates to:
  /// **'Fuel Efficiency (km/litre)'**
  String get falcLblFuelEfficiency;

  /// No description provided for @falcLblPricePerLitre.
  ///
  /// In en, this message translates to:
  /// **'Price per Litre'**
  String get falcLblPricePerLitre;

  /// No description provided for @falcLblCommutingDays.
  ///
  /// In en, this message translates to:
  /// **'Commuting Days per Month'**
  String get falcLblCommutingDays;

  /// No description provided for @falcLblMonthlyFuelCost.
  ///
  /// In en, this message translates to:
  /// **'Monthly Fuel Cost'**
  String get falcLblMonthlyFuelCost;

  /// No description provided for @falcLblDailyFuelCost.
  ///
  /// In en, this message translates to:
  /// **'Daily Fuel Cost'**
  String get falcLblDailyFuelCost;

  /// No description provided for @falcLblAnnualFuelCost.
  ///
  /// In en, this message translates to:
  /// **'Annual Fuel Cost'**
  String get falcLblAnnualFuelCost;

  /// No description provided for @falcLblMonthlyFuelCons.
  ///
  /// In en, this message translates to:
  /// **'Monthly Fuel Consumption'**
  String get falcLblMonthlyFuelCons;

  /// No description provided for @falcLblValuePercentage.
  ///
  /// In en, this message translates to:
  /// **'Value / Percentage'**
  String get falcLblValuePercentage;

  /// No description provided for @falcLblBaseTotalValue.
  ///
  /// In en, this message translates to:
  /// **'Base / Total Value'**
  String get falcLblBaseTotalValue;

  /// No description provided for @falcLblOriginalPrice.
  ///
  /// In en, this message translates to:
  /// **'Original Price'**
  String get falcLblOriginalPrice;

  /// No description provided for @falcLblDiscountPct.
  ///
  /// In en, this message translates to:
  /// **'Discount (%)'**
  String get falcLblDiscountPct;

  /// No description provided for @falcLblFinalPrice.
  ///
  /// In en, this message translates to:
  /// **'Final Price'**
  String get falcLblFinalPrice;

  /// No description provided for @falcLblYouSave.
  ///
  /// In en, this message translates to:
  /// **'You Save'**
  String get falcLblYouSave;

  /// No description provided for @falcLblGoldWeightGrams.
  ///
  /// In en, this message translates to:
  /// **'Gold Weight (grams)'**
  String get falcLblGoldWeightGrams;

  /// No description provided for @falcLblGoldPriceGram.
  ///
  /// In en, this message translates to:
  /// **'Gold Price per Gram'**
  String get falcLblGoldPriceGram;

  /// No description provided for @falcLblMakingChargesType.
  ///
  /// In en, this message translates to:
  /// **'Making Charges Type'**
  String get falcLblMakingChargesType;

  /// No description provided for @falcLblMakingCharges.
  ///
  /// In en, this message translates to:
  /// **'Making Charges'**
  String get falcLblMakingCharges;

  /// No description provided for @falcLblWastagePct.
  ///
  /// In en, this message translates to:
  /// **'Wastage (%)'**
  String get falcLblWastagePct;

  /// No description provided for @falcLblGoldValue.
  ///
  /// In en, this message translates to:
  /// **'Gold Value'**
  String get falcLblGoldValue;

  /// No description provided for @falcLblWastageAmount.
  ///
  /// In en, this message translates to:
  /// **'Wastage Amount'**
  String get falcLblWastageAmount;

  /// No description provided for @falcLblFinalPurchasePrice.
  ///
  /// In en, this message translates to:
  /// **'Final Purchase Price'**
  String get falcLblFinalPurchasePrice;

  /// No description provided for @falcLblFromCurrency.
  ///
  /// In en, this message translates to:
  /// **'From Currency'**
  String get falcLblFromCurrency;

  /// No description provided for @falcLblToCurrency.
  ///
  /// In en, this message translates to:
  /// **'To Currency'**
  String get falcLblToCurrency;

  /// No description provided for @falcLblExchangeRate.
  ///
  /// In en, this message translates to:
  /// **'Exchange Rate'**
  String get falcLblExchangeRate;

  /// No description provided for @falcLblConvertedCur.
  ///
  /// In en, this message translates to:
  /// **'Converted ({cur})'**
  String falcLblConvertedCur(String cur);

  /// No description provided for @falcLblManualExRate.
  ///
  /// In en, this message translates to:
  /// **'Manual Exchange Rate (1 {cur})'**
  String falcLblManualExRate(String cur);

  /// No description provided for @falcExpReducingEmi.
  ///
  /// In en, this message translates to:
  /// **'Reducing balance monthly compounding EMI formula.'**
  String get falcExpReducingEmi;

  /// No description provided for @falcExpStdLoanInterest.
  ///
  /// In en, this message translates to:
  /// **'Standard monthly reducing-balance loan interest computation.'**
  String get falcExpStdLoanInterest;

  /// No description provided for @falcExpPrepayment.
  ///
  /// In en, this message translates to:
  /// **'Assumes consistent extra monthly principal prepayment with zero prepayment penalty.'**
  String get falcExpPrepayment;

  /// No description provided for @falcExpLoanComp.
  ///
  /// In en, this message translates to:
  /// **'Compares total repayment outflow across two reducing-balance loan offers.'**
  String get falcExpLoanComp;

  /// No description provided for @falcExpEmiAssump.
  ///
  /// In en, this message translates to:
  /// **'Estimated reducing-balance EMI. Actual lender charges, rate changes and rounding may differ.'**
  String get falcExpEmiAssump;

  /// No description provided for @falcExpMarketMonthly.
  ///
  /// In en, this message translates to:
  /// **'Market-linked returns are estimated and not guaranteed; compounded monthly.'**
  String get falcExpMarketMonthly;

  /// No description provided for @falcExpMarketAnnual.
  ///
  /// In en, this message translates to:
  /// **'Market-linked returns are projected assuming annual compounding.'**
  String get falcExpMarketAnnual;

  /// No description provided for @falcExpFdReturns.
  ///
  /// In en, this message translates to:
  /// **'Estimated fixed deposit returns before taxes.'**
  String get falcExpFdReturns;

  /// No description provided for @falcExpRdModel.
  ///
  /// In en, this message translates to:
  /// **'Indian bank RD standard quarterly compounding model.'**
  String get falcExpRdModel;

  /// No description provided for @falcExpPpfLaw.
  ///
  /// In en, this message translates to:
  /// **'Max ₹1,50,000/year PPF cap applied; EEE tax-exempt under Indian law.'**
  String get falcExpPpfLaw;

  /// No description provided for @falcExpNpsRule.
  ///
  /// In en, this message translates to:
  /// **'Market-linked NPS projection; minimum 40% annuity allocation at age 60.'**
  String get falcExpNpsRule;

  /// No description provided for @falcExpEpfNote.
  ///
  /// In en, this message translates to:
  /// **'Illustrative EPF projection, not an official EPFO statement.'**
  String get falcExpEpfNote;

  /// No description provided for @falcExpBudget.
  ///
  /// In en, this message translates to:
  /// **'Compares allocated Needs, Wants, and Savings against monthly income.'**
  String get falcExpBudget;

  /// No description provided for @falcExpPriceComp.
  ///
  /// In en, this message translates to:
  /// **'Compares cost per unit (gram, ml, piece, etc.) across two options.'**
  String get falcExpPriceComp;

  /// No description provided for @falcExpElec.
  ///
  /// In en, this message translates to:
  /// **'1 kWh = 1,000 Watt-hours across 30 days/month.'**
  String get falcExpElec;

  /// No description provided for @falcExpFuel.
  ///
  /// In en, this message translates to:
  /// **'Assumes stable fuel price, travel distance and vehicle efficiency.'**
  String get falcExpFuel;

  /// No description provided for @falcExpPct.
  ///
  /// In en, this message translates to:
  /// **'Standard bidirectional percentage calculation.'**
  String get falcExpPct;

  /// No description provided for @falcExpGold.
  ///
  /// In en, this message translates to:
  /// **'Making charges are calculated using the selected fixed or percentage method. Wastage is a percentage of gold value; GST is applied to gold value plus making and wastage charges.'**
  String get falcExpGold;

  /// No description provided for @falcExpCurrency.
  ///
  /// In en, this message translates to:
  /// **'Manual exchange rate entry mode (no live FX feed connected; rate is user-specified).'**
  String get falcExpCurrency;

  /// No description provided for @falcExpSimNote.
  ///
  /// In en, this message translates to:
  /// **'Simulation Only — No Real Transactions. The EMI scenario assumes one installment within 30 days. The 30-day balance subtracts planned savings once. The emergency reserve is earmarked from that balance. Difference means EMI minus Cash. Savings impact compares affordable planned savings against the baseline. Reserve impact shows any shortfall against the reserve target.'**
  String get falcExpSimNote;

  /// No description provided for @falcExpRetirementNote.
  ///
  /// In en, this message translates to:
  /// **'Projected returns are estimates, not guaranteed. Investments are made at month-end. Required corpus assumes monthly withdrawals from retirement that rise with inflation. Tax and fees are excluded.'**
  String get falcExpRetirementNote;

  /// No description provided for @falcExpTaxCompare.
  ///
  /// In en, this message translates to:
  /// **'Side-by-side comparison for {fy} using verified Indian tax slabs.'**
  String falcExpTaxCompare(String fy);

  /// No description provided for @falcExpTaxSlabs.
  ///
  /// In en, this message translates to:
  /// **'Calculated using verified Indian Income Tax slabs for {fy}.'**
  String falcExpTaxSlabs(String fy);

  /// No description provided for @falcExpSalaryTax.
  ///
  /// In en, this message translates to:
  /// **'Estimated under New Tax Regime ({fy}) minus employee EPF and Professional Tax.'**
  String falcExpSalaryTax(String fy);

  /// No description provided for @falcExpDiscountPct.
  ///
  /// In en, this message translates to:
  /// **'Applies {pct}% discount on original MRP.'**
  String falcExpDiscountPct(String pct);

  /// No description provided for @falcExpGstMode.
  ///
  /// In en, this message translates to:
  /// **'Mode: {mode} at {rate}% GST.'**
  String falcExpGstMode(String rate, String mode);

  /// No description provided for @falcExpLeavePolicy.
  ///
  /// In en, this message translates to:
  /// **'Calculated using configured company policy ({days} billable days/month).'**
  String falcExpLeavePolicy(String days);

  /// No description provided for @falcExpCompoundN.
  ///
  /// In en, this message translates to:
  /// **'A = P × (1 + r/n)^(n×t) with n = {n} compounding periods/year.'**
  String falcExpCompoundN(String n);

  /// No description provided for @falcExpFoirPct.
  ///
  /// In en, this message translates to:
  /// **'Assumes {pct}% Fixed Obligation to Income Ratio (FOIR) net of existing EMIs.'**
  String falcExpFoirPct(String pct);

  /// No description provided for @falcExpHomeAffordFoir.
  ///
  /// In en, this message translates to:
  /// **'Allocates up to 45% of gross monthly income toward home loan EMI.'**
  String get falcExpHomeAffordFoir;

  /// No description provided for @falcExpHraRule.
  ///
  /// In en, this message translates to:
  /// **'HRA exemption is applicable under the Old Tax Regime as the minimum of the 3 statutory conditions.'**
  String get falcExpHraRule;

  /// No description provided for @falcExpGratuityFormula.
  ///
  /// In en, this message translates to:
  /// **'Payment of Gratuity Act formula: (Last Drawn Basic + DA) × (15/26) × Completed Years (5+ yrs required).'**
  String get falcExpGratuityFormula;

  /// No description provided for @falcExpTdsNote.
  ///
  /// In en, this message translates to:
  /// **'Enter the appropriate tax rate; section-specific thresholds, PAN rules, and certificates are not automatically checked.'**
  String get falcExpTdsNote;

  /// No description provided for @falcExpCcMinPay.
  ///
  /// In en, this message translates to:
  /// **'Payment is the greater of the entered percentage of the statement balance or the fixed minimum amount, capped at the amount due. No new purchases are included.'**
  String get falcExpCcMinPay;

  /// No description provided for @falcExpSwpNote.
  ///
  /// In en, this message translates to:
  /// **'Market-linked return assumption; withdrawals happen monthly at end of period.'**
  String get falcExpSwpNote;

  /// No description provided for @falcExpChitNote.
  ///
  /// In en, this message translates to:
  /// **'Simplified estimate: the entered monthly dividend is multiplied by the full duration and added to the chit payout after auction discount. Foreman commission is shown separately because schemes handle its collection and dividend treatment differently. Actual distributions vary by scheme and auction; payouts are not guaranteed.'**
  String get falcExpChitNote;

  /// No description provided for @falcExpCagrFormula.
  ///
  /// In en, this message translates to:
  /// **'CAGR = (Final / Initial)^(1 / Years) - 1.'**
  String get falcExpCagrFormula;

  /// No description provided for @falcExpRoiFormula.
  ///
  /// In en, this message translates to:
  /// **'ROI = ((Final Value - Initial Investment) / Initial Investment) × 100.'**
  String get falcExpRoiFormula;

  /// No description provided for @falcExpNetWorthFormula.
  ///
  /// In en, this message translates to:
  /// **'Net Worth = Total Assets - Total Liabilities.'**
  String get falcExpNetWorthFormula;

  /// No description provided for @falcExpDtiFormula.
  ///
  /// In en, this message translates to:
  /// **'DTI = (Total Monthly Debt Obligations / Gross Monthly Income) × 100.'**
  String get falcExpDtiFormula;

  /// No description provided for @tradingDocsHeroTitle.
  ///
  /// In en, this message translates to:
  /// **'Social Trading & Wealth Academy'**
  String get tradingDocsHeroTitle;

  /// No description provided for @tradingDocsHeroMainValue.
  ///
  /// In en, this message translates to:
  /// **'4 Mastery Academies'**
  String get tradingDocsHeroMainValue;

  /// No description provided for @tradingDocsHeroSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Master stock trading, automated investments, mutual funds, or safe sovereign gold bonds'**
  String get tradingDocsHeroSubtitle;

  /// No description provided for @tradingDocsBadgeCampus.
  ///
  /// In en, this message translates to:
  /// **'INTEGRATED WEALTH CAMPUS'**
  String get tradingDocsBadgeCampus;

  /// No description provided for @tradingDocsChipModulesLabel.
  ///
  /// In en, this message translates to:
  /// **'Course Modules'**
  String get tradingDocsChipModulesLabel;

  /// No description provided for @tradingDocsChipModulesValue.
  ///
  /// In en, this message translates to:
  /// **'25 Lessons'**
  String get tradingDocsChipModulesValue;

  /// No description provided for @tradingDocsChipSandboxLabel.
  ///
  /// In en, this message translates to:
  /// **'Trading Sandbox'**
  String get tradingDocsChipSandboxLabel;

  /// No description provided for @tradingDocsChipSandboxValue.
  ///
  /// In en, this message translates to:
  /// **'Realtime Paper'**
  String get tradingDocsChipSandboxValue;

  /// No description provided for @tradingDocsChipCertLabel.
  ///
  /// In en, this message translates to:
  /// **'Certification'**
  String get tradingDocsChipCertLabel;

  /// No description provided for @tradingDocsChipCertValue.
  ///
  /// In en, this message translates to:
  /// **'SEBI Aligned'**
  String get tradingDocsChipCertValue;

  /// No description provided for @tradingDocsBannerTitle.
  ///
  /// In en, this message translates to:
  /// **'Social Trading & Finance Academies'**
  String get tradingDocsBannerTitle;

  /// No description provided for @tradingDocsBannerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Start your financial learning journey today. Select a course below to master stock trading, automated investments, mutual funds, or safe gold bonds with simple, step-by-step lessons.'**
  String get tradingDocsBannerSubtitle;

  /// No description provided for @tradingDocsCourse1Title.
  ///
  /// In en, this message translates to:
  /// **'Enterprise Trading Academy'**
  String get tradingDocsCourse1Title;

  /// No description provided for @tradingDocsCourse1Badge.
  ///
  /// In en, this message translates to:
  /// **'STOCK TRADING'**
  String get tradingDocsCourse1Badge;

  /// No description provided for @tradingDocsCourse1Desc.
  ///
  /// In en, this message translates to:
  /// **'A complete 25-lesson course to master reading stock charts, analyzing company financials, and learning easy trading strategies.'**
  String get tradingDocsCourse1Desc;

  /// No description provided for @tradingDocsCourse2Title.
  ///
  /// In en, this message translates to:
  /// **'SIP Wealth Builder'**
  String get tradingDocsCourse2Title;

  /// No description provided for @tradingDocsCourse2Badge.
  ///
  /// In en, this message translates to:
  /// **'SIP & COMPOUNDING'**
  String get tradingDocsCourse2Badge;

  /// No description provided for @tradingDocsCourse2Desc.
  ///
  /// In en, this message translates to:
  /// **'Discover how to set up systematic plans, automatically increase your savings monthly, and use compounding to reach your goals.'**
  String get tradingDocsCourse2Desc;

  /// No description provided for @tradingDocsCourse3Title.
  ///
  /// In en, this message translates to:
  /// **'Mutual Funds Masterclass'**
  String get tradingDocsCourse3Title;

  /// No description provided for @tradingDocsCourse3Badge.
  ///
  /// In en, this message translates to:
  /// **'MUTUAL FUNDS'**
  String get tradingDocsCourse3Badge;

  /// No description provided for @tradingDocsCourse3Desc.
  ///
  /// In en, this message translates to:
  /// **'An easy-to-follow masterclass on picking top-performing funds, understanding index funds, and reducing investment fees.'**
  String get tradingDocsCourse3Desc;

  /// No description provided for @tradingDocsCourse4Title.
  ///
  /// In en, this message translates to:
  /// **'Alternative Assets & Debt'**
  String get tradingDocsCourse4Title;

  /// No description provided for @tradingDocsCourse4Badge.
  ///
  /// In en, this message translates to:
  /// **'GOLD & SAFE BONDS'**
  String get tradingDocsCourse4Badge;

  /// No description provided for @tradingDocsCourse4Desc.
  ///
  /// In en, this message translates to:
  /// **'A professional guide to earning stable returns from secure government schemes, gold bonds, and rental real estate.'**
  String get tradingDocsCourse4Desc;

  /// No description provided for @tradingDocsCourse5Title.
  ///
  /// In en, this message translates to:
  /// **'Crypto & Web3 Essentials'**
  String get tradingDocsCourse5Title;

  /// No description provided for @tradingDocsCourse5Badge.
  ///
  /// In en, this message translates to:
  /// **'CRYPTO & WEB3'**
  String get tradingDocsCourse5Badge;

  /// No description provided for @tradingDocsCourse5Desc.
  ///
  /// In en, this message translates to:
  /// **'An actionable 25-lesson course explaining Smart Contracts, Decentralized Exchanges, and Indian crypto tax rules.'**
  String get tradingDocsCourse5Desc;

  /// No description provided for @tradingDocsCourse6Title.
  ///
  /// In en, this message translates to:
  /// **'Bitcoin Masterclass'**
  String get tradingDocsCourse6Title;

  /// No description provided for @tradingDocsCourse6Badge.
  ///
  /// In en, this message translates to:
  /// **'BITCOIN HARD MONEY'**
  String get tradingDocsCourse6Badge;

  /// No description provided for @tradingDocsCourse6Desc.
  ///
  /// In en, this message translates to:
  /// **'A professional 25-lesson curriculum detailing Bitcoin Mining, the 21M Hard Cap, and cold storage wallets.'**
  String get tradingDocsCourse6Desc;

  /// No description provided for @tradingDocsLaunchTrack.
  ///
  /// In en, this message translates to:
  /// **'Launch Learning Track'**
  String get tradingDocsLaunchTrack;

  /// No description provided for @partnerLaunchTitle.
  ///
  /// In en, this message translates to:
  /// **'Partner Launch Desk (PLD)'**
  String get partnerLaunchTitle;

  /// No description provided for @partnerLaunchComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming Soon'**
  String get partnerLaunchComingSoon;

  /// No description provided for @partnerLaunchStayTuned.
  ///
  /// In en, this message translates to:
  /// **'Stay tuned! Something exciting is on the way.'**
  String get partnerLaunchStayTuned;

  /// No description provided for @partnerLaunchRocketSemantic.
  ///
  /// In en, this message translates to:
  /// **'Green rocket lifting off from clouds'**
  String get partnerLaunchRocketSemantic;

  /// No description provided for @falcLblAnnualInterestRate.
  ///
  /// In en, this message translates to:
  /// **'Annual Interest Rate (%)'**
  String get falcLblAnnualInterestRate;

  /// No description provided for @falcLblAnnualRate.
  ///
  /// In en, this message translates to:
  /// **'Annual Rate (%)'**
  String get falcLblAnnualRate;

  /// No description provided for @falcLblInterestRatePaPct.
  ///
  /// In en, this message translates to:
  /// **'Interest Rate (% p.a.)'**
  String get falcLblInterestRatePaPct;

  /// No description provided for @falcLblInterestRate.
  ///
  /// In en, this message translates to:
  /// **'Interest Rate'**
  String get falcLblInterestRate;

  /// No description provided for @falcLblCagrPct.
  ///
  /// In en, this message translates to:
  /// **'CAGR %'**
  String get falcLblCagrPct;

  /// No description provided for @falcLblRoiPct.
  ///
  /// In en, this message translates to:
  /// **'ROI %'**
  String get falcLblRoiPct;

  /// No description provided for @falcLblCompoundInterest.
  ///
  /// In en, this message translates to:
  /// **'Compound Interest'**
  String get falcLblCompoundInterest;

  /// No description provided for @falcLblSimpleInterest.
  ///
  /// In en, this message translates to:
  /// **'Simple Interest'**
  String get falcLblSimpleInterest;

  /// No description provided for @falcLblEstMarketReturns.
  ///
  /// In en, this message translates to:
  /// **'Estimated Market Returns'**
  String get falcLblEstMarketReturns;

  /// No description provided for @falcLblEstMaturityValue.
  ///
  /// In en, this message translates to:
  /// **'Estimated Maturity Value'**
  String get falcLblEstMaturityValue;

  /// No description provided for @falcLblEstMonthlyPayment.
  ///
  /// In en, this message translates to:
  /// **'Estimated Monthly Payment'**
  String get falcLblEstMonthlyPayment;

  /// No description provided for @falcLblExistingEmis.
  ///
  /// In en, this message translates to:
  /// **'Existing EMIs'**
  String get falcLblExistingEmis;

  /// No description provided for @falcLblFinancialYear.
  ///
  /// In en, this message translates to:
  /// **'Financial Year'**
  String get falcLblFinancialYear;

  /// No description provided for @falcLblGrossAnnualIncome.
  ///
  /// In en, this message translates to:
  /// **'Gross Annual Income'**
  String get falcLblGrossAnnualIncome;

  /// No description provided for @falcLblGstPct.
  ///
  /// In en, this message translates to:
  /// **'GST (%)'**
  String get falcLblGstPct;

  /// No description provided for @falcLblGstExclusive.
  ///
  /// In en, this message translates to:
  /// **'GST Exclusive'**
  String get falcLblGstExclusive;

  /// No description provided for @falcLblGstInclusive.
  ///
  /// In en, this message translates to:
  /// **'GST Inclusive'**
  String get falcLblGstInclusive;

  /// No description provided for @falcLblInvestedAmount.
  ///
  /// In en, this message translates to:
  /// **'Invested Amount'**
  String get falcLblInvestedAmount;

  /// No description provided for @falcLblMonthlyContribution.
  ///
  /// In en, this message translates to:
  /// **'Monthly Contribution'**
  String get falcLblMonthlyContribution;

  /// No description provided for @falcLblMonthlyNetIncome.
  ///
  /// In en, this message translates to:
  /// **'Monthly Net Income'**
  String get falcLblMonthlyNetIncome;

  /// No description provided for @falcLblNetWorth.
  ///
  /// In en, this message translates to:
  /// **'Net Worth'**
  String get falcLblNetWorth;

  /// No description provided for @falcLblNewRegime.
  ///
  /// In en, this message translates to:
  /// **'New Regime'**
  String get falcLblNewRegime;

  /// No description provided for @falcLblOldRegime.
  ///
  /// In en, this message translates to:
  /// **'Old Regime'**
  String get falcLblOldRegime;

  /// No description provided for @falcLblOutstandingBalance.
  ///
  /// In en, this message translates to:
  /// **'Outstanding Balance'**
  String get falcLblOutstandingBalance;

  /// No description provided for @falcLblPaymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Payment Method'**
  String get falcLblPaymentMethod;

  /// No description provided for @falcLblProjBalAfter30.
  ///
  /// In en, this message translates to:
  /// **'Projected Balance After 30 Days'**
  String get falcLblProjBalAfter30;

  /// No description provided for @falcLblRemainingBalance.
  ///
  /// In en, this message translates to:
  /// **'Remaining Balance'**
  String get falcLblRemainingBalance;

  /// No description provided for @falcLblTaxAmount.
  ///
  /// In en, this message translates to:
  /// **'Tax Amount'**
  String get falcLblTaxAmount;

  /// No description provided for @falcLblTaxRegime.
  ///
  /// In en, this message translates to:
  /// **'Tax Regime'**
  String get falcLblTaxRegime;

  /// No description provided for @falcLblTaxableIncome.
  ///
  /// In en, this message translates to:
  /// **'Taxable Income'**
  String get falcLblTaxableIncome;

  /// No description provided for @falcLblTotalAmount.
  ///
  /// In en, this message translates to:
  /// **'Total Amount'**
  String get falcLblTotalAmount;

  /// No description provided for @falcLblTotalGrowth.
  ///
  /// In en, this message translates to:
  /// **'Total Growth'**
  String get falcLblTotalGrowth;

  /// No description provided for @falcLblTotalInterestEarned.
  ///
  /// In en, this message translates to:
  /// **'Total Interest Earned'**
  String get falcLblTotalInterestEarned;

  /// No description provided for @falcLblTotalSavings.
  ///
  /// In en, this message translates to:
  /// **'Total Savings'**
  String get falcLblTotalSavings;

  /// No description provided for @falcLblYearsToRetirement.
  ///
  /// In en, this message translates to:
  /// **'Years to Retirement'**
  String get falcLblYearsToRetirement;

  /// No description provided for @falcOptDeductedFromLoanAmt.
  ///
  /// In en, this message translates to:
  /// **'Deducted from loan amount'**
  String get falcOptDeductedFromLoanAmt;

  /// No description provided for @falcOptChargesPaidSep.
  ///
  /// In en, this message translates to:
  /// **'Charges paid separately'**
  String get falcOptChargesPaidSep;

  /// No description provided for @falcExpAnnualDedExceedCtc.
  ///
  /// In en, this message translates to:
  /// **'Annual deductions exceed Annual CTC.'**
  String get falcExpAnnualDedExceedCtc;

  /// No description provided for @falcExpChargesExceedLoan.
  ///
  /// In en, this message translates to:
  /// **'Charges exceed the loan amount.'**
  String get falcExpChargesExceedLoan;

  /// No description provided for @falcExpDiscountsExceedOrig.
  ///
  /// In en, this message translates to:
  /// **'Discounts cannot exceed the original price.'**
  String get falcExpDiscountsExceedOrig;

  /// No description provided for @falcExpMinPayNoCover.
  ///
  /// In en, this message translates to:
  /// **'Minimum payment does not cover interest; balance will not reduce.'**
  String get falcExpMinPayNoCover;

  /// No description provided for @falcExpMonthlyPayExceedInt.
  ///
  /// In en, this message translates to:
  /// **'Monthly payment must exceed the first month interest.'**
  String get falcExpMonthlyPayExceedInt;

  /// No description provided for @falcExpRetireGtCurrent.
  ///
  /// In en, this message translates to:
  /// **'Retirement Age must be greater than Current Age.'**
  String get falcExpRetireGtCurrent;

  /// No description provided for @falcExpClearWithin100Yrs.
  ///
  /// In en, this message translates to:
  /// **'This payment will not clear the balance within 100 years.'**
  String get falcExpClearWithin100Yrs;

  /// No description provided for @falcExpUnpaidExceedWorking.
  ///
  /// In en, this message translates to:
  /// **'Unpaid leave days cannot exceed working days per month.'**
  String get falcExpUnpaidExceedWorking;

  /// No description provided for @falcExpEpfConstBasic.
  ///
  /// In en, this message translates to:
  /// **'Assumes constant basic salary and EPFO-notified annual interest rate.'**
  String get falcExpEpfConstBasic;

  /// No description provided for @falcExpConstAprNoFees.
  ///
  /// In en, this message translates to:
  /// **'Constant APR, no new purchases or late fees.'**
  String get falcExpConstAprNoFees;

  /// No description provided for @falcExpDirectHike.
  ///
  /// In en, this message translates to:
  /// **'Direct percentage increment on current monthly/annual salary.'**
  String get falcExpDirectHike;

  /// No description provided for @falcExpEstActualDiffer.
  ///
  /// In en, this message translates to:
  /// **'Estimated result; actual terms and rounding may differ.'**
  String get falcExpEstActualDiffer;

  /// No description provided for @falcExpGrowthVary.
  ///
  /// In en, this message translates to:
  /// **'Illustrative growth estimate. Actual returns may vary.'**
  String get falcExpGrowthVary;

  /// No description provided for @falcExpNpsVerify.
  ///
  /// In en, this message translates to:
  /// **'Illustrative NPS calculation. Verify applicable NPS rules.'**
  String get falcExpNpsVerify;

  /// No description provided for @falcExpProcFeeTax.
  ///
  /// In en, this message translates to:
  /// **'Tax is applied to the processing fee only. Other charges are added as entered; their tax treatment may differ by lender.'**
  String get falcExpProcFeeTax;

  /// No description provided for @falcExpUtilExceed100.
  ///
  /// In en, this message translates to:
  /// **'Utilization can exceed 100% if the balance exceeds the assigned limit.'**
  String get falcExpUtilExceed100;

  /// No description provided for @falcExpFdCompoundedN.
  ///
  /// In en, this message translates to:
  /// **'Fixed deposit returns compounded {n}x/year (before TDS if applicable).'**
  String falcExpFdCompoundedN(String n);

  /// FinPro: Cancel
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get finProCancel;

  /// FinPro: Send
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get finProSend;

  /// FinPro: Verify ICAI Member Credentials
  ///
  /// In en, this message translates to:
  /// **'Verify ICAI Member Credentials'**
  String get finProIcaiTitle;

  /// FinPro: Submit your official membership records for institutional CA accreditation.
  ///
  /// In en, this message translates to:
  /// **'Submit your official membership records for institutional CA accreditation.'**
  String get finProIcaiSubtitle;

  /// FinPro: ICAI credentials submitted successfully for institutional verification.
  ///
  /// In en, this message translates to:
  /// **'ICAI credentials submitted successfully for institutional verification.'**
  String get finProIcaiSubmittedMsg;

  /// FinPro: CA Full Name
  ///
  /// In en, this message translates to:
  /// **'CA Full Name'**
  String get finProIcaiFullName;

  /// FinPro: e.g. CA Rajesh Sharma
  ///
  /// In en, this message translates to:
  /// **'e.g. CA Rajesh Sharma'**
  String get finProIcaiFullNameHint;

  /// FinPro: Firm / Practice Name
  ///
  /// In en, this message translates to:
  /// **'Firm / Practice Name'**
  String get finProIcaiFirmName;

  /// FinPro: e.g. Sharma & Associates LLP
  ///
  /// In en, this message translates to:
  /// **'e.g. Sharma & Associates LLP'**
  String get finProIcaiFirmNameHint;

  /// FinPro: ICAI Membership / Reg No.
  ///
  /// In en, this message translates to:
  /// **'ICAI Membership / Reg No.'**
  String get finProIcaiMembershipNo;

  /// FinPro: Professional Email
  ///
  /// In en, this message translates to:
  /// **'Professional Email'**
  String get finProIcaiEmail;

  /// FinPro: Certificate of Practice (COP)
  ///
  /// In en, this message translates to:
  /// **'Certificate of Practice (COP)'**
  String get finProIcaiCopLabel;

  /// FinPro: Member Designation
  ///
  /// In en, this message translates to:
  /// **'Member Designation'**
  String get finProIcaiDesignationLabel;

  /// FinPro: ICAI Regional Council Chapter
  ///
  /// In en, this message translates to:
  /// **'ICAI Regional Council Chapter'**
  String get finProIcaiChapterLabel;

  /// FinPro: Professional Office Address
  ///
  /// In en, this message translates to:
  /// **'Professional Office Address'**
  String get finProIcaiAddressLabel;

  /// FinPro: Enter registered practice address, city, state, and pincode...
  ///
  /// In en, this message translates to:
  /// **'Enter registered practice address, city, state, and pincode...'**
  String get finProIcaiAddressHint;

  /// FinPro: Submit Verification
  ///
  /// In en, this message translates to:
  /// **'Submit Verification'**
  String get finProIcaiSubmitShort;

  /// FinPro: Submit for ICAI Verification
  ///
  /// In en, this message translates to:
  /// **'Submit for ICAI Verification'**
  String get finProIcaiSubmitFull;

  /// FinPro: Active
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get finProCopActive;

  /// FinPro: Inactive
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get finProCopInactive;

  /// FinPro: Applied
  ///
  /// In en, this message translates to:
  /// **'Applied'**
  String get finProCopApplied;

  /// FinPro: Under Renewal
  ///
  /// In en, this message translates to:
  /// **'Under Renewal'**
  String get finProCopUnderRenewal;

  /// FinPro: Associate Member (ACA)
  ///
  /// In en, this message translates to:
  /// **'Associate Member (ACA)'**
  String get finProDesigAca;

  /// FinPro: Fellow Member (FCA)
  ///
  /// In en, this message translates to:
  /// **'Fellow Member (FCA)'**
  String get finProDesigFca;

  /// FinPro: Please enter your CA Full Name.
  ///
  /// In en, this message translates to:
  /// **'Please enter your CA Full Name.'**
  String get finProErrFullName;

  /// FinPro: Please enter a valid 6-digit ICAI Membership / Reg No.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid 6-digit ICAI Membership / Reg No.'**
  String get finProErrRegNo;

  /// FinPro: Please enter your Firm / Practice Name.
  ///
  /// In en, this message translates to:
  /// **'Please enter your Firm / Practice Name.'**
  String get finProErrFirmName;

  /// FinPro: Please enter a valid Official Professional Email.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid Official Professional Email.'**
  String get finProErrProfEmail;

  /// FinPro: Register New Taxpayer Client
  ///
  /// In en, this message translates to:
  /// **'Register New Taxpayer Client'**
  String get finProRegisterClientTitle;

  /// FinPro: TAXPAYER FULL NAME
  ///
  /// In en, this message translates to:
  /// **'TAXPAYER FULL NAME'**
  String get finProTaxpayerFullName;

  /// FinPro: EMAIL ADDRESS
  ///
  /// In en, this message translates to:
  /// **'EMAIL ADDRESS'**
  String get finProEmailAddressUpper;

  /// FinPro: TAX REGIME
  ///
  /// In en, this message translates to:
  /// **'TAX REGIME'**
  String get finProTaxRegimeUpper;

  /// FinPro: New Tax Regime
  ///
  /// In en, this message translates to:
  /// **'New Tax Regime'**
  String get finProNewTaxRegime;

  /// FinPro: Old Tax Regime
  ///
  /// In en, this message translates to:
  /// **'Old Tax Regime'**
  String get finProOldTaxRegime;

  /// FinPro: EST. ANNUAL INCOME (₹)
  ///
  /// In en, this message translates to:
  /// **'EST. ANNUAL INCOME (₹)'**
  String get finProEstAnnualIncome;

  /// FinPro: Register Client
  ///
  /// In en, this message translates to:
  /// **'Register Client'**
  String get finProRegisterClientBtn;

  /// FinPro: Request Document from Taxpayer
  ///
  /// In en, this message translates to:
  /// **'Request Document from Taxpayer'**
  String get finProRequestDocTitle;

  /// FinPro: SELECT CLIENT
  ///
  /// In en, this message translates to:
  /// **'SELECT CLIENT'**
  String get finProSelectClientUpper;

  /// FinPro: Select Client...
  ///
  /// In en, this message translates to:
  /// **'Select Client...'**
  String get finProSelectClientPlaceholder;

  /// FinPro: REQUEST TITLE
  ///
  /// In en, this message translates to:
  /// **'REQUEST TITLE'**
  String get finProRequestTitleUpper;

  /// FinPro: e.g. Form 16 Q4, Q1 GST Ledger...
  ///
  /// In en, this message translates to:
  /// **'e.g. Form 16 Q4, Q1 GST Ledger...'**
  String get finProRequestTitleHint;

  /// FinPro: DESCRIPTION / INSTRUCTIONS
  ///
  /// In en, this message translates to:
  /// **'DESCRIPTION / INSTRUCTIONS'**
  String get finProDescInstructionsUpper;

  /// FinPro: Please describe the instructions for the client...
  ///
  /// In en, this message translates to:
  /// **'Please describe the instructions for the client...'**
  String get finProDescInstructionsHint;

  /// FinPro: DOCUMENT CATEGORY
  ///
  /// In en, this message translates to:
  /// **'DOCUMENT CATEGORY'**
  String get finProDocCategoryUpper;

  /// FinPro: PRIORITY
  ///
  /// In en, this message translates to:
  /// **'PRIORITY'**
  String get finProPriorityUpper;

  /// FinPro: Low
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get finProPriorityLow;

  /// FinPro: Medium
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get finProPriorityMedium;

  /// FinPro: High
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get finProPriorityHigh;

  /// FinPro: Critical
  ///
  /// In en, this message translates to:
  /// **'Critical'**
  String get finProPriorityCritical;

  /// FinPro: Document request issued successfully.
  ///
  /// In en, this message translates to:
  /// **'Document request issued successfully.'**
  String get finProDocRequestIssued;

  /// FinPro: Issue Request
  ///
  /// In en, this message translates to:
  /// **'Issue Request'**
  String get finProIssueRequestBtn;

  /// FinPro: Verify Vendor Invoice against
  ///
  /// In en, this message translates to:
  /// **'Verify Vendor Invoice against'**
  String get finProVerifyInvoiceHeader;

  /// FinPro: Vendor GSTIN
  ///
  /// In en, this message translates to:
  /// **'Vendor GSTIN'**
  String get finProVendorGstin;

  /// FinPro: Vendor Name
  ///
  /// In en, this message translates to:
  /// **'Vendor Name'**
  String get finProVendorName;

  /// FinPro: Invoice Total Amount (INR)
  ///
  /// In en, this message translates to:
  /// **'Invoice Total Amount (INR)'**
  String get finProInvoiceTotalInr;

  /// FinPro: GST Rate %
  ///
  /// In en, this message translates to:
  /// **'GST Rate %'**
  String get finProGstRatePct;

  /// FinPro: Match GSTR-2B
  ///
  /// In en, this message translates to:
  /// **'Match GSTR-2B'**
  String get finProMatchGstr2b;

  /// FinPro: Settle Reconciliation Status
  ///
  /// In en, this message translates to:
  /// **'Settle Reconciliation Status'**
  String get finProSettleReconciliationBtn;

  /// FinPro: Invite New Team Member
  ///
  /// In en, this message translates to:
  /// **'Invite New Team Member'**
  String get finProInviteTeamTitle;

  /// FinPro: EMAIL ADDRESS (MAIL ID)
  ///
  /// In en, this message translates to:
  /// **'EMAIL ADDRESS (MAIL ID)'**
  String get finProEmailMailIdUpper;

  /// FinPro: PROPOSED ROLE / DESIGNATION
  ///
  /// In en, this message translates to:
  /// **'PROPOSED ROLE / DESIGNATION'**
  String get finProProposedRoleUpper;

  /// FinPro: Send Invitation
  ///
  /// In en, this message translates to:
  /// **'Send Invitation'**
  String get finProSendInvitationBtn;

  /// FinPro: Please enter a valid email address.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email address.'**
  String get finProErrValidEmail;

  /// FinPro: Invitation sent to {email}
  ///
  /// In en, this message translates to:
  /// **'Invitation sent to {email}'**
  String finProInvitationSentTo(String email);

  /// FinPro: Assign Practice Operation Task
  ///
  /// In en, this message translates to:
  /// **'Assign Practice Operation Task'**
  String get finProAssignTaskTitle;

  /// FinPro: BUSINESS OWNER EMAIL (For sync & notification) *
  ///
  /// In en, this message translates to:
  /// **'BUSINESS OWNER EMAIL (For sync & notification) *'**
  String get finProOwnerEmailLabel;

  /// FinPro: TASK DESCRIPTION TITLE
  ///
  /// In en, this message translates to:
  /// **'TASK DESCRIPTION TITLE'**
  String get finProTaskDescTitleUpper;

  /// FinPro: Draft return, verify investment deductions...
  ///
  /// In en, this message translates to:
  /// **'Draft return, verify investment deductions...'**
  String get finProTaskDescHint;

  /// FinPro: DUE DATE
  ///
  /// In en, this message translates to:
  /// **'DUE DATE'**
  String get finProDueDateUpper;

  /// FinPro: Require document upload from client
  ///
  /// In en, this message translates to:
  /// **'Require document upload from client'**
  String get finProRequireDocUpload;

  /// FinPro: Assign Task
  ///
  /// In en, this message translates to:
  /// **'Assign Task'**
  String get finProAssignTaskBtn;

  /// FinPro: Operation task "{title}" assigned to {client} successfully.
  ///
  /// In en, this message translates to:
  /// **'Operation task \"{title}\" assigned to {client} successfully.'**
  String finProTaskAssignedNamed(String title, String client);

  /// FinPro: Operation task assigned to {client} successfully.
  ///
  /// In en, this message translates to:
  /// **'Operation task assigned to {client} successfully.'**
  String finProTaskAssignedGeneric(String client);

  /// FinPro: FIN-PRO-Assigned Compliance Checklist
  ///
  /// In en, this message translates to:
  /// **'FIN-PRO-Assigned Compliance Checklist'**
  String get finProFintechChecklistTitle;

  /// FinPro: These are the live compliance and audit actions assigned to your account by your connected FIN-PRO. Mark them as 'Completed' or 'In Progress' to sync status in real time.
  ///
  /// In en, this message translates to:
  /// **'These are the live compliance and audit actions assigned to your account by your connected FIN-PRO. Mark them as \'Completed\' or \'In Progress\' to sync status in real time.'**
  String get finProFintechChecklistDesc;

  /// FinPro: TASK DETAILS
  ///
  /// In en, this message translates to:
  /// **'TASK DETAILS'**
  String get finProTaskDetailsUpper;

  /// FinPro: FILING STATUS / ACTION
  ///
  /// In en, this message translates to:
  /// **'FILING STATUS / ACTION'**
  String get finProFilingStatusActionUpper;

  /// FinPro: Uploaded
  ///
  /// In en, this message translates to:
  /// **'Uploaded'**
  String get finProUploadedLabel;

  /// FinPro: Accountant
  /// Connection
  ///
  /// In en, this message translates to:
  /// **'Accountant\nConnection'**
  String get finProAccountantConnection;

  /// FinPro: Connected
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get finProConnectedBadge;

  /// FinPro: Authorized Accountant Partner • Connected since {date}
  ///
  /// In en, this message translates to:
  /// **'Authorized Accountant Partner • Connected since {date}'**
  String finProAuthAccountantPartner(String date);

  /// FinPro: Security Clearance & Shared Privileges:
  ///
  /// In en, this message translates to:
  /// **'Security Clearance & Shared Privileges:'**
  String get finProSecurityClearanceTitle;

  /// FinPro: Check GST & Tax Records
  ///
  /// In en, this message translates to:
  /// **'Check GST & Tax Records'**
  String get finProPrivGstTitle;

  /// FinPro: Validates input credit & filing status
  ///
  /// In en, this message translates to:
  /// **'Validates input credit & filing status'**
  String get finProPrivGstSub;

  /// FinPro: Analyze Invoices & Fraud Risks
  ///
  /// In en, this message translates to:
  /// **'Analyze Invoices & Fraud Risks'**
  String get finProPrivFraudTitle;

  /// FinPro: Flags suspicious payments & variance scores
  ///
  /// In en, this message translates to:
  /// **'Flags suspicious payments & variance scores'**
  String get finProPrivFraudSub;

  /// FinPro: Map International Accounts
  ///
  /// In en, this message translates to:
  /// **'Map International Accounts'**
  String get finProPrivIntlTitle;

  /// FinPro: IFRS / US GAAP layout mapping
  ///
  /// In en, this message translates to:
  /// **'IFRS / US GAAP layout mapping'**
  String get finProPrivIntlSub;

  /// FinPro: Reconcile Bank Feed Transactions
  ///
  /// In en, this message translates to:
  /// **'Reconcile Bank Feed Transactions'**
  String get finProPrivBankTitle;

  /// FinPro: Matches inbound ledger payments
  ///
  /// In en, this message translates to:
  /// **'Matches inbound ledger payments'**
  String get finProPrivBankSub;

  /// FinPro: Government & Compliance Portal Credentials (Private Sharing)
  ///
  /// In en, this message translates to:
  /// **'Government & Compliance Portal Credentials (Private Sharing)'**
  String get finProPortalCredsTitle;

  /// FinPro: Only your connected Chartered Accountant / Auditor can access these credentials after you choose to share them.
  ///
  /// In en, this message translates to:
  /// **'Only your connected Chartered Accountant / Auditor can access these credentials after you choose to share them.'**
  String get finProPortalCredsDesc;

  /// FinPro: Show Password
  ///
  /// In en, this message translates to:
  /// **'Show Password'**
  String get finProShowPassword;

  /// FinPro: Status:
  ///
  /// In en, this message translates to:
  /// **'Status: '**
  String get finProStatusLabel;

  /// FinPro: Shared with CA
  ///
  /// In en, this message translates to:
  /// **'Shared with CA'**
  String get finProSharedWithCa;

  /// FinPro: Not Shared
  ///
  /// In en, this message translates to:
  /// **'Not Shared'**
  String get finProNotShared;

  /// FinPro: Save & Share {portal} with CA
  ///
  /// In en, this message translates to:
  /// **'Save & Share {portal} with CA'**
  String finProSaveSharePortal(String portal);

  /// FinPro: Compliance & Tax Portals Supported
  ///
  /// In en, this message translates to:
  /// **'Compliance & Tax Portals Supported'**
  String get finProPortalsSupportedTitle;

  /// FinPro: Professional Service Payment History
  ///
  /// In en, this message translates to:
  /// **'Professional Service Payment History'**
  String get finProPaymentHistoryTitle;

  /// FinPro: No payment history recorded yet.
  ///
  /// In en, this message translates to:
  /// **'No payment history recorded yet.'**
  String get finProNoPaymentHistory;

  /// FinPro: Type your message to your FIN-PRO partner...
  ///
  /// In en, this message translates to:
  /// **'Type your message to your FIN-PRO partner...'**
  String get finProChatHint;

  /// FinPro: ICAI Credential Audit & Verification
  ///
  /// In en, this message translates to:
  /// **'ICAI Credential Audit & Verification'**
  String get finProIcaiAuditTitle;

  /// FinPro: Statutory Chartered Accountant registration validation for FIN-PRO Suite
  ///
  /// In en, this message translates to:
  /// **'Statutory Chartered Accountant registration validation for FIN-PRO Suite'**
  String get finProIcaiAuditSubtitle;

  /// FinPro: Certificate of Practice (COP) Status
  ///
  /// In en, this message translates to:
  /// **'Certificate of Practice (COP) Status'**
  String get finProIcaiCopStatusLabel;

  /// FinPro: Designation / Classification
  ///
  /// In en, this message translates to:
  /// **'Designation / Classification'**
  String get finProIcaiDesigClassLabel;

  /// FinPro: Regional Council Jurisdiction
  ///
  /// In en, this message translates to:
  /// **'Regional Council Jurisdiction'**
  String get finProIcaiJurisdictionLabel;

  /// FinPro: Registered Office Address
  ///
  /// In en, this message translates to:
  /// **'Registered Office Address'**
  String get finProIcaiRegOfficeLabel;

  /// FinPro: Enter firm or practice registered address as per ICAI records
  ///
  /// In en, this message translates to:
  /// **'Enter firm or practice registered address as per ICAI records'**
  String get finProIcaiRegOfficeHint;

  /// FinPro: Submit for Institutional Verification
  ///
  /// In en, this message translates to:
  /// **'Submit for Institutional Verification'**
  String get finProIcaiSubmitInstitutional;

  /// FinPro: Active (Holding Valid COP)
  ///
  /// In en, this message translates to:
  /// **'Active (Holding Valid COP)'**
  String get finProCopActiveValid;

  /// FinPro: Inactive / Under Transfer
  ///
  /// In en, this message translates to:
  /// **'Inactive / Under Transfer'**
  String get finProCopInactiveTransfer;

  /// FinPro: Home
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get finProTabHome;

  /// FinPro: Clients
  ///
  /// In en, this message translates to:
  /// **'Clients'**
  String get finProTabClients;

  /// FinPro: Tasks
  ///
  /// In en, this message translates to:
  /// **'Tasks'**
  String get finProTabTasks;

  /// FinPro: Teams
  ///
  /// In en, this message translates to:
  /// **'Teams'**
  String get finProTabTeams;

  /// FinPro: Time Tracking
  ///
  /// In en, this message translates to:
  /// **'Time Tracking'**
  String get finProTabTimeTracking;

  /// FinPro: Workpaper
  ///
  /// In en, this message translates to:
  /// **'Workpaper'**
  String get finProTabWorkpaper;

  /// FinPro: Smart Vouching & Sampler
  ///
  /// In en, this message translates to:
  /// **'Smart Vouching & Sampler'**
  String get finProTabSmartVouching;

  /// FinPro: Fixed Asset & Depreciation
  ///
  /// In en, this message translates to:
  /// **'Fixed Asset & Depreciation'**
  String get finProTabFixedAsset;

  /// FinPro: Direct Bank BRS Engine
  ///
  /// In en, this message translates to:
  /// **'Direct Bank BRS Engine'**
  String get finProTabDirectBrs;

  /// FinPro: Rule Book
  ///
  /// In en, this message translates to:
  /// **'Rule Book'**
  String get finProTabRuleBook;

  /// FinPro: Consult
  ///
  /// In en, this message translates to:
  /// **'Consult'**
  String get finProTabConsult;

  /// FinPro: Reports
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get finProTabReports;

  /// FinPro: Senior CA
  ///
  /// In en, this message translates to:
  /// **'Senior CA'**
  String get finProTabSeniorCa;

  /// FinPro: Tax Auditor
  ///
  /// In en, this message translates to:
  /// **'Tax Auditor'**
  String get finProTabTaxAuditor;

  /// FinPro: Auditor & Advisory Workspace
  ///
  /// In en, this message translates to:
  /// **'Auditor & Advisory Workspace'**
  String get finProHeroTitle;

  /// FinPro: Statutory & tax audit modules, and ICAI digital workpapers
  ///
  /// In en, this message translates to:
  /// **'Statutory & tax audit modules, and ICAI digital workpapers'**
  String get finProHeroSubtitle;

  /// FinPro: ICAI VERIFIED
  ///
  /// In en, this message translates to:
  /// **'ICAI VERIFIED'**
  String get finProBadgeIcaiVerified;

  /// FinPro: ACTIVE PRACTICE
  ///
  /// In en, this message translates to:
  /// **'ACTIVE PRACTICE'**
  String get finProBadgeActivePractice;

  /// FinPro: Compliance Score
  ///
  /// In en, this message translates to:
  /// **'Compliance Score'**
  String get finProComplianceScore;

  /// FinPro: Statutory Trackers
  ///
  /// In en, this message translates to:
  /// **'Statutory Trackers'**
  String get finProStatutoryTrackers;

  /// FinPro: Client Portfolios
  ///
  /// In en, this message translates to:
  /// **'Client Portfolios'**
  String get finProClientPortfolios;

  /// FinPro: ICAI Details
  ///
  /// In en, this message translates to:
  /// **'ICAI Details'**
  String get finProIcaiDetailsBtn;

  /// FinPro: Verify ICAI
  ///
  /// In en, this message translates to:
  /// **'Verify ICAI'**
  String get finProVerifyIcaiBtn;

  /// FinPro: Add Client
  ///
  /// In en, this message translates to:
  /// **'Add Client'**
  String get finProAddClientBtn;

  /// FinPro: FIN-PRO Firm Advisory Workspace
  ///
  /// In en, this message translates to:
  /// **'FIN-PRO Firm Advisory Workspace'**
  String get finProHeroBanner;

  /// FinPro: Active Compliance Audits
  ///
  /// In en, this message translates to:
  /// **'Active Compliance Audits'**
  String get finProActiveAuditsLabel;

  /// FinPro: Signing Partner / Auditor
  ///
  /// In en, this message translates to:
  /// **'Signing Partner / Auditor'**
  String get finProSigningPartner;

  /// FinPro: ICAI ACCREDITED
  ///
  /// In en, this message translates to:
  /// **'ICAI ACCREDITED'**
  String get finProIcaiAccreditedBadge;

  /// FinPro: VERIFICATION REQUIRED
  ///
  /// In en, this message translates to:
  /// **'VERIFICATION REQUIRED'**
  String get finProVerificationRequiredBadge;

  /// FinPro: Verify ICAI membership & COP to enable automated UDIN generation & statutory e-filing.
  ///
  /// In en, this message translates to:
  /// **'Verify ICAI membership & COP to enable automated UDIN generation & statutory e-filing.'**
  String get finProVerifyIcaiPrompt;

  /// FinPro: Verify ICAI Credentials
  ///
  /// In en, this message translates to:
  /// **'Verify ICAI Credentials'**
  String get finProVerifyIcaiCredsBtn;

  /// FinPro: Credentials Verified
  ///
  /// In en, this message translates to:
  /// **'Credentials Verified'**
  String get finProCredsVerifiedBtn;

  /// FinPro: Total Practice Clients
  ///
  /// In en, this message translates to:
  /// **'Total Practice Clients'**
  String get finProStatTotalClients;

  /// FinPro: Active Taxpayers Portal
  ///
  /// In en, this message translates to:
  /// **'Active Taxpayers Portal'**
  String get finProStatActiveTaxpayers;

  /// FinPro: Awaiting Client Uploads
  ///
  /// In en, this message translates to:
  /// **'Awaiting Client Uploads'**
  String get finProStatAwaitingUploads;

  /// FinPro: Outbound requests pending
  ///
  /// In en, this message translates to:
  /// **'Outbound requests pending'**
  String get finProStatOutboundPending;

  /// FinPro: Open Compliance Tasks
  ///
  /// In en, this message translates to:
  /// **'Open Compliance Tasks'**
  String get finProStatOpenTasks;

  /// FinPro: Filing checklist items
  ///
  /// In en, this message translates to:
  /// **'Filing checklist items'**
  String get finProStatChecklistItems;

  /// FinPro: Timesheet Records
  ///
  /// In en, this message translates to:
  /// **'Timesheet Records'**
  String get finProStatTimesheetRecords;

  /// FinPro: Logged consulting blocks
  ///
  /// In en, this message translates to:
  /// **'Logged consulting blocks'**
  String get finProStatLoggedBlocks;

  /// FinPro: Quick Practice Actions
  ///
  /// In en, this message translates to:
  /// **'Quick Practice Actions'**
  String get finProQuickActionsTitle;

  /// FinPro: Add New Practice Client
  ///
  /// In en, this message translates to:
  /// **'Add New Practice Client'**
  String get finProQuickAddClient;

  /// FinPro: Request Client Document
  ///
  /// In en, this message translates to:
  /// **'Request Client Document'**
  String get finProQuickRequestDoc;

  /// FinPro: Create Operations Task
  ///
  /// In en, this message translates to:
  /// **'Create Operations Task'**
  String get finProQuickCreateTask;

  /// FinPro: Activate FIN-PRO
  ///
  /// In en, this message translates to:
  /// **'Activate FIN-PRO'**
  String get finProActivateFinPro;

  /// FinPro: Select a FIN-PRO subscription plan to activate:
  ///
  /// In en, this message translates to:
  /// **'Select a FIN-PRO subscription plan to activate:'**
  String get finProSelectPlanPrompt;

  /// FinPro: Activate
  ///
  /// In en, this message translates to:
  /// **'Activate'**
  String get finProActivateBtn;

  /// FinPro: Run Compliance Scan
  ///
  /// In en, this message translates to:
  /// **'Run Compliance Scan'**
  String get finProRunComplianceScan;

  /// FinPro: Run Scan
  ///
  /// In en, this message translates to:
  /// **'Run Scan'**
  String get finProRunScanBtn;

  /// FinPro: No connected clients found to run compliance scan.
  ///
  /// In en, this message translates to:
  /// **'No connected clients found to run compliance scan.'**
  String get finProNoClientsScan;

  /// FinPro: No compliance issues detected.
  ///
  /// In en, this message translates to:
  /// **'No compliance issues detected.'**
  String get finProNoIssuesDetected;

  /// FinPro: Close
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get finProCloseBtn;

  /// FinPro: Back to Teams
  ///
  /// In en, this message translates to:
  /// **'Back to Teams'**
  String get finProBackToTeams;

  /// FinPro: Team Invitations & Requests
  ///
  /// In en, this message translates to:
  /// **'Team Invitations & Requests'**
  String get finProTeamInvitationsTitle;

  /// FinPro: Approve join requests or track pending invitations.
  ///
  /// In en, this message translates to:
  /// **'Approve join requests or track pending invitations.'**
  String get finProTeamInvitationsSub;

  /// FinPro: No Pending Requests
  ///
  /// In en, this message translates to:
  /// **'No Pending Requests'**
  String get finProNoPendingRequests;

  /// FinPro: All team invitations and member requests have been fully processed.
  ///
  /// In en, this message translates to:
  /// **'All team invitations and member requests have been fully processed.'**
  String get finProNoPendingRequestsSub;

  /// FinPro: Incoming Invitations
  ///
  /// In en, this message translates to:
  /// **'Incoming Invitations'**
  String get finProIncomingInvitations;

  /// FinPro: Outgoing Invitations
  ///
  /// In en, this message translates to:
  /// **'Outgoing Invitations'**
  String get finProOutgoingInvitations;

  /// FinPro: Accept
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get finProAcceptBtn;

  /// FinPro: Decline
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get finProDeclineBtn;

  /// FinPro: Revoke
  ///
  /// In en, this message translates to:
  /// **'Revoke'**
  String get finProRevokeBtn;

  /// FinPro: Invitation accepted
  ///
  /// In en, this message translates to:
  /// **'Invitation accepted'**
  String get finProInvitationAccepted;

  /// FinPro: Invitation declined
  ///
  /// In en, this message translates to:
  /// **'Invitation declined'**
  String get finProInvitationDeclined;

  /// FinPro: Invitation revoked
  ///
  /// In en, this message translates to:
  /// **'Invitation revoked'**
  String get finProInvitationRevoked;

  /// FinPro: Filing Compliance & Master Sheets
  ///
  /// In en, this message translates to:
  /// **'Filing Compliance & Master Sheets'**
  String get finProReportsTitle;

  /// FinPro: Compile Master Audit Sheet
  ///
  /// In en, this message translates to:
  /// **'Compile Master Audit Sheet'**
  String get finProCompileMasterBtn;

  /// FinPro: No practice clients registered in workspace database.
  ///
  /// In en, this message translates to:
  /// **'No practice clients registered in workspace database.'**
  String get finProNoClientsInDb;

  /// FinPro: Subscription & Billing
  ///
  /// In en, this message translates to:
  /// **'Subscription & Billing'**
  String get subHeaderTitle;

  /// FinPro: Manage your subscription, features and billing history.
  ///
  /// In en, this message translates to:
  /// **'Manage your subscription, features and billing history.'**
  String get subHeaderSubtitle;

  /// FinPro: Annual Billing Cycle
  ///
  /// In en, this message translates to:
  /// **'Annual Billing Cycle'**
  String get subAnnualBillingCycle;

  /// FinPro: Monthly Billing Cycle
  ///
  /// In en, this message translates to:
  /// **'Monthly Billing Cycle'**
  String get subMonthlyBillingCycle;

  /// FinPro: ACTIVE
  ///
  /// In en, this message translates to:
  /// **'ACTIVE'**
  String get subActiveUpper;

  /// FinPro: Loading...
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get subLoading;

  /// FinPro: Free Plan
  ///
  /// In en, this message translates to:
  /// **'Free Plan'**
  String get subFreePlan;

  /// FinPro: Connect your account to view your active subscription details.
  ///
  /// In en, this message translates to:
  /// **'Connect your account to view your active subscription details.'**
  String get subConnectAccountPrompt;

  /// FinPro: Included via {plan} bundle ({email}).
  ///
  /// In en, this message translates to:
  /// **'Included via {plan} bundle ({email}).'**
  String subIncludedViaBundle(String plan, String email);

  /// FinPro: Active for {user} ({tier}).
  ///
  /// In en, this message translates to:
  /// **'Active for {user} ({tier}).'**
  String subActiveForUser(String user, String tier);

  /// FinPro: NEXT RENEWAL
  ///
  /// In en, this message translates to:
  /// **'NEXT RENEWAL'**
  String get subNextRenewalUpper;

  /// FinPro: SUBSCRIPTION
  ///
  /// In en, this message translates to:
  /// **'SUBSCRIPTION'**
  String get subSubscriptionUpper;

  /// FinPro: ACTIVE PLAN:
  ///
  /// In en, this message translates to:
  /// **'ACTIVE PLAN:  '**
  String get subActivePlanPrefix;

  /// FinPro: Payment not confirmed
  ///
  /// In en, this message translates to:
  /// **'Payment not confirmed'**
  String get subPaymentNotConfirmedTitle;

  /// FinPro: Cliks could not find this order or its verification endpoint (HTTP 404). Keep your order reference and contact support before paying again.
  ///
  /// In en, this message translates to:
  /// **'Cliks could not find this order or its verification endpoint (HTTP 404). Keep your order reference and contact support before paying again.'**
  String get subOrderNotFoundDefault;

  /// FinPro: Recheck status
  ///
  /// In en, this message translates to:
  /// **'Recheck status'**
  String get subRecheckStatus;

  /// FinPro: Plan activated: {plan}
  ///
  /// In en, this message translates to:
  /// **'Plan activated: {plan}'**
  String subPlanActivated(String plan);

  /// FinPro: Payment for order {orderId} is currently "{status}". Tap Recheck status to verify again without creating a new charge.
  ///
  /// In en, this message translates to:
  /// **'Payment for order {orderId} is currently \"{status}\". Tap Recheck status to verify again without creating a new charge.'**
  String subPaymentStatusPendingMsg(String orderId, String status);

  /// FinPro: Cliks could not confirm order {orderId}{statusSuffix}. Tap Recheck status to retry verification without paying again.
  ///
  /// In en, this message translates to:
  /// **'Cliks could not confirm order {orderId}{statusSuffix}. Tap Recheck status to retry verification without paying again.'**
  String subCouldNotConfirmOrder(String orderId, String statusSuffix);

  /// FinPro: Server returned an incomplete Cashfree session for order {orderId}.
  ///
  /// In en, this message translates to:
  /// **'Server returned an incomplete Cashfree session for order {orderId}.'**
  String subIncompleteCashfreeSession(String orderId);

  /// FinPro: Payment cancelled.
  ///
  /// In en, this message translates to:
  /// **'Payment cancelled.'**
  String get subPaymentCancelled;

  /// FinPro: Cliks could not connect to Cashfree checkout for order {orderId}. Keep your order reference and contact support before paying again.
  ///
  /// In en, this message translates to:
  /// **'Cliks could not connect to Cashfree checkout for order {orderId}. Keep your order reference and contact support before paying again.'**
  String subCashfreeConnectFailed(String orderId);

  /// FinPro: Upgrade Plan — {plan}
  ///
  /// In en, this message translates to:
  /// **'Upgrade Plan — {plan}'**
  String subUpgradePlanTitle(String plan);

  /// FinPro: Monthly (₹{amount})
  ///
  /// In en, this message translates to:
  /// **'Monthly (₹{amount})'**
  String subMonthlyAmountChip(int amount);

  /// FinPro: Annual (₹{amount})
  ///
  /// In en, this message translates to:
  /// **'Annual (₹{amount})'**
  String subAnnualAmountChip(int amount);

  /// FinPro: Customer Name
  ///
  /// In en, this message translates to:
  /// **'Customer Name'**
  String get subCustomerNameLabel;

  /// FinPro: Customer Email
  ///
  /// In en, this message translates to:
  /// **'Customer Email'**
  String get subCustomerEmailLabel;

  /// FinPro: Customer Phone (10 digits)
  ///
  /// In en, this message translates to:
  /// **'Customer Phone (10 digits)'**
  String get subCustomerPhoneLabel;

  /// FinPro: Order Created: {orderId}
  ///
  /// In en, this message translates to:
  /// **'Order Created: {orderId}'**
  String subOrderCreated(String orderId);

  /// FinPro: Environment: {env} ({mode})
  ///
  /// In en, this message translates to:
  /// **'Environment: {env} ({mode})'**
  String subEnvironmentLabel(String env, String mode);

  /// FinPro: Open Cashfree Payment
  ///
  /// In en, this message translates to:
  /// **'Open Cashfree Payment'**
  String get subOpenCashfreePayment;

  /// FinPro: Name, email, and phone are required.
  ///
  /// In en, this message translates to:
  /// **'Name, email, and phone are required.'**
  String get subErrFieldsRequired;

  /// FinPro: Create Order (₹{amount})
  ///
  /// In en, this message translates to:
  /// **'Create Order (₹{amount})'**
  String subCreateOrderAmount(int amount);

  /// FinPro: Plan verified ({status}): {tier}
  ///
  /// In en, this message translates to:
  /// **'Plan verified ({status}): {tier}'**
  String subPlanVerifiedMsg(String status, String tier);

  /// FinPro: Verify & Activate Plan
  ///
  /// In en, this message translates to:
  /// **'Verify & Activate Plan'**
  String get subVerifyActivatePlan;

  /// FinPro: All Plans Comparison
  ///
  /// In en, this message translates to:
  /// **'All Plans Comparison'**
  String get subAllPlansComparison;

  /// FinPro: Click to expand or collapse full 10-category feature comparison.
  ///
  /// In en, this message translates to:
  /// **'Click to expand or collapse full 10-category feature comparison.'**
  String get subAllPlansComparisonSub;

  /// FinPro: Annual
  ///
  /// In en, this message translates to:
  /// **'Annual'**
  String get subAnnualToggle;

  /// FinPro: Save 20%
  ///
  /// In en, this message translates to:
  /// **'Save 20%'**
  String get subSave20;

  /// FinPro: Monthly
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get subMonthlyToggle;

  /// FinPro:  / month
  ///
  /// In en, this message translates to:
  /// **' / month'**
  String get subPerMonthSlash;

  /// FinPro:  / year
  ///
  /// In en, this message translates to:
  /// **' / year'**
  String get subPerYearSlash;

  /// FinPro: Free forever
  ///
  /// In en, this message translates to:
  /// **'Free forever'**
  String get subFreeForever;

  /// FinPro: Billed monthly ({price}/month)
  ///
  /// In en, this message translates to:
  /// **'Billed monthly ({price}/month)'**
  String subBilledMonthly(String price);

  /// FinPro: Processing...
  ///
  /// In en, this message translates to:
  /// **'Processing...'**
  String get subProcessing;

  /// FinPro: Your current plan
  ///
  /// In en, this message translates to:
  /// **'Your current plan'**
  String get subYourCurrentPlan;

  /// FinPro: Your Active Plan
  ///
  /// In en, this message translates to:
  /// **'Your Active Plan'**
  String get subYourActivePlan;

  /// FinPro: Switch to Free
  ///
  /// In en, this message translates to:
  /// **'Switch to Free'**
  String get subSwitchToFree;

  /// FinPro: Upgrade your plan
  ///
  /// In en, this message translates to:
  /// **'Upgrade your plan'**
  String get subUpgradeYourPlan;

  /// FinPro: Upgrade Plan
  ///
  /// In en, this message translates to:
  /// **'Upgrade Plan'**
  String get subUpgradePlanBtn;

  /// FinPro: Contact support or cancel renewal to downgrade to Free.
  ///
  /// In en, this message translates to:
  /// **'Contact support or cancel renewal to downgrade to Free.'**
  String get subDowngradeToFreeMsg;

  /// FinPro: WHAT'S INCLUDED
  ///
  /// In en, this message translates to:
  /// **'WHAT\'S INCLUDED'**
  String get subWhatsIncludedUpper;

  /// FinPro: Back to Subscription
  ///
  /// In en, this message translates to:
  /// **'Back to Subscription'**
  String get subBackToSubscription;

  /// FinPro: Platform Features
  ///
  /// In en, this message translates to:
  /// **'Platform Features'**
  String get subPlatformFeatures;

  /// FinPro: Compare exact quotas & parameters
  ///
  /// In en, this message translates to:
  /// **'Compare exact quotas & parameters'**
  String get subCompareQuotas;

  /// FinPro: Billing & Statement History
  ///
  /// In en, this message translates to:
  /// **'Billing & Statement History'**
  String get subBillingHistoryTitle;

  /// FinPro: INVOICE ID
  ///
  /// In en, this message translates to:
  /// **'INVOICE ID'**
  String get subInvoiceIdUpper;

  /// FinPro: BILLING DATE
  ///
  /// In en, this message translates to:
  /// **'BILLING DATE'**
  String get subBillingDateUpper;

  /// FinPro: TIER DETAILS
  ///
  /// In en, this message translates to:
  /// **'TIER DETAILS'**
  String get subTierDetailsUpper;

  /// FinPro: STATUS
  ///
  /// In en, this message translates to:
  /// **'STATUS'**
  String get subStatusUpper;

  /// FinPro: AMOUNT PAID
  ///
  /// In en, this message translates to:
  /// **'AMOUNT PAID'**
  String get subAmountPaidUpper;

  /// FinPro: Paid
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get subStatusPaid;

  /// FinPro: Save ₹{amount}
  ///
  /// In en, this message translates to:
  /// **'Save ₹{amount}'**
  String subSaveAmount(String amount);

  /// FinPro: (Equivalent to ₹{amount} per month)
  ///
  /// In en, this message translates to:
  /// **'(Equivalent to ₹{amount} per month)'**
  String subEquivalentPerMonth(int amount);

  /// FinPro: Free
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get subPlanFree;

  /// FinPro: Standard
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get subPlanStandard;

  /// FinPro: Growth
  ///
  /// In en, this message translates to:
  /// **'Growth'**
  String get subPlanGrowth;

  /// FinPro: Elite
  ///
  /// In en, this message translates to:
  /// **'Elite'**
  String get subPlanElite;

  /// FinPro: For everyday shoppers and casual expense trackers.
  ///
  /// In en, this message translates to:
  /// **'For everyday shoppers and casual expense trackers.'**
  String get subPlanFreeWho;

  /// FinPro: For active budgeters, households and frequent bill-splitters.
  ///
  /// In en, this message translates to:
  /// **'For active budgeters, households and frequent bill-splitters.'**
  String get subPlanStandardWho;

  /// FinPro: For growing investors, power budgeters and active deal explorers.
  ///
  /// In en, this message translates to:
  /// **'For growing investors, power budgeters and active deal explorers.'**
  String get subPlanGrowthWho;

  /// FinPro: For wealth planners, active investors and SME deal participants.
  ///
  /// In en, this message translates to:
  /// **'For wealth planners, active investors and SME deal participants.'**
  String get subPlanEliteWho;

  /// FinPro: ₹1,188 billed annually. Save ₹600/yr.
  ///
  /// In en, this message translates to:
  /// **'₹1,188 billed annually. Save ₹600/yr.'**
  String get subAnnualBillStandard;

  /// FinPro: ₹2,388 billed annually. Save ₹3,600/yr.
  ///
  /// In en, this message translates to:
  /// **'₹2,388 billed annually. Save ₹3,600/yr.'**
  String get subAnnualBillGrowth;

  /// FinPro: ₹3,588 billed annually. Save ₹4,800/yr.
  ///
  /// In en, this message translates to:
  /// **'₹3,588 billed annually. Save ₹4,800/yr.'**
  String get subAnnualBillElite;

  /// FinPro: Watch your
  ///
  /// In en, this message translates to:
  /// **'Watch your '**
  String get subHeroWatchYour;

  /// FinPro: money world
  ///
  /// In en, this message translates to:
  /// **'money world'**
  String get subHeroMoneyWorld;

  /// FinPro:  grow
  ///
  /// In en, this message translates to:
  /// **' grow'**
  String get subHeroGrow;

  /// FinPro: Show {tier} calculators
  ///
  /// In en, this message translates to:
  /// **'Show {tier} calculators'**
  String subShowCalcsLabel(String tier);

  /// FinPro: Hide {tier} calculators
  ///
  /// In en, this message translates to:
  /// **'Hide {tier} calculators'**
  String subHideCalcsLabel(String tier);

  /// FinPro: Compare 10 categories and 60 features across Free, Standard, Growth and Elite.
  ///
  /// In en, this message translates to:
  /// **'Compare 10 categories and 60 features across Free, Standard, Growth and Elite.'**
  String get subCompareSubtitle;

  /// FinPro: Billed annually at {price} / yr
  ///
  /// In en, this message translates to:
  /// **'Billed annually at {price} / yr'**
  String subBilledAnnuallyAt(String price);

  /// FinPro: Available
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get subCellAvailable;

  /// FinPro: Locked
  ///
  /// In en, this message translates to:
  /// **'Locked'**
  String get subCellLocked;

  /// FinPro: Basic
  ///
  /// In en, this message translates to:
  /// **'Basic'**
  String get subCellBasic;

  /// FinPro: Advanced
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get subCellAdvanced;

  /// FinPro: Full Access
  ///
  /// In en, this message translates to:
  /// **'Full Access'**
  String get subCellFullAccess;

  /// FinPro: Not listed
  ///
  /// In en, this message translates to:
  /// **'Not listed'**
  String get subCellNotListed;

  /// FinPro: Dashboard and tracking
  ///
  /// In en, this message translates to:
  /// **'Dashboard and tracking'**
  String get subCatDashboardTracking;

  /// FinPro: Investments
  ///
  /// In en, this message translates to:
  /// **'Investments'**
  String get subCatInvestments;

  /// FinPro: Loans and debt
  ///
  /// In en, this message translates to:
  /// **'Loans and debt'**
  String get subCatLoansDebt;

  /// FinPro: Bills and renewals
  ///
  /// In en, this message translates to:
  /// **'Bills and renewals'**
  String get subCatBillsRenewals;

  /// FinPro: Reports
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get subCatReports;

  /// FinPro: Banking
  ///
  /// In en, this message translates to:
  /// **'Banking'**
  String get subCatBanking;

  /// FinPro: Groups and splits
  ///
  /// In en, this message translates to:
  /// **'Groups and splits'**
  String get subCatGroupsSplits;

  /// FinPro: Planner and wallets
  ///
  /// In en, this message translates to:
  /// **'Planner and wallets'**
  String get subCatPlannerWallets;

  /// FinPro: Store links and rewards
  ///
  /// In en, this message translates to:
  /// **'Store links and rewards'**
  String get subCatStoreRewards;

  /// FinPro: Analytics and extras
  ///
  /// In en, this message translates to:
  /// **'Analytics and extras'**
  String get subCatAnalyticsExtras;

  /// FinPro: Security and support
  ///
  /// In en, this message translates to:
  /// **'Security and support'**
  String get subCatSecuritySupport;

  /// FinPro: Dashboard, Budget Planner, Basic Income/Expense Tracking
  ///
  /// In en, this message translates to:
  /// **'Dashboard, Budget Planner, Basic Income/Expense Tracking'**
  String get subFeatDashFree;

  /// FinPro: Dashboard, Budget Planner, Full Income/Expense Management
  ///
  /// In en, this message translates to:
  /// **'Dashboard, Budget Planner, Full Income/Expense Management'**
  String get subFeatDashStandard;

  /// FinPro: Financial Dashboard, Budget Planner, Income, Expenses, Segregation Goals
  ///
  /// In en, this message translates to:
  /// **'Financial Dashboard, Budget Planner, Income, Expenses, Segregation Goals'**
  String get subFeatDashGrowth;

  /// FinPro: Complete Financial Dashboard, Budget Planner, Full Income and Expense Management
  ///
  /// In en, this message translates to:
  /// **'Complete Financial Dashboard, Budget Planner, Full Income and Expense Management'**
  String get subFeatDashElite;

  /// FinPro: Investment Portfolio (excluding rebalancing)
  ///
  /// In en, this message translates to:
  /// **'Investment Portfolio (excluding rebalancing)'**
  String get subFeatInvFree;

  /// FinPro: 5 Investment Comparisons
  ///
  /// In en, this message translates to:
  /// **'5 Investment Comparisons'**
  String get subFeatInvStandard;

  /// FinPro: 10 Investment Comparisons
  ///
  /// In en, this message translates to:
  /// **'10 Investment Comparisons'**
  String get subFeatInvGrowth;

  /// FinPro: Unlimited Investment Comparisons and Segregation Goals
  ///
  /// In en, this message translates to:
  /// **'Unlimited Investment Comparisons and Segregation Goals'**
  String get subFeatInvElite;

  /// FinPro: Basic Loan Map
  ///
  /// In en, this message translates to:
  /// **'Basic Loan Map'**
  String get subFeatLoanFree;

  /// FinPro: Debt Snowball Analysis
  ///
  /// In en, this message translates to:
  /// **'Debt Snowball Analysis'**
  String get subFeatLoanStandard;

  /// FinPro: Advanced Loan Map, Debt Snowball and Avalanche
  ///
  /// In en, this message translates to:
  /// **'Advanced Loan Map, Debt Snowball and Avalanche'**
  String get subFeatLoanGrowth;

  /// FinPro: Full Loan Management and Debt Payoff Planner
  ///
  /// In en, this message translates to:
  /// **'Full Loan Management and Debt Payoff Planner'**
  String get subFeatLoanElite;

  /// FinPro: Manual Bills and Renewals
  ///
  /// In en, this message translates to:
  /// **'Manual Bills and Renewals'**
  String get subFeatBillsFree;

  /// FinPro: Manual Bills, Renewals, Point History, Warranty Vault
  ///
  /// In en, this message translates to:
  /// **'Manual Bills, Renewals, Point History, Warranty Vault'**
  String get subFeatBillsStandard;

  /// FinPro: Automatic Bills, Renewals, Warranty Vault, SpendWise (up to 3 products)
  ///
  /// In en, this message translates to:
  /// **'Automatic Bills, Renewals, Warranty Vault, SpendWise (up to 3 products)'**
  String get subFeatBillsGrowth;

  /// FinPro: Automatic Bills, Renewals, Warranty Vault, Full SpendWise
  ///
  /// In en, this message translates to:
  /// **'Automatic Bills, Renewals, Warranty Vault, Full SpendWise'**
  String get subFeatBillsElite;

  /// FinPro: Monthly Financial Reports
  ///
  /// In en, this message translates to:
  /// **'Monthly Financial Reports'**
  String get subFeatRepFree;

  /// FinPro: Custom Reports, Data Export
  ///
  /// In en, this message translates to:
  /// **'Custom Reports, Data Export'**
  String get subFeatRepStandard;

  /// FinPro: Advanced Reports, CA Tax Pack, Point History Export
  ///
  /// In en, this message translates to:
  /// **'Advanced Reports, CA Tax Pack, Point History Export'**
  String get subFeatRepGrowth;

  /// FinPro: Advanced Reports, CA Tax Pack, Data Export
  ///
  /// In en, this message translates to:
  /// **'Advanced Reports, CA Tax Pack, Data Export'**
  String get subFeatRepElite;

  /// FinPro: Unlimited Transactions
  ///
  /// In en, this message translates to:
  /// **'Unlimited Transactions'**
  String get subFeatBankFree;

  /// FinPro: 2 Bank Accounts
  ///
  /// In en, this message translates to:
  /// **'2 Bank Accounts'**
  String get subFeatBankStandard;

  /// FinPro: Manual Reconciliation, 5 Bank Accounts, Low-Balance Alerts
  ///
  /// In en, this message translates to:
  /// **'Manual Reconciliation, 5 Bank Accounts, Low-Balance Alerts'**
  String get subFeatBankGrowth;

  /// FinPro: Auto-Reconciliation, Bulk Voucher Audit, 10 Bank Accounts
  ///
  /// In en, this message translates to:
  /// **'Auto-Reconciliation, Bulk Voucher Audit, 10 Bank Accounts'**
  String get subFeatBankElite;

  /// FinPro: 2 Financial Groups, 15 Bill Splits
  ///
  /// In en, this message translates to:
  /// **'2 Financial Groups, 15 Bill Splits'**
  String get subFeatGroupFree;

  /// FinPro: 15 Financial Groups, Unlimited Bill Splits
  ///
  /// In en, this message translates to:
  /// **'15 Financial Groups, Unlimited Bill Splits'**
  String get subFeatGroupStandard;

  /// FinPro: Connected People Network, Unlimited Groups and Bill Splits
  ///
  /// In en, this message translates to:
  /// **'Connected People Network, Unlimited Groups and Bill Splits'**
  String get subFeatGroupGrowth;

  /// FinPro: Full People Network, Unlimited Groups, Split and Collect with Document Upload and Reminders
  ///
  /// In en, this message translates to:
  /// **'Full People Network, Unlimited Groups, Split and Collect with Document Upload and Reminders'**
  String get subFeatGroupElite;

  /// FinPro: Financial Planner, 5 Segregation Wallets
  ///
  /// In en, this message translates to:
  /// **'Financial Planner, 5 Segregation Wallets'**
  String get subFeatPlanFree;

  /// FinPro: Financial Planner, 15 Segregation Wallets
  ///
  /// In en, this message translates to:
  /// **'Financial Planner, 15 Segregation Wallets'**
  String get subFeatPlanStandard;

  /// FinPro: Financial Planner, Unlimited Segregation Wallets
  ///
  /// In en, this message translates to:
  /// **'Financial Planner, Unlimited Segregation Wallets'**
  String get subFeatPlanGrowth;

  /// FinPro: FIN-PRO Preview, Financial Tools, Auditor Invites
  ///
  /// In en, this message translates to:
  /// **'FIN-PRO Preview, Financial Tools, Auditor Invites'**
  String get subFeatFinProStandard;

  /// FinPro: Full FIN-PRO, Financial Tools, Auditor Invites
  ///
  /// In en, this message translates to:
  /// **'Full FIN-PRO, Financial Tools, Auditor Invites'**
  String get subFeatFinProGrowth;

  /// FinPro: Full FIN-PRO, Financial Tools, Document Download, Auditor Invites
  ///
  /// In en, this message translates to:
  /// **'Full FIN-PRO, Financial Tools, Document Download, Auditor Invites'**
  String get subFeatFinProElite;

  /// FinPro: 5 Store Links, Standard Referral Rewards
  ///
  /// In en, this message translates to:
  /// **'5 Store Links, Standard Referral Rewards'**
  String get subFeatStoreFree;

  /// FinPro: 10 Store Links, 1.5× Referral Rewards
  ///
  /// In en, this message translates to:
  /// **'10 Store Links, 1.5× Referral Rewards'**
  String get subFeatStoreStandard;

  /// FinPro: 20 Store Links, 2× Referral Rewards with Deal Credits
  ///
  /// In en, this message translates to:
  /// **'20 Store Links, 2× Referral Rewards with Deal Credits'**
  String get subFeatStoreGrowth;

  /// FinPro: Unlimited Store Links, 3× Referral Rewards with Deal Credits
  ///
  /// In en, this message translates to:
  /// **'Unlimited Store Links, 3× Referral Rewards with Deal Credits'**
  String get subFeatStoreElite;

  /// FinPro: Basic Analytics, Point History, Calendar, Notes
  ///
  /// In en, this message translates to:
  /// **'Basic Analytics, Point History, Calendar, Notes'**
  String get subFeatAnaFree;

  /// FinPro: Standard Analytics, Calendar, Notes, Ad-Free
  ///
  /// In en, this message translates to:
  /// **'Standard Analytics, Calendar, Notes, Ad-Free'**
  String get subFeatAnaStandard;

  /// FinPro: Advanced Analytics, Calendar, Notes, Ad-Free
  ///
  /// In en, this message translates to:
  /// **'Advanced Analytics, Calendar, Notes, Ad-Free'**
  String get subFeatAnaGrowth;

  /// FinPro: All Analytics Cards, Point History, Calendar, Notes, Ad-Free
  ///
  /// In en, this message translates to:
  /// **'All Analytics Cards, Point History, Calendar, Notes, Ad-Free'**
  String get subFeatAnaElite;

  /// FinPro: SSL/TLS, Basic Support
  ///
  /// In en, this message translates to:
  /// **'SSL/TLS, Basic Support'**
  String get subFeatSecFree;

  /// FinPro: SSL/TLS, Priority Support
  ///
  /// In en, this message translates to:
  /// **'SSL/TLS, Priority Support'**
  String get subFeatSecStandard;

  /// FinPro: SSL/TLS, Dedicated Support
  ///
  /// In en, this message translates to:
  /// **'SSL/TLS, Dedicated Support'**
  String get subFeatSecGrowthElite;

  /// FinPro: Schedule and manage upcoming transfers and collections with ease.
  ///
  /// In en, this message translates to:
  /// **'Schedule and manage upcoming transfers and collections with ease.'**
  String get plannerSubtitle;

  /// FinPro: Payment Planner
  ///
  /// In en, this message translates to:
  /// **'Payment Planner'**
  String get plannerTabPaymentPlanner;

  /// FinPro: My Plans
  ///
  /// In en, this message translates to:
  /// **'My Plans'**
  String get plannerTabMyPlans;

  /// FinPro: Schedule Payment
  ///
  /// In en, this message translates to:
  /// **'Schedule Payment'**
  String get plannerSchedulePayment;

  /// FinPro: Edit Scheduled Payment
  ///
  /// In en, this message translates to:
  /// **'Edit Scheduled Payment'**
  String get plannerEditScheduledPayment;

  /// FinPro: Schedule New Payment
  ///
  /// In en, this message translates to:
  /// **'Schedule New Payment'**
  String get plannerScheduleNewPayment;

  /// FinPro: Select an account first.
  ///
  /// In en, this message translates to:
  /// **'Select an account first.'**
  String get plannerSelectAccountFirst;

  /// FinPro: Payment scheduled successfully.
  ///
  /// In en, this message translates to:
  /// **'Payment scheduled successfully.'**
  String get plannerPaymentScheduledSuccess;

  /// FinPro: Scheduled payment updated.
  ///
  /// In en, this message translates to:
  /// **'Scheduled payment updated.'**
  String get plannerPaymentUpdatedSuccess;

  /// FinPro: Action failed. Please try again.
  ///
  /// In en, this message translates to:
  /// **'Action failed. Please try again.'**
  String get plannerActionFailed;

  /// FinPro: Failed to load scheduled payments.
  ///
  /// In en, this message translates to:
  /// **'Failed to load scheduled payments.'**
  String get plannerFailedToLoad;

  /// FinPro: TOTAL SCHEDULED
  ///
  /// In en, this message translates to:
  /// **'TOTAL SCHEDULED'**
  String get plannerTotalScheduledUpper;

  /// FinPro: TOTAL SENDED
  ///
  /// In en, this message translates to:
  /// **'TOTAL SENDED'**
  String get plannerTotalSendedUpper;

  /// FinPro: TOTAL RECEIVED
  ///
  /// In en, this message translates to:
  /// **'TOTAL RECEIVED'**
  String get plannerTotalReceivedUpper;

  /// FinPro: PENDING TASK
  ///
  /// In en, this message translates to:
  /// **'PENDING TASK'**
  String get plannerPendingTaskUpper;

  /// FinPro: Total Scheduled
  ///
  /// In en, this message translates to:
  /// **'Total Scheduled'**
  String get plannerTotalScheduled;

  /// FinPro: Total Sended
  ///
  /// In en, this message translates to:
  /// **'Total Sended'**
  String get plannerTotalSended;

  /// FinPro: Total Received
  ///
  /// In en, this message translates to:
  /// **'Total Received'**
  String get plannerTotalReceived;

  /// FinPro: Pending Task
  ///
  /// In en, this message translates to:
  /// **'Pending Task'**
  String get plannerPendingTask;

  /// FinPro: {count} Plans
  ///
  /// In en, this message translates to:
  /// **'{count} Plans'**
  String plannerNPlans(int count);

  /// FinPro: {count} Active
  ///
  /// In en, this message translates to:
  /// **'{count} Active'**
  String plannerNActive(int count);

  /// FinPro: RECURRING PAYMENT PLANNER
  ///
  /// In en, this message translates to:
  /// **'RECURRING PAYMENT PLANNER'**
  String get plannerBannerUpper;

  /// FinPro: AUTO-SCHEDULE
  ///
  /// In en, this message translates to:
  /// **'AUTO-SCHEDULE'**
  String get plannerAutoScheduleUpper;

  /// FinPro: All
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get plannerFilterAll;

  /// FinPro: Send
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get plannerFilterSend;

  /// FinPro: Received
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get plannerFilterReceived;

  /// FinPro: Search schedules...
  ///
  /// In en, this message translates to:
  /// **'Search schedules...'**
  String get plannerSearchSchedules;

  /// FinPro: Mark pending
  ///
  /// In en, this message translates to:
  /// **'Mark pending'**
  String get plannerMarkPending;

  /// FinPro: Mark completed
  ///
  /// In en, this message translates to:
  /// **'Mark completed'**
  String get plannerMarkCompleted;

  /// FinPro: Status updated.
  ///
  /// In en, this message translates to:
  /// **'Status updated.'**
  String get plannerStatusUpdated;

  /// FinPro: Scheduled payment deleted.
  ///
  /// In en, this message translates to:
  /// **'Scheduled payment deleted.'**
  String get plannerPaymentDeleted;

  /// FinPro: No scheduled payments found.
  ///
  /// In en, this message translates to:
  /// **'No scheduled payments found.'**
  String get plannerNoScheduledPayments;

  /// FinPro: Select an account
  ///
  /// In en, this message translates to:
  /// **'Select an account'**
  String get plannerSelectAccountTitle;

  /// FinPro: Choose an active account in the top bar to load and manage scheduled payments.
  ///
  /// In en, this message translates to:
  /// **'Choose an active account in the top bar to load and manage scheduled payments.'**
  String get plannerSelectAccountBody;

  /// FinPro: The active account changed. Reopen this form to continue.
  ///
  /// In en, this message translates to:
  /// **'The active account changed. Reopen this form to continue.'**
  String get plannerAccountChangedErr;

  /// FinPro: Failed to schedule payment. Please try again.
  ///
  /// In en, this message translates to:
  /// **'Failed to schedule payment. Please try again.'**
  String get plannerFailedToSchedule;

  /// FinPro: I am Sending
  ///
  /// In en, this message translates to:
  /// **'I am Sending'**
  String get plannerIAmSending;

  /// FinPro: I am Receiving
  ///
  /// In en, this message translates to:
  /// **'I am Receiving'**
  String get plannerIAmReceiving;

  /// FinPro: REFERENCE NAME
  ///
  /// In en, this message translates to:
  /// **'REFERENCE NAME'**
  String get plannerReferenceNameUpper;

  /// FinPro: e.g. Monthly Rent, Client Payment
  ///
  /// In en, this message translates to:
  /// **'e.g. Monthly Rent, Client Payment'**
  String get plannerReferenceNameHint;

  /// FinPro: AMOUNT (₹)
  ///
  /// In en, this message translates to:
  /// **'AMOUNT (₹)'**
  String get plannerAmountInrUpper;

  /// FinPro: SCHEDULED DATE
  ///
  /// In en, this message translates to:
  /// **'SCHEDULED DATE'**
  String get plannerScheduledDateUpper;

  /// FinPro: Add Financial Goal
  ///
  /// In en, this message translates to:
  /// **'Add Financial Goal'**
  String get plannerAddGoalTitle;

  /// FinPro: Goal Title
  ///
  /// In en, this message translates to:
  /// **'Goal Title'**
  String get plannerGoalTitleLabel;

  /// FinPro: Save Goal
  ///
  /// In en, this message translates to:
  /// **'Save Goal'**
  String get plannerSaveGoalBtn;

  /// FinPro: Create, manage, and track your financial plans in one place.
  ///
  /// In en, this message translates to:
  /// **'Create, manage, and track your financial plans in one place.'**
  String get myPlansSubtitle;

  /// FinPro: Plans are currently stored on this device.
  ///
  /// In en, this message translates to:
  /// **'Plans are currently stored on this device.'**
  String get myPlansLocalNotice;

  /// FinPro: Add Plan
  ///
  /// In en, this message translates to:
  /// **'Add Plan'**
  String get myPlansAddPlan;

  /// FinPro: Edit Plan
  ///
  /// In en, this message translates to:
  /// **'Edit Plan'**
  String get myPlansEditPlan;

  /// FinPro: Delete Plan
  ///
  /// In en, this message translates to:
  /// **'Delete Plan'**
  String get myPlansDeletePlan;

  /// FinPro: Please enter a plan name.
  ///
  /// In en, this message translates to:
  /// **'Please enter a plan name.'**
  String get myPlansEnterPlanName;

  /// FinPro: TOTAL PLANS
  ///
  /// In en, this message translates to:
  /// **'TOTAL PLANS'**
  String get myPlansTotalPlansUpper;

  /// FinPro: TOTAL PLANNED BUDGET
  ///
  /// In en, this message translates to:
  /// **'TOTAL PLANNED BUDGET'**
  String get myPlansTotalBudgetUpper;

  /// FinPro: TOTAL SAVED
  ///
  /// In en, this message translates to:
  /// **'TOTAL SAVED'**
  String get myPlansTotalSavedUpper;

  /// FinPro: TOTAL AMOUNT PAID
  ///
  /// In en, this message translates to:
  /// **'TOTAL AMOUNT PAID'**
  String get myPlansTotalPaidUpper;

  /// FinPro: COMPLETED PLANS
  ///
  /// In en, this message translates to:
  /// **'COMPLETED PLANS'**
  String get myPlansCompletedUpper;

  /// FinPro: REMAINING FUNDING REQUIRED
  ///
  /// In en, this message translates to:
  /// **'REMAINING FUNDING REQUIRED'**
  String get myPlansRemainingUpper;

  /// FinPro: No plans yet. Select Add Plan to get started.
  ///
  /// In en, this message translates to:
  /// **'No plans yet. Select Add Plan to get started.'**
  String get myPlansEmptyInitial;

  /// FinPro: No plans match your current search or filters.
  ///
  /// In en, this message translates to:
  /// **'No plans match your current search or filters.'**
  String get myPlansEmptyFiltered;

  /// FinPro: Search Plans
  ///
  /// In en, this message translates to:
  /// **'Search Plans'**
  String get myPlansSearchHint;

  /// FinPro: All Categories
  ///
  /// In en, this message translates to:
  /// **'All Categories'**
  String get myPlansAllCategories;

  /// FinPro: All Statuses
  ///
  /// In en, this message translates to:
  /// **'All Statuses'**
  String get myPlansAllStatuses;

  /// FinPro: Education
  ///
  /// In en, this message translates to:
  /// **'Education'**
  String get myPlansCatEducation;

  /// FinPro: Wedding
  ///
  /// In en, this message translates to:
  /// **'Wedding'**
  String get myPlansCatWedding;

  /// FinPro: Travel
  ///
  /// In en, this message translates to:
  /// **'Travel'**
  String get myPlansCatTravel;

  /// FinPro: Healthcare
  ///
  /// In en, this message translates to:
  /// **'Healthcare'**
  String get myPlansCatHealthcare;

  /// FinPro: Home
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get myPlansCatHome;

  /// FinPro: Upcoming
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get myPlansStatusUpcoming;

  /// FinPro: In Progress
  ///
  /// In en, this message translates to:
  /// **'In Progress'**
  String get myPlansStatusInProgress;

  /// FinPro: Completed
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get myPlansStatusCompleted;

  /// FinPro: Planned Budget
  ///
  /// In en, this message translates to:
  /// **'Planned Budget'**
  String get myPlansPlannedBudget;

  /// FinPro: Saved
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get myPlansSaved;

  /// FinPro: Remaining
  ///
  /// In en, this message translates to:
  /// **'Remaining'**
  String get myPlansRemaining;

  /// FinPro: {pct}% ready
  ///
  /// In en, this message translates to:
  /// **'{pct}% ready'**
  String myPlansPctReady(String pct);

  /// FinPro: Reset
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get myPlansReset;

  /// FinPro: Save Plan
  ///
  /// In en, this message translates to:
  /// **'Save Plan'**
  String get myPlansSavePlan;

  /// FinPro: Plan Details
  ///
  /// In en, this message translates to:
  /// **'Plan Details'**
  String get myPlansPlanDetails;

  /// FinPro: Plan Name
  ///
  /// In en, this message translates to:
  /// **'Plan Name'**
  String get myPlansPlanName;

  /// FinPro: Name your plan
  ///
  /// In en, this message translates to:
  /// **'Name your plan'**
  String get myPlansNameYourPlan;

  /// FinPro: Category
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get myPlansCategory;

  /// FinPro: Target Date
  ///
  /// In en, this message translates to:
  /// **'Target Date'**
  String get myPlansTargetDate;

  /// FinPro: Optional target date
  ///
  /// In en, this message translates to:
  /// **'Optional target date'**
  String get myPlansOptionalTargetDate;

  /// FinPro: Status
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get myPlansStatus;

  /// FinPro: Notes (optional)
  ///
  /// In en, this message translates to:
  /// **'Notes (optional)'**
  String get myPlansNotesOptional;

  /// FinPro: Add details about your plan
  ///
  /// In en, this message translates to:
  /// **'Add details about your plan'**
  String get myPlansNotesHint;

  /// FinPro: Payments & Funding
  ///
  /// In en, this message translates to:
  /// **'Payments & Funding'**
  String get myPlansPaymentsFunding;

  /// FinPro: Calculation Summary
  ///
  /// In en, this message translates to:
  /// **'Calculation Summary'**
  String get myPlansCalcSummary;

  /// FinPro: Financial Breakdown
  ///
  /// In en, this message translates to:
  /// **'Financial Breakdown'**
  String get myPlansFinancialBreakdown;

  /// FinPro: Enter valid expenses to see your funding breakdown.
  ///
  /// In en, this message translates to:
  /// **'Enter valid expenses to see your funding breakdown.'**
  String get myPlansEnterValidExpenses;

  /// FinPro: Your workspace is running the Books Trial Plan.
  ///
  /// In en, this message translates to:
  /// **'Your workspace is running the Books Trial Plan.'**
  String get subTrialWorkspaceRunning;

  /// FinPro: {days} days remaining
  ///
  /// In en, this message translates to:
  /// **'{days} days remaining'**
  String subTrialDaysRemaining(int days);

  /// No description provided for @topNavOpenMenu.
  ///
  /// In en, this message translates to:
  /// **'Open menu'**
  String get topNavOpenMenu;

  /// No description provided for @topNavGlobalSearch.
  ///
  /// In en, this message translates to:
  /// **'Global Search'**
  String get topNavGlobalSearch;

  /// No description provided for @topNavGlobalSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Global Search — pages, tools, features'**
  String get topNavGlobalSearchHint;

  /// No description provided for @topNavSearchPagesHint.
  ///
  /// In en, this message translates to:
  /// **'Search pages, features and tools...'**
  String get topNavSearchPagesHint;

  /// No description provided for @topNavFeaturesFound.
  ///
  /// In en, this message translates to:
  /// **'{count} Features found'**
  String topNavFeaturesFound(int count);

  /// No description provided for @topNavSearchNavHint.
  ///
  /// In en, this message translates to:
  /// **'↑↓ Navigate  •  Enter Select  •  Esc Close'**
  String get topNavSearchNavHint;

  /// No description provided for @topNavSearchNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No matching page. Try a menu name, or connect full Global Search to find records.'**
  String get topNavSearchNoMatch;

  /// No description provided for @topNavQuickToolbar.
  ///
  /// In en, this message translates to:
  /// **'Quick toolbar'**
  String get topNavQuickToolbar;

  /// No description provided for @topNavPosSettings.
  ///
  /// In en, this message translates to:
  /// **'POS Settings'**
  String get topNavPosSettings;

  /// No description provided for @topNavPosMenu.
  ///
  /// In en, this message translates to:
  /// **'POS Menu'**
  String get topNavPosMenu;

  /// No description provided for @topNavSelectPosWarehouse.
  ///
  /// In en, this message translates to:
  /// **'Select POS Warehouse'**
  String get topNavSelectPosWarehouse;

  /// No description provided for @topNavHoldCarts.
  ///
  /// In en, this message translates to:
  /// **'Hold Carts'**
  String get topNavHoldCarts;

  /// No description provided for @topNavSalesHistory.
  ///
  /// In en, this message translates to:
  /// **'Sales History'**
  String get topNavSalesHistory;

  /// No description provided for @topNavQuickAddProduct.
  ///
  /// In en, this message translates to:
  /// **'Quick Add Product'**
  String get topNavQuickAddProduct;

  /// No description provided for @topNavFinProAuditHub.
  ///
  /// In en, this message translates to:
  /// **'FIN-PRO Audit Hub'**
  String get topNavFinProAuditHub;

  /// No description provided for @topNavAccountSettings.
  ///
  /// In en, this message translates to:
  /// **'Account Settings'**
  String get topNavAccountSettings;

  /// No description provided for @topNavOpenToolbar.
  ///
  /// In en, this message translates to:
  /// **'Open Toolbar'**
  String get topNavOpenToolbar;

  /// No description provided for @topNavCloseToolbar.
  ///
  /// In en, this message translates to:
  /// **'Close Toolbar'**
  String get topNavCloseToolbar;

  /// No description provided for @topNavUserFallback.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get topNavUserFallback;

  /// No description provided for @topNavPldShort.
  ///
  /// In en, this message translates to:
  /// **'PLD'**
  String get topNavPldShort;

  /// No description provided for @topNavPointsLabel.
  ///
  /// In en, this message translates to:
  /// **'{points} Pts'**
  String topNavPointsLabel(String points);

  /// No description provided for @topNavUnreadCount.
  ///
  /// In en, this message translates to:
  /// **'{count} unread'**
  String topNavUnreadCount(int count);

  /// No description provided for @topNavMarkAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all as read'**
  String get topNavMarkAllRead;

  /// No description provided for @topNavMarkAsRead.
  ///
  /// In en, this message translates to:
  /// **'Mark as read'**
  String get topNavMarkAsRead;

  /// No description provided for @topNavRead.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get topNavRead;

  /// No description provided for @topNavNoNotifications.
  ///
  /// In en, this message translates to:
  /// **'No notifications yet.'**
  String get topNavNoNotifications;

  /// No description provided for @topNavNotificationFallback.
  ///
  /// In en, this message translates to:
  /// **'Notification'**
  String get topNavNotificationFallback;

  /// No description provided for @topNavLedger.
  ///
  /// In en, this message translates to:
  /// **'Ledger'**
  String get topNavLedger;

  /// No description provided for @topNavCatSystem.
  ///
  /// In en, this message translates to:
  /// **'SYSTEM'**
  String get topNavCatSystem;

  /// No description provided for @topNavCatAudit.
  ///
  /// In en, this message translates to:
  /// **'AUDIT'**
  String get topNavCatAudit;

  /// No description provided for @topNavKindPage.
  ///
  /// In en, this message translates to:
  /// **'Page'**
  String get topNavKindPage;

  /// No description provided for @topNavKindModule.
  ///
  /// In en, this message translates to:
  /// **'Module'**
  String get topNavKindModule;

  /// No description provided for @topNavSearchTitleAccounting.
  ///
  /// In en, this message translates to:
  /// **'Accounting & Ledger'**
  String get topNavSearchTitleAccounting;

  /// No description provided for @topNavSearchDescAccounting.
  ///
  /// In en, this message translates to:
  /// **'Double-entry general ledger, daybook & chart of accounts'**
  String get topNavSearchDescAccounting;

  /// No description provided for @topNavSearchTitleProfileKyc.
  ///
  /// In en, this message translates to:
  /// **'User Profile & KYC'**
  String get topNavSearchTitleProfileKyc;

  /// No description provided for @topNavSearchDescProfileKyc.
  ///
  /// In en, this message translates to:
  /// **'Profile details, business name, avatar and email'**
  String get topNavSearchDescProfileKyc;

  /// No description provided for @topNavSearchTitleBooksWs.
  ///
  /// In en, this message translates to:
  /// **'Books Workspace'**
  String get topNavSearchTitleBooksWs;

  /// No description provided for @topNavSearchDescBooksWs.
  ///
  /// In en, this message translates to:
  /// **'Enterprise ERP, Invoicing & Accounts'**
  String get topNavSearchDescBooksWs;

  /// No description provided for @topNavSearchDescFinPro.
  ///
  /// In en, this message translates to:
  /// **'Chartered Accountant portal, Section 43B(h) MSME & Form 3CD'**
  String get topNavSearchDescFinPro;

  /// No description provided for @topNavSearchDescPlanner.
  ///
  /// In en, this message translates to:
  /// **'Plan scheduled and upcoming payments'**
  String get topNavSearchDescPlanner;

  /// No description provided for @topNavSearchTitleEduPlanner.
  ///
  /// In en, this message translates to:
  /// **'Education Fee & Semester Planner'**
  String get topNavSearchTitleEduPlanner;

  /// No description provided for @topNavSearchDescEduPlanner.
  ///
  /// In en, this message translates to:
  /// **'Plan education expenses and semester payments'**
  String get topNavSearchDescEduPlanner;

  /// No description provided for @topNavSearchDescDashboard.
  ///
  /// In en, this message translates to:
  /// **'Overview of your books and balances'**
  String get topNavSearchDescDashboard;

  /// No description provided for @topNavSearchDescFalc.
  ///
  /// In en, this message translates to:
  /// **'Financial calculators for savings, loans and taxes'**
  String get topNavSearchDescFalc;

  /// No description provided for @topNavSearchDescIncome.
  ///
  /// In en, this message translates to:
  /// **'Income and received payments'**
  String get topNavSearchDescIncome;

  /// No description provided for @topNavSearchDescExpenses.
  ///
  /// In en, this message translates to:
  /// **'Record and review your business expenses'**
  String get topNavSearchDescExpenses;

  /// No description provided for @topNavSearchDescPurchases.
  ///
  /// In en, this message translates to:
  /// **'Purchase invoices and details'**
  String get topNavSearchDescPurchases;

  /// No description provided for @topNavSearchTitleReports.
  ///
  /// In en, this message translates to:
  /// **'Reports & Analytics'**
  String get topNavSearchTitleReports;

  /// No description provided for @topNavSearchDescReports.
  ///
  /// In en, this message translates to:
  /// **'Business reports and financial insights'**
  String get topNavSearchDescReports;

  /// No description provided for @topNavSearchTitlePaymentsWs.
  ///
  /// In en, this message translates to:
  /// **'Payments Workspace'**
  String get topNavSearchTitlePaymentsWs;

  /// No description provided for @topNavSearchDescPaymentsWs.
  ///
  /// In en, this message translates to:
  /// **'Transactions, planning and finance tools'**
  String get topNavSearchDescPaymentsWs;

  /// No description provided for @topNavSearchDescTransactions.
  ///
  /// In en, this message translates to:
  /// **'Review and manage payment transactions'**
  String get topNavSearchDescTransactions;

  /// No description provided for @topNavSearchDescSegregation.
  ///
  /// In en, this message translates to:
  /// **'Categorize and organize payments'**
  String get topNavSearchDescSegregation;

  /// No description provided for @topNavSearchDescSplitCollect.
  ///
  /// In en, this message translates to:
  /// **'Split shared expenses and collect payments'**
  String get topNavSearchDescSplitCollect;

  /// No description provided for @topNavSearchTitleFinTools.
  ///
  /// In en, this message translates to:
  /// **'Financial Tools'**
  String get topNavSearchTitleFinTools;

  /// No description provided for @topNavSearchDescFinTools.
  ///
  /// In en, this message translates to:
  /// **'Simulators, financial plans and investment tools'**
  String get topNavSearchDescFinTools;

  /// No description provided for @topNavSearchDescPeople.
  ///
  /// In en, this message translates to:
  /// **'People, contacts and related records'**
  String get topNavSearchDescPeople;

  /// No description provided for @topNavSearchDescTradingDocs.
  ///
  /// In en, this message translates to:
  /// **'Financial learning and trading resources'**
  String get topNavSearchDescTradingDocs;

  /// No description provided for @topNavSearchTitlePld.
  ///
  /// In en, this message translates to:
  /// **'Partner Launch Desk'**
  String get topNavSearchTitlePld;

  /// No description provided for @topNavSearchDescPld.
  ///
  /// In en, this message translates to:
  /// **'Partner Launch Desk — coming soon'**
  String get topNavSearchDescPld;

  /// No description provided for @topNavSearchDescReferEarn.
  ///
  /// In en, this message translates to:
  /// **'Invite and refer contacts'**
  String get topNavSearchDescReferEarn;

  /// No description provided for @topNavSearchDescSettings.
  ///
  /// In en, this message translates to:
  /// **'Configure your application preferences'**
  String get topNavSearchDescSettings;

  /// No description provided for @topNavSearchDescHelp.
  ///
  /// In en, this message translates to:
  /// **'Support and guidance'**
  String get topNavSearchDescHelp;

  /// No description provided for @acctMenuPrimaryToast.
  ///
  /// In en, this message translates to:
  /// **'Account is set as Primary.'**
  String get acctMenuPrimaryToast;

  /// No description provided for @acctMenuMakePrimary.
  ///
  /// In en, this message translates to:
  /// **'Make it Primary'**
  String get acctMenuMakePrimary;

  /// No description provided for @acctMenuManageAccount.
  ///
  /// In en, this message translates to:
  /// **'Manage your account'**
  String get acctMenuManageAccount;

  /// No description provided for @acctMenuManageBranches.
  ///
  /// In en, this message translates to:
  /// **'Manage Branches'**
  String get acctMenuManageBranches;

  /// No description provided for @acctMenuManageSubIds.
  ///
  /// In en, this message translates to:
  /// **'Manage SubIDs'**
  String get acctMenuManageSubIds;

  /// No description provided for @acctMenuAddAnother.
  ///
  /// In en, this message translates to:
  /// **'Add another account'**
  String get acctMenuAddAnother;

  /// No description provided for @acctMenuSignOutAll.
  ///
  /// In en, this message translates to:
  /// **'Sign out of all accounts'**
  String get acctMenuSignOutAll;

  /// No description provided for @acctMenuSignOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get acctMenuSignOut;

  /// No description provided for @dashSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Monitor your personal finance & operational intelligence suite.'**
  String get dashSubtitle;

  /// No description provided for @dashAllTime.
  ///
  /// In en, this message translates to:
  /// **'All Time'**
  String get dashAllTime;

  /// No description provided for @dashCalendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get dashCalendar;

  /// No description provided for @dashCustomiseDashboard.
  ///
  /// In en, this message translates to:
  /// **'Customise Dashboard'**
  String get dashCustomiseDashboard;

  /// No description provided for @dashCustomize.
  ///
  /// In en, this message translates to:
  /// **'Customize'**
  String get dashCustomize;

  /// No description provided for @dashFromLabel.
  ///
  /// In en, this message translates to:
  /// **'From:'**
  String get dashFromLabel;

  /// No description provided for @dashToLabel.
  ///
  /// In en, this message translates to:
  /// **'To:'**
  String get dashToLabel;

  /// No description provided for @dashIncomeRecorded.
  ///
  /// In en, this message translates to:
  /// **'Income recorded'**
  String get dashIncomeRecorded;

  /// No description provided for @dashRecordedSpend.
  ///
  /// In en, this message translates to:
  /// **'Recorded spend'**
  String get dashRecordedSpend;

  /// No description provided for @dashSafeToSpend.
  ///
  /// In en, this message translates to:
  /// **'Safe to spend'**
  String get dashSafeToSpend;

  /// No description provided for @dashDeficitBalance.
  ///
  /// In en, this message translates to:
  /// **'Deficit balance'**
  String get dashDeficitBalance;

  /// No description provided for @dashActiveInvestmentsUpper.
  ///
  /// In en, this message translates to:
  /// **'ACTIVE\nINVESTMENTS'**
  String get dashActiveInvestmentsUpper;

  /// No description provided for @dashPortfolioValue.
  ///
  /// In en, this message translates to:
  /// **'Portfolio value'**
  String get dashPortfolioValue;

  /// No description provided for @dashActivePeopleUpper.
  ///
  /// In en, this message translates to:
  /// **'ACTIVE PEOPLE'**
  String get dashActivePeopleUpper;

  /// No description provided for @dashContactsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} Contacts'**
  String dashContactsCount(int count);

  /// No description provided for @dashSavedContacts.
  ///
  /// In en, this message translates to:
  /// **'Saved contacts'**
  String get dashSavedContacts;

  /// No description provided for @dashActiveSegregationsUpper.
  ///
  /// In en, this message translates to:
  /// **'ACTIVE\nSEGREGATIONS'**
  String get dashActiveSegregationsUpper;

  /// No description provided for @dashRecordsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} Records'**
  String dashRecordsCount(int count);

  /// No description provided for @dashActiveGoals.
  ///
  /// In en, this message translates to:
  /// **'Active goals'**
  String get dashActiveGoals;

  /// No description provided for @dashQuickActionCenter.
  ///
  /// In en, this message translates to:
  /// **'Quick Action Center'**
  String get dashQuickActionCenter;

  /// No description provided for @dashManage.
  ///
  /// In en, this message translates to:
  /// **'Manage'**
  String get dashManage;

  /// No description provided for @dashManageShortcuts.
  ///
  /// In en, this message translates to:
  /// **'Manage Shortcuts'**
  String get dashManageShortcuts;

  /// No description provided for @dashFinancialInsights.
  ///
  /// In en, this message translates to:
  /// **'Financial Insights'**
  String get dashFinancialInsights;

  /// No description provided for @dashAddCards.
  ///
  /// In en, this message translates to:
  /// **'Add Cards'**
  String get dashAddCards;

  /// No description provided for @dashIncomeVsExpenseActivity.
  ///
  /// In en, this message translates to:
  /// **'Monthly income and expense activity for {year}.'**
  String dashIncomeVsExpenseActivity(int year);

  /// No description provided for @dashNoMatchingTransactionsYear.
  ///
  /// In en, this message translates to:
  /// **'No matching transactions for {year}.'**
  String dashNoMatchingTransactionsYear(int year);

  /// No description provided for @dashIncShort.
  ///
  /// In en, this message translates to:
  /// **'Inc: {amount}'**
  String dashIncShort(String amount);

  /// No description provided for @dashExpShort.
  ///
  /// In en, this message translates to:
  /// **'Exp: {amount}'**
  String dashExpShort(String amount);

  /// No description provided for @dashActiveWalletsUpper.
  ///
  /// In en, this message translates to:
  /// **'ACTIVE WALLETS'**
  String get dashActiveWalletsUpper;

  /// No description provided for @dashEstablishedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} Established'**
  String dashEstablishedCount(int count);

  /// No description provided for @dashTargetSavedUpper.
  ///
  /// In en, this message translates to:
  /// **'TARGET SAVED'**
  String get dashTargetSavedUpper;

  /// No description provided for @dashSummaryKpiCards.
  ///
  /// In en, this message translates to:
  /// **'Summary KPI Cards'**
  String get dashSummaryKpiCards;

  /// No description provided for @dashIncomeVsExpenseChart.
  ///
  /// In en, this message translates to:
  /// **'Income vs Expense Chart'**
  String get dashIncomeVsExpenseChart;

  /// No description provided for @dashFundSegregationCard.
  ///
  /// In en, this message translates to:
  /// **'Fund Segregation Card'**
  String get dashFundSegregationCard;

  /// No description provided for @dashConfigureQuickActions.
  ///
  /// In en, this message translates to:
  /// **'Configure Quick Actions'**
  String get dashConfigureQuickActions;

  /// No description provided for @dashConfigureQuickActionsSub.
  ///
  /// In en, this message translates to:
  /// **'Pin your most frequent workflows straight to the Dashboard overview.'**
  String get dashConfigureQuickActionsSub;

  /// No description provided for @dashSaveConfiguration.
  ///
  /// In en, this message translates to:
  /// **'Save Configuration'**
  String get dashSaveConfiguration;

  /// No description provided for @dashShortcutsActiveCount.
  ///
  /// In en, this message translates to:
  /// **'{active} of {total} shortcuts active'**
  String dashShortcutsActiveCount(int active, int total);

  /// No description provided for @dashActiveCountShort.
  ///
  /// In en, this message translates to:
  /// **'{active} of {total} active'**
  String dashActiveCountShort(int active, int total);

  /// No description provided for @dashSelectAll.
  ///
  /// In en, this message translates to:
  /// **'Select All'**
  String get dashSelectAll;

  /// No description provided for @dashDeselectAll.
  ///
  /// In en, this message translates to:
  /// **'Deselect All'**
  String get dashDeselectAll;

  /// No description provided for @dashScNewInvoice.
  ///
  /// In en, this message translates to:
  /// **'New Invoice'**
  String get dashScNewInvoice;

  /// No description provided for @dashScSalesOrders.
  ///
  /// In en, this message translates to:
  /// **'Sales Orders'**
  String get dashScSalesOrders;

  /// No description provided for @dashScAddProduct.
  ///
  /// In en, this message translates to:
  /// **'Add Product'**
  String get dashScAddProduct;

  /// No description provided for @dashScPosBilling.
  ///
  /// In en, this message translates to:
  /// **'POS Billing'**
  String get dashScPosBilling;

  /// No description provided for @dashScAttendance.
  ///
  /// In en, this message translates to:
  /// **'Attendance'**
  String get dashScAttendance;

  /// No description provided for @dashScSuppliers.
  ///
  /// In en, this message translates to:
  /// **'Suppliers'**
  String get dashScSuppliers;

  /// No description provided for @dashScAddCustomer.
  ///
  /// In en, this message translates to:
  /// **'Add Customer'**
  String get dashScAddCustomer;

  /// No description provided for @dashScNewPurchasePo.
  ///
  /// In en, this message translates to:
  /// **'New Purchase PO'**
  String get dashScNewPurchasePo;

  /// No description provided for @dashScStaffClaim.
  ///
  /// In en, this message translates to:
  /// **'Staff Claim'**
  String get dashScStaffClaim;

  /// No description provided for @dashScOnboardStaff.
  ///
  /// In en, this message translates to:
  /// **'Onboard Staff'**
  String get dashScOnboardStaff;

  /// No description provided for @dashScGstRecords.
  ///
  /// In en, this message translates to:
  /// **'GST Records'**
  String get dashScGstRecords;

  /// No description provided for @dashScMarketingHub.
  ///
  /// In en, this message translates to:
  /// **'Marketing Hub'**
  String get dashScMarketingHub;

  /// No description provided for @dashScPurchaseBills.
  ///
  /// In en, this message translates to:
  /// **'Purchase Bills'**
  String get dashScPurchaseBills;

  /// No description provided for @dashScNewPurchaseBill.
  ///
  /// In en, this message translates to:
  /// **'New Purchase Bill'**
  String get dashScNewPurchaseBill;

  /// No description provided for @dashScPurchaseReturns.
  ///
  /// In en, this message translates to:
  /// **'Purchase Returns'**
  String get dashScPurchaseReturns;

  /// No description provided for @dashScNewPurchaseReturn.
  ///
  /// In en, this message translates to:
  /// **'New Purchase Return'**
  String get dashScNewPurchaseReturn;

  /// No description provided for @dashScSalesReturns.
  ///
  /// In en, this message translates to:
  /// **'Sales Returns'**
  String get dashScSalesReturns;

  /// No description provided for @dashScStockManagement.
  ///
  /// In en, this message translates to:
  /// **'Stock Management'**
  String get dashScStockManagement;

  /// No description provided for @dashScGodownWarehouse.
  ///
  /// In en, this message translates to:
  /// **'Godown/Warehouse'**
  String get dashScGodownWarehouse;

  /// No description provided for @dashScBarcodeGenerator.
  ///
  /// In en, this message translates to:
  /// **'Barcode Generator'**
  String get dashScBarcodeGenerator;

  /// No description provided for @dashScPaymentsLedger.
  ///
  /// In en, this message translates to:
  /// **'Payments Ledger'**
  String get dashScPaymentsLedger;

  /// No description provided for @dashScCompanyWallet.
  ///
  /// In en, this message translates to:
  /// **'Company Wallet'**
  String get dashScCompanyWallet;

  /// No description provided for @dashScLoyaltyRewards.
  ///
  /// In en, this message translates to:
  /// **'Loyalty Rewards'**
  String get dashScLoyaltyRewards;

  /// No description provided for @dashScStaffPayroll.
  ///
  /// In en, this message translates to:
  /// **'Staff Payroll'**
  String get dashScStaffPayroll;

  /// No description provided for @dashScDoubleEntry.
  ///
  /// In en, this message translates to:
  /// **'Double Entry Accounting'**
  String get dashScDoubleEntry;

  /// No description provided for @dashScDeliveryChallan.
  ///
  /// In en, this message translates to:
  /// **'Delivery Challan'**
  String get dashScDeliveryChallan;

  /// No description provided for @dashScThemeCustomization.
  ///
  /// In en, this message translates to:
  /// **'Theme Customization'**
  String get dashScThemeCustomization;

  /// No description provided for @dashCardFinancialOverviewDesc.
  ///
  /// In en, this message translates to:
  /// **'Gauge meters for Balance, Cash Flow, and Spending against your budget.'**
  String get dashCardFinancialOverviewDesc;

  /// No description provided for @dashCardBalanceTrend.
  ///
  /// In en, this message translates to:
  /// **'Balance Trend'**
  String get dashCardBalanceTrend;

  /// No description provided for @dashCardBalanceTrendDesc.
  ///
  /// In en, this message translates to:
  /// **'Account balance trend over time with previous period comparison.'**
  String get dashCardBalanceTrendDesc;

  /// No description provided for @dashCardExpensesStructure.
  ///
  /// In en, this message translates to:
  /// **'Expenses Structure'**
  String get dashCardExpensesStructure;

  /// No description provided for @dashCardExpensesStructureDesc.
  ///
  /// In en, this message translates to:
  /// **'Donut breakdown of total expenses across categories and percentages.'**
  String get dashCardExpensesStructureDesc;

  /// No description provided for @dashCardCashFlowTrend.
  ///
  /// In en, this message translates to:
  /// **'Cash Flow Trend'**
  String get dashCardCashFlowTrend;

  /// No description provided for @dashCardCashFlowTrendDesc.
  ///
  /// In en, this message translates to:
  /// **'Combined bar & line chart comparing income, expenses, and net cash flow.'**
  String get dashCardCashFlowTrendDesc;

  /// No description provided for @dashCardExpCatTrend.
  ///
  /// In en, this message translates to:
  /// **'Expense Category Trend'**
  String get dashCardExpCatTrend;

  /// No description provided for @dashCardExpCatTrendDesc.
  ///
  /// In en, this message translates to:
  /// **'Stacked bar chart showing date-wise spending across expense categories.'**
  String get dashCardExpCatTrendDesc;

  /// No description provided for @dashCardNatureOfSpending.
  ///
  /// In en, this message translates to:
  /// **'Nature of Spending'**
  String get dashCardNatureOfSpending;

  /// No description provided for @dashCardNatureOfSpendingDesc.
  ///
  /// In en, this message translates to:
  /// **'Classify and analyze expenses across Must, Need, and Want.'**
  String get dashCardNatureOfSpendingDesc;

  /// No description provided for @dashCardLastRecords.
  ///
  /// In en, this message translates to:
  /// **'Last Records'**
  String get dashCardLastRecords;

  /// No description provided for @dashCardLastRecordsDesc.
  ///
  /// In en, this message translates to:
  /// **'Latest income and expense entries sorted by date and time.'**
  String get dashCardLastRecordsDesc;

  /// No description provided for @dashCardDailyAllowance.
  ///
  /// In en, this message translates to:
  /// **'Daily Spending Allowance'**
  String get dashCardDailyAllowance;

  /// No description provided for @dashCardDailyAllowanceDesc.
  ///
  /// In en, this message translates to:
  /// **'Daily budget allowance based on remaining monthly budget and days.'**
  String get dashCardDailyAllowanceDesc;

  /// No description provided for @dashCardNoSpendStreak.
  ///
  /// In en, this message translates to:
  /// **'No-Spend Streak'**
  String get dashCardNoSpendStreak;

  /// No description provided for @dashCardNoSpendStreakDesc.
  ///
  /// In en, this message translates to:
  /// **'Track consecutive days without recorded expenses and weekly progress.'**
  String get dashCardNoSpendStreakDesc;

  /// No description provided for @dashCardUpcomingCommitments.
  ///
  /// In en, this message translates to:
  /// **'Upcoming Financial Commitments'**
  String get dashCardUpcomingCommitments;

  /// No description provided for @dashCardUpcomingCommitmentsDesc.
  ///
  /// In en, this message translates to:
  /// **'Pending bills, scheduled payments, renewals, and loan/EMI dues.'**
  String get dashCardUpcomingCommitmentsDesc;

  /// No description provided for @dashCardSpendingCalendar.
  ///
  /// In en, this message translates to:
  /// **'Spending Calendar'**
  String get dashCardSpendingCalendar;

  /// No description provided for @dashCardSpendingCalendarDesc.
  ///
  /// In en, this message translates to:
  /// **'Monthly calendar heatmap showing daily spending intensity and details.'**
  String get dashCardSpendingCalendarDesc;

  /// No description provided for @dashCardSavingsRateDesc.
  ///
  /// In en, this message translates to:
  /// **'Percentage of income saved during the selected reporting period.'**
  String get dashCardSavingsRateDesc;

  /// No description provided for @dashAddAnalyticsCardsTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Financial Analytics Cards'**
  String get dashAddAnalyticsCardsTitle;

  /// No description provided for @dashAddAnalyticsCardsSub.
  ///
  /// In en, this message translates to:
  /// **'Choose widgets to add to your dashboard. Previews below show sample data.'**
  String get dashAddAnalyticsCardsSub;

  /// No description provided for @dashAlreadyAdded.
  ///
  /// In en, this message translates to:
  /// **'Already Added'**
  String get dashAlreadyAdded;

  /// No description provided for @dashSamplePreview.
  ///
  /// In en, this message translates to:
  /// **'SAMPLE PREVIEW'**
  String get dashSamplePreview;

  /// No description provided for @dashCardsSelectedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} cards selected'**
  String dashCardsSelectedCount(int count);

  /// No description provided for @dashAddSelectedCards.
  ///
  /// In en, this message translates to:
  /// **'Add Selected Cards'**
  String get dashAddSelectedCards;

  /// No description provided for @dashSelectPeriod.
  ///
  /// In en, this message translates to:
  /// **'Select period'**
  String get dashSelectPeriod;

  /// No description provided for @dash7Days.
  ///
  /// In en, this message translates to:
  /// **'7 Days'**
  String get dash7Days;

  /// No description provided for @dash30Days.
  ///
  /// In en, this message translates to:
  /// **'30 Days'**
  String get dash30Days;

  /// No description provided for @dash90Days.
  ///
  /// In en, this message translates to:
  /// **'90 Days'**
  String get dash90Days;

  /// No description provided for @dashCurrentBalance.
  ///
  /// In en, this message translates to:
  /// **'Current Balance'**
  String get dashCurrentBalance;

  /// No description provided for @dashPrevAmount.
  ///
  /// In en, this message translates to:
  /// **'Prev: {amount}'**
  String dashPrevAmount(String amount);

  /// No description provided for @dashAvailableAccountBalance.
  ///
  /// In en, this message translates to:
  /// **'Available Account Balance'**
  String get dashAvailableAccountBalance;

  /// No description provided for @dashIncomeAboveZero.
  ///
  /// In en, this message translates to:
  /// **'Income (Above Zero)'**
  String get dashIncomeAboveZero;

  /// No description provided for @dashExpensesBelowZero.
  ///
  /// In en, this message translates to:
  /// **'Expenses (Below Zero)'**
  String get dashExpensesBelowZero;

  /// No description provided for @dashNetCashFlow.
  ///
  /// In en, this message translates to:
  /// **'Net Cash Flow'**
  String get dashNetCashFlow;

  /// No description provided for @dashNoRecordsFound.
  ///
  /// In en, this message translates to:
  /// **'No income or expense records found yet.'**
  String get dashNoRecordsFound;

  /// No description provided for @dashNoMonthlyBudget.
  ///
  /// In en, this message translates to:
  /// **'No monthly budget configured yet. Set a budget to calculate your daily spending allowance.'**
  String get dashNoMonthlyBudget;

  /// No description provided for @dashSetBudget.
  ///
  /// In en, this message translates to:
  /// **'Set Budget'**
  String get dashSetBudget;

  /// No description provided for @dashPerDayAmount.
  ///
  /// In en, this message translates to:
  /// **'{amount} / day'**
  String dashPerDayAmount(String amount);

  /// No description provided for @dashDaysLeftInclToday.
  ///
  /// In en, this message translates to:
  /// **'{days} days left incl. today'**
  String dashDaysLeftInclToday(int days);

  /// No description provided for @dashBudget.
  ///
  /// In en, this message translates to:
  /// **'Budget'**
  String get dashBudget;

  /// No description provided for @dashSpent.
  ///
  /// In en, this message translates to:
  /// **'Spent'**
  String get dashSpent;

  /// No description provided for @dashNext7D.
  ///
  /// In en, this message translates to:
  /// **'Next 7D'**
  String get dashNext7D;

  /// No description provided for @dashNext15D.
  ///
  /// In en, this message translates to:
  /// **'Next 15D'**
  String get dashNext15D;

  /// No description provided for @dashNext30D.
  ///
  /// In en, this message translates to:
  /// **'Next 30D'**
  String get dashNext30D;

  /// No description provided for @dashTotalColonAmount.
  ///
  /// In en, this message translates to:
  /// **'Total: {amount}'**
  String dashTotalColonAmount(String amount);

  /// No description provided for @dashNoPendingCommitments.
  ///
  /// In en, this message translates to:
  /// **'No pending commitments in the next {days} days.'**
  String dashNoPendingCommitments(int days);

  /// No description provided for @dashDuePrefix.
  ///
  /// In en, this message translates to:
  /// **'Due'**
  String get dashDuePrefix;

  /// No description provided for @dashCurrentStreak.
  ///
  /// In en, this message translates to:
  /// **'Current Streak'**
  String get dashCurrentStreak;

  /// No description provided for @dashLongest.
  ///
  /// In en, this message translates to:
  /// **'Longest'**
  String get dashLongest;

  /// No description provided for @dashDaysCount.
  ///
  /// In en, this message translates to:
  /// **'{days} days'**
  String dashDaysCount(int days);

  /// No description provided for @dashBasedOnRecordedExpenses.
  ///
  /// In en, this message translates to:
  /// **'Based on recorded expenses (excluding internal transfers).'**
  String get dashBasedOnRecordedExpenses;

  /// No description provided for @dashHighestPrefix.
  ///
  /// In en, this message translates to:
  /// **'Highest:'**
  String get dashHighestPrefix;

  /// No description provided for @dashNoSpendDaysCount.
  ///
  /// In en, this message translates to:
  /// **'No-Spend Days: {days}'**
  String dashNoSpendDaysCount(int days);

  /// No description provided for @dashMust.
  ///
  /// In en, this message translates to:
  /// **'Must'**
  String get dashMust;

  /// No description provided for @dashNeed.
  ///
  /// In en, this message translates to:
  /// **'Need'**
  String get dashNeed;

  /// No description provided for @dashWant.
  ///
  /// In en, this message translates to:
  /// **'Want'**
  String get dashWant;

  /// No description provided for @dashUnclassified.
  ///
  /// In en, this message translates to:
  /// **'Unclassified'**
  String get dashUnclassified;

  /// No description provided for @dashDayMon.
  ///
  /// In en, this message translates to:
  /// **'Mon'**
  String get dashDayMon;

  /// No description provided for @dashDayTue.
  ///
  /// In en, this message translates to:
  /// **'Tue'**
  String get dashDayTue;

  /// No description provided for @dashDayWed.
  ///
  /// In en, this message translates to:
  /// **'Wed'**
  String get dashDayWed;

  /// No description provided for @dashDayThu.
  ///
  /// In en, this message translates to:
  /// **'Thu'**
  String get dashDayThu;

  /// No description provided for @dashDayFri.
  ///
  /// In en, this message translates to:
  /// **'Fri'**
  String get dashDayFri;

  /// No description provided for @dashDaySat.
  ///
  /// In en, this message translates to:
  /// **'Sat'**
  String get dashDaySat;

  /// No description provided for @dashDaySun.
  ///
  /// In en, this message translates to:
  /// **'Sun'**
  String get dashDaySun;

  /// No description provided for @dashMonthJanShort.
  ///
  /// In en, this message translates to:
  /// **'Jan'**
  String get dashMonthJanShort;

  /// No description provided for @dashMonthFebShort.
  ///
  /// In en, this message translates to:
  /// **'Feb'**
  String get dashMonthFebShort;

  /// No description provided for @dashMonthMarShort.
  ///
  /// In en, this message translates to:
  /// **'Mar'**
  String get dashMonthMarShort;

  /// No description provided for @dashMonthAprShort.
  ///
  /// In en, this message translates to:
  /// **'Apr'**
  String get dashMonthAprShort;

  /// No description provided for @dashMonthMayShort.
  ///
  /// In en, this message translates to:
  /// **'May'**
  String get dashMonthMayShort;

  /// No description provided for @dashMonthJunShort.
  ///
  /// In en, this message translates to:
  /// **'Jun'**
  String get dashMonthJunShort;

  /// No description provided for @dashMonthJulShort.
  ///
  /// In en, this message translates to:
  /// **'Jul'**
  String get dashMonthJulShort;

  /// No description provided for @dashMonthAugShort.
  ///
  /// In en, this message translates to:
  /// **'Aug'**
  String get dashMonthAugShort;

  /// No description provided for @dashMonthSepShort.
  ///
  /// In en, this message translates to:
  /// **'Sep'**
  String get dashMonthSepShort;

  /// No description provided for @dashMonthOctShort.
  ///
  /// In en, this message translates to:
  /// **'Oct'**
  String get dashMonthOctShort;

  /// No description provided for @dashMonthNovShort.
  ///
  /// In en, this message translates to:
  /// **'Nov'**
  String get dashMonthNovShort;

  /// No description provided for @dashMonthDecShort.
  ///
  /// In en, this message translates to:
  /// **'Dec'**
  String get dashMonthDecShort;

  /// No description provided for @subMobIndividualPlans.
  ///
  /// In en, this message translates to:
  /// **'Individual plans'**
  String get subMobIndividualPlans;

  /// No description provided for @subMobTransparentPricingSub.
  ///
  /// In en, this message translates to:
  /// **'Transparent annual pricing — click any plan to explore included features.'**
  String get subMobTransparentPricingSub;

  /// No description provided for @subMobBadgeGetStarted.
  ///
  /// In en, this message translates to:
  /// **'GET STARTED'**
  String get subMobBadgeGetStarted;

  /// No description provided for @subMobBadgeEveryday.
  ///
  /// In en, this message translates to:
  /// **'EVERYDAY FINANCE'**
  String get subMobBadgeEveryday;

  /// No description provided for @subMobBadgeSmartInv.
  ///
  /// In en, this message translates to:
  /// **'SMART INVESTING'**
  String get subMobBadgeSmartInv;

  /// No description provided for @subMobBadgePremium.
  ///
  /// In en, this message translates to:
  /// **'PREMIUM ACCESS'**
  String get subMobBadgePremium;

  /// No description provided for @subMobPerMoShort.
  ///
  /// In en, this message translates to:
  /// **'/ mo'**
  String get subMobPerMoShort;

  /// No description provided for @subMobSave600.
  ///
  /// In en, this message translates to:
  /// **'Save ₹600/yr'**
  String get subMobSave600;

  /// No description provided for @subMobSave3600.
  ///
  /// In en, this message translates to:
  /// **'Save ₹3,600/yr'**
  String get subMobSave3600;

  /// No description provided for @subMobSave4800.
  ///
  /// In en, this message translates to:
  /// **'Save ₹4,800/yr'**
  String get subMobSave4800;

  /// No description provided for @subMobCalcBasicTitle.
  ///
  /// In en, this message translates to:
  /// **'Basic Financial Calculators'**
  String get subMobCalcBasicTitle;

  /// No description provided for @subMobCalcStdTitle.
  ///
  /// In en, this message translates to:
  /// **'Standard Financial Calculators'**
  String get subMobCalcStdTitle;

  /// No description provided for @subMobCalcAdvTitle.
  ///
  /// In en, this message translates to:
  /// **'Advanced Financial Calculators'**
  String get subMobCalcAdvTitle;

  /// No description provided for @subMobCalcFullTitle.
  ///
  /// In en, this message translates to:
  /// **'Full Access to Financial Calculators'**
  String get subMobCalcFullTitle;

  /// No description provided for @subMobFree1.
  ///
  /// In en, this message translates to:
  /// **'Dashboard, Budget Planner & Basic Income/Expense Tracking'**
  String get subMobFree1;

  /// No description provided for @subMobFree2.
  ///
  /// In en, this message translates to:
  /// **'Investment Portfolio (Excluding Rebalancing) & Basic Loan Map'**
  String get subMobFree2;

  /// No description provided for @subMobFree3.
  ///
  /// In en, this message translates to:
  /// **'Manual Bills, Renewals & Monthly Financial Reports'**
  String get subMobFree3;

  /// No description provided for @subMobFree4.
  ///
  /// In en, this message translates to:
  /// **'Unlimited Transactions, 2 Financial Groups & 15 Bill Splits'**
  String get subMobFree4;

  /// No description provided for @subMobFree6.
  ///
  /// In en, this message translates to:
  /// **'Financial Planner & 5 Segregation Wallets'**
  String get subMobFree6;

  /// No description provided for @subMobFree7.
  ///
  /// In en, this message translates to:
  /// **'5 Store Links & Standard Referral Rewards'**
  String get subMobFree7;

  /// No description provided for @subMobFree8.
  ///
  /// In en, this message translates to:
  /// **'Basic Financial Analytics, Point History, Calendar, Notes, SSL/TLS & Basic Support'**
  String get subMobFree8;

  /// No description provided for @subMobStd1.
  ///
  /// In en, this message translates to:
  /// **'Dashboard, Budget Planner & Full Income/Expense Management'**
  String get subMobStd1;

  /// No description provided for @subMobStd2.
  ///
  /// In en, this message translates to:
  /// **'5 Investment Comparisons & Debt Snowball Analysis'**
  String get subMobStd2;

  /// No description provided for @subMobStd3.
  ///
  /// In en, this message translates to:
  /// **'Manual Bills, Renewals, Point History & Warranty Vault'**
  String get subMobStd3;

  /// No description provided for @subMobStd4.
  ///
  /// In en, this message translates to:
  /// **'Custom Reports, Data Export & 2 Bank Accounts'**
  String get subMobStd4;

  /// No description provided for @subMobStd5.
  ///
  /// In en, this message translates to:
  /// **'15 Financial Groups & Unlimited Bill Splits'**
  String get subMobStd5;

  /// No description provided for @subMobStd7.
  ///
  /// In en, this message translates to:
  /// **'Financial Planner & 15 Segregation Wallets'**
  String get subMobStd7;

  /// No description provided for @subMobStd8.
  ///
  /// In en, this message translates to:
  /// **'FIN-PRO Preview, Financial Tools & Auditor Invites'**
  String get subMobStd8;

  /// No description provided for @subMobStd9.
  ///
  /// In en, this message translates to:
  /// **'10 Store Links & 1.5x Referral Rewards'**
  String get subMobStd9;

  /// No description provided for @subMobStd10.
  ///
  /// In en, this message translates to:
  /// **'Standard Financial Analytics, Calendar, Notes, Ad-Free Access, SSL/TLS & Priority Support'**
  String get subMobStd10;

  /// No description provided for @subMobGro1.
  ///
  /// In en, this message translates to:
  /// **'Financial Dashboard, Budget Planner, Income, Expenses & Segregation Goals'**
  String get subMobGro1;

  /// No description provided for @subMobGro2.
  ///
  /// In en, this message translates to:
  /// **'10 Investment Comparisons & Advanced Loan Map'**
  String get subMobGro2;

  /// No description provided for @subMobGro3.
  ///
  /// In en, this message translates to:
  /// **'Debt Snowball & Avalanche Strategies'**
  String get subMobGro3;

  /// No description provided for @subMobGro4.
  ///
  /// In en, this message translates to:
  /// **'Automatic Bills, Renewals, Warranty Vault & SpendWise (Up to 3 Products)'**
  String get subMobGro4;

  /// No description provided for @subMobGro5.
  ///
  /// In en, this message translates to:
  /// **'Advanced Reports, CA Tax Pack & Point History Export'**
  String get subMobGro5;

  /// No description provided for @subMobGro6.
  ///
  /// In en, this message translates to:
  /// **'Manual Reconciliation, 5 Bank Accounts & Low-Balance Alerts'**
  String get subMobGro6;

  /// No description provided for @subMobGro7.
  ///
  /// In en, this message translates to:
  /// **'Connected People Network, Unlimited Groups & Bill Splits'**
  String get subMobGro7;

  /// No description provided for @subMobGro9.
  ///
  /// In en, this message translates to:
  /// **'Financial Planner & Unlimited Segregation Wallets'**
  String get subMobGro9;

  /// No description provided for @subMobGro10.
  ///
  /// In en, this message translates to:
  /// **'Full FIN-PRO, Financial Tools & Auditor Invites'**
  String get subMobGro10;

  /// No description provided for @subMobGro11.
  ///
  /// In en, this message translates to:
  /// **'20 Store Links & 2x Referral Rewards with Deal Credits'**
  String get subMobGro11;

  /// No description provided for @subMobGro12.
  ///
  /// In en, this message translates to:
  /// **'Advanced Financial Analytics, Calendar, Notes, Ad-Free Access, SSL/TLS & Dedicated Support'**
  String get subMobGro12;

  /// No description provided for @subMobEli1.
  ///
  /// In en, this message translates to:
  /// **'Complete Financial Dashboard & Budget Planner'**
  String get subMobEli1;

  /// No description provided for @subMobEli2.
  ///
  /// In en, this message translates to:
  /// **'Full Income & Expense Management'**
  String get subMobEli2;

  /// No description provided for @subMobEli3.
  ///
  /// In en, this message translates to:
  /// **'Unlimited Investment Comparisons & Segregation Goals'**
  String get subMobEli3;

  /// No description provided for @subMobEli4.
  ///
  /// In en, this message translates to:
  /// **'Full Loan Management & Debt Payoff Planner'**
  String get subMobEli4;

  /// No description provided for @subMobEli5.
  ///
  /// In en, this message translates to:
  /// **'Automatic Bills, Renewals & Warranty Vault'**
  String get subMobEli5;

  /// No description provided for @subMobEli6.
  ///
  /// In en, this message translates to:
  /// **'Full SpendWise Access'**
  String get subMobEli6;

  /// No description provided for @subMobEli7.
  ///
  /// In en, this message translates to:
  /// **'Advanced Financial Reports, CA Tax Pack & Data Export'**
  String get subMobEli7;

  /// No description provided for @subMobEli8.
  ///
  /// In en, this message translates to:
  /// **'Auto-Reconciliation, Bulk Voucher Audit & 10 Bank Accounts'**
  String get subMobEli8;

  /// No description provided for @subMobEli9.
  ///
  /// In en, this message translates to:
  /// **'Full People Network & Unlimited Financial Groups'**
  String get subMobEli9;

  /// No description provided for @subMobEli10.
  ///
  /// In en, this message translates to:
  /// **'Unlimited Split & Collect with Document Upload & Reminders'**
  String get subMobEli10;

  /// No description provided for @subMobEli13.
  ///
  /// In en, this message translates to:
  /// **'Full FIN-PRO, Financial Tools, Document Download & Auditor Invites'**
  String get subMobEli13;

  /// No description provided for @subMobEli14.
  ///
  /// In en, this message translates to:
  /// **'Unlimited Store Links & 3x Referral Rewards with Deal Credits'**
  String get subMobEli14;

  /// No description provided for @subMobEli15.
  ///
  /// In en, this message translates to:
  /// **'All Financial Analytics Cards, Point History, Calendar, Notes, Ad-Free Access, SSL/TLS & Dedicated Support'**
  String get subMobEli15;

  /// No description provided for @subMobCalcBasicSalary.
  ///
  /// In en, this message translates to:
  /// **'Basic Salary Calculator'**
  String get subMobCalcBasicSalary;

  /// No description provided for @subMobCalcBasicDaily.
  ///
  /// In en, this message translates to:
  /// **'Basic Daily Finance Calculators'**
  String get subMobCalcBasicDaily;

  /// No description provided for @subMobCalcStdDaily.
  ///
  /// In en, this message translates to:
  /// **'Standard Daily Finance Calculators'**
  String get subMobCalcStdDaily;

  /// No description provided for @subMobCalcAdvDaily.
  ///
  /// In en, this message translates to:
  /// **'Advanced Daily Finance Calculators'**
  String get subMobCalcAdvDaily;

  /// No description provided for @subMobCalcAdvTaxSalary.
  ///
  /// In en, this message translates to:
  /// **'Advanced Tax & Salary Calculators'**
  String get subMobCalcAdvTaxSalary;

  /// No description provided for @subMobCalcHomeAfford.
  ///
  /// In en, this message translates to:
  /// **'Home Affordability'**
  String get subMobCalcHomeAfford;

  /// No description provided for @subMobCalcLoanPrepay.
  ///
  /// In en, this message translates to:
  /// **'Loan Prepayment'**
  String get subMobCalcLoanPrepay;

  /// No description provided for @subMobCalcLumpsum.
  ///
  /// In en, this message translates to:
  /// **'Lumpsum'**
  String get subMobCalcLumpsum;

  /// No description provided for @subMobCalcInflation.
  ///
  /// In en, this message translates to:
  /// **'Inflation Impact'**
  String get subMobCalcInflation;

  /// No description provided for @subMobCalcSip.
  ///
  /// In en, this message translates to:
  /// **'SIP'**
  String get subMobCalcSip;

  /// No description provided for @subMobCalcFd.
  ///
  /// In en, this message translates to:
  /// **'FD'**
  String get subMobCalcFd;

  /// No description provided for @subMobCalcRd.
  ///
  /// In en, this message translates to:
  /// **'RD'**
  String get subMobCalcRd;

  /// No description provided for @subMobCalcPpf.
  ///
  /// In en, this message translates to:
  /// **'PPF'**
  String get subMobCalcPpf;

  /// No description provided for @subMobCalcEpf.
  ///
  /// In en, this message translates to:
  /// **'EPF'**
  String get subMobCalcEpf;

  /// No description provided for @subMobCalcNps.
  ///
  /// In en, this message translates to:
  /// **'NPS'**
  String get subMobCalcNps;

  /// No description provided for @profManageAccount.
  ///
  /// In en, this message translates to:
  /// **'Manage Account'**
  String get profManageAccount;

  /// No description provided for @profSignOutThisAccount.
  ///
  /// In en, this message translates to:
  /// **'Sign out of this account'**
  String get profSignOutThisAccount;

  /// No description provided for @profSignOutThisConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to sign out of this account?'**
  String get profSignOutThisConfirm;

  /// No description provided for @profSignedOutSuccess.
  ///
  /// In en, this message translates to:
  /// **'Signed out successfully.'**
  String get profSignedOutSuccess;

  /// No description provided for @profSignOutAllTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign out of all accounts?'**
  String get profSignOutAllTitle;

  /// No description provided for @profSignOutAllConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to sign out of all connected accounts?'**
  String get profSignOutAllConfirm;

  /// No description provided for @profSignOutAllBtn.
  ///
  /// In en, this message translates to:
  /// **'Sign Out All'**
  String get profSignOutAllBtn;

  /// No description provided for @profSignedOutAllSuccess.
  ///
  /// In en, this message translates to:
  /// **'Signed out of all accounts.'**
  String get profSignedOutAllSuccess;

  /// No description provided for @profLocationIndia.
  ///
  /// In en, this message translates to:
  /// **'IN India'**
  String get profLocationIndia;

  /// No description provided for @profEnterpriseCoreFooter.
  ///
  /// In en, this message translates to:
  /// **'CLIKS v2.4.0 • Enterprise Core'**
  String get profEnterpriseCoreFooter;

  /// No description provided for @profAddAccount.
  ///
  /// In en, this message translates to:
  /// **'Add account'**
  String get profAddAccount;

  /// No description provided for @profSignInBeta.
  ///
  /// In en, this message translates to:
  /// **'Sign in with your BETA Account.'**
  String get profSignInBeta;

  /// No description provided for @profSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get profSignIn;

  /// No description provided for @profCreateAccount.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get profCreateAccount;

  /// No description provided for @profCreateAccountSub.
  ///
  /// In en, this message translates to:
  /// **'Personal, child, or business account'**
  String get profCreateAccountSub;

  /// No description provided for @profSecurityProtocolsUpper.
  ///
  /// In en, this message translates to:
  /// **'SECURITY PROTOCOLS'**
  String get profSecurityProtocolsUpper;

  /// No description provided for @profTwoFactorSoon.
  ///
  /// In en, this message translates to:
  /// **'Two-Factor Authentication (Coming Soon)'**
  String get profTwoFactorSoon;

  /// No description provided for @profTwoFactorSub.
  ///
  /// In en, this message translates to:
  /// **'Double-layer MFA is currently unsupported by platform'**
  String get profTwoFactorSub;

  /// No description provided for @profBiometricLogin.
  ///
  /// In en, this message translates to:
  /// **'Biometric Hardware Login'**
  String get profBiometricLogin;

  /// No description provided for @profBiometricSub.
  ///
  /// In en, this message translates to:
  /// **'Unlock with FaceID / TouchID'**
  String get profBiometricSub;

  /// No description provided for @profUpdateCorpPassword.
  ///
  /// In en, this message translates to:
  /// **'Update Corporate Password'**
  String get profUpdateCorpPassword;

  /// No description provided for @profUpdateCorpPasswordSub.
  ///
  /// In en, this message translates to:
  /// **'Securely rotate access credentials'**
  String get profUpdateCorpPasswordSub;

  /// No description provided for @profNotifsPrefsUpper.
  ///
  /// In en, this message translates to:
  /// **'NOTIFICATIONS & PREFERENCES'**
  String get profNotifsPrefsUpper;

  /// No description provided for @profSmsGateway.
  ///
  /// In en, this message translates to:
  /// **'SMS Real-time Gateway'**
  String get profSmsGateway;

  /// No description provided for @profSmsGatewaySub.
  ///
  /// In en, this message translates to:
  /// **'Receive accounting confirmations via SMS'**
  String get profSmsGatewaySub;

  /// No description provided for @profEmailReportsSync.
  ///
  /// In en, this message translates to:
  /// **'Email Reports Sync'**
  String get profEmailReportsSync;

  /// No description provided for @profEmailReportsSyncSub.
  ///
  /// In en, this message translates to:
  /// **'Receive monthly reconciliations dynamically'**
  String get profEmailReportsSyncSub;

  /// No description provided for @profDirectPushNotifs.
  ///
  /// In en, this message translates to:
  /// **'Direct Push Notifications'**
  String get profDirectPushNotifs;

  /// No description provided for @profDirectPushNotifsSub.
  ///
  /// In en, this message translates to:
  /// **'Instant alerts for invoice settlements'**
  String get profDirectPushNotifsSub;

  /// No description provided for @profSystemSupportUpper.
  ///
  /// In en, this message translates to:
  /// **'SYSTEM & SUPPORT'**
  String get profSystemSupportUpper;

  /// No description provided for @profSettingsSub.
  ///
  /// In en, this message translates to:
  /// **'Manage configurations and app settings'**
  String get profSettingsSub;

  /// No description provided for @profHelpSub.
  ///
  /// In en, this message translates to:
  /// **'View FAQs and contact support'**
  String get profHelpSub;

  /// No description provided for @profNotSignedIn.
  ///
  /// In en, this message translates to:
  /// **'Not signed in'**
  String get profNotSignedIn;

  /// No description provided for @profIdentityAccessControl.
  ///
  /// In en, this message translates to:
  /// **'Identity & Access Control'**
  String get profIdentityAccessControl;

  /// No description provided for @profSuperAdminUpper.
  ///
  /// In en, this message translates to:
  /// **'SUPER ADMIN'**
  String get profSuperAdminUpper;

  /// No description provided for @profLinkedProfiles.
  ///
  /// In en, this message translates to:
  /// **'Linked Profiles'**
  String get profLinkedProfiles;

  /// No description provided for @profActiveCount.
  ///
  /// In en, this message translates to:
  /// **'{count} Active'**
  String profActiveCount(int count);

  /// No description provided for @profSecurityTier.
  ///
  /// In en, this message translates to:
  /// **'Security Tier'**
  String get profSecurityTier;

  /// No description provided for @profBiometricEnforced.
  ///
  /// In en, this message translates to:
  /// **'Biometric Enforced'**
  String get profBiometricEnforced;

  /// No description provided for @profStandardAuth.
  ///
  /// In en, this message translates to:
  /// **'Standard Auth'**
  String get profStandardAuth;

  /// No description provided for @profTerritoryNode.
  ///
  /// In en, this message translates to:
  /// **'Territory Node'**
  String get profTerritoryNode;

  /// No description provided for @profIndiaNode.
  ///
  /// In en, this message translates to:
  /// **'India (IN)'**
  String get profIndiaNode;

  /// No description provided for @profHideProfiles.
  ///
  /// In en, this message translates to:
  /// **'Hide Profiles'**
  String get profHideProfiles;

  /// No description provided for @profSwitchProfile.
  ///
  /// In en, this message translates to:
  /// **'Switch Profile'**
  String get profSwitchProfile;

  /// No description provided for @profAvailableProfiles.
  ///
  /// In en, this message translates to:
  /// **'Available Identity Profiles'**
  String get profAvailableProfiles;

  /// No description provided for @profNewProfile.
  ///
  /// In en, this message translates to:
  /// **'New Profile'**
  String get profNewProfile;

  /// No description provided for @profCreatedOn.
  ///
  /// In en, this message translates to:
  /// **'Created On'**
  String get profCreatedOn;

  /// No description provided for @profSignOutSessionSub.
  ///
  /// In en, this message translates to:
  /// **'Sign out of your active corporate session'**
  String get profSignOutSessionSub;

  /// No description provided for @profTerminateSessionTitle.
  ///
  /// In en, this message translates to:
  /// **'Terminate Session?'**
  String get profTerminateSessionTitle;

  /// No description provided for @profTerminateSessionBody.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to disconnect from the active business session? You will be signed out.'**
  String get profTerminateSessionBody;

  /// No description provided for @profTerminateBtn.
  ///
  /// In en, this message translates to:
  /// **'Terminate'**
  String get profTerminateBtn;

  /// No description provided for @profTerminateSecureSession.
  ///
  /// In en, this message translates to:
  /// **'Terminate Secure Session'**
  String get profTerminateSecureSession;

  /// No description provided for @profCurrentPassword.
  ///
  /// In en, this message translates to:
  /// **'Current Password'**
  String get profCurrentPassword;

  /// No description provided for @profEnterCurrentPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter current password'**
  String get profEnterCurrentPassword;

  /// No description provided for @profNewPassword.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get profNewPassword;

  /// No description provided for @profEnterNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter new secure password'**
  String get profEnterNewPassword;

  /// No description provided for @profUpdateBtn.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get profUpdateBtn;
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
