// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Marathi (`mr`).
class AppLocalizationsMr extends AppLocalizations {
  AppLocalizationsMr([String locale = 'mr']) : super(locale);

  @override
  String get appTitle => 'क्लिक्स';

  @override
  String get navBooks => 'हिशोब';

  @override
  String get navPayments => 'देयके';

  @override
  String get navSocial => 'सोशल';

  @override
  String get navDashboard => 'डॅशबोर्ड';

  @override
  String get navAccounts => 'खाती';

  @override
  String get navIncome => 'उत्पन्न';

  @override
  String get navExpense => 'खर्च';

  @override
  String get navPurchases => 'खरेदी';

  @override
  String get navFalc => 'फॅल्क';

  @override
  String get navReport => 'अहवाल';

  @override
  String get navSettings => 'सेटिंग्ज';

  @override
  String get navHelpSupport => 'मदत व समर्थन';

  @override
  String get navReferEarn => 'रेफर करा आणि कमवा';

  @override
  String get navTransaction => 'व्यवहार';

  @override
  String get navSegregation => 'विभाजन';

  @override
  String get navSplitCollect => 'स्प्लिट आणि कलेक्ट';

  @override
  String get navPlanner => 'प्लॅनर';

  @override
  String get navPeople => 'लोक';

  @override
  String get navProfile => 'प्रोफाइल';

  @override
  String get navInventory => 'इन्व्हेंटरी';

  @override
  String get navFinPro => 'फिनप्रो';

  @override
  String get navSubscription => 'सदस्यता';

  @override
  String get navTradingDocs => 'ट्रेडिंग डॉक्स';

  @override
  String get navPartnerLaunch => 'पार्टनर लाँच';

  @override
  String get actionAddIncome => '+ उत्पन्न जोडा';

  @override
  String get actionAddExpense => '+ खर्च जोडा';

  @override
  String get actionSaveChanges => 'बदल जतन करा';

  @override
  String get actionSaving => 'जतन करत आहे…';

  @override
  String get actionCancel => 'रद्द करा';

  @override
  String get actionClose => 'बंद करा';

  @override
  String get actionRetry => 'पुन्हा प्रयत्न करा';

  @override
  String get actionEdit => 'संपादित करा';

  @override
  String get actionDelete => 'हटवा';

  @override
  String get actionSyncData => 'डेटा सिंक करा';

  @override
  String get actionDownloadPdf => 'PDF डाउनलोड करा';

  @override
  String get settingsTitle => 'सेटिंग्ज';

  @override
  String get settingsTabGeneral => 'सामान्य';

  @override
  String get settingsTabSecurity => 'सुरक्षा';

  @override
  String get settingsTabNotifications => 'सूचना';

  @override
  String get settingsTabAppearance => 'दिसणे';

  @override
  String get settingsTabSubscription => 'सदस्यता';

  @override
  String get settingsAppSection => 'अनुप्रयोग सेटिंग्ज';

  @override
  String get settingsLanguageLabel => 'भाषा';

  @override
  String get settingsDefaultCurrency => 'डीफॉल्ट चलन';

  @override
  String get settingsTimezone => 'वेळ क्षेत्र';

  @override
  String get settingsDateFormat => 'तारीख स्वरूप';

  @override
  String get settingsNumberFormat => 'संख्या स्वरूप';

  @override
  String get settingsSavedSuccess => 'सेटिंग्ज यशस्वीरित्या जतन केल्या.';

  @override
  String get settingsSaveError =>
      'बदल जतन करता आले नाहीत. कृपया पुन्हा प्रयत्न करा.';

  @override
  String get dashboardTitle => 'बुक्स कन्सोल';

  @override
  String get dashboardTotalIncome => 'एकूण उत्पन्न';

  @override
  String get dashboardTotalExpense => 'एकूण खर्च';

  @override
  String get dashboardNetBalance => 'निव्वळ शिल्लक';

  @override
  String get purchasesTitle => 'खरेदी आणि लॉयल्टी पॉइंट्स';

  @override
  String get purchasesNoRecords => 'या खात्यासाठी कोणतीही खरेदी आढळली नाही.';

  @override
  String get peopleTitle => 'पीपल नेटवर्क';

  @override
  String get notificationsTitle => 'सूचना';

  @override
  String get notificationsEmpty => 'सर्व सूचना वाचल्या आहेत.';

  @override
  String get authSignIn => 'साइन इन';

  @override
  String get authSignUp => 'साइन अप';

  @override
  String get commonLoading => 'लोड होत आहे…';

  @override
  String get commonSearchHint => 'शोधा…';

  @override
  String get falcDownloadDocument => 'दस्तऐवज डाउनलोड करा';

  @override
  String itemCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आयटम',
      one: '1 आयटम',
      zero: 'कोणतेही आयटम नाहीत',
    );
    return '$_temp0';
  }

  @override
  String get booksCustomiseDashboard => 'डॅशबोर्ड सानुकूलित करा';

  @override
  String get booksQuickActionCenter => 'जलद कृती केंद्र';

  @override
  String get booksIncomeVsExpense => 'उत्पन्न विरुद्ध खर्च';

  @override
  String get booksFundSegregation => 'निधी विभाजन';

  @override
  String get plannerTitle => 'पेमेंट प्लॅनर';

  @override
  String get plannerTabPaymentPlanner => 'पेमेंट प्लॅनर';

  @override
  String get plannerTabMyPlans => 'माझ्या योजना';

  @override
  String get plannerSchedulePayment => 'पेमेंट शेड्यूल करा';

  @override
  String get plannerFilterAll => 'सर्व';

  @override
  String get plannerFilterSend => 'पाठवा';

  @override
  String get plannerFilterReceived => 'प्राप्त';

  @override
  String get splitTitle => 'स्प्लिट आणि कलेक्ट';

  @override
  String get splitCreateNew => 'स्प्लिट तयार करा';

  @override
  String get splitNoGroups => 'अद्याप कोणतेही स्प्लिट गट नाहीत.';

  @override
  String get segregationTitle => 'निधी विभाजन';

  @override
  String get segregationSetupWallet => 'लक्ष्य वॉलेट सेट करा';

  @override
  String get segregationAddFunds => 'निधी जोडा';

  @override
  String get segregationClaimGoal => 'लक्ष्य प्राप्त करा';

  @override
  String get segregationNoWallets => 'अद्याप कोणतीही लक्ष्य वॉलेट नाहीत.';

  @override
  String get transactionTitle => 'व्यवहार';

  @override
  String get transactionTabReceivables => 'येणे बाकी';

  @override
  String get transactionTabPayables => 'देणे बाकी';

  @override
  String get transactionTabRegisters => 'रजिस्टर्स';

  @override
  String get transactionTabOverdue => 'थकित';

  @override
  String get transactionAddTitle => 'व्यवहार जोडा';

  @override
  String get transactionReceivePayment => 'पेमेंट मिळवा';

  @override
  String get transactionPaySupplier => 'पुरवठादाराला द्या';

  @override
  String get peopleAddContact => 'संपर्क जोडा';

  @override
  String get peopleLogTransaction => 'व्यवहार नोंदवा';

  @override
  String get peopleToReceive => 'येणे';

  @override
  String get peopleToPay => 'देणे';

  @override
  String get peopleTabContacts => 'संपर्क';

  @override
  String get peopleTabGroups => 'आर्थिक गट';

  @override
  String get peopleTabRequests => 'विनंत्या';

  @override
  String get peopleTabGlobalLedger => 'जागतिक खातेवही';

  @override
  String get peoplePendingRequest => 'प्रलंबित विनंती';

  @override
  String get peopleEnrollNewContact => 'नवीन संपर्क जोडा';

  @override
  String get peopleFullName => 'पूर्ण नाव *';

  @override
  String get peopleNetworkRole => 'नेटवर्क भूमिका';

  @override
  String get peopleCompanyLabel => 'कंपनीचे नाव';

  @override
  String get peoplePhoneContact => 'फोन नंबर *';

  @override
  String get peopleEmailAddress => 'ई-मेल (bnxmail) *';

  @override
  String get peopleCreateContactNode => 'संपर्क तयार करा';

  @override
  String get peopleNewFinancialGroup => 'नवीन आर्थिक गट';

  @override
  String get peopleGroupTitle => 'गटाचे शीर्षक *';

  @override
  String get peopleGroupModel => 'गट आर्थिक मॉडेल';

  @override
  String get peopleCreateGroup => 'गट तयार करा';

  @override
  String get peopleOpenLedger => 'खातेवही उघडा';

  @override
  String get peopleContributed => 'योगदान';

  @override
  String get peopleExpenses => 'खर्च';

  @override
  String get falcSubtitle =>
      'तुमच्या वैयक्तिक वित्ताची गणना, तुलना आणि नियोजन करा.';

  @override
  String get falcReset => 'रीसेट करा';

  @override
  String get falcExportCsv => 'CSV निर्यात करा';

  @override
  String get falcPrint => 'प्रिंट करा';

  @override
  String get falcNormalDownload => 'सामान्य डाउनलोड';

  @override
  String get falcPasswordProtectedDownload => 'पासवर्ड संरक्षित डाउनलोड';

  @override
  String get falcSetPassword => 'पासवर्ड सेट करा *';

  @override
  String get falcConfirmPassword => 'पासवर्डची पुष्टी करा *';

  @override
  String get falcSecureDownload => 'सुरक्षित डाउनलोड';

  @override
  String get reportTitle => 'आर्थिक अहवाल';

  @override
  String get reportMonthly => 'मासिक अहवाल';

  @override
  String get reportIncomeExpenses => 'उत्पन्न आणि खर्च';

  @override
  String get reportIncomeStatement => 'उत्पन्न विवरण';

  @override
  String get reportExpenseStatement => 'खर्च विवरण';

  @override
  String get purchaseSubtitle =>
      'तुमची खरेदी बिले, स्टोअरनिहाय लॉयल्टी शिल्लक आणि वॉरंटी उत्पादने एकाच ठिकाणी ट्रॅक करा.';

  @override
  String get purchaseActiveIntegrations => 'सक्रिय स्टोअर जोडण्या';

  @override
  String get purchaseRequestedByMerchant => 'व्यापाऱ्याने विनंती केली';

  @override
  String get purchaseAccept => 'स्वीकारा';

  @override
  String get purchaseReject => 'नाकारा';

  @override
  String get purchaseLoyaltyPoints => 'लॉयल्टी पॉइंट्स';

  @override
  String get purchaseAvailableBalance => 'उपलब्ध शिल्लक';

  @override
  String get purchaseLifetimeEarned => 'एकूण मिळवलेले';

  @override
  String get purchaseTotalRedeemed => 'एकूण वापरलेले';

  @override
  String get purchaseLinkStore => 'स्टोअर लिंक करा';

  @override
  String get purchaseTabStoreBalances => 'स्टोअर पॉइंट्स आणि शिल्लक';

  @override
  String get purchaseTabPointLedger => 'पॉइंट इतिहास खातेवही';

  @override
  String get purchaseTabInvoices => 'खरेदी पावत्या';

  @override
  String get purchaseTabWarranty => 'वॉरंटी उत्पादने';

  @override
  String get purchaseNoStoreLoyalty =>
      'कोणतेही स्टोअर लॉयल्टी पॉइंट्स आढळले नाहीत';

  @override
  String get purchaseViewItems => 'आयटम पहा >';

  @override
  String get purchaseSearchInvoice => 'पावती # शोधा...';

  @override
  String get purchaseFilterByShop => 'दुकानानुसार फिल्टर करा';

  @override
  String get purchaseAllAccounts => 'सर्व खाती';
}
