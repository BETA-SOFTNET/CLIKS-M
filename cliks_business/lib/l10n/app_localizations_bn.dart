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
  String get booksCustomiseDashboard => 'ড্যাশবোর্ড কাস্টমাইজ করুন';

  @override
  String get booksQuickActionCenter => 'দ্রুত অ্যাকশন কেন্দ্র';

  @override
  String get booksIncomeVsExpense => 'আয় বনাম ব্যয়';

  @override
  String get booksFundSegregation => 'তহবিল বিভাজন';

  @override
  String get plannerTitle => 'পেমেন্ট প্ল্যানার';

  @override
  String get plannerTabPaymentPlanner => 'পেমেন্ট প্ল্যানার';

  @override
  String get plannerTabMyPlans => 'আমার পরিকল্পনা';

  @override
  String get plannerSchedulePayment => 'পেমেন্ট নির্ধারণ করুন';

  @override
  String get plannerFilterAll => 'সব';

  @override
  String get plannerFilterSend => 'পাঠান';

  @override
  String get plannerFilterReceived => 'প্রাপ্ত';

  @override
  String get splitTitle => 'স্প্লিট ও কালেক্ট';

  @override
  String get splitCreateNew => 'স্প্লিট তৈরি করুন';

  @override
  String get splitNoGroups => 'এখনও কোনো স্প্লিট গ্রুপ নেই।';

  @override
  String get segregationTitle => 'তহবিল বিভাজন';

  @override
  String get segregationSetupWallet => 'লক্ষ্য ওয়ালেট সেট করুন';

  @override
  String get segregationAddFunds => 'তহবিল যোগ করুন';

  @override
  String get segregationClaimGoal => 'লক্ষ্য দাবি করুন';

  @override
  String get segregationNoWallets => 'এখনও কোনো লক্ষ্য ওয়ালেট নেই।';

  @override
  String get transactionTitle => 'লেনদেন';

  @override
  String get transactionTabReceivables => 'প্রাপ্য';

  @override
  String get transactionTabPayables => 'প্রদেয়';

  @override
  String get transactionTabRegisters => 'রেজিস্টার';

  @override
  String get transactionTabOverdue => 'বকেয়া';

  @override
  String get transactionAddTitle => 'লেনদেন যোগ করুন';

  @override
  String get transactionReceivePayment => 'পেমেন্ট গ্রহণ করুন';

  @override
  String get transactionPaySupplier => 'সরবরাহকারীকে পরিশোধ করুন';

  @override
  String get peopleAddContact => 'যোগাযোগ যোগ করুন';

  @override
  String get peopleLogTransaction => 'লেনদেন নথিভুক্ত করুন';

  @override
  String get peopleToReceive => 'পাওনা';

  @override
  String get peopleToPay => 'দেনা';

  @override
  String get peopleTabContacts => 'যোগাযোগ';

  @override
  String get peopleTabGroups => 'আর্থিক গ্রুপ';

  @override
  String get peopleTabRequests => 'অনুরোধ';

  @override
  String get peopleTabGlobalLedger => 'গ্লোবাল লেজার';

  @override
  String get peoplePendingRequest => 'অপেক্ষমান অনুরোধ';

  @override
  String get peopleEnrollNewContact => 'নতুন যোগাযোগ যোগ করুন';

  @override
  String get peopleFullName => 'পুরো নাম *';

  @override
  String get peopleNetworkRole => 'নেটওয়ার্ক ভূমিকা';

  @override
  String get peopleCompanyLabel => 'কোম্পানির নাম';

  @override
  String get peoplePhoneContact => 'ফোন নম্বর *';

  @override
  String get peopleEmailAddress => 'ই-মেইল (bnxmail) *';

  @override
  String get peopleCreateContactNode => 'যোগাযোগ তৈরি করুন';

  @override
  String get peopleNewFinancialGroup => 'নতুন আর্থিক গ্রুপ';

  @override
  String get peopleGroupTitle => 'গ্রুপের শিরোনাম *';

  @override
  String get peopleGroupModel => 'গ্রুপ আর্থিক মডেল';

  @override
  String get peopleCreateGroup => 'গ্রুপ তৈরি করুন';

  @override
  String get peopleOpenLedger => 'লেজার খুলুন';

  @override
  String get peopleContributed => 'অবদান';

  @override
  String get peopleExpenses => 'ব্যয়';

  @override
  String get falcSubtitle =>
      'আপনার ব্যক্তিগত অর্থ গণনা, তুলনা এবং পরিকল্পনা করুন।';

  @override
  String get falcReset => 'রিসেট';

  @override
  String get falcExportCsv => 'CSV রপ্তানি';

  @override
  String get falcPrint => 'প্রিন্ট';

  @override
  String get falcNormalDownload => 'সাধারণ ডাউনলোড';

  @override
  String get falcPasswordProtectedDownload => 'পাসওয়ার্ড সুরক্ষিত ডাউনলোড';

  @override
  String get falcSetPassword => 'পাসওয়ার্ড সেট করুন *';

  @override
  String get falcConfirmPassword => 'পাসওয়ার্ড নিশ্চিত করুন *';

  @override
  String get falcSecureDownload => 'সুরক্ষিত ডাউনলোড';

  @override
  String get reportTitle => 'আর্থিক রিপোর্ট';

  @override
  String get reportMonthly => 'মাসিক রিপোর্ট';

  @override
  String get reportIncomeExpenses => 'আয় ও ব্যয়';

  @override
  String get reportIncomeStatement => 'আয় বিবরণী';

  @override
  String get reportExpenseStatement => 'ব্যয় বিবরণী';

  @override
  String get purchaseSubtitle =>
      'এক জায়গায় আপনার ক্রয় বিল, স্টোর অনুযায়ী লয়ালটি ব্যালেন্স এবং ওয়ারেন্টি পণ্য ট্র্যাক করুন।';

  @override
  String get purchaseActiveIntegrations => 'সক্রিয় স্টোর সংযোগ';

  @override
  String get purchaseRequestedByMerchant => 'ব্যবসায়ীর অনুরোধ';

  @override
  String get purchaseAccept => 'গ্রহণ করুন';

  @override
  String get purchaseReject => 'প্রত্যাখ্যান করুন';

  @override
  String get purchaseLoyaltyPoints => 'লয়ালটি পয়েন্ট';

  @override
  String get purchaseAvailableBalance => 'উপলব্ধ ব্যালেন্স';

  @override
  String get purchaseLifetimeEarned => 'মোট অর্জিত';

  @override
  String get purchaseTotalRedeemed => 'মোট ব্যবহৃত';

  @override
  String get purchaseLinkStore => 'স্টোর লিঙ্ক করুন';

  @override
  String get purchaseTabStoreBalances => 'স্টোর পয়েন্ট ও ব্যালেন্স';

  @override
  String get purchaseTabPointLedger => 'পয়েন্ট ইতিহাস লেজার';

  @override
  String get purchaseTabInvoices => 'ক্রয় চালান';

  @override
  String get purchaseTabWarranty => 'ওয়ারেন্টি পণ্য';

  @override
  String get purchaseNoStoreLoyalty =>
      'কোনো স্টোর লয়ালটি পয়েন্ট পাওয়া যায়নি';

  @override
  String get purchaseViewItems => 'আইটেম দেখুন >';

  @override
  String get purchaseSearchInvoice => 'চালান # খুঁজুন...';

  @override
  String get purchaseFilterByShop => 'দোকান অনুযায়ী ফিল্টার করুন';

  @override
  String get purchaseAllAccounts => 'সব অ্যাকাউন্ট';
}
