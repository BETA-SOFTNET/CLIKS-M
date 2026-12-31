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
  String get booksCustomiseDashboard => 'ڈیش بورڈ حسب ضرورت بنائیں';

  @override
  String get booksQuickActionCenter => 'فوری عمل مرکز';

  @override
  String get booksIncomeVsExpense => 'آمدنی بمقابلہ اخراجات';

  @override
  String get booksFundSegregation => 'فنڈ تقسیم';

  @override
  String get plannerTitle => 'ادائیگی پلانر';

  @override
  String get plannerTabPaymentPlanner => 'ادائیگی پلانر';

  @override
  String get plannerTabMyPlans => 'میرے منصوبے';

  @override
  String get plannerSchedulePayment => 'ادائیگی طے کریں';

  @override
  String get plannerFilterAll => 'سب';

  @override
  String get plannerFilterSend => 'بھیجیں';

  @override
  String get plannerFilterReceived => 'موصول';

  @override
  String get splitTitle => 'تقسیم اور وصولی';

  @override
  String get splitCreateNew => 'تقسیم بنائیں';

  @override
  String get splitNoGroups => 'ابھی تک کوئی تقسیم گروپ نہیں ہے۔';

  @override
  String get segregationTitle => 'فنڈ تقسیم';

  @override
  String get segregationSetupWallet => 'ہدف والیٹ سیٹ کریں';

  @override
  String get segregationAddFunds => 'فنڈ شامل کریں';

  @override
  String get segregationClaimGoal => 'ہدف حاصل کریں';

  @override
  String get segregationNoWallets => 'ابھی تک کوئی ہدف والیٹ نہیں ہے۔';

  @override
  String get transactionTitle => 'لین دین';

  @override
  String get transactionTabReceivables => 'وصول طلب';

  @override
  String get transactionTabPayables => 'واجب الادا';

  @override
  String get transactionTabRegisters => 'رجسٹرز';

  @override
  String get transactionTabOverdue => 'زائد المیعاد';

  @override
  String get transactionAddTitle => 'لین دین شامل کریں';

  @override
  String get transactionReceivePayment => 'ادائیگی وصول کریں';

  @override
  String get transactionPaySupplier => 'سپلائر کو ادا کریں';

  @override
  String get peopleAddContact => 'رابطہ شامل کریں';

  @override
  String get peopleLogTransaction => 'لین دین درج کریں';

  @override
  String get peopleToReceive => 'وصول کرنا ہے';

  @override
  String get peopleToPay => 'ادا کرنا ہے';

  @override
  String get peopleTabContacts => 'رابطے';

  @override
  String get peopleTabGroups => 'مالی گروپس';

  @override
  String get peopleTabRequests => 'درخواستیں';

  @override
  String get peopleTabGlobalLedger => 'عالمی کھاتہ';

  @override
  String get peoplePendingRequest => 'زیر التواء درخواست';

  @override
  String get peopleEnrollNewContact => 'نیا رابطہ شامل کریں';

  @override
  String get peopleFullName => 'پورا نام *';

  @override
  String get peopleNetworkRole => 'نیٹ ورک کردار';

  @override
  String get peopleCompanyLabel => 'کمپنی کا نام';

  @override
  String get peoplePhoneContact => 'فون نمبر *';

  @override
  String get peopleEmailAddress => 'ای میل (bnxmail) *';

  @override
  String get peopleCreateContactNode => 'رابطہ بنائیں';

  @override
  String get peopleNewFinancialGroup => 'نیا مالی گروپ';

  @override
  String get peopleGroupTitle => 'گروپ کا عنوان *';

  @override
  String get peopleGroupModel => 'گروپ مالی ماڈل';

  @override
  String get peopleCreateGroup => 'گروپ بنائیں';

  @override
  String get peopleOpenLedger => 'کھاتہ کھولیں';

  @override
  String get peopleContributed => 'تعاون';

  @override
  String get peopleExpenses => 'اخراجات';

  @override
  String get falcSubtitle =>
      'اپنی ذاتی مالیات کا حساب لگائیں، موازنہ کریں اور منصوبہ بندی کریں۔';

  @override
  String get falcReset => 'ری سیٹ';

  @override
  String get falcExportCsv => 'CSV برآمد کریں';

  @override
  String get falcPrint => 'پرنٹ کریں';

  @override
  String get falcNormalDownload => 'عام ڈاؤن لوڈ';

  @override
  String get falcPasswordProtectedDownload => 'پاس ورڈ سے محفوظ ڈاؤن لوڈ';

  @override
  String get falcSetPassword => 'پاس ورڈ سیٹ کریں *';

  @override
  String get falcConfirmPassword => 'پاس ورڈ کی تصدیق کریں *';

  @override
  String get falcSecureDownload => 'محفوظ ڈاؤن لوڈ';

  @override
  String get reportTitle => 'مالی رپورٹس';

  @override
  String get reportMonthly => 'ماہانہ رپورٹ';

  @override
  String get reportIncomeExpenses => 'آمدنی اور اخراجات';

  @override
  String get reportIncomeStatement => 'آمدنی کا بیان';

  @override
  String get reportExpenseStatement => 'اخراجات کا بیان';

  @override
  String get purchaseSubtitle =>
      'اپنے خریداری بل، اسٹور کے لحاظ سے لائلٹی بیلنس اور وارنٹی مصنوعات ایک جگہ ٹریک کریں۔';

  @override
  String get purchaseActiveIntegrations => 'فعال اسٹور انضمام';

  @override
  String get purchaseRequestedByMerchant => 'تاجر کی درخواست';

  @override
  String get purchaseAccept => 'قبول کریں';

  @override
  String get purchaseReject => 'مسترد کریں';

  @override
  String get purchaseLoyaltyPoints => 'لائلٹی پوائنٹس';

  @override
  String get purchaseAvailableBalance => 'دستیاب بیلنس';

  @override
  String get purchaseLifetimeEarned => 'کل کمائے گئے';

  @override
  String get purchaseTotalRedeemed => 'کل استعمال شدہ';

  @override
  String get purchaseLinkStore => 'اسٹور لنک کریں';

  @override
  String get purchaseTabStoreBalances => 'اسٹور پوائنٹس اور بیلنس';

  @override
  String get purchaseTabPointLedger => 'پوائنٹ ہسٹری کھاتہ';

  @override
  String get purchaseTabInvoices => 'خریداری انوائسز';

  @override
  String get purchaseTabWarranty => 'وارنٹی مصنوعات';

  @override
  String get purchaseNoStoreLoyalty => 'کوئی اسٹور لائلٹی پوائنٹس نہیں ملے';

  @override
  String get purchaseViewItems => 'آئٹمز دیکھیں >';

  @override
  String get purchaseSearchInvoice => 'انوائس # تلاش کریں...';

  @override
  String get purchaseFilterByShop => 'دکان کے مطابق فلٹر کریں';

  @override
  String get purchaseAllAccounts => 'تمام اکاؤنٹس';
}
