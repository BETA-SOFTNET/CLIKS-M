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
  String get peopleTitle => 'மக்கள் வலைப்பின்னல்';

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
  String get booksCustomiseDashboard => 'முகப்பைத் தனிப்பயனாக்கு';

  @override
  String get booksQuickActionCenter => 'விரைவு செயல் மையம்';

  @override
  String get booksIncomeVsExpense => 'வருமானம் vs செலவு';

  @override
  String get booksFundSegregation => 'நிதி பிரித்தல்';

  @override
  String get plannerTitle => 'கட்டணத் திட்டமிடுபவர்';

  @override
  String get plannerTabPaymentPlanner => 'கட்டணத் திட்டமிடுபவர்';

  @override
  String get plannerTabMyPlans => 'என் திட்டங்கள்';

  @override
  String get plannerSchedulePayment => 'கட்டணத்தைத் திட்டமிடு';

  @override
  String get plannerFilterAll => 'அனைத்தும்';

  @override
  String get plannerFilterSend => 'அனுப்பு';

  @override
  String get plannerFilterReceived => 'பெறப்பட்டது';

  @override
  String get splitTitle => 'பகிர்ந்து வசூலிக்கவும்';

  @override
  String get splitCreateNew => 'பகிர்வை உருவாக்கு';

  @override
  String get splitNoGroups => 'பகிர்வு குழுக்கள் இன்னும் இல்லை.';

  @override
  String get segregationTitle => 'நிதி பிரித்தல்';

  @override
  String get segregationSetupWallet => 'இலக்கு பணப்பையை அமை';

  @override
  String get segregationAddFunds => 'நிதி சேர்க்கவும்';

  @override
  String get segregationClaimGoal => 'இலக்கைப் பெறு';

  @override
  String get segregationNoWallets => 'இலக்கு பணப்பைகள் இன்னும் இல்லை.';

  @override
  String get transactionTitle => 'பரிவர்த்தனைகள்';

  @override
  String get transactionTabReceivables => 'வரவேண்டியவை';

  @override
  String get transactionTabPayables => 'செலுத்தவேண்டியவை';

  @override
  String get transactionTabRegisters => 'பதிவேடுகள்';

  @override
  String get transactionTabOverdue => 'காலாவதியானது';

  @override
  String get transactionAddTitle => 'பரிவர்த்தனை சேர்க்கவும்';

  @override
  String get transactionReceivePayment => 'கட்டணம் பெறுக';

  @override
  String get transactionPaySupplier => 'சப்ளையருக்குச் செலுத்துக';

  @override
  String get peopleAddContact => 'தொடர்பு சேர்க்கவும்';

  @override
  String get peopleLogTransaction => 'பரிவர்த்தனையைப் பதிவு செய்';

  @override
  String get peopleToReceive => 'பெற வேண்டியது';

  @override
  String get peopleToPay => 'செலுத்த வேண்டியது';

  @override
  String get peopleTabContacts => 'தொடர்புகள்';

  @override
  String get peopleTabGroups => 'நிதிக் குழுக்கள்';

  @override
  String get peopleTabRequests => 'கோரிக்கைகள்';

  @override
  String get peopleTabGlobalLedger => 'பொதுப் பேரேடு';

  @override
  String get peoplePendingRequest => 'நிலுவை கோரிக்கை';

  @override
  String get peopleEnrollNewContact => 'புதிய தொடர்பைச் சேர்க்கவும்';

  @override
  String get peopleFullName => 'முழுப் பெயர் *';

  @override
  String get peopleNetworkRole => 'வலைப்பின்னல் பங்கு';

  @override
  String get peopleCompanyLabel => 'நிறுவனத்தின் பெயர்';

  @override
  String get peoplePhoneContact => 'தொலைபேசி எண் *';

  @override
  String get peopleEmailAddress => 'மின்னஞ்சல் (bnxmail) *';

  @override
  String get peopleCreateContactNode => 'தொடர்பை உருவாக்கு';

  @override
  String get peopleNewFinancialGroup => 'புதிய நிதிக் குழு';

  @override
  String get peopleGroupTitle => 'குழுவின் தலைப்பு *';

  @override
  String get peopleGroupModel => 'குழு நிதி மாதிரி';

  @override
  String get peopleCreateGroup => 'குழுவை உருவாக்கு';

  @override
  String get peopleOpenLedger => 'பேரேட்டைத் திற';

  @override
  String get peopleContributed => 'பங்களிப்பு';

  @override
  String get peopleExpenses => 'செலவுகள்';

  @override
  String get falcSubtitle =>
      'உங்கள் தனிப்பட்ட நிதியை கணக்கிட்டு, ஒப்பிட்டு திட்டமிடுங்கள்.';

  @override
  String get falcReset => 'மீட்டமை';

  @override
  String get falcExportCsv => 'CSV ஏற்றுமதி';

  @override
  String get falcPrint => 'அச்சிடு';

  @override
  String get falcNormalDownload => 'சாதாரண பதிவிறக்கம்';

  @override
  String get falcPasswordProtectedDownload =>
      'கடவுச்சொல் பாதுகாக்கப்பட்ட பதிவிறக்கம்';

  @override
  String get falcSetPassword => 'கடவுச்சொல் அமை *';

  @override
  String get falcConfirmPassword => 'கடவுச்சொல்லை உறுதிப்படுத்து *';

  @override
  String get falcSecureDownload => 'பாதுகாப்பான பதிவிறக்கம்';

  @override
  String get reportTitle => 'நிதி அறிக்கைகள்';

  @override
  String get reportMonthly => 'மாதாந்திர அறிக்கை';

  @override
  String get reportIncomeExpenses => 'வருமானம் & செலவுகள்';

  @override
  String get reportIncomeStatement => 'வருமான அறிக்கை';

  @override
  String get reportExpenseStatement => 'செலவு அறிக்கை';

  @override
  String get purchaseSubtitle =>
      'கடை வாரியான கொள்முதல் பில்கள், விசுவாசப் புள்ளிகள் மற்றும் உத்தரவாதப் பொருட்களை ஒரே இடத்தில் கண்காணிக்கவும்.';

  @override
  String get purchaseActiveIntegrations => 'செயலில் உள்ள கடை இணைப்புகள்';

  @override
  String get purchaseRequestedByMerchant => 'வணிகரால் கோரப்பட்டது';

  @override
  String get purchaseAccept => 'ஏற்கவும்';

  @override
  String get purchaseReject => 'நிராகரி';

  @override
  String get purchaseLoyaltyPoints => 'விசுவாசப் புள்ளிகள்';

  @override
  String get purchaseAvailableBalance => 'கிடைக்கும் இருப்பு';

  @override
  String get purchaseLifetimeEarned => 'மொத்தம் சம்பாதித்தது';

  @override
  String get purchaseTotalRedeemed => 'மொத்தம் பயன்படுத்தியது';

  @override
  String get purchaseLinkStore => 'கடையை இணை';

  @override
  String get purchaseTabStoreBalances => 'கடை புள்ளிகள் & இருப்பு';

  @override
  String get purchaseTabPointLedger => 'புள்ளி வரலாற்றுப் பேரேடு';

  @override
  String get purchaseTabInvoices => 'கொள்முதல் ரசீதுகள்';

  @override
  String get purchaseTabWarranty => 'உத்தரவாதப் பொருட்கள்';

  @override
  String get purchaseNoStoreLoyalty => 'கடை விசுவாசப் புள்ளிகள் இல்லை';

  @override
  String get purchaseViewItems => 'பொருட்களைக் காண்க >';

  @override
  String get purchaseSearchInvoice => 'ரசீது எண் தேடு...';

  @override
  String get purchaseFilterByShop => 'கடை மூலம் வடிகட்டு';

  @override
  String get purchaseAllAccounts => 'அனைத்து கணக்குகள்';
}
