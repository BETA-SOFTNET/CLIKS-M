// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'क्लिक्स';

  @override
  String get navBooks => 'बहीखाता';

  @override
  String get navPayments => 'भुगतान';

  @override
  String get navSocial => 'सोशल';

  @override
  String get navDashboard => 'डैशबोर्ड';

  @override
  String get navAccounts => 'खाते';

  @override
  String get navIncome => 'आय';

  @override
  String get navExpense => 'खर्च';

  @override
  String get navPurchases => 'खरीद';

  @override
  String get navFalc => 'फैल्क';

  @override
  String get navReport => 'रिपोर्ट';

  @override
  String get navSettings => 'सेटिंग्स';

  @override
  String get navHelpSupport => 'सहायता और समर्थन';

  @override
  String get navReferEarn => 'रेफर करें और कमाएं';

  @override
  String get navTransaction => 'लेन-देन';

  @override
  String get navSegregation => 'पृथक्करण';

  @override
  String get navSplitCollect => 'स्प्लिट और कलेक्ट';

  @override
  String get navPlanner => 'प्लैनर';

  @override
  String get navPeople => 'लोग';

  @override
  String get navProfile => 'प्रोफ़ाइल';

  @override
  String get navInventory => 'इन्वेंटरी';

  @override
  String get navFinPro => 'फिनप्रो';

  @override
  String get navSubscription => 'सदस्यता';

  @override
  String get navTradingDocs => 'ट्रेडिंग डॉक्स';

  @override
  String get navPartnerLaunch => 'पार्टनर लॉन्च';

  @override
  String get actionAddIncome => '+ आय जोड़ें';

  @override
  String get actionAddExpense => '+ खर्च जोड़ें';

  @override
  String get actionSaveChanges => 'परिवर्तन सहेजें';

  @override
  String get actionSaving => 'सहेजा जा रहा है…';

  @override
  String get actionCancel => 'रद्द करें';

  @override
  String get actionClose => 'बंद करें';

  @override
  String get actionRetry => 'पुनः प्रयास करें';

  @override
  String get actionEdit => 'संपादित करें';

  @override
  String get actionDelete => 'हटाएं';

  @override
  String get actionSyncData => 'डेटा सिंक करें';

  @override
  String get actionDownloadPdf => 'PDF डाउनलोड करें';

  @override
  String get settingsTitle => 'सेटिंग्स';

  @override
  String get settingsTabGeneral => 'सामान्य';

  @override
  String get settingsTabSecurity => 'सुरक्षा';

  @override
  String get settingsTabNotifications => 'सूचनाएं';

  @override
  String get settingsTabAppearance => 'दिखावट';

  @override
  String get settingsTabSubscription => 'सदस्यता';

  @override
  String get settingsAppSection => 'एप्लिकेशन सेटिंग्स';

  @override
  String get settingsLanguageLabel => 'भाषा';

  @override
  String get settingsDefaultCurrency => 'डिफ़ॉल्ट मुद्रा';

  @override
  String get settingsTimezone => 'समय क्षेत्र';

  @override
  String get settingsDateFormat => 'दिनांक प्रारूप';

  @override
  String get settingsNumberFormat => 'संख्या प्रारूप';

  @override
  String get settingsSavedSuccess => 'सेटिंग्स सफलतापूर्वक सहेजी गईं।';

  @override
  String get settingsSaveError =>
      'परिवर्तन सहेजे नहीं जा सके। कृपया पुनः प्रयास करें।';

  @override
  String get dashboardTitle => 'बुक्स कंसोल';

  @override
  String get dashboardTotalIncome => 'कुल आय';

  @override
  String get dashboardTotalExpense => 'कुल खर्च';

  @override
  String get dashboardNetBalance => 'शुद्ध शेष';

  @override
  String get purchasesTitle => 'खरीद और लॉयल्टी पॉइंट्स';

  @override
  String get purchasesNoRecords => 'इस खाते के लिए कोई खरीद नहीं मिली।';

  @override
  String get peopleTitle => 'पीपल नेटवर्क';

  @override
  String get notificationsTitle => 'सूचनाएं';

  @override
  String get notificationsEmpty => 'कोई नई सूचना नहीं है।';

  @override
  String get authSignIn => 'साइन इन करें';

  @override
  String get authSignUp => 'साइन अप करें';

  @override
  String get commonLoading => 'लोड हो रहा है…';

  @override
  String get commonSearchHint => 'खोजें…';

  @override
  String get falcDownloadDocument => 'दस्तावेज़ डाउनलोड करें';

  @override
  String itemCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आइटम',
      one: '1 आइटम',
      zero: 'कोई आइटम नहीं',
    );
    return '$_temp0';
  }

  @override
  String get booksCustomiseDashboard => 'डैशबोर्ड कस्टमाइज़ करें';

  @override
  String get booksQuickActionCenter => 'त्वरित कार्य केंद्र';

  @override
  String get booksIncomeVsExpense => 'आय बनाम खर्च';

  @override
  String get booksFundSegregation => 'फंड पृथक्करण';

  @override
  String get plannerTitle => 'भुगतान प्लैनर';

  @override
  String get plannerTabPaymentPlanner => 'भुगतान प्लैनर';

  @override
  String get plannerTabMyPlans => 'मेरी योजनाएं';

  @override
  String get plannerSchedulePayment => 'भुगतान शेड्यूल करें';

  @override
  String get plannerFilterAll => 'सभी';

  @override
  String get plannerFilterSend => 'भेजें';

  @override
  String get plannerFilterReceived => 'प्राप्त';

  @override
  String get splitTitle => 'स्प्लिट और कलेक्ट';

  @override
  String get splitCreateNew => 'स्प्लिट बनाएं';

  @override
  String get splitNoGroups => 'अभी कोई स्प्लिट समूह नहीं है।';

  @override
  String get segregationTitle => 'फंड पृथक्करण';

  @override
  String get segregationSetupWallet => 'लक्ष्य वॉलेट सेट करें';

  @override
  String get segregationAddFunds => 'फंड जोड़ें';

  @override
  String get segregationClaimGoal => 'लक्ष्य प्राप्त करें';

  @override
  String get segregationNoWallets => 'अभी कोई लक्ष्य वॉलेट नहीं है।';

  @override
  String get transactionTitle => 'लेन-देन';

  @override
  String get transactionTabReceivables => 'प्राप्य';

  @override
  String get transactionTabPayables => 'देय';

  @override
  String get transactionTabRegisters => 'रजिस्टर';

  @override
  String get transactionTabOverdue => 'अतिदेय';

  @override
  String get transactionAddTitle => 'लेन-देन जोड़ें';

  @override
  String get transactionReceivePayment => 'भुगतान प्राप्त करें';

  @override
  String get transactionPaySupplier => 'आपूर्तिकर्ता को भुगतान करें';

  @override
  String get peopleAddContact => 'संपर्क जोड़ें';

  @override
  String get peopleLogTransaction => 'लेन-देन दर्ज करें';

  @override
  String get peopleToReceive => 'प्राप्त करना है';

  @override
  String get peopleToPay => 'भुगतान करना है';

  @override
  String get peopleTabContacts => 'संपर्क';

  @override
  String get peopleTabGroups => 'वित्तीय समूह';

  @override
  String get peopleTabRequests => 'अनुरोध';

  @override
  String get peopleTabGlobalLedger => 'वैश्विक खाता बही';

  @override
  String get peoplePendingRequest => 'लंबित अनुरोध';

  @override
  String get peopleEnrollNewContact => 'नया संपर्क जोड़ें';

  @override
  String get peopleFullName => 'पूरा नाम *';

  @override
  String get peopleNetworkRole => 'नेटवर्क भूमिका';

  @override
  String get peopleCompanyLabel => 'कंपनी का नाम';

  @override
  String get peoplePhoneContact => 'फ़ोन नंबर *';

  @override
  String get peopleEmailAddress => 'ई-मेल पता (bnxmail) *';

  @override
  String get peopleCreateContactNode => 'संपर्क बनाएं';

  @override
  String get peopleNewFinancialGroup => 'नया वित्तीय समूह';

  @override
  String get peopleGroupTitle => 'समूह का शीर्षक *';

  @override
  String get peopleGroupModel => 'समूह वित्तीय मॉडल';

  @override
  String get peopleCreateGroup => 'समूह बनाएं';

  @override
  String get peopleOpenLedger => 'बही खोलें';

  @override
  String get peopleContributed => 'योगदान';

  @override
  String get peopleExpenses => 'खर्च';

  @override
  String get falcSubtitle =>
      'अपने व्यक्तिगत वित्त की गणना, तुलना और योजना बनाएं।';

  @override
  String get falcReset => 'रीसेट करें';

  @override
  String get falcExportCsv => 'CSV निर्यात करें';

  @override
  String get falcPrint => 'प्रिंट करें';

  @override
  String get falcNormalDownload => 'सामान्य डाउनलोड';

  @override
  String get falcPasswordProtectedDownload => 'पासवर्ड सुरक्षित डाउनलोड';

  @override
  String get falcSetPassword => 'पासवर्ड सेट करें *';

  @override
  String get falcConfirmPassword => 'पासवर्ड की पुष्टि करें *';

  @override
  String get falcSecureDownload => 'सुरक्षित डाउनलोड';

  @override
  String get reportTitle => 'वित्तीय रिपोर्ट';

  @override
  String get reportMonthly => 'मासिक रिपोर्ट';

  @override
  String get reportIncomeExpenses => 'आय और खर्च';

  @override
  String get reportIncomeStatement => 'आय विवरण';

  @override
  String get reportExpenseStatement => 'व्यय विवरण';

  @override
  String get purchaseSubtitle =>
      'अपने क्रॉस-स्टोर खरीद बिल, स्टोर-वार लॉयल्टी बैलेंस और वारंटी उत्पादों को एक स्थान पर ट्रैक करें।';

  @override
  String get purchaseActiveIntegrations => 'सक्रिय स्टोर एकीकरण';

  @override
  String get purchaseRequestedByMerchant => 'व्यापारी द्वारा अनुरोधित';

  @override
  String get purchaseAccept => 'स्वीकार करें';

  @override
  String get purchaseReject => 'अस्वीकार करें';

  @override
  String get purchaseLoyaltyPoints => 'लॉयल्टी पॉइंट्स';

  @override
  String get purchaseAvailableBalance => 'उपलब्ध शेष';

  @override
  String get purchaseLifetimeEarned => 'कुल अर्जित';

  @override
  String get purchaseTotalRedeemed => 'कुल भुनाया गया';

  @override
  String get purchaseLinkStore => 'स्टोर लिंक करें';

  @override
  String get purchaseTabStoreBalances => 'स्टोर पॉइंट्स और शेष';

  @override
  String get purchaseTabPointLedger => 'पॉइंट इतिहास बही';

  @override
  String get purchaseTabInvoices => 'खरीद चालान';

  @override
  String get purchaseTabWarranty => 'वारंटी उत्पाद';

  @override
  String get purchaseNoStoreLoyalty => 'कोई स्टोर लॉयल्टी पॉइंट नहीं मिला';

  @override
  String get purchaseViewItems => 'आइटम देखें >';

  @override
  String get purchaseSearchInvoice => 'चालान # खोजें...';

  @override
  String get purchaseFilterByShop => 'दुकान के अनुसार फ़िल्टर करें';

  @override
  String get purchaseAllAccounts => 'सभी खाते';
}
