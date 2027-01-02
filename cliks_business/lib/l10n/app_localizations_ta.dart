// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tamil (`ta`).
class AppLocalizationsTa extends AppLocalizations {
  AppLocalizationsTa([String locale = 'ta']) : super(locale);

  @override
  String get appTitle => 'கிளிக்ஸ்';

  @override
  String get navBooks => 'கணக்குகள்';

  @override
  String get navPayments => 'கட்டணங்கள்';

  @override
  String get navSocial => 'சமூகம்';

  @override
  String get navDashboard => 'முகப்பு';

  @override
  String get navAccounts => 'கணக்குகள்';

  @override
  String get navIncome => 'வருமானம்';

  @override
  String get navExpense => 'செலவு';

  @override
  String get navPurchases => 'கொள்முதல்';

  @override
  String get navFalc => 'ஃபால்க்';

  @override
  String get navReport => 'அறிக்கை';

  @override
  String get navSettings => 'அமைப்புகள்';

  @override
  String get navHelpSupport => 'உதவி மற்றும் ஆதரவு';

  @override
  String get navReferEarn => 'பரிந்துரைத்து சம்பாதிக்கவும்';

  @override
  String get navTransaction => 'பரிவர்த்தனை';

  @override
  String get navSegregation => 'பிரித்தல்';

  @override
  String get navSplitCollect => 'பகிர்ந்து வசூலிக்கவும்';

  @override
  String get navPlanner => 'திட்டமிடுபவர்';

  @override
  String get navPeople => 'மக்கள்';

  @override
  String get navProfile => 'சுயவிவரம்';

  @override
  String get navInventory => 'சரக்கு';

  @override
  String get navFinPro => 'ஃபின்ப்ரோ';

  @override
  String get navSubscription => 'சந்தா';

  @override
  String get navTradingDocs => 'வர்த்தக ஆவணங்கள்';

  @override
  String get navPartnerLaunch => 'கூட்டாளர் தொடக்கம்';

  @override
  String get actionAddIncome => '+ வருமானம் சேர்க்க';

  @override
  String get actionAddExpense => '+ செலவு சேர்க்க';

  @override
  String get actionSaveChanges => 'மாற்றங்களைச் சேமி';

  @override
  String get actionSaving => 'சேமிக்கிறது…';

  @override
  String get actionCancel => 'ரத்துசெய்';

  @override
  String get actionClose => 'மூடு';

  @override
  String get actionRetry => 'மீண்டும் முயற்சி';

  @override
  String get actionEdit => 'திருத்து';

  @override
  String get actionDelete => 'நீக்கு';

  @override
  String get actionSyncData => 'தரவை ஒத்திசை';

  @override
  String get actionDownloadPdf => 'PDF பதிவிறக்கு';

  @override
  String get settingsTitle => 'அமைப்புகள்';

  @override
  String get settingsTabGeneral => 'பொது';

  @override
  String get settingsTabSecurity => 'பாதுகாப்பு';

  @override
  String get settingsTabNotifications => 'அறிவிப்புகள்';

  @override
  String get settingsTabAppearance => 'தோற்றம்';

  @override
  String get settingsTabSubscription => 'சந்தா';

  @override
  String get settingsAppSection => 'பயன்பாட்டு அமைப்புகள்';

  @override
  String get settingsLanguageLabel => 'மொழி';

  @override
  String get settingsDefaultCurrency => 'இயல்புநிலை நாணயம்';

  @override
  String get settingsTimezone => 'நேர மண்டலம்';

  @override
  String get settingsDateFormat => 'தேதி வடிவம்';

  @override
  String get settingsNumberFormat => 'எண் வடிவம்';

  @override
  String get settingsSavedSuccess => 'அமைப்புகள் வெற்றிகரமாகச் சேமிக்கப்பட்டன.';

  @override
  String get settingsSaveError =>
      'மாற்றங்களைச் சேமிக்க முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get dashboardTitle => 'கணக்குப் பலகை';

  @override
  String get dashboardTotalIncome => 'மொத்த வருமானம்';

  @override
  String get dashboardTotalExpense => 'மொத்த செலவு';

  @override
  String get dashboardNetBalance => 'நிகர இருப்பு';

  @override
  String get purchasesTitle => 'கொள்முதல் மற்றும் விசுவாசப் புள்ளிகள்';

  @override
  String get purchasesNoRecords =>
      'இந்தக் கணக்கிற்கு கொள்முதல்கள் எதுவும் இல்லை.';

  @override
  String get peopleTitle => 'மக்கள் நெட்வொர்க்';

  @override
  String get notificationsTitle => 'அறிவிப்புகள்';

  @override
  String get notificationsEmpty => 'புதிய அறிவிப்புகள் எதுவும் இல்லை.';

  @override
  String get authSignIn => 'உள்நுழையவும்';

  @override
  String get authSignUp => 'பதிவு செய்க';

  @override
  String get commonLoading => 'ஏற்றுகிறது…';

  @override
  String get commonSearchHint => 'தேடு…';

  @override
  String get falcDownloadDocument => 'ஆவணத்தைப் பதிவிறக்கு';

  @override
  String itemCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count பொருட்கள்',
      one: '1 பொருள்',
      zero: 'பொருட்கள் இல்லை',
    );
    return '$_temp0';
  }

  @override
  String get incomeSubtitle =>
      'உங்கள் வருவாய் வழிகளைக் கண்காணித்து நிர்வகிக்கவும்';

  @override
  String get incomeTabFixed => 'நிலையான வருமானம்';

  @override
  String get incomeTabAdditional => 'கூடுதல் வருமானம்';

  @override
  String get incomeMobileTabAll => 'அனைத்தும்';

  @override
  String get incomeMobileTabFixed => 'நிலையான';

  @override
  String get incomeMobileTabAdditional => 'கூடுதல்';

  @override
  String get incomeAdd => 'வருமானம் சேர்க்க';

  @override
  String get incomeAddFixed => 'நிலையான வருமானம் சேர்க்க';

  @override
  String get incomeAddAdditional => 'கூடுதல் வருமானம் சேர்க்க';

  @override
  String get incomeEdit => 'வருமானத்தைத் திருத்து';

  @override
  String get incomeEditFixed => 'நிலையான வருமானத்தைத் திருத்து';

  @override
  String get incomeEditAdditional => 'கூடுதல் வருமானத்தைத் திருத்து';

  @override
  String get incomeAddedSuccess => 'வருமானம் சேர்க்கப்பட்டது.';

  @override
  String get incomeUpdatedSuccess => 'வருமானம் புதுப்பிக்கப்பட்டது.';

  @override
  String incomeDeletedSuccess(String source) {
    return '$source நீக்கப்பட்டது.';
  }

  @override
  String get incomeDeleteDialogTitle => 'வருமான பதிவை நீக்கு';

  @override
  String incomeDeleteConfirm(String source, String amount) {
    return '\"$source\" (₹$amount) ஐ நீக்க விரும்புகிறீர்களா?';
  }

  @override
  String get incomeDeleteError => 'வருமான பதிவை நீக்க முடியவில்லை.';

  @override
  String get incomeSaveError =>
      'வருமான பதிவைச் சேமிக்க முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get incomeSelectAccountTitle => 'கணக்கைத் தேர்ந்தெடுக்கவும்';

  @override
  String get incomeSelectAccountBody =>
      'வருமான பதிவுகளைப் பார்க்கவும் நிர்வகிக்கவும் உள்நுழைந்து செயலில் உள்ள கணக்கைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get incomeSearchHint => 'வருமான ஆதாரங்களைத் தேடு...';

  @override
  String get incomeFilter => 'வடிகட்டி';

  @override
  String get incomeFilterTitle => 'வருமானத்தை வடிகட்டு';

  @override
  String get incomeReset => 'மீட்டமை';

  @override
  String get incomeCategoryLabel => 'வகை';

  @override
  String get incomeDateRangeLabel => 'தேதி வரம்பு';

  @override
  String get incomeAllAccounts => 'அனைத்து கணக்குகள்';

  @override
  String get incomeRecurringRevenue => 'தொடர் வருவாய்';

  @override
  String get incomeRecurringShort => 'தொடர்';

  @override
  String get incomeMonthlyStable => 'மாதாந்திர நிலையான வருமானம்';

  @override
  String get incomeActiveSources => 'செயலில் உள்ள ஆதாரங்கள்';

  @override
  String get incomeSourcesShort => 'ஆதாரங்கள்';

  @override
  String incomeActiveCountLabel(int count) {
    return '$count செயலில்';
  }

  @override
  String incomeRecordedEntries(int count) {
    return '$count பதிவு செய்யப்பட்டவை';
  }

  @override
  String incomeAcrossCategories(int count) {
    return '$count வகைகளில்';
  }

  @override
  String get incomeLoadingServer => 'சேவையகத்திலிருந்து ஏற்றுகிறது...';

  @override
  String get incomeEmpty => 'வருமான பதிவுகள் எதுவும் இல்லை.';

  @override
  String get incomeEmptyForAccount =>
      'இந்தக் கணக்கிற்கு வருமான பதிவுகள் எதுவும் இல்லை.';

  @override
  String get incomeColName => 'பெயர்';

  @override
  String get incomeColDescription => 'விளக்கம்';

  @override
  String get incomeColDate => 'தேதி';

  @override
  String get incomeColSchedule => 'அட்டவணை';

  @override
  String get incomeColTime => 'நேரம்';

  @override
  String get incomeColAmount => 'தொகை';

  @override
  String get incomeColActions => 'செயல்கள்';

  @override
  String get incomeFieldAmount => 'தொகை';

  @override
  String get incomeFieldAmountRequired => 'தொகை (₹) *';

  @override
  String get incomeFieldDate => 'தேதி';

  @override
  String get incomeFieldDateRequired => 'தேதி *';

  @override
  String get incomeFieldTime => 'நேரம்';

  @override
  String get incomeFieldSchedule => 'அட்டவணை';

  @override
  String get incomeFieldPaymentMode => 'கட்டண முறை';

  @override
  String get incomeFieldNotes => 'குறிப்புகள்';

  @override
  String get incomeFieldSourceRequired => 'ஆதாரப் பெயர் *';

  @override
  String get incomeHintSource =>
      'எ.கா. வாடிக்கையாளர் கட்டணம், விற்பனை, சம்பளம்';

  @override
  String get incomeHintFixedSource => 'எ.கா. மாதச் சம்பளம், போனஸ்';

  @override
  String get incomeFieldDescription => 'விளக்கம்';

  @override
  String get incomeHintDescription => 'விருப்ப விவரங்கள்...';

  @override
  String get incomeFieldNotesOptional =>
      'குறிப்புகள் / குறிப்பு எண் (விருப்பம்)';

  @override
  String get incomeHintNotes =>
      'எ.கா. பரிவர்த்தனை ஐடி, ரசீது எண் அல்லது குறிப்பு';

  @override
  String get incomeFieldAccountRequired => 'கணக்கு *';

  @override
  String get incomeSelectAccountHint => 'கணக்கைத் தேர்ந்தெடுக்கவும்';

  @override
  String get incomeAssociatedWallet => 'தொடர்புடைய பணப்பை';

  @override
  String get incomeNoWallet => 'பணப்பை இல்லை';

  @override
  String get incomeValidationSourceRequired => 'ஆதாரப் பெயர் தேவை';

  @override
  String get incomeValidationIncomeSourceRequired => 'வருமான ஆதாரம் தேவை';

  @override
  String get incomeValidationAmountInvalid => 'சரியான தொகையை உள்ளிடவும்';

  @override
  String get incomeActionView => 'பார்வை';

  @override
  String get incomeActionSave => 'சேமி';

  @override
  String get incomeActionSaveIncome => 'வருமானத்தைச் சேமி';

  @override
  String get incomeScheduleMonthly => 'மாதாந்திர';

  @override
  String get incomeScheduleWeekly => 'வாராந்திர';

  @override
  String get incomeScheduleQuarterly => 'காலாண்டு';

  @override
  String get incomeScheduleYearly => 'வருடாந்திர';

  @override
  String get incomeScheduleDaily => 'தினசரி';

  @override
  String get incomeScheduleOneTime => 'ஒருமுறை';

  @override
  String get incomeDateAll => 'அனைத்து தேதிகள்';

  @override
  String get incomeDateToday => 'இன்று';

  @override
  String get incomeDateThisWeek => 'இந்த வாரம்';

  @override
  String get incomeDateThisMonth => 'இந்த மாதம்';

  @override
  String get incomeDateLastMonth => 'கடந்த மாதம்';

  @override
  String get incomeDateThisYear => 'இந்த ஆண்டு';

  @override
  String get incomeCatAll => 'அனைத்து வகைகள்';

  @override
  String get incomeCatSalesRevenue => 'விற்பனை மற்றும் வருவாய்';

  @override
  String get incomeCatClientRetainer => 'வாடிக்கையாளர் தக்கவைப்பு';

  @override
  String get incomeCatBusiness => 'வணிகம்';

  @override
  String get incomeCatFreelance => 'ஃப்ரீலான்ஸ்';

  @override
  String get incomeCatInvestmentReturn => 'முதலீட்டு வருமானம்';

  @override
  String get incomeCatInvestment => 'முதலீடு';

  @override
  String get incomeCatConsulting => 'ஆலோசனை';

  @override
  String get incomeCatSalary => 'சம்பளம்';

  @override
  String get incomeCatRentIncome => 'வாடகை வருமானம்';

  @override
  String get incomeCatDividends => 'பங்கு ஈவுத்தொகை';

  @override
  String get incomeCatGift => 'பரிசு';

  @override
  String get incomeCatBonus => 'போனஸ்';

  @override
  String get incomeCatOtherIncome => 'பிற வருமானம்';

  @override
  String get incomeCatOther => 'மற்றவை';

  @override
  String get incomePayUpi => 'யுபிஐ (UPI)';

  @override
  String get incomePayBankTransfer => 'வங்கிப் பரிமாற்றம்';

  @override
  String get incomePayCash => 'ரொக்கம்';

  @override
  String get incomePayCard => 'கார்டு';

  @override
  String get incomePayCheque => 'காசோலை';

  @override
  String get incomePayNetBanking => 'நெட் பேங்கிங்';

  @override
  String get expenseTitle => 'செலவுகள்';

  @override
  String get expenseSubtitle =>
      'உங்கள் செலவு பழக்கங்களை கண்காணித்து கட்டுப்படுத்துங்கள்';

  @override
  String get expenseTotalSpend => 'மொத்த செலவு';

  @override
  String get expenseUpdatedLive => 'நேரடியாக புதுப்பிக்கப்பட்டது';

  @override
  String get expenseDailyAverage => 'தினசரி சராசரி';

  @override
  String get expenseDailyAvgShort => 'தினசரி சராசரி';

  @override
  String get expensePerDayAnalysis => 'நாள் வாரியான பகுப்பாய்வு';

  @override
  String get expenseTotalTransactions => 'மொத்த பரிவர்த்தனைகள்';

  @override
  String get expenseRecordsLabel => 'பதிவுகள்';

  @override
  String expenseAcrossCategories(int count) {
    return '$count வகைகளில்';
  }

  @override
  String get expenseSearchHint => 'செலவுகளைத் தேடு...';

  @override
  String get expenseFilterTitle => 'செலவுகளை வடிகட்டு';

  @override
  String get expenseTabExpenses => 'செலவுகள்';

  @override
  String get expenseTabFixed => 'நிலையான செலவு';

  @override
  String get expenseTabAdditional => 'கூடுதல் செலவு';

  @override
  String get expenseTabSpendWise => 'SpendWise';

  @override
  String get expenseNoExpensesFound => 'செலவுகள் எதுவும் இல்லை.';

  @override
  String get expenseNoRecordsCreate =>
      'பதிவுகள் இல்லை. ஒன்றை உருவாக்க மேலே உள்ள சேர் பொத்தானை கிளிக் செய்யவும்.';

  @override
  String get expenseDeleteConfirmTitle => 'செலவை நீக்கவா?';

  @override
  String expenseDeleteConfirmMessage(String title, String amount) {
    return '\"$title\" ($amount) ஐ நிச்சயமாக நீக்க விரும்புகிறீர்களா?';
  }

  @override
  String get expenseDeletedSuccess => 'செலவு நீக்கப்பட்டது.';

  @override
  String get expenseDeleteError => 'செலவை நீக்க முடியவில்லை.';

  @override
  String get expenseLoadError => 'செலவுகளை ஏற்ற முடியவில்லை.';

  @override
  String expenseIncompleteWarning(int count) {
    return '$count செலவு பதிவுகளில் விவரங்கள் இல்லை. விடுபட்ட தொகைகள் மொத்தத்தில் சேர்க்கப்படாது.';
  }

  @override
  String get expenseCatOfficeRent => 'அலுவலக வாடகை';

  @override
  String get expenseCatUtilities => 'பயன்பாடுகள்';

  @override
  String get expenseCatUtilitiesBills => 'பயன்பாடுகள் மற்றும் பில்கள்';

  @override
  String get expenseCatHardwareSupplies => 'வன்பொருள் பொருட்கள்';

  @override
  String get expenseCatSuppliesHardware => 'பொருட்கள் மற்றும் வன்பொருள்';

  @override
  String get expenseCatStaffPayroll => 'ஊழியர்கள் மற்றும் சம்பளம்';

  @override
  String get expenseCatTravel => 'பயணம்';

  @override
  String get expenseCatTravelFuel => 'பயணம் மற்றும் எரிபொருள்';

  @override
  String get expenseCatSoftwareTools => 'மென்பொருள் மற்றும் கருவிகள்';

  @override
  String get expenseCatFoodTea => 'உணவு மற்றும் தேநீர்';

  @override
  String get expenseCatFoodRefreshments => 'உணவு மற்றும் சிற்றுண்டி';

  @override
  String get expenseCatOther => 'பிற செலவு';

  @override
  String get expenseCatGeneral => 'பொது';

  @override
  String get expenseDateLast7Days => 'கடந்த 7 நாட்கள்';

  @override
  String get expenseDateThisQuarter => 'இந்த காலாண்டு';

  @override
  String get expenseTypeFixed => 'நிலையானது';

  @override
  String get expenseTypeAdditional => 'கூடுதல்';

  @override
  String get expenseTooltipEdit => 'செலவைத் திருத்து';

  @override
  String get expenseTooltipDelete => 'செலவை நீக்கு';

  @override
  String get expenseSourceNameLabel => 'மூலப் பெயர்';

  @override
  String get expenseAddFixedTitle => 'நிலையான செலவைச் சேர்';

  @override
  String get expenseEditFixedTitle => 'நிலையான செலவைத் திருத்து';

  @override
  String get expenseAddAdditionalTitle => 'கூடுதல் செலவைச் சேர்';

  @override
  String get expenseEditAdditionalTitle => 'கூடுதல் செலவைத் திருத்து';

  @override
  String get expenseAddFixedButton => 'நிலையான செலவைச் சேர்';

  @override
  String get expenseAddAdditionalButton => 'கூடுதல் செலவைச் சேர்';

  @override
  String get expenseAddSpendWiseButton => 'SpendWise தயாரிப்பைச் சேர்';

  @override
  String get expenseFieldNameRequired => 'செலவு பெயர் *';

  @override
  String get expenseHintFixedName => 'எ.கா. அலுவலக வாடகை';

  @override
  String get expenseHintAdditionalName => 'எ.கா. அவசர மடிக்கணினி பழுது';

  @override
  String get expenseSyncError =>
      'உள்ளூரில் சேமிக்கப்பட்டது; சேவையகத்துடன் ஒத்திசைக்க முடியவில்லை.';

  @override
  String get expenseSpendWiseSubtitle =>
      'சொந்தமான தயாரிப்புகள், உத்தரவாதங்கள் மற்றும் பராமரிப்பு அல்லது இயக்க செலவுகளைக் கண்காணிக்கவும்.';

  @override
  String get expenseSpendWiseTotalProducts => 'மொத்த தயாரிப்புகள்';

  @override
  String get expenseSpendWiseTotalPurchase => 'மொத்த கொள்முதல் மதிப்பு';

  @override
  String get expenseSpendWiseTotalAdditional => 'மொத்த கூடுதல் செலவுகள்';

  @override
  String get expenseSpendWiseEmpty =>
      'SpendWise தயாரிப்புகள் இன்னும் இல்லை. சேர்க்க மேலே உள்ள + SpendWise தயாரிப்பைச் சேர் பொத்தானை கிளிக் செய்யவும்.';

  @override
  String expenseSpendWiseRowSummary(String purchase, String additional) {
    return 'கொள்முதல்: $purchase • கூடுதல்: $additional';
  }

  @override
  String get expenseSpendWiseFieldName => 'தயாரிப்பு பெயர் *';

  @override
  String get expenseSpendWiseFieldPurchase => 'கொள்முதல் மதிப்பு (₹) *';

  @override
  String get expenseSpendWiseFieldAdditional => 'கூடுதல் செலவுகள் (₹)';

  @override
  String get expenseEditTitle => 'செலவைத் திருத்து';

  @override
  String get expenseAddedSuccess => 'செலவு சேர்க்கப்பட்டது.';

  @override
  String get expenseUpdatedSuccess => 'செலவு புதுப்பிக்கப்பட்டது.';

  @override
  String get expenseSaveError => 'செலவை சேமிக்க முடியவில்லை.';

  @override
  String get expenseRecordedSuccess => 'செலவு பதிவு செய்யப்பட்டது.';

  @override
  String get expenseSaveEntryButton => 'செலவு பதிவை சேமி';

  @override
  String get expenseFieldSourceNameRequired => 'மூலப் பெயர் *';

  @override
  String get expenseFieldPaidToDesc => 'செலுத்தப்பட்டது / விளக்கம்';

  @override
  String get expenseTabMoneyOut => 'செலவு (பணம் வெளியே)';

  @override
  String get expenseAccountChangedReopen =>
      'செயலில் உள்ள கணக்கு மாற்றப்பட்டது. திருத்த செலவை மீண்டும் திறக்கவும்.';

  @override
  String get expenseValidationEnterDesc => 'தயவுசெய்து விளக்கத்தை உள்ளிடவும்';

  @override
  String get expenseValidationEnterAmount =>
      'தயவுசெய்து சரியான தொகையை உள்ளிடவும்';

  @override
  String get expenseValidationSelectCategory =>
      'தயவுசெய்து ஒரு வகையைத் தேர்ந்தெடுக்கவும்';

  @override
  String get expenseNotesRefLabel =>
      'குறிப்புகள் / குறிப்பு எண் (விருப்பத்திற்குரியது)';

  @override
  String get expenseNotesRefHint =>
      'எ.கா. பரிவர்த்தனை ஐடி, ரசீது #, அல்லது குறிப்பு';

  @override
  String get expenseCloseDialogTooltip => 'உரையாடலை மூடு';

  @override
  String get expenseCatFood => 'உணவு';

  @override
  String get expenseCatShopping => 'ஷாப்பிங்';

  @override
  String get expenseCatRent => 'வாடகை';

  @override
  String get expenseCatEducation => 'கல்வி';

  @override
  String get expenseCatMedical => 'மருத்துவம்';

  @override
  String get expenseCatEntertainment => 'பொழுதுபோக்கு';

  @override
  String get expenseCatFuel => 'எரிபொருள்';

  @override
  String get expenseCatBills => 'பில்கள்';

  @override
  String get expenseHintHouseRent => 'எ.கா. வீட்டு வாடகை, இணைய பில்';

  @override
  String get purchaseSubtitle =>
      'உங்கள் கடைகளுக்கிடையிலான கொள்முதல் பில்கள், கடை வாரியான லாயல்டி இருப்புகள் மற்றும் உத்தரவாத தயாரிப்புகளை ஒரே இடத்தில் கண்காணிக்கவும்.';

  @override
  String get purchaseSyncData => 'தரவை ஒத்திசை';

  @override
  String get purchaseSyncing => 'ஒத்திசைக்கிறது...';

  @override
  String get purchaseLinkStore => 'கடையை இணை';

  @override
  String get purchaseLinkAStore => 'ஒரு கடையை இணை';

  @override
  String get purchaseSelectAccountBody =>
      'கொள்முதல்கள் மற்றும் லாயல்டி விவரங்களைப் பார்க்க உள்நுழைந்து செயலில் உள்ள கணக்கைத் தேர்ந்தெடுக்கவும்.';

  @override
  String purchaseIntegrationAccepted(String name) {
    return '\"$name\" இணைப்பு ஏற்கப்பட்டது.';
  }

  @override
  String purchaseIntegrationUpdated(String name) {
    return '\"$name\" இணைப்பு புதுப்பிக்கப்பட்டது.';
  }

  @override
  String get purchaseIntegrationUpdateError =>
      'இணைப்பைப் புதுப்பிக்க முடியவில்லை.';

  @override
  String get purchaseActiveStoreIntegrations => 'செயலில் உள்ள கடை இணைப்புகள்';

  @override
  String purchaseActiveStoresCount(int count) {
    return '$count செயலில் உள்ள கடைகள்';
  }

  @override
  String get purchaseNoStoresLinked =>
      'இன்னும் கடைகள் இணைக்கப்படவில்லை. இணைக்க கடையை இணை என்பதைத் தட்டவும்.';

  @override
  String get purchaseAccept => 'ஏற்கவும்';

  @override
  String get purchaseReject => 'நிராகரி';

  @override
  String get purchaseStatusAccepted => 'ஏற்கப்பட்டது';

  @override
  String get purchaseStatusRejected => 'நிராகரிக்கப்பட்டது';

  @override
  String get purchaseStatusPending => 'நிலுவையில்';

  @override
  String get purchaseStatusPaid => 'செலுத்தப்பட்டது';

  @override
  String get purchaseLoyaltyPoints => 'லாயல்டி புள்ளிகள்';

  @override
  String get purchaseAvailableBalanceUpper => 'கிடைக்கும் இருப்பு';

  @override
  String get purchaseLifetimeEarnedUpper => 'வாழ்நாள் சம்பாதித்தது';

  @override
  String get purchaseTotalRedeemedUpper => 'மொத்தம் மீட்கப்பட்டது';

  @override
  String purchasePointsValue(String points) {
    return '$points புள்ளிகள்';
  }

  @override
  String get purchaseTabStoreBalances => 'கடை புள்ளிகள் & இருப்பு';

  @override
  String get purchaseTabPointLedger => 'புள்ளி வரலாற்றுப் பேரேடு';

  @override
  String get purchaseTabInvoices => 'கொள்முதல் பில்கள்';

  @override
  String get purchaseTabWarranty => 'உத்தரவாத தயாரிப்புகள்';

  @override
  String get purchasePointsAcrossStores => 'கடைகளில் சம்பாதித்த புள்ளிகள்';

  @override
  String get purchasePointsAcrossStoresDesc =>
      'ஒவ்வொரு CLIKS Business கடையிலும் நீங்கள் சேகரித்த லாயல்டி புள்ளிகள் மற்றும் அவற்றின் மீட்பு மதிப்பைப் பார்க்கவும்.';

  @override
  String get purchaseNoStoreLoyaltyPoints =>
      'கடை லாயல்டி புள்ளிகள் எதுவும் இல்லை';

  @override
  String get purchaseNoStoreLoyaltyPointsDesc =>
      'CLIKS Business பயன்படுத்தி எந்தக் கடையிலும் நீங்கள் பொருட்களை வாங்கும்போது, அந்தக் கடைக்கான லாயல்டி புள்ளிகள் தானாகவே இங்கே தோன்றும்.';

  @override
  String purchaseMerchantIdLabel(String id) {
    return 'வணிகர் ஐடி: $id';
  }

  @override
  String purchaseViewStoreBills(int count) {
    return 'கடை பில்களைப் பார் ($count)';
  }

  @override
  String get purchaseSummaryTitle => 'லாயல்டி புள்ளிகள் & கொள்முதல் சுருக்கம்';

  @override
  String get purchaseAvailablePoints => 'கிடைக்கும் புள்ளிகள்';

  @override
  String get purchaseLifetimeEarned => 'வாழ்நாள் சம்பாதித்தது';

  @override
  String get purchaseTotalRedeemed => 'மொத்தம் மீட்கப்பட்டது';

  @override
  String get purchaseLoading => 'ஏற்றுகிறது...';

  @override
  String get purchaseUnavailable => 'கிடைக்கவில்லை';

  @override
  String get purchaseColMerchant => 'வணிகர்';

  @override
  String get purchaseColPointsEarned => 'சம்பாதித்த புள்ளிகள்';

  @override
  String get purchaseColInvoiceRef => 'பில் குறிப்பு';

  @override
  String purchaseAllStoreInvoices(int count) {
    return 'அனைத்து கடை பில்கள் ($count)';
  }

  @override
  String purchaseStoreInvoices(String store, int count) {
    return '$store பில்கள் ($count)';
  }

  @override
  String get purchaseInvoicesSubtitle =>
      'சேவையகத்தால் வழங்கப்பட்ட டிஜிட்டல் கொள்முதல் பில்கள் காட்டப்படுகின்றன';

  @override
  String purchaseAccountLabel(String id) {
    return 'கணக்கு #$id';
  }

  @override
  String get purchaseSearchInvoiceHint => 'பில் # தேடு...';

  @override
  String get purchaseFilterByShop => 'கடை மூலம் வடிகட்டு';

  @override
  String get purchaseGstTaxUpper => 'ஜிஎஸ்டி வரி';

  @override
  String get purchaseViewItems => 'பொருட்களைப் பார் >';

  @override
  String get purchaseWarrantyUnavailableTitle =>
      'உத்தரவாத கண்காணிப்பு கிடைக்கவில்லை';

  @override
  String get purchaseWarrantyUnavailableDesc =>
      'தற்போதைய Books Purchases API ஒப்பந்தத்தில் உத்தரவாத கண்காணிப்பு எண்ட்பாயிண்ட் வரையறுக்கப்படவில்லை.';

  @override
  String get purchaseSelectStoreTitle => 'இணைக்கப்பட்ட கடையைத் தேர்ந்தெடு';

  @override
  String get purchaseSelectStoreSubtitle =>
      'ஒரு குறிப்பிட்ட கடைக்கான பில்கள் மற்றும் லாயல்டி புள்ளிகளை வடிகட்டவும்';

  @override
  String get purchaseAllStoresCombined => 'அனைத்து கடைகள் (ஒருங்கிணைந்த)';

  @override
  String get purchaseAllStoresCombinedDesc =>
      'அனைத்து வணிகர்களின் கொள்முதல் பில்கள் மற்றும் புள்ளிகளைக் காட்டு';

  @override
  String get purchaseNoMerchantsAvailable => 'வணிகர்கள் யாரும் இல்லை.';

  @override
  String get purchaseSelectArrow => 'தேர்ந்தெடு →';

  @override
  String purchaseInvoiceNumber(String id) {
    return 'பில் #$id';
  }

  @override
  String get purchaseUnableLoadInvoice => 'பில் விவரங்களை ஏற்ற முடியவில்லை.';

  @override
  String get purchaseNoLineItems =>
      'இந்த பில்லுக்கு பொருள் விவரங்கள் எதுவும் இல்லை.';

  @override
  String purchaseQtyRate(String qty, String price) {
    return 'அளவு: $qty × ₹$price';
  }

  @override
  String get purchaseGrandTotal => 'மொத்தத் தொகை';

  @override
  String get purchaseRulesTitle => 'லாயல்டி புள்ளிகள் விதிகள் & கணிப்பான்';

  @override
  String get purchaseRulesSubtitle =>
      'CLIKS Business-இல் உள்ள கடை அமைப்புகளால் இயக்கப்படுகிறது';

  @override
  String get purchaseRulesEarningTitle => '1. சம்பாதிக்கும் விகிதம்';

  @override
  String get purchaseRulesEarningDesc =>
      'CLIKS Business-இல் கட்டமைக்கப்பட்ட கடை சம்பாதிப்பு விகிதம்.';

  @override
  String get purchaseRulesRedemptionTitle => '2. மீட்பு விகிதம்';

  @override
  String get purchaseRulesRedemptionDesc =>
      'பில் செலுத்தும்போது புள்ளிகள் பணத் தள்ளுபடியாக மாறும்.';

  @override
  String get purchaseRulesCalcLabel => 'கொள்முதல் தொகைக்கு கணக்கிடு (₹):';

  @override
  String get purchaseRulesPointsEarned => 'சம்பாதித்த புள்ளிகள்:';

  @override
  String get purchaseRulesRedemptionValue => 'மீட்பு பண மதிப்பு:';

  @override
  String get acctTitle => 'நிதி';

  @override
  String get acctSubtitle =>
      'உங்கள் வருமானம், நிலையான செலவுகள் மற்றும் தினசரி செலவுகளை ஒரே இடத்தில் கண்காணிக்கவும்.';

  @override
  String get acctSelectAccountBody =>
      'நிதியைப் பார்க்க ஒரு கணக்கைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get acctRequestFailed =>
      'கோரிக்கை தோல்வியடைந்தது. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get acctTotalIncomeUpper => 'மொத்த வருமானம்';

  @override
  String get acctTotalExpensesUpper => 'மொத்த செலவுகள்';

  @override
  String get acctMonthlySavingsUpper => 'மாதாந்திர சேமிப்பு';

  @override
  String get acctNetWorthUpper => 'நிகர மதிப்பு';

  @override
  String get acctTaxDeductions => 'வரி & கழிவுகள்';

  @override
  String get acctEstimatedTaxDueUpper => 'மதிப்பிடப்பட்ட வரி நிலுவை';

  @override
  String get acctTotalTaxPaid => 'செலுத்திய மொத்த வரி';

  @override
  String get acctAllTimePL => 'மொத்த லாப/நஷ்டம்';

  @override
  String get acctMobileTabOverview => 'சுருக்கம்';

  @override
  String get acctMobileTabBudgetGoals => 'பட்ஜெட் & இலக்குகள்';

  @override
  String get acctMobileTabLoansDebt => 'கடன்கள்';

  @override
  String get acctMobileTabBillsTaxes => 'பில்கள் & வரிகள்';

  @override
  String get acctBudgetPlanner => 'பட்ஜெட் திட்டமிடல்';

  @override
  String get acctMonthlyBudgetLimitUpper => 'மாதாந்திர பட்ஜெட் வரம்பு';

  @override
  String get acctSetMonthlyBudgetLimit => 'மாதாந்திர பட்ஜெட் வரம்பை அமை';

  @override
  String get acctMonthlyLimitLabel => 'மாதாந்திர வரம்பு';

  @override
  String get acctInvalidBudgetError =>
      'சரியான மாதாந்திர பட்ஜெட் தொகையை உள்ளிடவும்.';

  @override
  String get acctMonthlyBudgetUpdated =>
      'மாதாந்திர பட்ஜெட் புதுப்பிக்கப்பட்டது.';

  @override
  String get acctEditLimit => 'வரம்பைத் திருத்து';

  @override
  String get acctExpensesUpper => 'செலவுகள்';

  @override
  String get acctRemainingUpper => 'மீதமுள்ளது';

  @override
  String get acctUsage => 'பயன்பாடு';

  @override
  String get acctFinanceSettings => 'நிதி அமைப்புகள்';

  @override
  String get acctCurrency => 'நாணயம்';

  @override
  String get acctFiscalYearStart => 'நிதியாண்டு தொடக்கம்';

  @override
  String get acctMonthJan01 => 'ஜனவரி (01)';

  @override
  String get acctMonthApr04 => 'ஏப்ரல் (04)';

  @override
  String get acctMonthJul07 => 'ஜூலை (07)';

  @override
  String get acctFinanceSettingsUpdated =>
      'நிதி அமைப்புகள் புதுப்பிக்கப்பட்டன.';

  @override
  String get acctSegregationGoals => 'பிரிப்பு இலக்குகள்';

  @override
  String get acctGoalsSubtitle =>
      'உங்கள் நிதி இலக்குகள் மற்றும் சேமிப்பு முன்னேற்றத்தைக் கண்காணிக்கவும்.';

  @override
  String get acctAddGoal => 'இலக்கைச் சேர்';

  @override
  String get acctAddSegregationGoal => 'பிரிப்பு இலக்கைச் சேர்';

  @override
  String get acctGoalNameRequired => 'இலக்கு பெயர் *';

  @override
  String get acctHintGoalName => 'எ.கா. அவசர நிதி';

  @override
  String get acctTargetAmountRequired => 'இலக்கு தொகை (₹) *';

  @override
  String get acctInvalidGoalError =>
      'சரியான இலக்கு பெயர் மற்றும் தொகையை உள்ளிடவும்.';

  @override
  String acctGoalCreated(String name) {
    return 'இலக்கு \"$name\" உருவாக்கப்பட்டது.';
  }

  @override
  String get acctGoalsCreated => 'உருவாக்கப்பட்ட இலக்குகள்';

  @override
  String get acctTotalGoalValue => 'மொத்த இலக்கு மதிப்பு';

  @override
  String get acctTotalAmountSaved => 'சேமித்த மொத்த தொகை';

  @override
  String get acctRemainingAmount => 'மீதமுள்ள தொகை';

  @override
  String get acctMonthlyContributionRequired => 'தேவையான மாதாந்திர பங்களிப்பு';

  @override
  String get acctOverallProgressPct => 'ஒட்டுமொத்த முன்னேற்றம் (%)';

  @override
  String get acctNoGoalsMobile =>
      'இன்னும் இலக்குகள் இல்லை. உருவாக்க + இலக்கைச் சேர் என்பதைத் தட்டவும்.';

  @override
  String acctRemainingPrefix(String amount) {
    return 'மீதம்: $amount';
  }

  @override
  String get acctInvestmentPortfolio => 'முதலீட்டுத் தொகுப்பு';

  @override
  String get acctInvestmentPortfolioUpper => 'முதலீட்டுத் தொகுப்பு';

  @override
  String get acctAddInvestment => 'முதலீட்டைச் சேர்';

  @override
  String get acctAddAssetToPortfolio => 'சொத்தைத் தொகுப்பில் சேர்';

  @override
  String get acctAssetNameRequired => 'சொத்து பெயர் *';

  @override
  String get acctHintAssetName => 'எ.கா. நிஃப்டி 50 இண்டெக்ஸ்';

  @override
  String get acctAssetTypeUpper => 'சொத்து வகை';

  @override
  String get acctAssetMutualFund => 'மியூச்சுவல் ஃபண்ட்';

  @override
  String get acctAssetStocks => 'பங்குகள்';

  @override
  String get acctAssetEtf => 'ETF';

  @override
  String get acctAssetBonds => 'பத்திரங்கள்';

  @override
  String get acctAssetGold => 'தங்கம்';

  @override
  String get acctAssetRealEstate => 'ரியல் எஸ்டேட்';

  @override
  String get acctAmountInvestedRequired => 'முதலீடு செய்த தொகை (₹) *';

  @override
  String get acctCurrentValueLabel => 'தற்போதைய மதிப்பு (₹)';

  @override
  String get acctPurchaseDateUpper => 'கொள்முதல் தேதி';

  @override
  String get acctNotesOptionalUpper => 'குறிப்புகள் (விருப்பத்திற்குரியது)';

  @override
  String get acctHintLongTermSip => 'எ.கா. நீண்ட கால SIP';

  @override
  String get acctInvalidAssetError =>
      'சொத்து பெயர் மற்றும் சரியான தொகையை உள்ளிடவும்.';

  @override
  String get acctConfirmAssetAddition => 'சொத்து சேர்ப்பதை உறுதிப்படுத்து';

  @override
  String get acctMarketValue => 'சந்தை மதிப்பு';

  @override
  String get acctMarketValueUpper => 'சந்தை மதிப்பு';

  @override
  String get acctCostBasis => 'அசல் செலவு';

  @override
  String get acctCostBasisUpper => 'அசல் செலவு';

  @override
  String get acctTotalPrincipalInvested => 'மொத்த அசல் முதலீடு';

  @override
  String get acctEmptyPortfolio =>
      'உங்கள் முதலீட்டுத் தொகுப்பு காலியாக உள்ளது. முதல் சொத்தைச் சேர்க்கவும்!';

  @override
  String get acctNoHoldingsMobile =>
      'முதலீடுகள் இல்லை. கண்காணிக்க + முதலீட்டைச் சேர் என்பதைத் தட்டவும்.';

  @override
  String get acctInvestmentRemoved => 'முதலீடு நீக்கப்பட்டது.';

  @override
  String get acctSalaryPensionRecords => 'சம்பளம் & ஓய்வூதியப் பதிவுகள்';

  @override
  String get acctAddSalary => 'சம்பளம் சேர்';

  @override
  String get acctAddSalaryRecord => 'சம்பளப் பதிவைச் சேர்';

  @override
  String get acctEmployerRequired => 'நிறுவனம் *';

  @override
  String get acctHintEmployer => 'எ.கா. டெக் கார்ப்';

  @override
  String get acctInvalidSalaryError =>
      'நிறுவனம் மற்றும் சரியான தொகையை உள்ளிடவும்.';

  @override
  String get acctSalarySaved => 'சம்பளப் பதிவு சேமிக்கப்பட்டது.';

  @override
  String get acctSaveSalary => 'சம்பளத்தைச் சேமி';

  @override
  String get acctSalary => 'சம்பளம்';

  @override
  String get acctRecordPension => 'ஓய்வூதியம் பதிவு செய்';

  @override
  String get acctRecordPensionContribution =>
      'ஓய்வூதியப் பங்களிப்பைப் பதிவு செய்';

  @override
  String get acctFundNameRequired => 'நிதி பெயர் *';

  @override
  String get acctHintFundName => 'எ.கா. NPS';

  @override
  String get acctInvalidPensionError =>
      'நிதி பெயர் மற்றும் சரியான தொகையை உள்ளிடவும்.';

  @override
  String get acctPensionSaved => 'ஓய்வூதியப் பங்களிப்பு சேமிக்கப்பட்டது.';

  @override
  String get acctSavePension => 'ஓய்வூதியத்தைச் சேமி';

  @override
  String get acctPension => 'ஓய்வூதியம்';

  @override
  String get acctNoSalaryPension =>
      'சம்பளம் அல்லது ஓய்வூதியப் பதிவுகள் எதுவும் இல்லை.';

  @override
  String get acctPropertyRentRecords => 'சொத்து & வாடகைப் பதிவுகள்';

  @override
  String get acctAddProperty => 'சொத்து சேர்';

  @override
  String get acctPropertyNameRequired => 'சொத்து பெயர் *';

  @override
  String get acctHintPropertyName => 'எ.கா. 2BHK வீடு';

  @override
  String get acctTypeLabel => 'வகை';

  @override
  String get acctPropResidential => 'குடியிருப்பு';

  @override
  String get acctPropCommercial => 'வணிகம்';

  @override
  String get acctPropLand => 'நிலம்';

  @override
  String get acctPropertyValueRequired => 'சொத்து மதிப்பு (₹) *';

  @override
  String get acctMonthlyRentRequired => 'மாதாந்திர வாடகை (₹) *';

  @override
  String get acctInvalidPropertyError =>
      'சொத்து பெயர் மற்றும் மதிப்பை உள்ளிடவும்.';

  @override
  String get acctPropertyApiUnavailable => 'சொத்து API தற்போது கிடைக்கவில்லை.';

  @override
  String get acctSaveProperty => 'சொத்தைச் சேமி';

  @override
  String get acctProperty => 'சொத்து';

  @override
  String get acctNoPropertyRecords => 'சொத்து பதிவுகள் எதுவும் இல்லை.';

  @override
  String get acctRecordRent => 'வாடகை பதிவு செய்';

  @override
  String get acctRentReceived => 'பெறப்பட்டது';

  @override
  String get acctRentPaid => 'செலுத்தப்பட்டது';

  @override
  String get acctInvalidAmountError => 'சரியான தொகையை உள்ளிடவும்.';

  @override
  String get acctRentRecorded => 'வாடகை பதிவு செய்யப்பட்டது.';

  @override
  String get acctSaveRent => 'வாடகையைச் சேமி';

  @override
  String get acctLoanMap => 'கடன் வரைபடம்';

  @override
  String get acctLoanMapDebt => 'கடன் வரைபடம் & கடன்';

  @override
  String get acctLoanMapSubtitle =>
      'பல கடன்களை நிர்வகிக்கவும், நிலுவைகளைக் கண்காணிக்கவும், விரைவான கடன் அடைப்பைத் திட்டமிடவும்.';

  @override
  String get acctAddLoan => 'கடன் சேர்';

  @override
  String get acctSaveLoan => 'கடனைச் சேமி';

  @override
  String get acctLoanNameUpper => 'கடன் பெயர்';

  @override
  String get acctLoanTypeUpper => 'கடன் வகை';

  @override
  String get acctLoanPersonal => 'தனிநபர் கடன்';

  @override
  String get acctLoanHome => 'வீட்டுக் கடன்';

  @override
  String get acctLoanVehicle => 'வாகனக் கடன்';

  @override
  String get acctLoanEducation => 'கல்விக் கடன்';

  @override
  String get acctLoanBusiness => 'வணிகக் கடன்';

  @override
  String get acctLoanCreditCard => 'கிரெடிட் கார்டு';

  @override
  String get acctLenderNameUpper => 'கடன் வழங்கியவர் பெயர்';

  @override
  String get acctOriginalLoanAmountUpper => 'அசல் கடன் தொகை';

  @override
  String get acctOutstandingPrincipalUpper => 'தற்போதைய நிலுவை அசல்';

  @override
  String get acctAnnualInterestRateUpper => 'ஆண்டு வட்டி விகிதம் (%)';

  @override
  String get acctMonthlyEmiUpper => 'மாதாந்திர EMI';

  @override
  String get acctRemainingTenureUpper => 'மீதமுள்ள காலம் (மாதங்கள்)';

  @override
  String get acctLoanStartDateUpper => 'கடன் தொடங்கிய தேதி';

  @override
  String get acctNextEmiDueDateUpper => 'அடுத்த EMI தேதி';

  @override
  String get acctEnableEmiReminders => 'EMI நினைவூட்டல்களை இயக்கு';

  @override
  String get acctRemindMe => 'நினைவூட்டு';

  @override
  String acctDaysBefore(int days) {
    return '$days நாட்களுக்கு முன்';
  }

  @override
  String get acctInvalidLoanError =>
      'கடன் பெயர் மற்றும் அசல் தொகையை உள்ளிடவும்.';

  @override
  String acctLoanSaved(String name) {
    return 'கடன் \"$name\" சேமிக்கப்பட்டது.';
  }

  @override
  String get acctTotalOutstandingDebtUpper => 'மொத்த நிலுவைக் கடன்';

  @override
  String get acctCurrentPrincipalDesc => 'தற்போதைய அசல் மற்றும் கட்டணங்கள்';

  @override
  String get acctTotalMonthlyEmiUpper => 'மொத்த மாதாந்திர EMI';

  @override
  String get acctActiveLoanMinPayments => 'செயலில் உள்ள கடன் குறைந்தபட்ச தொகை';

  @override
  String get acctActiveLoansUpper => 'செயலில் உள்ள கடன்கள்';

  @override
  String get acctLoansNotSettled => 'முழுமையாக அடைக்கப்படாத கடன்கள்';

  @override
  String get acctEstimatedDebtFreeDateUpper => 'கடன் தீரும் மதிப்பீட்டுத் தேதி';

  @override
  String get acctEstimateBasedOnPlan => 'தற்போதைய திட்டத்தின் அடிப்படையில்';

  @override
  String get acctNotCalculated => 'கணக்கிடப்படவில்லை';

  @override
  String get acctYourLoans => 'உங்கள் கடன்கள்';

  @override
  String get acctRemoveLoanTooltip => 'கடனை நீக்கு';

  @override
  String get acctUpcomingEmiReminders => 'வரவிருக்கும் EMI நினைவூட்டல்கள்';

  @override
  String get acctNoUpcomingEmi => 'வரவிருக்கும் EMI தேதிகள் எதுவும் இல்லை.';

  @override
  String get acctDebtPayoffPlanner => 'கடன் அடைப்புத் திட்டமிடல்';

  @override
  String get acctDebtPayoffDisclaimer =>
      'முடிவுகள் மாதாந்திர குறைந்து வரும் இருப்பு வட்டியைக் கொண்ட மதிப்பீடுகள்.';

  @override
  String get acctAdditionalMonthlyRepaymentUpper =>
      'கூடுதல் மாதாந்திரத் திருப்பிச் செலுத்தல்';

  @override
  String get acctDebtSnowball => 'டெப்ட் ஸ்னோபால்';

  @override
  String get acctDebtAvalanche => 'டெப்ட் அவலான்ச்';

  @override
  String get acctSnowball => 'ஸ்னோபால்';

  @override
  String get acctAvalanche => 'அவலான்ச்';

  @override
  String get acctEstimatedRemainingInterestUpper =>
      'மதிப்பிடப்பட்ட மீதமுள்ள வட்டி';

  @override
  String get acctEstimatedInterestSavingsUpper =>
      'மதிப்பிடப்பட்ட வட்டி சேமிப்பு';

  @override
  String get acctEstimatedMonthsSavedUpper =>
      'சேமிக்கப்பட்ட மதிப்பீட்டு மாதங்கள்';

  @override
  String get acctRecommendedOrder => 'பரிந்துரைக்கப்பட்ட வரிசை';

  @override
  String get acctNoLoansToPrioritize => 'முன்னுரிமை அளிக்க கடன்கள் இல்லை.';

  @override
  String get acctMonthlyPaymentAllocation => 'மாதாந்திர கட்டண ஒதுக்கீடு';

  @override
  String get acctNoPaymentsToAllocate => 'ஒதுக்க கட்டணங்கள் இல்லை.';

  @override
  String get acctOutstanding => 'நிலுவை';

  @override
  String get acctMonthlyEmi => 'மாதாந்திர EMI';

  @override
  String get acctActive => 'செயலில்';

  @override
  String get acctDebtFreeStatusEmpty =>
      'கடனற்ற நிலை • அடைப்பு காலத்தைக் கணக்கிட கடன் சேர்க்கவும்.';

  @override
  String acctEstimatedDebtFreeMonths(int months) {
    return 'சுமார் $months மாதங்களில் கடனற்ற நிலை.';
  }

  @override
  String acctLoansTrackedUnderPlan(String plan) {
    return '$plan திட்டத்தின் கீழ் கடன்கள் கண்காணிக்கப்படுகின்றன.';
  }

  @override
  String get acctBillsReminders => 'பில்கள் & நினைவூட்டல்கள்';

  @override
  String get acctAddBill => 'பில் சேர்';

  @override
  String get acctAddBillReminder => 'பில் நினைவூட்டலைச் சேர்';

  @override
  String get acctBillNameUpper => 'பில் பெயர்';

  @override
  String get acctAmountUpper => 'தொகை';

  @override
  String get acctCycleUpper => 'சுழற்சி';

  @override
  String get acctCreateBill => 'பில் உருவாக்கு';

  @override
  String get acctInvalidBillError =>
      'பில் பெயர் மற்றும் சரியான தொகையை உள்ளிடவும்.';

  @override
  String acctBillCreated(String name) {
    return 'பில் \"$name\" உருவாக்கப்பட்டது.';
  }

  @override
  String get acctNoRecurringBills =>
      'தொடர் பில்கள் இல்லை. முதல் பில் நினைவூட்டலைச் சேர்க்கவும்!';

  @override
  String get acctNoRecurringBillsMobile =>
      'தொடர் பில்கள் இல்லை. சேர்க்க + பில் சேர் என்பதைத் தட்டவும்.';

  @override
  String get acctBillDeleted => 'பில் நீக்கப்பட்டது.';

  @override
  String acctBillNamedDeleted(String name) {
    return 'பில் \"$name\" நீக்கப்பட்டது.';
  }

  @override
  String acctBillSaved(String name) {
    return 'பில் \"$name\" சேமிக்கப்பட்டது.';
  }

  @override
  String get acctBillDefaultName => 'பில்';

  @override
  String get acctStatusPaid => 'செலுத்தப்பட்டது';

  @override
  String get acctStatusOverdue => 'காலாவதியானது';

  @override
  String get acctStatusPending => 'நிலுவையில்';

  @override
  String get acctToPay => 'செலுத்த வேண்டியது';

  @override
  String get acctToReceive => 'பெற வேண்டியது';

  @override
  String get acctPaidCheck => 'செலுத்தப்பட்டது ✓';

  @override
  String get acctMarkPaid => 'செலுத்தியதாகக் குறி';

  @override
  String get acctReferenceNameRequired => 'குறிப்பு பெயர் *';

  @override
  String get acctPaymentType => 'கட்டண வகை';

  @override
  String get acctRepeatCycle => 'மீண்டும் நிகழும் சுழற்சி';

  @override
  String get acctInvalidReferenceBillError =>
      'குறிப்பு பெயர் மற்றும் சரியான தொகையை உள்ளிடவும்.';

  @override
  String get peopleSubtitle =>
      'நபர்-க்கு-நபர் உறவுகளைக் கண்காணிக்கவும், தனிப்பட்ட முன்பணங்களைப் பதிவு செய்யவும், நட்பு கடன்களைக் கண்காணிக்கவும், பேரேடு எச்சரிக்கைகளை அமைக்கவும்.';

  @override
  String get peopleSelectAccountFirst =>
      'முதலில் ஒரு கணக்கைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get peopleSelectAccountBody =>
      'மக்கள் நெட்வொர்க் தொடர்புகள், குழுக்கள், கோரிக்கைகள் மற்றும் பேரேடு பதிவுகளை ஏற்ற மேல் பட்டியில் செயலில் உள்ள கணக்கைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get peopleActionFailed =>
      'செயல் தோல்வியடைந்தது. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get peopleDispatchAlert => 'எச்சரிக்கை அனுப்பு';

  @override
  String get peopleSearch => 'தேடு';

  @override
  String get peopleLogTransaction => 'பரிவர்த்தனை பதிவு செய்';

  @override
  String get peopleAddContact => 'தொடர்பைச் சேர்';

  @override
  String get peopleAddPeopleContact => 'மக்கள் தொடர்பைச் சேர்';

  @override
  String get peopleContacts => 'தொடர்புகள்';

  @override
  String get peopleGroups => 'குழுக்கள்';

  @override
  String peopleAllContactsCount(int count) {
    return 'அனைத்து தொடர்புகள் ($count)';
  }

  @override
  String get peopleSettled => 'தீர்க்கப்பட்டது';

  @override
  String get peopleFilterContacts => 'தொடர்புகளை வடிகட்டு';

  @override
  String get peopleToReceiveUpper => 'பெற வேண்டியது';

  @override
  String get peopleToPayUpper => 'செலுத்த வேண்டியது';

  @override
  String get peopleTotalLabel => 'மொத்தம்';

  @override
  String get peopleReceivedLabel => 'பெறப்பட்டது';

  @override
  String get peoplePaidLabel => 'செலுத்தப்பட்டது';

  @override
  String get peopleUnavailable => 'கிடைக்கவில்லை';

  @override
  String get peopleSearchModalTitle => 'மக்கள் & பேரேட்டைத் தேடு';

  @override
  String get peopleSearchModalHint =>
      'தொடர்புகள், குழுக்கள், பேரேடு குறிப்புகளைத் தேடு...';

  @override
  String get peopleSearchBarHint =>
      'தொடர்புகள், குழுக்கள், பேரேடு குறிப்புகள் அல்லது எச்சரிக்கைகளைத் தேடு...';

  @override
  String get peopleClear => 'அழி';

  @override
  String get peopleDone => 'முடிந்தது';

  @override
  String get peopleTabFinancialGroups => 'நிதி குழுக்கள்';

  @override
  String get peopleTabRequests => 'கோரிக்கைகள்';

  @override
  String get peopleTabGlobalLedger => 'உலகளாவிய பேரேடு';

  @override
  String get peopleTabRepaymentAlerts => 'திருப்பிச் செலுத்தல் எச்சரிக்கைகள்';

  @override
  String get peopleAll => 'அனைத்தும்';

  @override
  String get peopleDefault => 'இயல்புநிலை';

  @override
  String get peopleConnected => 'இணைக்கப்பட்டது';

  @override
  String get peopleDeclined => 'நிராகரிக்கப்பட்டது';

  @override
  String get peoplePendingRequest => 'நிலுவை கோரிக்கை';

  @override
  String get peopleHasCompany => 'நிறுவனம் உள்ளது';

  @override
  String get peopleNoCompany => 'நிறுவனம் இல்லை';

  @override
  String get peopleHasPhone => 'தொலைபேசி உள்ளது';

  @override
  String get peopleHasEmail => 'மின்னஞ்சல் உள்ளது';

  @override
  String get peopleColProfileContact => 'சுயவிவர தொடர்பு';

  @override
  String get peopleColClassification => 'வகைப்பாடு';

  @override
  String get peopleColCompanyLink => 'நிறுவனம் / இணைப்பு';

  @override
  String get peopleColPhoneEmail => 'தொலைபேசி / மின்னஞ்சல்';

  @override
  String get peopleColNetExposure => 'நிகர நிலை';

  @override
  String get peopleContactActionsTooltip => 'தொடர்பு செயல்கள்';

  @override
  String get peoplePinContact => 'தொடர்பைப் பொருத்து';

  @override
  String get peopleUnpinContact => 'பொருத்தத்தை நீக்கு';

  @override
  String get peopleEditProfile => 'சுயவிவரத்தைத் திருத்து';

  @override
  String get peopleDeleteContact => 'தொடர்பை நீக்கு';

  @override
  String get peopleContactDeleted => 'தொடர்பு நீக்கப்பட்டது.';

  @override
  String get peopleContactCreatedPending =>
      'நபர் உருவாக்கப்பட்டு அழைப்புக் கோரிக்கை அனுப்பப்பட்டது';

  @override
  String peopleContactAdded(String name) {
    return 'தொடர்பு \'$name\' சேர்க்கப்பட்டது.';
  }

  @override
  String peopleContactUpdated(String name) {
    return 'தொடர்பு \'$name\' புதுப்பிக்கப்பட்டது.';
  }

  @override
  String get peopleContactProfileUpdated =>
      'தொடர்பு சுயவிவரம் புதுப்பிக்கப்பட்டது.';

  @override
  String get peopleContactProfileUpdateFailed =>
      'தொடர்பு சுயவிவரத்தைப் புதுப்பிக்க முடியவில்லை.';

  @override
  String get peopleEditContactProfile => 'தொடர்பு சுயவிவரத்தைத் திருத்து';

  @override
  String get peopleSaveProfileChanges => 'சுயவிவர மாற்றங்களைச் சேமி';

  @override
  String get peopleBackToPeople => 'மக்களுக்குத் திரும்பு';

  @override
  String get peopleNetBalanceUpper => 'நிகர இருப்பு';

  @override
  String get peopleScheduleReminder => 'நினைவூட்டல் அமை';

  @override
  String get peopleNoContactTransactions =>
      'இந்தத் தொடர்புக்கு இன்னும் பரிவர்த்தனைகள் எதுவும் பதிவு செய்யப்படவில்லை.';

  @override
  String get peopleTransactionLogged =>
      'பரிவர்த்தனை வெற்றிகரமாகப் பதிவு செய்யப்பட்டது.';

  @override
  String get peopleTransactionDeleted => 'பரிவர்த்தனை நீக்கப்பட்டது.';

  @override
  String get peopleDeleteTransactionTooltip => 'பரிவர்த்தனையை நீக்கு';

  @override
  String get peopleFailedLoadRecords => 'பதிவுகளை ஏற்ற முடியவில்லை.';

  @override
  String get peopleFinancialGroupsTitle => 'நிதி குழுக்கள் & சிண்டிகேட்கள்';

  @override
  String get peopleFinancialGroupsSubtitle =>
      'சரிபார்க்கப்பட்ட @bnxmail.com கூட்டாளர்களுடன் கூட்டு பேரேடுகள், வணிக நிதி மற்றும் பகிரப்பட்ட கடன் வட்டங்கள்.';

  @override
  String get peopleCreateGroup => 'குழு உருவாக்கு';

  @override
  String get peopleCreateFirstGroup => 'உங்கள் முதல் குழுவை உருவாக்கு';

  @override
  String get peopleUnableLoadGroups => 'நிதி குழுக்களை ஏற்ற முடியவில்லை.';

  @override
  String get peopleNoGroupsTitle => 'நிதி குழுக்கள் இன்னும் இல்லை';

  @override
  String get peopleNoGroupsDesc =>
      'கூட்டு சிண்டிகேட், சேமிப்பு வட்டம் அல்லது திட்ட செலவுக் குழுவை உருவாக்கவும். @bnxmail.com முகவரி மூலம் கூட்டாளர்களை அழைக்கவும்.';

  @override
  String get peopleModelSyndicateUpper => 'வணிக சிண்டிகேட்';

  @override
  String get peopleModelSavingsUpper => 'சேமிப்பு & பங்களிப்பு குழு';

  @override
  String get peopleModelProjectUpper => 'திட்ட செலவுகள்';

  @override
  String get peopleModelLendingUpper => 'கடன் வட்டம்';

  @override
  String get peopleModelSyndicate => 'வணிக சிண்டிகேட்';

  @override
  String get peopleModelSavings => 'சேமிப்பு & பங்களிப்பு குழு';

  @override
  String get peopleModelProject => 'திட்ட செலவுகள்';

  @override
  String get peopleModelLending => 'கடன் வட்டம்';

  @override
  String get peopleCollaborativeGroup => 'கூட்டு நிதி குழு';

  @override
  String get peopleContributedUpper => 'பங்களித்தது';

  @override
  String get peopleOpenLedger => 'பேரேட்டைத் திற';

  @override
  String peopleGroupCreated(String name) {
    return 'குழு \'$name\' உருவாக்கப்பட்டது.';
  }

  @override
  String get peopleGroupDeleted => 'குழு நீக்கப்பட்டது.';

  @override
  String get peopleDeleteGroup => 'குழுவை நீக்கு';

  @override
  String get peopleBackToGroups => 'குழுக்களுக்குத் திரும்பு';

  @override
  String get peopleIncomingRequestsTitle => 'வரும் கோரிக்கைகள் & அழைப்புகள்';

  @override
  String get peopleIncomingRequestsSubtitle =>
      'உங்கள் @bnxmail.com முகவரிக்கு அனுப்பப்பட்ட தொடர்பு இணைப்புகள் மற்றும் நிதி குழு அழைப்புகள்.';

  @override
  String peopleRoleLabel(String role) {
    return 'பங்கு: $role';
  }

  @override
  String get peopleJoinedGroup => 'குழுவில் இணைந்தீர்கள்.';

  @override
  String get peopleRequestAccepted => 'கோரிக்கை ஏற்கப்பட்டது.';

  @override
  String get peopleInvitationDeclined => 'அழைப்பு நிராகரிக்கப்பட்டது.';

  @override
  String get peopleRequestDeclined => 'கோரிக்கை நிராகரிக்கப்பட்டது.';

  @override
  String get peopleJoin => 'சேர்';

  @override
  String get peopleJoinGroup => 'குழுவில் சேர்';

  @override
  String get peopleAccept => 'ஏற்கவும்';

  @override
  String get peopleDecline => 'நிராகரி';

  @override
  String get peopleUnableLoadRequests => 'வரும் கோரிக்கைகளை ஏற்ற முடியவில்லை.';

  @override
  String get peopleNoPendingRequests =>
      'நிலுவையில் உள்ள தொடர்பு கோரிக்கைகள் இல்லை';

  @override
  String get peopleNoPendingRequestsDesc =>
      'யாராவது உங்கள் @bnxmail.com முகவரியை தங்கள் கோப்பகத்தில் சேர்க்கும்போது, அவர்களின் இணைப்புக் கோரிக்கையை இங்கே ஏற்கலாம் அல்லது நிராகரிக்கலாம்.';

  @override
  String get peopleSentLent => 'அனுப்பியது / கொடுத்தது';

  @override
  String get peopleReceivedBorrowed => 'பெற்றது / கடன் வாங்கியது';

  @override
  String get peopleColExecutionDate => 'செயல்படுத்திய தேதி';

  @override
  String get peopleColNetworkContact => 'நெட்வொர்க் தொடர்பு';

  @override
  String get peopleColActivityDesc => 'செயல்பாடு விளக்கம்';

  @override
  String get peopleColLedgerFlow => 'பேரேடு ஓட்டம்';

  @override
  String get peopleSortHighLow => 'அதிகம் → குறைவு';

  @override
  String get peopleSortLowHigh => 'குறைவு → அதிகம்';

  @override
  String get peopleNoP2pActivities =>
      'பதிவுசெய்யப்பட்ட P2P செயல்பாடுகள் எதுவும் இல்லை.';

  @override
  String get peopleColDueDate => 'கெடு தேதி';

  @override
  String get peopleColContact => 'தொடர்பு';

  @override
  String get peopleColMemo => 'குறிப்பு';

  @override
  String get peopleCompleted => 'முடிந்தது';

  @override
  String get peopleZeroPendingAlerts => 'நிலுவை எச்சரிக்கைகள் எதுவும் இல்லை.';

  @override
  String get peopleAlertSent =>
      'திருப்பிச் செலுத்தல் எச்சரிக்கை அனுப்பப்பட்டது.';

  @override
  String get peopleSend => 'அனுப்பு';

  @override
  String get peopleDeleteReminderTooltip => 'நினைவூட்டலை நீக்கு';

  @override
  String get peopleReminderRemoved => 'நினைவூட்டல் நீக்கப்பட்டது.';

  @override
  String get peopleMarkPending => 'நிலுவையாகக் குறி';

  @override
  String get peopleMarkCompleted => 'முடிந்ததாகக் குறி';

  @override
  String get peopleAlertMarkedPending =>
      'எச்சரிக்கை நிலுவையாகக் குறிக்கப்பட்டது.';

  @override
  String get peopleAlertMarkedCompleted =>
      'எச்சரிக்கை முடிந்ததாகக் குறிக்கப்பட்டது.';

  @override
  String get peopleUpdateContactTitle => 'மக்கள் தொடர்பைப் புதுப்பி';

  @override
  String get peopleEnrollContactTitle => 'புதிய தொடர்பைச் சேர்';

  @override
  String get peopleEnrollSubtitle =>
      'சரிபார்க்கப்பட்ட @bnxmail.com முகவரி மூலம் இணையுங்கள்.';

  @override
  String get peopleSelectNetworkRole => 'நெட்வொர்க் பங்கைத் தேர்ந்தெடு';

  @override
  String get peopleFullIdentityNameRequired => 'முழு பெயர் *';

  @override
  String get peopleHintIdentityName => 'எ.கா. கார்த்திக்';

  @override
  String get peopleNetworkRole => 'நெட்வொர்க் பங்கு';

  @override
  String get peopleNetworkRoleRequired => 'நெட்வொர்க் பங்கு *';

  @override
  String get peopleCompanyLabel => 'நிறுவனப் பெயர்';

  @override
  String get peopleHintCompany => 'எ.கா. டண்டர் மிஃப்ளின்';

  @override
  String get peoplePhoneContactRequired => 'தொலைபேசி எண் *';

  @override
  String get peopleEmailBnxRequired => 'மின்னஞ்சல் முகவரி (bnxmail) *';

  @override
  String get peopleOnlyBnxAcceptedNote =>
      '@bnxmail.com மட்டுமே ஏற்கப்படும். ஒப்புதலுக்குக் கோரிக்கை அனுப்பப்படும்.';

  @override
  String get peopleCreateContactNode => 'தொடர்பை உருவாக்கு';

  @override
  String get peopleRoleFriend => 'நண்பர்';

  @override
  String get peopleRoleFamily => 'குடும்பம்';

  @override
  String get peopleRoleColleague => 'சக ஊழியர்';

  @override
  String get peopleRoleBusinessPartner => 'வணிக கூட்டாளர்';

  @override
  String get peopleRoleClient => 'வாடிக்கையாளர்';

  @override
  String get peopleRoleVendor => 'விற்பனையாளர்';

  @override
  String get peopleRoleOthersCustom => 'பிற (தனிப்பயன்)';

  @override
  String get peopleErrNameRequired => 'முழு பெயர் தேவை';

  @override
  String get peopleErrNameMin => 'பெயர் குறைந்தது 2 எழுத்துகள் இருக்க வேண்டும்';

  @override
  String get peopleErrPhoneRequired => 'மொபைல் எண் தேவை';

  @override
  String get peopleErrPhoneInvalid => 'சரியான தொலைபேசி எண்ணை உள்ளிடவும்';

  @override
  String get peopleErrEmailRequired => 'மின்னஞ்சல் (@bnxmail.com) முகவரி தேவை';

  @override
  String get peopleErrEmailBnx =>
      '@bnxmail.com மட்டுமே ஏற்கப்படும் (எ.கா. name@bnxmail.com)';

  @override
  String get peopleErrSaveContact =>
      'தொடர்பைச் சேமிக்க முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get peopleErrAccountChanged =>
      'செயலில் உள்ள கணக்கு மாறியது. தொடர இந்தப் படிவத்தை மீண்டும் திறக்கவும்.';

  @override
  String get peopleNewFinancialGroup => 'புதிய நிதி குழு';

  @override
  String get peopleNewGroupSubtitle =>
      'சரிபார்க்கப்பட்ட @bnxmail.com கூட்டாளர்களுடன் பகிரப்பட்ட சிண்டிகேட் அல்லது குழுவை உருவாக்கவும்.';

  @override
  String get peopleCloseDialogTooltip => 'உரையாடலை மூடு';

  @override
  String get peopleGroupTitleLabel => 'குழு தலைப்பு';

  @override
  String get peopleHintGroupTitle => 'எ.கா. Q4 சரக்கு சிண்டிகேட்';

  @override
  String get peopleDescPurposeLabel => 'விளக்கம் & நோக்கம்';

  @override
  String get peopleHintDescPurpose =>
      'மூலதன இலக்குகள், செலவு வரம்புகள் அல்லது தீர்வு அதிர்வெண்ணைக் குறிப்பிடவும்...';

  @override
  String get peopleGroupFinancialModel => 'குழு நிதி மாதிரி';

  @override
  String get peopleTargetPoolOptional => 'இலக்கு தொகை (விருப்பத்திற்குரியது)';

  @override
  String get peopleInviteGroupPartners =>
      'குழு கூட்டாளர்களை அழை (கண்டிப்பாக @bnxmail.com)';

  @override
  String get peopleHintPartnerName => 'பெயர்';

  @override
  String get peopleAdd => 'சேர்';

  @override
  String get peoplePartnerInviteNote =>
      'கூட்டாளர்கள் தங்கள் @bnxmail.com முகவரியில் அழைப்பைப் பெறுவார்கள்.';

  @override
  String get peopleCreateGroupSendInvites =>
      'குழுவை உருவாக்கி அழைப்புகளை அனுப்பு';

  @override
  String get peopleRoleMember => 'உறுப்பினர்';

  @override
  String get peopleRoleAdmin => 'நிர்வாகி';

  @override
  String get peopleRoleViewer => 'பார்வையாளர்';

  @override
  String get peopleErrValidBnx => 'சரியான @bnxmail.com முகவரியை உள்ளிடவும்.';

  @override
  String get peopleErrPartnerAdded => 'கூட்டாளர் ஏற்கனவே சேர்க்கப்பட்டார்.';

  @override
  String get peopleErrGroupNameMin =>
      'குழு பெயர் குறைந்தது 2 எழுத்துகள் இருக்க வேண்டும்';

  @override
  String get peopleErrCreateGroup =>
      'நிதி குழுவை உருவாக்க முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get peopleShareSummaryTooltip => 'சுருக்கத்தைப் பகிர்';

  @override
  String get peopleLedgerSummaryCopied =>
      'பேரேடு சுருக்கம் கிளிப்போர்டுக்கு நகலெடுக்கப்பட்டது.';

  @override
  String get peopleConsolidatedLedgerUpper => 'ஒருங்கிணைந்த பேரேடு நிலை';

  @override
  String get peopleDirectLedgerUpper => 'நேரடி பேரேடு செயல்பாடு';

  @override
  String get peopleSearchEntriesHint => 'பதிவுகளைத் தேடு...';

  @override
  String get peopleZeroFinancialAssets => 'நிதி பதிவுகள் எதுவும் இல்லை.';

  @override
  String get peopleLent => 'கொடுத்தது';

  @override
  String get peopleBorrowed => 'வாங்கியது';

  @override
  String get peopleLentUpper => 'கொடுத்தது';

  @override
  String get peopleBorrowedUpper => 'வாங்கியது';

  @override
  String get peopleEditEntryTooltip => 'பதிவைத் திருத்து';

  @override
  String get peopleDeleteEntryTooltip => 'பதிவை நீக்கு';

  @override
  String get peopleMaturityDueAlertsUpper => 'முதிர்வு கெடு எச்சரிக்கைகள்';

  @override
  String get peopleAllAccountsCleared => 'அனைத்து கணக்குகளும் தீர்க்கப்பட்டன.';

  @override
  String get peopleMaturityReminder => 'முதிர்வு நினைவூட்டல்';

  @override
  String get peopleEditAlarmTooltip => 'அலாரத்தைத் திருத்து';

  @override
  String get peopleDeleteAlarmTooltip => 'அலாரத்தை நீக்கு';

  @override
  String get peopleEditEntryUpper => 'பதிவைத் திருத்து';

  @override
  String get peopleLogNewEntryUpper => 'புதிய பதிவைச் சேர்';

  @override
  String get peopleDirectionUpper => 'திசை';

  @override
  String get peopleILentMoney => 'நான் பணம் கொடுத்தேன் (+)';

  @override
  String get peopleIBorrowedMoney => 'நான் பணம் வாங்கினேன் (-)';

  @override
  String get peopleDateUpper => 'தேதி';

  @override
  String get peopleMemoNarrativeUpper => 'குறிப்பு / விவரம்';

  @override
  String get peopleHintRegistryNote => 'பதிவு குறிப்பு...';

  @override
  String get peopleUpdateEntry => 'பதிவைப் புதுப்பி';

  @override
  String get peopleSubmitEntry => 'பதிவைச் சமர்ப்பி';

  @override
  String get peopleEditMaturityAlarmUpper => 'முதிர்வு அலாரத்தைத் திருத்து';

  @override
  String get peopleSetMaturityAlarmUpper => 'முதிர்வு அலாரம் அமை';

  @override
  String get peoplePurposeDetailsUpper => 'நோக்கம் / விவரங்கள்';

  @override
  String get peopleHintHandloanDate =>
      'எ.கா. கைக்கடன் திருப்பிச் செலுத்தும் தேதி';

  @override
  String get peopleDueMaturityUpper => 'முதிர்வு தேதி';

  @override
  String get peopleUpdateAlarm => 'அலாரத்தைப் புதுப்பி';

  @override
  String get peopleEnableAlarm => 'அலாரத்தை இயக்கு';

  @override
  String get peopleCancelEntry => 'பதிவை ரத்து செய்';

  @override
  String get peopleCancelAlarm => 'அலாரத்தை ரத்து செய்';

  @override
  String get peopleRecordTransaction => 'பரிவர்த்தனை பதிவு செய்';

  @override
  String get peopleSetMaturityDue => 'முதிர்வு தேதி அமை';

  @override
  String get peopleErrAmountPositive =>
      '0 ஐ விட அதிகமான சரியான தொகையை உள்ளிடவும்.';

  @override
  String get peopleErrAlarmPurpose =>
      'அலாரத்திற்கான நோக்கம் / விவரங்களை உள்ளிடவும்.';

  @override
  String get peopleErrExpectedAmount =>
      'சரியான எதிர்பார்க்கப்படும் தொகையை உள்ளிடவும்.';

  @override
  String get peopleTxUpdated => 'பரிவர்த்தனை புதுப்பிக்கப்பட்டது.';

  @override
  String get peopleTxRecorded => 'பரிவர்த்தனை பதிவு செய்யப்பட்டது.';

  @override
  String get peopleAlarmUpdated => 'முதிர்வு அலாரம் புதுப்பிக்கப்பட்டது.';

  @override
  String get peopleAlarmEnabled => 'முதிர்வு அலாரம் இயக்கப்பட்டது.';

  @override
  String get peopleAlarmRemoved => 'முதிர்வு அலாரம் நீக்கப்பட்டது.';

  @override
  String get peopleLogP2pTitle => 'P2P பரிவர்த்தனை பதிவு செய்';

  @override
  String get peopleLogP2pSubtitle =>
      'மக்கள் தொடர்புடன் கொடுத்த அல்லது பெற்ற பணத்தைப் பதிவு செய்யவும்.';

  @override
  String get peopleTargetContactRequired => 'இலக்கு தொடர்பு *';

  @override
  String get peopleSelectAccountChooseContact =>
      'தொடர்பைத் தேர்ந்தெடுக்க கணக்கைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get peopleUnableLoadContacts => 'தொடர்புகளை ஏற்ற முடியவில்லை.';

  @override
  String get peopleNoContactsFirst =>
      'தொடர்புகள் இல்லை. முதலில் மக்கள் தொடர்பைச் சேர்க்கவும்.';

  @override
  String get peopleSelectContactHint => 'தொடர்பைத் தேர்ந்தெடு...';

  @override
  String get peopleDirectionRequired => 'பரிவர்த்தனை திசை *';

  @override
  String get peopleIGaveLent => 'நான் கொடுத்தேன்';

  @override
  String get peopleIGotReceived => 'நான் பெற்றேன்';

  @override
  String get peopleDateRequired => 'தேதி *';

  @override
  String get peopleNotesDescription => 'குறிப்புகள் / விளக்கம்';

  @override
  String get peopleHintLunchSplit =>
      'எ.கா. மதிய உணவுப் பங்கு அல்லது நட்பு கடன்';

  @override
  String get peopleSaveTransaction => 'பரிவர்த்தனையைச் சேமி';

  @override
  String get peopleErrSelectValidContact =>
      'உங்கள் மக்கள் கோப்பகத்திலிருந்து சரியான தொடர்பைத் தேர்ந்தெடுக்கவும்';

  @override
  String get peopleErrAmountExceeds =>
      'தொகை அனுமதிக்கப்பட்ட அதிகபட்ச வரம்பை மீறுகிறது';

  @override
  String get peopleErrLogTxFailed =>
      'பரிவர்த்தனையைப் பதிவு செய்ய முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get peopleScheduleReturnReminder =>
      'திருப்பிச் செலுத்தும் நினைவூட்டல் அமை';

  @override
  String get peopleMemoLabelRequired => 'குறிப்பு தலைப்பு *';

  @override
  String get peopleHintFollowUpAdvance => 'எ.கா. முன்பணம் குறித்து பின்தொடர்வு';

  @override
  String get peopleMaturityDueDateRequired => 'முதிர்வு / கெடு தேதி *';

  @override
  String get peopleErrEnterMemo => 'நினைவூட்டல் குறிப்பை உள்ளிடவும்';

  @override
  String get peopleReminderScheduled =>
      'திருப்பிச் செலுத்தல் எச்சரிக்கை வெற்றிகரமாக அமைக்கப்பட்டது.';

  @override
  String get peopleErrScheduleReminder =>
      'நினைவூட்டலை அமைக்க முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get peopleSyndicateUpper => 'சிண்டிகேட்';

  @override
  String get peopleRecordEntry => 'பதிவைச் சேர்';

  @override
  String get peopleInviteMember => 'உறுப்பினரை அழை';

  @override
  String get peopleNetBalancesOverview => 'நிகர இருப்புகள் & சுருக்கம்';

  @override
  String get peopleTotalContributedUpper => 'மொத்த பங்களிப்பு';

  @override
  String get peopleNetFundInHandUpper => 'கையில் உள்ள நிகர நிதி';

  @override
  String get peopleTargetPoolUpper => 'இலக்கு நிதி';

  @override
  String get peopleOpenPool => 'திறந்த நிதி';

  @override
  String get peopleToGivePrivateUpper => 'கொடுக்க வேண்டியது (தனிப்பட்ட)';

  @override
  String get peopleOnlyYou => 'நீங்கள் மட்டும்';

  @override
  String get peopleMemberPositionsTitle =>
      'உறுப்பினர் நிதி நிலைகள் & நிகர பாக்கிகள்';

  @override
  String get peopleNoMembersInvite =>
      'உறுப்பினர்கள் இல்லை. @bnxmail.com மூலம் கூட்டாளர்களை அழைக்கவும்.';

  @override
  String get peopleColMember => 'உறுப்பினர்';

  @override
  String get peopleColRoleStatus => 'பங்கு / நிலை';

  @override
  String get peopleColTotalPaid => 'மொத்தம் செலுத்தியது';

  @override
  String get peopleColContributed => 'பங்களித்தது';

  @override
  String get peopleColOwed => 'கடன் பாக்கி';

  @override
  String get peopleColNetBalance => 'நிகர இருப்பு';

  @override
  String get peopleColMoneyToGive => 'கொடுக்க வேண்டிய பணம்';

  @override
  String get peopleEditNote => 'குறிப்பைத் திருத்து';

  @override
  String get peopleSharedEntriesTitle => 'பகிரப்பட்ட நிதி பதிவுகள்';

  @override
  String get peopleNoGroupTxYet =>
      'நிதி பரிவர்த்தனைகள் இன்னும் பதிவு செய்யப்படவில்லை. பங்களிப்புகள், செலவுகள் அல்லது தீர்வுகளைப் பதிவு செய்ய \"பதிவைச் சேர்\" என்பதைக் கிளிக் செய்யவும்.';

  @override
  String get peopleGroupEntry => 'குழு பதிவு';

  @override
  String get peopleGroupGovernanceTitle => 'குழு நிர்வாகம் & பங்கேற்பாளர்கள்';

  @override
  String get peopleInvitePartner => 'கூட்டாளரை அழை';

  @override
  String get peopleMyPrivateNote => 'எனது தனிப்பட்ட குறிப்பு (எனக்கு மட்டும்)';

  @override
  String get peopleAddNoteToGive => '+ கொடுக்க வேண்டிய குறிப்பு';

  @override
  String get peopleNoPrivateCommitment =>
      'தனிப்பட்ட உறுதிமொழி இன்னும் அமைக்கப்படவில்லை';

  @override
  String get peoplePendingInvite => 'நிலுவை அழைப்பு';

  @override
  String get peopleActiveMember => 'செயலில் உள்ள உறுப்பினர்';

  @override
  String get peopleRemove => 'நீக்கு';

  @override
  String get peopleMemberRemoved => 'உறுப்பினர் நீக்கப்பட்டார்.';

  @override
  String get peopleGroupTxDeleted => 'குழு பரிவர்த்தனை நீக்கப்பட்டது.';

  @override
  String get peoplePrivateNoteSaved =>
      'தனிப்பட்ட குறிப்பு சேமிக்கப்பட்டது (உங்களுக்கு மட்டும் தெரியும்).';

  @override
  String get peoplePrivateNoteDeleted => 'தனிப்பட்ட குறிப்பு நீக்கப்பட்டது.';

  @override
  String get peopleGroupTxAdded => 'குழு பரிவர்த்தனை சேர்க்கப்பட்டது.';

  @override
  String get peopleRecordGroupTx => 'குழு பரிவர்த்தனையைப் பதிவு செய்';

  @override
  String get peopleTitleDescRequired => 'தலைப்பு / விளக்கம் *';

  @override
  String get peopleHintSupplierBatch =>
      'எ.கா. சப்ளையர் தொகுப்பு கட்டணம் அல்லது ஆரம்ப மூலதனம்';

  @override
  String get peopleSaveEntry => 'பதிவைச் சேமி';

  @override
  String get peopleEntryType => 'பதிவு வகை';

  @override
  String get peopleEntryGroupExpense => 'குழு செலவு';

  @override
  String get peopleEntryMemberDeposit => 'உறுப்பினர் வைப்பு';

  @override
  String get peopleEntryMemberLoan => 'உறுப்பினர் கடன்';

  @override
  String get peopleEntrySettlement => 'தீர்வு';

  @override
  String get peopleErrTitleDescRequired => 'தலைப்பு / விளக்கம் தேவை.';

  @override
  String get peopleErrSaveEntry => 'பதிவைச் சேமிக்க முடியவில்லை.';

  @override
  String get peopleInvitePartnerToGroup => 'குழுவிற்கு கூட்டாளரை அழை';

  @override
  String get peoplePartnerName => 'கூட்டாளர் பெயர்';

  @override
  String get peopleHintRamesh => 'எ.கா. ரமேஷ் படேல்';

  @override
  String get peoplePartnerBnxEmailRequired =>
      'கூட்டாளர் @bnxmail.com மின்னஞ்சல் *';

  @override
  String get peopleOnlyOfficialBnx =>
      'அதிகாரப்பூர்வ @bnxmail.com கணக்குகள் மட்டுமே நிதி அழைப்புகளைப் பெற முடியும்';

  @override
  String get peopleAssignedAccessRole => 'ஒதுக்கப்பட்ட அணுகல் பங்கு';

  @override
  String get peopleDispatchInvitation => 'அழைப்பை அனுப்பு';

  @override
  String get peopleRoleMemberDesc =>
      'உறுப்பினர் (பேரேட்டைப் பார்க்கலாம் & பங்களிக்கலாம்)';

  @override
  String get peopleRoleManagerDesc =>
      'மேலாளர் (பரிவர்த்தனைகளைப் பதிவு செய்யலாம் & திருத்தலாம்)';

  @override
  String get peopleRoleAuditorDesc =>
      'தணிக்கையாளர் (படிக்க மட்டுமேயான நிதி தணிக்கையாளர்)';

  @override
  String get peoplePrivateMemberNote => 'தனிப்பட்ட உறுப்பினர் குறிப்பு';

  @override
  String get peopleOnlyVisibleToYou => 'உங்களுக்கு மட்டும் தெரியும்';

  @override
  String get peopleTargetMemberUpper => 'இலக்கு உறுப்பினர்';

  @override
  String get peopleHowMuchGive => 'நீங்கள் எவ்வளவு பணம் கொடுப்பீர்கள்? ';

  @override
  String get peoplePrivateMemoOptional =>
      'தனிப்பட்ட குறிப்பு / காரணம் (விருப்பத்திற்குரியது)';

  @override
  String get peopleHintRawMaterials =>
      'எ.கா. மூலப்பொருள் பங்கிற்காக, அடுத்த செவ்வாய் தீர்க்கப்படும்...';

  @override
  String get peoplePrivateNotePrivacy =>
      'இந்தக் குறிப்பும் தொகையும் வேறு எந்தக் குழு உறுப்பினருக்கும் நிர்வாகிக்கும் ஒருபோதும் தெரியாது.';

  @override
  String get peopleSavePrivateNote => 'தனிப்பட்ட குறிப்பைச் சேமி';

  @override
  String peopleMaturesDate(String date) {
    return 'முதிர்வு: $date';
  }

  @override
  String peopleFilterColumnTooltip(String column) {
    return '$column வடிகட்டு';
  }

  @override
  String get peopleNoMatchingContacts => 'பொருந்தும் தொடர்புகள் எதுவும் இல்லை.';

  @override
  String get peopleTotalExpensesUpper => 'மொத்த செலவுகள்';

  @override
  String peopleContactPinned(String name) {
    return '$name மேலே பின் செய்யப்பட்டது.';
  }

  @override
  String peopleMembersCount(int count) {
    return 'உறுப்பினர்கள் ($count)';
  }

  @override
  String peopleTransactionsCount(int count) {
    return 'பரிவர்த்தனைகள் ($count)';
  }

  @override
  String get peopleAmountUpper => 'தொகை (₹)';

  @override
  String get peoplePayableUpper => 'செலுத்தத்தக்கது';

  @override
  String peoplePendingCountParen(int count) {
    return '($count நிலுவையில்)';
  }

  @override
  String peopleContactUnpinned(String name) {
    return '$name பின் நீக்கப்பட்டது.';
  }

  @override
  String peopleContactConnectionsCount(int count) {
    return 'தொடர்பு இணைப்புகள் ($count)';
  }

  @override
  String peopleInvitedBy(String name) {
    return '$name அழைத்தார்';
  }

  @override
  String peopleInvitationSentTo(String email) {
    return '$email க்கு அழைப்பு அனுப்பப்பட்டது.';
  }

  @override
  String peopleInvitedCount(int count) {
    return '$count அழைக்கப்பட்டது';
  }

  @override
  String peopleActiveCount(int count) {
    return '$count செயலில்';
  }

  @override
  String peoplePendingInvitationsCount(int count) {
    return 'நிலுவையில் உள்ள அழைப்புகள் ($count)';
  }

  @override
  String get peopleExpectedUpper => 'எதிர்பார்க்கப்படும் (₹)';

  @override
  String peopleReviewAllCount(int count) {
    return 'அனைத்தையும் மதிப்பாய்வு செய் ($count)';
  }

  @override
  String peoplePoolGoal(String amount) {
    return 'குழு இலக்கு: $amount';
  }

  @override
  String get peopleClaimCapRequired => 'கோரிக்கை வரம்பு (₹) *';

  @override
  String get peopleReceivableUpper => 'பெறத்தக்கது';

  @override
  String peopleCollectedPercent(int percent) {
    return '$percent% வசூலிக்கப்பட்டது';
  }

  @override
  String peopleGroupInvitesCount(int count) {
    return 'நிதி குழு அழைப்புகள் ($count)';
  }

  @override
  String get txnTotalOutflowUpper => 'மொத்த செலவு (செலவினம்)';

  @override
  String txnCustomerPaymentRecorded(String amount) {
    return 'வாடிக்கையாளர் கட்டணம் பதிவு செய்யப்பட்டது ($amount).';
  }

  @override
  String txnSupplierPaymentRecorded(String amount) {
    return 'சப்ளையர் கட்டணம் பதிவு செய்யப்பட்டது ($amount).';
  }

  @override
  String get txnEndpointUnavailable => 'இந்தப் பகுதிக்கு பின்தள முனை இல்லை.';

  @override
  String get txnDisburseSupplierFunds => 'சப்ளையர் நிதியை வழங்கு';

  @override
  String get txnSubmitting => 'சமர்ப்பிக்கிறது...';

  @override
  String get txnAddTransaction => 'பரிவர்த்தனையைச் சேர்';

  @override
  String get txnColInvoiceLinked => 'இணைக்கப்பட்ட விலைப்பட்டியல்';

  @override
  String get txnColDueDate => 'செலுத்த வேண்டிய தேதி';

  @override
  String get txnNoCustomerReceiptsDesc =>
      'இந்தக் கணக்கிற்கு வாடிக்கையாளர் பணம் ரசீதுகள் எதுவும் இல்லை.';

  @override
  String get txnReceivePaymentDesc =>
      'வாடிக்கையாளரிடமிருந்து பெற்ற பணத்தை பதிவு செய்க';

  @override
  String get txnFailed => 'தோல்வி';

  @override
  String get txnColCustomerName => 'வாடிக்கையாளர் பெயர்';

  @override
  String get txnTabIncomeInflow => 'வருமானம் (வரவு)';

  @override
  String get txnRegistersUnavailableTitle => 'வங்கி & ரொக்க பதிவேடுகள் இல்லை';

  @override
  String get txnOutflow => 'செலவு';

  @override
  String get txnNoOverdueReceivablesDesc =>
      'இந்தக் கணக்கிற்கு காலாவதியான வரவுகள் எதுவும் இல்லை.';

  @override
  String get txnAddTransactionLower => 'பரிவர்த்தனையைச் சேர்';

  @override
  String get txnSupplierIdLabel => 'சப்ளையர் ஐடி';

  @override
  String txnNoTxMatchQuery(String query) {
    return '\"$query\" உடன் பொருந்தும் பரிவர்த்தனைகள் இல்லை.';
  }

  @override
  String get txnPaidAmountOutflowLabel => 'செலுத்திய தொகை (செலவு, ₹)';

  @override
  String get txnAvailableBalancesUpper => 'கையிருப்பு இருப்பு';

  @override
  String get txnEnterIdHint => 'உங்கள் பதிவுகளிலிருந்து ஐடியை உள்ளிடவும்';

  @override
  String get txnOverdueUnavailableTitle => 'காலாவதியான நினைவூட்டல்கள் இல்லை';

  @override
  String get txnErrSelectSupportedMode =>
      'ஆதரிக்கப்படும் கட்டண முறையைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get txnColSupplier => 'சப்ளையர்';

  @override
  String get txnSelectSupplierLabel => 'சப்ளையரைத் தேர்ந்தெடு';

  @override
  String get txnUnableLoadRecords => 'பதிவுகளை ஏற்ற முடியவில்லை';

  @override
  String get txnNoRegistersDesc =>
      'கட்டண அறிக்கையில் இந்தக் கணக்கிற்கான பதிவேடுகள் எதுவும் இல்லை.';

  @override
  String get txnRequestFailed => 'கோரிக்கை தோல்வியடைந்தது.';

  @override
  String get txnPaidAmountReceiptLabel => 'பெற்ற தொகை (ரசீது, ₹)';

  @override
  String get txnDisbursementModeLabel => 'பட்டுவாடா முறை';

  @override
  String get txnFailedLoadDirectory => 'கோப்பகத்தை ஏற்ற முடியவில்லை.';

  @override
  String get txnSearchTransactionsTooltip => 'பரிவர்த்தனைகளைத் தேடு';

  @override
  String get txnRegistersUnavailableDesc =>
      'வங்கி அல்லது ரொக்க பதிவேடு இருப்புகளை ஏற்ற பின்தள முனை இல்லை.';

  @override
  String get txnReadOnly => 'படிக்க மட்டும்';

  @override
  String get txnRecordSupplierDisbursement => 'சப்ளையர் பட்டுவாடா பதிவு செய்';

  @override
  String get txnSelectAccountViewRecords =>
      'கட்டண பதிவுகளைப் பார்க்கும் முன் கணக்கைத் தேர்ந்தெடுக்கவும் அல்லது உள்நுழையவும்.';

  @override
  String get txnColPaidAmount => 'செலுத்திய தொகை';

  @override
  String get txnSubtitle =>
      'உங்கள் அனைத்து பண பதிவுகள், வருமானம், செலவுகள் மற்றும் கணக்குகளை பதிவு செய்து கண்காணிக்கவும்.';

  @override
  String get txnNoMatchingRecords => 'பொருந்தும் பதிவுகள் இல்லை';

  @override
  String get txnNoSupplierPaymentsDesc =>
      'இந்தக் கணக்கிற்கு சப்ளையர் கட்டண பதிவுகள் எதுவும் இல்லை.';

  @override
  String get txnNoSupplierPayments => 'சப்ளையர் கட்டணங்கள் எதுவும் இல்லை.';

  @override
  String get txnNoRegistersTitle => 'வங்கி அல்லது ரொக்க பதிவேடுகள் இல்லை';

  @override
  String get txnLiveUpper => 'நேரலை';

  @override
  String get txnNoCustomerReceipts =>
      'வாடிக்கையாளர் பணம் ரசீதுகள் எதுவும் இல்லை.';

  @override
  String get txnTitle => 'பரிவர்த்தனைகள்';

  @override
  String get txnLoadingSemantics => 'பரிவர்த்தனைகள் ஏற்றப்படுகின்றன';

  @override
  String get txnReadOnlyTooltip =>
      'நினைவூட்டல் செயல்கள் பின்தள ஒப்பந்தத்தில் இல்லை';

  @override
  String get txnCashUpper => 'ரொக்கம்';

  @override
  String get txnClearSearchTooltip => 'தேடலை அழி';

  @override
  String get txnSearchRecordsHint => 'பதிவுகளைத் தேடு';

  @override
  String get txnErrValidPositiveAmount =>
      'செல்லுபடியாகும் நேர்மறை தொகையை உள்ளிடவும்.';

  @override
  String get txnNoSuppliersForAccount => 'இந்தக் கணக்கிற்கு சப்ளையர்கள் இல்லை';

  @override
  String get txnSelectCustomerLabel => 'வாடிக்கையாளரைத் தேர்ந்தெடு';

  @override
  String get txnRecordCustomerPayment => 'வாடிக்கையாளர் கட்டணம் பதிவு செய்';

  @override
  String get txnCustomerRecordsUnavailable =>
      'வாடிக்கையாளர் வருமான பதிவுகள் இல்லை';

  @override
  String get txnCustomerIdLabel => 'வாடிக்கையாளர் ஐடி';

  @override
  String get txnTabBankCashRegisters => 'வங்கி & ரொக்க பதிவேடுகள்';

  @override
  String get txnPaymentFallback => 'கட்டணம்';

  @override
  String get txnErrSelectValidSupplier =>
      'செல்லுபடியாகும் சப்ளையரைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get txnColOverduePeriod => 'காலாவதியான காலம்';

  @override
  String txnAccountPrefix(String account) {
    return 'கணக்கு: $account';
  }

  @override
  String get txnColOverdueBalance => 'காலாவதியான இருப்பு';

  @override
  String get txnCloseSearchTooltip => 'தேடலை மூடு';

  @override
  String get txnSelectAccountViewRegisters =>
      'வங்கி மற்றும் ரொக்க பதிவேடுகளைப் பார்க்க கணக்கைத் தேர்ந்தெடுக்கவும்.';

  @override
  String txnMissingBackendContract(String contract) {
    return 'பின்தள ஒப்பந்தம் இல்லை: $contract';
  }

  @override
  String get txnChooseCustomerHint => 'வாடிக்கையாளரைத் தேர்ந்தெடு';

  @override
  String get txnCouldNotLoadRecorded =>
      'பதிவு செய்யப்பட்ட பரிவர்த்தனைகளை ஏற்ற முடியவில்லை.';

  @override
  String txnOfTotal(String total) {
    return '$total இல்';
  }

  @override
  String get txnTabOverdueReminders => 'காலாவதியான நினைவூட்டல்கள்';

  @override
  String get txnInflow => 'வரவு';

  @override
  String txnErrAmountExceedsMax(String max) {
    return 'தொகை $max ஐ விட அதிகமாக இருக்கக்கூடாது';
  }

  @override
  String get txnColOriginalAmount => 'அசல் தொகை';

  @override
  String get txnErrFixHighlightedFields =>
      'முன்னிலைப்படுத்தப்பட்ட புலங்களைச் சரிசெய்யவும்.';

  @override
  String get txnOverdueCardTitle =>
      'காலாவதியான வாடிக்கையாளர் கணக்கு நினைவூட்டல்கள் (myBillBook)';

  @override
  String txnAccountNo(String number) {
    return 'கணக்கு எண்: $number';
  }

  @override
  String get txnFailedLoadReports => 'கட்டண அறிக்கைகளை ஏற்ற முடியவில்லை.';

  @override
  String get txnTotalInflowUpper => 'மொத்த வரவு (வருமானம்)';

  @override
  String get txnLoadingDirectory => 'சரிபார்க்கப்பட்ட கோப்பகத்தை ஏற்றுகிறது...';

  @override
  String get txnPaySupplierDesc =>
      'சப்ளையருக்கு செய்த பணம் செலுத்துதலை பதிவு செய்க';

  @override
  String get txnColDate => 'தேதி';

  @override
  String get txnDirectoryUnavailableHelper =>
      'கோப்பகத் தேடல் இல்லை. சமர்ப்பிக்கும் முன் ஐடியைச் சரிபார்க்கவும்.';

  @override
  String get txnReceivePayment => 'பணம் பெறு';

  @override
  String get txnColMode => 'முறை';

  @override
  String get txnColInvoiceLinkedId => 'இணைக்கப்பட்ட விலைப்பட்டியல் ஐடி';

  @override
  String get txnErrSelectValidCustomer =>
      'செல்லுபடியாகும் வாடிக்கையாளரைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get txnColReceiptId => 'ரசீது ஐடி';

  @override
  String get txnPaymentModeLabel => 'கட்டண முறை';

  @override
  String get txnColCustomer => 'வாடிக்கையாளர்';

  @override
  String get txnChooseSupplierHint => 'சப்ளையரைத் தேர்ந்தெடு';

  @override
  String get txnAvailable => 'கையிருப்பு';

  @override
  String get txnRetryTransactions => 'பரிவர்த்தனைகளை மீண்டும் முயற்சி';

  @override
  String get txnColReconciliation => 'சரிபார்ப்பு';

  @override
  String get txnCurrentBalance => 'தற்போதைய இருப்பு:';

  @override
  String get txnNoCustomersForAccount =>
      'இந்தக் கணக்கிற்கு வாடிக்கையாளர்கள் இல்லை';

  @override
  String get txnTabExpensesOutflow => 'செலவுகள் (வெளியேற்றம்)';

  @override
  String get txnErrEnterValidSupplierId =>
      'செல்லுபடியாகும் சப்ளையர் ஐடியை உள்ளிடவும்.';

  @override
  String get txnSelectAccountBanner =>
      'பணம் அறிக்கைகளை ஏற்ற மற்றும் பரிவர்த்தனைகளை பதிவு செய்ய ஒரு கணக்கைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get txnSupplierRecordsUnavailable => 'சப்ளையர் செலவு பதிவுகள் இல்லை';

  @override
  String get txnErrSubmitPayment =>
      'இப்போது கட்டணத்தைச் சமர்ப்பிக்க முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get txnNoOverdueReminders =>
      'காலாவதியான நினைவூட்டல்கள் எதுவும் இல்லை.';

  @override
  String get txnNetCashBalanceUpper => 'நிகர ரொக்க இருப்பு';

  @override
  String get txnColActions => 'செயல்கள்';

  @override
  String get txnPaySupplier => 'சப்ளையருக்கு செலுத்து';

  @override
  String get txnColReference => 'குறிப்பு';

  @override
  String get txnSelectAccountToRecord =>
      'கட்டணத்தைப் பதிவு செய்ய கணக்கைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get txnSelectAccountShort => 'கணக்கைத் தேர்ந்தெடு';

  @override
  String get txnErrEnterValidCustomerId =>
      'செல்லுபடியாகும் வாடிக்கையாளர் ஐடியை உள்ளிடவும்.';

  @override
  String get txnColReminderStatus => 'நினைவூட்டல் நிலை';

  @override
  String get txnFinalizePaymentCollection => 'கட்டண வசூலை இறுதி செய்';

  @override
  String get txnEngineBannerUpper => 'கட்டணம் மற்றும் பணப்புழக்க இயந்திரம்';

  @override
  String get segFilterTargetMet => 'இலக்கு எட்டப்பட்டது';

  @override
  String get segSelectAccountBody =>
      'பிரித்த இலக்கு பணப்பைகளை ஏற்றி நிர்வகிக்க மேல் பட்டியில் செயலில் உள்ள கணக்கைத் தேர்ந்தெடுக்கவும்.';

  @override
  String segWalletCreated(String name) {
    return '\'$name\' பணப்பை உருவாக்கப்பட்டது.';
  }

  @override
  String get segEmptyWalletsDesc =>
      'தனிமைப்படுத்தப்பட்ட நோக்கப் பணப்பைகளை அமையுங்கள்! உதாரணமாக, எதிர்கால உபகரணங்கள், எழுதுபொருட்கள் அல்லது வரி வைப்புகளுக்காக பணத்தை ஒதுக்குங்கள்.';

  @override
  String get segFilterInProgress => 'செயல்பாட்டில்';

  @override
  String get segTargetAmountUpper => 'இலக்கு தொகை (₹)';

  @override
  String get segNoSegregatedWallets => 'பிரித்த பணப்பைகள் இல்லை';

  @override
  String get segErrEnterPurposeItem =>
      'நோக்கம் அல்லது பொருளின் பெயரை உள்ளிடவும்.';

  @override
  String get segFailedLoadWallets => 'பிரித்த பணப்பைகளை ஏற்ற முடியவில்லை.';

  @override
  String get segDescriptionOptionalUpper => 'விளக்கம் (விருப்பத்தேர்வு)';

  @override
  String get segNoMatchingWallets => 'பொருந்தும் பணப்பைகள் இல்லை';

  @override
  String get segWalletUpdated => 'பணப்பை புதுப்பிக்கப்பட்டது.';

  @override
  String get segSetupPurposeWallet => 'நோக்க பணப்பையை அமை';

  @override
  String get segCloseWalletSearchTooltip => 'பணப்பை தேடலை மூடு';

  @override
  String get segSavedAllocated => 'ஒதுக்கப்பட்ட சேமிப்பு';

  @override
  String get segFailedDeleteWallet => 'பணப்பையை நீக்க முடியவில்லை.';

  @override
  String get segTargetAccomplishmentUpper => 'இலக்கு சாதனை';

  @override
  String segWalletsCount(int count) {
    return '$count பணப்பைகள்';
  }

  @override
  String get segErrValidTargetAmount =>
      '₹0 ஐ விட அதிகமான செல்லுபடியாகும் இலக்கு தொகையை உள்ளிடவும்.';

  @override
  String segFundsAddedTo(String name) {
    return '$name இல் நிதி சேர்க்கப்பட்டது.';
  }

  @override
  String segClaimedFromSuccess(String name, String amount) {
    return '$name இலிருந்து $amount கோரப்பட்டது.';
  }

  @override
  String get segSetupTargetWallet => 'இலக்கு பணப்பையை அமை';

  @override
  String get segNoAllocatedFunds => 'கோர ஒதுக்கப்பட்ட நிதி இல்லை.';

  @override
  String get segLocked => 'பூட்டப்பட்டது';

  @override
  String segClaimGoalConfirm(String name, String amount) {
    return '\"$name\" இலிருந்து $amount ஐ உங்கள் நிலையான இருப்பிற்கு மீண்டும் கோரவா?';
  }

  @override
  String get segClaimGoalTitle => 'இலக்கு நிதியைக் கோரவா?';

  @override
  String get segAllocationLedger => 'ஒதுக்கீட்டுப் பேரேடு';

  @override
  String get segFailedUpdateWallet => 'பணப்பையைப் புதுப்பிக்க முடியவில்லை.';

  @override
  String segTargetDateMet(String date) {
    return 'இலக்கு தேதி: $date · இலக்கு எட்டப்பட்டது';
  }

  @override
  String get segActivateIsolatedContainer =>
      'தனிமைப்படுத்தப்பட்ட கொள்கலனை இயக்கு';

  @override
  String get segEditWallet => 'பணப்பையைத் திருத்து';

  @override
  String get segAddCash => 'பணம் சேர்';

  @override
  String get segTargetWalletsActive => 'செயலில் உள்ள இலக்கு பணப்பைகள்';

  @override
  String segWalletDeleted(String name) {
    return '\'$name\' பணப்பை நீக்கப்பட்டது.';
  }

  @override
  String get segUnableLoadHistory => 'ஒதுக்கீட்டு வரலாற்றை ஏற்ற முடியவில்லை.';

  @override
  String get segTargetCapAmountUpper => 'இலக்கு உச்ச வரம்புத் தொகை (INR)';

  @override
  String segTargetDateDueToday(String date) {
    return 'இலக்கு தேதி: $date · இன்று கடைசி நாள்';
  }

  @override
  String get segGoalCompletionTarget => 'இலக்கு நிறைவு இலக்கு';

  @override
  String get segTransferredFromStandard =>
      'நிலையான இருப்பிலிருந்து பணம் மாற்றப்படுகிறது.';

  @override
  String get segTreasuryActiveUpper => 'கருவூலம் செயலில்';

  @override
  String get segExecutePush => 'பரிமாற்றத்தை செயல்படுத்து';

  @override
  String get segTargetDateExpiryUpper => 'இலக்கு தேதி (காலாவதி தேதி)';

  @override
  String get segRecorded => 'பதிவு செய்யப்பட்டது';

  @override
  String get segTitle => 'பிரிப்பு பணப்பைகள்';

  @override
  String get segEditGoalWallet => 'இலக்கு பணப்பையைத் திருத்து';

  @override
  String get segErrEnterWalletName => 'பணப்பை பெயரை உள்ளிடவும்.';

  @override
  String get segTotalIsolatedFunds => 'மொத்த தனிமைப்படுத்தப்பட்ட நிதி';

  @override
  String get segBadgeTargetMetUpper => '🎯 இலக்கு எட்டப்பட்டது';

  @override
  String get segBadgeGrowingUpper => '🌱 வளர்கிறது';

  @override
  String get segNoAllocationsYet =>
      'இதுவரை ஒதுக்கீடுகள் எதுவும் பதிவு செய்யப்படவில்லை.';

  @override
  String segSavedProgress(String saved, String target) {
    return 'சேமிப்பு: $saved / $target';
  }

  @override
  String get segTotalIsolated => 'மொத்த தனிமைப்படுத்தப்பட்டது';

  @override
  String get segClaimGoalBtn => 'இலக்கைக் கோரு!';

  @override
  String get segErrValidAmountPositive =>
      '₹0 ஐ விட அதிகமான செல்லுபடியாகும் தொகையை உள்ளிடவும்';

  @override
  String get segDeleteWalletTitle => 'இலக்கு பணப்பையை நீக்கவா?';

  @override
  String get segTargetingWalletUpper => 'இலக்கு பணப்பை';

  @override
  String get segSubtitle =>
      'குறிப்பிட்ட வணிகத் தேவைகளுக்காக நிதியைத் தனிமைப்படுத்தி பாதுகாக்க இலக்கு அடிப்படையிலான பணப்பைகளை உருவாக்கவும்.';

  @override
  String get segHintBriefRationale =>
      'இந்தப் பிரிப்பிற்கான சுருக்கமான காரணம்...';

  @override
  String get segPurposeItemNameUpper => 'நோக்கம் / பொருளின் பெயர்';

  @override
  String get segTargetAccomplishment => 'இலக்கு சாதனை';

  @override
  String get segAllocationValueUpper => 'ஒதுக்கீட்டு மதிப்பு (INR)';

  @override
  String get segSearchWalletsHint => 'நோக்க பணப்பைகளைத் தேடு';

  @override
  String get segHintPurposeItem => 'எ.கா. அலுவலக அச்சுப்பொறி, எதிர்கால சரக்கு';

  @override
  String get segTargetWalletsActiveUpper => 'செயலில் உள்ள இலக்கு பணப்பைகள்';

  @override
  String get segErrCreateWallet =>
      'பணப்பையை உருவாக்க முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get segFilterAllContainers => 'அனைத்து கொள்கலன்கள்';

  @override
  String segTargetDateLabel(String date) {
    return 'இலக்கு தேதி: $date';
  }

  @override
  String segDeleteWalletConfirm(String name) {
    return '\"$name\" ஐ நீக்கவா? இந்தச் செயலைத் திரும்பப் பெற முடியாது.';
  }

  @override
  String get segErrValidPositiveAmount =>
      'செல்லுபடியாகும் நேர்மறை தொகையை உள்ளிடவும்.';

  @override
  String get segSearchWalletsTooltip => 'பணப்பைகளைத் தேடு';

  @override
  String get segEngineBannerUpper => 'நோக்க பணப்பைகள் & இருப்புகள்';

  @override
  String get segFilterClaimed => 'கோரப்பட்டது';

  @override
  String get segChooseTargetDateTooltip => 'இலக்கு தேதியைத் தேர்ந்தெடு';

  @override
  String get segTotalIsolatedFundsUpper => 'மொத்த தனிமைப்படுத்தப்பட்ட நிதி';

  @override
  String get segSelectedWalletUpper => 'தேர்ந்தெடுக்கப்பட்ட பணப்பை';

  @override
  String get segNoWalletsMatchFilter =>
      'இந்த வடிகட்டியுடன் பொருந்தும் பணப்பைகள் எதுவும் இல்லை.';

  @override
  String get segTargetCeiling => 'இலக்கு உச்சவரம்பு';

  @override
  String get segProcessing => 'செயலாக்குகிறது...';

  @override
  String get segDescriptiveNotesUpper => 'விளக்கக் குறிப்புகள்';

  @override
  String segTargetDateDaysRemaining(String date, int days) {
    return 'இலக்கு தேதி: $date · $days நாட்கள் மீதமுள்ளன';
  }

  @override
  String get segClaimGoalFailed =>
      'இலக்கைக் கோருவதில் தோல்வி. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get segTransactionFailed =>
      'பரிவர்த்தனை தோல்வியடைந்தது. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get segFundSegregationTitle => 'நிதி பிரிப்பு';

  @override
  String get segBadgeClaimedUpper => 'கோரப்பட்டது';

  @override
  String get segWalletNameUpper => 'பணப்பை பெயர்';

  @override
  String get segWalletDetailsTooltip => 'பணப்பை விவரங்கள்';

  @override
  String get segGoalCompletionTargetUpper => 'இலக்கு நிறைவு இலக்கு';

  @override
  String get segErrChooseTargetDate => 'இலக்கு தேதியைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get segAllocationHistoryUpper => 'ஒதுக்கீட்டு வரலாறு';

  @override
  String get splitPermViewDesc => 'செலவுகள் & இருப்புகளைப் பார்க்கலாம்';

  @override
  String splitParticipantsCountUpper(int count) {
    return 'பங்கேற்பாளர்கள் ($count)';
  }

  @override
  String get splitDesignatedPermissionUpper => 'ஒதுக்கப்பட்ட அணுகல் அனுமதி';

  @override
  String get splitPairSaved => 'இணைப்பு சேமிக்கப்பட்டது.';

  @override
  String get splitCreateTicketTitle => 'பகிர்வு டிக்கெட் உருவாக்கு';

  @override
  String splitSettledAmount(String amount) {
    return 'தீர்க்கப்பட்டது: $amount';
  }

  @override
  String get splitSortRecent => 'சமீபத்திய';

  @override
  String get splitEditSplitTicket => 'பகிர்வு டிக்கெட்டைத் திருத்து';

  @override
  String get splitUnpinTicket => 'டிக்கெட் பின் நீக்கு';

  @override
  String get splitErrUpdateTicket => 'டிக்கெட்டைப் புதுப்பிக்க முடியவில்லை.';

  @override
  String splitRemovedFromTicket(String name) {
    return '$name டிக்கெட்டிலிருந்து நீக்கப்பட்டார்.';
  }

  @override
  String splitSettlementsCountUpper(int count) {
    return 'தீர்வுகள் ($count)';
  }

  @override
  String get splitSupportsFormats =>
      'PNG, JPG, WEBP, அல்லது PDF (20MB வரை) ஆதரிக்கப்படும்';

  @override
  String get splitDescriptionLabel => 'விளக்கம்';

  @override
  String get splitCustomSettlementTitle => 'தனிப்பயன் செலவு தீர்வு';

  @override
  String get splitPaymentHandlerRequired =>
      'கட்டண பொறுப்பாளர் (கூட்டு கட்டணங்களைக் கையாள்வார்) *';

  @override
  String splitJoinedTitle(String title) {
    return '\"$title\" இல் இணைந்தீர்கள்.';
  }

  @override
  String splitPendingCount(int count) {
    return 'நிலுவையில் ($count)';
  }

  @override
  String get splitWhoPaid => 'யார் செலுத்தினார்?';

  @override
  String get splitSettlementFlowUpper => 'தீர்வு ஓட்டம்';

  @override
  String splitSelectExpensePaidByUpper(String name) {
    return '$name செலுத்திய செலவைத் தேர்ந்தெடுக்கவும்';
  }

  @override
  String get splitTotalSpentUpper => 'மொத்த செலவு';

  @override
  String get splitDeleteTicket => 'டிக்கெட்டை நீக்கு';

  @override
  String splitSearchGroupsHint(int count) {
    return '$count குழுக்கள், டிக்கெட்டுகளைத் தேடு...';
  }

  @override
  String get splitHintParticipantKarthik =>
      'பங்கேற்பாளர் பெயர் (எ.கா. கார்த்திக்)';

  @override
  String get splitIndividualBalancesUpper => 'தனிநபர் இருப்புகள்';

  @override
  String get splitErrValidBnxEmail =>
      'செல்லுபடியாகும் @bnxmail.com மின்னஞ்சலை உள்ளிடவும்.';

  @override
  String get splitErrPasswordMin4 =>
      'கடவுச்சொல் குறைந்தது 4 எழுத்துகள் இருக்க வேண்டும்.';

  @override
  String get splitBackToAllTickets => 'அனைத்து டிக்கெட்டுகளுக்கும் திரும்பு';

  @override
  String get splitSortAmount => 'தொகை';

  @override
  String get splitInviteShort => '+ அழை';

  @override
  String get splitFilterSortGroups => 'குழுக்களை வடிகட்டி வரிசைப்படுத்து';

  @override
  String get splitSettlementBadge => 'தீர்வு';

  @override
  String get splitSearchTicketsHint => 'பகிர்வு டிக்கெட்டுகளைத் தேடு...';

  @override
  String get splitSubtitle =>
      'கூட்டு பில்களைப் பிரித்து, செலவுகளைக் கண்காணித்து, குழு உறுப்பினர்களுடன் இருப்புகளை எளிதாக்குங்கள்.';

  @override
  String get splitErrSelectHandler => 'கட்டண பொறுப்பாளரைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get splitLoggedExpensesUpper => 'பதிவு செய்யப்பட்ட செலவுகள்';

  @override
  String splitRecordedSettlementOf(String amount) {
    return '$amount தீர்வு பதிவு செய்யப்பட்டது.';
  }

  @override
  String get splitSharesAllocationsUpper => 'பங்கு ஒதுக்கீடுகள்';

  @override
  String get splitCreatorAdmin => 'உருவாக்குநர் & நிர்வாகி';

  @override
  String get splitHintFamilyCouple => 'எ.கா. குடும்பம், தம்பதி, அறை நண்பர்கள்';

  @override
  String get splitPairCombineNameOptional =>
      'இணைப்புப் பெயர் (விருப்பத்தேர்வு)';

  @override
  String splitTypeLabel(String type) {
    return '$type பகிர்வு';
  }

  @override
  String splitMembersCount(int count) {
    return '$count உறுப்பினர்கள்';
  }

  @override
  String get splitSortName => 'பெயர்';

  @override
  String get splitErrPasswordsMismatch => 'கடவுச்சொற்கள் பொருந்தவில்லை.';

  @override
  String splitTicketCreated(String title) {
    return 'பகிர்வு டிக்கெட் \'$title\' உருவாக்கப்பட்டது.';
  }

  @override
  String splitPinnedCount(int count) {
    return 'பின் செய்யப்பட்டது ($count)';
  }

  @override
  String splitChargedPaidLine(String charged, String paid) {
    return 'பங்கு $charged, செலுத்தியது $paid';
  }

  @override
  String get splitSavePairCombine => 'இணைப்பைச் சேமி';

  @override
  String get splitTicketTitleHint => 'டிக்கெட் தலைப்பு';

  @override
  String get splitNoActiveTicketsDesc =>
      'சக ஊழியர்களுடன் கூட்டு செலவுகளைக் கண்காணிக்க புதிய பகிர்வு டிக்கெட்டை உருவாக்கவும்.';

  @override
  String get splitFillShareAmount => 'பங்குத் தொகையை நிரப்பு';

  @override
  String get splitErrSelect2Members =>
      'இணைக்க 2 அல்லது அதற்கு மேற்பட்ட உறுப்பினர்களைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get splitSettlementRemoved => 'தீர்வு நீக்கப்பட்டது.';

  @override
  String get splitMakeAdmin => 'நிர்வாகியாக்கு';

  @override
  String get splitInviteMemberTitle => 'பகிர்வில் உறுப்பினரை அழை';

  @override
  String get splitHintRahulSharma => 'எ.கா. ராகுல் சர்மா';

  @override
  String get splitCopyStatementSummary => 'அறிக்கை சுருக்கத்தை நகலெடு';

  @override
  String get splitExpenseAdded => 'செலவு சேர்க்கப்பட்டது.';

  @override
  String get splitExpenseRemoved => 'செலவு நீக்கப்பட்டது.';

  @override
  String get splitNoExpensesRecordedYet =>
      'இதுவரை செலவுகள் எதுவும் பதிவு செய்யப்படவில்லை';

  @override
  String splitCurrencyGroupUpper(String currency) {
    return '$currency குழு';
  }

  @override
  String get splitHintMin4Chars => 'குறைந்தது 4 எழுத்துகளை உள்ளிடவும்';

  @override
  String get splitPinToTop => 'மேலே பின் செய்';

  @override
  String get splitAllAllocationsMatch =>
      'அனைத்து ஒதுக்கீடுகளும் மொத்தத்துடன் சரியாகப் பொருந்துகின்றன!';

  @override
  String get splitTicketTitleUpper => 'டிக்கெட் தலைப்பு';

  @override
  String get splitSelectAccountBody =>
      'பகிர்வு செலவுகளை ஏற்றி நிர்வகிக்க மேல் பட்டியில் செயலில் உள்ள கணக்கைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get splitNoExpensesDesc =>
      'இந்தப் பகிர்வு டிக்கெட்டில் உணவு, பயணச் செலவுகள் அல்லது குழு பில்களைப் பதிவு செய்ய \"+ செலவு சேர்\" என்பதைக் கிளிக் செய்யவும்.';

  @override
  String get splitSettle => 'தீர்வு செய்';

  @override
  String get splitErrEnterTicketTitle => 'டிக்கெட் தலைப்பை உள்ளிடவும்.';

  @override
  String get splitNormalDownload => 'சாதாரண பதிவிறக்கம்';

  @override
  String get splitMemberNameOptionalUpper =>
      'உறுப்பினர் பெயர் (விருப்பத்தேர்வு)';

  @override
  String get splitPermEditDesc => 'செலவுகளைப் பதிவு செய்து சேர்க்கலாம்';

  @override
  String get splitPreparing => 'தயாராகிறது...';

  @override
  String get splitShareWhatsApp => 'WhatsApp வழியாகப் பகிர்';

  @override
  String get splitErrFailedAddExpense => 'செலவைச் சேர்க்க முடியவில்லை.';

  @override
  String get splitHintGoaTrip => 'எ.கா. கோவா பயணம், அலுவலக மதிய உணவு';

  @override
  String get splitFailedLoadTickets =>
      'பகிர்வு டிக்கெட்டுகளை ஏற்ற முடியவில்லை.';

  @override
  String get splitPairCombineMembersTitle => 'உறுப்பினர்களை இணை / ஒன்று சேர்';

  @override
  String splitCappedAtDebt(String debt) {
    return 'கடனாளியின் நிகர நிலுவைக் கடனில் ($debt) வரையறுக்கப்பட்டுள்ளது';
  }

  @override
  String get splitMemberPermsUpdated =>
      'உறுப்பினர் அனுமதிகள் புதுப்பிக்கப்பட்டன.';

  @override
  String get splitFilterSortTooltip => 'வடிகட்டி வரிசைப்படுத்து';

  @override
  String get splitEditExpenseTitle => 'செலவைத் திருத்து';

  @override
  String get splitHintDinnerUber => 'எ.கா. இரவு உணவு, ஊபர், விமான டிக்கெட்';

  @override
  String get splitNoSettlementsYet =>
      'இதுவரை தீர்வுகள் எதுவும் பதிவு செய்யப்படவில்லை';

  @override
  String get splitAcceptAndJoin => 'ஏற்று இணை';

  @override
  String get splitExpenseUpdated => 'செலவு புதுப்பிக்கப்பட்டது.';

  @override
  String splitActiveParenCount(int count) {
    return 'செயலில் ($count)';
  }

  @override
  String get splitNoActiveTickets => 'செயலில் உள்ள பகிர்வு டிக்கெட்டுகள் இல்லை';

  @override
  String get splitErrEnterValidAmount => 'செல்லுபடியாகும் தொகையை உள்ளிடவும்.';

  @override
  String get splitNewTicket => 'புதிய பகிர்வு டிக்கெட்';

  @override
  String get splitShareAllocationsUpper => 'பங்கு ஒதுக்கீடுகள்';

  @override
  String get splitJoined => 'இணைந்தார்';

  @override
  String get splitPasswordProtectedSub =>
      'உங்கள் உலாவியில் உள்ளூரில் குறியாக்கம் செய்யவும். திறக்க இந்தக் கடவுச்சொல் தேவை.';

  @override
  String get splitSortedByPrefix => 'வரிசை: ';

  @override
  String get splitTitle => 'பகிர்வு & வசூல்';

  @override
  String splitInvitationResentTo(String email) {
    return '$email க்கு அழைப்பு மீண்டும் அனுப்பப்பட்டது.';
  }

  @override
  String get splitPairCombineDesc =>
      'ஒருவர் 2+ உறுப்பினர்களுக்கான கட்டணங்களைக் கையாள்வார்; இறுதிப் பகிர்வு அவர்களிடையே சமமாகப் பிரிக்கப்படும்.';

  @override
  String get splitTicketDeleted => 'டிக்கெட் நீக்கப்பட்டது.';

  @override
  String get splitTicketUpdated => 'டிக்கெட் புதுப்பிக்கப்பட்டது.';

  @override
  String splitPaidBy(String name) {
    return 'செலுத்தியவர்: $name';
  }

  @override
  String get splitFilterExpensesHint => 'செலவுகளை வடிகட்டு...';

  @override
  String get splitViewOnly => 'பார்க்க மட்டும்';

  @override
  String get splitSendInvitation => 'அழைப்பை அனுப்பு';

  @override
  String splitErrExceedsDebt(String debt) {
    return 'தொகை நிலுவைக் கடனை ($debt) விட அதிகமாக இருக்கக்கூடாது.';
  }

  @override
  String get splitMemberShareUpper => 'உறுப்பினர் பங்கு';

  @override
  String get splitErrUpdateExpense => 'செலவைப் புதுப்பிக்க முடியவில்லை.';

  @override
  String splitAcceptedInviteFor(String name) {
    return '$name க்கான அழைப்பு ஏற்கப்பட்டது.';
  }

  @override
  String get splitErrRecordSettlement =>
      'தீர்வைப் பதிவு செய்ய முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';

  @override
  String splitDeclinedCount(int count) {
    return 'நிராகரிக்கப்பட்டது ($count)';
  }

  @override
  String get splitRecordExpenseTitle => 'செலவைப் பதிவு செய்';

  @override
  String get splitEquallyBtn => 'சமமாகப் பிரி';

  @override
  String get splitAcceptOnBehalf => 'சார்பாக ஏற்றுக்கொள்';

  @override
  String get splitAddExpenseBtn => 'செலவு சேர்';

  @override
  String get splitNormalDownloadSub => 'அசல் ஆவணத்தைப் பதிவிறக்கவும்.';

  @override
  String get splitStrictlyBnxmail => '@bnxmail.com மட்டுமே';

  @override
  String get splitHintParticipantJohn => 'பங்கேற்பாளர் பெயர் (எ.கா. அருண்)';

  @override
  String get splitErrSelectWhoPaid =>
      'யார் செலுத்தினார் என்பதைத் தேர்ந்தெடுக்கவும்.';

  @override
  String splitDeclinedTitle(String title) {
    return '\"$title\" நிராகரிக்கப்பட்டது.';
  }

  @override
  String get splitRecordSettlement => 'தீர்வைப் பதிவு செய்';

  @override
  String get splitMemberEmailUpper =>
      'உறுப்பினர் மின்னஞ்சல் (@BNXMAIL.COM கட்டாயம்)';

  @override
  String get splitErrValidAmountGtZero =>
      '₹0 ஐ விட அதிகமான செல்லுபடியாகும் தொகையை உள்ளிடவும்.';

  @override
  String get splitCustomizeSharesBtn => 'பங்குகளைத் தனிப்பயனாக்கு';

  @override
  String get splitSimplifiedDebtsUpper => 'எளிமைப்படுத்தப்பட்ட கடன்கள்';

  @override
  String get splitSetPasswordUpper => 'கடவுச்சொல் அமை *';

  @override
  String get splitOnlyBnxAllowed =>
      '@bnxmail.com மின்னஞ்சல் முகவரிகள் மட்டுமே அனுமதிக்கப்படும்.';

  @override
  String splitSettledCount(int count) {
    return 'தீர்க்கப்பட்டது ($count)';
  }

  @override
  String get splitAmountInrLabel => 'தொகை (₹)';

  @override
  String get splitGroupCurrencyUpper => 'குழு நாணயம்';

  @override
  String get splitErrDownloadPdf => 'PDF பதிவிறக்க முடியவில்லை.';

  @override
  String get splitConfirmPasswordUpper => 'கடவுச்சொல்லை உறுதிப்படுத்து *';

  @override
  String get splitInviteMemberBtn => '+ உறுப்பினரை அழை';

  @override
  String get splitPairCombine => 'இணை / ஒன்று சேர்';

  @override
  String get splitResendInvite => 'மீண்டும் அழைப்பு அனுப்பு';

  @override
  String splitTotalWithDate(String amount, Object date) {
    return 'மொத்தம்: $amount • $date';
  }

  @override
  String get splitErrEnterBothNameEmail =>
      'பங்கேற்பாளர் பெயர் மற்றும் @bnxmail.com மின்னஞ்சல் இரண்டையும் உள்ளிடவும்.';

  @override
  String get splitAllSettledForExpense =>
      'இந்தச் செலவுக்கான அனைத்து இருப்புகளும் தீர்க்கப்பட்டன';

  @override
  String get splitErrSettlementPositive =>
      '₹0 ஐ விட அதிகமான செல்லுபடியாகும் தீர்வு தொகையை உள்ளிடவும்.';

  @override
  String get splitSelectMembersFirst =>
      'முதலில் உறுப்பினர்களைத் தேர்ந்தெடுக்கவும்';

  @override
  String get splitErrEnterDesc => 'விளக்கத்தை உள்ளிடவும்.';

  @override
  String splitMembersBalancesCount(int count) {
    return 'உறுப்பினர்கள் & இருப்புகள் ($count)';
  }

  @override
  String splitRequestRole(String role) {
    return 'பகிர்வு கோரிக்கை: $role';
  }

  @override
  String get splitSecureDownload => 'பாதுகாப்பான பதிவிறக்கம்';

  @override
  String get splitShareStatement => 'அறிக்கையைப் பகிர்';

  @override
  String get splitCustomSettlementSub =>
      'குறிப்பிட்ட கொள்முதலுடன் தொடர்புடைய கடனைத் தீர்க்கவும்';

  @override
  String get splitOptionalDetails => 'விருப்ப விவரங்கள்';

  @override
  String get splitMemberSingular => 'உறுப்பினர்';

  @override
  String get splitSelect2MoreMembers =>
      'இணைக்க 2 அல்லது அதற்கு மேற்பட்ட உறுப்பினர்களைத் தேர்ந்தெடுக்கவும் *';

  @override
  String splitAllBalancesSimplified(int count) {
    return '$count செலவுகளுக்கான அனைத்து இருப்புகளும் எளிமைப்படுத்தப்பட்டன';
  }

  @override
  String get splitPermAdminDesc => 'முழு நிர்வாக அணுகல் & கட்டுப்பாடுகள்';

  @override
  String get splitSplittingProtocol => 'பகிர்வு முறை';

  @override
  String splitRemainingToAllocate(String amount) {
    return 'ஒதுக்க மீதமுள்ளது: ₹$amount';
  }

  @override
  String get splitShareEmail => 'மின்னஞ்சல் வழியாகப் பகிர்';

  @override
  String get splitOwnerAdmin => 'உரிமையாளர் & நிர்வாகி';

  @override
  String get splitAddParticipantFirst =>
      'செலவைப் பதிவு செய்வதற்கு முன் இந்த டிக்கெட்டில் ஒரு பங்கேற்பாளரைச் சேர்க்கவும்.';

  @override
  String get splitErrEnterExpenseDesc => 'செலவு விளக்கத்தை உள்ளிடவும்.';

  @override
  String get splitPasswordProtectedDownload =>
      'கடவுச்சொல் பாதுகாக்கப்பட்ட பதிவிறக்கம்';

  @override
  String get splitStatus => 'நிலை';

  @override
  String get splitTotalGroupOutlayUpper => 'மொத்த குழு செலவு';

  @override
  String get splitErrCreateTicket =>
      'பகிர்வு டிக்கெட்டை உருவாக்க முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get splitLogExpense => 'செலவைப் பதிவு செய்';

  @override
  String get splitSettlementRecorded => 'தீர்வு பதிவு செய்யப்பட்டது.';

  @override
  String get splitStatementCopied =>
      'அறிக்கை சுருக்கம் கிளிப்போர்டுக்கு நகலெடுக்கப்பட்டது!';

  @override
  String get splitMoreSharingOptions => 'மேலும் பகிர்வு விருப்பங்கள்';

  @override
  String get splitParticipantAlreadyAdded =>
      'பங்கேற்பாளர் ஏற்கனவே சேர்க்கப்பட்டார்.';

  @override
  String splitGroupsCount(int count) {
    return '$count குழுக்கள்';
  }

  @override
  String get splitReset => 'மீட்டமை';

  @override
  String get splitAesNote =>
      'AES-256 மூலம் உள்ளூரில் குறியாக்கம் செய்யப்பட்டது. கடவுச்சொற்கள் எந்த சேவையகத்திற்கும் அனுப்பப்படாது.';

  @override
  String get splitCustomPay => 'தனிப்பயன் கட்டணம்';

  @override
  String get splitAdminCreatorUpper => 'நிர்வாகி / உருவாக்குநர்';

  @override
  String get splitOutstandingDebtUpper => 'நிலுவைக் கடன்';

  @override
  String get splitDownloadDocument => 'ஆவணத்தைப் பதிவிறக்கு';

  @override
  String get splitEqualSplit => 'சம பகிர்வு';

  @override
  String get splitCreateTicketBtn => 'டிக்கெட் உருவாக்கு';

  @override
  String get splitUploadReceiptPrompt =>
      'விலைப்பட்டியல் / ரசீது நகலைப் பதிவேற்ற கிளிக் செய்யவும்';

  @override
  String get splitSettlementAmountUpper => 'தீர்வுத் தொகை (₹)';

  @override
  String get splitNoExpensesFound => 'செலவுகள் எதுவும் இல்லை';

  @override
  String get splitAttachExpensesUpper => 'உங்கள் செலவு ரசீதை இணைக்கவும்';

  @override
  String get splitNoDescProvided => 'விளக்கம் எதுவும் வழங்கப்படவில்லை.';

  @override
  String get splitErrTicketTitleRequired => 'டிக்கெட் தலைப்பு தேவை.';

  @override
  String get splitMemberPlural => 'உறுப்பினர்கள்';

  @override
  String get splitYou => 'நீங்கள்';

  @override
  String splitOwes(String from, String to) {
    return '$from → $to க்கு தர வேண்டும்';
  }

  @override
  String get splitEditTicket => 'டிக்கெட்டைத் திருத்து';

  @override
  String get splitSortBy => 'வரிசைப்படுத்து';

  @override
  String get splitHintReenterPass => 'கடவுச்சொல்லை மீண்டும் உள்ளிடவும்';

  @override
  String splitAllCount(int count) {
    return 'அனைத்தும் ($count)';
  }

  @override
  String splitSessionsCount(int count) {
    return '$count அமர்வுகள்';
  }

  @override
  String get splitExpenseDescription => 'செலவு விளக்கம்';

  @override
  String get splitDescriptionUpper => 'விளக்கம்';

  @override
  String get splitEditAccess => 'திருத்தும் அணுகல்';

  @override
  String get reportTitle => 'நிதி அறிக்கைகள்';

  @override
  String get reportSubtitle =>
      'உங்கள் தனிப்பட்ட நிதி, செலவுகள், சேமிப்பு, முதலீடுகள் மற்றும் நிதி பொறுப்புகள் பற்றிய முழுமையான விவரங்கள்.';

  @override
  String get reportTotalExpenses => 'மொத்த செலவுகள்';

  @override
  String get reportNetSavings => 'நிகர சேமிப்பு';

  @override
  String get reportNetSavingsUpper => 'நிகர சேமிப்பு';

  @override
  String get reportAllReports => 'அனைத்து அறிக்கைகள்';

  @override
  String get reportCatIncomeExpenses => 'வருமானம் மற்றும் செலவுகள்';

  @override
  String get reportCatFinancialPlanning => 'நிதி திட்டமிடல்';

  @override
  String get reportCatInvestments => 'முதலீடுகள்';

  @override
  String get reportCatTaxDeductions => 'வரி & கழிவுகள்';

  @override
  String get reportCatPaymentsTransactions => 'கட்டணங்கள் & பரிவர்த்தனைகள்';

  @override
  String get reportCatPurchasesLoyalty => 'கொள்முதல் & விசுவாசப் புள்ளிகள்';

  @override
  String get reportCatRenewalsBills => 'புதுப்பித்தல்கள் & பில்கள்';

  @override
  String get reportViewReportArrow => 'அறிக்கையைப் பார்க்க →';

  @override
  String get reportIncomeStatementTitle => 'வருமான அறிக்கை';

  @override
  String get reportIncomeStatementDesc =>
      'ஆதாரம், வகை, தேதி, கட்டண முறை மற்றும் தொகையுடன் விரிவான வருமான பதிவுகள்.';

  @override
  String get reportExpenseStatementTitle => 'செலவு அறிக்கை';

  @override
  String get reportExpenseStatementDesc =>
      'ஆதாரம், வகை, தேதி, கட்டண முறை மற்றும் தொகையுடன் விரிவான செலவு பதிவுகள்.';

  @override
  String get reportIncomeVsExpenseTitle => 'வருமானம் மற்றும் செலவு';

  @override
  String get reportIncomeVsExpenseDesc =>
      'மொத்த வருமானம், மொத்த செலவுகள் மற்றும் மீதமுள்ள சேமிப்பை ஒப்பிடுக.';

  @override
  String get reportCategoryExpensesTitle => 'வகை வாரியான செலவுகள்';

  @override
  String get reportCategoryExpensesDesc =>
      'வகையின் அடிப்படையில் தொகுக்கப்பட்ட செலவுகளை பகுப்பாய்வு செய்யுங்கள்.';

  @override
  String get reportIncomeSourceTitle => 'வருமான ஆதார பகுப்பாய்வு';

  @override
  String get reportIncomeSourceDesc =>
      'பல்வேறு வருமான ஆதாரங்களில் இருந்து கிடைக்கும் வருமானத்தை பகுப்பாய்வு செய்யுங்கள்.';

  @override
  String get reportAccountBalanceTitle => 'கணக்கு இருப்பு அறிக்கை';

  @override
  String get reportAccountBalanceDesc =>
      'கணக்கு வாரியான இருப்புகள் மற்றும் மொத்த கிடைக்கும் இருப்பைக் காட்டுகிறது.';

  @override
  String get reportBudgetVsActualTitle => 'பட்ஜெட் மற்றும் உண்மைச் செலவு';

  @override
  String get reportBudgetVsActualDesc =>
      'ஒதுக்கப்பட்ட பட்ஜெட்டை உண்மையான செலவுகள் மற்றும் மீதமுள்ள பட்ஜெட்டுடன் ஒப்பிடுக.';

  @override
  String get reportSavingsReportTitle => 'சேமிப்பு அறிக்கை';

  @override
  String get reportSavingsReportDesc =>
      'வருமானம், செலவுகள், நிகர சேமிப்பு மற்றும் சேமிப்பு போக்குகளை பகுப்பாய்வு செய்யுங்கள்.';

  @override
  String get reportGoalsReportTitle => 'நிதி இலக்குகள் அறிக்கை';

  @override
  String get reportGoalsReportDesc =>
      'இலக்குத் தொகை, சேமித்த தொகை, மீதமுள்ள தொகை மற்றும் நிறைவு முன்னேற்றத்தைக் காட்டுகிறது.';

  @override
  String get reportNetWorthReportTitle => 'நிகர மதிப்பு அறிக்கை';

  @override
  String get reportNetWorthReportDesc =>
      'சொத்துக்கள், பொறுப்புகள் மற்றும் கணக்கிடப்பட்ட நிகர மதிப்பைக் காட்டுகிறது.';

  @override
  String get reportInvestmentPortfolioDesc =>
      'முதலீட்டு பங்குகள், முதலீடு செய்த தொகைகள் மற்றும் தற்போதைய மதிப்புகளைக் காட்டுகிறது.';

  @override
  String get reportInvestmentPerfTitle => 'முதலீட்டு செயல்திறன்';

  @override
  String get reportInvestmentPerfDesc =>
      'முதலீட்டு லாபம், நஷ்டம், வருமானம் மற்றும் கடந்தகால செயல்திறனைக் காட்டுகிறது.';

  @override
  String get reportTaxDeductionsTitle => 'வரி & கழிவுகள் அறிக்கை';

  @override
  String get reportTaxDeductionsDesc =>
      'மொத்த ஆண்டு வருமானம், வரி முறை, தகுதியான கழிவுகள், வரிக்குரிய வருமானம் மற்றும் மதிப்பிடப்பட்ட வரியைக் காட்டுகிறது.';

  @override
  String get reportTdsTaxTitle => 'TDS & வரி செலுத்தல் அறிக்கை';

  @override
  String get reportTdsTaxDesc =>
      'TDS, முன்பண வரி, சுய மதிப்பீட்டு வரி, செலுத்திய மொத்த வரி, நிலுவைத் தொகை மற்றும் திரும்பப் பெறக்கூடிய தொகையைக் காட்டுகிறது.';

  @override
  String get reportTransactionStatementTitle => 'பரிவர்த்தனை அறிக்கை';

  @override
  String get reportTransactionStatementDesc =>
      'விரிவான பரிவர்த்தனை பதிவுகள் மற்றும் கட்டணத் தகவல்களைக் காட்டுகிறது.';

  @override
  String get reportReceivablesTitle => 'வரவேண்டிய தொகை அறிக்கை';

  @override
  String get reportReceivablesDesc =>
      'பெற வேண்டிய தொகைகள், பெற்ற தொகைகள் மற்றும் நிலுவை இருப்புகளைக் காட்டுகிறது.';

  @override
  String get reportPayablesTitle => 'செலுத்த வேண்டிய தொகை அறிக்கை';

  @override
  String get reportPayablesDesc =>
      'செலுத்த வேண்டிய தொகைகள், செலுத்திய தொகைகள் மற்றும் நிலுவை இருப்புகளைக் காட்டுகிறது.';

  @override
  String get reportPersonalLendingTitle => 'தனிப்பட்ட கடன் அறிக்கை';

  @override
  String get reportPersonalLendingDesc =>
      'தனிப்பட்ட கடன் கொடுத்தல், வாங்குதல், திருப்பிச் செலுத்துதல் மற்றும் நிலுவை இருப்புகளைக் காட்டுகிறது.';

  @override
  String get reportSplitCollectTitle => 'பகிர்வு & வசூல் அறிக்கை';

  @override
  String get reportSplitCollectDesc =>
      'பகிரப்பட்ட செலவுகள், பங்கேற்பாளர் பங்களிப்புகள், வசூலித்த தொகைகள் மற்றும் நிலுவைத் தீர்வுகளைக் காட்டுகிறது.';

  @override
  String get reportPurchaseHistoryTitle => 'கொள்முதல் வரலாறு';

  @override
  String get reportPurchaseHistoryDesc =>
      'கொள்முதல் பதிவுகள், கடை விவரங்கள், பில் தகவல்கள் மற்றும் கொள்முதல் தொகைகளைக் காட்டுகிறது.';

  @override
  String get reportLoyaltyPointsTitle => 'விசுவாசப் புள்ளிகள் அறிக்கை';

  @override
  String get reportLoyaltyPointsDesc =>
      'சம்பாதித்த, பயன்படுத்திய மற்றும் கிடைக்கும் விசுவாசப் புள்ளிகளைக் காட்டுகிறது.';

  @override
  String get reportRenewalStatusTitle => 'புதுப்பித்தல் நிலை அறிக்கை';

  @override
  String get reportRenewalStatusDesc =>
      'செயலில் உள்ள, விரைவில் காலாவதியாகும் மற்றும் காலாவதியான புதுப்பித்தல் பதிவுகளைக் காட்டுகிறது.';

  @override
  String get reportUpcomingRenewalTitle =>
      'வரவிருக்கும் புதுப்பித்தல் செலவுகள்';

  @override
  String get reportUpcomingRenewalDesc =>
      'வரவிருக்கும் புதுப்பித்தல்கள், புதுப்பித்தல் தேதிகள் மற்றும் எதிர்பார்க்கப்படும் செலவுகளைக் காட்டுகிறது.';

  @override
  String get reportBillsScheduledTitle => 'பில்கள் & திட்டமிடப்பட்ட கட்டணங்கள்';

  @override
  String get reportBillsScheduledDesc =>
      'வரவிருக்கும் பில்கள், திட்டமிடப்பட்ட கட்டணங்கள், முடிந்த கட்டணங்கள் மற்றும் தாமதமான தொகைகளைக் காட்டுகிறது.';

  @override
  String get reportFinanceAnalytics => 'நிதி பகுப்பாய்வு';

  @override
  String get reportIncomeVsExpenseComp => 'வருமானம் மற்றும் செலவு ஒப்பீடு';

  @override
  String get reportIncomeAndExpensesOpt => 'வருமானம் மற்றும் செலவுகள்';

  @override
  String get reportIncomeOnlyOpt => 'வருமானம் மட்டும்';

  @override
  String get reportExpensesOnlyOpt => 'செலவுகள் மட்டும்';

  @override
  String get reportInteractiveAnalytics => 'ஊடாடும் பகுப்பாய்வு';

  @override
  String get reportCategoryBreakdown => 'வகை வாரியான பிரிவு';

  @override
  String get reportMonthlySavingsGrowth => 'மாதாந்திர சேமிப்பு வளர்ச்சி';

  @override
  String get reportNoExpenseCats =>
      'இதுவரை செலவு வகைகள் எதுவும் பதிவு செய்யப்படவில்லை.';

  @override
  String get reportNoCatEntriesYear =>
      'தேர்ந்தெடுக்கப்பட்ட ஆண்டிற்கு வகைப் பதிவுகள் எதுவும் இல்லை.';

  @override
  String get reportNoMonthlyRecordsYear =>
      'தேர்ந்தெடுக்கப்பட்ட ஆண்டிற்கு மாதாந்திர வரவு அல்லது செலவு பதிவுகள் இல்லை.';

  @override
  String get reportReportsEngine => 'அறிக்கை இயந்திரம்';

  @override
  String get reportMonthlyReport => 'மாதாந்திர அறிக்கை';

  @override
  String get reportQuarterlyReport => 'காலாண்டு அறிக்கை';

  @override
  String get reportAnnualReport => 'ஆண்டு அறிக்கை';

  @override
  String get reportMonthlyStmtSummary => 'மாதாந்திர அறிக்கை சுருக்கம்';

  @override
  String get reportQuarterlyStmtSummary => 'காலாண்டு அறிக்கை சுருக்கம்';

  @override
  String get reportAnnualStmtSummary => 'ஆண்டு அறிக்கை சுருக்கம்';

  @override
  String get reportGeneratedDynamic => 'CLIKS Books மூலம் உருவாக்கப்பட்டது';

  @override
  String get reportIncomeSummaryUpper => 'வருமானச் சுருக்கம்';

  @override
  String get reportExpenseSummaryUpper => 'செலவுச் சுருக்கம்';

  @override
  String get reportSavingsSummaryUpper => 'சேமிப்புச் சுருக்கம்';

  @override
  String get reportBudgetSummaryUpper => 'பட்ஜெட் சுருக்கம்';

  @override
  String get reportNoTxnHistory =>
      'தேர்ந்தெடுக்கப்பட்ட காலத்திற்கான பரிவர்த்தனை வரலாறு இல்லை.';

  @override
  String get reportExportCsv => 'CSV ஏற்றுமதி';

  @override
  String get reportExportExcel => 'Excel ஏற்றுமதி';

  @override
  String get reportExportPdf => 'PDF ஏற்றுமதி';

  @override
  String get reportExportPdfPrint => 'PDF ஏற்றுமதி / அச்சிடு';

  @override
  String get reportPrint => 'அச்சிடு';

  @override
  String get reportLocalPreviewNote =>
      'CLIKS Books பதிவுகளிலிருந்து உள்ளூரில் உருவாக்கப்பட்டது (முன்னோட்டம் மட்டுமே).';

  @override
  String get reportCopySummary => 'சுருக்கத்தை நகலெடு';

  @override
  String reportSummaryCopied(String mode) {
    return '$mode சுருக்கம் கிளிப்போர்டுக்கு நகலெடுக்கப்பட்டது.';
  }

  @override
  String reportExportedFeedback(String format, String title) {
    return '$title ஏற்றுமதி செய்யப்பட்டது ($format).';
  }

  @override
  String reportStmtCsvExported(String period) {
    return '$period CSV ஏற்றுமதி செய்யப்பட்டது.';
  }

  @override
  String reportStmtExcelExported(String period) {
    return '$period Excel ஏற்றுமதி செய்யப்பட்டது.';
  }

  @override
  String reportMonthlyStatementTitle(String period) {
    return 'மாதாந்திர அறிக்கை ($period)';
  }

  @override
  String reportMonthlyStatementDesc(String period) {
    return '$period க்கான மாதாந்திர நிதி அறிக்கை.';
  }

  @override
  String get reportCsvBooksStatement => 'CLIKS Books அறிக்கை';

  @override
  String get reportCsvIncomeSummary => 'வருமானச் சுருக்கம்';

  @override
  String get reportCsvExpenseSummary => 'செலவுச் சுருக்கம்';

  @override
  String get reportCsvSavingsSummary => 'சேமிப்புச் சுருக்கம்';

  @override
  String get reportCsvBudgetSummary => 'பட்ஜெட் சுருக்கம்';

  @override
  String get reportCsvColTitle => 'தலைப்பு';

  @override
  String get reportCsvColPaymentMode => 'கட்டண முறை';

  @override
  String get reportCsvColAmountInr => 'தொகை (INR)';

  @override
  String get reportCardStock => 'சரக்கு';

  @override
  String get reportCardTotalItems => 'மொத்த பொருட்கள்';

  @override
  String get reportCardTotalValue => 'மொத்த மதிப்பு';

  @override
  String get reportCardLowStock => 'குறைந்த சரக்கு';

  @override
  String reportCardLowStockItems(int count) {
    return '$count பொருட்கள்';
  }

  @override
  String get reportCardPeople => 'நபர்கள்';

  @override
  String get reportCardTotalContacts => 'மொத்த தொடர்புகள்';

  @override
  String get reportCardToReceive => 'பெற வேண்டியவை';

  @override
  String get reportCardToPay => 'செலுத்த வேண்டியவை';

  @override
  String get reportCardFinance => 'நிதி';

  @override
  String get reportCardTracking => 'கண்காணிப்பு';

  @override
  String get reportCardActive => 'செயலில்';

  @override
  String get reportCardUpdates => 'புதுப்பிப்புகள்';

  @override
  String get reportCardRealtime => 'நிகழ்நேரம்';

  @override
  String get reportCardFinancialContacts => 'நிதி தொடர்புகள்';

  @override
  String get reportCardBankers => 'வங்கியாளர்கள்';

  @override
  String get reportCardAdvisors => 'ஆலோசகர்கள்';

  @override
  String get reportCardAuditors => 'தணிக்கையாளர்கள்';

  @override
  String get reportViewDetails => 'விவரங்களைக் காண்க';

  @override
  String get reportPdfFinancialOverview => 'நிதி கண்ணோட்டம்';

  @override
  String get reportPdfMetric => 'அளவீடு';

  @override
  String get reportPdfValue => 'மதிப்பு';

  @override
  String get reportPdfIncomeEntries => 'வருமான பதிவுகள்';

  @override
  String get reportPdfExpenseEntries => 'செலவு பதிவுகள்';

  @override
  String get reportPdfRecentIncome => 'சமீபத்திய வருமான பதிவுகள்';

  @override
  String get reportPdfRecentExpense => 'சமீபத்திய செலவு பதிவுகள்';

  @override
  String get reportPdfSource => 'ஆதாரம்';

  @override
  String get reportPdfCategory => 'வகை';

  @override
  String get reportPdfMode => 'முறை';

  @override
  String get reportPdfDescription => 'விளக்கம்';

  @override
  String get reportAllCategories => 'அனைத்து வகைகள்';

  @override
  String get reportAllSources => 'அனைத்து ஆதாரங்கள்';

  @override
  String get reportAllStatuses => 'அனைத்து நிலைகள்';

  @override
  String get reportAllRecords => 'அனைத்து பதிவுகள்';

  @override
  String get reportStatusUpcoming => 'வரவிருக்கும்';

  @override
  String get reportStatusCompleted => 'முடிந்தது';

  @override
  String get reportStatusOverdue => 'காலாவதியானது';

  @override
  String get reportStatusExpiringSoon => 'விரைவில் காலாவதியாகும்';

  @override
  String get reportStatusExpired => 'காலாவதியானது';

  @override
  String get reportAllDates => 'அனைத்து தேதிகள்';

  @override
  String get reportStart => 'தொடக்கம்';

  @override
  String get reportEnd => 'முடிவு';

  @override
  String get reportAllFinancialYears => 'அனைத்து நிதியாண்டுகள்';

  @override
  String get reportAllRegimes => 'அனைத்து வரி முறைகள்';

  @override
  String get reportNewRegime => 'புதிய வரி முறை';

  @override
  String get reportOldRegime => 'பழைய வரி முறை';

  @override
  String get reportDatePlaceholder => 'நாள்-மாதம்-ஆண்டு';

  @override
  String get reportPeriod => 'காலம்';

  @override
  String get reportTo => 'முதல்';

  @override
  String get reportVisualizationView => 'காட்சிப்படுத்தல் பார்வை';

  @override
  String get reportTabularView => 'அட்டவணை பார்வை';

  @override
  String get reportIntegratedGraphView => 'ஒருங்கிணைந்த வரைபட பார்வை';

  @override
  String get reportDualSplitView => 'இரட்டைப் பிரிவு பார்வை';

  @override
  String get reportTotalRecordsColon => 'மொத்த பதிவுகள்:';

  @override
  String get reportTotalIncomeColon => 'மொத்த வருமானம்:';

  @override
  String get reportTotalExpensesColon => 'மொத்த செலவுகள்:';

  @override
  String get reportCategoriesColon => 'வகைகள்:';

  @override
  String get reportSourcesColon => 'ஆதாரங்கள்:';

  @override
  String get reportTotalAccountsColon => 'மொத்த கணக்குகள்:';

  @override
  String get reportTotalAvailBalColon => 'மொத்த கிடைக்கும் இருப்பு:';

  @override
  String get reportTotalProfitLossColon => 'மொத்த லாபம் / நஷ்டம்:';

  @override
  String get reportOverallReturnColon => 'மொத்த வருவாய்:';

  @override
  String get reportTaxYearsColon => 'வரி ஆண்டுகள்:';

  @override
  String get reportTotalEstTaxColon => 'மொத்த மதிப்பிடப்பட்ட வரி:';

  @override
  String get reportActiveColon => 'செயலில்:';

  @override
  String get reportExpiringSoonColon => 'விரைவில் காலாவதி:';

  @override
  String get reportExpiredColon => 'காலாவதியானது:';

  @override
  String get reportUpcomingRenewalsColon => 'வரவிருக்கும் புதுப்பித்தல்கள்:';

  @override
  String get reportExpectedRenewalCostColon =>
      'எதிர்பார்க்கப்படும் புதுப்பித்தல் செலவு:';

  @override
  String get reportUpcomingColon => 'வரவிருக்கும்:';

  @override
  String get reportCompletedColon => 'முடிந்தது:';

  @override
  String get reportOverdueColon => 'தாமதமானது:';

  @override
  String get reportTotalTxnsColon => 'மொத்த பரிவர்த்தனைகள்:';

  @override
  String get reportTotalVolumeColon => 'மொத்த அளவு:';

  @override
  String get reportTotalOutstandingColon => 'மொத்த நிலுவை:';

  @override
  String get reportTotalObligationsColon => 'மொத்த பொறுப்புகள்:';

  @override
  String get reportTotalOutPayablesColon => 'மொத்த நிலுவை செலுத்தல்கள்:';

  @override
  String get reportTotalLentColon => 'மொத்த கடன் கொடுத்தது:';

  @override
  String get reportTotalBorrowedColon => 'மொத்த கடன் வாங்கியது:';

  @override
  String get reportNetPositionColon => 'நிகர நிலை:';

  @override
  String get reportTotalSharedColon => 'மொத்த பகிர்வு:';

  @override
  String get reportPendingSettlementsColon => 'நிலுவையில் உள்ள தீர்வுகள்:';

  @override
  String get reportNetSavingsColon => 'நிகர சேமிப்பு:';

  @override
  String reportPeriodLabel(String period) {
    return 'காலம்: $period';
  }

  @override
  String get reportChartBar => 'பட்டை';

  @override
  String get reportChartLine => 'கோடு';

  @override
  String get reportChartPie => 'வட்டம்';

  @override
  String get reportAxisBalance => 'இருப்பு';

  @override
  String get reportAxisInvested => 'முதலீடு';

  @override
  String get reportAxisTaxableIncome => 'வரிக்குரிய வருமானம்';

  @override
  String get reportAxisExpectedCost => 'எதிர்பார்க்கப்படும் செலவு';

  @override
  String get reportAxisRenewals => 'புதுப்பித்தல்கள்';

  @override
  String get reportAxisVolume => 'அளவு';

  @override
  String get reportAxisOutstanding => 'நிலுவை';

  @override
  String get reportAxisCollected => 'வசூலிக்கப்பட்டது';

  @override
  String get reportAxisCurrentValue => 'தற்போதைய மதிப்பு';

  @override
  String get reportAxisEstimatedTax => 'மதிப்பிடப்பட்ட வரி';

  @override
  String get reportAxisPending => 'நிலுவையில்';

  @override
  String get reportAxisAccountName => 'கணக்குப் பெயர்';

  @override
  String get reportAxisHolding => 'பங்கு';

  @override
  String get reportAxisRenewal => 'புதுப்பித்தல்';

  @override
  String get reportAxisPerson => 'நபர்';

  @override
  String get reportAxisLender => 'கடன் வழங்குபவர் / எதிர்தரப்பு';

  @override
  String get reportAxisDirection => 'திசை';

  @override
  String get reportAxisSplit => 'பகிர்வு';

  @override
  String get reportAxisFinancialYear => 'நிதியாண்டு';

  @override
  String get reportAxisStatus => 'நிலை';

  @override
  String get reportNoData => 'தகவல் இல்லை';

  @override
  String get reportNoRecordsPeriod =>
      'தேர்ந்தெடுக்கப்பட்ட காலத்திற்கு பதிவுகள் இல்லை.';

  @override
  String get reportNoExpenseRecords => 'செலவுப் பதிவுகள் எதுவும் இல்லை.';

  @override
  String get reportAboutChart => 'இந்த வரைபடம் பற்றி';

  @override
  String get reportChartDescCategoryExp =>
      'ஒவ்வொரு செலவு வகையிலும் மொத்த செலவைக் காண்க. வட்ட வரைபடப் பிரிவுகள் ஒவ்வொரு வகையின் பங்கைக் காட்டுகின்றன.';

  @override
  String get reportChartDescIncomeSrc =>
      'ஒவ்வொரு ஆதாரத்தில் இருந்தும் வரும் வருமானத்தை ஒப்பிட்டு மொத்தத்தில் அதன் பங்கைக் காண்க.';

  @override
  String get reportChartDescAccountBal =>
      'தேர்ந்தெடுக்கப்பட்ட கணக்குகளில் கிடைக்கும் இருப்புகளை ஒப்பிடுக.';

  @override
  String get reportChartDescInvestment =>
      'ஒவ்வொரு முதலீட்டின் முதலீடு செய்த தொகையையும் தற்போதைய மதிப்பையும் ஒப்பிடுக.';

  @override
  String get reportChartDescTax =>
      'நிதியாண்டு மற்றும் தேர்ந்தெடுக்கப்பட்ட வரி முறையின்படி வரிக்குரிய வருமானத்தையும் மதிப்பிடப்பட்ட வரியையும் ஒப்பிடுக.';

  @override
  String get reportChartDescRenewalStatus =>
      'செயலில் உள்ள, விரைவில் காலாவதியாகும் மற்றும் காலாவதியான நிலை வாரியாக புதுப்பித்தல்களை எண்ணுங்கள்.';

  @override
  String get reportChartDescUpcomingRenewal =>
      'தேர்ந்தெடுக்கப்பட்ட காலத்தில் வரவிருக்கும் புதுப்பித்தல்களின் எதிர்பார்க்கப்படும் செலவுகளை ஒப்பிடுக.';

  @override
  String get reportChartDescBills =>
      'தேர்ந்தெடுக்கப்பட்ட தேதிகளுக்கான திட்டமிடப்பட்ட கட்டணத் தொகைகளை நிலை வாரியாக ஒப்பிடுக.';

  @override
  String get reportChartDescTxn =>
      'தேர்ந்தெடுக்கப்பட்ட வகைகள் மற்றும் தேதி வரம்பிற்கான மாதாந்திர பரிவர்த்தனை அளவை மதிப்பாய்வு செய்யுங்கள்.';

  @override
  String get reportChartDescReceivables =>
      'தொடர்பு வாரியாக உங்களுக்கு வரவேண்டிய நிலுவை இருப்புகளை ஒப்பிடுக.';

  @override
  String get reportChartDescPayables =>
      'கடன் வழங்குபவர்கள் மற்றும் பிற தரப்பினருக்கு நீங்கள் செலுத்த வேண்டிய நிலுவைகளை ஒப்பிடுக.';

  @override
  String get reportChartDescLending =>
      'தேர்ந்தெடுக்கப்பட்ட காலம் மற்றும் நிலைக்கான கொடுத்த மற்றும் வாங்கிய மொத்த கடன் தொகைகளை ஒப்பிடுக.';

  @override
  String get reportChartDescSplit =>
      'ஒவ்வொரு பகிர்விலும் வசூலிக்கப்பட்ட தொகையையும் நிலுவையில் உள்ள இருப்பையும் ஒப்பிடுக.';

  @override
  String get reportChartDescExpenseStmt =>
      'மாதாந்திர மொத்தங்கள் தேர்ந்தெடுக்கப்பட்ட வகைகள் மற்றும் தேதி வரம்பில் உள்ள செலவைக் காட்டுகின்றன.';

  @override
  String get reportChartDescIncomeVsExp =>
      'ஒவ்வொரு மாதத்திற்கும் வருமானத்தையும் செலவுகளையும் அருகருகே ஒப்பிடுக.';

  @override
  String get reportChartDescIncomeStmt =>
      'மாதாந்திர மொத்தங்கள் தேர்ந்தெடுக்கப்பட்ட ஆதாரங்கள் மற்றும் தேதி வரம்பில் உள்ள வருமானத்தைக் காட்டுகின்றன.';

  @override
  String get reportSegments => 'பிரிவுகள்';

  @override
  String reportNotRepresented(String amount) {
    return 'காட்டப்படாதவை (₹$amount)';
  }

  @override
  String get reportColEntries => 'பதிவுகள்';

  @override
  String get reportColShare => 'பங்கு';

  @override
  String get reportColTotalSpent => 'மொத்த செலவு';

  @override
  String get reportColIncomeSource => 'வருமான ஆதாரம்';

  @override
  String get reportColTotalIncome => 'மொத்த வருமானம்';

  @override
  String get reportColAccountName => 'கணக்குப் பெயர்';

  @override
  String get reportColAccountType => 'கணக்கு வகை';

  @override
  String get reportColBalance => 'இருப்பு';

  @override
  String get reportColHolding => 'பங்கு';

  @override
  String get reportColInvested => 'முதலீடு';

  @override
  String get reportColCurrentValue => 'தற்போதைய மதிப்பு';

  @override
  String get reportColProfitLoss => 'லாபம் / நஷ்டம்';

  @override
  String get reportColReturnPct => 'வருவாய் %';

  @override
  String get reportColFinancialYear => 'நிதியாண்டு';

  @override
  String get reportColRegime => 'வரி முறை';

  @override
  String get reportColGrossIncome => 'மொத்த வருமானம்';

  @override
  String get reportColEligibleDeductions => 'தகுதியான கழிவுகள்';

  @override
  String get reportColTaxableIncome => 'வரிக்குரிய வருமானம்';

  @override
  String get reportColRenewalName => 'புதுப்பித்தல் பெயர்';

  @override
  String get reportColExpiryDate => 'காலாவதி தேதி';

  @override
  String get reportColStatus => 'நிலை';

  @override
  String get reportColRenewal => 'புதுப்பித்தல்';

  @override
  String get reportColRenewalDate => 'புதுப்பித்தல் தேதி';

  @override
  String get reportColBillingCycle => 'பில் சுழற்சி';

  @override
  String get reportColExpectedCost => 'எதிர்பார்க்கப்படும் செலவு';

  @override
  String get reportColBillPayment => 'பில் / கட்டணம்';

  @override
  String get reportColDueDate => 'கெடு தேதி';

  @override
  String get reportColDescription => 'விளக்கம்';

  @override
  String get reportColType => 'வகை';

  @override
  String get reportColPerson => 'நபர்';

  @override
  String get reportColToReceive => 'பெற வேண்டியவை';

  @override
  String get reportColReceived => 'பெற்றது';

  @override
  String get reportColOutstanding => 'நிலுவை';

  @override
  String get reportColLenderCounterparty => 'கடன் வழங்குபவர் / எதிர்தரப்பு';

  @override
  String get reportColTotalPayable => 'மொத்த செலுத்த வேண்டியது';

  @override
  String get reportColPaid => 'செலுத்தியது';

  @override
  String get reportColDirection => 'திசை';

  @override
  String get reportColGroupExpense => 'குழு / செலவு';

  @override
  String get reportColTotalShared => 'மொத்த பகிர்வு';

  @override
  String get reportColCollected => 'வசூலித்தது';

  @override
  String get reportColPending => 'நிலுவையில்';

  @override
  String get reportColPeriod => 'காலம்';

  @override
  String get reportColIncome => 'வருமானம்';

  @override
  String get reportColExpenses => 'செலவுகள்';

  @override
  String get reportColRemainingSavings => 'மீதமுள்ள சேமிப்பு';

  @override
  String get reportColDescPayee => 'விளக்கம் / பெறுநர்';

  @override
  String get reportColPaymentMethod => 'கட்டண முறை';

  @override
  String get reportColSource => 'ஆதாரம்';

  @override
  String get falcTitle => 'Falc';

  @override
  String get falcSubtitle =>
      'உங்கள் தனிப்பட்ட நிதியை கணக்கிடுங்கள், ஒப்பிடுங்கள் மற்றும் திட்டமிடுங்கள்.';

  @override
  String get falcSearchHint => 'கணக்கீட்டாளர்களைத் தேடுங்கள்...';

  @override
  String get falcFilterByCategory => 'வகையின் அடிப்படையில் வடிகட்டவும்';

  @override
  String get falcAllCalculators => 'அனைத்து கணக்கீட்டாளர்கள்';

  @override
  String get falcNoCalculatorsFound => 'கணக்கீட்டாளர்கள் எதுவும் கிடைக்கவில்லை';

  @override
  String get falcCalculate => 'கணக்கிடு';

  @override
  String get falcCatLoanDebt => 'கடன் & கடன் பொறுப்பு';

  @override
  String get falcCatSavingsInvestment => 'சேமிப்பு & முதலீடு';

  @override
  String get falcCatTaxSalary => 'வரி & சம்பளம்';

  @override
  String get falcCatFinancialPlanning => 'நிதி திட்டமிடல்';

  @override
  String get falcCatDailyFinance => 'தினசரி நிதி';

  @override
  String get falcHintAmount => 'தொகையை உள்ளிடவும்';

  @override
  String get falcHintRate => 'சதவீதத்தை உள்ளிடவும்';

  @override
  String get falcHintCount => 'முழு எண்ணை உள்ளிடவும்';

  @override
  String get falcHintValue => 'மதிப்பை உள்ளிடவும்';

  @override
  String get falcHintYears => 'ஆண்டுகளை உள்ளிடவும்';

  @override
  String get falcHintMonths => 'மாதங்களை உள்ளிடவும்';

  @override
  String get falcHintSelectOption => 'ஒரு விருப்பத்தைத் தேர்ந்தெடுக்கவும்';

  @override
  String get falcDefaultAssumptions =>
      'மாதிரி மதிப்பீடு மட்டுமே. உண்மையான விதிமுறைகள் மாறுபடலாம்.';

  @override
  String get falcErrRequired => 'இந்தப் புலம் தேவை.';

  @override
  String get falcErrValidNumber => 'சரியான எண்ணை உள்ளிடவும்.';

  @override
  String get falcErrWholeNumber => 'முழு எண்ணை உள்ளிடவும்.';

  @override
  String get falcErrValidOption => 'சரியான விருப்பத்தைத் தேர்ந்தெடுக்கவும்.';

  @override
  String falcErrRange(String min, String max) {
    return '$min முதல் $max வரை மதிப்பை உள்ளிடவும்.';
  }

  @override
  String get falcErrExceedsLimits =>
      'இந்தக் கணக்கீடு ஆதரிக்கப்படும் வரம்பை மீறுகிறது. உள்ளீட்டு மதிப்புகளைக் குறைக்கவும்.';

  @override
  String get falcErrOutsideRange =>
      'கணக்கீட்டு மதிப்பு ஆதரிக்கப்படும் வரம்பிற்கு வெளியே உள்ளது.';

  @override
  String get falcErrInvalidNumberFormat =>
      'கணக்கீட்டில் தவறான எண் வடிவம் உள்ளது.';

  @override
  String get falcErrCalcFailed =>
      'கணக்கீடு தோல்வியடைந்தது. மதிப்புகளைச் சரிபார்த்து மீண்டும் முயற்சிக்கவும்.';

  @override
  String get falcCalcNotAvailable => 'இந்தக் கணக்கீட்டாளர் கிடைக்கவில்லை.';

  @override
  String get falcExportError =>
      'அறிக்கையை ஏற்றுமதி செய்யவோ அச்சிடவோ முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get falcFinancialBaseline => 'நிதி அடிப்படை';

  @override
  String get falcRunSimulation => 'உருவகப்படுத்துதலை இயக்கு';

  @override
  String get falcVisualBreakdown => 'காட்சிப் பகுப்பாய்வு';

  @override
  String get falcNoResultsToChart => 'வரைபடமாக்க முடிவுகள் இன்னும் இல்லை.';

  @override
  String get falcCsvExportCompleted => 'CSV ஏற்றுமதி முடிந்தது.';

  @override
  String get falcPdfProtectedExportCompleted =>
      'கடவுச்சொல்-பாதுகாக்கப்பட்ட PDF ஏற்றுமதி முடிந்தது.';

  @override
  String get falcPdfExportCompleted => 'PDF ஏற்றுமதி முடிந்தது.';

  @override
  String get falcPdfExportCancelled => 'PDF ஏற்றுமதி ரத்து செய்யப்பட்டது.';

  @override
  String get falcPrintAccepted => 'அச்சு கோரிக்கை ஏற்கப்பட்டது.';

  @override
  String get falcPrintCancelled => 'அச்சிடுதல் ரத்து செய்யப்பட்டது.';

  @override
  String get falcChartCashVsEmi => 'ரொக்கம் vs EMI மொத்த செலவு';

  @override
  String get falcChartCashBalance =>
      'கொள்முதலுக்கு முன் மற்றும் உடனடி பின் ரொக்க இருப்பு';

  @override
  String get falcChartProjected30Day => 'திட்டமிட்ட 30-நாள் பணப்புழக்கம்';

  @override
  String get falcCashPurchase => 'ரொக்க கொள்முதல்';

  @override
  String get falcEmiPurchase => 'EMI கொள்முதல்';

  @override
  String get falcBeforePurchase => 'கொள்முதலுக்கு முன்';

  @override
  String get falcImmediatelyAfter => 'உடனடியாகப் பிறகு';

  @override
  String get falcCashScenario => 'ரொக்க நிலை';

  @override
  String get falcEmiScenario => 'EMI நிலை';

  @override
  String get falcPrincipal => 'அசல்';

  @override
  String get falcInterest => 'வட்டி';

  @override
  String get falcDeposited => 'டெபாசிட் செய்தது';

  @override
  String get falcOriginalInterest => 'அசல் வட்டி';

  @override
  String get falcWithPrepayment => 'முன்கூட்டிய செலுத்தலுடன்';

  @override
  String get falcLoanATotal => 'கடன் A மொத்தம்';

  @override
  String get falcLoanBTotal => 'கடன் B மொத்தம்';

  @override
  String get falcEstReturns => 'மதிப்பீட்டு வருமானம்';

  @override
  String get falcNeeds => 'தேவைகள்';

  @override
  String get falcWants => 'விருப்பங்கள்';

  @override
  String get falcSavings => 'சேமிப்பு';

  @override
  String get falcInterestRatePa => 'வட்டி விகிதம் (ஆண்டு)';

  @override
  String get falcInterestShare => 'வட்டிப் பங்கு';

  @override
  String get falcParticularsUpper => 'விவரங்கள்';

  @override
  String get falcCashPurchaseUpper => 'ரொக்க கொள்முதல்';

  @override
  String get falcEmiPurchaseUpper => 'EMI கொள்முதல்';

  @override
  String get falcDifferenceUpper => 'வேறுபாடு';

  @override
  String get falcRunSimPrompt =>
      'கொள்முதல் செலவுகள் மற்றும் பணப்புழக்கத்தை ஒப்பிட உருவகப்படுத்துதலை இயக்கவும்.';

  @override
  String get falcImmediatePayment => 'உடனடி கட்டணம்';

  @override
  String get falcProjectedBalance30 => 'திட்டமிட்ட இருப்பு (30 நாட்கள்)';

  @override
  String get falcRemainingAfterReserve =>
      'மீதமுள்ள இருப்பு (கையிருப்புக்குப் பிறகு)';

  @override
  String get falcYearUpper => 'ஆண்டு';

  @override
  String get falcAgeUpper => 'வயது';

  @override
  String get falcOpeningBalanceUpper => 'தொடக்க இருப்பு';

  @override
  String get falcAnnualInvestmentUpper => 'ஆண்டு முதலீடு';

  @override
  String get falcCumulativeInvestmentUpper => 'மொத்த முதலீடு';

  @override
  String get falcAnnualReturnsUpper => 'ஆண்டு வருவாய்';

  @override
  String get falcClosingCorpusUpper => 'இறுதி நிதி';

  @override
  String get falcEnterRetirementPrompt =>
      'மதிப்பீட்டைக் காண ஓய்வூதிய விவரங்களை உள்ளிடவும்.';

  @override
  String get falcPeriodEndingUpper => 'கால முடிவு';

  @override
  String get falcContributionUpper => 'பங்களிப்பு';

  @override
  String get falcInterestReturnsUpper => 'வட்டி / வருமானம்';

  @override
  String get falcAccumulatedBalanceUpper => 'திரட்டப்பட்ட இருப்பு';

  @override
  String get falcNoProjections => 'காட்ட முதலீட்டு மதிப்பீடுகள் இல்லை.';

  @override
  String falcYearN(int n) {
    return 'ஆண்டு $n';
  }

  @override
  String falcMonthN(int n) {
    return 'மாதம் $n';
  }

  @override
  String get falcPaymentUpper => 'கட்டணம்';

  @override
  String get falcPrincipalPaidUpper => 'செலுத்திய அசல்';

  @override
  String get falcInterestPaidUpper => 'செலுத்திய வட்டி';

  @override
  String get falcBalanceUpper => 'இருப்பு';

  @override
  String get falcNoRepayments => 'காட்ட திருப்பிச் செலுத்தல்கள் இல்லை.';

  @override
  String get falcEmiScheduleError =>
      'EMI திருப்பிச் செலுத்தல் அட்டவணையை உருவாக்க முடியவில்லை.';

  @override
  String get falcEmiScheduleTitle => 'EMI திருப்பிச் செலுத்தல் அட்டவணை';

  @override
  String get falcMonthUpper => 'மாதம்';

  @override
  String get falcEmiUpper => 'EMI';

  @override
  String get falcTotalMonthsUpper => 'மொத்த மாதங்கள்';

  @override
  String get falcMonthlyEmiUpper => 'மாதாந்திர EMI';

  @override
  String get falcTotalInterestUpper => 'மொத்த வட்டி';

  @override
  String get falcTotalRepaymentUpper => 'மொத்த திருப்பிச் செலுத்தல்';

  @override
  String falcMonthsUnit(String count) {
    return '$count மாதங்கள்';
  }

  @override
  String get falcPdfBrandHeading => 'CLIKS Personal Finance - நிதி அறிக்கைகள்';

  @override
  String get falcPdfReportDetailsUpper => 'அறிக்கை விவரங்கள்';

  @override
  String get falcPdfSectionUpper => 'பிரிவு';

  @override
  String get falcPdfMetricParamUpper => 'அளவீடு / அளவுரு';

  @override
  String get falcPdfValueUpper => 'மதிப்பு';

  @override
  String get falcPdfInput => 'உள்ளீடு';

  @override
  String get falcPdfResult => 'முடிவு';

  @override
  String get falcPdfBreakdown => 'பகுப்பாய்வு';

  @override
  String get falcPdfRepaymentSchedule => 'திருப்பிச் செலுத்தல் அட்டவணை';

  @override
  String falcPdfFooterGenerated(String date) {
    return 'உருவாக்கப்பட்டது $date | CLIKS Personal Finance';
  }

  @override
  String falcPdfPageOf(int page, int total) {
    return 'பக்கம் $page / $total';
  }

  @override
  String get falcPdfPeriodAllDates => 'காலம்: அனைத்து தேதிகள்';

  @override
  String falcPdfScheduleRow(
    String emi,
    String interest,
    String principal,
    String balance,
  ) {
    return 'EMI: $emi; செலுத்திய அசல்: $principal; செலுத்திய வட்டி: $interest; இருப்பு: $balance';
  }

  @override
  String get falcCsvCalculator => 'கணக்கீட்டாளர்';

  @override
  String get falcCsvSection => 'பிரிவு';

  @override
  String get falcCsvInputs => 'உள்ளீடுகள்';

  @override
  String get falcCsvResults => 'முடிவுகள்';

  @override
  String get falcCsvExplanation => 'விளக்கம்';

  @override
  String get falcCsvAssumptions => 'அனுமானங்கள்';

  @override
  String get falcCalcEmiTitle => 'EMI கணக்கீட்டாளர்';

  @override
  String get falcCalcEmiDesc =>
      'மாதாந்திர கடன் EMI, மொத்த வட்டி மற்றும் திருப்பிச் செலுத்தல் அட்டவணையைக் கணக்கிடுங்கள்.';

  @override
  String get falcCalcHomeLoanTitle => 'வீட்டுக் கடன் கணக்கீட்டாளர்';

  @override
  String get falcCalcHomeLoanDesc =>
      'வீட்டுக் கடன் EMI, மொத்த வட்டி மற்றும் கடன் தள்ளுபடி விவரத்தைக் கணக்கிடுங்கள்.';

  @override
  String get falcCalcVehicleLoanTitle => 'வாகனக் கடன் கணக்கீட்டாளர்';

  @override
  String get falcCalcVehicleLoanDesc =>
      'கார் மற்றும் பைக் கடன் மாதாந்திர EMI மற்றும் வட்டியைக் கணக்கிடுங்கள்.';

  @override
  String get falcCalcLoanInterestTitle => 'கடன் வட்டி கணக்கீட்டாளர்';

  @override
  String get falcCalcLoanInterestDesc =>
      'மொத்த கடன் வட்டி மற்றும் உண்மையான கடன் செலவைக் கணக்கிடுங்கள்.';

  @override
  String get falcCalcLoanEligibilityTitle => 'கடன் தகுதி கணக்கீட்டாளர்';

  @override
  String get falcCalcLoanEligibilityDesc =>
      'வருமானம் மற்றும் தற்போதைய கடமைகளின் அடிப்படையில் கடன் தகுதியை மதிப்பிடுங்கள்.';

  @override
  String get falcCalcLoanPrepaymentTitle =>
      'கடன் முன்கூட்டிய செலுத்தல் கணக்கீட்டாளர்';

  @override
  String get falcCalcLoanPrepaymentDesc =>
      'கூடுதல் மாதாந்திர திருப்பிச் செலுத்தல் மூலம் வட்டி சேமிப்பைக் கணக்கிடுங்கள்.';

  @override
  String get falcCalcLoanComparisonTitle => 'கடன் ஒப்பீட்டு கணக்கீட்டாளர்';

  @override
  String get falcCalcLoanComparisonDesc =>
      'EMI மற்றும் மொத்த வட்டியின் அடிப்படையில் இரண்டு கடன் சலுகைகளை ஒப்பிடுங்கள்.';

  @override
  String get falcCalcLoanProcFeeTitle => 'கடன் செயலாக்கக் கட்டண கணக்கீட்டாளர்';

  @override
  String get falcCalcLoanProcFeeDesc =>
      'கடன் கட்டணங்கள், வரிகள், பிற கட்டணங்கள் மற்றும் நிகர வழங்கலை மதிப்பிடுங்கள்.';

  @override
  String get falcCalcDtiTitle => 'கடன்-வருமான விகித கணக்கீட்டாளர்';

  @override
  String get falcCalcDtiDesc =>
      'கடன் திருப்பிச் செலுத்த பயன்படுத்தப்படும் மாதாந்திர வருமானத்தின் சதவீதத்தைக் கணக்கிடுங்கள்.';

  @override
  String get falcCalcCreditPayoffTitle =>
      'கிரெடிட் கார்டு அடைப்பு கணக்கீட்டாளர்';

  @override
  String get falcCalcCreditPayoffDesc =>
      'கிரெடிட் கார்டு கடன் திருப்பிச் செலுத்தும் காலம் மற்றும் மொத்த வட்டியை மதிப்பிடுங்கள்.';

  @override
  String get falcCalcCreditMinTitle =>
      'கிரெடிட் கார்டு குறைந்தபட்ச கட்டண கணக்கீட்டாளர்';

  @override
  String get falcCalcCreditMinDesc =>
      'உங்கள் குறைந்தபட்ச கட்டண சதவீதம் மற்றும் வரம்பைப் பயன்படுத்தி கார்டு அடைப்பை மதிப்பிடுங்கள்.';

  @override
  String get falcCalcCreditUtilTitle =>
      'கிரெடிட் கார்டு பயன்பாட்டு கணக்கீட்டாளர்';

  @override
  String get falcCalcCreditUtilDesc =>
      'உங்கள் கிரெடிட் பயன்பாடு மற்றும் மீதமுள்ள வரம்பைக் கணக்கிடுங்கள்.';

  @override
  String get falcCalcSipTitle => 'SIP கணக்கீட்டாளர்';

  @override
  String get falcCalcSipDesc =>
      'மாதாந்திர SIP முதலீடுகளின் மதிப்பிடப்பட்ட எதிர்கால மதிப்பைக் கணக்கிடுங்கள்.';

  @override
  String get falcCalcLumpsumTitle => 'மொத்த முதலீட்டு கணக்கீட்டாளர்';

  @override
  String get falcCalcLumpsumDesc =>
      'ஒரு முறை மொத்த முதலீடுகளின் எதிர்கால மதிப்பைக் கணக்கிடுங்கள்.';

  @override
  String get falcCalcFdTitle => 'FD கணக்கீட்டாளர்';

  @override
  String get falcCalcFdDesc =>
      'நிரந்தர வைப்பு முதிர்வுத் தொகை மற்றும் உத்தரவாத வட்டியைக் கணக்கிடுங்கள்.';

  @override
  String get falcCalcRdTitle => 'RD கணக்கீட்டாளர்';

  @override
  String get falcCalcRdDesc =>
      'தொடர் வைப்பு முதிர்வுத் தொகை மற்றும் ஈட்டிய வட்டியைக் கணக்கிடுங்கள்.';

  @override
  String get falcCalcPpfTitle => 'PPF கணக்கீட்டாளர்';

  @override
  String get falcCalcPpfDesc =>
      'மதிப்பிடப்பட்ட PPF முதிர்வு மற்றும் வரியற்ற வருமானத்தைக் கணக்கிடுங்கள்.';

  @override
  String get falcCalcNpsTitle => 'NPS கணக்கீட்டாளர்';

  @override
  String get falcCalcNpsDesc =>
      'தேசிய ஓய்வூதியத் திட்ட நிதி, மொத்தத் தொகை மற்றும் வருடாந்திர ஓய்வூதியத்தை மதிப்பிடுங்கள்.';

  @override
  String get falcCalcEpfTitle => 'EPF கணக்கீட்டாளர்';

  @override
  String get falcCalcEpfDesc =>
      'மதிப்பிடப்பட்ட ஊழியர் வருங்கால வைப்பு நிதி ஓய்வூதியத் தொகையைக் கணக்கிடுங்கள்.';

  @override
  String get falcCalcSimpleIntTitle => 'தனி வட்டி கணக்கீட்டாளர்';

  @override
  String get falcCalcSimpleIntDesc =>
      'தனி வட்டி மற்றும் மொத்த முதிர்வு மதிப்பைக் கணக்கிடுங்கள்.';

  @override
  String get falcCalcCompIntTitle => 'கூட்டு வட்டி கணக்கீட்டாளர்';

  @override
  String get falcCalcCompIntDesc =>
      'தனிப்பயன் கூட்டு வட்டி அதிர்வெண்களில் கூட்டு வட்டியைக் கணக்கிடுங்கள்.';

  @override
  String get falcCalcCagrTitle => 'CAGR கணக்கீட்டாளர்';

  @override
  String get falcCalcCagrDesc =>
      'முதலீடுகளின் வருடாந்திர கூட்டு வளர்ச்சி விகிதத்தைக் கணக்கிடுங்கள்.';

  @override
  String get falcCalcRoiTitle => 'ROI கணக்கீட்டாளர்';

  @override
  String get falcCalcRoiDesc =>
      'முதலீட்டு வருவாய் சதவீதம் மற்றும் நிகர லாபத்தைக் கணக்கிடுங்கள்.';

  @override
  String get falcCalcSwpTitle => 'SWP கணக்கீட்டாளர்';

  @override
  String get falcCalcSwpDesc =>
      'முறையான மாதாந்திர பணம் எடுப்பு மற்றும் மீதமுள்ள நிதியைக் கணக்கிடுங்கள்.';

  @override
  String get falcCalcChitTitle => 'சீட்டு நிதி கணக்கீட்டாளர்';

  @override
  String get falcCalcChitDesc =>
      'உங்கள் அனுமானங்களைப் பயன்படுத்தி சீட்டு பங்களிப்பு, ஈவுத்தொகை மற்றும் தொகையை மதிப்பிடுங்கள்.';

  @override
  String get falcCalcIncomeTaxTitle => 'வருமான வரி கணக்கீட்டாளர்';

  @override
  String get falcCalcIncomeTaxDesc =>
      'சரிபார்க்கப்பட்ட நிதியாண்டு வரி அடுக்குகளைப் பயன்படுத்தி ஆண்டு இந்திய வருமான வரியை மதிப்பிடுங்கள்.';

  @override
  String get falcCalcTaxRegimeTitle => 'பழைய vs புதிய வரி முறை கணக்கீட்டாளர்';

  @override
  String get falcCalcTaxRegimeDesc =>
      'இரு வரி முறைகளின் கீழும் இந்திய வருமான வரி பொறுப்புகளை ஒப்பிடுங்கள்.';

  @override
  String get falcCalcGstTitle => 'GST கணக்கீட்டாளர்';

  @override
  String get falcCalcGstDesc =>
      'CGST/SGST பிரிப்புடன் GST உட்பட மற்றும் GST தவிர்த்த தொகைகளைக் கணக்கிடுங்கள்.';

  @override
  String get falcCalcTdsTitle => 'TDS கணக்கீட்டாளர்';

  @override
  String get falcCalcTdsDesc =>
      'மூலத்தில் வரிப் பிடித்தம் மற்றும் நிகர செலுத்த வேண்டிய தொகையை மதிப்பிடுங்கள்.';

  @override
  String get falcCalcHraTitle => 'HRA கணக்கீட்டாளர்';

  @override
  String get falcCalcHraDesc =>
      'தகுதியான பிரிவு 10(13A) HRA வரி விலக்கைக் கணக்கிடுங்கள்.';

  @override
  String get falcCalcSalaryTitle => 'சம்பள கணக்கீட்டாளர்';

  @override
  String get falcCalcSalaryDesc =>
      'மொத்த CTC மற்றும் மதிப்பிடப்பட்ட மாதாந்திர கைக்கு வரும் சம்பளத்தைக் கணக்கிடுங்கள்.';

  @override
  String get falcCalcSalaryHikeTitle => 'சம்பள உயர்வு கணக்கீட்டாளர்';

  @override
  String get falcCalcSalaryHikeDesc =>
      'சம்பள உயர்வு தொகை மற்றும் திருத்தப்பட்ட CTC-ஐக் கணக்கிடுங்கள்.';

  @override
  String get falcCalcGratuityTitle => 'பணிக்கொடை கணக்கீட்டாளர்';

  @override
  String get falcCalcGratuityDesc =>
      'பணிக்கொடைச் சட்டத்தின் கீழ் தகுதியான பணிக்கொடையைக் கணக்கிடுங்கள்.';

  @override
  String get falcCalcLeaveDedTitle => 'விடுப்புப் பிடித்த கணக்கீட்டாளர்';

  @override
  String get falcCalcLeaveDedDesc =>
      'உங்கள் நிறுவனக் கொள்கையின் அடிப்படையில் சம்பளமில்லா விடுப்புப் பிடித்தத்தைக் கணக்கிடுங்கள்.';

  @override
  String get falcCalcRetirementTitle =>
      'ஓய்வூதியம் & எதிர்கால செல்வத் திட்டமிடுபவர்';

  @override
  String get falcCalcRetirementDesc =>
      'உங்கள் ஓய்வூதியச் சேமிப்பைத் திட்டமிட்டு, ஓய்வூதியத்திற்குத் தேவையான நிதியை மதிப்பிடுங்கள்.';

  @override
  String get falcCalcHomeAffordTitle => 'வீடு வாங்கும் திறன் கணக்கீட்டாளர்';

  @override
  String get falcCalcHomeAffordDesc =>
      'வருமானம் மற்றும் முன்பணத்தின் அடிப்படையில் வாங்கக்கூடிய வீட்டின் விலையை மதிப்பிடுங்கள்.';

  @override
  String get falcCalcNetWorthTitle => 'நிகர மதிப்பு கணக்கீட்டாளர்';

  @override
  String get falcCalcNetWorthDesc =>
      'மொத்த சொத்துக்களில் இருந்து மொத்த பொறுப்புகளைக் கழித்துக் கணக்கிடுங்கள்.';

  @override
  String get falcCalcMonthlyBudgetTitle => 'மாதாந்திர பட்ஜெட் கணக்கீட்டாளர்';

  @override
  String get falcCalcMonthlyBudgetDesc =>
      'வருமானத்திற்கு ஏற்ப தேவைகள், விருப்பங்கள் மற்றும் சேமிப்பு ஒதுக்கீட்டைப் பகுப்பாய்வு செய்யுங்கள்.';

  @override
  String get falcCalcFinSimTitle => 'நிதி உருவகப்படுத்தி';

  @override
  String get falcCalcFinSimDesc =>
      'அடுத்த 30 நாட்கள் பணப்புழக்கத்திற்கு ஏற்ப ரொக்க கொள்முதல் மற்றும் EMI நிதியுதவியை ஒப்பிடுங்கள்.';

  @override
  String get falcCalcPriceCompTitle => 'விலை ஒப்பீட்டு கணக்கீட்டாளர்';

  @override
  String get falcCalcPriceCompDesc =>
      'சிறந்த மதிப்பைக் கண்டறிய இரண்டு தொகுப்பு அளவுகளின் அலகு விலையை ஒப்பிடுங்கள்.';

  @override
  String get falcCalcElecCostTitle => 'மின்சாரச் செலவு கணக்கீட்டாளர்';

  @override
  String get falcCalcElecCostDesc =>
      'சாதனங்களின் தினசரி மற்றும் மாதாந்திர மின்சாரச் செலவைக் கணக்கிடுங்கள்.';

  @override
  String get falcCalcFuelCostTitle => 'எரிபொருள் செலவு கணக்கீட்டாளர்';

  @override
  String get falcCalcFuelCostDesc =>
      'தினசரி, மாதாந்திர மற்றும் வருடாந்திர பயண எரிபொருள் செலவைக் கணக்கிடுங்கள்.';

  @override
  String get falcCalcPercentageTitle => 'சதவீத கணக்கீட்டாளர்';

  @override
  String get falcCalcPercentageDesc =>
      'விரைவான சதவீதம் மற்றும் விகித சதவீதக் கணக்கீடுகளைச் செய்யுங்கள்.';

  @override
  String get falcCalcDiscountTitle => 'தள்ளுபடி கணக்கீட்டாளர்';

  @override
  String get falcCalcDiscountDesc =>
      'சதவீதத் தள்ளுபடிக்குப் பிறகு இறுதி விலை மற்றும் சேமிப்பைக் கணக்கிடுங்கள்.';

  @override
  String get falcCalcGoldTitle => 'தங்கம் வாங்கும் கணக்கீட்டாளர்';

  @override
  String get falcCalcGoldDesc =>
      'தங்க மதிப்பு, செய்கூலி, சேதாரம், GST மற்றும் இறுதி விலையை மதிப்பிடுங்கள்.';

  @override
  String get falcCalcCurrencyTitle => 'நாணய மாற்றி';

  @override
  String get falcCalcCurrencyDesc =>
      'பயனர் உள்ளிட்ட மாற்று விகிதத்தைப் பயன்படுத்தி நாணயங்களுக்கு இடையே தொகையை மாற்றவும்.';

  @override
  String get falcOptMonths => 'மாதங்கள்';

  @override
  String get falcOptYears => 'ஆண்டுகள்';

  @override
  String get falcOptCash => 'ரொக்கம்';

  @override
  String get falcOptPercentage => 'சதவீதம்';

  @override
  String get falcOptFlatAmount => 'நிலையான தொகை';

  @override
  String get falcOptDeductedFromLoan => 'கடனில் இருந்து கழிக்கப்படும்';

  @override
  String get falcOptPaidSeparately => 'தனியாகச் செலுத்தப்படும்';

  @override
  String get falcOptYearly => 'ஆண்டுதோறும்';

  @override
  String get falcOptHalfYearly => 'அரையாண்டு';

  @override
  String get falcOptQuarterly => 'காலாண்டு';

  @override
  String get falcOptMonthly => 'மாதாந்திரம்';

  @override
  String get falcOptAddGst => 'GST சேர் (தவிர்த்து)';

  @override
  String get falcOptRemoveGst => 'GST நீக்கு (உட்பட)';

  @override
  String get falcOptMetroCity => 'மெட்ரோ (டெல்லி/மும்பை/கொல்கத்தா/சென்னை)';

  @override
  String get falcOptNonMetroCity => 'மெட்ரோ அல்லாத நகரம்';

  @override
  String get falcOptPctGoldValue => 'தங்க மதிப்பின் சதவீதம்';

  @override
  String get falcOptFixedAmount => 'நிலையான தொகை';

  @override
  String get falcOptPctAofB => 'B-இல் A% எவ்வளவு?';

  @override
  String get falcOptRatioPct => 'B-இல் A எத்தனை %?';

  @override
  String get falcLblLoanAmount => 'கடன் தொகை';

  @override
  String get falcLblHomeLoanAmount => 'வீட்டுக் கடன் தொகை';

  @override
  String get falcLblVehicleLoanAmount => 'வாகனக் கடன் தொகை';

  @override
  String get falcLblLoanPrincipal => 'கடன் அசல்';

  @override
  String get falcLblPrincipalAmount => 'அசல் தொகை';

  @override
  String get falcLblMonthlyEmi => 'மாதாந்திர EMI';

  @override
  String get falcLblTotalInterest => 'மொத்த வட்டி';

  @override
  String get falcLblTotalRepayment => 'மொத்த திருப்பிச் செலுத்தல்';

  @override
  String get falcLblTotalPayment => 'மொத்த கட்டணம்';

  @override
  String get falcLblTotalPayments => 'மொத்த கட்டணங்கள்';

  @override
  String get falcLblLoanTenure => 'கடன் காலம்';

  @override
  String get falcLblTenureUnit => 'கால அலகு';

  @override
  String get falcLblTenureYears => 'காலம் (ஆண்டுகள்)';

  @override
  String get falcLblTenureMonths => 'காலம் (மாதங்கள்)';

  @override
  String get falcLblDurationYears => 'கால அளவு (ஆண்டுகள்)';

  @override
  String get falcLblDurationMonths => 'கால அளவு (மாதங்கள்)';

  @override
  String get falcLblTimeYears => 'காலம் (ஆண்டுகள்)';

  @override
  String get falcLblEffectiveCostPct => 'உண்மையான செலவு %';

  @override
  String get falcLblEligibleLoanAmount => 'தகுதியான கடன் தொகை';

  @override
  String get falcLblMaxAffordableEmi => 'அதிகபட்ச செலுத்தக்கூடிய EMI';

  @override
  String get falcLblFoirRatioApplied => 'பயன்படுத்தப்பட்ட FOIR விகிதம்';

  @override
  String get falcLblGrossMonthlyIncome => 'மொத்த மாதாந்திர வருமானம்';

  @override
  String get falcLblExistingMonthlyEmis => 'தற்போதைய மாதாந்திர EMI-கள்';

  @override
  String get falcLblFoirLimitPct => 'FOIR வரம்பு (%)';

  @override
  String get falcLblInterestSaved => 'சேமித்த வட்டி';

  @override
  String get falcLblMonthsSaved => 'சேமித்த மாதங்கள்';

  @override
  String get falcLblRegularMonthlyEmi => 'வழக்கமான மாதாந்திர EMI';

  @override
  String get falcLblNewInterest => 'புதிய வட்டி';

  @override
  String get falcLblOriginalLoanTenure => 'அசல் கடன் காலம்';

  @override
  String get falcLblNewPayoffDuration => 'புதிய அடைப்பு காலம்';

  @override
  String get falcLblExtraMonthlyPrepay =>
      'கூடுதல் மாதாந்திர முன்கூட்டிய செலுத்தல்';

  @override
  String get falcLblBetterOption => 'சிறந்த விருப்பம்';

  @override
  String get falcLblLoanA => 'கடன் A';

  @override
  String get falcLblLoanB => 'கடன் B';

  @override
  String get falcLblBothEqual => 'இரண்டும் சமம்';

  @override
  String get falcLblLoanAEmi => 'கடன் A EMI';

  @override
  String get falcLblLoanBEmi => 'கடன் B EMI';

  @override
  String get falcLblLoanATotalInt => 'கடன் A மொத்த வட்டி';

  @override
  String get falcLblLoanBTotalInt => 'கடன் B மொத்த வட்டி';

  @override
  String get falcLblLoanATotalRepay => 'கடன் A மொத்த திருப்பிச் செலுத்தல்';

  @override
  String get falcLblLoanBTotalRepay => 'கடன் B மொத்த திருப்பிச் செலுத்தல்';

  @override
  String get falcLblLoanAPrincipal => 'கடன் A அசல்';

  @override
  String get falcLblLoanARate => 'கடன் A வட்டி (%)';

  @override
  String get falcLblLoanATenure => 'கடன் A காலம்';

  @override
  String get falcLblLoanATenureUnit => 'கடன் A கால அலகு';

  @override
  String get falcLblLoanBPrincipal => 'கடன் B அசல்';

  @override
  String get falcLblLoanBRate => 'கடன் B வட்டி (%)';

  @override
  String get falcLblLoanBTenure => 'கடன் B காலம்';

  @override
  String get falcLblLoanBTenureUnit => 'கடன் B கால அலகு';

  @override
  String get falcLblProcessingFee => 'செயலாக்கக் கட்டணம்';

  @override
  String get falcLblProcessingFeeType => 'செயலாக்கக் கட்டண வகை';

  @override
  String get falcLblTaxOnProcFee => 'செயலாக்கக் கட்டண வரி';

  @override
  String get falcLblTaxOnProcFeePct => 'செயலாக்கக் கட்டண வரி (%)';

  @override
  String get falcLblOtherCharges => 'பிற கட்டணங்கள்';

  @override
  String get falcLblFeePaymentMethod => 'கட்டண செலுத்தல் முறை';

  @override
  String get falcLblTotalCharges => 'மொத்த கட்டணங்கள்';

  @override
  String get falcLblNetLoanDisbursement => 'நிகர கடன் வழங்கல்';

  @override
  String get falcLblDtiRatio => 'கடன்-வருமான விகிதம்';

  @override
  String get falcLblTotalMonthlyDebtPay => 'மொத்த மாதாந்திர கடன் கட்டணங்கள்';

  @override
  String get falcLblRemainingIncome => 'மீதமுள்ள வருமானம்';

  @override
  String get falcLblMonthlyDebt => 'மாதாந்திர கடன்';

  @override
  String get falcLblMonthlyIncome => 'மாதாந்திர வருமானம்';

  @override
  String get falcLblRiskBand => 'ஆபத்து நிலை';

  @override
  String get falcLblLowRisk => 'குறைந்த ஆபத்து';

  @override
  String get falcLblModerateRisk => 'மிதமான ஆபத்து';

  @override
  String get falcLblElevatedRisk => 'உயர்ந்த ஆபத்து';

  @override
  String get falcLblHighRisk => 'அதிக ஆபத்து';

  @override
  String get falcLblCardBalance => 'கார்டு இருப்பு';

  @override
  String get falcLblOutstandingCardBal => 'நிலுவையில் உள்ள கார்டு இருப்பு';

  @override
  String get falcLblFixedMonthlyPay => 'நிலையான மாதாந்திர கட்டணம்';

  @override
  String get falcLblMonthsToPayOff => 'அடைக்க ஆகும் மாதங்கள்';

  @override
  String get falcLblEstPayoffDuration => 'மதிப்பிடப்பட்ட அடைப்பு காலம்';

  @override
  String get falcLblMinPayPct => 'குறைந்தபட்ச கட்டணம் (%)';

  @override
  String get falcLblMinPayAmount => 'குறைந்தபட்ச கட்டணத் தொகை';

  @override
  String get falcLblCreditUtilization => 'கிரெடிட் பயன்பாடு';

  @override
  String get falcLblAvailableLimit => 'கிடைக்கும் வரம்பு';

  @override
  String get falcLblUsedCredit => 'பயன்படுத்திய கிரெடிட்';

  @override
  String get falcLblTotalCreditLimit => 'மொத்த கிரெடிட் வரம்பு';

  @override
  String get falcLblMonthlyInvestment => 'மாதாந்திர முதலீடு';

  @override
  String get falcLblMonthlySipAmount => 'மாதாந்திர SIP தொகை';

  @override
  String get falcLblExpectedReturnPa =>
      'எதிர்பார்க்கப்படும் வருமானம் (% ஆண்டு)';

  @override
  String get falcLblExpectedReturnPct => 'எதிர்பார்க்கப்படும் வருமானம் (%)';

  @override
  String get falcLblMaturityAmount => 'முதிர்வுத் தொகை';

  @override
  String get falcLblTotalInvested => 'மொத்த முதலீடு';

  @override
  String get falcLblTotalInvestedAmt => 'மொத்த முதலீட்டுத் தொகை';

  @override
  String get falcLblEstimatedReturns => 'மதிப்பிடப்பட்ட வருமானம்';

  @override
  String get falcLblLumpsumAmount => 'மொத்தத் தொகை';

  @override
  String get falcLblDepositAmount => 'வைப்புத் தொகை';

  @override
  String get falcLblCompoundingFreq => 'கூட்டு வட்டி அதிர்வெண்';

  @override
  String get falcLblMaturityGuaranteed => 'முதிர்வுத் தொகை (உத்தரவாதம்)';

  @override
  String get falcLblInterestEarned => 'ஈட்டிய வட்டி';

  @override
  String get falcLblMonthlyDeposit => 'மாதாந்திர வைப்பு';

  @override
  String get falcLblTotalDeposited => 'மொத்த வைப்பு';

  @override
  String get falcLblPrincipalDeposited => 'வைத்த அசல்';

  @override
  String get falcLblAnnualDepositPpf => 'ஆண்டு வைப்பு (அதிகபட்சம் ₹1.5L)';

  @override
  String get falcLblTenureMin15 => 'காலம் (குறைந்தபட்சம் 15 ஆண்டுகள்)';

  @override
  String get falcLblPpfRate => 'PPF வட்டி விகிதம் (% ஆண்டு)';

  @override
  String get falcLblPpfMaturityValue => 'PPF முதிர்வு மதிப்பு';

  @override
  String get falcLblTaxFreeInterest => 'வரியற்ற வட்டி';

  @override
  String get falcLblMonthlyNpsContrib => 'மாதாந்திர NPS பங்களிப்பு';

  @override
  String get falcLblAnnuityAllocPct => 'வருடாந்திர ஓய்வூதிய ஒதுக்கீடு (%)';

  @override
  String get falcLblEstNpsCorpus => 'மதிப்பிடப்பட்ட NPS நிதி';

  @override
  String get falcLblLumpsumWithdrawal => 'மொத்தத் தொகை எடுப்பு';

  @override
  String get falcLblAnnuityCorpus => 'வருடாந்திர ஓய்வூதிய நிதி';

  @override
  String get falcLblTotalContribution => 'மொத்த பங்களிப்பு';

  @override
  String get falcLblTotalContributions => 'மொத்த பங்களிப்புகள்';

  @override
  String get falcLblMonthlyBasicDa => 'மாதாந்திர அடிப்படை + DA';

  @override
  String get falcLblEmployeeSharePct => 'ஊழியர் பங்கு (%)';

  @override
  String get falcLblEmployerEpfSharePct => 'நிறுவன EPF பங்கு (%)';

  @override
  String get falcLblEpfInterestRate => 'EPF வட்டி விகிதம் (%)';

  @override
  String get falcLblEstEpfCorpus => 'மதிப்பிடப்பட்ட EPF நிதி';

  @override
  String get falcLblInitialValue => 'தொடக்க மதிப்பு';

  @override
  String get falcLblFinalValue => 'இறுதி மதிப்பு';

  @override
  String get falcLblAmountInvested => 'முதலீடு செய்த தொகை';

  @override
  String get falcLblAmountReturned => 'திரும்பக் கிடைத்த தொகை';

  @override
  String get falcLblNetGainLoss => 'நிகர லாபம் / நஷ்டம்';

  @override
  String get falcLblInitialCorpus => 'தொடக்க நிதி';

  @override
  String get falcLblMonthlyWithdrawal => 'மாதாந்திர பணம் எடுப்பு';

  @override
  String get falcLblTotalWithdrawn => 'மொத்த எடுத்த தொகை';

  @override
  String get falcLblChitValue => 'சீட்டு மதிப்பு';

  @override
  String get falcLblAuctionDiscountPct => 'ஏலத் தள்ளுபடி (%)';

  @override
  String get falcLblForemanCommPct => 'தரகர் கமிஷன் (%)';

  @override
  String get falcLblEstNetPayout => 'மதிப்பிடப்பட்ட நிகரத் தொகை';

  @override
  String get falcLblAuctionDiscountAmt => 'ஏலத் தள்ளுபடித் தொகை';

  @override
  String get falcLblForemanCommSep =>
      'தரகர் கமிஷன் (தனியாகக் காட்டப்பட்டுள்ளது)';

  @override
  String get falcLblEstDividend => 'மதிப்பிடப்பட்ட ஈவுத்தொகை';

  @override
  String get falcLblEstMonthlyDivMember =>
      'ஒரு உறுப்பினருக்கான மாதாந்திர ஈவுத்தொகை';

  @override
  String get falcLblEstNetBenefit => 'மதிப்பிடப்பட்ட நிகர பலன்';

  @override
  String get falcLblGrossAnnualSalary => 'மொத்த ஆண்டு சம்பளம்';

  @override
  String get falcLblEligibleViaDed => 'தகுதியான VI-A கழிவுகள் (பழைய முறை)';

  @override
  String get falcLblTotalTaxLiability => 'மொத்த வரிப் பொறுப்பு';

  @override
  String get falcLblStandardDeduction => 'நிலையான கழிவு';

  @override
  String get falcLblSlabTaxBefore87A => 'அடுக்கு வரி (87A தள்ளுபடிக்கு முன்)';

  @override
  String get falcLblSection87ARebate => 'பிரிவு 87A தள்ளுபடி';

  @override
  String get falcLblHealthEdCess => 'சுகாதாரம் & கல்வி செஸ் (4%)';

  @override
  String get falcLblEffectiveTaxRate => 'உண்மையான வரி விகிதம்';

  @override
  String get falcLblRecommendedRegime => 'பரிந்துரைக்கப்பட்ட முறை';

  @override
  String get falcLblTaxSaved => 'சேமித்த வரி';

  @override
  String get falcLblNewRegimeTax => 'புதிய முறை வரி';

  @override
  String get falcLblOldRegimeTax => 'பழைய முறை வரி';

  @override
  String get falcLblEligibleDed80C => 'தகுதியான கழிவுகள் (80C/80D/முதலியன)';

  @override
  String get falcLblGstSlabPct => 'GST விகிதம் (%)';

  @override
  String get falcLblCalcMode => 'கணக்கீட்டு முறை';

  @override
  String get falcLblBaseAmtExclGst => 'அடிப்படைத் தொகை (GST தவிர்த்து)';

  @override
  String get falcLblTotalGst => 'மொத்த GST';

  @override
  String get falcLblTotalAmtInclGst => 'மொத்தத் தொகை (GST உட்பட)';

  @override
  String get falcLblCgstSgstEach => 'CGST / SGST (ஒவ்வொன்றும்)';

  @override
  String get falcLblGrossPayment => 'மொத்த கட்டணம்';

  @override
  String get falcLblApplicableTdsPct => 'பொருந்தும் TDS (%)';

  @override
  String get falcLblTdsAmount => 'TDS தொகை';

  @override
  String get falcLblNetPayment => 'நிகர கட்டணம்';

  @override
  String get falcLblAnnualBasicDa => 'ஆண்டு அடிப்படை + DA';

  @override
  String get falcLblAnnualHraReceived => 'பெற்ற ஆண்டு HRA';

  @override
  String get falcLblAnnualRentPaid => 'செலுத்திய ஆண்டு வாடகை';

  @override
  String get falcLblCityTier => 'நகர வகை';

  @override
  String get falcLblExemptHra => 'விலக்கு பெற்ற HRA (பிரிவு 10(13A))';

  @override
  String get falcLblTaxableHra => 'வரிக்குரிய HRA';

  @override
  String get falcLblRentMinus10Basic => 'செலுத்திய வாடகை - 10% அடிப்படை';

  @override
  String get falcLbl50OfBasic => 'அடிப்படையில் 50%';

  @override
  String get falcLbl40OfBasic => 'அடிப்படையில் 40%';

  @override
  String get falcLblAnnualCtc => 'ஆண்டு CTC';

  @override
  String get falcLblAnnualEmpEpf => 'ஆண்டு ஊழியர் EPF';

  @override
  String get falcLblAnnualProfTax => 'ஆண்டு தொழில் வரி';

  @override
  String get falcLblEstMonthlyTakeHome =>
      'மதிப்பிடப்பட்ட மாதாந்திர கைக்கு வரும் சம்பளம்';

  @override
  String get falcLblAnnualTakeHome => 'ஆண்டு கைக்கு வரும் சம்பளம்';

  @override
  String get falcLblEstAnnualTaxNew => 'மதிப்பிடப்பட்ட ஆண்டு வரி (புதிய முறை)';

  @override
  String get falcLblAnnualEpfPlusPt => 'ஆண்டு EPF + தொழில் வரி';

  @override
  String get falcLblCurrentMonthlySalary => 'தற்போதைய மாதாந்திர சம்பளம்';

  @override
  String get falcLblHikePct => 'உயர்வு சதவீதம் (%)';

  @override
  String get falcLblRevisedSalary => 'திருத்தப்பட்ட சம்பளம்';

  @override
  String get falcLblIncrementAmount => 'உயர்வுத் தொகை';

  @override
  String get falcLblAnnualRevisedCtc => 'ஆண்டு திருத்தப்பட்ட CTC';

  @override
  String get falcLblLastBasicDa => 'கடைசியாகப் பெற்ற மாதாந்திர அடிப்படை + DA';

  @override
  String get falcLblCompletedYears => 'நிறைவு செய்த சேவை ஆண்டுகள்';

  @override
  String get falcLblEstGratuity => 'மதிப்பிடப்பட்ட பணிக்கொடை';

  @override
  String get falcLblEligibilityStatus => 'தகுதி நிலை';

  @override
  String get falcLblEligible5Plus => 'தகுதியானது (5+ ஆண்டுகள்)';

  @override
  String get falcLblNotEligible5 => 'தகுதியற்றது (< 5 ஆண்டுகள்)';

  @override
  String get falcLblMonthlyGrossSalary => 'மாதாந்திர மொத்த சம்பளம்';

  @override
  String get falcLblPolicyWorkingDays => 'கொள்கை வேலை நாட்கள் / மாதம்';

  @override
  String get falcLblUnpaidLeaveDays => 'சம்பளமில்லா விடுப்பு நாட்கள்';

  @override
  String get falcLblLeaveDeduction => 'விடுப்புப் பிடித்தம்';

  @override
  String get falcLblNetSalaryPayable => 'செலுத்த வேண்டிய நிகர சம்பளம்';

  @override
  String get falcLblPerDayRate => 'ஒரு நாள் விகிதம்';

  @override
  String get falcLblCurrentAge => 'தற்போதைய வயது';

  @override
  String get falcLblRetirementAge => 'ஓய்வு பெறும் வயது';

  @override
  String get falcLblExistingRetSavings => 'தற்போதைய ஓய்வூதிய சேமிப்பு';

  @override
  String get falcLblExpRetDurYears =>
      'எதிர்பார்க்கப்படும் ஓய்வு காலம் (ஆண்டுகள்)';

  @override
  String get falcLblExpAnnualInvRet =>
      'எதிர்பார்க்கப்படும் ஆண்டு முதலீட்டு வருமானம் (%)';

  @override
  String get falcLblExpAnnualInflation =>
      'எதிர்பார்க்கப்படும் ஆண்டு பணவீக்க விகிதம் (%)';

  @override
  String get falcLblCurrMonthlyLiving => 'தற்போதைய மாதாந்திர வாழ்க்கைச் செலவு';

  @override
  String get falcLblExpPostRetReturn =>
      'ஓய்வுக்குப் பிந்தைய முதலீட்டு வருமானம் (%)';

  @override
  String get falcLblYearsUntilRet => 'ஓய்வு பெற உள்ள ஆண்டுகள்';

  @override
  String get falcLblEstRetCorpus => 'மதிப்பிடப்பட்ட ஓய்வூதிய நிதி';

  @override
  String get falcLblReqRetCorpus => 'தேவைப்படும் ஓய்வூதிய நிதி';

  @override
  String get falcLblEstInvReturns => 'மதிப்பிடப்பட்ட முதலீட்டு வருமானம்';

  @override
  String get falcLblInflAdjRetExp =>
      'பணவீக்கத்திற்கு ஏற்ப மாதாந்திர ஓய்வூதிய செலவு';

  @override
  String get falcLblRetSurplusShortfall =>
      'ஓய்வூதிய நிதி உபரி அல்லது பற்றாக்குறை';

  @override
  String get falcLblReqMonthlyInv => 'தேவைப்படும் மாதாந்திர முதலீடு';

  @override
  String get falcLblAvailDownPay => 'கிடைக்கும் முன்பணம்';

  @override
  String get falcLblHomeLoanRate => 'வீட்டுக் கடன் வட்டி (%)';

  @override
  String get falcLblAffordableHomePrice => 'வாங்கக்கூடிய வீட்டின் விலை';

  @override
  String get falcLblMaxHomeLoan => 'அதிகபட்ச வீட்டுக் கடன்';

  @override
  String get falcLblMaxMonthlyEmi45 => 'அதிகபட்ச மாதாந்திர EMI (45%)';

  @override
  String get falcLblCashBankBal => 'ரொக்கம் & வங்கி இருப்பு';

  @override
  String get falcLblSavingsInvestments => 'சேமிப்பு & முதலீடுகள்';

  @override
  String get falcLblPropertyAssets => 'சொத்துக்கள்';

  @override
  String get falcLblOutstandingLoans => 'நிலுவையில் உள்ள கடன்கள்';

  @override
  String get falcLblOtherLiabilities => 'பிற பொறுப்புகள்';

  @override
  String get falcLblTotalAssets => 'மொத்த சொத்துக்கள்';

  @override
  String get falcLblTotalLiabilities => 'மொத்த பொறுப்புகள்';

  @override
  String get falcLblUnallocatedBal => 'ஒதுக்கப்படாத / இருப்பு';

  @override
  String get falcLblTotalAllocated => 'மொத்த ஒதுக்கீடு';

  @override
  String get falcLblSavingsRate => 'சேமிப்பு விகிதம்';

  @override
  String get falcLblPurchaseName => 'கொள்முதல் பெயர்';

  @override
  String get falcLblPurchaseAmount => 'கொள்முதல் தொகை';

  @override
  String get falcLblAvailLiquidBal => 'கிடைக்கும் ரொக்க இருப்பு';

  @override
  String get falcLblExpConfIncome30 =>
      'எதிர்பார்க்கப்படும் வருமானம் — அடுத்த 30 நாட்கள்';

  @override
  String get falcLblUpcomingBills30 =>
      'வரவிருக்கும் பில்கள் — அடுத்த 30 நாட்கள்';

  @override
  String get falcLblExistingEmis30 => 'தற்போதைய EMI-கள் — அடுத்த 30 நாட்கள்';

  @override
  String get falcLblPlannedSavings30 =>
      'திட்டமிட்ட சேமிப்பு — அடுத்த 30 நாட்கள்';

  @override
  String get falcLblEmergencyReserve => 'அவசர கால நிதி';

  @override
  String get falcLblEmiDownPayment => 'EMI முன்பணம்';

  @override
  String get falcLblEmiAnnualRate => 'EMI ஆண்டு வட்டி (%)';

  @override
  String get falcLblEmiTenureMonths => 'EMI காலம் (மாதங்கள்)';

  @override
  String get falcLblAvailBalBefore => 'கொள்முதலுக்கு முன் உள்ள இருப்பு';

  @override
  String get falcLblImmPurchasePay => 'உடனடி கொள்முதல் கட்டணம்';

  @override
  String get falcLblTotalLoanInterest => 'மொத்த கடன் வட்டி';

  @override
  String get falcLblTotalPurchaseCost => 'மொத்த கொள்முதல் செலவு';

  @override
  String get falcLblSavingsImpact => 'சேமிப்பு தாக்கம்';

  @override
  String get falcLblReserveImpact => 'அவசர நிதி தாக்கம்';

  @override
  String get falcLblRemainingAvailCash => 'மீதமுள்ள ரொக்க இருப்பு';

  @override
  String get falcLblBetterValue => 'சிறந்த மதிப்பு';

  @override
  String get falcLblOptionA => 'விருப்பம் A';

  @override
  String get falcLblOptionB => 'விருப்பம் B';

  @override
  String get falcLblEqualValue => 'சம மதிப்பு';

  @override
  String get falcLblNotCalculated => 'கணக்கிடப்படவில்லை';

  @override
  String get falcLblOptionAPrice => 'விருப்பம் A விலை';

  @override
  String get falcLblOptionAQty => 'விருப்பம் A அளவு / எடை';

  @override
  String get falcLblOptionBPrice => 'விருப்பம் B விலை';

  @override
  String get falcLblOptionBQty => 'விருப்பம் B அளவு / எடை';

  @override
  String get falcLblOptionAUnitPrice => 'விருப்பம் A அலகு விலை';

  @override
  String get falcLblOptionBUnitPrice => 'விருப்பம் B அலகு விலை';

  @override
  String get falcLblApplianceWatts => 'சாதன மின் திறன் (வாட்ஸ்)';

  @override
  String get falcLblUsageHoursDay => 'பயன்பாட்டு மணிநேரம் / நாள்';

  @override
  String get falcLblElecTariffKwh => 'மின் கட்டணம் / kWh';

  @override
  String get falcLblMonthlyElecCost => 'மாதாந்திர மின்சாரச் செலவு';

  @override
  String get falcLblDailyUnitsKwh => 'தினசரி அலகுகள் (kWh)';

  @override
  String get falcLblDailyCost => 'தினசரி செலவு';

  @override
  String get falcLblAnnualCost => 'ஆண்டுச் செலவு';

  @override
  String get falcLblDailyTravelKm => 'தினசரி பயண தூரம் (கி.மீ)';

  @override
  String get falcLblFuelEfficiency => 'எரிபொருள் திறன் (கி.மீ/லிட்டர்)';

  @override
  String get falcLblPricePerLitre => 'லிட்டர் விலை';

  @override
  String get falcLblCommutingDays => 'மாதத்திற்குப் பயண நாட்கள்';

  @override
  String get falcLblMonthlyFuelCost => 'மாதாந்திர எரிபொருள் செலவு';

  @override
  String get falcLblDailyFuelCost => 'தினசரி எரிபொருள் செலவு';

  @override
  String get falcLblAnnualFuelCost => 'ஆண்டு எரிபொருள் செலவு';

  @override
  String get falcLblMonthlyFuelCons => 'மாதாந்திர எரிபொருள் நுகர்வு';

  @override
  String get falcLblValuePercentage => 'மதிப்பு / சதவீதம்';

  @override
  String get falcLblBaseTotalValue => 'அடிப்படை / மொத்த மதிப்பு';

  @override
  String get falcLblOriginalPrice => 'அசல் விலை';

  @override
  String get falcLblDiscountPct => 'தள்ளுபடி (%)';

  @override
  String get falcLblFinalPrice => 'இறுதி விலை';

  @override
  String get falcLblYouSave => 'உங்கள் சேமிப்பு';

  @override
  String get falcLblGoldWeightGrams => 'தங்கத்தின் எடை (கிராம்)';

  @override
  String get falcLblGoldPriceGram => 'கிராம் தங்க விலை';

  @override
  String get falcLblMakingChargesType => 'செய்கூலி வகை';

  @override
  String get falcLblMakingCharges => 'செய்கூலி';

  @override
  String get falcLblWastagePct => 'சேதாரம் (%)';

  @override
  String get falcLblGoldValue => 'தங்க மதிப்பு';

  @override
  String get falcLblWastageAmount => 'சேதாரத் தொகை';

  @override
  String get falcLblFinalPurchasePrice => 'இறுதி கொள்முதல் விலை';

  @override
  String get falcLblFromCurrency => 'இருந்து நாணயம்';

  @override
  String get falcLblToCurrency => 'க்கு நாணயம்';

  @override
  String get falcLblExchangeRate => 'மாற்று விகிதம்';

  @override
  String falcLblConvertedCur(String cur) {
    return 'மாற்றப்பட்டது ($cur)';
  }

  @override
  String falcLblManualExRate(String cur) {
    return 'கைமுறை மாற்று விகிதம் (1 $cur)';
  }

  @override
  String get falcExpReducingEmi =>
      'குறையும் இருப்பு மாதாந்திர கூட்டு EMI சூத்திரம்.';

  @override
  String get falcExpStdLoanInterest =>
      'நிலையான மாதாந்திர குறையும் இருப்பு கடன் வட்டிக் கணக்கீடு.';

  @override
  String get falcExpPrepayment =>
      'அபராதம் இல்லாமல் தொடர்ந்து கூடுதல் மாதாந்திர அசல் முன்கூட்டிய செலுத்தலைக் கருதுகிறது.';

  @override
  String get falcExpLoanComp =>
      'இரண்டு குறையும் இருப்பு கடன் சலுகைகளின் மொத்த திருப்பிச் செலுத்தலை ஒப்பிடுகிறது.';

  @override
  String get falcExpEmiAssump =>
      'மதிப்பிடப்பட்ட குறையும் இருப்பு EMI. உண்மையான கட்டணங்கள் மற்றும் வட்டி மாறலாம்.';

  @override
  String get falcExpMarketMonthly =>
      'சந்தை சார்ந்த வருமானம் மதிப்பீடு மட்டுமே, உத்தரவாதமில்லை; மாதாந்திர கூட்டு வட்டி.';

  @override
  String get falcExpMarketAnnual =>
      'சந்தை சார்ந்த வருமானம் ஆண்டு கூட்டு வட்டியின் அடிப்படையில் கணக்கிடப்படுகிறது.';

  @override
  String get falcExpFdReturns =>
      'வரிக்கு முந்தைய மதிப்பிடப்பட்ட நிலையான வைப்பு வருமானம்.';

  @override
  String get falcExpRdModel =>
      'இந்திய வங்கி RD நிலையான காலாண்டு கூட்டு வட்டி மாதிரி.';

  @override
  String get falcExpPpfLaw =>
      'ஆண்டுக்கு அதிகபட்சம் ₹1,50,000 PPF வரம்பு; இந்திய சட்டப்படி EEE வரி விலக்கு.';

  @override
  String get falcExpNpsRule =>
      'சந்தை சார்ந்த NPS மதிப்பீடு; 60 வயதில் குறைந்தபட்சம் 40% வருடாந்திர ஓய்வூதிய ஒதுக்கீடு.';

  @override
  String get falcExpEpfNote =>
      'மாதிரி EPF மதிப்பீடு மட்டுமே, அதிகாரப்பூர்வ EPFO அறிக்கை அல்ல.';

  @override
  String get falcExpBudget =>
      'மாதாந்திர வருமானத்திற்கு ஏற்ப தேவைகள், விருப்பங்கள் மற்றும் சேமிப்பை ஒப்பிடுகிறது.';

  @override
  String get falcExpPriceComp =>
      'இரண்டு விருப்பங்களின் அலகு விலையை (கிராம், மி.லி, எண்ணிக்கை) ஒப்பிடுகிறது.';

  @override
  String get falcExpElec => 'மாதத்திற்கு 30 நாட்களில் 1 kWh = 1,000 வாட்-மணி.';

  @override
  String get falcExpFuel =>
      'நிலையான எரிபொருள் விலை, பயண தூரம் மற்றும் வாகனத் திறனைக் கருதுகிறது.';

  @override
  String get falcExpPct => 'நிலையான இருவழி சதவீதக் கணக்கீடு.';

  @override
  String get falcExpGold =>
      'தேர்ந்தெடுக்கப்பட்ட நிலையான அல்லது சதவீத முறையில் செய்கூலி கணக்கிடப்படுகிறது. சேதாரம் தங்க மதிப்பின் சதவீதம்; தங்க மதிப்பு + செய்கூலி + சேதாரம் மீது GST விதிக்கப்படுகிறது.';

  @override
  String get falcExpCurrency =>
      'கைமுறை மாற்று விகித உள்ளீட்டு முறை (நேரலை FX இல்லை; விகிதம் பயனர் வழங்கியது).';

  @override
  String get falcExpSimNote =>
      'உருவகப்படுத்துதல் மட்டுமே — உண்மையான பரிவர்த்தனைகள் இல்லை. 30 நாட்களில் ஒரு EMI தவணை கணக்கிடப்படுகிறது. திட்டமிட்ட சேமிப்பு ஒருமுறை கழிக்கப்படும். அவசர நிதி தனியாக ஒதுக்கப்படும்.';

  @override
  String get falcExpRetirementNote =>
      'மதிப்பிடப்பட்ட வருமானம் உத்தரவாதமில்லை. முதலீடுகள் மாத இறுதியில் செய்யப்படுகின்றன. ஓய்விற்குப் பின் பணவீக்கத்திற்கேற்ப மாதாந்திர எடுப்பு உயரும். வரி மற்றும் கட்டணங்கள் தவிர்க்கப்பட்டுள்ளன.';

  @override
  String falcExpTaxCompare(String fy) {
    return 'சரிபார்க்கப்பட்ட இந்திய வரி அடுக்குகளைப் பயன்படுத்தி $fy-க்கான நேரடி ஒப்பீடு.';
  }

  @override
  String falcExpTaxSlabs(String fy) {
    return '$fy-க்கான சரிபார்க்கப்பட்ட இந்திய வருமான வரி அடுக்குகளைப் பயன்படுத்திக் கணக்கிடப்பட்டது.';
  }

  @override
  String falcExpSalaryTax(String fy) {
    return 'புதிய வரி முறையின் கீழ் ($fy) ஊழியர் EPF மற்றும் தொழில் வரி கழித்து மதிப்பிடப்பட்டது.';
  }

  @override
  String falcExpDiscountPct(String pct) {
    return 'அசல் MRP மீது $pct% தள்ளுபடி பொருந்தும்.';
  }

  @override
  String falcExpGstMode(String rate, String mode) {
    return 'முறை: $rate% GST உடன் $mode.';
  }

  @override
  String falcExpLeavePolicy(String days) {
    return 'நிறுவனக் கொள்கையின்படி (மாதத்திற்கு $days நாட்கள்) கணக்கிடப்பட்டது.';
  }

  @override
  String falcExpCompoundN(String n) {
    return 'A = P × (1 + r/n)^(n×t), ஆண்டுக்கு n = $n கூட்டு காலங்கள்.';
  }

  @override
  String falcExpFoirPct(String pct) {
    return 'தற்போதைய EMI-களுக்குப் பிறகு $pct% FOIR விகிதத்தைக் கருதுகிறது.';
  }

  @override
  String get falcExpHomeAffordFoir =>
      'மொத்த மாதாந்திர வருமானத்தில் 45% வரை வீட்டுக் கடன் EMI-க்கு ஒதுக்குகிறது.';

  @override
  String get falcExpHraRule =>
      'பழைய வரி முறையின் கீழ் 3 சட்டப்பூர்வ நிபந்தனைகளில் குறைந்தபட்சமாக HRA விலக்கு பொருந்தும்.';

  @override
  String get falcExpGratuityFormula =>
      'பணிக்கொடைச் சட்ட சூத்திரம்: (கடைசி அடிப்படை + DA) × (15/26) × நிறைவு ஆண்டுகள் (5+ ஆண்டுகள் தேவை).';

  @override
  String get falcExpTdsNote =>
      'சரியான வரி விகிதத்தை உள்ளிடவும்; பிரிவு வரம்புகள் மற்றும் PAN விதிகள் தானாகச் சரிபார்க்கப்படாது.';

  @override
  String get falcExpCcMinPay =>
      'அறிக்கை இருப்பின் சதவீதம் அல்லது குறைந்தபட்சத் தொகையில் பெரியது கட்டணமாகும். புதிய கொள்முதல்கள் சேர்க்கப்படவில்லை.';

  @override
  String get falcExpSwpNote =>
      'சந்தை சார்ந்த வருமான அனுமானம்; மாத இறுதியில் பணம் எடுக்கப்படும்.';

  @override
  String get falcExpChitNote =>
      'எளிய மதிப்பீடு: உள்ளிடப்பட்ட மாதாந்திர ஈவுத்தொகை முழு காலத்தால் பெருக்கப்பட்டு ஏலத் தள்ளுபடிக்குப் பின் சீட்டுத் தொகையுடன் சேர்க்கப்படுகிறது. தரகர் கமிஷன் தனியாகக் காட்டப்படுகிறது. உண்மையான தொகை திட்டத்திற்கேற்ப மாறுபடும்.';

  @override
  String get falcExpCagrFormula =>
      'CAGR = (இறுதி / தொடக்க)^(1 / ஆண்டுகள்) - 1.';

  @override
  String get falcExpRoiFormula =>
      'ROI = ((இறுதி மதிப்பு - தொடக்க முதலீடு) / தொடக்க முதலீடு) × 100.';

  @override
  String get falcExpNetWorthFormula =>
      'நிகர மதிப்பு = மொத்த சொத்துக்கள் - மொத்த பொறுப்புகள்.';

  @override
  String get falcExpDtiFormula =>
      'DTI = (மொத்த மாதாந்திர கடன் பொறுப்புகள் / மொத்த மாதாந்திர வருமானம்) × 100.';

  @override
  String get tradingDocsHeroTitle => 'சமூக வர்த்தகம் & செல்வ அகாடமி';

  @override
  String get tradingDocsHeroMainValue => '4 நிபுணத்துவ அகாடமிகள்';

  @override
  String get tradingDocsHeroSubtitle =>
      'பங்கு வர்த்தகம், தானியங்கி முதலீடுகள், மியூச்சுவல் ஃபண்டுகள் அல்லது பாதுகாப்பான தங்கப் பத்திரங்களில் தேர்ச்சி பெறுங்கள்';

  @override
  String get tradingDocsBadgeCampus => 'ஒருங்கிணைந்த செல்வ வளாகம்';

  @override
  String get tradingDocsChipModulesLabel => 'பாடத் தொகுதிகள்';

  @override
  String get tradingDocsChipModulesValue => '25 பாடங்கள்';

  @override
  String get tradingDocsChipSandboxLabel => 'வர்த்தக சாண்ட்பாக்ஸ்';

  @override
  String get tradingDocsChipSandboxValue => 'நிகழ்நேர பயிற்சி';

  @override
  String get tradingDocsChipCertLabel => 'சான்றிதழ்';

  @override
  String get tradingDocsChipCertValue => 'SEBI தரநிலை';

  @override
  String get tradingDocsBannerTitle => 'சமூக வர்த்தகம் & நிதி அகாடமிகள்';

  @override
  String get tradingDocsBannerSubtitle =>
      'உங்கள் நிதி கற்றல் பயணத்தை இன்றே தொடங்குங்கள். எளிய படிப்படியான பாடங்களுடன் பங்கு வர்த்தகம், தானியங்கி முதலீடுகள், மியூச்சுவல் ஃபண்டுகள் அல்லது பாதுகாப்பான தங்கப் பத்திரங்களில் தேர்ச்சி பெற கீழே ஒரு பாடத்தைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get tradingDocsCourse1Title => 'நிறுவன வர்த்தக அகாடமி';

  @override
  String get tradingDocsCourse1Badge => 'பங்கு வர்த்தகம்';

  @override
  String get tradingDocsCourse1Desc =>
      'பங்கு விளக்கப்படங்களைப் படிக்கவும், நிறுவன நிதிநிலைகளை பகுப்பாய்வு செய்யவும், எளிய வர்த்தக உத்திகளைக் கற்கவும் 25 பாடங்கள் கொண்ட முழுமையான பயிற்சி.';

  @override
  String get tradingDocsCourse2Title => 'SIP செல்வ உருவாக்கி';

  @override
  String get tradingDocsCourse2Badge => 'SIP & கூட்டு வட்டி';

  @override
  String get tradingDocsCourse2Desc =>
      'முறையான முதலீட்டுத் திட்டங்களை அமைப்பது, மாதந்தோறும் சேமிப்பை தானாக அதிகரிப்பது மற்றும் கூட்டு வட்டி மூலம் இலக்குகளை அடைவது எப்படி என அறிந்துகொள்ளுங்கள்.';

  @override
  String get tradingDocsCourse3Title => 'மியூச்சுவல் ஃபண்ட் மாஸ்டர்கிளாஸ்';

  @override
  String get tradingDocsCourse3Badge => 'மியூச்சுவல் ஃபண்டுகள்';

  @override
  String get tradingDocsCourse3Desc =>
      'சிறந்த செயல்திறன் கொண்ட ஃபண்டுகளைத் தேர்ந்தெடுப்பது, இன்டெக்ஸ் ஃபண்டுகளைப் புரிந்துகொள்வது மற்றும் முதலீட்டுக் கட்டணங்களைக் குறைப்பது குறித்த எளிய பயிற்சி.';

  @override
  String get tradingDocsCourse4Title => 'மாற்று சொத்துக்கள் & கடன் பத்திரங்கள்';

  @override
  String get tradingDocsCourse4Badge => 'தங்கம் & பாதுகாப்பான பத்திரங்கள்';

  @override
  String get tradingDocsCourse4Desc =>
      'பாதுகாப்பான அரசுத் திட்டங்கள், தங்கப் பத்திரங்கள் மற்றும் வாடகை ரியல் எஸ்டேட் மூலம் நிலையான வருமானம் ஈட்டுவதற்கான தொழில்முறை வழிகாட்டி.';

  @override
  String get tradingDocsCourse5Title => 'கிரிப்டோ & Web3 அடிப்படைகள்';

  @override
  String get tradingDocsCourse5Badge => 'கிரிப்டோ & WEB3';

  @override
  String get tradingDocsCourse5Desc =>
      'ஸ்மார்ட் ஒப்பந்தங்கள், பரவலாக்கப்பட்ட பரிவர்த்தனைகள் மற்றும் இந்திய கிரிப்டோ வரி விதிகளை விளக்கும் 25 பாடங்கள் கொண்ட செயல்முறைப் பயிற்சி.';

  @override
  String get tradingDocsCourse6Title => 'பிட்காயின் மாஸ்டர்கிளாஸ்';

  @override
  String get tradingDocsCourse6Badge => 'பிட்காயின் ஹார்ட் மணி';

  @override
  String get tradingDocsCourse6Desc =>
      'பிட்காயின் மைனிங், 21M உச்ச வரம்பு மற்றும் கோல்ட் ஸ்டோரேஜ் வாலட்களை விவரிக்கும் 25 பாடங்கள் கொண்ட தொழில்முறை பாடத்திட்டம்.';

  @override
  String get tradingDocsLaunchTrack => 'கற்றல் பாதையைத் தொடங்கு';

  @override
  String get partnerLaunchTitle => 'பார்ட்னர் லாஞ்ச் டெஸ்க் (PLD)';

  @override
  String get partnerLaunchComingSoon => 'விரைவில் வருகிறது';

  @override
  String get partnerLaunchStayTuned =>
      'காத்திருங்கள்! உற்சாகமான ஒன்று விரைவில் வரவுள்ளது.';

  @override
  String get partnerLaunchRocketSemantic =>
      'மேகங்களிலிருந்து புறப்படும் பச்சை ராக்கெட்';

  @override
  String get falcLblAnnualInterestRate => 'ஆண்டு வட்டி விகிதம் (%)';

  @override
  String get falcLblAnnualRate => 'ஆண்டு விகிதம் (%)';

  @override
  String get falcLblInterestRatePaPct => 'வட்டி விகிதம் (% ஆ.)';

  @override
  String get falcLblInterestRate => 'வட்டி விகிதம்';

  @override
  String get falcLblCagrPct => 'CAGR %';

  @override
  String get falcLblRoiPct => 'ROI %';

  @override
  String get falcLblCompoundInterest => 'கூட்டு வட்டி';

  @override
  String get falcLblSimpleInterest => 'தனி வட்டி';

  @override
  String get falcLblEstMarketReturns => 'மதிப்பிடப்பட்ட சந்தை வருமானம்';

  @override
  String get falcLblEstMaturityValue => 'மதிப்பிடப்பட்ட முதிர்வு மதிப்பு';

  @override
  String get falcLblEstMonthlyPayment => 'மதிப்பிடப்பட்ட மாதாந்திர கட்டணம்';

  @override
  String get falcLblExistingEmis => 'தற்போதைய EMIகள்';

  @override
  String get falcLblFinancialYear => 'நிதி ஆண்டு';

  @override
  String get falcLblGrossAnnualIncome => 'மொத்த ஆண்டு வருமானம்';

  @override
  String get falcLblGstPct => 'ஜிஎஸ்டி (%)';

  @override
  String get falcLblGstExclusive => 'ஜிஎஸ்டி தவிர்த்து';

  @override
  String get falcLblGstInclusive => 'ஜிஎஸ்டி உட்பட';

  @override
  String get falcLblInvestedAmount => 'முதலீடு செய்த தொகை';

  @override
  String get falcLblMonthlyContribution => 'மாதாந்திர பங்களிப்பு';

  @override
  String get falcLblMonthlyNetIncome => 'மாதாந்திர நிகர வருமானம்';

  @override
  String get falcLblNetWorth => 'நிகர மதிப்பு';

  @override
  String get falcLblNewRegime => 'புதிய முறை';

  @override
  String get falcLblOldRegime => 'பழைய முறை';

  @override
  String get falcLblOutstandingBalance => 'நிலுவை இருப்பு';

  @override
  String get falcLblPaymentMethod => 'கட்டண முறை';

  @override
  String get falcLblProjBalAfter30 =>
      '30 நாட்களுக்குப் பிறகு கணிக்கப்பட்ட இருப்பு';

  @override
  String get falcLblRemainingBalance => 'மீதமுள்ள இருப்பு';

  @override
  String get falcLblTaxAmount => 'வரி தொகை';

  @override
  String get falcLblTaxRegime => 'வரி முறை';

  @override
  String get falcLblTaxableIncome => 'வரி விதிக்கப்படும் வருமானம்';

  @override
  String get falcLblTotalAmount => 'மொத்த தொகை';

  @override
  String get falcLblTotalGrowth => 'மொத்த வளர்ச்சி';

  @override
  String get falcLblTotalInterestEarned => 'ஈட்டிய மொத்த வட்டி';

  @override
  String get falcLblTotalSavings => 'மொத்த சேமிப்பு';

  @override
  String get falcLblYearsToRetirement => 'ஓய்வுக்கு உள்ள ஆண்டுகள்';

  @override
  String get falcOptDeductedFromLoanAmt => 'கடன் தொகையிலிருந்து கழிக்கப்படும்';

  @override
  String get falcOptChargesPaidSep => 'கட்டணங்கள் தனியாக செலுத்தப்படும்';

  @override
  String get falcExpAnnualDedExceedCtc =>
      'ஆண்டு கழிவுகள் ஆண்டு CTC-ஐ விட அதிகமாக உள்ளன.';

  @override
  String get falcExpChargesExceedLoan =>
      'கட்டணங்கள் கடன் தொகையை விட அதிகமாக உள்ளன.';

  @override
  String get falcExpDiscountsExceedOrig =>
      'தள்ளுபடி அசல் விலையை விட அதிகமாக இருக்க முடியாது.';

  @override
  String get falcExpMinPayNoCover =>
      'குறைந்தபட்ச கட்டணம் வட்டியை ஈடுசெய்யாது; இருப்பு குறையாது.';

  @override
  String get falcExpMonthlyPayExceedInt =>
      'மாதாந்திர கட்டணம் முதல் மாத வட்டியை விட அதிகமாக இருக்க வேண்டும்.';

  @override
  String get falcExpRetireGtCurrent =>
      'ஓய்வு பெறும் வயது தற்போதைய வயதை விட அதிகமாக இருக்க வேண்டும்.';

  @override
  String get falcExpClearWithin100Yrs =>
      'இந்த கட்டணம் 100 ஆண்டுகளுக்குள் இருப்பை தீர்க்காது.';

  @override
  String get falcExpUnpaidExceedWorking =>
      'சம்பளமில்லா விடுப்பு நாட்கள் மாத வேலை நாட்களை விட அதிகமாக இருக்க முடியாது.';

  @override
  String get falcExpEpfConstBasic =>
      'நிலையான அடிப்படை சம்பளம் மற்றும் EPFO அறிவித்த ஆண்டு வட்டி விகிதத்தை கருதுகிறது.';

  @override
  String get falcExpConstAprNoFees =>
      'நிலையான APR, புதிய கொள்முதல் அல்லது தாமதக் கட்டணம் இல்லை.';

  @override
  String get falcExpDirectHike =>
      'தற்போதைய மாதாந்திர/ஆண்டு சம்பளத்தில் நேரடி சதவீத உயர்வு.';

  @override
  String get falcExpEstActualDiffer =>
      'மதிப்பிடப்பட்ட முடிவு; உண்மையான விதிமுறைகள் மற்றும் முழுமையாக்கல் மாறுபடலாம்.';

  @override
  String get falcExpGrowthVary =>
      'மாதிரி வளர்ச்சி மதிப்பீடு. உண்மையான வருமானம் மாறுபடலாம்.';

  @override
  String get falcExpNpsVerify =>
      'மாதிரி NPS கணக்கீடு. பொருந்தக்கூடிய NPS விதிகளை சரிபார்க்கவும்.';

  @override
  String get falcExpProcFeeTax =>
      'செயலாக்கக் கட்டணத்திற்கு மட்டுமே வரி விதிக்கப்படுகிறது. பிற கட்டணங்கள் உள்ளிட்டபடி சேர்க்கப்படும்; கடன் வழங்குநரைப் பொறுத்து அவற்றின் வரி முறை மாறுபடலாம்.';

  @override
  String get falcExpUtilExceed100 =>
      'இருப்பு ஒதுக்கப்பட்ட வரம்பை மீறினால் பயன்பாடு 100%-ஐ தாண்டலாம்.';

  @override
  String falcExpFdCompoundedN(String n) {
    return 'நிலையான வைப்பு வருமானம் ஆண்டுக்கு $n முறை கூட்டப்படுகிறது (பொருந்தினால் TDS-க்கு முன்).';
  }

  @override
  String get finProCancel => 'ரத்து செய்';

  @override
  String get finProSend => 'அனுப்பு';

  @override
  String get finProIcaiTitle => 'ICAI உறுப்பினர் சான்றுகளைச் சரிபார்க்கவும்';

  @override
  String get finProIcaiSubtitle =>
      'நிறுவன CA அங்கீகாரத்திற்காக உங்கள் அதிகாரப்பூர்வ உறுப்பினர் பதிவுகளைச் சமர்ப்பிக்கவும்.';

  @override
  String get finProIcaiSubmittedMsg =>
      'நிறுவன சரிபார்ப்பிற்காக ICAI சான்றுகள் வெற்றிகரமாகச் சமர்ப்பிக்கப்பட்டன.';

  @override
  String get finProIcaiFullName => 'CA முழுப் பெயர்';

  @override
  String get finProIcaiFullNameHint => 'எ.கா. CA ராஜேஷ் சர்மா';

  @override
  String get finProIcaiFirmName => 'நிறுவனம் / பயிற்சி பெயர்';

  @override
  String get finProIcaiFirmNameHint => 'எ.கா. சர்மா & அசோசியேட்ஸ் LLP';

  @override
  String get finProIcaiMembershipNo => 'ICAI உறுப்பினர் / பதிவு எண்';

  @override
  String get finProIcaiEmail => 'தொழில்முறை மின்னஞ்சல்';

  @override
  String get finProIcaiCopLabel => 'பயிற்சி சான்றிதழ் (COP)';

  @override
  String get finProIcaiDesignationLabel => 'உறுப்பினர் பதவி';

  @override
  String get finProIcaiChapterLabel => 'ICAI பிராந்திய கவுன்சில் அத்தியாயம்';

  @override
  String get finProIcaiAddressLabel => 'தொழில்முறை அலுவலக முகவரி';

  @override
  String get finProIcaiAddressHint =>
      'பதிவுசெய்யப்பட்ட பயிற்சி முகவரி, நகரம், மாநிலம் மற்றும் பின்கோடை உள்ளிடவும்...';

  @override
  String get finProIcaiSubmitShort => 'சரிபார்ப்பைச் சமர்ப்பி';

  @override
  String get finProIcaiSubmitFull => 'ICAI சரிபார்ப்பிற்குச் சமர்ப்பிக்கவும்';

  @override
  String get finProCopActive => 'செயலில்';

  @override
  String get finProCopInactive => 'செயலற்றது';

  @override
  String get finProCopApplied => 'விண்ணப்பிக்கப்பட்டது';

  @override
  String get finProCopUnderRenewal => 'புதுப்பித்தலில் உள்ளது';

  @override
  String get finProDesigAca => 'இணை உறுப்பினர் (ACA)';

  @override
  String get finProDesigFca => 'சக உறுப்பினர் (FCA)';

  @override
  String get finProErrFullName => 'உங்கள் CA முழுப் பெயரை உள்ளிடவும்.';

  @override
  String get finProErrRegNo =>
      'சரியான 6-இலக்க ICAI உறுப்பினர் / பதிவு எண்ணை உள்ளிடவும்.';

  @override
  String get finProErrFirmName => 'உங்கள் நிறுவனம் / பயிற்சி பெயரை உள்ளிடவும்.';

  @override
  String get finProErrProfEmail =>
      'சரியான அதிகாரப்பூர்வ தொழில்முறை மின்னஞ்சலை உள்ளிடவும்.';

  @override
  String get finProRegisterClientTitle =>
      'புதிய வரி செலுத்துவோர் வாடிக்கையாளரைப் பதிவு செய்';

  @override
  String get finProTaxpayerFullName => 'வரி செலுத்துவோர் முழுப் பெயர்';

  @override
  String get finProEmailAddressUpper => 'மின்னஞ்சல் முகவரி';

  @override
  String get finProTaxRegimeUpper => 'வரி முறை';

  @override
  String get finProNewTaxRegime => 'புதிய வரி முறை';

  @override
  String get finProOldTaxRegime => 'பழைய வரி முறை';

  @override
  String get finProEstAnnualIncome => 'மதிப்பிடப்பட்ட ஆண்டு வருமானம் (₹)';

  @override
  String get finProRegisterClientBtn => 'வாடிக்கையாளரைப் பதிவு செய்';

  @override
  String get finProRequestDocTitle =>
      'வரி செலுத்துவோரிடமிருந்து ஆவணம் கோருங்கள்';

  @override
  String get finProSelectClientUpper => 'வாடிக்கையாளரைத் தேர்ந்தெடு';

  @override
  String get finProSelectClientPlaceholder =>
      'வாடிக்கையாளரைத் தேர்ந்தெடுக்கவும்...';

  @override
  String get finProRequestTitleUpper => 'கோரிக்கை தலைப்பு';

  @override
  String get finProRequestTitleHint => 'எ.கா. Form 16 Q4, Q1 GST லெட்ஜர்...';

  @override
  String get finProDescInstructionsUpper => 'விளக்கம் / வழிமுறைகள்';

  @override
  String get finProDescInstructionsHint =>
      'வாடிக்கையாளருக்கான வழிமுறைகளை விவரிக்கவும்...';

  @override
  String get finProDocCategoryUpper => 'ஆவண வகை';

  @override
  String get finProPriorityUpper => 'முன்னுரிமை';

  @override
  String get finProPriorityLow => 'குறைவு';

  @override
  String get finProPriorityMedium => 'நடுத்தரம்';

  @override
  String get finProPriorityHigh => 'அதிகம்';

  @override
  String get finProPriorityCritical => 'முக்கியமானது';

  @override
  String get finProDocRequestIssued =>
      'ஆவணக் கோரிக்கை வெற்றிகரமாக வெளியிடப்பட்டது.';

  @override
  String get finProIssueRequestBtn => 'கோரிக்கையை வெளியிடு';

  @override
  String get finProVerifyInvoiceHeader =>
      'விற்பனையாளர் விலைப்பட்டியலைச் சரிபார்க்கவும்';

  @override
  String get finProVendorGstin => 'விற்பனையாளர் GSTIN';

  @override
  String get finProVendorName => 'விற்பனையாளர் பெயர்';

  @override
  String get finProInvoiceTotalInr => 'விலைப்பட்டியல் மொத்த தொகை (INR)';

  @override
  String get finProGstRatePct => 'GST விகிதம் %';

  @override
  String get finProMatchGstr2b => 'GSTR-2B பொருத்து';

  @override
  String get finProSettleReconciliationBtn => 'சமரச நிலையைத் தீர்க்கவும்';

  @override
  String get finProInviteTeamTitle => 'புதிய குழு உறுப்பினரை அழைக்கவும்';

  @override
  String get finProEmailMailIdUpper => 'மின்னஞ்சல் முகவரி (மெயில் ஐடி)';

  @override
  String get finProProposedRoleUpper => 'பரிந்துரைக்கப்பட்ட பங்கு / பதவி';

  @override
  String get finProSendInvitationBtn => 'அழைப்பை அனுப்பு';

  @override
  String get finProErrValidEmail => 'சரியான மின்னஞ்சல் முகவரியை உள்ளிடவும்.';

  @override
  String finProInvitationSentTo(String email) {
    return '$email க்கு அழைப்பு அனுப்பப்பட்டது';
  }

  @override
  String get finProAssignTaskTitle => 'பயிற்சி செயல்பாட்டுப் பணியை ஒதுக்கவும்';

  @override
  String get finProOwnerEmailLabel =>
      'வணிக உரிமையாளர் மின்னஞ்சல் (ஒத்திசைவு & அறிவிப்புக்கு) *';

  @override
  String get finProTaskDescTitleUpper => 'பணி விளக்கத் தலைப்பு';

  @override
  String get finProTaskDescHint =>
      'ரிட்டர்ன் வரைவு, முதலீட்டு விலக்குகளைச் சரிபார்க்கவும்...';

  @override
  String get finProDueDateUpper => 'கடைசி தேதி';

  @override
  String get finProRequireDocUpload =>
      'வாடிக்கையாளரிடமிருந்து ஆவணப் பதிவேற்றம் தேவை';

  @override
  String get finProAssignTaskBtn => 'பணியை ஒதுக்கு';

  @override
  String finProTaskAssignedNamed(String title, String client) {
    return '\"$title\" செயல்பாட்டுப் பணி $client க்கு வெற்றிகரமாக ஒதுக்கப்பட்டது.';
  }

  @override
  String finProTaskAssignedGeneric(String client) {
    return 'செயல்பாட்டுப் பணி $client க்கு வெற்றிகரமாக ஒதுக்கப்பட்டது.';
  }

  @override
  String get finProFintechChecklistTitle =>
      'FIN-PRO ஒதுக்கிய இணக்கச் சரிபார்ப்புப் பட்டியல்';

  @override
  String get finProFintechChecklistDesc =>
      'இவை உங்கள் இணைக்கப்பட்ட FIN-PRO மூலம் உங்கள் கணக்கிற்கு ஒதுக்கப்பட்ட நேரடி இணக்கம் மற்றும் தணிக்கை நடவடிக்கைகளாகும். நிகழ்நேரத்தில் நிலையை ஒத்திசைக்க அவற்றை \'முடிந்தது\' அல்லது \'செயல்பாட்டில்\' எனக் குறிக்கவும்.';

  @override
  String get finProTaskDetailsUpper => 'பணி விவரங்கள்';

  @override
  String get finProFilingStatusActionUpper => 'தாக்கல் நிலை / நடவடிக்கை';

  @override
  String get finProUploadedLabel => 'பதிவேற்றப்பட்டது';

  @override
  String get finProAccountantConnection => 'கணக்காளர்\nஇணைப்பு';

  @override
  String get finProConnectedBadge => 'இணைக்கப்பட்டது';

  @override
  String finProAuthAccountantPartner(String date) {
    return 'அங்கீகரிக்கப்பட்ட கணக்காளர் கூட்டாளர் • $date முதல் இணைக்கப்பட்டது';
  }

  @override
  String get finProSecurityClearanceTitle =>
      'பாதுகாப்பு அனுமதி & பகிரப்பட்ட சலுகைகள்:';

  @override
  String get finProPrivGstTitle => 'GST & வரிப் பதிவுகளைச் சரிபார்க்கவும்';

  @override
  String get finProPrivGstSub =>
      'உள்ளீட்டு வரவு & தாக்கல் நிலையைச் சரிபார்க்கிறது';

  @override
  String get finProPrivFraudTitle =>
      'விலைப்பட்டியல்கள் & மோசடி அபாயங்களை ஆய்வு செய்';

  @override
  String get finProPrivFraudSub =>
      'சந்தேகத்திற்குரிய கட்டணங்கள் & மாறுபாடு மதிப்பெண்களைக் குறிக்கும்';

  @override
  String get finProPrivIntlTitle => 'சர்வதேச கணக்குகளை இணைக்கவும்';

  @override
  String get finProPrivIntlSub => 'IFRS / US GAAP அமைப்பு மேப்பிங்';

  @override
  String get finProPrivBankTitle => 'வங்கி ஊட்டப் பரிவர்த்தனைகளைச் சமரசம் செய்';

  @override
  String get finProPrivBankSub => 'உள்வரும் லெட்ஜர் கட்டணங்களைப் பொருத்துகிறது';

  @override
  String get finProPortalCredsTitle =>
      'அரசு & இணக்க போர்டல் சான்றுகள் (தனிப்பட்ட பகிர்வு)';

  @override
  String get finProPortalCredsDesc =>
      'நீங்கள் அவற்றைப் பகிரத் தேர்ந்தெடுத்த பிறகே உங்கள் இணைக்கப்பட்ட பட்டயக் கணக்காளர் / தணிக்கையாளர் இந்தச் சான்றுகளை அணுக முடியும்.';

  @override
  String get finProShowPassword => 'கடவுச்சொல்லைக் காட்டு';

  @override
  String get finProStatusLabel => 'நிலை: ';

  @override
  String get finProSharedWithCa => 'CA உடன் பகிரப்பட்டது';

  @override
  String get finProNotShared => 'பகிரப்படவில்லை';

  @override
  String finProSaveSharePortal(String portal) {
    return 'சேமித்து CA உடன் $portal பகிரவும்';
  }

  @override
  String get finProPortalsSupportedTitle =>
      'ஆதரிக்கப்படும் இணக்கம் & வரி போர்டல்கள்';

  @override
  String get finProPaymentHistoryTitle => 'தொழில்முறை சேவை கட்டண வரலாறு';

  @override
  String get finProNoPaymentHistory =>
      'இதுவரை கட்டண வரலாறு எதுவும் பதிவு செய்யப்படவில்லை.';

  @override
  String get finProChatHint =>
      'உங்கள் FIN-PRO கூட்டாளருக்கு உங்கள் செய்தியைத் தட்டச்சு செய்க...';

  @override
  String get finProIcaiAuditTitle => 'ICAI சான்று தணிக்கை & சரிபார்ப்பு';

  @override
  String get finProIcaiAuditSubtitle =>
      'FIN-PRO தொகுப்பிற்கான சட்டப்பூர்வ பட்டயக் கணக்காளர் பதிவு சரிபார்ப்பு';

  @override
  String get finProIcaiCopStatusLabel => 'பயிற்சி சான்றிதழ் (COP) நிலை';

  @override
  String get finProIcaiDesigClassLabel => 'பதவி / வகைப்பாடு';

  @override
  String get finProIcaiJurisdictionLabel => 'பிராந்திய கவுன்சில் அதிகார வரம்பு';

  @override
  String get finProIcaiRegOfficeLabel => 'பதிவுசெய்யப்பட்ட அலுவலக முகவரி';

  @override
  String get finProIcaiRegOfficeHint =>
      'ICAI பதிவுகளின்படி நிறுவனம் அல்லது பயிற்சியின் பதிவுசெய்யப்பட்ட முகவரியை உள்ளிடவும்';

  @override
  String get finProIcaiSubmitInstitutional =>
      'நிறுவன சரிபார்ப்பிற்குச் சமர்ப்பிக்கவும்';

  @override
  String get finProCopActiveValid => 'செயலில் (செல்லுபடியாகும் COP உள்ளது)';

  @override
  String get finProCopInactiveTransfer => 'செயலற்றது / மாற்றத்தில் உள்ளது';

  @override
  String get finProTabHome => 'முகப்பு';

  @override
  String get finProTabClients => 'வாடிக்கையாளர்கள்';

  @override
  String get finProTabTasks => 'பணிகள்';

  @override
  String get finProTabTeams => 'குழுக்கள்';

  @override
  String get finProTabTimeTracking => 'நேரக் கண்காணிப்பு';

  @override
  String get finProTabWorkpaper => 'வேலைத்தாள்';

  @override
  String get finProTabSmartVouching => 'ஸ்மார்ட் வவுச்சிங் & மாதிரி';

  @override
  String get finProTabFixedAsset => 'நிலையான சொத்து & தேய்மானம்';

  @override
  String get finProTabDirectBrs => 'நேரடி வங்கி BRS இயந்திரம்';

  @override
  String get finProTabRuleBook => 'விதிப் புத்தகம்';

  @override
  String get finProTabConsult => 'ஆலோசனை';

  @override
  String get finProTabReports => 'அறிக்கைகள்';

  @override
  String get finProTabSeniorCa => 'மூத்த CA';

  @override
  String get finProTabTaxAuditor => 'வரி தணிக்கையாளர்';

  @override
  String get finProHeroTitle => 'தணிக்கையாளர் & ஆலோசனை பணியிடம்';

  @override
  String get finProHeroSubtitle =>
      'சட்டப்பூர்வ & வரி தணிக்கை தொகுதிகள் மற்றும் ICAI டிஜிட்டல் வேலைத்தாள்கள்';

  @override
  String get finProBadgeIcaiVerified => 'ICAI சரிபார்க்கப்பட்டது';

  @override
  String get finProBadgeActivePractice => 'செயலில் உள்ள பயிற்சி';

  @override
  String get finProComplianceScore => 'இணக்க மதிப்பெண்';

  @override
  String get finProStatutoryTrackers => 'சட்டப்பூர்வ கண்காணிப்பிகள்';

  @override
  String get finProClientPortfolios => 'வாடிக்கையாளர் போர்ட்ஃபோலியோக்கள்';

  @override
  String get finProIcaiDetailsBtn => 'ICAI விவரங்கள்';

  @override
  String get finProVerifyIcaiBtn => 'ICAI சரிபார்க்கவும்';

  @override
  String get finProAddClientBtn => 'வாடிக்கையாளரைச் சேர்';

  @override
  String get finProHeroBanner => 'FIN-PRO நிறுவன ஆலோசனை பணியிடம்';

  @override
  String get finProActiveAuditsLabel => 'செயலில் உள்ள இணக்கத் தணிக்கைகள்';

  @override
  String get finProSigningPartner => 'கையொப்பமிடும் கூட்டாளர் / தணிக்கையாளர்';

  @override
  String get finProIcaiAccreditedBadge => 'ICAI அங்கீகரிக்கப்பட்டது';

  @override
  String get finProVerificationRequiredBadge => 'சரிபார்ப்பு தேவை';

  @override
  String get finProVerifyIcaiPrompt =>
      'தானியங்கி UDIN உருவாக்கம் மற்றும் சட்டப்பூர்வ மின்-தாக்கலை இயக்க ICAI உறுப்பினர் & COP ஐச் சரிபார்க்கவும்.';

  @override
  String get finProVerifyIcaiCredsBtn => 'ICAI சான்றுகளைச் சரிபார்க்கவும்';

  @override
  String get finProCredsVerifiedBtn => 'சான்றுகள் சரிபார்க்கப்பட்டன';

  @override
  String get finProStatTotalClients => 'மொத்த பயிற்சி வாடிக்கையாளர்கள்';

  @override
  String get finProStatActiveTaxpayers =>
      'செயலில் உள்ள வரி செலுத்துவோர் போர்டல்';

  @override
  String get finProStatAwaitingUploads =>
      'வாடிக்கையாளர் பதிவேற்றங்களுக்காகக் காத்திருக்கிறது';

  @override
  String get finProStatOutboundPending =>
      'வெளிச்செல்லும் கோரிக்கைகள் நிலுவையில்';

  @override
  String get finProStatOpenTasks => 'திறந்த இணக்கப் பணிகள்';

  @override
  String get finProStatChecklistItems =>
      'தாக்கல் சரிபார்ப்புப் பட்டியல் உருப்படிகள்';

  @override
  String get finProStatTimesheetRecords => 'நேரத்தாள் பதிவுகள்';

  @override
  String get finProStatLoggedBlocks => 'பதிவுசெய்யப்பட்ட ஆலோசனைத் தொகுதிகள்';

  @override
  String get finProQuickActionsTitle => 'விரைவு பயிற்சி நடவடிக்கைகள்';

  @override
  String get finProQuickAddClient => 'புதிய பயிற்சி வாடிக்கையாளரைச் சேர்';

  @override
  String get finProQuickRequestDoc => 'வாடிக்கையாளர் ஆவணம் கோரு';

  @override
  String get finProQuickCreateTask => 'செயல்பாட்டுப் பணியை உருவாக்கு';

  @override
  String get finProActivateFinPro => 'FIN-PRO ஐ இயக்கு';

  @override
  String get finProSelectPlanPrompt =>
      'இயக்க ஒரு FIN-PRO சந்தா திட்டத்தைத் தேர்ந்தெடுக்கவும்:';

  @override
  String get finProActivateBtn => 'இயக்கு';

  @override
  String get finProRunComplianceScan => 'இணக்க ஸ்கேனை இயக்கு';

  @override
  String get finProRunScanBtn => 'ஸ்கேன் இயக்கு';

  @override
  String get finProNoClientsScan =>
      'இணக்க ஸ்கேன் இயக்க இணைக்கப்பட்ட வாடிக்கையாளர்கள் இல்லை.';

  @override
  String get finProNoIssuesDetected =>
      'இணக்கச் சிக்கல்கள் எதுவும் கண்டறியப்படவில்லை.';

  @override
  String get finProCloseBtn => 'மூடு';

  @override
  String get finProBackToTeams => 'குழுக்களுக்குத் திரும்பு';

  @override
  String get finProTeamInvitationsTitle => 'குழு அழைப்புகள் & கோரிக்கைகள்';

  @override
  String get finProTeamInvitationsSub =>
      'சேரக் கோரிக்கைகளை ஏற்கவும் அல்லது நிலுவையில் உள்ள அழைப்புகளைக் கண்காணிக்கவும்.';

  @override
  String get finProNoPendingRequests => 'நிலுவையில் உள்ள கோரிக்கைகள் இல்லை';

  @override
  String get finProNoPendingRequestsSub =>
      'அனைத்து குழு அழைப்புகள் மற்றும் உறுப்பினர் கோரிக்கைகளும் முழுமையாகச் செயலாக்கப்பட்டன.';

  @override
  String get finProIncomingInvitations => 'உள்வரும் அழைப்புகள்';

  @override
  String get finProOutgoingInvitations => 'வெளிச்செல்லும் அழைப்புகள்';

  @override
  String get finProAcceptBtn => 'ஏற்றுக்கொள்';

  @override
  String get finProDeclineBtn => 'நிராகரி';

  @override
  String get finProRevokeBtn => 'திரும்பப் பெறு';

  @override
  String get finProInvitationAccepted => 'அழைப்பு ஏற்கப்பட்டது';

  @override
  String get finProInvitationDeclined => 'அழைப்பு நிராகரிக்கப்பட்டது';

  @override
  String get finProInvitationRevoked => 'அழைப்பு திரும்பப் பெறப்பட்டது';

  @override
  String get finProReportsTitle => 'தாக்கல் இணக்கம் & முதன்மைத் தாள்கள்';

  @override
  String get finProCompileMasterBtn => 'முதன்மை தணிக்கைத் தாளைத் தொகுக்கவும்';

  @override
  String get finProNoClientsInDb =>
      'பணியிட தரவுத்தளத்தில் பயிற்சி வாடிக்கையாளர்கள் யாரும் பதிவு செய்யப்படவில்லை.';

  @override
  String get subHeaderTitle => 'சந்தா & பில்லிங்';

  @override
  String get subHeaderSubtitle =>
      'உங்கள் சந்தா, அம்சங்கள் மற்றும் பில்லிங் வரலாற்றை நிர்வகிக்கவும்.';

  @override
  String get subAnnualBillingCycle => 'ஆண்டு பில்லிங் சுழற்சி';

  @override
  String get subMonthlyBillingCycle => 'மாதாந்திர பில்லிங் சுழற்சி';

  @override
  String get subActiveUpper => 'செயலில்';

  @override
  String get subLoading => 'ஏற்றுகிறது...';

  @override
  String get subFreePlan => 'இலவசத் திட்டம்';

  @override
  String get subConnectAccountPrompt =>
      'உங்கள் செயலில் உள்ள சந்தா விவரங்களைப் பார்க்க உங்கள் கணக்கை இணைக்கவும்.';

  @override
  String subIncludedViaBundle(String plan, String email) {
    return '$plan தொகுப்பு வழியாக சேர்க்கப்பட்டது ($email).';
  }

  @override
  String subActiveForUser(String user, String tier) {
    return '$user ($tier) க்கு செயலில் உள்ளது.';
  }

  @override
  String get subNextRenewalUpper => 'அடுத்த புதுப்பித்தல்';

  @override
  String get subSubscriptionUpper => 'சந்தா';

  @override
  String get subActivePlanPrefix => 'செயலில் உள்ள திட்டம்:  ';

  @override
  String get subPaymentNotConfirmedTitle => 'கட்டணம் உறுதிப்படுத்தப்படவில்லை';

  @override
  String get subOrderNotFoundDefault =>
      'Cliks ஆல் இந்த ஆர்டர் அல்லது அதன் சரிபார்ப்பு முனையத்தைக் கண்டறிய முடியவில்லை (HTTP 404). மீண்டும் பணம் செலுத்தும் முன் உங்கள் ஆர்டர் குறிப்பை வைத்து ஆதரவைத் தொடர்பு கொள்ளவும்.';

  @override
  String get subRecheckStatus => 'நிலையை மீண்டும் சரிபார்';

  @override
  String subPlanActivated(String plan) {
    return 'திட்டம் இயக்கப்பட்டது: $plan';
  }

  @override
  String subPaymentStatusPendingMsg(String orderId, String status) {
    return 'ஆர்டர் $orderId க்கான கட்டணம் தற்போது \"$status\" நிலையில் உள்ளது. புதிய கட்டணம் இல்லாமல் மீண்டும் சரிபார்க்க நிலையை மீண்டும் சரிபார் என்பதைத் தட்டவும்.';
  }

  @override
  String subCouldNotConfirmOrder(String orderId, String statusSuffix) {
    return 'Cliks ஆல் ஆர்டர் $orderId$statusSuffix ஐ உறுதிப்படுத்த முடியவில்லை. மீண்டும் பணம் செலுத்தாமல் சரிபார்ப்பை மீண்டும் முயற்சிக்க நிலையை மீண்டும் சரிபார் என்பதைத் தட்டவும்.';
  }

  @override
  String subIncompleteCashfreeSession(String orderId) {
    return 'ஆர்டர் $orderId க்கு சேவையகம் முழுமையற்ற Cashfree அமர்வைத் திருப்பியது.';
  }

  @override
  String get subPaymentCancelled => 'கட்டணம் ரத்து செய்யப்பட்டது.';

  @override
  String subCashfreeConnectFailed(String orderId) {
    return 'ஆர்டர் $orderId க்கு Cliks ஆல் Cashfree செக்அவுட்டுடன் இணைக்க முடியவில்லை. மீண்டும் பணம் செலுத்தும் முன் உங்கள் ஆர்டர் குறிப்பை வைத்து ஆதரவைத் தொடர்பு கொள்ளவும்.';
  }

  @override
  String subUpgradePlanTitle(String plan) {
    return 'திட்டத்தை மேம்படுத்து — $plan';
  }

  @override
  String subMonthlyAmountChip(int amount) {
    return 'மாதாந்திரம் (₹$amount)';
  }

  @override
  String subAnnualAmountChip(int amount) {
    return 'ஆண்டு (₹$amount)';
  }

  @override
  String get subCustomerNameLabel => 'வாடிக்கையாளர் பெயர்';

  @override
  String get subCustomerEmailLabel => 'வாடிக்கையாளர் மின்னஞ்சல்';

  @override
  String get subCustomerPhoneLabel => 'வாடிக்கையாளர் தொலைபேசி (10 இலக்கங்கள்)';

  @override
  String subOrderCreated(String orderId) {
    return 'ஆர்டர் உருவாக்கப்பட்டது: $orderId';
  }

  @override
  String subEnvironmentLabel(String env, String mode) {
    return 'சூழல்: $env ($mode)';
  }

  @override
  String get subOpenCashfreePayment => 'Cashfree கட்டணத்தைத் திற';

  @override
  String get subErrFieldsRequired => 'பெயர், மின்னஞ்சல் மற்றும் தொலைபேசி தேவை.';

  @override
  String subCreateOrderAmount(int amount) {
    return 'ஆர்டர் உருவாக்கு (₹$amount)';
  }

  @override
  String subPlanVerifiedMsg(String status, String tier) {
    return 'திட்டம் சரிபார்க்கப்பட்டது ($status): $tier';
  }

  @override
  String get subVerifyActivatePlan => 'திட்டத்தைச் சரிபார்த்து இயக்கு';

  @override
  String get subAllPlansComparison => 'அனைத்து திட்டங்களின் ஒப்பீடு';

  @override
  String get subAllPlansComparisonSub =>
      'முழு 10-வகை அம்ச ஒப்பீட்டை விரிக்க அல்லது சுருக்க கிளிக் செய்யவும்.';

  @override
  String get subAnnualToggle => 'ஆண்டு';

  @override
  String get subSave20 => '20% சேமிப்பு';

  @override
  String get subMonthlyToggle => 'மாதாந்திரம்';

  @override
  String get subPerMonthSlash => ' / மாதம்';

  @override
  String get subPerYearSlash => ' / ஆண்டு';

  @override
  String get subFreeForever => 'என்றென்றும் இலவசம்';

  @override
  String subBilledMonthly(String price) {
    return 'மாதாந்திர கட்டணம் ($price/மாதம்)';
  }

  @override
  String get subProcessing => 'செயலாக்கப்படுகிறது...';

  @override
  String get subYourCurrentPlan => 'உங்கள் தற்போதைய திட்டம்';

  @override
  String get subYourActivePlan => 'உங்கள் செயலில் உள்ள திட்டம்';

  @override
  String get subSwitchToFree => 'இலவசத்திற்கு மாறு';

  @override
  String get subUpgradeYourPlan => 'உங்கள் திட்டத்தை மேம்படுத்துங்கள்';

  @override
  String get subUpgradePlanBtn => 'திட்டத்தை மேம்படுத்து';

  @override
  String get subDowngradeToFreeMsg =>
      'இலவசத்திற்குக் குறைக்க ஆதரவைத் தொடர்பு கொள்ளவும் அல்லது புதுப்பித்தலை ரத்து செய்யவும்.';

  @override
  String get subWhatsIncludedUpper => 'என்ன சேர்க்கப்பட்டுள்ளது';

  @override
  String get subBackToSubscription => 'சந்தாவுக்குத் திரும்பு';

  @override
  String get subPlatformFeatures => 'தள அம்சங்கள்';

  @override
  String get subCompareQuotas =>
      'சரியான ஒதுக்கீடுகள் & அளவுருக்களை ஒப்பிடுங்கள்';

  @override
  String get subBillingHistoryTitle => 'பில்லிங் & அறிக்கை வரலாறு';

  @override
  String get subInvoiceIdUpper => 'விலைப்பட்டியல் ஐடி';

  @override
  String get subBillingDateUpper => 'பில்லிங் தேதி';

  @override
  String get subTierDetailsUpper => 'அடுக்கு விவரங்கள்';

  @override
  String get subStatusUpper => 'நிலை';

  @override
  String get subAmountPaidUpper => 'செலுத்திய தொகை';

  @override
  String get subStatusPaid => 'செலுத்தப்பட்டது';

  @override
  String subSaveAmount(String amount) {
    return '₹$amount சேமிப்பு';
  }

  @override
  String subEquivalentPerMonth(int amount) {
    return '(மாதத்திற்கு ₹$amount க்குச் சமம்)';
  }

  @override
  String get subPlanFree => 'இலவசம்';

  @override
  String get subPlanStandard => 'ஸ்டாண்டர்ட்';

  @override
  String get subPlanGrowth => 'குரோத்';

  @override
  String get subPlanElite => 'எலைட்';

  @override
  String get subPlanFreeWho =>
      'தினசரி வாங்குபவர்கள் மற்றும் சாதாரண செலவு கண்காணிப்பாளர்களுக்கு.';

  @override
  String get subPlanStandardWho =>
      'சுறுசுறுப்பான பட்ஜெட்டர்கள், குடும்பங்கள் மற்றும் அடிக்கடி பில் பிரிப்பவர்களுக்கு.';

  @override
  String get subPlanGrowthWho =>
      'வளரும் முதலீட்டாளர்கள், பவர் பட்ஜெட்டர்கள் மற்றும் டீல் தேடுபவர்களுக்கு.';

  @override
  String get subPlanEliteWho =>
      'செல்வத் திட்டமிடுபவர்கள், செயலில் உள்ள முதலீட்டாளர்கள் மற்றும் SME ஒப்பந்தப் பங்கேற்பாளர்களுக்கு.';

  @override
  String get subAnnualBillStandard =>
      'ஆண்டுக்கு ₹1,188 கட்டணம். ஆண்டுக்கு ₹600 சேமிக்கவும்.';

  @override
  String get subAnnualBillGrowth =>
      'ஆண்டுக்கு ₹2,388 கட்டணம். ஆண்டுக்கு ₹3,600 சேமிக்கவும்.';

  @override
  String get subAnnualBillElite =>
      'ஆண்டுக்கு ₹3,588 கட்டணம். ஆண்டுக்கு ₹4,800 சேமிக்கவும்.';

  @override
  String get subHeroWatchYour => 'உங்கள் ';

  @override
  String get subHeroMoneyWorld => 'பண உலகம்';

  @override
  String get subHeroGrow => ' வளர்வதைப் பாருங்கள்';

  @override
  String subShowCalcsLabel(String tier) {
    return '$tier கால்குலேட்டர்களைக் காட்டு';
  }

  @override
  String subHideCalcsLabel(String tier) {
    return '$tier கால்குலேட்டர்களை மறை';
  }

  @override
  String get subCompareSubtitle =>
      'Free, Standard, Growth மற்றும் Elite ஆகியவற்றில் 10 வகைகள் & 60 அம்சங்களை ஒப்பிடுங்கள்.';

  @override
  String subBilledAnnuallyAt(String price) {
    return 'ஆண்டுக் கட்டணம் $price / ஆண்டு';
  }

  @override
  String get subCellAvailable => 'கிடைக்கிறது';

  @override
  String get subCellLocked => 'பூட்டப்பட்டது';

  @override
  String get subCellBasic => 'அடிப்படை';

  @override
  String get subCellAdvanced => 'மேம்பட்ட';

  @override
  String get subCellFullAccess => 'முழு அணுகல்';

  @override
  String get subCellNotListed => 'பட்டியலிடப்படவில்லை';

  @override
  String get subCatDashboardTracking => 'டாஷ்போர்டு & கண்காணிப்பு';

  @override
  String get subCatInvestments => 'முதலீடுகள்';

  @override
  String get subCatLoansDebt => 'கடன்கள் & கடன்';

  @override
  String get subCatBillsRenewals => 'பில்கள் & புதுப்பித்தல்கள்';

  @override
  String get subCatReports => 'அறிக்கைகள்';

  @override
  String get subCatBanking => 'வங்கிச் சேவை';

  @override
  String get subCatGroupsSplits => 'குழுக்கள் & பிரிவுகள்';

  @override
  String get subCatPlannerWallets => 'திட்டமிடுபவர் & பணப்பைகள்';

  @override
  String get subCatStoreRewards => 'ஸ்டோர் இணைப்புகள் & வெகுமதிகள்';

  @override
  String get subCatAnalyticsExtras => 'பகுப்பாய்வு & கூடுதல்';

  @override
  String get subCatSecuritySupport => 'பாதுகாப்பு & ஆதரவு';

  @override
  String get subFeatDashFree =>
      'டாஷ்போர்டு, பட்ஜெட் திட்டமிடுபவர், அடிப்படை வருமானம்/செலவு கண்காணிப்பு';

  @override
  String get subFeatDashStandard =>
      'டாஷ்போர்டு, பட்ஜெட் திட்டமிடுபவர், முழு வருமானம்/செலவு மேலாண்மை';

  @override
  String get subFeatDashGrowth =>
      'நிதி டாஷ்போர்டு, பட்ஜெட் திட்டமிடுபவர், வருமானம், செலவுகள், பிரிப்பு இலக்குகள்';

  @override
  String get subFeatDashElite =>
      'முழுமையான நிதி டாஷ்போர்டு, பட்ஜெட் திட்டமிடுபவர், முழு வருமானம் & செலவு மேலாண்மை';

  @override
  String get subFeatInvFree => 'முதலீட்டு போர்ட்ஃபோலியோ (மறுசீரமைப்பு தவிர)';

  @override
  String get subFeatInvStandard => '5 முதலீட்டு ஒப்பீடுகள்';

  @override
  String get subFeatInvGrowth => '10 முதலீட்டு ஒப்பீடுகள்';

  @override
  String get subFeatInvElite =>
      'வரம்பற்ற முதலீட்டு ஒப்பீடுகள் & பிரிப்பு இலக்குகள்';

  @override
  String get subFeatLoanFree => 'அடிப்படை கடன் வரைபடம்';

  @override
  String get subFeatLoanStandard => 'கடன் ஸ்னோபால் பகுப்பாய்வு';

  @override
  String get subFeatLoanGrowth => 'மேம்பட்ட கடன் வரைபடம், ஸ்னோபால் & அவலாஞ்ச்';

  @override
  String get subFeatLoanElite =>
      'முழு கடன் மேலாண்மை & கடன் அடைப்பு திட்டமிடுபவர்';

  @override
  String get subFeatBillsFree => 'கைமுறை பில்கள் & புதுப்பித்தல்கள்';

  @override
  String get subFeatBillsStandard =>
      'கைமுறை பில்கள், புதுப்பித்தல்கள், புள்ளி வரலாறு, வாரண்டி வால்ட்';

  @override
  String get subFeatBillsGrowth =>
      'தானியங்கி பில்கள், புதுப்பித்தல்கள், வாரண்டி வால்ட், SpendWise (3 பொருட்கள் வரை)';

  @override
  String get subFeatBillsElite =>
      'தானியங்கி பில்கள், புதுப்பித்தல்கள், வாரண்டி வால்ட், முழு SpendWise';

  @override
  String get subFeatRepFree => 'மாதாந்திர நிதி அறிக்கைகள்';

  @override
  String get subFeatRepStandard => 'தனிப்பயன் அறிக்கைகள், தரவு ஏற்றுமதி';

  @override
  String get subFeatRepGrowth =>
      'மேம்பட்ட அறிக்கைகள், CA வரி தொகுப்பு, புள்ளி வரலாறு ஏற்றுமதி';

  @override
  String get subFeatRepElite =>
      'மேம்பட்ட அறிக்கைகள், CA வரி தொகுப்பு, தரவு ஏற்றுமதி';

  @override
  String get subFeatBankFree => 'வரம்பற்ற பரிவர்த்தனைகள்';

  @override
  String get subFeatBankStandard => '2 வங்கிக் கணக்குகள்';

  @override
  String get subFeatBankGrowth =>
      'கைமுறை சமரசம், 5 வங்கிக் கணக்குகள், குறைந்த இருப்பு எச்சரிக்கைகள்';

  @override
  String get subFeatBankElite =>
      'தானியங்கி சமரசம், மொத்த வவுச்சர் தணிக்கை, 10 வங்கிக் கணக்குகள்';

  @override
  String get subFeatGroupFree => '2 நிதி குழுக்கள், 15 பில் பிரிவுகள்';

  @override
  String get subFeatGroupStandard =>
      '15 நிதி குழுக்கள், வரம்பற்ற பில் பிரிவுகள்';

  @override
  String get subFeatGroupGrowth =>
      'இணைக்கப்பட்ட மக்கள் நெட்வொர்க், வரம்பற்ற குழுக்கள் & பில் பிரிவுகள்';

  @override
  String get subFeatGroupElite =>
      'முழு மக்கள் நெட்வொர்க், வரம்பற்ற குழுக்கள், ஆவணப் பதிவேற்றம் & நினைவூட்டல்களுடன் பிரித்து வசூலி';

  @override
  String get subFeatPlanFree => 'நிதி திட்டமிடுபவர், 5 பிரிப்பு பணப்பைகள்';

  @override
  String get subFeatPlanStandard => 'நிதி திட்டமிடுபவர், 15 பிரிப்பு பணப்பைகள்';

  @override
  String get subFeatPlanGrowth =>
      'நிதி திட்டமிடுபவர், வரம்பற்ற பிரிப்பு பணப்பைகள்';

  @override
  String get subFeatFinProStandard =>
      'FIN-PRO முன்னோட்டம், நிதி கருவிகள், தணிக்கையாளர் அழைப்புகள்';

  @override
  String get subFeatFinProGrowth =>
      'முழு FIN-PRO, நிதி கருவிகள், தணிக்கையாளர் அழைப்புகள்';

  @override
  String get subFeatFinProElite =>
      'முழு FIN-PRO, நிதி கருவிகள், ஆவணப் பதிவிறக்கம், தணிக்கையாளர் அழைப்புகள்';

  @override
  String get subFeatStoreFree =>
      '5 ஸ்டோர் இணைப்புகள், நிலையான பரிந்துரை வெகுமதிகள்';

  @override
  String get subFeatStoreStandard =>
      '10 ஸ்டோர் இணைப்புகள், 1.5× பரிந்துரை வெகுமதிகள்';

  @override
  String get subFeatStoreGrowth =>
      '20 ஸ்டோர் இணைப்புகள், டீல் கிரெடிட்களுடன் 2× பரிந்துரை வெகுமதிகள்';

  @override
  String get subFeatStoreElite =>
      'வரம்பற்ற ஸ்டோர் இணைப்புகள், டீல் கிரெடிட்களுடன் 3× பரிந்துரை வெகுமதிகள்';

  @override
  String get subFeatAnaFree =>
      'அடிப்படை பகுப்பாய்வு, புள்ளி வரலாறு, நாட்காட்டி, குறிப்புகள்';

  @override
  String get subFeatAnaStandard =>
      'நிலையான பகுப்பாய்வு, நாட்காட்டி, குறிப்புகள், விளம்பரமில்லா';

  @override
  String get subFeatAnaGrowth =>
      'மேம்பட்ட பகுப்பாய்வு, நாட்காட்டி, குறிப்புகள், விளம்பரமில்லா';

  @override
  String get subFeatAnaElite =>
      'அனைத்து பகுப்பாய்வு அட்டைகள், புள்ளி வரலாறு, நாட்காட்டி, குறிப்புகள், விளம்பரமில்லா';

  @override
  String get subFeatSecFree => 'SSL/TLS, அடிப்படை ஆதரவு';

  @override
  String get subFeatSecStandard => 'SSL/TLS, முன்னுரிமை ஆதரவு';

  @override
  String get subFeatSecGrowthElite => 'SSL/TLS, பிரத்யேக ஆதரவு';

  @override
  String get plannerSubtitle =>
      'வரவிருக்கும் பரிமாற்றங்கள் & வசூல்களை எளிதாகத் திட்டமிட்டு நிர்வகிக்கவும்.';

  @override
  String get plannerTabPaymentPlanner => 'கட்டணத் திட்டமிடுபவர்';

  @override
  String get plannerTabMyPlans => 'எனது திட்டங்கள்';

  @override
  String get plannerSchedulePayment => 'கட்டணத்தைத் திட்டமிடு';

  @override
  String get plannerEditScheduledPayment => 'திட்டமிட்ட கட்டணத்தைத் திருத்து';

  @override
  String get plannerScheduleNewPayment => 'புதிய கட்டணத்தைத் திட்டமிடு';

  @override
  String get plannerSelectAccountFirst =>
      'முதலில் ஒரு கணக்கைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get plannerPaymentScheduledSuccess =>
      'கட்டணம் வெற்றிகரமாகத் திட்டமிடப்பட்டது.';

  @override
  String get plannerPaymentUpdatedSuccess =>
      'திட்டமிட்ட கட்டணம் புதுப்பிக்கப்பட்டது.';

  @override
  String get plannerActionFailed =>
      'நடவடிக்கை தோல்வியடைந்தது. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get plannerFailedToLoad => 'திட்டமிட்ட கட்டணங்களை ஏற்ற முடியவில்லை.';

  @override
  String get plannerTotalScheduledUpper => 'மொத்த திட்டமிட்டவை';

  @override
  String get plannerTotalSendedUpper => 'மொத்த அனுப்பியவை';

  @override
  String get plannerTotalReceivedUpper => 'மொத்த பெற்றவை';

  @override
  String get plannerPendingTaskUpper => 'நிலுவைப் பணி';

  @override
  String get plannerTotalScheduled => 'மொத்த திட்டமிட்டவை';

  @override
  String get plannerTotalSended => 'மொத்த அனுப்பியவை';

  @override
  String get plannerTotalReceived => 'மொத்த பெற்றவை';

  @override
  String get plannerPendingTask => 'நிலுவைப் பணி';

  @override
  String plannerNPlans(int count) {
    return '$count திட்டங்கள்';
  }

  @override
  String plannerNActive(int count) {
    return '$count செயலில்';
  }

  @override
  String get plannerBannerUpper => 'தொடர் கட்டணத் திட்டமிடுபவர்';

  @override
  String get plannerAutoScheduleUpper => 'தானியங்கி திட்டமிடல்';

  @override
  String get plannerFilterAll => 'அனைத்தும்';

  @override
  String get plannerFilterSend => 'அனுப்பு';

  @override
  String get plannerFilterReceived => 'பெற்றவை';

  @override
  String get plannerSearchSchedules => 'திட்டங்களைத் தேடுங்கள்...';

  @override
  String get plannerMarkPending => 'நிலுவை எனக் குறி';

  @override
  String get plannerMarkCompleted => 'முடிந்தது எனக் குறி';

  @override
  String get plannerStatusUpdated => 'நிலை புதுப்பிக்கப்பட்டது.';

  @override
  String get plannerPaymentDeleted => 'திட்டமிட்ட கட்டணம் நீக்கப்பட்டது.';

  @override
  String get plannerNoScheduledPayments =>
      'திட்டமிட்ட கட்டணங்கள் எதுவும் இல்லை.';

  @override
  String get plannerSelectAccountTitle => 'ஒரு கணக்கைத் தேர்ந்தெடுக்கவும்';

  @override
  String get plannerSelectAccountBody =>
      'திட்டமிட்ட கட்டணங்களை ஏற்றி நிர்வகிக்க மேல் பட்டியில் செயலில் உள்ள கணக்கைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get plannerAccountChangedErr =>
      'செயலில் உள்ள கணக்கு மாறிவிட்டது. தொடர இந்தப் படிவத்தை மீண்டும் திறக்கவும்.';

  @override
  String get plannerFailedToSchedule =>
      'கட்டணத்தைத் திட்டமிட முடியவில்லை. மீண்டும் முயற்சிக்கவும்.';

  @override
  String get plannerIAmSending => 'நான் அனுப்புகிறேன்';

  @override
  String get plannerIAmReceiving => 'நான் பெறுகிறேன்';

  @override
  String get plannerReferenceNameUpper => 'குறிப்புப் பெயர்';

  @override
  String get plannerReferenceNameHint =>
      'எ.கா. மாதாந்திர வாடகை, வாடிக்கையாளர் கட்டணம்';

  @override
  String get plannerAmountInrUpper => 'தொகை (₹)';

  @override
  String get plannerScheduledDateUpper => 'திட்டமிட்ட தேதி';

  @override
  String get plannerAddGoalTitle => 'நிதி இலக்கைச் சேர்';

  @override
  String get plannerGoalTitleLabel => 'இலக்குத் தலைப்பு';

  @override
  String get plannerSaveGoalBtn => 'இலக்கைச் சேமி';

  @override
  String get myPlansSubtitle =>
      'உங்கள் நிதித் திட்டங்களை ஒரே இடத்தில் உருவாக்கி, நிர்வகித்து கண்காணிக்கவும்.';

  @override
  String get myPlansLocalNotice =>
      'திட்டங்கள் தற்போது இந்தச் சாதனத்தில் சேமிக்கப்பட்டுள்ளன.';

  @override
  String get myPlansAddPlan => 'திட்டத்தைச் சேர்';

  @override
  String get myPlansEditPlan => 'திட்டத்தைத் திருத்து';

  @override
  String get myPlansDeletePlan => 'திட்டத்தை நீக்கு';

  @override
  String get myPlansEnterPlanName => 'திட்டத்தின் பெயரை உள்ளிடவும்.';

  @override
  String get myPlansTotalPlansUpper => 'மொத்த திட்டங்கள்';

  @override
  String get myPlansTotalBudgetUpper => 'மொத்த திட்டமிட்ட பட்ஜெட்';

  @override
  String get myPlansTotalSavedUpper => 'மொத்த சேமிப்பு';

  @override
  String get myPlansTotalPaidUpper => 'மொத்த செலுத்திய தொகை';

  @override
  String get myPlansCompletedUpper => 'முடிந்த திட்டங்கள்';

  @override
  String get myPlansRemainingUpper => 'மீதமுள்ள தேவைப்படும் நிதி';

  @override
  String get myPlansEmptyInitial =>
      'இன்னும் திட்டங்கள் இல்லை. தொடங்க திட்டத்தைச் சேர் என்பதைத் தேர்ந்தெடுக்கவும்.';

  @override
  String get myPlansEmptyFiltered =>
      'உங்கள் தற்போதைய தேடல் அல்லது வடிப்பான்களுடன் பொருந்தும் திட்டங்கள் இல்லை.';

  @override
  String get myPlansSearchHint => 'திட்டங்களைத் தேடு';

  @override
  String get myPlansAllCategories => 'அனைத்து வகைகளும்';

  @override
  String get myPlansAllStatuses => 'அனைத்து நிலைகளும்';

  @override
  String get myPlansCatEducation => 'கல்வி';

  @override
  String get myPlansCatWedding => 'திருமணம்';

  @override
  String get myPlansCatTravel => 'பயணம்';

  @override
  String get myPlansCatHealthcare => 'சுகாதாரம்';

  @override
  String get myPlansCatHome => 'வீடு';

  @override
  String get myPlansStatusUpcoming => 'வரவிருக்கும்';

  @override
  String get myPlansStatusInProgress => 'செயல்பாட்டில்';

  @override
  String get myPlansStatusCompleted => 'முடிந்தது';

  @override
  String get myPlansPlannedBudget => 'திட்டமிட்ட பட்ஜெட்';

  @override
  String get myPlansSaved => 'சேமித்தது';

  @override
  String get myPlansRemaining => 'மீதமுள்ளது';

  @override
  String myPlansPctReady(String pct) {
    return '$pct% தயார்';
  }

  @override
  String get myPlansReset => 'மீட்டமை';

  @override
  String get myPlansSavePlan => 'திட்டத்தைச் சேமி';

  @override
  String get myPlansPlanDetails => 'திட்ட விவரங்கள்';

  @override
  String get myPlansPlanName => 'திட்டத்தின் பெயர்';

  @override
  String get myPlansNameYourPlan => 'உங்கள் திட்டத்திற்குப் பெயரிடுங்கள்';

  @override
  String get myPlansCategory => 'வகை';

  @override
  String get myPlansTargetDate => 'இலக்கு தேதி';

  @override
  String get myPlansOptionalTargetDate => 'விருப்ப இலக்கு தேதி';

  @override
  String get myPlansStatus => 'நிலை';

  @override
  String get myPlansNotesOptional => 'குறிப்புகள் (விருப்பம்)';

  @override
  String get myPlansNotesHint =>
      'உங்கள் திட்டத்தைப் பற்றிய விவரங்களைச் சேர்க்கவும்';

  @override
  String get myPlansPaymentsFunding => 'கட்டணங்கள் & நிதி';

  @override
  String get myPlansCalcSummary => 'கணக்கீட்டுச் சுருக்கம்';

  @override
  String get myPlansFinancialBreakdown => 'நிதிப் பிரிப்பு';

  @override
  String get myPlansEnterValidExpenses =>
      'உங்கள் நிதிப் பிரிப்பைக் காண சரியான செலவுகளை உள்ளிடவும்.';

  @override
  String get subTrialWorkspaceRunning =>
      'உங்கள் பணியிடம் Books சோதனைத் திட்டத்தில் இயங்குகிறது.';

  @override
  String subTrialDaysRemaining(int days) {
    return '$days நாட்கள் மீதமுள்ளன';
  }

  @override
  String get topNavOpenMenu => 'பட்டியலைத் திற';

  @override
  String get topNavGlobalSearch => 'உலகளாவிய தேடல்';

  @override
  String get topNavGlobalSearchHint => 'தேடல் — பக்கங்கள், கருவிகள், அம்சங்கள்';

  @override
  String get topNavSearchPagesHint =>
      'பக்கங்கள், அம்சங்கள் மற்றும் கருவிகளைத் தேடுங்கள்...';

  @override
  String topNavFeaturesFound(int count) {
    return '$count அம்சங்கள் கண்டறியப்பட்டன';
  }

  @override
  String get topNavSearchNavHint => '↑↓ நகர்த்த  •  Enter தேர்வு  •  Esc மூடு';

  @override
  String get topNavSearchNoMatch =>
      'பொருந்தும் பக்கம் இல்லை. மெனு பெயரை முயற்சிக்கவும்.';

  @override
  String get topNavQuickToolbar => 'விரைவு கருவிப்பட்டி';

  @override
  String get topNavPosSettings => 'POS அமைப்புகள்';

  @override
  String get topNavPosMenu => 'POS பட்டியல்';

  @override
  String get topNavSelectPosWarehouse => 'POS கிடங்கைத் தேர்ந்தெடுக்கவும்';

  @override
  String get topNavHoldCarts => 'நிறுத்திய வண்டிகள்';

  @override
  String get topNavSalesHistory => 'விற்பனை வரலாறு';

  @override
  String get topNavQuickAddProduct => 'விரைவு பொருள் சேர்க்கை';

  @override
  String get topNavFinProAuditHub => 'FIN-PRO தணிக்கை மையம்';

  @override
  String get topNavAccountSettings => 'கணக்கு அமைப்புகள்';

  @override
  String get topNavOpenToolbar => 'கருவிப்பட்டியைத் திற';

  @override
  String get topNavCloseToolbar => 'கருவிப்பட்டியை மூடு';

  @override
  String get topNavUserFallback => 'பயனர்';

  @override
  String get topNavPldShort => 'PLD';

  @override
  String topNavPointsLabel(String points) {
    return '$points புள்ளிகள்';
  }

  @override
  String topNavUnreadCount(int count) {
    return '$count படிக்காதவை';
  }

  @override
  String get topNavMarkAllRead => 'அனைத்தையும் படித்ததாகக் குறி';

  @override
  String get topNavMarkAsRead => 'படித்ததாகக் குறி';

  @override
  String get topNavRead => 'படித்தது';

  @override
  String get topNavNoNotifications => 'இன்னும் அறிவிப்புகள் இல்லை.';

  @override
  String get topNavNotificationFallback => 'அறிவிப்பு';

  @override
  String get topNavLedger => 'பேரேடு';

  @override
  String get topNavCatSystem => 'அமைப்பு';

  @override
  String get topNavCatAudit => 'தணிக்கை';

  @override
  String get topNavKindPage => 'பக்கம்';

  @override
  String get topNavKindModule => 'தொகுதி';

  @override
  String get topNavSearchTitleAccounting => 'கணக்கியல் & பேரேடு';

  @override
  String get topNavSearchDescAccounting =>
      'இரட்டைப் பதிவு பொதுப் பேரேடு, தினப்பதிவு & கணக்குகள்';

  @override
  String get topNavSearchTitleProfileKyc => 'பயனர் சுயவிவரம் & KYC';

  @override
  String get topNavSearchDescProfileKyc =>
      'சுயவிவர விவரங்கள், வணிகப் பெயர் மற்றும் மின்னஞ்சல்';

  @override
  String get topNavSearchTitleBooksWs => 'புத்தகங்கள் பணியிடம்';

  @override
  String get topNavSearchDescBooksWs => 'நிறுவன ERP, பில்லிங் & கணக்குகள்';

  @override
  String get topNavSearchDescFinPro =>
      'பட்டயக் கணக்காளர் போர்டல், பிரிவு 43B(h) MSME & படிவம் 3CD';

  @override
  String get topNavSearchDescPlanner =>
      'திட்டமிடப்பட்ட மற்றும் வரவிருக்கும் பணம் செலுத்தல்களைத் திட்டமிடுங்கள்';

  @override
  String get topNavSearchTitleEduPlanner =>
      'கல்விக் கட்டணம் & பருவத் திட்டமிடுபவர்';

  @override
  String get topNavSearchDescEduPlanner =>
      'கல்விச் செலவுகள் மற்றும் பருவக் கட்டணங்களைத் திட்டமிடுங்கள்';

  @override
  String get topNavSearchDescDashboard =>
      'உங்கள் கணக்குகள் மற்றும் இருப்புகளின் கண்ணோட்டம்';

  @override
  String get topNavSearchDescFalc =>
      'சேமிப்பு, கடன் மற்றும் வரிகளுக்கான நிதி கால்குலேட்டர்கள்';

  @override
  String get topNavSearchDescIncome => 'வருமானம் மற்றும் பெறப்பட்ட பணம்';

  @override
  String get topNavSearchDescExpenses =>
      'உங்கள் வணிகச் செலவுகளைப் பதிவு செய்து மதிப்பாய்வு செய்யுங்கள்';

  @override
  String get topNavSearchDescPurchases => 'கொள்முதல் பில்கள் மற்றும் விவரங்கள்';

  @override
  String get topNavSearchTitleReports => 'அறிக்கைகள் & பகுப்பாய்வு';

  @override
  String get topNavSearchDescReports =>
      'வணிக அறிக்கைகள் மற்றும் நிதி நுண்ணறிவுகள்';

  @override
  String get topNavSearchTitlePaymentsWs => 'கட்டணங்கள் பணியிடம்';

  @override
  String get topNavSearchDescPaymentsWs =>
      'பரிவர்த்தனைகள், திட்டமிடல் மற்றும் நிதி கருவிகள்';

  @override
  String get topNavSearchDescTransactions =>
      'கட்டணப் பரிவர்த்தனைகளை மதிப்பாய்வு செய்து நிர்வகிக்கவும்';

  @override
  String get topNavSearchDescSegregation =>
      'கட்டணங்களை வகைப்படுத்தி ஒழுங்கமைக்கவும்';

  @override
  String get topNavSearchDescSplitCollect =>
      'பகிர்ந்த செலவுகளைப் பிரித்து பணம் வசூலிக்கவும்';

  @override
  String get topNavSearchTitleFinTools => 'நிதிக் கருவிகள்';

  @override
  String get topNavSearchDescFinTools =>
      'சிமுலேட்டர்கள், நிதித் திட்டங்கள் மற்றும் முதலீட்டு கருவிகள்';

  @override
  String get topNavSearchDescPeople =>
      'நபர்கள், தொடர்புகள் மற்றும் தொடர்புடைய பதிவுகள்';

  @override
  String get topNavSearchDescTradingDocs =>
      'நிதி கற்றல் மற்றும் வர்த்தக வளங்கள்';

  @override
  String get topNavSearchTitlePld => 'பங்குதாரர் வெளியீட்டு மையம்';

  @override
  String get topNavSearchDescPld => 'பங்குதாரர் வெளியீட்டு மையம் — விரைவில்';

  @override
  String get topNavSearchDescReferEarn => 'தொடர்புகளை அழைத்து பரிந்துரைக்கவும்';

  @override
  String get topNavSearchDescSettings =>
      'உங்கள் பயன்பாட்டு விருப்பங்களை உள்ளமைக்கவும்';

  @override
  String get topNavSearchDescHelp => 'ஆதரவு மற்றும் வழிகாட்டுதல்';

  @override
  String get acctMenuPrimaryToast => 'கணக்கு முதன்மைக் கணக்காக அமைக்கப்பட்டது.';

  @override
  String get acctMenuMakePrimary => 'முதன்மையாக்கு';

  @override
  String get acctMenuManageAccount => 'உங்கள் கணக்கை நிர்வகிக்கவும்';

  @override
  String get acctMenuManageBranches => 'கிளைகளை நிர்வகிக்கவும்';

  @override
  String get acctMenuManageSubIds => 'துணை ஐடிகளை நிர்வகிக்கவும்';

  @override
  String get acctMenuAddAnother => 'மற்றொரு கணக்கைச் சேர்';

  @override
  String get acctMenuSignOutAll => 'அனைத்து கணக்குகளிலிருந்தும் வெளியேறு';

  @override
  String get acctMenuSignOut => 'வெளியேறு';

  @override
  String get dashSubtitle =>
      'உங்கள் தனிப்பட்ட நிதி மற்றும் செயல்பாட்டு நுண்ணறிவைக் கண்காணிக்கவும்.';

  @override
  String get dashAllTime => 'எல்லா காலமும்';

  @override
  String get dashCalendar => 'நாட்காட்டி';

  @override
  String get dashCustomiseDashboard => 'டாஷ்போர்டை தனிப்பயனாக்கு';

  @override
  String get dashCustomize => 'தனிப்பயனாக்கு';

  @override
  String get dashFromLabel => 'தொடக்கம்:';

  @override
  String get dashToLabel => 'முடிவு:';

  @override
  String get dashIncomeRecorded => 'பதிவான வருமானம்';

  @override
  String get dashRecordedSpend => 'பதிவான செலவு';

  @override
  String get dashSafeToSpend => 'செலவழிக்க பாதுகாப்பானது';

  @override
  String get dashDeficitBalance => 'பற்றாக்குறை இருப்பு';

  @override
  String get dashActiveInvestmentsUpper => 'செயலில் உள்ள\nமுதலீடுகள்';

  @override
  String get dashPortfolioValue => 'போர்ட்ஃபோலியோ மதிப்பு';

  @override
  String get dashActivePeopleUpper => 'செயலில் உள்ள நபர்கள்';

  @override
  String dashContactsCount(int count) {
    return '$count தொடர்புகள்';
  }

  @override
  String get dashSavedContacts => 'சேமித்த தொடர்புகள்';

  @override
  String get dashActiveSegregationsUpper => 'செயலில் உள்ள\nபிரிவுகள்';

  @override
  String dashRecordsCount(int count) {
    return '$count பதிவுகள்';
  }

  @override
  String get dashActiveGoals => 'செயலில் உள்ள இலக்குகள்';

  @override
  String get dashQuickActionCenter => 'விரைவு செயல் மையம்';

  @override
  String get dashManage => 'நிர்வகி';

  @override
  String get dashManageShortcuts => 'குறுக்குவழிகளை நிர்வகி';

  @override
  String get dashFinancialInsights => 'நிதி நுண்ணறிவுகள்';

  @override
  String get dashAddCards => 'அட்டைகளைச் சேர்';

  @override
  String dashIncomeVsExpenseActivity(int year) {
    return '$year ஆம் ஆண்டிற்கான மாதாந்திர வருமானம் மற்றும் செலவு செயல்பாடு.';
  }

  @override
  String dashNoMatchingTransactionsYear(int year) {
    return '$year ஆம் ஆண்டிற்கான பொருந்தும் பரிவர்த்தனைகள் இல்லை.';
  }

  @override
  String dashIncShort(String amount) {
    return 'வரவு: $amount';
  }

  @override
  String dashExpShort(String amount) {
    return 'செலவு: $amount';
  }

  @override
  String get dashActiveWalletsUpper => 'செயலில் உள்ள பணப்பைகள்';

  @override
  String dashEstablishedCount(int count) {
    return '$count நிறுவப்பட்டது';
  }

  @override
  String get dashTargetSavedUpper => 'இலக்கு சேமிப்பு';

  @override
  String get dashSummaryKpiCards => 'சுருக்க KPI அட்டைகள்';

  @override
  String get dashIncomeVsExpenseChart => 'வருமானம் மற்றும் செலவு விளக்கப்படம்';

  @override
  String get dashFundSegregationCard => 'நிதிப் பிரிப்பு அட்டை';

  @override
  String get dashConfigureQuickActions => 'விரைவு செயல்களை உள்ளமை';

  @override
  String get dashConfigureQuickActionsSub =>
      'உங்கள் அடிக்கடி பயன்படுத்தும் பணிகளை நேரடியாக டாஷ்போர்டில் பின் செய்யவும்.';

  @override
  String get dashSaveConfiguration => 'அமைப்பைச் சேமி';

  @override
  String dashShortcutsActiveCount(int active, int total) {
    return '$total இல் $active குறுக்குவழிகள் செயலில்';
  }

  @override
  String dashActiveCountShort(int active, int total) {
    return '$total இல் $active செயலில்';
  }

  @override
  String get dashSelectAll => 'அனைத்தையும் தேர்ந்தெடு';

  @override
  String get dashDeselectAll => 'அனைத்தையும் நீக்கு';

  @override
  String get dashScNewInvoice => 'புதிய பில்';

  @override
  String get dashScSalesOrders => 'விற்பனை ஆர்டர்கள்';

  @override
  String get dashScAddProduct => 'பொருள் சேர்';

  @override
  String get dashScPosBilling => 'POS பில்லிங்';

  @override
  String get dashScAttendance => 'வருகைப் பதிவு';

  @override
  String get dashScSuppliers => 'சப்ளையர்கள்';

  @override
  String get dashScAddCustomer => 'வாடிக்கையாளர் சேர்';

  @override
  String get dashScNewPurchasePo => 'புதிய கொள்முதல் PO';

  @override
  String get dashScStaffClaim => 'பணியாளர் உரிமைகோரல்';

  @override
  String get dashScOnboardStaff => 'பணியாளர் சேர்க்கை';

  @override
  String get dashScGstRecords => 'GST பதிவுகள்';

  @override
  String get dashScMarketingHub => 'சந்தைப்படுத்தல் மையம்';

  @override
  String get dashScPurchaseBills => 'கொள்முதல் பில்கள்';

  @override
  String get dashScNewPurchaseBill => 'புதிய கொள்முதல் பில்';

  @override
  String get dashScPurchaseReturns => 'கொள்முதல் திரும்பல்கள்';

  @override
  String get dashScNewPurchaseReturn => 'புதிய கொள்முதல் திரும்பல்';

  @override
  String get dashScSalesReturns => 'விற்பனை திரும்பல்கள்';

  @override
  String get dashScStockManagement => 'சரக்கு மேலாண்மை';

  @override
  String get dashScGodownWarehouse => 'கிடங்கு';

  @override
  String get dashScBarcodeGenerator => 'பார்கோடு உருவாக்கி';

  @override
  String get dashScPaymentsLedger => 'கட்டணப் பேரேடு';

  @override
  String get dashScCompanyWallet => 'நிறுவன பணப்பை';

  @override
  String get dashScLoyaltyRewards => 'விசுவாச வெகுமதிகள்';

  @override
  String get dashScStaffPayroll => 'பணியாளர் சம்பளம்';

  @override
  String get dashScDoubleEntry => 'இரட்டைப் பதிவு கணக்கியல்';

  @override
  String get dashScDeliveryChallan => 'டெலிவரி சலான்';

  @override
  String get dashScThemeCustomization => 'தீம் தனிப்பயனாக்கம்';

  @override
  String get dashCardFinancialOverviewDesc =>
      'பட்ஜெட்டுக்கு எதிரான இருப்பு, பணப்புழக்கம் மற்றும் செலவு அளவீடுகள்.';

  @override
  String get dashCardBalanceTrend => 'இருப்பு போக்கு';

  @override
  String get dashCardBalanceTrendDesc =>
      'முந்தைய காலகட்ட ஒப்பீட்டுடன் கணக்கு இருப்பு போக்கு.';

  @override
  String get dashCardExpensesStructure => 'செலவு அமைப்பு';

  @override
  String get dashCardExpensesStructureDesc =>
      'வகைகள் மற்றும் சதவீதங்களில் மொத்த செலவுகளின் டோனட் பிரிவு.';

  @override
  String get dashCardCashFlowTrend => 'பணப்புழக்க போக்கு';

  @override
  String get dashCardCashFlowTrendDesc =>
      'வருமானம், செலவுகள் மற்றும் நிகர பணப்புழக்கத்தை ஒப்பிடும் விளக்கப்படம்.';

  @override
  String get dashCardExpCatTrend => 'செலவு வகை போக்கு';

  @override
  String get dashCardExpCatTrendDesc =>
      'செலவு வகைகளில் தேதி வாரியான செலவைக் காட்டும் விளக்கப்படம்.';

  @override
  String get dashCardNatureOfSpending => 'செலவின் தன்மை';

  @override
  String get dashCardNatureOfSpendingDesc =>
      'அவசியம், தேவை மற்றும் விருப்பம் என செலவுகளை வகைப்படுத்தி பகுப்பாய்வு செய்க.';

  @override
  String get dashCardLastRecords => 'சமீபத்திய பதிவுகள்';

  @override
  String get dashCardLastRecordsDesc =>
      'தேதி மற்றும் நேரப்படி வரிசைப்படுத்தப்பட்ட சமீபத்திய வருமானம் மற்றும் செலவுப் பதிவுகள்.';

  @override
  String get dashCardDailyAllowance => 'தினசரி செலவு வரம்பு';

  @override
  String get dashCardDailyAllowanceDesc =>
      'மீதமுள்ள மாதாந்திர பட்ஜெட் மற்றும் நாட்களின் அடிப்படையில் தினசரி வரம்பு.';

  @override
  String get dashCardNoSpendStreak => 'செலவில்லா தொடர்ச்சி';

  @override
  String get dashCardNoSpendStreakDesc =>
      'செலவு இல்லாத தொடர்ச்சியான நாட்கள் மற்றும் வாராந்திர முன்னேற்றத்தைக் கண்காணிக்கவும்.';

  @override
  String get dashCardUpcomingCommitments => 'வரவிருக்கும் நிதிப் பொறுப்புகள்';

  @override
  String get dashCardUpcomingCommitmentsDesc =>
      'நிலுவை பில்கள், திட்டமிட்ட கட்டணங்கள், புதுப்பித்தல்கள் மற்றும் கடன்/EMI தவணைகள்.';

  @override
  String get dashCardSpendingCalendar => 'செலவு நாட்காட்டி';

  @override
  String get dashCardSpendingCalendarDesc =>
      'தினசரி செலவு அளவு மற்றும் விவரங்களைக் காட்டும் மாதாந்திர நாட்காட்டி.';

  @override
  String get dashCardSavingsRateDesc =>
      'தேர்ந்தெடுக்கப்பட்ட காலகட்டத்தில் சேமிக்கப்பட்ட வருமானத்தின் சதவீதம்.';

  @override
  String get dashAddAnalyticsCardsTitle => 'நிதிப் பகுப்பாய்வு அட்டைகளைச் சேர்';

  @override
  String get dashAddAnalyticsCardsSub =>
      'உங்கள் டாஷ்போர்டில் சேர்க்க விட்ஜெட்களைத் தேர்ந்தெடுக்கவும். கீழே மாதிரித் தரவு உள்ளது.';

  @override
  String get dashAlreadyAdded => 'ஏற்கனவே சேர்க்கப்பட்டது';

  @override
  String get dashSamplePreview => 'மாதிரி முன்னோட்டம்';

  @override
  String dashCardsSelectedCount(int count) {
    return '$count அட்டைகள் தேர்வு';
  }

  @override
  String get dashAddSelectedCards => 'தேர்ந்தெடுத்த அட்டைகளைச் சேர்';

  @override
  String get dashSelectPeriod => 'காலத்தைத் தேர்ந்தெடு';

  @override
  String get dash7Days => '7 நாட்கள்';

  @override
  String get dash30Days => '30 நாட்கள்';

  @override
  String get dash90Days => '90 நாட்கள்';

  @override
  String get dashCurrentBalance => 'தற்போதைய இருப்பு';

  @override
  String dashPrevAmount(String amount) {
    return 'முந்தைய: $amount';
  }

  @override
  String get dashAvailableAccountBalance => 'கிடைக்கும் கணக்கு இருப்பு';

  @override
  String get dashIncomeAboveZero => 'வருமானம் (பூஜ்ஜியத்திற்கு மேல்)';

  @override
  String get dashExpensesBelowZero => 'செலவுகள் (பூஜ்ஜியத்திற்கு கீழ்)';

  @override
  String get dashNetCashFlow => 'நிகர பணப்புழக்கம்';

  @override
  String get dashNoRecordsFound =>
      'வருமானம் அல்லது செலவுப் பதிவுகள் இன்னும் இல்லை.';

  @override
  String get dashNoMonthlyBudget =>
      'மாதாந்திர பட்ஜெட் இன்னும் அமைக்கப்படவில்லை. தினசரி செலவு வரம்பைக் கணக்கிட பட்ஜெட்டை அமைக்கவும்.';

  @override
  String get dashSetBudget => 'பட்ஜெட் அமை';

  @override
  String dashPerDayAmount(String amount) {
    return '$amount / நாள்';
  }

  @override
  String dashDaysLeftInclToday(int days) {
    return 'இன்று உட்பட $days நாட்கள் மீதம்';
  }

  @override
  String get dashBudget => 'பட்ஜெட்';

  @override
  String get dashSpent => 'செலவிட்டது';

  @override
  String get dashNext7D => 'அடுத்த 7நா';

  @override
  String get dashNext15D => 'அடுத்த 15நா';

  @override
  String get dashNext30D => 'அடுத்த 30நா';

  @override
  String dashTotalColonAmount(String amount) {
    return 'மொத்தம்: $amount';
  }

  @override
  String dashNoPendingCommitments(int days) {
    return 'அடுத்த $days நாட்களில் நிலுவைப் பொறுப்புகள் இல்லை.';
  }

  @override
  String get dashDuePrefix => 'கெடு';

  @override
  String get dashCurrentStreak => 'தற்போதைய தொடர்ச்சி';

  @override
  String get dashLongest => 'நீண்டது';

  @override
  String dashDaysCount(int days) {
    return '$days நாட்கள்';
  }

  @override
  String get dashBasedOnRecordedExpenses =>
      'பதிவான செலவுகளின் அடிப்படையில் (உள் பரிமாற்றங்கள் தவிர).';

  @override
  String get dashHighestPrefix => 'அதிகபட்சம்:';

  @override
  String dashNoSpendDaysCount(int days) {
    return 'செலவில்லா நாட்கள்: $days';
  }

  @override
  String get dashMust => 'அவசியம்';

  @override
  String get dashNeed => 'தேவை';

  @override
  String get dashWant => 'விருப்பம்';

  @override
  String get dashUnclassified => 'வகைப்படுத்தப்படாதது';

  @override
  String get dashDayMon => 'திங்';

  @override
  String get dashDayTue => 'செவ்';

  @override
  String get dashDayWed => 'புதன்';

  @override
  String get dashDayThu => 'வியா';

  @override
  String get dashDayFri => 'வெள்';

  @override
  String get dashDaySat => 'சனி';

  @override
  String get dashDaySun => 'ஞாயி';

  @override
  String get dashMonthJanShort => 'ஜன';

  @override
  String get dashMonthFebShort => 'பிப்';

  @override
  String get dashMonthMarShort => 'மார்';

  @override
  String get dashMonthAprShort => 'ஏப்';

  @override
  String get dashMonthMayShort => 'மே';

  @override
  String get dashMonthJunShort => 'ஜூன்';

  @override
  String get dashMonthJulShort => 'ஜூலை';

  @override
  String get dashMonthAugShort => 'ஆக';

  @override
  String get dashMonthSepShort => 'செப்';

  @override
  String get dashMonthOctShort => 'அக்';

  @override
  String get dashMonthNovShort => 'நவ';

  @override
  String get dashMonthDecShort => 'டிச';

  @override
  String get subMobIndividualPlans => 'தனிநபர் திட்டங்கள்';

  @override
  String get subMobTransparentPricingSub =>
      'வெளிப்படையான வருடாந்திர விலை — உள்ளடக்கிய அம்சங்களைக் காண எந்தத் திட்டத்தையும் கிளிக் செய்யவும்.';

  @override
  String get subMobBadgeGetStarted => 'தொடங்குங்கள்';

  @override
  String get subMobBadgeEveryday => 'தினசரி நிதி';

  @override
  String get subMobBadgeSmartInv => 'ஸ்மார்ட் முதலீடு';

  @override
  String get subMobBadgePremium => 'பிரீமியம் அணுகல்';

  @override
  String get subMobPerMoShort => '/ மாதம்';

  @override
  String get subMobSave600 => 'ஆண்டுக்கு ₹600 சேமிப்பு';

  @override
  String get subMobSave3600 => 'ஆண்டுக்கு ₹3,600 சேமிப்பு';

  @override
  String get subMobSave4800 => 'ஆண்டுக்கு ₹4,800 சேமிப்பு';

  @override
  String get subMobCalcBasicTitle => 'அடிப்படை நிதி கால்குலேட்டர்கள்';

  @override
  String get subMobCalcStdTitle => 'தரநிலை நிதி கால்குலேட்டர்கள்';

  @override
  String get subMobCalcAdvTitle => 'மேம்பட்ட நிதி கால்குலேட்டர்கள்';

  @override
  String get subMobCalcFullTitle =>
      'அனைத்து நிதி கால்குலேட்டர்களுக்கும் முழு அணுகல்';

  @override
  String get subMobFree1 =>
      'டாஷ்போர்டு, பட்ஜெட் திட்டமிடுபவர் & அடிப்படை வரவு/செலவு கண்காணிப்பு';

  @override
  String get subMobFree2 =>
      'முதலீட்டு போர்ட்ஃபோலியோ (மறுசீரமைப்பு தவிர) & அடிப்படை கடன் வரைபடம்';

  @override
  String get subMobFree3 =>
      'கைமுறை பில்கள், புதுப்பித்தல்கள் & மாதாந்திர நிதி அறிக்கைகள்';

  @override
  String get subMobFree4 =>
      'வரம்பற்ற பரிவர்த்தனைகள், 2 நிதி குழுக்கள் & 15 பில் பிரிப்புகள்';

  @override
  String get subMobFree6 => 'நிதி திட்டமிடுபவர் & 5 பிரிப்பு பணப்பைகள்';

  @override
  String get subMobFree7 => '5 கடை இணைப்புகள் & தரநிலை பரிந்துரை வெகுமதிகள்';

  @override
  String get subMobFree8 =>
      'அடிப்படை நிதிப் பகுப்பாய்வு, புள்ளி வரலாறு, நாட்காட்டி, குறிப்புகள், SSL/TLS & அடிப்படை ஆதரவு';

  @override
  String get subMobStd1 =>
      'டாஷ்போர்டு, பட்ஜெட் திட்டமிடுபவர் & முழு வரவு/செலவு மேலாண்மை';

  @override
  String get subMobStd2 => '5 முதலீட்டு ஒப்பீடுகள் & கடன் ஸ்னோபால் பகுப்பாய்வு';

  @override
  String get subMobStd3 =>
      'கைமுறை பில்கள், புதுப்பித்தல்கள், புள்ளி வரலாறு & உத்தரவாதப் பெட்டகம்';

  @override
  String get subMobStd4 =>
      'தனிப்பயன் அறிக்கைகள், தரவு ஏற்றுமதி & 2 வங்கிக் கணக்குகள்';

  @override
  String get subMobStd5 => '15 நிதி குழுக்கள் & வரம்பற்ற பில் பிரிப்புகள்';

  @override
  String get subMobStd7 => 'நிதி திட்டமிடுபவர் & 15 பிரிப்பு பணப்பைகள்';

  @override
  String get subMobStd8 =>
      'FIN-PRO முன்னோட்டம், நிதி கருவிகள் & தணிக்கையாளர் அழைப்புகள்';

  @override
  String get subMobStd9 => '10 கடை இணைப்புகள் & 1.5x பரிந்துரை வெகுமதிகள்';

  @override
  String get subMobStd10 =>
      'தரநிலை நிதிப் பகுப்பாய்வு, நாட்காட்டி, குறிப்புகள், விளம்பரமில்லா அணுகல், SSL/TLS & முன்னுரிமை ஆதரவு';

  @override
  String get subMobGro1 =>
      'நிதி டாஷ்போர்டு, பட்ஜெட் திட்டமிடுபவர், வரவு, செலவு & பிரிப்பு இலக்குகள்';

  @override
  String get subMobGro2 => '10 முதலீட்டு ஒப்பீடுகள் & மேம்பட்ட கடன் வரைபடம்';

  @override
  String get subMobGro3 => 'கடன் ஸ்னோபால் & அவலாஞ்ச் உத்திகள்';

  @override
  String get subMobGro4 =>
      'தானியங்கி பில்கள், புதுப்பித்தல்கள், உத்தரவாதப் பெட்டகம் & SpendWise (3 பொருட்கள் வரை)';

  @override
  String get subMobGro5 =>
      'மேம்பட்ட அறிக்கைகள், CA வரி தொகுப்பு & புள்ளி வரலாறு ஏற்றுமதி';

  @override
  String get subMobGro6 =>
      'கைமுறை சமன்படுத்தல், 5 வங்கிக் கணக்குகள் & குறைந்த இருப்பு எச்சரிக்கைகள்';

  @override
  String get subMobGro7 =>
      'இணைக்கப்பட்ட நபர்கள் வலையமைப்பு, வரம்பற்ற குழுக்கள் & பில் பிரிப்புகள்';

  @override
  String get subMobGro9 => 'நிதி திட்டமிடுபவர் & வரம்பற்ற பிரிப்பு பணப்பைகள்';

  @override
  String get subMobGro10 =>
      'முழு FIN-PRO, நிதி கருவிகள் & தணிக்கையாளர் அழைப்புகள்';

  @override
  String get subMobGro11 =>
      '20 கடை இணைப்புகள் & டீல் கிரெடிட்களுடன் 2x பரிந்துரை வெகுமதிகள்';

  @override
  String get subMobGro12 =>
      'மேம்பட்ட நிதிப் பகுப்பாய்வு, நாட்காட்டி, குறிப்புகள், விளம்பரமில்லா அணுகல், SSL/TLS & பிரத்யேக ஆதரவு';

  @override
  String get subMobEli1 => 'முழுமையான நிதி டாஷ்போர்டு & பட்ஜெட் திட்டமிடுபவர்';

  @override
  String get subMobEli2 => 'முழு வருமானம் & செலவு மேலாண்மை';

  @override
  String get subMobEli3 => 'வரம்பற்ற முதலீட்டு ஒப்பீடுகள் & பிரிப்பு இலக்குகள்';

  @override
  String get subMobEli4 => 'முழு கடன் மேலாண்மை & கடன் அடைப்புத் திட்டமிடுபவர்';

  @override
  String get subMobEli5 =>
      'தானியங்கி பில்கள், புதுப்பித்தல்கள் & உத்தரவாதப் பெட்டகம்';

  @override
  String get subMobEli6 => 'முழு SpendWise அணுகல்';

  @override
  String get subMobEli7 =>
      'மேம்பட்ட நிதி அறிக்கைகள், CA வரி தொகுப்பு & தரவு ஏற்றுமதி';

  @override
  String get subMobEli8 =>
      'தானியங்கி சமன்படுத்தல், மொத்த வவுச்சர் தணிக்கை & 10 வங்கிக் கணக்குகள்';

  @override
  String get subMobEli9 => 'முழு நபர்கள் வலையமைப்பு & வரம்பற்ற நிதி குழுக்கள்';

  @override
  String get subMobEli10 =>
      'ஆவணப் பதிவேற்றம் & நினைவூட்டல்களுடன் வரம்பற்ற பிரித்து வசூலித்தல்';

  @override
  String get subMobEli13 =>
      'முழு FIN-PRO, நிதி கருவிகள், ஆவணப் பதிவிறக்கம் & தணிக்கையாளர் அழைப்புகள்';

  @override
  String get subMobEli14 =>
      'வரம்பற்ற கடை இணைப்புகள் & டீல் கிரெடிட்களுடன் 3x பரிந்துரை வெகுமதிகள்';

  @override
  String get subMobEli15 =>
      'அனைத்து நிதிப் பகுப்பாய்வு அட்டைகள், புள்ளி வரலாறு, நாட்காட்டி, குறிப்புகள், விளம்பரமில்லா அணுகல், SSL/TLS & பிரத்யேக ஆதரவு';

  @override
  String get subMobCalcBasicSalary => 'அடிப்படை சம்பள கால்குலேட்டர்';

  @override
  String get subMobCalcBasicDaily => 'அடிப்படை தினசரி நிதி கால்குலேட்டர்கள்';

  @override
  String get subMobCalcStdDaily => 'தரநிலை தினசரி நிதி கால்குலேட்டர்கள்';

  @override
  String get subMobCalcAdvDaily => 'மேம்பட்ட தினசரி நிதி கால்குலேட்டர்கள்';

  @override
  String get subMobCalcAdvTaxSalary => 'மேம்பட்ட வரி & சம்பள கால்குலேட்டர்கள்';

  @override
  String get subMobCalcHomeAfford => 'வீடு வாங்கும் திறன்';

  @override
  String get subMobCalcLoanPrepay => 'கடன் முன்கூட்டியே செலுத்துதல்';

  @override
  String get subMobCalcLumpsum => 'மொத்த முதலீடு';

  @override
  String get subMobCalcInflation => 'பணவீக்க தாக்கம்';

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
  String get profManageAccount => 'கணக்கை நிர்வகி';

  @override
  String get profSignOutThisAccount => 'இந்தக் கணக்கிலிருந்து வெளியேறு';

  @override
  String get profSignOutThisConfirm =>
      'இந்தக் கணக்கிலிருந்து வெளியேற விரும்புகிறீர்களா?';

  @override
  String get profSignedOutSuccess => 'வெற்றிகரமாக வெளியேறினீர்கள்.';

  @override
  String get profSignOutAllTitle => 'அனைத்து கணக்குகளிலிருந்தும் வெளியேறவா?';

  @override
  String get profSignOutAllConfirm =>
      'இணைக்கப்பட்ட அனைத்து கணக்குகளிலிருந்தும் வெளியேற விரும்புகிறீர்களா?';

  @override
  String get profSignOutAllBtn => 'அனைத்தையும் வெளியேற்று';

  @override
  String get profSignedOutAllSuccess =>
      'அனைத்து கணக்குகளிலிருந்தும் வெளியேறினீர்கள்.';

  @override
  String get profLocationIndia => 'IN இந்தியா';

  @override
  String get profEnterpriseCoreFooter => 'CLIKS v2.4.0 • எண்டர்பிரைஸ் கோர்';

  @override
  String get profAddAccount => 'கணக்கைச் சேர்';

  @override
  String get profSignInBeta => 'உங்கள் BETA கணக்கில் உள்நுழையவும்.';

  @override
  String get profSignIn => 'உள்நுழை';

  @override
  String get profCreateAccount => 'கணக்கை உருவாக்கு';

  @override
  String get profCreateAccountSub => 'தனிப்பட்ட, குழந்தை அல்லது வணிகக் கணக்கு';

  @override
  String get profSecurityProtocolsUpper => 'பாதுகாப்பு நெறிமுறைகள்';

  @override
  String get profTwoFactorSoon => 'இரு-காரணி அங்கீகாரம் (விரைவில்)';

  @override
  String get profTwoFactorSub =>
      'இரட்டை அடுக்கு MFA தற்போது தளத்தில் ஆதரிக்கப்படவில்லை';

  @override
  String get profBiometricLogin => 'பயோமெட்ரிக் வன்பொருள் உள்நுழைவு';

  @override
  String get profBiometricSub => 'FaceID / TouchID மூலம் திறக்கவும்';

  @override
  String get profUpdateCorpPassword => 'நிறுவனக் கடவுச்சொல்லைப் புதுப்பி';

  @override
  String get profUpdateCorpPasswordSub =>
      'அணுகல் சான்றுகளைப் பாதுகாப்பாக மாற்றவும்';

  @override
  String get profNotifsPrefsUpper => 'அறிவிப்புகள் & விருப்பங்கள்';

  @override
  String get profSmsGateway => 'SMS நேரலை நுழைவாயில்';

  @override
  String get profSmsGatewaySub =>
      'SMS மூலம் கணக்கியல் உறுதிப்படுத்தல்களைப் பெறுங்கள்';

  @override
  String get profEmailReportsSync => 'மின்னஞ்சல் அறிக்கை ஒத்திசைவு';

  @override
  String get profEmailReportsSyncSub => 'மாதாந்திர சமன்படுத்தல்களைப் பெறுங்கள்';

  @override
  String get profDirectPushNotifs => 'நேரடி புஷ் அறிவிப்புகள்';

  @override
  String get profDirectPushNotifsSub =>
      'பில் தீர்வுகளுக்கான உடனடி எச்சரிக்கைகள்';

  @override
  String get profSystemSupportUpper => 'அமைப்பு & ஆதரவு';

  @override
  String get profSettingsSub =>
      'அமைப்புகள் மற்றும் பயன்பாட்டு விருப்பங்களை நிர்வகிக்கவும்';

  @override
  String get profHelpSub => 'கேள்விகள் மற்றும் ஆதரவைத் தொடர்பு கொள்ளவும்';

  @override
  String get profNotSignedIn => 'உள்நுழையவில்லை';

  @override
  String get profIdentityAccessControl => 'அடையாளம் & அணுகல் கட்டுப்பாடு';

  @override
  String get profSuperAdminUpper => 'சூப்பர் நிர்வாகி';

  @override
  String get profLinkedProfiles => 'இணைக்கப்பட்ட சுயவிவரங்கள்';

  @override
  String profActiveCount(int count) {
    return '$count செயலில்';
  }

  @override
  String get profSecurityTier => 'பாதுகாப்பு நிலை';

  @override
  String get profBiometricEnforced => 'பயோமெட்ரிக் கட்டாயமாக்கப்பட்டது';

  @override
  String get profStandardAuth => 'தரநிலை அங்கீகாரம்';

  @override
  String get profTerritoryNode => 'பகுதி முனை';

  @override
  String get profIndiaNode => 'இந்தியா (IN)';

  @override
  String get profHideProfiles => 'சுயவிவரங்களை மறை';

  @override
  String get profSwitchProfile => 'சுயவிவரத்தை மாற்று';

  @override
  String get profAvailableProfiles => 'கிடைக்கும் அடையாள சுயவிவரங்கள்';

  @override
  String get profNewProfile => 'புதிய சுயவிவரம்';

  @override
  String get profCreatedOn => 'உருவாக்கப்பட்ட தேதி';

  @override
  String get profSignOutSessionSub =>
      'உங்கள் செயலில் உள்ள அமர்வுகளிலிருந்து வெளியேறவும்';

  @override
  String get profTerminateSessionTitle => 'அமர்வை முடிக்கவா?';

  @override
  String get profTerminateSessionBody =>
      'செயலில் உள்ள வணிக அமர்விலிருந்து துண்டிக்க விரும்புகிறீர்களா? நீங்கள் வெளியேற்றப்படுவீர்கள்.';

  @override
  String get profTerminateBtn => 'முடி';

  @override
  String get profTerminateSecureSession => 'பாதுகாப்பான அமர்வை முடி';

  @override
  String get profCurrentPassword => 'தற்போதைய கடவுச்சொல்';

  @override
  String get profEnterCurrentPassword => 'தற்போதைய கடவுச்சொல்லை உள்ளிடவும்';

  @override
  String get profNewPassword => 'புதிய கடவுச்சொல்';

  @override
  String get profEnterNewPassword =>
      'புதிய பாதுகாப்பான கடவுச்சொல்லை உள்ளிடவும்';

  @override
  String get profUpdateBtn => 'புதுப்பி';
}
