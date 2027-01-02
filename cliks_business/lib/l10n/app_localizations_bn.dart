// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get appTitle => 'ক্লিকস';

  @override
  String get navBooks => 'বই';

  @override
  String get navPayments => 'পেমেন্ট';

  @override
  String get navSocial => 'সোশ্যাল';

  @override
  String get navDashboard => 'ড্যাশবোর্ড';

  @override
  String get navAccounts => 'অ্যাকাউন্টস';

  @override
  String get navIncome => 'আয়';

  @override
  String get navExpense => 'ব্যয়';

  @override
  String get navPurchases => 'ক্রয়';

  @override
  String get navFalc => 'ফ্যাল্ক';

  @override
  String get navReport => 'রিপোর্ট';

  @override
  String get navSettings => 'সেটিংস';

  @override
  String get navHelpSupport => 'সহায়তা ও সাপোর্ট';

  @override
  String get navReferEarn => 'রেফার করুন ও আয় করুন';

  @override
  String get navTransaction => 'লেনদেন';

  @override
  String get navSegregation => 'বিভাজন';

  @override
  String get navSplitCollect => 'স্প্লিট ও কালেক্ট';

  @override
  String get navPlanner => 'প্ল্যানার';

  @override
  String get navPeople => 'মানুষ';

  @override
  String get navProfile => 'প্রোফাইল';

  @override
  String get navInventory => 'ইনভেন্টরি';

  @override
  String get navFinPro => 'ফিনপ্রো';

  @override
  String get navSubscription => 'সাবস্ক্রিপশন';

  @override
  String get navTradingDocs => 'ট্রেডিং ডক্স';

  @override
  String get navPartnerLaunch => 'পার্টনার লঞ্চ';

  @override
  String get actionAddIncome => '+ আয় যোগ করুন';

  @override
  String get actionAddExpense => '+ ব্যয় যোগ করুন';

  @override
  String get actionSaveChanges => 'পরিবর্তন সংরক্ষণ করুন';

  @override
  String get actionSaving => 'সংরক্ষণ হচ্ছে…';

  @override
  String get actionCancel => 'বাতিল করুন';

  @override
  String get actionClose => 'বন্ধ করুন';

  @override
  String get actionRetry => 'আবার চেষ্টা করুন';

  @override
  String get actionEdit => 'সম্পাদনা';

  @override
  String get actionDelete => 'মুছুন';

  @override
  String get actionSyncData => 'ডেটা সিঙ্ক করুন';

  @override
  String get actionDownloadPdf => 'PDF ডাউনলোড করুন';

  @override
  String get settingsTitle => 'সেটিংস';

  @override
  String get settingsTabGeneral => 'সাধারণ';

  @override
  String get settingsTabSecurity => 'নিরাপত্তা';

  @override
  String get settingsTabNotifications => 'বিজ্ঞপ্তি';

  @override
  String get settingsTabAppearance => 'চেহারা';

  @override
  String get settingsTabSubscription => 'সাবস্ক্রিপশন';

  @override
  String get settingsAppSection => 'অ্যাপ্লিকেশন সেটিংস';

  @override
  String get settingsLanguageLabel => 'ভাষা';

  @override
  String get settingsDefaultCurrency => 'ডিফল্ট মুদ্রা';

  @override
  String get settingsTimezone => 'সময় অঞ্চল';

  @override
  String get settingsDateFormat => 'তারিখের ফরম্যাট';

  @override
  String get settingsNumberFormat => 'সংখ্যার ফরম্যাট';

  @override
  String get settingsSavedSuccess => 'সেটিংস সফলভাবে সংরক্ষণ করা হয়েছে।';

  @override
  String get settingsSaveError =>
      'পরিবর্তন সংরক্ষণ করা যায়নি। অনুগ্রহ করে আবার চেষ্টা করুন।';

  @override
  String get dashboardTitle => 'বুকস কনসোল';

  @override
  String get dashboardTotalIncome => 'মোট আয়';

  @override
  String get dashboardTotalExpense => 'মোট ব্যয়';

  @override
  String get dashboardNetBalance => 'নিট ব্যালেন্স';

  @override
  String get purchasesTitle => 'ক্রয় ও লয়ালটি পয়েন্ট';

  @override
  String get purchasesNoRecords =>
      'এই অ্যাকাউন্টের জন্য কোনো ক্রয় পাওয়া যায়নি।';

  @override
  String get peopleTitle => 'পিপল নেটওয়ার্ক';

  @override
  String get notificationsTitle => 'বিজ্ঞপ্তি';

  @override
  String get notificationsEmpty => 'কোনো নতুন বিজ্ঞপ্তি নেই।';

  @override
  String get authSignIn => 'সাইন ইন';

  @override
  String get authSignUp => 'সাইন আপ';

  @override
  String get commonLoading => 'লোড হচ্ছে…';

  @override
  String get commonSearchHint => 'খুঁজুন…';

  @override
  String get falcDownloadDocument => 'নথি ডাউনলোড করুন';

  @override
  String itemCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি আইটেম',
      one: '1টি আইটেম',
      zero: 'কোনো আইটেম নেই',
    );
    return '$_temp0';
  }

  @override
  String get incomeSubtitle => 'আপনার আয়ের উৎসগুলি ট্র্যাক এবং পরিচালনা করুন';

  @override
  String get incomeTabFixed => 'নির্দিষ্ট আয়';

  @override
  String get incomeTabAdditional => 'অতিরিক্ত আয়';

  @override
  String get incomeMobileTabAll => 'সব';

  @override
  String get incomeMobileTabFixed => 'নির্দিষ্ট';

  @override
  String get incomeMobileTabAdditional => 'অতিরিক্ত';

  @override
  String get incomeAdd => 'আয় যোগ করুন';

  @override
  String get incomeAddFixed => 'নির্দিষ্ট আয় যোগ করুন';

  @override
  String get incomeAddAdditional => 'অতিরিক্ত আয় যোগ করুন';

  @override
  String get incomeEdit => 'আয় সম্পাদনা করুন';

  @override
  String get incomeEditFixed => 'নির্দিষ্ট আয় সম্পাদনা করুন';

  @override
  String get incomeEditAdditional => 'অতিরিক্ত আয় সম্পাদনা করুন';

  @override
  String get incomeAddedSuccess => 'আয় যোগ করা হয়েছে।';

  @override
  String get incomeUpdatedSuccess => 'আয় আপডেট করা হয়েছে।';

  @override
  String incomeDeletedSuccess(String source) {
    return '$source মুছে ফেলা হয়েছে।';
  }

  @override
  String get incomeDeleteDialogTitle => 'আয়ের এন্ট্রি মুছুন';

  @override
  String incomeDeleteConfirm(String source, String amount) {
    return 'আপনি কি নিশ্চিত যে \"$source\" (₹$amount) মুছে ফেলতে চান?';
  }

  @override
  String get incomeDeleteError => 'আয়ের এন্ট্রি মুছে ফেলা যায়নি।';

  @override
  String get incomeSaveError =>
      'আয়ের এন্ট্রি সংরক্ষণ করা যায়নি। অনুগ্রহ করে আবার চেষ্টা করুন।';

  @override
  String get incomeSelectAccountTitle => 'একটি অ্যাকাউন্ট নির্বাচন করুন';

  @override
  String get incomeSelectAccountBody =>
      'আয়ের এন্ট্রি দেখতে এবং পরিচালনা করতে সাইন ইন করুন এবং একটি সক্রিয় অ্যাকাউন্ট নির্বাচন করুন।';

  @override
  String get incomeSearchHint => 'আয়ের উৎস খুঁজুন...';

  @override
  String get incomeFilter => 'ফিল্টার';

  @override
  String get incomeFilterTitle => 'আয় ফিল্টার করুন';

  @override
  String get incomeReset => 'রিসেট';

  @override
  String get incomeCategoryLabel => 'বিভাগ';

  @override
  String get incomeDateRangeLabel => 'তারিখের সীমা';

  @override
  String get incomeAllAccounts => 'সব অ্যাকাউন্ট';

  @override
  String get incomeRecurringRevenue => 'পুনরাবৃত্ত আয়';

  @override
  String get incomeRecurringShort => 'পুনরাবৃত্ত';

  @override
  String get incomeMonthlyStable => 'মাসিক স্থায়ী আয়';

  @override
  String get incomeActiveSources => 'সক্রিয় উৎস';

  @override
  String get incomeSourcesShort => 'উৎস';

  @override
  String incomeActiveCountLabel(int count) {
    return '$countটি সক্রিয়';
  }

  @override
  String incomeRecordedEntries(int count) {
    return '$countটি নথিভুক্ত এন্ট্রি';
  }

  @override
  String incomeAcrossCategories(int count) {
    return '$countটি বিভাগে';
  }

  @override
  String get incomeLoadingServer => 'সার্ভার থেকে লোড হচ্ছে...';

  @override
  String get incomeEmpty => 'কোনো আয়ের এন্ট্রি পাওয়া যায়নি।';

  @override
  String get incomeEmptyForAccount =>
      'এই অ্যাকাউন্টের জন্য কোনো আয়ের এন্ট্রি পাওয়া যায়নি।';

  @override
  String get incomeColName => 'নাম';

  @override
  String get incomeColDescription => 'বিবরণ';

  @override
  String get incomeColDate => 'তারিখ';

  @override
  String get incomeColSchedule => 'সময়সূচী';

  @override
  String get incomeColTime => 'সময়';

  @override
  String get incomeColAmount => 'পরিমাণ';

  @override
  String get incomeColActions => 'কার্যক্রম';

  @override
  String get incomeFieldAmount => 'পরিমাণ';

  @override
  String get incomeFieldAmountRequired => 'পরিমাণ (₹) *';

  @override
  String get incomeFieldDate => 'তারিখ';

  @override
  String get incomeFieldDateRequired => 'তারিখ *';

  @override
  String get incomeFieldTime => 'সময়';

  @override
  String get incomeFieldSchedule => 'সময়সূচী';

  @override
  String get incomeFieldPaymentMode => 'পেমেন্ট পদ্ধতি';

  @override
  String get incomeFieldNotes => 'নোট';

  @override
  String get incomeFieldSourceRequired => 'উৎসের নাম *';

  @override
  String get incomeHintSource => 'যেমন ক্লায়েন্ট পেমেন্ট, বিক্রয়, বেতন';

  @override
  String get incomeHintFixedSource => 'যেমন মাসিক বেতন, বোনাস';

  @override
  String get incomeFieldDescription => 'বিবরণ';

  @override
  String get incomeHintDescription => 'ঐচ্ছিক বিবরণ...';

  @override
  String get incomeFieldNotesOptional => 'নোট / রেফারেন্স (ঐচ্ছিক)';

  @override
  String get incomeHintNotes => 'যেমন লেনদেন আইডি, রসিদ #, বা মন্তব্য';

  @override
  String get incomeFieldAccountRequired => 'অ্যাকাউন্ট *';

  @override
  String get incomeSelectAccountHint => 'একটি অ্যাকাউন্ট নির্বাচন করুন';

  @override
  String get incomeAssociatedWallet => 'সংশ্লিষ্ট ওয়ালেট';

  @override
  String get incomeNoWallet => 'কোনো ওয়ালেট নেই';

  @override
  String get incomeValidationSourceRequired => 'উৎসের নাম প্রয়োজন';

  @override
  String get incomeValidationIncomeSourceRequired => 'আয়ের উৎস প্রয়োজন';

  @override
  String get incomeValidationAmountInvalid => 'সঠিক পরিমাণ লিখুন';

  @override
  String get incomeActionView => 'দেখুন';

  @override
  String get incomeActionSave => 'সংরক্ষণ করুন';

  @override
  String get incomeActionSaveIncome => 'আয় সংরক্ষণ করুন';

  @override
  String get incomeScheduleMonthly => 'মাসিক';

  @override
  String get incomeScheduleWeekly => 'সাপ্তাহিক';

  @override
  String get incomeScheduleQuarterly => 'ত্রৈমাসিক';

  @override
  String get incomeScheduleYearly => 'বার্ষিক';

  @override
  String get incomeScheduleDaily => 'দৈনিক';

  @override
  String get incomeScheduleOneTime => 'এককালীন';

  @override
  String get incomeDateAll => 'সব তারিখ';

  @override
  String get incomeDateToday => 'আজ';

  @override
  String get incomeDateThisWeek => 'এই সপ্তাহ';

  @override
  String get incomeDateThisMonth => 'এই মাস';

  @override
  String get incomeDateLastMonth => 'গত মাস';

  @override
  String get incomeDateThisYear => 'এই বছর';

  @override
  String get incomeCatAll => 'সব বিভাগ';

  @override
  String get incomeCatSalesRevenue => 'বিক্রয় ও আয়';

  @override
  String get incomeCatClientRetainer => 'ক্লায়েন্ট রিটেইনার';

  @override
  String get incomeCatBusiness => 'ব্যবসা';

  @override
  String get incomeCatFreelance => 'ফ্রিল্যান্স';

  @override
  String get incomeCatInvestmentReturn => 'বিনিয়োগ রিটার্ন';

  @override
  String get incomeCatInvestment => 'বিনিয়োগ';

  @override
  String get incomeCatConsulting => 'পরামর্শ';

  @override
  String get incomeCatSalary => 'বেতন';

  @override
  String get incomeCatRentIncome => 'ভাড়া আয়';

  @override
  String get incomeCatDividends => 'লভ্যাংশ';

  @override
  String get incomeCatGift => 'উপহার';

  @override
  String get incomeCatBonus => 'বোনাস';

  @override
  String get incomeCatOtherIncome => 'অন্যান্য আয়';

  @override
  String get incomeCatOther => 'অন্যান্য';

  @override
  String get incomePayUpi => 'ইউপিআই (UPI)';

  @override
  String get incomePayBankTransfer => 'ব্যাংক ট্রান্সফার';

  @override
  String get incomePayCash => 'নগদ';

  @override
  String get incomePayCard => 'কার্ড';

  @override
  String get incomePayCheque => 'চেক';

  @override
  String get incomePayNetBanking => 'নেট ব্যাংকিং';

  @override
  String get expenseTitle => 'খরচ';

  @override
  String get expenseSubtitle =>
      'আপনার খরচের অভ্যাস পর্যবেক্ষণ ও নিয়ন্ত্রণ করুন';

  @override
  String get expenseTotalSpend => 'মোট খরচ';

  @override
  String get expenseUpdatedLive => 'লাইভ আপডেট';

  @override
  String get expenseDailyAverage => 'দৈনিক গড়';

  @override
  String get expenseDailyAvgShort => 'দৈনিক গড়';

  @override
  String get expensePerDayAnalysis => 'প্রতিদিনের বিশ্লেষণ';

  @override
  String get expenseTotalTransactions => 'মোট লেনদেন';

  @override
  String get expenseRecordsLabel => 'রেকর্ড';

  @override
  String expenseAcrossCategories(int count) {
    return '$countটি বিভাগে';
  }

  @override
  String get expenseSearchHint => 'খরচ খুঁজুন...';

  @override
  String get expenseFilterTitle => 'খরচ ফিল্টার করুন';

  @override
  String get expenseTabExpenses => 'খরচ';

  @override
  String get expenseTabFixed => 'নির্ধারিত খরচ';

  @override
  String get expenseTabAdditional => 'অতিরিক্ত খরচ';

  @override
  String get expenseTabSpendWise => 'SpendWise';

  @override
  String get expenseNoExpensesFound => 'কোনো খরচ পাওয়া যায়নি।';

  @override
  String get expenseNoRecordsCreate =>
      'কোনো রেকর্ড পাওয়া যায়নি। তৈরি করতে উপরের যোগ বোতামে ক্লিক করুন।';

  @override
  String get expenseDeleteConfirmTitle => 'খরচ মুছবেন?';

  @override
  String expenseDeleteConfirmMessage(String title, String amount) {
    return 'আপনি কি নিশ্চিত যে \"$title\" ($amount) মুছতে চান?';
  }

  @override
  String get expenseDeletedSuccess => 'খরচ মুছে ফেলা হয়েছে।';

  @override
  String get expenseDeleteError => 'খরচ মুছে ফেলা যায়নি।';

  @override
  String get expenseLoadError => 'খরচ লোড করা যায়নি।';

  @override
  String expenseIncompleteWarning(int count) {
    return '$countটি খরচের রেকর্ডে বিবরণ অসম্পূর্ণ। অসম্পূর্ণ পরিমাণ মোট হিসাবে অন্তর্ভুক্ত নয়।';
  }

  @override
  String get expenseCatOfficeRent => 'অফিস ভাড়া';

  @override
  String get expenseCatUtilities => 'ইউটিলিটি';

  @override
  String get expenseCatUtilitiesBills => 'ইউটিলিটি ও বিল';

  @override
  String get expenseCatHardwareSupplies => 'হার্ডওয়্যার সামগ্রী';

  @override
  String get expenseCatSuppliesHardware => 'সামগ্রী ও হার্ডওয়্যার';

  @override
  String get expenseCatStaffPayroll => 'কর্মী ও বেতন';

  @override
  String get expenseCatTravel => 'ভ্রমণ';

  @override
  String get expenseCatTravelFuel => 'ভ্রমণ ও জ্বালানি';

  @override
  String get expenseCatSoftwareTools => 'সফটওয়্যার ও টুলস';

  @override
  String get expenseCatFoodTea => 'খাবার ও চা';

  @override
  String get expenseCatFoodRefreshments => 'খাবার ও জলযোগ';

  @override
  String get expenseCatOther => 'অন্যান্য খরচ';

  @override
  String get expenseCatGeneral => 'সাধারণ';

  @override
  String get expenseDateLast7Days => 'গত ৭ দিন';

  @override
  String get expenseDateThisQuarter => 'এই প্রান্তিক';

  @override
  String get expenseTypeFixed => 'নির্ধারিত';

  @override
  String get expenseTypeAdditional => 'অতিরিক্ত';

  @override
  String get expenseTooltipEdit => 'খরচ সম্পাদনা করুন';

  @override
  String get expenseTooltipDelete => 'খরচ মুছুন';

  @override
  String get expenseSourceNameLabel => 'উৎসের নাম';

  @override
  String get expenseAddFixedTitle => 'নির্ধারিত খরচ যোগ করুন';

  @override
  String get expenseEditFixedTitle => 'নির্ধারিত খরচ সম্পাদনা করুন';

  @override
  String get expenseAddAdditionalTitle => 'অতিরিক্ত খরচ যোগ করুন';

  @override
  String get expenseEditAdditionalTitle => 'অতিরিক্ত খরচ সম্পাদনা করুন';

  @override
  String get expenseAddFixedButton => 'নির্ধারিত খরচ যোগ করুন';

  @override
  String get expenseAddAdditionalButton => 'অতিরিক্ত খরচ যোগ করুন';

  @override
  String get expenseAddSpendWiseButton => 'SpendWise পণ্য যোগ করুন';

  @override
  String get expenseFieldNameRequired => 'খরচের নাম *';

  @override
  String get expenseHintFixedName => 'যেমন অফিস ভাড়া';

  @override
  String get expenseHintAdditionalName => 'যেমন জরুরি ল্যাপটপ মেরামত';

  @override
  String get expenseSyncError =>
      'স্থানীয়ভাবে সংরক্ষিত; সার্ভারে সিঙ্ক করা যায়নি।';

  @override
  String get expenseSpendWiseSubtitle =>
      'মালিকানাধীন পণ্য, ওয়ারেন্টি এবং রক্ষণাবেক্ষণ বা পরিচালন খরচ ট্র্যাক করুন।';

  @override
  String get expenseSpendWiseTotalProducts => 'মোট পণ্য';

  @override
  String get expenseSpendWiseTotalPurchase => 'মোট ক্রয় মূল্য';

  @override
  String get expenseSpendWiseTotalAdditional => 'মোট অতিরিক্ত খরচ';

  @override
  String get expenseSpendWiseEmpty =>
      'এখনো কোনো SpendWise পণ্য নেই। যোগ করতে উপরে + SpendWise পণ্য যোগ করুন-এ ক্লিক করুন।';

  @override
  String expenseSpendWiseRowSummary(String purchase, String additional) {
    return 'ক্রয়: $purchase • অতিরিক্ত: $additional';
  }

  @override
  String get expenseSpendWiseFieldName => 'পণ্যের নাম *';

  @override
  String get expenseSpendWiseFieldPurchase => 'ক্রয় মূল্য (₹) *';

  @override
  String get expenseSpendWiseFieldAdditional => 'অতিরিক্ত খরচ (₹)';

  @override
  String get expenseEditTitle => 'খরচ সম্পাদনা করুন';

  @override
  String get expenseAddedSuccess => 'খরচ যোগ করা হয়েছে।';

  @override
  String get expenseUpdatedSuccess => 'খরচ আপডেট করা হয়েছে।';

  @override
  String get expenseSaveError => 'খরচ সংরক্ষণ করা যায়নি।';

  @override
  String get expenseRecordedSuccess => 'খরচ নথিভুক্ত হয়েছে।';

  @override
  String get expenseSaveEntryButton => 'খরচের এন্ট্রি সংরক্ষণ করুন';

  @override
  String get expenseFieldSourceNameRequired => 'উৎসের নাম *';

  @override
  String get expenseFieldPaidToDesc => 'প্রদত্ত / বিবরণ';

  @override
  String get expenseTabMoneyOut => 'খরচ (টাকা প্রদান)';

  @override
  String get expenseAccountChangedReopen =>
      'সক্রিয় অ্যাকাউন্ট পরিবর্তিত হয়েছে। সম্পাদনা করতে খরচ পুনরায় খুলুন।';

  @override
  String get expenseValidationEnterDesc => 'অনুগ্রহ করে একটি বিবরণ লিখুন';

  @override
  String get expenseValidationEnterAmount =>
      'অনুগ্রহ করে একটি বৈধ পরিমাণ লিখুন';

  @override
  String get expenseValidationSelectCategory =>
      'অনুগ্রহ করে একটি বিভাগ নির্বাচন করুন';

  @override
  String get expenseNotesRefLabel => 'নোট / রেফারেন্স (ঐচ্ছিক)';

  @override
  String get expenseNotesRefHint => 'যেমন লেনদেন আইডি, রসিদ #, বা মন্তব্য';

  @override
  String get expenseCloseDialogTooltip => 'ডায়ালগ বন্ধ করুন';

  @override
  String get expenseCatFood => 'খাবার';

  @override
  String get expenseCatShopping => 'কেনাকাটা';

  @override
  String get expenseCatRent => 'ভাড়া';

  @override
  String get expenseCatEducation => 'শিক্ষা';

  @override
  String get expenseCatMedical => 'চিকিৎসা';

  @override
  String get expenseCatEntertainment => 'বিনোদন';

  @override
  String get expenseCatFuel => 'জ্বালানি';

  @override
  String get expenseCatBills => 'বিল';

  @override
  String get expenseHintHouseRent => 'যেমন বাড়ি ভাড়া, ইন্টারনেট বিল';

  @override
  String get purchaseSubtitle =>
      'এক জায়গায় আপনার ক্রস-স্টোর ক্রয় বিল, স্টোর-ভিত্তিক লয়ালটি ব্যালেন্স এবং ওয়ারেন্টি পণ্য ট্র্যাক করুন।';

  @override
  String get purchaseSyncData => 'ডেটা সিঙ্ক করুন';

  @override
  String get purchaseSyncing => 'সিঙ্ক হচ্ছে...';

  @override
  String get purchaseLinkStore => 'স্টোর লিঙ্ক করুন';

  @override
  String get purchaseLinkAStore => 'একটি স্টোর লিঙ্ক করুন';

  @override
  String get purchaseSelectAccountBody =>
      'ক্রয় এবং লয়ালটি বিবরণ দেখতে সাইন ইন করুন এবং একটি সক্রিয় অ্যাকাউন্ট নির্বাচন করুন।';

  @override
  String purchaseIntegrationAccepted(String name) {
    return 'ইন্টিগ্রেশন \"$name\" গৃহীত হয়েছে।';
  }

  @override
  String purchaseIntegrationUpdated(String name) {
    return 'ইন্টিগ্রেশন \"$name\" আপডেট হয়েছে।';
  }

  @override
  String get purchaseIntegrationUpdateError =>
      'ইন্টিগ্রেশন আপডেট করতে ব্যর্থ হয়েছে।';

  @override
  String get purchaseActiveStoreIntegrations => 'সক্রিয় স্টোর ইন্টিগ্রেশন';

  @override
  String purchaseActiveStoresCount(int count) {
    return '$countটি সক্রিয় স্টোর';
  }

  @override
  String get purchaseNoStoresLinked =>
      'এখনো কোনো স্টোর লিঙ্ক করা হয়নি। সংযোগ করতে স্টোর লিঙ্ক করুন-এ ট্যাপ করুন।';

  @override
  String get purchaseAccept => 'গ্রহণ করুন';

  @override
  String get purchaseReject => 'প্রত্যাখ্যান করুন';

  @override
  String get purchaseStatusAccepted => 'গৃহীত';

  @override
  String get purchaseStatusRejected => 'প্রত্যাখ্যাত';

  @override
  String get purchaseStatusPending => 'অপেক্ষমান';

  @override
  String get purchaseStatusPaid => 'পরিশোধিত';

  @override
  String get purchaseLoyaltyPoints => 'লয়ালটি পয়েন্ট';

  @override
  String get purchaseAvailableBalanceUpper => 'উপলব্ধ ব্যালেন্স';

  @override
  String get purchaseLifetimeEarnedUpper => 'সর্বমোট অর্জিত';

  @override
  String get purchaseTotalRedeemedUpper => 'মোট রিডিম করা হয়েছে';

  @override
  String purchasePointsValue(String points) {
    return '$points পয়েন্ট';
  }

  @override
  String get purchaseTabStoreBalances => 'স্টোর পয়েন্ট ও ব্যালেন্স';

  @override
  String get purchaseTabPointLedger => 'পয়েন্ট ইতিহাস খাতা';

  @override
  String get purchaseTabInvoices => 'ক্রয় চালান';

  @override
  String get purchaseTabWarranty => 'ওয়ারেন্টি পণ্য';

  @override
  String get purchasePointsAcrossStores => 'স্টোর জুড়ে অর্জিত পয়েন্ট';

  @override
  String get purchasePointsAcrossStoresDesc =>
      'প্রতিটি CLIKS Business স্টোরে আপনি কত লয়ালটি পয়েন্ট সংগ্রহ করেছেন এবং তার মূল্য দেখুন।';

  @override
  String get purchaseNoStoreLoyaltyPoints =>
      'কোনো স্টোর লয়ালটি পয়েন্ট পাওয়া যায়নি';

  @override
  String get purchaseNoStoreLoyaltyPointsDesc =>
      'বিলিংয়ের জন্য CLIKS Business ব্যবহার করে এমন যেকোনো স্টোর থেকে আপনি যখন কেনাকাটা করবেন, তখন সেই দোকানের লয়ালটি পয়েন্ট এখানে স্বয়ংক্রিয়ভাবে দেখা যাবে।';

  @override
  String purchaseMerchantIdLabel(String id) {
    return 'মার্চেন্ট আইডি: $id';
  }

  @override
  String purchaseViewStoreBills(int count) {
    return 'স্টোর বিল দেখুন ($count)';
  }

  @override
  String get purchaseSummaryTitle => 'লয়ালটি পয়েন্ট ও ক্রয় সারাংশ';

  @override
  String get purchaseAvailablePoints => 'উপলব্ধ পয়েন্ট';

  @override
  String get purchaseLifetimeEarned => 'সর্বমোট অর্জিত';

  @override
  String get purchaseTotalRedeemed => 'মোট রিডিম করা হয়েছে';

  @override
  String get purchaseLoading => 'লোড হচ্ছে...';

  @override
  String get purchaseUnavailable => 'উপলব্ধ নয়';

  @override
  String get purchaseColMerchant => 'মার্চেন্ট';

  @override
  String get purchaseColPointsEarned => 'অর্জিত পয়েন্ট';

  @override
  String get purchaseColInvoiceRef => 'চালান রেফারেন্স';

  @override
  String purchaseAllStoreInvoices(int count) {
    return 'সকল স্টোর চালান ($count)';
  }

  @override
  String purchaseStoreInvoices(String store, int count) {
    return '$store চালান ($count)';
  }

  @override
  String get purchaseInvoicesSubtitle =>
      'সার্ভার থেকে প্রাপ্ত ডিজিটাল ক্রয় বিল দেখানো হচ্ছে';

  @override
  String purchaseAccountLabel(String id) {
    return 'অ্যাকাউন্ট #$id';
  }

  @override
  String get purchaseSearchInvoiceHint => 'চালান # খুঁজুন...';

  @override
  String get purchaseFilterByShop => 'দোকান অনুযায়ী ফিল্টার করুন';

  @override
  String get purchaseGstTaxUpper => 'জিএসটি কর';

  @override
  String get purchaseViewItems => 'আইটেম দেখুন >';

  @override
  String get purchaseWarrantyUnavailableTitle =>
      'ওয়ারেন্টি ট্র্যাকিং উপলব্ধ নয়';

  @override
  String get purchaseWarrantyUnavailableDesc =>
      'বর্তমান Books Purchases API চুক্তিতে কোনো ওয়ারেন্টি ট্র্যাকিং এন্ডপয়েন্ট নির্ধারিত নেই।';

  @override
  String get purchaseSelectStoreTitle => 'সংযুক্ত স্টোর নির্বাচন করুন';

  @override
  String get purchaseSelectStoreSubtitle =>
      'একটি নির্দিষ্ট স্টোরের জন্য চালান এবং লয়ালটি পয়েন্ট ফিল্টার করুন';

  @override
  String get purchaseAllStoresCombined => 'সকল স্টোর (সম্মিলিত)';

  @override
  String get purchaseAllStoresCombinedDesc =>
      'সকল মার্চেন্টের ক্রয় বিল এবং পয়েন্ট দেখান';

  @override
  String get purchaseNoMerchantsAvailable => 'কোনো মার্চেন্ট উপলব্ধ নেই।';

  @override
  String get purchaseSelectArrow => 'নির্বাচন করুন →';

  @override
  String purchaseInvoiceNumber(String id) {
    return 'চালান #$id';
  }

  @override
  String get purchaseUnableLoadInvoice => 'চালানের বিবরণ লোড করা যায়নি।';

  @override
  String get purchaseNoLineItems =>
      'এই চালানের জন্য কোনো আইটেম বিবরণ উপলব্ধ নেই।';

  @override
  String purchaseQtyRate(String qty, String price) {
    return 'পরিমাণ: $qty × ₹$price';
  }

  @override
  String get purchaseGrandTotal => 'সর্বমোট';

  @override
  String get purchaseRulesTitle => 'লয়ালটি পয়েন্টের নিয়ম ও ক্যালকুলেটর';

  @override
  String get purchaseRulesSubtitle =>
      'CLIKS Business-এ স্টোর সেটিংস দ্বারা নিয়ন্ত্রিত';

  @override
  String get purchaseRulesEarningTitle => '১. অর্জনের অনুপাত';

  @override
  String get purchaseRulesEarningDesc =>
      'CLIKS Business-এ কনফিগার করা স্টোর অর্জনের হার।';

  @override
  String get purchaseRulesRedemptionTitle => '২. রিডেম্পশন অনুপাত';

  @override
  String get purchaseRulesRedemptionDesc =>
      'চেকআউটে পয়েন্ট নগদ ছাড়ে রূপান্তরিত হয়।';

  @override
  String get purchaseRulesCalcLabel => 'ক্রয় মূল্যের জন্য গণনা করুন (₹):';

  @override
  String get purchaseRulesPointsEarned => 'অর্জিত পয়েন্ট:';

  @override
  String get purchaseRulesRedemptionValue => 'রিডেম্পশন নগদ মূল্য:';

  @override
  String get acctTitle => 'অর্থায়ন';

  @override
  String get acctSubtitle =>
      'এক জায়গায় আপনার আয়, স্থির খরচ এবং দৈনন্দিন ব্যয় ট্র্যাক করুন।';

  @override
  String get acctSelectAccountBody =>
      'অর্থায়ন দেখতে একটি অ্যাকাউন্ট নির্বাচন করুন।';

  @override
  String get acctRequestFailed =>
      'অনুরোধ ব্যর্থ হয়েছে। অনুগ্রহ করে আবার চেষ্টা করুন।';

  @override
  String get acctTotalIncomeUpper => 'মোট আয়';

  @override
  String get acctTotalExpensesUpper => 'মোট ব্যয়';

  @override
  String get acctMonthlySavingsUpper => 'মাসিক সঞ্চয়';

  @override
  String get acctNetWorthUpper => 'নিট সম্পদ';

  @override
  String get acctTaxDeductions => 'কর ও ছাড়';

  @override
  String get acctEstimatedTaxDueUpper => 'আনুমানিক বকেয়া কর';

  @override
  String get acctTotalTaxPaid => 'মোট প্রদত্ত কর';

  @override
  String get acctAllTimePL => 'সর্বমোট লাভ/ক্ষতি';

  @override
  String get acctMobileTabOverview => 'সারসংক্ষেপ';

  @override
  String get acctMobileTabBudgetGoals => 'বাজেট ও লক্ষ্য';

  @override
  String get acctMobileTabLoansDebt => 'ঋণ ও দেনা';

  @override
  String get acctMobileTabBillsTaxes => 'বিল ও কর';

  @override
  String get acctBudgetPlanner => 'বাজেট পরিকল্পক';

  @override
  String get acctMonthlyBudgetLimitUpper => 'মাসিক বাজেট সীমা';

  @override
  String get acctSetMonthlyBudgetLimit => 'মাসিক বাজেট সীমা নির্ধারণ করুন';

  @override
  String get acctMonthlyLimitLabel => 'মাসিক সীমা';

  @override
  String get acctInvalidBudgetError => 'একটি বৈধ মাসিক বাজেট পরিমাণ লিখুন।';

  @override
  String get acctMonthlyBudgetUpdated => 'মাসিক বাজেট আপডেট হয়েছে।';

  @override
  String get acctEditLimit => 'সীমা সম্পাদনা করুন';

  @override
  String get acctExpensesUpper => 'ব্যয়';

  @override
  String get acctRemainingUpper => 'অবশিষ্ট';

  @override
  String get acctUsage => 'ব্যবহার';

  @override
  String get acctFinanceSettings => 'অর্থায়ন সেটিংস';

  @override
  String get acctCurrency => 'মুদ্রা';

  @override
  String get acctFiscalYearStart => 'অর্থবছর শুরু';

  @override
  String get acctMonthJan01 => 'জানুয়ারি (01)';

  @override
  String get acctMonthApr04 => 'এপ্রিল (04)';

  @override
  String get acctMonthJul07 => 'জুলাই (07)';

  @override
  String get acctFinanceSettingsUpdated => 'অর্থায়ন সেটিংস আপডেট হয়েছে।';

  @override
  String get acctSegregationGoals => 'বিভাজন লক্ষ্য';

  @override
  String get acctGoalsSubtitle =>
      'আপনার আর্থিক লক্ষ্য এবং সামগ্রিক সঞ্চয় অগ্রগতি ট্র্যাক করুন।';

  @override
  String get acctAddGoal => 'লক্ষ্য যোগ করুন';

  @override
  String get acctAddSegregationGoal => 'বিভাজন লক্ষ্য যোগ করুন';

  @override
  String get acctGoalNameRequired => 'লক্ষ্যের নাম *';

  @override
  String get acctHintGoalName => 'যেমন জরুরি তহবিল';

  @override
  String get acctTargetAmountRequired => 'লক্ষ্য পরিমাণ (₹) *';

  @override
  String get acctInvalidGoalError => 'একটি বৈধ লক্ষ্যের নাম এবং পরিমাণ লিখুন।';

  @override
  String acctGoalCreated(String name) {
    return 'লক্ষ্য \"$name\" তৈরি হয়েছে।';
  }

  @override
  String get acctGoalsCreated => 'তৈরি করা লক্ষ্য';

  @override
  String get acctTotalGoalValue => 'মোট লক্ষ্য মূল্য';

  @override
  String get acctTotalAmountSaved => 'মোট সঞ্চিত পরিমাণ';

  @override
  String get acctRemainingAmount => 'অবশিষ্ট পরিমাণ';

  @override
  String get acctMonthlyContributionRequired => 'প্রয়োজনীয় মাসিক অবদান';

  @override
  String get acctOverallProgressPct => 'সামগ্রিক অগ্রগতি (%)';

  @override
  String get acctNoGoalsMobile =>
      'এখনো কোনো লক্ষ্য নেই। তৈরি করতে + লক্ষ্য যোগ করুন-এ ট্যাপ করুন।';

  @override
  String acctRemainingPrefix(String amount) {
    return 'অবশিষ্ট: $amount';
  }

  @override
  String get acctInvestmentPortfolio => 'বিনিয়োগ পোর্টফোলিও';

  @override
  String get acctInvestmentPortfolioUpper => 'বিনিয়োগ পোর্টফোলিও';

  @override
  String get acctAddInvestment => 'বিনিয়োগ যোগ করুন';

  @override
  String get acctAddAssetToPortfolio => 'পোর্টফোলিওতে সম্পদ যোগ করুন';

  @override
  String get acctAssetNameRequired => 'সম্পদের নাম *';

  @override
  String get acctHintAssetName => 'যেমন নিফটি ৫০ সূচক';

  @override
  String get acctAssetTypeUpper => 'সম্পদের ধরন';

  @override
  String get acctAssetMutualFund => 'মিউচুয়াল ফান্ড';

  @override
  String get acctAssetStocks => 'শেয়ার';

  @override
  String get acctAssetEtf => 'ইটিএফ';

  @override
  String get acctAssetBonds => 'বন্ড';

  @override
  String get acctAssetGold => 'সোনা';

  @override
  String get acctAssetRealEstate => 'রিয়েল এস্টেট';

  @override
  String get acctAmountInvestedRequired => 'বিনিয়োগকৃত পরিমাণ (₹) *';

  @override
  String get acctCurrentValueLabel => 'বর্তমান মূল্য (₹)';

  @override
  String get acctPurchaseDateUpper => 'ক্রয়ের তারিখ';

  @override
  String get acctNotesOptionalUpper => 'নোট (ঐচ্ছিক)';

  @override
  String get acctHintLongTermSip => 'যেমন দীর্ঘমেয়াদী এসআইপি';

  @override
  String get acctInvalidAssetError => 'সম্পদের নাম এবং বৈধ পরিমাণ লিখুন।';

  @override
  String get acctConfirmAssetAddition => 'সম্পদ যোগ নিশ্চিত করুন';

  @override
  String get acctMarketValue => 'বাজার মূল্য';

  @override
  String get acctMarketValueUpper => 'বাজার মূল্য';

  @override
  String get acctCostBasis => 'ক্রয় মূল্য';

  @override
  String get acctCostBasisUpper => 'ক্রয় মূল্য';

  @override
  String get acctTotalPrincipalInvested => 'মোট মূল বিনিয়োগ';

  @override
  String get acctEmptyPortfolio =>
      'আপনার পোর্টফোলিও খালি। আপনার প্রথম সম্পদ যোগ করুন!';

  @override
  String get acctNoHoldingsMobile =>
      'এখনো কোনো হোল্ডিং নেই। ট্র্যাক করতে + বিনিয়োগ যোগ করুন-এ ট্যাপ করুন।';

  @override
  String get acctInvestmentRemoved => 'বিনিয়োগ সরানো হয়েছে।';

  @override
  String get acctSalaryPensionRecords => 'বেতন ও পেনশন রেকর্ড';

  @override
  String get acctAddSalary => 'বেতন যোগ করুন';

  @override
  String get acctAddSalaryRecord => 'বেতন রেকর্ড যোগ করুন';

  @override
  String get acctEmployerRequired => 'নিয়োগকর্তা *';

  @override
  String get acctHintEmployer => 'যেমন টেক কর্প';

  @override
  String get acctInvalidSalaryError => 'নিয়োগকর্তা এবং বৈধ পরিমাণ লিখুন।';

  @override
  String get acctSalarySaved => 'বেতন রেকর্ড সংরক্ষিত হয়েছে।';

  @override
  String get acctSaveSalary => 'বেতন সংরক্ষণ করুন';

  @override
  String get acctSalary => 'বেতন';

  @override
  String get acctRecordPension => 'পেনশন নথিভুক্ত করুন';

  @override
  String get acctRecordPensionContribution => 'পেনশন অবদান নথিভুক্ত করুন';

  @override
  String get acctFundNameRequired => 'তহবিলের নাম *';

  @override
  String get acctHintFundName => 'যেমন এনপিএস';

  @override
  String get acctInvalidPensionError => 'তহবিলের নাম এবং বৈধ পরিমাণ লিখুন।';

  @override
  String get acctPensionSaved => 'পেনশন অবদান সংরক্ষিত হয়েছে।';

  @override
  String get acctSavePension => 'পেনশন সংরক্ষণ করুন';

  @override
  String get acctPension => 'পেনশন';

  @override
  String get acctNoSalaryPension => 'কোনো বেতন বা পেনশন রেকর্ড পাওয়া যায়নি।';

  @override
  String get acctPropertyRentRecords => 'সম্পত্তি ও ভাড়া রেকর্ড';

  @override
  String get acctAddProperty => 'সম্পত্তি যোগ করুন';

  @override
  String get acctPropertyNameRequired => 'সম্পত্তির নাম *';

  @override
  String get acctHintPropertyName => 'যেমন 2BHK ফ্ল্যাট';

  @override
  String get acctTypeLabel => 'ধরন';

  @override
  String get acctPropResidential => 'আবাসিক';

  @override
  String get acctPropCommercial => 'বাণিজ্যিক';

  @override
  String get acctPropLand => 'জমি';

  @override
  String get acctPropertyValueRequired => 'সম্পত্তির মূল্য (₹) *';

  @override
  String get acctMonthlyRentRequired => 'মাসিক ভাড়া (₹) *';

  @override
  String get acctInvalidPropertyError => 'সম্পত্তির নাম এবং মূল্য লিখুন।';

  @override
  String get acctPropertyApiUnavailable => 'সম্পত্তি API বর্তমানে অনুপলব্ধ।';

  @override
  String get acctSaveProperty => 'সম্পত্তি সংরক্ষণ করুন';

  @override
  String get acctProperty => 'সম্পত্তি';

  @override
  String get acctNoPropertyRecords => 'কোনো সম্পত্তি রেকর্ড পাওয়া যায়নি।';

  @override
  String get acctRecordRent => 'ভাড়া নথিভুক্ত করুন';

  @override
  String get acctRentReceived => 'প্রাপ্ত';

  @override
  String get acctRentPaid => 'প্রদত্ত';

  @override
  String get acctInvalidAmountError => 'একটি বৈধ পরিমাণ লিখুন।';

  @override
  String get acctRentRecorded => 'ভাড়া নথিভুক্ত হয়েছে।';

  @override
  String get acctSaveRent => 'ভাড়া সংরক্ষণ করুন';

  @override
  String get acctLoanMap => 'ঋণ মানচিত্র';

  @override
  String get acctLoanMapDebt => 'ঋণ মানচিত্র ও দেনা';

  @override
  String get acctLoanMapSubtitle =>
      'একাধিক ঋণ পরিচালনা করুন, বকেয়া ব্যালেন্স ট্র্যাক করুন এবং দ্রুত ঋণ পরিশোধের পরিকল্পনা করুন।';

  @override
  String get acctAddLoan => 'ঋণ যোগ করুন';

  @override
  String get acctSaveLoan => 'ঋণ সংরক্ষণ করুন';

  @override
  String get acctLoanNameUpper => 'ঋণের নাম';

  @override
  String get acctLoanTypeUpper => 'ঋণের ধরন';

  @override
  String get acctLoanPersonal => 'ব্যক্তিগত ঋণ';

  @override
  String get acctLoanHome => 'গৃহ ঋণ';

  @override
  String get acctLoanVehicle => 'যানবাহন ঋণ';

  @override
  String get acctLoanEducation => 'শিক্ষা ঋণ';

  @override
  String get acctLoanBusiness => 'ব্যবসায়িক ঋণ';

  @override
  String get acctLoanCreditCard => 'ক্রেডিট কার্ড';

  @override
  String get acctLenderNameUpper => 'ঋণদাতার নাম';

  @override
  String get acctOriginalLoanAmountUpper => 'মূল ঋণের পরিমাণ';

  @override
  String get acctOutstandingPrincipalUpper => 'বর্তমান বকেয়া আসল';

  @override
  String get acctAnnualInterestRateUpper => 'বার্ষিক সুদের হার (%)';

  @override
  String get acctMonthlyEmiUpper => 'মাসিক ইএমআই';

  @override
  String get acctRemainingTenureUpper => 'অবশিষ্ট মেয়াদ (মাস)';

  @override
  String get acctLoanStartDateUpper => 'ঋণ শুরুর তারিখ';

  @override
  String get acctNextEmiDueDateUpper => 'পরবর্তী ইএমআই তারিখ';

  @override
  String get acctEnableEmiReminders => 'ইএমআই অনুস্মারক সক্ষম করুন';

  @override
  String get acctRemindMe => 'আমাকে মনে করান';

  @override
  String acctDaysBefore(int days) {
    return '$days দিন আগে';
  }

  @override
  String get acctInvalidLoanError => 'ঋণের নাম এবং আসল লিখুন।';

  @override
  String acctLoanSaved(String name) {
    return 'ঋণ \"$name\" সংরক্ষিত হয়েছে।';
  }

  @override
  String get acctTotalOutstandingDebtUpper => 'মোট বকেয়া ঋণ';

  @override
  String get acctCurrentPrincipalDesc => 'বর্তমান আসল এবং নিষ্পত্তি চার্জ';

  @override
  String get acctTotalMonthlyEmiUpper => 'মোট মাসিক ইএমআই';

  @override
  String get acctActiveLoanMinPayments => 'সক্রিয় ঋণের ন্যূনতম কিস্তি';

  @override
  String get acctActiveLoansUpper => 'সক্রিয় ঋণ';

  @override
  String get acctLoansNotSettled => 'সম্পূর্ণ পরিশোধ না হওয়া ঋণ';

  @override
  String get acctEstimatedDebtFreeDateUpper => 'আনুমানিক ঋণমুক্তির তারিখ';

  @override
  String get acctEstimateBasedOnPlan => 'বর্তমান পরিকল্পনার ভিত্তিতে অনুমান';

  @override
  String get acctNotCalculated => 'গণনা করা হয়নি';

  @override
  String get acctYourLoans => 'আপনার ঋণসমূহ';

  @override
  String get acctRemoveLoanTooltip => 'ঋণ সরান';

  @override
  String get acctUpcomingEmiReminders => 'আসন্ন ইএমআই অনুস্মারক';

  @override
  String get acctNoUpcomingEmi => 'কোনো আসন্ন ইএমআই তারিখ উপলব্ধ নেই।';

  @override
  String get acctDebtPayoffPlanner => 'ঋণ পরিশোধ পরিকল্পক';

  @override
  String get acctDebtPayoffDisclaimer =>
      'প্রক্ষেপিত ফলাফল মাসিক হ্রাসমান ব্যালেন্স সুদের উপর ভিত্তি করে অনুমান।';

  @override
  String get acctAdditionalMonthlyRepaymentUpper => 'অতিরিক্ত মাসিক পরিশোধ';

  @override
  String get acctDebtSnowball => 'ডেট স্নোবল';

  @override
  String get acctDebtAvalanche => 'ডেট অ্যাভালাঞ্চ';

  @override
  String get acctSnowball => 'স্নোবল';

  @override
  String get acctAvalanche => 'অ্যাভালাঞ্চ';

  @override
  String get acctEstimatedRemainingInterestUpper => 'আনুমানিক অবশিষ্ট সুদ';

  @override
  String get acctEstimatedInterestSavingsUpper => 'আনুমানিক সুদ সাশ্রয়';

  @override
  String get acctEstimatedMonthsSavedUpper => 'আনুমানিক সাশ্রয়কৃত মাস';

  @override
  String get acctRecommendedOrder => 'প্রস্তাবিত ক্রম';

  @override
  String get acctNoLoansToPrioritize => 'অগ্রাধিকার দেওয়ার জন্য কোনো ঋণ নেই।';

  @override
  String get acctMonthlyPaymentAllocation => 'মাসিক কিস্তি বরাদ্দ';

  @override
  String get acctNoPaymentsToAllocate => 'বরাদ্দ করার জন্য কোনো কিস্তি নেই।';

  @override
  String get acctOutstanding => 'বকেয়া';

  @override
  String get acctMonthlyEmi => 'মাসিক ইএমআই';

  @override
  String get acctActive => 'সক্রিয়';

  @override
  String get acctDebtFreeStatusEmpty =>
      'ঋণমুক্ত অবস্থা • পরিশোধের সময়সীমা গণনা করতে একটি ঋণ যোগ করুন।';

  @override
  String acctEstimatedDebtFreeMonths(int months) {
    return 'প্রায় $months মাসে ঋণমুক্ত।';
  }

  @override
  String acctLoansTrackedUnderPlan(String plan) {
    return '$plan পরিকল্পনার অধীনে সক্রিয় ঋণ ট্র্যাক করা হয়েছে।';
  }

  @override
  String get acctBillsReminders => 'বিল ও অনুস্মারক';

  @override
  String get acctAddBill => 'বিল যোগ করুন';

  @override
  String get acctAddBillReminder => 'বিল অনুস্মারক যোগ করুন';

  @override
  String get acctBillNameUpper => 'বিলের নাম';

  @override
  String get acctAmountUpper => 'পরিমাণ';

  @override
  String get acctCycleUpper => 'চক্র';

  @override
  String get acctCreateBill => 'বিল তৈরি করুন';

  @override
  String get acctInvalidBillError => 'বিলের নাম এবং বৈধ পরিমাণ লিখুন।';

  @override
  String acctBillCreated(String name) {
    return 'বিল \"$name\" তৈরি হয়েছে।';
  }

  @override
  String get acctNoRecurringBills =>
      'কোনো পুনরাবৃত্ত বিল সেট করা নেই। আপনার প্রথম বিল অনুস্মারক যোগ করুন!';

  @override
  String get acctNoRecurringBillsMobile =>
      'কোনো পুনরাবৃত্ত বিল নেই। তৈরি করতে + বিল যোগ করুন-এ ট্যাপ করুন।';

  @override
  String get acctBillDeleted => 'বিল মুছে ফেলা হয়েছে।';

  @override
  String acctBillNamedDeleted(String name) {
    return 'বিল \"$name\" মুছে ফেলা হয়েছে।';
  }

  @override
  String acctBillSaved(String name) {
    return 'বিল \"$name\" সংরক্ষিত হয়েছে।';
  }

  @override
  String get acctBillDefaultName => 'বিল';

  @override
  String get acctStatusPaid => 'পরিশোধিত';

  @override
  String get acctStatusOverdue => 'মেয়াদোত্তীর্ণ';

  @override
  String get acctStatusPending => 'অপেক্ষমান';

  @override
  String get acctToPay => 'প্রদেয়';

  @override
  String get acctToReceive => 'প্রাপ্য';

  @override
  String get acctPaidCheck => 'পরিশোধিত ✓';

  @override
  String get acctMarkPaid => 'পরিশোধিত চিহ্নিত করুন';

  @override
  String get acctReferenceNameRequired => 'রেফারেন্স নাম *';

  @override
  String get acctPaymentType => 'পেমেন্টের ধরন';

  @override
  String get acctRepeatCycle => 'পুনরাবৃত্তি চক্র';

  @override
  String get acctInvalidReferenceBillError =>
      'রেফারেন্স নাম এবং বৈধ পরিমাণ লিখুন।';

  @override
  String get peopleSubtitle =>
      'পারস্পরিক সম্পর্ক ট্র্যাক করুন, ব্যক্তিগত অগ্রিম নথিভুক্ত করুন, বন্ধুত্বপূর্ণ ঋণ ট্র্যাক করুন এবং খাতার সতর্কতা সেট করুন।';

  @override
  String get peopleSelectAccountFirst =>
      'প্রথমে একটি অ্যাকাউন্ট নির্বাচন করুন।';

  @override
  String get peopleSelectAccountBody =>
      'পিপল নেটওয়ার্কের পরিচিতি, গ্রুপ, অনুরোধ এবং খাতার রেকর্ড লোড করতে উপরের বারে একটি সক্রিয় অ্যাকাউন্ট নির্বাচন করুন।';

  @override
  String get peopleActionFailed =>
      'ক্রিয়া ব্যর্থ হয়েছে। অনুগ্রহ করে আবার চেষ্টা করুন।';

  @override
  String get peopleDispatchAlert => 'সতর্কতা পাঠান';

  @override
  String get peopleSearch => 'খুঁজুন';

  @override
  String get peopleLogTransaction => 'লেনদেন নথিভুক্ত করুন';

  @override
  String get peopleAddContact => 'পরিচিতি যোগ করুন';

  @override
  String get peopleAddPeopleContact => 'পিপল পরিচিতি যোগ করুন';

  @override
  String get peopleContacts => 'পরিচিতি';

  @override
  String get peopleGroups => 'গ্রুপ';

  @override
  String peopleAllContactsCount(int count) {
    return 'সকল পরিচিতি ($count)';
  }

  @override
  String get peopleSettled => 'নিষ্পত্তিকৃত';

  @override
  String get peopleFilterContacts => 'পরিচিতি ফিল্টার করুন';

  @override
  String get peopleToReceiveUpper => 'প্রাপ্য';

  @override
  String get peopleToPayUpper => 'প্রদেয়';

  @override
  String get peopleTotalLabel => 'মোট';

  @override
  String get peopleReceivedLabel => 'প্রাপ্ত';

  @override
  String get peoplePaidLabel => 'প্রদত্ত';

  @override
  String get peopleUnavailable => 'উপলব্ধ নয়';

  @override
  String get peopleSearchModalTitle => 'মানুষ ও খাতা খুঁজুন';

  @override
  String get peopleSearchModalHint => 'পরিচিতি, গ্রুপ, খাতার মেমো খুঁজুন...';

  @override
  String get peopleSearchBarHint =>
      'পরিচিতি, গ্রুপ, খাতার মেমো বা সতর্কতা খুঁজুন...';

  @override
  String get peopleClear => 'পরিষ্কার করুন';

  @override
  String get peopleDone => 'সম্পন্ন';

  @override
  String get peopleTabFinancialGroups => 'আর্থিক গ্রুপ';

  @override
  String get peopleTabRequests => 'অনুরোধ';

  @override
  String get peopleTabGlobalLedger => 'গ্লোবাল খাতা';

  @override
  String get peopleTabRepaymentAlerts => 'পরিশোধের সতর্কতা';

  @override
  String get peopleAll => 'সকল';

  @override
  String get peopleDefault => 'ডিফল্ট';

  @override
  String get peopleConnected => 'সংযুক্ত';

  @override
  String get peopleDeclined => 'প্রত্যাখ্যাত';

  @override
  String get peoplePendingRequest => 'অপেক্ষমান অনুরোধ';

  @override
  String get peopleHasCompany => 'কোম্পানি আছে';

  @override
  String get peopleNoCompany => 'কোম্পানি নেই';

  @override
  String get peopleHasPhone => 'ফোন আছে';

  @override
  String get peopleHasEmail => 'ইমেল আছে';

  @override
  String get peopleColProfileContact => 'প্রোফাইল পরিচিতি';

  @override
  String get peopleColClassification => 'শ্রেণীবিভাগ';

  @override
  String get peopleColCompanyLink => 'কোম্পানি / লিঙ্ক';

  @override
  String get peopleColPhoneEmail => 'ফোন / ইমেল';

  @override
  String get peopleColNetExposure => 'নিট অবস্থান';

  @override
  String get peopleContactActionsTooltip => 'পরিচিতি ক্রিয়া';

  @override
  String get peoplePinContact => 'পরিচিতি পিন করুন';

  @override
  String get peopleUnpinContact => 'পরিচিতি আনপিন করুন';

  @override
  String get peopleEditProfile => 'প্রোফাইল সম্পাদনা করুন';

  @override
  String get peopleDeleteContact => 'পরিচিতি মুছুন';

  @override
  String get peopleContactDeleted => 'পরিচিতি মুছে ফেলা হয়েছে।';

  @override
  String get peopleContactCreatedPending =>
      'ব্যক্তি তৈরি হয়েছে এবং আমন্ত্রণ অনুরোধ পাঠানো হয়েছে';

  @override
  String peopleContactAdded(String name) {
    return 'পরিচিতি \'$name\' যোগ করা হয়েছে।';
  }

  @override
  String peopleContactUpdated(String name) {
    return 'পরিচিতি \'$name\' আপডেট হয়েছে।';
  }

  @override
  String get peopleContactProfileUpdated => 'পরিচিতি প্রোফাইল আপডেট হয়েছে।';

  @override
  String get peopleContactProfileUpdateFailed =>
      'পরিচিতি প্রোফাইল আপডেট করতে ব্যর্থ হয়েছে।';

  @override
  String get peopleEditContactProfile => 'পরিচিতি প্রোফাইল সম্পাদনা করুন';

  @override
  String get peopleSaveProfileChanges => 'প্রোফাইল পরিবর্তন সংরক্ষণ করুন';

  @override
  String get peopleBackToPeople => 'মানুষের তালিকায় ফিরুন';

  @override
  String get peopleNetBalanceUpper => 'নিট ব্যালেন্স';

  @override
  String get peopleScheduleReminder => 'অনুস্মারক নির্ধারণ করুন';

  @override
  String get peopleNoContactTransactions =>
      'এই পরিচিতির জন্য এখনো কোনো লেনদেন নথিভুক্ত হয়নি।';

  @override
  String get peopleTransactionLogged => 'লেনদেন সফলভাবে নথিভুক্ত হয়েছে।';

  @override
  String get peopleTransactionDeleted => 'লেনদেন মুছে ফেলা হয়েছে।';

  @override
  String get peopleDeleteTransactionTooltip => 'লেনদেন মুছুন';

  @override
  String get peopleFailedLoadRecords => 'রেকর্ড লোড করতে ব্যর্থ হয়েছে।';

  @override
  String get peopleFinancialGroupsTitle => 'আর্থিক গ্রুপ ও সিন্ডিকেট';

  @override
  String get peopleFinancialGroupsSubtitle =>
      'যাচাইকৃত @bnxmail.com অংশীদারদের সাথে যৌথ খাতা, ব্যবসায়িক পুল এবং ক্রেডিট সার্কেল।';

  @override
  String get peopleCreateGroup => 'গ্রুপ তৈরি করুন';

  @override
  String get peopleCreateFirstGroup => 'আপনার প্রথম গ্রুপ তৈরি করুন';

  @override
  String get peopleUnableLoadGroups => 'আর্থিক গ্রুপ লোড করা যায়নি।';

  @override
  String get peopleNoGroupsTitle => 'এখনো কোনো আর্থিক গ্রুপ নেই';

  @override
  String get peopleNoGroupsDesc =>
      'একটি যৌথ সিন্ডিকেট, সঞ্চয় সার্কেল বা প্রকল্প ব্যয়ের পুল তৈরি করুন। @bnxmail.com ঠিকানা ব্যবহার করে অংশীদারদের আমন্ত্রণ জানান।';

  @override
  String get peopleModelSyndicateUpper => 'ব্যবসায়িক সিন্ডিকেট';

  @override
  String get peopleModelSavingsUpper => 'সঞ্চয় ও অবদান পুল';

  @override
  String get peopleModelProjectUpper => 'প্রকল্প ব্যয়';

  @override
  String get peopleModelLendingUpper => 'ঋণ ও ক্রেডিট সার্কেল';

  @override
  String get peopleModelSyndicate => 'ব্যবসায়িক সিন্ডিকেট';

  @override
  String get peopleModelSavings => 'সঞ্চয় ও অবদান পুল';

  @override
  String get peopleModelProject => 'প্রকল্প ব্যয়';

  @override
  String get peopleModelLending => 'ঋণ ও ক্রেডিট সার্কেল';

  @override
  String get peopleCollaborativeGroup => 'যৌথ আর্থিক গ্রুপ';

  @override
  String get peopleContributedUpper => 'অবদান';

  @override
  String get peopleOpenLedger => 'খাতা খুলুন';

  @override
  String peopleGroupCreated(String name) {
    return 'গ্রুপ \'$name\' তৈরি হয়েছে।';
  }

  @override
  String get peopleGroupDeleted => 'গ্রুপ মুছে ফেলা হয়েছে।';

  @override
  String get peopleDeleteGroup => 'গ্রুপ মুছুন';

  @override
  String get peopleBackToGroups => 'গ্রুপে ফিরুন';

  @override
  String get peopleIncomingRequestsTitle => 'আগত অনুরোধ ও আমন্ত্রণ';

  @override
  String get peopleIncomingRequestsSubtitle =>
      'আপনার @bnxmail.com ঠিকানায় পাঠানো পরিচিতি সংযোগ এবং আর্থিক গ্রুপ আমন্ত্রণ।';

  @override
  String peopleRoleLabel(String role) {
    return 'ভূমিকা: $role';
  }

  @override
  String get peopleJoinedGroup => 'গ্রুপে যোগ দিয়েছেন।';

  @override
  String get peopleRequestAccepted => 'অনুরোধ গৃহীত হয়েছে।';

  @override
  String get peopleInvitationDeclined => 'আমন্ত্রণ প্রত্যাখ্যাত হয়েছে।';

  @override
  String get peopleRequestDeclined => 'অনুরোধ প্রত্যাখ্যাত হয়েছে।';

  @override
  String get peopleJoin => 'যোগ দিন';

  @override
  String get peopleJoinGroup => 'গ্রুপে যোগ দিন';

  @override
  String get peopleAccept => 'গ্রহণ করুন';

  @override
  String get peopleDecline => 'প্রত্যাখ্যান করুন';

  @override
  String get peopleUnableLoadRequests => 'আগত অনুরোধ লোড করা যায়নি।';

  @override
  String get peopleNoPendingRequests => 'কোনো অপেক্ষমান পরিচিতি অনুরোধ নেই';

  @override
  String get peopleNoPendingRequestsDesc =>
      'যখন কেউ আপনার @bnxmail.com ঠিকানা তাদের ডিরেক্টরিতে যোগ করবে, আপনি এখানে তাদের সংযোগ অনুরোধ গ্রহণ বা প্রত্যাখ্যান করতে পারবেন।';

  @override
  String get peopleSentLent => 'প্রেরিত / ধার দেওয়া';

  @override
  String get peopleReceivedBorrowed => 'প্রাপ্ত / ধার নেওয়া';

  @override
  String get peopleColExecutionDate => 'কার্যকরের তারিখ';

  @override
  String get peopleColNetworkContact => 'নেটওয়ার্ক পরিচিতি';

  @override
  String get peopleColActivityDesc => 'কার্যকলাপের বিবরণ';

  @override
  String get peopleColLedgerFlow => 'খাতার প্রবাহ';

  @override
  String get peopleSortHighLow => 'বেশি → কম';

  @override
  String get peopleSortLowHigh => 'কম → বেশি';

  @override
  String get peopleNoP2pActivities => 'কোনো P2P কার্যকলাপ পাওয়া যায়নি।';

  @override
  String get peopleColDueDate => 'নির্ধারিত তারিখ';

  @override
  String get peopleColContact => 'পরিচিতি';

  @override
  String get peopleColMemo => 'মেমো';

  @override
  String get peopleCompleted => 'সম্পন্ন';

  @override
  String get peopleZeroPendingAlerts => 'কোনো অপেক্ষমান সতর্কতা নির্ধারিত নেই।';

  @override
  String get peopleAlertSent => 'পরিশোধের সতর্কতা পাঠানো হয়েছে।';

  @override
  String get peopleSend => 'পাঠান';

  @override
  String get peopleDeleteReminderTooltip => 'অনুস্মারক মুছুন';

  @override
  String get peopleReminderRemoved => 'অনুস্মারক সরানো হয়েছে।';

  @override
  String get peopleMarkPending => 'অপেক্ষমান চিহ্নিত করুন';

  @override
  String get peopleMarkCompleted => 'সম্পন্ন চিহ্নিত করুন';

  @override
  String get peopleAlertMarkedPending => 'সতর্কতা অপেক্ষমান চিহ্নিত হয়েছে।';

  @override
  String get peopleAlertMarkedCompleted => 'সতর্কতা সম্পন্ন চিহ্নিত হয়েছে।';

  @override
  String get peopleUpdateContactTitle => 'পিপল পরিচিতি আপডেট করুন';

  @override
  String get peopleEnrollContactTitle => 'নতুন পরিচিতি যোগ করুন';

  @override
  String get peopleEnrollSubtitle =>
      'তাদের যাচাইকৃত @bnxmail.com ঠিকানা দিয়ে সংযুক্ত হন।';

  @override
  String get peopleSelectNetworkRole => 'নেটওয়ার্ক ভূমিকা নির্বাচন করুন';

  @override
  String get peopleFullIdentityNameRequired => 'সম্পূর্ণ নাম *';

  @override
  String get peopleHintIdentityName => 'যেমন কার্তিক';

  @override
  String get peopleNetworkRole => 'নেটওয়ার্ক ভূমিকা';

  @override
  String get peopleNetworkRoleRequired => 'নেটওয়ার্ক ভূমিকা *';

  @override
  String get peopleCompanyLabel => 'কোম্পানির লেবেল';

  @override
  String get peopleHintCompany => 'যেমন ডান্ডার মিফলিন';

  @override
  String get peoplePhoneContactRequired => 'ফোন নম্বর *';

  @override
  String get peopleEmailBnxRequired => 'ই-মেল ঠিকানা (bnxmail) *';

  @override
  String get peopleOnlyBnxAcceptedNote =>
      'শুধুমাত্র @bnxmail.com গ্রহণযোগ্য। অনুমোদনের জন্য অনুরোধ পাঠানো হবে।';

  @override
  String get peopleCreateContactNode => 'পরিচিতি তৈরি করুন';

  @override
  String get peopleRoleFriend => 'বন্ধু';

  @override
  String get peopleRoleFamily => 'পরিবার';

  @override
  String get peopleRoleColleague => 'সহকর্মী';

  @override
  String get peopleRoleBusinessPartner => 'ব্যবসায়িক অংশীদার';

  @override
  String get peopleRoleClient => 'গ্রাহক';

  @override
  String get peopleRoleVendor => 'বিক্রেতা';

  @override
  String get peopleRoleOthersCustom => 'অন্যান্য (কাস্টম)';

  @override
  String get peopleErrNameRequired => 'সম্পূর্ণ নাম প্রয়োজন';

  @override
  String get peopleErrNameMin => 'নাম কমপক্ষে ২ অক্ষরের হতে হবে';

  @override
  String get peopleErrPhoneRequired => 'মোবাইল নম্বর প্রয়োজন';

  @override
  String get peopleErrPhoneInvalid => 'একটি বৈধ ফোন নম্বর লিখুন';

  @override
  String get peopleErrEmailRequired => 'ই-মেল (@bnxmail.com) ঠিকানা প্রয়োজন';

  @override
  String get peopleErrEmailBnx =>
      'শুধুমাত্র @bnxmail.com গ্রহণযোগ্য (যেমন name@bnxmail.com)';

  @override
  String get peopleErrSaveContact =>
      'পরিচিতি সংরক্ষণ করতে ব্যর্থ হয়েছে। অনুগ্রহ করে আবার চেষ্টা করুন।';

  @override
  String get peopleErrAccountChanged =>
      'সক্রিয় অ্যাকাউন্ট পরিবর্তিত হয়েছে। চালিয়ে যেতে এই ফর্মটি পুনরায় খুলুন।';

  @override
  String get peopleNewFinancialGroup => 'নতুন আর্থিক গ্রুপ';

  @override
  String get peopleNewGroupSubtitle =>
      'যাচাইকৃত @bnxmail.com অংশীদারদের সাথে যৌথ সিন্ডিকেট বা পুল তৈরি করুন।';

  @override
  String get peopleCloseDialogTooltip => 'ডায়ালগ বন্ধ করুন';

  @override
  String get peopleGroupTitleLabel => 'গ্রুপের শিরোনাম';

  @override
  String get peopleHintGroupTitle => 'যেমন Q4 ইনভেন্টরি সিন্ডিকেট';

  @override
  String get peopleDescPurposeLabel => 'বিবরণ ও উদ্দেশ্য';

  @override
  String get peopleHintDescPurpose =>
      'মূলধনের লক্ষ্য, ব্যয়ের সীমা বা নিষ্পত্তির সময়কাল লিখুন...';

  @override
  String get peopleGroupFinancialModel => 'গ্রুপ আর্থিক মডেল';

  @override
  String get peopleTargetPoolOptional => 'লক্ষ্য পুল পরিমাণ (ঐচ্ছিক)';

  @override
  String get peopleInviteGroupPartners =>
      'গ্রুপ অংশীদার আমন্ত্রণ জানান (শুধুমাত্র @bnxmail.com)';

  @override
  String get peopleHintPartnerName => 'নাম';

  @override
  String get peopleAdd => 'যোগ করুন';

  @override
  String get peoplePartnerInviteNote =>
      'অংশীদাররা তাদের @bnxmail.com ঠিকানায় আমন্ত্রণ পাবেন।';

  @override
  String get peopleCreateGroupSendInvites => 'গ্রুপ তৈরি করুন ও আমন্ত্রণ পাঠান';

  @override
  String get peopleRoleMember => 'সদস্য';

  @override
  String get peopleRoleAdmin => 'অ্যাডমিন';

  @override
  String get peopleRoleViewer => 'দর্শক';

  @override
  String get peopleErrValidBnx => 'একটি বৈধ @bnxmail.com ঠিকানা লিখুন।';

  @override
  String get peopleErrPartnerAdded => 'অংশীদার ইতিমধ্যে যোগ করা হয়েছে।';

  @override
  String get peopleErrGroupNameMin => 'গ্রুপের নাম কমপক্ষে ২ অক্ষরের হতে হবে';

  @override
  String get peopleErrCreateGroup =>
      'আর্থিক গ্রুপ তৈরি করতে ব্যর্থ হয়েছে। অনুগ্রহ করে আবার চেষ্টা করুন।';

  @override
  String get peopleShareSummaryTooltip => 'সারাংশ শেয়ার করুন';

  @override
  String get peopleLedgerSummaryCopied =>
      'খাতার সারাংশ ক্লিপবোর্ডে কপি করা হয়েছে।';

  @override
  String get peopleConsolidatedLedgerUpper => 'সমন্বিত খাতার অবস্থান';

  @override
  String get peopleDirectLedgerUpper => 'সরাসরি খাতার কার্যকলাপ';

  @override
  String get peopleSearchEntriesHint => 'এন্ট্রি খুঁজুন...';

  @override
  String get peopleZeroFinancialAssets => 'কোনো আর্থিক এন্ট্রি নথিভুক্ত নেই।';

  @override
  String get peopleLent => 'ধার দেওয়া';

  @override
  String get peopleBorrowed => 'ধার নেওয়া';

  @override
  String get peopleLentUpper => 'ধার দেওয়া';

  @override
  String get peopleBorrowedUpper => 'ধার নেওয়া';

  @override
  String get peopleEditEntryTooltip => 'এন্ট্রি সম্পাদনা করুন';

  @override
  String get peopleDeleteEntryTooltip => 'এন্ট্রি মুছুন';

  @override
  String get peopleMaturityDueAlertsUpper => 'মেয়াদপূর্তি সতর্কতা';

  @override
  String get peopleAllAccountsCleared => 'সকল হিসাব পরিষ্কার।';

  @override
  String get peopleMaturityReminder => 'মেয়াদপূর্তি অনুস্মারক';

  @override
  String get peopleEditAlarmTooltip => 'অ্যালার্ম সম্পাদনা করুন';

  @override
  String get peopleDeleteAlarmTooltip => 'অ্যালার্ম মুছুন';

  @override
  String get peopleEditEntryUpper => 'এন্ট্রি সম্পাদনা করুন';

  @override
  String get peopleLogNewEntryUpper => 'নতুন এন্ট্রি নথিভুক্ত করুন';

  @override
  String get peopleDirectionUpper => 'দিক';

  @override
  String get peopleILentMoney => 'আমি টাকা ধার দিয়েছি (+)';

  @override
  String get peopleIBorrowedMoney => 'আমি টাকা ধার নিয়েছি (-)';

  @override
  String get peopleDateUpper => 'তারিখ';

  @override
  String get peopleMemoNarrativeUpper => 'মেমো / বিবরণ';

  @override
  String get peopleHintRegistryNote => 'রেজিস্ট্রি নোট...';

  @override
  String get peopleUpdateEntry => 'এন্ট্রি আপডেট করুন';

  @override
  String get peopleSubmitEntry => 'এন্ট্রি জমা দিন';

  @override
  String get peopleEditMaturityAlarmUpper =>
      'মেয়াদপূর্তি অ্যালার্ম সম্পাদনা করুন';

  @override
  String get peopleSetMaturityAlarmUpper => 'মেয়াদপূর্তি অ্যালার্ম সেট করুন';

  @override
  String get peoplePurposeDetailsUpper => 'উদ্দেশ্য / বিবরণ';

  @override
  String get peopleHintHandloanDate => 'যেমন হাতঋণ পরিশোধের তারিখ';

  @override
  String get peopleDueMaturityUpper => 'নির্ধারিত মেয়াদ';

  @override
  String get peopleUpdateAlarm => 'অ্যালার্ম আপডেট করুন';

  @override
  String get peopleEnableAlarm => 'অ্যালার্ম সক্রিয় করুন';

  @override
  String get peopleCancelEntry => 'এন্ট্রি বাতিল করুন';

  @override
  String get peopleCancelAlarm => 'অ্যালার্ম বাতিল করুন';

  @override
  String get peopleRecordTransaction => 'লেনদেন নথিভুক্ত করুন';

  @override
  String get peopleSetMaturityDue => 'মেয়াদ নির্ধারণ করুন';

  @override
  String get peopleErrAmountPositive => '০-এর বেশি বৈধ পরিমাণ লিখুন।';

  @override
  String get peopleErrAlarmPurpose => 'অ্যালার্মের উদ্দেশ্য / বিবরণ লিখুন।';

  @override
  String get peopleErrExpectedAmount => 'বৈধ প্রত্যাশিত পরিমাণ লিখুন।';

  @override
  String get peopleTxUpdated => 'লেনদেন আপডেট হয়েছে।';

  @override
  String get peopleTxRecorded => 'লেনদেন নথিভুক্ত হয়েছে।';

  @override
  String get peopleAlarmUpdated => 'মেয়াদপূর্তি অ্যালার্ম আপডেট হয়েছে।';

  @override
  String get peopleAlarmEnabled => 'মেয়াদপূর্তি অ্যালার্ম সক্রিয় হয়েছে।';

  @override
  String get peopleAlarmRemoved => 'মেয়াদপূর্তি অ্যালার্ম সরানো হয়েছে।';

  @override
  String get peopleLogP2pTitle => 'P2P লেনদেন নথিভুক্ত করুন';

  @override
  String get peopleLogP2pSubtitle =>
      'পিপল পরিচিতির সাথে দেওয়া বা নেওয়া অর্থ নথিভুক্ত করুন।';

  @override
  String get peopleTargetContactRequired => 'লক্ষ্য পরিচিতি *';

  @override
  String get peopleSelectAccountChooseContact =>
      'পরিচিতি নির্বাচন করতে একটি অ্যাকাউন্ট নির্বাচন করুন।';

  @override
  String get peopleUnableLoadContacts => 'পরিচিতি লোড করা যায়নি।';

  @override
  String get peopleNoContactsFirst =>
      'কোনো পরিচিতি পাওয়া যায়নি। প্রথমে একটি পিপল পরিচিতি যোগ করুন।';

  @override
  String get peopleSelectContactHint => 'পরিচিতি নির্বাচন করুন...';

  @override
  String get peopleDirectionRequired => 'লেনদেনের দিক *';

  @override
  String get peopleIGaveLent => 'আমি দিয়েছি / ধার দিয়েছি';

  @override
  String get peopleIGotReceived => 'আমি পেয়েছি / গ্রহণ করেছি';

  @override
  String get peopleDateRequired => 'তারিখ *';

  @override
  String get peopleNotesDescription => 'নোট / বিবরণ';

  @override
  String get peopleHintLunchSplit =>
      'যেমন দুপুরের খাবার ভাগ বা বন্ধুত্বপূর্ণ ঋণ';

  @override
  String get peopleSaveTransaction => 'লেনদেন সংরক্ষণ করুন';

  @override
  String get peopleErrSelectValidContact =>
      'আপনার পিপল ডিরেক্টরি থেকে বৈধ পরিচিতি নির্বাচন করুন';

  @override
  String get peopleErrAmountExceeds =>
      'পরিমাণ অনুমোদিত সর্বোচ্চ সীমা ছাড়িয়ে গেছে';

  @override
  String get peopleErrLogTxFailed =>
      'লেনদেন নথিভুক্ত করতে ব্যর্থ হয়েছে। অনুগ্রহ করে আবার চেষ্টা করুন।';

  @override
  String get peopleScheduleReturnReminder => 'ফেরত অনুস্মারক নির্ধারণ করুন';

  @override
  String get peopleMemoLabelRequired => 'মেমো লেবেল / নোট *';

  @override
  String get peopleHintFollowUpAdvance => 'যেমন অগ্রিম সম্পর্কে ফলো-আপ';

  @override
  String get peopleMaturityDueDateRequired =>
      'মেয়াদপূর্তি / নির্ধারিত তারিখ *';

  @override
  String get peopleErrEnterMemo => 'অনুস্মারক মেমো বা নোট লিখুন';

  @override
  String get peopleReminderScheduled =>
      'পরিশোধের সতর্কতা সফলভাবে নির্ধারিত হয়েছে।';

  @override
  String get peopleErrScheduleReminder =>
      'অনুস্মারক নির্ধারণ করতে ব্যর্থ হয়েছে। অনুগ্রহ করে আবার চেষ্টা করুন।';

  @override
  String get peopleSyndicateUpper => 'সিন্ডিকেট';

  @override
  String get peopleRecordEntry => 'এন্ট্রি নথিভুক্ত করুন';

  @override
  String get peopleInviteMember => 'সদস্য আমন্ত্রণ জানান';

  @override
  String get peopleNetBalancesOverview => 'নিট ব্যালেন্স ও সারসংক্ষেপ';

  @override
  String get peopleTotalContributedUpper => 'মোট অবদান';

  @override
  String get peopleNetFundInHandUpper => 'হাতে নিট তহবিল';

  @override
  String get peopleTargetPoolUpper => 'লক্ষ্য পুল';

  @override
  String get peopleOpenPool => 'খোলা পুল';

  @override
  String get peopleToGivePrivateUpper => 'দিতে হবে (ব্যক্তিগত)';

  @override
  String get peopleOnlyYou => 'শুধুমাত্র আপনি';

  @override
  String get peopleMemberPositionsTitle => 'সদস্যদের আর্থিক অবস্থান ও বকেয়া';

  @override
  String get peopleNoMembersInvite =>
      'এখনো কোনো সদস্য নেই। @bnxmail.com ব্যবহার করে অংশীদারদের আমন্ত্রণ জানান।';

  @override
  String get peopleColMember => 'সদস্য';

  @override
  String get peopleColRoleStatus => 'ভূমিকা / অবস্থান';

  @override
  String get peopleColTotalPaid => 'মোট প্রদত্ত';

  @override
  String get peopleColContributed => 'অবদান';

  @override
  String get peopleColOwed => 'বকেয়া';

  @override
  String get peopleColNetBalance => 'নিট ব্যালেন্স';

  @override
  String get peopleColMoneyToGive => 'দিতে হবে';

  @override
  String get peopleEditNote => 'নোট সম্পাদনা করুন';

  @override
  String get peopleSharedEntriesTitle => 'যৌথ আর্থিক এন্ট্রি';

  @override
  String get peopleNoGroupTxYet =>
      'এখনো কোনো আর্থিক লেনদেন নথিভুক্ত হয়নি। অবদান, ব্যয় বা নিষ্পত্তি নথিভুক্ত করতে \"এন্ট্রি নথিভুক্ত করুন\"-এ ক্লিক করুন।';

  @override
  String get peopleGroupEntry => 'গ্রুপ এন্ট্রি';

  @override
  String get peopleGroupGovernanceTitle => 'গ্রুপ পরিচালনা ও অংশগ্রহণকারীরা';

  @override
  String get peopleInvitePartner => 'অংশীদার আমন্ত্রণ জানান';

  @override
  String get peopleMyPrivateNote => 'আমার ব্যক্তিগত নোট (শুধুমাত্র আমার জন্য)';

  @override
  String get peopleAddNoteToGive => '+ দেওয়ার জন্য নোট';

  @override
  String get peopleNoPrivateCommitment =>
      'এখনো কোনো ব্যক্তিগত প্রতিশ্রুতি সেট করা হয়নি';

  @override
  String get peoplePendingInvite => 'অপেক্ষমান আমন্ত্রণ';

  @override
  String get peopleActiveMember => 'সক্রিয় সদস্য';

  @override
  String get peopleRemove => 'সরান';

  @override
  String get peopleMemberRemoved => 'সদস্য সরানো হয়েছে।';

  @override
  String get peopleGroupTxDeleted => 'গ্রুপ লেনদেন মুছে ফেলা হয়েছে।';

  @override
  String get peoplePrivateNoteSaved =>
      'ব্যক্তিগত নোট সংরক্ষিত হয়েছে (শুধুমাত্র আপনাকে দেখাবে)।';

  @override
  String get peoplePrivateNoteDeleted => 'ব্যক্তিগত নোট মুছে ফেলা হয়েছে।';

  @override
  String get peopleGroupTxAdded => 'গ্রুপ লেনদেন যোগ করা হয়েছে।';

  @override
  String get peopleRecordGroupTx => 'গ্রুপ লেনদেন নথিভুক্ত করুন';

  @override
  String get peopleTitleDescRequired => 'শিরোনাম / বিবরণ *';

  @override
  String get peopleHintSupplierBatch =>
      'যেমন সরবরাহকারী ব্যাচ পেমেন্ট বা প্রাথমিক মূলধন';

  @override
  String get peopleSaveEntry => 'এন্ট্রি সংরক্ষণ করুন';

  @override
  String get peopleEntryType => 'এন্ট্রির ধরন';

  @override
  String get peopleEntryGroupExpense => 'গ্রুপ ব্যয়';

  @override
  String get peopleEntryMemberDeposit => 'সদস্য জমা';

  @override
  String get peopleEntryMemberLoan => 'সদস্য ঋণ';

  @override
  String get peopleEntrySettlement => 'নিষ্পত্তি';

  @override
  String get peopleErrTitleDescRequired => 'শিরোনাম / বিবরণ প্রয়োজন।';

  @override
  String get peopleErrSaveEntry => 'এন্ট্রি সংরক্ষণ করতে ব্যর্থ হয়েছে।';

  @override
  String get peopleInvitePartnerToGroup => 'গ্রুপে অংশীদার আমন্ত্রণ জানান';

  @override
  String get peoplePartnerName => 'অংশীদারের নাম';

  @override
  String get peopleHintRamesh => 'যেমন রমেশ প্যাটেল';

  @override
  String get peoplePartnerBnxEmailRequired => 'অংশীদারের @bnxmail.com ইমেল *';

  @override
  String get peopleOnlyOfficialBnx =>
      'শুধুমাত্র অফিসিয়াল @bnxmail.com অ্যাকাউন্টগুলো আর্থিক আমন্ত্রণ পেতে পারে';

  @override
  String get peopleAssignedAccessRole => 'নির্ধারিত অ্যাক্সেস ভূমিকা';

  @override
  String get peopleDispatchInvitation => 'আমন্ত্রণ পাঠান';

  @override
  String get peopleRoleMemberDesc => 'সদস্য (খাতা দেখতে ও অবদান রাখতে পারবেন)';

  @override
  String get peopleRoleManagerDesc =>
      'ম্যানেজার (লেনদেন নথিভুক্ত ও সম্পাদনা করতে পারবেন)';

  @override
  String get peopleRoleAuditorDesc =>
      'অডিটর (শুধুমাত্র পঠনযোগ্য আর্থিক নিরীক্ষক)';

  @override
  String get peoplePrivateMemberNote => 'ব্যক্তিগত সদস্য নোট';

  @override
  String get peopleOnlyVisibleToYou => 'শুধুমাত্র আপনাকে দেখাবে';

  @override
  String get peopleTargetMemberUpper => 'লক্ষ্য সদস্য';

  @override
  String get peopleHowMuchGive => 'আপনি কত টাকা দেবেন? ';

  @override
  String get peoplePrivateMemoOptional => 'ব্যক্তিগত মেমো / কারণ (ঐচ্ছিক)';

  @override
  String get peopleHintRawMaterials =>
      'যেমন কাঁচামালের অংশের জন্য, আগামী মঙ্গলবার নিষ্পত্তি হবে...';

  @override
  String get peoplePrivateNotePrivacy =>
      'এই নোট এবং পরিমাণ কখনোই অন্য কোনো গ্রুপ সদস্য বা অ্যাডমিনকে দেখানো হবে না।';

  @override
  String get peopleSavePrivateNote => 'ব্যক্তিগত নোট সংরক্ষণ করুন';

  @override
  String peopleMaturesDate(String date) {
    return 'মেয়াদ পূর্ণ: $date';
  }

  @override
  String peopleFilterColumnTooltip(String column) {
    return '$column ফিল্টার করুন';
  }

  @override
  String get peopleNoMatchingContacts => 'কোনো মিল থাকা পরিচিতি পাওয়া যায়নি।';

  @override
  String get peopleTotalExpensesUpper => 'মোট খরচ';

  @override
  String peopleContactPinned(String name) {
    return '$name শীর্ষে পিন করা হয়েছে।';
  }

  @override
  String peopleMembersCount(int count) {
    return 'সদস্য ($count)';
  }

  @override
  String peopleTransactionsCount(int count) {
    return 'লেনদেন ($count)';
  }

  @override
  String get peopleAmountUpper => 'পরিমাণ (₹)';

  @override
  String get peoplePayableUpper => 'প্রদেয়';

  @override
  String peoplePendingCountParen(int count) {
    return '($count অমীমাংসিত)';
  }

  @override
  String peopleContactUnpinned(String name) {
    return '$name আনপিন করা হয়েছে।';
  }

  @override
  String peopleContactConnectionsCount(int count) {
    return 'পরিচিতি সংযোগ ($count)';
  }

  @override
  String peopleInvitedBy(String name) {
    return '$name দ্বারা আমন্ত্রিত';
  }

  @override
  String peopleInvitationSentTo(String email) {
    return '$email-এ আমন্ত্রণ পাঠানো হয়েছে।';
  }

  @override
  String peopleInvitedCount(int count) {
    return '$count আমন্ত্রিত';
  }

  @override
  String peopleActiveCount(int count) {
    return '$count সক্রিয়';
  }

  @override
  String peoplePendingInvitationsCount(int count) {
    return 'অমীমাংসিত আমন্ত্রণ ($count)';
  }

  @override
  String get peopleExpectedUpper => 'প্রত্যাশিত (₹)';

  @override
  String peopleReviewAllCount(int count) {
    return 'সব পর্যালোচনা করুন ($count)';
  }

  @override
  String peoplePoolGoal(String amount) {
    return 'পুল লক্ষ্য: $amount';
  }

  @override
  String get peopleClaimCapRequired => 'দাবি সীমা (₹) *';

  @override
  String get peopleReceivableUpper => 'প্রাপ্য';

  @override
  String peopleCollectedPercent(int percent) {
    return '$percent% সংগৃহীত';
  }

  @override
  String peopleGroupInvitesCount(int count) {
    return 'আর্থিক গ্রুপ আমন্ত্রণ ($count)';
  }

  @override
  String get txnTotalOutflowUpper => 'মোট নির্গমন (ব্যয়)';

  @override
  String txnCustomerPaymentRecorded(String amount) {
    return 'গ্রাহক পেমেন্ট রেকর্ড করা হয়েছে ($amount)।';
  }

  @override
  String txnSupplierPaymentRecorded(String amount) {
    return 'সরবরাহকারী পেমেন্ট রেকর্ড করা হয়েছে ($amount)।';
  }

  @override
  String get txnEndpointUnavailable =>
      'এই বিভাগের জন্য ব্যাকএন্ড এন্ডপয়েন্ট উপলব্ধ নয়।';

  @override
  String get txnDisburseSupplierFunds => 'সরবরাহকারী তহবিল প্রদান করুন';

  @override
  String get txnSubmitting => 'জমা হচ্ছে...';

  @override
  String get txnAddTransaction => 'লেনদেন যোগ করুন';

  @override
  String get txnColInvoiceLinked => 'সংযুক্ত চালান';

  @override
  String get txnColDueDate => 'নির্ধারিত তারিখ';

  @override
  String get txnNoCustomerReceiptsDesc =>
      'এই অ্যাকাউন্টের জন্য কোনো গ্রাহক পেমেন্ট রসিদ নেই।';

  @override
  String get txnReceivePaymentDesc =>
      'গ্রাহকের কাছ থেকে প্রাপ্ত অর্থ রেকর্ড করুন';

  @override
  String get txnFailed => 'ব্যর্থ';

  @override
  String get txnColCustomerName => 'গ্রাহকের নাম';

  @override
  String get txnTabIncomeInflow => 'আয় (আগমন)';

  @override
  String get txnRegistersUnavailableTitle => 'ব্যাংক ও নগদ রেজিস্টার অনুপলব্ধ';

  @override
  String get txnOutflow => 'নির্গমন';

  @override
  String get txnNoOverdueReceivablesDesc =>
      'এই অ্যাকাউন্টের জন্য কোনো বকেয়া প্রাপ্য পাওয়া যায়নি।';

  @override
  String get txnAddTransactionLower => 'লেনদেন যোগ করুন';

  @override
  String get txnSupplierIdLabel => 'সরবরাহকারী আইডি';

  @override
  String txnNoTxMatchQuery(String query) {
    return '\"$query\"-এর সাথে কোনো লেনদেন মেলেনি।';
  }

  @override
  String get txnPaidAmountOutflowLabel => 'পরিশোধিত পরিমাণ (নির্গমন, ₹)';

  @override
  String get txnAvailableBalancesUpper => 'উপলব্ধ ব্যালেন্স';

  @override
  String get txnEnterIdHint => 'আপনার রেকর্ড থেকে আইডি লিখুন';

  @override
  String get txnOverdueUnavailableTitle => 'বকেয়া অনুস্মারক অনুপলব্ধ';

  @override
  String get txnErrSelectSupportedMode =>
      'সমর্থিত পেমেন্ট মাধ্যম নির্বাচন করুন।';

  @override
  String get txnColSupplier => 'সরবরাহকারী';

  @override
  String get txnSelectSupplierLabel => 'সরবরাহকারী নির্বাচন করুন';

  @override
  String get txnUnableLoadRecords => 'রেকর্ড লোড করা যাচ্ছে না';

  @override
  String get txnNoRegistersDesc =>
      'পেমেন্ট রিপোর্টে এই অ্যাকাউন্টের জন্য কোনো রেজিস্টার নেই।';

  @override
  String get txnRequestFailed => 'অনুরোধ ব্যর্থ হয়েছে।';

  @override
  String get txnPaidAmountReceiptLabel => 'প্রাপ্ত পরিমাণ (রসিদ, ₹)';

  @override
  String get txnDisbursementModeLabel => 'প্রদান মাধ্যম';

  @override
  String get txnFailedLoadDirectory => 'ডিরেক্টরি লোড করতে ব্যর্থ হয়েছে।';

  @override
  String get txnSearchTransactionsTooltip => 'লেনদেন অনুসন্ধান করুন';

  @override
  String get txnRegistersUnavailableDesc =>
      'ব্যাংক বা নগদ রেজিস্টার ব্যালেন্স লোড করার জন্য কোনো ব্যাকএন্ড এন্ডপয়েন্ট নেই।';

  @override
  String get txnReadOnly => 'শুধুমাত্র পাঠযোগ্য';

  @override
  String get txnRecordSupplierDisbursement =>
      'সরবরাহকারী অর্থ প্রদান রেকর্ড করুন';

  @override
  String get txnSelectAccountViewRecords =>
      'পেমেন্ট রেকর্ড দেখার আগে অ্যাকাউন্ট নির্বাচন বা সাইন ইন করুন।';

  @override
  String get txnColPaidAmount => 'পরিশোধিত পরিমাণ';

  @override
  String get txnSubtitle =>
      'আপনার সমস্ত অর্থের এন্ট্রি, আয়, ব্যয় এবং অ্যাকাউন্ট রেকর্ড ও ট্র্যাক করুন।';

  @override
  String get txnNoMatchingRecords => 'কোনো মিল থাকা রেকর্ড নেই';

  @override
  String get txnNoSupplierPaymentsDesc =>
      'এই অ্যাকাউন্টের জন্য কোনো সরবরাহকারী পেমেন্ট রেকর্ড নেই।';

  @override
  String get txnNoSupplierPayments => 'কোনো সরবরাহকারী পেমেন্ট পাওয়া যায়নি।';

  @override
  String get txnNoRegistersTitle => 'কোনো ব্যাংক বা নগদ রেজিস্টার নেই';

  @override
  String get txnLiveUpper => 'লাইভ';

  @override
  String get txnNoCustomerReceipts => 'কোনো গ্রাহক পেমেন্ট রসিদ পাওয়া যায়নি।';

  @override
  String get txnTitle => 'লেনদেন';

  @override
  String get txnLoadingSemantics => 'লেনদেন লোড হচ্ছে';

  @override
  String get txnReadOnlyTooltip =>
      'ব্যাকএন্ড চুক্তিতে অনুস্মারক কার্যক্রম উপলব্ধ নয়';

  @override
  String get txnCashUpper => 'নগদ';

  @override
  String get txnClearSearchTooltip => 'অনুসন্ধান মুছুন';

  @override
  String get txnSearchRecordsHint => 'রেকর্ড অনুসন্ধান করুন';

  @override
  String get txnErrValidPositiveAmount => 'বৈধ ধনাত্মক পরিমাণ লিখুন।';

  @override
  String get txnNoSuppliersForAccount =>
      'এই অ্যাকাউন্টের জন্য কোনো সরবরাহকারী পাওয়া যায়নি';

  @override
  String get txnSelectCustomerLabel => 'গ্রাহক নির্বাচন করুন';

  @override
  String get txnRecordCustomerPayment => 'গ্রাহক পেমেন্ট রেকর্ড করুন';

  @override
  String get txnCustomerRecordsUnavailable => 'গ্রাহক আয়ের রেকর্ড অনুপলব্ধ';

  @override
  String get txnCustomerIdLabel => 'গ্রাহক আইডি';

  @override
  String get txnTabBankCashRegisters => 'ব্যাংক ও নগদ রেজিস্টার';

  @override
  String get txnPaymentFallback => 'পেমেন্ট';

  @override
  String get txnErrSelectValidSupplier => 'বৈধ সরবরাহকারী নির্বাচন করুন।';

  @override
  String get txnColOverduePeriod => 'বকেয়া সময়কাল';

  @override
  String txnAccountPrefix(String account) {
    return 'অ্যাকাউন্ট: $account';
  }

  @override
  String get txnColOverdueBalance => 'বকেয়া ব্যালেন্স';

  @override
  String get txnCloseSearchTooltip => 'অনুসন্ধান বন্ধ করুন';

  @override
  String get txnSelectAccountViewRegisters =>
      'ব্যাংক ও নগদ রেজিস্টার দেখতে অ্যাকাউন্ট নির্বাচন করুন।';

  @override
  String txnMissingBackendContract(String contract) {
    return 'অনুপস্থিত ব্যাকএন্ড চুক্তি: $contract';
  }

  @override
  String get txnChooseCustomerHint => 'গ্রাহক নির্বাচন করুন';

  @override
  String get txnCouldNotLoadRecorded => 'রেকর্ড করা লেনদেন লোড করা যায়নি।';

  @override
  String txnOfTotal(String total) {
    return '$total-এর মধ্যে';
  }

  @override
  String get txnTabOverdueReminders => 'বকেয়া অনুস্মারক';

  @override
  String get txnInflow => 'আগমন';

  @override
  String txnErrAmountExceedsMax(String max) {
    return 'পরিমাণ $max-এর বেশি হতে পারবে না';
  }

  @override
  String get txnColOriginalAmount => 'মূল পরিমাণ';

  @override
  String get txnErrFixHighlightedFields =>
      'অনুগ্রহ করে হাইলাইট করা ক্ষেত্রগুলি ঠিক করুন।';

  @override
  String get txnOverdueCardTitle =>
      'বকেয়া গ্রাহক অ্যাকাউন্ট অনুস্মারক (myBillBook)';

  @override
  String txnAccountNo(String number) {
    return 'অ্যাকাউন্ট নং: $number';
  }

  @override
  String get txnFailedLoadReports => 'পেমেন্ট রিপোর্ট লোড করতে ব্যর্থ হয়েছে।';

  @override
  String get txnTotalInflowUpper => 'মোট আগমন (আয়)';

  @override
  String get txnLoadingDirectory => 'যাচাইকৃত ডিরেক্টরি লোড হচ্ছে...';

  @override
  String get txnPaySupplierDesc => 'সরবরাহকারীকে করা পেমেন্ট রেকর্ড করুন';

  @override
  String get txnColDate => 'তারিখ';

  @override
  String get txnDirectoryUnavailableHelper =>
      'ডিরেক্টরি অনুসন্ধান অনুপলব্ধ। জমা দেওয়ার আগে আইডি যাচাই করুন।';

  @override
  String get txnReceivePayment => 'পেমেন্ট গ্রহণ করুন';

  @override
  String get txnColMode => 'মাধ্যম';

  @override
  String get txnColInvoiceLinkedId => 'সংযুক্ত চালান আইডি';

  @override
  String get txnErrSelectValidCustomer => 'বৈধ গ্রাহক নির্বাচন করুন।';

  @override
  String get txnColReceiptId => 'রসিদ আইডি';

  @override
  String get txnPaymentModeLabel => 'পেমেন্ট মাধ্যম';

  @override
  String get txnColCustomer => 'গ্রাহক';

  @override
  String get txnChooseSupplierHint => 'সরবরাহকারী নির্বাচন করুন';

  @override
  String get txnAvailable => 'উপলব্ধ';

  @override
  String get txnRetryTransactions => 'লেনদেন পুনরায় চেষ্টা করুন';

  @override
  String get txnColReconciliation => 'সমন্বয়';

  @override
  String get txnCurrentBalance => 'বর্তমান ব্যালেন্স:';

  @override
  String get txnNoCustomersForAccount =>
      'এই অ্যাকাউন্টের জন্য কোনো গ্রাহক পাওয়া যায়নি';

  @override
  String get txnTabExpensesOutflow => 'ব্যয় (নির্গমন)';

  @override
  String get txnErrEnterValidSupplierId => 'বৈধ সরবরাহকারী আইডি লিখুন।';

  @override
  String get txnSelectAccountBanner =>
      'পেমেন্ট রিপোর্ট লোড করতে এবং লেনদেন রেকর্ড করতে একটি অ্যাকাউন্ট নির্বাচন করুন।';

  @override
  String get txnSupplierRecordsUnavailable =>
      'সরবরাহকারী ব্যয়ের রেকর্ড অনুপলব্ধ';

  @override
  String get txnErrSubmitPayment =>
      'এই মুহূর্তে পেমেন্ট জমা দেওয়া যাচ্ছে না। অনুগ্রহ করে আবার চেষ্টা করুন।';

  @override
  String get txnNoOverdueReminders => 'কোনো বকেয়া অনুস্মারক পাওয়া যায়নি।';

  @override
  String get txnNetCashBalanceUpper => 'নিট নগদ ব্যালেন্স';

  @override
  String get txnColActions => 'কার্যক্রম';

  @override
  String get txnPaySupplier => 'সরবরাহকারীকে অর্থ প্রদান করুন';

  @override
  String get txnColReference => 'রেফারেন্স';

  @override
  String get txnSelectAccountToRecord =>
      'পেমেন্ট রেকর্ড করতে একটি অ্যাকাউন্ট নির্বাচন করুন।';

  @override
  String get txnSelectAccountShort => 'অ্যাকাউন্ট নির্বাচন করুন';

  @override
  String get txnErrEnterValidCustomerId => 'বৈধ গ্রাহক আইডি লিখুন।';

  @override
  String get txnColReminderStatus => 'অনুস্মারক স্থিতি';

  @override
  String get txnFinalizePaymentCollection => 'পেমেন্ট সংগ্রহ চূড়ান্ত করুন';

  @override
  String get txnEngineBannerUpper => 'পেমেন্ট ও নগদ প্রবাহ ইঞ্জিন';

  @override
  String get segFilterTargetMet => 'লক্ষ্য পূরণ হয়েছে';

  @override
  String get segSelectAccountBody =>
      'পৃথক লক্ষ্য ওয়ালেট লোড ও পরিচালনা করতে উপরের বারে একটি সক্রিয় অ্যাকাউন্ট নির্বাচন করুন।';

  @override
  String segWalletCreated(String name) {
    return 'ওয়ালেট \'$name\' তৈরি হয়েছে।';
  }

  @override
  String get segEmptyWalletsDesc =>
      'আলাদা উদ্দেশ্য-ভিত্তিক বাকেট সেটআপ করুন! যেমন, ভবিষ্যতের সরঞ্জাম, স্টেশনারি বা ট্যাক্স জমার জন্য ধারাবাহিকভাবে অর্থ সংরক্ষণ করুন।';

  @override
  String get segFilterInProgress => 'চলমান';

  @override
  String get segTargetAmountUpper => 'লক্ষ্য পরিমাণ (₹)';

  @override
  String get segNoSegregatedWallets => 'কোনো পৃথক করা ওয়ালেট নেই';

  @override
  String get segErrEnterPurposeItem => 'উদ্দেশ্য বা আইটেমের নাম লিখুন।';

  @override
  String get segFailedLoadWallets => 'পৃথক করা ওয়ালেট লোড করতে ব্যর্থ হয়েছে।';

  @override
  String get segDescriptionOptionalUpper => 'বিবরণ (ঐচ্ছিক)';

  @override
  String get segNoMatchingWallets => 'কোনো মিল থাকা ওয়ালেট নেই';

  @override
  String get segWalletUpdated => 'ওয়ালেট আপডেট করা হয়েছে।';

  @override
  String get segSetupPurposeWallet => 'উদ্দেশ্য ওয়ালেট সেটআপ করুন';

  @override
  String get segCloseWalletSearchTooltip => 'ওয়ালেট অনুসন্ধান বন্ধ করুন';

  @override
  String get segSavedAllocated => 'বরাদ্দকৃত সঞ্চয়';

  @override
  String get segFailedDeleteWallet => 'ওয়ালেট মুছতে ব্যর্থ হয়েছে।';

  @override
  String get segTargetAccomplishmentUpper => 'লক্ষ্য অর্জন';

  @override
  String segWalletsCount(int count) {
    return '$count ওয়ালেট';
  }

  @override
  String get segErrValidTargetAmount => '₹0-এর বেশি বৈধ লক্ষ্য পরিমাণ লিখুন।';

  @override
  String segFundsAddedTo(String name) {
    return '$name-এ তহবিল যোগ করা হয়েছে।';
  }

  @override
  String segClaimedFromSuccess(String name, String amount) {
    return '$name থেকে $amount দাবি করা হয়েছে।';
  }

  @override
  String get segSetupTargetWallet => 'লক্ষ্য ওয়ালেট সেটআপ করুন';

  @override
  String get segNoAllocatedFunds => 'দাবি করার জন্য কোনো বরাদ্দকৃত তহবিল নেই।';

  @override
  String get segLocked => 'লক করা';

  @override
  String segClaimGoalConfirm(String name, String amount) {
    return '\"$name\" থেকে $amount আপনার সাধারণ ব্যালেন্সে ফিরিয়ে নেবেন?';
  }

  @override
  String get segClaimGoalTitle => 'লক্ষ্য তহবিল দাবি করবেন?';

  @override
  String get segAllocationLedger => 'বরাদ্দ খতিয়ান';

  @override
  String get segFailedUpdateWallet => 'ওয়ালেট আপডেট করতে ব্যর্থ হয়েছে।';

  @override
  String segTargetDateMet(String date) {
    return 'লক্ষ্য তারিখ: $date · লক্ষ্য পূরণ হয়েছে';
  }

  @override
  String get segActivateIsolatedContainer => 'পৃথক কন্টেইনার সক্রিয় করুন';

  @override
  String get segEditWallet => 'ওয়ালেট সম্পাদনা করুন';

  @override
  String get segAddCash => 'নগদ যোগ করুন';

  @override
  String get segTargetWalletsActive => 'সক্রিয় লক্ষ্য ওয়ালেট';

  @override
  String segWalletDeleted(String name) {
    return 'ওয়ালেট \'$name\' মুছে ফেলা হয়েছে।';
  }

  @override
  String get segUnableLoadHistory => 'বরাদ্দ ইতিহাস লোড করা যাচ্ছে না।';

  @override
  String get segTargetCapAmountUpper => 'লক্ষ্য সর্বোচ্চ পরিমাণ (INR)';

  @override
  String segTargetDateDueToday(String date) {
    return 'লক্ষ্য তারিখ: $date · আজ শেষ দিন';
  }

  @override
  String get segGoalCompletionTarget => 'লক্ষ্য পূরণের টার্গেট';

  @override
  String get segTransferredFromStandard =>
      'সাধারণ ব্যালেন্স থেকে অর্থ স্থানান্তর করা হয়।';

  @override
  String get segTreasuryActiveUpper => 'ট্রেজারি সক্রিয়';

  @override
  String get segExecutePush => 'স্থানান্তর কার্যকর করুন';

  @override
  String get segTargetDateExpiryUpper =>
      'লক্ষ্য তারিখ (মেয়াদ শেষ হওয়ার তারিখ)';

  @override
  String get segRecorded => 'রেকর্ডকৃত';

  @override
  String get segTitle => 'পৃথকীকরণ ওয়ালেট';

  @override
  String get segEditGoalWallet => 'লক্ষ্য ওয়ালেট সম্পাদনা করুন';

  @override
  String get segErrEnterWalletName => 'ওয়ালেটের নাম লিখুন।';

  @override
  String get segTotalIsolatedFunds => 'মোট পৃথকীকৃত তহবিল';

  @override
  String get segBadgeTargetMetUpper => '🎯 লক্ষ্য পূরণ';

  @override
  String get segBadgeGrowingUpper => '🌱 বাড়ছে';

  @override
  String get segNoAllocationsYet => 'এখনও কোনো বরাদ্দ রেকর্ড করা হয়নি।';

  @override
  String segSavedProgress(String saved, String target) {
    return 'সঞ্চয়: $saved / $target';
  }

  @override
  String get segTotalIsolated => 'মোট পৃথকীকৃত';

  @override
  String get segClaimGoalBtn => 'লক্ষ্য দাবি করুন!';

  @override
  String get segErrValidAmountPositive => '₹0-এর বেশি বৈধ পরিমাণ লিখুন';

  @override
  String get segDeleteWalletTitle => 'লক্ষ্য ওয়ালেট মুছবেন?';

  @override
  String get segTargetingWalletUpper => 'লক্ষ্য ওয়ালেট';

  @override
  String get segSubtitle =>
      'নির্দিষ্ট ব্যবসায়িক প্রয়োজনের জন্য তহবিল আলাদা ও সুরক্ষিত রাখতে লক্ষ্য-ভিত্তিক ওয়ালেট তৈরি করুন।';

  @override
  String get segHintBriefRationale => 'এই পৃথকীকরণের সংক্ষিপ্ত কারণ...';

  @override
  String get segPurposeItemNameUpper => 'উদ্দেশ্য / আইটেমের নাম';

  @override
  String get segTargetAccomplishment => 'লক্ষ্য অর্জন';

  @override
  String get segAllocationValueUpper => 'বরাদ্দ মূল্য (INR)';

  @override
  String get segSearchWalletsHint => 'উদ্দেশ্য ওয়ালেট খুঁজুন';

  @override
  String get segHintPurposeItem => 'যেমন অফিস প্রিন্টার, ভবিষ্যৎ স্টক';

  @override
  String get segTargetWalletsActiveUpper => 'সক্রিয় লক্ষ্য ওয়ালেট';

  @override
  String get segErrCreateWallet =>
      'ওয়ালেট তৈরি করা যাচ্ছে না। অনুগ্রহ করে আবার চেষ্টা করুন।';

  @override
  String get segFilterAllContainers => 'সব কন্টেইনার';

  @override
  String segTargetDateLabel(String date) {
    return 'লক্ষ্য তারিখ: $date';
  }

  @override
  String segDeleteWalletConfirm(String name) {
    return '\"$name\" মুছবেন? এই কাজটি পূর্বাবস্থায় ফেরানো যাবে না।';
  }

  @override
  String get segErrValidPositiveAmount => 'বৈধ ধনাত্মক পরিমাণ লিখুন।';

  @override
  String get segSearchWalletsTooltip => 'ওয়ালেট খুঁজুন';

  @override
  String get segEngineBannerUpper => 'উদ্দেশ্য ওয়ালেট ও রিজার্ভ';

  @override
  String get segFilterClaimed => 'দাবি করা হয়েছে';

  @override
  String get segChooseTargetDateTooltip => 'লক্ষ্য তারিখ নির্বাচন করুন';

  @override
  String get segTotalIsolatedFundsUpper => 'মোট পৃথকীকৃত তহবিল';

  @override
  String get segSelectedWalletUpper => 'নির্বাচিত ওয়ালেট';

  @override
  String get segNoWalletsMatchFilter =>
      'এই ফিল্টারের সাথে কোনো ওয়ালেট মেলেনি।';

  @override
  String get segTargetCeiling => 'লক্ষ্য সীমা';

  @override
  String get segProcessing => 'প্রক্রিয়াধীন...';

  @override
  String get segDescriptiveNotesUpper => 'বর্ণনামূলক নোট';

  @override
  String segTargetDateDaysRemaining(String date, int days) {
    return 'লক্ষ্য তারিখ: $date · $days দিন বাকি';
  }

  @override
  String get segClaimGoalFailed =>
      'লক্ষ্য দাবি করতে ব্যর্থ হয়েছে। অনুগ্রহ করে আবার চেষ্টা করুন।';

  @override
  String get segTransactionFailed =>
      'লেনদেন ব্যর্থ হয়েছে। অনুগ্রহ করে আবার চেষ্টা করুন।';

  @override
  String get segFundSegregationTitle => 'তহবিল পৃথকীকরণ';

  @override
  String get segBadgeClaimedUpper => 'দাবি করা হয়েছে';

  @override
  String get segWalletNameUpper => 'ওয়ালেটের নাম';

  @override
  String get segWalletDetailsTooltip => 'ওয়ালেটের বিবরণ';

  @override
  String get segGoalCompletionTargetUpper => 'লক্ষ্য পূরণের টার্গেট';

  @override
  String get segErrChooseTargetDate => 'লক্ষ্য তারিখ নির্বাচন করুন।';

  @override
  String get segAllocationHistoryUpper => 'বরাদ্দ ইতিহাস';

  @override
  String get splitPermViewDesc => 'খরচ ও ব্যালেন্স দেখতে পারেন';

  @override
  String splitParticipantsCountUpper(int count) {
    return 'অংশগ্রহণকারী ($count)';
  }

  @override
  String get splitDesignatedPermissionUpper => 'নির্ধারিত অ্যাক্সেস অনুমতি';

  @override
  String get splitPairSaved => 'পেয়ার / কম্বাইন সংরক্ষিত হয়েছে।';

  @override
  String get splitCreateTicketTitle => 'স্প্লিট টিকিট তৈরি করুন';

  @override
  String splitSettledAmount(String amount) {
    return 'নিষ্পত্তিকৃত: $amount';
  }

  @override
  String get splitSortRecent => 'সাম্প্রতিক';

  @override
  String get splitEditSplitTicket => 'স্প্লিট টিকিট সম্পাদনা করুন';

  @override
  String get splitUnpinTicket => 'টিকিট আনপিন করুন';

  @override
  String get splitErrUpdateTicket => 'টিকিট আপডেট করতে ব্যর্থ হয়েছে।';

  @override
  String splitRemovedFromTicket(String name) {
    return '$name-কে টিকিট থেকে সরানো হয়েছে।';
  }

  @override
  String splitSettlementsCountUpper(int count) {
    return 'নিষ্পত্তি ($count)';
  }

  @override
  String get splitSupportsFormats =>
      'PNG, JPG, WEBP, বা PDF (২০MB পর্যন্ত) সমর্থিত';

  @override
  String get splitDescriptionLabel => 'বিবরণ';

  @override
  String get splitCustomSettlementTitle => 'কাস্টম খরচ নিষ্পত্তি';

  @override
  String get splitPaymentHandlerRequired =>
      'পেমেন্ট হ্যান্ডলার (যৌথ পেমেন্ট পরিচালনা করেন) *';

  @override
  String splitJoinedTitle(String title) {
    return '\"$title\"-এ যোগ দিয়েছেন।';
  }

  @override
  String splitPendingCount(int count) {
    return 'অমীমাংসিত ($count)';
  }

  @override
  String get splitWhoPaid => 'কে পরিশোধ করেছেন?';

  @override
  String get splitSettlementFlowUpper => 'নিষ্পত্তি প্রবাহ';

  @override
  String splitSelectExpensePaidByUpper(String name) {
    return '$name দ্বারা পরিশোধিত খরচ নির্বাচন করুন';
  }

  @override
  String get splitTotalSpentUpper => 'মোট ব্যয়';

  @override
  String get splitDeleteTicket => 'টিকিট মুছুন';

  @override
  String splitSearchGroupsHint(int count) {
    return '$count গ্রুপ, টিকিট খুঁজুন...';
  }

  @override
  String get splitHintParticipantKarthik => 'অংশগ্রহণকারীর নাম (যেমন কার্তিক)';

  @override
  String get splitIndividualBalancesUpper => 'ব্যক্তিগত ব্যালেন্স';

  @override
  String get splitErrValidBnxEmail => 'বৈধ @bnxmail.com ইমেল ঠিকানা লিখুন।';

  @override
  String get splitErrPasswordMin4 => 'পাসওয়ার্ড কমপক্ষে ৪ অক্ষরের হতে হবে।';

  @override
  String get splitBackToAllTickets => 'সব টিকিটে ফিরে যান';

  @override
  String get splitSortAmount => 'পরিমাণ';

  @override
  String get splitInviteShort => '+ আমন্ত্রণ';

  @override
  String get splitFilterSortGroups => 'গ্রুপ ফিল্টার ও সাজান';

  @override
  String get splitSettlementBadge => 'নিষ্পত্তি';

  @override
  String get splitSearchTicketsHint => 'স্প্লিট টিকিট খুঁজুন...';

  @override
  String get splitSubtitle =>
      'যৌথ বিল ভাগ করুন, খরচ ট্র্যাক করুন এবং দলের সদস্যদের সাথে ব্যালেন্স সহজ করুন।';

  @override
  String get splitErrSelectHandler => 'পেমেন্ট হ্যান্ডলার নির্বাচন করুন।';

  @override
  String get splitLoggedExpensesUpper => 'নথিভুক্ত খরচ';

  @override
  String splitRecordedSettlementOf(String amount) {
    return '$amount-এর নিষ্পত্তি রেকর্ড করা হয়েছে।';
  }

  @override
  String get splitSharesAllocationsUpper => 'শেয়ার বরাদ্দ';

  @override
  String get splitCreatorAdmin => 'নির্মাতা ও অ্যাডমিন';

  @override
  String get splitHintFamilyCouple => 'যেমন পরিবার, দম্পতি, রুমমেট';

  @override
  String get splitPairCombineNameOptional => 'পেয়ার / কম্বাইন নাম (ঐচ্ছিক)';

  @override
  String splitTypeLabel(String type) {
    return '$type ভাগ';
  }

  @override
  String splitMembersCount(int count) {
    return '$count সদস্য';
  }

  @override
  String get splitSortName => 'নাম';

  @override
  String get splitErrPasswordsMismatch => 'পাসওয়ার্ডগুলি মেলে না।';

  @override
  String splitTicketCreated(String title) {
    return 'স্প্লিট টিকিট \'$title\' তৈরি হয়েছে।';
  }

  @override
  String splitPinnedCount(int count) {
    return 'পিন করা ($count)';
  }

  @override
  String splitChargedPaidLine(String charged, String paid) {
    return 'ধার্য $charged, পরিশোধিত $paid';
  }

  @override
  String get splitSavePairCombine => 'পেয়ার / কম্বাইন সংরক্ষণ করুন';

  @override
  String get splitTicketTitleHint => 'টিকিটের শিরোনাম';

  @override
  String get splitNoActiveTicketsDesc =>
      'সহকর্মীদের সাথে যৌথ খরচ ট্র্যাক করতে নতুন স্প্লিট টিকিট তৈরি করুন।';

  @override
  String get splitFillShareAmount => 'শেয়ারের পরিমাণ পূরণ করুন';

  @override
  String get splitErrSelect2Members =>
      'একত্রিত করতে ২ বা ততোধিক সদস্য নির্বাচন করুন।';

  @override
  String get splitSettlementRemoved => 'নিষ্পত্তি সরানো হয়েছে।';

  @override
  String get splitMakeAdmin => 'অ্যাডমিন করুন';

  @override
  String get splitInviteMemberTitle => 'স্প্লিটে সদস্যকে আমন্ত্রণ জানান';

  @override
  String get splitHintRahulSharma => 'যেমন রাহুল শর্মা';

  @override
  String get splitCopyStatementSummary => 'স্টেটমেন্ট সারাংশ কপি করুন';

  @override
  String get splitExpenseAdded => 'খরচ যোগ করা হয়েছে।';

  @override
  String get splitExpenseRemoved => 'খরচ সরানো হয়েছে।';

  @override
  String get splitNoExpensesRecordedYet => 'এখনও কোনো খরচ রেকর্ড করা হয়নি';

  @override
  String splitCurrencyGroupUpper(String currency) {
    return '$currency গ্রুপ';
  }

  @override
  String get splitHintMin4Chars => 'কমপক্ষে ৪ অক্ষর লিখুন';

  @override
  String get splitPinToTop => 'শীর্ষে পিন করুন';

  @override
  String get splitAllAllocationsMatch =>
      'সমস্ত বরাদ্দ মোট পরিমাণের সাথে পুরোপুরি মিলেছে!';

  @override
  String get splitTicketTitleUpper => 'টিকিটের শিরোনাম';

  @override
  String get splitSelectAccountBody =>
      'স্প্লিট খরচ লোড ও পরিচালনা করতে উপরের বারে একটি সক্রিয় অ্যাকাউন্ট নির্বাচন করুন।';

  @override
  String get splitNoExpensesDesc =>
      'এই স্প্লিট টিকিটে ডিনার, ভ্রমণ খরচ বা টিম বিল রেকর্ড করতে \"+ খরচ যোগ করুন\" ক্লিক করুন।';

  @override
  String get splitSettle => 'নিষ্পত্তি';

  @override
  String get splitErrEnterTicketTitle => 'অনুগ্রহ করে টিকিটের শিরোনাম লিখুন।';

  @override
  String get splitNormalDownload => 'সাধারণ ডাউনলোড';

  @override
  String get splitMemberNameOptionalUpper => 'সদস্যের নাম (ঐচ্ছিক)';

  @override
  String get splitPermEditDesc => 'খরচ রেকর্ড ও যোগ করতে পারেন';

  @override
  String get splitPreparing => 'প্রস্তুত হচ্ছে...';

  @override
  String get splitShareWhatsApp => 'WhatsApp-এ শেয়ার করুন';

  @override
  String get splitErrFailedAddExpense => 'খরচ যোগ করতে ব্যর্থ হয়েছে।';

  @override
  String get splitHintGoaTrip => 'যেমন গোয়া ট্রিপ, অফিস লাঞ্চ স্প্লিট';

  @override
  String get splitFailedLoadTickets => 'স্প্লিট টিকিট লোড করতে ব্যর্থ হয়েছে।';

  @override
  String get splitPairCombineMembersTitle => 'সদস্যদের পেয়ার / কম্বাইন করুন';

  @override
  String splitCappedAtDebt(String debt) {
    return 'ঋণগ্রহীতার নিট বকেয়া ঋণে ($debt) সীমাবদ্ধ';
  }

  @override
  String get splitMemberPermsUpdated => 'সদস্যের অনুমতি আপডেট করা হয়েছে।';

  @override
  String get splitFilterSortTooltip => 'ফিল্টার ও সাজান';

  @override
  String get splitEditExpenseTitle => 'খরচ সম্পাদনা করুন';

  @override
  String get splitHintDinnerUber => 'যেমন ডিনার, উবার, ফ্লাইট টিকিট';

  @override
  String get splitNoSettlementsYet => 'এখনও কোনো নিষ্পত্তি রেকর্ড করা হয়নি';

  @override
  String get splitAcceptAndJoin => 'গ্রহণ করে যোগ দিন';

  @override
  String get splitExpenseUpdated => 'খরচ আপডেট করা হয়েছে।';

  @override
  String splitActiveParenCount(int count) {
    return 'সক্রিয় ($count)';
  }

  @override
  String get splitNoActiveTickets => 'কোনো সক্রিয় স্প্লিট টিকিট নেই';

  @override
  String get splitErrEnterValidAmount => 'বৈধ পরিমাণ লিখুন।';

  @override
  String get splitNewTicket => 'নতুন স্প্লিট টিকিট';

  @override
  String get splitShareAllocationsUpper => 'শেয়ার বরাদ্দ';

  @override
  String get splitJoined => 'যোগ দিয়েছেন';

  @override
  String get splitPasswordProtectedSub =>
      'আপনার ব্রাউজারে স্থানীয়ভাবে এনক্রিপ্ট করুন। খুলতে এই পাসওয়ার্ড প্রয়োজন।';

  @override
  String get splitSortedByPrefix => 'সাজানো হয়েছে: ';

  @override
  String get splitTitle => 'স্প্লিটওয়াইজ ও কালেক্ট';

  @override
  String splitInvitationResentTo(String email) {
    return '$email-এ আমন্ত্রণ পুনরায় পাঠানো হয়েছে।';
  }

  @override
  String get splitPairCombineDesc =>
      'একজন ব্যক্তি ২+ সদস্যের পেমেন্ট পরিচালনা করেন; চূড়ান্ত ভাগ তাদের মধ্যে সমানভাবে বণ্টিত হয়।';

  @override
  String get splitTicketDeleted => 'টিকিট মুছে ফেলা হয়েছে।';

  @override
  String get splitTicketUpdated => 'টিকিট আপডেট করা হয়েছে।';

  @override
  String splitPaidBy(String name) {
    return '$name পরিশোধ করেছেন';
  }

  @override
  String get splitFilterExpensesHint => 'খরচ ফিল্টার করুন...';

  @override
  String get splitViewOnly => 'শুধুমাত্র দেখা';

  @override
  String get splitSendInvitation => 'আমন্ত্রণ পাঠান';

  @override
  String splitErrExceedsDebt(String debt) {
    return 'পরিমাণ বকেয়া ঋণের ($debt) বেশি হতে পারবে না।';
  }

  @override
  String get splitMemberShareUpper => 'সদস্যের অংশ';

  @override
  String get splitErrUpdateExpense => 'খরচ আপডেট করা যায়নি।';

  @override
  String splitAcceptedInviteFor(String name) {
    return '$name-এর আমন্ত্রণ গৃহীত হয়েছে।';
  }

  @override
  String get splitErrRecordSettlement =>
      'নিষ্পত্তি রেকর্ড করা যায়নি। অনুগ্রহ করে আবার চেষ্টা করুন।';

  @override
  String splitDeclinedCount(int count) {
    return 'প্রত্যাখ্যাত ($count)';
  }

  @override
  String get splitRecordExpenseTitle => 'খরচ রেকর্ড করুন';

  @override
  String get splitEquallyBtn => 'সমানভাবে ভাগ করুন';

  @override
  String get splitAcceptOnBehalf => 'পক্ষে গ্রহণ করুন';

  @override
  String get splitAddExpenseBtn => 'খরচ যোগ করুন';

  @override
  String get splitNormalDownloadSub => 'মূল নথি ডাউনলোড করুন।';

  @override
  String get splitStrictlyBnxmail => 'শুধুমাত্র @bnxmail.com';

  @override
  String get splitHintParticipantJohn => 'অংশগ্রহণকারীর নাম (যেমন জন ডো)';

  @override
  String get splitErrSelectWhoPaid => 'কে পরিশোধ করেছেন তা নির্বাচন করুন।';

  @override
  String splitDeclinedTitle(String title) {
    return '\"$title\" প্রত্যাখ্যান করা হয়েছে।';
  }

  @override
  String get splitRecordSettlement => 'নিষ্পত্তি রেকর্ড করুন';

  @override
  String get splitMemberEmailUpper =>
      'সদস্যের ইমেল ঠিকানা (@BNXMAIL.COM আবশ্যক)';

  @override
  String get splitErrValidAmountGtZero => '₹0-এর বেশি বৈধ পরিমাণ লিখুন।';

  @override
  String get splitCustomizeSharesBtn => 'শেয়ার কাস্টমাইজ করুন';

  @override
  String get splitSimplifiedDebtsUpper => 'সরলীকৃত ঋণ';

  @override
  String get splitSetPasswordUpper => 'পাসওয়ার্ড সেট করুন *';

  @override
  String get splitOnlyBnxAllowed =>
      'শুধুমাত্র @bnxmail.com ইমেল ঠিকানা অনুমোদিত।';

  @override
  String splitSettledCount(int count) {
    return 'নিষ্পত্তিকৃত ($count)';
  }

  @override
  String get splitAmountInrLabel => 'পরিমাণ (₹)';

  @override
  String get splitGroupCurrencyUpper => 'গ্রুপ মুদ্রা';

  @override
  String get splitErrDownloadPdf => 'PDF ডাউনলোড করতে ব্যর্থ হয়েছে।';

  @override
  String get splitConfirmPasswordUpper => 'পাসওয়ার্ড নিশ্চিত করুন *';

  @override
  String get splitInviteMemberBtn => '+ সদস্য আমন্ত্রণ';

  @override
  String get splitPairCombine => 'পেয়ার / কম্বাইন';

  @override
  String get splitResendInvite => 'আমন্ত্রণ পুনরায় পাঠান';

  @override
  String splitTotalWithDate(String amount, Object date) {
    return 'মোট: $amount • $date';
  }

  @override
  String get splitErrEnterBothNameEmail =>
      'অংশগ্রহণকারীর নাম এবং @bnxmail.com ইমেল উভয়ই লিখুন।';

  @override
  String get splitAllSettledForExpense =>
      'এই খরচের সমস্ত ব্যালেন্স নিষ্পত্তি হয়েছে';

  @override
  String get splitErrSettlementPositive =>
      '₹0-এর বেশি বৈধ নিষ্পত্তি পরিমাণ লিখুন।';

  @override
  String get splitSelectMembersFirst => 'প্রথমে সদস্য নির্বাচন করুন';

  @override
  String get splitErrEnterDesc => 'বিবরণ লিখুন।';

  @override
  String splitMembersBalancesCount(int count) {
    return 'সদস্য ও ব্যালেন্স ($count)';
  }

  @override
  String splitRequestRole(String role) {
    return 'স্প্লিট অনুরোধ: $role';
  }

  @override
  String get splitSecureDownload => 'নিরাপদ ডাউনলোড';

  @override
  String get splitShareStatement => 'স্টেটমেন্ট শেয়ার করুন';

  @override
  String get splitCustomSettlementSub =>
      'একটি নির্দিষ্ট ক্রয়ের সাথে যুক্ত ঋণ নিষ্পত্তি করুন';

  @override
  String get splitOptionalDetails => 'ঐচ্ছিক বিবরণ';

  @override
  String get splitMemberSingular => 'সদস্য';

  @override
  String get splitSelect2MoreMembers =>
      'একত্রিত করতে ২ বা ততোধিক সদস্য নির্বাচন করুন *';

  @override
  String splitAllBalancesSimplified(int count) {
    return '$countটি খরচের সমস্ত ব্যালেন্স সহজ করা হয়েছে';
  }

  @override
  String get splitPermAdminDesc => 'সম্পূর্ণ অ্যাডমিন অ্যাক্সেস ও নিয়ন্ত্রণ';

  @override
  String get splitSplittingProtocol => 'ভাগ করার পদ্ধতি';

  @override
  String splitRemainingToAllocate(String amount) {
    return 'বরাদ্দের বাকি: ₹$amount';
  }

  @override
  String get splitShareEmail => 'ইমেলের মাধ্যমে শেয়ার করুন';

  @override
  String get splitOwnerAdmin => 'মালিক ও অ্যাডমিন';

  @override
  String get splitAddParticipantFirst =>
      'খরচ রেকর্ড করার আগে এই টিকিটে একজন অংশগ্রহণকারী যোগ করুন।';

  @override
  String get splitErrEnterExpenseDesc => 'খরচের বিবরণ লিখুন।';

  @override
  String get splitPasswordProtectedDownload => 'পাসওয়ার্ড সুরক্ষিত ডাউনলোড';

  @override
  String get splitStatus => 'স্থিতি';

  @override
  String get splitTotalGroupOutlayUpper => 'মোট গ্রুপ ব্যয়';

  @override
  String get splitErrCreateTicket =>
      'স্প্লিট টিকিট তৈরি করতে ব্যর্থ হয়েছে। অনুগ্রহ করে আবার চেষ্টা করুন।';

  @override
  String get splitLogExpense => 'খরচ নথিভুক্ত করুন';

  @override
  String get splitSettlementRecorded => 'নিষ্পত্তি রেকর্ড করা হয়েছে।';

  @override
  String get splitStatementCopied =>
      'স্টেটমেন্ট সারাংশ ক্লিপবোর্ডে কপি করা হয়েছে!';

  @override
  String get splitMoreSharingOptions => 'আরও শেয়ারিং বিকল্প';

  @override
  String get splitParticipantAlreadyAdded =>
      'অংশগ্রহণকারী ইতিমধ্যে যোগ করা হয়েছে।';

  @override
  String splitGroupsCount(int count) {
    return '$count গ্রুপ';
  }

  @override
  String get splitReset => 'রিসেট';

  @override
  String get splitAesNote =>
      'AES-256 দিয়ে স্থানীয়ভাবে এনক্রিপ্ট করা। পাসওয়ার্ড কোনো সার্ভারে সংরক্ষণ বা পাঠানো হয় না।';

  @override
  String get splitCustomPay => 'কাস্টম পে';

  @override
  String get splitAdminCreatorUpper => 'অ্যাডমিন / নির্মাতা';

  @override
  String get splitOutstandingDebtUpper => 'বকেয়া ঋণ';

  @override
  String get splitDownloadDocument => 'নথি ডাউনলোড করুন';

  @override
  String get splitEqualSplit => 'সমান ভাগ';

  @override
  String get splitCreateTicketBtn => 'টিকিট তৈরি করুন';

  @override
  String get splitUploadReceiptPrompt =>
      'চালান / রসিদের কপি আপলোড করতে ক্লিক করুন';

  @override
  String get splitSettlementAmountUpper => 'নিষ্পত্তির পরিমাণ (₹)';

  @override
  String get splitNoExpensesFound => 'কোনো খরচ পাওয়া যায়নি';

  @override
  String get splitAttachExpensesUpper => 'আপনার খরচ সংযুক্ত করুন';

  @override
  String get splitNoDescProvided => 'কোনো বিবরণ দেওয়া হয়নি।';

  @override
  String get splitErrTicketTitleRequired => 'টিকিটের শিরোনাম প্রয়োজন।';

  @override
  String get splitMemberPlural => 'সদস্য';

  @override
  String get splitYou => 'আপনি';

  @override
  String splitOwes(String from, String to) {
    return '$from → $to-কে দেবেন';
  }

  @override
  String get splitEditTicket => 'টিকিট সম্পাদনা করুন';

  @override
  String get splitSortBy => 'সাজান';

  @override
  String get splitHintReenterPass => 'পাসওয়ার্ড পুনরায় লিখুন';

  @override
  String splitAllCount(int count) {
    return 'সব ($count)';
  }

  @override
  String splitSessionsCount(int count) {
    return '$count সেশন';
  }

  @override
  String get splitExpenseDescription => 'খরচের বিবরণ';

  @override
  String get splitDescriptionUpper => 'বিবরণ';

  @override
  String get splitEditAccess => 'সম্পাদনা অ্যাক্সেস';

  @override
  String get reportTitle => 'আর্থিক প্রতিবেদন';

  @override
  String get reportSubtitle =>
      'আপনার ব্যক্তিগত অর্থ, ব্যয়, সঞ্চয়, বিনিয়োগ এবং আর্থিক প্রতিশ্রুতির সম্পূর্ণ বিবরণ।';

  @override
  String get reportTotalExpenses => 'মোট ব্যয়';

  @override
  String get reportNetSavings => 'নিট সঞ্চয়';

  @override
  String get reportNetSavingsUpper => 'নিট সঞ্চয়';

  @override
  String get reportAllReports => 'সব প্রতিবেদন';

  @override
  String get reportCatIncomeExpenses => 'আয় ও ব্যয়';

  @override
  String get reportCatFinancialPlanning => 'আর্থিক পরিকল্পনা';

  @override
  String get reportCatInvestments => 'বিনিয়োগ';

  @override
  String get reportCatTaxDeductions => 'কর ও ছাড়';

  @override
  String get reportCatPaymentsTransactions => 'পেমেন্ট ও লেনদেন';

  @override
  String get reportCatPurchasesLoyalty => 'ক্রয় ও লয়্যালটি';

  @override
  String get reportCatRenewalsBills => 'নবায়ন ও বিল';

  @override
  String get reportViewReportArrow => 'প্রতিবেদন দেখুন →';

  @override
  String get reportIncomeStatementTitle => 'আয় বিবরণী';

  @override
  String get reportIncomeStatementDesc =>
      'উৎস, বিভাগ, তারিখ, পেমেন্ট পদ্ধতি এবং পরিমাণসহ বিস্তারিত আয়ের রেকর্ড।';

  @override
  String get reportExpenseStatementTitle => 'ব্যয় বিবরণী';

  @override
  String get reportExpenseStatementDesc =>
      'উৎস, বিভাগ, তারিখ, পেমেন্ট পদ্ধতি এবং পরিমাণসহ বিস্তারিত ব্যয়ের রেকর্ড।';

  @override
  String get reportIncomeVsExpenseTitle => 'আয় বনাম ব্যয়';

  @override
  String get reportIncomeVsExpenseDesc =>
      'মোট আয়, মোট ব্যয় এবং অবশিষ্ট সঞ্চয়ের তুলনা করুন।';

  @override
  String get reportCategoryExpensesTitle => 'বিভাগ অনুযায়ী ব্যয়';

  @override
  String get reportCategoryExpensesDesc =>
      'বিভাগ অনুযায়ী গোষ্ঠীবদ্ধ ব্যয় বিশ্লেষণ করুন।';

  @override
  String get reportIncomeSourceTitle => 'আয়ের উৎস বিশ্লেষণ';

  @override
  String get reportIncomeSourceDesc =>
      'বিভিন্ন আয়ের উৎস থেকে অর্জিত আয় বিশ্লেষণ করুন।';

  @override
  String get reportAccountBalanceTitle => 'অ্যাকাউন্ট ব্যালেন্স প্রতিবেদন';

  @override
  String get reportAccountBalanceDesc =>
      'অ্যাকাউন্ট অনুযায়ী ব্যালেন্স এবং মোট উপলব্ধ ব্যালেন্স দেখান।';

  @override
  String get reportBudgetVsActualTitle => 'বাজেট বনাম প্রকৃত ব্যয়';

  @override
  String get reportBudgetVsActualDesc =>
      'বরাদ্দকৃত বাজেটের সাথে প্রকৃত ব্যয় এবং অবশিষ্ট বাজেটের তুলনা করুন।';

  @override
  String get reportSavingsReportTitle => 'সঞ্চয় প্রতিবেদন';

  @override
  String get reportSavingsReportDesc =>
      'আয়, ব্যয়, নিট সঞ্চয় এবং সঞ্চয়ের প্রবণতা বিশ্লেষণ করুন।';

  @override
  String get reportGoalsReportTitle => 'আর্থিক লক্ষ্য প্রতিবেদন';

  @override
  String get reportGoalsReportDesc =>
      'লক্ষ্য পরিমাণ, সঞ্চিত পরিমাণ, অবশিষ্ট পরিমাণ এবং সমাপ্তির অগ্রগতি দেখান।';

  @override
  String get reportNetWorthReportTitle => 'নিট সম্পদ প্রতিবেদন';

  @override
  String get reportNetWorthReportDesc =>
      'সম্পদ, দায় এবং গণনাকৃত নিট সম্পদ দেখান।';

  @override
  String get reportInvestmentPortfolioDesc =>
      'বিনিয়োগ হোল্ডিং, বিনিয়োগকৃত পরিমাণ এবং বর্তমান মূল্য দেখান।';

  @override
  String get reportInvestmentPerfTitle => 'বিনিয়োগের কর্মক্ষমতা';

  @override
  String get reportInvestmentPerfDesc =>
      'বিনিয়োগের লাভ, ক্ষতি, রিটার্ন এবং পূর্ববর্তী কর্মক্ষমতা দেখান।';

  @override
  String get reportTaxDeductionsTitle => 'কর ও ছাড় প্রতিবেদন';

  @override
  String get reportTaxDeductionsDesc =>
      'মোট বার্ষিক আয়, কর ব্যবস্থা, যোগ্য ছাড়, করযোগ্য আয় এবং আনুমানিক কর দেখান।';

  @override
  String get reportTdsTaxTitle => 'TDS ও কর পরিশোধ প্রতিবেদন';

  @override
  String get reportTdsTaxDesc =>
      'TDS, অগ্রিম কর, স্ব-মূল্যায়ন কর, মোট প্রদত্ত কর, বকেয়া ও সম্ভাব্য রিফান্ড দেখান।';

  @override
  String get reportTransactionStatementTitle => 'লেনদেন বিবরণী';

  @override
  String get reportTransactionStatementDesc =>
      'বিস্তারিত লেনদেনের রেকর্ড এবং পেমেন্ট তথ্য দেখান।';

  @override
  String get reportReceivablesTitle => 'প্রাপ্য প্রতিবেদন';

  @override
  String get reportReceivablesDesc =>
      'প্রাপ্য পরিমাণ, প্রাপ্ত পরিমাণ এবং বকেয়া ব্যালেন্স দেখান।';

  @override
  String get reportPayablesTitle => 'প্রদেয় প্রতিবেদন';

  @override
  String get reportPayablesDesc =>
      'প্রদেয় পরিমাণ, পরিশোধিত পরিমাণ এবং বকেয়া ব্যালেন্স দেখান।';

  @override
  String get reportPersonalLendingTitle => 'ব্যক্তিগত ঋণ বিবরণী';

  @override
  String get reportPersonalLendingDesc =>
      'ব্যক্তিগত ঋণ দেওয়া, নেওয়া, পরিশোধ এবং বকেয়া ব্যালেন্স দেখান।';

  @override
  String get reportSplitCollectTitle => 'স্প্লিট ও কালেক্ট প্রতিবেদন';

  @override
  String get reportSplitCollectDesc =>
      'ভাগ করা ব্যয়, অংশগ্রহণকারীদের অবদান, সংগৃহীত পরিমাণ এবং মুলতুবি নিষ্পত্তি দেখান।';

  @override
  String get reportPurchaseHistoryTitle => 'ক্রয়ের ইতিহাস';

  @override
  String get reportPurchaseHistoryDesc =>
      'ক্রয়ের রেকর্ড, দোকানের বিবরণ, চালানের তথ্য এবং ক্রয়ের পরিমাণ দেখান।';

  @override
  String get reportLoyaltyPointsTitle => 'লয়্যালটি পয়েন্ট প্রতিবেদন';

  @override
  String get reportLoyaltyPointsDesc =>
      'অর্জিত, ব্যবহৃত এবং উপলব্ধ লয়্যালটি পয়েন্ট দেখান।';

  @override
  String get reportRenewalStatusTitle => 'নবায়ন স্থিতি প্রতিবেদন';

  @override
  String get reportRenewalStatusDesc =>
      'সক্রিয়, শীঘ্রই মেয়াদ শেষ হওয়া এবং মেয়াদোত্তীর্ণ নবায়নের রেকর্ড দেখান।';

  @override
  String get reportUpcomingRenewalTitle => 'আসন্ন নবায়ন খরচ';

  @override
  String get reportUpcomingRenewalDesc =>
      'আসন্ন নবায়ন, নবায়নের তারিখ এবং প্রত্যাশিত খরচ দেখান।';

  @override
  String get reportBillsScheduledTitle => 'বিল ও নির্ধারিত পেমেন্ট';

  @override
  String get reportBillsScheduledDesc =>
      'আসন্ন বিল, নির্ধারিত পেমেন্ট, সম্পন্ন পেমেন্ট এবং বকেয়া পরিমাণ দেখান।';

  @override
  String get reportFinanceAnalytics => 'ফাইন্যান্স অ্যানালিটিক্স';

  @override
  String get reportIncomeVsExpenseComp => 'আয় বনাম ব্যয় তুলনা';

  @override
  String get reportIncomeAndExpensesOpt => 'আয় এবং ব্যয়';

  @override
  String get reportIncomeOnlyOpt => 'শুধুমাত্র আয়';

  @override
  String get reportExpensesOnlyOpt => 'শুধুমাত্র ব্যয়';

  @override
  String get reportInteractiveAnalytics => 'ইন্টারঅ্যাক্টিভ অ্যানালিটিক্স';

  @override
  String get reportCategoryBreakdown => 'বিভাগ অনুযায়ী বিভাজন';

  @override
  String get reportMonthlySavingsGrowth => 'মাসিক সঞ্চয় বৃদ্ধি';

  @override
  String get reportNoExpenseCats => 'এখনো কোনো ব্যয়ের বিভাগ নথিভুক্ত হয়নি।';

  @override
  String get reportNoCatEntriesYear =>
      'নির্বাচিত বছরের জন্য কোনো বিভাগের তথ্য নেই।';

  @override
  String get reportNoMonthlyRecordsYear =>
      'নির্বাচিত বছরের জন্য কোনো মাসিক আয় বা ব্যয়ের রেকর্ড পাওয়া যায়নি।';

  @override
  String get reportReportsEngine => 'রিপোর্ট ইঞ্জিন';

  @override
  String get reportMonthlyReport => 'মাসিক প্রতিবেদন';

  @override
  String get reportQuarterlyReport => 'ত্রৈমাসিক প্রতিবেদন';

  @override
  String get reportAnnualReport => 'বার্ষিক প্রতিবেদন';

  @override
  String get reportMonthlyStmtSummary => 'মাসিক বিবরণী সারসংক্ষেপ';

  @override
  String get reportQuarterlyStmtSummary => 'ত্রৈমাসিক বিবরণী সারসংক্ষেপ';

  @override
  String get reportAnnualStmtSummary => 'বার্ষিক বিবরণী সারসংক্ষেপ';

  @override
  String get reportGeneratedDynamic => 'CLIKS Books দ্বারা তৈরি';

  @override
  String get reportIncomeSummaryUpper => 'আয়ের সারসংক্ষেপ';

  @override
  String get reportExpenseSummaryUpper => 'ব্যয়ের সারসংক্ষেপ';

  @override
  String get reportSavingsSummaryUpper => 'সঞ্চয় সারসংক্ষেপ';

  @override
  String get reportBudgetSummaryUpper => 'বাজেট সারসংক্ষেপ';

  @override
  String get reportNoTxnHistory =>
      'নির্বাচিত সময়কালের জন্য কোনো লেনদেনের ইতিহাস পাওয়া যায়নি।';

  @override
  String get reportExportCsv => 'CSV রপ্তানি';

  @override
  String get reportExportExcel => 'Excel রপ্তানি';

  @override
  String get reportExportPdf => 'PDF রপ্তানি';

  @override
  String get reportExportPdfPrint => 'PDF রপ্তানি / প্রিন্ট';

  @override
  String get reportPrint => 'প্রিন্ট';

  @override
  String get reportLocalPreviewNote =>
      'CLIKS Books রেকর্ড থেকে স্থানীয়ভাবে তৈরি (শুধুমাত্র প্রিভিউ)।';

  @override
  String get reportCopySummary => 'সারসংক্ষেপ কপি করুন';

  @override
  String reportSummaryCopied(String mode) {
    return '$mode সারসংক্ষেপ ক্লিপবোর্ডে কপি করা হয়েছে।';
  }

  @override
  String reportExportedFeedback(String format, String title) {
    return '$title রপ্তানি হয়েছে ($format)।';
  }

  @override
  String reportStmtCsvExported(String period) {
    return '$period CSV রপ্তানি হয়েছে।';
  }

  @override
  String reportStmtExcelExported(String period) {
    return '$period Excel রপ্তানি হয়েছে।';
  }

  @override
  String reportMonthlyStatementTitle(String period) {
    return 'মাসিক বিবরণী ($period)';
  }

  @override
  String reportMonthlyStatementDesc(String period) {
    return '$period-এর জন্য মাসিক আর্থিক বিবরণী।';
  }

  @override
  String get reportCsvBooksStatement => 'CLIKS Books বিবরণী';

  @override
  String get reportCsvIncomeSummary => 'আয়ের সারসংক্ষেপ';

  @override
  String get reportCsvExpenseSummary => 'ব্যয়ের সারসংক্ষেপ';

  @override
  String get reportCsvSavingsSummary => 'সঞ্চয় সারসংক্ষেপ';

  @override
  String get reportCsvBudgetSummary => 'বাজেট সারসংক্ষেপ';

  @override
  String get reportCsvColTitle => 'শিরোনাম';

  @override
  String get reportCsvColPaymentMode => 'পেমেন্ট পদ্ধতি';

  @override
  String get reportCsvColAmountInr => 'পরিমাণ (INR)';

  @override
  String get reportCardStock => 'স্টক';

  @override
  String get reportCardTotalItems => 'মোট আইটেম';

  @override
  String get reportCardTotalValue => 'মোট মূল্য';

  @override
  String get reportCardLowStock => 'কম স্টক';

  @override
  String reportCardLowStockItems(int count) {
    return '$count আইটেম';
  }

  @override
  String get reportCardPeople => 'মানুষ';

  @override
  String get reportCardTotalContacts => 'মোট পরিচিতি';

  @override
  String get reportCardToReceive => 'প্রাপ্য';

  @override
  String get reportCardToPay => 'প্রদেয়';

  @override
  String get reportCardFinance => 'ফাইন্যান্স';

  @override
  String get reportCardTracking => 'ট্র্যাকিং';

  @override
  String get reportCardActive => 'সক্রিয়';

  @override
  String get reportCardUpdates => 'আপডেট';

  @override
  String get reportCardRealtime => 'রিয়েল-টাইম';

  @override
  String get reportCardFinancialContacts => 'আর্থিক পরিচিতি';

  @override
  String get reportCardBankers => 'ব্যাংকার';

  @override
  String get reportCardAdvisors => 'উপদেষ্টা';

  @override
  String get reportCardAuditors => 'নিরীক্ষক';

  @override
  String get reportViewDetails => 'বিস্তারিত দেখুন';

  @override
  String get reportPdfFinancialOverview => 'আর্থিক সংক্ষিপ্তসার';

  @override
  String get reportPdfMetric => 'পরিমাপ';

  @override
  String get reportPdfValue => 'মান';

  @override
  String get reportPdfIncomeEntries => 'আয়ের এন্ট্রি';

  @override
  String get reportPdfExpenseEntries => 'ব্যয়ের এন্ট্রি';

  @override
  String get reportPdfRecentIncome => 'সাম্প্রতিক আয়ের রেকর্ড';

  @override
  String get reportPdfRecentExpense => 'সাম্প্রতিক ব্যয়ের রেকর্ড';

  @override
  String get reportPdfSource => 'উৎস';

  @override
  String get reportPdfCategory => 'বিভাগ';

  @override
  String get reportPdfMode => 'পদ্ধতি';

  @override
  String get reportPdfDescription => 'বিবরণ';

  @override
  String get reportAllCategories => 'সব বিভাগ';

  @override
  String get reportAllSources => 'সব উৎস';

  @override
  String get reportAllStatuses => 'সব স্থিতি';

  @override
  String get reportAllRecords => 'সব রেকর্ড';

  @override
  String get reportStatusUpcoming => 'আসন্ন';

  @override
  String get reportStatusCompleted => 'সম্পন্ন';

  @override
  String get reportStatusOverdue => 'বকেয়া';

  @override
  String get reportStatusExpiringSoon => 'শীঘ্রই মেয়াদ শেষ';

  @override
  String get reportStatusExpired => 'মেয়াদোত্তীর্ণ';

  @override
  String get reportAllDates => 'সব তারিখ';

  @override
  String get reportStart => 'শুরু';

  @override
  String get reportEnd => 'শেষ';

  @override
  String get reportAllFinancialYears => 'সব অর্থবছর';

  @override
  String get reportAllRegimes => 'সব ব্যবস্থা';

  @override
  String get reportNewRegime => 'নতুন ব্যবস্থা';

  @override
  String get reportOldRegime => 'পুরাতন ব্যবস্থা';

  @override
  String get reportDatePlaceholder => 'দিন-মাস-বছর';

  @override
  String get reportPeriod => 'সময়কাল';

  @override
  String get reportTo => 'থেকে';

  @override
  String get reportVisualizationView => 'ভিজ্যুয়ালাইজেশন ভিউ';

  @override
  String get reportTabularView => 'সারণি ভিউ';

  @override
  String get reportIntegratedGraphView => 'সমন্বিত গ্রাফ ভিউ';

  @override
  String get reportDualSplitView => 'দ্বৈত বিভক্ত ভিউ';

  @override
  String get reportTotalRecordsColon => 'মোট রেকর্ড:';

  @override
  String get reportTotalIncomeColon => 'মোট আয়:';

  @override
  String get reportTotalExpensesColon => 'মোট ব্যয়:';

  @override
  String get reportCategoriesColon => 'বিভাগসমূহ:';

  @override
  String get reportSourcesColon => 'উৎসসমূহ:';

  @override
  String get reportTotalAccountsColon => 'মোট অ্যাকাউন্ট:';

  @override
  String get reportTotalAvailBalColon => 'মোট উপলব্ধ ব্যালেন্স:';

  @override
  String get reportTotalProfitLossColon => 'মোট লাভ / ক্ষতি:';

  @override
  String get reportOverallReturnColon => 'সামগ্রিক রিটার্ন:';

  @override
  String get reportTaxYearsColon => 'কর বছর:';

  @override
  String get reportTotalEstTaxColon => 'মোট আনুমানিক কর:';

  @override
  String get reportActiveColon => 'সক্রিয়:';

  @override
  String get reportExpiringSoonColon => 'শীঘ্রই মেয়াদ শেষ:';

  @override
  String get reportExpiredColon => 'মেয়াদোত্তীর্ণ:';

  @override
  String get reportUpcomingRenewalsColon => 'আসন্ন নবায়ন:';

  @override
  String get reportExpectedRenewalCostColon => 'প্রত্যাশিত নবায়ন খরচ:';

  @override
  String get reportUpcomingColon => 'আসন্ন:';

  @override
  String get reportCompletedColon => 'সম্পন্ন:';

  @override
  String get reportOverdueColon => 'বকেয়া:';

  @override
  String get reportTotalTxnsColon => 'মোট লেনদেন:';

  @override
  String get reportTotalVolumeColon => 'মোট পরিমাণ:';

  @override
  String get reportTotalOutstandingColon => 'মোট বকেয়া:';

  @override
  String get reportTotalObligationsColon => 'মোট দায়বদ্ধতা:';

  @override
  String get reportTotalOutPayablesColon => 'মোট বকেয়া প্রদেয়:';

  @override
  String get reportTotalLentColon => 'মোট ধার দেওয়া:';

  @override
  String get reportTotalBorrowedColon => 'মোট ধার নেওয়া:';

  @override
  String get reportNetPositionColon => 'নিট অবস্থান:';

  @override
  String get reportTotalSharedColon => 'মোট ভাগ করা:';

  @override
  String get reportPendingSettlementsColon => 'মুলতুবি নিষ্পত্তি:';

  @override
  String get reportNetSavingsColon => 'নিট সঞ্চয়:';

  @override
  String reportPeriodLabel(String period) {
    return 'সময়কাল: $period';
  }

  @override
  String get reportChartBar => 'বার';

  @override
  String get reportChartLine => 'লাইন';

  @override
  String get reportChartPie => 'পাই';

  @override
  String get reportAxisBalance => 'ব্যালেন্স';

  @override
  String get reportAxisInvested => 'বিনিয়োগকৃত';

  @override
  String get reportAxisTaxableIncome => 'করযোগ্য আয়';

  @override
  String get reportAxisExpectedCost => 'প্রত্যাশিত খরচ';

  @override
  String get reportAxisRenewals => 'নবায়ন';

  @override
  String get reportAxisVolume => 'পরিমাণ';

  @override
  String get reportAxisOutstanding => 'বকেয়া';

  @override
  String get reportAxisCollected => 'সংগৃহীত';

  @override
  String get reportAxisCurrentValue => 'বর্তমান মূল্য';

  @override
  String get reportAxisEstimatedTax => 'আনুমানিক কর';

  @override
  String get reportAxisPending => 'মুলতুবি';

  @override
  String get reportAxisAccountName => 'অ্যাকাউন্টের নাম';

  @override
  String get reportAxisHolding => 'হোল্ডিং';

  @override
  String get reportAxisRenewal => 'নবায়ন';

  @override
  String get reportAxisPerson => 'ব্যক্তি';

  @override
  String get reportAxisLender => 'ঋণদাতা / প্রতিপক্ষ';

  @override
  String get reportAxisDirection => 'দিক';

  @override
  String get reportAxisSplit => 'স্প্লিট';

  @override
  String get reportAxisFinancialYear => 'অর্থবছর';

  @override
  String get reportAxisStatus => 'স্থিতি';

  @override
  String get reportNoData => 'কোনো তথ্য নেই';

  @override
  String get reportNoRecordsPeriod =>
      'নির্বাচিত সময়কালের জন্য কোনো রেকর্ড পাওয়া যায়নি।';

  @override
  String get reportNoExpenseRecords => 'কোনো ব্যয়ের রেকর্ড পাওয়া যায়নি।';

  @override
  String get reportAboutChart => 'এই চার্ট সম্পর্কে';

  @override
  String get reportChartDescCategoryExp =>
      'প্রতিটি ব্যয় বিভাগে মোট খরচ দেখুন। পাই অংশগুলো প্রতিটি বিভাগের অংশ দেখায়।';

  @override
  String get reportChartDescIncomeSrc =>
      'প্রতিটি উৎস থেকে আয়ের তুলনা করুন এবং মোটে কতটা অবদান রাখে তা দেখুন।';

  @override
  String get reportChartDescAccountBal =>
      'নির্বাচিত অ্যাকাউন্টগুলোতে উপলব্ধ ব্যালেন্সের তুলনা করুন।';

  @override
  String get reportChartDescInvestment =>
      'প্রতিটি হোল্ডিংয়ের বর্তমান মূল্যের সাথে বিনিয়োগকৃত পরিমাণের তুলনা করুন।';

  @override
  String get reportChartDescTax =>
      'অর্থবছর এবং নির্বাচিত ব্যবস্থা অনুযায়ী করযোগ্য আয় ও আনুমানিক করের তুলনা করুন।';

  @override
  String get reportChartDescRenewalStatus =>
      'সক্রিয়, শীঘ্রই মেয়াদ শেষ এবং মেয়াদোত্তীর্ণ স্থিতি অনুযায়ী নবায়ন গণনা করুন।';

  @override
  String get reportChartDescUpcomingRenewal =>
      'নির্বাচিত সময়ে আসন্ন নবায়নের প্রত্যাশিত খরচ তুলনা করুন।';

  @override
  String get reportChartDescBills =>
      'নির্বাচিত তারিখের জন্য স্থিতি অনুযায়ী নির্ধারিত পেমেন্টের পরিমাণ তুলনা করুন।';

  @override
  String get reportChartDescTxn =>
      'নির্বাচিত বিভাগ এবং তারিখ সীমার জন্য মাস অনুযায়ী লেনদেনের পরিমাণ পর্যালোচনা করুন।';

  @override
  String get reportChartDescReceivables =>
      'পরিচিতি অনুযায়ী আপনার প্রাপ্য বকেয়া ব্যালেন্স তুলনা করুন।';

  @override
  String get reportChartDescPayables =>
      'ঋণদাতা এবং অন্যান্য পক্ষকে আপনার প্রদেয় বকেয়া ব্যালেন্স তুলনা করুন।';

  @override
  String get reportChartDescLending =>
      'নির্বাচিত সময়কাল এবং স্থিতির জন্য ধার দেওয়া এবং ধার নেওয়া মোট পরিমাণের তুলনা করুন।';

  @override
  String get reportChartDescSplit =>
      'প্রতিটি স্প্লিটের জন্য সংগৃহীত পরিমাণ এবং এখনো মুলতুবি ব্যালেন্সের তুলনা করুন।';

  @override
  String get reportChartDescExpenseStmt =>
      'মাসিক মোট পরিমাণ নির্বাচিত বিভাগ এবং তারিখ সীমার ব্যয় দেখায়।';

  @override
  String get reportChartDescIncomeVsExp =>
      'প্রতিটি মাসের জন্য আয় এবং ব্যয় পাশাপাশি তুলনা করুন।';

  @override
  String get reportChartDescIncomeStmt =>
      'মাসিক মোট পরিমাণ নির্বাচিত উৎস এবং তারিখ সীমা থেকে আয় দেখায়।';

  @override
  String get reportSegments => 'অংশসমূহ';

  @override
  String reportNotRepresented(String amount) {
    return 'প্রদর্শিত নয় (₹$amount)';
  }

  @override
  String get reportColEntries => 'এন্ট্রি';

  @override
  String get reportColShare => 'অংশ';

  @override
  String get reportColTotalSpent => 'মোট ব্যয়';

  @override
  String get reportColIncomeSource => 'আয়ের উৎস';

  @override
  String get reportColTotalIncome => 'মোট আয়';

  @override
  String get reportColAccountName => 'অ্যাকাউন্টের নাম';

  @override
  String get reportColAccountType => 'অ্যাকাউন্টের ধরন';

  @override
  String get reportColBalance => 'ব্যালেন্স';

  @override
  String get reportColHolding => 'হোল্ডিং';

  @override
  String get reportColInvested => 'বিনিয়োগকৃত';

  @override
  String get reportColCurrentValue => 'বর্তমান মূল্য';

  @override
  String get reportColProfitLoss => 'লাভ / ক্ষতি';

  @override
  String get reportColReturnPct => 'রিটার্ন %';

  @override
  String get reportColFinancialYear => 'অর্থবছর';

  @override
  String get reportColRegime => 'ব্যবস্থা';

  @override
  String get reportColGrossIncome => 'মোট আয়';

  @override
  String get reportColEligibleDeductions => 'যোগ্য ছাড়';

  @override
  String get reportColTaxableIncome => 'করযোগ্য আয়';

  @override
  String get reportColRenewalName => 'নবায়নের নাম';

  @override
  String get reportColExpiryDate => 'মেয়াদ শেষের তারিখ';

  @override
  String get reportColStatus => 'স্থিতি';

  @override
  String get reportColRenewal => 'নবায়ন';

  @override
  String get reportColRenewalDate => 'নবায়নের তারিখ';

  @override
  String get reportColBillingCycle => 'বিলিং চক্র';

  @override
  String get reportColExpectedCost => 'প্রত্যাশিত খরচ';

  @override
  String get reportColBillPayment => 'বিল / পেমেন্ট';

  @override
  String get reportColDueDate => 'নির্ধারিত তারিখ';

  @override
  String get reportColDescription => 'বিবরণ';

  @override
  String get reportColType => 'ধরন';

  @override
  String get reportColPerson => 'ব্যক্তি';

  @override
  String get reportColToReceive => 'প্রাপ্য';

  @override
  String get reportColReceived => 'প্রাপ্ত';

  @override
  String get reportColOutstanding => 'বকেয়া';

  @override
  String get reportColLenderCounterparty => 'ঋণদাতা / প্রতিপক্ষ';

  @override
  String get reportColTotalPayable => 'মোট প্রদেয়';

  @override
  String get reportColPaid => 'পরিশোধিত';

  @override
  String get reportColDirection => 'দিক';

  @override
  String get reportColGroupExpense => 'গ্রুপ / ব্যয়';

  @override
  String get reportColTotalShared => 'মোট ভাগ করা';

  @override
  String get reportColCollected => 'সংগৃহীত';

  @override
  String get reportColPending => 'মুলতুবি';

  @override
  String get reportColPeriod => 'সময়কাল';

  @override
  String get reportColIncome => 'আয়';

  @override
  String get reportColExpenses => 'ব্যয়';

  @override
  String get reportColRemainingSavings => 'অবশিষ্ট সঞ্চয়';

  @override
  String get reportColDescPayee => 'বিবরণ / প্রাপক';

  @override
  String get reportColPaymentMethod => 'পেমেন্ট পদ্ধতি';

  @override
  String get reportColSource => 'উৎস';

  @override
  String get falcTitle => 'Falc';

  @override
  String get falcSubtitle =>
      'আপনার ব্যক্তিগত অর্থ গণনা করুন, তুলনা করুন এবং পরিকল্পনা করুন।';

  @override
  String get falcSearchHint => 'ক্যালকুলেটর খুঁজুন...';

  @override
  String get falcFilterByCategory => 'বিভাগ অনুযায়ী ফিল্টার করুন';

  @override
  String get falcAllCalculators => 'সব ক্যালকুলেটর';

  @override
  String get falcNoCalculatorsFound => 'কোনো ক্যালকুলেটর পাওয়া যায়নি';

  @override
  String get falcCalculate => 'গণনা করুন';

  @override
  String get falcCatLoanDebt => 'ঋণ ও দায়';

  @override
  String get falcCatSavingsInvestment => 'সঞ্চয় ও বিনিয়োগ';

  @override
  String get falcCatTaxSalary => 'কর ও বেতন';

  @override
  String get falcCatFinancialPlanning => 'আর্থিক পরিকল্পনা';

  @override
  String get falcCatDailyFinance => 'দৈনন্দিন অর্থ';

  @override
  String get falcHintAmount => 'পরিমাণ লিখুন';

  @override
  String get falcHintRate => 'শতাংশ লিখুন';

  @override
  String get falcHintCount => 'পূর্ণ সংখ্যা লিখুন';

  @override
  String get falcHintValue => 'মান লিখুন';

  @override
  String get falcHintYears => 'বছর লিখুন';

  @override
  String get falcHintMonths => 'মাস লিখুন';

  @override
  String get falcHintSelectOption => 'একটি বিকল্প নির্বাচন করুন';

  @override
  String get falcDefaultAssumptions =>
      'উদাহরণমূলক অনুমান। প্রকৃত শর্তাবলী ভিন্ন হতে পারে।';

  @override
  String get falcErrRequired => 'এই ক্ষেত্রটি প্রয়োজন।';

  @override
  String get falcErrValidNumber => 'একটি বৈধ সংখ্যা লিখুন।';

  @override
  String get falcErrWholeNumber => 'একটি পূর্ণ সংখ্যা লিখুন।';

  @override
  String get falcErrValidOption => 'একটি বৈধ বিকল্প বেছে নিন।';

  @override
  String falcErrRange(String min, String max) {
    return '$min থেকে $max-এর মধ্যে মান লিখুন।';
  }

  @override
  String get falcErrExceedsLimits =>
      'এই গণনা সমর্থিত সীমা অতিক্রম করেছে। ইনপুট মান কমান।';

  @override
  String get falcErrOutsideRange => 'গণনার মান সমর্থিত সীমার বাইরে।';

  @override
  String get falcErrInvalidNumberFormat =>
      'গণনায় একটি অবৈধ সংখ্যা ফরম্যাট রয়েছে।';

  @override
  String get falcErrCalcFailed =>
      'গণনা ব্যর্থ হয়েছে। মান যাচাই করে আবার চেষ্টা করুন।';

  @override
  String get falcCalcNotAvailable => 'এই ক্যালকুলেটরটি উপলব্ধ নয়।';

  @override
  String get falcExportError =>
      'প্রতিবেদনটি রপ্তানি বা প্রিন্ট করা যাচ্ছে না। অনুগ্রহ করে আবার চেষ্টা করুন।';

  @override
  String get falcFinancialBaseline => 'আর্থিক ভিত্তিরেখা';

  @override
  String get falcRunSimulation => 'সিমুলেশন চালান';

  @override
  String get falcVisualBreakdown => 'ভিজ্যুয়াল বিশ্লেষণ';

  @override
  String get falcNoResultsToChart => 'চার্ট করার মতো কোনো ফলাফল এখনো নেই।';

  @override
  String get falcCsvExportCompleted => 'CSV রপ্তানি সম্পন্ন হয়েছে।';

  @override
  String get falcPdfProtectedExportCompleted =>
      'পাসওয়ার্ড-সুরক্ষিত PDF রপ্তানি সম্পন্ন হয়েছে।';

  @override
  String get falcPdfExportCompleted => 'PDF রপ্তানি সম্পন্ন হয়েছে।';

  @override
  String get falcPdfExportCancelled => 'PDF রপ্তানি বাতিল করা হয়েছে।';

  @override
  String get falcPrintAccepted => 'প্রিন্ট অনুরোধ গৃহীত হয়েছে।';

  @override
  String get falcPrintCancelled => 'প্রিন্টিং বাতিল করা হয়েছে।';

  @override
  String get falcChartCashVsEmi => 'নগদ বনাম EMI মোট খরচ';

  @override
  String get falcChartCashBalance => 'ক্রয়ের আগে ও পরে নগদ ব্যালেন্স';

  @override
  String get falcChartProjected30Day => 'প্রত্যাশিত ৩০-দিনের নগদ প্রবাহ';

  @override
  String get falcCashPurchase => 'নগদ ক্রয়';

  @override
  String get falcEmiPurchase => 'EMI ক্রয়';

  @override
  String get falcBeforePurchase => 'ক্রয়ের আগে';

  @override
  String get falcImmediatelyAfter => 'ঠিক পরে';

  @override
  String get falcCashScenario => 'নগদ পরিস্থিতি';

  @override
  String get falcEmiScenario => 'EMI পরিস্থিতি';

  @override
  String get falcPrincipal => 'আসল';

  @override
  String get falcInterest => 'সুদ';

  @override
  String get falcDeposited => 'জমা করা হয়েছে';

  @override
  String get falcOriginalInterest => 'মূল সুদ';

  @override
  String get falcWithPrepayment => 'অগ্রিম পরিশোধসহ';

  @override
  String get falcLoanATotal => 'ঋণ A মোট';

  @override
  String get falcLoanBTotal => 'ঋণ B মোট';

  @override
  String get falcEstReturns => 'আনুমানিক রিটার্ন';

  @override
  String get falcNeeds => 'প্রয়োজন';

  @override
  String get falcWants => 'ইচ্ছা';

  @override
  String get falcSavings => 'সঞ্চয়';

  @override
  String get falcInterestRatePa => 'সুদের হার (বার্ষিক)';

  @override
  String get falcInterestShare => 'সুদের অংশ';

  @override
  String get falcParticularsUpper => 'বিবরণ';

  @override
  String get falcCashPurchaseUpper => 'নগদ ক্রয়';

  @override
  String get falcEmiPurchaseUpper => 'EMI ক্রয়';

  @override
  String get falcDifferenceUpper => 'পার্থক্য';

  @override
  String get falcRunSimPrompt =>
      'ক্রয় খরচ এবং নগদ প্রবাহ তুলনা করতে একটি সিমুলেশন চালান।';

  @override
  String get falcImmediatePayment => 'তাৎক্ষণিক পেমেন্ট';

  @override
  String get falcProjectedBalance30 => 'প্রত্যাশিত ব্যালেন্স (৩০ দিন)';

  @override
  String get falcRemainingAfterReserve => 'অবশিষ্ট উপলব্ধ (রিজার্ভের পরে)';

  @override
  String get falcYearUpper => 'বছর';

  @override
  String get falcAgeUpper => 'বয়স';

  @override
  String get falcOpeningBalanceUpper => 'প্রারম্ভিক ব্যালেন্স';

  @override
  String get falcAnnualInvestmentUpper => 'বার্ষিক বিনিয়োগ';

  @override
  String get falcCumulativeInvestmentUpper => 'ক্রমবর্ধমান বিনিয়োগ';

  @override
  String get falcAnnualReturnsUpper => 'বার্ষিক রিটার্ন';

  @override
  String get falcClosingCorpusUpper => 'সমাপনী তহবিল';

  @override
  String get falcEnterRetirementPrompt =>
      'পূর্বাভাস দেখতে অবসর সংক্রান্ত তথ্য দিন।';

  @override
  String get falcPeriodEndingUpper => 'সময়কাল শেষ';

  @override
  String get falcContributionUpper => 'অবদান';

  @override
  String get falcInterestReturnsUpper => 'সুদ / রিটার্ন';

  @override
  String get falcAccumulatedBalanceUpper => 'সঞ্চিত ব্যালেন্স';

  @override
  String get falcNoProjections => 'দেখানোর মতো কোনো বিনিয়োগ পূর্বাভাস নেই।';

  @override
  String falcYearN(int n) {
    return 'বছর $n';
  }

  @override
  String falcMonthN(int n) {
    return 'মাস $n';
  }

  @override
  String get falcPaymentUpper => 'পেমেন্ট';

  @override
  String get falcPrincipalPaidUpper => 'পরিশোধিত আসল';

  @override
  String get falcInterestPaidUpper => 'পরিশোধিত সুদ';

  @override
  String get falcBalanceUpper => 'ব্যালেন্স';

  @override
  String get falcNoRepayments => 'দেখানোর মতো কোনো পরিশোধ নেই।';

  @override
  String get falcEmiScheduleError => 'EMI পরিশোধের সময়সূচী তৈরি করা যায়নি।';

  @override
  String get falcEmiScheduleTitle => 'EMI পরিশোধের সময়সূচী';

  @override
  String get falcMonthUpper => 'মাস';

  @override
  String get falcEmiUpper => 'EMI';

  @override
  String get falcTotalMonthsUpper => 'মোট মাস';

  @override
  String get falcMonthlyEmiUpper => 'মাসিক EMI';

  @override
  String get falcTotalInterestUpper => 'মোট সুদ';

  @override
  String get falcTotalRepaymentUpper => 'মোট পরিশোধ';

  @override
  String falcMonthsUnit(String count) {
    return '$count মাস';
  }

  @override
  String get falcPdfBrandHeading => 'CLIKS Personal Finance - আর্থিক প্রতিবেদন';

  @override
  String get falcPdfReportDetailsUpper => 'প্রতিবেদনের বিবরণ';

  @override
  String get falcPdfSectionUpper => 'বিভাগ';

  @override
  String get falcPdfMetricParamUpper => 'পরিমাপ / প্যারামিটার';

  @override
  String get falcPdfValueUpper => 'মান';

  @override
  String get falcPdfInput => 'ইনপুট';

  @override
  String get falcPdfResult => 'ফলাফল';

  @override
  String get falcPdfBreakdown => 'বিশ্লেষণ';

  @override
  String get falcPdfRepaymentSchedule => 'পরিশোধের সময়সূচী';

  @override
  String falcPdfFooterGenerated(String date) {
    return 'তৈরি $date | CLIKS Personal Finance';
  }

  @override
  String falcPdfPageOf(int page, int total) {
    return 'পৃষ্ঠা $page / $total';
  }

  @override
  String get falcPdfPeriodAllDates => 'সময়কাল: সব তারিখ';

  @override
  String falcPdfScheduleRow(
    String emi,
    String interest,
    String principal,
    String balance,
  ) {
    return 'EMI: $emi; পরিশোধিত আসল: $principal; পরিশোধিত সুদ: $interest; ব্যালেন্স: $balance';
  }

  @override
  String get falcCsvCalculator => 'ক্যালকুলেটর';

  @override
  String get falcCsvSection => 'বিভাগ';

  @override
  String get falcCsvInputs => 'ইনপুট';

  @override
  String get falcCsvResults => 'ফলাফল';

  @override
  String get falcCsvExplanation => 'ব্যাখ্যা';

  @override
  String get falcCsvAssumptions => 'অনুমান';

  @override
  String get falcCalcEmiTitle => 'EMI ক্যালকুলেটর';

  @override
  String get falcCalcEmiDesc =>
      'মাসিক ঋণের EMI, মোট সুদ এবং পরিশোধের সময়সূচী গণনা করুন।';

  @override
  String get falcCalcHomeLoanTitle => 'হোম লোন ক্যালকুলেটর';

  @override
  String get falcCalcHomeLoanDesc =>
      'হোম লোন EMI, মোট সুদ এবং অ্যামোর্টাইজেশন গণনা করুন।';

  @override
  String get falcCalcVehicleLoanTitle => 'যানবাহন ঋণ ক্যালকুলেটর';

  @override
  String get falcCalcVehicleLoanDesc =>
      'গাড়ি ও বাইক ঋণের মাসিক EMI এবং সুদ গণনা করুন।';

  @override
  String get falcCalcLoanInterestTitle => 'ঋণের সুদ ক্যালকুলেটর';

  @override
  String get falcCalcLoanInterestDesc =>
      'মোট ঋণের সুদ এবং কার্যকর ঋণের খরচ গণনা করুন।';

  @override
  String get falcCalcLoanEligibilityTitle => 'ঋণের যোগ্যতা ক্যালকুলেটর';

  @override
  String get falcCalcLoanEligibilityDesc =>
      'আয় এবং বিদ্যমান দায়বদ্ধতার ভিত্তিতে ঋণের যোগ্যতা অনুমান করুন।';

  @override
  String get falcCalcLoanPrepaymentTitle => 'ঋণ অগ্রিম পরিশোধ ক্যালকুলেটর';

  @override
  String get falcCalcLoanPrepaymentDesc =>
      'অতিরিক্ত মাসিক পরিশোধের মাধ্যমে সুদের সাশ্রয় গণনা করুন।';

  @override
  String get falcCalcLoanComparisonTitle => 'ঋণ তুলনা ক্যালকুলেটর';

  @override
  String get falcCalcLoanComparisonDesc =>
      'EMI এবং মোট সুদের ভিত্তিতে দুটি ঋণের প্রস্তাব পাশাপাশি তুলনা করুন।';

  @override
  String get falcCalcLoanProcFeeTitle => 'ঋণ প্রসেসিং ফি ক্যালকুলেটর';

  @override
  String get falcCalcLoanProcFeeDesc =>
      'ঋণের ফি, কর, অন্যান্য চার্জ এবং নিট বিতরণ অনুমান করুন।';

  @override
  String get falcCalcDtiTitle => 'ঋণ-আয় অনুপাত ক্যালকুলেটর';

  @override
  String get falcCalcDtiDesc =>
      'ঋণ পরিশোধে ব্যবহৃত মাসিক আয়ের শতাংশ গণনা করুন।';

  @override
  String get falcCalcCreditPayoffTitle => 'ক্রেডিট কার্ড পরিশোধ ক্যালকুলেটর';

  @override
  String get falcCalcCreditPayoffDesc =>
      'ক্রেডিট কার্ডের ঋণ পরিশোধের সময়কাল এবং মোট সুদ অনুমান করুন।';

  @override
  String get falcCalcCreditMinTitle =>
      'ক্রেডিট কার্ড ন্যূনতম পেমেন্ট ক্যালকুলেটর';

  @override
  String get falcCalcCreditMinDesc =>
      'আপনার ন্যূনতম পেমেন্ট শতাংশ এবং সীমা ব্যবহার করে কার্ড পরিশোধ অনুমান করুন।';

  @override
  String get falcCalcCreditUtilTitle => 'ক্রেডিট কার্ড ব্যবহার ক্যালকুলেটর';

  @override
  String get falcCalcCreditUtilDesc =>
      'আপনার ক্রেডিট ব্যবহার এবং অবশিষ্ট উপলব্ধ সীমা গণনা করুন।';

  @override
  String get falcCalcSipTitle => 'SIP ক্যালকুলেটর';

  @override
  String get falcCalcSipDesc =>
      'মাসিক SIP বিনিয়োগের আনুমানিক ভবিষ্যৎ মূল্য গণনা করুন।';

  @override
  String get falcCalcLumpsumTitle => 'এককালীন বিনিয়োগ ক্যালকুলেটর';

  @override
  String get falcCalcLumpsumDesc =>
      'এককালীন বিনিয়োগের ভবিষ্যৎ মূল্য গণনা করুন।';

  @override
  String get falcCalcFdTitle => 'FD ক্যালকুলেটর';

  @override
  String get falcCalcFdDesc =>
      'ফিক্সড ডিপোজিটের মেয়াদপূর্তির পরিমাণ ও নিশ্চিত সুদ গণনা করুন।';

  @override
  String get falcCalcRdTitle => 'RD ক্যালকুলেটর';

  @override
  String get falcCalcRdDesc =>
      'রেকারিং ডিপোজিটের মেয়াদপূর্তির পরিমাণ ও অর্জিত সুদ গণনা করুন।';

  @override
  String get falcCalcPpfTitle => 'PPF ক্যালকুলেটর';

  @override
  String get falcCalcPpfDesc =>
      'আনুমানিক PPF মেয়াদপূর্তি এবং করমুক্ত রিটার্ন গণনা করুন।';

  @override
  String get falcCalcNpsTitle => 'NPS ক্যালকুলেটর';

  @override
  String get falcCalcNpsDesc =>
      'জাতীয় পেনশন সিস্টেম তহবিল, এককালীন এবং অ্যানুইটি অনুমান করুন।';

  @override
  String get falcCalcEpfTitle => 'EPF ক্যালকুলেটর';

  @override
  String get falcCalcEpfDesc =>
      'আনুমানিক কর্মচারী ভবিষ্যনিধি অবসর তহবিল গণনা করুন।';

  @override
  String get falcCalcSimpleIntTitle => 'সরল সুদ ক্যালকুলেটর';

  @override
  String get falcCalcSimpleIntDesc =>
      'সরল সুদ এবং মোট মেয়াদপূর্তি মূল্য গণনা করুন।';

  @override
  String get falcCalcCompIntTitle => 'চক্রবৃদ্ধি সুদ ক্যালকুলেটর';

  @override
  String get falcCalcCompIntDesc =>
      'কাস্টমাইজযোগ্য চক্রবৃদ্ধি হার অনুযায়ী চক্রবৃদ্ধি সুদ গণনা করুন।';

  @override
  String get falcCalcCagrTitle => 'CAGR ক্যালকুলেটর';

  @override
  String get falcCalcCagrDesc =>
      'বিনিয়োগের বার্ষিক চক্রবৃদ্ধি বৃদ্ধির হার গণনা করুন।';

  @override
  String get falcCalcRoiTitle => 'ROI ক্যালকুলেটর';

  @override
  String get falcCalcRoiDesc =>
      'বিনিয়োগের ওপর শতাংশ রিটার্ন এবং নিট লাভ গণনা করুন।';

  @override
  String get falcCalcSwpTitle => 'SWP ক্যালকুলেটর';

  @override
  String get falcCalcSwpDesc =>
      'নিয়মিত মাসিক উত্তোলন এবং অবশিষ্ট তহবিল গণনা করুন।';

  @override
  String get falcCalcChitTitle => 'চিট ফান্ড ক্যালকুলেটর';

  @override
  String get falcCalcChitDesc =>
      'আপনার অনুমান অনুযায়ী চিট অবদান, লভ্যাংশ এবং পেআউট অনুমান করুন।';

  @override
  String get falcCalcIncomeTaxTitle => 'আয়কর ক্যালকুলেটর';

  @override
  String get falcCalcIncomeTaxDesc =>
      'যাচাইকৃত অর্থবছরের স্ল্যাব ব্যবহার করে বার্ষিক ভারতীয় আয়কর অনুমান করুন।';

  @override
  String get falcCalcTaxRegimeTitle =>
      'পুরাতন বনাম নতুন কর ব্যবস্থা ক্যালকুলেটর';

  @override
  String get falcCalcTaxRegimeDesc =>
      'উভয় ব্যবস্থার অধীনে ভারতীয় আয়কর দায় তুলনা করুন।';

  @override
  String get falcCalcGstTitle => 'GST ক্যালকুলেটর';

  @override
  String get falcCalcGstDesc =>
      'CGST/SGST বিভাজনসহ GST-সহ ও GST-ছাড়া পরিমাণ গণনা করুন।';

  @override
  String get falcCalcTdsTitle => 'TDS ক্যালকুলেটর';

  @override
  String get falcCalcTdsDesc =>
      'উৎসে কর কর্তন এবং নিট প্রদেয় পরিমাণ অনুমান করুন।';

  @override
  String get falcCalcHraTitle => 'HRA ক্যালকুলেটর';

  @override
  String get falcCalcHraDesc => 'যোগ্য ধারা 10(13A) HRA কর ছাড় গণনা করুন।';

  @override
  String get falcCalcSalaryTitle => 'বেতন ক্যালকুলেটর';

  @override
  String get falcCalcSalaryDesc =>
      'মোট CTC এবং আনুমানিক মাসিক টেক-হোম বেতন গণনা করুন।';

  @override
  String get falcCalcSalaryHikeTitle => 'বেতন বৃদ্ধি ক্যালকুলেটর';

  @override
  String get falcCalcSalaryHikeDesc =>
      'বেতন বৃদ্ধির পরিমাণ এবং সংশোধিত CTC গণনা করুন।';

  @override
  String get falcCalcGratuityTitle => 'গ্র্যাচুইটি ক্যালকুলেটর';

  @override
  String get falcCalcGratuityDesc =>
      'গ্র্যাচুইটি প্রদান আইনের অধীনে যোগ্য গ্র্যাচুইটি গণনা করুন।';

  @override
  String get falcCalcLeaveDedTitle => 'ছুটি কর্তন ক্যালকুলেটর';

  @override
  String get falcCalcLeaveDedDesc =>
      'আপনার কোম্পানির নীতি অনুযায়ী বিনা বেতনে ছুটির বেতন কর্তন গণনা করুন।';

  @override
  String get falcCalcRetirementTitle => 'অবসর ও ভবিষ্যৎ সম্পদ পরিকল্পনাকারী';

  @override
  String get falcCalcRetirementDesc =>
      'আপনার অবসর সঞ্চয় পূর্বাভাস দিন এবং প্রয়োজনীয় তহবিল অনুমান করুন।';

  @override
  String get falcCalcHomeAffordTitle => 'বাড়ি কেনার সামর্থ্য ক্যালকুলেটর';

  @override
  String get falcCalcHomeAffordDesc =>
      'আয় এবং ডাউন পেমেন্টের ভিত্তিতে সাধ্যের মধ্যে বাড়ির দাম অনুমান করুন।';

  @override
  String get falcCalcNetWorthTitle => 'নিট সম্পদ ক্যালকুলেটর';

  @override
  String get falcCalcNetWorthDesc =>
      'মোট সম্পদ থেকে মোট দায় বাদ দিয়ে গণনা করুন।';

  @override
  String get falcCalcMonthlyBudgetTitle => 'মাসিক বাজেট ক্যালকুলেটর';

  @override
  String get falcCalcMonthlyBudgetDesc =>
      'আয়ের বিপরীতে প্রয়োজন, ইচ্ছা এবং সঞ্চয় বরাদ্দ বিশ্লেষণ করুন।';

  @override
  String get falcCalcFinSimTitle => 'আর্থিক সিমুলেটর';

  @override
  String get falcCalcFinSimDesc =>
      'আপনার পরবর্তী ৩০ দিনের নগদ প্রবাহের বিপরীতে নগদ ক্রয় এবং EMI অর্থায়ন তুলনা করুন।';

  @override
  String get falcCalcPriceCompTitle => 'মূল্য তুলনা ক্যালকুলেটর';

  @override
  String get falcCalcPriceCompDesc =>
      'ভালো মূল্য খুঁজে পেতে দুটি প্যাকেজের আকারের একক মূল্য তুলনা করুন।';

  @override
  String get falcCalcElecCostTitle => 'বিদ্যুৎ খরচ ক্যালকুলেটর';

  @override
  String get falcCalcElecCostDesc =>
      'দৈনিক এবং মাসিক যন্ত্রপাতির বিদ্যুৎ খরচ গণনা করুন।';

  @override
  String get falcCalcFuelCostTitle => 'জ্বালানি খরচ ক্যালকুলেটর';

  @override
  String get falcCalcFuelCostDesc =>
      'দৈনিক, মাসিক এবং বার্ষিক যাতায়াতের জ্বালানি খরচ গণনা করুন।';

  @override
  String get falcCalcPercentageTitle => 'শতাংশ ক্যালকুলেটর';

  @override
  String get falcCalcPercentageDesc =>
      'দ্রুত শতাংশ এবং অনুপাত শতাংশ গণনা করুন।';

  @override
  String get falcCalcDiscountTitle => 'ছাড় ক্যালকুলেটর';

  @override
  String get falcCalcDiscountDesc =>
      'শতাংশ ছাড়ের পর চূড়ান্ত মূল্য এবং সাশ্রয় গণনা করুন।';

  @override
  String get falcCalcGoldTitle => 'সোনা ক্রয় ক্যালকুলেটর';

  @override
  String get falcCalcGoldDesc =>
      'সোনার মূল্য, মেকিং ও ওয়েস্টেজ চার্জ, GST এবং চূড়ান্ত মূল্য অনুমান করুন।';

  @override
  String get falcCalcCurrencyTitle => 'মুদ্রা রূপান্তরকারী';

  @override
  String get falcCalcCurrencyDesc =>
      'ব্যবহারকারীর দেওয়া বিনিময় হার ব্যবহার করে মুদ্রার মধ্যে পরিমাণ রূপান্তর করুন।';

  @override
  String get falcOptMonths => 'মাস';

  @override
  String get falcOptYears => 'বছর';

  @override
  String get falcOptCash => 'নগদ';

  @override
  String get falcOptPercentage => 'শতাংশ';

  @override
  String get falcOptFlatAmount => 'নির্দিষ্ট পরিমাণ';

  @override
  String get falcOptDeductedFromLoan => 'ঋণ থেকে কাটা হয়েছে';

  @override
  String get falcOptPaidSeparately => 'আলাদাভাবে পরিশোধিত';

  @override
  String get falcOptYearly => 'বার্ষিক';

  @override
  String get falcOptHalfYearly => 'অর্ধবার্ষিক';

  @override
  String get falcOptQuarterly => 'ত্রৈমাসিক';

  @override
  String get falcOptMonthly => 'মাসিক';

  @override
  String get falcOptAddGst => 'GST যোগ করুন (বহির্ভূত)';

  @override
  String get falcOptRemoveGst => 'GST বাদ দিন (অন্তর্ভুক্ত)';

  @override
  String get falcOptMetroCity => 'মেট্রো (দিল্লি/মুম্বাই/কলকাতা/চেন্নাই)';

  @override
  String get falcOptNonMetroCity => 'নন-মেট্রো শহর';

  @override
  String get falcOptPctGoldValue => 'সোনার মূল্যের শতাংশ';

  @override
  String get falcOptFixedAmount => 'নির্দিষ্ট পরিমাণ';

  @override
  String get falcOptPctAofB => 'B-এর A% কত?';

  @override
  String get falcOptRatioPct => 'A, B-এর কত %?';

  @override
  String get falcLblLoanAmount => 'ঋণের পরিমাণ';

  @override
  String get falcLblHomeLoanAmount => 'হোম লোন পরিমাণ';

  @override
  String get falcLblVehicleLoanAmount => 'যানবাহন ঋণের পরিমাণ';

  @override
  String get falcLblLoanPrincipal => 'ঋণের আসল';

  @override
  String get falcLblPrincipalAmount => 'আসল পরিমাণ';

  @override
  String get falcLblMonthlyEmi => 'মাসিক EMI';

  @override
  String get falcLblTotalInterest => 'মোট সুদ';

  @override
  String get falcLblTotalRepayment => 'মোট পরিশোধ';

  @override
  String get falcLblTotalPayment => 'মোট পেমেন্ট';

  @override
  String get falcLblTotalPayments => 'মোট পেমেন্ট';

  @override
  String get falcLblLoanTenure => 'ঋণের মেয়াদ';

  @override
  String get falcLblTenureUnit => 'মেয়াদের একক';

  @override
  String get falcLblTenureYears => 'মেয়াদ (বছর)';

  @override
  String get falcLblTenureMonths => 'মেয়াদ (মাস)';

  @override
  String get falcLblDurationYears => 'সময়কাল (বছর)';

  @override
  String get falcLblDurationMonths => 'সময়কাল (মাস)';

  @override
  String get falcLblTimeYears => 'সময় (বছর)';

  @override
  String get falcLblEffectiveCostPct => 'কার্যকর খরচ %';

  @override
  String get falcLblEligibleLoanAmount => 'যোগ্য ঋণের পরিমাণ';

  @override
  String get falcLblMaxAffordableEmi => 'সর্বোচ্চ সামর্থ্যবান EMI';

  @override
  String get falcLblFoirRatioApplied => 'প্রয়োগকৃত FOIR অনুপাত';

  @override
  String get falcLblGrossMonthlyIncome => 'মোট মাসিক আয়';

  @override
  String get falcLblExistingMonthlyEmis => 'বিদ্যমান মাসিক EMI';

  @override
  String get falcLblFoirLimitPct => 'FOIR সীমা (%)';

  @override
  String get falcLblInterestSaved => 'সঞ্চিত সুদ';

  @override
  String get falcLblMonthsSaved => 'সঞ্চিত মাস';

  @override
  String get falcLblRegularMonthlyEmi => 'নিয়মিত মাসিক EMI';

  @override
  String get falcLblNewInterest => 'নতুন সুদ';

  @override
  String get falcLblOriginalLoanTenure => 'মূল ঋণের মেয়াদ';

  @override
  String get falcLblNewPayoffDuration => 'নতুন পরিশোধের সময়কাল';

  @override
  String get falcLblExtraMonthlyPrepay => 'অতিরিক্ত মাসিক অগ্রিম পরিশোধ';

  @override
  String get falcLblBetterOption => 'ভালো বিকল্প';

  @override
  String get falcLblLoanA => 'ঋণ A';

  @override
  String get falcLblLoanB => 'ঋণ B';

  @override
  String get falcLblBothEqual => 'উভয় সমান';

  @override
  String get falcLblLoanAEmi => 'ঋণ A EMI';

  @override
  String get falcLblLoanBEmi => 'ঋণ B EMI';

  @override
  String get falcLblLoanATotalInt => 'ঋণ A মোট সুদ';

  @override
  String get falcLblLoanBTotalInt => 'ঋণ B মোট সুদ';

  @override
  String get falcLblLoanATotalRepay => 'ঋণ A মোট পরিশোধ';

  @override
  String get falcLblLoanBTotalRepay => 'ঋণ B মোট পরিশোধ';

  @override
  String get falcLblLoanAPrincipal => 'ঋণ A আসল';

  @override
  String get falcLblLoanARate => 'ঋণ A হার (%)';

  @override
  String get falcLblLoanATenure => 'ঋণ A মেয়াদ';

  @override
  String get falcLblLoanATenureUnit => 'ঋণ A মেয়াদের একক';

  @override
  String get falcLblLoanBPrincipal => 'ঋণ B আসল';

  @override
  String get falcLblLoanBRate => 'ঋণ B হার (%)';

  @override
  String get falcLblLoanBTenure => 'ঋণ B মেয়াদ';

  @override
  String get falcLblLoanBTenureUnit => 'ঋণ B মেয়াদের একক';

  @override
  String get falcLblProcessingFee => 'প্রসেসিং ফি';

  @override
  String get falcLblProcessingFeeType => 'প্রসেসিং ফি ধরন';

  @override
  String get falcLblTaxOnProcFee => 'প্রসেসিং ফি-এর ওপর কর';

  @override
  String get falcLblTaxOnProcFeePct => 'প্রসেসিং ফি-এর ওপর কর (%)';

  @override
  String get falcLblOtherCharges => 'অন্যান্য চার্জ';

  @override
  String get falcLblFeePaymentMethod => 'ফি প্রদানের পদ্ধতি';

  @override
  String get falcLblTotalCharges => 'মোট চার্জ';

  @override
  String get falcLblNetLoanDisbursement => 'নিট ঋণ বিতরণ';

  @override
  String get falcLblDtiRatio => 'ঋণ-আয় অনুপাত';

  @override
  String get falcLblTotalMonthlyDebtPay => 'মোট মাসিক ঋণ পরিশোধ';

  @override
  String get falcLblRemainingIncome => 'অবশিষ্ট আয়';

  @override
  String get falcLblMonthlyDebt => 'মাসিক ঋণ';

  @override
  String get falcLblMonthlyIncome => 'মাসিক আয়';

  @override
  String get falcLblRiskBand => 'ঝুঁকির স্তর';

  @override
  String get falcLblLowRisk => 'কম ঝুঁকি';

  @override
  String get falcLblModerateRisk => 'মাঝারি ঝুঁকি';

  @override
  String get falcLblElevatedRisk => 'উচ্চ ঝুঁকি';

  @override
  String get falcLblHighRisk => 'অত্যधिक ঝুঁকি';

  @override
  String get falcLblCardBalance => 'কার্ড ব্যালেন্স';

  @override
  String get falcLblOutstandingCardBal => 'বকেয়া কার্ড ব্যালেন্স';

  @override
  String get falcLblFixedMonthlyPay => 'নির্দিষ্ট মাসিক পেমেন্ট';

  @override
  String get falcLblMonthsToPayOff => 'পরিশোধের মাস';

  @override
  String get falcLblEstPayoffDuration => 'আনুমানিক পরিশোধের সময়কাল';

  @override
  String get falcLblMinPayPct => 'ন্যূনতম পেমেন্ট (%)';

  @override
  String get falcLblMinPayAmount => 'ন্যূনতম পেমেন্ট পরিমাণ';

  @override
  String get falcLblCreditUtilization => 'ক্রেডিট ব্যবহার';

  @override
  String get falcLblAvailableLimit => 'উপলব্ধ সীমা';

  @override
  String get falcLblUsedCredit => 'ব্যবহৃত ক্রেডিট';

  @override
  String get falcLblTotalCreditLimit => 'মোট ক্রেডিট সীমা';

  @override
  String get falcLblMonthlyInvestment => 'মাসিক বিনিয়োগ';

  @override
  String get falcLblMonthlySipAmount => 'মাসিক SIP পরিমাণ';

  @override
  String get falcLblExpectedReturnPa => 'প্রত্যাশিত রিটার্ন (% বার্ষিক)';

  @override
  String get falcLblExpectedReturnPct => 'প্রত্যাশিত রিটার্ন (%)';

  @override
  String get falcLblMaturityAmount => 'মেয়াদপূর্তির পরিমাণ';

  @override
  String get falcLblTotalInvested => 'মোট বিনিয়োগ';

  @override
  String get falcLblTotalInvestedAmt => 'মোট বিনিয়োগকৃত পরিমাণ';

  @override
  String get falcLblEstimatedReturns => 'আনুমানিক রিটার্ন';

  @override
  String get falcLblLumpsumAmount => 'এককালীন পরিমাণ';

  @override
  String get falcLblDepositAmount => 'জমার পরিমাণ';

  @override
  String get falcLblCompoundingFreq => 'চক্রবৃদ্ধি হার';

  @override
  String get falcLblMaturityGuaranteed => 'মেয়াদপূর্তির পরিমাণ (নিশ্চিত)';

  @override
  String get falcLblInterestEarned => 'অর্জিত সুদ';

  @override
  String get falcLblMonthlyDeposit => 'মাসিক জমা';

  @override
  String get falcLblTotalDeposited => 'মোট জমা';

  @override
  String get falcLblPrincipalDeposited => 'জমাকৃত আসল';

  @override
  String get falcLblAnnualDepositPpf => 'বার্ষিক জমা (সর্বোচ্চ ₹1.5L)';

  @override
  String get falcLblTenureMin15 => 'মেয়াদ (ন্যূনতম ১৫ বছর)';

  @override
  String get falcLblPpfRate => 'PPF সুদের হার (% বার্ষিক)';

  @override
  String get falcLblPpfMaturityValue => 'PPF মেয়াদপূর্তি মূল্য';

  @override
  String get falcLblTaxFreeInterest => 'করমুক্ত সুদ';

  @override
  String get falcLblMonthlyNpsContrib => 'মাসিক NPS অবদান';

  @override
  String get falcLblAnnuityAllocPct => 'অ্যানুইটি বরাদ্দ (%)';

  @override
  String get falcLblEstNpsCorpus => 'আনুমানিক NPS তহবিল';

  @override
  String get falcLblLumpsumWithdrawal => 'এককালীন উত্তোলন';

  @override
  String get falcLblAnnuityCorpus => 'অ্যানুইটি তহবিল';

  @override
  String get falcLblTotalContribution => 'মোট অবদান';

  @override
  String get falcLblTotalContributions => 'মোট অবদান';

  @override
  String get falcLblMonthlyBasicDa => 'মাসিক বেসিক + DA';

  @override
  String get falcLblEmployeeSharePct => 'কর্মচারীর অংশ (%)';

  @override
  String get falcLblEmployerEpfSharePct => 'নিয়োগকর্তার EPF অংশ (%)';

  @override
  String get falcLblEpfInterestRate => 'EPF সুদের হার (%)';

  @override
  String get falcLblEstEpfCorpus => 'আনুমানিক EPF তহবিল';

  @override
  String get falcLblInitialValue => 'প্রারম্ভিক মূল্য';

  @override
  String get falcLblFinalValue => 'চূড়ান্ত মূল্য';

  @override
  String get falcLblAmountInvested => 'বিনিয়োগকৃত পরিমাণ';

  @override
  String get falcLblAmountReturned => 'ফেরত পাওয়া পরিমাণ';

  @override
  String get falcLblNetGainLoss => 'নিট লাভ / ক্ষতি';

  @override
  String get falcLblInitialCorpus => 'প্রারম্ভিক তহবিল';

  @override
  String get falcLblMonthlyWithdrawal => 'মাসিক উত্তোলন';

  @override
  String get falcLblTotalWithdrawn => 'মোট উত্তোলিত';

  @override
  String get falcLblChitValue => 'চিট মূল্য';

  @override
  String get falcLblAuctionDiscountPct => 'নিলাম ছাড় (%)';

  @override
  String get falcLblForemanCommPct => 'ফোরম্যান কমিশন (%)';

  @override
  String get falcLblEstNetPayout => 'আনুমানিক নিট পেআউট';

  @override
  String get falcLblAuctionDiscountAmt => 'নিলাম ছাড়ের পরিমাণ';

  @override
  String get falcLblForemanCommSep =>
      'ফোরম্যান কমিশন (আলাদাভাবে দেখানো হয়েছে)';

  @override
  String get falcLblEstDividend => 'আনুমানিক লভ্যাংশ';

  @override
  String get falcLblEstMonthlyDivMember => 'সদস্য প্রতি আনুমানিক মাসিক লভ্যাংশ';

  @override
  String get falcLblEstNetBenefit => 'আনুমানিক নিট সুবিধা';

  @override
  String get falcLblGrossAnnualSalary => 'মোট বার্ষিক বেতন';

  @override
  String get falcLblEligibleViaDed => 'যোগ্য VI-A ছাড় (পুরাতন)';

  @override
  String get falcLblTotalTaxLiability => 'মোট কর দায়';

  @override
  String get falcLblStandardDeduction => 'স্ট্যান্ডার্ড ডিডাকশন';

  @override
  String get falcLblSlabTaxBefore87A => 'স্ল্যাব কর (87A ছাড়ের আগে)';

  @override
  String get falcLblSection87ARebate => 'ধারা 87A ছাড়';

  @override
  String get falcLblHealthEdCess => 'স্বাস্থ্য ও শিক্ষা সেস (৪%)';

  @override
  String get falcLblEffectiveTaxRate => 'কার্যকর করের হার';

  @override
  String get falcLblRecommendedRegime => 'প্রস্তাবিত ব্যবস্থা';

  @override
  String get falcLblTaxSaved => 'সঞ্চিত কর';

  @override
  String get falcLblNewRegimeTax => 'নতুন ব্যবস্থার কর';

  @override
  String get falcLblOldRegimeTax => 'পুরাতন ব্যবস্থার কর';

  @override
  String get falcLblEligibleDed80C => 'যোগ্য ছাড় (80C/80D/ইত্যাদি)';

  @override
  String get falcLblGstSlabPct => 'GST স্ল্যাব (%)';

  @override
  String get falcLblCalcMode => 'গণনা পদ্ধতি';

  @override
  String get falcLblBaseAmtExclGst => 'মূল পরিমাণ (GST ছাড়া)';

  @override
  String get falcLblTotalGst => 'মোট GST';

  @override
  String get falcLblTotalAmtInclGst => 'মোট পরিমাণ (GST সহ)';

  @override
  String get falcLblCgstSgstEach => 'CGST / SGST (প্রতিটি)';

  @override
  String get falcLblGrossPayment => 'মোট পেমেন্ট';

  @override
  String get falcLblApplicableTdsPct => 'প্রযোজ্য TDS (%)';

  @override
  String get falcLblTdsAmount => 'TDS পরিমাণ';

  @override
  String get falcLblNetPayment => 'নিট পেমেন্ট';

  @override
  String get falcLblAnnualBasicDa => 'বার্ষিক বেসিক + DA';

  @override
  String get falcLblAnnualHraReceived => 'প্রাপ্ত বার্ষিক HRA';

  @override
  String get falcLblAnnualRentPaid => 'প্রদত্ত বার্ষিক ভাড়া';

  @override
  String get falcLblCityTier => 'শহরের ধরন';

  @override
  String get falcLblExemptHra => 'করমুক্ত HRA (ধারা 10(13A))';

  @override
  String get falcLblTaxableHra => 'করযোগ্য HRA';

  @override
  String get falcLblRentMinus10Basic => 'প্রদত্ত ভাড়া - ১০% বেসিক';

  @override
  String get falcLbl50OfBasic => 'বেসিকের ৫০%';

  @override
  String get falcLbl40OfBasic => 'বেসিকের ৪০%';

  @override
  String get falcLblAnnualCtc => 'বার্ষিক CTC';

  @override
  String get falcLblAnnualEmpEpf => 'বার্ষিক কর্মচারী EPF';

  @override
  String get falcLblAnnualProfTax => 'বার্ষিক পেশাগত কর';

  @override
  String get falcLblEstMonthlyTakeHome => 'আনুমানিক মাসিক টেক-হোম';

  @override
  String get falcLblAnnualTakeHome => 'বার্ষিক টেক-হোম';

  @override
  String get falcLblEstAnnualTaxNew => 'আনুমানিক বার্ষিক কর (নতুন)';

  @override
  String get falcLblAnnualEpfPlusPt => 'বার্ষিক EPF + পেশাগত কর';

  @override
  String get falcLblCurrentMonthlySalary => 'বর্তমান মাসিক বেতন';

  @override
  String get falcLblHikePct => 'বৃদ্ধির শতাংশ (%)';

  @override
  String get falcLblRevisedSalary => 'সংশোধিত বেতন';

  @override
  String get falcLblIncrementAmount => 'বৃদ্ধির পরিমাণ';

  @override
  String get falcLblAnnualRevisedCtc => 'বার্ষিক সংশোধিত CTC';

  @override
  String get falcLblLastBasicDa => 'শেষ গৃহীত মাসিক বেসিক + DA';

  @override
  String get falcLblCompletedYears => 'সম্পন্ন চাকরির বছর';

  @override
  String get falcLblEstGratuity => 'আনুমানিক গ্র্যাচুইটি';

  @override
  String get falcLblEligibilityStatus => 'যোগ্যতার স্থিতি';

  @override
  String get falcLblEligible5Plus => 'যোগ্য (৫+ বছর)';

  @override
  String get falcLblNotEligible5 => 'অযোগ্য (< ৫ বছর)';

  @override
  String get falcLblMonthlyGrossSalary => 'মাসিক মোট বেতন';

  @override
  String get falcLblPolicyWorkingDays => 'নীতিমালা কর্মদিবস / মাস';

  @override
  String get falcLblUnpaidLeaveDays => 'বিনা বেতনে ছুটির দিন';

  @override
  String get falcLblLeaveDeduction => 'ছুটি কর্তন';

  @override
  String get falcLblNetSalaryPayable => 'প্রদেয় নিট বেতন';

  @override
  String get falcLblPerDayRate => 'দৈনিক হার';

  @override
  String get falcLblCurrentAge => 'বর্তমান বয়স';

  @override
  String get falcLblRetirementAge => 'অবসরের বয়স';

  @override
  String get falcLblExistingRetSavings => 'বিদ্যমান অবসর সঞ্চয়';

  @override
  String get falcLblExpRetDurYears => 'প্রত্যাশিত অবসর সময়কাল (বছর)';

  @override
  String get falcLblExpAnnualInvRet =>
      'প্রত্যাশিত বার্ষিক বিনিয়োগ রিটার্ন (%)';

  @override
  String get falcLblExpAnnualInflation =>
      'প্রত্যাশিত বার্ষিক মুদ্রাস্ফীতির হার (%)';

  @override
  String get falcLblCurrMonthlyLiving => 'বর্তমান মাসিক জীবনযাত্রার ব্যয়';

  @override
  String get falcLblExpPostRetReturn => 'অবসর-পরবর্তী প্রত্যাশিত রিটার্ন (%)';

  @override
  String get falcLblYearsUntilRet => 'অবসরের বাকি বছর';

  @override
  String get falcLblEstRetCorpus => 'আনুমানিক অবসর তহবিল';

  @override
  String get falcLblReqRetCorpus => 'প্রয়োজনীয় অবসর তহবিল';

  @override
  String get falcLblEstInvReturns => 'আনুমানিক বিনিয়োগ রিটার্ন';

  @override
  String get falcLblInflAdjRetExp => 'মুদ্রাস্ফীতি-সমন্বিত মাসিক অবসর ব্যয়';

  @override
  String get falcLblRetSurplusShortfall => 'অবসর তহবিল উদ্বৃত্ত বা ঘাটতি';

  @override
  String get falcLblReqMonthlyInv => 'প্রয়োজনীয় মাসিক বিনিয়োগ';

  @override
  String get falcLblAvailDownPay => 'উপলব্ধ ডাউন পেমেন্ট';

  @override
  String get falcLblHomeLoanRate => 'হোম লোন হার (%)';

  @override
  String get falcLblAffordableHomePrice => 'সাধ্যের মধ্যে বাড়ির দাম';

  @override
  String get falcLblMaxHomeLoan => 'সর্বোচ্চ হোম লোন';

  @override
  String get falcLblMaxMonthlyEmi45 => 'সর্বোচ্চ মাসিক EMI (৪৫%)';

  @override
  String get falcLblCashBankBal => 'নগদ ও ব্যাংক ব্যালেন্স';

  @override
  String get falcLblSavingsInvestments => 'সঞ্চয় ও বিনিয়োগ';

  @override
  String get falcLblPropertyAssets => 'সম্পত্তি ও সম্পদ';

  @override
  String get falcLblOutstandingLoans => 'বকেয়া ঋণ';

  @override
  String get falcLblOtherLiabilities => 'অন্যান্য দায়';

  @override
  String get falcLblTotalAssets => 'মোট সম্পদ';

  @override
  String get falcLblTotalLiabilities => 'মোট দায়';

  @override
  String get falcLblUnallocatedBal => 'অবরাদ্দকৃত / ব্যালেন্স';

  @override
  String get falcLblTotalAllocated => 'মোট বরাদ্দ';

  @override
  String get falcLblSavingsRate => 'সঞ্চয়ের হার';

  @override
  String get falcLblPurchaseName => 'ক্রয়ের নাম';

  @override
  String get falcLblPurchaseAmount => 'ক্রয়ের পরিমাণ';

  @override
  String get falcLblAvailLiquidBal => 'উপলব্ধ নগদ ব্যালেন্স';

  @override
  String get falcLblExpConfIncome30 =>
      'প্রত্যাশিত নিশ্চিত আয় — পরবর্তী ৩০ দিন';

  @override
  String get falcLblUpcomingBills30 => 'আসন্ন বিল — পরবর্তী ৩০ দিন';

  @override
  String get falcLblExistingEmis30 => 'বিদ্যমান EMI — পরবর্তী ৩০ দিন';

  @override
  String get falcLblPlannedSavings30 => 'পরিকল্পিত সঞ্চয় — পরবর্তী ৩০ দিন';

  @override
  String get falcLblEmergencyReserve => 'জরুরি তহবিল';

  @override
  String get falcLblEmiDownPayment => 'EMI ডাউন পেমেন্ট';

  @override
  String get falcLblEmiAnnualRate => 'EMI বার্ষিক হার (%)';

  @override
  String get falcLblEmiTenureMonths => 'EMI মেয়াদ (মাস)';

  @override
  String get falcLblAvailBalBefore => 'ক্রয়ের আগে উপলব্ধ ব্যালেন্স';

  @override
  String get falcLblImmPurchasePay => 'তাৎক্ষণিক ক্রয় পেমেন্ট';

  @override
  String get falcLblTotalLoanInterest => 'মোট ঋণের সুদ';

  @override
  String get falcLblTotalPurchaseCost => 'মোট ক্রয় খরচ';

  @override
  String get falcLblSavingsImpact => 'সঞ্চয়ের প্রভাব';

  @override
  String get falcLblReserveImpact => 'জরুরি তহবিলের প্রভাব';

  @override
  String get falcLblRemainingAvailCash => 'অবশিষ্ট উপলব্ধ নগদ';

  @override
  String get falcLblBetterValue => 'ভালো মূল্য';

  @override
  String get falcLblOptionA => 'বিকল্প A';

  @override
  String get falcLblOptionB => 'বিকল্প B';

  @override
  String get falcLblEqualValue => 'সমান মূল্য';

  @override
  String get falcLblNotCalculated => 'গণনা করা হয়নি';

  @override
  String get falcLblOptionAPrice => 'বিকল্প A মূল্য';

  @override
  String get falcLblOptionAQty => 'বিকল্প A পরিমাণ / ওজন';

  @override
  String get falcLblOptionBPrice => 'বিকল্প B মূল্য';

  @override
  String get falcLblOptionBQty => 'বিকল্প B পরিমাণ / ওজন';

  @override
  String get falcLblOptionAUnitPrice => 'বিকল্প A একক মূল্য';

  @override
  String get falcLblOptionBUnitPrice => 'বিকল্প B একক মূল্য';

  @override
  String get falcLblApplianceWatts => 'যন্ত্রের ক্ষমতা (ওয়াট)';

  @override
  String get falcLblUsageHoursDay => 'ব্যবহারের ঘণ্টা / দিন';

  @override
  String get falcLblElecTariffKwh => 'বিদ্যুৎ শুল্ক / kWh';

  @override
  String get falcLblMonthlyElecCost => 'মাসিক বিদ্যুৎ খরচ';

  @override
  String get falcLblDailyUnitsKwh => 'দৈনিক ইউনিট (kWh)';

  @override
  String get falcLblDailyCost => 'দৈনিক খরচ';

  @override
  String get falcLblAnnualCost => 'বার্ষিক খরচ';

  @override
  String get falcLblDailyTravelKm => 'দৈনিক ভ্রমণের দূরত্ব (কিমি)';

  @override
  String get falcLblFuelEfficiency => 'জ্বালানি দক্ষতা (কিমি/লিটার)';

  @override
  String get falcLblPricePerLitre => 'প্রতি লিটার মূল্য';

  @override
  String get falcLblCommutingDays => 'প্রতি মাসে যাতায়াতের দিন';

  @override
  String get falcLblMonthlyFuelCost => 'মাসিক জ্বালানি খরচ';

  @override
  String get falcLblDailyFuelCost => 'দৈনিক জ্বালানি খরচ';

  @override
  String get falcLblAnnualFuelCost => 'বার্ষিক জ্বালানি খরচ';

  @override
  String get falcLblMonthlyFuelCons => 'মাসিক জ্বালানি ব্যবহার';

  @override
  String get falcLblValuePercentage => 'মান / শতাংশ';

  @override
  String get falcLblBaseTotalValue => 'ভিত্তি / মোট মূল্য';

  @override
  String get falcLblOriginalPrice => 'মূল মূল্য';

  @override
  String get falcLblDiscountPct => 'ছাড় (%)';

  @override
  String get falcLblFinalPrice => 'চূড়ান্ত মূল্য';

  @override
  String get falcLblYouSave => 'আপনার সাশ্রয়';

  @override
  String get falcLblGoldWeightGrams => 'সোনার ওজন (গ্রাম)';

  @override
  String get falcLblGoldPriceGram => 'প্রতি গ্রাম সোনার দাম';

  @override
  String get falcLblMakingChargesType => 'মেকিং চার্জের ধরন';

  @override
  String get falcLblMakingCharges => 'মেকিং চার্জ';

  @override
  String get falcLblWastagePct => 'ওয়েস্টেজ (%)';

  @override
  String get falcLblGoldValue => 'সোনার মূল্য';

  @override
  String get falcLblWastageAmount => 'ওয়েস্টেজ পরিমাণ';

  @override
  String get falcLblFinalPurchasePrice => 'চূড়ান্ত ক্রয় মূল্য';

  @override
  String get falcLblFromCurrency => 'কোন মুদ্রা থেকে';

  @override
  String get falcLblToCurrency => 'কোন মুদ্রায়';

  @override
  String get falcLblExchangeRate => 'বিনিময় হার';

  @override
  String falcLblConvertedCur(String cur) {
    return 'রূপান্তরিত ($cur)';
  }

  @override
  String falcLblManualExRate(String cur) {
    return 'ম্যানুয়াল বিনিময় হার (1 $cur)';
  }

  @override
  String get falcExpReducingEmi =>
      'হ্রাসমান ব্যালেন্স মাসিক চক্রবৃদ্ধি EMI সূত্র।';

  @override
  String get falcExpStdLoanInterest =>
      'আদর্শ মাসিক হ্রাসমান-ব্যালেন্স ঋণের সুদ গণনা।';

  @override
  String get falcExpPrepayment =>
      'শূন্য প্রিপেমেন্ট জরিমানাসহ নিয়মিত অতিরিক্ত মাসিক আসল পরিশোধ ধরে নেওয়া হয়েছে।';

  @override
  String get falcExpLoanComp =>
      'দুটি হ্রাসমান-ব্যালেন্স ঋণের প্রস্তাবে মোট পরিশোধ তুলনা করে।';

  @override
  String get falcExpEmiAssump =>
      'আনুমানিক হ্রাসমান-ব্যালেন্স EMI। প্রকৃত চার্জ, হার পরিবর্তন এবং রাউন্ডিং ভিন্ন হতে পারে।';

  @override
  String get falcExpMarketMonthly =>
      'বাজার-সংযুক্ত রিটার্ন আনুমানিক এবং নিশ্চিত নয়; মাসিক চক্রবৃদ্ধি।';

  @override
  String get falcExpMarketAnnual =>
      'বার্ষিক চক্রবৃদ্ধি ধরে বাজার-সংযুক্ত রিটার্ন অনুমান করা হয়েছে।';

  @override
  String get falcExpFdReturns => 'করের আগে আনুমানিক ফিক্সড ডিপোজিট রিটার্ন।';

  @override
  String get falcExpRdModel =>
      'ভারতীয় ব্যাংক RD আদর্শ ত্রৈমাসিক চক্রবৃদ্ধি মডেল।';

  @override
  String get falcExpPpfLaw =>
      'সর্বোচ্চ ₹1,50,000/বছর PPF সীমা প্রযোজ্য; ভারতীয় আইনে EEE করমুক্ত।';

  @override
  String get falcExpNpsRule =>
      'বাজার-সংযুক্ত NPS পূর্বাভাস; ৬০ বছর বয়সে ন্যূনতম ৪০% অ্যানুইটি বরাদ্দ।';

  @override
  String get falcExpEpfNote =>
      'উদাহরণমূলক EPF পূর্বাভাস, সরকারি EPFO বিবরণী নয়।';

  @override
  String get falcExpBudget =>
      'মাসিক আয়ের বিপরীতে বরাদ্দকৃত প্রয়োজন, ইচ্ছা এবং সঞ্চয় তুলনা করে।';

  @override
  String get falcExpPriceComp =>
      'দুটি বিকল্পের প্রতি এককের (গ্রাম, মিলি, পিস ইত্যাদি) খরচ তুলনা করে।';

  @override
  String get falcExpElec => 'মাসে ৩০ দিনে ১ kWh = ১,০০০ ওয়াট-ঘণ্টা।';

  @override
  String get falcExpFuel =>
      'স্থিতিশীল জ্বালানি মূল্য, দূরত্ব এবং গাড়ির দক্ষতা ধরে নেওয়া হয়েছে।';

  @override
  String get falcExpPct => 'আদর্শ দ্বিমুখী শতাংশ গণনা।';

  @override
  String get falcExpGold =>
      'নির্বাচিত নির্দিষ্ট বা শতাংশ পদ্ধতিতে মেকিং চার্জ গণনা করা হয়। ওয়েস্টেজ সোনার মূল্যের শতাংশ; মোট মূল্যের ওপর GST প্রযোজ্য।';

  @override
  String get falcExpCurrency =>
      'ম্যানুয়াল বিনিময় হার মোড (কোনো লাইভ FX ফিড নেই; হার ব্যবহারকারী-নির্ধারিত)।';

  @override
  String get falcExpSimNote =>
      'শুধুমাত্র সিমুলেশন — কোনো বাস্তব লেনদেন নয়। EMI পরিস্থিতি ৩০ দিনে একটি কিস্তি ধরে নেয়। পরিকল্পিত সঞ্চয় একবার বাদ দেওয়া হয়।';

  @override
  String get falcExpRetirementNote =>
      'প্রত্যাশিত রিটার্ন নিশ্চিত নয়। মাসের শেষে বিনিয়োগ করা হয়। মুদ্রাস্ফীতির সাথে মাসিক উত্তোলন বাড়বে বলে ধরা হয়েছে। কর ও ফি অন্তর্ভুক্ত নয়।';

  @override
  String falcExpTaxCompare(String fy) {
    return 'যাচাইকৃত ভারতীয় কর স্ল্যাব ব্যবহার করে $fy-এর জন্য পাশাপাশি তুলনা।';
  }

  @override
  String falcExpTaxSlabs(String fy) {
    return '$fy-এর জন্য যাচাইকৃত ভারতীয় আয়কর স্ল্যাব ব্যবহার করে গণনা করা হয়েছে।';
  }

  @override
  String falcExpSalaryTax(String fy) {
    return 'নতুন কর ব্যবস্থা ($fy) অনুযায়ী কর্মচারী EPF এবং পেশাগত কর বাদ দিয়ে অনুমানিত।';
  }

  @override
  String falcExpDiscountPct(String pct) {
    return 'মূল MRP-তে $pct% ছাড় প্রযোজ্য।';
  }

  @override
  String falcExpGstMode(String rate, String mode) {
    return 'পদ্ধতি: $rate% GST-তে $mode।';
  }

  @override
  String falcExpLeavePolicy(String days) {
    return 'কোম্পানির নীতি (মাসে $days দিন) অনুযায়ী গণনা করা হয়েছে।';
  }

  @override
  String falcExpCompoundN(String n) {
    return 'A = P × (1 + r/n)^(n×t), বছরে n = $n চক্রবৃদ্ধি মেয়াদ।';
  }

  @override
  String falcExpFoirPct(String pct) {
    return 'বিদ্যমান EMI বাদ দিয়ে $pct% FOIR অনুপাত ধরে নেওয়া হয়েছে।';
  }

  @override
  String get falcExpHomeAffordFoir =>
      'মোট মাসিক আয়ের ৪৫% পর্যন্ত হোম লোন EMI-এর জন্য বরাদ্দ করে।';

  @override
  String get falcExpHraRule =>
      'পুরাতন কর ব্যবস্থায় ৩টি বিধিবদ্ধ শর্তের মধ্যে সর্বনিম্নটি HRA ছাড় হিসেবে প্রযোজ্য।';

  @override
  String get falcExpGratuityFormula =>
      'গ্র্যাচুইটি আইন সূত্র: (শেষ বেসিক + DA) × (15/26) × সম্পন্ন বছর (৫+ বছর প্রয়োজন)।';

  @override
  String get falcExpTdsNote =>
      'সঠিক করের হার লিখুন; ধারা-ভিত্তিক সীমা এবং PAN নিয়ম স্বয়ংক্রিয়ভাবে যাচাই করা হয় না।';

  @override
  String get falcExpCcMinPay =>
      'পেমেন্ট হলো বিবৃতি ব্যালেন্সের শতাংশ বা নির্দিষ্ট ন্যূনতম পরিমাণের মধ্যে যেটি বড়। নতুন ক্রয় অন্তর্ভুক্ত নয়।';

  @override
  String get falcExpSwpNote =>
      'বাজার-সংযুক্ত রিটার্ন অনুমান; মাসের শেষে উত্তোলন ঘটে।';

  @override
  String get falcExpChitNote =>
      'সরলীকৃত অনুমান: প্রদত্ত মাসিক লভ্যাংশকে সম্পূর্ণ সময়কাল দিয়ে গুণ করে নিলাম ছাড়ের পর চিট পেআউটের সাথে যোগ করা হয়। ফোরম্যান কমিশন আলাদাভাবে দেখানো হয়েছে।';

  @override
  String get falcExpCagrFormula =>
      'CAGR = (চূড়ান্ত / প্রারম্ভিক)^(১ / বছর) - ১।';

  @override
  String get falcExpRoiFormula =>
      'ROI = ((চূড়ান্ত মূল্য - প্রারম্ভিক বিনিয়োগ) / প্রারম্ভিক বিনিয়োগ) × ১০০।';

  @override
  String get falcExpNetWorthFormula => 'নিট সম্পদ = মোট সম্পদ - মোট দায়।';

  @override
  String get falcExpDtiFormula =>
      'DTI = (মোট মাসিক ঋণ দায় / মোট মাসিক আয়) × ১০০।';

  @override
  String get tradingDocsHeroTitle => 'সোশ্যাল ট্রেডিং ও ওয়েলথ একাডেমি';

  @override
  String get tradingDocsHeroMainValue => '৪টি মাস্টারি একাডেমি';

  @override
  String get tradingDocsHeroSubtitle =>
      'স্টক ট্রেডিং, স্বয়ংক্রিয় বিনিয়োগ, মিউচুয়াল ফান্ড বা নিরাপদ সভরেন গোল্ড বন্ডে দক্ষতা অর্জন করুন';

  @override
  String get tradingDocsBadgeCampus => 'সমন্বিত ওয়েলথ ক্যাম্পাস';

  @override
  String get tradingDocsChipModulesLabel => 'কোর্স মডিউল';

  @override
  String get tradingDocsChipModulesValue => '২৫টি পাঠ';

  @override
  String get tradingDocsChipSandboxLabel => 'ট্রেডিং স্যান্ডবক্স';

  @override
  String get tradingDocsChipSandboxValue => 'রিয়েলটাইম পেপার';

  @override
  String get tradingDocsChipCertLabel => 'সার্টিফিকেশন';

  @override
  String get tradingDocsChipCertValue => 'SEBI অনুমোদিত';

  @override
  String get tradingDocsBannerTitle => 'সোশ্যাল ট্রেডিং ও ফাইন্যান্স একাডেমি';

  @override
  String get tradingDocsBannerSubtitle =>
      'আজই আপনার আর্থিক শিক্ষার যাত্রা শুরু করুন। সহজ ধাপে ধাপে পাঠের মাধ্যমে স্টক ট্রেডিং, স্বয়ংক্রিয় বিনিয়োগ, মিউচুয়াল ফান্ড বা নিরাপদ গোল্ড বন্ডে দক্ষ হতে নিচের একটি কোর্স নির্বাচন করুন।';

  @override
  String get tradingDocsCourse1Title => 'এন্টারপ্রাইজ ট্রেডিং একাডেমি';

  @override
  String get tradingDocsCourse1Badge => 'স্টক ট্রেডিং';

  @override
  String get tradingDocsCourse1Desc =>
      'স্টক চার্ট পড়া, কোম্পানির আর্থিক বিবরণী বিশ্লেষণ এবং সহজ ট্রেডিং কৌশল শেখার জন্য ২৫টি পাঠের সম্পূর্ণ কোর্স।';

  @override
  String get tradingDocsCourse2Title => 'SIP ওয়েলথ বিল্ডার';

  @override
  String get tradingDocsCourse2Badge => 'SIP ও চক্রবৃদ্ধি';

  @override
  String get tradingDocsCourse2Desc =>
      'কীভাবে নিয়মতান্ত্রিক পরিকল্পনা তৈরি করতে হয়, মাসিক সঞ্চয় স্বয়ংক্রিয়ভাবে বাড়াতে হয় এবং লক্ষ্যে পৌঁছাতে চক্রবৃদ্ধি ব্যবহার করতে হয় তা জানুন।';

  @override
  String get tradingDocsCourse3Title => 'মিউচুয়াল ফান্ড মাস্টারক্লাস';

  @override
  String get tradingDocsCourse3Badge => 'মিউচুয়াল ফান্ড';

  @override
  String get tradingDocsCourse3Desc =>
      'সেরা পারফর্মিং ফান্ড নির্বাচন, ইনডেক্স ফান্ড বোঝা এবং বিনিয়োগ ফি কমানোর ওপর একটি সহজবোধ্য মাস্টারক্লাস।';

  @override
  String get tradingDocsCourse4Title => 'বিকল্প সম্পদ ও ঋণপত্র';

  @override
  String get tradingDocsCourse4Badge => 'সোনা ও নিরাপদ বন্ড';

  @override
  String get tradingDocsCourse4Desc =>
      'নিরাপদ সরকারি প্রকল্প, গোল্ড বন্ড এবং ভাড়া রিয়েল এস্টেট থেকে স্থিতিশীল আয় অর্জনের পেশাদার নির্দেশিকা।';

  @override
  String get tradingDocsCourse5Title => 'ক্রিপ্টো ও Web3 মূল বিষয়';

  @override
  String get tradingDocsCourse5Badge => 'ক্রিপ্টো ও WEB3';

  @override
  String get tradingDocsCourse5Desc =>
      'স্মার্ট কন্ট্র্যাক্ট, ডিসেন্ট্রালাইজড এক্সচেঞ্জ এবং ভারতীয় ক্রিপ্টো কর নিয়মাবলি ব্যাখ্যাকারী ২৫টি পাঠের ব্যবহারিক কোর্স।';

  @override
  String get tradingDocsCourse6Title => 'বিটকয়েন মাস্টারক্লাস';

  @override
  String get tradingDocsCourse6Badge => 'বিটকয়েন হার্ড মানি';

  @override
  String get tradingDocsCourse6Desc =>
      'বিটকয়েন মাইনিং, 21M হার্ড ক্যাপ এবং কোল্ড স্টোরেজ ওয়ালেট বিস্তারিতভাবে বর্ণনা করা ২৫টি পাঠের পেশাদার পাঠ্যক্রম।';

  @override
  String get tradingDocsLaunchTrack => 'লার্নিং ট্র্যাক শুরু করুন';

  @override
  String get partnerLaunchTitle => 'পার্টনার লঞ্চ ডেস্ক (PLD)';

  @override
  String get partnerLaunchComingSoon => 'শীঘ্রই আসছে';

  @override
  String get partnerLaunchStayTuned => 'সাথেই থাকুন! দারুণ কিছু আসছে।';

  @override
  String get partnerLaunchRocketSemantic =>
      'মেঘের মধ্য থেকে উড়ে যাওয়া সবুজ রকেট';

  @override
  String get falcLblAnnualInterestRate => 'বার্ষিক সুদের হার (%)';

  @override
  String get falcLblAnnualRate => 'বার্ষিক হার (%)';

  @override
  String get falcLblInterestRatePaPct => 'সুদের হার (% বার্ষিক)';

  @override
  String get falcLblInterestRate => 'সুদের হার';

  @override
  String get falcLblCagrPct => 'CAGR %';

  @override
  String get falcLblRoiPct => 'ROI %';

  @override
  String get falcLblCompoundInterest => 'চক্রবৃদ্ধি সুদ';

  @override
  String get falcLblSimpleInterest => 'সরল সুদ';

  @override
  String get falcLblEstMarketReturns => 'আনুমানিক বাজার রিটার্ন';

  @override
  String get falcLblEstMaturityValue => 'আনুমানিক মেয়াদপূর্তি মূল্য';

  @override
  String get falcLblEstMonthlyPayment => 'আনুমানিক মাসিক পেমেন্ট';

  @override
  String get falcLblExistingEmis => 'বিদ্যমান ইএমআই';

  @override
  String get falcLblFinancialYear => 'আর্থিক বছর';

  @override
  String get falcLblGrossAnnualIncome => 'মোট বার্ষিক আয়';

  @override
  String get falcLblGstPct => 'জিএসটি (%)';

  @override
  String get falcLblGstExclusive => 'জিএসটি ব্যতীত';

  @override
  String get falcLblGstInclusive => 'জিএসটি সহ';

  @override
  String get falcLblInvestedAmount => 'বিনিয়োগকৃত অর্থ';

  @override
  String get falcLblMonthlyContribution => 'মাসিক অবদান';

  @override
  String get falcLblMonthlyNetIncome => 'মাসিক নিট আয়';

  @override
  String get falcLblNetWorth => 'নিট সম্পদ';

  @override
  String get falcLblNewRegime => 'নতুন ব্যবস্থা';

  @override
  String get falcLblOldRegime => 'পুরোনো ব্যবস্থা';

  @override
  String get falcLblOutstandingBalance => 'বকেয়া ব্যালেন্স';

  @override
  String get falcLblPaymentMethod => 'পেমেন্ট পদ্ধতি';

  @override
  String get falcLblProjBalAfter30 => '৩০ দিন পর আনুমানিক ব্যালেন্স';

  @override
  String get falcLblRemainingBalance => 'অবশিষ্ট ব্যালেন্স';

  @override
  String get falcLblTaxAmount => 'কর পরিমাণ';

  @override
  String get falcLblTaxRegime => 'কর ব্যবস্থা';

  @override
  String get falcLblTaxableIncome => 'করযোগ্য আয়';

  @override
  String get falcLblTotalAmount => 'মোট পরিমাণ';

  @override
  String get falcLblTotalGrowth => 'মোট বৃদ্ধি';

  @override
  String get falcLblTotalInterestEarned => 'মোট অর্জित সুদ';

  @override
  String get falcLblTotalSavings => 'মোট সঞ্চয়';

  @override
  String get falcLblYearsToRetirement => 'অবসরের বছর';

  @override
  String get falcOptDeductedFromLoanAmt => 'ঋণের পরিমাণ থেকে কাটা';

  @override
  String get falcOptChargesPaidSep => 'চার্জ আলাদাভাবে প্রদত্ত';

  @override
  String get falcExpAnnualDedExceedCtc =>
      'বার্ষিক কর্তন বার্ষিক সিটিসির চেয়ে বেশি।';

  @override
  String get falcExpChargesExceedLoan => 'চার্জ ঋণের পরিমাণের চেয়ে বেশি।';

  @override
  String get falcExpDiscountsExceedOrig =>
      'ছাড় মূল দামের চেয়ে বেশি হতে পারে না।';

  @override
  String get falcExpMinPayNoCover =>
      'ন্যূনতম পেমেন্ট সুদ কভার করে না; ব্যালেন্স কমবে না।';

  @override
  String get falcExpMonthlyPayExceedInt =>
      'মাসিক পেমেন্ট প্রথম মাসের সুদের চেয়ে বেশি হতে হবে।';

  @override
  String get falcExpRetireGtCurrent =>
      'অবসরের বয়স বর্তমান বয়সের চেয়ে বেশি হতে হবে।';

  @override
  String get falcExpClearWithin100Yrs =>
      'এই পেমেন্ট ১০০ বছরের মধ্যে ব্যালেন্স শোধ করবে না।';

  @override
  String get falcExpUnpaidExceedWorking =>
      'বিনা বেতনের ছুটির দিন প্রতি মাসের কর্মদিবসের চেয়ে বেশি হতে পারে না।';

  @override
  String get falcExpEpfConstBasic =>
      'স্থির মূল বেতন এবং ইপিএফও-নির্ধারিত বার্ষিক সুদের হার ধরে নেওয়া হয়েছে।';

  @override
  String get falcExpConstAprNoFees =>
      'স্থির APR, কোনো নতুন কেনাকাটা বা বিলম্ব ফি নেই।';

  @override
  String get falcExpDirectHike =>
      'বর্তমান মাসিক/বার্ষিক বেতনের ওপর সরাসরি শতাংশ বৃদ্ধি।';

  @override
  String get falcExpEstActualDiffer =>
      'আনুমানিক ফলাফল; প্রকৃত শর্তাবলী ও রাউন্ডিং ভিন্ন হতে পারে।';

  @override
  String get falcExpGrowthVary =>
      'উদাহরণস্বরূপ বৃদ্ধির অনুমান। প্রকৃত রিটার্ন ভিন্ন হতে পারে।';

  @override
  String get falcExpNpsVerify =>
      'উদাহরণস্বরূপ NPS হিসাব। প্রযোজ্য NPS নিয়ম যাচাই করুন।';

  @override
  String get falcExpProcFeeTax =>
      'কর শুধুমাত্র প্রসেসিং ফির ওপর প্রযোজ্য। অন্যান্য চার্জ প্রদত্ত অনুযায়ী যোগ করা হয়; ঋণদাতা ভেদে করের নিয়ম ভিন্ন হতে পারে।';

  @override
  String get falcExpUtilExceed100 =>
      'ব্যালেন্স নির্ধারিত সীমা ছাড়িয়ে গেলে ব্যবহার ১০০% অতিক্রম করতে পারে।';

  @override
  String falcExpFdCompoundedN(String n) {
    return 'স্থায়ী আমানতের রিটার্ন বছরে $n বার চক্রবৃদ্ধি হয় (প্রযোজ্য হলে TDS-এর আগে)।';
  }

  @override
  String get finProCancel => 'বাতিল করুন';

  @override
  String get finProSend => 'পাঠান';

  @override
  String get finProIcaiTitle => 'ICAI সদস্যের শংসাপত্র যাচাই করুন';

  @override
  String get finProIcaiSubtitle =>
      'প্রাতিষ্ঠানিক CA স্বীকৃতির জন্য আপনার অফিসিয়াল সদস্যপদ রেকর্ড জমা দিন।';

  @override
  String get finProIcaiSubmittedMsg =>
      'প্রাতিষ্ঠানিক যাচাইয়ের জন্য ICAI শংসাপত্র সফলভাবে জমা দেওয়া হয়েছে।';

  @override
  String get finProIcaiFullName => 'CA-এর সম্পূর্ণ নাম';

  @override
  String get finProIcaiFullNameHint => 'যেমন CA রাজেশ শর্মা';

  @override
  String get finProIcaiFirmName => 'ফার্ম / অনুশীলনের নাম';

  @override
  String get finProIcaiFirmNameHint =>
      'যেমন শর্মা অ্যান্ড অ্যাসোসিয়েটস এলএলপি';

  @override
  String get finProIcaiMembershipNo => 'ICAI সদস্যপদ / রেজিস্ট্রেশন নম্বর';

  @override
  String get finProIcaiEmail => 'পেশাদার ইমেল';

  @override
  String get finProIcaiCopLabel => 'সার্টিফিকেট অফ প্র্যাকটিস (COP)';

  @override
  String get finProIcaiDesignationLabel => 'সদস্যের পদবী';

  @override
  String get finProIcaiChapterLabel => 'ICAI আঞ্চলিক পরিষদ চ্যাপ্টার';

  @override
  String get finProIcaiAddressLabel => 'পেশাদার অফিসের ঠিকানা';

  @override
  String get finProIcaiAddressHint =>
      'নিবন্ধিত অনুশীলনের ঠিকানা, শহর, রাজ্য এবং পিনকোড লিখুন...';

  @override
  String get finProIcaiSubmitShort => 'যাচাইকরণ জমা দিন';

  @override
  String get finProIcaiSubmitFull => 'ICAI যাচাইকরণের জন্য জমা দিন';

  @override
  String get finProCopActive => 'সক্রিয়';

  @override
  String get finProCopInactive => 'নিষ্ক্রিয়';

  @override
  String get finProCopApplied => 'আবেদিত';

  @override
  String get finProCopUnderRenewal => 'নবায়নাধীন';

  @override
  String get finProDesigAca => 'অ্যাসোসিয়েট সদস্য (ACA)';

  @override
  String get finProDesigFca => 'ফেলো সদস্য (FCA)';

  @override
  String get finProErrFullName => 'অনুগ্রহ করে আপনার CA-এর সম্পূর্ণ নাম লিখুন।';

  @override
  String get finProErrRegNo =>
      'অনুগ্রহ করে একটি বৈধ ৬-সংখ্যার ICAI সদস্যপদ / রেজিস্ট্রেশন নম্বর লিখুন।';

  @override
  String get finProErrFirmName =>
      'অনুগ্রহ করে আপনার ফার্ম / অনুশীলনের নাম লিখুন।';

  @override
  String get finProErrProfEmail =>
      'অনুগ্রহ করে একটি বৈধ অফিসিয়াল পেশাদার ইমেল লিখুন।';

  @override
  String get finProRegisterClientTitle => 'নতুন করদাতা ক্লায়েন্ট নিবন্ধন করুন';

  @override
  String get finProTaxpayerFullName => 'করদাতার সম্পূর্ণ নাম';

  @override
  String get finProEmailAddressUpper => 'ইমেল ঠিকানা';

  @override
  String get finProTaxRegimeUpper => 'কর ব্যবস্থা';

  @override
  String get finProNewTaxRegime => 'নতুন কর ব্যবস্থা';

  @override
  String get finProOldTaxRegime => 'পুরানো কর ব্যবস্থা';

  @override
  String get finProEstAnnualIncome => 'আনুমানিক বার্ষিক আয় (₹)';

  @override
  String get finProRegisterClientBtn => 'ক্লায়েন্ট নিবন্ধন করুন';

  @override
  String get finProRequestDocTitle => 'করদাতার কাছ থেকে নথি অনুরোধ করুন';

  @override
  String get finProSelectClientUpper => 'ক্লায়েন্ট নির্বাচন করুন';

  @override
  String get finProSelectClientPlaceholder => 'ক্লায়েন্ট নির্বাচন করুন...';

  @override
  String get finProRequestTitleUpper => 'অনুরোধের শিরোনাম';

  @override
  String get finProRequestTitleHint => 'যেমন Form 16 Q4, Q1 GST লেজার...';

  @override
  String get finProDescInstructionsUpper => 'বিবরণ / নির্দেশাবলী';

  @override
  String get finProDescInstructionsHint =>
      'অনুগ্রহ করে ক্লায়েন্টের জন্য নির্দেশাবলী লিখুন...';

  @override
  String get finProDocCategoryUpper => 'নথির বিভাগ';

  @override
  String get finProPriorityUpper => 'অগ্রাধিকার';

  @override
  String get finProPriorityLow => 'কম';

  @override
  String get finProPriorityMedium => 'মাঝারি';

  @override
  String get finProPriorityHigh => 'উচ্চ';

  @override
  String get finProPriorityCritical => 'জরুরি';

  @override
  String get finProDocRequestIssued => 'নথির অনুরোধ সফলভাবে জারি করা হয়েছে।';

  @override
  String get finProIssueRequestBtn => 'অনুরোধ জারি করুন';

  @override
  String get finProVerifyInvoiceHeader => 'বিক্রেতার চালান যাচাই করুন';

  @override
  String get finProVendorGstin => 'বিক্রেতার GSTIN';

  @override
  String get finProVendorName => 'বিক্রেতার নাম';

  @override
  String get finProInvoiceTotalInr => 'চালানের মোট পরিমাণ (INR)';

  @override
  String get finProGstRatePct => 'GST হার %';

  @override
  String get finProMatchGstr2b => 'GSTR-2B ম্যাচ করুন';

  @override
  String get finProSettleReconciliationBtn => 'সমন্বয় স্থিতি নিষ্পত্তি করুন';

  @override
  String get finProInviteTeamTitle => 'নতুন টিম সদস্যকে আমন্ত্রণ জানান';

  @override
  String get finProEmailMailIdUpper => 'ইমেল ঠিকানা (মেল আইডি)';

  @override
  String get finProProposedRoleUpper => 'প্রস্তাবিত ভূমিকা / পদবী';

  @override
  String get finProSendInvitationBtn => 'আমন্ত্রণ পাঠান';

  @override
  String get finProErrValidEmail => 'অনুগ্রহ করে একটি বৈধ ইমেল ঠিকানা লিখুন।';

  @override
  String finProInvitationSentTo(String email) {
    return '$email-এ আমন্ত্রণ পাঠানো হয়েছে';
  }

  @override
  String get finProAssignTaskTitle => 'প্র্যাকটিস অপারেশন কাজ নির্ধারণ করুন';

  @override
  String get finProOwnerEmailLabel =>
      'ব্যবসার মালিকের ইমেল (সিঙ্ক ও বিজ্ঞপ্তির জন্য) *';

  @override
  String get finProTaskDescTitleUpper => 'কাজের বিবরণের শিরোনাম';

  @override
  String get finProTaskDescHint =>
      'রিটার্ন খসড়া করুন, বিনিয়োগের ছাড় যাচাই করুন...';

  @override
  String get finProDueDateUpper => 'নির্ধারিত তারিখ';

  @override
  String get finProRequireDocUpload =>
      'ক্লায়েন্টের কাছ থেকে নথি আপলোড প্রয়োজন';

  @override
  String get finProAssignTaskBtn => 'কাজ নির্ধারণ করুন';

  @override
  String finProTaskAssignedNamed(String title, String client) {
    return 'অপারেশন কাজ \"$title\" সফলভাবে $client-কে নির্ধারণ করা হয়েছে।';
  }

  @override
  String finProTaskAssignedGeneric(String client) {
    return 'অপারেশন কাজ সফলভাবে $client-কে নির্ধারণ করা হয়েছে।';
  }

  @override
  String get finProFintechChecklistTitle =>
      'FIN-PRO-নির্ধারিত কমপ্লায়েন্স চেকলিস্ট';

  @override
  String get finProFintechChecklistDesc =>
      'এগুলি আপনার সংযুক্ত FIN-PRO দ্বারা আপনার অ্যাকাউন্টে নির্ধারিত লাইভ কমপ্লায়েন্স এবং অডিট কাজ। রিয়েল টাইমে স্থিতি সিঙ্ক করতে সেগুলিকে \'সম্পন্ন\' বা \'চলমান\' হিসাবে চিহ্নিত করুন।';

  @override
  String get finProTaskDetailsUpper => 'কাজের বিবরণ';

  @override
  String get finProFilingStatusActionUpper => 'ফাইলিং স্থিতি / পদক্ষেপ';

  @override
  String get finProUploadedLabel => 'আপলোড হয়েছে';

  @override
  String get finProAccountantConnection => 'অ্যাকাউন্ট্যান্ট\nসংযোগ';

  @override
  String get finProConnectedBadge => 'সংযুক্ত';

  @override
  String finProAuthAccountantPartner(String date) {
    return 'অনুমোদিত অ্যাকাউন্ট্যান্ট পার্টনার • $date থেকে সংযুক্ত';
  }

  @override
  String get finProSecurityClearanceTitle =>
      'নিরাপত্তা ছাড়পত্র এবং ভাগ করা সুবিধা:';

  @override
  String get finProPrivGstTitle => 'GST এবং কর রেকর্ড পরীক্ষা করুন';

  @override
  String get finProPrivGstSub => 'ইনপুট ক্রেডিট ও ফাইলিং স্থিতি যাচাই করে';

  @override
  String get finProPrivFraudTitle => 'চালান ও জালিয়াতির ঝুঁকি বিশ্লেষণ করুন';

  @override
  String get finProPrivFraudSub =>
      'সন্দেহজনক পেমেন্ট ও ভ্যারিয়েন্স স্কোর চিহ্নিত করে';

  @override
  String get finProPrivIntlTitle => 'আন্তর্জাতিক অ্যাকাউন্ট ম্যাপ করুন';

  @override
  String get finProPrivIntlSub => 'IFRS / US GAAP লেআউট ম্যাপিং';

  @override
  String get finProPrivBankTitle => 'ব্যাংক ফিড লেনদেন সমন্বয় করুন';

  @override
  String get finProPrivBankSub => 'ইনবাউন্ড লেজার পেমেন্ট মেলায়';

  @override
  String get finProPortalCredsTitle =>
      'সরকারি ও কমপ্লায়েন্স পোর্টাল শংসাপত্র (ব্যক্তিগত শেয়ারিং)';

  @override
  String get finProPortalCredsDesc =>
      'আপনি শেয়ার করার সিদ্ধান্ত নেওয়ার পরেই কেবল আপনার সংযুক্ত চার্টার্ড অ্যাকাউন্ট্যান্ট / অডিটর এই শংসাপত্রগুলি অ্যাক্সেস করতে পারবেন।';

  @override
  String get finProShowPassword => 'পাসওয়ার্ড দেখুন';

  @override
  String get finProStatusLabel => 'স্থিতি: ';

  @override
  String get finProSharedWithCa => 'CA-এর সাথে শেয়ার করা হয়েছে';

  @override
  String get finProNotShared => 'শেয়ার করা হয়নি';

  @override
  String finProSaveSharePortal(String portal) {
    return 'সংরক্ষণ করুন ও CA-এর সাথে $portal শেয়ার করুন';
  }

  @override
  String get finProPortalsSupportedTitle => 'সমর্থিত কমপ্লায়েন্স ও কর পোর্টাল';

  @override
  String get finProPaymentHistoryTitle => 'পেশাদার পরিষেবা পেমেন্ট ইতিহাস';

  @override
  String get finProNoPaymentHistory =>
      'এখনও কোনো পেমেন্ট ইতিহাস রেকর্ড করা হয়নি।';

  @override
  String get finProChatHint => 'আপনার FIN-PRO পার্টনারকে বার্তা লিখুন...';

  @override
  String get finProIcaiAuditTitle => 'ICAI শংসাপত্র অডিট ও যাচাইকরণ';

  @override
  String get finProIcaiAuditSubtitle =>
      'FIN-PRO স্যুটের জন্য সংবিধিবদ্ধ চার্টার্ড অ্যাকাউন্ট্যান্ট নিবন্ধন যাচাইকরণ';

  @override
  String get finProIcaiCopStatusLabel =>
      'সার্টিফিকেট অফ প্র্যাকটিস (COP) স্থিতি';

  @override
  String get finProIcaiDesigClassLabel => 'পদবী / শ্রেণিবিভাগ';

  @override
  String get finProIcaiJurisdictionLabel => 'আঞ্চলিক পরিষদের এখতিয়ার';

  @override
  String get finProIcaiRegOfficeLabel => 'নিবন্ধিত অফিসের ঠিকানা';

  @override
  String get finProIcaiRegOfficeHint =>
      'ICAI রেকর্ড অনুযায়ী ফার্ম বা অনুশীলনের নিবন্ধিত ঠিকানা লিখুন';

  @override
  String get finProIcaiSubmitInstitutional =>
      'প্রাতিষ্ঠানিক যাচাইকরণের জন্য জমা দিন';

  @override
  String get finProCopActiveValid => 'সক্রিয় (বৈধ COP ধারণকারী)';

  @override
  String get finProCopInactiveTransfer => 'নিষ্ক্রিয় / স্থানান্তরাধীন';

  @override
  String get finProTabHome => 'হোম';

  @override
  String get finProTabClients => 'ক্লায়েন্ট';

  @override
  String get finProTabTasks => 'কাজ';

  @override
  String get finProTabTeams => 'টিম';

  @override
  String get finProTabTimeTracking => 'সময় ট্র্যাকিং';

  @override
  String get finProTabWorkpaper => 'ওয়ার্কপেপার';

  @override
  String get finProTabSmartVouching => 'স্মার্ট ভাউচিং ও স্যাম্পলার';

  @override
  String get finProTabFixedAsset => 'স্থায়ী সম্পদ ও অবচয়';

  @override
  String get finProTabDirectBrs => 'ডাইরেক্ট ব্যাংক BRS ইঞ্জিন';

  @override
  String get finProTabRuleBook => 'রুল বুক';

  @override
  String get finProTabConsult => 'পরামর্শ';

  @override
  String get finProTabReports => 'রিপোর্ট';

  @override
  String get finProTabSeniorCa => 'সিনিয়র CA';

  @override
  String get finProTabTaxAuditor => 'ট্যাক্স অডিটর';

  @override
  String get finProHeroTitle => 'অডিটর ও অ্যাডভাইজরি ওয়ার্কস্পেস';

  @override
  String get finProHeroSubtitle =>
      'সংবিধিবদ্ধ ও কর অডিট মডিউল এবং ICAI ডিজিটাল ওয়ার্কপেপার';

  @override
  String get finProBadgeIcaiVerified => 'ICAI যাচাইকৃত';

  @override
  String get finProBadgeActivePractice => 'সক্রিয় অনুশীলন';

  @override
  String get finProComplianceScore => 'কমপ্লায়েন্স স্কোর';

  @override
  String get finProStatutoryTrackers => 'সংবিধিবদ্ধ ট্র্যাকার';

  @override
  String get finProClientPortfolios => 'ক্লায়েন্ট পোর্টফোলিও';

  @override
  String get finProIcaiDetailsBtn => 'ICAI বিবরণ';

  @override
  String get finProVerifyIcaiBtn => 'ICAI যাচাই করুন';

  @override
  String get finProAddClientBtn => 'ক্লায়েন্ট যোগ করুন';

  @override
  String get finProHeroBanner => 'FIN-PRO ফার্ম অ্যাডভাইজরি ওয়ার্কস্পেস';

  @override
  String get finProActiveAuditsLabel => 'সক্রিয় কমপ্লায়েন্স অডিট';

  @override
  String get finProSigningPartner => 'স্বাক্ষরকারী পার্টনার / অডিটর';

  @override
  String get finProIcaiAccreditedBadge => 'ICAI স্বীকৃত';

  @override
  String get finProVerificationRequiredBadge => 'যাচাইকরণ প্রয়োজন';

  @override
  String get finProVerifyIcaiPrompt =>
      'স্বয়ংক্রিয় UDIN তৈরি ও সংবিধিবদ্ধ ই-ফাইলিং সক্ষম করতে ICAI সদস্যপদ ও COP যাচাই করুন।';

  @override
  String get finProVerifyIcaiCredsBtn => 'ICAI শংসাপত্র যাচাই করুন';

  @override
  String get finProCredsVerifiedBtn => 'শংসাপত্র যাচাইকৃত';

  @override
  String get finProStatTotalClients => 'মোট প্র্যাকটিস ক্লায়েন্ট';

  @override
  String get finProStatActiveTaxpayers => 'সক্রিয় করদাতা পোর্টাল';

  @override
  String get finProStatAwaitingUploads => 'ক্লায়েন্ট আপলোডের অপেক্ষায়';

  @override
  String get finProStatOutboundPending => 'আউটবাউন্ড অনুরোধ মুলতুবি';

  @override
  String get finProStatOpenTasks => 'খোলা কমপ্লায়েন্স কাজ';

  @override
  String get finProStatChecklistItems => 'ফাইলিং চেকলিস্ট আইটেম';

  @override
  String get finProStatTimesheetRecords => 'টাইমশিট রেকর্ড';

  @override
  String get finProStatLoggedBlocks => 'লগ করা পরামর্শ ব্লক';

  @override
  String get finProQuickActionsTitle => 'দ্রুত প্র্যাকটিস পদক্ষেপ';

  @override
  String get finProQuickAddClient => 'নতুন প্র্যাকটিস ক্লায়েন্ট যোগ করুন';

  @override
  String get finProQuickRequestDoc => 'ক্লায়েন্টের নথি অনুরোধ করুন';

  @override
  String get finProQuickCreateTask => 'অপারেশন কাজ তৈরি করুন';

  @override
  String get finProActivateFinPro => 'FIN-PRO সক্রিয় করুন';

  @override
  String get finProSelectPlanPrompt =>
      'সক্রিয় করতে একটি FIN-PRO সাবস্ক্রিপশন প্ল্যান নির্বাচন করুন:';

  @override
  String get finProActivateBtn => 'সক্রিয় করুন';

  @override
  String get finProRunComplianceScan => 'কমপ্লায়েন্স স্ক্যান চালান';

  @override
  String get finProRunScanBtn => 'স্ক্যান চালান';

  @override
  String get finProNoClientsScan =>
      'কমপ্লায়েন্স স্ক্যান চালানোর জন্য কোনো সংযুক্ত ক্লায়েন্ট পাওয়া যায়নি।';

  @override
  String get finProNoIssuesDetected =>
      'কোনো কমপ্লায়েন্স সমস্যা পাওয়া যায়নি।';

  @override
  String get finProCloseBtn => 'বন্ধ করুন';

  @override
  String get finProBackToTeams => 'টিমে ফিরে যান';

  @override
  String get finProTeamInvitationsTitle => 'টিম আমন্ত্রণ ও অনুরোধ';

  @override
  String get finProTeamInvitationsSub =>
      'যোগদানের অনুরোধ অনুমোদন করুন বা মুলতুবি আমন্ত্রণ ট্র্যাক করুন।';

  @override
  String get finProNoPendingRequests => 'কোনো মুলতুবি অনুরোধ নেই';

  @override
  String get finProNoPendingRequestsSub =>
      'সকল টিম আমন্ত্রণ এবং সদস্য অনুরোধ সম্পূর্ণভাবে প্রক্রিয়া করা হয়েছে।';

  @override
  String get finProIncomingInvitations => 'আগত আমন্ত্রণ';

  @override
  String get finProOutgoingInvitations => 'প্রেরিত আমন্ত্রণ';

  @override
  String get finProAcceptBtn => 'গ্রহণ করুন';

  @override
  String get finProDeclineBtn => 'প্রত্যাখ্যান করুন';

  @override
  String get finProRevokeBtn => 'প্রত্যাহার করুন';

  @override
  String get finProInvitationAccepted => 'আমন্ত্রণ গৃহীত হয়েছে';

  @override
  String get finProInvitationDeclined => 'আমন্ত্রণ প্রত্যাখ্যাত হয়েছে';

  @override
  String get finProInvitationRevoked => 'আমন্ত্রণ প্রত্যাহার করা হয়েছে';

  @override
  String get finProReportsTitle => 'ফাইলিং কমপ্লায়েন্স ও মাস্টার শীট';

  @override
  String get finProCompileMasterBtn => 'মাস্টার অডিট শীট সংকলন করুন';

  @override
  String get finProNoClientsInDb =>
      'ওয়ার্কস্পেস ডাটাবেসে কোনো প্র্যাকটিস ক্লায়েন্ট নিবন্ধিত নেই।';

  @override
  String get subHeaderTitle => 'সাবস্ক্রিপশন ও বিলিং';

  @override
  String get subHeaderSubtitle =>
      'আপনার সাবস্ক্রিপশন, ফিচার এবং বিলিং ইতিহাস পরিচালনা করুন।';

  @override
  String get subAnnualBillingCycle => 'বার্ষিক বিলিং চক্র';

  @override
  String get subMonthlyBillingCycle => 'মাসিক বিলিং চক্র';

  @override
  String get subActiveUpper => 'সক্রিয়';

  @override
  String get subLoading => 'লোড হচ্ছে...';

  @override
  String get subFreePlan => 'ফ্রি প্ল্যান';

  @override
  String get subConnectAccountPrompt =>
      'আপনার সক্রিয় সাবস্ক্রিপশনের বিবরণ দেখতে আপনার অ্যাকাউন্ট সংযুক্ত করুন।';

  @override
  String subIncludedViaBundle(String plan, String email) {
    return '$plan বান্ডেলের মাধ্যমে অন্তর্ভুক্ত ($email)।';
  }

  @override
  String subActiveForUser(String user, String tier) {
    return '$user ($tier)-এর জন্য সক্রিয়।';
  }

  @override
  String get subNextRenewalUpper => 'পরবর্তী নবায়ন';

  @override
  String get subSubscriptionUpper => 'সাবস্ক্রিপশন';

  @override
  String get subActivePlanPrefix => 'সক্রিয় প্ল্যান:  ';

  @override
  String get subPaymentNotConfirmedTitle => 'পেমেন্ট নিশ্চিত হয়নি';

  @override
  String get subOrderNotFoundDefault =>
      'Cliks এই অর্ডার বা এর যাচাইকরণ এন্ডপয়েন্ট খুঁজে পায়নি (HTTP 404)। পুনরায় পেমেন্ট করার আগে আপনার অর্ডার রেফারেন্স সংরক্ষণ করুন এবং সহায়তার সাথে যোগাযোগ করুন।';

  @override
  String get subRecheckStatus => 'স্থিতি পুনরায় পরীক্ষা করুন';

  @override
  String subPlanActivated(String plan) {
    return 'প্ল্যান সক্রিয় হয়েছে: $plan';
  }

  @override
  String subPaymentStatusPendingMsg(String orderId, String status) {
    return 'অর্ডার $orderId-এর পেমেন্ট বর্তমানে \"$status\"। নতুন চার্জ তৈরি না করে পুনরায় যাচাই করতে স্থিতি পুনরায় পরীক্ষা করুন-এ ট্যাপ করুন।';
  }

  @override
  String subCouldNotConfirmOrder(String orderId, String statusSuffix) {
    return 'Cliks অর্ডার $orderId$statusSuffix নিশ্চিত করতে পারেনি। পুনরায় পেমেন্ট না করে যাচাইকরণ পুনরায় চেষ্টা করতে স্থিতি পুনরায় পরীক্ষা করুন-এ ট্যাপ করুন।';
  }

  @override
  String subIncompleteCashfreeSession(String orderId) {
    return 'সার্ভার অর্ডার $orderId-এর জন্য একটি অসম্পূর্ণ Cashfree সেশন ফিরিয়ে দিয়েছে।';
  }

  @override
  String get subPaymentCancelled => 'পেমেন্ট বাতিল করা হয়েছে।';

  @override
  String subCashfreeConnectFailed(String orderId) {
    return 'Cliks অর্ডার $orderId-এর জন্য Cashfree চেকআউটের সাথে সংযোগ করতে পারেনি। পুনরায় পেমেন্ট করার আগে আপনার অর্ডার রেফারেন্স সংরক্ষণ করুন এবং সহায়তার সাথে যোগাযোগ করুন।';
  }

  @override
  String subUpgradePlanTitle(String plan) {
    return 'প্ল্যান আপগ্রেড করুন — $plan';
  }

  @override
  String subMonthlyAmountChip(int amount) {
    return 'মাসিক (₹$amount)';
  }

  @override
  String subAnnualAmountChip(int amount) {
    return 'বার্ষিক (₹$amount)';
  }

  @override
  String get subCustomerNameLabel => 'গ্রাহকের নাম';

  @override
  String get subCustomerEmailLabel => 'গ্রাহকের ইমেল';

  @override
  String get subCustomerPhoneLabel => 'গ্রাহকের ফোন (১০ সংখ্যা)';

  @override
  String subOrderCreated(String orderId) {
    return 'অর্ডার তৈরি হয়েছে: $orderId';
  }

  @override
  String subEnvironmentLabel(String env, String mode) {
    return 'পরিবেশ: $env ($mode)';
  }

  @override
  String get subOpenCashfreePayment => 'Cashfree পেমেন্ট খুলুন';

  @override
  String get subErrFieldsRequired => 'নাম, ইমেল এবং ফোন প্রয়োজন।';

  @override
  String subCreateOrderAmount(int amount) {
    return 'অর্ডার তৈরি করুন (₹$amount)';
  }

  @override
  String subPlanVerifiedMsg(String status, String tier) {
    return 'প্ল্যান যাচাইকৃত ($status): $tier';
  }

  @override
  String get subVerifyActivatePlan => 'প্ল্যান যাচাই ও সক্রিয় করুন';

  @override
  String get subAllPlansComparison => 'সকল প্ল্যানের তুলনা';

  @override
  String get subAllPlansComparisonSub =>
      'সম্পূর্ণ ১০-বিভাগের ফিচার তুলনা প্রসারিত বা সংকুচিত করতে ক্লিক করুন।';

  @override
  String get subAnnualToggle => 'বার্ষিক';

  @override
  String get subSave20 => '২০% সাশ্রয়';

  @override
  String get subMonthlyToggle => 'মাসিক';

  @override
  String get subPerMonthSlash => ' / মাস';

  @override
  String get subPerYearSlash => ' / বছর';

  @override
  String get subFreeForever => 'চিরকালের জন্য ফ্রি';

  @override
  String subBilledMonthly(String price) {
    return 'মাসিক বিল ($price/মাস)';
  }

  @override
  String get subProcessing => 'প্রক্রিয়াকরণ হচ্ছে...';

  @override
  String get subYourCurrentPlan => 'আপনার বর্তমান প্ল্যান';

  @override
  String get subYourActivePlan => 'আপনার সক্রিয় প্ল্যান';

  @override
  String get subSwitchToFree => 'ফ্রি-তে পরিবর্তন করুন';

  @override
  String get subUpgradeYourPlan => 'আপনার প্ল্যান আপগ্রেড করুন';

  @override
  String get subUpgradePlanBtn => 'প্ল্যান আপগ্রেড করুন';

  @override
  String get subDowngradeToFreeMsg =>
      'ফ্রি-তে ডাউনগ্রেড করতে সহায়তার সাথে যোগাযোগ করুন বা নবায়ন বাতিল করুন।';

  @override
  String get subWhatsIncludedUpper => 'কী কী অন্তর্ভুক্ত';

  @override
  String get subBackToSubscription => 'সাবস্ক্রিপশনে ফিরে যান';

  @override
  String get subPlatformFeatures => 'প্ল্যাটফর্ম ফিচার';

  @override
  String get subCompareQuotas => 'সঠিক কোটা ও প্যারামিটার তুলনা করুন';

  @override
  String get subBillingHistoryTitle => 'বিলিং ও স্টেটমেন্ট ইতিহাস';

  @override
  String get subInvoiceIdUpper => 'চালান আইডি';

  @override
  String get subBillingDateUpper => 'বিলিং তারিখ';

  @override
  String get subTierDetailsUpper => 'টিয়ার বিবরণ';

  @override
  String get subStatusUpper => 'স্থিতি';

  @override
  String get subAmountPaidUpper => 'প্রদত্ত পরিমাণ';

  @override
  String get subStatusPaid => 'পরিশোধিত';

  @override
  String subSaveAmount(String amount) {
    return '₹$amount সাশ্রয়';
  }

  @override
  String subEquivalentPerMonth(int amount) {
    return '(প্রতি মাসে ₹$amount-এর সমতুল্য)';
  }

  @override
  String get subPlanFree => 'ফ্রি';

  @override
  String get subPlanStandard => 'স্ট্যান্ডার্ড';

  @override
  String get subPlanGrowth => 'গ্রোথ';

  @override
  String get subPlanElite => 'এলিট';

  @override
  String get subPlanFreeWho =>
      'দৈনন্দিন ক্রেতা এবং সাধারণ খরচ ট্র্যাককারীদের জন্য।';

  @override
  String get subPlanStandardWho =>
      'সক্রিয় বাজেটার, পরিবার এবং নিয়মিত বিল-বিভাজনকারীদের জন্য।';

  @override
  String get subPlanGrowthWho =>
      'ক্রমবর্ধমান বিনিয়োগকারী, পাওয়ার বাজেটার এবং সক্রিয় ডিল অনুসন্ধানকারীদের জন্য।';

  @override
  String get subPlanEliteWho =>
      'সম্পদ পরিকল্পনাকারী, সক্রিয় বিনিয়োগকারী এবং SME ডিল অংশগ্রহণকারীদের জন্য।';

  @override
  String get subAnnualBillStandard =>
      'বার্ষিক ₹1,188 বিল। বছরে ₹600 সাশ্রয় করুন।';

  @override
  String get subAnnualBillGrowth =>
      'বার্ষিক ₹2,388 বিল। বছরে ₹3,600 সাশ্রয় করুন।';

  @override
  String get subAnnualBillElite =>
      'বার্ষিক ₹3,588 বিল। বছরে ₹4,800 সাশ্রয় করুন।';

  @override
  String get subHeroWatchYour => 'দেখুন আপনার ';

  @override
  String get subHeroMoneyWorld => 'অর্থের জগৎ';

  @override
  String get subHeroGrow => ' বেড়ে উঠতে';

  @override
  String subShowCalcsLabel(String tier) {
    return '$tier ক্যালকুলেটর দেখুন';
  }

  @override
  String subHideCalcsLabel(String tier) {
    return '$tier ক্যালকুলেটর লুকান';
  }

  @override
  String get subCompareSubtitle =>
      'Free, Standard, Growth এবং Elite জুড়ে ১০টি বিভাগ ও ৬০টি ফিচার তুলনা করুন।';

  @override
  String subBilledAnnuallyAt(String price) {
    return 'বার্ষিক বিল $price / বছর';
  }

  @override
  String get subCellAvailable => 'উপলব্ধ';

  @override
  String get subCellLocked => 'লক করা';

  @override
  String get subCellBasic => 'বেসিক';

  @override
  String get subCellAdvanced => 'উন্নত';

  @override
  String get subCellFullAccess => 'সম্পূর্ণ অ্যাক্সেস';

  @override
  String get subCellNotListed => 'তালিকাভুক্ত নয়';

  @override
  String get subCatDashboardTracking => 'ড্যাশবোর্ড ও ট্র্যাকিং';

  @override
  String get subCatInvestments => 'বিনিয়োগ';

  @override
  String get subCatLoansDebt => 'ঋণ ও দেনা';

  @override
  String get subCatBillsRenewals => 'বিল ও নবায়ন';

  @override
  String get subCatReports => 'রিপোর্ট';

  @override
  String get subCatBanking => 'ব্যাংকিং';

  @override
  String get subCatGroupsSplits => 'গ্রুপ ও স্প্লিট';

  @override
  String get subCatPlannerWallets => 'প্ল্যানার ও ওয়ালেট';

  @override
  String get subCatStoreRewards => 'স্টোর লিঙ্ক ও পুরস্কার';

  @override
  String get subCatAnalyticsExtras => 'বিশ্লেষণ ও অতিরিক্ত';

  @override
  String get subCatSecuritySupport => 'নিরাপত্তা ও সহায়তা';

  @override
  String get subFeatDashFree =>
      'ড্যাশবোর্ড, বাজেট প্ল্যানার, বেসিক আয়/ব্যয় ট্র্যাকিং';

  @override
  String get subFeatDashStandard =>
      'ড্যাশবোর্ড, বাজেট প্ল্যানার, সম্পূর্ণ আয়/ব্যয় ব্যবস্থাপনা';

  @override
  String get subFeatDashGrowth =>
      'আর্থিক ড্যাশবোর্ড, বাজেট প্ল্যানার, আয়, ব্যয়, সেগ্রিগেশন গোল';

  @override
  String get subFeatDashElite =>
      'সম্পূর্ণ আর্থিক ড্যাশবোর্ড, বাজেট প্ল্যানার, সম্পূর্ণ আয় ও ব্যয় ব্যবস্থাপনা';

  @override
  String get subFeatInvFree => 'বিনিয়োগ পোর্টফোলিও (রিব্যালেন্সিং ব্যতীত)';

  @override
  String get subFeatInvStandard => '৫টি বিনিয়োগ তুলনা';

  @override
  String get subFeatInvGrowth => '১০টি বিনিয়োগ তুলনা';

  @override
  String get subFeatInvElite => 'সীমাহীন বিনিয়োগ তুলনা ও সেগ্রিগেশন গোল';

  @override
  String get subFeatLoanFree => 'বেসিক ঋণ ম্যাপ';

  @override
  String get subFeatLoanStandard => 'ডেট স্নোবল বিশ্লেষণ';

  @override
  String get subFeatLoanGrowth => 'উন্নত ঋণ ম্যাপ, ডেট স্নোবল ও অ্যাভালাঞ্চ';

  @override
  String get subFeatLoanElite =>
      'সম্পূর্ণ ঋণ ব্যবস্থাপনা ও ঋণ পরিশোধ প্ল্যানার';

  @override
  String get subFeatBillsFree => 'ম্যানুয়াল বিল ও নবায়ন';

  @override
  String get subFeatBillsStandard =>
      'ম্যানুয়াল বিল, নবায়ন, পয়েন্ট ইতিহাস, ওয়ারেন্টি ভল্ট';

  @override
  String get subFeatBillsGrowth =>
      'স্বয়ংক্রিয় বিল, নবায়ন, ওয়ারেন্টি ভল্ট, SpendWise (৩টি পণ্য পর্যন্ত)';

  @override
  String get subFeatBillsElite =>
      'স্বয়ংক্রিয় বিল, নবায়ন, ওয়ারেন্টি ভল্ট, সম্পূর্ণ SpendWise';

  @override
  String get subFeatRepFree => 'মাসিক আর্থিক রিপোর্ট';

  @override
  String get subFeatRepStandard => 'কাস্টম রিপোর্ট, ডেটা এক্সপোর্ট';

  @override
  String get subFeatRepGrowth =>
      'উন্নত রিপোর্ট, CA ট্যাক্স প্যাক, পয়েন্ট ইতিহাস এক্সপোর্ট';

  @override
  String get subFeatRepElite =>
      'উন্নত রিপোর্ট, CA ট্যাক্স প্যাক, ডেটা এক্সপোর্ট';

  @override
  String get subFeatBankFree => 'সীমাহীন লেনদেন';

  @override
  String get subFeatBankStandard => '২টি ব্যাংক অ্যাকাউন্ট';

  @override
  String get subFeatBankGrowth =>
      'ম্যানুয়াল সমন্বয়, ৫টি ব্যাংক অ্যাকাউন্ট, লো-ব্যালেন্স সতর্কতা';

  @override
  String get subFeatBankElite =>
      'স্বয়ংক্রিয় সমন্বয়, বাল্ক ভাউচার অডিট, ১০টি ব্যাংক অ্যাকাউন্ট';

  @override
  String get subFeatGroupFree => '২টি আর্থিক গ্রুপ, ১৫টি বিল বিভাজন';

  @override
  String get subFeatGroupStandard => '১৫টি আর্থিক গ্রুপ, সীমাহীন বিল বিভাজন';

  @override
  String get subFeatGroupGrowth =>
      'সংযুক্ত পিপল নেটওয়ার্ক, সীমাহীন গ্রুপ ও বিল বিভাজন';

  @override
  String get subFeatGroupElite =>
      'সম্পূর্ণ পিপল নেটওয়ার্ক, সীমাহীন গ্রুপ, নথি আপলোড ও রিমাইন্ডার সহ স্প্লিট ও কালেক্ট';

  @override
  String get subFeatPlanFree => 'আর্থিক প্ল্যানার, ৫টি সেগ্রিগেশন ওয়ালেট';

  @override
  String get subFeatPlanStandard => 'আর্থিক প্ল্যানার, ১৫টি সেগ্রিগেশন ওয়ালেট';

  @override
  String get subFeatPlanGrowth =>
      'আর্থিক প্ল্যানার, সীমাহীন সেগ্রিগেশন ওয়ালেট';

  @override
  String get subFeatFinProStandard =>
      'FIN-PRO প্রিভিউ, আর্থিক টুলস, অডিটর আমন্ত্রণ';

  @override
  String get subFeatFinProGrowth =>
      'সম্পূর্ণ FIN-PRO, আর্থিক টুলস, অডিটর আমন্ত্রণ';

  @override
  String get subFeatFinProElite =>
      'সম্পূর্ণ FIN-PRO, আর্থিক টুলস, নথি ডাউনলোড, অডিটর আমন্ত্রণ';

  @override
  String get subFeatStoreFree =>
      '৫টি স্টোর লিঙ্ক, স্ট্যান্ডার্ড রেফারেল পুরস্কার';

  @override
  String get subFeatStoreStandard => '১০টি স্টোর লিঙ্ক, ১.৫× রেফারেল পুরস্কার';

  @override
  String get subFeatStoreGrowth =>
      '২০টি স্টোর লিঙ্ক, ডিল ক্রেডিট সহ ২× রেফারেল পুরস্কার';

  @override
  String get subFeatStoreElite =>
      'সীমাহীন স্টোর লিঙ্ক, ডিল ক্রেডিট সহ ৩× রেফারেল পুরস্কার';

  @override
  String get subFeatAnaFree =>
      'বেসিক বিশ্লেষণ, পয়েন্ট ইতিহাস, ক্যালেন্ডার, নোটস';

  @override
  String get subFeatAnaStandard =>
      'স্ট্যান্ডার্ড বিশ্লেষণ, ক্যালেন্ডার, নোটস, বিজ্ঞাপন-মুক্ত';

  @override
  String get subFeatAnaGrowth =>
      'উন্নত বিশ্লেষণ, ক্যালেন্ডার, নোটস, বিজ্ঞাপন-মুক্ত';

  @override
  String get subFeatAnaElite =>
      'সকল বিশ্লেষণ কার্ড, পয়েন্ট ইতিহাস, ক্যালেন্ডার, নোটস, বিজ্ঞাপন-মুক্ত';

  @override
  String get subFeatSecFree => 'SSL/TLS, বেসিক সহায়তা';

  @override
  String get subFeatSecStandard => 'SSL/TLS, অগ্রাধিকার সহায়তা';

  @override
  String get subFeatSecGrowthElite => 'SSL/TLS, ডেডিকেটেড সহায়তা';

  @override
  String get plannerSubtitle =>
      'সহজেই আসন্ন ট্রান্সফার ও কালেকশন নির্ধারণ এবং পরিচালনা করুন।';

  @override
  String get plannerTabPaymentPlanner => 'পেমেন্ট প্ল্যানার';

  @override
  String get plannerTabMyPlans => 'আমার প্ল্যান';

  @override
  String get plannerSchedulePayment => 'পেমেন্ট নির্ধারণ করুন';

  @override
  String get plannerEditScheduledPayment => 'নির্ধারিত পেমেন্ট সম্পাদনা করুন';

  @override
  String get plannerScheduleNewPayment => 'নতুন পেমেন্ট নির্ধারণ করুন';

  @override
  String get plannerSelectAccountFirst =>
      'প্রথমে একটি অ্যাকাউন্ট নির্বাচন করুন।';

  @override
  String get plannerPaymentScheduledSuccess =>
      'পেমেন্ট সফলভাবে নির্ধারিত হয়েছে।';

  @override
  String get plannerPaymentUpdatedSuccess => 'নির্ধারিত পেমেন্ট আপডেট হয়েছে।';

  @override
  String get plannerActionFailed =>
      'পদক্ষেপ ব্যর্থ হয়েছে। অনুগ্রহ করে আবার চেষ্টা করুন।';

  @override
  String get plannerFailedToLoad => 'নির্ধারিত পেমেন্ট লোড করতে ব্যর্থ হয়েছে।';

  @override
  String get plannerTotalScheduledUpper => 'মোট নির্ধারিত';

  @override
  String get plannerTotalSendedUpper => 'মোট প্রেরিত';

  @override
  String get plannerTotalReceivedUpper => 'মোট প্রাপ্ত';

  @override
  String get plannerPendingTaskUpper => 'মুলতুবি কাজ';

  @override
  String get plannerTotalScheduled => 'মোট নির্ধারিত';

  @override
  String get plannerTotalSended => 'মোট প্রেরিত';

  @override
  String get plannerTotalReceived => 'মোট প্রাপ্ত';

  @override
  String get plannerPendingTask => 'মুলতুবি কাজ';

  @override
  String plannerNPlans(int count) {
    return '$countটি প্ল্যান';
  }

  @override
  String plannerNActive(int count) {
    return '$countটি সক্রিয়';
  }

  @override
  String get plannerBannerUpper => 'পুনরাবৃত্ত পেমেন্ট প্ল্যানার';

  @override
  String get plannerAutoScheduleUpper => 'স্বয়ংক্রিয় নির্ধারণ';

  @override
  String get plannerFilterAll => 'সব';

  @override
  String get plannerFilterSend => 'পাঠান';

  @override
  String get plannerFilterReceived => 'প্রাপ্ত';

  @override
  String get plannerSearchSchedules => 'সময়সূচী খুঁজুন...';

  @override
  String get plannerMarkPending => 'মুলতুবি চিহ্নিত করুন';

  @override
  String get plannerMarkCompleted => 'সম্পন্ন চিহ্নিত করুন';

  @override
  String get plannerStatusUpdated => 'স্থিতি আপডেট হয়েছে।';

  @override
  String get plannerPaymentDeleted => 'নির্ধারিত পেমেন্ট মুছে ফেলা হয়েছে।';

  @override
  String get plannerNoScheduledPayments =>
      'কোনো নির্ধারিত পেমেন্ট পাওয়া যায়নি।';

  @override
  String get plannerSelectAccountTitle => 'একটি অ্যাকাউন্ট নির্বাচন করুন';

  @override
  String get plannerSelectAccountBody =>
      'নির্ধারিত পেমেন্ট লোড ও পরিচালনা করতে উপরের বারে একটি সক্রিয় অ্যাকাউন্ট বেছে নিন।';

  @override
  String get plannerAccountChangedErr =>
      'সক্রিয় অ্যাকাউন্ট পরিবর্তিত হয়েছে। চালিয়ে যেতে এই ফর্মটি আবার খুলুন।';

  @override
  String get plannerFailedToSchedule =>
      'পেমেন্ট নির্ধারণ করতে ব্যর্থ হয়েছে। অনুগ্রহ করে আবার চেষ্টা করুন।';

  @override
  String get plannerIAmSending => 'আমি পাঠাচ্ছি';

  @override
  String get plannerIAmReceiving => 'আমি পাচ্ছি';

  @override
  String get plannerReferenceNameUpper => 'রেফারেন্স নাম';

  @override
  String get plannerReferenceNameHint => 'যেমন মাসিক ভাড়া, ক্লায়েন্ট পেমেন্ট';

  @override
  String get plannerAmountInrUpper => 'পরিমাণ (₹)';

  @override
  String get plannerScheduledDateUpper => 'নির্ধারিত তারিখ';

  @override
  String get plannerAddGoalTitle => 'আর্থিক লক্ষ্য যোগ করুন';

  @override
  String get plannerGoalTitleLabel => 'লক্ষ্যের শিরোনাম';

  @override
  String get plannerSaveGoalBtn => 'লক্ষ্য সংরক্ষণ করুন';

  @override
  String get myPlansSubtitle =>
      'এক জায়গায় আপনার আর্থিক পরিকল্পনা তৈরি, পরিচালনা এবং ট্র্যাক করুন।';

  @override
  String get myPlansLocalNotice =>
      'পরিকল্পনাগুলি বর্তমানে এই ডিভাইসে সংরক্ষিত আছে।';

  @override
  String get myPlansAddPlan => 'প্ল্যান যোগ করুন';

  @override
  String get myPlansEditPlan => 'প্ল্যান সম্পাদনা করুন';

  @override
  String get myPlansDeletePlan => 'প্ল্যান মুছুন';

  @override
  String get myPlansEnterPlanName => 'অনুগ্রহ করে একটি প্ল্যানের নাম লিখুন।';

  @override
  String get myPlansTotalPlansUpper => 'মোট প্ল্যান';

  @override
  String get myPlansTotalBudgetUpper => 'মোট পরিকল্পিত বাজেট';

  @override
  String get myPlansTotalSavedUpper => 'মোট সঞ্চয়';

  @override
  String get myPlansTotalPaidUpper => 'মোট প্রদত্ত পরিমাণ';

  @override
  String get myPlansCompletedUpper => 'সম্পন্ন প্ল্যান';

  @override
  String get myPlansRemainingUpper => 'অবশিষ্ট তহবিল প্রয়োজন';

  @override
  String get myPlansEmptyInitial =>
      'এখনও কোনো প্ল্যান নেই। শুরু করতে প্ল্যান যোগ করুন নির্বাচন করুন।';

  @override
  String get myPlansEmptyFiltered =>
      'আপনার বর্তমান অনুসন্ধান বা ফিল্টারের সাথে কোনো প্ল্যান মেলে না।';

  @override
  String get myPlansSearchHint => 'প্ল্যান খুঁজুন';

  @override
  String get myPlansAllCategories => 'সকল বিভাগ';

  @override
  String get myPlansAllStatuses => 'সকল স্থিতি';

  @override
  String get myPlansCatEducation => 'শিক্ষা';

  @override
  String get myPlansCatWedding => 'বিবাহ';

  @override
  String get myPlansCatTravel => 'ভ্রমণ';

  @override
  String get myPlansCatHealthcare => 'স্বাস্থ্যসেবা';

  @override
  String get myPlansCatHome => 'বাড়ি';

  @override
  String get myPlansStatusUpcoming => 'আসন্ন';

  @override
  String get myPlansStatusInProgress => 'চলমান';

  @override
  String get myPlansStatusCompleted => 'সম্পন্ন';

  @override
  String get myPlansPlannedBudget => 'পরিকল্পিত বাজেট';

  @override
  String get myPlansSaved => 'সঞ্চিত';

  @override
  String get myPlansRemaining => 'অবশিষ্ট';

  @override
  String myPlansPctReady(String pct) {
    return '$pct% প্রস্তুত';
  }

  @override
  String get myPlansReset => 'রিসেট';

  @override
  String get myPlansSavePlan => 'প্ল্যান সংরক্ষণ করুন';

  @override
  String get myPlansPlanDetails => 'প্ল্যানের বিবরণ';

  @override
  String get myPlansPlanName => 'প্ল্যানের নাম';

  @override
  String get myPlansNameYourPlan => 'আপনার প্ল্যানের নাম দিন';

  @override
  String get myPlansCategory => 'বিভাগ';

  @override
  String get myPlansTargetDate => 'লক্ষ্য তারিখ';

  @override
  String get myPlansOptionalTargetDate => 'ঐচ্ছিক লক্ষ্য তারিখ';

  @override
  String get myPlansStatus => 'স্থিতি';

  @override
  String get myPlansNotesOptional => 'নোটস (ঐচ্ছিক)';

  @override
  String get myPlansNotesHint => 'আপনার প্ল্যান সম্পর্কে বিবরণ যোগ করুন';

  @override
  String get myPlansPaymentsFunding => 'পেমেন্ট ও তহবিল';

  @override
  String get myPlansCalcSummary => 'হিসাবের সারসংক্ষেপ';

  @override
  String get myPlansFinancialBreakdown => 'আর্থিক বিভাজন';

  @override
  String get myPlansEnterValidExpenses =>
      'আপনার তহবিলের বিভাজন দেখতে বৈধ খরচ লিখুন।';

  @override
  String get subTrialWorkspaceRunning =>
      'আপনার ওয়ার্কস্পেস Books ট্রায়াল প্ল্যানে চলছে।';

  @override
  String subTrialDaysRemaining(int days) {
    return '$days দিন বাকি';
  }

  @override
  String get topNavOpenMenu => 'মেনু খুলুন';

  @override
  String get topNavGlobalSearch => 'গ্লোবাল অনুসন্ধান';

  @override
  String get topNavGlobalSearchHint =>
      'গ্লোবাল অনুসন্ধান — পৃষ্ঠা, টুল, বৈশিষ্ট্য';

  @override
  String get topNavSearchPagesHint => 'পৃষ্ঠা, বৈশিষ্ট্য ও টুল খুঁজুন...';

  @override
  String topNavFeaturesFound(int count) {
    return '$countটি বৈশিষ্ট্য পাওয়া গেছে';
  }

  @override
  String get topNavSearchNavHint =>
      '↑↓ নেভিগেট  •  Enter নির্বাচন  •  Esc বন্ধ';

  @override
  String get topNavSearchNoMatch =>
      'কোনো মিল থাকা পৃষ্ঠা নেই। মেনু নাম দিয়ে চেষ্টা করুন।';

  @override
  String get topNavQuickToolbar => 'দ্রুত টুলবার';

  @override
  String get topNavPosSettings => 'POS সেটিংস';

  @override
  String get topNavPosMenu => 'POS মেনু';

  @override
  String get topNavSelectPosWarehouse => 'POS গুদাম নির্বাচন করুন';

  @override
  String get topNavHoldCarts => 'হোল্ড কার্ট';

  @override
  String get topNavSalesHistory => 'বিক্রয়ের ইতিহাস';

  @override
  String get topNavQuickAddProduct => 'দ্রুত পণ্য যোগ করুন';

  @override
  String get topNavFinProAuditHub => 'FIN-PRO অডিট হাব';

  @override
  String get topNavAccountSettings => 'অ্যাকাউন্ট সেটিংস';

  @override
  String get topNavOpenToolbar => 'টুলবার খুলুন';

  @override
  String get topNavCloseToolbar => 'টুলবার বন্ধ করুন';

  @override
  String get topNavUserFallback => 'ব্যবহারকারী';

  @override
  String get topNavPldShort => 'PLD';

  @override
  String topNavPointsLabel(String points) {
    return '$points পয়েন্ট';
  }

  @override
  String topNavUnreadCount(int count) {
    return '$countটি অপঠিত';
  }

  @override
  String get topNavMarkAllRead => 'সবগুলো পঠিত হিসেবে চিহ্নিত করুন';

  @override
  String get topNavMarkAsRead => 'পঠিত হিসেবে চিহ্নিত করুন';

  @override
  String get topNavRead => 'পঠিত';

  @override
  String get topNavNoNotifications => 'এখনো কোনো বিজ্ঞপ্তি নেই।';

  @override
  String get topNavNotificationFallback => 'বিজ্ঞপ্তি';

  @override
  String get topNavLedger => 'খতিয়ান';

  @override
  String get topNavCatSystem => 'সিস্টেম';

  @override
  String get topNavCatAudit => 'অডিট';

  @override
  String get topNavKindPage => 'পৃষ্ঠা';

  @override
  String get topNavKindModule => 'মডিউল';

  @override
  String get topNavSearchTitleAccounting => 'হিসাববিজ্ঞান ও খতিয়ান';

  @override
  String get topNavSearchDescAccounting =>
      'ডাবল-এন্ট্রি জেনারেল লেজার, ডে-বুক ও চার্ট অফ অ্যাকাউন্টস';

  @override
  String get topNavSearchTitleProfileKyc => 'ব্যবহারকারীর প্রোফাইল ও KYC';

  @override
  String get topNavSearchDescProfileKyc =>
      'প্রোফাইল বিবরণ, ব্যবসার নাম, অবতার এবং ইমেইল';

  @override
  String get topNavSearchTitleBooksWs => 'বুকস ওয়ার্কস্পেস';

  @override
  String get topNavSearchDescBooksWs =>
      'এন্টারপ্রাইজ ERP, ইনভয়েসিং ও অ্যাকাউন্টস';

  @override
  String get topNavSearchDescFinPro =>
      'চার্টার্ড অ্যাকাউন্ট্যান্ট পোর্টাল, ধারা 43B(h) MSME ও ফর্ম 3CD';

  @override
  String get topNavSearchDescPlanner =>
      'নির্ধারিত ও আসন্ন পেমেন্টের পরিকল্পনা করুন';

  @override
  String get topNavSearchTitleEduPlanner => 'শিক্ষা ফি ও সেমিস্টার প্ল্যানার';

  @override
  String get topNavSearchDescEduPlanner =>
      'শিক্ষা ব্যয় ও সেমিস্টার পেমেন্টের পরিকল্পনা করুন';

  @override
  String get topNavSearchDescDashboard =>
      'আপনার হিসাব ও ব্যালেন্সের সারসংক্ষেপ';

  @override
  String get topNavSearchDescFalc =>
      'সঞ্চয়, ঋণ ও করের জন্য আর্থিক ক্যালকুলেটর';

  @override
  String get topNavSearchDescIncome => 'আয় এবং প্রাপ্ত পেমেন্ট';

  @override
  String get topNavSearchDescExpenses =>
      'আপনার ব্যবসার খরচ রেকর্ড ও পর্যালোচনা করুন';

  @override
  String get topNavSearchDescPurchases => 'ক্রয় চালান এবং বিবরণ';

  @override
  String get topNavSearchTitleReports => 'রিপোর্ট ও বিশ্লেষণ';

  @override
  String get topNavSearchDescReports => 'ব্যবসায়িক রিপোর্ট ও আর্থিক তথ্য';

  @override
  String get topNavSearchTitlePaymentsWs => 'পেমেন্টস ওয়ার্কস্পেস';

  @override
  String get topNavSearchDescPaymentsWs =>
      'লেনদেন, পরিকল্পনা এবং আর্থিক সরঞ্জাম';

  @override
  String get topNavSearchDescTransactions =>
      'পেমেন্ট লেনদেন পর্যালোচনা ও পরিচালনা করুন';

  @override
  String get topNavSearchDescSegregation => 'পেমেন্ট শ্রেণীবদ্ধ ও সংগঠিত করুন';

  @override
  String get topNavSearchDescSplitCollect =>
      'ভাগ করা খরচ ভাগ করুন এবং পেমেন্ট সংগ্রহ করুন';

  @override
  String get topNavSearchTitleFinTools => 'আর্থিক সরঞ্জাম';

  @override
  String get topNavSearchDescFinTools =>
      'সিমুলেটর, আর্থিক পরিকল্পনা এবং বিনিয়োগ সরঞ্জাম';

  @override
  String get topNavSearchDescPeople => 'মানুষ, যোগাযোগ এবং সম্পর্কিত রেকর্ড';

  @override
  String get topNavSearchDescTradingDocs => 'আর্থিক শিক্ষা এবং ট্রেডিং রিসোর্স';

  @override
  String get topNavSearchTitlePld => 'পার্টনার লঞ্চ ডেস্ক';

  @override
  String get topNavSearchDescPld => 'পার্টনার লঞ্চ ডেস্ক — শীঘ্রই আসছে';

  @override
  String get topNavSearchDescReferEarn => 'যোগাযোগগুলোকে আমন্ত্রণ ও রেফার করুন';

  @override
  String get topNavSearchDescSettings =>
      'আপনার অ্যাপ্লিকেশন পছন্দসমূহ কনফিগার করুন';

  @override
  String get topNavSearchDescHelp => 'সহায়তা এবং নির্দেশনা';

  @override
  String get acctMenuPrimaryToast =>
      'অ্যাকাউন্ট প্রাথমিক হিসেবে সেট করা হয়েছে।';

  @override
  String get acctMenuMakePrimary => 'প্রাথমিক করুন';

  @override
  String get acctMenuManageAccount => 'আপনার অ্যাকাউন্ট পরিচালনা করুন';

  @override
  String get acctMenuManageBranches => 'শাখা পরিচালনা করুন';

  @override
  String get acctMenuManageSubIds => 'SubIDs পরিচালনা করুন';

  @override
  String get acctMenuAddAnother => 'আরেকটি অ্যাকাউন্ট যোগ করুন';

  @override
  String get acctMenuSignOutAll => 'সব অ্যাকাউন্ট থেকে সাইন আউট করুন';

  @override
  String get acctMenuSignOut => 'সাইন আউট';

  @override
  String get dashSubtitle =>
      'আপনার ব্যক্তিগত অর্থ ও অপারেশনাল তথ্য পর্যবেক্ষণ করুন।';

  @override
  String get dashAllTime => 'সর্বকালীন';

  @override
  String get dashCalendar => 'ক্যালেন্ডার';

  @override
  String get dashCustomiseDashboard => 'ড্যাশবোর্ড কাস্টমাইজ করুন';

  @override
  String get dashCustomize => 'কাস্টমাইজ';

  @override
  String get dashFromLabel => 'থেকে:';

  @override
  String get dashToLabel => 'পর্যন্ত:';

  @override
  String get dashIncomeRecorded => 'নথিভুক্ত আয়';

  @override
  String get dashRecordedSpend => 'নথিভুক্ত ব্যয়';

  @override
  String get dashSafeToSpend => 'খরচের জন্য নিরাপদ';

  @override
  String get dashDeficitBalance => 'ঘাটতি ব্যালেন্স';

  @override
  String get dashActiveInvestmentsUpper => 'সক্রিয়\nবিনিয়োগ';

  @override
  String get dashPortfolioValue => 'পোর্টফোলিও মূল্য';

  @override
  String get dashActivePeopleUpper => 'সক্রিয় মানুষ';

  @override
  String dashContactsCount(int count) {
    return '$countটি যোগাযোগ';
  }

  @override
  String get dashSavedContacts => 'সংরক্ষিত যোগাযোগ';

  @override
  String get dashActiveSegregationsUpper => 'সক্রিয়\nবিভাজন';

  @override
  String dashRecordsCount(int count) {
    return '$countটি রেকর্ড';
  }

  @override
  String get dashActiveGoals => 'সক্রিয় লক্ষ্য';

  @override
  String get dashQuickActionCenter => 'দ্রুত অ্যাকশন সেন্টার';

  @override
  String get dashManage => 'পরিচালনা';

  @override
  String get dashManageShortcuts => 'শর্টকাট পরিচালনা করুন';

  @override
  String get dashFinancialInsights => 'আর্থিক তথ্য';

  @override
  String get dashAddCards => 'কার্ড যোগ করুন';

  @override
  String dashIncomeVsExpenseActivity(int year) {
    return '$year সালের মাসিক আয় ও ব্যয়ের কার্যক্রম।';
  }

  @override
  String dashNoMatchingTransactionsYear(int year) {
    return '$year সালের কোনো মিল থাকা লেনদেন নেই।';
  }

  @override
  String dashIncShort(String amount) {
    return 'আয়: $amount';
  }

  @override
  String dashExpShort(String amount) {
    return 'ব্যয়: $amount';
  }

  @override
  String get dashActiveWalletsUpper => 'সক্রিয় ওয়ালেট';

  @override
  String dashEstablishedCount(int count) {
    return '$countটি প্রতিষ্ঠিত';
  }

  @override
  String get dashTargetSavedUpper => 'লক্ষ্য সঞ্চয়';

  @override
  String get dashSummaryKpiCards => 'সারাংশ KPI কার্ড';

  @override
  String get dashIncomeVsExpenseChart => 'আয় বনাম ব্যয় চার্ট';

  @override
  String get dashFundSegregationCard => 'তহবিল বিভাজন কার্ড';

  @override
  String get dashConfigureQuickActions => 'দ্রুত অ্যাকশন কনফিগার করুন';

  @override
  String get dashConfigureQuickActionsSub =>
      'আপনার সবচেয়ে বেশি ব্যবহৃত ওয়ার্কফ্লোগুলো সরাসরি ড্যাশবোর্ডে পিন করুন।';

  @override
  String get dashSaveConfiguration => 'কনফিগারেশন সংরক্ষণ করুন';

  @override
  String dashShortcutsActiveCount(int active, int total) {
    return '$totalটির মধ্যে $activeটি শর্টকাট সক্রিয়';
  }

  @override
  String dashActiveCountShort(int active, int total) {
    return '$totalটির মধ্যে $activeটি সক্রিয়';
  }

  @override
  String get dashSelectAll => 'সব নির্বাচন করুন';

  @override
  String get dashDeselectAll => 'সব অনির্বাচন করুন';

  @override
  String get dashScNewInvoice => 'নতুন চালান';

  @override
  String get dashScSalesOrders => 'বিক্রয় অর্ডার';

  @override
  String get dashScAddProduct => 'পণ্য যোগ করুন';

  @override
  String get dashScPosBilling => 'POS বিলিং';

  @override
  String get dashScAttendance => 'উপস্থিতি';

  @override
  String get dashScSuppliers => 'সরবরাহকারী';

  @override
  String get dashScAddCustomer => 'গ্রাহক যোগ করুন';

  @override
  String get dashScNewPurchasePo => 'নতুন ক্রয় PO';

  @override
  String get dashScStaffClaim => 'কর্মী দাবি';

  @override
  String get dashScOnboardStaff => 'কর্মী যুক্ত করুন';

  @override
  String get dashScGstRecords => 'GST রেকর্ড';

  @override
  String get dashScMarketingHub => 'মার্কেটিং হাব';

  @override
  String get dashScPurchaseBills => 'ক্রয় বিল';

  @override
  String get dashScNewPurchaseBill => 'নতুন ক্রয় বিল';

  @override
  String get dashScPurchaseReturns => 'ক্রয় ফেরত';

  @override
  String get dashScNewPurchaseReturn => 'নতুন ক্রয় ফেরত';

  @override
  String get dashScSalesReturns => 'বিক্রয় ফেরত';

  @override
  String get dashScStockManagement => 'স্টক ব্যবস্থাপনা';

  @override
  String get dashScGodownWarehouse => 'গুদাম/ওয়্যারহাউস';

  @override
  String get dashScBarcodeGenerator => 'বারকোড জেনারেটর';

  @override
  String get dashScPaymentsLedger => 'পেমেন্ট লেজার';

  @override
  String get dashScCompanyWallet => 'কোম্পানি ওয়ালেট';

  @override
  String get dashScLoyaltyRewards => 'লয়্যালটি পুরস্কার';

  @override
  String get dashScStaffPayroll => 'কর্মী বেতন';

  @override
  String get dashScDoubleEntry => 'ডাবল এন্ট্রি অ্যাকাউন্টিং';

  @override
  String get dashScDeliveryChallan => 'ডেলিভারি চালান';

  @override
  String get dashScThemeCustomization => 'থিম কাস্টমাইজেশন';

  @override
  String get dashCardFinancialOverviewDesc =>
      'বাজেটের বিপরীতে ব্যালেন্স, ক্যাশ ফ্লো এবং ব্যয়ের গেজ মিটার।';

  @override
  String get dashCardBalanceTrend => 'ব্যালেন্স ট্রেন্ড';

  @override
  String get dashCardBalanceTrendDesc =>
      'আগের সময়ের তুলনাসহ অ্যাকাউন্ট ব্যালেন্সের প্রবণতা।';

  @override
  String get dashCardExpensesStructure => 'ব্যয় কাঠামো';

  @override
  String get dashCardExpensesStructureDesc =>
      'বিভাগ ও শতাংশ অনুযায়ী মোট ব্যয়ের ডোনাট বিশ্লেষণ।';

  @override
  String get dashCardCashFlowTrend => 'ক্যাশ ফ্লো ট্রেন্ড';

  @override
  String get dashCardCashFlowTrendDesc =>
      'আয়, ব্যয় ও নিট ক্যাশ ফ্লো তুলনার চার্ট।';

  @override
  String get dashCardExpCatTrend => 'ব্যয় বিভাগ ট্রেন্ড';

  @override
  String get dashCardExpCatTrendDesc =>
      'ব্যয় বিভাগ জুড়ে তারিখ অনুযায়ী খরচ দেখানো চার্ট।';

  @override
  String get dashCardNatureOfSpending => 'ব্যয়ের প্রকৃতি';

  @override
  String get dashCardNatureOfSpendingDesc =>
      'অবশ্যই, প্রয়োজন ও ইচ্ছা অনুযায়ী ব্যয় বিশ্লেষণ করুন।';

  @override
  String get dashCardLastRecords => 'সাম্প্রতিক রেকর্ড';

  @override
  String get dashCardLastRecordsDesc =>
      'তারিখ ও সময় অনুযায়ী সাজানো সর্বশেষ আয় ও ব্যয়ের এন্ট্রি।';

  @override
  String get dashCardDailyAllowance => 'দৈনিক ব্যয় ভাতা';

  @override
  String get dashCardDailyAllowanceDesc =>
      'অবশিষ্ট মাসিক বাজেট ও দিনের ভিত্তিতে দৈনিক বাজেট ভাতা।';

  @override
  String get dashCardNoSpendStreak => 'খরচহীন ধারা';

  @override
  String get dashCardNoSpendStreakDesc =>
      'খরচবিহীন ধারাবাহিক দিন এবং সাপ্তাহিক অগ্রগতি ট্র্যাক করুন।';

  @override
  String get dashCardUpcomingCommitments => 'আসন্ন আর্থিক প্রতিশ্রুতি';

  @override
  String get dashCardUpcomingCommitmentsDesc =>
      'বকেয়া বিল, নির্ধারিত পেমেন্ট, নবায়ন ও ঋণ/EMI বকেয়া।';

  @override
  String get dashCardSpendingCalendar => 'ব্যয় ক্যালেন্ডার';

  @override
  String get dashCardSpendingCalendarDesc =>
      'দৈনিক ব্যয়ের তীব্রতা ও বিবরণ দেখানো মাসিক ক্যালেন্ডার হিটম্যাপ।';

  @override
  String get dashCardSavingsRateDesc => 'নির্বাচিত সময়ে সঞ্চিত আয়ের শতাংশ।';

  @override
  String get dashAddAnalyticsCardsTitle => 'আর্থিক বিশ্লেষণ কার্ড যোগ করুন';

  @override
  String get dashAddAnalyticsCardsSub =>
      'আপনার ড্যাশবোর্ডে যোগ করতে উইজেট নির্বাচন করুন।';

  @override
  String get dashAlreadyAdded => 'ইতিমধ্যে যোগ করা হয়েছে';

  @override
  String get dashSamplePreview => 'নমুনা প্রিভিউ';

  @override
  String dashCardsSelectedCount(int count) {
    return '$countটি কার্ড নির্বাচিত';
  }

  @override
  String get dashAddSelectedCards => 'নির্বাচিত কার্ড যোগ করুন';

  @override
  String get dashSelectPeriod => 'সময়কাল নির্বাচন করুন';

  @override
  String get dash7Days => '৭ দিন';

  @override
  String get dash30Days => '৩০ দিন';

  @override
  String get dash90Days => '৯০ দিন';

  @override
  String get dashCurrentBalance => 'বর্তমান ব্যালেন্স';

  @override
  String dashPrevAmount(String amount) {
    return 'আগের: $amount';
  }

  @override
  String get dashAvailableAccountBalance => 'উপলব্ধ অ্যাকাউন্ট ব্যালেন্স';

  @override
  String get dashIncomeAboveZero => 'আয় (শূন্যের উপরে)';

  @override
  String get dashExpensesBelowZero => 'ব্যয় (শূন্যের নিচে)';

  @override
  String get dashNetCashFlow => 'নিট ক্যাশ ফ্লো';

  @override
  String get dashNoRecordsFound =>
      'এখনো কোনো আয় বা ব্যয়ের রেকর্ড পাওয়া যায়নি।';

  @override
  String get dashNoMonthlyBudget => 'এখনো কোনো মাসিক বাজেট সেট করা হয়নি।';

  @override
  String get dashSetBudget => 'বাজেট সেট করুন';

  @override
  String dashPerDayAmount(String amount) {
    return '$amount / দিন';
  }

  @override
  String dashDaysLeftInclToday(int days) {
    return 'আজসহ $days দিন বাকি';
  }

  @override
  String get dashBudget => 'বাজেট';

  @override
  String get dashSpent => 'ব্যয়িত';

  @override
  String get dashNext7D => 'পরবর্তী ৭দি';

  @override
  String get dashNext15D => 'পরবর্তী ১৫দি';

  @override
  String get dashNext30D => 'পরবর্তী ৩০দি';

  @override
  String dashTotalColonAmount(String amount) {
    return 'মোট: $amount';
  }

  @override
  String dashNoPendingCommitments(int days) {
    return 'আগামী $days দিনে কোনো বকেয়া প্রতিশ্রুতি নেই।';
  }

  @override
  String get dashDuePrefix => 'মেয়াদ';

  @override
  String get dashCurrentStreak => 'বর্তমান ধারা';

  @override
  String get dashLongest => 'সর্বোচ্চ';

  @override
  String dashDaysCount(int days) {
    return '$days দিন';
  }

  @override
  String get dashBasedOnRecordedExpenses => 'নথিভুক্ত ব্যয়ের উপর ভিত্তি করে।';

  @override
  String get dashHighestPrefix => 'সর্বোচ্চ:';

  @override
  String dashNoSpendDaysCount(int days) {
    return 'খরচহীন দিন: $days';
  }

  @override
  String get dashMust => 'অবশ্যই';

  @override
  String get dashNeed => 'প্রয়োজন';

  @override
  String get dashWant => 'ইচ্ছা';

  @override
  String get dashUnclassified => 'অশ্রেণীবদ্ধ';

  @override
  String get dashDayMon => 'সোম';

  @override
  String get dashDayTue => 'মঙ্গল';

  @override
  String get dashDayWed => 'বুধ';

  @override
  String get dashDayThu => 'বৃহঃ';

  @override
  String get dashDayFri => 'শুক্র';

  @override
  String get dashDaySat => 'শনি';

  @override
  String get dashDaySun => 'রবি';

  @override
  String get dashMonthJanShort => 'জানু';

  @override
  String get dashMonthFebShort => 'ফেব্রু';

  @override
  String get dashMonthMarShort => 'মার্চ';

  @override
  String get dashMonthAprShort => 'এপ্রি';

  @override
  String get dashMonthMayShort => 'মে';

  @override
  String get dashMonthJunShort => 'জুন';

  @override
  String get dashMonthJulShort => 'জুলাই';

  @override
  String get dashMonthAugShort => 'আগ';

  @override
  String get dashMonthSepShort => 'সেপ্টে';

  @override
  String get dashMonthOctShort => 'অক্টো';

  @override
  String get dashMonthNovShort => 'নভে';

  @override
  String get dashMonthDecShort => 'ডিসে';

  @override
  String get subMobIndividualPlans => 'ব্যক্তিগত প্ল্যান';

  @override
  String get subMobTransparentPricingSub =>
      'স্বচ্ছ বার্ষিক মূল্য — অন্তর্ভুক্ত বৈশিষ্ট্য দেখতে যেকোনো প্ল্যানে ক্লিক করুন।';

  @override
  String get subMobBadgeGetStarted => 'শুরু করুন';

  @override
  String get subMobBadgeEveryday => 'দৈনন্দিন অর্থ';

  @override
  String get subMobBadgeSmartInv => 'স্মার্ট বিনিয়োগ';

  @override
  String get subMobBadgePremium => 'প্রিমিয়াম অ্যাক্সেস';

  @override
  String get subMobPerMoShort => '/ মাস';

  @override
  String get subMobSave600 => 'বছরে ₹৬০০ সাশ্রয়';

  @override
  String get subMobSave3600 => 'বছরে ₹৩,৬০০ সাশ্রয়';

  @override
  String get subMobSave4800 => 'বছরে ₹৪,৮০০ সাশ্রয়';

  @override
  String get subMobCalcBasicTitle => 'মৌলিক আর্থিক ক্যালকুলেটর';

  @override
  String get subMobCalcStdTitle => 'স্ট্যান্ডার্ড আর্থিক ক্যালকুলেটর';

  @override
  String get subMobCalcAdvTitle => 'উন্নত আর্থিক ক্যালকুলেটর';

  @override
  String get subMobCalcFullTitle => 'আর্থিক ক্যালকুলেটরে সম্পূর্ণ অ্যাক্সেস';

  @override
  String get subMobFree1 =>
      'ড্যাশবোর্ড, বাজেট প্ল্যানার ও মৌলিক আয়/ব্যয় ট্র্যাকিং';

  @override
  String get subMobFree2 => 'বিনিয়োগ পোর্টফোলিও ও মৌলিক ঋণ মানচিত্র';

  @override
  String get subMobFree3 => 'ম্যানুয়াল বিল, নবায়ন ও মাসিক আর্থিক রিপোর্ট';

  @override
  String get subMobFree4 => 'সীমাহীন লেনদেন, ২টি আর্থিক গ্রুপ ও ১৫টি বিল ভাগ';

  @override
  String get subMobFree6 => 'আর্থিক প্ল্যানার ও ৫টি বিভাজন ওয়ালেট';

  @override
  String get subMobFree7 => '৫টি স্টোর লিংক ও স্ট্যান্ডার্ড রেফারেল পুরস্কার';

  @override
  String get subMobFree8 =>
      'মৌলিক আর্থিক বিশ্লেষণ, পয়েন্ট ইতিহাস, ক্যালেন্ডার, নোট, SSL/TLS ও মৌলিক সহায়তা';

  @override
  String get subMobStd1 =>
      'ড্যাশবোর্ড, বাজেট প্ল্যানার ও পূর্ণ আয়/ব্যয় ব্যবস্থাপনা';

  @override
  String get subMobStd2 => '৫টি বিনিয়োগ তুলনা ও ঋণ স্নোবল বিশ্লেষণ';

  @override
  String get subMobStd3 =>
      'ম্যানুয়াল বিল, নবায়ন, পয়েন্ট ইতিহাস ও ওয়ারেন্টি ভল্ট';

  @override
  String get subMobStd4 =>
      'কাস্টম রিপোর্ট, ডেটা এক্সপোর্ট ও ২টি ব্যাংক অ্যাকাউন্ট';

  @override
  String get subMobStd5 => '১৫টি আর্থিক গ্রুপ ও সীমাহীন বিল ভাগ';

  @override
  String get subMobStd7 => 'আর্থিক প্ল্যানার ও ১৫টি বিভাজন ওয়ালেট';

  @override
  String get subMobStd8 => 'FIN-PRO প্রিভিউ, আর্থিক সরঞ্জাম ও অডিটর আমন্ত্রণ';

  @override
  String get subMobStd9 => '১০টি স্টোর লিংক ও ১.৫x রেফারেল পুরস্কার';

  @override
  String get subMobStd10 =>
      'স্ট্যান্ডার্ড আর্থিক বিশ্লেষণ, ক্যালেন্ডার, নোট, বিজ্ঞাপন-মুক্ত অ্যাক্সেস, SSL/TLS ও অগ্রাধিকার সহায়তা';

  @override
  String get subMobGro1 =>
      'আর্থিক ড্যাশবোর্ড, বাজেট প্ল্যানার, আয়, ব্যয় ও বিভাজন লক্ষ্য';

  @override
  String get subMobGro2 => '১০টি বিনিয়োগ তুলনা ও উন্নত ঋণ মানচিত্র';

  @override
  String get subMobGro3 => 'ঋণ স্নোবল ও অ্যাভালাঞ্চ কৌশল';

  @override
  String get subMobGro4 =>
      'স্বয়ংক্রিয় বিল, নবায়ন, ওয়ারেন্টি ভল্ট ও SpendWise (৩টি পণ্য পর্যন্ত)';

  @override
  String get subMobGro5 =>
      'উন্নত রিপোর্ট, CA ট্যাক্স প্যাক ও পয়েন্ট ইতিহাস এক্সপোর্ট';

  @override
  String get subMobGro6 =>
      'ম্যানুয়াল মিলকরণ, ৫টি ব্যাংক অ্যাকাউন্ট ও কম ব্যালেন্স সতর্কতা';

  @override
  String get subMobGro7 => 'সংযুক্ত মানুষ নেটওয়ার্ক, সীমাহীন গ্রুপ ও বিল ভাগ';

  @override
  String get subMobGro9 => 'আর্থিক প্ল্যানার ও সীমাহীন বিভাজন ওয়ালেট';

  @override
  String get subMobGro10 => 'সম্পূর্ণ FIN-PRO, আর্থিক সরঞ্জাম ও অডিটর আমন্ত্রণ';

  @override
  String get subMobGro11 =>
      '২০টি স্টোর লিংক ও ডিল ক্রেডিটসহ ২x রেফারেল পুরস্কার';

  @override
  String get subMobGro12 =>
      'উন্নত আর্থিক বিশ্লেষণ, ক্যালেন্ডার, নোট, বিজ্ঞাপন-মুক্ত অ্যাক্সেস, SSL/TLS ও নিবেদিত সহায়তা';

  @override
  String get subMobEli1 => 'সম্পূর্ণ আর্থিক ড্যাশবোর্ড ও বাজেট প্ল্যানার';

  @override
  String get subMobEli2 => 'পূর্ণ আয় ও ব্যয় ব্যবস্থাপনা';

  @override
  String get subMobEli3 => 'সীমাহীন বিনিয়োগ তুলনা ও বিভাজন লক্ষ্য';

  @override
  String get subMobEli4 => 'সম্পূর্ণ ঋণ ব্যবস্থাপনা ও ঋণ পরিশোধ প্ল্যানার';

  @override
  String get subMobEli5 => 'স্বয়ংক্রিয় বিল, নবায়ন ও ওয়ারেন্টি ভল্ট';

  @override
  String get subMobEli6 => 'সম্পূর্ণ SpendWise অ্যাক্সেস';

  @override
  String get subMobEli7 =>
      'উন্নত আর্থিক রিপোর্ট, CA ট্যাক্স প্যাক ও ডেটা এক্সপোর্ট';

  @override
  String get subMobEli8 =>
      'অটো-মিলকরণ, বাল্ক ভাউচার অডিট ও ১০টি ব্যাংক অ্যাকাউন্ট';

  @override
  String get subMobEli9 => 'সম্পূর্ণ মানুষ নেটওয়ার্ক ও সীমাহীন আর্থিক গ্রুপ';

  @override
  String get subMobEli10 =>
      'ডকুমেন্ট আপলোড ও রিমাইন্ডারসহ সীমাহীন স্প্লিট ও কালেক্ট';

  @override
  String get subMobEli13 =>
      'সম্পূর্ণ FIN-PRO, আর্থিক সরঞ্জাম, ডকুমেন্ট ডাউনলোড ও অডিটর আমন্ত্রণ';

  @override
  String get subMobEli14 =>
      'সীমাহীন স্টোর লিংক ও ডিল ক্রেডিটসহ ৩x রেফারেল পুরস্কার';

  @override
  String get subMobEli15 =>
      'সব আর্থিক বিশ্লেষণ কার্ড, পয়েন্ট ইতিহাস, ক্যালেন্ডার, নোট, বিজ্ঞাপন-মুক্ত অ্যাক্সেস, SSL/TLS ও নিবেদিত সহায়তা';

  @override
  String get subMobCalcBasicSalary => 'মৌলিক বেতন ক্যালকুলেটর';

  @override
  String get subMobCalcBasicDaily => 'মৌলিক দৈনন্দিন অর্থ ক্যালকুলেটর';

  @override
  String get subMobCalcStdDaily => 'স্ট্যান্ডার্ড দৈনন্দিন অর্থ ক্যালকুলেটর';

  @override
  String get subMobCalcAdvDaily => 'উন্নত দৈনন্দিন অর্থ ক্যালকুলেটর';

  @override
  String get subMobCalcAdvTaxSalary => 'উন্নত কর ও বেতন ক্যালকুলেটর';

  @override
  String get subMobCalcHomeAfford => 'বাড়ি ক্রয় ক্ষমতা';

  @override
  String get subMobCalcLoanPrepay => 'ঋণ আগাম পরিশোধ';

  @override
  String get subMobCalcLumpsum => 'এককালীন';

  @override
  String get subMobCalcInflation => 'মুদ্রাস্ফীতির প্রভাব';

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
  String get profManageAccount => 'অ্যাকাউন্ট পরিচালনা';

  @override
  String get profSignOutThisAccount => 'এই অ্যাকাউন্ট থেকে সাইন আউট করুন';

  @override
  String get profSignOutThisConfirm =>
      'আপনি কি নিশ্চিত যে আপনি এই অ্যাকাউন্ট থেকে সাইন আউট করতে চান?';

  @override
  String get profSignedOutSuccess => 'সফলভাবে সাইন আউট হয়েছে।';

  @override
  String get profSignOutAllTitle => 'সব অ্যাকাউন্ট থেকে সাইন আউট করবেন?';

  @override
  String get profSignOutAllConfirm =>
      'আপনি কি নিশ্চিত যে আপনি সংযুক্ত সব অ্যাকাউন্ট থেকে সাইন আউট করতে চান?';

  @override
  String get profSignOutAllBtn => 'সব সাইন আউট';

  @override
  String get profSignedOutAllSuccess => 'সব অ্যাকাউন্ট থেকে সাইন আউট হয়েছে।';

  @override
  String get profLocationIndia => 'IN ভারত';

  @override
  String get profEnterpriseCoreFooter => 'CLIKS v2.4.0 • এন্টারপ্রাইজ কোর';

  @override
  String get profAddAccount => 'অ্যাকাউন্ট যোগ করুন';

  @override
  String get profSignInBeta => 'আপনার BETA অ্যাকাউন্ট দিয়ে সাইন ইন করুন।';

  @override
  String get profSignIn => 'সাইন ইন';

  @override
  String get profCreateAccount => 'অ্যাকাউন্ট তৈরি করুন';

  @override
  String get profCreateAccountSub =>
      'ব্যক্তিগত, চাইল্ড বা ব্যবসায়িক অ্যাকাউন্ট';

  @override
  String get profSecurityProtocolsUpper => 'সুরক্ষা প্রোটোকল';

  @override
  String get profTwoFactorSoon => 'টু-ফ্যাক্টর প্রমাণীকরণ (শীঘ্রই আসছে)';

  @override
  String get profTwoFactorSub =>
      'ডাবল-লেয়ার MFA বর্তমানে প্ল্যাটফর্মে সমর্থিত নয়';

  @override
  String get profBiometricLogin => 'বায়োমেট্রিক হার্ডওয়্যার লগইন';

  @override
  String get profBiometricSub => 'FaceID / TouchID দিয়ে আনলক করুন';

  @override
  String get profUpdateCorpPassword => 'কর্পোरेट পাসওয়ার্ড আপডেট করুন';

  @override
  String get profUpdateCorpPasswordSub =>
      'অ্যাক্সেস ক্রেডেনশিয়াল নিরাপদে পরিবর্তন করুন';

  @override
  String get profNotifsPrefsUpper => 'বিজ্ঞপ্তি ও পছন্দসমূহ';

  @override
  String get profSmsGateway => 'SMS রিয়েল-টাইম গেটওয়ে';

  @override
  String get profSmsGatewaySub => 'SMS-এর মাধ্যমে হিসাব নিশ্চিতকরণ পান';

  @override
  String get profEmailReportsSync => 'ইমেইল রিপোর্ট সিঙ্ক';

  @override
  String get profEmailReportsSyncSub => 'মাসিক মিলকরণ পান';

  @override
  String get profDirectPushNotifs => 'ডাইরেক্ট পুশ বিজ্ঞপ্তি';

  @override
  String get profDirectPushNotifsSub =>
      'চালান নিষ্পত্তির জন্য তাৎক্ষণিক সতর্কতা';

  @override
  String get profSystemSupportUpper => 'সিস্টেম ও সহায়তা';

  @override
  String get profSettingsSub => 'কনফিগারেশন এবং অ্যাপ সেটিংস পরিচালনা করুন';

  @override
  String get profHelpSub => 'FAQ দেখুন এবং সহায়তায় যোগাযোগ করুন';

  @override
  String get profNotSignedIn => 'সাইন ইন করা নেই';

  @override
  String get profIdentityAccessControl => 'পরিচয় ও অ্যাক্সেস নিয়ন্ত্রণ';

  @override
  String get profSuperAdminUpper => 'সুপার অ্যাডমিন';

  @override
  String get profLinkedProfiles => 'লিঙ্কযুক্ত প্রোফাইল';

  @override
  String profActiveCount(int count) {
    return '$countটি সক্রিয়';
  }

  @override
  String get profSecurityTier => 'সুরক্ষা স্তর';

  @override
  String get profBiometricEnforced => 'বায়োমেট্রিক বাধ্যতামূলক';

  @override
  String get profStandardAuth => 'স্ট্যান্ডার্ড প্রমাণীকরণ';

  @override
  String get profTerritoryNode => 'অঞ্চল নোড';

  @override
  String get profIndiaNode => 'ভারত (IN)';

  @override
  String get profHideProfiles => 'প্রোফাইল লুকান';

  @override
  String get profSwitchProfile => 'প্রোফাইল পরিবর্তন করুন';

  @override
  String get profAvailableProfiles => 'উপলব্ধ পরিচয় প্রোফাইল';

  @override
  String get profNewProfile => 'নতুন প্রোফাইল';

  @override
  String get profCreatedOn => 'তৈরির তারিখ';

  @override
  String get profSignOutSessionSub =>
      'আপনার সক্রিয় কর্পোরেট সেশন থেকে সাইন আউট করুন';

  @override
  String get profTerminateSessionTitle => 'সেশন শেষ করবেন?';

  @override
  String get profTerminateSessionBody =>
      'আপনি কি নিশ্চিত যে আপনি সক্রিয় ব্যবসায়িক সেশন থেকে বিচ্ছিন্ন হতে চান?';

  @override
  String get profTerminateBtn => 'শেষ করুন';

  @override
  String get profTerminateSecureSession => 'নিরাপদ সেশন শেষ করুন';

  @override
  String get profCurrentPassword => 'বর্তমান পাসওয়ার্ড';

  @override
  String get profEnterCurrentPassword => 'বর্তমান পাসওয়ার্ড লিখুন';

  @override
  String get profNewPassword => 'নতুন পাসওয়ার্ড';

  @override
  String get profEnterNewPassword => 'নতুন নিরাপদ পাসওয়ার্ড লিখুন';

  @override
  String get profUpdateBtn => 'আপডেট করুন';
}
