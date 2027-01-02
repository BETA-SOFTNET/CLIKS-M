// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get appTitle => 'کلکس';

  @override
  String get navBooks => 'بکس';

  @override
  String get navPayments => 'ادائیگیاں';

  @override
  String get navSocial => 'سوشل';

  @override
  String get navDashboard => 'ڈیش بورڈ';

  @override
  String get navAccounts => 'اکاؤنٹس';

  @override
  String get navIncome => 'آمدنی';

  @override
  String get navExpense => 'اخراجات';

  @override
  String get navPurchases => 'خریداری';

  @override
  String get navFalc => 'فالک';

  @override
  String get navReport => 'رپورٹ';

  @override
  String get navSettings => 'ترتیبات';

  @override
  String get navHelpSupport => 'مدد اور سپورٹ';

  @override
  String get navReferEarn => 'حوالہ دیں اور کمائیں';

  @override
  String get navTransaction => 'لین دین';

  @override
  String get navSegregation => 'تقسیم';

  @override
  String get navSplitCollect => 'تقسیم اور وصولی';

  @override
  String get navPlanner => 'پلانر';

  @override
  String get navPeople => 'لوگ';

  @override
  String get navProfile => 'پروفائل';

  @override
  String get navInventory => 'انوینٹری';

  @override
  String get navFinPro => 'فن پرو';

  @override
  String get navSubscription => 'سبسکرپشن';

  @override
  String get navTradingDocs => 'ٹریڈنگ دستاویزات';

  @override
  String get navPartnerLaunch => 'پارٹنر لانچ';

  @override
  String get actionAddIncome => '+ آمدنی شامل کریں';

  @override
  String get actionAddExpense => '+ اخراجات شامل کریں';

  @override
  String get actionSaveChanges => 'تبدیلیاں محفوظ کریں';

  @override
  String get actionSaving => 'محفوظ ہو رہا ہے…';

  @override
  String get actionCancel => 'منسوخ کریں';

  @override
  String get actionClose => 'بند کریں';

  @override
  String get actionRetry => 'دوبارہ کوشش کریں';

  @override
  String get actionEdit => 'ترمیم کریں';

  @override
  String get actionDelete => 'حذف کریں';

  @override
  String get actionSyncData => 'ڈیٹا سنک کریں';

  @override
  String get actionDownloadPdf => 'پی ڈی ایف ڈاؤن لوڈ کریں';

  @override
  String get settingsTitle => 'ترتیبات';

  @override
  String get settingsTabGeneral => 'عام';

  @override
  String get settingsTabSecurity => 'سیکیورٹی';

  @override
  String get settingsTabNotifications => 'اطلاعات';

  @override
  String get settingsTabAppearance => 'ظاہری شکل';

  @override
  String get settingsTabSubscription => 'سبسکرپشن';

  @override
  String get settingsAppSection => 'ایپلیکیشن کی ترتیبات';

  @override
  String get settingsLanguageLabel => 'زبان';

  @override
  String get settingsDefaultCurrency => 'ڈیفالٹ کرنسی';

  @override
  String get settingsTimezone => 'ٹائم زون';

  @override
  String get settingsDateFormat => 'تاریخ کا فارمیٹ';

  @override
  String get settingsNumberFormat => 'نمبر کا فارمیٹ';

  @override
  String get settingsSavedSuccess => 'ترتیبات کامیابی سے محفوظ ہو گئیں۔';

  @override
  String get settingsSaveError =>
      'تبدیلیاں محفوظ نہیں ہو سکیں۔ براہ کرم دوبارہ کوشش کریں۔';

  @override
  String get dashboardTitle => 'بکس کنسول';

  @override
  String get dashboardTotalIncome => 'کل آمدنی';

  @override
  String get dashboardTotalExpense => 'کل اخراجات';

  @override
  String get dashboardNetBalance => 'خالص بیلنس';

  @override
  String get purchasesTitle => 'خریداری اور لائلٹی پوائنٹس';

  @override
  String get purchasesNoRecords => 'اس اکاؤنٹ کے لیے کوئی خریداری نہیں ملی۔';

  @override
  String get peopleTitle => 'پیپل نیٹ ورک';

  @override
  String get notificationsTitle => 'اطلاعات';

  @override
  String get notificationsEmpty => 'کوئی نئی اطلاع نہیں ہے۔';

  @override
  String get authSignIn => 'سائن ان';

  @override
  String get authSignUp => 'سائن اپ';

  @override
  String get commonLoading => 'لوڈ ہو رہا ہے…';

  @override
  String get commonSearchHint => 'تلاش کریں…';

  @override
  String get falcDownloadDocument => 'دستاویز ڈاؤن لوڈ کریں';

  @override
  String itemCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count آئٹمز',
      one: '1 آئٹم',
      zero: 'کوئی آئٹم نہیں',
    );
    return '$_temp0';
  }

  @override
  String get incomeSubtitle => 'اپنی آمدنی کے ذرائع کو ٹریک اور منظم کریں';

  @override
  String get incomeTabFixed => 'مقررہ آمدنی';

  @override
  String get incomeTabAdditional => 'اضافی آمدنی';

  @override
  String get incomeMobileTabAll => 'سب';

  @override
  String get incomeMobileTabFixed => 'مقررہ';

  @override
  String get incomeMobileTabAdditional => 'اضافی';

  @override
  String get incomeAdd => 'آمدنی شامل کریں';

  @override
  String get incomeAddFixed => 'مقررہ آمدنی شامل کریں';

  @override
  String get incomeAddAdditional => 'اضافی آمدنی شامل کریں';

  @override
  String get incomeEdit => 'آمدنی میں ترمیم کریں';

  @override
  String get incomeEditFixed => 'مقررہ آمدنی میں ترمیم کریں';

  @override
  String get incomeEditAdditional => 'اضافی آمدنی میں ترمیم کریں';

  @override
  String get incomeAddedSuccess => 'آمدنی شامل کر دی گئی۔';

  @override
  String get incomeUpdatedSuccess => 'آمدنی اپ ڈیٹ کر دی گئی۔';

  @override
  String incomeDeletedSuccess(String source) {
    return '$source حذف کر دیا گیا۔';
  }

  @override
  String get incomeDeleteDialogTitle => 'آمدنی کا اندراج حذف کریں';

  @override
  String incomeDeleteConfirm(String source, String amount) {
    return 'کیا آپ واقعی \"$source\" (₹$amount) کو حذف کرنا چاہتے ہیں؟';
  }

  @override
  String get incomeDeleteError => 'آمدنی کا اندراج حذف نہیں کیا جا سکا۔';

  @override
  String get incomeSaveError =>
      'آمدنی کا اندراج محفوظ نہیں ہو سکا۔ براہ کرم دوبارہ کوشش کریں۔';

  @override
  String get incomeSelectAccountTitle => 'ایک اکاؤنٹ منتخب کریں';

  @override
  String get incomeSelectAccountBody =>
      'آمدنی کے اندراجات دیکھنے اور منظم کرنے کے لیے سائن ان کریں اور فعال اکاؤنٹ منتخب کریں۔';

  @override
  String get incomeSearchHint => 'آمدنی کے ذرائع تلاش کریں...';

  @override
  String get incomeFilter => 'فلٹر';

  @override
  String get incomeFilterTitle => 'آمدنی فلٹر کریں';

  @override
  String get incomeReset => 'ری سیٹ';

  @override
  String get incomeCategoryLabel => 'زمرہ';

  @override
  String get incomeDateRangeLabel => 'تاریخ کی حد';

  @override
  String get incomeAllAccounts => 'تمام اکاؤنٹس';

  @override
  String get incomeRecurringRevenue => 'بار بار ہونے والی آمدنی';

  @override
  String get incomeRecurringShort => 'بار بار';

  @override
  String get incomeMonthlyStable => 'ماہانہ مستحکم آمدنی';

  @override
  String get incomeActiveSources => 'فعال ذرائع';

  @override
  String get incomeSourcesShort => 'ذرائع';

  @override
  String incomeActiveCountLabel(int count) {
    return '$count فعال';
  }

  @override
  String incomeRecordedEntries(int count) {
    return '$count درج اندراجات';
  }

  @override
  String incomeAcrossCategories(int count) {
    return '$count زمروں میں';
  }

  @override
  String get incomeLoadingServer => 'سرور سے لوڈ ہو رہا ہے...';

  @override
  String get incomeEmpty => 'آمدنی کا کوئی اندراج نہیں ملا۔';

  @override
  String get incomeEmptyForAccount =>
      'اس اکاؤنٹ کے لیے آمدنی کا کوئی اندراج نہیں ملا۔';

  @override
  String get incomeColName => 'نام';

  @override
  String get incomeColDescription => 'تفصیل';

  @override
  String get incomeColDate => 'تاریخ';

  @override
  String get incomeColSchedule => 'شیڈول';

  @override
  String get incomeColTime => 'وقت';

  @override
  String get incomeColAmount => 'رقم';

  @override
  String get incomeColActions => 'اقدامات';

  @override
  String get incomeFieldAmount => 'رقم';

  @override
  String get incomeFieldAmountRequired => 'رقم (₹) *';

  @override
  String get incomeFieldDate => 'تاریخ';

  @override
  String get incomeFieldDateRequired => 'تاریخ *';

  @override
  String get incomeFieldTime => 'وقت';

  @override
  String get incomeFieldSchedule => 'شیڈول';

  @override
  String get incomeFieldPaymentMode => 'ادائیگی کا طریقہ';

  @override
  String get incomeFieldNotes => 'نوٹس';

  @override
  String get incomeFieldSourceRequired => 'ذریعہ کا نام *';

  @override
  String get incomeHintSource => 'مثلاً کلائنٹ ادائیگی، فروخت، تنخواہ';

  @override
  String get incomeHintFixedSource => 'مثلاً ماہانہ تنخواہ، بونس';

  @override
  String get incomeFieldDescription => 'تفصیل';

  @override
  String get incomeHintDescription => 'اختیاری تفصیلات...';

  @override
  String get incomeFieldNotesOptional => 'نوٹس / حوالہ (اختیاری)';

  @override
  String get incomeHintNotes => 'مثلاً لین دین کی آئی ڈی، رسید #، یا تبصرہ';

  @override
  String get incomeFieldAccountRequired => 'اکاؤنٹ *';

  @override
  String get incomeSelectAccountHint => 'ایک اکاؤنٹ منتخب کریں';

  @override
  String get incomeAssociatedWallet => 'متعلقہ والٹ';

  @override
  String get incomeNoWallet => 'کوئی والٹ نہیں';

  @override
  String get incomeValidationSourceRequired => 'ذریعہ کا نام ضروری ہے';

  @override
  String get incomeValidationIncomeSourceRequired => 'آمدنی کا ذریعہ ضروری ہے';

  @override
  String get incomeValidationAmountInvalid => 'درست رقم درج کریں';

  @override
  String get incomeActionView => 'دیکھیں';

  @override
  String get incomeActionSave => 'محفوظ کریں';

  @override
  String get incomeActionSaveIncome => 'آمدنی محفوظ کریں';

  @override
  String get incomeScheduleMonthly => 'ماہانہ';

  @override
  String get incomeScheduleWeekly => 'ہفتہ وار';

  @override
  String get incomeScheduleQuarterly => 'سہ ماہی';

  @override
  String get incomeScheduleYearly => 'سالانہ';

  @override
  String get incomeScheduleDaily => 'روزانہ';

  @override
  String get incomeScheduleOneTime => 'ایک بار';

  @override
  String get incomeDateAll => 'تمام تاریخیں';

  @override
  String get incomeDateToday => 'آج';

  @override
  String get incomeDateThisWeek => 'اس ہفتے';

  @override
  String get incomeDateThisMonth => 'اس مہینے';

  @override
  String get incomeDateLastMonth => 'پچھلا مہینہ';

  @override
  String get incomeDateThisYear => 'اس سال';

  @override
  String get incomeCatAll => 'تمام زمرے';

  @override
  String get incomeCatSalesRevenue => 'فروخت اور آمدنی';

  @override
  String get incomeCatClientRetainer => 'کلائنٹ ریٹینر';

  @override
  String get incomeCatBusiness => 'کاروبار';

  @override
  String get incomeCatFreelance => 'فری لانس';

  @override
  String get incomeCatInvestmentReturn => 'سرمایہ کاری کا منافع';

  @override
  String get incomeCatInvestment => 'سرمایہ کاری';

  @override
  String get incomeCatConsulting => 'مشاورت';

  @override
  String get incomeCatSalary => 'تنخواہ';

  @override
  String get incomeCatRentIncome => 'کرایہ کی آمدنی';

  @override
  String get incomeCatDividends => 'منافع حصص';

  @override
  String get incomeCatGift => 'تحفہ';

  @override
  String get incomeCatBonus => 'بونس';

  @override
  String get incomeCatOtherIncome => 'دیگر آمدنی';

  @override
  String get incomeCatOther => 'دیگر';

  @override
  String get incomePayUpi => 'یو پی آئی (UPI)';

  @override
  String get incomePayBankTransfer => 'بینک ٹرانسفر';

  @override
  String get incomePayCash => 'نقد';

  @override
  String get incomePayCard => 'کارڈ';

  @override
  String get incomePayCheque => 'چیک';

  @override
  String get incomePayNetBanking => 'نیٹ بینکنگ';

  @override
  String get expenseTitle => 'اخراجات';

  @override
  String get expenseSubtitle => 'اپنی خرچ کی عادات کی نگرانی اور کنٹرول کریں';

  @override
  String get expenseTotalSpend => 'کل خرچ';

  @override
  String get expenseUpdatedLive => 'براہ راست اپ ڈیٹ';

  @override
  String get expenseDailyAverage => 'روزانہ اوسط';

  @override
  String get expenseDailyAvgShort => 'روزانہ اوسط';

  @override
  String get expensePerDayAnalysis => 'یومیہ تجزیہ';

  @override
  String get expenseTotalTransactions => 'کل لین دین';

  @override
  String get expenseRecordsLabel => 'ریکارڈز';

  @override
  String expenseAcrossCategories(int count) {
    return '$count زمروں میں';
  }

  @override
  String get expenseSearchHint => 'اخراجات تلاش کریں...';

  @override
  String get expenseFilterTitle => 'اخراجات فلٹر کریں';

  @override
  String get expenseTabExpenses => 'اخراجات';

  @override
  String get expenseTabFixed => 'مقررہ خرچ';

  @override
  String get expenseTabAdditional => 'اضافی خرچ';

  @override
  String get expenseTabSpendWise => 'SpendWise';

  @override
  String get expenseNoExpensesFound => 'کوئی اخراجات نہیں ملے۔';

  @override
  String get expenseNoRecordsCreate =>
      'کوئی ریکارڈ نہیں ملا۔ نیا بنانے کے لیے اوپر شامل کریں بٹن پر کلک کریں۔';

  @override
  String get expenseDeleteConfirmTitle => 'خرچ حذف کریں؟';

  @override
  String expenseDeleteConfirmMessage(String title, String amount) {
    return 'کیا آپ واقعی \"$title\" ($amount) کو حذف کرنا چاہتے ہیں؟';
  }

  @override
  String get expenseDeletedSuccess => 'خرچ حذف کر دیا گیا۔';

  @override
  String get expenseDeleteError => 'خرچ حذف نہیں کیا جا سکا۔';

  @override
  String get expenseLoadError => 'اخراجات لوڈ نہیں ہو سکے۔';

  @override
  String expenseIncompleteWarning(int count) {
    return '$count خرچ ریکارڈز میں تفصیلات نامکمل ہیں۔ نامکمل رقوم کل میں شامل نہیں ہیں۔';
  }

  @override
  String get expenseCatOfficeRent => 'دفتر کا کرایہ';

  @override
  String get expenseCatUtilities => 'یوٹیلیٹیز';

  @override
  String get expenseCatUtilitiesBills => 'یوٹیلیٹیز اور بلز';

  @override
  String get expenseCatHardwareSupplies => 'ہارڈویئر سامان';

  @override
  String get expenseCatSuppliesHardware => 'سامان اور ہارڈویئر';

  @override
  String get expenseCatStaffPayroll => 'عملہ اور تنخواہ';

  @override
  String get expenseCatTravel => 'سفر';

  @override
  String get expenseCatTravelFuel => 'سفر اور ایندھن';

  @override
  String get expenseCatSoftwareTools => 'سافٹ ویئر اور ٹولز';

  @override
  String get expenseCatFoodTea => 'کھانا اور چائے';

  @override
  String get expenseCatFoodRefreshments => 'کھانا اور ریفریشمنٹ';

  @override
  String get expenseCatOther => 'دیگر خرچ';

  @override
  String get expenseCatGeneral => 'عمومی';

  @override
  String get expenseDateLast7Days => 'گزشتہ 7 دن';

  @override
  String get expenseDateThisQuarter => 'اس سہ ماہی';

  @override
  String get expenseTypeFixed => 'مقررہ';

  @override
  String get expenseTypeAdditional => 'اضافی';

  @override
  String get expenseTooltipEdit => 'خرچ میں ترمیم کریں';

  @override
  String get expenseTooltipDelete => 'خرچ حذف کریں';

  @override
  String get expenseSourceNameLabel => 'ذریعہ کا نام';

  @override
  String get expenseAddFixedTitle => 'مقررہ خرچ شامل کریں';

  @override
  String get expenseEditFixedTitle => 'مقررہ خرچ میں ترمیم کریں';

  @override
  String get expenseAddAdditionalTitle => 'اضافی خرچ شامل کریں';

  @override
  String get expenseEditAdditionalTitle => 'اضافی خرچ میں ترمیم کریں';

  @override
  String get expenseAddFixedButton => 'مقررہ خرچ شامل کریں';

  @override
  String get expenseAddAdditionalButton => 'اضافی خرچ شامل کریں';

  @override
  String get expenseAddSpendWiseButton => 'SpendWise پروڈکٹ شامل کریں';

  @override
  String get expenseFieldNameRequired => 'خرچ کا نام *';

  @override
  String get expenseHintFixedName => 'مثلاً دفتر کا کرایہ';

  @override
  String get expenseHintAdditionalName => 'مثلاً ہنگامی لیپ ٹاپ مرمت';

  @override
  String get expenseSyncError =>
      'مقامی طور پر محفوظ ہو گیا؛ سرور سے مطابقت پذیری نہ ہو سکی۔';

  @override
  String get expenseSpendWiseSubtitle =>
      'ملکیتی مصنوعات، وارنٹی، اور دیکھ بھال یا چلانے کے اخراجات ٹریک کریں۔';

  @override
  String get expenseSpendWiseTotalProducts => 'کل مصنوعات';

  @override
  String get expenseSpendWiseTotalPurchase => 'کل خریداری کی قیمت';

  @override
  String get expenseSpendWiseTotalAdditional => 'کل اضافی اخراجات';

  @override
  String get expenseSpendWiseEmpty =>
      'ابھی تک کوئی SpendWise پروڈکٹ نہیں ہے۔ شامل کرنے کے لیے اوپر + SpendWise پروڈکٹ شامل کریں پر کلک کریں۔';

  @override
  String expenseSpendWiseRowSummary(String purchase, String additional) {
    return 'خریداری: $purchase • اضافی: $additional';
  }

  @override
  String get expenseSpendWiseFieldName => 'پروڈکٹ کا نام *';

  @override
  String get expenseSpendWiseFieldPurchase => 'خریداری کی قیمت (₹) *';

  @override
  String get expenseSpendWiseFieldAdditional => 'اضافی اخراجات (₹)';

  @override
  String get expenseEditTitle => 'خرچ میں ترمیم کریں';

  @override
  String get expenseAddedSuccess => 'خرچ شامل کر دیا گیا۔';

  @override
  String get expenseUpdatedSuccess => 'خرچ اپ ڈیٹ ہو گیا۔';

  @override
  String get expenseSaveError => 'خرچ محفوظ نہیں ہو سکا۔';

  @override
  String get expenseRecordedSuccess => 'خرچ درج کر دیا گیا۔';

  @override
  String get expenseSaveEntryButton => 'خرچ اندراج محفوظ کریں';

  @override
  String get expenseFieldSourceNameRequired => 'ذریعہ کا نام *';

  @override
  String get expenseFieldPaidToDesc => 'ادائیگی وصول کنندہ / تفصیل';

  @override
  String get expenseTabMoneyOut => 'خرچ (رقم باہر)';

  @override
  String get expenseAccountChangedReopen =>
      'فعال اکاؤنٹ تبدیل ہو گیا ہے۔ ترمیم کرنے کے لیے خرچ دوبارہ کھولیں۔';

  @override
  String get expenseValidationEnterDesc => 'براہ کرم تفصیل درج کریں';

  @override
  String get expenseValidationEnterAmount => 'براہ کرم درست رقم درج کریں';

  @override
  String get expenseValidationSelectCategory => 'براہ کرم زمرہ منتخب کریں';

  @override
  String get expenseNotesRefLabel => 'نوٹس / حوالہ (اختیاری)';

  @override
  String get expenseNotesRefHint => 'مثلاً ٹرانزیکشن آئی ڈی، رسید #، یا تبصرہ';

  @override
  String get expenseCloseDialogTooltip => 'ڈائیلاگ بند کریں';

  @override
  String get expenseCatFood => 'کھانا';

  @override
  String get expenseCatShopping => 'خریداری';

  @override
  String get expenseCatRent => 'کرایہ';

  @override
  String get expenseCatEducation => 'تعلیم';

  @override
  String get expenseCatMedical => 'طبی';

  @override
  String get expenseCatEntertainment => 'تفریح';

  @override
  String get expenseCatFuel => 'ایندھن';

  @override
  String get expenseCatBills => 'بلز';

  @override
  String get expenseHintHouseRent => 'مثلاً گھر کا کرایہ، انٹرنیٹ بل';

  @override
  String get purchaseSubtitle =>
      'ایک ہی جگہ پر اپنے کراس اسٹور خریداری بلز، اسٹور کے لحاظ سے لائلٹی بیلنس اور وارنٹی مصنوعات ٹریک کریں۔';

  @override
  String get purchaseSyncData => 'ڈیٹا سنک کریں';

  @override
  String get purchaseSyncing => 'سنک ہو رہا ہے...';

  @override
  String get purchaseLinkStore => 'اسٹور لنک کریں';

  @override
  String get purchaseLinkAStore => 'اسٹور جوڑیں';

  @override
  String get purchaseSelectAccountBody =>
      'خریداری اور لائلٹی تفصیلات دیکھنے کے لیے سائن ان کریں اور فعال اکاؤنٹ منتخب کریں۔';

  @override
  String purchaseIntegrationAccepted(String name) {
    return 'انضمام \"$name\" قبول کر لیا گیا۔';
  }

  @override
  String purchaseIntegrationUpdated(String name) {
    return 'انضمام \"$name\" اپ ڈیٹ ہو گیا۔';
  }

  @override
  String get purchaseIntegrationUpdateError => 'انضمام اپ ڈیٹ کرنے میں ناکامی۔';

  @override
  String get purchaseActiveStoreIntegrations => 'فعال اسٹور انضمام';

  @override
  String purchaseActiveStoresCount(int count) {
    return '$count فعال اسٹورز';
  }

  @override
  String get purchaseNoStoresLinked =>
      'ابھی تک کوئی اسٹور لنک نہیں ہے۔ جڑنے کے لیے اسٹور لنک کریں پر ٹیپ کریں۔';

  @override
  String get purchaseAccept => 'قبول کریں';

  @override
  String get purchaseReject => 'مسترد کریں';

  @override
  String get purchaseStatusAccepted => 'منظور شدہ';

  @override
  String get purchaseStatusRejected => 'مسترد شدہ';

  @override
  String get purchaseStatusPending => 'زیر التواء';

  @override
  String get purchaseStatusPaid => 'ادا شدہ';

  @override
  String get purchaseLoyaltyPoints => 'لائلٹی پوائنٹس';

  @override
  String get purchaseAvailableBalanceUpper => 'دستیاب بیلنس';

  @override
  String get purchaseLifetimeEarnedUpper => 'کل کمائے گئے';

  @override
  String get purchaseTotalRedeemedUpper => 'کل ریڈیم کیے گئے';

  @override
  String purchasePointsValue(String points) {
    return '$points پوائنٹس';
  }

  @override
  String get purchaseTabStoreBalances => 'اسٹور پوائنٹس اور بیلنس';

  @override
  String get purchaseTabPointLedger => 'پوائنٹ ہسٹری لیجر';

  @override
  String get purchaseTabInvoices => 'خریداری انوائسز';

  @override
  String get purchaseTabWarranty => 'وارنٹی مصنوعات';

  @override
  String get purchasePointsAcrossStores => 'اسٹورز میں کمائے گئے پوائنٹس';

  @override
  String get purchasePointsAcrossStoresDesc =>
      'ہر CLIKS Business اسٹور میں آپ نے کتنے لائلٹی پوائنٹس جمع کیے ہیں اور ان کی قدر دیکھیں۔';

  @override
  String get purchaseNoStoreLoyaltyPoints =>
      'کوئی اسٹور لائلٹی پوائنٹس نہیں ملے';

  @override
  String get purchaseNoStoreLoyaltyPointsDesc =>
      'جب بھی آپ بلنگ کے لیے CLIKS Business استعمال کرنے والے کسی اسٹور سے خریداری کریں گے، تو اس دکان کے لائلٹی پوائنٹس خود بخود یہاں نظر آئیں گے۔';

  @override
  String purchaseMerchantIdLabel(String id) {
    return 'مرچنٹ آئی ڈی: $id';
  }

  @override
  String purchaseViewStoreBills(int count) {
    return 'اسٹور بلز دیکھیں ($count)';
  }

  @override
  String get purchaseSummaryTitle => 'لائلٹی پوائنٹس اور خریداری کا خلاصہ';

  @override
  String get purchaseAvailablePoints => 'دستیاب پوائنٹس';

  @override
  String get purchaseLifetimeEarned => 'کل کمائے گئے';

  @override
  String get purchaseTotalRedeemed => 'کل ریڈیم کیے گئے';

  @override
  String get purchaseLoading => 'لوڈ ہو رہا ہے...';

  @override
  String get purchaseUnavailable => 'دستیاب نہیں';

  @override
  String get purchaseColMerchant => 'مرچنٹ';

  @override
  String get purchaseColPointsEarned => 'کمائے گئے پوائنٹس';

  @override
  String get purchaseColInvoiceRef => 'انوائس حوالہ';

  @override
  String purchaseAllStoreInvoices(int count) {
    return 'تمام اسٹور انوائسز ($count)';
  }

  @override
  String purchaseStoreInvoices(String store, int count) {
    return '$store انوائسز ($count)';
  }

  @override
  String get purchaseInvoicesSubtitle =>
      'سرور کی جانب سے بھیجے گئے ڈیجیٹل خریداری بلز دکھائے جا رہے ہیں';

  @override
  String purchaseAccountLabel(String id) {
    return 'اکاؤنٹ #$id';
  }

  @override
  String get purchaseSearchInvoiceHint => 'انوائس # تلاش کریں...';

  @override
  String get purchaseFilterByShop => 'دکان کے مطابق فلٹر کریں';

  @override
  String get purchaseGstTaxUpper => 'جی ایس ٹی ٹیکس';

  @override
  String get purchaseViewItems => 'اشیاء دیکھیں >';

  @override
  String get purchaseWarrantyUnavailableTitle => 'وارنٹی ٹریکنگ دستیاب نہیں';

  @override
  String get purchaseWarrantyUnavailableDesc =>
      'موجودہ Books Purchases API معاہدے میں کوئی وارنٹی ٹریکنگ اینڈپوائنٹ متعین نہیں ہے۔';

  @override
  String get purchaseSelectStoreTitle => 'منسلک اسٹور منتخب کریں';

  @override
  String get purchaseSelectStoreSubtitle =>
      'کسی مخصوص اسٹور کے لیے انوائسز اور لائلٹی پوائنٹس فلٹر کریں';

  @override
  String get purchaseAllStoresCombined => 'تمام اسٹورز (مشترکہ)';

  @override
  String get purchaseAllStoresCombinedDesc =>
      'تمام مرچنٹس کے خریداری بلز اور پوائنٹس دکھائیں';

  @override
  String get purchaseNoMerchantsAvailable => 'کوئی مرچنٹ دستیاب نہیں ہے۔';

  @override
  String get purchaseSelectArrow => 'منتخب کریں ←';

  @override
  String purchaseInvoiceNumber(String id) {
    return 'انوائس #$id';
  }

  @override
  String get purchaseUnableLoadInvoice => 'انوائس کی تفصیلات لوڈ نہیں ہو سکیں۔';

  @override
  String get purchaseNoLineItems =>
      'اس انوائس کے لیے کوئی آئٹم تفصیلات دستیاب نہیں ہیں۔';

  @override
  String purchaseQtyRate(String qty, String price) {
    return 'مقدار: $qty × ₹$price';
  }

  @override
  String get purchaseGrandTotal => 'مجموعی رقم';

  @override
  String get purchaseRulesTitle => 'لائلٹی پوائنٹس کے اصول اور کیلکولیٹر';

  @override
  String get purchaseRulesSubtitle =>
      'CLIKS Business میں اسٹور کی ترتیبات کے ذریعے منظم';

  @override
  String get purchaseRulesEarningTitle => '1. کمانے کا تناسب';

  @override
  String get purchaseRulesEarningDesc =>
      'CLIKS Business میں ترتیب دی گئی اسٹور کمائی کی شرح۔';

  @override
  String get purchaseRulesRedemptionTitle => '2. ریڈیمپشن تناسب';

  @override
  String get purchaseRulesRedemptionDesc =>
      'چیک آؤٹ پر پوائنٹس نقد رعایت میں تبدیل ہوتے ہیں۔';

  @override
  String get purchaseRulesCalcLabel => 'خریداری کی رقم کے لیے حساب کریں (₹):';

  @override
  String get purchaseRulesPointsEarned => 'کمائے گئے پوائنٹس:';

  @override
  String get purchaseRulesRedemptionValue => 'ریڈیمپشن نقد قدر:';

  @override
  String get acctTitle => 'مالیات';

  @override
  String get acctSubtitle =>
      'ایک ہی جگہ پر اپنی آمدنی، مقررہ لاگت اور روزمرہ کے اخراجات کو ٹریک کریں۔';

  @override
  String get acctSelectAccountBody =>
      'مالیات دیکھنے کے لیے ایک اکاؤنٹ منتخب کریں۔';

  @override
  String get acctRequestFailed =>
      'درخواست ناکام ہو گئی۔ براہ کرم دوبارہ کوشش کریں۔';

  @override
  String get acctTotalIncomeUpper => 'کل آمدنی';

  @override
  String get acctTotalExpensesUpper => 'کل اخراجات';

  @override
  String get acctMonthlySavingsUpper => 'ماہانہ بچت';

  @override
  String get acctNetWorthUpper => 'خالص مالیت';

  @override
  String get acctTaxDeductions => 'ٹیکس اور کٹوتیاں';

  @override
  String get acctEstimatedTaxDueUpper => 'متوقع واجب الادا ٹیکس';

  @override
  String get acctTotalTaxPaid => 'کل ادا شدہ ٹیکس';

  @override
  String get acctAllTimePL => 'کل نفع/نقصان';

  @override
  String get acctMobileTabOverview => 'جائزہ';

  @override
  String get acctMobileTabBudgetGoals => 'بجٹ اور اہداف';

  @override
  String get acctMobileTabLoansDebt => 'قرضے';

  @override
  String get acctMobileTabBillsTaxes => 'بلز اور ٹیکس';

  @override
  String get acctBudgetPlanner => 'بجٹ پلانر';

  @override
  String get acctMonthlyBudgetLimitUpper => 'ماہانہ بجٹ حد';

  @override
  String get acctSetMonthlyBudgetLimit => 'ماہانہ بجٹ حد مقرر کریں';

  @override
  String get acctMonthlyLimitLabel => 'ماہانہ حد';

  @override
  String get acctInvalidBudgetError => 'درست ماہانہ بجٹ رقم درج کریں۔';

  @override
  String get acctMonthlyBudgetUpdated => 'ماہانہ بجٹ اپ ڈیٹ ہو گیا۔';

  @override
  String get acctEditLimit => 'حد میں ترمیم کریں';

  @override
  String get acctExpensesUpper => 'اخراجات';

  @override
  String get acctRemainingUpper => 'باقی';

  @override
  String get acctUsage => 'استعمال';

  @override
  String get acctFinanceSettings => 'مالیاتی ترتیبات';

  @override
  String get acctCurrency => 'کرنسی';

  @override
  String get acctFiscalYearStart => 'مالی سال کا آغاز';

  @override
  String get acctMonthJan01 => 'جنوری (01)';

  @override
  String get acctMonthApr04 => 'اپریل (04)';

  @override
  String get acctMonthJul07 => 'جولائی (07)';

  @override
  String get acctFinanceSettingsUpdated => 'مالیاتی ترتیبات اپ ڈیٹ ہو گئیں۔';

  @override
  String get acctSegregationGoals => 'تقسیم کے اہداف';

  @override
  String get acctGoalsSubtitle =>
      'اپنے مالیاتی اہداف اور مجموعی بچت کی پیشرفت کو ٹریک کریں۔';

  @override
  String get acctAddGoal => 'ہدف شامل کریں';

  @override
  String get acctAddSegregationGoal => 'تقسیم ہدف شامل کریں';

  @override
  String get acctGoalNameRequired => 'ہدف کا نام *';

  @override
  String get acctHintGoalName => 'مثلاً ہنگامی فنڈ';

  @override
  String get acctTargetAmountRequired => 'ہدف رقم (₹) *';

  @override
  String get acctInvalidGoalError => 'درست ہدف کا نام اور رقم درج کریں۔';

  @override
  String acctGoalCreated(String name) {
    return 'ہدف \"$name\" بنایا گیا۔';
  }

  @override
  String get acctGoalsCreated => 'بنائے گئے اہداف';

  @override
  String get acctTotalGoalValue => 'کل ہدف قدر';

  @override
  String get acctTotalAmountSaved => 'کل بچائی گئی رقم';

  @override
  String get acctRemainingAmount => 'باقی رقم';

  @override
  String get acctMonthlyContributionRequired => 'مطلوبہ ماہانہ حصہ';

  @override
  String get acctOverallProgressPct => 'مجموعی پیشرفت (%)';

  @override
  String get acctNoGoalsMobile =>
      'ابھی تک کوئی ہدف نہیں ہے۔ بنانے کے لیے + ہدف شامل کریں پر ٹیپ کریں۔';

  @override
  String acctRemainingPrefix(String amount) {
    return 'باقی: $amount';
  }

  @override
  String get acctInvestmentPortfolio => 'سرمایہ کاری پورٹ فولیو';

  @override
  String get acctInvestmentPortfolioUpper => 'سرمایہ کاری پورٹ فولیو';

  @override
  String get acctAddInvestment => 'سرمایہ کاری شامل کریں';

  @override
  String get acctAddAssetToPortfolio => 'پورٹ فولیو میں اثاثہ شامل کریں';

  @override
  String get acctAssetNameRequired => 'اثاثے کا نام *';

  @override
  String get acctHintAssetName => 'مثلاً نفٹی 50 انڈیکس';

  @override
  String get acctAssetTypeUpper => 'اثاثے کی قسم';

  @override
  String get acctAssetMutualFund => 'میوچل فنڈ';

  @override
  String get acctAssetStocks => 'اسٹاکس';

  @override
  String get acctAssetEtf => 'ای ٹی ایف';

  @override
  String get acctAssetBonds => 'بانڈز';

  @override
  String get acctAssetGold => 'سونا';

  @override
  String get acctAssetRealEstate => 'ریئل اسٹیٹ';

  @override
  String get acctAmountInvestedRequired => 'سرمایہ کاری شدہ رقم (₹) *';

  @override
  String get acctCurrentValueLabel => 'موجودہ قدر (₹)';

  @override
  String get acctPurchaseDateUpper => 'خریداری کی تاریخ';

  @override
  String get acctNotesOptionalUpper => 'نوٹس (اختیاری)';

  @override
  String get acctHintLongTermSip => 'مثلاً طویل مدتی ایس آئی پی';

  @override
  String get acctInvalidAssetError => 'اثاثے کا نام اور درست رقم درج کریں۔';

  @override
  String get acctConfirmAssetAddition => 'اثاثہ شامل کرنے کی تصدیق کریں';

  @override
  String get acctMarketValue => 'مارکیٹ ویلیو';

  @override
  String get acctMarketValueUpper => 'مارکیٹ ویلیو';

  @override
  String get acctCostBasis => 'لاگت کی بنیاد';

  @override
  String get acctCostBasisUpper => 'لاگت کی بنیاد';

  @override
  String get acctTotalPrincipalInvested => 'کل اصل سرمایہ کاری';

  @override
  String get acctEmptyPortfolio =>
      'آپ کا پورٹ فولیو خالی ہے۔ اپنا پہلا اثاثہ شامل کریں!';

  @override
  String get acctNoHoldingsMobile =>
      'ابھی تک کوئی ہولڈنگ درج نہیں ہے۔ ٹریک کرنے کے لیے + سرمایہ کاری شامل کریں پر ٹیپ کریں۔';

  @override
  String get acctInvestmentRemoved => 'سرمایہ کاری ہٹا دی گئی۔';

  @override
  String get acctSalaryPensionRecords => 'تنخواہ اور پنشن ریکارڈز';

  @override
  String get acctAddSalary => 'تنخواہ شامل کریں';

  @override
  String get acctAddSalaryRecord => 'تنخواہ ریکارڈ شامل کریں';

  @override
  String get acctEmployerRequired => 'آجر *';

  @override
  String get acctHintEmployer => 'مثلاً ٹیک کارپ';

  @override
  String get acctInvalidSalaryError => 'آجر اور درست رقم درج کریں۔';

  @override
  String get acctSalarySaved => 'تنخواہ کا ریکارڈ محفوظ ہو گیا۔';

  @override
  String get acctSaveSalary => 'تنخواہ محفوظ کریں';

  @override
  String get acctSalary => 'تنخواہ';

  @override
  String get acctRecordPension => 'پنشن درج کریں';

  @override
  String get acctRecordPensionContribution => 'پنشن شراکت درج کریں';

  @override
  String get acctFundNameRequired => 'فنڈ کا نام *';

  @override
  String get acctHintFundName => 'مثلاً این پی ایس';

  @override
  String get acctInvalidPensionError => 'فنڈ کا نام اور درست رقم درج کریں۔';

  @override
  String get acctPensionSaved => 'پنشن شراکت محفوظ ہو گئی۔';

  @override
  String get acctSavePension => 'پنشن محفوظ کریں';

  @override
  String get acctPension => 'پنشن';

  @override
  String get acctNoSalaryPension => 'کوئی تنخواہ یا پنشن ریکارڈ نہیں ملا۔';

  @override
  String get acctPropertyRentRecords => 'جائیداد اور کرایہ ریکارڈز';

  @override
  String get acctAddProperty => 'جائیداد شامل کریں';

  @override
  String get acctPropertyNameRequired => 'جائیداد کا نام *';

  @override
  String get acctHintPropertyName => 'مثلاً 2BHK فلیٹ';

  @override
  String get acctTypeLabel => 'قسم';

  @override
  String get acctPropResidential => 'رہائشی';

  @override
  String get acctPropCommercial => 'تجارتی';

  @override
  String get acctPropLand => 'زمین';

  @override
  String get acctPropertyValueRequired => 'جائیداد کی قدر (₹) *';

  @override
  String get acctMonthlyRentRequired => 'ماہانہ کرایہ (₹) *';

  @override
  String get acctInvalidPropertyError => 'جائیداد کا نام اور قدر درج کریں۔';

  @override
  String get acctPropertyApiUnavailable =>
      'جائیداد API فی الحال دستیاب نہیں ہے۔';

  @override
  String get acctSaveProperty => 'جائیداد محفوظ کریں';

  @override
  String get acctProperty => 'جائیداد';

  @override
  String get acctNoPropertyRecords => 'کوئی جائیداد ریکارڈ نہیں ملا۔';

  @override
  String get acctRecordRent => 'کرایہ درج کریں';

  @override
  String get acctRentReceived => 'وصول شدہ';

  @override
  String get acctRentPaid => 'ادا شدہ';

  @override
  String get acctInvalidAmountError => 'درست رقم درج کریں۔';

  @override
  String get acctRentRecorded => 'کرایہ درج ہو گیا۔';

  @override
  String get acctSaveRent => 'کرایہ محفوظ کریں';

  @override
  String get acctLoanMap => 'قرض کا نقشہ';

  @override
  String get acctLoanMapDebt => 'قرض کا نقشہ اور واجبات';

  @override
  String get acctLoanMapSubtitle =>
      'متعدد قرضوں کا انتظام کریں، واجب الادا بیلنس ٹریک کریں اور تیزی سے قرض اتارنے کی منصوبہ بندی کریں۔';

  @override
  String get acctAddLoan => 'قرض شامل کریں';

  @override
  String get acctSaveLoan => 'قرض محفوظ کریں';

  @override
  String get acctLoanNameUpper => 'قرض کا نام';

  @override
  String get acctLoanTypeUpper => 'قرض کی قسم';

  @override
  String get acctLoanPersonal => 'ذاتی قرض';

  @override
  String get acctLoanHome => 'گھریلو قرض';

  @override
  String get acctLoanVehicle => 'گاڑی کا قرض';

  @override
  String get acctLoanEducation => 'تعلیمی قرض';

  @override
  String get acctLoanBusiness => 'کاروباری قرض';

  @override
  String get acctLoanCreditCard => 'کریڈٹ کارڈ';

  @override
  String get acctLenderNameUpper => 'قرض دہندہ کا نام';

  @override
  String get acctOriginalLoanAmountUpper => 'اصل قرض کی رقم';

  @override
  String get acctOutstandingPrincipalUpper => 'موجودہ واجب الادا اصل رقم';

  @override
  String get acctAnnualInterestRateUpper => 'سالانہ شرح سود (%)';

  @override
  String get acctMonthlyEmiUpper => 'ماہانہ قسط';

  @override
  String get acctRemainingTenureUpper => 'باقی مدت (ماہ)';

  @override
  String get acctLoanStartDateUpper => 'قرض شروع ہونے کی تاریخ';

  @override
  String get acctNextEmiDueDateUpper => 'اگلی قسط کی مقررہ تاریخ';

  @override
  String get acctEnableEmiReminders => 'قسط کی یاددہانی فعال کریں';

  @override
  String get acctRemindMe => 'مجھے یاد دلائیں';

  @override
  String acctDaysBefore(int days) {
    return '$days دن پہلے';
  }

  @override
  String get acctInvalidLoanError => 'قرض کا نام اور اصل رقم درج کریں۔';

  @override
  String acctLoanSaved(String name) {
    return 'قرض \"$name\" محفوظ ہو گیا۔';
  }

  @override
  String get acctTotalOutstandingDebtUpper => 'کل واجب الادا قرض';

  @override
  String get acctCurrentPrincipalDesc => 'موجودہ اصل رقم اور چارجز';

  @override
  String get acctTotalMonthlyEmiUpper => 'کل ماہانہ قسط';

  @override
  String get acctActiveLoanMinPayments => 'فعال قرض کی کم از کم اقساط';

  @override
  String get acctActiveLoansUpper => 'فعال قرضے';

  @override
  String get acctLoansNotSettled => 'مکمل طور پر ادا نہ کیے گئے قرضے';

  @override
  String get acctEstimatedDebtFreeDateUpper => 'متوقع قرض سے نجات کی تاریخ';

  @override
  String get acctEstimateBasedOnPlan => 'موجودہ منصوبے پر مبنی اندازہ';

  @override
  String get acctNotCalculated => 'حساب نہیں لگایا گیا';

  @override
  String get acctYourLoans => 'آپ کے قرضے';

  @override
  String get acctRemoveLoanTooltip => 'قرض ہٹائیں';

  @override
  String get acctUpcomingEmiReminders => 'آنے والی قسط کی یاددہانیاں';

  @override
  String get acctNoUpcomingEmi => 'آنے والی قسط کی کوئی تاریخ دستیاب نہیں ہے۔';

  @override
  String get acctDebtPayoffPlanner => 'قرض ادائیگی پلانر';

  @override
  String get acctDebtPayoffDisclaimer =>
      'متوقع نتائج ماہانہ کم ہوتے بیلنس سود کا استعمال کرتے ہیں۔';

  @override
  String get acctAdditionalMonthlyRepaymentUpper => 'اضافی ماہانہ ادائیگی';

  @override
  String get acctDebtSnowball => 'ڈیٹ اسنو بال';

  @override
  String get acctDebtAvalanche => 'ڈیٹ ایوالانچ';

  @override
  String get acctSnowball => 'اسنو بال';

  @override
  String get acctAvalanche => 'ایوالانچ';

  @override
  String get acctEstimatedRemainingInterestUpper => 'متوقع باقی سود';

  @override
  String get acctEstimatedInterestSavingsUpper => 'متوقع سود کی بچت';

  @override
  String get acctEstimatedMonthsSavedUpper => 'متوقع بچائے گئے ماہ';

  @override
  String get acctRecommendedOrder => 'تجویز کردہ ترتیب';

  @override
  String get acctNoLoansToPrioritize => 'ترجیح دینے کے لیے کوئی قرض نہیں۔';

  @override
  String get acctMonthlyPaymentAllocation => 'ماہانہ ادائیگی کی تقسیم';

  @override
  String get acctNoPaymentsToAllocate => 'تقسیم کرنے کے لیے کوئی ادائیگی نہیں۔';

  @override
  String get acctOutstanding => 'واجب الادا';

  @override
  String get acctMonthlyEmi => 'ماہانہ قسط';

  @override
  String get acctActive => 'فعال';

  @override
  String get acctDebtFreeStatusEmpty =>
      'قرض سے آزاد حیثیت • ادائیگی کا وقت معلوم کرنے کے لیے قرض شامل کریں۔';

  @override
  String acctEstimatedDebtFreeMonths(int months) {
    return 'تقریباً $months ماہ میں قرض سے نجات۔';
  }

  @override
  String acctLoansTrackedUnderPlan(String plan) {
    return '$plan منصوبے کے تحت فعال قرضے ٹریک کیے گئے۔';
  }

  @override
  String get acctBillsReminders => 'بلز اور یاددہانیاں';

  @override
  String get acctAddBill => 'بل شامل کریں';

  @override
  String get acctAddBillReminder => 'بل یاددہانی شامل کریں';

  @override
  String get acctBillNameUpper => 'بل کا نام';

  @override
  String get acctAmountUpper => 'رقم';

  @override
  String get acctCycleUpper => 'دورانیہ';

  @override
  String get acctCreateBill => 'بل بنائیں';

  @override
  String get acctInvalidBillError => 'بل کا نام اور درست رقم درج کریں۔';

  @override
  String acctBillCreated(String name) {
    return 'بل \"$name\" بنایا گیا۔';
  }

  @override
  String get acctNoRecurringBills =>
      'کوئی بار بار آنے والا بل سیٹ نہیں ہے۔ اپنی پہلی بل یاددہانی شامل کریں!';

  @override
  String get acctNoRecurringBillsMobile =>
      'کوئی بار بار آنے والا بل نہیں ہے۔ بنانے کے لیے + بل شامل کریں پر ٹیپ کریں۔';

  @override
  String get acctBillDeleted => 'بل حذف ہو گیا۔';

  @override
  String acctBillNamedDeleted(String name) {
    return 'بل \"$name\" حذف ہو گیا۔';
  }

  @override
  String acctBillSaved(String name) {
    return 'بل \"$name\" محفوظ ہو گیا۔';
  }

  @override
  String get acctBillDefaultName => 'بل';

  @override
  String get acctStatusPaid => 'ادا شدہ';

  @override
  String get acctStatusOverdue => 'میعاد گزشتہ';

  @override
  String get acctStatusPending => 'زیر التواء';

  @override
  String get acctToPay => 'واجب الادا';

  @override
  String get acctToReceive => 'وصول طلب';

  @override
  String get acctPaidCheck => 'ادا شدہ ✓';

  @override
  String get acctMarkPaid => 'ادا شدہ نشان زد کریں';

  @override
  String get acctReferenceNameRequired => 'حوالہ نام *';

  @override
  String get acctPaymentType => 'ادائیگی کی قسم';

  @override
  String get acctRepeatCycle => 'تکرار کا دورانیہ';

  @override
  String get acctInvalidReferenceBillError =>
      'حوالہ نام اور درست رقم درج کریں۔';

  @override
  String get peopleSubtitle =>
      'باہمی تعلقات، ذاتی پیشگیاں، دوستانہ قرضے ٹریک کریں اور لیجر الرٹس سیٹ کریں۔';

  @override
  String get peopleSelectAccountFirst => 'پہلے ایک اکاؤنٹ منتخب کریں۔';

  @override
  String get peopleSelectAccountBody =>
      'پیپل نیٹ ورک رابطے، گروپس، درخواستیں اور لیجر ریکارڈز لوڈ کرنے کے لیے اوپر بار میں فعال اکاؤنٹ منتخب کریں۔';

  @override
  String get peopleActionFailed =>
      'کارروائی ناکام ہو گئی۔ براہ کرم دوبارہ کوشش کریں۔';

  @override
  String get peopleDispatchAlert => 'الرٹ بھیجیں';

  @override
  String get peopleSearch => 'تلاش کریں';

  @override
  String get peopleLogTransaction => 'لین دین درج کریں';

  @override
  String get peopleAddContact => 'رابطہ شامل کریں';

  @override
  String get peopleAddPeopleContact => 'پیپل رابطہ شامل کریں';

  @override
  String get peopleContacts => 'رابطے';

  @override
  String get peopleGroups => 'گروپس';

  @override
  String peopleAllContactsCount(int count) {
    return 'تمام رابطے ($count)';
  }

  @override
  String get peopleSettled => 'طے شدہ';

  @override
  String get peopleFilterContacts => 'رابطے فلٹر کریں';

  @override
  String get peopleToReceiveUpper => 'وصول طلب';

  @override
  String get peopleToPayUpper => 'واجب الادا';

  @override
  String get peopleTotalLabel => 'کل';

  @override
  String get peopleReceivedLabel => 'وصول شدہ';

  @override
  String get peoplePaidLabel => 'ادا شدہ';

  @override
  String get peopleUnavailable => 'دستیاب نہیں';

  @override
  String get peopleSearchModalTitle => 'لوگ اور لیجر تلاش کریں';

  @override
  String get peopleSearchModalHint => 'رابطے، گروپس، لیجر میمو تلاش کریں...';

  @override
  String get peopleSearchBarHint =>
      'رابطے، گروپس، لیجر میمو یا الرٹس تلاش کریں...';

  @override
  String get peopleClear => 'صاف کریں';

  @override
  String get peopleDone => 'مکمل';

  @override
  String get peopleTabFinancialGroups => 'مالیاتی گروپس';

  @override
  String get peopleTabRequests => 'درخواستیں';

  @override
  String get peopleTabGlobalLedger => 'گلوبل لیجر';

  @override
  String get peopleTabRepaymentAlerts => 'واپسی الرٹس';

  @override
  String get peopleAll => 'تمام';

  @override
  String get peopleDefault => 'ڈیفالٹ';

  @override
  String get peopleConnected => 'منسلک';

  @override
  String get peopleDeclined => 'مسترد';

  @override
  String get peoplePendingRequest => 'زیر التواء درخواست';

  @override
  String get peopleHasCompany => 'کمپنی ہے';

  @override
  String get peopleNoCompany => 'کمپنی نہیں';

  @override
  String get peopleHasPhone => 'فون ہے';

  @override
  String get peopleHasEmail => 'ای میل ہے';

  @override
  String get peopleColProfileContact => 'پروفائل رابطہ';

  @override
  String get peopleColClassification => 'درجہ بندی';

  @override
  String get peopleColCompanyLink => 'کمپنی / لنک';

  @override
  String get peopleColPhoneEmail => 'فون / ای میل';

  @override
  String get peopleColNetExposure => 'خالص حیثیت';

  @override
  String get peopleContactActionsTooltip => 'رابطہ کارروائیاں';

  @override
  String get peoplePinContact => 'رابطہ پن کریں';

  @override
  String get peopleUnpinContact => 'رابطہ ان پن کریں';

  @override
  String get peopleEditProfile => 'پروفائل میں ترمیم کریں';

  @override
  String get peopleDeleteContact => 'رابطہ حذف کریں';

  @override
  String get peopleContactDeleted => 'رابطہ حذف کر دیا گیا۔';

  @override
  String get peopleContactCreatedPending =>
      'شخص بنایا گیا اور دعوت نامہ بھیجا گیا';

  @override
  String peopleContactAdded(String name) {
    return 'رابطہ \'$name\' شامل کیا گیا۔';
  }

  @override
  String peopleContactUpdated(String name) {
    return 'رابطہ \'$name\' اپ ڈیٹ ہو گیا۔';
  }

  @override
  String get peopleContactProfileUpdated => 'رابطہ پروفائل اپ ڈیٹ ہو گیا۔';

  @override
  String get peopleContactProfileUpdateFailed =>
      'رابطہ پروفائل اپ ڈیٹ کرنے میں ناکامی۔';

  @override
  String get peopleEditContactProfile => 'رابطہ پروفائل میں ترمیم کریں';

  @override
  String get peopleSaveProfileChanges => 'پروفائل تبدیلیاں محفوظ کریں';

  @override
  String get peopleBackToPeople => 'لوگوں پر واپس جائیں';

  @override
  String get peopleNetBalanceUpper => 'خالص بیلنس';

  @override
  String get peopleScheduleReminder => 'یاددہانی طے کریں';

  @override
  String get peopleNoContactTransactions =>
      'اس رابطے کے لیے ابھی تک کوئی لین دین درج نہیں ہے۔';

  @override
  String get peopleTransactionLogged => 'لین دین کامیابی سے درج ہو گیا۔';

  @override
  String get peopleTransactionDeleted => 'لین دین حذف ہو گیا۔';

  @override
  String get peopleDeleteTransactionTooltip => 'لین دین حذف کریں';

  @override
  String get peopleFailedLoadRecords => 'ریکارڈز لوڈ کرنے میں ناکامی۔';

  @override
  String get peopleFinancialGroupsTitle => 'مالیاتی گروپس اور سنڈیکیٹس';

  @override
  String get peopleFinancialGroupsSubtitle =>
      'تصدیق شدہ @bnxmail.com شراکت داروں کے ساتھ مشترکہ لیجر، کاروباری پولز اور کریڈٹ سرکلز۔';

  @override
  String get peopleCreateGroup => 'گروپ بنائیں';

  @override
  String get peopleCreateFirstGroup => 'اپنا پہلا گروپ بنائیں';

  @override
  String get peopleUnableLoadGroups => 'مالیاتی گروپس لوڈ نہیں ہو سکے۔';

  @override
  String get peopleNoGroupsTitle => 'ابھی تک کوئی مالیاتی گروپ نہیں';

  @override
  String get peopleNoGroupsDesc =>
      'مشترکہ سنڈیکیٹ، بچت سرکل یا پروجیکٹ اخراجات پول بنائیں۔ @bnxmail.com ایڈریس کے ذریعے شراکت داروں کو مدعو کریں۔';

  @override
  String get peopleModelSyndicateUpper => 'بزنس سنڈیکیٹ';

  @override
  String get peopleModelSavingsUpper => 'بچت اور شراکت پول';

  @override
  String get peopleModelProjectUpper => 'پروجیکٹ اخراجات';

  @override
  String get peopleModelLendingUpper => 'قرض اور کریڈٹ سرکل';

  @override
  String get peopleModelSyndicate => 'بزنس سنڈیکیٹ';

  @override
  String get peopleModelSavings => 'بچت اور شراکت پول';

  @override
  String get peopleModelProject => 'پروجیکٹ اخراجات';

  @override
  String get peopleModelLending => 'قرض اور کریڈٹ سرکل';

  @override
  String get peopleCollaborativeGroup => 'مشترکہ مالیاتی گروپ';

  @override
  String get peopleContributedUpper => 'شراکت';

  @override
  String get peopleOpenLedger => 'لیجر کھولیں';

  @override
  String peopleGroupCreated(String name) {
    return 'گروپ \'$name\' بنایا گیا۔';
  }

  @override
  String get peopleGroupDeleted => 'گروپ حذف ہو گیا۔';

  @override
  String get peopleDeleteGroup => 'گروپ حذف کریں';

  @override
  String get peopleBackToGroups => 'گروپس پر واپس جائیں';

  @override
  String get peopleIncomingRequestsTitle => 'آنے والی درخواستیں اور دعوت نامے';

  @override
  String get peopleIncomingRequestsSubtitle =>
      'آپ کے @bnxmail.com ایڈریس پر بھیجے گئے رابطہ کنکشنز اور مالیاتی گروپ دعوت نامے۔';

  @override
  String peopleRoleLabel(String role) {
    return 'کردار: $role';
  }

  @override
  String get peopleJoinedGroup => 'گروپ میں شامل ہو گئے۔';

  @override
  String get peopleRequestAccepted => 'درخواست قبول کر لی گئی۔';

  @override
  String get peopleInvitationDeclined => 'دعوت مسترد کر دی گئی۔';

  @override
  String get peopleRequestDeclined => 'درخواست مسترد کر دی گئی۔';

  @override
  String get peopleJoin => 'شامل ہوں';

  @override
  String get peopleJoinGroup => 'گروپ میں شامل ہوں';

  @override
  String get peopleAccept => 'قبول کریں';

  @override
  String get peopleDecline => 'مسترد کریں';

  @override
  String get peopleUnableLoadRequests => 'آنے والی درخواستیں لوڈ نہیں ہو سکیں۔';

  @override
  String get peopleNoPendingRequests => 'کوئی زیر التواء رابطہ درخواست نہیں';

  @override
  String get peopleNoPendingRequestsDesc =>
      'جب کوئی آپ کا @bnxmail.com ایڈریس اپنی ڈائریکٹری میں شامل کرے گا، تو آپ یہاں ان کی درخواست قبول یا مسترد کر سکتے ہیں۔';

  @override
  String get peopleSentLent => 'بھیجا / ادھار دیا';

  @override
  String get peopleReceivedBorrowed => 'وصول / ادھار لیا';

  @override
  String get peopleColExecutionDate => 'عملدرآمد کی تاریخ';

  @override
  String get peopleColNetworkContact => 'نیٹ ورک رابطہ';

  @override
  String get peopleColActivityDesc => 'سرگرمی کی تفصیل';

  @override
  String get peopleColLedgerFlow => 'لیجر بہاؤ';

  @override
  String get peopleSortHighLow => 'زیادہ ← کم';

  @override
  String get peopleSortLowHigh => 'کم ← زیادہ';

  @override
  String get peopleNoP2pActivities => 'کوئی درج P2P سرگرمی نہیں ملی۔';

  @override
  String get peopleColDueDate => 'مقررہ تاریخ';

  @override
  String get peopleColContact => 'رابطہ';

  @override
  String get peopleColMemo => 'میمو';

  @override
  String get peopleCompleted => 'مکمل';

  @override
  String get peopleZeroPendingAlerts => 'کوئی زیر التواء الرٹ طے نہیں ہے۔';

  @override
  String get peopleAlertSent => 'واپسی الرٹ بھیج دیا گیا۔';

  @override
  String get peopleSend => 'بھیجیں';

  @override
  String get peopleDeleteReminderTooltip => 'یاددہانی حذف کریں';

  @override
  String get peopleReminderRemoved => 'یاددہانی ہٹا دی گئی۔';

  @override
  String get peopleMarkPending => 'زیر التواء نشان زد کریں';

  @override
  String get peopleMarkCompleted => 'مکمل نشان زد کریں';

  @override
  String get peopleAlertMarkedPending => 'الرٹ زیر التواء نشان زد ہو گیا۔';

  @override
  String get peopleAlertMarkedCompleted => 'الرٹ مکمل نشان زد ہو گیا۔';

  @override
  String get peopleUpdateContactTitle => 'پیپل رابطہ اپ ڈیٹ کریں';

  @override
  String get peopleEnrollContactTitle => 'نیا رابطہ درج کریں';

  @override
  String get peopleEnrollSubtitle =>
      'ان کے تصدیق شدہ @bnxmail.com ایڈریس سے جڑیں۔';

  @override
  String get peopleSelectNetworkRole => 'نیٹ ورک کردار منتخب کریں';

  @override
  String get peopleFullIdentityNameRequired => 'مکمل شناختی نام *';

  @override
  String get peopleHintIdentityName => 'مثلاً کارتک';

  @override
  String get peopleNetworkRole => 'نیٹ ورک کردار';

  @override
  String get peopleNetworkRoleRequired => 'نیٹ ورک کردار *';

  @override
  String get peopleCompanyLabel => 'کمپنی لیبل';

  @override
  String get peopleHintCompany => 'مثلاً ڈنڈر مفلن';

  @override
  String get peoplePhoneContactRequired => 'فون رابطہ *';

  @override
  String get peopleEmailBnxRequired => 'ای میل ایڈریس (bnxmail) *';

  @override
  String get peopleOnlyBnxAcceptedNote =>
      'صرف @bnxmail.com قابل قبول ہے۔ منظوری کے لیے درخواست بھیجی جائے گی۔';

  @override
  String get peopleCreateContactNode => 'رابطہ نوڈ بنائیں';

  @override
  String get peopleRoleFriend => 'دوست';

  @override
  String get peopleRoleFamily => 'خاندان';

  @override
  String get peopleRoleColleague => 'ساتھی';

  @override
  String get peopleRoleBusinessPartner => 'کاروباری شریک';

  @override
  String get peopleRoleClient => 'کلائنٹ';

  @override
  String get peopleRoleVendor => 'فروش';

  @override
  String get peopleRoleOthersCustom => 'دیگر (کسٹم)';

  @override
  String get peopleErrNameRequired => 'مکمل نام درکار ہے';

  @override
  String get peopleErrNameMin => 'نام کم از کم 2 حروف کا ہونا چاہیے';

  @override
  String get peopleErrPhoneRequired => 'موبائل نمبر درکار ہے';

  @override
  String get peopleErrPhoneInvalid => 'درست فون نمبر درج کریں';

  @override
  String get peopleErrEmailRequired => 'ای میل (@bnxmail.com) ایڈریس درکار ہے';

  @override
  String get peopleErrEmailBnx =>
      'صرف @bnxmail.com قابل قبول ہے (مثلاً name@bnxmail.com)';

  @override
  String get peopleErrSaveContact =>
      'رابطہ محفوظ کرنے میں ناکامی۔ براہ کرم دوبارہ کوشش کریں۔';

  @override
  String get peopleErrAccountChanged =>
      'فعال اکاؤنٹ تبدیل ہو گیا ہے۔ جاری رکھنے کے لیے یہ فارم دوبارہ کھولیں۔';

  @override
  String get peopleNewFinancialGroup => 'نیا مالیاتی گروپ';

  @override
  String get peopleNewGroupSubtitle =>
      'تصدیق شدہ @bnxmail.com شراکت داروں کے ساتھ مشترکہ سنڈیکیٹ یا پول بنائیں۔';

  @override
  String get peopleCloseDialogTooltip => 'ڈائیلاگ بند کریں';

  @override
  String get peopleGroupTitleLabel => 'گروپ عنوان';

  @override
  String get peopleHintGroupTitle => 'مثلاً Q4 انوینٹری سنڈیکیٹ';

  @override
  String get peopleDescPurposeLabel => 'تفصیل اور مقصد';

  @override
  String get peopleHintDescPurpose =>
      'سرمایہ کے مقاصد، اخراجات کی حدود یا تصفیہ کی مدت لکھیں...';

  @override
  String get peopleGroupFinancialModel => 'گروپ مالیاتی ماڈل';

  @override
  String get peopleTargetPoolOptional => 'ہدف پول رقم (اختیاری)';

  @override
  String get peopleInviteGroupPartners =>
      'گروپ شراکت داروں کو مدعو کریں (صرف @bnxmail.com)';

  @override
  String get peopleHintPartnerName => 'نام';

  @override
  String get peopleAdd => 'شامل کریں';

  @override
  String get peoplePartnerInviteNote =>
      'شراکت داروں کو ان کے @bnxmail.com ایڈریس پر دعوت نامہ ملے گا۔';

  @override
  String get peopleCreateGroupSendInvites => 'گروپ بنائیں اور دعوت نامے بھیجیں';

  @override
  String get peopleRoleMember => 'رکن';

  @override
  String get peopleRoleAdmin => 'ایڈمن';

  @override
  String get peopleRoleViewer => 'ناظر';

  @override
  String get peopleErrValidBnx => 'درست @bnxmail.com ایڈریس درج کریں۔';

  @override
  String get peopleErrPartnerAdded => 'شریک پہلے ہی شامل ہے۔';

  @override
  String get peopleErrGroupNameMin =>
      'گروپ کا نام کم از کم 2 حروف کا ہونا چاہیے';

  @override
  String get peopleErrCreateGroup =>
      'مالیاتی گروپ بنانے میں ناکامی۔ براہ کرم دوبارہ کوشش کریں۔';

  @override
  String get peopleShareSummaryTooltip => 'خلاصہ شیئر کریں';

  @override
  String get peopleLedgerSummaryCopied =>
      'لیجر کا خلاصہ کلپ بورڈ پر کاپی ہو گیا۔';

  @override
  String get peopleConsolidatedLedgerUpper => 'مجموعی لیجر حیثیت';

  @override
  String get peopleDirectLedgerUpper => 'براہ راست لیجر سرگرمی';

  @override
  String get peopleSearchEntriesHint => 'اندراجات تلاش کریں...';

  @override
  String get peopleZeroFinancialAssets => 'کوئی مالیاتی اندراج درج نہیں ہے۔';

  @override
  String get peopleLent => 'ادھار دیا';

  @override
  String get peopleBorrowed => 'ادھار لیا';

  @override
  String get peopleLentUpper => 'ادھار دیا';

  @override
  String get peopleBorrowedUpper => 'ادھار لیا';

  @override
  String get peopleEditEntryTooltip => 'اندراج میں ترمیم کریں';

  @override
  String get peopleDeleteEntryTooltip => 'اندراج حذف کریں';

  @override
  String get peopleMaturityDueAlertsUpper => 'میچورٹی الرٹس';

  @override
  String get peopleAllAccountsCleared => 'تمام اکاؤنٹس صاف ہیں۔';

  @override
  String get peopleMaturityReminder => 'میچورٹی یاددہانی';

  @override
  String get peopleEditAlarmTooltip => 'الارم میں ترمیم کریں';

  @override
  String get peopleDeleteAlarmTooltip => 'الارم حذف کریں';

  @override
  String get peopleEditEntryUpper => 'اندراج میں ترمیم کریں';

  @override
  String get peopleLogNewEntryUpper => 'نیا اندراج درج کریں';

  @override
  String get peopleDirectionUpper => 'سمت';

  @override
  String get peopleILentMoney => 'میں نے پیسے ادھار دیے (+)';

  @override
  String get peopleIBorrowedMoney => 'میں نے پیسے ادھار لیے (-)';

  @override
  String get peopleDateUpper => 'تاریخ';

  @override
  String get peopleMemoNarrativeUpper => 'میمو / تفصیل';

  @override
  String get peopleHintRegistryNote => 'رجسٹری نوٹ...';

  @override
  String get peopleUpdateEntry => 'اندراج اپ ڈیٹ کریں';

  @override
  String get peopleSubmitEntry => 'اندراج جمع کریں';

  @override
  String get peopleEditMaturityAlarmUpper => 'میچورٹی الارم میں ترمیم کریں';

  @override
  String get peopleSetMaturityAlarmUpper => 'میچورٹی الارم سیٹ کریں';

  @override
  String get peoplePurposeDetailsUpper => 'مقصد / تفصیلات';

  @override
  String get peopleHintHandloanDate => 'مثلاً ہینڈ لون واپسی کی تاریخ';

  @override
  String get peopleDueMaturityUpper => 'مقررہ میچورٹی';

  @override
  String get peopleUpdateAlarm => 'الارم اپ ڈیٹ کریں';

  @override
  String get peopleEnableAlarm => 'الارم فعال کریں';

  @override
  String get peopleCancelEntry => 'اندراج منسوخ کریں';

  @override
  String get peopleCancelAlarm => 'الارم منسوخ کریں';

  @override
  String get peopleRecordTransaction => 'لین دین درج کریں';

  @override
  String get peopleSetMaturityDue => 'میچورٹی مقرر کریں';

  @override
  String get peopleErrAmountPositive => '0 سے زیادہ درست رقم درج کریں۔';

  @override
  String get peopleErrAlarmPurpose => 'الارم کے لیے مقصد / تفصیلات درج کریں۔';

  @override
  String get peopleErrExpectedAmount => 'درست متوقع رقم درج کریں۔';

  @override
  String get peopleTxUpdated => 'لین دین اپ ڈیٹ ہو گیا۔';

  @override
  String get peopleTxRecorded => 'لین دین درج ہو گیا۔';

  @override
  String get peopleAlarmUpdated => 'میچورٹی الارم اپ ڈیٹ ہو گیا۔';

  @override
  String get peopleAlarmEnabled => 'میچورٹی الارم فعال ہو گیا۔';

  @override
  String get peopleAlarmRemoved => 'میچورٹی الارم ہٹا دیا گیا۔';

  @override
  String get peopleLogP2pTitle => 'P2P لین دین درج کریں';

  @override
  String get peopleLogP2pSubtitle =>
      'پیپل رابطے کے ساتھ دیے یا لیے گئے پیسے درج کریں۔';

  @override
  String get peopleTargetContactRequired => 'ہدف رابطہ *';

  @override
  String get peopleSelectAccountChooseContact =>
      'رابطہ منتخب کرنے کے لیے اکاؤنٹ منتخب کریں۔';

  @override
  String get peopleUnableLoadContacts => 'رابطے لوڈ نہیں ہو سکے۔';

  @override
  String get peopleNoContactsFirst =>
      'کوئی رابطہ نہیں ملا۔ پہلے پیپل رابطہ شامل کریں۔';

  @override
  String get peopleSelectContactHint => 'رابطہ منتخب کریں...';

  @override
  String get peopleDirectionRequired => 'لین دین کی سمت *';

  @override
  String get peopleIGaveLent => 'میں نے دیا / ادھار دیا';

  @override
  String get peopleIGotReceived => 'مجھے ملا / وصول ہوا';

  @override
  String get peopleDateRequired => 'تاریخ *';

  @override
  String get peopleNotesDescription => 'نوٹس / تفصیل';

  @override
  String get peopleHintLunchSplit => 'مثلاً لنچ اسپلٹ یا دوستانہ قرض';

  @override
  String get peopleSaveTransaction => 'لین دین محفوظ کریں';

  @override
  String get peopleErrSelectValidContact =>
      'اپنی پیپل ڈائریکٹری سے درست رابطہ منتخب کریں';

  @override
  String get peopleErrAmountExceeds =>
      'رقم زیادہ سے زیادہ حد سے تجاوز کر گئی ہے';

  @override
  String get peopleErrLogTxFailed =>
      'لین دین درج کرنے میں ناکامی۔ براہ کرم دوبارہ کوشش کریں۔';

  @override
  String get peopleScheduleReturnReminder => 'واپسی یاددہانی طے کریں';

  @override
  String get peopleMemoLabelRequired => 'میمو لیبل / نوٹ *';

  @override
  String get peopleHintFollowUpAdvance => 'مثلاً پیشگی پر فالو اپ';

  @override
  String get peopleMaturityDueDateRequired => 'میچورٹی / مقررہ تاریخ *';

  @override
  String get peopleErrEnterMemo => 'یاددہانی میمو یا نوٹ درج کریں';

  @override
  String get peopleReminderScheduled => 'واپسی الرٹ کامیابی سے طے ہو گیا۔';

  @override
  String get peopleErrScheduleReminder =>
      'یاددہانی طے کرنے میں ناکامی۔ براہ کرم دوبارہ کوشش کریں۔';

  @override
  String get peopleSyndicateUpper => 'سنڈیکیٹ';

  @override
  String get peopleRecordEntry => 'اندراج درج کریں';

  @override
  String get peopleInviteMember => 'رکن مدعو کریں';

  @override
  String get peopleNetBalancesOverview => 'خالص بیلنس اور جائزہ';

  @override
  String get peopleTotalContributedUpper => 'کل شراکت';

  @override
  String get peopleNetFundInHandUpper => 'ہاتھ میں خالص فنڈ';

  @override
  String get peopleTargetPoolUpper => 'ہدف پول';

  @override
  String get peopleOpenPool => 'کھلا پول';

  @override
  String get peopleToGivePrivateUpper => 'دینا ہے (نجی)';

  @override
  String get peopleOnlyYou => 'صرف آپ';

  @override
  String get peopleMemberPositionsTitle => 'ارکان کی مالی حیثیت اور واجبات';

  @override
  String get peopleNoMembersInvite =>
      'ابھی تک کوئی رکن نہیں۔ @bnxmail.com استعمال کر کے شراکت داروں کو مدعو کریں۔';

  @override
  String get peopleColMember => 'رکن';

  @override
  String get peopleColRoleStatus => 'کردار / حیثیت';

  @override
  String get peopleColTotalPaid => 'کل ادا شدہ';

  @override
  String get peopleColContributed => 'شراکت';

  @override
  String get peopleColOwed => 'واجب الادا';

  @override
  String get peopleColNetBalance => 'خالص بیلنس';

  @override
  String get peopleColMoneyToGive => 'دینے والے پیسے';

  @override
  String get peopleEditNote => 'نوٹ میں ترمیم کریں';

  @override
  String get peopleSharedEntriesTitle => 'مشترکہ مالیاتی اندراجات';

  @override
  String get peopleNoGroupTxYet =>
      'ابھی تک کوئی مالیاتی لین دین درج نہیں ہے۔ شراکت، اخراجات یا تصفیہ درج کرنے کے لیے \"اندراج درج کریں\" پر کلک کریں۔';

  @override
  String get peopleGroupEntry => 'گروپ اندراج';

  @override
  String get peopleGroupGovernanceTitle => 'گروپ گورننس اور شرکاء';

  @override
  String get peopleInvitePartner => 'شریک مدعو کریں';

  @override
  String get peopleMyPrivateNote => 'میرا نجی نوٹ (صرف میرے لیے)';

  @override
  String get peopleAddNoteToGive => '+ دینے کے لیے نوٹ';

  @override
  String get peopleNoPrivateCommitment => 'ابھی تک کوئی نجی عہد طے نہیں ہے';

  @override
  String get peoplePendingInvite => 'زیر التواء دعوت';

  @override
  String get peopleActiveMember => 'فعال رکن';

  @override
  String get peopleRemove => 'ہٹائیں';

  @override
  String get peopleMemberRemoved => 'رکن ہٹا دیا گیا۔';

  @override
  String get peopleGroupTxDeleted => 'گروپ لین دین حذف ہو گیا۔';

  @override
  String get peoplePrivateNoteSaved =>
      'نجی نوٹ محفوظ ہو گیا (صرف آپ کو نظر آئے گا)۔';

  @override
  String get peoplePrivateNoteDeleted => 'نجی نوٹ حذف ہو گیا۔';

  @override
  String get peopleGroupTxAdded => 'گروپ لین دین شامل کیا گیا۔';

  @override
  String get peopleRecordGroupTx => 'گروپ لین دین درج کریں';

  @override
  String get peopleTitleDescRequired => 'عنوان / تفصیل *';

  @override
  String get peopleHintSupplierBatch =>
      'مثلاً سپلائر بیچ ادائیگی یا ابتدائی سرمایہ';

  @override
  String get peopleSaveEntry => 'اندراج محفوظ کریں';

  @override
  String get peopleEntryType => 'اندراج کی قسم';

  @override
  String get peopleEntryGroupExpense => 'گروپ خرچ';

  @override
  String get peopleEntryMemberDeposit => 'رکن ڈپازٹ';

  @override
  String get peopleEntryMemberLoan => 'رکن قرض';

  @override
  String get peopleEntrySettlement => 'تصفیہ';

  @override
  String get peopleErrTitleDescRequired => 'عنوان / تفصیل درکار ہے۔';

  @override
  String get peopleErrSaveEntry => 'اندراج محفوظ کرنے میں ناکامی۔';

  @override
  String get peopleInvitePartnerToGroup => 'گروپ میں شریک مدعو کریں';

  @override
  String get peoplePartnerName => 'شریک کا نام';

  @override
  String get peopleHintRamesh => 'مثلاً رمیش پٹیل';

  @override
  String get peoplePartnerBnxEmailRequired => 'شریک @bnxmail.com ای میل *';

  @override
  String get peopleOnlyOfficialBnx =>
      'صرف آفیشل @bnxmail.com اکاؤنٹس ہی مالیاتی دعوت نامے وصول کر سکتے ہیں';

  @override
  String get peopleAssignedAccessRole => 'تفویض کردہ رسائی کردار';

  @override
  String get peopleDispatchInvitation => 'دعوت نامہ بھیجیں';

  @override
  String get peopleRoleMemberDesc =>
      'رکن (لیجر دیکھ سکتے اور شراکت کر سکتے ہیں)';

  @override
  String get peopleRoleManagerDesc =>
      'مینیجر (لین دین درج اور ترمیم کر سکتے ہیں)';

  @override
  String get peopleRoleAuditorDesc => 'آڈیٹر (صرف پڑھنے کے لیے مالیاتی آڈیٹر)';

  @override
  String get peoplePrivateMemberNote => 'نجی رکن نوٹ';

  @override
  String get peopleOnlyVisibleToYou => 'صرف آپ کو نظر آتا ہے';

  @override
  String get peopleTargetMemberUpper => 'ہدف رکن';

  @override
  String get peopleHowMuchGive => 'آپ کتنے پیسے دیں گے؟ ';

  @override
  String get peoplePrivateMemoOptional => 'نجی میمو / وجہ (اختیاری)';

  @override
  String get peopleHintRawMaterials =>
      'مثلاً خام مال کے حصے کے لیے، اگلے منگل کو طے ہو گا...';

  @override
  String get peoplePrivateNotePrivacy =>
      'یہ نوٹ اور رقم کسی دوسرے گروپ رکن یا ایڈمن کو کبھی نظر نہیں آئے گی۔';

  @override
  String get peopleSavePrivateNote => 'نجی نوٹ محفوظ کریں';

  @override
  String peopleMaturesDate(String date) {
    return 'میعاد: $date';
  }

  @override
  String peopleFilterColumnTooltip(String column) {
    return '$column فلٹر کریں';
  }

  @override
  String get peopleNoMatchingContacts => 'کوئی مماثل رابطہ نہیں ملا۔';

  @override
  String get peopleTotalExpensesUpper => 'کل اخراجات';

  @override
  String peopleContactPinned(String name) {
    return '$name اوپر پن ہو گیا۔';
  }

  @override
  String peopleMembersCount(int count) {
    return 'اراکین ($count)';
  }

  @override
  String peopleTransactionsCount(int count) {
    return 'لین دین ($count)';
  }

  @override
  String get peopleAmountUpper => 'رقم (₹)';

  @override
  String get peoplePayableUpper => 'قابل ادائیگی';

  @override
  String peoplePendingCountParen(int count) {
    return '($count زیر التواء)';
  }

  @override
  String peopleContactUnpinned(String name) {
    return '$name ان پن ہو گیا۔';
  }

  @override
  String peopleContactConnectionsCount(int count) {
    return 'رابطہ کنکشنز ($count)';
  }

  @override
  String peopleInvitedBy(String name) {
    return '$name کی طرف سے مدعو';
  }

  @override
  String peopleInvitationSentTo(String email) {
    return '$email کو دعوت نامہ بھیج دیا گیا۔';
  }

  @override
  String peopleInvitedCount(int count) {
    return '$count مدعو';
  }

  @override
  String peopleActiveCount(int count) {
    return '$count فعال';
  }

  @override
  String peoplePendingInvitationsCount(int count) {
    return 'زیر التواء دعوت نامے ($count)';
  }

  @override
  String get peopleExpectedUpper => 'متوقع (₹)';

  @override
  String peopleReviewAllCount(int count) {
    return 'سب کا جائزہ لیں ($count)';
  }

  @override
  String peoplePoolGoal(String amount) {
    return 'پول ہدف: $amount';
  }

  @override
  String get peopleClaimCapRequired => 'دعوے کی حد (₹) *';

  @override
  String get peopleReceivableUpper => 'وصولی';

  @override
  String peopleCollectedPercent(int percent) {
    return '$percent% وصول شدہ';
  }

  @override
  String peopleGroupInvitesCount(int count) {
    return 'مالیاتی گروپ دعوت نامے ($count)';
  }

  @override
  String get txnTotalOutflowUpper => 'کل اخراج (اخراجات)';

  @override
  String txnCustomerPaymentRecorded(String amount) {
    return 'کسٹمر کی ادائیگی ریکارڈ ہوگئی ($amount)۔';
  }

  @override
  String txnSupplierPaymentRecorded(String amount) {
    return 'سپلائر کی ادائیگی ریکارڈ ہوگئی ($amount)۔';
  }

  @override
  String get txnEndpointUnavailable =>
      'اس سیکشن کے لیے بیک اینڈ اینڈ پوائنٹ دستیاب نہیں ہے۔';

  @override
  String get txnDisburseSupplierFunds => 'سپلائر فنڈز جاری کریں';

  @override
  String get txnSubmitting => 'جمع ہو رہا ہے...';

  @override
  String get txnAddTransaction => 'لین دین شامل کریں';

  @override
  String get txnColInvoiceLinked => 'منسلک انوائس';

  @override
  String get txnColDueDate => 'مقررہ تاریخ';

  @override
  String get txnNoCustomerReceiptsDesc =>
      'اس اکاؤنٹ کے لیے کوئی کسٹمر ادائیگی کی رسید نہیں ملی۔';

  @override
  String get txnReceivePaymentDesc =>
      'کسٹمر سے موصول ہونے والی رقم ریکارڈ کریں';

  @override
  String get txnFailed => 'ناکام';

  @override
  String get txnColCustomerName => 'کسٹمر کا نام';

  @override
  String get txnTabIncomeInflow => 'آمدنی (آمد)';

  @override
  String get txnRegistersUnavailableTitle => 'بینک اور کیش رجسٹر دستیاب نہیں';

  @override
  String get txnOutflow => 'اخراج';

  @override
  String get txnNoOverdueReceivablesDesc =>
      'اس اکاؤنٹ کے لیے کوئی زائد المیعاد وصولی نہیں ملی۔';

  @override
  String get txnAddTransactionLower => 'لین دین شامل کریں';

  @override
  String get txnSupplierIdLabel => 'سپلائر آئی ڈی';

  @override
  String txnNoTxMatchQuery(String query) {
    return '\"$query\" سے مماثل کوئی لین دین نہیں۔';
  }

  @override
  String get txnPaidAmountOutflowLabel => 'ادا شدہ رقم (اخراج، ₹)';

  @override
  String get txnAvailableBalancesUpper => 'دستیاب بیلنس';

  @override
  String get txnEnterIdHint => 'اپنے ریکارڈ سے آئی ڈی درج کریں';

  @override
  String get txnOverdueUnavailableTitle =>
      'زائد المیعاد یاددہانیاں دستیاب نہیں';

  @override
  String get txnErrSelectSupportedMode =>
      'معاونت یافتہ ادائیگی کا طریقہ منتخب کریں۔';

  @override
  String get txnColSupplier => 'سپلائر';

  @override
  String get txnSelectSupplierLabel => 'سپلائر منتخب کریں';

  @override
  String get txnUnableLoadRecords => 'ریکارڈز لوڈ کرنے میں ناکام';

  @override
  String get txnNoRegistersDesc =>
      'ادائیگی کی رپورٹ میں اس اکاؤنٹ کے لیے کوئی رجسٹر نہیں ہے۔';

  @override
  String get txnRequestFailed => 'درخواست ناکام ہوگئی۔';

  @override
  String get txnPaidAmountReceiptLabel => 'وصول شدہ رقم (رسید، ₹)';

  @override
  String get txnDisbursementModeLabel => 'ادائیگی کا طریقہ';

  @override
  String get txnFailedLoadDirectory => 'ڈائریکٹری لوڈ کرنے میں ناکامی۔';

  @override
  String get txnSearchTransactionsTooltip => 'لین دین تلاش کریں';

  @override
  String get txnRegistersUnavailableDesc =>
      'بینک یا کیش رجسٹر بیلنس لوڈ کرنے کے لیے کوئی بیک اینڈ اینڈ پوائنٹ دستیاب نہیں ہے۔';

  @override
  String get txnReadOnly => 'صرف پڑھنے کے لیے';

  @override
  String get txnRecordSupplierDisbursement => 'سپلائر ادائیگی ریکارڈ کریں';

  @override
  String get txnSelectAccountViewRecords =>
      'ادائیگی کے ریکارڈ دیکھنے سے پہلے اکاؤنٹ منتخب کریں یا سائن ان کریں۔';

  @override
  String get txnColPaidAmount => 'ادا شدہ رقم';

  @override
  String get txnSubtitle =>
      'اپنی تمام مالی اندراجات، آمدنی، اخراجات اور اکاؤنٹس کو ریکارڈ اور ٹریک کریں۔';

  @override
  String get txnNoMatchingRecords => 'کوئی مماثل ریکارڈ نہیں';

  @override
  String get txnNoSupplierPaymentsDesc =>
      'اس اکاؤنٹ کے لیے کوئی سپلائر ادائیگی کا ریکارڈ نہیں ملا۔';

  @override
  String get txnNoSupplierPayments => 'کوئی سپلائر ادائیگی نہیں ملی۔';

  @override
  String get txnNoRegistersTitle => 'کوئی بینک یا کیش رجسٹر نہیں';

  @override
  String get txnLiveUpper => 'لائیو';

  @override
  String get txnNoCustomerReceipts => 'کوئی کسٹمر ادائیگی کی رسید نہیں ملی۔';

  @override
  String get txnTitle => 'لین دین';

  @override
  String get txnLoadingSemantics => 'لین دین لوڈ ہو رہے ہیں';

  @override
  String get txnReadOnlyTooltip =>
      'بیک اینڈ معاہدے میں یاددہانی کے اقدامات دستیاب نہیں ہیں';

  @override
  String get txnCashUpper => 'نقد';

  @override
  String get txnClearSearchTooltip => 'تلاش صاف کریں';

  @override
  String get txnSearchRecordsHint => 'ریکارڈز تلاش کریں';

  @override
  String get txnErrValidPositiveAmount => 'درست مثبت رقم درج کریں۔';

  @override
  String get txnNoSuppliersForAccount =>
      'اس اکاؤنٹ کے لیے کوئی سپلائر نہیں ملا';

  @override
  String get txnSelectCustomerLabel => 'کسٹمر منتخب کریں';

  @override
  String get txnRecordCustomerPayment => 'کسٹمر ادائیگی ریکارڈ کریں';

  @override
  String get txnCustomerRecordsUnavailable =>
      'کسٹمر آمدنی کے ریکارڈ دستیاب نہیں';

  @override
  String get txnCustomerIdLabel => 'کسٹمر آئی ڈی';

  @override
  String get txnTabBankCashRegisters => 'بینک اور کیش رجسٹر';

  @override
  String get txnPaymentFallback => 'ادائیگی';

  @override
  String get txnErrSelectValidSupplier => 'درست سپلائر منتخب کریں۔';

  @override
  String get txnColOverduePeriod => 'زائد المیعاد مدت';

  @override
  String txnAccountPrefix(String account) {
    return 'اکاؤنٹ: $account';
  }

  @override
  String get txnColOverdueBalance => 'واجب الادا بیلنس';

  @override
  String get txnCloseSearchTooltip => 'تلاش بند کریں';

  @override
  String get txnSelectAccountViewRegisters =>
      'بینک اور کیش رجسٹر دیکھنے کے لیے اکاؤنٹ منتخب کریں۔';

  @override
  String txnMissingBackendContract(String contract) {
    return 'غائب بیک اینڈ معاہدہ: $contract';
  }

  @override
  String get txnChooseCustomerHint => 'کسٹمر منتخب کریں';

  @override
  String get txnCouldNotLoadRecorded => 'ریکارڈ شدہ لین دین لوڈ نہیں ہو سکے۔';

  @override
  String txnOfTotal(String total) {
    return '$total میں سے';
  }

  @override
  String get txnTabOverdueReminders => 'زائد المیعاد یاددہانیاں';

  @override
  String get txnInflow => 'آمد';

  @override
  String txnErrAmountExceedsMax(String max) {
    return 'رقم $max سے زیادہ نہیں ہو سکتی';
  }

  @override
  String get txnColOriginalAmount => 'اصل رقم';

  @override
  String get txnErrFixHighlightedFields =>
      'براہ کرم نمایاں کردہ فیلڈز کو درست کریں۔';

  @override
  String get txnOverdueCardTitle => 'زائد المیعاد کسٹمر اکاؤنٹس یاددہانیاں';

  @override
  String txnAccountNo(String number) {
    return 'اکاؤنٹ نمبر: $number';
  }

  @override
  String get txnFailedLoadReports => 'ادائیگی کی رپورٹس لوڈ کرنے میں ناکامی۔';

  @override
  String get txnTotalInflowUpper => 'کل آمد (آمدنی)';

  @override
  String get txnLoadingDirectory => 'تصدیق شدہ ڈائریکٹری لوڈ ہو رہی ہے...';

  @override
  String get txnPaySupplierDesc => 'سپلائر کو کی گئی ادائیگی ریکارڈ کریں';

  @override
  String get txnColDate => 'تاریخ';

  @override
  String get txnDirectoryUnavailableHelper =>
      'ڈائریکٹری تلاش دستیاب نہیں ہے۔ جمع کرانے سے پہلے آئی ڈی کی تصدیق کریں۔';

  @override
  String get txnReceivePayment => 'ادائیگی وصول کریں';

  @override
  String get txnColMode => 'طریقہ';

  @override
  String get txnColInvoiceLinkedId => 'منسلک انوائس آئی ڈی';

  @override
  String get txnErrSelectValidCustomer => 'درست کسٹمر منتخب کریں۔';

  @override
  String get txnColReceiptId => 'رسید آئی ڈی';

  @override
  String get txnPaymentModeLabel => 'ادائیگی کا طریقہ';

  @override
  String get txnColCustomer => 'کسٹمر';

  @override
  String get txnChooseSupplierHint => 'سپلائر منتخب کریں';

  @override
  String get txnAvailable => 'دستیاب';

  @override
  String get txnRetryTransactions => 'لین دین دوبارہ کوشش کریں';

  @override
  String get txnColReconciliation => 'مطابقت';

  @override
  String get txnCurrentBalance => 'موجودہ بیلنس:';

  @override
  String get txnNoCustomersForAccount => 'اس اکاؤنٹ کے لیے کوئی کسٹمر نہیں ملا';

  @override
  String get txnTabExpensesOutflow => 'اخراجات (اخراج)';

  @override
  String get txnErrEnterValidSupplierId => 'درست سپلائر آئی ڈی درج کریں۔';

  @override
  String get txnSelectAccountBanner =>
      'ادائیگی کی رپورٹس لوڈ کرنے اور لین دین ریکارڈ کرنے کے لیے اکاؤنٹ منتخب کریں۔';

  @override
  String get txnSupplierRecordsUnavailable =>
      'سپلائر اخراجات کے ریکارڈ دستیاب نہیں';

  @override
  String get txnErrSubmitPayment =>
      'اس وقت ادائیگی جمع کرانا ممکن نہیں۔ براہ کرم دوبارہ کوشش کریں۔';

  @override
  String get txnNoOverdueReminders => 'کوئی زائد المیعاد یاددہانی نہیں ملی۔';

  @override
  String get txnNetCashBalanceUpper => 'خالص نقد بیلنس';

  @override
  String get txnColActions => 'اقدامات';

  @override
  String get txnPaySupplier => 'سپلائر کو ادائیگی کریں';

  @override
  String get txnColReference => 'حوالہ';

  @override
  String get txnSelectAccountToRecord =>
      'ادائیگی ریکارڈ کرنے کے لیے اکاؤنٹ منتخب کریں۔';

  @override
  String get txnSelectAccountShort => 'اکاؤنٹ منتخب کریں';

  @override
  String get txnErrEnterValidCustomerId => 'درست کسٹمر آئی ڈی درج کریں۔';

  @override
  String get txnColReminderStatus => 'یاددہانی کی حیثیت';

  @override
  String get txnFinalizePaymentCollection => 'ادائیگی کی وصولی حتمی کریں';

  @override
  String get txnEngineBannerUpper => 'ادائیگیاں اور کیش فلو انجن';

  @override
  String get segFilterTargetMet => 'ہدف پورا ہوا';

  @override
  String get segSelectAccountBody =>
      'علیحدہ ہدف والیٹس لوڈ اور منظم کرنے کے لیے اوپر والے بار میں فعال اکاؤنٹ منتخب کریں۔';

  @override
  String segWalletCreated(String name) {
    return 'والیٹ \'$name\' بن گیا۔';
  }

  @override
  String get segEmptyWalletsDesc =>
      'الگ مقصد پر مبنی بکٹس سیٹ اپ کریں! مثال کے طور پر، مستقبل کے آلات، سٹیشنری، یا ٹیکس ڈپازٹس کے لیے رقم محفوظ کریں۔';

  @override
  String get segFilterInProgress => 'جاری ہے';

  @override
  String get segTargetAmountUpper => 'ہدف کی رقم (₹)';

  @override
  String get segNoSegregatedWallets => 'کوئی علیحدہ والیٹ نہیں';

  @override
  String get segErrEnterPurposeItem => 'مقصد یا آئٹم کا نام درج کریں۔';

  @override
  String get segFailedLoadWallets => 'علیحدہ والیٹس لوڈ کرنے میں ناکامی۔';

  @override
  String get segDescriptionOptionalUpper => 'تفصیل (اختیاری)';

  @override
  String get segNoMatchingWallets => 'کوئی مماثل والیٹ نہیں';

  @override
  String get segWalletUpdated => 'والیٹ اپ ڈیٹ ہوگیا۔';

  @override
  String get segSetupPurposeWallet => 'مقصد والیٹ سیٹ اپ کریں';

  @override
  String get segCloseWalletSearchTooltip => 'والیٹ تلاش بند کریں';

  @override
  String get segSavedAllocated => 'مختص بچت';

  @override
  String get segFailedDeleteWallet => 'والیٹ حذف کرنے میں ناکامی۔';

  @override
  String get segTargetAccomplishmentUpper => 'ہدف کا حصول';

  @override
  String segWalletsCount(int count) {
    return '$count والیٹس';
  }

  @override
  String get segErrValidTargetAmount => '₹0 سے زیادہ درست ہدف کی رقم درج کریں۔';

  @override
  String segFundsAddedTo(String name) {
    return '$name میں فنڈز شامل کیے گئے۔';
  }

  @override
  String segClaimedFromSuccess(String name, String amount) {
    return '$name سے $amount حاصل کر لیے گئے۔';
  }

  @override
  String get segSetupTargetWallet => 'ہدف والیٹ سیٹ اپ کریں';

  @override
  String get segNoAllocatedFunds =>
      'دعویٰ کرنے کے لیے کوئی مختص فنڈز نہیں ہیں۔';

  @override
  String get segLocked => 'مقفل';

  @override
  String segClaimGoalConfirm(String name, String amount) {
    return '\"$name\" سے $amount واپس اپنے معیاری بیلنس میں حاصل کریں؟';
  }

  @override
  String get segClaimGoalTitle => 'ہدف کے فنڈز کا دعویٰ کریں؟';

  @override
  String get segAllocationLedger => 'مختص لیجر';

  @override
  String get segFailedUpdateWallet => 'والیٹ اپ ڈیٹ کرنے میں ناکامی۔';

  @override
  String segTargetDateMet(String date) {
    return 'ہدف کی تاریخ: $date · ہدف پورا ہوا';
  }

  @override
  String get segActivateIsolatedContainer => 'علیحدہ کنٹینر فعال کریں';

  @override
  String get segEditWallet => 'والیٹ ترمیم کریں';

  @override
  String get segAddCash => 'نقد شامل کریں';

  @override
  String get segTargetWalletsActive => 'فعال ہدف والیٹس';

  @override
  String segWalletDeleted(String name) {
    return 'والیٹ \'$name\' حذف ہوگیا۔';
  }

  @override
  String get segUnableLoadHistory => 'مختص تاریخ لوڈ کرنے میں ناکام۔';

  @override
  String get segTargetCapAmountUpper => 'ہدف کی زیادہ سے زیادہ رقم (INR)';

  @override
  String segTargetDateDueToday(String date) {
    return 'ہدف کی تاریخ: $date · آج مقرر';
  }

  @override
  String get segGoalCompletionTarget => 'ہدف تکمیل کا ہدف';

  @override
  String get segTransferredFromStandard =>
      'رقم معیاری بیلنس سے منتقل کی جاتی ہے۔';

  @override
  String get segTreasuryActiveUpper => 'خزانہ فعال';

  @override
  String get segExecutePush => 'منتقلی انجام دیں';

  @override
  String get segTargetDateExpiryUpper => 'ہدف کی تاریخ (میعاد کی تاریخ)';

  @override
  String get segRecorded => 'ریکارڈ شدہ';

  @override
  String get segTitle => 'علیحدگی والیٹس';

  @override
  String get segEditGoalWallet => 'ہدف والیٹ ترمیم کریں';

  @override
  String get segErrEnterWalletName => 'والیٹ کا نام درج کریں۔';

  @override
  String get segTotalIsolatedFunds => 'کل علیحدہ فنڈز';

  @override
  String get segBadgeTargetMetUpper => '🎯 ہدف پورا';

  @override
  String get segBadgeGrowingUpper => '🌱 بڑھ رہا ہے';

  @override
  String get segNoAllocationsYet => 'ابھی تک کوئی تخصیص ریکارڈ نہیں ہوئی۔';

  @override
  String segSavedProgress(String saved, String target) {
    return 'بچت: $saved / $target';
  }

  @override
  String get segTotalIsolated => 'کل علیحدہ رقم';

  @override
  String get segClaimGoalBtn => 'ہدف حاصل کریں!';

  @override
  String get segErrValidAmountPositive => '₹0 سے زیادہ درست رقم درج کریں';

  @override
  String get segDeleteWalletTitle => 'ہدف والیٹ حذف کریں؟';

  @override
  String get segTargetingWalletUpper => 'ہدف والیٹ';

  @override
  String get segSubtitle =>
      'مخصوص کاروباری ضروریات کے لیے فنڈز کو الگ اور محفوظ رکھنے کے لیے ہدف پر مبنی والیٹس بنائیں۔';

  @override
  String get segHintBriefRationale => 'اس علیحدگی کی مختصر وجہ...';

  @override
  String get segPurposeItemNameUpper => 'مقصد / آئٹم کا نام';

  @override
  String get segTargetAccomplishment => 'ہدف کا حصول';

  @override
  String get segAllocationValueUpper => 'تخصیص کی قدر (INR)';

  @override
  String get segSearchWalletsHint => 'مقصد والیٹس تلاش کریں';

  @override
  String get segHintPurposeItem => 'مثلاً آفس پرنٹر، مستقبل کا اسٹاک';

  @override
  String get segTargetWalletsActiveUpper => 'فعال ہدف والیٹس';

  @override
  String get segErrCreateWallet =>
      'والیٹ بنانے میں ناکام۔ براہ کرم دوبارہ کوشش کریں۔';

  @override
  String get segFilterAllContainers => 'تمام کنٹینرز';

  @override
  String segTargetDateLabel(String date) {
    return 'ہدف کی تاریخ: $date';
  }

  @override
  String segDeleteWalletConfirm(String name) {
    return '\"$name\" کو حذف کریں؟ یہ عمل واپس نہیں لیا جا سکتا۔';
  }

  @override
  String get segErrValidPositiveAmount => 'درست مثبت رقم درج کریں۔';

  @override
  String get segSearchWalletsTooltip => 'والیٹس تلاش کریں';

  @override
  String get segEngineBannerUpper => 'مقصد والیٹس اور ذخائر';

  @override
  String get segFilterClaimed => 'حاصل شدہ';

  @override
  String get segChooseTargetDateTooltip => 'ہدف کی تاریخ منتخب کریں';

  @override
  String get segTotalIsolatedFundsUpper => 'کل علیحدہ فنڈز';

  @override
  String get segSelectedWalletUpper => 'منتخب والیٹ';

  @override
  String get segNoWalletsMatchFilter =>
      'اس فلٹر سے کوئی علیحدہ والیٹ میل نہیں کھاتا۔';

  @override
  String get segTargetCeiling => 'ہدف کی حد';

  @override
  String get segProcessing => 'پروسیسنگ...';

  @override
  String get segDescriptiveNotesUpper => 'تفصیلی نوٹس';

  @override
  String segTargetDateDaysRemaining(String date, int days) {
    return 'ہدف کی تاریخ: $date · $days دن باقی';
  }

  @override
  String get segClaimGoalFailed =>
      'ہدف حاصل کرنے میں ناکامی۔ براہ کرم دوبارہ کوشش کریں۔';

  @override
  String get segTransactionFailed =>
      'لین دین ناکام ہوگیا۔ براہ کرم دوبارہ کوشش کریں۔';

  @override
  String get segFundSegregationTitle => 'فنڈ کی علیحدگی';

  @override
  String get segBadgeClaimedUpper => 'حاصل شدہ';

  @override
  String get segWalletNameUpper => 'والیٹ کا نام';

  @override
  String get segWalletDetailsTooltip => 'والیٹ کی تفصیلات';

  @override
  String get segGoalCompletionTargetUpper => 'ہدف تکمیل کا ہدف';

  @override
  String get segErrChooseTargetDate => 'ہدف کی تاریخ منتخب کریں۔';

  @override
  String get segAllocationHistoryUpper => 'مختص تاریخ';

  @override
  String get splitPermViewDesc => 'اخراجات اور بیلنس دیکھ سکتے ہیں';

  @override
  String splitParticipantsCountUpper(int count) {
    return 'شرکاء ($count)';
  }

  @override
  String get splitDesignatedPermissionUpper => 'مقررہ رسائی کی اجازت';

  @override
  String get splitPairSaved => 'جوڑا / مشترکہ محفوظ ہوگیا۔';

  @override
  String get splitCreateTicketTitle => 'اسپلٹ ٹکٹ بنائیں';

  @override
  String splitSettledAmount(String amount) {
    return 'تصفیہ شدہ: $amount';
  }

  @override
  String get splitSortRecent => 'حالیہ';

  @override
  String get splitEditSplitTicket => 'اسپلٹ ٹکٹ ترمیم کریں';

  @override
  String get splitUnpinTicket => 'ٹکٹ ان پن کریں';

  @override
  String get splitErrUpdateTicket => 'ٹکٹ اپ ڈیٹ کرنے میں ناکامی۔';

  @override
  String splitRemovedFromTicket(String name) {
    return '$name کو ٹکٹ سے ہٹا دیا گیا۔';
  }

  @override
  String splitSettlementsCountUpper(int count) {
    return 'تصفیے ($count)';
  }

  @override
  String get splitSupportsFormats =>
      'PNG، JPG، WEBP، یا PDF (20MB تک) معاونت یافتہ';

  @override
  String get splitDescriptionLabel => 'تفصیل';

  @override
  String get splitCustomSettlementTitle => 'کسٹم اخراجات کا تصفیہ';

  @override
  String get splitPaymentHandlerRequired =>
      'ادائیگی ہینڈلر (مشترکہ ادائیگیاں سنبھالتا ہے) *';

  @override
  String splitJoinedTitle(String title) {
    return '\"$title\" میں شامل ہوگئے۔';
  }

  @override
  String splitPendingCount(int count) {
    return 'زیر التواء ($count)';
  }

  @override
  String get splitWhoPaid => 'کس نے ادا کیا؟';

  @override
  String get splitSettlementFlowUpper => 'تصفیہ کا بہاؤ';

  @override
  String splitSelectExpensePaidByUpper(String name) {
    return '$name کا ادا کردہ خرچہ منتخب کریں';
  }

  @override
  String get splitTotalSpentUpper => 'کل خرچ';

  @override
  String get splitDeleteTicket => 'ٹکٹ حذف کریں';

  @override
  String splitSearchGroupsHint(int count) {
    return '$count گروپس، ٹکٹس تلاش کریں...';
  }

  @override
  String get splitHintParticipantKarthik => 'شریک کا نام (مثلاً کارتک)';

  @override
  String get splitIndividualBalancesUpper => 'انفرادی بیلنس';

  @override
  String get splitErrValidBnxEmail =>
      'درست @bnxmail.com ای میل ایڈریس درج کریں۔';

  @override
  String get splitErrPasswordMin4 => 'پاس ورڈ کم از کم 4 حروف کا ہونا چاہیے۔';

  @override
  String get splitBackToAllTickets => 'تمام ٹکٹس پر واپس جائیں';

  @override
  String get splitSortAmount => 'رقم';

  @override
  String get splitInviteShort => '+ دعوت';

  @override
  String get splitFilterSortGroups => 'گروپس فلٹر اور ترتیب دیں';

  @override
  String get splitSettlementBadge => 'تصفیہ';

  @override
  String get splitSearchTicketsHint => 'اسپلٹ ٹکٹس تلاش کریں...';

  @override
  String get splitSubtitle =>
      'مشترکہ بل تقسیم کریں، اخراجات ٹریک کریں، اور ٹیم کے اراکین کے ساتھ بیلنس آسان بنائیں۔';

  @override
  String get splitErrSelectHandler => 'ادائیگی ہینڈلر منتخب کریں۔';

  @override
  String get splitLoggedExpensesUpper => 'درج اخراجات';

  @override
  String splitRecordedSettlementOf(String amount) {
    return '$amount کا تصفیہ ریکارڈ ہوگیا۔';
  }

  @override
  String get splitSharesAllocationsUpper => 'حصے کی تقسیم';

  @override
  String get splitCreatorAdmin => 'تخلیق کار اور ایڈمن';

  @override
  String get splitHintFamilyCouple => 'مثلاً خاندان، جوڑا، روم میٹس';

  @override
  String get splitPairCombineNameOptional => 'جوڑا / مشترکہ نام (اختیاری)';

  @override
  String splitTypeLabel(String type) {
    return '$type تقسیم';
  }

  @override
  String splitMembersCount(int count) {
    return '$count اراکین';
  }

  @override
  String get splitSortName => 'نام';

  @override
  String get splitErrPasswordsMismatch => 'پاس ورڈز مماثل نہیں ہیں۔';

  @override
  String splitTicketCreated(String title) {
    return 'اسپلٹ ٹکٹ \'$title\' بن گیا۔';
  }

  @override
  String splitPinnedCount(int count) {
    return 'پن شدہ ($count)';
  }

  @override
  String splitChargedPaidLine(String charged, String paid) {
    return 'چارج $charged، ادا شدہ $paid';
  }

  @override
  String get splitSavePairCombine => 'جوڑا / مشترکہ محفوظ کریں';

  @override
  String get splitTicketTitleHint => 'ٹکٹ کا عنوان';

  @override
  String get splitNoActiveTicketsDesc =>
      'ساتھیوں کے ساتھ مشترکہ اخراجات ٹریک کرنے کے لیے نیا اسپلٹ ٹکٹ بنائیں۔';

  @override
  String get splitFillShareAmount => 'حصے کی رقم بھریں';

  @override
  String get splitErrSelect2Members =>
      'ملانے کے لیے 2 یا زیادہ اراکین منتخب کریں۔';

  @override
  String get splitSettlementRemoved => 'تصفیہ ہٹا دیا گیا۔';

  @override
  String get splitMakeAdmin => 'ایڈمن بنائیں';

  @override
  String get splitInviteMemberTitle => 'اسپلٹ میں رکن کو مدعو کریں';

  @override
  String get splitHintRahulSharma => 'مثلاً راہول شرما';

  @override
  String get splitCopyStatementSummary => 'اسٹیٹمنٹ کا خلاصہ کاپی کریں';

  @override
  String get splitExpenseAdded => 'خرچہ شامل ہوگیا۔';

  @override
  String get splitExpenseRemoved => 'خرچہ ہٹا دیا گیا۔';

  @override
  String get splitNoExpensesRecordedYet => 'ابھی تک کوئی خرچہ ریکارڈ نہیں ہوا';

  @override
  String splitCurrencyGroupUpper(String currency) {
    return '$currency گروپ';
  }

  @override
  String get splitHintMin4Chars => 'کم از کم 4 حروف درج کریں';

  @override
  String get splitPinToTop => 'اوپر پن کریں';

  @override
  String get splitAllAllocationsMatch =>
      'تمام تقسیمیں کل رقم سے بالکل مطابقت رکھتی ہیں!';

  @override
  String get splitTicketTitleUpper => 'ٹکٹ کا عنوان';

  @override
  String get splitSelectAccountBody =>
      'اسپلٹ اخراجات لوڈ اور منظم کرنے کے لیے اوپر والے بار میں فعال اکاؤنٹ منتخب کریں۔';

  @override
  String get splitNoExpensesDesc =>
      'اس اسپلٹ ٹکٹ میں کھانے، سفر کے اخراجات یا ٹیم بل ریکارڈ کرنے کے لیے \"+ خرچہ شامل کریں\" پر کلک کریں۔';

  @override
  String get splitSettle => 'تصفیہ کریں';

  @override
  String get splitErrEnterTicketTitle => 'براہ کرم ٹکٹ کا عنوان درج کریں۔';

  @override
  String get splitNormalDownload => 'عام ڈاؤن لوڈ';

  @override
  String get splitMemberNameOptionalUpper => 'رکن کا نام (اختیاری)';

  @override
  String get splitPermEditDesc => 'اخراجات ریکارڈ اور شامل کر سکتے ہیں';

  @override
  String get splitPreparing => 'تیار ہو رہا ہے...';

  @override
  String get splitShareWhatsApp => 'WhatsApp کے ذریعے شیئر کریں';

  @override
  String get splitErrFailedAddExpense => 'خرچہ شامل کرنے میں ناکامی۔';

  @override
  String get splitHintGoaTrip => 'مثلاً گوا ٹرپ، آفس لنچ اسپلٹ';

  @override
  String get splitFailedLoadTickets => 'اسپلٹ ٹکٹس لوڈ کرنے میں ناکامی۔';

  @override
  String get splitPairCombineMembersTitle => 'اراکین کو جوڑیں / مشترکہ کریں';

  @override
  String splitCappedAtDebt(String debt) {
    return 'قرض دار کے خالص واجب الادا قرض ($debt) تک محدود';
  }

  @override
  String get splitMemberPermsUpdated => 'رکن کی اجازتیں اپ ڈیٹ ہوگئیں۔';

  @override
  String get splitFilterSortTooltip => 'فلٹر اور ترتیب';

  @override
  String get splitEditExpenseTitle => 'خرچہ ترمیم کریں';

  @override
  String get splitHintDinnerUber => 'مثلاً ڈنر، اوبر، فلائٹ ٹکٹ';

  @override
  String get splitNoSettlementsYet => 'ابھی تک کوئی تصفیہ ریکارڈ نہیں ہوا';

  @override
  String get splitAcceptAndJoin => 'قبول کریں اور شامل ہوں';

  @override
  String get splitExpenseUpdated => 'خرچہ اپ ڈیٹ ہوگیا۔';

  @override
  String splitActiveParenCount(int count) {
    return 'فعال ($count)';
  }

  @override
  String get splitNoActiveTickets => 'کوئی فعال اسپلٹ ٹکٹ نہیں';

  @override
  String get splitErrEnterValidAmount => 'درست رقم درج کریں۔';

  @override
  String get splitNewTicket => 'نیا اسپلٹ ٹکٹ';

  @override
  String get splitShareAllocationsUpper => 'حصے کی تقسیم';

  @override
  String get splitJoined => 'شامل';

  @override
  String get splitPasswordProtectedSub =>
      'اپنے براؤزر میں مقامی طور پر خفیہ کریں۔ کھولنے کے لیے یہ پاس ورڈ درکار ہوگا۔';

  @override
  String get splitSortedByPrefix => 'ترتیب: ';

  @override
  String get splitTitle => 'اسپلٹ وائز اور کلیکٹ';

  @override
  String splitInvitationResentTo(String email) {
    return '$email کو دعوت نامہ دوبارہ بھیج دیا گیا۔';
  }

  @override
  String get splitPairCombineDesc =>
      'ایک شخص 2+ اراکین کی ادائیگیاں سنبھالتا ہے؛ حتمی تقسیم ان میں برابر تقسیم ہوتی ہے۔';

  @override
  String get splitTicketDeleted => 'ٹکٹ حذف ہوگیا۔';

  @override
  String get splitTicketUpdated => 'ٹکٹ اپ ڈیٹ ہوگیا۔';

  @override
  String splitPaidBy(String name) {
    return '$name نے ادا کیا';
  }

  @override
  String get splitFilterExpensesHint => 'اخراجات فلٹر کریں...';

  @override
  String get splitViewOnly => 'صرف دیکھنے کے لیے';

  @override
  String get splitSendInvitation => 'دعوت نامہ بھیجیں';

  @override
  String splitErrExceedsDebt(String debt) {
    return 'رقم واجب الادا قرض ($debt) سے زیادہ نہیں ہو سکتی۔';
  }

  @override
  String get splitMemberShareUpper => 'رکن کا حصہ';

  @override
  String get splitErrUpdateExpense => 'خرچہ اپ ڈیٹ نہیں ہو سکا۔';

  @override
  String splitAcceptedInviteFor(String name) {
    return '$name کے لیے دعوت نامہ قبول کر لیا گیا۔';
  }

  @override
  String get splitErrRecordSettlement =>
      'تصفیہ ریکارڈ نہیں ہو سکا۔ براہ کرم دوبارہ کوشش کریں۔';

  @override
  String splitDeclinedCount(int count) {
    return 'مسترد ($count)';
  }

  @override
  String get splitRecordExpenseTitle => 'خرچہ ریکارڈ کریں';

  @override
  String get splitEquallyBtn => 'برابر تقسیم کریں';

  @override
  String get splitAcceptOnBehalf => 'جانب سے قبول کریں';

  @override
  String get splitAddExpenseBtn => 'خرچہ شامل کریں';

  @override
  String get splitNormalDownloadSub => 'اصل دستاویز ڈاؤن لوڈ کریں۔';

  @override
  String get splitStrictlyBnxmail => 'صرف @bnxmail.com';

  @override
  String get splitHintParticipantJohn => 'شریک کا نام (مثلاً جان ڈو)';

  @override
  String get splitErrSelectWhoPaid => 'کس نے ادائیگی کی منتخب کریں۔';

  @override
  String splitDeclinedTitle(String title) {
    return '\"$title\" مسترد کر دیا گیا۔';
  }

  @override
  String get splitRecordSettlement => 'تصفیہ ریکارڈ کریں';

  @override
  String get splitMemberEmailUpper =>
      'رکن کا ای میل ایڈریس (@BNXMAIL.COM لازمی)';

  @override
  String get splitErrValidAmountGtZero => '₹0 سے زیادہ درست رقم درج کریں۔';

  @override
  String get splitCustomizeSharesBtn => 'حصے حسب ضرورت بنائیں';

  @override
  String get splitSimplifiedDebtsUpper => 'آسان قرضے';

  @override
  String get splitSetPasswordUpper => 'پاس ورڈ سیٹ کریں *';

  @override
  String get splitOnlyBnxAllowed =>
      'صرف @bnxmail.com ای میل ایڈریس کی اجازت ہے۔';

  @override
  String splitSettledCount(int count) {
    return 'تصفیہ شدہ ($count)';
  }

  @override
  String get splitAmountInrLabel => 'رقم (₹)';

  @override
  String get splitGroupCurrencyUpper => 'گروپ کرنسی';

  @override
  String get splitErrDownloadPdf => 'PDF ڈاؤن لوڈ کرنے میں ناکامی۔';

  @override
  String get splitConfirmPasswordUpper => 'پاس ورڈ کی تصدیق کریں *';

  @override
  String get splitInviteMemberBtn => '+ رکن کو مدعو کریں';

  @override
  String get splitPairCombine => 'جوڑا / مشترکہ';

  @override
  String get splitResendInvite => 'دعوت دوبارہ بھیجیں';

  @override
  String splitTotalWithDate(String amount, Object date) {
    return 'کل: $amount • $date';
  }

  @override
  String get splitErrEnterBothNameEmail =>
      'شریک کا نام اور @bnxmail.com ای میل دونوں درج کریں۔';

  @override
  String get splitAllSettledForExpense =>
      'اس خرچے کے تمام بیلنس تصفیہ ہو چکے ہیں';

  @override
  String get splitErrSettlementPositive =>
      '₹0 سے زیادہ درست تصفیہ کی رقم درج کریں۔';

  @override
  String get splitSelectMembersFirst => 'پہلے اراکین منتخب کریں';

  @override
  String get splitErrEnterDesc => 'تفصیل درج کریں۔';

  @override
  String splitMembersBalancesCount(int count) {
    return 'اراکین اور بیلنس ($count)';
  }

  @override
  String splitRequestRole(String role) {
    return 'اسپلٹ درخواست: $role';
  }

  @override
  String get splitSecureDownload => 'محفوظ ڈاؤن لوڈ';

  @override
  String get splitShareStatement => 'اسٹیٹمنٹ شیئر کریں';

  @override
  String get splitCustomSettlementSub =>
      'کسی مخصوص خریداری سے منسلک قرض کا تصفیہ کریں';

  @override
  String get splitOptionalDetails => 'اختیاری تفصیلات';

  @override
  String get splitMemberSingular => 'رکن';

  @override
  String get splitSelect2MoreMembers =>
      'ملانے کے لیے 2 یا زیادہ اراکین منتخب کریں *';

  @override
  String splitAllBalancesSimplified(int count) {
    return '$count اخراجات کے تمام بیلنس آسان ہو گئے';
  }

  @override
  String get splitPermAdminDesc => 'مکمل ایڈمن رسائی اور کنٹرول';

  @override
  String get splitSplittingProtocol => 'تقسیم کا طریقہ';

  @override
  String splitRemainingToAllocate(String amount) {
    return 'تقسیم کے لیے باقی: ₹$amount';
  }

  @override
  String get splitShareEmail => 'ای میل کے ذریعے شیئر کریں';

  @override
  String get splitOwnerAdmin => 'مالک اور ایڈمن';

  @override
  String get splitAddParticipantFirst =>
      'اخراجات ریکارڈ کرنے سے پہلے اس ٹکٹ میں ایک شریک شامل کریں۔';

  @override
  String get splitErrEnterExpenseDesc => 'خرچے کی تفصیل درج کریں۔';

  @override
  String get splitPasswordProtectedDownload => 'پاس ورڈ سے محفوظ ڈاؤن لوڈ';

  @override
  String get splitStatus => 'حیثیت';

  @override
  String get splitTotalGroupOutlayUpper => 'کل گروپ خرچ';

  @override
  String get splitErrCreateTicket =>
      'اسپلٹ ٹکٹ بنانے میں ناکامی۔ براہ کرم دوبارہ کوشش کریں۔';

  @override
  String get splitLogExpense => 'خرچہ درج کریں';

  @override
  String get splitSettlementRecorded => 'تصفیہ ریکارڈ ہوگیا۔';

  @override
  String get splitStatementCopied =>
      'اسٹیٹمنٹ کا خلاصہ کلپ بورڈ پر کاپی ہوگیا!';

  @override
  String get splitMoreSharingOptions => 'مزید شیئرنگ کے اختیارات';

  @override
  String get splitParticipantAlreadyAdded => 'شریک پہلے ہی شامل ہے۔';

  @override
  String splitGroupsCount(int count) {
    return '$count گروپس';
  }

  @override
  String get splitReset => 'ری سیٹ';

  @override
  String get splitAesNote =>
      'AES-256 سے مقامی طور پر خفیہ کردہ۔ پاس ورڈز کبھی کسی سرور پر محفوظ یا بھیجے نہیں جاتے۔';

  @override
  String get splitCustomPay => 'کسٹم ادائیگی';

  @override
  String get splitAdminCreatorUpper => 'ایڈمن / تخلیق کار';

  @override
  String get splitOutstandingDebtUpper => 'واجب الادا قرض';

  @override
  String get splitDownloadDocument => 'دستاویز ڈاؤن لوڈ کریں';

  @override
  String get splitEqualSplit => 'مساوی تقسیم';

  @override
  String get splitCreateTicketBtn => 'ٹکٹ بنائیں';

  @override
  String get splitUploadReceiptPrompt =>
      'انوائس / رسید کی کاپی اپ لوڈ کرنے کے لیے کلک کریں';

  @override
  String get splitSettlementAmountUpper => 'تصفیہ کی رقم (₹)';

  @override
  String get splitNoExpensesFound => 'کوئی خرچہ نہیں ملا';

  @override
  String get splitAttachExpensesUpper => 'اپنے اخراجات منسلک کریں';

  @override
  String get splitNoDescProvided => 'کوئی تفصیل فراہم نہیں کی گئی۔';

  @override
  String get splitErrTicketTitleRequired => 'ٹکٹ کا عنوان درکار ہے۔';

  @override
  String get splitMemberPlural => 'اراکین';

  @override
  String get splitYou => 'آپ';

  @override
  String splitOwes(String from, String to) {
    return '$from پر $to کا قرض ہے';
  }

  @override
  String get splitEditTicket => 'ٹکٹ ترمیم کریں';

  @override
  String get splitSortBy => 'ترتیب دیں';

  @override
  String get splitHintReenterPass => 'پاس ورڈ دوبارہ درج کریں';

  @override
  String splitAllCount(int count) {
    return 'سب ($count)';
  }

  @override
  String splitSessionsCount(int count) {
    return '$count سیشنز';
  }

  @override
  String get splitExpenseDescription => 'خرچے کی تفصیل';

  @override
  String get splitDescriptionUpper => 'تفصیل';

  @override
  String get splitEditAccess => 'ترمیم کی رسائی';

  @override
  String get reportTitle => 'مالی رپورٹس';

  @override
  String get reportSubtitle =>
      'آپ کی ذاتی مالیات، اخراجات، بچت، سرمایہ کاری اور مالی ذمہ داریوں کے بارے میں جامع معلومات۔';

  @override
  String get reportTotalExpenses => 'کل اخراجات';

  @override
  String get reportNetSavings => 'خالص بچت';

  @override
  String get reportNetSavingsUpper => 'خالص بچت';

  @override
  String get reportAllReports => 'تمام رپورٹس';

  @override
  String get reportCatIncomeExpenses => 'آمدنی اور اخراجات';

  @override
  String get reportCatFinancialPlanning => 'مالی منصوبہ بندی';

  @override
  String get reportCatInvestments => 'سرمایہ کاری';

  @override
  String get reportCatTaxDeductions => 'ٹیکس اور کٹوتیاں';

  @override
  String get reportCatPaymentsTransactions => 'ادائیگیاں اور لین دین';

  @override
  String get reportCatPurchasesLoyalty => 'خریداری اور لائلٹی';

  @override
  String get reportCatRenewalsBills => 'تجدید اور بلز';

  @override
  String get reportViewReportArrow => 'رپورٹ دیکھیں ←';

  @override
  String get reportIncomeStatementTitle => 'آمدنی کا بیان';

  @override
  String get reportIncomeStatementDesc =>
      'ذریعہ، زمرہ، تاریخ، ادائیگی کے طریقے اور رقم کے ساتھ تفصیلی آمدنی کے ریکارڈ۔';

  @override
  String get reportExpenseStatementTitle => 'اخراجات کا بیان';

  @override
  String get reportExpenseStatementDesc =>
      'ذریعہ، زمرہ، تاریخ، ادائیگی کے طریقے اور رقم کے ساتھ تفصیلی اخراجات کے ریکارڈ۔';

  @override
  String get reportIncomeVsExpenseTitle => 'آمدنی بمقابلہ اخراجات';

  @override
  String get reportIncomeVsExpenseDesc =>
      'کل آمدنی، کل اخراجات اور باقی بچت کا موازنہ کریں۔';

  @override
  String get reportCategoryExpensesTitle => 'زمرے کے لحاظ سے اخراجات';

  @override
  String get reportCategoryExpensesDesc =>
      'زمرے کے مطابق ترتیب دیے گئے اخراجات کا تجزیہ کریں۔';

  @override
  String get reportIncomeSourceTitle => 'آمدنی کے ذرائع کا تجزیہ';

  @override
  String get reportIncomeSourceDesc =>
      'مختلف ذرائع سے حاصل ہونے والی آمدنی کا تجزیہ کریں۔';

  @override
  String get reportAccountBalanceTitle => 'اکاؤنٹ بیلنس رپورٹ';

  @override
  String get reportAccountBalanceDesc =>
      'اکاؤنٹ کے لحاظ سے بیلنس اور کل دستیاب بیلنس دکھائیں۔';

  @override
  String get reportBudgetVsActualTitle => 'بجٹ بمقابلہ اصل';

  @override
  String get reportBudgetVsActualDesc =>
      'مختص کردہ بجٹ کا اصل اخراجات اور باقی بجٹ سے موازنہ کریں۔';

  @override
  String get reportSavingsReportTitle => 'بچت رپورٹ';

  @override
  String get reportSavingsReportDesc =>
      'آمدنی، اخراجات، خالص بچت اور بچت کے رجحانات کا تجزیہ کریں۔';

  @override
  String get reportGoalsReportTitle => 'مالی اہداف کی رپورٹ';

  @override
  String get reportGoalsReportDesc =>
      'ہدف کی رقم، بچت شدہ رقم، باقی رقم اور تکمیل کی پیش رفت دکھائیں۔';

  @override
  String get reportNetWorthReportTitle => 'خالص مالیت رپورٹ';

  @override
  String get reportNetWorthReportDesc =>
      'اثاثے، واجبات اور حساب شدہ خالص مالیت دکھائیں۔';

  @override
  String get reportInvestmentPortfolioDesc =>
      'سرمایہ کاری کے حصص، سرمایہ کاری کی رقم اور موجودہ قدر دکھائیں۔';

  @override
  String get reportInvestmentPerfTitle => 'سرمایہ کاری کی کارکردگی';

  @override
  String get reportInvestmentPerfDesc =>
      'سرمایہ کاری کا منافع، نقصان، منافع کی شرح اور تاریخی کارکردگی دکھائیں۔';

  @override
  String get reportTaxDeductionsTitle => 'ٹیکس اور کٹوتیوں کی رپورٹ';

  @override
  String get reportTaxDeductionsDesc =>
      'مجموعی سالانہ آمدنی، ٹیکس نظام، اہل کٹوتیاں، قابل ٹیکس آمدنی اور متوقع ٹیکس دکھائیں۔';

  @override
  String get reportTdsTaxTitle => 'TDS اور ٹیکس ادائیگی کی رپورٹ';

  @override
  String get reportTdsTaxDesc =>
      'TDS، ایڈوانس ٹیکس، سیلف اسیسمنٹ ٹیکس، کل ادا شدہ ٹیکس، واجب الادا رقم اور ممکنہ ریفنڈ دکھائیں۔';

  @override
  String get reportTransactionStatementTitle => 'لین دین کا بیان';

  @override
  String get reportTransactionStatementDesc =>
      'تفصیلی لین دین کے ریکارڈ اور ادائیگی کی معلومات دکھائیں۔';

  @override
  String get reportReceivablesTitle => 'وصولیوں کی رپورٹ';

  @override
  String get reportReceivablesDesc =>
      'وصول کی جانے والی رقوم، موصول شدہ رقوم اور بقایا بیلنس دکھائیں۔';

  @override
  String get reportPayablesTitle => 'واجبات کی رپورٹ';

  @override
  String get reportPayablesDesc =>
      'ادا کی جانے والی رقوم، ادا شدہ رقوم اور بقایا بیلنس دکھائیں۔';

  @override
  String get reportPersonalLendingTitle => 'ذاتی قرض کا بیان';

  @override
  String get reportPersonalLendingDesc =>
      'ذاتی قرض دینے، لینے، ادائیگیوں اور بقایا بیلنس دکھائیں۔';

  @override
  String get reportSplitCollectTitle => 'اسپلٹ اینڈ کلیکٹ رپورٹ';

  @override
  String get reportSplitCollectDesc =>
      'مشترکہ اخراجات، شرکاء کے حصے، وصول شدہ رقوم اور زیر التواء تصفیے دکھائیں۔';

  @override
  String get reportPurchaseHistoryTitle => 'خریداری کی تاریخ';

  @override
  String get reportPurchaseHistoryDesc =>
      'خریداری کے ریکارڈ، اسٹور کی تفصیلات، انوائس کی معلومات اور خریداری کی رقم دکھائیں۔';

  @override
  String get reportLoyaltyPointsTitle => 'لائلٹی پوائنٹس کی رپورٹ';

  @override
  String get reportLoyaltyPointsDesc =>
      'حاصل کردہ، استعمال شدہ اور دستیاب لائلٹی پوائنٹس دکھائیں۔';

  @override
  String get reportRenewalStatusTitle => 'تجدید کی حیثیت کی رپورٹ';

  @override
  String get reportRenewalStatusDesc =>
      'فعال، جلد ختم ہونے والے اور میعاد ختم تجدید کے ریکارڈ دکھائیں۔';

  @override
  String get reportUpcomingRenewalTitle => 'آنے والے تجدید کے اخراجات';

  @override
  String get reportUpcomingRenewalDesc =>
      'آنے والی تجدیدات، تاریخیں اور متوقع تجدید کے اخراجات دکھائیں۔';

  @override
  String get reportBillsScheduledTitle => 'بلز اور طے شدہ ادائیگیاں';

  @override
  String get reportBillsScheduledDesc =>
      'آنے والے بلز، طے شدہ ادائیگیاں، مکمل ادائیگیاں اور واجب الادا رقوم دکھائیں۔';

  @override
  String get reportFinanceAnalytics => 'مالی تجزیات';

  @override
  String get reportIncomeVsExpenseComp => 'آمدنی بمقابلہ اخراجات کا موازنہ';

  @override
  String get reportIncomeAndExpensesOpt => 'آمدنی اور اخراجات';

  @override
  String get reportIncomeOnlyOpt => 'صرف آمدنی';

  @override
  String get reportExpensesOnlyOpt => 'صرف اخراجات';

  @override
  String get reportInteractiveAnalytics => 'انٹرایکٹو تجزیات';

  @override
  String get reportCategoryBreakdown => 'زمرے کی تقسیم';

  @override
  String get reportMonthlySavingsGrowth => 'ماہانہ بچت میں اضافہ';

  @override
  String get reportNoExpenseCats =>
      'ابھی تک کوئی اخراجات کا زمرہ درج نہیں کیا گیا۔';

  @override
  String get reportNoCatEntriesYear =>
      'منتخب سال کے لیے کوئی زمرے کی انٹری درج نہیں ہے۔';

  @override
  String get reportNoMonthlyRecordsYear =>
      'منتخب سال کے لیے کوئی ماہانہ آمدنی یا اخراجات کا ریکارڈ نہیں ملا۔';

  @override
  String get reportReportsEngine => 'رپورٹس انجن';

  @override
  String get reportMonthlyReport => 'ماہانہ رپورٹ';

  @override
  String get reportQuarterlyReport => 'سہ ماہی رپورٹ';

  @override
  String get reportAnnualReport => 'سالانہ رپورٹ';

  @override
  String get reportMonthlyStmtSummary => 'ماہانہ بیان کا خلاصہ';

  @override
  String get reportQuarterlyStmtSummary => 'سہ ماہی بیان کا خلاصہ';

  @override
  String get reportAnnualStmtSummary => 'سالانہ بیان کا خلاصہ';

  @override
  String get reportGeneratedDynamic => 'CLIKS Books کے ذریعے تیار کردہ';

  @override
  String get reportIncomeSummaryUpper => 'آمدنی کا خلاصہ';

  @override
  String get reportExpenseSummaryUpper => 'اخراجات کا خلاصہ';

  @override
  String get reportSavingsSummaryUpper => 'بچت کا خلاصہ';

  @override
  String get reportBudgetSummaryUpper => 'بجٹ کا خلاصہ';

  @override
  String get reportNoTxnHistory =>
      'منتخب مدت کے لیے لین دین کی کوئی تاریخ نہیں ملی۔';

  @override
  String get reportExportCsv => 'CSV برآمد کریں';

  @override
  String get reportExportExcel => 'Excel برآمد کریں';

  @override
  String get reportExportPdf => 'PDF برآمد کریں';

  @override
  String get reportExportPdfPrint => 'PDF برآمد / پرنٹ';

  @override
  String get reportPrint => 'پرنٹ';

  @override
  String get reportLocalPreviewNote =>
      'CLIKS Books ریکارڈز سے مقامی طور پر تیار کردہ (صرف پیش نظارہ)۔';

  @override
  String get reportCopySummary => 'خلاصہ کاپی کریں';

  @override
  String reportSummaryCopied(String mode) {
    return '$mode خلاصہ کلپ بورڈ پر کاپی ہو گیا۔';
  }

  @override
  String reportExportedFeedback(String format, String title) {
    return '$title برآمد ہو گیا ($format)۔';
  }

  @override
  String reportStmtCsvExported(String period) {
    return '$period CSV برآمد ہو گیا۔';
  }

  @override
  String reportStmtExcelExported(String period) {
    return '$period Excel برآمد ہو گیا۔';
  }

  @override
  String reportMonthlyStatementTitle(String period) {
    return 'ماہانہ بیان ($period)';
  }

  @override
  String reportMonthlyStatementDesc(String period) {
    return '$period کے لیے ماہانہ مالی بیان۔';
  }

  @override
  String get reportCsvBooksStatement => 'CLIKS Books بیان';

  @override
  String get reportCsvIncomeSummary => 'آمدنی کا خلاصہ';

  @override
  String get reportCsvExpenseSummary => 'اخراجات کا خلاصہ';

  @override
  String get reportCsvSavingsSummary => 'بچت کا خلاصہ';

  @override
  String get reportCsvBudgetSummary => 'بجٹ کا خلاصہ';

  @override
  String get reportCsvColTitle => 'عنوان';

  @override
  String get reportCsvColPaymentMode => 'ادائیگی کا طریقہ';

  @override
  String get reportCsvColAmountInr => 'رقم (INR)';

  @override
  String get reportCardStock => 'اسٹاک';

  @override
  String get reportCardTotalItems => 'کل اشیاء';

  @override
  String get reportCardTotalValue => 'کل مالیت';

  @override
  String get reportCardLowStock => 'کم اسٹاک';

  @override
  String reportCardLowStockItems(int count) {
    return '$count اشیاء';
  }

  @override
  String get reportCardPeople => 'افراد';

  @override
  String get reportCardTotalContacts => 'کل رابطے';

  @override
  String get reportCardToReceive => 'وصول کرنا ہے';

  @override
  String get reportCardToPay => 'ادا کرنا ہے';

  @override
  String get reportCardFinance => 'مالیات';

  @override
  String get reportCardTracking => 'ٹریکنگ';

  @override
  String get reportCardActive => 'فعال';

  @override
  String get reportCardUpdates => 'اپ ڈیٹس';

  @override
  String get reportCardRealtime => 'ریئل ٹائم';

  @override
  String get reportCardFinancialContacts => 'مالی رابطے';

  @override
  String get reportCardBankers => 'بینکرز';

  @override
  String get reportCardAdvisors => 'مشیر';

  @override
  String get reportCardAuditors => 'آڈیٹرز';

  @override
  String get reportViewDetails => 'تفصیلات دیکھیں';

  @override
  String get reportPdfFinancialOverview => 'مالی جائزہ';

  @override
  String get reportPdfMetric => 'پیمانہ';

  @override
  String get reportPdfValue => 'قدر';

  @override
  String get reportPdfIncomeEntries => 'آمدنی کی اندراجات';

  @override
  String get reportPdfExpenseEntries => 'اخراجات کی اندراجات';

  @override
  String get reportPdfRecentIncome => 'حالیہ آمدنی کے ریکارڈ';

  @override
  String get reportPdfRecentExpense => 'حالیہ اخراجات کے ریکارڈ';

  @override
  String get reportPdfSource => 'ذریعہ';

  @override
  String get reportPdfCategory => 'زمرہ';

  @override
  String get reportPdfMode => 'طریقہ';

  @override
  String get reportPdfDescription => 'تفصیل';

  @override
  String get reportAllCategories => 'تمام زمرے';

  @override
  String get reportAllSources => 'تمام ذرائع';

  @override
  String get reportAllStatuses => 'تمام حیثیتیں';

  @override
  String get reportAllRecords => 'تمام ریکارڈز';

  @override
  String get reportStatusUpcoming => 'آنے والا';

  @override
  String get reportStatusCompleted => 'مکمل';

  @override
  String get reportStatusOverdue => 'زائد المیعاد';

  @override
  String get reportStatusExpiringSoon => 'جلد ختم ہونے والا';

  @override
  String get reportStatusExpired => 'میعاد ختم';

  @override
  String get reportAllDates => 'تمام تاریخیں';

  @override
  String get reportStart => 'آغاز';

  @override
  String get reportEnd => 'اختتام';

  @override
  String get reportAllFinancialYears => 'تمام مالی سال';

  @override
  String get reportAllRegimes => 'تمام نظام';

  @override
  String get reportNewRegime => 'نیا نظام';

  @override
  String get reportOldRegime => 'پرانا نظام';

  @override
  String get reportDatePlaceholder => 'دن-ماہ-سال';

  @override
  String get reportPeriod => 'مدت';

  @override
  String get reportTo => 'تک';

  @override
  String get reportVisualizationView => 'بصری منظر';

  @override
  String get reportTabularView => 'جدول منظر';

  @override
  String get reportIntegratedGraphView => 'مربوط گراف منظر';

  @override
  String get reportDualSplitView => 'دوہرا منقسم منظر';

  @override
  String get reportTotalRecordsColon => 'کل ریکارڈز:';

  @override
  String get reportTotalIncomeColon => 'کل آمدنی:';

  @override
  String get reportTotalExpensesColon => 'کل اخراجات:';

  @override
  String get reportCategoriesColon => 'زمرے:';

  @override
  String get reportSourcesColon => 'ذرائع:';

  @override
  String get reportTotalAccountsColon => 'کل اکاؤنٹس:';

  @override
  String get reportTotalAvailBalColon => 'کل دستیاب بیلنس:';

  @override
  String get reportTotalProfitLossColon => 'کل منافع / نقصان:';

  @override
  String get reportOverallReturnColon => 'مجموعی منافع:';

  @override
  String get reportTaxYearsColon => 'ٹیکس کے سال:';

  @override
  String get reportTotalEstTaxColon => 'کل متوقع ٹیکس:';

  @override
  String get reportActiveColon => 'فعال:';

  @override
  String get reportExpiringSoonColon => 'جلد ختم ہونے والا:';

  @override
  String get reportExpiredColon => 'میعاد ختم:';

  @override
  String get reportUpcomingRenewalsColon => 'آنے والی تجدیدات:';

  @override
  String get reportExpectedRenewalCostColon => 'متوقع تجدید لاگت:';

  @override
  String get reportUpcomingColon => 'آنے والا:';

  @override
  String get reportCompletedColon => 'مکمل:';

  @override
  String get reportOverdueColon => 'زائد المیعاد:';

  @override
  String get reportTotalTxnsColon => 'کل لین دین:';

  @override
  String get reportTotalVolumeColon => 'کل حجم:';

  @override
  String get reportTotalOutstandingColon => 'کل بقایا:';

  @override
  String get reportTotalObligationsColon => 'کل ذمہ داریاں:';

  @override
  String get reportTotalOutPayablesColon => 'کل بقایا واجبات:';

  @override
  String get reportTotalLentColon => 'کل دیا گیا قرض:';

  @override
  String get reportTotalBorrowedColon => 'کل لیا گیا قرض:';

  @override
  String get reportNetPositionColon => 'خالص حیثیت:';

  @override
  String get reportTotalSharedColon => 'کل مشترکہ:';

  @override
  String get reportPendingSettlementsColon => 'زیر التواء تصفیے:';

  @override
  String get reportNetSavingsColon => 'خالص بچت:';

  @override
  String reportPeriodLabel(String period) {
    return 'مدت: $period';
  }

  @override
  String get reportChartBar => 'بار';

  @override
  String get reportChartLine => 'لائن';

  @override
  String get reportChartPie => 'پائی';

  @override
  String get reportAxisBalance => 'بیلنس';

  @override
  String get reportAxisInvested => 'سرمایہ کاری';

  @override
  String get reportAxisTaxableIncome => 'قابل ٹیکس آمدنی';

  @override
  String get reportAxisExpectedCost => 'متوقع لاگت';

  @override
  String get reportAxisRenewals => 'تجدیدات';

  @override
  String get reportAxisVolume => 'حجم';

  @override
  String get reportAxisOutstanding => 'بقایا';

  @override
  String get reportAxisCollected => 'وصول شدہ';

  @override
  String get reportAxisCurrentValue => 'موجودہ قدر';

  @override
  String get reportAxisEstimatedTax => 'متوقع ٹیکس';

  @override
  String get reportAxisPending => 'زیر التواء';

  @override
  String get reportAxisAccountName => 'اکاؤنٹ کا نام';

  @override
  String get reportAxisHolding => 'ہولڈنگ';

  @override
  String get reportAxisRenewal => 'تجدید';

  @override
  String get reportAxisPerson => 'شخص';

  @override
  String get reportAxisLender => 'قرض دہندہ / فریق';

  @override
  String get reportAxisDirection => 'سمت';

  @override
  String get reportAxisSplit => 'اسپلٹ';

  @override
  String get reportAxisFinancialYear => 'مالی سال';

  @override
  String get reportAxisStatus => 'حیثیت';

  @override
  String get reportNoData => 'کوئی ڈیٹا نہیں';

  @override
  String get reportNoRecordsPeriod => 'منتخب مدت کے لیے کوئی ریکارڈ نہیں ملا۔';

  @override
  String get reportNoExpenseRecords => 'کوئی اخراجات کا ریکارڈ نہیں ملا۔';

  @override
  String get reportAboutChart => 'اس چارٹ کے بارے میں';

  @override
  String get reportChartDescCategoryExp =>
      'ہر اخراجات کے زمرے میں کل خرچ دیکھیں۔ پائی حصے ہر زمرے کا حصہ دکھاتے ہیں۔';

  @override
  String get reportChartDescIncomeSrc =>
      'ہر ذریعے سے آمدنی کا موازنہ کریں اور دیکھیں کہ کل میں کتنا حصہ ہے۔';

  @override
  String get reportChartDescAccountBal =>
      'منتخب اکاؤنٹس میں دستیاب بیلنس کا موازنہ کریں۔';

  @override
  String get reportChartDescInvestment =>
      'ہر ہولڈنگ کی موجودہ قدر کے ساتھ سرمایہ کاری کی رقم کا موازنہ کریں۔';

  @override
  String get reportChartDescTax =>
      'مالی سال اور منتخب نظام کے لحاظ سے قابل ٹیکس آمدنی اور متوقع ٹیکس کا موازنہ کریں۔';

  @override
  String get reportChartDescRenewalStatus =>
      'فعال، جلد ختم ہونے والی اور میعاد ختم حیثیت کے لحاظ سے تجدیدات شمار کریں۔';

  @override
  String get reportChartDescUpcomingRenewal =>
      'منتخب مدت میں آنے والی تجدیدات کی متوقع لاگت کا موازنہ کریں۔';

  @override
  String get reportChartDescBills =>
      'منتخب تاریخوں کے لیے حیثیت کے لحاظ سے طے شدہ ادائیگیوں کا موازنہ کریں۔';

  @override
  String get reportChartDescTxn =>
      'منتخب زمروں اور تاریخ کی حد کے لیے ماہ وار لین دین کے حجم کا جائزہ لیں۔';

  @override
  String get reportChartDescReceivables =>
      'رابطے کے لحاظ سے آپ کو واجب الادا بقایا بیلنس کا موازنہ کریں۔';

  @override
  String get reportChartDescPayables =>
      'قرض دہندگان اور دیگر فریقین کو آپ کے واجب الادا بقایا بیلنس کا موازنہ کریں۔';

  @override
  String get reportChartDescLending =>
      'منتخب مدت اور حیثیت کے لیے دیے اور لیے گئے کل قرضوں کا موازنہ کریں۔';

  @override
  String get reportChartDescSplit =>
      'ہر اسپلٹ کے لیے وصول شدہ رقوم کا ابھی تک زیر التواء بیلنس سے موازنہ کریں۔';

  @override
  String get reportChartDescExpenseStmt =>
      'ماہانہ کل منتخب زمروں اور تاریخ کی حد میں اخراجات دکھاتے ہیں۔';

  @override
  String get reportChartDescIncomeVsExp =>
      'ہر مہینے کے لیے آمدنی اور اخراجات کا ساتھ ساتھ موازنہ کریں۔';

  @override
  String get reportChartDescIncomeStmt =>
      'ماہانہ کل منتخب ذرائع اور تاریخ کی حد سے آمدنی دکھاتے ہیں۔';

  @override
  String get reportSegments => 'حصے';

  @override
  String reportNotRepresented(String amount) {
    return 'شامل نہیں (₹$amount)';
  }

  @override
  String get reportColEntries => 'اندراجات';

  @override
  String get reportColShare => 'حصہ';

  @override
  String get reportColTotalSpent => 'کل خرچ';

  @override
  String get reportColIncomeSource => 'آمدنی کا ذریعہ';

  @override
  String get reportColTotalIncome => 'کل آمدنی';

  @override
  String get reportColAccountName => 'اکاؤنٹ کا نام';

  @override
  String get reportColAccountType => 'اکاؤنٹ کی قسم';

  @override
  String get reportColBalance => 'بیلنس';

  @override
  String get reportColHolding => 'ہولڈنگ';

  @override
  String get reportColInvested => 'سرمایہ کاری';

  @override
  String get reportColCurrentValue => 'موجودہ قدر';

  @override
  String get reportColProfitLoss => 'منافع / نقصان';

  @override
  String get reportColReturnPct => 'منافع %';

  @override
  String get reportColFinancialYear => 'مالی سال';

  @override
  String get reportColRegime => 'نظام';

  @override
  String get reportColGrossIncome => 'مجموعی آمدنی';

  @override
  String get reportColEligibleDeductions => 'اہل کٹوتیاں';

  @override
  String get reportColTaxableIncome => 'قابل ٹیکس آمدنی';

  @override
  String get reportColRenewalName => 'تجدید کا نام';

  @override
  String get reportColExpiryDate => 'ختم ہونے کی تاریخ';

  @override
  String get reportColStatus => 'حیثیت';

  @override
  String get reportColRenewal => 'تجدید';

  @override
  String get reportColRenewalDate => 'تجدید کی تاریخ';

  @override
  String get reportColBillingCycle => 'بلنگ سائیکل';

  @override
  String get reportColExpectedCost => 'متوقع لاگت';

  @override
  String get reportColBillPayment => 'بل / ادائیگی';

  @override
  String get reportColDueDate => 'آخری تاریخ';

  @override
  String get reportColDescription => 'تفصیل';

  @override
  String get reportColType => 'قسم';

  @override
  String get reportColPerson => 'شخص';

  @override
  String get reportColToReceive => 'وصول کرنا ہے';

  @override
  String get reportColReceived => 'موصول';

  @override
  String get reportColOutstanding => 'بقایا';

  @override
  String get reportColLenderCounterparty => 'قرض دہندہ / فریق';

  @override
  String get reportColTotalPayable => 'کل واجب الادا';

  @override
  String get reportColPaid => 'ادا شدہ';

  @override
  String get reportColDirection => 'سمت';

  @override
  String get reportColGroupExpense => 'گروپ / خرچ';

  @override
  String get reportColTotalShared => 'کل مشترکہ';

  @override
  String get reportColCollected => 'وصول شدہ';

  @override
  String get reportColPending => 'زیر التواء';

  @override
  String get reportColPeriod => 'مدت';

  @override
  String get reportColIncome => 'آمدنی';

  @override
  String get reportColExpenses => 'اخراجات';

  @override
  String get reportColRemainingSavings => 'باقی بچت';

  @override
  String get reportColDescPayee => 'تفصیل / وصول کنندہ';

  @override
  String get reportColPaymentMethod => 'ادائیگی کا طریقہ';

  @override
  String get reportColSource => 'ذریعہ';

  @override
  String get falcTitle => 'Falc';

  @override
  String get falcSubtitle =>
      'اپنی ذاتی مالیات کا حساب لگائیں، موازنہ کریں اور منصوبہ بندی کریں۔';

  @override
  String get falcSearchHint => 'کیلکولیٹر تلاش کریں...';

  @override
  String get falcFilterByCategory => 'زمرے کے لحاظ سے فلٹر کریں';

  @override
  String get falcAllCalculators => 'تمام کیلکولیٹرز';

  @override
  String get falcNoCalculatorsFound => 'کوئی کیلکولیٹر نہیں ملا';

  @override
  String get falcCalculate => 'حساب لگائیں';

  @override
  String get falcCatLoanDebt => 'قرض اور واجبات';

  @override
  String get falcCatSavingsInvestment => 'بچت اور سرمایہ کاری';

  @override
  String get falcCatTaxSalary => 'ٹیکس اور تنخواہ';

  @override
  String get falcCatFinancialPlanning => 'مالی منصوبہ بندی';

  @override
  String get falcCatDailyFinance => 'روزمرہ مالیات';

  @override
  String get falcHintAmount => 'رقم درج کریں';

  @override
  String get falcHintRate => 'فیصد درج کریں';

  @override
  String get falcHintCount => 'مکمل عدد درج کریں';

  @override
  String get falcHintValue => 'قدر درج کریں';

  @override
  String get falcHintYears => 'سال درج کریں';

  @override
  String get falcHintMonths => 'مہینے درج کریں';

  @override
  String get falcHintSelectOption => 'ایک آپشن منتخب کریں';

  @override
  String get falcDefaultAssumptions =>
      'مثالی اندازہ۔ اصل شرائط مختلف ہو سکتی ہیں۔';

  @override
  String get falcErrRequired => 'یہ خانہ ضروری ہے۔';

  @override
  String get falcErrValidNumber => 'درست عدد درج کریں۔';

  @override
  String get falcErrWholeNumber => 'مکمل عدد درج کریں۔';

  @override
  String get falcErrValidOption => 'درست آپشن منتخب کریں۔';

  @override
  String falcErrRange(String min, String max) {
    return '$min سے $max کے درمیان قدر درج کریں۔';
  }

  @override
  String get falcErrExceedsLimits =>
      'یہ حساب کتاب مقررہ حد سے تجاوز کر گیا ہے۔ ان پٹ قدریں کم کریں۔';

  @override
  String get falcErrOutsideRange => 'حساب کی قدر مقررہ حد سے باہر ہے۔';

  @override
  String get falcErrInvalidNumberFormat => 'حساب میں غلط عدد کا فارمیٹ ہے۔';

  @override
  String get falcErrCalcFailed =>
      'حساب ناکام ہو گیا۔ قدریں چیک کریں اور دوبارہ کوشش کریں۔';

  @override
  String get falcCalcNotAvailable => 'یہ کیلکولیٹر دستیاب نہیں ہے۔';

  @override
  String get falcExportError =>
      'رپورٹ برآمد یا پرنٹ نہیں ہو سکی۔ براہ کرم دوبارہ کوشش کریں۔';

  @override
  String get falcFinancialBaseline => 'مالی بنیادی خط';

  @override
  String get falcRunSimulation => 'سمولیشن چلائیں';

  @override
  String get falcVisualBreakdown => 'بصری تفصیل';

  @override
  String get falcNoResultsToChart => 'چارٹ کے لیے ابھی کوئی نتائج نہیں ہیں۔';

  @override
  String get falcCsvExportCompleted => 'CSV برآمد مکمل ہو گئی۔';

  @override
  String get falcPdfProtectedExportCompleted =>
      'پاس ورڈ سے محفوظ PDF برآمد مکمل ہو گئی۔';

  @override
  String get falcPdfExportCompleted => 'PDF برآمد مکمل ہو گئی۔';

  @override
  String get falcPdfExportCancelled => 'PDF برآمد منسوخ کر دی گئی۔';

  @override
  String get falcPrintAccepted => 'پرنٹ کی درخواست قبول کر لی گئی۔';

  @override
  String get falcPrintCancelled => 'پرنٹنگ منسوخ کر دی گئی۔';

  @override
  String get falcChartCashVsEmi => 'نقد بمقابلہ EMI کل لاگت';

  @override
  String get falcChartCashBalance => 'خریداری سے پہلے اور فوراً بعد نقد بیلنس';

  @override
  String get falcChartProjected30Day => 'متوقع 30 دن کا کیش فلو';

  @override
  String get falcCashPurchase => 'نقد خریداری';

  @override
  String get falcEmiPurchase => 'EMI خریداری';

  @override
  String get falcBeforePurchase => 'خریداری سے پہلے';

  @override
  String get falcImmediatelyAfter => 'فوراً بعد';

  @override
  String get falcCashScenario => 'نقد صورتحال';

  @override
  String get falcEmiScenario => 'EMI صورتحال';

  @override
  String get falcPrincipal => 'اصل زر';

  @override
  String get falcInterest => 'سود';

  @override
  String get falcDeposited => 'جمع شدہ';

  @override
  String get falcOriginalInterest => 'اصل سود';

  @override
  String get falcWithPrepayment => 'قبل از وقت ادائیگی کے ساتھ';

  @override
  String get falcLoanATotal => 'قرض A کل';

  @override
  String get falcLoanBTotal => 'قرض B کل';

  @override
  String get falcEstReturns => 'متوقع منافع';

  @override
  String get falcNeeds => 'ضروریات';

  @override
  String get falcWants => 'خواہشات';

  @override
  String get falcSavings => 'بچت';

  @override
  String get falcInterestRatePa => 'شرح سود (سالانہ)';

  @override
  String get falcInterestShare => 'سود کا حصہ';

  @override
  String get falcParticularsUpper => 'تفصیلات';

  @override
  String get falcCashPurchaseUpper => 'نقد خریداری';

  @override
  String get falcEmiPurchaseUpper => 'EMI خریداری';

  @override
  String get falcDifferenceUpper => 'فرق';

  @override
  String get falcRunSimPrompt =>
      'خریداری کی لاگت اور کیش فلو کا موازنہ کرنے کے لیے سمولیشن چلائیں۔';

  @override
  String get falcImmediatePayment => 'فوری ادائیگی';

  @override
  String get falcProjectedBalance30 => 'متوقع بیلنس (30 دن)';

  @override
  String get falcRemainingAfterReserve => 'باقی دستیاب (ریزرو کے بعد)';

  @override
  String get falcYearUpper => 'سال';

  @override
  String get falcAgeUpper => 'عمر';

  @override
  String get falcOpeningBalanceUpper => 'ابتدائی بیلنس';

  @override
  String get falcAnnualInvestmentUpper => 'سالانہ سرمایہ کاری';

  @override
  String get falcCumulativeInvestmentUpper => 'مجموعی سرمایہ کاری';

  @override
  String get falcAnnualReturnsUpper => 'سالانہ منافع';

  @override
  String get falcClosingCorpusUpper => 'اختتامی فنڈ';

  @override
  String get falcEnterRetirementPrompt =>
      'تخمینہ دیکھنے کے لیے ریٹائرمنٹ کی تفصیلات درج کریں۔';

  @override
  String get falcPeriodEndingUpper => 'مدت کا اختتام';

  @override
  String get falcContributionUpper => 'حصہ';

  @override
  String get falcInterestReturnsUpper => 'سود / منافع';

  @override
  String get falcAccumulatedBalanceUpper => 'جمع شدہ بیلنس';

  @override
  String get falcNoProjections =>
      'دکھانے کے لیے کوئی سرمایہ کاری کا تخمینہ نہیں ہے۔';

  @override
  String falcYearN(int n) {
    return 'سال $n';
  }

  @override
  String falcMonthN(int n) {
    return 'ماہ $n';
  }

  @override
  String get falcPaymentUpper => 'ادائیگی';

  @override
  String get falcPrincipalPaidUpper => 'ادا شدہ اصل زر';

  @override
  String get falcInterestPaidUpper => 'ادا شدہ سود';

  @override
  String get falcBalanceUpper => 'بیلنس';

  @override
  String get falcNoRepayments => 'دکھانے کے لیے کوئی ادائیگی نہیں ہے۔';

  @override
  String get falcEmiScheduleError => 'EMI ادائیگی کا شیڈول تیار نہیں ہو سکا۔';

  @override
  String get falcEmiScheduleTitle => 'EMI ادائیگی کا شیڈول';

  @override
  String get falcMonthUpper => 'ماہ';

  @override
  String get falcEmiUpper => 'EMI';

  @override
  String get falcTotalMonthsUpper => 'کل مہینے';

  @override
  String get falcMonthlyEmiUpper => 'ماہانہ EMI';

  @override
  String get falcTotalInterestUpper => 'کل سود';

  @override
  String get falcTotalRepaymentUpper => 'کل ادائیگی';

  @override
  String falcMonthsUnit(String count) {
    return '$count مہینے';
  }

  @override
  String get falcPdfBrandHeading => 'CLIKS Personal Finance - مالی رپورٹس';

  @override
  String get falcPdfReportDetailsUpper => 'رپورٹ کی تفصیلات';

  @override
  String get falcPdfSectionUpper => 'سیکشن';

  @override
  String get falcPdfMetricParamUpper => 'پیمانہ / پیرامیٹر';

  @override
  String get falcPdfValueUpper => 'قدر';

  @override
  String get falcPdfInput => 'ان پٹ';

  @override
  String get falcPdfResult => 'نتیجہ';

  @override
  String get falcPdfBreakdown => 'تفصیل';

  @override
  String get falcPdfRepaymentSchedule => 'ادائیگی کا شیڈول';

  @override
  String falcPdfFooterGenerated(String date) {
    return 'تیار کردہ $date | CLIKS Personal Finance';
  }

  @override
  String falcPdfPageOf(int page, int total) {
    return 'صفحہ $page از $total';
  }

  @override
  String get falcPdfPeriodAllDates => 'مدت: تمام تاریخیں';

  @override
  String falcPdfScheduleRow(
    String emi,
    String interest,
    String principal,
    String balance,
  ) {
    return 'EMI: $emi؛ ادا شدہ اصل زر: $principal؛ ادا شدہ سود: $interest؛ بیلنس: $balance';
  }

  @override
  String get falcCsvCalculator => 'کیلکولیٹر';

  @override
  String get falcCsvSection => 'سیکشن';

  @override
  String get falcCsvInputs => 'ان پٹس';

  @override
  String get falcCsvResults => 'نتائج';

  @override
  String get falcCsvExplanation => 'وضاحت';

  @override
  String get falcCsvAssumptions => 'مفروضات';

  @override
  String get falcCalcEmiTitle => 'EMI کیلکولیٹر';

  @override
  String get falcCalcEmiDesc =>
      'ماہانہ قرض EMI، کل سود اور ادائیگی کے شیڈول کا حساب لگائیں۔';

  @override
  String get falcCalcHomeLoanTitle => 'ہوم لون کیلکولیٹر';

  @override
  String get falcCalcHomeLoanDesc =>
      'ہوم لون EMI، کل سود اور ادائیگی کی تفصیل کا حساب لگائیں۔';

  @override
  String get falcCalcVehicleLoanTitle => 'گاڑی کے قرض کا کیلکولیٹر';

  @override
  String get falcCalcVehicleLoanDesc =>
      'کار اور بائیک قرض کی ماہانہ EMI اور سود کا حساب لگائیں۔';

  @override
  String get falcCalcLoanInterestTitle => 'قرض سود کیلکولیٹر';

  @override
  String get falcCalcLoanInterestDesc =>
      'کل قرض کا سود اور مؤثر قرض کی لاگت کا حساب لگائیں۔';

  @override
  String get falcCalcLoanEligibilityTitle => 'قرض کی اہلیت کا کیلکولیٹر';

  @override
  String get falcCalcLoanEligibilityDesc =>
      'آمدنی اور موجودہ ذمہ داریوں کی بنیاد پر قرض کی اہلیت کا اندازہ لگائیں۔';

  @override
  String get falcCalcLoanPrepaymentTitle => 'قرض قبل از وقت ادائیگی کیلکولیٹر';

  @override
  String get falcCalcLoanPrepaymentDesc =>
      'اضافی ماہانہ ادائیگیوں کے ذریعے سود کی بچت کا حساب لگائیں۔';

  @override
  String get falcCalcLoanComparisonTitle => 'قرض موازنہ کیلکولیٹر';

  @override
  String get falcCalcLoanComparisonDesc =>
      'EMI اور کل سود پر دو قرضوں کی پیشکشوں کا ساتھ ساتھ موازنہ کریں۔';

  @override
  String get falcCalcLoanProcFeeTitle => 'قرض پروسیسنگ فیس کیلکولیٹر';

  @override
  String get falcCalcLoanProcFeeDesc =>
      'قرض کی فیس، ٹیکس، دیگر چارجز اور خالص ادائیگی کا اندازہ لگائیں۔';

  @override
  String get falcCalcDtiTitle => 'قرض بمقابلہ آمدنی کیلکولیٹر';

  @override
  String get falcCalcDtiDesc =>
      'قرض کی ادائیگی کے لیے استعمال ہونے والی ماہانہ آمدنی کا فیصد نکالیں۔';

  @override
  String get falcCalcCreditPayoffTitle => 'کریڈٹ کارڈ ادائیگی کیلکولیٹر';

  @override
  String get falcCalcCreditPayoffDesc =>
      'کریڈٹ کارڈ قرض کی ادائیگی کی مدت اور کل سود کا اندازہ لگائیں۔';

  @override
  String get falcCalcCreditMinTitle => 'کریڈٹ کارڈ کم از کم ادائیگی کیلکولیٹر';

  @override
  String get falcCalcCreditMinDesc =>
      'اپنی کم از کم ادائیگی کے فیصد اور حد کا استعمال کرتے ہوئے کارڈ ادائیگی کا اندازہ لگائیں۔';

  @override
  String get falcCalcCreditUtilTitle => 'کریڈٹ کارڈ استعمال کیلکولیٹر';

  @override
  String get falcCalcCreditUtilDesc =>
      'اپنے کریڈٹ کے استعمال اور باقی دستیاب حد کا حساب لگائیں۔';

  @override
  String get falcCalcSipTitle => 'SIP کیلکولیٹر';

  @override
  String get falcCalcSipDesc =>
      'ماہانہ SIP سرمایہ کاری کی متوقع مستقبل کی قدر کا حساب لگائیں۔';

  @override
  String get falcCalcLumpsumTitle => 'یکمشت سرمایہ کاری کیلکولیٹر';

  @override
  String get falcCalcLumpsumDesc =>
      'یکمشت سرمایہ کاری کی مستقبل کی قدر کا حساب لگائیں۔';

  @override
  String get falcCalcFdTitle => 'FD کیلکولیٹر';

  @override
  String get falcCalcFdDesc =>
      'فکسڈ ڈپازٹ کی میچورٹی رقم اور یقینی سود کا حساب لگائیں۔';

  @override
  String get falcCalcRdTitle => 'RD کیلکولیٹر';

  @override
  String get falcCalcRdDesc =>
      'ریکّرنگ ڈپازٹ کی میچورٹی رقم اور حاصل شدہ سود کا حساب لگائیں۔';

  @override
  String get falcCalcPpfTitle => 'PPF کیلکولیٹر';

  @override
  String get falcCalcPpfDesc =>
      'متوقع PPF میچورٹی اور ٹیکس فری منافع کا حساب لگائیں۔';

  @override
  String get falcCalcNpsTitle => 'NPS کیلکولیٹر';

  @override
  String get falcCalcNpsDesc =>
      'نیشنل پنشن سسٹم کارپس، یکمشت اور اینوئٹی کا اندازہ لگائیں۔';

  @override
  String get falcCalcEpfTitle => 'EPF کیلکولیٹر';

  @override
  String get falcCalcEpfDesc =>
      'متوقع ایمپلائیز پراویڈنٹ فنڈ ریٹائرمنٹ کارپس کا حساب لگائیں۔';

  @override
  String get falcCalcSimpleIntTitle => 'سادہ سود کیلکولیٹر';

  @override
  String get falcCalcSimpleIntDesc =>
      'سادہ سود اور کل میچورٹی قدر کا حساب لگائیں۔';

  @override
  String get falcCalcCompIntTitle => 'مرکب سود کیلکولیٹر';

  @override
  String get falcCalcCompIntDesc =>
      'مختلف مرکب وقفوں میں مرکب سود کا حساب لگائیں۔';

  @override
  String get falcCalcCagrTitle => 'CAGR کیلکولیٹر';

  @override
  String get falcCalcCagrDesc =>
      'سرمایہ کاری کی سالانہ مرکب شرح نمو کا حساب لگائیں۔';

  @override
  String get falcCalcRoiTitle => 'ROI کیلکولیٹر';

  @override
  String get falcCalcRoiDesc =>
      'سرمایہ کاری پر فیصد منافع اور خالص منافع کا حساب لگائیں۔';

  @override
  String get falcCalcSwpTitle => 'SWP کیلکولیٹر';

  @override
  String get falcCalcSwpDesc =>
      'منظم ماہانہ رقم نکلوانے اور باقی فنڈ کا حساب لگائیں۔';

  @override
  String get falcCalcChitTitle => 'چٹ فنڈ کیلکولیٹر';

  @override
  String get falcCalcChitDesc =>
      'اپنے مفروضات استعمال کرتے ہوئے چٹ فنڈ حصہ، منافع اور ادائیگی کا اندازہ لگائیں۔';

  @override
  String get falcCalcIncomeTaxTitle => 'انکم ٹیکس کیلکولیٹر';

  @override
  String get falcCalcIncomeTaxDesc =>
      'تصدیق شدہ مالی سال کے سلیبز کے مطابق سالانہ انکم ٹیکس کا اندازہ لگائیں۔';

  @override
  String get falcCalcTaxRegimeTitle => 'پرانا بمقابلہ نیا ٹیکس نظام کیلکولیٹر';

  @override
  String get falcCalcTaxRegimeDesc =>
      'دونوں نظاموں کے تحت انکم ٹیکس کی ذمہ داریوں کا موازنہ کریں۔';

  @override
  String get falcCalcGstTitle => 'GST کیلکولیٹر';

  @override
  String get falcCalcGstDesc =>
      'CGST/SGST تقسیم کے ساتھ GST سمیت اور GST کے بغیر رقم کا حساب لگائیں۔';

  @override
  String get falcCalcTdsTitle => 'TDS کیلکولیٹر';

  @override
  String get falcCalcTdsDesc =>
      'ماخذ پر ٹیکس کٹوتی اور خالص واجب الادا رقم کا اندازہ لگائیں۔';

  @override
  String get falcCalcHraTitle => 'HRA کیلکولیٹر';

  @override
  String get falcCalcHraDesc =>
      'اہل سیکشن 10(13A) HRA ٹیکس استثنیٰ کا حساب لگائیں۔';

  @override
  String get falcCalcSalaryTitle => 'تنخواہ کیلکولیٹر';

  @override
  String get falcCalcSalaryDesc =>
      'مجموعی CTC اور متوقع ماہانہ ٹیک ہوم تنخواہ کا حساب لگائیں۔';

  @override
  String get falcCalcSalaryHikeTitle => 'تنخواہ میں اضافہ کیلکولیٹر';

  @override
  String get falcCalcSalaryHikeDesc =>
      'تنخواہ میں اضافے کی رقم اور نظرثانی شدہ CTC کا حساب لگائیں۔';

  @override
  String get falcCalcGratuityTitle => 'گریجویٹی کیلکولیٹر';

  @override
  String get falcCalcGratuityDesc =>
      'پیمنٹ آف گریجویٹی ایکٹ کے تحت اہل گریجویٹی کا حساب لگائیں۔';

  @override
  String get falcCalcLeaveDedTitle => 'چھٹی کٹوتی کیلکولیٹر';

  @override
  String get falcCalcLeaveDedDesc =>
      'اپنی کمپنی کی پالیسی کے مطابق بلا تنخواہ چھٹی کی کٹوتی کا حساب لگائیں۔';

  @override
  String get falcCalcRetirementTitle =>
      'ریٹائرمنٹ اور مستقبل کی دولت کا منصوبہ ساز';

  @override
  String get falcCalcRetirementDesc =>
      'اپنی ریٹائرمنٹ بچت کا اندازہ لگائیں اور ضروری فنڈ کا حساب لگائیں۔';

  @override
  String get falcCalcHomeAffordTitle => 'گھر خریدنے کی استطاعت کیلکولیٹر';

  @override
  String get falcCalcHomeAffordDesc =>
      'آمدنی اور ڈاؤن پیمنٹ کی بنیاد پر استطاعت کے مطابق گھر کی قیمت کا اندازہ لگائیں۔';

  @override
  String get falcCalcNetWorthTitle => 'خالص مالیت کیلکولیٹر';

  @override
  String get falcCalcNetWorthDesc =>
      'کل اثاثوں میں سے کل واجبات منہا کر کے حساب لگائیں۔';

  @override
  String get falcCalcMonthlyBudgetTitle => 'ماہانہ بجٹ کیلکولیٹر';

  @override
  String get falcCalcMonthlyBudgetDesc =>
      'آمدنی کے مقابلے میں ضروریات، خواہشات اور بچت کی تقسیم کا تجزیہ کریں۔';

  @override
  String get falcCalcFinSimTitle => 'مالی سمولیٹر';

  @override
  String get falcCalcFinSimDesc =>
      'اپنے اگلے 30 دنوں کے کیش فلو کے مقابلے میں نقد خریداری اور EMI فنانسنگ کا موازنہ کریں۔';

  @override
  String get falcCalcPriceCompTitle => 'قیمت موازنہ کیلکولیٹر';

  @override
  String get falcCalcPriceCompDesc =>
      'بہتر قدر تلاش کرنے کے لیے دو پیکج سائز کی یونٹ قیمتوں کا موازنہ کریں۔';

  @override
  String get falcCalcElecCostTitle => 'بجلی لاگت کیلکولیٹر';

  @override
  String get falcCalcElecCostDesc =>
      'روزانہ اور ماہانہ آلات کی بجلی کی لاگت کا حساب لگائیں۔';

  @override
  String get falcCalcFuelCostTitle => 'ایندھن لاگت کیلکولیٹر';

  @override
  String get falcCalcFuelCostDesc =>
      'روزانہ، ماہانہ اور سالانہ سفر کے ایندھن کے اخراجات کا حساب لگائیں۔';

  @override
  String get falcCalcPercentageTitle => 'فیصد کیلکولیٹر';

  @override
  String get falcCalcPercentageDesc =>
      'فوری فیصد اور تناسب فیصد کا حساب لگائیں۔';

  @override
  String get falcCalcDiscountTitle => 'رعایت کیلکولیٹر';

  @override
  String get falcCalcDiscountDesc =>
      'فیصد رعایت کے بعد حتمی قیمت اور بچت کا حساب لگائیں۔';

  @override
  String get falcCalcGoldTitle => 'سونا خریداری کیلکولیٹر';

  @override
  String get falcCalcGoldDesc =>
      'سونے کی قیمت، میکنگ اور ویسٹیج چارجز، GST اور حتمی قیمت کا اندازہ لگائیں۔';

  @override
  String get falcCalcCurrencyTitle => 'کرنسی کنورٹر';

  @override
  String get falcCalcCurrencyDesc =>
      'صارف کی درج کردہ شرح مبادلہ استعمال کرتے ہوئے کرنسیوں کے درمیان رقم تبدیل کریں۔';

  @override
  String get falcOptMonths => 'مہینے';

  @override
  String get falcOptYears => 'سال';

  @override
  String get falcOptCash => 'نقد';

  @override
  String get falcOptPercentage => 'فیصد';

  @override
  String get falcOptFlatAmount => 'مقررہ رقم';

  @override
  String get falcOptDeductedFromLoan => 'قرض سے منہا کیا گیا';

  @override
  String get falcOptPaidSeparately => 'الگ سے ادا کیا گیا';

  @override
  String get falcOptYearly => 'سالانہ';

  @override
  String get falcOptHalfYearly => 'ششماہی';

  @override
  String get falcOptQuarterly => 'سہ ماہی';

  @override
  String get falcOptMonthly => 'ماہانہ';

  @override
  String get falcOptAddGst => 'GST شامل کریں (علاوہ)';

  @override
  String get falcOptRemoveGst => 'GST نکالیں (شامل)';

  @override
  String get falcOptMetroCity => 'میٹرو (دہلی/ممبئی/کولکتہ/چنئی)';

  @override
  String get falcOptNonMetroCity => 'نان میٹرو شہر';

  @override
  String get falcOptPctGoldValue => 'سونے کی قیمت کا فیصد';

  @override
  String get falcOptFixedAmount => 'مقررہ رقم';

  @override
  String get falcOptPctAofB => 'B کا A% کیا ہے؟';

  @override
  String get falcOptRatioPct => 'A، B کا کتنا % ہے؟';

  @override
  String get falcLblLoanAmount => 'قرض کی رقم';

  @override
  String get falcLblHomeLoanAmount => 'ہوم لون کی رقم';

  @override
  String get falcLblVehicleLoanAmount => 'گاڑی کے قرض کی رقم';

  @override
  String get falcLblLoanPrincipal => 'قرض کا اصل زر';

  @override
  String get falcLblPrincipalAmount => 'اصل رقم';

  @override
  String get falcLblMonthlyEmi => 'ماہانہ EMI';

  @override
  String get falcLblTotalInterest => 'کل سود';

  @override
  String get falcLblTotalRepayment => 'کل ادائیگی';

  @override
  String get falcLblTotalPayment => 'کل ادائیگی';

  @override
  String get falcLblTotalPayments => 'کل ادائیگیاں';

  @override
  String get falcLblLoanTenure => 'قرض کی مدت';

  @override
  String get falcLblTenureUnit => 'مدت کی اکائی';

  @override
  String get falcLblTenureYears => 'مدت (سال)';

  @override
  String get falcLblTenureMonths => 'مدت (مہینے)';

  @override
  String get falcLblDurationYears => 'دورانیہ (سال)';

  @override
  String get falcLblDurationMonths => 'دورانیہ (مہینے)';

  @override
  String get falcLblTimeYears => 'وقت (سال)';

  @override
  String get falcLblEffectiveCostPct => 'مؤثر لاگت %';

  @override
  String get falcLblEligibleLoanAmount => 'اہل قرض کی رقم';

  @override
  String get falcLblMaxAffordableEmi => 'زیادہ سے زیادہ قابل برداشت EMI';

  @override
  String get falcLblFoirRatioApplied => 'لاگو FOIR تناسب';

  @override
  String get falcLblGrossMonthlyIncome => 'مجموعی ماہانہ آمدنی';

  @override
  String get falcLblExistingMonthlyEmis => 'موجودہ ماہانہ EMIs';

  @override
  String get falcLblFoirLimitPct => 'FOIR حد (%)';

  @override
  String get falcLblInterestSaved => 'بچایا گیا سود';

  @override
  String get falcLblMonthsSaved => 'بچائے گئے مہینے';

  @override
  String get falcLblRegularMonthlyEmi => 'باقاعدہ ماہانہ EMI';

  @override
  String get falcLblNewInterest => 'نیا سود';

  @override
  String get falcLblOriginalLoanTenure => 'اصل قرض کی مدت';

  @override
  String get falcLblNewPayoffDuration => 'نئی ادائیگی کی مدت';

  @override
  String get falcLblExtraMonthlyPrepay => 'اضافی ماہانہ قبل از وقت ادائیگی';

  @override
  String get falcLblBetterOption => 'بہتر آپشن';

  @override
  String get falcLblLoanA => 'قرض A';

  @override
  String get falcLblLoanB => 'قرض B';

  @override
  String get falcLblBothEqual => 'دونوں برابر';

  @override
  String get falcLblLoanAEmi => 'قرض A EMI';

  @override
  String get falcLblLoanBEmi => 'قرض B EMI';

  @override
  String get falcLblLoanATotalInt => 'قرض A کل سود';

  @override
  String get falcLblLoanBTotalInt => 'قرض B کل سود';

  @override
  String get falcLblLoanATotalRepay => 'قرض A کل ادائیگی';

  @override
  String get falcLblLoanBTotalRepay => 'قرض B کل ادائیگی';

  @override
  String get falcLblLoanAPrincipal => 'قرض A اصل زر';

  @override
  String get falcLblLoanARate => 'قرض A شرح (%)';

  @override
  String get falcLblLoanATenure => 'قرض A مدت';

  @override
  String get falcLblLoanATenureUnit => 'قرض A مدت کی اکائی';

  @override
  String get falcLblLoanBPrincipal => 'قرض B اصل زر';

  @override
  String get falcLblLoanBRate => 'قرض B شرح (%)';

  @override
  String get falcLblLoanBTenure => 'قرض B مدت';

  @override
  String get falcLblLoanBTenureUnit => 'قرض B مدت کی اکائی';

  @override
  String get falcLblProcessingFee => 'پروسیسنگ فیس';

  @override
  String get falcLblProcessingFeeType => 'پروسیسنگ فیس کی قسم';

  @override
  String get falcLblTaxOnProcFee => 'پروسیسنگ فیس پر ٹیکس';

  @override
  String get falcLblTaxOnProcFeePct => 'پروسیسنگ فیس پر ٹیکس (%)';

  @override
  String get falcLblOtherCharges => 'دیگر چارجز';

  @override
  String get falcLblFeePaymentMethod => 'فیس ادائیگی کا طریقہ';

  @override
  String get falcLblTotalCharges => 'کل چارجز';

  @override
  String get falcLblNetLoanDisbursement => 'خالص قرض ادائیگی';

  @override
  String get falcLblDtiRatio => 'قرض بمقابلہ آمدنی تناسب';

  @override
  String get falcLblTotalMonthlyDebtPay => 'کل ماہانہ قرض کی ادائیگیاں';

  @override
  String get falcLblRemainingIncome => 'باقی آمدنی';

  @override
  String get falcLblMonthlyDebt => 'ماہانہ قرض';

  @override
  String get falcLblMonthlyIncome => 'ماہانہ آمدنی';

  @override
  String get falcLblRiskBand => 'خطرے کی سطح';

  @override
  String get falcLblLowRisk => 'کم خطرہ';

  @override
  String get falcLblModerateRisk => 'درمیانہ خطرہ';

  @override
  String get falcLblElevatedRisk => 'زیادہ خطرہ';

  @override
  String get falcLblHighRisk => 'انتہائی خطرہ';

  @override
  String get falcLblCardBalance => 'کارڈ بیلنس';

  @override
  String get falcLblOutstandingCardBal => 'بقایا کارڈ بیلنس';

  @override
  String get falcLblFixedMonthlyPay => 'مقررہ ماہانہ ادائیگی';

  @override
  String get falcLblMonthsToPayOff => 'ادائیگی کے مہینے';

  @override
  String get falcLblEstPayoffDuration => 'متوقع ادائیگی کی مدت';

  @override
  String get falcLblMinPayPct => 'کم از کم ادائیگی (%)';

  @override
  String get falcLblMinPayAmount => 'کم از کم ادائیگی کی رقم';

  @override
  String get falcLblCreditUtilization => 'کریڈٹ کا استعمال';

  @override
  String get falcLblAvailableLimit => 'دستیاب حد';

  @override
  String get falcLblUsedCredit => 'استعمال شدہ کریڈٹ';

  @override
  String get falcLblTotalCreditLimit => 'کل کریڈٹ حد';

  @override
  String get falcLblMonthlyInvestment => 'ماہانہ سرمایہ کاری';

  @override
  String get falcLblMonthlySipAmount => 'ماہانہ SIP رقم';

  @override
  String get falcLblExpectedReturnPa => 'متوقع منافع (% سالانہ)';

  @override
  String get falcLblExpectedReturnPct => 'متوقع منافع (%)';

  @override
  String get falcLblMaturityAmount => 'میچورٹی رقم';

  @override
  String get falcLblTotalInvested => 'کل سرمایہ کاری';

  @override
  String get falcLblTotalInvestedAmt => 'کل سرمایہ کاری کی رقم';

  @override
  String get falcLblEstimatedReturns => 'متوقع منافع';

  @override
  String get falcLblLumpsumAmount => 'یکمشت رقم';

  @override
  String get falcLblDepositAmount => 'ڈپازٹ کی رقم';

  @override
  String get falcLblCompoundingFreq => 'مرکب وقفہ';

  @override
  String get falcLblMaturityGuaranteed => 'میچورٹی رقم (یقینی)';

  @override
  String get falcLblInterestEarned => 'حاصل شدہ سود';

  @override
  String get falcLblMonthlyDeposit => 'ماہانہ ڈپازٹ';

  @override
  String get falcLblTotalDeposited => 'کل جمع شدہ';

  @override
  String get falcLblPrincipalDeposited => 'جمع شدہ اصل زر';

  @override
  String get falcLblAnnualDepositPpf => 'سالانہ ڈپازٹ (زیادہ سے زیادہ ₹1.5L)';

  @override
  String get falcLblTenureMin15 => 'مدت (کم از کم 15 سال)';

  @override
  String get falcLblPpfRate => 'PPF شرح سود (% سالانہ)';

  @override
  String get falcLblPpfMaturityValue => 'PPF میچورٹی قدر';

  @override
  String get falcLblTaxFreeInterest => 'ٹیکس فری سود';

  @override
  String get falcLblMonthlyNpsContrib => 'ماہانہ NPS حصہ';

  @override
  String get falcLblAnnuityAllocPct => 'اینوئٹی مختص (%)';

  @override
  String get falcLblEstNpsCorpus => 'متوقع NPS کارپس';

  @override
  String get falcLblLumpsumWithdrawal => 'یکمشت رقم نکلوانا';

  @override
  String get falcLblAnnuityCorpus => 'اینوئٹی کارپس';

  @override
  String get falcLblTotalContribution => 'کل حصہ';

  @override
  String get falcLblTotalContributions => 'کل حصے';

  @override
  String get falcLblMonthlyBasicDa => 'ماہانہ بنیادی تنخواہ + DA';

  @override
  String get falcLblEmployeeSharePct => 'ملازم کا حصہ (%)';

  @override
  String get falcLblEmployerEpfSharePct => 'آجر کا EPF حصہ (%)';

  @override
  String get falcLblEpfInterestRate => 'EPF شرح سود (%)';

  @override
  String get falcLblEstEpfCorpus => 'متوقع EPF کارپس';

  @override
  String get falcLblInitialValue => 'ابتدائی قدر';

  @override
  String get falcLblFinalValue => 'حتمی قدر';

  @override
  String get falcLblAmountInvested => 'سرمایہ کاری کی گئی رقم';

  @override
  String get falcLblAmountReturned => 'واپس ملی رقم';

  @override
  String get falcLblNetGainLoss => 'خالص منافع / نقصان';

  @override
  String get falcLblInitialCorpus => 'ابتدائی فنڈ';

  @override
  String get falcLblMonthlyWithdrawal => 'ماہانہ نکلوانا';

  @override
  String get falcLblTotalWithdrawn => 'کل نکلوائی گئی رقم';

  @override
  String get falcLblChitValue => 'چٹ کی قدر';

  @override
  String get falcLblAuctionDiscountPct => 'نیلامی رعایت (%)';

  @override
  String get falcLblForemanCommPct => 'فورمین کمیشن (%)';

  @override
  String get falcLblEstNetPayout => 'متوقع خالص ادائیگی';

  @override
  String get falcLblAuctionDiscountAmt => 'نیلامی رعایت کی رقم';

  @override
  String get falcLblForemanCommSep => 'فورمین کمیشن (الگ دکھایا گیا)';

  @override
  String get falcLblEstDividend => 'متوقع منافع';

  @override
  String get falcLblEstMonthlyDivMember => 'فی رکن متوقع ماہانہ منافع';

  @override
  String get falcLblEstNetBenefit => 'متوقع خالص فائدہ';

  @override
  String get falcLblGrossAnnualSalary => 'مجموعی سالانہ تنخواہ';

  @override
  String get falcLblEligibleViaDed => 'اہل VI-A کٹوتیاں (پرانا)';

  @override
  String get falcLblTotalTaxLiability => 'کل ٹیکس ذمہ داری';

  @override
  String get falcLblStandardDeduction => 'اسٹینڈرڈ کٹوتی';

  @override
  String get falcLblSlabTaxBefore87A => 'سلیب ٹیکس (87A چھوٹ سے پہلے)';

  @override
  String get falcLblSection87ARebate => 'سیکشن 87A چھوٹ';

  @override
  String get falcLblHealthEdCess => 'صحت اور تعلیم سیس (4%)';

  @override
  String get falcLblEffectiveTaxRate => 'مؤثر ٹیکس کی شرح';

  @override
  String get falcLblRecommendedRegime => 'تجویز کردہ نظام';

  @override
  String get falcLblTaxSaved => 'بچایا گیا ٹیکس';

  @override
  String get falcLblNewRegimeTax => 'نئے نظام کا ٹیکس';

  @override
  String get falcLblOldRegimeTax => 'پرانے نظام کا ٹیکس';

  @override
  String get falcLblEligibleDed80C => 'اہل کٹوتیاں (80C/80D/وغیرہ)';

  @override
  String get falcLblGstSlabPct => 'GST سلیب (%)';

  @override
  String get falcLblCalcMode => 'حساب کا طریقہ';

  @override
  String get falcLblBaseAmtExclGst => 'بنیادی رقم (بغیر GST)';

  @override
  String get falcLblTotalGst => 'کل GST';

  @override
  String get falcLblTotalAmtInclGst => 'کل رقم (بشمول GST)';

  @override
  String get falcLblCgstSgstEach => 'CGST / SGST (ہر ایک)';

  @override
  String get falcLblGrossPayment => 'مجموعی ادائیگی';

  @override
  String get falcLblApplicableTdsPct => 'لاگو TDS (%)';

  @override
  String get falcLblTdsAmount => 'TDS رقم';

  @override
  String get falcLblNetPayment => 'خالص ادائیگی';

  @override
  String get falcLblAnnualBasicDa => 'سالانہ بنیادی تنخواہ + DA';

  @override
  String get falcLblAnnualHraReceived => 'موصول شدہ سالانہ HRA';

  @override
  String get falcLblAnnualRentPaid => 'ادا شدہ سالانہ کرایہ';

  @override
  String get falcLblCityTier => 'شہر کا درجہ';

  @override
  String get falcLblExemptHra => 'مستثنیٰ HRA (سیکشن 10(13A))';

  @override
  String get falcLblTaxableHra => 'قابل ٹیکس HRA';

  @override
  String get falcLblRentMinus10Basic => 'ادا شدہ کرایہ - 10% بنیادی';

  @override
  String get falcLbl50OfBasic => 'بنیادی تنخواہ کا 50%';

  @override
  String get falcLbl40OfBasic => 'بنیادی تنخواہ کا 40%';

  @override
  String get falcLblAnnualCtc => 'سالانہ CTC';

  @override
  String get falcLblAnnualEmpEpf => 'سالانہ ملازم EPF';

  @override
  String get falcLblAnnualProfTax => 'سالانہ پروفیشنل ٹیکس';

  @override
  String get falcLblEstMonthlyTakeHome => 'متوقع ماہانہ ٹیک ہوم';

  @override
  String get falcLblAnnualTakeHome => 'سالانہ ٹیک ہوم';

  @override
  String get falcLblEstAnnualTaxNew => 'متوقع سالانہ ٹیکس (نیا)';

  @override
  String get falcLblAnnualEpfPlusPt => 'سالانہ EPF + پروفیشنل ٹیکس';

  @override
  String get falcLblCurrentMonthlySalary => 'موجودہ ماہانہ تنخواہ';

  @override
  String get falcLblHikePct => 'اضافے کا فیصد (%)';

  @override
  String get falcLblRevisedSalary => 'نظرثانی شدہ تنخواہ';

  @override
  String get falcLblIncrementAmount => 'اضافے کی رقم';

  @override
  String get falcLblAnnualRevisedCtc => 'سالانہ نظرثانی شدہ CTC';

  @override
  String get falcLblLastBasicDa => 'آخری ماہانہ بنیادی تنخواہ + DA';

  @override
  String get falcLblCompletedYears => 'مکمل سروس کے سال';

  @override
  String get falcLblEstGratuity => 'متوقع گریجویٹی';

  @override
  String get falcLblEligibilityStatus => 'اہلیت کی حیثیت';

  @override
  String get falcLblEligible5Plus => 'اہل (5+ سال)';

  @override
  String get falcLblNotEligible5 => 'نااہل (< 5 سال)';

  @override
  String get falcLblMonthlyGrossSalary => 'ماہانہ مجموعی تنخواہ';

  @override
  String get falcLblPolicyWorkingDays => 'پالیسی کام کے دن / مہینہ';

  @override
  String get falcLblUnpaidLeaveDays => 'بلا تنخواہ چھٹی کے دن';

  @override
  String get falcLblLeaveDeduction => 'چھٹی کی کٹوتی';

  @override
  String get falcLblNetSalaryPayable => 'واجب الادا خالص تنخواہ';

  @override
  String get falcLblPerDayRate => 'یومیہ شرح';

  @override
  String get falcLblCurrentAge => 'موجودہ عمر';

  @override
  String get falcLblRetirementAge => 'ریٹائرمنٹ کی عمر';

  @override
  String get falcLblExistingRetSavings => 'موجودہ ریٹائرمنٹ بچت';

  @override
  String get falcLblExpRetDurYears => 'متوقع ریٹائرمنٹ مدت (سال)';

  @override
  String get falcLblExpAnnualInvRet => 'متوقع سالانہ سرمایہ کاری منافع (%)';

  @override
  String get falcLblExpAnnualInflation => 'متوقع سالانہ مہنگائی کی شرح (%)';

  @override
  String get falcLblCurrMonthlyLiving => 'موجودہ ماہانہ رہائشی اخراجات';

  @override
  String get falcLblExpPostRetReturn => 'ریٹائرمنٹ کے بعد متوقع منافع (%)';

  @override
  String get falcLblYearsUntilRet => 'ریٹائرمنٹ تک کے سال';

  @override
  String get falcLblEstRetCorpus => 'متوقع ریٹائرمنٹ فنڈ';

  @override
  String get falcLblReqRetCorpus => 'مطلوبہ ریٹائرمنٹ فنڈ';

  @override
  String get falcLblEstInvReturns => 'متوقع سرمایہ کاری منافع';

  @override
  String get falcLblInflAdjRetExp =>
      'مہنگائی کے مطابق ماہانہ ریٹائرمنٹ اخراجات';

  @override
  String get falcLblRetSurplusShortfall => 'ریٹائرمنٹ فنڈنگ سرپلس یا کمی';

  @override
  String get falcLblReqMonthlyInv => 'مطلوبہ ماہانہ سرمایہ کاری';

  @override
  String get falcLblAvailDownPay => 'دستیاب ڈاؤن پیمنٹ';

  @override
  String get falcLblHomeLoanRate => 'ہوم لون کی شرح (%)';

  @override
  String get falcLblAffordableHomePrice => 'استطاعت کے مطابق گھر کی قیمت';

  @override
  String get falcLblMaxHomeLoan => 'زیادہ سے زیادہ ہوم لون';

  @override
  String get falcLblMaxMonthlyEmi45 => 'زیادہ سے زیادہ ماہانہ EMI (45%)';

  @override
  String get falcLblCashBankBal => 'نقد اور بینک بیلنس';

  @override
  String get falcLblSavingsInvestments => 'بچت اور سرمایہ کاری';

  @override
  String get falcLblPropertyAssets => 'جائیداد اور اثاثے';

  @override
  String get falcLblOutstandingLoans => 'بقایا قرضے';

  @override
  String get falcLblOtherLiabilities => 'دیگر واجبات';

  @override
  String get falcLblTotalAssets => 'کل اثاثے';

  @override
  String get falcLblTotalLiabilities => 'کل واجبات';

  @override
  String get falcLblUnallocatedBal => 'غیر مختص / بیلنس';

  @override
  String get falcLblTotalAllocated => 'کل مختص';

  @override
  String get falcLblSavingsRate => 'بچت کی شرح';

  @override
  String get falcLblPurchaseName => 'خریداری کا نام';

  @override
  String get falcLblPurchaseAmount => 'خریداری کی رقم';

  @override
  String get falcLblAvailLiquidBal => 'دستیاب لیکویڈ بیلنس';

  @override
  String get falcLblExpConfIncome30 => 'متوقع یقینی آمدنی — اگلے 30 دن';

  @override
  String get falcLblUpcomingBills30 => 'آنے والے بلز — اگلے 30 دن';

  @override
  String get falcLblExistingEmis30 => 'موجودہ EMIs — اگلے 30 دن';

  @override
  String get falcLblPlannedSavings30 => 'منصوبہ بند بچت — اگلے 30 دن';

  @override
  String get falcLblEmergencyReserve => 'ہنگامی ریزرو';

  @override
  String get falcLblEmiDownPayment => 'EMI ڈاؤن پیمنٹ';

  @override
  String get falcLblEmiAnnualRate => 'EMI سالانہ شرح (%)';

  @override
  String get falcLblEmiTenureMonths => 'EMI مدت (مہینے)';

  @override
  String get falcLblAvailBalBefore => 'خریداری سے پہلے دستیاب بیلنس';

  @override
  String get falcLblImmPurchasePay => 'فوری خریداری ادائیگی';

  @override
  String get falcLblTotalLoanInterest => 'کل قرض کا سود';

  @override
  String get falcLblTotalPurchaseCost => 'کل خریداری لاگت';

  @override
  String get falcLblSavingsImpact => 'بچت پر اثر';

  @override
  String get falcLblReserveImpact => 'ہنگامی ریزرو پر اثر';

  @override
  String get falcLblRemainingAvailCash => 'باقی دستیاب نقدی';

  @override
  String get falcLblBetterValue => 'بہتر قدر';

  @override
  String get falcLblOptionA => 'آپشن A';

  @override
  String get falcLblOptionB => 'آپشن B';

  @override
  String get falcLblEqualValue => 'مساوی قدر';

  @override
  String get falcLblNotCalculated => 'حساب نہیں لگایا گیا';

  @override
  String get falcLblOptionAPrice => 'آپشن A قیمت';

  @override
  String get falcLblOptionAQty => 'آپشن A مقدار / وزن';

  @override
  String get falcLblOptionBPrice => 'آپشن B قیمت';

  @override
  String get falcLblOptionBQty => 'آپشن B مقدار / وزن';

  @override
  String get falcLblOptionAUnitPrice => 'آپشن A یونٹ قیمت';

  @override
  String get falcLblOptionBUnitPrice => 'آپشن B یونٹ قیمت';

  @override
  String get falcLblApplianceWatts => 'آلے کی طاقت (واٹ)';

  @override
  String get falcLblUsageHoursDay => 'استعمال کے گھنٹے / دن';

  @override
  String get falcLblElecTariffKwh => 'بجلی کا نرخ / kWh';

  @override
  String get falcLblMonthlyElecCost => 'ماہانہ بجلی کی لاگت';

  @override
  String get falcLblDailyUnitsKwh => 'روزانہ یونٹس (kWh)';

  @override
  String get falcLblDailyCost => 'روزانہ لاگت';

  @override
  String get falcLblAnnualCost => 'سالانہ لاگت';

  @override
  String get falcLblDailyTravelKm => 'روزانہ سفر کا فاصلہ (کلومیٹر)';

  @override
  String get falcLblFuelEfficiency => 'ایندھن کی کارکردگی (کلومیٹر/لیٹر)';

  @override
  String get falcLblPricePerLitre => 'فی لیٹر قیمت';

  @override
  String get falcLblCommutingDays => 'فی مہینہ سفر کے دن';

  @override
  String get falcLblMonthlyFuelCost => 'ماہانہ ایندھن لاگت';

  @override
  String get falcLblDailyFuelCost => 'روزانہ ایندھن لاگت';

  @override
  String get falcLblAnnualFuelCost => 'سالانہ ایندھن لاگت';

  @override
  String get falcLblMonthlyFuelCons => 'ماہانہ ایندھن کی کھپت';

  @override
  String get falcLblValuePercentage => 'قدر / فیصد';

  @override
  String get falcLblBaseTotalValue => 'بنیادی / کل قدر';

  @override
  String get falcLblOriginalPrice => 'اصل قیمت';

  @override
  String get falcLblDiscountPct => 'رعایت (%)';

  @override
  String get falcLblFinalPrice => 'حتمی قیمت';

  @override
  String get falcLblYouSave => 'آپ کی بچت';

  @override
  String get falcLblGoldWeightGrams => 'سونے کا وزن (گرام)';

  @override
  String get falcLblGoldPriceGram => 'فی گرام سونے کی قیمت';

  @override
  String get falcLblMakingChargesType => 'میکنگ چارجز کی قسم';

  @override
  String get falcLblMakingCharges => 'میکنگ چارجز';

  @override
  String get falcLblWastagePct => 'ویسٹیج (%)';

  @override
  String get falcLblGoldValue => 'سونے کی قدر';

  @override
  String get falcLblWastageAmount => 'ویسٹیج رقم';

  @override
  String get falcLblFinalPurchasePrice => 'حتمی خریداری کی قیمت';

  @override
  String get falcLblFromCurrency => 'کس کرنسی سے';

  @override
  String get falcLblToCurrency => 'کس کرنسی میں';

  @override
  String get falcLblExchangeRate => 'شرح مبادلہ';

  @override
  String falcLblConvertedCur(String cur) {
    return 'تبدیل شدہ ($cur)';
  }

  @override
  String falcLblManualExRate(String cur) {
    return 'دستی شرح مبادلہ (1 $cur)';
  }

  @override
  String get falcExpReducingEmi => 'کم ہوتے بیلنس پر ماہانہ مرکب EMI فارمولا۔';

  @override
  String get falcExpStdLoanInterest =>
      'معیاری ماہانہ کم ہوتے بیلنس قرض سود کا حساب۔';

  @override
  String get falcExpPrepayment =>
      'بغیر کسی جرمانے کے مسلسل اضافی ماہانہ اصل زر کی ادائیگی فرض کرتا ہے۔';

  @override
  String get falcExpLoanComp =>
      'دو کم ہوتے بیلنس قرضوں کی پیشکشوں میں کل ادائیگی کا موازنہ کرتا ہے۔';

  @override
  String get falcExpEmiAssump =>
      'متوقع کم ہوتے بیلنس EMI۔ اصل چارجز اور شرح کی تبدیلیاں مختلف ہو سکتی ہیں۔';

  @override
  String get falcExpMarketMonthly =>
      'مارکیٹ سے منسلک منافع متوقع ہیں، یقینی نہیں؛ ماہانہ مرکب۔';

  @override
  String get falcExpMarketAnnual =>
      'سالانہ مرکب فرض کرتے ہوئے مارکیٹ سے منسلک منافع کا تخمینہ لگایا گیا ہے۔';

  @override
  String get falcExpFdReturns => 'ٹیکس سے پہلے متوقع فکسڈ ڈپازٹ منافع۔';

  @override
  String get falcExpRdModel => 'بھارتی بینک RD معیاری سہ ماہی مرکب ماڈل۔';

  @override
  String get falcExpPpfLaw =>
      'زیادہ سے زیادہ ₹1,50,000/سال PPF حد لاگو؛ بھارتی قانون کے تحت EEE ٹیکس سے مستثنیٰ۔';

  @override
  String get falcExpNpsRule =>
      'مارکیٹ سے منسلک NPS تخمینہ؛ 60 سال کی عمر میں کم از کم 40% اینوئٹی مختص۔';

  @override
  String get falcExpEpfNote => 'مثالی EPF تخمینہ، سرکاری EPFO بیان نہیں۔';

  @override
  String get falcExpBudget =>
      'ماہانہ آمدنی کے مقابلے میں مختص ضروریات، خواہشات اور بچت کا موازنہ کرتا ہے۔';

  @override
  String get falcExpPriceComp =>
      'دو آپشنز میں فی یونٹ (گرام، ملی لیٹر، عدد وغیرہ) لاگت کا موازنہ کرتا ہے۔';

  @override
  String get falcExpElec => 'ماہانہ 30 دنوں میں 1 kWh = 1,000 واٹ گھنٹے۔';

  @override
  String get falcExpFuel =>
      'مستحکم ایندھن کی قیمت، سفر کا فاصلہ اور گاڑی کی کارکردگی فرض کرتا ہے۔';

  @override
  String get falcExpPct => 'معیاری دو طرفہ فیصد حساب کتاب۔';

  @override
  String get falcExpGold =>
      'میکنگ چارجز منتخب کردہ مقررہ یا فیصد طریقے سے حساب کیے جاتے ہیں۔ ویسٹیج سونے کی قدر کا فیصد ہے؛ کل رقم پر GST لاگو ہوتا ہے۔';

  @override
  String get falcExpCurrency =>
      'دستی شرح مبادلہ موڈ (کوئی لائیو FX فیڈ منسلک نہیں؛ شرح صارف کی دی گئی ہے)۔';

  @override
  String get falcExpSimNote =>
      'صرف سمولیشن — کوئی حقیقی لین دین نہیں۔ EMI صورتحال 30 دنوں میں ایک قسط فرض کرتی ہے۔';

  @override
  String get falcExpRetirementNote =>
      'متوقع منافع کی ضمانت نہیں ہے۔ سرمایہ کاری مہینے کے آخر میں کی جاتی ہے۔ ٹیکس اور فیس شامل نہیں ہیں۔';

  @override
  String falcExpTaxCompare(String fy) {
    return 'تصدیق شدہ بھارتی ٹیکس سلیبز کے مطابق $fy کا موازنہ۔';
  }

  @override
  String falcExpTaxSlabs(String fy) {
    return '$fy کے لیے تصدیق شدہ بھارتی انکم ٹیکس سلیبز کے مطابق حساب لگایا گیا۔';
  }

  @override
  String falcExpSalaryTax(String fy) {
    return 'نئے ٹیکس نظام ($fy) کے تحت ملازم EPF اور پروفیشنل ٹیکس منہا کر کے اندازہ لگایا گیا۔';
  }

  @override
  String falcExpDiscountPct(String pct) {
    return 'اصل MRP پر $pct% رعایت لاگو ہوتی ہے۔';
  }

  @override
  String falcExpGstMode(String rate, String mode) {
    return 'طریقہ: $rate% GST پر $mode۔';
  }

  @override
  String falcExpLeavePolicy(String days) {
    return 'کمپنی کی پالیسی (ماہانہ $days دن) کے مطابق حساب لگایا گیا۔';
  }

  @override
  String falcExpCompoundN(String n) {
    return 'A = P × (1 + r/n)^(n×t)، سال میں n = $n مرکب ادوار۔';
  }

  @override
  String falcExpFoirPct(String pct) {
    return 'موجودہ EMIs کے بعد $pct% FOIR تناسب فرض کرتا ہے۔';
  }

  @override
  String get falcExpHomeAffordFoir =>
      'مجموعی ماہانہ آمدنی کا 45% تک ہوم لون EMI کے لیے مختص کرتا ہے۔';

  @override
  String get falcExpHraRule =>
      'پرانے ٹیکس نظام کے تحت 3 قانونی شرائط میں سے کم از کم پر HRA استثنیٰ لاگو ہوتا ہے۔';

  @override
  String get falcExpGratuityFormula =>
      'گریجویٹی ایکٹ فارمولا: (آخری بنیادی + DA) × (15/26) × مکمل سال (5+ سال درکار)۔';

  @override
  String get falcExpTdsNote =>
      'مناسب ٹیکس کی شرح درج کریں؛ سیکشن کی حدود اور PAN قواعد خودکار طور پر چیک نہیں کیے جاتے۔';

  @override
  String get falcExpCcMinPay =>
      'ادائیگی اسٹیٹمنٹ بیلنس کے فیصد یا مقررہ کم از کم رقم میں سے زیادہ ہے۔ نئی خریداری شامل نہیں ہے۔';

  @override
  String get falcExpSwpNote =>
      'مارکیٹ سے منسلک منافع کا مفروضہ؛ مہینے کے آخر میں رقم نکلوائی جاتی ہے۔';

  @override
  String get falcExpChitNote =>
      'سادہ اندازہ: درج کردہ ماہانہ منافع کو پوری مدت سے ضرب دے کر نیلامی رعایت کے بعد چٹ ادائیگی میں شامل کیا جاتا ہے۔ فورمین کمیشن الگ دکھایا گیا ہے۔';

  @override
  String get falcExpCagrFormula => 'CAGR = (حتمی / ابتدائی)^(1 / سال) - 1۔';

  @override
  String get falcExpRoiFormula =>
      'ROI = ((حتمی قدر - ابتدائی سرمایہ کاری) / ابتدائی سرمایہ کاری) × 100۔';

  @override
  String get falcExpNetWorthFormula => 'خالص مالیت = کل اثاثے - کل واجبات۔';

  @override
  String get falcExpDtiFormula =>
      'DTI = (کل ماہانہ قرض کی ذمہ داریاں / مجموعی ماہانہ آمدنی) × 100۔';

  @override
  String get tradingDocsHeroTitle => 'سوشل ٹریڈنگ اور ویلتھ اکیڈمی';

  @override
  String get tradingDocsHeroMainValue => '4 ماسٹری اکیڈمیاں';

  @override
  String get tradingDocsHeroSubtitle =>
      'اسٹاک ٹریڈنگ، خودکار سرمایہ کاری، میوچل فنڈز، یا محفوظ ساورن گولڈ بانڈز میں مہارت حاصل کریں';

  @override
  String get tradingDocsBadgeCampus => 'انٹیگریٹڈ ویلتھ کیمپس';

  @override
  String get tradingDocsChipModulesLabel => 'کورس ماڈیولز';

  @override
  String get tradingDocsChipModulesValue => '25 اسباق';

  @override
  String get tradingDocsChipSandboxLabel => 'ٹریڈنگ سینڈ باکس';

  @override
  String get tradingDocsChipSandboxValue => 'ریئل ٹائم پیپر';

  @override
  String get tradingDocsChipCertLabel => 'سرٹیفیکیشن';

  @override
  String get tradingDocsChipCertValue => 'SEBI کے مطابق';

  @override
  String get tradingDocsBannerTitle => 'سوشل ٹریڈنگ اور فنانس اکیڈمیاں';

  @override
  String get tradingDocsBannerSubtitle =>
      'آج ہی اپنا مالیاتی تعلیمی سفر شروع کریں۔ آسان، مرحلہ وار اسباق کے ساتھ اسٹاک ٹریڈنگ، خودکار سرمایہ کاری، میوچل فنڈز، یا محفوظ گولڈ بانڈز میں مہارت حاصل کرنے کے لیے نیچے کوئی کورس منتخب کریں۔';

  @override
  String get tradingDocsCourse1Title => 'انٹرپرائز ٹریڈنگ اکیڈمی';

  @override
  String get tradingDocsCourse1Badge => 'اسٹاک ٹریڈنگ';

  @override
  String get tradingDocsCourse1Desc =>
      'اسٹاک چارٹس پڑھنے، کمپنی کے مالیاتی اعداد و شمار کا تجزیہ کرنے، اور آسان ٹریڈنگ حکمت عملیاں سیکھنے کا 25 اسباق پر مشتمل مکمل کورس۔';

  @override
  String get tradingDocsCourse2Title => 'SIP ویلتھ بلڈر';

  @override
  String get tradingDocsCourse2Badge => 'SIP اور کمپاؤنڈنگ';

  @override
  String get tradingDocsCourse2Desc =>
      'جانیں کہ منظم منصوبے کیسے ترتیب دیے جائیں، ماہانہ بچت میں خودکار طور پر کیسے اضافہ کیا جائے، اور اپنے اہداف تک پہنچنے کے لیے کمپاؤنڈنگ کا استعمال کیسے کیا جائے۔';

  @override
  String get tradingDocsCourse3Title => 'میوچل فنڈز ماسٹر کلاس';

  @override
  String get tradingDocsCourse3Badge => 'میوچل فنڈز';

  @override
  String get tradingDocsCourse3Desc =>
      'بہترین کارکردگی دکھانے والے فنڈز منتخب کرنے، انڈیکس فنڈز کو سمجھنے، اور سرمایہ کاری کی فیس کم کرنے پر ایک آسان ماسٹر کلاس۔';

  @override
  String get tradingDocsCourse4Title => 'متبادل اثاثے اور قرض';

  @override
  String get tradingDocsCourse4Badge => 'سونا اور محفوظ بانڈز';

  @override
  String get tradingDocsCourse4Desc =>
      'محفوظ سرکاری اسکیموں، گولڈ بانڈز، اور کرایہ کی رئیل اسٹیٹ سے مستحکم منافع کمانے کے لیے ایک پیشہ ورانہ گائیڈ۔';

  @override
  String get tradingDocsCourse5Title => 'کرپٹو اور Web3 کی بنیادی باتیں';

  @override
  String get tradingDocsCourse5Badge => 'کرپٹو اور WEB3';

  @override
  String get tradingDocsCourse5Desc =>
      'اسمارٹ کنٹریکٹس، غیر مرکزی ایکسچینجز، اور بھارتی کرپٹو ٹیکس قوانین کی وضاحت کرنے والا 25 اسباق کا عملی کورس۔';

  @override
  String get tradingDocsCourse6Title => 'بٹ کوائن ماسٹر کلاس';

  @override
  String get tradingDocsCourse6Badge => 'بٹ کوائن ہارڈ منی';

  @override
  String get tradingDocsCourse6Desc =>
      'بٹ کوائن مائننگ، 21M ہارڈ کیپ، اور کولڈ اسٹوریج والٹس کی تفصیل پر مشتمل 25 اسباق کا پیشہ ورانہ نصاب۔';

  @override
  String get tradingDocsLaunchTrack => 'لرننگ ٹریک شروع کریں';

  @override
  String get partnerLaunchTitle => 'پارٹنر لانچ ڈیسک (PLD)';

  @override
  String get partnerLaunchComingSoon => 'جلد آرہا ہے';

  @override
  String get partnerLaunchStayTuned => 'جڑے رہیں! کچھ دلچسپ آنے والا ہے۔';

  @override
  String get partnerLaunchRocketSemantic => 'بادلوں سے اڑتا ہوا سبز راکٹ';

  @override
  String get falcLblAnnualInterestRate => 'سالانہ شرح سود (%)';

  @override
  String get falcLblAnnualRate => 'سالانہ شرح (%)';

  @override
  String get falcLblInterestRatePaPct => 'شرح سود (% سالانہ)';

  @override
  String get falcLblInterestRate => 'شرح سود';

  @override
  String get falcLblCagrPct => 'CAGR %';

  @override
  String get falcLblRoiPct => 'ROI %';

  @override
  String get falcLblCompoundInterest => 'مرکب سود';

  @override
  String get falcLblSimpleInterest => 'سادہ سود';

  @override
  String get falcLblEstMarketReturns => 'تخمینی مارکیٹ منافع';

  @override
  String get falcLblEstMaturityValue => 'تخمینی میچورٹی قدر';

  @override
  String get falcLblEstMonthlyPayment => 'تخمینی ماہانہ ادائیگی';

  @override
  String get falcLblExistingEmis => 'موجودہ اقساط';

  @override
  String get falcLblFinancialYear => 'مالی سال';

  @override
  String get falcLblGrossAnnualIncome => 'مجموعی سالانہ آمدنی';

  @override
  String get falcLblGstPct => 'جی ایس ٹی (%)';

  @override
  String get falcLblGstExclusive => 'جی ایس ٹی کے بغیر';

  @override
  String get falcLblGstInclusive => 'جی ایس ٹی سمیت';

  @override
  String get falcLblInvestedAmount => 'سرمایہ کاری کی رقم';

  @override
  String get falcLblMonthlyContribution => 'ماہانہ شراکت';

  @override
  String get falcLblMonthlyNetIncome => 'ماہانہ خالص آمدنی';

  @override
  String get falcLblNetWorth => 'خالص مالیت';

  @override
  String get falcLblNewRegime => 'نیا نظام';

  @override
  String get falcLblOldRegime => 'پرانا نظام';

  @override
  String get falcLblOutstandingBalance => 'واجب الادا بیلنس';

  @override
  String get falcLblPaymentMethod => 'ادائیگی کا طریقہ';

  @override
  String get falcLblProjBalAfter30 => '30 دن بعد متوقع بیلنس';

  @override
  String get falcLblRemainingBalance => 'باقی بیلنس';

  @override
  String get falcLblTaxAmount => 'ٹیکس کی رقم';

  @override
  String get falcLblTaxRegime => 'ٹیکس نظام';

  @override
  String get falcLblTaxableIncome => 'قابل ٹیکس آمدنی';

  @override
  String get falcLblTotalAmount => 'کل رقم';

  @override
  String get falcLblTotalGrowth => 'کل نمو';

  @override
  String get falcLblTotalInterestEarned => 'کمایا گیا کل سود';

  @override
  String get falcLblTotalSavings => 'کل بچت';

  @override
  String get falcLblYearsToRetirement => 'ریٹائرمنٹ میں سال';

  @override
  String get falcOptDeductedFromLoanAmt => 'قرض کی رقم سے منہا';

  @override
  String get falcOptChargesPaidSep => 'چارجز الگ سے ادا کیے گئے';

  @override
  String get falcExpAnnualDedExceedCtc =>
      'سالانہ کٹوتیاں سالانہ سی ٹی سی سے زیادہ ہیں۔';

  @override
  String get falcExpChargesExceedLoan => 'چارجز قرض کی رقم سے زیادہ ہیں۔';

  @override
  String get falcExpDiscountsExceedOrig =>
      'رعایت اصل قیمت سے زیادہ نہیں ہو سکتی۔';

  @override
  String get falcExpMinPayNoCover =>
      'کم از کم ادائیگی سود کو پورا نہیں کرتی؛ بیلنس کم نہیں ہوگا۔';

  @override
  String get falcExpMonthlyPayExceedInt =>
      'ماہانہ ادائیگی پہلے مہینے کے سود سے زیادہ ہونی چاہیے۔';

  @override
  String get falcExpRetireGtCurrent =>
      'ریٹائرمنٹ کی عمر موجودہ عمر سے زیادہ ہونی چاہیے۔';

  @override
  String get falcExpClearWithin100Yrs =>
      'یہ ادائیگی 100 سال میں بیلنس ختم نہیں کرے گی۔';

  @override
  String get falcExpUnpaidExceedWorking =>
      'بغیر تنخواہ چھٹیاں ماہانہ کام کے دنوں سے زیادہ نہیں ہو سکتیں۔';

  @override
  String get falcExpEpfConstBasic =>
      'مستقل بنیادی تنخواہ اور ای پی ایف او کی سالانہ شرح سود فرض کی گئی ہے۔';

  @override
  String get falcExpConstAprNoFees =>
      'مستقل APR، کوئی نئی خریداری یا لیٹ فیس نہیں۔';

  @override
  String get falcExpDirectHike =>
      'موجودہ ماہانہ/سالانہ تنخواہ پر براہ راست فیصد اضافہ۔';

  @override
  String get falcExpEstActualDiffer =>
      'تخمینی نتیجہ؛ اصل شرائط اور راؤنڈنگ مختلف ہو سکتی ہیں۔';

  @override
  String get falcExpGrowthVary =>
      'مثالی نمو کا تخمینہ۔ اصل منافع مختلف ہو سکتا ہے۔';

  @override
  String get falcExpNpsVerify =>
      'مثالی NPS حساب کتاب۔ لاگو NPS قواعد کی تصدیق کریں۔';

  @override
  String get falcExpProcFeeTax =>
      'ٹیکس صرف پروسیسنگ فیس پر لاگو ہوتا ہے۔ دیگر چارجز درج کردہ کے مطابق شامل کیے جاتے ہیں؛ قرض دہندہ کے لحاظ سے ٹیکس کا طریقہ مختلف ہو سکتا ہے۔';

  @override
  String get falcExpUtilExceed100 =>
      'اگر بیلنس مقررہ حد سے تجاوز کر جائے تو استعمال 100% سے زیادہ ہو سکتا ہے۔';

  @override
  String falcExpFdCompoundedN(String n) {
    return 'فکسڈ ڈپازٹ منافع سال میں $n بار مرکب ہوتا ہے (اگر لاگو ہو تو TDS سے پہلے)۔';
  }

  @override
  String get finProCancel => 'منسوخ کریں';

  @override
  String get finProSend => 'بھیجیں';

  @override
  String get finProIcaiTitle => 'ICAI ممبر کی اسناد کی تصدیق کریں';

  @override
  String get finProIcaiSubtitle =>
      'ادارہ جاتی CA منظوری کے لیے اپنے سرکاری ممبرشپ ریکارڈ جمع کروائیں۔';

  @override
  String get finProIcaiSubmittedMsg =>
      'ادارہ جاتی تصدیق کے لیے ICAI اسناد کامیابی سے جمع کرا دی گئیں۔';

  @override
  String get finProIcaiFullName => 'CA پورا نام';

  @override
  String get finProIcaiFullNameHint => 'مثلاً CA راجیش شرما';

  @override
  String get finProIcaiFirmName => 'فرم / پریکٹس کا نام';

  @override
  String get finProIcaiFirmNameHint => 'مثلاً شرما اینڈ ایسوسی ایٹس LLP';

  @override
  String get finProIcaiMembershipNo => 'ICAI ممبرشپ / رجسٹریشن نمبر';

  @override
  String get finProIcaiEmail => 'پیشہ ورانہ ای میل';

  @override
  String get finProIcaiCopLabel => 'سرٹیفکیٹ آف پریکٹس (COP)';

  @override
  String get finProIcaiDesignationLabel => 'ممبر کا عہدہ';

  @override
  String get finProIcaiChapterLabel => 'ICAI علاقائی کونسل چیپٹر';

  @override
  String get finProIcaiAddressLabel => 'پیشہ ورانہ دفتر کا پتہ';

  @override
  String get finProIcaiAddressHint =>
      'رجسٹرڈ پریکٹس کا پتہ، شہر، ریاست اور پن کوڈ درج کریں...';

  @override
  String get finProIcaiSubmitShort => 'تصدیق جمع کروائیں';

  @override
  String get finProIcaiSubmitFull => 'ICAI تصدیق کے لیے جمع کروائیں';

  @override
  String get finProCopActive => 'فعال';

  @override
  String get finProCopInactive => 'غیر فعال';

  @override
  String get finProCopApplied => 'درخواست دی گئی';

  @override
  String get finProCopUnderRenewal => 'تجدید کے تحت';

  @override
  String get finProDesigAca => 'ایسوسی ایٹ ممبر (ACA)';

  @override
  String get finProDesigFca => 'فیلو ممبر (FCA)';

  @override
  String get finProErrFullName => 'براہ کرم اپنا CA پورا نام درج کریں۔';

  @override
  String get finProErrRegNo =>
      'براہ کرم درست 6 ہندسوں کا ICAI ممبرشپ / رجسٹریشن نمبر درج کریں۔';

  @override
  String get finProErrFirmName => 'براہ کرم اپنی فرم / پریکٹس کا نام درج کریں۔';

  @override
  String get finProErrProfEmail =>
      'براہ کرم ایک درست سرکاری پیشہ ورانہ ای میل درج کریں۔';

  @override
  String get finProRegisterClientTitle => 'نئے ٹیکس دہندہ کلائنٹ کو رجسٹر کریں';

  @override
  String get finProTaxpayerFullName => 'ٹیکس دہندہ کا پورا نام';

  @override
  String get finProEmailAddressUpper => 'ای میل پتہ';

  @override
  String get finProTaxRegimeUpper => 'ٹیکس نظام';

  @override
  String get finProNewTaxRegime => 'نیا ٹیکس نظام';

  @override
  String get finProOldTaxRegime => 'پرانا ٹیکس نظام';

  @override
  String get finProEstAnnualIncome => 'متوقع سالانہ آمدنی (₹)';

  @override
  String get finProRegisterClientBtn => 'کلائنٹ رجسٹر کریں';

  @override
  String get finProRequestDocTitle => 'ٹیکس دہندہ سے دستاویز کی درخواست کریں';

  @override
  String get finProSelectClientUpper => 'کلائنٹ منتخب کریں';

  @override
  String get finProSelectClientPlaceholder => 'کلائنٹ منتخب کریں...';

  @override
  String get finProRequestTitleUpper => 'درخواست کا عنوان';

  @override
  String get finProRequestTitleHint => 'مثلاً Form 16 Q4, Q1 GST لیجر...';

  @override
  String get finProDescInstructionsUpper => 'تفصیل / ہدایات';

  @override
  String get finProDescInstructionsHint =>
      'براہ کرم کلائنٹ کے لیے ہدایات بیان کریں...';

  @override
  String get finProDocCategoryUpper => 'دستاویز کی قسم';

  @override
  String get finProPriorityUpper => 'ترجیح';

  @override
  String get finProPriorityLow => 'کم';

  @override
  String get finProPriorityMedium => 'درمیانہ';

  @override
  String get finProPriorityHigh => 'زیادہ';

  @override
  String get finProPriorityCritical => 'نازک';

  @override
  String get finProDocRequestIssued =>
      'دستاویز کی درخواست کامیابی سے جاری کر دی گئی۔';

  @override
  String get finProIssueRequestBtn => 'درخواست جاری کریں';

  @override
  String get finProVerifyInvoiceHeader => 'وینڈر انوائس کی تصدیق کریں';

  @override
  String get finProVendorGstin => 'وینڈر GSTIN';

  @override
  String get finProVendorName => 'وینڈر کا نام';

  @override
  String get finProInvoiceTotalInr => 'انوائس کی کل رقم (INR)';

  @override
  String get finProGstRatePct => 'GST شرح %';

  @override
  String get finProMatchGstr2b => 'GSTR-2B میچ کریں';

  @override
  String get finProSettleReconciliationBtn => 'مفاہمت کی حیثیت طے کریں';

  @override
  String get finProInviteTeamTitle => 'نئے ٹیم ممبر کو مدعو کریں';

  @override
  String get finProEmailMailIdUpper => 'ای میل پتہ (میل آئی ڈی)';

  @override
  String get finProProposedRoleUpper => 'مجوزہ کردار / عہدہ';

  @override
  String get finProSendInvitationBtn => 'دعوت نامہ بھیجیں';

  @override
  String get finProErrValidEmail => 'براہ کرم ایک درست ای میل پتہ درج کریں۔';

  @override
  String finProInvitationSentTo(String email) {
    return '$email کو دعوت نامہ بھیجا گیا';
  }

  @override
  String get finProAssignTaskTitle => 'پریکٹس آپریشن ٹاسک تفویض کریں';

  @override
  String get finProOwnerEmailLabel =>
      'کاروبار کے مالک کا ای میل (ہم آہنگی اور اطلاع کے لیے) *';

  @override
  String get finProTaskDescTitleUpper => 'ٹاسک کی تفصیل کا عنوان';

  @override
  String get finProTaskDescHint =>
      'ریٹرن کا مسودہ تیار کریں، سرمایہ کاری کی کٹوتیوں کی تصدیق کریں...';

  @override
  String get finProDueDateUpper => 'آخری تاریخ';

  @override
  String get finProRequireDocUpload => 'کلائنٹ سے دستاویز اپ لوڈ درکار ہے';

  @override
  String get finProAssignTaskBtn => 'ٹاسک تفویض کریں';

  @override
  String finProTaskAssignedNamed(String title, String client) {
    return 'آپریشن ٹاسک \"$title\" کامیابی سے $client کو تفویض کر دیا گیا۔';
  }

  @override
  String finProTaskAssignedGeneric(String client) {
    return 'آپریشن ٹاسک کامیابی سے $client کو تفویض کر دیا گیا۔';
  }

  @override
  String get finProFintechChecklistTitle =>
      'FIN-PRO کی طرف سے تفویض کردہ تعمیل چیک لسٹ';

  @override
  String get finProFintechChecklistDesc =>
      'یہ آپ کے منسلک FIN-PRO کی طرف سے آپ کے اکاؤنٹ کو تفویض کردہ لائیو تعمیل اور آڈٹ کارروائیاں ہیں۔ ریئل ٹائم میں حیثیت ہم آہنگ کرنے کے لیے انہیں \'مکمل\' یا \'جاری ہے\' کے طور پر نشان زد کریں۔';

  @override
  String get finProTaskDetailsUpper => 'ٹاسک کی تفصیلات';

  @override
  String get finProFilingStatusActionUpper => 'فائلنگ کی حیثیت / کارروائی';

  @override
  String get finProUploadedLabel => 'اپ لوڈ ہو گیا';

  @override
  String get finProAccountantConnection => 'اکاؤنٹنٹ\nکنکشن';

  @override
  String get finProConnectedBadge => 'منسلک';

  @override
  String finProAuthAccountantPartner(String date) {
    return 'مجاز اکاؤنٹنٹ پارٹنر • $date سے منسلک';
  }

  @override
  String get finProSecurityClearanceTitle =>
      'سیکیورٹی کلیئرنس اور مشترکہ مراعات:';

  @override
  String get finProPrivGstTitle => 'GST اور ٹیکس ریکارڈ چیک کریں';

  @override
  String get finProPrivGstSub =>
      'ان پٹ کریڈٹ اور فائلنگ کی حیثیت کی توثیق کرتا ہے';

  @override
  String get finProPrivFraudTitle => 'انوائسز اور فراڈ کے خطرات کا تجزیہ کریں';

  @override
  String get finProPrivFraudSub =>
      'مشکوک ادائیگیوں اور فرق کے اسکورز کو نشان زد کرتا ہے';

  @override
  String get finProPrivIntlTitle => 'بین الاقوامی اکاؤنٹس میپ کریں';

  @override
  String get finProPrivIntlSub => 'IFRS / US GAAP لے آؤٹ میپنگ';

  @override
  String get finProPrivBankTitle => 'بینک فیڈ لین دین کی مفاہمت کریں';

  @override
  String get finProPrivBankSub => 'ان باؤنڈ لیجر ادائیگیوں کو میچ کرتا ہے';

  @override
  String get finProPortalCredsTitle =>
      'سرکاری اور تعمیل پورٹل اسناد (نجی اشتراک)';

  @override
  String get finProPortalCredsDesc =>
      'آپ کے شیئر کرنے کا انتخاب کرنے کے بعد ہی آپ کا منسلک چارٹرڈ اکاؤنٹنٹ / آڈیٹر ان اسناد تک رسائی حاصل کر سکتا ہے۔';

  @override
  String get finProShowPassword => 'پاس ورڈ دکھائیں';

  @override
  String get finProStatusLabel => 'حیثیت: ';

  @override
  String get finProSharedWithCa => 'CA کے ساتھ شیئر کیا گیا';

  @override
  String get finProNotShared => 'شیئر نہیں کیا گیا';

  @override
  String finProSaveSharePortal(String portal) {
    return 'محفوظ کریں اور CA کے ساتھ $portal شیئر کریں';
  }

  @override
  String get finProPortalsSupportedTitle =>
      'معاونت یافتہ تعمیل اور ٹیکس پورٹلز';

  @override
  String get finProPaymentHistoryTitle => 'پیشہ ورانہ سروس ادائیگی کی تاریخ';

  @override
  String get finProNoPaymentHistory =>
      'ابھی تک کوئی ادائیگی کی تاریخ ریکارڈ نہیں ہوئی۔';

  @override
  String get finProChatHint => 'اپنے FIN-PRO پارٹنر کو اپنا پیغام ٹائپ کریں...';

  @override
  String get finProIcaiAuditTitle => 'ICAI اسناد کا آڈٹ اور تصدیق';

  @override
  String get finProIcaiAuditSubtitle =>
      'FIN-PRO سوٹ کے لیے قانونی چارٹرڈ اکاؤنٹنٹ رجسٹریشن کی توثیق';

  @override
  String get finProIcaiCopStatusLabel => 'سرٹیفکیٹ آف پریکٹس (COP) حیثیت';

  @override
  String get finProIcaiDesigClassLabel => 'عہدہ / درجہ بندی';

  @override
  String get finProIcaiJurisdictionLabel => 'علاقائی کونسل دائرہ اختیار';

  @override
  String get finProIcaiRegOfficeLabel => 'رجسٹرڈ دفتر کا پتہ';

  @override
  String get finProIcaiRegOfficeHint =>
      'ICAI ریکارڈ کے مطابق فرم یا پریکٹس کا رجسٹرڈ پتہ درج کریں';

  @override
  String get finProIcaiSubmitInstitutional =>
      'ادارہ جاتی تصدیق کے لیے جمع کروائیں';

  @override
  String get finProCopActiveValid => 'فعال (درست COP کے حامل)';

  @override
  String get finProCopInactiveTransfer => 'غیر فعال / منتقلی کے تحت';

  @override
  String get finProTabHome => 'ہوم';

  @override
  String get finProTabClients => 'کلائنٹس';

  @override
  String get finProTabTasks => 'ٹاسک';

  @override
  String get finProTabTeams => 'ٹیمیں';

  @override
  String get finProTabTimeTracking => 'ٹائم ٹریکنگ';

  @override
  String get finProTabWorkpaper => 'ورک پیپر';

  @override
  String get finProTabSmartVouching => 'اسمارٹ واؤچنگ اور سیمپلر';

  @override
  String get finProTabFixedAsset => 'فکسڈ اثاثہ اور فرسودگی';

  @override
  String get finProTabDirectBrs => 'ڈائریکٹ بینک BRS انجن';

  @override
  String get finProTabRuleBook => 'رول بک';

  @override
  String get finProTabConsult => 'مشورہ';

  @override
  String get finProTabReports => 'رپورٹس';

  @override
  String get finProTabSeniorCa => 'سینئر CA';

  @override
  String get finProTabTaxAuditor => 'ٹیکس آڈیٹر';

  @override
  String get finProHeroTitle => 'آڈیٹر اور ایڈوائزری ورک اسپیس';

  @override
  String get finProHeroSubtitle =>
      'قانونی اور ٹیکس آڈٹ ماڈیولز، اور ICAI ڈیجیٹل ورک پیپرز';

  @override
  String get finProBadgeIcaiVerified => 'ICAI تصدیق شدہ';

  @override
  String get finProBadgeActivePractice => 'فعال پریکٹس';

  @override
  String get finProComplianceScore => 'تعمیل اسکور';

  @override
  String get finProStatutoryTrackers => 'قانونی ٹریکرز';

  @override
  String get finProClientPortfolios => 'کلائنٹ پورٹ فولیوز';

  @override
  String get finProIcaiDetailsBtn => 'ICAI تفصیلات';

  @override
  String get finProVerifyIcaiBtn => 'ICAI تصدیق کریں';

  @override
  String get finProAddClientBtn => 'کلائنٹ شامل کریں';

  @override
  String get finProHeroBanner => 'FIN-PRO فرم ایڈوائزری ورک اسپیس';

  @override
  String get finProActiveAuditsLabel => 'فعال تعمیل آڈٹ';

  @override
  String get finProSigningPartner => 'دستخط کنندہ پارٹنر / آڈیٹر';

  @override
  String get finProIcaiAccreditedBadge => 'ICAI منظور شدہ';

  @override
  String get finProVerificationRequiredBadge => 'تصدیق درکار ہے';

  @override
  String get finProVerifyIcaiPrompt =>
      'خودکار UDIN جنریشن اور قانونی ای فائلنگ کو فعال کرنے کے لیے ICAI ممبرشپ اور COP کی تصدیق کریں۔';

  @override
  String get finProVerifyIcaiCredsBtn => 'ICAI اسناد کی تصدیق کریں';

  @override
  String get finProCredsVerifiedBtn => 'اسناد کی تصدیق ہو گئی';

  @override
  String get finProStatTotalClients => 'کل پریکٹس کلائنٹس';

  @override
  String get finProStatActiveTaxpayers => 'فعال ٹیکس دہندگان پورٹل';

  @override
  String get finProStatAwaitingUploads => 'کلائنٹ اپ لوڈز کا انتظار';

  @override
  String get finProStatOutboundPending => 'آؤٹ باؤنڈ درخواستیں زیر التواء';

  @override
  String get finProStatOpenTasks => 'کھلے تعمیل ٹاسک';

  @override
  String get finProStatChecklistItems => 'فائلنگ چیک لسٹ آئٹمز';

  @override
  String get finProStatTimesheetRecords => 'ٹائم شیٹ ریکارڈز';

  @override
  String get finProStatLoggedBlocks => 'لاگ شدہ مشاورتی بلاکس';

  @override
  String get finProQuickActionsTitle => 'فوری پریکٹس کارروائیاں';

  @override
  String get finProQuickAddClient => 'نیا پریکٹس کلائنٹ شامل کریں';

  @override
  String get finProQuickRequestDoc => 'کلائنٹ دستاویز کی درخواست کریں';

  @override
  String get finProQuickCreateTask => 'آپریشنز ٹاسک بنائیں';

  @override
  String get finProActivateFinPro => 'FIN-PRO فعال کریں';

  @override
  String get finProSelectPlanPrompt =>
      'فعال کرنے کے لیے FIN-PRO سبسکرپشن پلان منتخب کریں:';

  @override
  String get finProActivateBtn => 'فعال کریں';

  @override
  String get finProRunComplianceScan => 'تعمیل اسکین چلائیں';

  @override
  String get finProRunScanBtn => 'اسکین چلائیں';

  @override
  String get finProNoClientsScan =>
      'تعمیل اسکین چلانے کے لیے کوئی منسلک کلائنٹ نہیں ملا۔';

  @override
  String get finProNoIssuesDetected => 'کوئی تعمیل کا مسئلہ نہیں ملا۔';

  @override
  String get finProCloseBtn => 'بند کریں';

  @override
  String get finProBackToTeams => 'ٹیموں پر واپس جائیں';

  @override
  String get finProTeamInvitationsTitle => 'ٹیم دعوت نامے اور درخواستیں';

  @override
  String get finProTeamInvitationsSub =>
      'شامل ہونے کی درخواستیں منظور کریں یا زیر التواء دعوت نامے ٹریک کریں۔';

  @override
  String get finProNoPendingRequests => 'کوئی زیر التواء درخواست نہیں';

  @override
  String get finProNoPendingRequestsSub =>
      'تمام ٹیم دعوت نامے اور ممبر درخواستیں مکمل طور پر پروسیس ہو چکی ہیں۔';

  @override
  String get finProIncomingInvitations => 'آنے والے دعوت نامے';

  @override
  String get finProOutgoingInvitations => 'بھیجے گئے دعوت نامے';

  @override
  String get finProAcceptBtn => 'قبول کریں';

  @override
  String get finProDeclineBtn => 'مسترد کریں';

  @override
  String get finProRevokeBtn => 'منسوخ کریں';

  @override
  String get finProInvitationAccepted => 'دعوت نامہ قبول کر لیا گیا';

  @override
  String get finProInvitationDeclined => 'دعوت نامہ مسترد کر دیا گیا';

  @override
  String get finProInvitationRevoked => 'دعوت نامہ منسوخ کر دیا گیا';

  @override
  String get finProReportsTitle => 'فائلنگ تعمیل اور ماسٹر شیٹس';

  @override
  String get finProCompileMasterBtn => 'ماسٹر آڈٹ شیٹ مرتب کریں';

  @override
  String get finProNoClientsInDb =>
      'ورک اسپیس ڈیٹا بیس میں کوئی پریکٹس کلائنٹ رجسٹرڈ نہیں ہے۔';

  @override
  String get subHeaderTitle => 'سبسکرپشن اور بلنگ';

  @override
  String get subHeaderSubtitle =>
      'اپنی سبسکرپشن، فیچرز اور بلنگ کی تاریخ کا نظم کریں۔';

  @override
  String get subAnnualBillingCycle => 'سالانہ بلنگ سائیکل';

  @override
  String get subMonthlyBillingCycle => 'ماہانہ بلنگ سائیکل';

  @override
  String get subActiveUpper => 'فعال';

  @override
  String get subLoading => 'لوڈ ہو رہا ہے...';

  @override
  String get subFreePlan => 'مفت پلان';

  @override
  String get subConnectAccountPrompt =>
      'اپنی فعال سبسکرپشن کی تفصیلات دیکھنے کے لیے اپنا اکاؤنٹ منسلک کریں۔';

  @override
  String subIncludedViaBundle(String plan, String email) {
    return '$plan بنڈل کے ذریعے شامل ($email)۔';
  }

  @override
  String subActiveForUser(String user, String tier) {
    return '$user ($tier) کے لیے فعال۔';
  }

  @override
  String get subNextRenewalUpper => 'اگلی تجدید';

  @override
  String get subSubscriptionUpper => 'سبسکرپشن';

  @override
  String get subActivePlanPrefix => 'فعال پلان:  ';

  @override
  String get subPaymentNotConfirmedTitle => 'ادائیگی کی تصدیق نہیں ہوئی';

  @override
  String get subOrderNotFoundDefault =>
      'Cliks اس آرڈر یا اس کے تصدیقی اینڈ پوائنٹ کو تلاش نہیں کر سکا (HTTP 404)۔ دوبارہ ادائیگی کرنے سے پہلے اپنا آرڈر ریفرنس محفوظ رکھیں اور سپورٹ سے رابطہ کریں۔';

  @override
  String get subRecheckStatus => 'حیثیت دوبارہ چیک کریں';

  @override
  String subPlanActivated(String plan) {
    return 'پلان فعال ہو گیا: $plan';
  }

  @override
  String subPaymentStatusPendingMsg(String orderId, String status) {
    return 'آرڈر $orderId کی ادائیگی فی الحال \"$status\" ہے۔ نیا چارج بنائے بغیر دوبارہ تصدیق کے لیے حیثیت دوبارہ چیک کریں پر ٹیپ کریں۔';
  }

  @override
  String subCouldNotConfirmOrder(String orderId, String statusSuffix) {
    return 'Cliks آرڈر $orderId$statusSuffix کی تصدیق نہیں کر سکا۔ دوبارہ ادائیگی کیے بغیر تصدیق دوبارہ آزمانے کے لیے حیثیت دوبارہ چیک کریں پر ٹیپ کریں۔';
  }

  @override
  String subIncompleteCashfreeSession(String orderId) {
    return 'سرور نے آرڈر $orderId کے لیے نامکمل Cashfree سیشن واپس کیا۔';
  }

  @override
  String get subPaymentCancelled => 'ادائیگی منسوخ کر دی گئی۔';

  @override
  String subCashfreeConnectFailed(String orderId) {
    return 'Cliks آرڈر $orderId کے لیے Cashfree چیک آؤٹ سے منسلک نہیں ہو سکا۔ دوبارہ ادائیگی کرنے سے پہلے اپنا آرڈر ریفرنس محفوظ رکھیں اور سپورٹ سے رابطہ کریں۔';
  }

  @override
  String subUpgradePlanTitle(String plan) {
    return 'پلان اپ گریڈ کریں — $plan';
  }

  @override
  String subMonthlyAmountChip(int amount) {
    return 'ماہانہ (₹$amount)';
  }

  @override
  String subAnnualAmountChip(int amount) {
    return 'سالانہ (₹$amount)';
  }

  @override
  String get subCustomerNameLabel => 'کسٹمر کا نام';

  @override
  String get subCustomerEmailLabel => 'کسٹمر کا ای میل';

  @override
  String get subCustomerPhoneLabel => 'کسٹمر کا فون (10 ہندسے)';

  @override
  String subOrderCreated(String orderId) {
    return 'آرڈر بن گیا: $orderId';
  }

  @override
  String subEnvironmentLabel(String env, String mode) {
    return 'ماحول: $env ($mode)';
  }

  @override
  String get subOpenCashfreePayment => 'Cashfree ادائیگی کھولیں';

  @override
  String get subErrFieldsRequired => 'نام، ای میل اور فون درکار ہیں۔';

  @override
  String subCreateOrderAmount(int amount) {
    return 'آرڈر بنائیں (₹$amount)';
  }

  @override
  String subPlanVerifiedMsg(String status, String tier) {
    return 'پلان کی تصدیق ہو گئی ($status): $tier';
  }

  @override
  String get subVerifyActivatePlan => 'پلان کی تصدیق اور فعال کریں';

  @override
  String get subAllPlansComparison => 'تمام پلانز کا موازنہ';

  @override
  String get subAllPlansComparisonSub =>
      'مکمل 10 زمروں کے فیچر موازنے کو پھیلانے یا سمیٹنے کے لیے کلک کریں۔';

  @override
  String get subAnnualToggle => 'سالانہ';

  @override
  String get subSave20 => '20% بچائیں';

  @override
  String get subMonthlyToggle => 'ماہانہ';

  @override
  String get subPerMonthSlash => ' / ماہ';

  @override
  String get subPerYearSlash => ' / سال';

  @override
  String get subFreeForever => 'ہمیشہ کے لیے مفت';

  @override
  String subBilledMonthly(String price) {
    return 'ماہانہ بل ($price/ماہ)';
  }

  @override
  String get subProcessing => 'پروسیس ہو رہا ہے...';

  @override
  String get subYourCurrentPlan => 'آپ کا موجودہ پلان';

  @override
  String get subYourActivePlan => 'آپ کا فعال پلان';

  @override
  String get subSwitchToFree => 'مفت پر سوئچ کریں';

  @override
  String get subUpgradeYourPlan => 'اپنا پلان اپ گریڈ کریں';

  @override
  String get subUpgradePlanBtn => 'پلان اپ گریڈ کریں';

  @override
  String get subDowngradeToFreeMsg =>
      'مفت پر ڈاؤن گریڈ کرنے کے لیے سپورٹ سے رابطہ کریں یا تجدید منسوخ کریں۔';

  @override
  String get subWhatsIncludedUpper => 'کیا شامل ہے';

  @override
  String get subBackToSubscription => 'سبسکرپشن پر واپس جائیں';

  @override
  String get subPlatformFeatures => 'پلیٹ فارم فیچرز';

  @override
  String get subCompareQuotas => 'درست کوٹہ اور پیرامیٹرز کا موازنہ کریں';

  @override
  String get subBillingHistoryTitle => 'بلنگ اور اسٹیٹمنٹ کی تاریخ';

  @override
  String get subInvoiceIdUpper => 'انوائس آئی ڈی';

  @override
  String get subBillingDateUpper => 'بلنگ کی تاریخ';

  @override
  String get subTierDetailsUpper => 'ٹائر کی تفصیلات';

  @override
  String get subStatusUpper => 'حیثیت';

  @override
  String get subAmountPaidUpper => 'ادا کی گئی رقم';

  @override
  String get subStatusPaid => 'ادا شدہ';

  @override
  String subSaveAmount(String amount) {
    return '₹$amount بچائیں';
  }

  @override
  String subEquivalentPerMonth(int amount) {
    return '(ماہانہ ₹$amount کے مساوی)';
  }

  @override
  String get subPlanFree => 'مفت';

  @override
  String get subPlanStandard => 'اسٹینڈرڈ';

  @override
  String get subPlanGrowth => 'گروتھ';

  @override
  String get subPlanElite => 'ایلیٹ';

  @override
  String get subPlanFreeWho =>
      'روزمرہ خریداروں اور عام اخراجات ٹریک کرنے والوں کے لیے۔';

  @override
  String get subPlanStandardWho =>
      'فعال بجٹ بنانے والوں، گھرانوں اور باقاعدہ بل تقسیم کرنے والوں کے لیے۔';

  @override
  String get subPlanGrowthWho =>
      'بڑھتے ہوئے سرمایہ کاروں، پاور بجٹرز اور فعال ڈیل متلاشیوں کے لیے۔';

  @override
  String get subPlanEliteWho =>
      'دولت کے منصوبہ سازوں، فعال سرمایہ کاروں اور SME ڈیل شرکاء کے لیے۔';

  @override
  String get subAnnualBillStandard => 'سالانہ ₹1,188 بل۔ سالانہ ₹600 بچائیں۔';

  @override
  String get subAnnualBillGrowth => 'سالانہ ₹2,388 بل۔ سالانہ ₹3,600 بچائیں۔';

  @override
  String get subAnnualBillElite => 'سالانہ ₹3,588 بل۔ سالانہ ₹4,800 بچائیں۔';

  @override
  String get subHeroWatchYour => 'دیکھیں اپنی ';

  @override
  String get subHeroMoneyWorld => 'مالی دنیا';

  @override
  String get subHeroGrow => ' بڑھتے ہوئے';

  @override
  String subShowCalcsLabel(String tier) {
    return '$tier کیلکولیٹر دکھائیں';
  }

  @override
  String subHideCalcsLabel(String tier) {
    return '$tier کیلکولیٹر چھپائیں';
  }

  @override
  String get subCompareSubtitle =>
      'Free، Standard، Growth اور Elite میں 10 زمروں اور 60 فیچرز کا موازنہ کریں۔';

  @override
  String subBilledAnnuallyAt(String price) {
    return 'سالانہ بل $price / سال';
  }

  @override
  String get subCellAvailable => 'دستیاب';

  @override
  String get subCellLocked => 'مقفل';

  @override
  String get subCellBasic => 'بنیادی';

  @override
  String get subCellAdvanced => 'ایڈوانسڈ';

  @override
  String get subCellFullAccess => 'مکمل رسائی';

  @override
  String get subCellNotListed => 'فہرست میں نہیں';

  @override
  String get subCatDashboardTracking => 'ڈیش بورڈ اور ٹریکنگ';

  @override
  String get subCatInvestments => 'سرمایہ کاری';

  @override
  String get subCatLoansDebt => 'قرضے اور قرض';

  @override
  String get subCatBillsRenewals => 'بل اور تجدیدات';

  @override
  String get subCatReports => 'رپورٹس';

  @override
  String get subCatBanking => 'بینکنگ';

  @override
  String get subCatGroupsSplits => 'گروپس اور تقسیم';

  @override
  String get subCatPlannerWallets => 'پلانر اور والٹس';

  @override
  String get subCatStoreRewards => 'اسٹور لنکس اور انعامات';

  @override
  String get subCatAnalyticsExtras => 'تجزیات اور اضافی';

  @override
  String get subCatSecuritySupport => 'سیکیورٹی اور سپورٹ';

  @override
  String get subFeatDashFree =>
      'ڈیش بورڈ، بجٹ پلانر، بنیادی آمدنی/اخراجات ٹریکنگ';

  @override
  String get subFeatDashStandard =>
      'ڈیش بورڈ، بجٹ پلانر، مکمل آمدنی/اخراجات کا نظم';

  @override
  String get subFeatDashGrowth =>
      'مالی ڈیش بورڈ، بجٹ پلانر، آمدنی، اخراجات، علیحدگی کے اہداف';

  @override
  String get subFeatDashElite =>
      'مکمل مالی ڈیش بورڈ، بجٹ پلانر، مکمل آمدنی اور اخراجات کا نظم';

  @override
  String get subFeatInvFree => 'سرمایہ کاری پورٹ فولیو (ری بیلنسنگ کے علاوہ)';

  @override
  String get subFeatInvStandard => '5 سرمایہ کاری موازنے';

  @override
  String get subFeatInvGrowth => '10 سرمایہ کاری موازنے';

  @override
  String get subFeatInvElite =>
      'لامحدود سرمایہ کاری موازنے اور علیحدگی کے اہداف';

  @override
  String get subFeatLoanFree => 'بنیادی قرض کا نقشہ';

  @override
  String get subFeatLoanStandard => 'قرض اسنوبال تجزیہ';

  @override
  String get subFeatLoanGrowth => 'ایڈوانسڈ قرض کا نقشہ، اسنوبال اور ایولانچ';

  @override
  String get subFeatLoanElite => 'مکمل قرض کا نظم اور قرض ادائیگی پلانر';

  @override
  String get subFeatBillsFree => 'دستی بل اور تجدیدات';

  @override
  String get subFeatBillsStandard =>
      'دستی بل، تجدیدات، پوائنٹ کی تاریخ، وارنٹی والٹ';

  @override
  String get subFeatBillsGrowth =>
      'خودکار بل، تجدیدات، وارنٹی والٹ، SpendWise (3 مصنوعات تک)';

  @override
  String get subFeatBillsElite =>
      'خودکار بل، تجدیدات، وارنٹی والٹ، مکمل SpendWise';

  @override
  String get subFeatRepFree => 'ماہانہ مالی رپورٹس';

  @override
  String get subFeatRepStandard => 'کسٹم رپورٹس، ڈیٹا ایکسپورٹ';

  @override
  String get subFeatRepGrowth =>
      'ایڈوانسڈ رپورٹس، CA ٹیکس پیک، پوائنٹ کی تاریخ ایکسپورٹ';

  @override
  String get subFeatRepElite => 'ایڈوانسڈ رپورٹس، CA ٹیکس پیک، ڈیٹا ایکسپورٹ';

  @override
  String get subFeatBankFree => 'لامحدود لین دین';

  @override
  String get subFeatBankStandard => '2 بینک اکاؤنٹس';

  @override
  String get subFeatBankGrowth => 'دستی مفاہمت، 5 بینک اکاؤنٹس، کم بیلنس الرٹس';

  @override
  String get subFeatBankElite => 'آٹو مفاہمت، بلک واؤچر آڈٹ، 10 بینک اکاؤنٹس';

  @override
  String get subFeatGroupFree => '2 مالی گروپس، 15 بل تقسیم';

  @override
  String get subFeatGroupStandard => '15 مالی گروپس، لامحدود بل تقسیم';

  @override
  String get subFeatGroupGrowth =>
      'منسلک پیپل نیٹ ورک، لامحدود گروپس اور بل تقسیم';

  @override
  String get subFeatGroupElite =>
      'مکمل پیپل نیٹ ورک، لامحدود گروپس، دستاویز اپ لوڈ اور یاد دہانیوں کے ساتھ اسپلٹ اینڈ کلیکٹ';

  @override
  String get subFeatPlanFree => 'مالی پلانر، 5 علیحدگی والٹس';

  @override
  String get subFeatPlanStandard => 'مالی پلانر، 15 علیحدگی والٹس';

  @override
  String get subFeatPlanGrowth => 'مالی پلانر، لامحدود علیحدگی والٹس';

  @override
  String get subFeatFinProStandard =>
      'FIN-PRO پیش نظارہ، مالی ٹولز، آڈیٹر دعوت نامے';

  @override
  String get subFeatFinProGrowth => 'مکمل FIN-PRO، مالی ٹولز، آڈیٹر دعوت نامے';

  @override
  String get subFeatFinProElite =>
      'مکمل FIN-PRO، مالی ٹولز، دستاویز ڈاؤن لوڈ، آڈیٹر دعوت نامے';

  @override
  String get subFeatStoreFree => '5 اسٹور لنکس، معیاری ریفرل انعامات';

  @override
  String get subFeatStoreStandard => '10 اسٹور لنکس، 1.5× ریفرل انعامات';

  @override
  String get subFeatStoreGrowth =>
      '20 اسٹور لنکس، ڈیل کریڈٹس کے ساتھ 2× ریفرل انعامات';

  @override
  String get subFeatStoreElite =>
      'لامحدود اسٹور لنکس، ڈیل کریڈٹس کے ساتھ 3× ریفرل انعامات';

  @override
  String get subFeatAnaFree => 'بنیادی تجزیات، پوائنٹ کی تاریخ، کیلنڈر، نوٹس';

  @override
  String get subFeatAnaStandard =>
      'معیاری تجزیات، کیلنڈر، نوٹس، اشتہارات سے پاک';

  @override
  String get subFeatAnaGrowth =>
      'ایڈوانسڈ تجزیات، کیلنڈر، نوٹس، اشتہارات سے پاک';

  @override
  String get subFeatAnaElite =>
      'تمام تجزیاتی کارڈز، پوائنٹ کی تاریخ، کیلنڈر، نوٹس، اشتہارات سے پاک';

  @override
  String get subFeatSecFree => 'SSL/TLS، بنیادی سپورٹ';

  @override
  String get subFeatSecStandard => 'SSL/TLS، ترجیحی سپورٹ';

  @override
  String get subFeatSecGrowthElite => 'SSL/TLS، مخصوص سپورٹ';

  @override
  String get plannerSubtitle =>
      'آنے والی منتقلیوں اور وصولیوں کو آسانی سے شیڈول اور منظم کریں۔';

  @override
  String get plannerTabPaymentPlanner => 'ادائیگی پلانر';

  @override
  String get plannerTabMyPlans => 'میرے پلانز';

  @override
  String get plannerSchedulePayment => 'ادائیگی شیڈول کریں';

  @override
  String get plannerEditScheduledPayment => 'شیڈول شدہ ادائیگی میں ترمیم کریں';

  @override
  String get plannerScheduleNewPayment => 'نئی ادائیگی شیڈول کریں';

  @override
  String get plannerSelectAccountFirst => 'پہلے ایک اکاؤنٹ منتخب کریں۔';

  @override
  String get plannerPaymentScheduledSuccess =>
      'ادائیگی کامیابی سے شیڈول ہو گئی۔';

  @override
  String get plannerPaymentUpdatedSuccess => 'شیڈول شدہ ادائیگی اپ ڈیٹ ہو گئی۔';

  @override
  String get plannerActionFailed =>
      'کارروائی ناکام ہو گئی۔ براہ کرم دوبارہ کوشش کریں۔';

  @override
  String get plannerFailedToLoad => 'شیڈول شدہ ادائیگیاں لوڈ کرنے میں ناکامی۔';

  @override
  String get plannerTotalScheduledUpper => 'کل شیڈول';

  @override
  String get plannerTotalSendedUpper => 'کل بھیجی گئی';

  @override
  String get plannerTotalReceivedUpper => 'کل موصولہ';

  @override
  String get plannerPendingTaskUpper => 'زیر التواء ٹاسک';

  @override
  String get plannerTotalScheduled => 'کل شیڈول';

  @override
  String get plannerTotalSended => 'کل بھیجی گئی';

  @override
  String get plannerTotalReceived => 'کل موصولہ';

  @override
  String get plannerPendingTask => 'زیر التواء ٹاسک';

  @override
  String plannerNPlans(int count) {
    return '$count پلانز';
  }

  @override
  String plannerNActive(int count) {
    return '$count فعال';
  }

  @override
  String get plannerBannerUpper => 'مکرر ادائیگی پلانر';

  @override
  String get plannerAutoScheduleUpper => 'آٹو شیڈول';

  @override
  String get plannerFilterAll => 'تمام';

  @override
  String get plannerFilterSend => 'بھیجیں';

  @override
  String get plannerFilterReceived => 'موصولہ';

  @override
  String get plannerSearchSchedules => 'شیڈول تلاش کریں...';

  @override
  String get plannerMarkPending => 'زیر التواء نشان زد کریں';

  @override
  String get plannerMarkCompleted => 'مکمل نشان زد کریں';

  @override
  String get plannerStatusUpdated => 'حیثیت اپ ڈیٹ ہو گئی۔';

  @override
  String get plannerPaymentDeleted => 'شیڈول شدہ ادائیگی حذف کر دی گئی۔';

  @override
  String get plannerNoScheduledPayments => 'کوئی شیڈول شدہ ادائیگی نہیں ملی۔';

  @override
  String get plannerSelectAccountTitle => 'ایک اکاؤنٹ منتخب کریں';

  @override
  String get plannerSelectAccountBody =>
      'شیڈول شدہ ادائیگیاں لوڈ اور منظم کرنے کے لیے اوپر بار میں فعال اکاؤنٹ منتخب کریں۔';

  @override
  String get plannerAccountChangedErr =>
      'فعال اکاؤنٹ تبدیل ہو گیا ہے۔ جاری رکھنے کے لیے یہ فارم دوبارہ کھولیں۔';

  @override
  String get plannerFailedToSchedule =>
      'ادائیگی شیڈول کرنے میں ناکامی۔ براہ کرم دوبارہ کوشش کریں۔';

  @override
  String get plannerIAmSending => 'میں بھیج رہا ہوں';

  @override
  String get plannerIAmReceiving => 'میں وصول کر رہا ہوں';

  @override
  String get plannerReferenceNameUpper => 'حوالہ نام';

  @override
  String get plannerReferenceNameHint =>
      'مثلاً ماہانہ کرایہ، کلائنٹ کی ادائیگی';

  @override
  String get plannerAmountInrUpper => 'رقم (₹)';

  @override
  String get plannerScheduledDateUpper => 'شیڈول کی تاریخ';

  @override
  String get plannerAddGoalTitle => 'مالی ہدف شامل کریں';

  @override
  String get plannerGoalTitleLabel => 'ہدف کا عنوان';

  @override
  String get plannerSaveGoalBtn => 'ہدف محفوظ کریں';

  @override
  String get myPlansSubtitle =>
      'ایک ہی جگہ پر اپنے مالی منصوبے بنائیں، منظم کریں اور ٹریک کریں۔';

  @override
  String get myPlansLocalNotice => 'منصوبے فی الحال اس ڈیوائس پر محفوظ ہیں۔';

  @override
  String get myPlansAddPlan => 'منصوبہ شامل کریں';

  @override
  String get myPlansEditPlan => 'منصوبے میں ترمیم کریں';

  @override
  String get myPlansDeletePlan => 'منصوبہ حذف کریں';

  @override
  String get myPlansEnterPlanName => 'براہ کرم منصوبے کا نام درج کریں۔';

  @override
  String get myPlansTotalPlansUpper => 'کل منصوبے';

  @override
  String get myPlansTotalBudgetUpper => 'کل منصوبہ بند بجٹ';

  @override
  String get myPlansTotalSavedUpper => 'کل بچت';

  @override
  String get myPlansTotalPaidUpper => 'کل ادا شدہ رقم';

  @override
  String get myPlansCompletedUpper => 'مکمل شدہ منصوبے';

  @override
  String get myPlansRemainingUpper => 'باقی درکار فنڈنگ';

  @override
  String get myPlansEmptyInitial =>
      'ابھی تک کوئی منصوبہ نہیں۔ شروع کرنے کے لیے منصوبہ شامل کریں منتخب کریں۔';

  @override
  String get myPlansEmptyFiltered =>
      'آپ کی موجودہ تلاش یا فلٹرز سے کوئی منصوبہ میل نہیں کھاتا۔';

  @override
  String get myPlansSearchHint => 'منصوبے تلاش کریں';

  @override
  String get myPlansAllCategories => 'تمام زمرے';

  @override
  String get myPlansAllStatuses => 'تمام حیثیتیں';

  @override
  String get myPlansCatEducation => 'تعلیم';

  @override
  String get myPlansCatWedding => 'شادی';

  @override
  String get myPlansCatTravel => 'سفر';

  @override
  String get myPlansCatHealthcare => 'صحت کی دیکھ بھال';

  @override
  String get myPlansCatHome => 'گھر';

  @override
  String get myPlansStatusUpcoming => 'آنے والا';

  @override
  String get myPlansStatusInProgress => 'جاری ہے';

  @override
  String get myPlansStatusCompleted => 'مکمل';

  @override
  String get myPlansPlannedBudget => 'منصوبہ بند بجٹ';

  @override
  String get myPlansSaved => 'بچت';

  @override
  String get myPlansRemaining => 'باقی';

  @override
  String myPlansPctReady(String pct) {
    return '$pct% تیار';
  }

  @override
  String get myPlansReset => 'ری سیٹ';

  @override
  String get myPlansSavePlan => 'منصوبہ محفوظ کریں';

  @override
  String get myPlansPlanDetails => 'منصوبے کی تفصیلات';

  @override
  String get myPlansPlanName => 'منصوبے کا نام';

  @override
  String get myPlansNameYourPlan => 'اپنے منصوبے کا نام دیں';

  @override
  String get myPlansCategory => 'زمرہ';

  @override
  String get myPlansTargetDate => 'ہدف کی تاریخ';

  @override
  String get myPlansOptionalTargetDate => 'اختیاری ہدف کی تاریخ';

  @override
  String get myPlansStatus => 'حیثیت';

  @override
  String get myPlansNotesOptional => 'نوٹس (اختیاری)';

  @override
  String get myPlansNotesHint => 'اپنے منصوبے کے بارے میں تفصیلات شامل کریں';

  @override
  String get myPlansPaymentsFunding => 'ادائیگیاں اور فنڈنگ';

  @override
  String get myPlansCalcSummary => 'حساب کا خلاصہ';

  @override
  String get myPlansFinancialBreakdown => 'مالی تفصیل';

  @override
  String get myPlansEnterValidExpenses =>
      'اپنی فنڈنگ کی تفصیل دیکھنے کے لیے درست اخراجات درج کریں۔';

  @override
  String get subTrialWorkspaceRunning =>
      'آپ کا ورک اسپیس Books ٹرائل پلان پر چل رہا ہے۔';

  @override
  String subTrialDaysRemaining(int days) {
    return '$days دن باقی ہیں';
  }

  @override
  String get topNavOpenMenu => 'مینو کھولیں';

  @override
  String get topNavGlobalSearch => 'عالمی تلاش';

  @override
  String get topNavGlobalSearchHint => 'عالمی تلاش — صفحات، ٹولز، خصوصیات';

  @override
  String get topNavSearchPagesHint => 'صفحات، خصوصیات اور ٹولز تلاش کریں...';

  @override
  String topNavFeaturesFound(int count) {
    return '$count خصوصیات ملیں';
  }

  @override
  String get topNavSearchNavHint =>
      '↑↓ نیویگیٹ  •  Enter منتخب کریں  •  Esc بند کریں';

  @override
  String get topNavSearchNoMatch =>
      'کوئی مماثل صفحہ نہیں ملا۔ مینو کا نام آزمائیں۔';

  @override
  String get topNavQuickToolbar => 'فوری ٹول بار';

  @override
  String get topNavPosSettings => 'POS ترتیبات';

  @override
  String get topNavPosMenu => 'POS مینو';

  @override
  String get topNavSelectPosWarehouse => 'POS گودام منتخب کریں';

  @override
  String get topNavHoldCarts => 'ہولڈ کارٹس';

  @override
  String get topNavSalesHistory => 'فروخت کی تاریخ';

  @override
  String get topNavQuickAddProduct => 'فوری پروڈکٹ شامل کریں';

  @override
  String get topNavFinProAuditHub => 'FIN-PRO آڈٹ ہب';

  @override
  String get topNavAccountSettings => 'اکاؤنٹ کی ترتیبات';

  @override
  String get topNavOpenToolbar => 'ٹول بار کھولیں';

  @override
  String get topNavCloseToolbar => 'ٹول بار بند کریں';

  @override
  String get topNavUserFallback => 'صارف';

  @override
  String get topNavPldShort => 'PLD';

  @override
  String topNavPointsLabel(String points) {
    return '$points پوائنٹس';
  }

  @override
  String topNavUnreadCount(int count) {
    return '$count غیر پڑھے ہوئے';
  }

  @override
  String get topNavMarkAllRead => 'سب کو پڑھا ہوا نشان زد کریں';

  @override
  String get topNavMarkAsRead => 'پڑھا ہوا نشان زد کریں';

  @override
  String get topNavRead => 'پڑھا ہوا';

  @override
  String get topNavNoNotifications => 'ابھی تک کوئی اطلاع نہیں ہے۔';

  @override
  String get topNavNotificationFallback => 'اطلاع';

  @override
  String get topNavLedger => 'لیجر';

  @override
  String get topNavCatSystem => 'سسٹم';

  @override
  String get topNavCatAudit => 'آڈٹ';

  @override
  String get topNavKindPage => 'صفحہ';

  @override
  String get topNavKindModule => 'ماڈیول';

  @override
  String get topNavSearchTitleAccounting => 'اکاؤنٹنگ اور لیجر';

  @override
  String get topNavSearchDescAccounting =>
      'ڈبل انٹری جنرل لیجر، ڈے بک اور اکاؤنٹس';

  @override
  String get topNavSearchTitleProfileKyc => 'صارف پروفائل اور KYC';

  @override
  String get topNavSearchDescProfileKyc =>
      'پروفائل کی تفصیلات، کاروبار کا نام اور ای میل';

  @override
  String get topNavSearchTitleBooksWs => 'بکس ورک اسپیس';

  @override
  String get topNavSearchDescBooksWs => 'انٹرپرائز ERP، انوائسنگ اور اکاؤنٹس';

  @override
  String get topNavSearchDescFinPro =>
      'چارٹرڈ اکاؤنٹنٹ پورٹل، سیکشن 43B(h) MSME اور فارم 3CD';

  @override
  String get topNavSearchDescPlanner =>
      'طے شدہ اور آنے والی ادائیگیوں کی منصوبہ بندی کریں';

  @override
  String get topNavSearchTitleEduPlanner => 'تعلیمی فیس اور سمسٹر پلانر';

  @override
  String get topNavSearchDescEduPlanner =>
      'تعلیمی اخراجات اور سمسٹر ادائیگیوں کی منصوبہ بندی کریں';

  @override
  String get topNavSearchDescDashboard => 'آپ کے کھاتوں اور بیلنس کا جائزہ';

  @override
  String get topNavSearchDescFalc =>
      'بچت، قرضوں اور ٹیکس کے لیے مالیاتی کیلکولیٹر';

  @override
  String get topNavSearchDescIncome => 'آمدنی اور موصولہ ادائیگیاں';

  @override
  String get topNavSearchDescExpenses =>
      'اپنے کاروباری اخراجات ریکارڈ اور جائزہ لیں';

  @override
  String get topNavSearchDescPurchases => 'خریداری کی رسیدیں اور تفصیلات';

  @override
  String get topNavSearchTitleReports => 'رپورٹس اور تجزیات';

  @override
  String get topNavSearchDescReports => 'کاروباری رپورٹس اور مالیاتی بصیرت';

  @override
  String get topNavSearchTitlePaymentsWs => 'پیمنٹس ورک اسپیس';

  @override
  String get topNavSearchDescPaymentsWs =>
      'لین دین، منصوبہ بندی اور مالیاتی ٹولز';

  @override
  String get topNavSearchDescTransactions =>
      'ادائیگی کے لین دین کا جائزہ لیں اور منظم کریں';

  @override
  String get topNavSearchDescSegregation =>
      'ادائیگیوں کی درجہ بندی اور ترتیب دیں';

  @override
  String get topNavSearchDescSplitCollect =>
      'مشترکہ اخراجات تقسیم کریں اور ادائیگیاں وصول کریں';

  @override
  String get topNavSearchTitleFinTools => 'مالیاتی ٹولز';

  @override
  String get topNavSearchDescFinTools =>
      'سمولیٹرز، مالیاتی منصوبے اور سرمایہ کاری کے ٹولز';

  @override
  String get topNavSearchDescPeople => 'لوگ، روابط اور متعلقہ ریکارڈز';

  @override
  String get topNavSearchDescTradingDocs => 'مالیاتی تعلیم اور ٹریڈنگ وسائل';

  @override
  String get topNavSearchTitlePld => 'پارٹنر لانچ ڈیسک';

  @override
  String get topNavSearchDescPld => 'پارٹنر لانچ ڈیسک — جلد آ رہا ہے';

  @override
  String get topNavSearchDescReferEarn => 'روابط کو مدعو اور ریفر کریں';

  @override
  String get topNavSearchDescSettings => 'اپنی ایپلیکیشن کی ترجیحات ترتیب دیں';

  @override
  String get topNavSearchDescHelp => 'مدد اور رہنمائی';

  @override
  String get acctMenuPrimaryToast =>
      'اکاؤنٹ کو بنیادی کے طور پر سیٹ کر دیا گیا ہے۔';

  @override
  String get acctMenuMakePrimary => 'بنیادی بنائیں';

  @override
  String get acctMenuManageAccount => 'اپنے اکاؤنٹ کا نظم کریں';

  @override
  String get acctMenuManageBranches => 'شاخوں کا نظم کریں';

  @override
  String get acctMenuManageSubIds => 'SubIDs کا نظم کریں';

  @override
  String get acctMenuAddAnother => 'ایک اور اکاؤنٹ شامل کریں';

  @override
  String get acctMenuSignOutAll => 'تمام اکاؤنٹس سے سائن آؤٹ کریں';

  @override
  String get acctMenuSignOut => 'سائن آؤٹ';

  @override
  String get dashSubtitle =>
      'اپنے ذاتی مالیات اور آپریشنل انٹیلی جنس کی نگرانی کریں۔';

  @override
  String get dashAllTime => 'ہر وقت';

  @override
  String get dashCalendar => 'کیلنڈر';

  @override
  String get dashCustomiseDashboard => 'ڈیش بورڈ حسب ضرورت بنائیں';

  @override
  String get dashCustomize => 'حسب ضرورت';

  @override
  String get dashFromLabel => 'سے:';

  @override
  String get dashToLabel => 'تک:';

  @override
  String get dashIncomeRecorded => 'درج شدہ آمدنی';

  @override
  String get dashRecordedSpend => 'درج شدہ خرچ';

  @override
  String get dashSafeToSpend => 'خرچ کرنے کے لیے محفوظ';

  @override
  String get dashDeficitBalance => 'خسارے کا بیلنس';

  @override
  String get dashActiveInvestmentsUpper => 'فعال\nسرمایہ کاری';

  @override
  String get dashPortfolioValue => 'پورٹ فولیو قدر';

  @override
  String get dashActivePeopleUpper => 'فعال افراد';

  @override
  String dashContactsCount(int count) {
    return '$count روابط';
  }

  @override
  String get dashSavedContacts => 'محفوظ شدہ روابط';

  @override
  String get dashActiveSegregationsUpper => 'فعال\nتقسیمات';

  @override
  String dashRecordsCount(int count) {
    return '$count ریکارڈز';
  }

  @override
  String get dashActiveGoals => 'فعال اہداف';

  @override
  String get dashQuickActionCenter => 'فوری ایکشن سینٹر';

  @override
  String get dashManage => 'نظم کریں';

  @override
  String get dashManageShortcuts => 'شارٹ کٹس منظم کریں';

  @override
  String get dashFinancialInsights => 'مالیاتی بصیرت';

  @override
  String get dashAddCards => 'کارڈز شامل کریں';

  @override
  String dashIncomeVsExpenseActivity(int year) {
    return '$year کے لیے ماہانہ آمدنی اور اخراجات کی سرگرمی۔';
  }

  @override
  String dashNoMatchingTransactionsYear(int year) {
    return '$year کے لیے کوئی مماثل لین دین نہیں۔';
  }

  @override
  String dashIncShort(String amount) {
    return 'آمدنی: $amount';
  }

  @override
  String dashExpShort(String amount) {
    return 'خرچ: $amount';
  }

  @override
  String get dashActiveWalletsUpper => 'فعال والٹس';

  @override
  String dashEstablishedCount(int count) {
    return '$count قائم شدہ';
  }

  @override
  String get dashTargetSavedUpper => 'ہدف کی بچت';

  @override
  String get dashSummaryKpiCards => 'خلاصہ KPI کارڈز';

  @override
  String get dashIncomeVsExpenseChart => 'آمدنی بمقابلہ اخراجات چارٹ';

  @override
  String get dashFundSegregationCard => 'فنڈ تقسیم کارڈ';

  @override
  String get dashConfigureQuickActions => 'فوری کارروائیاں ترتیب دیں';

  @override
  String get dashConfigureQuickActionsSub =>
      'اپنے سب سے زیادہ استعمال ہونے والے ورک فلو کو براہ راست ڈیش بورڈ پر پن کریں۔';

  @override
  String get dashSaveConfiguration => 'ترتیب محفوظ کریں';

  @override
  String dashShortcutsActiveCount(int active, int total) {
    return '$total میں سے $active شارٹ کٹس فعال';
  }

  @override
  String dashActiveCountShort(int active, int total) {
    return '$total میں سے $active فعال';
  }

  @override
  String get dashSelectAll => 'سب منتخب کریں';

  @override
  String get dashDeselectAll => 'سب کی شمولیت ختم کریں';

  @override
  String get dashScNewInvoice => 'نیا انوائس';

  @override
  String get dashScSalesOrders => 'فروخت کے آرڈرز';

  @override
  String get dashScAddProduct => 'پروڈکٹ شامل کریں';

  @override
  String get dashScPosBilling => 'POS بلنگ';

  @override
  String get dashScAttendance => 'حاضری';

  @override
  String get dashScSuppliers => 'سپلائرز';

  @override
  String get dashScAddCustomer => 'کسٹمر شامل کریں';

  @override
  String get dashScNewPurchasePo => 'نیا خریداری PO';

  @override
  String get dashScStaffClaim => 'اسٹاف کلیم';

  @override
  String get dashScOnboardStaff => 'اسٹاف شامل کریں';

  @override
  String get dashScGstRecords => 'GST ریکارڈز';

  @override
  String get dashScMarketingHub => 'مارکیٹنگ ہب';

  @override
  String get dashScPurchaseBills => 'خریداری کے بل';

  @override
  String get dashScNewPurchaseBill => 'نیا خریداری بل';

  @override
  String get dashScPurchaseReturns => 'خریداری واپسی';

  @override
  String get dashScNewPurchaseReturn => 'نئی خریداری واپسی';

  @override
  String get dashScSalesReturns => 'فروخت واپسی';

  @override
  String get dashScStockManagement => 'اسٹاک مینجمنٹ';

  @override
  String get dashScGodownWarehouse => 'گودام/ویئر ہاؤس';

  @override
  String get dashScBarcodeGenerator => 'بارکوڈ جنریٹر';

  @override
  String get dashScPaymentsLedger => 'ادائیگیوں کا لیجر';

  @override
  String get dashScCompanyWallet => 'کمپنی والٹ';

  @override
  String get dashScLoyaltyRewards => 'لائلٹی انعامات';

  @override
  String get dashScStaffPayroll => 'اسٹاف پے رول';

  @override
  String get dashScDoubleEntry => 'ڈبل انٹری اکاؤنٹنگ';

  @override
  String get dashScDeliveryChallan => 'ڈیلیوری چالان';

  @override
  String get dashScThemeCustomization => 'تھیم حسب ضرورت';

  @override
  String get dashCardFinancialOverviewDesc =>
      'بجٹ کے مقابلے بیلنس، کیش فلو اور اخراجات کے گیج میٹرز۔';

  @override
  String get dashCardBalanceTrend => 'بیلنس کا رجحان';

  @override
  String get dashCardBalanceTrendDesc =>
      'پچھلے دورانیے کے موازنہ کے ساتھ اکاؤنٹ بیلنس کا رجحان۔';

  @override
  String get dashCardExpensesStructure => 'اخراجات کی ساخت';

  @override
  String get dashCardExpensesStructureDesc =>
      'زمرہ جات اور فیصد کے لحاظ سے کل اخراجات کی تفصیل۔';

  @override
  String get dashCardCashFlowTrend => 'کیش فلو کا رجحان';

  @override
  String get dashCardCashFlowTrendDesc =>
      'آمدنی، اخراجات اور خالص کیش فلو کا موازنہ کرنے والا چارٹ۔';

  @override
  String get dashCardExpCatTrend => 'خرچ کی قسم کا رجحان';

  @override
  String get dashCardExpCatTrendDesc =>
      'اخراجات کے زمروں میں تاریخ کے لحاظ سے خرچ دکھانے والا چارٹ۔';

  @override
  String get dashCardNatureOfSpending => 'خرچ کی نوعیت';

  @override
  String get dashCardNatureOfSpendingDesc =>
      'لازمی، ضرورت اور خواہش کے مطابق اخراجات کا تجزیہ کریں۔';

  @override
  String get dashCardLastRecords => 'حالیہ ریکارڈز';

  @override
  String get dashCardLastRecordsDesc =>
      'تاریخ اور وقت کے لحاظ سے ترتیب دی گئی تازہ ترین آمدنی اور اخراجات۔';

  @override
  String get dashCardDailyAllowance => 'روزانہ خرچ الاؤنس';

  @override
  String get dashCardDailyAllowanceDesc =>
      'باقی ماہانہ بجٹ اور دنوں کی بنیاد پر روزانہ بجٹ الاؤنس۔';

  @override
  String get dashCardNoSpendStreak => 'بغیر خرچ کا تسلسل';

  @override
  String get dashCardNoSpendStreakDesc =>
      'بغیر خرچ کے مسلسل دنوں اور ہفتہ وار پیش رفت کو ٹریک کریں۔';

  @override
  String get dashCardUpcomingCommitments => 'آنے والی مالیاتی ذمہ داریاں';

  @override
  String get dashCardUpcomingCommitmentsDesc =>
      'زیر التواء بل، طے شدہ ادائیگیاں، تجدید اور قرض/EMI واجبات۔';

  @override
  String get dashCardSpendingCalendar => 'اخراجات کا کیلنڈر';

  @override
  String get dashCardSpendingCalendarDesc =>
      'روزانہ اخراجات کی شدت اور تفصیلات دکھانے والا ماہانہ کیلنڈر۔';

  @override
  String get dashCardSavingsRateDesc =>
      'منتخب مدت کے دوران بچت کی گئی آمدنی کا فیصد۔';

  @override
  String get dashAddAnalyticsCardsTitle => 'مالیاتی تجزیاتی کارڈز شامل کریں';

  @override
  String get dashAddAnalyticsCardsSub =>
      'اپنے ڈیش بورڈ میں شامل کرنے کے لیے وجیٹس منتخب کریں۔';

  @override
  String get dashAlreadyAdded => 'پہلے سے شامل ہے';

  @override
  String get dashSamplePreview => 'نمونہ پیش نظارہ';

  @override
  String dashCardsSelectedCount(int count) {
    return '$count کارڈز منتخب';
  }

  @override
  String get dashAddSelectedCards => 'منتخب کارڈز شامل کریں';

  @override
  String get dashSelectPeriod => 'مدت منتخب کریں';

  @override
  String get dash7Days => '7 دن';

  @override
  String get dash30Days => '30 دن';

  @override
  String get dash90Days => '90 دن';

  @override
  String get dashCurrentBalance => 'موجودہ بیلنس';

  @override
  String dashPrevAmount(String amount) {
    return 'پچھلا: $amount';
  }

  @override
  String get dashAvailableAccountBalance => 'دستیاب اکاؤنٹ بیلنس';

  @override
  String get dashIncomeAboveZero => 'آمدنی (صفر سے اوپر)';

  @override
  String get dashExpensesBelowZero => 'اخراجات (صفر سے نیچے)';

  @override
  String get dashNetCashFlow => 'خالص کیش فلو';

  @override
  String get dashNoRecordsFound =>
      'ابھی تک کوئی آمدنی یا اخراجات کا ریکارڈ نہیں ملا۔';

  @override
  String get dashNoMonthlyBudget =>
      'ابھی تک کوئی ماہانہ بجٹ ترتیب نہیں دیا گیا۔';

  @override
  String get dashSetBudget => 'بجٹ سیٹ کریں';

  @override
  String dashPerDayAmount(String amount) {
    return '$amount / دن';
  }

  @override
  String dashDaysLeftInclToday(int days) {
    return 'آج سمیت $days دن باقی';
  }

  @override
  String get dashBudget => 'بجٹ';

  @override
  String get dashSpent => 'خرچ شدہ';

  @override
  String get dashNext7D => 'اگلے 7 دن';

  @override
  String get dashNext15D => 'اگلے 15 دن';

  @override
  String get dashNext30D => 'اگلے 30 دن';

  @override
  String dashTotalColonAmount(String amount) {
    return 'کل: $amount';
  }

  @override
  String dashNoPendingCommitments(int days) {
    return 'اگلے $days دنوں میں کوئی زیر التواء ذمہ داری نہیں۔';
  }

  @override
  String get dashDuePrefix => 'واجب الادا';

  @override
  String get dashCurrentStreak => 'موجودہ تسلسل';

  @override
  String get dashLongest => 'سب سے طویل';

  @override
  String dashDaysCount(int days) {
    return '$days دن';
  }

  @override
  String get dashBasedOnRecordedExpenses => 'درج شدہ اخراجات کی بنیاد پر۔';

  @override
  String get dashHighestPrefix => 'سب سے زیادہ:';

  @override
  String dashNoSpendDaysCount(int days) {
    return 'بغیر خرچ کے دن: $days';
  }

  @override
  String get dashMust => 'لازمی';

  @override
  String get dashNeed => 'ضرورت';

  @override
  String get dashWant => 'خواہش';

  @override
  String get dashUnclassified => 'غیر درجہ بند';

  @override
  String get dashDayMon => 'پیر';

  @override
  String get dashDayTue => 'منگل';

  @override
  String get dashDayWed => 'بدھ';

  @override
  String get dashDayThu => 'جمعرات';

  @override
  String get dashDayFri => 'جمعہ';

  @override
  String get dashDaySat => 'ہفتہ';

  @override
  String get dashDaySun => 'اتوار';

  @override
  String get dashMonthJanShort => 'جنوری';

  @override
  String get dashMonthFebShort => 'فروری';

  @override
  String get dashMonthMarShort => 'مارچ';

  @override
  String get dashMonthAprShort => 'اپریل';

  @override
  String get dashMonthMayShort => 'مئی';

  @override
  String get dashMonthJunShort => 'جون';

  @override
  String get dashMonthJulShort => 'جولائی';

  @override
  String get dashMonthAugShort => 'اگست';

  @override
  String get dashMonthSepShort => 'ستمبر';

  @override
  String get dashMonthOctShort => 'اکتوبر';

  @override
  String get dashMonthNovShort => 'نومبر';

  @override
  String get dashMonthDecShort => 'دسمبر';

  @override
  String get subMobIndividualPlans => 'انفرادی پلانز';

  @override
  String get subMobTransparentPricingSub =>
      'شفاف سالانہ قیمت — شامل خصوصیات دیکھنے کے لیے کسی بھی پلان پر کلک کریں۔';

  @override
  String get subMobBadgeGetStarted => 'شروع کریں';

  @override
  String get subMobBadgeEveryday => 'روزمرہ مالیات';

  @override
  String get subMobBadgeSmartInv => 'سمارٹ سرمایہ کاری';

  @override
  String get subMobBadgePremium => 'پریمیم رسائی';

  @override
  String get subMobPerMoShort => '/ ماہ';

  @override
  String get subMobSave600 => 'سالانہ ₹600 بچائیں';

  @override
  String get subMobSave3600 => 'سالانہ ₹3,600 بچائیں';

  @override
  String get subMobSave4800 => 'سالانہ ₹4,800 بچائیں';

  @override
  String get subMobCalcBasicTitle => 'بنیادی مالیاتی کیلکولیٹرز';

  @override
  String get subMobCalcStdTitle => 'معیاری مالیاتی کیلکولیٹرز';

  @override
  String get subMobCalcAdvTitle => 'جدید مالیاتی کیلکولیٹرز';

  @override
  String get subMobCalcFullTitle => 'مالیاتی کیلکولیٹرز تک مکمل رسائی';

  @override
  String get subMobFree1 =>
      'ڈیش بورڈ، بجٹ پلانر اور بنیادی آمدنی/اخراجات ٹریکنگ';

  @override
  String get subMobFree2 => 'انویسٹمنٹ پورٹ فولیو اور بنیادی قرض کا نقشہ';

  @override
  String get subMobFree3 => 'مینوئل بل، تجدید اور ماہانہ مالیاتی رپورٹس';

  @override
  String get subMobFree4 => 'لامحدود لین دین، 2 مالیاتی گروپس اور 15 بل تقسیم';

  @override
  String get subMobFree6 => 'فنانشل پلانر اور 5 سیگریگیشن والٹس';

  @override
  String get subMobFree7 => '5 اسٹور لنکس اور معیاری ریفرل انعامات';

  @override
  String get subMobFree8 =>
      'بنیادی مالیاتی تجزیات، پوائنٹ ہسٹری، کیلنڈر، نوٹس، SSL/TLS اور بنیادی مدد';

  @override
  String get subMobStd1 =>
      'ڈیش بورڈ، بجٹ پلانر اور مکمل آمدنی/اخراجات کا انتظام';

  @override
  String get subMobStd2 => '5 سرمایہ کاری موازنہ اور قرض سنوبال تجزیہ';

  @override
  String get subMobStd3 => 'مینوئل بل، تجدید، پوائنٹ ہسٹری اور وارنٹی والٹ';

  @override
  String get subMobStd4 => 'کسٹم رپورٹس، ڈیٹا ایکسپورٹ اور 2 بینک اکاؤنٹس';

  @override
  String get subMobStd5 => '15 مالیاتی گروپس اور لامحدود بل تقسیم';

  @override
  String get subMobStd7 => 'فنانشل پلانر اور 15 سیگریگیشن والٹس';

  @override
  String get subMobStd8 =>
      'FIN-PRO پیش نظارہ، مالیاتی ٹولز اور آڈیٹر دعوت نامے';

  @override
  String get subMobStd9 => '10 اسٹور لنکس اور 1.5x ریفرل انعامات';

  @override
  String get subMobStd10 =>
      'معیاری مالیاتی تجزیات، کیلنڈر، نوٹس، اشتہارات سے پاک رسائی، SSL/TLS اور ترجیحی مدد';

  @override
  String get subMobGro1 =>
      'مالیاتی ڈیش بورڈ، بجٹ پلانر، آمدنی، اخراجات اور تقسیم کے اہداف';

  @override
  String get subMobGro2 => '10 سرمایہ کاری موازنہ اور جدید قرض کا نقشہ';

  @override
  String get subMobGro3 => 'قرض سنوبال اور ایوالانچ حکمت عملی';

  @override
  String get subMobGro4 =>
      'خودکار بل، تجدید، وارنٹی والٹ اور SpendWise (3 مصنوعات تک)';

  @override
  String get subMobGro5 => 'جدید رپورٹس، CA ٹیکس پیک اور پوائنٹ ہسٹری ایکسپورٹ';

  @override
  String get subMobGro6 => 'مینوئل مطابقت، 5 بینک اکاؤنٹس اور کم بیلنس الرٹس';

  @override
  String get subMobGro7 => 'منسلک افراد کا نیٹ ورک، لامحدود گروپس اور بل تقسیم';

  @override
  String get subMobGro9 => 'فنانشل پلانر اور لامحدود سیگریگیشن والٹس';

  @override
  String get subMobGro10 => 'مکمل FIN-PRO، مالیاتی ٹولز اور آڈیٹر دعوت نامے';

  @override
  String get subMobGro11 =>
      '20 اسٹور لنکس اور ڈیل کریڈٹس کے ساتھ 2x ریفرل انعامات';

  @override
  String get subMobGro12 =>
      'جدید مالیاتی تجزیات، کیلنڈر، نوٹس، اشتہارات سے پاک رسائی، SSL/TLS اور مخصوص مدد';

  @override
  String get subMobEli1 => 'مکمل مالیاتی ڈیش بورڈ اور بجٹ پلانر';

  @override
  String get subMobEli2 => 'مکمل آمدنی اور اخراجات کا انتظام';

  @override
  String get subMobEli3 => 'لامحدود سرمایہ کاری موازنہ اور تقسیم کے اہداف';

  @override
  String get subMobEli4 => 'مکمل قرض مینجمنٹ اور قرض ادائیگی پلانر';

  @override
  String get subMobEli5 => 'خودکار بل، تجدید اور وارنٹی والٹ';

  @override
  String get subMobEli6 => 'مکمل SpendWise رسائی';

  @override
  String get subMobEli7 => 'جدید مالیاتی رپورٹس، CA ٹیکس پیک اور ڈیٹا ایکسپورٹ';

  @override
  String get subMobEli8 => 'آٹو مطابقت، بلک واؤچر آڈٹ اور 10 بینک اکاؤنٹس';

  @override
  String get subMobEli9 => 'مکمل افراد کا نیٹ ورک اور لامحدود مالیاتی گروپس';

  @override
  String get subMobEli10 =>
      'دستاویز اپ لوڈ اور یاددہانیوں کے ساتھ لامحدود اسپلٹ اینڈ کلیکٹ';

  @override
  String get subMobEli13 =>
      'مکمل FIN-PRO، مالیاتی ٹولز، دستاویز ڈاؤن لوڈ اور آڈیٹر دعوت نامے';

  @override
  String get subMobEli14 =>
      'لامحدود اسٹور لنکس اور ڈیل کریڈٹس کے ساتھ 3x ریفرل انعامات';

  @override
  String get subMobEli15 =>
      'تمام مالیاتی تجزیاتی کارڈز، پوائنٹ ہسٹری، کیلنڈر، نوٹس، اشتہارات سے پاک رسائی، SSL/TLS اور مخصوص مدد';

  @override
  String get subMobCalcBasicSalary => 'بنیادی تنخواہ کیلکولیٹر';

  @override
  String get subMobCalcBasicDaily => 'بنیادی روزانہ مالیاتی کیلکولیٹرز';

  @override
  String get subMobCalcStdDaily => 'معیاری روزانہ مالیاتی کیلکولیٹرز';

  @override
  String get subMobCalcAdvDaily => 'جدید روزانہ مالیاتی کیلکولیٹرز';

  @override
  String get subMobCalcAdvTaxSalary => 'جدید ٹیکس اور تنخواہ کیلکولیٹرز';

  @override
  String get subMobCalcHomeAfford => 'گھر خریدنے کی استطاعت';

  @override
  String get subMobCalcLoanPrepay => 'قرض کی پیشگی ادائیگی';

  @override
  String get subMobCalcLumpsum => 'یکمشت';

  @override
  String get subMobCalcInflation => 'مہنگائی کا اثر';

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
  String get profManageAccount => 'اکاؤنٹ کا نظم کریں';

  @override
  String get profSignOutThisAccount => 'اس اکاؤنٹ سے سائن آؤٹ کریں';

  @override
  String get profSignOutThisConfirm =>
      'کیا آپ واقعی اس اکاؤنٹ سے سائن آؤٹ کرنا چاہتے ہیں؟';

  @override
  String get profSignedOutSuccess => 'کامیابی سے سائن آؤٹ ہو گیا۔';

  @override
  String get profSignOutAllTitle => 'تمام اکاؤنٹس سے سائن آؤٹ کریں؟';

  @override
  String get profSignOutAllConfirm =>
      'کیا آپ واقعی تمام منسلک اکاؤنٹس سے سائن آؤٹ کرنا چاہتے ہیں؟';

  @override
  String get profSignOutAllBtn => 'سب سائن آؤٹ کریں';

  @override
  String get profSignedOutAllSuccess => 'تمام اکاؤنٹس سے سائن آؤٹ ہو گیا۔';

  @override
  String get profLocationIndia => 'IN بھارت';

  @override
  String get profEnterpriseCoreFooter => 'CLIKS v2.4.0 • انٹرپرائز کور';

  @override
  String get profAddAccount => 'اکاؤنٹ شامل کریں';

  @override
  String get profSignInBeta => 'اپنے BETA اکاؤنٹ سے سائن ان کریں۔';

  @override
  String get profSignIn => 'سائن ان';

  @override
  String get profCreateAccount => 'اکاؤنٹ بنائیں';

  @override
  String get profCreateAccountSub => 'ذاتی، چائلڈ یا کاروباری اکاؤنٹ';

  @override
  String get profSecurityProtocolsUpper => 'سیکیورٹی پروٹوکولز';

  @override
  String get profTwoFactorSoon => 'دو عنصری توثیق (جلد آ رہا ہے)';

  @override
  String get profTwoFactorSub =>
      'ڈبل لیئر MFA فی الحال پلیٹ فارم پر دستیاب نہیں ہے';

  @override
  String get profBiometricLogin => 'بایومیٹرک ہارڈویئر لاگ ان';

  @override
  String get profBiometricSub => 'FaceID / TouchID سے ان لاک کریں';

  @override
  String get profUpdateCorpPassword => 'کارپوریٹ پاس ورڈ اپ ڈیٹ کریں';

  @override
  String get profUpdateCorpPasswordSub =>
      'رسائی کی اسناد محفوظ طریقے سے تبدیل کریں';

  @override
  String get profNotifsPrefsUpper => 'اطلاعات اور ترجیحات';

  @override
  String get profSmsGateway => 'SMS ریئل ٹائم گیٹ وے';

  @override
  String get profSmsGatewaySub => 'SMS کے ذریعے اکاؤنٹنگ کی تصدیق حاصل کریں';

  @override
  String get profEmailReportsSync => 'ای میل رپورٹس مطابقت پذیری';

  @override
  String get profEmailReportsSyncSub => 'ماہانہ مطابقت پذیری حاصل کریں';

  @override
  String get profDirectPushNotifs => 'براہ راست پش اطلاعات';

  @override
  String get profDirectPushNotifsSub => 'انوائس تصفیہ کے لیے فوری الرٹس';

  @override
  String get profSystemSupportUpper => 'سسٹم اور مدد';

  @override
  String get profSettingsSub => 'ترتیبات اور ایپ کی سیٹنگز کا نظم کریں';

  @override
  String get profHelpSub => 'سوالات دیکھیں اور مدد سے رابطہ کریں';

  @override
  String get profNotSignedIn => 'سائن ان نہیں ہے';

  @override
  String get profIdentityAccessControl => 'شناخت اور رسائی کنٹرول';

  @override
  String get profSuperAdminUpper => 'سپر ایڈمن';

  @override
  String get profLinkedProfiles => 'منسلک پروفائلز';

  @override
  String profActiveCount(int count) {
    return '$count فعال';
  }

  @override
  String get profSecurityTier => 'سیکیورٹی درجہ';

  @override
  String get profBiometricEnforced => 'بایومیٹرک نافذ';

  @override
  String get profStandardAuth => 'معیاری تصدیق';

  @override
  String get profTerritoryNode => 'علاقائی نوڈ';

  @override
  String get profIndiaNode => 'بھارت (IN)';

  @override
  String get profHideProfiles => 'پروفائلز چھپائیں';

  @override
  String get profSwitchProfile => 'پروفائل تبدیل کریں';

  @override
  String get profAvailableProfiles => 'دستیاب شناختی پروفائلز';

  @override
  String get profNewProfile => 'نیا پروفائل';

  @override
  String get profCreatedOn => 'تخلیق کی تاریخ';

  @override
  String get profSignOutSessionSub =>
      'اپنے فعال کارپوریٹ سیشن سے سائن آؤٹ کریں';

  @override
  String get profTerminateSessionTitle => 'سیشن ختم کریں؟';

  @override
  String get profTerminateSessionBody =>
      'کیا آپ واقعی فعال کاروباری سیشن سے منقطع ہونا چاہتے ہیں؟';

  @override
  String get profTerminateBtn => 'ختم کریں';

  @override
  String get profTerminateSecureSession => 'محفوظ سیشن ختم کریں';

  @override
  String get profCurrentPassword => 'موجودہ پاس ورڈ';

  @override
  String get profEnterCurrentPassword => 'موجودہ پاس ورڈ درج کریں';

  @override
  String get profNewPassword => 'نیا پاس ورڈ';

  @override
  String get profEnterNewPassword => 'نیا محفوظ پاس ورڈ درج کریں';

  @override
  String get profUpdateBtn => 'اپ ڈیٹ کریں';
}
