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
  String get incomeSubtitle => 'अपने राजस्व स्रोतों को ट्रैक और प्रबंधित करें';

  @override
  String get incomeTabFixed => 'निश्चित आय';

  @override
  String get incomeTabAdditional => 'अतिरिक्त आय';

  @override
  String get incomeMobileTabAll => 'सभी';

  @override
  String get incomeMobileTabFixed => 'निश्चित';

  @override
  String get incomeMobileTabAdditional => 'अतिरिक्त';

  @override
  String get incomeAdd => 'आय जोड़ें';

  @override
  String get incomeAddFixed => 'निश्चित आय जोड़ें';

  @override
  String get incomeAddAdditional => 'अतिरिक्त आय जोड़ें';

  @override
  String get incomeEdit => 'आय संपादित करें';

  @override
  String get incomeEditFixed => 'निश्चित आय संपादित करें';

  @override
  String get incomeEditAdditional => 'अतिरिक्त आय संपादित करें';

  @override
  String get incomeAddedSuccess => 'आय जोड़ी गई।';

  @override
  String get incomeUpdatedSuccess => 'आय अपडेट की गई।';

  @override
  String incomeDeletedSuccess(String source) {
    return '$source हटाया गया।';
  }

  @override
  String get incomeDeleteDialogTitle => 'आय प्रविष्टि हटाएं';

  @override
  String incomeDeleteConfirm(String source, String amount) {
    return 'क्या आप वाकई \"$source\" (₹$amount) को हटाना चाहते हैं?';
  }

  @override
  String get incomeDeleteError => 'आय प्रविष्टि हटाई नहीं जा सकी।';

  @override
  String get incomeSaveError =>
      'आय प्रविष्टि सहेजी नहीं जा सकी। कृपया पुनः प्रयास करें।';

  @override
  String get incomeSelectAccountTitle => 'एक खाता चुनें';

  @override
  String get incomeSelectAccountBody =>
      'आय प्रविष्टियां देखने और प्रबंधित करने के लिए साइन इन करें और सक्रिय खाता चुनें।';

  @override
  String get incomeSearchHint => 'आय स्रोत खोजें...';

  @override
  String get incomeFilter => 'फ़िल्टर';

  @override
  String get incomeFilterTitle => 'आय फ़िल्टर करें';

  @override
  String get incomeReset => 'रीसेट';

  @override
  String get incomeCategoryLabel => 'श्रेणी';

  @override
  String get incomeDateRangeLabel => 'तिथि सीमा';

  @override
  String get incomeAllAccounts => 'सभी खाते';

  @override
  String get incomeRecurringRevenue => 'आवर्ती राजस्व';

  @override
  String get incomeRecurringShort => 'आवर्ती';

  @override
  String get incomeMonthlyStable => 'मासिक स्थिर आय';

  @override
  String get incomeActiveSources => 'सक्रिय स्रोत';

  @override
  String get incomeSourcesShort => 'स्रोत';

  @override
  String incomeActiveCountLabel(int count) {
    return '$count सक्रिय';
  }

  @override
  String incomeRecordedEntries(int count) {
    return '$count दर्ज प्रविष्टियां';
  }

  @override
  String incomeAcrossCategories(int count) {
    return '$count श्रेणियों में';
  }

  @override
  String get incomeLoadingServer => 'सर्वर से लोड हो रहा है...';

  @override
  String get incomeEmpty => 'कोई आय प्रविष्टि नहीं मिली।';

  @override
  String get incomeEmptyForAccount =>
      'इस खाते के लिए कोई आय प्रविष्टि नहीं मिली।';

  @override
  String get incomeColName => 'नाम';

  @override
  String get incomeColDescription => 'विवरण';

  @override
  String get incomeColDate => 'तिथि';

  @override
  String get incomeColSchedule => 'अनुसूची';

  @override
  String get incomeColTime => 'समय';

  @override
  String get incomeColAmount => 'राशि';

  @override
  String get incomeColActions => 'कार्रवाई';

  @override
  String get incomeFieldAmount => 'राशि';

  @override
  String get incomeFieldAmountRequired => 'राशि (₹) *';

  @override
  String get incomeFieldDate => 'तिथि';

  @override
  String get incomeFieldDateRequired => 'तिथि *';

  @override
  String get incomeFieldTime => 'समय';

  @override
  String get incomeFieldSchedule => 'अनुसूची';

  @override
  String get incomeFieldPaymentMode => 'भुगतान का तरीका';

  @override
  String get incomeFieldNotes => 'नोट्स';

  @override
  String get incomeFieldSourceRequired => 'स्रोत का नाम *';

  @override
  String get incomeHintSource => 'जैसे क्लाइंट भुगतान, उत्पाद बिक्री, वेतन';

  @override
  String get incomeHintFixedSource => 'जैसे मासिक वेतन, बोनस';

  @override
  String get incomeFieldDescription => 'विवरण';

  @override
  String get incomeHintDescription => 'वैकल्पिक विवरण...';

  @override
  String get incomeFieldNotesOptional => 'नोट्स / संदर्भ (वैकल्पिक)';

  @override
  String get incomeHintNotes => 'जैसे लेन-देन आईडी, रसीद #, या टिप्पणी';

  @override
  String get incomeFieldAccountRequired => 'खाता *';

  @override
  String get incomeSelectAccountHint => 'एक खाता चुनें';

  @override
  String get incomeAssociatedWallet => 'संबद्ध वॉलेट';

  @override
  String get incomeNoWallet => 'कोई वॉलेट नहीं';

  @override
  String get incomeValidationSourceRequired => 'स्रोत का नाम आवश्यक है';

  @override
  String get incomeValidationIncomeSourceRequired => 'आय स्रोत आवश्यक है';

  @override
  String get incomeValidationAmountInvalid => 'मान्य राशि दर्ज करें';

  @override
  String get incomeActionView => 'देखें';

  @override
  String get incomeActionSave => 'सहेजें';

  @override
  String get incomeActionSaveIncome => 'आय सहेजें';

  @override
  String get incomeScheduleMonthly => 'मासिक';

  @override
  String get incomeScheduleWeekly => 'साप्ताहिक';

  @override
  String get incomeScheduleQuarterly => 'तिमाही';

  @override
  String get incomeScheduleYearly => 'वार्षिक';

  @override
  String get incomeScheduleDaily => 'दैनिक';

  @override
  String get incomeScheduleOneTime => 'एक बार';

  @override
  String get incomeDateAll => 'सभी तिथियां';

  @override
  String get incomeDateToday => 'आज';

  @override
  String get incomeDateThisWeek => 'इस सप्ताह';

  @override
  String get incomeDateThisMonth => 'इस महीने';

  @override
  String get incomeDateLastMonth => 'पिछले महीने';

  @override
  String get incomeDateThisYear => 'इस वर्ष';

  @override
  String get incomeCatAll => 'सभी श्रेणियां';

  @override
  String get incomeCatSalesRevenue => 'बिक्री और राजस्व';

  @override
  String get incomeCatClientRetainer => 'क्लाइंट रिटेनर';

  @override
  String get incomeCatBusiness => 'व्यवसाय';

  @override
  String get incomeCatFreelance => 'फ्रीलांस';

  @override
  String get incomeCatInvestmentReturn => 'निवेश रिटर्न';

  @override
  String get incomeCatInvestment => 'निवेश';

  @override
  String get incomeCatConsulting => 'परामर्श';

  @override
  String get incomeCatSalary => 'वेतन';

  @override
  String get incomeCatRentIncome => 'किराया आय';

  @override
  String get incomeCatDividends => 'लाभांश';

  @override
  String get incomeCatGift => 'उपहार';

  @override
  String get incomeCatBonus => 'बोनस';

  @override
  String get incomeCatOtherIncome => 'अन्य आय';

  @override
  String get incomeCatOther => 'अन्य';

  @override
  String get incomePayUpi => 'यूपीआई (UPI)';

  @override
  String get incomePayBankTransfer => 'बैंक ट्रांसफर';

  @override
  String get incomePayCash => 'नकद';

  @override
  String get incomePayCard => 'कार्ड';

  @override
  String get incomePayCheque => 'चेक';

  @override
  String get incomePayNetBanking => 'नेट बैंकिंग';

  @override
  String get expenseTitle => 'खर्च';

  @override
  String get expenseSubtitle =>
      'अपनी खर्च की आदतों की निगरानी और नियंत्रण करें';

  @override
  String get expenseTotalSpend => 'कुल खर्च';

  @override
  String get expenseUpdatedLive => 'लाइव अपडेट';

  @override
  String get expenseDailyAverage => 'दैनिक औसत';

  @override
  String get expenseDailyAvgShort => 'दैनिक औसत';

  @override
  String get expensePerDayAnalysis => 'प्रति दिन विश्लेषण';

  @override
  String get expenseTotalTransactions => 'कुल लेन-देन';

  @override
  String get expenseRecordsLabel => 'रिकॉर्ड';

  @override
  String expenseAcrossCategories(int count) {
    return '$count श्रेणियों में';
  }

  @override
  String get expenseSearchHint => 'खर्च खोजें...';

  @override
  String get expenseFilterTitle => 'खर्च फ़िल्टर करें';

  @override
  String get expenseTabExpenses => 'खर्च';

  @override
  String get expenseTabFixed => 'निश्चित खर्च';

  @override
  String get expenseTabAdditional => 'अतिरिक्त खर्च';

  @override
  String get expenseTabSpendWise => 'SpendWise';

  @override
  String get expenseNoExpensesFound => 'कोई खर्च नहीं मिला।';

  @override
  String get expenseNoRecordsCreate =>
      'कोई रिकॉर्ड नहीं मिला। नया बनाने के लिए ऊपर जोड़ें बटन पर क्लिक करें।';

  @override
  String get expenseDeleteConfirmTitle => 'खर्च हटाएँ?';

  @override
  String expenseDeleteConfirmMessage(String title, String amount) {
    return 'क्या आप वाकई \"$title\" ($amount) को हटाना चाहते हैं?';
  }

  @override
  String get expenseDeletedSuccess => 'खर्च हटाया गया।';

  @override
  String get expenseDeleteError => 'खर्च हटाया नहीं जा सका।';

  @override
  String get expenseLoadError => 'खर्च लोड नहीं हो सके।';

  @override
  String expenseIncompleteWarning(int count) {
    return '$count खर्च रिकॉर्ड में विवरण अधूरा है। अधूरी राशियाँ कुल योग में शामिल नहीं हैं।';
  }

  @override
  String get expenseCatOfficeRent => 'कार्यालय किराया';

  @override
  String get expenseCatUtilities => 'उपयोगिताएँ';

  @override
  String get expenseCatUtilitiesBills => 'उपयोगिताएँ और बिल';

  @override
  String get expenseCatHardwareSupplies => 'हार्डवेयर सामग्री';

  @override
  String get expenseCatSuppliesHardware => 'सामग्री और हार्डवेयर';

  @override
  String get expenseCatStaffPayroll => 'स्टाफ और वेतन';

  @override
  String get expenseCatTravel => 'यात्रा';

  @override
  String get expenseCatTravelFuel => 'यात्रा और ईंधन';

  @override
  String get expenseCatSoftwareTools => 'सॉफ़्टवेयर और टूल्स';

  @override
  String get expenseCatFoodTea => 'भोजन और चाय';

  @override
  String get expenseCatFoodRefreshments => 'भोजन और जलपान';

  @override
  String get expenseCatOther => 'अन्य खर्च';

  @override
  String get expenseCatGeneral => 'सामान्य';

  @override
  String get expenseDateLast7Days => 'पिछले 7 दिन';

  @override
  String get expenseDateThisQuarter => 'इस तिमाही';

  @override
  String get expenseTypeFixed => 'निश्चित';

  @override
  String get expenseTypeAdditional => 'अतिरिक्त';

  @override
  String get expenseTooltipEdit => 'खर्च संपादित करें';

  @override
  String get expenseTooltipDelete => 'खर्च हटाएँ';

  @override
  String get expenseSourceNameLabel => 'स्रोत का नाम';

  @override
  String get expenseAddFixedTitle => 'निश्चित खर्च जोड़ें';

  @override
  String get expenseEditFixedTitle => 'निश्चित खर्च संपादित करें';

  @override
  String get expenseAddAdditionalTitle => 'अतिरिक्त खर्च जोड़ें';

  @override
  String get expenseEditAdditionalTitle => 'अतिरिक्त खर्च संपादित करें';

  @override
  String get expenseAddFixedButton => 'निश्चित खर्च जोड़ें';

  @override
  String get expenseAddAdditionalButton => 'अतिरिक्त खर्च जोड़ें';

  @override
  String get expenseAddSpendWiseButton => 'SpendWise उत्पाद जोड़ें';

  @override
  String get expenseFieldNameRequired => 'खर्च का नाम *';

  @override
  String get expenseHintFixedName => 'जैसे कार्यालय किराया';

  @override
  String get expenseHintAdditionalName => 'जैसे आपातकालीन लैपटॉप मरम्मत';

  @override
  String get expenseSyncError =>
      'स्थानीय रूप से सहेजा गया; सर्वर से सिंक नहीं हो सका।';

  @override
  String get expenseSpendWiseSubtitle =>
      'स्वामित्व वाले उत्पादों, वारंटी और रखरखाव या संचालन खर्चों को ट्रैक करें।';

  @override
  String get expenseSpendWiseTotalProducts => 'कुल उत्पाद';

  @override
  String get expenseSpendWiseTotalPurchase => 'कुल खरीद मूल्य';

  @override
  String get expenseSpendWiseTotalAdditional => 'कुल अतिरिक्त खर्च';

  @override
  String get expenseSpendWiseEmpty =>
      'अभी तक कोई SpendWise उत्पाद नहीं है। जोड़ने के लिए ऊपर + SpendWise उत्पाद जोड़ें पर क्लिक करें।';

  @override
  String expenseSpendWiseRowSummary(String purchase, String additional) {
    return 'खरीद: $purchase • अतिरिक्त: $additional';
  }

  @override
  String get expenseSpendWiseFieldName => 'उत्पाद का नाम *';

  @override
  String get expenseSpendWiseFieldPurchase => 'खरीद मूल्य (₹) *';

  @override
  String get expenseSpendWiseFieldAdditional => 'अतिरिक्त खर्च (₹)';

  @override
  String get expenseEditTitle => 'खर्च संपादित करें';

  @override
  String get expenseAddedSuccess => 'खर्च जोड़ा गया।';

  @override
  String get expenseUpdatedSuccess => 'खर्च अपडेट किया गया।';

  @override
  String get expenseSaveError => 'खर्च सहेजा नहीं जा सका।';

  @override
  String get expenseRecordedSuccess => 'खर्च दर्ज किया गया।';

  @override
  String get expenseSaveEntryButton => 'खर्च प्रविष्टि सहेजें';

  @override
  String get expenseFieldSourceNameRequired => 'स्रोत का नाम *';

  @override
  String get expenseFieldPaidToDesc => 'भुगतान प्राप्तकर्ता / विवरण';

  @override
  String get expenseTabMoneyOut => 'खर्च (पैसा बाहर)';

  @override
  String get expenseAccountChangedReopen =>
      'सक्रिय खाता बदल गया है। संपादित करने के लिए खर्च को फिर से खोलें।';

  @override
  String get expenseValidationEnterDesc => 'कृपया विवरण दर्ज करें';

  @override
  String get expenseValidationEnterAmount => 'कृपया मान्य राशि दर्ज करें';

  @override
  String get expenseValidationSelectCategory => 'कृपया एक श्रेणी चुनें';

  @override
  String get expenseNotesRefLabel => 'नोट्स / संदर्भ (वैकल्पिक)';

  @override
  String get expenseNotesRefHint => 'जैसे लेन-देन आईडी, रसीद #, या टिप्पणी';

  @override
  String get expenseCloseDialogTooltip => 'संवाद बंद करें';

  @override
  String get expenseCatFood => 'भोजन';

  @override
  String get expenseCatShopping => 'खरीदारी';

  @override
  String get expenseCatRent => 'किराया';

  @override
  String get expenseCatEducation => 'शिक्षा';

  @override
  String get expenseCatMedical => 'चिकित्सा';

  @override
  String get expenseCatEntertainment => 'मनोरंजन';

  @override
  String get expenseCatFuel => 'ईंधन';

  @override
  String get expenseCatBills => 'बिल';

  @override
  String get expenseHintHouseRent => 'जैसे घर का किराया, इंटरनेट बिल';

  @override
  String get purchaseSubtitle =>
      'अपने क्रॉस-स्टोर खरीद बिल, स्टोर-वार लॉयल्टी बैलेंस और वारंटी उत्पादों को एक ही स्थान पर ट्रैक करें।';

  @override
  String get purchaseSyncData => 'डेटा सिंक करें';

  @override
  String get purchaseSyncing => 'सिंक हो रहा है...';

  @override
  String get purchaseLinkStore => 'स्टोर लिंक करें';

  @override
  String get purchaseLinkAStore => 'स्टोर जोड़ें';

  @override
  String get purchaseSelectAccountBody =>
      'खरीद और लॉयल्टी विवरण देखने के लिए साइन इन करें और सक्रिय खाता चुनें।';

  @override
  String purchaseIntegrationAccepted(String name) {
    return 'एकीकरण \"$name\" स्वीकार किया गया।';
  }

  @override
  String purchaseIntegrationUpdated(String name) {
    return 'एकीकरण \"$name\" अपडेट किया गया।';
  }

  @override
  String get purchaseIntegrationUpdateError => 'एकीकरण अपडेट करने में विफल।';

  @override
  String get purchaseActiveStoreIntegrations => 'सक्रिय स्टोर एकीकरण';

  @override
  String purchaseActiveStoresCount(int count) {
    return '$count सक्रिय स्टोर';
  }

  @override
  String get purchaseNoStoresLinked =>
      'अभी तक कोई स्टोर लिंक नहीं है। कनेक्ट करने के लिए स्टोर लिंक करें पर टैप करें।';

  @override
  String get purchaseAccept => 'स्वीकार करें';

  @override
  String get purchaseReject => 'अस्वीकार करें';

  @override
  String get purchaseStatusAccepted => 'स्वीकृत';

  @override
  String get purchaseStatusRejected => 'अस्वीकृत';

  @override
  String get purchaseStatusPending => 'लंबित';

  @override
  String get purchaseStatusPaid => 'भुगतान किया गया';

  @override
  String get purchaseLoyaltyPoints => 'लॉयल्टी पॉइंट्स';

  @override
  String get purchaseAvailableBalanceUpper => 'उपलब्ध शेष';

  @override
  String get purchaseLifetimeEarnedUpper => 'कुल अर्जित';

  @override
  String get purchaseTotalRedeemedUpper => 'कुल भुनाए गए';

  @override
  String purchasePointsValue(String points) {
    return '$points अंक';
  }

  @override
  String get purchaseTabStoreBalances => 'स्टोर पॉइंट्स और शेष';

  @override
  String get purchaseTabPointLedger => 'पॉइंट इतिहास खाता';

  @override
  String get purchaseTabInvoices => 'खरीद चालान';

  @override
  String get purchaseTabWarranty => 'वारंटी उत्पाद';

  @override
  String get purchasePointsAcrossStores => 'सभी स्टोर में अर्जित पॉइंट्स';

  @override
  String get purchasePointsAcrossStoresDesc =>
      'प्रत्येक CLIKS Business स्टोर में आपने कितने लॉयल्टी पॉइंट्स एकत्र किए हैं और उनका मूल्य देखें।';

  @override
  String get purchaseNoStoreLoyaltyPoints =>
      'कोई स्टोर लॉयल्टी पॉइंट्स नहीं मिले';

  @override
  String get purchaseNoStoreLoyaltyPointsDesc =>
      'जब भी आप बिलिंग के लिए CLIKS Business का उपयोग करने वाले किसी स्टोर से खरीदारी करते हैं, तो उस दुकान के लॉयल्टी पॉइंट्स स्वचालित रूप से यहाँ दिखाई देंगे।';

  @override
  String purchaseMerchantIdLabel(String id) {
    return 'व्यापारी आईडी: $id';
  }

  @override
  String purchaseViewStoreBills(int count) {
    return 'स्टोर बिल देखें ($count)';
  }

  @override
  String get purchaseSummaryTitle => 'लॉयल्टी पॉइंट्स और खरीद सारांश';

  @override
  String get purchaseAvailablePoints => 'उपलब्ध पॉइंट्स';

  @override
  String get purchaseLifetimeEarned => 'कुल अर्जित';

  @override
  String get purchaseTotalRedeemed => 'कुल भुनाए गए';

  @override
  String get purchaseLoading => 'लोड हो रहा है...';

  @override
  String get purchaseUnavailable => 'अनुपलब्ध';

  @override
  String get purchaseColMerchant => 'व्यापारी';

  @override
  String get purchaseColPointsEarned => 'अर्जित पॉइंट्स';

  @override
  String get purchaseColInvoiceRef => 'चालान संदर्भ';

  @override
  String purchaseAllStoreInvoices(int count) {
    return 'सभी स्टोर चालान ($count)';
  }

  @override
  String purchaseStoreInvoices(String store, int count) {
    return '$store चालान ($count)';
  }

  @override
  String get purchaseInvoicesSubtitle =>
      'सर्वर द्वारा लौटाए गए डिजिटल खरीद बिल दिखाए जा रहे हैं';

  @override
  String purchaseAccountLabel(String id) {
    return 'खाता #$id';
  }

  @override
  String get purchaseSearchInvoiceHint => 'चालान # खोजें...';

  @override
  String get purchaseFilterByShop => 'दुकान के अनुसार फ़िल्टर करें';

  @override
  String get purchaseGstTaxUpper => 'जीएसटी कर';

  @override
  String get purchaseViewItems => 'आइटम देखें >';

  @override
  String get purchaseWarrantyUnavailableTitle => 'वारंटी ट्रैकिंग अनुपलब्ध';

  @override
  String get purchaseWarrantyUnavailableDesc =>
      'वर्तमान Books Purchases API अनुबंध में कोई वारंटी ट्रैकिंग एंडपॉइंट परिभाषित नहीं है।';

  @override
  String get purchaseSelectStoreTitle => 'कनेक्टेड स्टोर चुनें';

  @override
  String get purchaseSelectStoreSubtitle =>
      'किसी विशिष्ट स्टोर के लिए चालान और लॉयल्टी पॉइंट्स फ़िल्टर करें';

  @override
  String get purchaseAllStoresCombined => 'सभी स्टोर (संयुक्त)';

  @override
  String get purchaseAllStoresCombinedDesc =>
      'सभी व्यापारियों के खरीद बिल और पॉइंट्स दिखाएँ';

  @override
  String get purchaseNoMerchantsAvailable => 'कोई व्यापारी उपलब्ध नहीं है।';

  @override
  String get purchaseSelectArrow => 'चुनें →';

  @override
  String purchaseInvoiceNumber(String id) {
    return 'चालान #$id';
  }

  @override
  String get purchaseUnableLoadInvoice => 'चालान विवरण लोड करने में असमर्थ।';

  @override
  String get purchaseNoLineItems => 'इस चालान के लिए कोई आइटम उपलब्ध नहीं है।';

  @override
  String purchaseQtyRate(String qty, String price) {
    return 'मात्रा: $qty × ₹$price';
  }

  @override
  String get purchaseGrandTotal => 'कुल योग';

  @override
  String get purchaseRulesTitle => 'लॉयल्टी पॉइंट्स नियम और कैलकुलेटर';

  @override
  String get purchaseRulesSubtitle =>
      'CLIKS Business में स्टोर सेटिंग्स द्वारा नियंत्रित';

  @override
  String get purchaseRulesEarningTitle => '1. अर्जन अनुपात';

  @override
  String get purchaseRulesEarningDesc =>
      'CLIKS Business में कॉन्फ़िगर की गई स्टोर अर्जन दर।';

  @override
  String get purchaseRulesRedemptionTitle => '2. मोचन अनुपात';

  @override
  String get purchaseRulesRedemptionDesc =>
      'चेकआउट पर पॉइंट्स नकद छूट में बदलते हैं।';

  @override
  String get purchaseRulesCalcLabel => 'खरीद राशि के लिए गणना करें (₹):';

  @override
  String get purchaseRulesPointsEarned => 'अर्जित पॉइंट्स:';

  @override
  String get purchaseRulesRedemptionValue => 'मोचन नकद मूल्य:';

  @override
  String get acctTitle => 'वित्त';

  @override
  String get acctSubtitle =>
      'अपनी आय, निश्चित लागत और दैनिक खर्च को एक ही स्थान पर ट्रैक करें।';

  @override
  String get acctSelectAccountBody => 'वित्त देखने के लिए एक खाता चुनें।';

  @override
  String get acctRequestFailed => 'अनुरोध विफल रहा। कृपया पुनः प्रयास करें।';

  @override
  String get acctTotalIncomeUpper => 'कुल आय';

  @override
  String get acctTotalExpensesUpper => 'कुल खर्च';

  @override
  String get acctMonthlySavingsUpper => 'मासिक बचत';

  @override
  String get acctNetWorthUpper => 'कुल संपत्ति';

  @override
  String get acctTaxDeductions => 'कर और कटौती';

  @override
  String get acctEstimatedTaxDueUpper => 'अनुमानित देय कर';

  @override
  String get acctTotalTaxPaid => 'कुल भुगतान किया गया कर';

  @override
  String get acctAllTimePL => 'कुल लाभ/हानि';

  @override
  String get acctMobileTabOverview => 'सारांश';

  @override
  String get acctMobileTabBudgetGoals => 'बजट और लक्ष्य';

  @override
  String get acctMobileTabLoansDebt => 'ऋण और कर्ज़';

  @override
  String get acctMobileTabBillsTaxes => 'बिल और कर';

  @override
  String get acctBudgetPlanner => 'बजट योजनाकार';

  @override
  String get acctMonthlyBudgetLimitUpper => 'मासिक बजट सीमा';

  @override
  String get acctSetMonthlyBudgetLimit => 'मासिक बजट सीमा निर्धारित करें';

  @override
  String get acctMonthlyLimitLabel => 'मासिक सीमा';

  @override
  String get acctInvalidBudgetError => 'मान्य मासिक बजट राशि दर्ज करें।';

  @override
  String get acctMonthlyBudgetUpdated => 'मासिक बजट अपडेट किया गया।';

  @override
  String get acctEditLimit => 'सीमा संपादित करें';

  @override
  String get acctExpensesUpper => 'खर्च';

  @override
  String get acctRemainingUpper => 'शेष';

  @override
  String get acctUsage => 'उपयोग';

  @override
  String get acctFinanceSettings => 'वित्त सेटिंग्स';

  @override
  String get acctCurrency => 'मुद्रा';

  @override
  String get acctFiscalYearStart => 'वित्तीय वर्ष प्रारंभ';

  @override
  String get acctMonthJan01 => 'जनवरी (01)';

  @override
  String get acctMonthApr04 => 'अप्रैल (04)';

  @override
  String get acctMonthJul07 => 'जुलाई (07)';

  @override
  String get acctFinanceSettingsUpdated => 'वित्त सेटिंग्स अपडेट की गईं।';

  @override
  String get acctSegregationGoals => 'विभाजन लक्ष्य';

  @override
  String get acctGoalsSubtitle =>
      'अपने वित्तीय लक्ष्यों और समग्र बचत प्रगति को ट्रैक करें।';

  @override
  String get acctAddGoal => 'लक्ष्य जोड़ें';

  @override
  String get acctAddSegregationGoal => 'विभाजन लक्ष्य जोड़ें';

  @override
  String get acctGoalNameRequired => 'लक्ष्य का नाम *';

  @override
  String get acctHintGoalName => 'जैसे आपातकालीन निधि';

  @override
  String get acctTargetAmountRequired => 'लक्ष्य राशि (₹) *';

  @override
  String get acctInvalidGoalError => 'मान्य लक्ष्य नाम और राशि दर्ज करें।';

  @override
  String acctGoalCreated(String name) {
    return 'लक्ष्य \"$name\" बनाया गया।';
  }

  @override
  String get acctGoalsCreated => 'बनाए गए लक्ष्य';

  @override
  String get acctTotalGoalValue => 'कुल लक्ष्य मूल्य';

  @override
  String get acctTotalAmountSaved => 'कुल बचाई गई राशि';

  @override
  String get acctRemainingAmount => 'शेष राशि';

  @override
  String get acctMonthlyContributionRequired => 'आवश्यक मासिक योगदान';

  @override
  String get acctOverallProgressPct => 'समग्र प्रगति (%)';

  @override
  String get acctNoGoalsMobile =>
      'अभी तक कोई लक्ष्य नहीं है। बनाने के लिए + लक्ष्य जोड़ें पर टैप करें।';

  @override
  String acctRemainingPrefix(String amount) {
    return 'शेष: $amount';
  }

  @override
  String get acctInvestmentPortfolio => 'निवेश पोर्टफोलियो';

  @override
  String get acctInvestmentPortfolioUpper => 'निवेश पोर्टफोलियो';

  @override
  String get acctAddInvestment => 'निवेश जोड़ें';

  @override
  String get acctAddAssetToPortfolio => 'पोर्टफोलियो में संपत्ति जोड़ें';

  @override
  String get acctAssetNameRequired => 'संपत्ति का नाम *';

  @override
  String get acctHintAssetName => 'जैसे निफ्टी 50 इंडेक्स';

  @override
  String get acctAssetTypeUpper => 'संपत्ति प्रकार';

  @override
  String get acctAssetMutualFund => 'म्यूचुअल फंड';

  @override
  String get acctAssetStocks => 'शेयर';

  @override
  String get acctAssetEtf => 'ईटीएफ';

  @override
  String get acctAssetBonds => 'बॉन्ड';

  @override
  String get acctAssetGold => 'सोना';

  @override
  String get acctAssetRealEstate => 'रियल एस्टेट';

  @override
  String get acctAmountInvestedRequired => 'निवेशित राशि (₹) *';

  @override
  String get acctCurrentValueLabel => 'वर्तमान मूल्य (₹)';

  @override
  String get acctPurchaseDateUpper => 'खरीद तिथि';

  @override
  String get acctNotesOptionalUpper => 'नोट्स (वैकल्पिक)';

  @override
  String get acctHintLongTermSip => 'जैसे दीर्घकालिक एसआईपी';

  @override
  String get acctInvalidAssetError => 'संपत्ति का नाम और मान्य राशि दर्ज करें।';

  @override
  String get acctConfirmAssetAddition => 'संपत्ति जोड़ने की पुष्टि करें';

  @override
  String get acctMarketValue => 'बाजार मूल्य';

  @override
  String get acctMarketValueUpper => 'बाजार मूल्य';

  @override
  String get acctCostBasis => 'लागत आधार';

  @override
  String get acctCostBasisUpper => 'लागत आधार';

  @override
  String get acctTotalPrincipalInvested => 'कुल मूल निवेश';

  @override
  String get acctEmptyPortfolio =>
      'आपका पोर्टफोलियो खाली है। अपनी पहली संपत्ति जोड़ें!';

  @override
  String get acctNoHoldingsMobile =>
      'अभी तक कोई होल्डिंग दर्ज नहीं है। ट्रैक करने के लिए + निवेश जोड़ें पर टैप करें।';

  @override
  String get acctInvestmentRemoved => 'निवेश हटाया गया।';

  @override
  String get acctSalaryPensionRecords => 'वेतन और पेंशन रिकॉर्ड';

  @override
  String get acctAddSalary => 'वेतन जोड़ें';

  @override
  String get acctAddSalaryRecord => 'वेतन रिकॉर्ड जोड़ें';

  @override
  String get acctEmployerRequired => 'नियोक्ता *';

  @override
  String get acctHintEmployer => 'जैसे टेक कॉर्प';

  @override
  String get acctInvalidSalaryError => 'नियोक्ता और मान्य राशि दर्ज करें।';

  @override
  String get acctSalarySaved => 'वेतन रिकॉर्ड सहेजा गया।';

  @override
  String get acctSaveSalary => 'वेतन सहेजें';

  @override
  String get acctSalary => 'वेतन';

  @override
  String get acctRecordPension => 'पेंशन दर्ज करें';

  @override
  String get acctRecordPensionContribution => 'पेंशन योगदान दर्ज करें';

  @override
  String get acctFundNameRequired => 'फंड का नाम *';

  @override
  String get acctHintFundName => 'जैसे एनपीएस';

  @override
  String get acctInvalidPensionError => 'फंड का नाम और मान्य राशि दर्ज करें।';

  @override
  String get acctPensionSaved => 'पेंशन योगदान सहेजा गया।';

  @override
  String get acctSavePension => 'पेंशन सहेजें';

  @override
  String get acctPension => 'पेंशन';

  @override
  String get acctNoSalaryPension => 'कोई वेतन या पेंशन रिकॉर्ड नहीं मिला।';

  @override
  String get acctPropertyRentRecords => 'संपत्ति और किराया रिकॉर्ड';

  @override
  String get acctAddProperty => 'संपत्ति जोड़ें';

  @override
  String get acctPropertyNameRequired => 'संपत्ति का नाम *';

  @override
  String get acctHintPropertyName => 'जैसे 2BHK फ्लैट';

  @override
  String get acctTypeLabel => 'प्रकार';

  @override
  String get acctPropResidential => 'आवासीय';

  @override
  String get acctPropCommercial => 'व्यावसायिक';

  @override
  String get acctPropLand => 'भूमि';

  @override
  String get acctPropertyValueRequired => 'संपत्ति मूल्य (₹) *';

  @override
  String get acctMonthlyRentRequired => 'मासिक किराया (₹) *';

  @override
  String get acctInvalidPropertyError => 'संपत्ति का नाम और मूल्य दर्ज करें।';

  @override
  String get acctPropertyApiUnavailable =>
      'संपत्ति API वर्तमान में अनुपलब्ध है।';

  @override
  String get acctSaveProperty => 'संपत्ति सहेजें';

  @override
  String get acctProperty => 'संपत्ति';

  @override
  String get acctNoPropertyRecords => 'कोई संपत्ति रिकॉर्ड नहीं मिला।';

  @override
  String get acctRecordRent => 'किराया दर्ज करें';

  @override
  String get acctRentReceived => 'प्राप्त';

  @override
  String get acctRentPaid => 'भुगतान किया गया';

  @override
  String get acctInvalidAmountError => 'मान्य राशि दर्ज करें।';

  @override
  String get acctRentRecorded => 'किराया दर्ज किया गया।';

  @override
  String get acctSaveRent => 'किराया सहेजें';

  @override
  String get acctLoanMap => 'ऋण मानचित्र';

  @override
  String get acctLoanMapDebt => 'ऋण मानचित्र और कर्ज़';

  @override
  String get acctLoanMapSubtitle =>
      'कई ऋणों को प्रबंधित करें, बकाया शेष ट्रैक करें और तेज़ी से कर्ज़ चुकाने की योजना बनाएं।';

  @override
  String get acctAddLoan => 'ऋण जोड़ें';

  @override
  String get acctSaveLoan => 'ऋण सहेजें';

  @override
  String get acctLoanNameUpper => 'ऋण का नाम';

  @override
  String get acctLoanTypeUpper => 'ऋण प्रकार';

  @override
  String get acctLoanPersonal => 'व्यक्तिगत ऋण';

  @override
  String get acctLoanHome => 'गृह ऋण';

  @override
  String get acctLoanVehicle => 'वाहन ऋण';

  @override
  String get acctLoanEducation => 'शिक्षा ऋण';

  @override
  String get acctLoanBusiness => 'व्यापार ऋण';

  @override
  String get acctLoanCreditCard => 'क्रेडिट कार्ड';

  @override
  String get acctLenderNameUpper => 'ऋणदाता का नाम';

  @override
  String get acctOriginalLoanAmountUpper => 'मूल ऋण राशि';

  @override
  String get acctOutstandingPrincipalUpper => 'वर्तमान बकाया मूलधन';

  @override
  String get acctAnnualInterestRateUpper => 'वार्षिक ब्याज दर (%)';

  @override
  String get acctMonthlyEmiUpper => 'मासिक ईएमआई';

  @override
  String get acctRemainingTenureUpper => 'शेष अवधि (महीने)';

  @override
  String get acctLoanStartDateUpper => 'ऋण प्रारंभ तिथि';

  @override
  String get acctNextEmiDueDateUpper => 'अगली ईएमआई देय तिथि';

  @override
  String get acctEnableEmiReminders => 'ईएमआई अनुस्मारक सक्षम करें';

  @override
  String get acctRemindMe => 'मुझे याद दिलाएँ';

  @override
  String acctDaysBefore(int days) {
    return '$days दिन पहले';
  }

  @override
  String get acctInvalidLoanError => 'ऋण का नाम और मूलधन दर्ज करें।';

  @override
  String acctLoanSaved(String name) {
    return 'ऋण \"$name\" सहेजा गया।';
  }

  @override
  String get acctTotalOutstandingDebtUpper => 'कुल बकाया कर्ज़';

  @override
  String get acctCurrentPrincipalDesc => 'वर्तमान मूलधन और निपटाए गए शुल्क';

  @override
  String get acctTotalMonthlyEmiUpper => 'कुल मासिक ईएमआई';

  @override
  String get acctActiveLoanMinPayments => 'सक्रिय ऋण न्यूनतम भुगतान';

  @override
  String get acctActiveLoansUpper => 'सक्रिय ऋण';

  @override
  String get acctLoansNotSettled => 'पूरी तरह से न चुकाए गए ऋण';

  @override
  String get acctEstimatedDebtFreeDateUpper => 'अनुमानित कर्ज़-मुक्त तिथि';

  @override
  String get acctEstimateBasedOnPlan => 'वर्तमान योजना के आधार पर अनुमान';

  @override
  String get acctNotCalculated => 'गणना नहीं की गई';

  @override
  String get acctYourLoans => 'आपके ऋण';

  @override
  String get acctRemoveLoanTooltip => 'ऋण हटाएँ';

  @override
  String get acctUpcomingEmiReminders => 'आगामी ईएमआई अनुस्मारक';

  @override
  String get acctNoUpcomingEmi => 'कोई आगामी ईएमआई तिथि उपलब्ध नहीं है।';

  @override
  String get acctDebtPayoffPlanner => 'कर्ज़ भुगतान योजनाकार';

  @override
  String get acctDebtPayoffDisclaimer =>
      'अनुमानित परिणाम मासिक घटते शेष ब्याज का उपयोग करते हैं।';

  @override
  String get acctAdditionalMonthlyRepaymentUpper =>
      'अतिरिक्त मासिक पुनर्भुगतान';

  @override
  String get acctDebtSnowball => 'डेट स्नोबॉल';

  @override
  String get acctDebtAvalanche => 'डेट एवलांच';

  @override
  String get acctSnowball => 'स्नोबॉल';

  @override
  String get acctAvalanche => 'एवलांच';

  @override
  String get acctEstimatedRemainingInterestUpper => 'अनुमानित शेष ब्याज';

  @override
  String get acctEstimatedInterestSavingsUpper => 'अनुमानित ब्याज बचत';

  @override
  String get acctEstimatedMonthsSavedUpper => 'अनुमानित बचाए गए महीने';

  @override
  String get acctRecommendedOrder => 'अनुशंसित क्रम';

  @override
  String get acctNoLoansToPrioritize => 'प्राथमिकता देने के लिए कोई ऋण नहीं।';

  @override
  String get acctMonthlyPaymentAllocation => 'मासिक भुगतान आवंटन';

  @override
  String get acctNoPaymentsToAllocate => 'आवंटित करने के लिए कोई भुगतान नहीं।';

  @override
  String get acctOutstanding => 'बकाया';

  @override
  String get acctMonthlyEmi => 'मासिक ईएमआई';

  @override
  String get acctActive => 'सक्रिय';

  @override
  String get acctDebtFreeStatusEmpty =>
      'कर्ज़-मुक्त स्थिति • भुगतान समयरेखा की गणना के लिए ऋण जोड़ें।';

  @override
  String acctEstimatedDebtFreeMonths(int months) {
    return 'लगभग $months महीनों में कर्ज़-मुक्त।';
  }

  @override
  String acctLoansTrackedUnderPlan(String plan) {
    return '$plan योजना के तहत सक्रिय ऋण ट्रैक किए गए।';
  }

  @override
  String get acctBillsReminders => 'बिल और अनुस्मारक';

  @override
  String get acctAddBill => 'बिल जोड़ें';

  @override
  String get acctAddBillReminder => 'बिल अनुस्मारक जोड़ें';

  @override
  String get acctBillNameUpper => 'बिल का नाम';

  @override
  String get acctAmountUpper => 'राशि';

  @override
  String get acctCycleUpper => 'चक्र';

  @override
  String get acctCreateBill => 'बिल बनाएँ';

  @override
  String get acctInvalidBillError => 'बिल का नाम और मान्य राशि दर्ज करें।';

  @override
  String acctBillCreated(String name) {
    return 'बिल \"$name\" बनाया गया।';
  }

  @override
  String get acctNoRecurringBills =>
      'कोई आवर्ती बिल सेट नहीं है। अपना पहला बिल अनुस्मारक जोड़ें!';

  @override
  String get acctNoRecurringBillsMobile =>
      'कोई आवर्ती बिल सेट नहीं है। अनुस्मारक बनाने के लिए + बिल जोड़ें पर टैप करें।';

  @override
  String get acctBillDeleted => 'बिल हटाया गया।';

  @override
  String acctBillNamedDeleted(String name) {
    return 'बिल \"$name\" हटाया गया।';
  }

  @override
  String acctBillSaved(String name) {
    return 'बिल \"$name\" सहेजा गया।';
  }

  @override
  String get acctBillDefaultName => 'बिल';

  @override
  String get acctStatusPaid => 'भुगतान किया गया';

  @override
  String get acctStatusOverdue => 'अतिदेय';

  @override
  String get acctStatusPending => 'लंबित';

  @override
  String get acctToPay => 'भुगतान करना है';

  @override
  String get acctToReceive => 'प्राप्त करना है';

  @override
  String get acctPaidCheck => 'भुगतान किया ✓';

  @override
  String get acctMarkPaid => 'भुगतान चिह्नित करें';

  @override
  String get acctReferenceNameRequired => 'संदर्भ नाम *';

  @override
  String get acctPaymentType => 'भुगतान प्रकार';

  @override
  String get acctRepeatCycle => 'पुनरावृत्ति चक्र';

  @override
  String get acctInvalidReferenceBillError =>
      'संदर्भ नाम और मान्य राशि दर्ज करें।';

  @override
  String get peopleSubtitle =>
      'सहकर्मी संबंधों को ट्रैक करें, व्यक्तिगत अग्रिम दर्ज करें, मित्रवत ऋण ट्रैक करें और खाता अलर्ट सेट करें।';

  @override
  String get peopleSelectAccountFirst => 'पहले एक खाता चुनें।';

  @override
  String get peopleSelectAccountBody =>
      'पीपल नेटवर्क संपर्क, समूह, अनुरोध और खाता रिकॉर्ड लोड करने के लिए शीर्ष बार में सक्रिय खाता चुनें।';

  @override
  String get peopleActionFailed => 'कार्रवाई विफल रही। कृपया पुनः प्रयास करें।';

  @override
  String get peopleDispatchAlert => 'अलर्ट भेजें';

  @override
  String get peopleSearch => 'खोजें';

  @override
  String get peopleLogTransaction => 'लेन-देन दर्ज करें';

  @override
  String get peopleAddContact => 'संपर्क जोड़ें';

  @override
  String get peopleAddPeopleContact => 'पीपल संपर्क जोड़ें';

  @override
  String get peopleContacts => 'संपर्क';

  @override
  String get peopleGroups => 'समूह';

  @override
  String peopleAllContactsCount(int count) {
    return 'सभी संपर्क ($count)';
  }

  @override
  String get peopleSettled => 'निपटाया गया';

  @override
  String get peopleFilterContacts => 'संपर्क फ़िल्टर करें';

  @override
  String get peopleToReceiveUpper => 'प्राप्त करना है';

  @override
  String get peopleToPayUpper => 'भुगतान करना है';

  @override
  String get peopleTotalLabel => 'कुल';

  @override
  String get peopleReceivedLabel => 'प्राप्त';

  @override
  String get peoplePaidLabel => 'भुगतान किया';

  @override
  String get peopleUnavailable => 'अनुपलब्ध';

  @override
  String get peopleSearchModalTitle => 'लोग और खाता खोजें';

  @override
  String get peopleSearchModalHint => 'संपर्क, समूह, खाता मेमो खोजें...';

  @override
  String get peopleSearchBarHint => 'संपर्क, समूह, खाता मेमो या अलर्ट खोजें...';

  @override
  String get peopleClear => 'साफ़ करें';

  @override
  String get peopleDone => 'पूर्ण';

  @override
  String get peopleTabFinancialGroups => 'वित्तीय समूह';

  @override
  String get peopleTabRequests => 'अनुरोध';

  @override
  String get peopleTabGlobalLedger => 'वैश्विक खाता';

  @override
  String get peopleTabRepaymentAlerts => 'पुनर्भुगतान अलर्ट';

  @override
  String get peopleAll => 'सभी';

  @override
  String get peopleDefault => 'डिफ़ॉल्ट';

  @override
  String get peopleConnected => 'जुड़ा हुआ';

  @override
  String get peopleDeclined => 'अस्वीकृत';

  @override
  String get peoplePendingRequest => 'लंबित अनुरोध';

  @override
  String get peopleHasCompany => 'कंपनी है';

  @override
  String get peopleNoCompany => 'कोई कंपनी नहीं';

  @override
  String get peopleHasPhone => 'फ़ोन है';

  @override
  String get peopleHasEmail => 'ईमेल है';

  @override
  String get peopleColProfileContact => 'प्रोफ़ाइल संपर्क';

  @override
  String get peopleColClassification => 'वर्गीकरण';

  @override
  String get peopleColCompanyLink => 'कंपनी / लिंक';

  @override
  String get peopleColPhoneEmail => 'फ़ोन / ईमेल';

  @override
  String get peopleColNetExposure => 'शुद्ध स्थिति';

  @override
  String get peopleContactActionsTooltip => 'संपर्क क्रियाएँ';

  @override
  String get peoplePinContact => 'संपर्क पिन करें';

  @override
  String get peopleUnpinContact => 'संपर्क अनपिन करें';

  @override
  String get peopleEditProfile => 'प्रोफ़ाइल संपादित करें';

  @override
  String get peopleDeleteContact => 'संपर्क हटाएँ';

  @override
  String get peopleContactDeleted => 'संपर्क हटाया गया।';

  @override
  String get peopleContactCreatedPending =>
      'व्यक्ति बनाया गया और आमंत्रण अनुरोध भेजा गया';

  @override
  String peopleContactAdded(String name) {
    return 'संपर्क \'$name\' जोड़ा गया।';
  }

  @override
  String peopleContactUpdated(String name) {
    return 'संपर्क \'$name\' अपडेट किया गया।';
  }

  @override
  String get peopleContactProfileUpdated => 'संपर्क प्रोफ़ाइल अपडेट की गई।';

  @override
  String get peopleContactProfileUpdateFailed =>
      'संपर्क प्रोफ़ाइल अपडेट करने में विफल।';

  @override
  String get peopleEditContactProfile => 'संपर्क प्रोफ़ाइल संपादित करें';

  @override
  String get peopleSaveProfileChanges => 'प्रोफ़ाइल परिवर्तन सहेजें';

  @override
  String get peopleBackToPeople => 'लोगों पर वापस जाएँ';

  @override
  String get peopleNetBalanceUpper => 'शुद्ध शेष';

  @override
  String get peopleScheduleReminder => 'अनुस्मारक शेड्यूल करें';

  @override
  String get peopleNoContactTransactions =>
      'इस संपर्क के लिए अभी तक कोई लेन-देन दर्ज नहीं है।';

  @override
  String get peopleTransactionLogged => 'लेन-देन सफलतापूर्वक दर्ज किया गया।';

  @override
  String get peopleTransactionDeleted => 'लेन-देन हटाया गया।';

  @override
  String get peopleDeleteTransactionTooltip => 'लेन-देन हटाएँ';

  @override
  String get peopleFailedLoadRecords => 'रिकॉर्ड लोड करने में विफल।';

  @override
  String get peopleFinancialGroupsTitle => 'वित्तीय समूह और सिंडिकेट';

  @override
  String get peopleFinancialGroupsSubtitle =>
      'सत्यापित @bnxmail.com भागीदारों के साथ सहयोगी खाते, संयुक्त व्यापार पूल और साझा क्रेडिट सर्कल।';

  @override
  String get peopleCreateGroup => 'समूह बनाएँ';

  @override
  String get peopleCreateFirstGroup => 'अपना पहला समूह बनाएँ';

  @override
  String get peopleUnableLoadGroups => 'वित्तीय समूह लोड करने में असमर्थ।';

  @override
  String get peopleNoGroupsTitle => 'अभी तक कोई वित्तीय समूह नहीं';

  @override
  String get peopleNoGroupsDesc =>
      'एक संयुक्त सिंडिकेट, बचत सर्कल या परियोजना व्यय पूल बनाएँ। @bnxmail.com पते का उपयोग करके भागीदारों को आमंत्रित करें।';

  @override
  String get peopleModelSyndicateUpper => 'व्यापार सिंडिकेट';

  @override
  String get peopleModelSavingsUpper => 'बचत और योगदान पूल';

  @override
  String get peopleModelProjectUpper => 'परियोजना खर्च';

  @override
  String get peopleModelLendingUpper => 'ऋण और क्रेडिट सर्कल';

  @override
  String get peopleModelSyndicate => 'व्यापार सिंडिकेट';

  @override
  String get peopleModelSavings => 'बचत और योगदान पूल';

  @override
  String get peopleModelProject => 'परियोजना खर्च';

  @override
  String get peopleModelLending => 'ऋण और क्रेडिट सर्कल';

  @override
  String get peopleCollaborativeGroup => 'सहयोगी वित्तीय समूह';

  @override
  String get peopleContributedUpper => 'योगदान';

  @override
  String get peopleOpenLedger => 'खाता खोलें';

  @override
  String peopleGroupCreated(String name) {
    return 'समूह \'$name\' बनाया गया।';
  }

  @override
  String get peopleGroupDeleted => 'समूह हटाया गया।';

  @override
  String get peopleDeleteGroup => 'समूह हटाएँ';

  @override
  String get peopleBackToGroups => 'समूहों पर वापस जाएँ';

  @override
  String get peopleIncomingRequestsTitle => 'आने वाले अनुरोध और आमंत्रण';

  @override
  String get peopleIncomingRequestsSubtitle =>
      'आपके @bnxmail.com पते पर भेजे गए संपर्क कनेक्शन और वित्तीय समूह आमंत्रण।';

  @override
  String peopleRoleLabel(String role) {
    return 'भूमिका: $role';
  }

  @override
  String get peopleJoinedGroup => 'समूह में शामिल हुए।';

  @override
  String get peopleRequestAccepted => 'अनुरोध स्वीकार किया गया।';

  @override
  String get peopleInvitationDeclined => 'आमंत्रण अस्वीकार किया गया।';

  @override
  String get peopleRequestDeclined => 'अनुरोध अस्वीकार किया गया।';

  @override
  String get peopleJoin => 'शामिल हों';

  @override
  String get peopleJoinGroup => 'समूह में शामिल हों';

  @override
  String get peopleAccept => 'स्वीकार करें';

  @override
  String get peopleDecline => 'अस्वीकार करें';

  @override
  String get peopleUnableLoadRequests => 'आने वाले अनुरोध लोड करने में असमर्थ।';

  @override
  String get peopleNoPendingRequests => 'कोई लंबित संपर्क अनुरोध नहीं';

  @override
  String get peopleNoPendingRequestsDesc =>
      'जब कोई आपके @bnxmail.com पते को अपनी निर्देशिका में जोड़ता है, तो आप यहाँ उनका कनेक्शन अनुरोध स्वीकार या अस्वीकार कर सकते हैं।';

  @override
  String get peopleSentLent => 'भेजा / उधार दिया';

  @override
  String get peopleReceivedBorrowed => 'प्राप्त / उधार लिया';

  @override
  String get peopleColExecutionDate => 'निष्पादन तिथि';

  @override
  String get peopleColNetworkContact => 'नेटवर्क संपर्क';

  @override
  String get peopleColActivityDesc => 'गतिविधि विवरण';

  @override
  String get peopleColLedgerFlow => 'खाता प्रवाह';

  @override
  String get peopleSortHighLow => 'अधिक → कम';

  @override
  String get peopleSortLowHigh => 'कम → अधिक';

  @override
  String get peopleNoP2pActivities => 'कोई दर्ज P2P गतिविधि नहीं मिली।';

  @override
  String get peopleColDueDate => 'देय तिथि';

  @override
  String get peopleColContact => 'संपर्क';

  @override
  String get peopleColMemo => 'मेमो';

  @override
  String get peopleCompleted => 'पूर्ण';

  @override
  String get peopleZeroPendingAlerts => 'कोई लंबित अलर्ट निर्धारित नहीं।';

  @override
  String get peopleAlertSent => 'पुनर्भुगतान अलर्ट भेजा गया।';

  @override
  String get peopleSend => 'भेजें';

  @override
  String get peopleDeleteReminderTooltip => 'अनुस्मारक हटाएँ';

  @override
  String get peopleReminderRemoved => 'अनुस्मारक हटाया गया।';

  @override
  String get peopleMarkPending => 'लंबित चिह्नित करें';

  @override
  String get peopleMarkCompleted => 'पूर्ण चिह्नित करें';

  @override
  String get peopleAlertMarkedPending => 'अलर्ट लंबित चिह्नित किया गया।';

  @override
  String get peopleAlertMarkedCompleted => 'अलर्ट पूर्ण चिह्नित किया गया।';

  @override
  String get peopleUpdateContactTitle => 'पीपल संपर्क अपडेट करें';

  @override
  String get peopleEnrollContactTitle => 'नया संपर्क जोड़ें';

  @override
  String get peopleEnrollSubtitle =>
      'उनके सत्यापित @bnxmail.com पते से जुड़ें।';

  @override
  String get peopleSelectNetworkRole => 'नेटवर्क भूमिका चुनें';

  @override
  String get peopleFullIdentityNameRequired => 'पूरा पहचान नाम *';

  @override
  String get peopleHintIdentityName => 'जैसे कार्तिक';

  @override
  String get peopleNetworkRole => 'नेटवर्क भूमिका';

  @override
  String get peopleNetworkRoleRequired => 'नेटवर्क भूमिका *';

  @override
  String get peopleCompanyLabel => 'कंपनी लेबल';

  @override
  String get peopleHintCompany => 'जैसे डंडर मिफ्लिन';

  @override
  String get peoplePhoneContactRequired => 'फ़ोन संपर्क *';

  @override
  String get peopleEmailBnxRequired => 'ई-मेल पता (bnxmail) *';

  @override
  String get peopleOnlyBnxAcceptedNote =>
      'केवल @bnxmail.com स्वीकार्य है। स्वीकृति के लिए अनुरोध भेजा जाएगा।';

  @override
  String get peopleCreateContactNode => 'संपर्क नोड बनाएँ';

  @override
  String get peopleRoleFriend => 'मित्र';

  @override
  String get peopleRoleFamily => 'परिवार';

  @override
  String get peopleRoleColleague => 'सहकर्मी';

  @override
  String get peopleRoleBusinessPartner => 'व्यापार भागीदार';

  @override
  String get peopleRoleClient => 'ग्राहक';

  @override
  String get peopleRoleVendor => 'विक्रेता';

  @override
  String get peopleRoleOthersCustom => 'अन्य (कस्टम)';

  @override
  String get peopleErrNameRequired => 'पूरा पहचान नाम आवश्यक है';

  @override
  String get peopleErrNameMin => 'नाम कम से कम 2 अक्षरों का होना चाहिए';

  @override
  String get peopleErrPhoneRequired => 'मोबाइल नंबर आवश्यक है';

  @override
  String get peopleErrPhoneInvalid => 'मान्य फ़ोन नंबर दर्ज करें';

  @override
  String get peopleErrEmailRequired => 'ई-मेल (@bnxmail.com) पता आवश्यक है';

  @override
  String get peopleErrEmailBnx =>
      'केवल @bnxmail.com स्वीकार्य है (जैसे name@bnxmail.com)';

  @override
  String get peopleErrSaveContact =>
      'संपर्क सहेजने में विफल। कृपया पुनः प्रयास करें।';

  @override
  String get peopleErrAccountChanged =>
      'सक्रिय खाता बदल गया है। जारी रखने के लिए यह फ़ॉर्म फिर से खोलें।';

  @override
  String get peopleNewFinancialGroup => 'नया वित्तीय समूह';

  @override
  String get peopleNewGroupSubtitle =>
      'सत्यापित @bnxmail.com भागीदारों के साथ साझा सिंडिकेट या पूल बनाएँ।';

  @override
  String get peopleCloseDialogTooltip => 'संवाद बंद करें';

  @override
  String get peopleGroupTitleLabel => 'समूह शीर्षक';

  @override
  String get peopleHintGroupTitle => 'जैसे Q4 इन्वेंटरी सिंडिकेट या रिटेल पूल';

  @override
  String get peopleDescPurposeLabel => 'विवरण और उद्देश्य';

  @override
  String get peopleHintDescPurpose =>
      'पूंजी उद्देश्य, व्यय सीमाएँ या निपटान आवृत्ति लिखें...';

  @override
  String get peopleGroupFinancialModel => 'समूह वित्तीय मॉडल';

  @override
  String get peopleTargetPoolOptional => 'लक्ष्य पूल राशि (वैकल्पिक)';

  @override
  String get peopleInviteGroupPartners =>
      'समूह भागीदारों को आमंत्रित करें (केवल @bnxmail.com)';

  @override
  String get peopleHintPartnerName => 'नाम';

  @override
  String get peopleAdd => 'जोड़ें';

  @override
  String get peoplePartnerInviteNote =>
      'भागीदारों को उनके @bnxmail.com पते पर आमंत्रण मिलेगा।';

  @override
  String get peopleCreateGroupSendInvites => 'समूह बनाएँ और आमंत्रण भेजें';

  @override
  String get peopleRoleMember => 'सदस्य';

  @override
  String get peopleRoleAdmin => 'व्यवस्थापक';

  @override
  String get peopleRoleViewer => 'दर्शक';

  @override
  String get peopleErrValidBnx => 'मान्य @bnxmail.com पता दर्ज करें।';

  @override
  String get peopleErrPartnerAdded => 'भागीदार पहले से जोड़ा गया है।';

  @override
  String get peopleErrGroupNameMin =>
      'समूह का नाम कम से कम 2 अक्षरों का होना चाहिए';

  @override
  String get peopleErrCreateGroup =>
      'वित्तीय समूह बनाने में विफल। कृपया पुनः प्रयास करें।';

  @override
  String get peopleShareSummaryTooltip => 'सारांश साझा करें';

  @override
  String get peopleLedgerSummaryCopied =>
      'खाता सारांश क्लिपबोर्ड पर कॉपी किया गया।';

  @override
  String get peopleConsolidatedLedgerUpper => 'समेकित खाता स्थिति';

  @override
  String get peopleDirectLedgerUpper => 'प्रत्यक्ष खाता गतिविधि';

  @override
  String get peopleSearchEntriesHint => 'प्रविष्टियाँ खोजें...';

  @override
  String get peopleZeroFinancialAssets => 'कोई वित्तीय प्रविष्टि दर्ज नहीं है।';

  @override
  String get peopleLent => 'उधार दिया';

  @override
  String get peopleBorrowed => 'उधार लिया';

  @override
  String get peopleLentUpper => 'उधार दिया';

  @override
  String get peopleBorrowedUpper => 'उधार लिया';

  @override
  String get peopleEditEntryTooltip => 'प्रविष्टि संपादित करें';

  @override
  String get peopleDeleteEntryTooltip => 'प्रविष्टि हटाएँ';

  @override
  String get peopleMaturityDueAlertsUpper => 'परिपक्वता देय अलर्ट';

  @override
  String get peopleAllAccountsCleared => 'सभी खाते साफ़ हैं।';

  @override
  String get peopleMaturityReminder => 'परिपक्वता अनुस्मारक';

  @override
  String get peopleEditAlarmTooltip => 'अलार्म संपादित करें';

  @override
  String get peopleDeleteAlarmTooltip => 'अलार्म हटाएँ';

  @override
  String get peopleEditEntryUpper => 'प्रविष्टि संपादित करें';

  @override
  String get peopleLogNewEntryUpper => 'नई प्रविष्टि दर्ज करें';

  @override
  String get peopleDirectionUpper => 'दिशा';

  @override
  String get peopleILentMoney => 'मैंने पैसे उधार दिए (+)';

  @override
  String get peopleIBorrowedMoney => 'मैंने पैसे उधार लिए (-)';

  @override
  String get peopleDateUpper => 'तिथि';

  @override
  String get peopleMemoNarrativeUpper => 'मेमो / विवरण';

  @override
  String get peopleHintRegistryNote => 'रजिस्ट्री नोट...';

  @override
  String get peopleUpdateEntry => 'प्रविष्टि अपडेट करें';

  @override
  String get peopleSubmitEntry => 'प्रविष्टि सबमिट करें';

  @override
  String get peopleEditMaturityAlarmUpper => 'परिपक्वता अलार्म संपादित करें';

  @override
  String get peopleSetMaturityAlarmUpper => 'परिपक्वता अलार्म सेट करें';

  @override
  String get peoplePurposeDetailsUpper => 'उद्देश्य / विवरण';

  @override
  String get peopleHintHandloanDate => 'जैसे हैंडलोन पुनर्भुगतान तिथि';

  @override
  String get peopleDueMaturityUpper => 'देय परिपक्वता';

  @override
  String get peopleUpdateAlarm => 'अलार्म अपडेट करें';

  @override
  String get peopleEnableAlarm => 'अलार्म सक्षम करें';

  @override
  String get peopleCancelEntry => 'प्रविष्टि रद्द करें';

  @override
  String get peopleCancelAlarm => 'अलार्म रद्द करें';

  @override
  String get peopleRecordTransaction => 'लेन-देन दर्ज करें';

  @override
  String get peopleSetMaturityDue => 'परिपक्वता तिथि सेट करें';

  @override
  String get peopleErrAmountPositive => '0 से अधिक मान्य राशि दर्ज करें।';

  @override
  String get peopleErrAlarmPurpose =>
      'अलार्म के लिए उद्देश्य / विवरण दर्ज करें।';

  @override
  String get peopleErrExpectedAmount => 'मान्य अपेक्षित राशि दर्ज करें।';

  @override
  String get peopleTxUpdated => 'लेन-देन अपडेट किया गया।';

  @override
  String get peopleTxRecorded => 'लेन-देन दर्ज किया गया।';

  @override
  String get peopleAlarmUpdated => 'परिपक्वता अलार्म अपडेट किया गया।';

  @override
  String get peopleAlarmEnabled => 'परिपक्वता अलार्म सक्षम किया गया।';

  @override
  String get peopleAlarmRemoved => 'परिपक्वता अलार्म हटाया गया।';

  @override
  String get peopleLogP2pTitle => 'P2P लेन-देन दर्ज करें';

  @override
  String get peopleLogP2pSubtitle =>
      'पीपल संपर्क के साथ दिए या प्राप्त किए गए पैसे दर्ज करें।';

  @override
  String get peopleTargetContactRequired => 'लक्ष्य संपर्क *';

  @override
  String get peopleSelectAccountChooseContact =>
      'संपर्क चुनने के लिए खाता चुनें।';

  @override
  String get peopleUnableLoadContacts => 'संपर्क लोड करने में असमर्थ।';

  @override
  String get peopleNoContactsFirst =>
      'कोई संपर्क नहीं मिला। पहले एक पीपल संपर्क जोड़ें।';

  @override
  String get peopleSelectContactHint => 'संपर्क चुनें...';

  @override
  String get peopleDirectionRequired => 'लेन-देन दिशा *';

  @override
  String get peopleIGaveLent => 'मैंने दिया / उधार दिया';

  @override
  String get peopleIGotReceived => 'मुझे मिला / प्राप्त हुआ';

  @override
  String get peopleDateRequired => 'तिथि *';

  @override
  String get peopleNotesDescription => 'नोट्स / विवरण';

  @override
  String get peopleHintLunchSplit => 'जैसे लंच स्प्लिट या मित्रवत ऋण';

  @override
  String get peopleSaveTransaction => 'लेन-देन सहेजें';

  @override
  String get peopleErrSelectValidContact =>
      'अपनी पीपल निर्देशिका से मान्य संपर्क चुनें';

  @override
  String get peopleErrAmountExceeds => 'राशि अधिकतम अनुमत सीमा से अधिक है';

  @override
  String get peopleErrLogTxFailed =>
      'लेन-देन दर्ज करने में विफल। कृपया पुनः प्रयास करें।';

  @override
  String get peopleScheduleReturnReminder => 'वापसी अनुस्मारक शेड्यूल करें';

  @override
  String get peopleMemoLabelRequired => 'मेमो लेबल / नोट *';

  @override
  String get peopleHintFollowUpAdvance => 'जैसे अग्रिम पर फॉलो-अप';

  @override
  String get peopleMaturityDueDateRequired => 'परिपक्वता / देय तिथि *';

  @override
  String get peopleErrEnterMemo => 'अनुस्मारक मेमो या नोट दर्ज करें';

  @override
  String get peopleReminderScheduled =>
      'पुनर्भुगतान अलर्ट सफलतापूर्वक शेड्यूल किया गया।';

  @override
  String get peopleErrScheduleReminder =>
      'अनुस्मारक शेड्यूल करने में विफल। कृपया पुनः प्रयास करें।';

  @override
  String get peopleSyndicateUpper => 'सिंडिकेट';

  @override
  String get peopleRecordEntry => 'प्रविष्टि दर्ज करें';

  @override
  String get peopleInviteMember => 'सदस्य आमंत्रित करें';

  @override
  String get peopleNetBalancesOverview => 'शुद्ध शेष और सारांश';

  @override
  String get peopleTotalContributedUpper => 'कुल योगदान';

  @override
  String get peopleNetFundInHandUpper => 'हाथ में शुद्ध निधि';

  @override
  String get peopleTargetPoolUpper => 'लक्ष्य पूल';

  @override
  String get peopleOpenPool => 'खुला पूल';

  @override
  String get peopleToGivePrivateUpper => 'देना है (निजी)';

  @override
  String get peopleOnlyYou => 'केवल आप';

  @override
  String get peopleMemberPositionsTitle =>
      'सदस्य वित्तीय स्थिति और शुद्ध बकाया';

  @override
  String get peopleNoMembersInvite =>
      'अभी तक कोई सदस्य नहीं। @bnxmail.com का उपयोग करके भागीदारों को आमंत्रित करें।';

  @override
  String get peopleColMember => 'सदस्य';

  @override
  String get peopleColRoleStatus => 'भूमिका / स्थिति';

  @override
  String get peopleColTotalPaid => 'कुल भुगतान';

  @override
  String get peopleColContributed => 'योगदान';

  @override
  String get peopleColOwed => 'बकाया';

  @override
  String get peopleColNetBalance => 'शुद्ध शेष';

  @override
  String get peopleColMoneyToGive => 'देने के लिए पैसे';

  @override
  String get peopleEditNote => 'नोट संपादित करें';

  @override
  String get peopleSharedEntriesTitle => 'साझा वित्तीय प्रविष्टियाँ';

  @override
  String get peopleNoGroupTxYet =>
      'अभी तक कोई वित्तीय लेन-देन दर्ज नहीं है। योगदान, खर्च या निपटान दर्ज करने के लिए \"प्रविष्टि दर्ज करें\" पर क्लिक करें।';

  @override
  String get peopleGroupEntry => 'समूह प्रविष्टि';

  @override
  String get peopleGroupGovernanceTitle => 'समूह शासन और प्रतिभागी';

  @override
  String get peopleInvitePartner => 'भागीदार आमंत्रित करें';

  @override
  String get peopleMyPrivateNote => 'मेरा निजी नोट (केवल मेरे लिए)';

  @override
  String get peopleAddNoteToGive => '+ देने के लिए नोट';

  @override
  String get peopleNoPrivateCommitment =>
      'अभी तक कोई निजी प्रतिबद्धता सेट नहीं है';

  @override
  String get peoplePendingInvite => 'लंबित आमंत्रण';

  @override
  String get peopleActiveMember => 'सक्रिय सदस्य';

  @override
  String get peopleRemove => 'हटाएँ';

  @override
  String get peopleMemberRemoved => 'सदस्य हटाया गया।';

  @override
  String get peopleGroupTxDeleted => 'समूह लेन-देन हटाया गया।';

  @override
  String get peoplePrivateNoteSaved =>
      'निजी नोट सहेजा गया (केवल आपको दिखाई देता है)।';

  @override
  String get peoplePrivateNoteDeleted => 'निजी नोट हटाया गया।';

  @override
  String get peopleGroupTxAdded => 'समूह लेन-देन जोड़ा गया।';

  @override
  String get peopleRecordGroupTx => 'समूह लेन-देन दर्ज करें';

  @override
  String get peopleTitleDescRequired => 'शीर्षक / विवरण *';

  @override
  String get peopleHintSupplierBatch =>
      'जैसे आपूर्तिकर्ता बैच भुगतान या प्रारंभिक पूंजी';

  @override
  String get peopleSaveEntry => 'प्रविष्टि सहेजें';

  @override
  String get peopleEntryType => 'प्रविष्टि प्रकार';

  @override
  String get peopleEntryGroupExpense => 'समूह खर्च';

  @override
  String get peopleEntryMemberDeposit => 'सदस्य जमा';

  @override
  String get peopleEntryMemberLoan => 'सदस्य ऋण';

  @override
  String get peopleEntrySettlement => 'निपटान';

  @override
  String get peopleErrTitleDescRequired => 'शीर्षक / विवरण आवश्यक है।';

  @override
  String get peopleErrSaveEntry => 'प्रविष्टि सहेजने में विफल।';

  @override
  String get peopleInvitePartnerToGroup => 'समूह में भागीदार आमंत्रित करें';

  @override
  String get peoplePartnerName => 'भागीदार का नाम';

  @override
  String get peopleHintRamesh => 'जैसे रमेश पटेल';

  @override
  String get peoplePartnerBnxEmailRequired => 'भागीदार @bnxmail.com ईमेल *';

  @override
  String get peopleOnlyOfficialBnx =>
      'केवल आधिकारिक @bnxmail.com खाते ही वित्तीय आमंत्रण प्राप्त कर सकते हैं';

  @override
  String get peopleAssignedAccessRole => 'नियत पहुंच भूमिका';

  @override
  String get peopleDispatchInvitation => 'आमंत्रण भेजें';

  @override
  String get peopleRoleMemberDesc =>
      'सदस्य (खाता देख सकते हैं और योगदान कर सकते हैं)';

  @override
  String get peopleRoleManagerDesc =>
      'प्रबंधक (लेन-देन दर्ज और संपादित कर सकते हैं)';

  @override
  String get peopleRoleAuditorDesc =>
      'लेखापरीक्षक (केवल पढ़ने योग्य वित्तीय लेखापरीक्षक)';

  @override
  String get peoplePrivateMemberNote => 'निजी सदस्य नोट';

  @override
  String get peopleOnlyVisibleToYou => 'केवल आपको दिखाई देता है';

  @override
  String get peopleTargetMemberUpper => 'लक्ष्य सदस्य';

  @override
  String get peopleHowMuchGive => 'आप कितने पैसे देंगे? ';

  @override
  String get peoplePrivateMemoOptional => 'निजी मेमो / कारण (वैकल्पिक)';

  @override
  String get peopleHintRawMaterials =>
      'जैसे कच्चे माल के हिस्से के लिए, अगले मंगलवार को तय किया जाएगा...';

  @override
  String get peoplePrivateNotePrivacy =>
      'यह नोट और राशि किसी अन्य समूह सदस्य या व्यवस्थापक को कभी नहीं दिखाई देगी।';

  @override
  String get peopleSavePrivateNote => 'निजी नोट सहेजें';

  @override
  String peopleMaturesDate(String date) {
    return 'परिपक्वता: $date';
  }

  @override
  String peopleFilterColumnTooltip(String column) {
    return '$column फ़िल्टर करें';
  }

  @override
  String get peopleNoMatchingContacts => 'कोई मेल खाने वाला संपर्क नहीं मिला।';

  @override
  String get peopleTotalExpensesUpper => 'कुल खर्च';

  @override
  String peopleContactPinned(String name) {
    return '$name शीर्ष पर पिन किया गया।';
  }

  @override
  String peopleMembersCount(int count) {
    return 'सदस्य ($count)';
  }

  @override
  String peopleTransactionsCount(int count) {
    return 'लेनदेन ($count)';
  }

  @override
  String get peopleAmountUpper => 'राशि (₹)';

  @override
  String get peoplePayableUpper => 'देय';

  @override
  String peoplePendingCountParen(int count) {
    return '($count लंबित)';
  }

  @override
  String peopleContactUnpinned(String name) {
    return '$name अनपिन किया गया।';
  }

  @override
  String peopleContactConnectionsCount(int count) {
    return 'संपर्क कनेक्शन ($count)';
  }

  @override
  String peopleInvitedBy(String name) {
    return '$name द्वारा आमंत्रित';
  }

  @override
  String peopleInvitationSentTo(String email) {
    return '$email को निमंत्रण भेजा गया।';
  }

  @override
  String peopleInvitedCount(int count) {
    return '$count आमंत्रित';
  }

  @override
  String peopleActiveCount(int count) {
    return '$count सक्रिय';
  }

  @override
  String peoplePendingInvitationsCount(int count) {
    return 'लंबित निमंत्रण ($count)';
  }

  @override
  String get peopleExpectedUpper => 'अपेक्षित (₹)';

  @override
  String peopleReviewAllCount(int count) {
    return 'सभी की समीक्षा करें ($count)';
  }

  @override
  String peoplePoolGoal(String amount) {
    return 'पूल लक्ष्य: $amount';
  }

  @override
  String get peopleClaimCapRequired => 'दावा सीमा (₹) *';

  @override
  String get peopleReceivableUpper => 'प्राप्य';

  @override
  String peopleCollectedPercent(int percent) {
    return '$percent% एकत्रित';
  }

  @override
  String peopleGroupInvitesCount(int count) {
    return 'वित्तीय समूह निमंत्रण ($count)';
  }

  @override
  String get txnTotalOutflowUpper => 'कुल जावक (व्यय)';

  @override
  String txnCustomerPaymentRecorded(String amount) {
    return 'ग्राहक भुगतान रिकॉर्ड किया गया ($amount)।';
  }

  @override
  String txnSupplierPaymentRecorded(String amount) {
    return 'आपूर्तिकर्ता भुगतान रिकॉर्ड किया गया ($amount)।';
  }

  @override
  String get txnEndpointUnavailable =>
      'इस अनुभाग के लिए बैकएंड एंडपॉइंट उपलब्ध नहीं है।';

  @override
  String get txnDisburseSupplierFunds => 'आपूर्तिकर्ता निधि वितरित करें';

  @override
  String get txnSubmitting => 'सबमिट हो रहा है...';

  @override
  String get txnAddTransaction => 'लेनदेन जोड़ें';

  @override
  String get txnColInvoiceLinked => 'लिंक किया गया चालान';

  @override
  String get txnColDueDate => 'देय तिथि';

  @override
  String get txnNoCustomerReceiptsDesc =>
      'इस खाते के लिए कोई ग्राहक भुगतान रसीद नहीं मिली।';

  @override
  String get txnReceivePaymentDesc => 'ग्राहक से प्राप्त धन रिकॉर्ड करें';

  @override
  String get txnFailed => 'विफल';

  @override
  String get txnColCustomerName => 'ग्राहक का नाम';

  @override
  String get txnTabIncomeInflow => 'आय (आवक)';

  @override
  String get txnRegistersUnavailableTitle => 'बैंक और नकद रजिस्टर अनुपलब्ध';

  @override
  String get txnOutflow => 'जावक';

  @override
  String get txnNoOverdueReceivablesDesc =>
      'इस खाते के लिए कोई अतिदेय प्राप्य नहीं लौटाया गया।';

  @override
  String get txnAddTransactionLower => 'लेनदेन जोड़ें';

  @override
  String get txnSupplierIdLabel => 'आपूर्तिकर्ता आईडी';

  @override
  String txnNoTxMatchQuery(String query) {
    return '\"$query\" से मेल खाने वाला कोई लेनदेन नहीं।';
  }

  @override
  String get txnPaidAmountOutflowLabel => 'भुगतान राशि (जावक, ₹)';

  @override
  String get txnAvailableBalancesUpper => 'उपलब्ध शेष';

  @override
  String get txnEnterIdHint => 'अपने रिकॉर्ड से आईडी दर्ज करें';

  @override
  String get txnOverdueUnavailableTitle => 'अतिदेय अनुस्मारक अनुपलब्ध';

  @override
  String get txnErrSelectSupportedMode => 'समर्थित भुगतान माध्यम चुनें।';

  @override
  String get txnColSupplier => 'आपूर्तिकर्ता';

  @override
  String get txnSelectSupplierLabel => 'आपूर्तिकर्ता चुनें';

  @override
  String get txnUnableLoadRecords => 'रिकॉर्ड लोड करने में असमर्थ';

  @override
  String get txnNoRegistersDesc =>
      'भुगतान रिपोर्ट में इस खाते के लिए कोई रजिस्टर नहीं है।';

  @override
  String get txnRequestFailed => 'अनुरोध विफल रहा।';

  @override
  String get txnPaidAmountReceiptLabel => 'प्राप्त राशि (रसीद, ₹)';

  @override
  String get txnDisbursementModeLabel => 'संवितरण माध्यम';

  @override
  String get txnFailedLoadDirectory => 'निर्देशिका लोड करने में विफल।';

  @override
  String get txnSearchTransactionsTooltip => 'लेनदेन खोजें';

  @override
  String get txnRegistersUnavailableDesc =>
      'बैंक या नकद रजिस्टर शेष लोड करने के लिए कोई बैकएंड एंडपॉइंट उपलब्ध नहीं है।';

  @override
  String get txnReadOnly => 'केवल पढ़ने के लिए';

  @override
  String get txnRecordSupplierDisbursement =>
      'आपूर्तिकर्ता संवितरण रिकॉर्ड करें';

  @override
  String get txnSelectAccountViewRecords =>
      'भुगतान रिकॉर्ड देखने से पहले खाता चुनें या साइन इन करें।';

  @override
  String get txnColPaidAmount => 'भुगतान की गई राशि';

  @override
  String get txnSubtitle =>
      'अपनी सभी धन प्रविष्टियों, आय, व्यय और खातों को रिकॉर्ड और ट्रैक करें।';

  @override
  String get txnNoMatchingRecords => 'कोई मेल खाने वाला रिकॉर्ड नहीं';

  @override
  String get txnNoSupplierPaymentsDesc =>
      'इस खाते के लिए कोई आपूर्तिकर्ता भुगतान रिकॉर्ड नहीं मिला।';

  @override
  String get txnNoSupplierPayments => 'कोई आपूर्तिकर्ता भुगतान नहीं मिला।';

  @override
  String get txnNoRegistersTitle => 'कोई बैंक या नकद रजिस्टर नहीं';

  @override
  String get txnLiveUpper => 'लाइव';

  @override
  String get txnNoCustomerReceipts => 'कोई ग्राहक भुगतान रसीद नहीं मिली।';

  @override
  String get txnTitle => 'लेनदेन';

  @override
  String get txnLoadingSemantics => 'लेनदेन लोड हो रहे हैं';

  @override
  String get txnReadOnlyTooltip =>
      'बैकएंड अनुबंध में अनुस्मारक क्रियाएं उपलब्ध नहीं हैं';

  @override
  String get txnCashUpper => 'नकद';

  @override
  String get txnClearSearchTooltip => 'खोज साफ़ करें';

  @override
  String get txnSearchRecordsHint => 'रिकॉर्ड खोजें';

  @override
  String get txnErrValidPositiveAmount => 'मान्य धनात्मक राशि दर्ज करें।';

  @override
  String get txnNoSuppliersForAccount =>
      'इस खाते के लिए कोई आपूर्तिकर्ता नहीं मिला';

  @override
  String get txnSelectCustomerLabel => 'ग्राहक चुनें';

  @override
  String get txnRecordCustomerPayment => 'ग्राहक भुगतान रिकॉर्ड करें';

  @override
  String get txnCustomerRecordsUnavailable => 'ग्राहक आय रिकॉर्ड अनुपलब्ध';

  @override
  String get txnCustomerIdLabel => 'ग्राहक आईडी';

  @override
  String get txnTabBankCashRegisters => 'बैंक और नकद रजिस्टर';

  @override
  String get txnPaymentFallback => 'भुगतान';

  @override
  String get txnErrSelectValidSupplier => 'मान्य आपूर्तिकर्ता चुनें।';

  @override
  String get txnColOverduePeriod => 'अतिदेय अवधि';

  @override
  String txnAccountPrefix(String account) {
    return 'खाता: $account';
  }

  @override
  String get txnColOverdueBalance => 'अतिदेय शेष';

  @override
  String get txnCloseSearchTooltip => 'खोज बंद करें';

  @override
  String get txnSelectAccountViewRegisters =>
      'बैंक और नकद रजिस्टर देखने के लिए खाता चुनें।';

  @override
  String txnMissingBackendContract(String contract) {
    return 'अनुपलब्ध बैकएंड अनुबंध: $contract';
  }

  @override
  String get txnChooseCustomerHint => 'ग्राहक चुनें';

  @override
  String get txnCouldNotLoadRecorded =>
      'रिकॉर्ड किए गए लेनदेन लोड नहीं हो सके।';

  @override
  String txnOfTotal(String total) {
    return '$total में से';
  }

  @override
  String get txnTabOverdueReminders => 'अतिदेय अनुस्मारक';

  @override
  String get txnInflow => 'आवक';

  @override
  String txnErrAmountExceedsMax(String max) {
    return 'राशि $max से अधिक नहीं हो सकती';
  }

  @override
  String get txnColOriginalAmount => 'मूल राशि';

  @override
  String get txnErrFixHighlightedFields =>
      'कृपया हाइलाइट किए गए फ़ील्ड ठीक करें।';

  @override
  String get txnOverdueCardTitle =>
      'अतिदेय ग्राहक खाता अनुस्मारक (myBillBook प्रवाह)';

  @override
  String txnAccountNo(String number) {
    return 'खाता संख्या: $number';
  }

  @override
  String get txnFailedLoadReports => 'भुगतान रिपोर्ट लोड करने में विफल।';

  @override
  String get txnTotalInflowUpper => 'कुल आवक (आय)';

  @override
  String get txnLoadingDirectory => 'सत्यापित निर्देशिका लोड हो रही है...';

  @override
  String get txnPaySupplierDesc =>
      'आपूर्तिकर्ता को किए गए भुगतान को रिकॉर्ड करें';

  @override
  String get txnColDate => 'तिथि';

  @override
  String get txnDirectoryUnavailableHelper =>
      'निर्देशिका खोज उपलब्ध नहीं है। सबमिट करने से पहले आईडी सत्यापित करें।';

  @override
  String get txnReceivePayment => 'भुगतान प्राप्त करें';

  @override
  String get txnColMode => 'माध्यम';

  @override
  String get txnColInvoiceLinkedId => 'लिंक किया गया चालान आईडी';

  @override
  String get txnErrSelectValidCustomer => 'मान्य ग्राहक चुनें।';

  @override
  String get txnColReceiptId => 'रसीद आईडी';

  @override
  String get txnPaymentModeLabel => 'भुगतान माध्यम';

  @override
  String get txnColCustomer => 'ग्राहक';

  @override
  String get txnChooseSupplierHint => 'आपूर्तिकर्ता चुनें';

  @override
  String get txnAvailable => 'उपलब्ध';

  @override
  String get txnRetryTransactions => 'लेनदेन पुनः प्रयास करें';

  @override
  String get txnColReconciliation => 'मिलान';

  @override
  String get txnCurrentBalance => 'वर्तमान शेष:';

  @override
  String get txnNoCustomersForAccount => 'इस खाते के लिए कोई ग्राहक नहीं मिला';

  @override
  String get txnTabExpensesOutflow => 'व्यय (जावक)';

  @override
  String get txnErrEnterValidSupplierId => 'मान्य आपूर्तिकर्ता आईडी दर्ज करें।';

  @override
  String get txnSelectAccountBanner =>
      'भुगतान रिपोर्ट लोड करने और लेनदेन रिकॉर्ड करने के लिए एक खाता चुनें।';

  @override
  String get txnSupplierRecordsUnavailable =>
      'आपूर्तिकर्ता व्यय रिकॉर्ड अनुपलब्ध';

  @override
  String get txnErrSubmitPayment =>
      'अभी भुगतान सबमिट करने में असमर्थ। कृपया पुनः प्रयास करें।';

  @override
  String get txnNoOverdueReminders => 'कोई अतिदेय अनुस्मारक नहीं मिला।';

  @override
  String get txnNetCashBalanceUpper => 'शुद्ध नकद शेष';

  @override
  String get txnColActions => 'कार्रवाई';

  @override
  String get txnPaySupplier => 'आपूर्तिकर्ता को भुगतान करें';

  @override
  String get txnColReference => 'संदर्भ';

  @override
  String get txnSelectAccountToRecord =>
      'भुगतान रिकॉर्ड करने के लिए खाता चुनें।';

  @override
  String get txnSelectAccountShort => 'खाता चुनें';

  @override
  String get txnErrEnterValidCustomerId => 'मान्य ग्राहक आईडी दर्ज करें।';

  @override
  String get txnColReminderStatus => 'अनुस्मारक स्थिति';

  @override
  String get txnFinalizePaymentCollection => 'भुगतान संग्रह अंतिम रूप दें';

  @override
  String get txnEngineBannerUpper => 'भुगतान और नकदी प्रवाह इंजन';

  @override
  String get segFilterTargetMet => 'लक्ष्य पूरा हुआ';

  @override
  String get segSelectAccountBody =>
      'पृथक लक्ष्य वॉलेट लोड और प्रबंधित करने के लिए शीर्ष बार में एक सक्रिय खाता चुनें।';

  @override
  String segWalletCreated(String name) {
    return 'वॉलेट \'$name\' बनाया गया।';
  }

  @override
  String get segEmptyWalletsDesc =>
      'अलग उद्देश्य-आधारित बकेट सेटअप करें! उदाहरण के लिए, भविष्य के उपकरण, स्टेशनरी या कर जमा खरीदने के लिए क्रमशः धन आरक्षित करें।';

  @override
  String get segFilterInProgress => 'प्रगति पर';

  @override
  String get segTargetAmountUpper => 'लक्ष्य राशि (₹)';

  @override
  String get segNoSegregatedWallets => 'कोई पृथक वॉलेट नहीं';

  @override
  String get segErrEnterPurposeItem => 'उद्देश्य या आइटम का नाम दर्ज करें।';

  @override
  String get segFailedLoadWallets => 'पृथक वॉलेट लोड करने में विफल।';

  @override
  String get segDescriptionOptionalUpper => 'विवरण (वैकल्पिक)';

  @override
  String get segNoMatchingWallets => 'कोई मेल खाने वाला वॉलेट नहीं';

  @override
  String get segWalletUpdated => 'वॉलेट अपडेट किया गया।';

  @override
  String get segSetupPurposeWallet => 'उद्देश्य वॉलेट सेटअप करें';

  @override
  String get segCloseWalletSearchTooltip => 'वॉलेट खोज बंद करें';

  @override
  String get segSavedAllocated => 'आवंटित बचत';

  @override
  String get segFailedDeleteWallet => 'वॉलेट हटाने में विफल।';

  @override
  String get segTargetAccomplishmentUpper => 'लक्ष्य उपलब्धि';

  @override
  String segWalletsCount(int count) {
    return '$count वॉलेट';
  }

  @override
  String get segErrValidTargetAmount =>
      '₹0 से अधिक मान्य लक्ष्य राशि दर्ज करें।';

  @override
  String segFundsAddedTo(String name) {
    return '$name में धन जोड़ा गया।';
  }

  @override
  String segClaimedFromSuccess(String name, String amount) {
    return '$name से $amount प्राप्त किया गया।';
  }

  @override
  String get segSetupTargetWallet => 'लक्ष्य वॉलेट सेटअप करें';

  @override
  String get segNoAllocatedFunds => 'दावा करने के लिए कोई आवंटित धन नहीं है।';

  @override
  String get segLocked => 'लॉक किया गया';

  @override
  String segClaimGoalConfirm(String name, String amount) {
    return '\"$name\" से $amount को वापस अपने मानक शेष में प्राप्त करें?';
  }

  @override
  String get segClaimGoalTitle => 'लक्ष्य निधि का दावा करें?';

  @override
  String get segAllocationLedger => 'आवंटन बहीखाता';

  @override
  String get segFailedUpdateWallet => 'वॉलेट अपडेट करने में विफल।';

  @override
  String segTargetDateMet(String date) {
    return 'लक्ष्य तिथि: $date · लक्ष्य पूरा हुआ';
  }

  @override
  String get segActivateIsolatedContainer => 'पृथक कंटेनर सक्रिय करें';

  @override
  String get segEditWallet => 'वॉलेट संपादित करें';

  @override
  String get segAddCash => 'नकद जोड़ें';

  @override
  String get segTargetWalletsActive => 'सक्रिय लक्ष्य वॉलेट';

  @override
  String segWalletDeleted(String name) {
    return 'वॉलेट \'$name\' हटाया गया।';
  }

  @override
  String get segUnableLoadHistory => 'आवंटन इतिहास लोड करने में असमर्थ।';

  @override
  String get segTargetCapAmountUpper => 'लक्ष्य अधिकतम राशि (INR)';

  @override
  String segTargetDateDueToday(String date) {
    return 'लक्ष्य तिथि: $date · आज देय';
  }

  @override
  String get segGoalCompletionTarget => 'लक्ष्य पूर्णता लक्ष्य';

  @override
  String get segTransferredFromStandard =>
      'धन मानक शेष से स्थानांतरित किया जाता है।';

  @override
  String get segTreasuryActiveUpper => 'कोष सक्रिय';

  @override
  String get segExecutePush => 'स्थानांतरण निष्पादित करें';

  @override
  String get segTargetDateExpiryUpper => 'लक्ष्य तिथि (समाप्ति तिथि)';

  @override
  String get segRecorded => 'रिकॉर्ड किया गया';

  @override
  String get segTitle => 'पृथक्करण वॉलेट';

  @override
  String get segEditGoalWallet => 'लक्ष्य वॉलेट संपादित करें';

  @override
  String get segErrEnterWalletName => 'वॉलेट का नाम दर्ज करें।';

  @override
  String get segTotalIsolatedFunds => 'कुल पृथक निधि';

  @override
  String get segBadgeTargetMetUpper => '🎯 लक्ष्य पूरा';

  @override
  String get segBadgeGrowingUpper => '🌱 बढ़ रहा है';

  @override
  String get segNoAllocationsYet =>
      'अभी तक कोई आवंटन रिकॉर्ड नहीं किया गया है।';

  @override
  String segSavedProgress(String saved, String target) {
    return 'बचत: $saved / $target';
  }

  @override
  String get segTotalIsolated => 'कुल पृथक राशि';

  @override
  String get segClaimGoalBtn => 'लक्ष्य प्राप्त करें!';

  @override
  String get segErrValidAmountPositive => '₹0 से अधिक मान्य राशि दर्ज करें';

  @override
  String get segDeleteWalletTitle => 'लक्ष्य वॉलेट हटाएं?';

  @override
  String get segTargetingWalletUpper => 'लक्षित वॉलेट';

  @override
  String get segSubtitle =>
      'विशिष्ट व्यावसायिक आवश्यकताओं के लिए धन को अलग और सुरक्षित रखने हेतु लक्ष्य-आधारित वॉलेट बनाएं।';

  @override
  String get segHintBriefRationale => 'इस पृथक्करण का संक्षिप्त कारण...';

  @override
  String get segPurposeItemNameUpper => 'उद्देश्य / आइटम का नाम';

  @override
  String get segTargetAccomplishment => 'लक्ष्य उपलब्धि';

  @override
  String get segAllocationValueUpper => 'आवंटन मूल्य (INR)';

  @override
  String get segSearchWalletsHint => 'उद्देश्य वॉलेट खोजें';

  @override
  String get segHintPurposeItem => 'उदा. ऑफिस प्रिंटर, भविष्य का स्टॉक';

  @override
  String get segTargetWalletsActiveUpper => 'सक्रिय लक्ष्य वॉलेट';

  @override
  String get segErrCreateWallet =>
      'वॉलेट बनाने में असमर्थ। कृपया पुनः प्रयास करें।';

  @override
  String get segFilterAllContainers => 'सभी कंटेनर';

  @override
  String segTargetDateLabel(String date) {
    return 'लक्ष्य तिथि: $date';
  }

  @override
  String segDeleteWalletConfirm(String name) {
    return '\"$name\" को हटाएं? यह कार्रवाई पूर्ववत नहीं की जा सकती।';
  }

  @override
  String get segErrValidPositiveAmount => 'मान्य धनात्मक राशि दर्ज करें।';

  @override
  String get segSearchWalletsTooltip => 'वॉलेट खोजें';

  @override
  String get segEngineBannerUpper => 'उद्देश्य वॉलेट और रिजर्व';

  @override
  String get segFilterClaimed => 'दावा किया गया';

  @override
  String get segChooseTargetDateTooltip => 'लक्ष्य तिथि चुनें';

  @override
  String get segTotalIsolatedFundsUpper => 'कुल पृथक निधि';

  @override
  String get segSelectedWalletUpper => 'चयनित वॉलेट';

  @override
  String get segNoWalletsMatchFilter =>
      'इस फ़िल्टर से कोई पृथक वॉलेट मेल नहीं खाता।';

  @override
  String get segTargetCeiling => 'लक्ष्य सीमा';

  @override
  String get segProcessing => 'प्रक्रिया में...';

  @override
  String get segDescriptiveNotesUpper => 'विवरणात्मक नोट्स';

  @override
  String segTargetDateDaysRemaining(String date, int days) {
    return 'लक्ष्य तिथि: $date · $days दिन शेष';
  }

  @override
  String get segClaimGoalFailed =>
      'लक्ष्य प्राप्त करने में विफल। कृपया पुनः प्रयास करें।';

  @override
  String get segTransactionFailed => 'लेनदेन विफल रहा। कृपया पुनः प्रयास करें।';

  @override
  String get segFundSegregationTitle => 'निधि पृथक्करण';

  @override
  String get segBadgeClaimedUpper => 'दावा किया गया';

  @override
  String get segWalletNameUpper => 'वॉलेट का नाम';

  @override
  String get segWalletDetailsTooltip => 'वॉलेट विवरण';

  @override
  String get segGoalCompletionTargetUpper => 'लक्ष्य पूर्णता लक्ष्य';

  @override
  String get segErrChooseTargetDate => 'लक्ष्य तिथि चुनें।';

  @override
  String get segAllocationHistoryUpper => 'आवंटन इतिहास';

  @override
  String get splitPermViewDesc => 'खर्च और शेष राशि देख सकते हैं';

  @override
  String splitParticipantsCountUpper(int count) {
    return 'प्रतिभागी ($count)';
  }

  @override
  String get splitDesignatedPermissionUpper => 'निर्दिष्ट पहुंच अनुमति';

  @override
  String get splitPairSaved => 'पेयर / कंबाइन सहेजा गया।';

  @override
  String get splitCreateTicketTitle => 'स्प्लिट टिकट बनाएं';

  @override
  String splitSettledAmount(String amount) {
    return 'निपटाया गया: $amount';
  }

  @override
  String get splitSortRecent => 'हाल का';

  @override
  String get splitEditSplitTicket => 'स्प्लिट टिकट संपादित करें';

  @override
  String get splitUnpinTicket => 'टिकट अनपिन करें';

  @override
  String get splitErrUpdateTicket => 'टिकट अपडेट करने में विफल।';

  @override
  String splitRemovedFromTicket(String name) {
    return '$name को टिकट से हटाया गया।';
  }

  @override
  String splitSettlementsCountUpper(int count) {
    return 'निपटान ($count)';
  }

  @override
  String get splitSupportsFormats => 'PNG, JPG, WEBP, या PDF (20MB तक) समर्थित';

  @override
  String get splitDescriptionLabel => 'विवरण';

  @override
  String get splitCustomSettlementTitle => 'कस्टम खर्च निपटान';

  @override
  String get splitPaymentHandlerRequired =>
      'भुगतान हैंडलर (संयुक्त भुगतान संभालता है) *';

  @override
  String splitJoinedTitle(String title) {
    return '\"$title\" में शामिल हुए।';
  }

  @override
  String splitPendingCount(int count) {
    return 'लंबित ($count)';
  }

  @override
  String get splitWhoPaid => 'किसने भुगतान किया?';

  @override
  String get splitSettlementFlowUpper => 'निपटान प्रवाह';

  @override
  String splitSelectExpensePaidByUpper(String name) {
    return '$name द्वारा भुगतान किया गया खर्च चुनें';
  }

  @override
  String get splitTotalSpentUpper => 'कुल खर्च';

  @override
  String get splitDeleteTicket => 'टिकट हटाएं';

  @override
  String splitSearchGroupsHint(int count) {
    return '$count समूह, टिकट खोजें...';
  }

  @override
  String get splitHintParticipantKarthik => 'प्रतिभागी का नाम (उदा. कार्तिक)';

  @override
  String get splitIndividualBalancesUpper => 'व्यक्तिगत शेष';

  @override
  String get splitErrValidBnxEmail => 'मान्य @bnxmail.com ईमेल पता दर्ज करें।';

  @override
  String get splitErrPasswordMin4 =>
      'पासवर्ड कम से कम 4 अक्षरों का होना चाहिए।';

  @override
  String get splitBackToAllTickets => 'सभी टिकटों पर वापस जाएं';

  @override
  String get splitSortAmount => 'राशि';

  @override
  String get splitInviteShort => '+ आमंत्रित';

  @override
  String get splitFilterSortGroups => 'समूह फ़िल्टर और क्रमबद्ध करें';

  @override
  String get splitSettlementBadge => 'निपटान';

  @override
  String get splitSearchTicketsHint => 'स्प्लिट टिकट खोजें...';

  @override
  String get splitSubtitle =>
      'सहयोगी बिलों को विभाजित करें, खर्चों को ट्रैक करें, और टीम के सदस्यों के साथ शेष राशि सरल बनाएं।';

  @override
  String get splitErrSelectHandler => 'भुगतान हैंडलर चुनें।';

  @override
  String get splitLoggedExpensesUpper => 'दर्ज किए गए खर्च';

  @override
  String splitRecordedSettlementOf(String amount) {
    return '$amount का निपटान रिकॉर्ड किया गया।';
  }

  @override
  String get splitSharesAllocationsUpper => 'हिस्सा आवंटन';

  @override
  String get splitCreatorAdmin => 'निर्माता और व्यवस्थापक';

  @override
  String get splitHintFamilyCouple => 'उदा. परिवार, युगल, रूममेट्स';

  @override
  String get splitPairCombineNameOptional => 'पेयर / कंबाइन नाम (वैकल्पिक)';

  @override
  String splitTypeLabel(String type) {
    return '$type विभाजन';
  }

  @override
  String splitMembersCount(int count) {
    return '$count सदस्य';
  }

  @override
  String get splitSortName => 'नाम';

  @override
  String get splitErrPasswordsMismatch => 'पासवर्ड मेल नहीं खाते।';

  @override
  String splitTicketCreated(String title) {
    return 'स्प्लिट टिकट \'$title\' बनाया गया।';
  }

  @override
  String splitPinnedCount(int count) {
    return 'पिन किया गया ($count)';
  }

  @override
  String splitChargedPaidLine(String charged, String paid) {
    return 'प्रभारित $charged, भुगतान $paid';
  }

  @override
  String get splitSavePairCombine => 'पेयर / कंबाइन सहेजें';

  @override
  String get splitTicketTitleHint => 'टिकट शीर्षक';

  @override
  String get splitNoActiveTicketsDesc =>
      'सहकर्मियों के साथ सहयोगी खर्चों को ट्रैक करने के लिए नया स्प्लिट टिकट बनाएं।';

  @override
  String get splitFillShareAmount => 'हिस्सा राशि भरें';

  @override
  String get splitErrSelect2Members =>
      'संयोजित करने के लिए 2 या अधिक सदस्य चुनें।';

  @override
  String get splitSettlementRemoved => 'निपटान हटाया गया।';

  @override
  String get splitMakeAdmin => 'व्यवस्थापक बनाएं';

  @override
  String get splitInviteMemberTitle => 'स्प्लिट में सदस्य को आमंत्रित करें';

  @override
  String get splitHintRahulSharma => 'उदा. राहुल शर्मा';

  @override
  String get splitCopyStatementSummary => 'विवरण सारांश कॉपी करें';

  @override
  String get splitExpenseAdded => 'खर्च जोड़ा गया।';

  @override
  String get splitExpenseRemoved => 'खर्च हटाया गया।';

  @override
  String get splitNoExpensesRecordedYet =>
      'अभी तक कोई खर्च रिकॉर्ड नहीं किया गया';

  @override
  String splitCurrencyGroupUpper(String currency) {
    return '$currency समूह';
  }

  @override
  String get splitHintMin4Chars => 'कम से कम 4 अक्षर दर्ज करें';

  @override
  String get splitPinToTop => 'शीर्ष पर पिन करें';

  @override
  String get splitAllAllocationsMatch =>
      'सभी आवंटन कुल से पूरी तरह मेल खाते हैं!';

  @override
  String get splitTicketTitleUpper => 'टिकट शीर्षक';

  @override
  String get splitSelectAccountBody =>
      'स्प्लिट खर्च लोड और प्रबंधित करने के लिए शीर्ष बार में एक सक्रिय खाता चुनें।';

  @override
  String get splitNoExpensesDesc =>
      'इस स्प्लिट टिकट में डिनर, यात्रा लागत या टीम बिल रिकॉर्ड करने के लिए \"+ खर्च जोड़ें\" पर क्लिक करें।';

  @override
  String get splitSettle => 'निपटाएं';

  @override
  String get splitErrEnterTicketTitle => 'कृपया टिकट शीर्षक दर्ज करें।';

  @override
  String get splitNormalDownload => 'सामान्य डाउनलोड';

  @override
  String get splitMemberNameOptionalUpper => 'सदस्य का नाम (वैकल्पिक)';

  @override
  String get splitPermEditDesc => 'खर्च रिकॉर्ड और जोड़ सकते हैं';

  @override
  String get splitPreparing => 'तैयार हो रहा है...';

  @override
  String get splitShareWhatsApp => 'WhatsApp द्वारा साझा करें';

  @override
  String get splitErrFailedAddExpense => 'खर्च जोड़ने में विफल।';

  @override
  String get splitHintGoaTrip => 'उदा. गोवा ट्रिप, ऑफिस लंच स्प्लिट';

  @override
  String get splitFailedLoadTickets => 'स्प्लिट टिकट लोड करने में विफल।';

  @override
  String get splitPairCombineMembersTitle => 'सदस्यों को पेयर / कंबाइन करें';

  @override
  String splitCappedAtDebt(String debt) {
    return 'देनदार के शुद्ध बकाया ऋण ($debt) पर सीमित';
  }

  @override
  String get splitMemberPermsUpdated => 'सदस्य अनुमतियाँ अपडेट की गईं।';

  @override
  String get splitFilterSortTooltip => 'फ़िल्टर और क्रमबद्ध करें';

  @override
  String get splitEditExpenseTitle => 'खर्च संपादित करें';

  @override
  String get splitHintDinnerUber => 'उदा. डिनर, उबर, फ्लाइट टिकट';

  @override
  String get splitNoSettlementsYet => 'अभी तक कोई निपटान रिकॉर्ड नहीं किया गया';

  @override
  String get splitAcceptAndJoin => 'स्वीकारें और जुड़ें';

  @override
  String get splitExpenseUpdated => 'खर्च अपडेट किया गया।';

  @override
  String splitActiveParenCount(int count) {
    return 'सक्रिय ($count)';
  }

  @override
  String get splitNoActiveTickets => 'कोई सक्रिय स्प्लिट टिकट नहीं';

  @override
  String get splitErrEnterValidAmount => 'मान्य राशि दर्ज करें।';

  @override
  String get splitNewTicket => 'नया स्प्लिट टिकट';

  @override
  String get splitShareAllocationsUpper => 'हिस्सा आवंटन';

  @override
  String get splitJoined => 'शामिल हुए';

  @override
  String get splitPasswordProtectedSub =>
      'अपने ब्राउज़र में स्थानीय रूप से एन्क्रिप्ट करें। खोलने के लिए इस पासवर्ड की आवश्यकता होगी।';

  @override
  String get splitSortedByPrefix => 'क्रमबद्ध: ';

  @override
  String get splitTitle => 'स्प्लिटवाइज़ और कलेक्ट';

  @override
  String splitInvitationResentTo(String email) {
    return '$email को निमंत्रण पुनः भेजा गया।';
  }

  @override
  String get splitPairCombineDesc =>
      'एक व्यक्ति 2+ सदस्यों के भुगतान संभालता है; अंतिम विभाजन उनके बीच समान रूप से बंटता है।';

  @override
  String get splitTicketDeleted => 'टिकट हटाया गया।';

  @override
  String get splitTicketUpdated => 'टिकट अपडेट किया गया।';

  @override
  String splitPaidBy(String name) {
    return '$name द्वारा भुगतान';
  }

  @override
  String get splitFilterExpensesHint => 'खर्च फ़िल्टर करें...';

  @override
  String get splitViewOnly => 'केवल देखें';

  @override
  String get splitSendInvitation => 'निमंत्रण भेजें';

  @override
  String splitErrExceedsDebt(String debt) {
    return 'राशि बकाया ऋण ($debt) से अधिक नहीं हो सकती।';
  }

  @override
  String get splitMemberShareUpper => 'सदस्य हिस्सा';

  @override
  String get splitErrUpdateExpense => 'खर्च अपडेट नहीं हो सका।';

  @override
  String splitAcceptedInviteFor(String name) {
    return '$name के लिए निमंत्रण स्वीकार किया गया।';
  }

  @override
  String get splitErrRecordSettlement =>
      'निपटान रिकॉर्ड नहीं हो सका। कृपया पुनः प्रयास करें।';

  @override
  String splitDeclinedCount(int count) {
    return 'अस्वीकृत ($count)';
  }

  @override
  String get splitRecordExpenseTitle => 'खर्च रिकॉर्ड करें';

  @override
  String get splitEquallyBtn => 'बराबर बांटें';

  @override
  String get splitAcceptOnBehalf => 'की ओर से स्वीकार करें';

  @override
  String get splitAddExpenseBtn => 'खर्च जोड़ें';

  @override
  String get splitNormalDownloadSub => 'मूल दस्तावेज़ डाउनलोड करें।';

  @override
  String get splitStrictlyBnxmail => 'केवल @bnxmail.com';

  @override
  String get splitHintParticipantJohn => 'प्रतिभागी का नाम (उदा. जॉन डो)';

  @override
  String get splitErrSelectWhoPaid => 'किसने भुगतान किया यह चुनें।';

  @override
  String splitDeclinedTitle(String title) {
    return '\"$title\" अस्वीकार किया गया।';
  }

  @override
  String get splitRecordSettlement => 'निपटान रिकॉर्ड करें';

  @override
  String get splitMemberEmailUpper => 'सदस्य ईमेल पता (@BNXMAIL.COM अनिवार्य)';

  @override
  String get splitErrValidAmountGtZero => '₹0 से अधिक मान्य राशि दर्ज करें।';

  @override
  String get splitCustomizeSharesBtn => 'हिस्से अनुकूलित करें';

  @override
  String get splitSimplifiedDebtsUpper => 'सरलीकृत ऋण';

  @override
  String get splitSetPasswordUpper => 'पासवर्ड सेट करें *';

  @override
  String get splitOnlyBnxAllowed => 'केवल @bnxmail.com ईमेल पते की अनुमति है।';

  @override
  String splitSettledCount(int count) {
    return 'निपटाया गया ($count)';
  }

  @override
  String get splitAmountInrLabel => 'राशि (₹)';

  @override
  String get splitGroupCurrencyUpper => 'समूह मुद्रा';

  @override
  String get splitErrDownloadPdf => 'PDF डाउनलोड करने में विफल।';

  @override
  String get splitConfirmPasswordUpper => 'पासवर्ड की पुष्टि करें *';

  @override
  String get splitInviteMemberBtn => '+ सदस्य आमंत्रित करें';

  @override
  String get splitPairCombine => 'पेयर / कंबाइन';

  @override
  String get splitResendInvite => 'निमंत्रण पुनः भेजें';

  @override
  String splitTotalWithDate(String amount, Object date) {
    return 'कुल: $amount • $date';
  }

  @override
  String get splitErrEnterBothNameEmail =>
      'प्रतिभागी का नाम और @bnxmail.com ईमेल दोनों दर्ज करें।';

  @override
  String get splitAllSettledForExpense =>
      'इस खर्च के लिए सभी शेष राशि का निपटान हो गया';

  @override
  String get splitErrSettlementPositive =>
      '₹0 से अधिक मान्य निपटान राशि दर्ज करें।';

  @override
  String get splitSelectMembersFirst => 'पहले सदस्य चुनें';

  @override
  String get splitErrEnterDesc => 'विवरण दर्ज करें।';

  @override
  String splitMembersBalancesCount(int count) {
    return 'सदस्य और शेष ($count)';
  }

  @override
  String splitRequestRole(String role) {
    return 'स्प्लिट अनुरोध: $role';
  }

  @override
  String get splitSecureDownload => 'सुरक्षित डाउनलोड';

  @override
  String get splitShareStatement => 'विवरण साझा करें';

  @override
  String get splitCustomSettlementSub =>
      'किसी विशिष्ट खरीदारी से जुड़े ऋण का निपटान करें';

  @override
  String get splitOptionalDetails => 'वैकल्पिक विवरण';

  @override
  String get splitMemberSingular => 'सदस्य';

  @override
  String get splitSelect2MoreMembers =>
      'संयोजित करने के लिए 2 या अधिक सदस्य चुनें *';

  @override
  String splitAllBalancesSimplified(int count) {
    return '$count खर्चों के लिए सभी शेष राशि सरल की गई';
  }

  @override
  String get splitPermAdminDesc => 'पूर्ण व्यवस्थापक पहुंच और नियंत्रण';

  @override
  String get splitSplittingProtocol => 'विभाजन प्रोटोकॉल';

  @override
  String splitRemainingToAllocate(String amount) {
    return 'आवंटित करने के लिए शेष: ₹$amount';
  }

  @override
  String get splitShareEmail => 'ईमेल द्वारा साझा करें';

  @override
  String get splitOwnerAdmin => 'मालिक और व्यवस्थापक';

  @override
  String get splitAddParticipantFirst =>
      'खर्च रिकॉर्ड करने से पहले इस टिकट में एक प्रतिभागी जोड़ें।';

  @override
  String get splitErrEnterExpenseDesc => 'खर्च का विवरण दर्ज करें।';

  @override
  String get splitPasswordProtectedDownload => 'पासवर्ड सुरक्षित डाउनलोड';

  @override
  String get splitStatus => 'स्थिति';

  @override
  String get splitTotalGroupOutlayUpper => 'कुल समूह व्यय';

  @override
  String get splitErrCreateTicket =>
      'स्प्लिट टिकट बनाने में विफल। कृपया पुनः प्रयास करें।';

  @override
  String get splitLogExpense => 'खर्च दर्ज करें';

  @override
  String get splitSettlementRecorded => 'निपटान रिकॉर्ड किया गया।';

  @override
  String get splitStatementCopied =>
      'विवरण सारांश क्लिपबोर्ड पर कॉपी किया गया!';

  @override
  String get splitMoreSharingOptions => 'अधिक साझाकरण विकल्प';

  @override
  String get splitParticipantAlreadyAdded =>
      'प्रतिभागी पहले ही जोड़ा जा चुका है।';

  @override
  String splitGroupsCount(int count) {
    return '$count समूह';
  }

  @override
  String get splitReset => 'रीसेट';

  @override
  String get splitAesNote =>
      'AES-256 से स्थानीय रूप से एन्क्रिप्टेड। पासवर्ड कभी किसी सर्वर पर सहेजे या भेजे नहीं जाते।';

  @override
  String get splitCustomPay => 'कस्टम भुगतान';

  @override
  String get splitAdminCreatorUpper => 'व्यवस्थापक / निर्माता';

  @override
  String get splitOutstandingDebtUpper => 'बकाया ऋण';

  @override
  String get splitDownloadDocument => 'दस्तावेज़ डाउनलोड करें';

  @override
  String get splitEqualSplit => 'समान विभाजन';

  @override
  String get splitCreateTicketBtn => 'टिकट बनाएं';

  @override
  String get splitUploadReceiptPrompt =>
      'चालान / रसीद की प्रति अपलोड करने के लिए क्लिक करें';

  @override
  String get splitSettlementAmountUpper => 'निपटान राशि (₹)';

  @override
  String get splitNoExpensesFound => 'कोई खर्च नहीं मिला';

  @override
  String get splitAttachExpensesUpper => 'अपने खर्च संलग्न करें';

  @override
  String get splitNoDescProvided => 'कोई विवरण प्रदान नहीं किया गया।';

  @override
  String get splitErrTicketTitleRequired => 'टिकट शीर्षक आवश्यक है।';

  @override
  String get splitMemberPlural => 'सदस्य';

  @override
  String get splitYou => 'आप';

  @override
  String splitOwes(String from, String to) {
    return '$from को $to को देना है';
  }

  @override
  String get splitEditTicket => 'टिकट संपादित करें';

  @override
  String get splitSortBy => 'क्रमबद्ध करें';

  @override
  String get splitHintReenterPass => 'पासवर्ड पुनः दर्ज करें';

  @override
  String splitAllCount(int count) {
    return 'सभी ($count)';
  }

  @override
  String splitSessionsCount(int count) {
    return '$count सत्र';
  }

  @override
  String get splitExpenseDescription => 'खर्च विवरण';

  @override
  String get splitDescriptionUpper => 'विवरण';

  @override
  String get splitEditAccess => 'संपादन पहुंच';

  @override
  String get reportTitle => 'वित्तीय रिपोर्ट';

  @override
  String get reportSubtitle =>
      'आपके व्यक्तिगत वित्त, खर्च, बचत, निवेश और वित्तीय प्रतिबद्धताओं की समग्र जानकारी।';

  @override
  String get reportTotalExpenses => 'कुल खर्च';

  @override
  String get reportNetSavings => 'शुद्ध बचत';

  @override
  String get reportNetSavingsUpper => 'शुद्ध बचत';

  @override
  String get reportAllReports => 'सभी रिपोर्ट';

  @override
  String get reportCatIncomeExpenses => 'आय और व्यय';

  @override
  String get reportCatFinancialPlanning => 'वित्तीय योजना';

  @override
  String get reportCatInvestments => 'निवेश';

  @override
  String get reportCatTaxDeductions => 'कर और कटौतियां';

  @override
  String get reportCatPaymentsTransactions => 'भुगतान और लेनदेन';

  @override
  String get reportCatPurchasesLoyalty => 'खरीद और लॉयल्टी';

  @override
  String get reportCatRenewalsBills => 'नवीनीकरण और बिल';

  @override
  String get reportViewReportArrow => 'रिपोर्ट देखें →';

  @override
  String get reportIncomeStatementTitle => 'आय विवरण';

  @override
  String get reportIncomeStatementDesc =>
      'स्रोत, श्रेणी, तिथि, भुगतान विधि और राशि के साथ विस्तृत आय रिकॉर्ड।';

  @override
  String get reportExpenseStatementTitle => 'व्यय विवरण';

  @override
  String get reportExpenseStatementDesc =>
      'स्रोत, श्रेणी, तिथि, भुगतान विधि और राशि के साथ विस्तृत व्यय रिकॉर्ड।';

  @override
  String get reportIncomeVsExpenseTitle => 'आय बनाम व्यय';

  @override
  String get reportIncomeVsExpenseDesc =>
      'कुल आय, कुल व्यय और शेष बचत की तुलना करें।';

  @override
  String get reportCategoryExpensesTitle => 'श्रेणी-वार व्यय';

  @override
  String get reportCategoryExpensesDesc =>
      'श्रेणी के अनुसार समूहीकृत व्यय का विश्लेषण करें।';

  @override
  String get reportIncomeSourceTitle => 'आय स्रोत विश्लेषण';

  @override
  String get reportIncomeSourceDesc =>
      'विभिन्न आय स्रोतों से उत्पन्न आय का विश्लेषण करें।';

  @override
  String get reportAccountBalanceTitle => 'खाता शेष रिपोर्ट';

  @override
  String get reportAccountBalanceDesc =>
      'खाता-वार शेष और कुल उपलब्ध शेष प्रदर्शित करें।';

  @override
  String get reportBudgetVsActualTitle => 'बजट बनाम वास्तविक';

  @override
  String get reportBudgetVsActualDesc =>
      'आवंटित बजट की तुलना वास्तविक खर्च और शेष बजट से करें।';

  @override
  String get reportSavingsReportTitle => 'बचत रिपोर्ट';

  @override
  String get reportSavingsReportDesc =>
      'आय, व्यय, शुद्ध बचत और बचत प्रवृत्तियों का विश्लेषण करें।';

  @override
  String get reportGoalsReportTitle => 'वित्तीय लक्ष्य रिपोर्ट';

  @override
  String get reportGoalsReportDesc =>
      'लक्ष्य राशि, बचाई गई राशि, शेष राशि और पूर्णता प्रगति प्रदर्शित करें।';

  @override
  String get reportNetWorthReportTitle => 'शुद्ध संपत्ति रिपोर्ट';

  @override
  String get reportNetWorthReportDesc =>
      'संपत्ति, देनदारियां और गणना की गई शुद्ध संपत्ति प्रदर्शित करें।';

  @override
  String get reportInvestmentPortfolioDesc =>
      'निवेश होल्डिंग्स, निवेशित राशि और वर्तमान मूल्य प्रदर्शित करें।';

  @override
  String get reportInvestmentPerfTitle => 'निवेश प्रदर्शन';

  @override
  String get reportInvestmentPerfDesc =>
      'निवेश लाभ, हानि, रिटर्न और उपलब्ध ऐतिहासिक प्रदर्शन प्रदर्शित करें।';

  @override
  String get reportTaxDeductionsTitle => 'कर और कटौती रिपोर्ट';

  @override
  String get reportTaxDeductionsDesc =>
      'सकल वार्षिक आय, कर व्यवस्था, पात्र कटौतियां, कर योग्य आय और अनुमानित कर प्रदर्शित करें।';

  @override
  String get reportTdsTaxTitle => 'TDS और कर भुगतान रिपोर्ट';

  @override
  String get reportTdsTaxDesc =>
      'TDS, अग्रिम कर, स्व-आकलन कर, कुल भुगतान किया गया कर, देय राशि और संभावित रिफंड प्रदर्शित करें।';

  @override
  String get reportTransactionStatementTitle => 'लेनदेन विवरण';

  @override
  String get reportTransactionStatementDesc =>
      'विस्तृत लेनदेन रिकॉर्ड और भुगतान जानकारी प्रदर्शित करें।';

  @override
  String get reportReceivablesTitle => 'प्राप्य रिपोर्ट';

  @override
  String get reportReceivablesDesc =>
      'प्राप्त होने वाली राशि, प्राप्त राशि और बकाया शेष प्रदर्शित करें।';

  @override
  String get reportPayablesTitle => 'देय रिपोर्ट';

  @override
  String get reportPayablesDesc =>
      'भुगतान की जाने वाली राशि, भुगतान की गई राशि और बकाया शेष प्रदर्शित करें।';

  @override
  String get reportPersonalLendingTitle => 'व्यक्तिगत ऋण विवरण';

  @override
  String get reportPersonalLendingDesc =>
      'व्यक्तिगत उधार देने, लेने, पुनर्भुगतान और बकाया शेष प्रदर्शित करें।';

  @override
  String get reportSplitCollectTitle => 'स्प्लिट और कलेक्ट रिपोर्ट';

  @override
  String get reportSplitCollectDesc =>
      'साझा खर्च, प्रतिभागी योगदान, एकत्रित राशि और लंबित निपटान प्रदर्शित करें।';

  @override
  String get reportPurchaseHistoryTitle => 'खरीद इतिहास';

  @override
  String get reportPurchaseHistoryDesc =>
      'खरीद रिकॉर्ड, स्टोर विवरण, चालान जानकारी और खरीद राशि प्रदर्शित करें।';

  @override
  String get reportLoyaltyPointsTitle => 'लॉयल्टी अंक रिपोर्ट';

  @override
  String get reportLoyaltyPointsDesc =>
      'अर्जित, भुनाए गए और उपलब्ध लॉयल्टी अंक प्रदर्शित करें।';

  @override
  String get reportRenewalStatusTitle => 'नवीनीकरण स्थिति रिपोर्ट';

  @override
  String get reportRenewalStatusDesc =>
      'सक्रिय, शीघ्र समाप्त होने वाले और समाप्त नवीनीकरण रिकॉर्ड प्रदर्शित करें।';

  @override
  String get reportUpcomingRenewalTitle => 'आगामी नवीनीकरण लागत';

  @override
  String get reportUpcomingRenewalDesc =>
      'आगामी नवीनीकरण, नवीनीकरण तिथियां और अपेक्षित नवीनीकरण व्यय प्रदर्शित करें।';

  @override
  String get reportBillsScheduledTitle => 'बिल और निर्धारित भुगतान';

  @override
  String get reportBillsScheduledDesc =>
      'आगामी बिल, निर्धारित भुगतान, पूर्ण भुगतान और अतिदेय राशि प्रदर्शित करें।';

  @override
  String get reportFinanceAnalytics => 'वित्त विश्लेषण';

  @override
  String get reportIncomeVsExpenseComp => 'आय बनाम व्यय तुलना';

  @override
  String get reportIncomeAndExpensesOpt => 'आय और व्यय';

  @override
  String get reportIncomeOnlyOpt => 'केवल आय';

  @override
  String get reportExpensesOnlyOpt => 'केवल व्यय';

  @override
  String get reportInteractiveAnalytics => 'इंटरैक्टिव विश्लेषण';

  @override
  String get reportCategoryBreakdown => 'श्रेणी विभाजन';

  @override
  String get reportMonthlySavingsGrowth => 'मासिक बचत वृद्धि';

  @override
  String get reportNoExpenseCats =>
      'अभी तक कोई व्यय श्रेणी दर्ज नहीं की गई है।';

  @override
  String get reportNoCatEntriesYear =>
      'चयनित वर्ष के लिए कोई श्रेणी प्रविष्टि दर्ज नहीं है।';

  @override
  String get reportNoMonthlyRecordsYear =>
      'चयनित वर्ष के लिए कोई मासिक आय या व्यय रिकॉर्ड नहीं मिला।';

  @override
  String get reportReportsEngine => 'रिपोर्ट इंजन';

  @override
  String get reportMonthlyReport => 'मासिक रिपोर्ट';

  @override
  String get reportQuarterlyReport => 'तिमाही रिपोर्ट';

  @override
  String get reportAnnualReport => 'वार्षिक रिपोर्ट';

  @override
  String get reportMonthlyStmtSummary => 'मासिक विवरण सारांश';

  @override
  String get reportQuarterlyStmtSummary => 'तिमाही विवरण सारांश';

  @override
  String get reportAnnualStmtSummary => 'वार्षिक विवरण सारांश';

  @override
  String get reportGeneratedDynamic =>
      'CLIKS Books द्वारा गतिशील रूप से निर्मित';

  @override
  String get reportIncomeSummaryUpper => 'आय सारांश';

  @override
  String get reportExpenseSummaryUpper => 'व्यय सारांश';

  @override
  String get reportSavingsSummaryUpper => 'बचत सारांश';

  @override
  String get reportBudgetSummaryUpper => 'बजट सारांश';

  @override
  String get reportNoTxnHistory =>
      'चयनित समय अवधि के लिए कोई लेनदेन इतिहास नहीं मिला।';

  @override
  String get reportExportCsv => 'CSV निर्यात करें';

  @override
  String get reportExportExcel => 'Excel निर्यात करें';

  @override
  String get reportExportPdf => 'PDF निर्यात करें';

  @override
  String get reportExportPdfPrint => 'PDF निर्यात / प्रिंट';

  @override
  String get reportPrint => 'प्रिंट करें';

  @override
  String get reportLocalPreviewNote =>
      'CLIKS Books रिकॉर्ड से स्थानीय रूप से निर्मित (केवल पूर्वावलोकन)।';

  @override
  String get reportCopySummary => 'सारांश कॉपी करें';

  @override
  String reportSummaryCopied(String mode) {
    return '$mode सारांश क्लिपबोर्ड पर कॉपी किया गया।';
  }

  @override
  String reportExportedFeedback(String format, String title) {
    return '$title निर्यात किया गया ($format)।';
  }

  @override
  String reportStmtCsvExported(String period) {
    return '$period CSV निर्यात किया गया।';
  }

  @override
  String reportStmtExcelExported(String period) {
    return '$period Excel निर्यात किया गया।';
  }

  @override
  String reportMonthlyStatementTitle(String period) {
    return 'मासिक विवरण ($period)';
  }

  @override
  String reportMonthlyStatementDesc(String period) {
    return '$period के लिए मासिक वित्तीय विवरण।';
  }

  @override
  String get reportCsvBooksStatement => 'CLIKS Books विवरण';

  @override
  String get reportCsvIncomeSummary => 'आय सारांश';

  @override
  String get reportCsvExpenseSummary => 'व्यय सारांश';

  @override
  String get reportCsvSavingsSummary => 'बचत सारांश';

  @override
  String get reportCsvBudgetSummary => 'बजट सारांश';

  @override
  String get reportCsvColTitle => 'शीर्षक';

  @override
  String get reportCsvColPaymentMode => 'भुगतान का तरीका';

  @override
  String get reportCsvColAmountInr => 'राशि (INR)';

  @override
  String get reportCardStock => 'स्टॉक';

  @override
  String get reportCardTotalItems => 'कुल आइटम';

  @override
  String get reportCardTotalValue => 'कुल मूल्य';

  @override
  String get reportCardLowStock => 'कम स्टॉक';

  @override
  String reportCardLowStockItems(int count) {
    return '$count आइटम';
  }

  @override
  String get reportCardPeople => 'लोग';

  @override
  String get reportCardTotalContacts => 'कुल संपर्क';

  @override
  String get reportCardToReceive => 'प्राप्त करना है';

  @override
  String get reportCardToPay => 'भुगतान करना है';

  @override
  String get reportCardFinance => 'वित्त';

  @override
  String get reportCardTracking => 'ट्रैकिंग';

  @override
  String get reportCardActive => 'सक्रिय';

  @override
  String get reportCardUpdates => 'अपडेट';

  @override
  String get reportCardRealtime => 'रीयल-टाइम';

  @override
  String get reportCardFinancialContacts => 'वित्तीय संपर्क';

  @override
  String get reportCardBankers => 'बैंकर्स';

  @override
  String get reportCardAdvisors => 'सलाहकार';

  @override
  String get reportCardAuditors => 'लेखापरीक्षक';

  @override
  String get reportViewDetails => 'विवरण देखें';

  @override
  String get reportPdfFinancialOverview => 'वित्तीय अवलोकन';

  @override
  String get reportPdfMetric => 'मापदंड';

  @override
  String get reportPdfValue => 'मान';

  @override
  String get reportPdfIncomeEntries => 'आय प्रविष्टियां';

  @override
  String get reportPdfExpenseEntries => 'व्यय प्रविष्टियां';

  @override
  String get reportPdfRecentIncome => 'हाल के आय रिकॉर्ड';

  @override
  String get reportPdfRecentExpense => 'हाल के व्यय रिकॉर्ड';

  @override
  String get reportPdfSource => 'स्रोत';

  @override
  String get reportPdfCategory => 'श्रेणी';

  @override
  String get reportPdfMode => 'माध्यम';

  @override
  String get reportPdfDescription => 'विवरण';

  @override
  String get reportAllCategories => 'सभी श्रेणियां';

  @override
  String get reportAllSources => 'सभी स्रोत';

  @override
  String get reportAllStatuses => 'सभी स्थितियां';

  @override
  String get reportAllRecords => 'सभी रिकॉर्ड';

  @override
  String get reportStatusUpcoming => 'आगामी';

  @override
  String get reportStatusCompleted => 'पूर्ण';

  @override
  String get reportStatusOverdue => 'अतिदेय';

  @override
  String get reportStatusExpiringSoon => 'शीघ्र समाप्त';

  @override
  String get reportStatusExpired => 'समाप्त';

  @override
  String get reportAllDates => 'सभी तिथियां';

  @override
  String get reportStart => 'प्रारंभ';

  @override
  String get reportEnd => 'अंत';

  @override
  String get reportAllFinancialYears => 'सभी वित्तीय वर्ष';

  @override
  String get reportAllRegimes => 'सभी व्यवस्थाएं';

  @override
  String get reportNewRegime => 'नई व्यवस्था';

  @override
  String get reportOldRegime => 'पुरानी व्यवस्था';

  @override
  String get reportDatePlaceholder => 'दिन-माह-वर्ष';

  @override
  String get reportPeriod => 'अवधि';

  @override
  String get reportTo => 'से';

  @override
  String get reportVisualizationView => 'विज़ुअलाइज़ेशन दृश्य';

  @override
  String get reportTabularView => 'सारणीबद्ध दृश्य';

  @override
  String get reportIntegratedGraphView => 'एकीकृत ग्राफ़ दृश्य';

  @override
  String get reportDualSplitView => 'दोहरा विभाजन दृश्य';

  @override
  String get reportTotalRecordsColon => 'कुल रिकॉर्ड:';

  @override
  String get reportTotalIncomeColon => 'कुल आय:';

  @override
  String get reportTotalExpensesColon => 'कुल व्यय:';

  @override
  String get reportCategoriesColon => 'श्रेणियां:';

  @override
  String get reportSourcesColon => 'स्रोत:';

  @override
  String get reportTotalAccountsColon => 'कुल खाते:';

  @override
  String get reportTotalAvailBalColon => 'कुल उपलब्ध शेष:';

  @override
  String get reportTotalProfitLossColon => 'कुल लाभ / हानि:';

  @override
  String get reportOverallReturnColon => 'कुल रिटर्न:';

  @override
  String get reportTaxYearsColon => 'कर वर्ष:';

  @override
  String get reportTotalEstTaxColon => 'कुल अनुमानित कर:';

  @override
  String get reportActiveColon => 'सक्रिय:';

  @override
  String get reportExpiringSoonColon => 'शीघ्र समाप्त:';

  @override
  String get reportExpiredColon => 'समाप्त:';

  @override
  String get reportUpcomingRenewalsColon => 'आगामी नवीनीकरण:';

  @override
  String get reportExpectedRenewalCostColon => 'अपेक्षित नवीनीकरण लागत:';

  @override
  String get reportUpcomingColon => 'आगामी:';

  @override
  String get reportCompletedColon => 'पूर्ण:';

  @override
  String get reportOverdueColon => 'अतिदेय:';

  @override
  String get reportTotalTxnsColon => 'कुल लेनदेन:';

  @override
  String get reportTotalVolumeColon => 'कुल मात्रा:';

  @override
  String get reportTotalOutstandingColon => 'कुल बकाया:';

  @override
  String get reportTotalObligationsColon => 'कुल देयताएं:';

  @override
  String get reportTotalOutPayablesColon => 'कुल बकाया देय:';

  @override
  String get reportTotalLentColon => 'कुल उधार दिया:';

  @override
  String get reportTotalBorrowedColon => 'कुल उधार लिया:';

  @override
  String get reportNetPositionColon => 'शुद्ध स्थिति:';

  @override
  String get reportTotalSharedColon => 'कुल साझा:';

  @override
  String get reportPendingSettlementsColon => 'लंबित निपटान:';

  @override
  String get reportNetSavingsColon => 'शुद्ध बचत:';

  @override
  String reportPeriodLabel(String period) {
    return 'अवधि: $period';
  }

  @override
  String get reportChartBar => 'बार';

  @override
  String get reportChartLine => 'लाइन';

  @override
  String get reportChartPie => 'पाई';

  @override
  String get reportAxisBalance => 'शेष';

  @override
  String get reportAxisInvested => 'निवेशित';

  @override
  String get reportAxisTaxableIncome => 'कर योग्य आय';

  @override
  String get reportAxisExpectedCost => 'अपेक्षित लागत';

  @override
  String get reportAxisRenewals => 'नवीनीकरण';

  @override
  String get reportAxisVolume => 'मात्रा';

  @override
  String get reportAxisOutstanding => 'बकाया';

  @override
  String get reportAxisCollected => 'एकत्रित';

  @override
  String get reportAxisCurrentValue => 'वर्तमान मूल्य';

  @override
  String get reportAxisEstimatedTax => 'अनुमानित कर';

  @override
  String get reportAxisPending => 'लंबित';

  @override
  String get reportAxisAccountName => 'खाते का नाम';

  @override
  String get reportAxisHolding => 'होल्डिंग';

  @override
  String get reportAxisRenewal => 'नवीनीकरण';

  @override
  String get reportAxisPerson => 'व्यक्ति';

  @override
  String get reportAxisLender => 'ऋणदाता / प्रतिपक्ष';

  @override
  String get reportAxisDirection => 'दिशा';

  @override
  String get reportAxisSplit => 'स्प्लिट';

  @override
  String get reportAxisFinancialYear => 'वित्तीय वर्ष';

  @override
  String get reportAxisStatus => 'स्थिति';

  @override
  String get reportNoData => 'कोई डेटा नहीं';

  @override
  String get reportNoRecordsPeriod =>
      'चयनित अवधि के लिए कोई रिकॉर्ड नहीं मिला।';

  @override
  String get reportNoExpenseRecords => 'कोई व्यय रिकॉर्ड नहीं मिला।';

  @override
  String get reportAboutChart => 'इस चार्ट के बारे में';

  @override
  String get reportChartDescCategoryExp =>
      'प्रत्येक व्यय श्रेणी में कुल खर्च देखें। पाई खंड प्रत्येक श्रेणी का हिस्सा दिखाते हैं।';

  @override
  String get reportChartDescIncomeSrc =>
      'प्रत्येक स्रोत से आय की तुलना करें और देखें कि प्रत्येक कुल में कितना योगदान देता है।';

  @override
  String get reportChartDescAccountBal =>
      'चयनित खातों में उपलब्ध शेष की तुलना करें।';

  @override
  String get reportChartDescInvestment =>
      'प्रत्येक होल्डिंग के वर्तमान मूल्य के साथ निवेशित राशि की तुलना करें।';

  @override
  String get reportChartDescTax =>
      'वित्तीय वर्ष और चयनित व्यवस्था के अनुसार कर योग्य आय और अनुमानित कर की तुलना करें।';

  @override
  String get reportChartDescRenewalStatus =>
      'सक्रिय, शीघ्र समाप्त होने वाली और समाप्त स्थिति के अनुसार नवीनीकरण गिनें।';

  @override
  String get reportChartDescUpcomingRenewal =>
      'चयनित अवधि में आगामी नवीनीकरणों की अपेक्षित लागतों की तुलना करें।';

  @override
  String get reportChartDescBills =>
      'चयनित तिथियों के लिए स्थिति के अनुसार निर्धारित भुगतान राशियों की तुलना करें।';

  @override
  String get reportChartDescTxn =>
      'चयनित श्रेणियों और तिथि सीमा के लिए माह-वार लेनदेन मात्रा की समीक्षा करें।';

  @override
  String get reportChartDescReceivables =>
      'संपर्क के अनुसार आपको देय बकाया शेष की तुलना करें।';

  @override
  String get reportChartDescPayables =>
      'ऋणदाताओं और अन्य प्रतिपक्षों को आपके द्वारा देय बकाया शेष की तुलना करें।';

  @override
  String get reportChartDescLending =>
      'चयनित अवधि और स्थिति के लिए उधार दी गई और ली गई कुल राशियों की तुलना करें।';

  @override
  String get reportChartDescSplit =>
      'प्रत्येक स्प्लिट के लिए एकत्रित राशि और अभी भी लंबित शेष की तुलना करें।';

  @override
  String get reportChartDescExpenseStmt =>
      'मासिक योग चयनित श्रेणियों और तिथि सीमा में खर्च दिखाते हैं।';

  @override
  String get reportChartDescIncomeVsExp =>
      'प्रत्येक माह के लिए आय और व्यय की साथ-साथ तुलना करें।';

  @override
  String get reportChartDescIncomeStmt =>
      'मासिक योग चयनित स्रोतों और तिथि सीमा से आय दिखाते हैं।';

  @override
  String get reportSegments => 'खंड';

  @override
  String reportNotRepresented(String amount) {
    return 'प्रदर्शित नहीं (₹$amount)';
  }

  @override
  String get reportColEntries => 'प्रविष्टियां';

  @override
  String get reportColShare => 'हिस्सा';

  @override
  String get reportColTotalSpent => 'कुल खर्च';

  @override
  String get reportColIncomeSource => 'आय स्रोत';

  @override
  String get reportColTotalIncome => 'कुल आय';

  @override
  String get reportColAccountName => 'खाते का नाम';

  @override
  String get reportColAccountType => 'खाते का प्रकार';

  @override
  String get reportColBalance => 'शेष';

  @override
  String get reportColHolding => 'होल्डिंग';

  @override
  String get reportColInvested => 'निवेशित';

  @override
  String get reportColCurrentValue => 'वर्तमान मूल्य';

  @override
  String get reportColProfitLoss => 'लाभ / हानि';

  @override
  String get reportColReturnPct => 'रिटर्न %';

  @override
  String get reportColFinancialYear => 'वित्तीय वर्ष';

  @override
  String get reportColRegime => 'व्यवस्था';

  @override
  String get reportColGrossIncome => 'सकल आय';

  @override
  String get reportColEligibleDeductions => 'पात्र कटौतियां';

  @override
  String get reportColTaxableIncome => 'कर योग्य आय';

  @override
  String get reportColRenewalName => 'नवीनीकरण नाम';

  @override
  String get reportColExpiryDate => 'समाप्ति तिथि';

  @override
  String get reportColStatus => 'स्थिति';

  @override
  String get reportColRenewal => 'नवीनीकरण';

  @override
  String get reportColRenewalDate => 'नवीनीकरण तिथि';

  @override
  String get reportColBillingCycle => 'बिलिंग चक्र';

  @override
  String get reportColExpectedCost => 'अपेक्षित लागत';

  @override
  String get reportColBillPayment => 'बिल / भुगतान';

  @override
  String get reportColDueDate => 'नियत तिथि';

  @override
  String get reportColDescription => 'विवरण';

  @override
  String get reportColType => 'प्रकार';

  @override
  String get reportColPerson => 'व्यक्ति';

  @override
  String get reportColToReceive => 'प्राप्त करना है';

  @override
  String get reportColReceived => 'प्राप्त';

  @override
  String get reportColOutstanding => 'बकाया';

  @override
  String get reportColLenderCounterparty => 'ऋणदाता / प्रतिपक्ष';

  @override
  String get reportColTotalPayable => 'कुल देय';

  @override
  String get reportColPaid => 'भुगतान किया';

  @override
  String get reportColDirection => 'दिशा';

  @override
  String get reportColGroupExpense => 'समूह / व्यय';

  @override
  String get reportColTotalShared => 'कुल साझा';

  @override
  String get reportColCollected => 'एकत्रित';

  @override
  String get reportColPending => 'लंबित';

  @override
  String get reportColPeriod => 'अवधि';

  @override
  String get reportColIncome => 'आय';

  @override
  String get reportColExpenses => 'व्यय';

  @override
  String get reportColRemainingSavings => 'शेष बचत';

  @override
  String get reportColDescPayee => 'विवरण / प्राप्तकर्ता';

  @override
  String get reportColPaymentMethod => 'भुगतान विधि';

  @override
  String get reportColSource => 'स्रोत';

  @override
  String get falcTitle => 'Falc';

  @override
  String get falcSubtitle =>
      'अपने व्यक्तिगत वित्त की गणना करें, तुलना करें और योजना बनाएं।';

  @override
  String get falcSearchHint => 'कैलकुलेटर खोजें...';

  @override
  String get falcFilterByCategory => 'श्रेणी के अनुसार फ़िल्टर करें';

  @override
  String get falcAllCalculators => 'सभी कैलकुलेटर';

  @override
  String get falcNoCalculatorsFound => 'कोई कैलकुलेटर नहीं मिला';

  @override
  String get falcCalculate => 'गणना करें';

  @override
  String get falcCatLoanDebt => 'ऋण और कर्ज';

  @override
  String get falcCatSavingsInvestment => 'बचत और निवेश';

  @override
  String get falcCatTaxSalary => 'कर और वेतन';

  @override
  String get falcCatFinancialPlanning => 'वित्तीय योजना';

  @override
  String get falcCatDailyFinance => 'दैनिक वित्त';

  @override
  String get falcHintAmount => 'राशि दर्ज करें';

  @override
  String get falcHintRate => 'प्रतिशत दर्ज करें';

  @override
  String get falcHintCount => 'पूर्ण संख्या दर्ज करें';

  @override
  String get falcHintValue => 'मान दर्ज करें';

  @override
  String get falcHintYears => 'वर्ष दर्ज करें';

  @override
  String get falcHintMonths => 'महीने दर्ज करें';

  @override
  String get falcHintSelectOption => 'एक विकल्प चुनें';

  @override
  String get falcDefaultAssumptions =>
      'उदाहरणात्मक अनुमान। वास्तविक शर्तें भिन्न हो सकती हैं।';

  @override
  String get falcErrRequired => 'यह फ़ील्ड आवश्यक है।';

  @override
  String get falcErrValidNumber => 'मान्य संख्या दर्ज करें।';

  @override
  String get falcErrWholeNumber => 'पूर्ण संख्या दर्ज करें।';

  @override
  String get falcErrValidOption => 'मान्य विकल्प चुनें।';

  @override
  String falcErrRange(String min, String max) {
    return '$min से $max के बीच मान दर्ज करें।';
  }

  @override
  String get falcErrExceedsLimits =>
      'यह गणना समर्थित सीमा से अधिक है। इनपुट मान कम करें।';

  @override
  String get falcErrOutsideRange => 'गणना का मान समर्थित सीमा से बाहर है।';

  @override
  String get falcErrInvalidNumberFormat => 'गणना में अमान्य संख्या प्रारूप है।';

  @override
  String get falcErrCalcFailed =>
      'गणना विफल रही। मान जांचें और पुनः प्रयास करें।';

  @override
  String get falcCalcNotAvailable => 'यह कैलकुलेटर उपलब्ध नहीं है।';

  @override
  String get falcExportError =>
      'रिपोर्ट निर्यात या प्रिंट करने में असमर्थ। कृपया पुनः प्रयास करें।';

  @override
  String get falcFinancialBaseline => 'वित्तीय आधाररेखा';

  @override
  String get falcRunSimulation => 'सिमुलेशन चलाएं';

  @override
  String get falcVisualBreakdown => 'दृश्य विवरण';

  @override
  String get falcNoResultsToChart =>
      'चार्ट करने के लिए अभी तक कोई परिणाम नहीं है।';

  @override
  String get falcCsvExportCompleted => 'CSV निर्यात पूर्ण हुआ।';

  @override
  String get falcPdfProtectedExportCompleted =>
      'पासवर्ड-सुरक्षित PDF निर्यात पूर्ण हुआ।';

  @override
  String get falcPdfExportCompleted => 'PDF निर्यात पूर्ण हुआ।';

  @override
  String get falcPdfExportCancelled => 'PDF निर्यात रद्द किया गया।';

  @override
  String get falcPrintAccepted => 'प्रिंट अनुरोध स्वीकार किया गया।';

  @override
  String get falcPrintCancelled => 'प्रिंटिंग रद्द की गई।';

  @override
  String get falcChartCashVsEmi => 'नकद बनाम EMI कुल लागत';

  @override
  String get falcChartCashBalance => 'खरीद से पहले और तुरंत बाद नकद शेष';

  @override
  String get falcChartProjected30Day => 'अनुमानित 30-दिवसीय नकदी प्रवाह';

  @override
  String get falcCashPurchase => 'नकद खरीद';

  @override
  String get falcEmiPurchase => 'EMI खरीद';

  @override
  String get falcBeforePurchase => 'खरीद से पहले';

  @override
  String get falcImmediatelyAfter => 'तुरंत बाद';

  @override
  String get falcCashScenario => 'नकद परिदृश्य';

  @override
  String get falcEmiScenario => 'EMI परिदृश्य';

  @override
  String get falcPrincipal => 'मूलधन';

  @override
  String get falcInterest => 'ब्याज';

  @override
  String get falcDeposited => 'जमा किया गया';

  @override
  String get falcOriginalInterest => 'मूल ब्याज';

  @override
  String get falcWithPrepayment => 'पूर्वभुगतान के साथ';

  @override
  String get falcLoanATotal => 'ऋण A कुल';

  @override
  String get falcLoanBTotal => 'ऋण B कुल';

  @override
  String get falcEstReturns => 'अनुमानित रिटर्न';

  @override
  String get falcNeeds => 'आवश्यकताएं';

  @override
  String get falcWants => 'इच्छाएं';

  @override
  String get falcSavings => 'बचत';

  @override
  String get falcInterestRatePa => 'ब्याज दर (वार्षिक)';

  @override
  String get falcInterestShare => 'ब्याज हिस्सा';

  @override
  String get falcParticularsUpper => 'विवरण';

  @override
  String get falcCashPurchaseUpper => 'नकद खरीद';

  @override
  String get falcEmiPurchaseUpper => 'EMI खरीद';

  @override
  String get falcDifferenceUpper => 'अंतर';

  @override
  String get falcRunSimPrompt =>
      'खरीद लागत और नकदी प्रवाह की तुलना करने के लिए सिमुलेशन चलाएं।';

  @override
  String get falcImmediatePayment => 'तत्काल भुगतान';

  @override
  String get falcProjectedBalance30 => 'अनुमानित शेष (30 दिन)';

  @override
  String get falcRemainingAfterReserve => 'शेष उपलब्ध (आरक्षित के बाद)';

  @override
  String get falcYearUpper => 'वर्ष';

  @override
  String get falcAgeUpper => 'आयु';

  @override
  String get falcOpeningBalanceUpper => 'प्रारंभिक शेष';

  @override
  String get falcAnnualInvestmentUpper => 'वार्षिक निवेश';

  @override
  String get falcCumulativeInvestmentUpper => 'संचयी निवेश';

  @override
  String get falcAnnualReturnsUpper => 'वार्षिक रिटर्न';

  @override
  String get falcClosingCorpusUpper => 'अंतिम कोष';

  @override
  String get falcEnterRetirementPrompt =>
      'प्रक्षेपण देखने के लिए सेवानिवृत्ति विवरण दर्ज करें।';

  @override
  String get falcPeriodEndingUpper => 'अवधि समाप्ति';

  @override
  String get falcContributionUpper => 'योगदान';

  @override
  String get falcInterestReturnsUpper => 'ब्याज / रिटर्न';

  @override
  String get falcAccumulatedBalanceUpper => 'संचित शेष';

  @override
  String get falcNoProjections => 'दिखाने के लिए कोई निवेश प्रक्षेपण नहीं है।';

  @override
  String falcYearN(int n) {
    return 'वर्ष $n';
  }

  @override
  String falcMonthN(int n) {
    return 'माह $n';
  }

  @override
  String get falcPaymentUpper => 'भुगतान';

  @override
  String get falcPrincipalPaidUpper => 'भुगतान किया मूलधन';

  @override
  String get falcInterestPaidUpper => 'भुगतान किया ब्याज';

  @override
  String get falcBalanceUpper => 'शेष';

  @override
  String get falcNoRepayments => 'दिखाने के लिए कोई पुनर्भुगतान नहीं है।';

  @override
  String get falcEmiScheduleError =>
      'EMI पुनर्भुगतान अनुसूची बनाने में असमर्थ।';

  @override
  String get falcEmiScheduleTitle => 'EMI पुनर्भुगतान अनुसूची';

  @override
  String get falcMonthUpper => 'माह';

  @override
  String get falcEmiUpper => 'EMI';

  @override
  String get falcTotalMonthsUpper => 'कुल महीने';

  @override
  String get falcMonthlyEmiUpper => 'मासिक EMI';

  @override
  String get falcTotalInterestUpper => 'कुल ब्याज';

  @override
  String get falcTotalRepaymentUpper => 'कुल पुनर्भुगतान';

  @override
  String falcMonthsUnit(String count) {
    return '$count महीने';
  }

  @override
  String get falcPdfBrandHeading => 'CLIKS Personal Finance - वित्तीय रिपोर्ट';

  @override
  String get falcPdfReportDetailsUpper => 'रिपोर्ट विवरण';

  @override
  String get falcPdfSectionUpper => 'अनुभाग';

  @override
  String get falcPdfMetricParamUpper => 'मापदंड / पैरामीटर';

  @override
  String get falcPdfValueUpper => 'मान';

  @override
  String get falcPdfInput => 'इनपुट';

  @override
  String get falcPdfResult => 'परिणाम';

  @override
  String get falcPdfBreakdown => 'विवरण';

  @override
  String get falcPdfRepaymentSchedule => 'पुनर्भुगतान अनुसूची';

  @override
  String falcPdfFooterGenerated(String date) {
    return 'निर्मित $date | CLIKS Personal Finance';
  }

  @override
  String falcPdfPageOf(int page, int total) {
    return 'पृष्ठ $page / $total';
  }

  @override
  String get falcPdfPeriodAllDates => 'अवधि: सभी तिथियां';

  @override
  String falcPdfScheduleRow(
    String emi,
    String interest,
    String principal,
    String balance,
  ) {
    return 'EMI: $emi; मूलधन भुगतान: $principal; ब्याज भुगतान: $interest; शेष: $balance';
  }

  @override
  String get falcCsvCalculator => 'कैलकुलेटर';

  @override
  String get falcCsvSection => 'अनुभाग';

  @override
  String get falcCsvInputs => 'इनपुट';

  @override
  String get falcCsvResults => 'परिणाम';

  @override
  String get falcCsvExplanation => 'व्याख्या';

  @override
  String get falcCsvAssumptions => 'मान्यताएं';

  @override
  String get falcCalcEmiTitle => 'EMI कैलकुलेटर';

  @override
  String get falcCalcEmiDesc =>
      'मासिक ऋण EMI, कुल ब्याज और पुनर्भुगतान अनुसूची की गणना करें।';

  @override
  String get falcCalcHomeLoanTitle => 'होम लोन कैलकुलेटर';

  @override
  String get falcCalcHomeLoanDesc =>
      'होम लोन EMI, कुल ब्याज और परिशोधन की गणना करें।';

  @override
  String get falcCalcVehicleLoanTitle => 'वाहन ऋण कैलकुलेटर';

  @override
  String get falcCalcVehicleLoanDesc =>
      'कार और बाइक ऋण की मासिक EMI और ब्याज की गणना करें।';

  @override
  String get falcCalcLoanInterestTitle => 'ऋण ब्याज कैलकुलेटर';

  @override
  String get falcCalcLoanInterestDesc =>
      'कुल ऋण ब्याज और प्रभावी उधार लागत की गणना करें।';

  @override
  String get falcCalcLoanEligibilityTitle => 'ऋण पात्रता कैलकुलेटर';

  @override
  String get falcCalcLoanEligibilityDesc =>
      'आय और मौजूदा दायित्वों के आधार पर ऋण पात्रता का अनुमान लगाएं।';

  @override
  String get falcCalcLoanPrepaymentTitle => 'ऋण पूर्वभुगतान कैलकुलेटर';

  @override
  String get falcCalcLoanPrepaymentDesc =>
      'अतिरिक्त मासिक पुनर्भुगतान के माध्यम से ब्याज बचत की गणना करें।';

  @override
  String get falcCalcLoanComparisonTitle => 'ऋण तुलना कैलकुलेटर';

  @override
  String get falcCalcLoanComparisonDesc =>
      'EMI और कुल ब्याज पर दो ऋण प्रस्तावों की साथ-साथ तुलना करें।';

  @override
  String get falcCalcLoanProcFeeTitle => 'ऋण प्रसंस्करण शुल्क कैलकुलेटर';

  @override
  String get falcCalcLoanProcFeeDesc =>
      'ऋण शुल्क, कर, अन्य शुल्क और शुद्ध वितरण का अनुमान लगाएं।';

  @override
  String get falcCalcDtiTitle => 'ऋण-से-आय कैलकुलेटर';

  @override
  String get falcCalcDtiDesc =>
      'ऋण चुकाने के लिए उपयोग की जाने वाली मासिक आय का प्रतिशत निकालें।';

  @override
  String get falcCalcCreditPayoffTitle => 'क्रेडिट कार्ड भुगतान कैलकुलेटर';

  @override
  String get falcCalcCreditPayoffDesc =>
      'क्रेडिट कार्ड कर्ज चुकाने की अवधि और कुल ब्याज का अनुमान लगाएं।';

  @override
  String get falcCalcCreditMinTitle => 'क्रेडिट कार्ड न्यूनतम भुगतान कैलकुलेटर';

  @override
  String get falcCalcCreditMinDesc =>
      'अपनी न्यूनतम-भुगतान प्रतिशत और सीमा का उपयोग करके कार्ड भुगतान का अनुमान लगाएं।';

  @override
  String get falcCalcCreditUtilTitle => 'क्रेडिट कार्ड उपयोग कैलकुलेटर';

  @override
  String get falcCalcCreditUtilDesc =>
      'अपने क्रेडिट उपयोग और शेष उपलब्ध सीमा की गणना करें।';

  @override
  String get falcCalcSipTitle => 'SIP कैलकुलेटर';

  @override
  String get falcCalcSipDesc =>
      'मासिक SIP निवेश के अनुमानित भविष्य मूल्य की गणना करें।';

  @override
  String get falcCalcLumpsumTitle => 'एकमुश्त निवेश कैलकुलेटर';

  @override
  String get falcCalcLumpsumDesc =>
      'एक बार के एकमुश्त निवेश के भविष्य मूल्य की गणना करें।';

  @override
  String get falcCalcFdTitle => 'FD कैलकुलेटर';

  @override
  String get falcCalcFdDesc =>
      'सावधि जमा परिपक्वता राशि और गारंटीकृत ब्याज की गणना करें।';

  @override
  String get falcCalcRdTitle => 'RD कैलकुलेटर';

  @override
  String get falcCalcRdDesc =>
      'आवर्ती जमा परिपक्वता राशि और अर्जित ब्याज की गणना करें।';

  @override
  String get falcCalcPpfTitle => 'PPF कैलकुलेटर';

  @override
  String get falcCalcPpfDesc =>
      'अनुमानित लोक भविष्य निधि परिपक्वता और कर-मुक्त रिटर्न की गणना करें।';

  @override
  String get falcCalcNpsTitle => 'NPS कैलकुलेटर';

  @override
  String get falcCalcNpsDesc =>
      'राष्ट्रीय पेंशन प्रणाली कोष, एकमुश्त और वार्षिकी का अनुमान लगाएं।';

  @override
  String get falcCalcEpfTitle => 'EPF कैलकुलेटर';

  @override
  String get falcCalcEpfDesc =>
      'अनुमानित कर्मचारी भविष्य निधि सेवानिवृत्ति कोष की गणना करें।';

  @override
  String get falcCalcSimpleIntTitle => 'साधारण ब्याज कैलकुलेटर';

  @override
  String get falcCalcSimpleIntDesc =>
      'साधारण ब्याज और कुल परिपक्वता मूल्य की गणना करें।';

  @override
  String get falcCalcCompIntTitle => 'चक्रवृद्धि ब्याज कैलकुलेटर';

  @override
  String get falcCalcCompIntDesc =>
      'अनुकूलन योग्य चक्रवृद्धि आवृत्तियों में चक्रवृद्धि ब्याज की गणना करें।';

  @override
  String get falcCalcCagrTitle => 'CAGR कैलकुलेटर';

  @override
  String get falcCalcCagrDesc =>
      'निवेश की वार्षिक चक्रवृद्धि वृद्धि दर की गणना करें।';

  @override
  String get falcCalcRoiTitle => 'ROI कैलकुलेटर';

  @override
  String get falcCalcRoiDesc =>
      'निवेश पर प्रतिशत रिटर्न और शुद्ध लाभ की गणना करें।';

  @override
  String get falcCalcSwpTitle => 'SWP कैलकुलेटर';

  @override
  String get falcCalcSwpDesc =>
      'व्यवस्थित मासिक निकासी और शेष कोष की गणना करें।';

  @override
  String get falcCalcChitTitle => 'चिट फंड कैलकुलेटर';

  @override
  String get falcCalcChitDesc =>
      'अपनी मान्यताओं का उपयोग करके चिट योगदान, लाभांश और भुगतान का अनुमान लगाएं।';

  @override
  String get falcCalcIncomeTaxTitle => 'आयकर कैलकुलेटर';

  @override
  String get falcCalcIncomeTaxDesc =>
      'सत्यापित वित्तीय वर्ष स्लैब का उपयोग करके वार्षिक भारतीय आयकर का अनुमान लगाएं।';

  @override
  String get falcCalcTaxRegimeTitle => 'पुरानी बनाम नई कर व्यवस्था कैलकुलेटर';

  @override
  String get falcCalcTaxRegimeDesc =>
      'दोनों व्यवस्थाओं के तहत भारतीय आयकर देनदारियों की तुलना करें।';

  @override
  String get falcCalcGstTitle => 'GST कैलकुलेटर';

  @override
  String get falcCalcGstDesc =>
      'CGST/SGST विभाजन के साथ GST-सहित और GST-रहित राशि की गणना करें।';

  @override
  String get falcCalcTdsTitle => 'TDS कैलकुलेटर';

  @override
  String get falcCalcTdsDesc =>
      'स्रोत पर कर कटौती और शुद्ध देय राशि का अनुमान लगाएं।';

  @override
  String get falcCalcHraTitle => 'HRA कैलकुलेटर';

  @override
  String get falcCalcHraDesc => 'पात्र धारा 10(13A) HRA कर छूट की गणना करें।';

  @override
  String get falcCalcSalaryTitle => 'वेतन कैलकुलेटर';

  @override
  String get falcCalcSalaryDesc =>
      'सकल CTC और अनुमानित मासिक टेक-होम वेतन की गणना करें।';

  @override
  String get falcCalcSalaryHikeTitle => 'वेतन वृद्धि कैलकुलेटर';

  @override
  String get falcCalcSalaryHikeDesc =>
      'वेतन वृद्धि राशि और संशोधित CTC की गणना करें।';

  @override
  String get falcCalcGratuityTitle => 'ग्रेच्युटी कैलकुलेटर';

  @override
  String get falcCalcGratuityDesc =>
      'ग्रेच्युटी भुगतान अधिनियम के तहत पात्र ग्रेच्युटी की गणना करें।';

  @override
  String get falcCalcLeaveDedTitle => 'अवकाश कटौती कैलकुलेटर';

  @override
  String get falcCalcLeaveDedDesc =>
      'अपनी कंपनी की नीति के अनुसार अवैतनिक अवकाश वेतन कटौती की गणना करें।';

  @override
  String get falcCalcRetirementTitle =>
      'सेवानिवृत्ति और भविष्य संपत्ति योजनाकार';

  @override
  String get falcCalcRetirementDesc =>
      'अपनी सेवानिवृत्ति बचत का अनुमान लगाएं और आवश्यक कोष की गणना करें।';

  @override
  String get falcCalcHomeAffordTitle => 'घर खरीदने की क्षमता कैलकुलेटर';

  @override
  String get falcCalcHomeAffordDesc =>
      'आय और डाउन पेमेंट के आधार पर किफायती घर की कीमत का अनुमान लगाएं।';

  @override
  String get falcCalcNetWorthTitle => 'शुद्ध संपत्ति कैलकुलेटर';

  @override
  String get falcCalcNetWorthDesc =>
      'कुल संपत्ति में से कुल देनदारियां घटाकर गणना करें।';

  @override
  String get falcCalcMonthlyBudgetTitle => 'मासिक बजट कैलकुलेटर';

  @override
  String get falcCalcMonthlyBudgetDesc =>
      'आय के मुकाबले आवश्यकताओं, इच्छाओं और बचत आवंटन का विश्लेषण करें।';

  @override
  String get falcCalcFinSimTitle => 'वित्तीय सिमुलेटर';

  @override
  String get falcCalcFinSimDesc =>
      'अपने अगले 30 दिनों के नकदी प्रवाह के मुकाबले नकद खरीद और EMI वित्तपोषण की तुलना करें।';

  @override
  String get falcCalcPriceCompTitle => 'मूल्य तुलना कैलकुलेटर';

  @override
  String get falcCalcPriceCompDesc =>
      'बेहतर मूल्य खोजने के लिए दो पैकेज आकारों की इकाई कीमतों की तुलना करें।';

  @override
  String get falcCalcElecCostTitle => 'बिजली लागत कैलकुलेटर';

  @override
  String get falcCalcElecCostDesc =>
      'दैनिक और मासिक उपकरण बिजली लागत की गणना करें।';

  @override
  String get falcCalcFuelCostTitle => 'ईंधन लागत कैलकुलेटर';

  @override
  String get falcCalcFuelCostDesc =>
      'दैनिक, मासिक और वार्षिक आवागमन ईंधन खर्च की गणना करें।';

  @override
  String get falcCalcPercentageTitle => 'प्रतिशत कैलकुलेटर';

  @override
  String get falcCalcPercentageDesc =>
      'त्वरित प्रतिशत और अनुपात प्रतिशत गणना करें।';

  @override
  String get falcCalcDiscountTitle => 'छूट कैलकुलेटर';

  @override
  String get falcCalcDiscountDesc =>
      'प्रतिशत छूट के बाद अंतिम मूल्य और बचत की गणना करें।';

  @override
  String get falcCalcGoldTitle => 'सोना खरीद कैलकुलेटर';

  @override
  String get falcCalcGoldDesc =>
      'सोने का मूल्य, मेकिंग और वेस्टेज शुल्क, GST और अंतिम कीमत का अनुमान लगाएं।';

  @override
  String get falcCalcCurrencyTitle => 'मुद्रा परिवर्तक';

  @override
  String get falcCalcCurrencyDesc =>
      'उपयोगकर्ता द्वारा दर्ज विनिमय दर का उपयोग करके मुद्राओं के बीच राशि परिवर्तित करें।';

  @override
  String get falcOptMonths => 'महीने';

  @override
  String get falcOptYears => 'वर्ष';

  @override
  String get falcOptCash => 'नकद';

  @override
  String get falcOptPercentage => 'प्रतिशत';

  @override
  String get falcOptFlatAmount => 'निश्चित राशि';

  @override
  String get falcOptDeductedFromLoan => 'ऋण से काटा गया';

  @override
  String get falcOptPaidSeparately => 'अलग से भुगतान किया गया';

  @override
  String get falcOptYearly => 'वार्षिक';

  @override
  String get falcOptHalfYearly => 'अर्धवार्षिक';

  @override
  String get falcOptQuarterly => 'तिमाही';

  @override
  String get falcOptMonthly => 'मासिक';

  @override
  String get falcOptAddGst => 'GST जोड़ें (अतिरिक्त)';

  @override
  String get falcOptRemoveGst => 'GST हटाएं (सहित)';

  @override
  String get falcOptMetroCity => 'मेट्रो (दिल्ली/मुंबई/कोलकाता/चेन्नई)';

  @override
  String get falcOptNonMetroCity => 'गैर-मेट्रो शहर';

  @override
  String get falcOptPctGoldValue => 'सोने के मूल्य का प्रतिशत';

  @override
  String get falcOptFixedAmount => 'निश्चित राशि';

  @override
  String get falcOptPctAofB => 'B का A% क्या है?';

  @override
  String get falcOptRatioPct => 'A, B का कितना % है?';

  @override
  String get falcLblLoanAmount => 'ऋण राशि';

  @override
  String get falcLblHomeLoanAmount => 'होम लोन राशि';

  @override
  String get falcLblVehicleLoanAmount => 'वाहन ऋण राशि';

  @override
  String get falcLblLoanPrincipal => 'ऋण मूलधन';

  @override
  String get falcLblPrincipalAmount => 'मूलधन राशि';

  @override
  String get falcLblMonthlyEmi => 'मासिक EMI';

  @override
  String get falcLblTotalInterest => 'कुल ब्याज';

  @override
  String get falcLblTotalRepayment => 'कुल पुनर्भुगतान';

  @override
  String get falcLblTotalPayment => 'कुल भुगतान';

  @override
  String get falcLblTotalPayments => 'कुल भुगतान';

  @override
  String get falcLblLoanTenure => 'ऋण अवधि';

  @override
  String get falcLblTenureUnit => 'अवधि इकाई';

  @override
  String get falcLblTenureYears => 'अवधि (वर्ष)';

  @override
  String get falcLblTenureMonths => 'अवधि (महीने)';

  @override
  String get falcLblDurationYears => 'अवधि (वर्ष)';

  @override
  String get falcLblDurationMonths => 'अवधि (महीने)';

  @override
  String get falcLblTimeYears => 'समय (वर्ष)';

  @override
  String get falcLblEffectiveCostPct => 'प्रभावी लागत %';

  @override
  String get falcLblEligibleLoanAmount => 'पात्र ऋण राशि';

  @override
  String get falcLblMaxAffordableEmi => 'अधिकतम वहनीय EMI';

  @override
  String get falcLblFoirRatioApplied => 'लागू FOIR अनुपात';

  @override
  String get falcLblGrossMonthlyIncome => 'सकल मासिक आय';

  @override
  String get falcLblExistingMonthlyEmis => 'मौजूदा मासिक EMI';

  @override
  String get falcLblFoirLimitPct => 'FOIR सीमा (%)';

  @override
  String get falcLblInterestSaved => 'बचाया गया ब्याज';

  @override
  String get falcLblMonthsSaved => 'बचाए गए महीने';

  @override
  String get falcLblRegularMonthlyEmi => 'नियमित मासिक EMI';

  @override
  String get falcLblNewInterest => 'नया ब्याज';

  @override
  String get falcLblOriginalLoanTenure => 'मूल ऋण अवधि';

  @override
  String get falcLblNewPayoffDuration => 'नई भुगतान अवधि';

  @override
  String get falcLblExtraMonthlyPrepay => 'अतिरिक्त मासिक पूर्वभुगतान';

  @override
  String get falcLblBetterOption => 'बेहतर विकल्प';

  @override
  String get falcLblLoanA => 'ऋण A';

  @override
  String get falcLblLoanB => 'ऋण B';

  @override
  String get falcLblBothEqual => 'दोनों समान';

  @override
  String get falcLblLoanAEmi => 'ऋण A EMI';

  @override
  String get falcLblLoanBEmi => 'ऋण B EMI';

  @override
  String get falcLblLoanATotalInt => 'ऋण A कुल ब्याज';

  @override
  String get falcLblLoanBTotalInt => 'ऋण B कुल ब्याज';

  @override
  String get falcLblLoanATotalRepay => 'ऋण A कुल पुनर्भुगतान';

  @override
  String get falcLblLoanBTotalRepay => 'ऋण B कुल पुनर्भुगतान';

  @override
  String get falcLblLoanAPrincipal => 'ऋण A मूलधन';

  @override
  String get falcLblLoanARate => 'ऋण A दर (%)';

  @override
  String get falcLblLoanATenure => 'ऋण A अवधि';

  @override
  String get falcLblLoanATenureUnit => 'ऋण A अवधि इकाई';

  @override
  String get falcLblLoanBPrincipal => 'ऋण B मूलधन';

  @override
  String get falcLblLoanBRate => 'ऋण B दर (%)';

  @override
  String get falcLblLoanBTenure => 'ऋण B अवधि';

  @override
  String get falcLblLoanBTenureUnit => 'ऋण B अवधि इकाई';

  @override
  String get falcLblProcessingFee => 'प्रसंस्करण शुल्क';

  @override
  String get falcLblProcessingFeeType => 'प्रसंस्करण शुल्क प्रकार';

  @override
  String get falcLblTaxOnProcFee => 'प्रसंस्करण शुल्क पर कर';

  @override
  String get falcLblTaxOnProcFeePct => 'प्रसंस्करण शुल्क पर कर (%)';

  @override
  String get falcLblOtherCharges => 'अन्य शुल्क';

  @override
  String get falcLblFeePaymentMethod => 'शुल्क भुगतान विधि';

  @override
  String get falcLblTotalCharges => 'कुल शुल्क';

  @override
  String get falcLblNetLoanDisbursement => 'शुद्ध ऋण वितरण';

  @override
  String get falcLblDtiRatio => 'ऋण-से-आय अनुपात';

  @override
  String get falcLblTotalMonthlyDebtPay => 'कुल मासिक ऋण भुगतान';

  @override
  String get falcLblRemainingIncome => 'शेष आय';

  @override
  String get falcLblMonthlyDebt => 'मासिक ऋण';

  @override
  String get falcLblMonthlyIncome => 'मासिक आय';

  @override
  String get falcLblRiskBand => 'जोखिम स्तर';

  @override
  String get falcLblLowRisk => 'कम जोखिम';

  @override
  String get falcLblModerateRisk => 'मध्यम जोखिम';

  @override
  String get falcLblElevatedRisk => 'उच्च जोखिम';

  @override
  String get falcLblHighRisk => 'अधिक जोखिम';

  @override
  String get falcLblCardBalance => 'कार्ड शेष';

  @override
  String get falcLblOutstandingCardBal => 'बकाया कार्ड शेष';

  @override
  String get falcLblFixedMonthlyPay => 'निश्चित मासिक भुगतान';

  @override
  String get falcLblMonthsToPayOff => 'चुकाने में लगने वाले महीने';

  @override
  String get falcLblEstPayoffDuration => 'अनुमानित भुगतान अवधि';

  @override
  String get falcLblMinPayPct => 'न्यूनतम भुगतान (%)';

  @override
  String get falcLblMinPayAmount => 'न्यूनतम भुगतान राशि';

  @override
  String get falcLblCreditUtilization => 'क्रेडिट उपयोग';

  @override
  String get falcLblAvailableLimit => 'उपलब्ध सीमा';

  @override
  String get falcLblUsedCredit => 'उपयोग किया गया क्रेडिट';

  @override
  String get falcLblTotalCreditLimit => 'कुल क्रेडिट सीमा';

  @override
  String get falcLblMonthlyInvestment => 'मासिक निवेश';

  @override
  String get falcLblMonthlySipAmount => 'मासिक SIP राशि';

  @override
  String get falcLblExpectedReturnPa => 'अपेक्षित रिटर्न (% वार्षिक)';

  @override
  String get falcLblExpectedReturnPct => 'अपेक्षित रिटर्न (%)';

  @override
  String get falcLblMaturityAmount => 'परिपक्वता राशि';

  @override
  String get falcLblTotalInvested => 'कुल निवेश';

  @override
  String get falcLblTotalInvestedAmt => 'कुल निवेशित राशि';

  @override
  String get falcLblEstimatedReturns => 'अनुमानित रिटर्न';

  @override
  String get falcLblLumpsumAmount => 'एकमुश्त राशि';

  @override
  String get falcLblDepositAmount => 'जमा राशि';

  @override
  String get falcLblCompoundingFreq => 'चक्रवृद्धि आवृत्ति';

  @override
  String get falcLblMaturityGuaranteed => 'परिपक्वता राशि (गारंटीकृत)';

  @override
  String get falcLblInterestEarned => 'अर्जित ब्याज';

  @override
  String get falcLblMonthlyDeposit => 'मासिक जमा';

  @override
  String get falcLblTotalDeposited => 'कुल जमा';

  @override
  String get falcLblPrincipalDeposited => 'जमा मूलधन';

  @override
  String get falcLblAnnualDepositPpf => 'वार्षिक जमा (अधिकतम ₹1.5L)';

  @override
  String get falcLblTenureMin15 => 'अवधि (न्यूनतम 15 वर्ष)';

  @override
  String get falcLblPpfRate => 'PPF ब्याज दर (% वार्षिक)';

  @override
  String get falcLblPpfMaturityValue => 'PPF परिपक्वता मूल्य';

  @override
  String get falcLblTaxFreeInterest => 'कर-मुक्त ब्याज';

  @override
  String get falcLblMonthlyNpsContrib => 'मासिक NPS योगदान';

  @override
  String get falcLblAnnuityAllocPct => 'वार्षिकी आवंटन (%)';

  @override
  String get falcLblEstNpsCorpus => 'अनुमानित NPS कोष';

  @override
  String get falcLblLumpsumWithdrawal => 'एकमुश्त निकासी';

  @override
  String get falcLblAnnuityCorpus => 'वार्षिकी कोष';

  @override
  String get falcLblTotalContribution => 'कुल योगदान';

  @override
  String get falcLblTotalContributions => 'कुल योगदान';

  @override
  String get falcLblMonthlyBasicDa => 'मासिक मूल वेतन + DA';

  @override
  String get falcLblEmployeeSharePct => 'कर्मचारी हिस्सा (%)';

  @override
  String get falcLblEmployerEpfSharePct => 'नियोक्ता EPF हिस्सा (%)';

  @override
  String get falcLblEpfInterestRate => 'EPF ब्याज दर (%)';

  @override
  String get falcLblEstEpfCorpus => 'अनुमानित EPF कोष';

  @override
  String get falcLblInitialValue => 'प्रारंभिक मूल्य';

  @override
  String get falcLblFinalValue => 'अंतिम मूल्य';

  @override
  String get falcLblAmountInvested => 'निवेशित राशि';

  @override
  String get falcLblAmountReturned => 'वापस मिली राशि';

  @override
  String get falcLblNetGainLoss => 'शुद्ध लाभ / हानि';

  @override
  String get falcLblInitialCorpus => 'प्रारंभिक कोष';

  @override
  String get falcLblMonthlyWithdrawal => 'मासिक निकासी';

  @override
  String get falcLblTotalWithdrawn => 'कुल निकासी';

  @override
  String get falcLblChitValue => 'चिट मूल्य';

  @override
  String get falcLblAuctionDiscountPct => 'नीलामी छूट (%)';

  @override
  String get falcLblForemanCommPct => 'फोरमैन कमीशन (%)';

  @override
  String get falcLblEstNetPayout => 'अनुमानित शुद्ध भुगतान';

  @override
  String get falcLblAuctionDiscountAmt => 'नीलामी छूट राशि';

  @override
  String get falcLblForemanCommSep => 'फोरमैन कमीशन (अलग से दिखाया गया)';

  @override
  String get falcLblEstDividend => 'अनुमानित लाभांश';

  @override
  String get falcLblEstMonthlyDivMember => 'प्रति सदस्य अनुमानित मासिक लाभांश';

  @override
  String get falcLblEstNetBenefit => 'अनुमानित शुद्ध लाभ';

  @override
  String get falcLblGrossAnnualSalary => 'सकल वार्षिक वेतन';

  @override
  String get falcLblEligibleViaDed => 'पात्र VI-A कटौतियां (पुरानी)';

  @override
  String get falcLblTotalTaxLiability => 'कुल कर देनदारी';

  @override
  String get falcLblStandardDeduction => 'मानक कटौती';

  @override
  String get falcLblSlabTaxBefore87A => 'स्लैब कर (87A छूट से पहले)';

  @override
  String get falcLblSection87ARebate => 'धारा 87A छूट';

  @override
  String get falcLblHealthEdCess => 'स्वास्थ्य और शिक्षा उपकर (4%)';

  @override
  String get falcLblEffectiveTaxRate => 'प्रभावी कर दर';

  @override
  String get falcLblRecommendedRegime => 'अनुशंसित व्यवस्था';

  @override
  String get falcLblTaxSaved => 'बचाया गया कर';

  @override
  String get falcLblNewRegimeTax => 'नई व्यवस्था कर';

  @override
  String get falcLblOldRegimeTax => 'पुरानी व्यवस्था कर';

  @override
  String get falcLblEligibleDed80C => 'पात्र कटौतियां (80C/80D/आदि)';

  @override
  String get falcLblGstSlabPct => 'GST स्लैब (%)';

  @override
  String get falcLblCalcMode => 'गणना मोड';

  @override
  String get falcLblBaseAmtExclGst => 'मूल राशि (GST रहित)';

  @override
  String get falcLblTotalGst => 'कुल GST';

  @override
  String get falcLblTotalAmtInclGst => 'कुल राशि (GST सहित)';

  @override
  String get falcLblCgstSgstEach => 'CGST / SGST (प्रत्येक)';

  @override
  String get falcLblGrossPayment => 'सकल भुगतान';

  @override
  String get falcLblApplicableTdsPct => 'लागू TDS (%)';

  @override
  String get falcLblTdsAmount => 'TDS राशि';

  @override
  String get falcLblNetPayment => 'शुद्ध भुगतान';

  @override
  String get falcLblAnnualBasicDa => 'वार्षिक मूल वेतन + DA';

  @override
  String get falcLblAnnualHraReceived => 'प्राप्त वार्षिक HRA';

  @override
  String get falcLblAnnualRentPaid => 'भुगतान किया वार्षिक किराया';

  @override
  String get falcLblCityTier => 'शहर श्रेणी';

  @override
  String get falcLblExemptHra => 'कर-मुक्त HRA (धारा 10(13A))';

  @override
  String get falcLblTaxableHra => 'कर योग्य HRA';

  @override
  String get falcLblRentMinus10Basic => 'भुगतान किराया - 10% मूल वेतन';

  @override
  String get falcLbl50OfBasic => 'मूल वेतन का 50%';

  @override
  String get falcLbl40OfBasic => 'मूल वेतन का 40%';

  @override
  String get falcLblAnnualCtc => 'वार्षिक CTC';

  @override
  String get falcLblAnnualEmpEpf => 'वार्षिक कर्मचारी EPF';

  @override
  String get falcLblAnnualProfTax => 'वार्षिक व्यावसायिक कर';

  @override
  String get falcLblEstMonthlyTakeHome => 'अनुमानित मासिक टेक-होम';

  @override
  String get falcLblAnnualTakeHome => 'वार्षिक टेक-होम';

  @override
  String get falcLblEstAnnualTaxNew => 'अनुमानित वार्षिक कर (नया)';

  @override
  String get falcLblAnnualEpfPlusPt => 'वार्षिक EPF + व्या. कर';

  @override
  String get falcLblCurrentMonthlySalary => 'वर्तमान मासिक वेतन';

  @override
  String get falcLblHikePct => 'वृद्धि प्रतिशत (%)';

  @override
  String get falcLblRevisedSalary => 'संशोधित वेतन';

  @override
  String get falcLblIncrementAmount => 'वृद्धि राशि';

  @override
  String get falcLblAnnualRevisedCtc => 'वार्षिक संशोधित CTC';

  @override
  String get falcLblLastBasicDa => 'अंतिम आहरित मासिक मूल वेतन + DA';

  @override
  String get falcLblCompletedYears => 'सेवा के पूर्ण वर्ष';

  @override
  String get falcLblEstGratuity => 'अनुमानित ग्रेच्युटी';

  @override
  String get falcLblEligibilityStatus => 'पात्रता स्थिति';

  @override
  String get falcLblEligible5Plus => 'पात्र (5+ वर्ष)';

  @override
  String get falcLblNotEligible5 => 'अपात्र (< 5 वर्ष)';

  @override
  String get falcLblMonthlyGrossSalary => 'मासिक सकल वेतन';

  @override
  String get falcLblPolicyWorkingDays => 'नीति कार्य दिवस / माह';

  @override
  String get falcLblUnpaidLeaveDays => 'अवैतनिक अवकाश दिन';

  @override
  String get falcLblLeaveDeduction => 'अवकाश कटौती';

  @override
  String get falcLblNetSalaryPayable => 'देय शुद्ध वेतन';

  @override
  String get falcLblPerDayRate => 'प्रति-दिन दर';

  @override
  String get falcLblCurrentAge => 'वर्तमान आयु';

  @override
  String get falcLblRetirementAge => 'सेवानिवृत्ति आयु';

  @override
  String get falcLblExistingRetSavings => 'मौजूदा सेवानिवृत्ति बचत';

  @override
  String get falcLblExpRetDurYears => 'अपेक्षित सेवानिवृत्ति अवधि (वर्ष)';

  @override
  String get falcLblExpAnnualInvRet => 'अपेक्षित वार्षिक निवेश रिटर्न (%)';

  @override
  String get falcLblExpAnnualInflation =>
      'अपेक्षित वार्षिक मुद्रास्फीति दर (%)';

  @override
  String get falcLblCurrMonthlyLiving => 'वर्तमान मासिक जीवन यापन व्यय';

  @override
  String get falcLblExpPostRetReturn =>
      'अपेक्षित सेवानिवृत्ति-पश्चात रिटर्न (%)';

  @override
  String get falcLblYearsUntilRet => 'सेवानिवृत्ति तक के वर्ष';

  @override
  String get falcLblEstRetCorpus => 'अनुमानित सेवानिवृत्ति कोष';

  @override
  String get falcLblReqRetCorpus => 'आवश्यक सेवानिवृत्ति कोष';

  @override
  String get falcLblEstInvReturns => 'अनुमानित निवेश रिटर्न';

  @override
  String get falcLblInflAdjRetExp =>
      'मुद्रास्फीति-समायोजित मासिक सेवानिवृत्ति व्यय';

  @override
  String get falcLblRetSurplusShortfall => 'सेवानिवृत्ति निधि अधिशेष या कमी';

  @override
  String get falcLblReqMonthlyInv => 'आवश्यक मासिक निवेश';

  @override
  String get falcLblAvailDownPay => 'उपलब्ध डाउन पेमेंट';

  @override
  String get falcLblHomeLoanRate => 'होम लोन दर (%)';

  @override
  String get falcLblAffordableHomePrice => 'किफायती घर की कीमत';

  @override
  String get falcLblMaxHomeLoan => 'अधिकतम होम लोन';

  @override
  String get falcLblMaxMonthlyEmi45 => 'अधिकतम मासिक EMI (45%)';

  @override
  String get falcLblCashBankBal => 'नकद और बैंक शेष';

  @override
  String get falcLblSavingsInvestments => 'बचत और निवेश';

  @override
  String get falcLblPropertyAssets => 'संपत्ति और परिसंपत्तियां';

  @override
  String get falcLblOutstandingLoans => 'बकाया ऋण';

  @override
  String get falcLblOtherLiabilities => 'अन्य देनदारियां';

  @override
  String get falcLblTotalAssets => 'कुल संपत्ति';

  @override
  String get falcLblTotalLiabilities => 'कुल देनदारियां';

  @override
  String get falcLblUnallocatedBal => 'अनावंटित / शेष';

  @override
  String get falcLblTotalAllocated => 'कुल आवंटित';

  @override
  String get falcLblSavingsRate => 'बचत दर';

  @override
  String get falcLblPurchaseName => 'खरीद का नाम';

  @override
  String get falcLblPurchaseAmount => 'खरीद राशि';

  @override
  String get falcLblAvailLiquidBal => 'उपलब्ध तरल शेष';

  @override
  String get falcLblExpConfIncome30 => 'अपेक्षित निश्चित आय — अगले 30 दिन';

  @override
  String get falcLblUpcomingBills30 => 'आगामी बिल — अगले 30 दिन';

  @override
  String get falcLblExistingEmis30 => 'मौजूदा EMI — अगले 30 दिन';

  @override
  String get falcLblPlannedSavings30 => 'नियोजित बचत — अगले 30 दिन';

  @override
  String get falcLblEmergencyReserve => 'आपातकालीन आरक्षित निधि';

  @override
  String get falcLblEmiDownPayment => 'EMI डाउन पेमेंट';

  @override
  String get falcLblEmiAnnualRate => 'EMI वार्षिक दर (%)';

  @override
  String get falcLblEmiTenureMonths => 'EMI अवधि (महीने)';

  @override
  String get falcLblAvailBalBefore => 'खरीद से पहले उपलब्ध शेष';

  @override
  String get falcLblImmPurchasePay => 'तत्काल खरीद भुगतान';

  @override
  String get falcLblTotalLoanInterest => 'कुल ऋण ब्याज';

  @override
  String get falcLblTotalPurchaseCost => 'कुल खरीद लागत';

  @override
  String get falcLblSavingsImpact => 'बचत प्रभाव';

  @override
  String get falcLblReserveImpact => 'आपातकालीन आरक्षित प्रभाव';

  @override
  String get falcLblRemainingAvailCash => 'शेष उपलब्ध नकदी';

  @override
  String get falcLblBetterValue => 'बेहतर मूल्य';

  @override
  String get falcLblOptionA => 'विकल्प A';

  @override
  String get falcLblOptionB => 'विकल्प B';

  @override
  String get falcLblEqualValue => 'समान मूल्य';

  @override
  String get falcLblNotCalculated => 'गणना नहीं की गई';

  @override
  String get falcLblOptionAPrice => 'विकल्प A मूल्य';

  @override
  String get falcLblOptionAQty => 'विकल्प A मात्रा / वजन';

  @override
  String get falcLblOptionBPrice => 'विकल्प B मूल्य';

  @override
  String get falcLblOptionBQty => 'विकल्प B मात्रा / वजन';

  @override
  String get falcLblOptionAUnitPrice => 'विकल्प A इकाई मूल्य';

  @override
  String get falcLblOptionBUnitPrice => 'विकल्प B इकाई मूल्य';

  @override
  String get falcLblApplianceWatts => 'उपकरण शक्ति (वाट)';

  @override
  String get falcLblUsageHoursDay => 'उपयोग घंटे / दिन';

  @override
  String get falcLblElecTariffKwh => 'बिजली दर / kWh';

  @override
  String get falcLblMonthlyElecCost => 'मासिक बिजली लागत';

  @override
  String get falcLblDailyUnitsKwh => 'दैनिक यूनिट (kWh)';

  @override
  String get falcLblDailyCost => 'दैनिक लागत';

  @override
  String get falcLblAnnualCost => 'वार्षिक लागत';

  @override
  String get falcLblDailyTravelKm => 'दैनिक यात्रा दूरी (किमी)';

  @override
  String get falcLblFuelEfficiency => 'ईंधन दक्षता (किमी/लीटर)';

  @override
  String get falcLblPricePerLitre => 'प्रति लीटर मूल्य';

  @override
  String get falcLblCommutingDays => 'प्रति माह यात्रा दिन';

  @override
  String get falcLblMonthlyFuelCost => 'मासिक ईंधन लागत';

  @override
  String get falcLblDailyFuelCost => 'दैनिक ईंधन लागत';

  @override
  String get falcLblAnnualFuelCost => 'वार्षिक ईंधन लागत';

  @override
  String get falcLblMonthlyFuelCons => 'मासिक ईंधन खपत';

  @override
  String get falcLblValuePercentage => 'मान / प्रतिशत';

  @override
  String get falcLblBaseTotalValue => 'आधार / कुल मूल्य';

  @override
  String get falcLblOriginalPrice => 'मूल कीमत';

  @override
  String get falcLblDiscountPct => 'छूट (%)';

  @override
  String get falcLblFinalPrice => 'अंतिम कीमत';

  @override
  String get falcLblYouSave => 'आपकी बचत';

  @override
  String get falcLblGoldWeightGrams => 'सोने का वजन (ग्राम)';

  @override
  String get falcLblGoldPriceGram => 'प्रति ग्राम सोने का भाव';

  @override
  String get falcLblMakingChargesType => 'मेकिंग चार्ज प्रकार';

  @override
  String get falcLblMakingCharges => 'मेकिंग चार्ज';

  @override
  String get falcLblWastagePct => 'वेस्टेज (%)';

  @override
  String get falcLblGoldValue => 'सोने का मूल्य';

  @override
  String get falcLblWastageAmount => 'वेस्टेज राशि';

  @override
  String get falcLblFinalPurchasePrice => 'अंतिम खरीद मूल्य';

  @override
  String get falcLblFromCurrency => 'से मुद्रा';

  @override
  String get falcLblToCurrency => 'में मुद्रा';

  @override
  String get falcLblExchangeRate => 'विनिमय दर';

  @override
  String falcLblConvertedCur(String cur) {
    return 'परिवर्तित ($cur)';
  }

  @override
  String falcLblManualExRate(String cur) {
    return 'मैनुअल विनिमय दर (1 $cur)';
  }

  @override
  String get falcExpReducingEmi => 'घटते शेष पर मासिक चक्रवृद्धि EMI सूत्र।';

  @override
  String get falcExpStdLoanInterest => 'मानक मासिक घटते-शेष ऋण ब्याज गणना।';

  @override
  String get falcExpPrepayment =>
      'शून्य पूर्वभुगतान जुर्माने के साथ निरंतर अतिरिक्त मासिक मूलधन पूर्वभुगतान मानता है।';

  @override
  String get falcExpLoanComp =>
      'दो घटते-शेष ऋण प्रस्तावों में कुल पुनर्भुगतान की तुलना करता है।';

  @override
  String get falcExpEmiAssump =>
      'अनुमानित घटते-शेष EMI। वास्तविक ऋणदाता शुल्क, दर परिवर्तन और राउंडिंग भिन्न हो सकते हैं।';

  @override
  String get falcExpMarketMonthly =>
      'बाजार-लिंक्ड रिटर्न अनुमानित हैं और गारंटीकृत नहीं हैं; मासिक चक्रवृद्धि।';

  @override
  String get falcExpMarketAnnual =>
      'वार्षिक चक्रवृद्धि मानते हुए बाजार-लिंक्ड रिटर्न का अनुमान लगाया गया है।';

  @override
  String get falcExpFdReturns => 'करों से पहले अनुमानित सावधि जमा रिटर्न।';

  @override
  String get falcExpRdModel => 'भारतीय बैंक RD मानक त्रैमासिक चक्रवृद्धि मॉडल।';

  @override
  String get falcExpPpfLaw =>
      'अधिकतम ₹1,50,000/वर्ष PPF सीमा लागू; भारतीय कानून के तहत EEE कर-मुक्त।';

  @override
  String get falcExpNpsRule =>
      'बाजार-लिंक्ड NPS प्रक्षेपण; 60 वर्ष की आयु में न्यूनतम 40% वार्षिकी आवंटन।';

  @override
  String get falcExpEpfNote =>
      'उदाहरणात्मक EPF प्रक्षेपण, आधिकारिक EPFO विवरण नहीं।';

  @override
  String get falcExpBudget =>
      'मासिक आय के मुकाबले आवंटित आवश्यकताओं, इच्छाओं और बचत की तुलना करता है।';

  @override
  String get falcExpPriceComp =>
      'दो विकल्पों में प्रति इकाई (ग्राम, मिली, पीस आदि) लागत की तुलना करता है।';

  @override
  String get falcExpElec => '30 दिन/माह में 1 kWh = 1,000 वाट-घंटे।';

  @override
  String get falcExpFuel =>
      'स्थिर ईंधन मूल्य, यात्रा दूरी और वाहन दक्षता मानता है।';

  @override
  String get falcExpPct => 'मानक द्विदिश प्रतिशत गणना।';

  @override
  String get falcExpGold =>
      'मेकिंग चार्ज चयनित निश्चित या प्रतिशत विधि से निकाला जाता है। वेस्टेज सोने के मूल्य का प्रतिशत है; GST सोने के मूल्य, मेकिंग और वेस्टेज पर लगता है।';

  @override
  String get falcExpCurrency =>
      'मैनुअल विनिमय दर प्रविष्टि मोड (कोई लाइव FX फ़ीड नहीं; दर उपयोगकर्ता द्वारा निर्दिष्ट)।';

  @override
  String get falcExpSimNote =>
      'केवल सिमुलेशन — कोई वास्तविक लेनदेन नहीं। EMI परिदृश्य 30 दिनों में एक किस्त मानता है। 30-दिन का शेष नियोजित बचत को एक बार घटाता है। आपातकालीन निधि अलग रखी जाती है।';

  @override
  String get falcExpRetirementNote =>
      'अनुमानित रिटर्न गारंटीकृत नहीं हैं। निवेश माह के अंत में किए जाते हैं। आवश्यक कोष मुद्रास्फीति के साथ बढ़ने वाली मासिक निकासी मानता है। कर और शुल्क शामिल नहीं हैं।';

  @override
  String falcExpTaxCompare(String fy) {
    return 'सत्यापित भारतीय कर स्लैब का उपयोग करके $fy के लिए साथ-साथ तुलना।';
  }

  @override
  String falcExpTaxSlabs(String fy) {
    return '$fy के लिए सत्यापित भारतीय आयकर स्लैब का उपयोग करके गणना की गई।';
  }

  @override
  String falcExpSalaryTax(String fy) {
    return 'नई कर व्यवस्था ($fy) के तहत कर्मचारी EPF और व्यावसायिक कर घटाकर अनुमानित।';
  }

  @override
  String falcExpDiscountPct(String pct) {
    return 'मूल MRP पर $pct% छूट लागू होती है।';
  }

  @override
  String falcExpGstMode(String rate, String mode) {
    return 'मोड: $rate% GST पर $mode।';
  }

  @override
  String falcExpLeavePolicy(String days) {
    return 'कंपनी नीति ($days देय दिन/माह) के अनुसार गणना की गई।';
  }

  @override
  String falcExpCompoundN(String n) {
    return 'A = P × (1 + r/n)^(n×t), जहाँ n = $n चक्रवृद्धि अवधि/वर्ष।';
  }

  @override
  String falcExpFoirPct(String pct) {
    return 'मौजूदा EMI के बाद $pct% FOIR अनुपात मानता है।';
  }

  @override
  String get falcExpHomeAffordFoir =>
      'सकल मासिक आय का 45% तक होम लोन EMI के लिए आवंटित करता है।';

  @override
  String get falcExpHraRule =>
      'पुरानी कर व्यवस्था के तहत 3 वैधानिक शर्तों में से न्यूनतम के रूप में HRA छूट लागू होती है।';

  @override
  String get falcExpGratuityFormula =>
      'ग्रेच्युटी भुगतान अधिनियम सूत्र: (अंतिम मूल वेतन + DA) × (15/26) × पूर्ण वर्ष (5+ वर्ष आवश्यक)।';

  @override
  String get falcExpTdsNote =>
      'उपयुक्त कर दर दर्ज करें; धारा-विशिष्ट सीमाएं, PAN नियम और प्रमाणपत्र स्वचालित रूप से नहीं जांचे जाते।';

  @override
  String get falcExpCcMinPay =>
      'भुगतान विवरण शेष के दर्ज प्रतिशत या निश्चित न्यूनतम राशि में से अधिक है। कोई नई खरीद शामिल नहीं है।';

  @override
  String get falcExpSwpNote =>
      'बाजार-लिंक्ड रिटर्न मान्यता; निकासी माह के अंत में होती है।';

  @override
  String get falcExpChitNote =>
      'सरलीकृत अनुमान: दर्ज मासिक लाभांश को पूरी अवधि से गुणा करके नीलामी छूट के बाद चिट भुगतान में जोड़ा जाता है। फोरमैन कमीशन अलग से दिखाया गया है। वास्तविक भुगतान योजना और नीलामी के अनुसार भिन्न होते हैं।';

  @override
  String get falcExpCagrFormula => 'CAGR = (अंतिम / प्रारंभिक)^(1 / वर्ष) - 1।';

  @override
  String get falcExpRoiFormula =>
      'ROI = ((अंतिम मूल्य - प्रारंभिक निवेश) / प्रारंभिक निवेश) × 100।';

  @override
  String get falcExpNetWorthFormula =>
      'शुद्ध संपत्ति = कुल संपत्ति - कुल देनदारियां।';

  @override
  String get falcExpDtiFormula =>
      'DTI = (कुल मासिक ऋण दायित्व / सकल मासिक आय) × 100।';

  @override
  String get tradingDocsHeroTitle => 'सोशल ट्रेडिंग और वेल्थ अकादमी';

  @override
  String get tradingDocsHeroMainValue => '4 मास्टरी अकादमियां';

  @override
  String get tradingDocsHeroSubtitle =>
      'स्टॉक ट्रेडिंग, स्वचालित निवेश, म्यूचुअल फंड या सुरक्षित सॉवरेन गोल्ड बॉन्ड में महारत हासिल करें';

  @override
  String get tradingDocsBadgeCampus => 'एकीकृत वेल्थ कैंपस';

  @override
  String get tradingDocsChipModulesLabel => 'कोर्स मॉड्यूल';

  @override
  String get tradingDocsChipModulesValue => '25 पाठ';

  @override
  String get tradingDocsChipSandboxLabel => 'ट्रेडिंग सैंडबॉक्स';

  @override
  String get tradingDocsChipSandboxValue => 'रियलटाइम पेपर';

  @override
  String get tradingDocsChipCertLabel => 'प्रमाणन';

  @override
  String get tradingDocsChipCertValue => 'SEBI अनुरूप';

  @override
  String get tradingDocsBannerTitle => 'सोशल ट्रेडिंग और फाइनेंस अकादमियां';

  @override
  String get tradingDocsBannerSubtitle =>
      'आज ही अपनी वित्तीय सीखने की यात्रा शुरू करें। सरल, चरण-दर-चरण पाठों के साथ स्टॉक ट्रेडिंग, स्वचालित निवेश, म्यूचुअल फंड या सुरक्षित गोल्ड बॉन्ड में महारत हासिल करने के लिए नीचे एक कोर्स चुनें।';

  @override
  String get tradingDocsCourse1Title => 'एंटरप्राइज ट्रेडिंग अकादमी';

  @override
  String get tradingDocsCourse1Badge => 'स्टॉक ट्रेडिंग';

  @override
  String get tradingDocsCourse1Desc =>
      'स्टॉक चार्ट पढ़ने, कंपनी के वित्तीय विवरणों का विश्लेषण करने और आसान ट्रेडिंग रणनीतियां सीखने के लिए 25 पाठों का संपूर्ण कोर्स।';

  @override
  String get tradingDocsCourse2Title => 'SIP वेल्थ बिल्डर';

  @override
  String get tradingDocsCourse2Badge => 'SIP और चक्रवृद्धि';

  @override
  String get tradingDocsCourse2Desc =>
      'जानें कि व्यवस्थित योजनाएं कैसे बनाएं, मासिक बचत को स्वचालित रूप से कैसे बढ़ाएं और अपने लक्ष्यों तक पहुंचने के लिए चक्रवृद्धि का उपयोग कैसे करें।';

  @override
  String get tradingDocsCourse3Title => 'म्यूचुअल फंड मास्टरक्लास';

  @override
  String get tradingDocsCourse3Badge => 'म्यूचुअल फंड';

  @override
  String get tradingDocsCourse3Desc =>
      'शीर्ष प्रदर्शन करने वाले फंड चुनने, इंडेक्स फंड को समझने और निवेश शुल्क कम करने पर एक आसान मास्टरक्लास।';

  @override
  String get tradingDocsCourse4Title => 'वैकल्पिक संपत्तियां और ऋण';

  @override
  String get tradingDocsCourse4Badge => 'गोल्ड और सुरक्षित बॉन्ड';

  @override
  String get tradingDocsCourse4Desc =>
      'सुरक्षित सरकारी योजनाओं, गोल्ड बॉन्ड और किराये की अचल संपत्ति से स्थिर रिटर्न अर्जित करने की एक पेशेवर मार्गदर्शिका।';

  @override
  String get tradingDocsCourse5Title => 'क्रिप्टो और Web3 की बुनियादी बातें';

  @override
  String get tradingDocsCourse5Badge => 'क्रिप्टो और WEB3';

  @override
  String get tradingDocsCourse5Desc =>
      'स्मार्ट कॉन्ट्रैक्ट्स, विकेंद्रीकृत एक्सचेंजों और भारतीय क्रिप्टो कर नियमों को समझाने वाला 25 पाठों का व्यावहारिक कोर्स।';

  @override
  String get tradingDocsCourse6Title => 'बिटकॉइन मास्टरक्लास';

  @override
  String get tradingDocsCourse6Badge => 'बिटकॉइन हार्ड मनी';

  @override
  String get tradingDocsCourse6Desc =>
      'बिटकॉइन माइनिंग, 21M हार्ड कैप और कोल्ड स्टोरेज वॉलेट का विवरण देने वाला 25 पाठों का पेशेवर पाठ्यक्रम।';

  @override
  String get tradingDocsLaunchTrack => 'लर्निंग ट्रैक शुरू करें';

  @override
  String get partnerLaunchTitle => 'पार्टनर लॉन्च डेस्क (PLD)';

  @override
  String get partnerLaunchComingSoon => 'जल्द आ रहा है';

  @override
  String get partnerLaunchStayTuned => 'जुड़े रहें! कुछ रोमांचक आने वाला है।';

  @override
  String get partnerLaunchRocketSemantic => 'बादलों से उड़ान भरता हरा रॉकेट';

  @override
  String get falcLblAnnualInterestRate => 'वार्षिक ब्याज दर (%)';

  @override
  String get falcLblAnnualRate => 'वार्षिक दर (%)';

  @override
  String get falcLblInterestRatePaPct => 'ब्याज दर (% प्रति वर्ष)';

  @override
  String get falcLblInterestRate => 'ब्याज दर';

  @override
  String get falcLblCagrPct => 'CAGR %';

  @override
  String get falcLblRoiPct => 'ROI %';

  @override
  String get falcLblCompoundInterest => 'चक्रवृद्धि ब्याज';

  @override
  String get falcLblSimpleInterest => 'साधारण ब्याज';

  @override
  String get falcLblEstMarketReturns => 'अनुमानित बाजार रिटर्न';

  @override
  String get falcLblEstMaturityValue => 'अनुमानित परिपक्वता मूल्य';

  @override
  String get falcLblEstMonthlyPayment => 'अनुमानित मासिक भुगतान';

  @override
  String get falcLblExistingEmis => 'मौजूदा ईएमआई';

  @override
  String get falcLblFinancialYear => 'वित्तीय वर्ष';

  @override
  String get falcLblGrossAnnualIncome => 'सकल वार्षिक आय';

  @override
  String get falcLblGstPct => 'जीएसटी (%)';

  @override
  String get falcLblGstExclusive => 'जीएसटी अतिरिक्त';

  @override
  String get falcLblGstInclusive => 'जीएसटी सहित';

  @override
  String get falcLblInvestedAmount => 'निवेश की गई राशि';

  @override
  String get falcLblMonthlyContribution => 'मासिक योगदान';

  @override
  String get falcLblMonthlyNetIncome => 'मासिक शुद्ध आय';

  @override
  String get falcLblNetWorth => 'निवल मूल्य';

  @override
  String get falcLblNewRegime => 'नई व्यवस्था';

  @override
  String get falcLblOldRegime => 'पुरानी व्यवस्था';

  @override
  String get falcLblOutstandingBalance => 'बकाया शेष';

  @override
  String get falcLblPaymentMethod => 'भुगतान विधि';

  @override
  String get falcLblProjBalAfter30 => '30 दिनों के बाद अनुमानित शेष';

  @override
  String get falcLblRemainingBalance => 'शेष राशि';

  @override
  String get falcLblTaxAmount => 'कर राशि';

  @override
  String get falcLblTaxRegime => 'कर व्यवस्था';

  @override
  String get falcLblTaxableIncome => 'कर योग्य आय';

  @override
  String get falcLblTotalAmount => 'कुल राशि';

  @override
  String get falcLblTotalGrowth => 'कुल वृद्धि';

  @override
  String get falcLblTotalInterestEarned => 'अर्जित कुल ब्याज';

  @override
  String get falcLblTotalSavings => 'कुल बचत';

  @override
  String get falcLblYearsToRetirement => 'सेवानिवृत्ति में वर्ष';

  @override
  String get falcOptDeductedFromLoanAmt => 'ऋण राशि से काटा गया';

  @override
  String get falcOptChargesPaidSep => 'शुल्क अलग से भुगतान';

  @override
  String get falcExpAnnualDedExceedCtc =>
      'वार्षिक कटौती वार्षिक सीटीसी से अधिक है।';

  @override
  String get falcExpChargesExceedLoan => 'शुल्क ऋण राशि से अधिक है।';

  @override
  String get falcExpDiscountsExceedOrig => 'छूट मूल कीमत से अधिक नहीं हो सकती।';

  @override
  String get falcExpMinPayNoCover =>
      'न्यूनतम भुगतान ब्याज को कवर नहीं करता; शेष कम नहीं होगा।';

  @override
  String get falcExpMonthlyPayExceedInt =>
      'मासिक भुगतान पहले महीने के ब्याज से अधिक होना चाहिए।';

  @override
  String get falcExpRetireGtCurrent =>
      'सेवानिवृत्ति आयु वर्तमान आयु से अधिक होनी चाहिए।';

  @override
  String get falcExpClearWithin100Yrs =>
      'यह भुगतान 100 वर्षों के भीतर शेष को समाप्त नहीं करेगा।';

  @override
  String get falcExpUnpaidExceedWorking =>
      'बिना वेतन अवकाश के दिन प्रति माह कार्य दिवसों से अधिक नहीं हो सकते।';

  @override
  String get falcExpEpfConstBasic =>
      'नियत मूल वेतन और ईपीएफओ द्वारा अधिसूचित वार्षिक ब्याज दर मानता है।';

  @override
  String get falcExpConstAprNoFees =>
      'नियत एपीआर, कोई नई खरीदारी या विलंब शुल्क नहीं।';

  @override
  String get falcExpDirectHike =>
      'वर्तमान मासिक/वार्षिक वेतन पर सीधी प्रतिशत वृद्धि।';

  @override
  String get falcExpEstActualDiffer =>
      'अनुमानित परिणाम; वास्तविक शर्तें और राउंडिंग भिन्न हो सकती हैं।';

  @override
  String get falcExpGrowthVary =>
      'उदाहरणात्मक वृद्धि अनुमान। वास्तविक रिटर्न भिन्न हो सकते हैं।';

  @override
  String get falcExpNpsVerify =>
      'उदाहरणात्मक एनपीएस गणना। लागू एनपीएस नियमों की पुष्टि करें।';

  @override
  String get falcExpProcFeeTax =>
      'कर केवल प्रोसेसिंग शुल्क पर लगाया जाता है। अन्य शुल्क दर्ज किए गए अनुसार जोड़े जाते हैं; ऋणदाता के अनुसार उनका कर उपचार भिन्न हो सकता है।';

  @override
  String get falcExpUtilExceed100 =>
      'यदि शेष निर्धारित सीमा से अधिक हो जाए तो उपयोग 100% से अधिक हो सकता है।';

  @override
  String falcExpFdCompoundedN(String n) {
    return 'सावधि जमा रिटर्न प्रति वर्ष $n बार चक्रवृद्धि होता है (यदि लागू हो तो टीडीएस से पहले)।';
  }

  @override
  String get finProCancel => 'रद्द करें';

  @override
  String get finProSend => 'भेजें';

  @override
  String get finProIcaiTitle => 'ICAI सदस्य क्रेडेंशियल सत्यापित करें';

  @override
  String get finProIcaiSubtitle =>
      'संस्थागत CA मान्यता के लिए अपने आधिकारिक सदस्यता रिकॉर्ड जमा करें।';

  @override
  String get finProIcaiSubmittedMsg =>
      'संस्थागत सत्यापन के लिए ICAI क्रेडेंशियल सफलतापूर्वक जमा किए गए।';

  @override
  String get finProIcaiFullName => 'CA का पूरा नाम';

  @override
  String get finProIcaiFullNameHint => 'जैसे CA राजेश शर्मा';

  @override
  String get finProIcaiFirmName => 'फर्म / प्रैक्टिस का नाम';

  @override
  String get finProIcaiFirmNameHint => 'जैसे शर्मा एंड एसोसिएट्स LLP';

  @override
  String get finProIcaiMembershipNo => 'ICAI सदस्यता / पंजीकरण संख्या';

  @override
  String get finProIcaiEmail => 'पेशेवर ईमेल';

  @override
  String get finProIcaiCopLabel => 'प्रैक्टिस प्रमाणपत्र (COP)';

  @override
  String get finProIcaiDesignationLabel => 'सदस्य पदनाम';

  @override
  String get finProIcaiChapterLabel => 'ICAI क्षेत्रीय परिषद चैप्टर';

  @override
  String get finProIcaiAddressLabel => 'पेशेवर कार्यालय का पता';

  @override
  String get finProIcaiAddressHint =>
      'पंजीकृत प्रैक्टिस पता, शहर, राज्य और पिनकोड दर्ज करें...';

  @override
  String get finProIcaiSubmitShort => 'सत्यापन जमा करें';

  @override
  String get finProIcaiSubmitFull => 'ICAI सत्यापन के लिए जमा करें';

  @override
  String get finProCopActive => 'सक्रिय';

  @override
  String get finProCopInactive => 'निष्क्रिय';

  @override
  String get finProCopApplied => 'आवेदित';

  @override
  String get finProCopUnderRenewal => 'नवीनीकरण के अधीन';

  @override
  String get finProDesigAca => 'एसोसिएट सदस्य (ACA)';

  @override
  String get finProDesigFca => 'फेलो सदस्य (FCA)';

  @override
  String get finProErrFullName => 'कृपया अपना CA पूरा नाम दर्ज करें।';

  @override
  String get finProErrRegNo =>
      'कृपया एक मान्य 6-अंकीय ICAI सदस्यता / पंजीकरण संख्या दर्ज करें।';

  @override
  String get finProErrFirmName =>
      'कृपया अपनी फर्म / प्रैक्टिस का नाम दर्ज करें।';

  @override
  String get finProErrProfEmail =>
      'कृपया एक मान्य आधिकारिक पेशेवर ईमेल दर्ज करें।';

  @override
  String get finProRegisterClientTitle => 'नया करदाता क्लाइंट पंजीकृत करें';

  @override
  String get finProTaxpayerFullName => 'करदाता का पूरा नाम';

  @override
  String get finProEmailAddressUpper => 'ईमेल पता';

  @override
  String get finProTaxRegimeUpper => 'कर व्यवस्था';

  @override
  String get finProNewTaxRegime => 'नई कर व्यवस्था';

  @override
  String get finProOldTaxRegime => 'पुरानी कर व्यवस्था';

  @override
  String get finProEstAnnualIncome => 'अनुमानित वार्षिक आय (₹)';

  @override
  String get finProRegisterClientBtn => 'क्लाइंट पंजीकृत करें';

  @override
  String get finProRequestDocTitle => 'करदाता से दस्तावेज़ का अनुरोध करें';

  @override
  String get finProSelectClientUpper => 'क्लाइंट चुनें';

  @override
  String get finProSelectClientPlaceholder => 'क्लाइंट चुनें...';

  @override
  String get finProRequestTitleUpper => 'अनुरोध शीर्षक';

  @override
  String get finProRequestTitleHint => 'जैसे Form 16 Q4, Q1 GST लेजर...';

  @override
  String get finProDescInstructionsUpper => 'विवरण / निर्देश';

  @override
  String get finProDescInstructionsHint =>
      'कृपया क्लाइंट के लिए निर्देशों का वर्णन करें...';

  @override
  String get finProDocCategoryUpper => 'दस्तावेज़ श्रेणी';

  @override
  String get finProPriorityUpper => 'प्राथमिकता';

  @override
  String get finProPriorityLow => 'कम';

  @override
  String get finProPriorityMedium => 'मध्यम';

  @override
  String get finProPriorityHigh => 'उच्च';

  @override
  String get finProPriorityCritical => 'अत्यंत महत्वपूर्ण';

  @override
  String get finProDocRequestIssued =>
      'दस्तावेज़ अनुरोध सफलतापूर्वक जारी किया गया।';

  @override
  String get finProIssueRequestBtn => 'अनुरोध जारी करें';

  @override
  String get finProVerifyInvoiceHeader => 'विक्रेता चालान का सत्यापन करें';

  @override
  String get finProVendorGstin => 'विक्रेता GSTIN';

  @override
  String get finProVendorName => 'विक्रेता का नाम';

  @override
  String get finProInvoiceTotalInr => 'चालान की कुल राशि (INR)';

  @override
  String get finProGstRatePct => 'GST दर %';

  @override
  String get finProMatchGstr2b => 'GSTR-2B मिलान करें';

  @override
  String get finProSettleReconciliationBtn => 'मिलान स्थिति निपटाएं';

  @override
  String get finProInviteTeamTitle => 'नए टीम सदस्य को आमंत्रित करें';

  @override
  String get finProEmailMailIdUpper => 'ईमेल पता (मेल आईडी)';

  @override
  String get finProProposedRoleUpper => 'प्रस्तावित भूमिका / पदनाम';

  @override
  String get finProSendInvitationBtn => 'निमंत्रण भेजें';

  @override
  String get finProErrValidEmail => 'कृपया एक मान्य ईमेल पता दर्ज करें।';

  @override
  String finProInvitationSentTo(String email) {
    return '$email को निमंत्रण भेजा गया';
  }

  @override
  String get finProAssignTaskTitle => 'प्रैक्टिस ऑपरेशन कार्य सौंपें';

  @override
  String get finProOwnerEmailLabel =>
      'व्यवसाय स्वामी ईमेल (सिंक और सूचना के लिए) *';

  @override
  String get finProTaskDescTitleUpper => 'कार्य विवरण शीर्षक';

  @override
  String get finProTaskDescHint =>
      'रिटर्न ड्राफ्ट करें, निवेश कटौती सत्यापित करें...';

  @override
  String get finProDueDateUpper => 'नियत तिथि';

  @override
  String get finProRequireDocUpload => 'क्लाइंट से दस्तावेज़ अपलोड आवश्यक है';

  @override
  String get finProAssignTaskBtn => 'कार्य सौंपें';

  @override
  String finProTaskAssignedNamed(String title, String client) {
    return 'ऑपरेशन कार्य \"$title\" सफलतापूर्वक $client को सौंपा गया।';
  }

  @override
  String finProTaskAssignedGeneric(String client) {
    return 'ऑपरेशन कार्य सफलतापूर्वक $client को सौंपा गया।';
  }

  @override
  String get finProFintechChecklistTitle =>
      'FIN-PRO द्वारा सौंपी गई अनुपालन चेकलिस्ट';

  @override
  String get finProFintechChecklistDesc =>
      'ये आपके जुड़े हुए FIN-PRO द्वारा आपके खाते को सौंपे गए लाइव अनुपालन और ऑडिट कार्य हैं। रीयल टाइम में स्थिति सिंक करने के लिए इन्हें \'पूर्ण\' या \'प्रगति पर\' के रूप में चिह्नित करें।';

  @override
  String get finProTaskDetailsUpper => 'कार्य विवरण';

  @override
  String get finProFilingStatusActionUpper => 'फाइलिंग स्थिति / कार्रवाई';

  @override
  String get finProUploadedLabel => 'अपलोड किया गया';

  @override
  String get finProAccountantConnection => 'अकाउंटेंट\nकनेक्शन';

  @override
  String get finProConnectedBadge => 'जुड़ा हुआ';

  @override
  String finProAuthAccountantPartner(String date) {
    return 'अधिकृत अकाउंटेंट पार्टनर • $date से जुड़ा हुआ';
  }

  @override
  String get finProSecurityClearanceTitle =>
      'सुरक्षा मंजूरी और साझा विशेषाधिकार:';

  @override
  String get finProPrivGstTitle => 'GST और कर रिकॉर्ड जांचें';

  @override
  String get finProPrivGstSub =>
      'इनपुट क्रेडिट और फाइलिंग स्थिति मान्य करता है';

  @override
  String get finProPrivFraudTitle =>
      'चालान और धोखाधड़ी जोखिमों का विश्लेषण करें';

  @override
  String get finProPrivFraudSub =>
      'संदिग्ध भुगतान और विचलन स्कोर को चिह्नित करता है';

  @override
  String get finProPrivIntlTitle => 'अंतर्राष्ट्रीय खाते मैप करें';

  @override
  String get finProPrivIntlSub => 'IFRS / US GAAP लेआउट मैपिंग';

  @override
  String get finProPrivBankTitle => 'बैंक फीड लेनदेन का मिलान करें';

  @override
  String get finProPrivBankSub => 'इनबाउंड लेजर भुगतानों का मिलान करता है';

  @override
  String get finProPortalCredsTitle =>
      'सरकारी और अनुपालन पोर्टल क्रेडेंशियल (निजी साझाकरण)';

  @override
  String get finProPortalCredsDesc =>
      'आपके द्वारा इन्हें साझा करने का विकल्प चुनने के बाद ही आपके जुड़े हुए चार्टर्ड अकाउंटेंट / ऑडिटर इन क्रेडेंशियल्स तक पहुंच सकते हैं।';

  @override
  String get finProShowPassword => 'पासवर्ड दिखाएं';

  @override
  String get finProStatusLabel => 'स्थिति: ';

  @override
  String get finProSharedWithCa => 'CA के साथ साझा किया गया';

  @override
  String get finProNotShared => 'साझा नहीं किया गया';

  @override
  String finProSaveSharePortal(String portal) {
    return 'सहेजें और CA के साथ $portal साझा करें';
  }

  @override
  String get finProPortalsSupportedTitle => 'समर्थित अनुपालन और कर पोर्टल';

  @override
  String get finProPaymentHistoryTitle => 'पेशेवर सेवा भुगतान इतिहास';

  @override
  String get finProNoPaymentHistory =>
      'अभी तक कोई भुगतान इतिहास दर्ज नहीं किया गया है।';

  @override
  String get finProChatHint => 'अपने FIN-PRO पार्टनर को संदेश लिखें...';

  @override
  String get finProIcaiAuditTitle => 'ICAI क्रेडेंशियल ऑडिट और सत्यापन';

  @override
  String get finProIcaiAuditSubtitle =>
      'FIN-PRO सूट के लिए वैधानिक चार्टर्ड अकाउंटेंट पंजीकरण सत्यापन';

  @override
  String get finProIcaiCopStatusLabel => 'प्रैक्टिस प्रमाणपत्र (COP) स्थिति';

  @override
  String get finProIcaiDesigClassLabel => 'पदनाम / वर्गीकरण';

  @override
  String get finProIcaiJurisdictionLabel => 'क्षेत्रीय परिषद क्षेत्राधिकार';

  @override
  String get finProIcaiRegOfficeLabel => 'पंजीकृत कार्यालय का पता';

  @override
  String get finProIcaiRegOfficeHint =>
      'ICAI रिकॉर्ड के अनुसार फर्म या प्रैक्टिस का पंजीकृत पता दर्ज करें';

  @override
  String get finProIcaiSubmitInstitutional =>
      'संस्थागत सत्यापन के लिए जमा करें';

  @override
  String get finProCopActiveValid => 'सक्रिय (मान्य COP धारक)';

  @override
  String get finProCopInactiveTransfer => 'निष्क्रिय / स्थानांतरण के अधीन';

  @override
  String get finProTabHome => 'होम';

  @override
  String get finProTabClients => 'क्लाइंट्स';

  @override
  String get finProTabTasks => 'कार्य';

  @override
  String get finProTabTeams => 'टीम्स';

  @override
  String get finProTabTimeTracking => 'समय ट्रैकिंग';

  @override
  String get finProTabWorkpaper => 'वर्कपेपर';

  @override
  String get finProTabSmartVouching => 'स्मार्ट वाउचिंग और सैंपलर';

  @override
  String get finProTabFixedAsset => 'स्थायी संपत्ति और मूल्यह्रास';

  @override
  String get finProTabDirectBrs => 'डायरेक्ट बैंक BRS इंजन';

  @override
  String get finProTabRuleBook => 'नियम पुस्तिका';

  @override
  String get finProTabConsult => 'परामर्श';

  @override
  String get finProTabReports => 'रिपोर्ट्स';

  @override
  String get finProTabSeniorCa => 'सीनियर CA';

  @override
  String get finProTabTaxAuditor => 'कर लेखापरीक्षक';

  @override
  String get finProHeroTitle => 'ऑडिटर और एडवाइजरी कार्यक्षेत्र';

  @override
  String get finProHeroSubtitle =>
      'वैधानिक और कर ऑडिट मॉड्यूल, और ICAI डिजिटल वर्कपेपर';

  @override
  String get finProBadgeIcaiVerified => 'ICAI सत्यापित';

  @override
  String get finProBadgeActivePractice => 'सक्रिय प्रैक्टिस';

  @override
  String get finProComplianceScore => 'अनुपालन स्कोर';

  @override
  String get finProStatutoryTrackers => 'वैधानिक ट्रैकर्स';

  @override
  String get finProClientPortfolios => 'क्लाइंट पोर्टफोलियो';

  @override
  String get finProIcaiDetailsBtn => 'ICAI विवरण';

  @override
  String get finProVerifyIcaiBtn => 'ICAI सत्यापित करें';

  @override
  String get finProAddClientBtn => 'क्लाइंट जोड़ें';

  @override
  String get finProHeroBanner => 'FIN-PRO फर्म एडवाइजरी कार्यक्षेत्र';

  @override
  String get finProActiveAuditsLabel => 'सक्रिय अनुपालन ऑडिट';

  @override
  String get finProSigningPartner => 'हस्ताक्षरकर्ता पार्टनर / ऑडिटर';

  @override
  String get finProIcaiAccreditedBadge => 'ICAI मान्यता प्राप्त';

  @override
  String get finProVerificationRequiredBadge => 'सत्यापन आवश्यक';

  @override
  String get finProVerifyIcaiPrompt =>
      'स्वचालित UDIN जनरेशन और वैधानिक ई-फाइलिंग सक्षम करने के लिए ICAI सदस्यता और COP सत्यापित करें।';

  @override
  String get finProVerifyIcaiCredsBtn => 'ICAI क्रेडेंशियल सत्यापित करें';

  @override
  String get finProCredsVerifiedBtn => 'क्रेडेंशियल सत्यापित';

  @override
  String get finProStatTotalClients => 'कुल प्रैक्टिस क्लाइंट्स';

  @override
  String get finProStatActiveTaxpayers => 'सक्रिय करदाता पोर्टल';

  @override
  String get finProStatAwaitingUploads => 'क्लाइंट अपलोड की प्रतीक्षा';

  @override
  String get finProStatOutboundPending => 'आउटबाउंड अनुरोध लंबित';

  @override
  String get finProStatOpenTasks => 'खुले अनुपालन कार्य';

  @override
  String get finProStatChecklistItems => 'फाइलिंग चेकलिस्ट आइटम';

  @override
  String get finProStatTimesheetRecords => 'टाइमशीट रिकॉर्ड';

  @override
  String get finProStatLoggedBlocks => 'लॉग किए गए परामर्श ब्लॉक';

  @override
  String get finProQuickActionsTitle => 'त्वरित प्रैक्टिस कार्रवाइयां';

  @override
  String get finProQuickAddClient => 'नया प्रैक्टिस क्लाइंट जोड़ें';

  @override
  String get finProQuickRequestDoc => 'क्लाइंट दस्तावेज़ का अनुरोध करें';

  @override
  String get finProQuickCreateTask => 'ऑपरेशन कार्य बनाएं';

  @override
  String get finProActivateFinPro => 'FIN-PRO सक्रिय करें';

  @override
  String get finProSelectPlanPrompt =>
      'सक्रिय करने के लिए एक FIN-PRO सदस्यता योजना चुनें:';

  @override
  String get finProActivateBtn => 'सक्रिय करें';

  @override
  String get finProRunComplianceScan => 'अनुपालन स्कैन चलाएं';

  @override
  String get finProRunScanBtn => 'स्कैन चलाएं';

  @override
  String get finProNoClientsScan =>
      'अनुपालन स्कैन चलाने के लिए कोई जुड़ा हुआ क्लाइंट नहीं मिला।';

  @override
  String get finProNoIssuesDetected => 'कोई अनुपालन समस्या नहीं मिली।';

  @override
  String get finProCloseBtn => 'बंद करें';

  @override
  String get finProBackToTeams => 'टीम्स पर वापस जाएं';

  @override
  String get finProTeamInvitationsTitle => 'टीम निमंत्रण और अनुरोध';

  @override
  String get finProTeamInvitationsSub =>
      'शामिल होने के अनुरोध स्वीकृत करें या लंबित निमंत्रण ट्रैक करें।';

  @override
  String get finProNoPendingRequests => 'कोई लंबित अनुरोध नहीं';

  @override
  String get finProNoPendingRequestsSub =>
      'सभी टीम निमंत्रण और सदस्य अनुरोध पूरी तरह से संसाधित हो चुके हैं।';

  @override
  String get finProIncomingInvitations => 'आने वाले निमंत्रण';

  @override
  String get finProOutgoingInvitations => 'भेजे गए निमंत्रण';

  @override
  String get finProAcceptBtn => 'स्वीकार करें';

  @override
  String get finProDeclineBtn => 'अस्वीकार करें';

  @override
  String get finProRevokeBtn => 'निरस्त करें';

  @override
  String get finProInvitationAccepted => 'निमंत्रण स्वीकृत';

  @override
  String get finProInvitationDeclined => 'निमंत्रण अस्वीकृत';

  @override
  String get finProInvitationRevoked => 'निमंत्रण निरस्त';

  @override
  String get finProReportsTitle => 'फाइलिंग अनुपालन और मास्टर शीट्स';

  @override
  String get finProCompileMasterBtn => 'मास्टर ऑडिट शीट संकलित करें';

  @override
  String get finProNoClientsInDb =>
      'कार्यक्षेत्र डेटाबेस में कोई प्रैक्टिस क्लाइंट पंजीकृत नहीं है।';

  @override
  String get subHeaderTitle => 'सदस्यता और बिलिंग';

  @override
  String get subHeaderSubtitle =>
      'अपनी सदस्यता, सुविधाएं और बिलिंग इतिहास प्रबंधित करें।';

  @override
  String get subAnnualBillingCycle => 'वार्षिक बिलिंग चक्र';

  @override
  String get subMonthlyBillingCycle => 'मासिक बिलिंग चक्र';

  @override
  String get subActiveUpper => 'सक्रिय';

  @override
  String get subLoading => 'लोड हो रहा है...';

  @override
  String get subFreePlan => 'मुफ्त योजना';

  @override
  String get subConnectAccountPrompt =>
      'अपनी सक्रिय सदस्यता का विवरण देखने के लिए अपना खाता कनेक्ट करें।';

  @override
  String subIncludedViaBundle(String plan, String email) {
    return '$plan बंडल के माध्यम से शामिल ($email)।';
  }

  @override
  String subActiveForUser(String user, String tier) {
    return '$user ($tier) के लिए सक्रिय।';
  }

  @override
  String get subNextRenewalUpper => 'अगला नवीनीकरण';

  @override
  String get subSubscriptionUpper => 'सदस्यता';

  @override
  String get subActivePlanPrefix => 'सक्रिय योजना:  ';

  @override
  String get subPaymentNotConfirmedTitle => 'भुगतान की पुष्टि नहीं हुई';

  @override
  String get subOrderNotFoundDefault =>
      'Cliks इस ऑर्डर या इसके सत्यापन एंडपॉइंट को नहीं ढूंढ सका (HTTP 404)। दोबारा भुगतान करने से पहले अपना ऑर्डर संदर्भ संभाल कर रखें और सहायता से संपर्क करें।';

  @override
  String get subRecheckStatus => 'स्थिति पुनः जांचें';

  @override
  String subPlanActivated(String plan) {
    return 'योजना सक्रिय हो गई: $plan';
  }

  @override
  String subPaymentStatusPendingMsg(String orderId, String status) {
    return 'ऑर्डर $orderId के लिए भुगतान वर्तमान में \"$status\" है। नया शुल्क बनाए बिना फिर से सत्यापित करने के लिए स्थिति पुनः जांचें पर टैप करें।';
  }

  @override
  String subCouldNotConfirmOrder(String orderId, String statusSuffix) {
    return 'Cliks ऑर्डर $orderId$statusSuffix की पुष्टि नहीं कर सका। दोबारा भुगतान किए बिना सत्यापन पुनः प्रयास करने के लिए स्थिति पुनः जांचें पर टैप करें।';
  }

  @override
  String subIncompleteCashfreeSession(String orderId) {
    return 'सर्वर ने ऑर्डर $orderId के लिए अपूर्ण Cashfree सत्र लौटाया।';
  }

  @override
  String get subPaymentCancelled => 'भुगतान रद्द कर दिया गया।';

  @override
  String subCashfreeConnectFailed(String orderId) {
    return 'Cliks ऑर्डर $orderId के लिए Cashfree चेकआउट से कनेक्ट नहीं हो सका। दोबारा भुगतान करने से पहले अपना ऑर्डर संदर्भ संभाल कर रखें और सहायता से संपर्क करें।';
  }

  @override
  String subUpgradePlanTitle(String plan) {
    return 'योजना अपग्रेड करें — $plan';
  }

  @override
  String subMonthlyAmountChip(int amount) {
    return 'मासिक (₹$amount)';
  }

  @override
  String subAnnualAmountChip(int amount) {
    return 'वार्षिक (₹$amount)';
  }

  @override
  String get subCustomerNameLabel => 'ग्राहक का नाम';

  @override
  String get subCustomerEmailLabel => 'ग्राहक का ईमेल';

  @override
  String get subCustomerPhoneLabel => 'ग्राहक का फोन (10 अंक)';

  @override
  String subOrderCreated(String orderId) {
    return 'ऑर्डर बनाया गया: $orderId';
  }

  @override
  String subEnvironmentLabel(String env, String mode) {
    return 'वातावरण: $env ($mode)';
  }

  @override
  String get subOpenCashfreePayment => 'Cashfree भुगतान खोलें';

  @override
  String get subErrFieldsRequired => 'नाम, ईमेल और फोन आवश्यक हैं।';

  @override
  String subCreateOrderAmount(int amount) {
    return 'ऑर्डर बनाएं (₹$amount)';
  }

  @override
  String subPlanVerifiedMsg(String status, String tier) {
    return 'योजना सत्यापित ($status): $tier';
  }

  @override
  String get subVerifyActivatePlan => 'योजना सत्यापित करें और सक्रिय करें';

  @override
  String get subAllPlansComparison => 'सभी योजनाओं की तुलना';

  @override
  String get subAllPlansComparisonSub =>
      'पूर्ण 10-श्रेणी सुविधा तुलना को विस्तृत या संक्षिप्त करने के लिए क्लिक करें।';

  @override
  String get subAnnualToggle => 'वार्षिक';

  @override
  String get subSave20 => '20% बचाएं';

  @override
  String get subMonthlyToggle => 'मासिक';

  @override
  String get subPerMonthSlash => ' / माह';

  @override
  String get subPerYearSlash => ' / वर्ष';

  @override
  String get subFreeForever => 'हमेशा के लिए मुफ्त';

  @override
  String subBilledMonthly(String price) {
    return 'मासिक बिल ($price/माह)';
  }

  @override
  String get subProcessing => 'प्रोसेस हो रहा है...';

  @override
  String get subYourCurrentPlan => 'आपकी वर्तमान योजना';

  @override
  String get subYourActivePlan => 'आपकी सक्रिय योजना';

  @override
  String get subSwitchToFree => 'मुफ्त पर स्विच करें';

  @override
  String get subUpgradeYourPlan => 'अपनी योजना अपग्रेड करें';

  @override
  String get subUpgradePlanBtn => 'योजना अपग्रेड करें';

  @override
  String get subDowngradeToFreeMsg =>
      'मुफ्त में डाउनग्रेड करने के लिए सहायता से संपर्क करें या नवीनीकरण रद्द करें।';

  @override
  String get subWhatsIncludedUpper => 'क्या शामिल है';

  @override
  String get subBackToSubscription => 'सदस्यता पर वापस जाएं';

  @override
  String get subPlatformFeatures => 'प्लेटफ़ॉर्म सुविधाएं';

  @override
  String get subCompareQuotas => 'सटीक कोटा और मापदंडों की तुलना करें';

  @override
  String get subBillingHistoryTitle => 'बिलिंग और स्टेटमेंट इतिहास';

  @override
  String get subInvoiceIdUpper => 'चालान आईडी';

  @override
  String get subBillingDateUpper => 'बिलिंग तिथि';

  @override
  String get subTierDetailsUpper => 'टियर विवरण';

  @override
  String get subStatusUpper => 'स्थिति';

  @override
  String get subAmountPaidUpper => 'भुगतान की गई राशि';

  @override
  String get subStatusPaid => 'भुगतान किया गया';

  @override
  String subSaveAmount(String amount) {
    return '₹$amount बचाएं';
  }

  @override
  String subEquivalentPerMonth(int amount) {
    return '(प्रति माह ₹$amount के बराबर)';
  }

  @override
  String get subPlanFree => 'मुफ्त';

  @override
  String get subPlanStandard => 'स्टैंडर्ड';

  @override
  String get subPlanGrowth => 'ग्रोथ';

  @override
  String get subPlanElite => 'एलीट';

  @override
  String get subPlanFreeWho =>
      'रोजमर्रा के खरीदारों और सामान्य खर्च ट्रैक करने वालों के लिए।';

  @override
  String get subPlanStandardWho =>
      'सक्रिय बजट बनाने वालों, परिवारों और नियमित बिल बांटने वालों के लिए।';

  @override
  String get subPlanGrowthWho =>
      'बढ़ते निवेशकों, पावर बजटर्स और सक्रिय डील खोजने वालों के लिए।';

  @override
  String get subPlanEliteWho =>
      'धन योजनाकारों, सक्रिय निवेशकों और SME डील प्रतिभागियों के लिए।';

  @override
  String get subAnnualBillStandard =>
      'वार्षिक ₹1,188 बिल। प्रति वर्ष ₹600 बचाएं।';

  @override
  String get subAnnualBillGrowth =>
      'वार्षिक ₹2,388 बिल। प्रति वर्ष ₹3,600 बचाएं।';

  @override
  String get subAnnualBillElite =>
      'वार्षिक ₹3,588 बिल। प्रति वर्ष ₹4,800 बचाएं।';

  @override
  String get subHeroWatchYour => 'देखें अपनी ';

  @override
  String get subHeroMoneyWorld => 'आर्थिक दुनिया';

  @override
  String get subHeroGrow => ' बढ़ते हुए';

  @override
  String subShowCalcsLabel(String tier) {
    return '$tier कैलकुलेटर दिखाएं';
  }

  @override
  String subHideCalcsLabel(String tier) {
    return '$tier कैलकुलेटर छिपाएं';
  }

  @override
  String get subCompareSubtitle =>
      'Free, Standard, Growth और Elite में 10 श्रेणियों और 60 सुविधाओं की तुलना करें।';

  @override
  String subBilledAnnuallyAt(String price) {
    return 'वार्षिक बिल $price / वर्ष';
  }

  @override
  String get subCellAvailable => 'उपलब्ध';

  @override
  String get subCellLocked => 'लॉक';

  @override
  String get subCellBasic => 'बेसिक';

  @override
  String get subCellAdvanced => 'उन्नत';

  @override
  String get subCellFullAccess => 'पूर्ण पहुंच';

  @override
  String get subCellNotListed => 'सूचीबद्ध नहीं';

  @override
  String get subCatDashboardTracking => 'डैशबोर्ड और ट्रैकिंग';

  @override
  String get subCatInvestments => 'निवेश';

  @override
  String get subCatLoansDebt => 'ऋण और कर्ज';

  @override
  String get subCatBillsRenewals => 'बिल और नवीनीकरण';

  @override
  String get subCatReports => 'रिपोर्ट्स';

  @override
  String get subCatBanking => 'बैंकिंग';

  @override
  String get subCatGroupsSplits => 'समूह और विभाजन';

  @override
  String get subCatPlannerWallets => 'प्लानर और वॉलेट';

  @override
  String get subCatStoreRewards => 'स्टोर लिंक और पुरस्कार';

  @override
  String get subCatAnalyticsExtras => 'विश्लेषण और अतिरिक्त';

  @override
  String get subCatSecuritySupport => 'सुरक्षा और सहायता';

  @override
  String get subFeatDashFree => 'डैशबोर्ड, बजट प्लानर, बेसिक आय/व्यय ट्रैकिंग';

  @override
  String get subFeatDashStandard =>
      'डैशबोर्ड, बजट प्लानर, पूर्ण आय/व्यय प्रबंधन';

  @override
  String get subFeatDashGrowth =>
      'वित्तीय डैशबोर्ड, बजट प्लानर, आय, व्यय, सेग्रिगेशन लक्ष्य';

  @override
  String get subFeatDashElite =>
      'संपूर्ण वित्तीय डैशबोर्ड, बजट प्लानर, पूर्ण आय और व्यय प्रबंधन';

  @override
  String get subFeatInvFree => 'निवेश पोर्टफोलियो (रीबैलेंसिंग को छोड़कर)';

  @override
  String get subFeatInvStandard => '5 निवेश तुलनाएं';

  @override
  String get subFeatInvGrowth => '10 निवेश तुलनाएं';

  @override
  String get subFeatInvElite => 'असीमित निवेश तुलनाएं और सेग्रिगेशन लक्ष्य';

  @override
  String get subFeatLoanFree => 'बेसिक ऋण मानचित्र';

  @override
  String get subFeatLoanStandard => 'ऋण स्नोबॉल विश्लेषण';

  @override
  String get subFeatLoanGrowth => 'उन्नत ऋण मानचित्र, स्नोबॉल और एवलांच';

  @override
  String get subFeatLoanElite => 'पूर्ण ऋण प्रबंधन और ऋण भुगतान योजनाकार';

  @override
  String get subFeatBillsFree => 'मैनुअल बिल और नवीनीकरण';

  @override
  String get subFeatBillsStandard =>
      'मैनुअल बिल, नवीनीकरण, पॉइंट इतिहास, वारंटी वॉल्ट';

  @override
  String get subFeatBillsGrowth =>
      'स्वचालित बिल, नवीनीकरण, वारंटी वॉल्ट, SpendWise (3 उत्पादों तक)';

  @override
  String get subFeatBillsElite =>
      'स्वचालित बिल, नवीनीकरण, वारंटी वॉल्ट, पूर्ण SpendWise';

  @override
  String get subFeatRepFree => 'मासिक वित्तीय रिपोर्ट';

  @override
  String get subFeatRepStandard => 'कस्टम रिपोर्ट, डेटा निर्यात';

  @override
  String get subFeatRepGrowth =>
      'उन्नत रिपोर्ट, CA टैक्स पैक, पॉइंट इतिहास निर्यात';

  @override
  String get subFeatRepElite => 'उन्नत रिपोर्ट, CA टैक्स पैक, डेटा निर्यात';

  @override
  String get subFeatBankFree => 'असीमित लेनदेन';

  @override
  String get subFeatBankStandard => '2 बैंक खाते';

  @override
  String get subFeatBankGrowth => 'मैनुअल मिलान, 5 बैंक खाते, कम-बैलेंस अलर्ट';

  @override
  String get subFeatBankElite => 'ऑटो-मिलान, बल्क वाउचर ऑडिट, 10 बैंक खाते';

  @override
  String get subFeatGroupFree => '2 वित्तीय समूह, 15 बिल विभाजन';

  @override
  String get subFeatGroupStandard => '15 वित्तीय समूह, असीमित बिल विभाजन';

  @override
  String get subFeatGroupGrowth =>
      'कनेक्टेड पीपल नेटवर्क, असीमित समूह और बिल विभाजन';

  @override
  String get subFeatGroupElite =>
      'पूर्ण पीपल नेटवर्क, असीमित समूह, दस्तावेज़ अपलोड और रिमाइंडर के साथ स्प्लिट और कलेक्ट';

  @override
  String get subFeatPlanFree => 'वित्तीय प्लानर, 5 सेग्रिगेशन वॉलेट';

  @override
  String get subFeatPlanStandard => 'वित्तीय प्लानर, 15 सेग्रिगेशन वॉलेट';

  @override
  String get subFeatPlanGrowth => 'वित्तीय प्लानर, असीमित सेग्रिगेशन वॉलेट';

  @override
  String get subFeatFinProStandard =>
      'FIN-PRO पूर्वावलोकन, वित्तीय उपकरण, ऑडिटर निमंत्रण';

  @override
  String get subFeatFinProGrowth =>
      'पूर्ण FIN-PRO, वित्तीय उपकरण, ऑडिटर निमंत्रण';

  @override
  String get subFeatFinProElite =>
      'पूर्ण FIN-PRO, वित्तीय उपकरण, दस्तावेज़ डाउनलोड, ऑडिटर निमंत्रण';

  @override
  String get subFeatStoreFree => '5 स्टोर लिंक, मानक रेफरल पुरस्कार';

  @override
  String get subFeatStoreStandard => '10 स्टोर लिंक, 1.5× रेफरल पुरस्कार';

  @override
  String get subFeatStoreGrowth =>
      '20 स्टोर लिंक, डील क्रेडिट के साथ 2× रेफरल पुरस्कार';

  @override
  String get subFeatStoreElite =>
      'असीमित स्टोर लिंक, डील क्रेडिट के साथ 3× रेफरल पुरस्कार';

  @override
  String get subFeatAnaFree => 'बेसिक विश्लेषण, पॉइंट इतिहास, कैलेंडर, नोट्स';

  @override
  String get subFeatAnaStandard =>
      'मानक विश्लेषण, कैलेंडर, नोट्स, विज्ञापन-मुक्त';

  @override
  String get subFeatAnaGrowth =>
      'उन्नत विश्लेषण, कैलेंडर, नोट्स, विज्ञापन-मुक्त';

  @override
  String get subFeatAnaElite =>
      'सभी विश्लेषण कार्ड, पॉइंट इतिहास, कैलेंडर, नोट्स, विज्ञापन-मुक्त';

  @override
  String get subFeatSecFree => 'SSL/TLS, बेसिक सहायता';

  @override
  String get subFeatSecStandard => 'SSL/TLS, प्राथमिकता सहायता';

  @override
  String get subFeatSecGrowthElite => 'SSL/TLS, समर्पित सहायता';

  @override
  String get plannerSubtitle =>
      'आगामी ट्रांसफर और कलेक्शन को आसानी से शेड्यूल और प्रबंधित करें।';

  @override
  String get plannerTabPaymentPlanner => 'भुगतान प्लानर';

  @override
  String get plannerTabMyPlans => 'मेरी योजनाएं';

  @override
  String get plannerSchedulePayment => 'भुगतान शेड्यूल करें';

  @override
  String get plannerEditScheduledPayment =>
      'शेड्यूल किया गया भुगतान संपादित करें';

  @override
  String get plannerScheduleNewPayment => 'नया भुगतान शेड्यूल करें';

  @override
  String get plannerSelectAccountFirst => 'पहले एक खाता चुनें।';

  @override
  String get plannerPaymentScheduledSuccess =>
      'भुगतान सफलतापूर्वक शेड्यूल हो गया।';

  @override
  String get plannerPaymentUpdatedSuccess =>
      'शेड्यूल किया गया भुगतान अपडेट हो गया।';

  @override
  String get plannerActionFailed =>
      'कार्रवाई विफल रही। कृपया पुनः प्रयास करें।';

  @override
  String get plannerFailedToLoad => 'शेड्यूल किए गए भुगतान लोड करने में विफल।';

  @override
  String get plannerTotalScheduledUpper => 'कुल शेड्यूल';

  @override
  String get plannerTotalSendedUpper => 'कुल भेजा गया';

  @override
  String get plannerTotalReceivedUpper => 'कुल प्राप्त';

  @override
  String get plannerPendingTaskUpper => 'लंबित कार्य';

  @override
  String get plannerTotalScheduled => 'कुल शेड्यूल';

  @override
  String get plannerTotalSended => 'कुल भेजा गया';

  @override
  String get plannerTotalReceived => 'कुल प्राप्त';

  @override
  String get plannerPendingTask => 'लंबित कार्य';

  @override
  String plannerNPlans(int count) {
    return '$count योजनाएं';
  }

  @override
  String plannerNActive(int count) {
    return '$count सक्रिय';
  }

  @override
  String get plannerBannerUpper => 'आवर्ती भुगतान प्लानर';

  @override
  String get plannerAutoScheduleUpper => 'ऑटो-शेड्यूल';

  @override
  String get plannerFilterAll => 'सभी';

  @override
  String get plannerFilterSend => 'भेजें';

  @override
  String get plannerFilterReceived => 'प्राप्त';

  @override
  String get plannerSearchSchedules => 'शेड्यूल खोजें...';

  @override
  String get plannerMarkPending => 'लंबित चिह्नित करें';

  @override
  String get plannerMarkCompleted => 'पूर्ण चिह्नित करें';

  @override
  String get plannerStatusUpdated => 'स्थिति अपडेट की गई।';

  @override
  String get plannerPaymentDeleted => 'शेड्यूल किया गया भुगतान हटाया गया।';

  @override
  String get plannerNoScheduledPayments =>
      'कोई शेड्यूल किया गया भुगतान नहीं मिला।';

  @override
  String get plannerSelectAccountTitle => 'एक खाता चुनें';

  @override
  String get plannerSelectAccountBody =>
      'शेड्यूल किए गए भुगतान लोड और प्रबंधित करने के लिए शीर्ष बार में एक सक्रिय खाता चुनें।';

  @override
  String get plannerAccountChangedErr =>
      'सक्रिय खाता बदल गया है। जारी रखने के लिए यह फ़ॉर्म फिर से खोलें।';

  @override
  String get plannerFailedToSchedule =>
      'भुगतान शेड्यूल करने में विफल। कृपया पुनः प्रयास करें।';

  @override
  String get plannerIAmSending => 'मैं भेज रहा हूँ';

  @override
  String get plannerIAmReceiving => 'मैं प्राप्त कर रहा हूँ';

  @override
  String get plannerReferenceNameUpper => 'संदर्भ नाम';

  @override
  String get plannerReferenceNameHint => 'जैसे मासिक किराया, क्लाइंट भुगतान';

  @override
  String get plannerAmountInrUpper => 'राशि (₹)';

  @override
  String get plannerScheduledDateUpper => 'शेड्यूल तिथि';

  @override
  String get plannerAddGoalTitle => 'वित्तीय लक्ष्य जोड़ें';

  @override
  String get plannerGoalTitleLabel => 'लक्ष्य शीर्षक';

  @override
  String get plannerSaveGoalBtn => 'लक्ष्य सहेजें';

  @override
  String get myPlansSubtitle =>
      'एक ही स्थान पर अपनी वित्तीय योजनाएं बनाएं, प्रबंधित करें और ट्रैक करें।';

  @override
  String get myPlansLocalNotice =>
      'योजनाएं वर्तमान में इस डिवाइस पर संग्रहीत हैं।';

  @override
  String get myPlansAddPlan => 'योजना जोड़ें';

  @override
  String get myPlansEditPlan => 'योजना संपादित करें';

  @override
  String get myPlansDeletePlan => 'योजना हटाएं';

  @override
  String get myPlansEnterPlanName => 'कृपया एक योजना का नाम दर्ज करें।';

  @override
  String get myPlansTotalPlansUpper => 'कुल योजनाएं';

  @override
  String get myPlansTotalBudgetUpper => 'कुल नियोजित बजट';

  @override
  String get myPlansTotalSavedUpper => 'कुल बचत';

  @override
  String get myPlansTotalPaidUpper => 'कुल भुगतान राशि';

  @override
  String get myPlansCompletedUpper => 'पूर्ण योजनाएं';

  @override
  String get myPlansRemainingUpper => 'शेष आवश्यक धनराशि';

  @override
  String get myPlansEmptyInitial =>
      'अभी तक कोई योजना नहीं है। शुरू करने के लिए योजना जोड़ें चुनें।';

  @override
  String get myPlansEmptyFiltered =>
      'आपकी वर्तमान खोज या फ़िल्टर से कोई योजना मेल नहीं खाती।';

  @override
  String get myPlansSearchHint => 'योजनाएं खोजें';

  @override
  String get myPlansAllCategories => 'सभी श्रेणियां';

  @override
  String get myPlansAllStatuses => 'सभी स्थितियां';

  @override
  String get myPlansCatEducation => 'शिक्षा';

  @override
  String get myPlansCatWedding => 'विवाह';

  @override
  String get myPlansCatTravel => 'यात्रा';

  @override
  String get myPlansCatHealthcare => 'स्वास्थ्य सेवा';

  @override
  String get myPlansCatHome => 'घर';

  @override
  String get myPlansStatusUpcoming => 'आगामी';

  @override
  String get myPlansStatusInProgress => 'प्रगति पर';

  @override
  String get myPlansStatusCompleted => 'पूर्ण';

  @override
  String get myPlansPlannedBudget => 'नियोजित बजट';

  @override
  String get myPlansSaved => 'बचत';

  @override
  String get myPlansRemaining => 'शेष';

  @override
  String myPlansPctReady(String pct) {
    return '$pct% तैयार';
  }

  @override
  String get myPlansReset => 'रीसेट';

  @override
  String get myPlansSavePlan => 'योजना सहेजें';

  @override
  String get myPlansPlanDetails => 'योजना विवरण';

  @override
  String get myPlansPlanName => 'योजना का नाम';

  @override
  String get myPlansNameYourPlan => 'अपनी योजना को नाम दें';

  @override
  String get myPlansCategory => 'श्रेणी';

  @override
  String get myPlansTargetDate => 'लक्ष्य तिथि';

  @override
  String get myPlansOptionalTargetDate => 'वैकल्पिक लक्ष्य तिथि';

  @override
  String get myPlansStatus => 'स्थिति';

  @override
  String get myPlansNotesOptional => 'नोट्स (वैकल्पिक)';

  @override
  String get myPlansNotesHint => 'अपनी योजना के बारे में विवरण जोड़ें';

  @override
  String get myPlansPaymentsFunding => 'भुगतान और वित्तपोषण';

  @override
  String get myPlansCalcSummary => 'गणना सारांश';

  @override
  String get myPlansFinancialBreakdown => 'वित्तीय विवरण';

  @override
  String get myPlansEnterValidExpenses =>
      'अपना वित्तपोषण विवरण देखने के लिए मान्य खर्च दर्ज करें।';

  @override
  String get subTrialWorkspaceRunning =>
      'आपका कार्यक्षेत्र Books ट्रायल प्लान पर चल रहा है।';

  @override
  String subTrialDaysRemaining(int days) {
    return '$days दिन शेष';
  }

  @override
  String get topNavOpenMenu => 'मेनू खोलें';

  @override
  String get topNavGlobalSearch => 'ग्लोबल खोज';

  @override
  String get topNavGlobalSearchHint => 'ग्लोबल खोज — पेज, टूल्स, फ़ीचर्स';

  @override
  String get topNavSearchPagesHint => 'पेज, फ़ीचर्स और टूल्स खोजें...';

  @override
  String topNavFeaturesFound(int count) {
    return '$count फ़ीचर्स मिले';
  }

  @override
  String get topNavSearchNavHint =>
      '↑↓ नेविगेट  •  Enter चुनें  •  Esc बंद करें';

  @override
  String get topNavSearchNoMatch =>
      'कोई मेल खाने वाला पेज नहीं मिला। किसी मेनू नाम से खोजें।';

  @override
  String get topNavQuickToolbar => 'त्वरित टूलबार';

  @override
  String get topNavPosSettings => 'POS सेटिंग्स';

  @override
  String get topNavPosMenu => 'POS मेनू';

  @override
  String get topNavSelectPosWarehouse => 'POS गोदाम चुनें';

  @override
  String get topNavHoldCarts => 'होल्ड कार्ट्स';

  @override
  String get topNavSalesHistory => 'बिक्री इतिहास';

  @override
  String get topNavQuickAddProduct => 'उत्पाद तुरंत जोड़ें';

  @override
  String get topNavFinProAuditHub => 'FIN-PRO ऑडिट हब';

  @override
  String get topNavAccountSettings => 'खाता सेटिंग्स';

  @override
  String get topNavOpenToolbar => 'टूलबार खोलें';

  @override
  String get topNavCloseToolbar => 'टूलबार बंद करें';

  @override
  String get topNavUserFallback => 'उपयोगकर्ता';

  @override
  String get topNavPldShort => 'PLD';

  @override
  String topNavPointsLabel(String points) {
    return '$points अंक';
  }

  @override
  String topNavUnreadCount(int count) {
    return '$count अपठित';
  }

  @override
  String get topNavMarkAllRead => 'सभी को पढ़ा हुआ चिह्नित करें';

  @override
  String get topNavMarkAsRead => 'पढ़ा हुआ चिह्नित करें';

  @override
  String get topNavRead => 'पढ़ा गया';

  @override
  String get topNavNoNotifications => 'अभी तक कोई सूचना नहीं है।';

  @override
  String get topNavNotificationFallback => 'सूचना';

  @override
  String get topNavLedger => 'खाता बही';

  @override
  String get topNavCatSystem => 'सिस्टम';

  @override
  String get topNavCatAudit => 'ऑडिट';

  @override
  String get topNavKindPage => 'पेज';

  @override
  String get topNavKindModule => 'मॉड्यूल';

  @override
  String get topNavSearchTitleAccounting => 'लेखा और खाता बही';

  @override
  String get topNavSearchDescAccounting =>
      'डबल-एंट्री जनरल लेजर, डे-बुक और चार्ट ऑफ अकाउंट्स';

  @override
  String get topNavSearchTitleProfileKyc => 'उपयोगकर्ता प्रोफ़ाइल और KYC';

  @override
  String get topNavSearchDescProfileKyc =>
      'प्रोफ़ाइल विवरण, व्यवसाय का नाम, अवतार और ईमेल';

  @override
  String get topNavSearchTitleBooksWs => 'बुक्स वर्कस्पेस';

  @override
  String get topNavSearchDescBooksWs => 'एंटरप्राइज ERP, चालान और खाते';

  @override
  String get topNavSearchDescFinPro =>
      'चार्टर्ड अकाउंटेंट पोर्टल, धारा 43B(h) MSME और फ़ॉर्म 3CD';

  @override
  String get topNavSearchDescPlanner =>
      'निर्धारित और आगामी भुगतानों की योजना बनाएं';

  @override
  String get topNavSearchTitleEduPlanner => 'शिक्षा शुल्क और सेमेस्टर प्लानर';

  @override
  String get topNavSearchDescEduPlanner =>
      'शिक्षा खर्च और सेमेस्टर भुगतानों की योजना बनाएं';

  @override
  String get topNavSearchDescDashboard => 'आपके खातों और शेष राशि का अवलोकन';

  @override
  String get topNavSearchDescFalc => 'बचत, ऋण और करों के लिए वित्तीय कैलकुलेटर';

  @override
  String get topNavSearchDescIncome => 'आय और प्राप्त भुगतान';

  @override
  String get topNavSearchDescExpenses =>
      'अपने व्यावसायिक खर्चों को रिकॉर्ड और समीक्षा करें';

  @override
  String get topNavSearchDescPurchases => 'खरीद चालान और विवरण';

  @override
  String get topNavSearchTitleReports => 'रिपोर्ट और विश्लेषण';

  @override
  String get topNavSearchDescReports => 'व्यावसायिक रिपोर्ट और वित्तीय जानकारी';

  @override
  String get topNavSearchTitlePaymentsWs => 'पेमेंट्स वर्कस्पेस';

  @override
  String get topNavSearchDescPaymentsWs => 'लेनदेन, योजना और वित्तीय उपकरण';

  @override
  String get topNavSearchDescTransactions =>
      'भुगतान लेनदेन की समीक्षा और प्रबंधन करें';

  @override
  String get topNavSearchDescSegregation =>
      'भुगतानों को वर्गीकृत और व्यवस्थित करें';

  @override
  String get topNavSearchDescSplitCollect =>
      'साझा खर्च बांटें और भुगतान प्राप्त करें';

  @override
  String get topNavSearchTitleFinTools => 'वित्तीय उपकरण';

  @override
  String get topNavSearchDescFinTools =>
      'सिमुलेटर, वित्तीय योजनाएं और निवेश उपकरण';

  @override
  String get topNavSearchDescPeople => 'लोग, संपर्क और संबंधित रिकॉर्ड';

  @override
  String get topNavSearchDescTradingDocs => 'वित्तीय शिक्षा और ट्रेडिंग संसाधन';

  @override
  String get topNavSearchTitlePld => 'पार्टनर लॉन्च डेस्क';

  @override
  String get topNavSearchDescPld => 'पार्टनर लॉन्च डेस्क — जल्द आ रहा है';

  @override
  String get topNavSearchDescReferEarn => 'संपर्कों को आमंत्रित और रेफ़र करें';

  @override
  String get topNavSearchDescSettings =>
      'अपनी एप्लिकेशन प्राथमिकताएं कॉन्फ़िगर करें';

  @override
  String get topNavSearchDescHelp => 'सहायता और मार्गदर्शन';

  @override
  String get acctMenuPrimaryToast => 'खाता प्राथमिक के रूप में सेट है।';

  @override
  String get acctMenuMakePrimary => 'प्राथमिक बनाएं';

  @override
  String get acctMenuManageAccount => 'अपना खाता प्रबंधित करें';

  @override
  String get acctMenuManageBranches => 'शाखाएं प्रबंधित करें';

  @override
  String get acctMenuManageSubIds => 'SubIDs प्रबंधित करें';

  @override
  String get acctMenuAddAnother => 'एक और खाता जोड़ें';

  @override
  String get acctMenuSignOutAll => 'सभी खातों से साइन आउट करें';

  @override
  String get acctMenuSignOut => 'साइन आउट';

  @override
  String get dashSubtitle =>
      'अपने व्यक्तिगत वित्त और संचालन जानकारी को मॉनिटर करें।';

  @override
  String get dashAllTime => 'सभी समय';

  @override
  String get dashCalendar => 'कैलेंडर';

  @override
  String get dashCustomiseDashboard => 'डैशबोर्ड कस्टमाइज़ करें';

  @override
  String get dashCustomize => 'कस्टमाइज़';

  @override
  String get dashFromLabel => 'से:';

  @override
  String get dashToLabel => 'तक:';

  @override
  String get dashIncomeRecorded => 'दर्ज आय';

  @override
  String get dashRecordedSpend => 'दर्ज खर्च';

  @override
  String get dashSafeToSpend => 'खर्च के लिए सुरक्षित';

  @override
  String get dashDeficitBalance => 'घाटा शेष';

  @override
  String get dashActiveInvestmentsUpper => 'सक्रिय\nनिवेश';

  @override
  String get dashPortfolioValue => 'पोर्टफोलियो मूल्य';

  @override
  String get dashActivePeopleUpper => 'सक्रिय लोग';

  @override
  String dashContactsCount(int count) {
    return '$count संपर्क';
  }

  @override
  String get dashSavedContacts => 'सहेजे गए संपर्क';

  @override
  String get dashActiveSegregationsUpper => 'सक्रिय\nपृथक्करण';

  @override
  String dashRecordsCount(int count) {
    return '$count रिकॉर्ड';
  }

  @override
  String get dashActiveGoals => 'सक्रिय लक्ष्य';

  @override
  String get dashQuickActionCenter => 'त्वरित कार्य केंद्र';

  @override
  String get dashManage => 'प्रबंधित करें';

  @override
  String get dashManageShortcuts => 'शॉर्टकट प्रबंधित करें';

  @override
  String get dashFinancialInsights => 'वित्तीय जानकारी';

  @override
  String get dashAddCards => 'कार्ड जोड़ें';

  @override
  String dashIncomeVsExpenseActivity(int year) {
    return '$year के लिए मासिक आय और व्यय गतिविधि।';
  }

  @override
  String dashNoMatchingTransactionsYear(int year) {
    return '$year के लिए कोई मेल खाने वाला लेनदेन नहीं है।';
  }

  @override
  String dashIncShort(String amount) {
    return 'आय: $amount';
  }

  @override
  String dashExpShort(String amount) {
    return 'व्यय: $amount';
  }

  @override
  String get dashActiveWalletsUpper => 'सक्रिय वॉलेट';

  @override
  String dashEstablishedCount(int count) {
    return '$count स्थापित';
  }

  @override
  String get dashTargetSavedUpper => 'लक्ष्य बचत';

  @override
  String get dashSummaryKpiCards => 'सारांश KPI कार्ड';

  @override
  String get dashIncomeVsExpenseChart => 'आय बनाम व्यय चार्ट';

  @override
  String get dashFundSegregationCard => 'निधि पृथक्करण कार्ड';

  @override
  String get dashConfigureQuickActions => 'त्वरित कार्य कॉन्फ़िगर करें';

  @override
  String get dashConfigureQuickActionsSub =>
      'अपने सबसे अधिक उपयोग किए जाने वाले वर्कफ़्लो को सीधे डैशबोर्ड पर पिन करें।';

  @override
  String get dashSaveConfiguration => 'कॉन्फ़िगरेशन सहेजें';

  @override
  String dashShortcutsActiveCount(int active, int total) {
    return '$total में से $active शॉर्टकट सक्रिय';
  }

  @override
  String dashActiveCountShort(int active, int total) {
    return '$total में से $active सक्रिय';
  }

  @override
  String get dashSelectAll => 'सभी चुनें';

  @override
  String get dashDeselectAll => 'सभी अचयनित करें';

  @override
  String get dashScNewInvoice => 'नया चालान';

  @override
  String get dashScSalesOrders => 'बिक्री ऑर्डर';

  @override
  String get dashScAddProduct => 'उत्पाद जोड़ें';

  @override
  String get dashScPosBilling => 'POS बिलिंग';

  @override
  String get dashScAttendance => 'उपस्थिति';

  @override
  String get dashScSuppliers => 'आपूर्तिकर्ता';

  @override
  String get dashScAddCustomer => 'ग्राहक जोड़ें';

  @override
  String get dashScNewPurchasePo => 'नया खरीद PO';

  @override
  String get dashScStaffClaim => 'स्टाफ दावा';

  @override
  String get dashScOnboardStaff => 'स्टाफ जोड़ें';

  @override
  String get dashScGstRecords => 'GST रिकॉर्ड';

  @override
  String get dashScMarketingHub => 'मार्केटिंग हब';

  @override
  String get dashScPurchaseBills => 'खरीद बिल';

  @override
  String get dashScNewPurchaseBill => 'नया खरीद बिल';

  @override
  String get dashScPurchaseReturns => 'खरीद वापसी';

  @override
  String get dashScNewPurchaseReturn => 'नई खरीद वापसी';

  @override
  String get dashScSalesReturns => 'बिक्री वापसी';

  @override
  String get dashScStockManagement => 'स्टॉक प्रबंधन';

  @override
  String get dashScGodownWarehouse => 'गोदाम/वेयरहाउस';

  @override
  String get dashScBarcodeGenerator => 'बारकोड जनरेटर';

  @override
  String get dashScPaymentsLedger => 'भुगतान खाता बही';

  @override
  String get dashScCompanyWallet => 'कंपनी वॉलेट';

  @override
  String get dashScLoyaltyRewards => 'लॉयल्टी पुरस्कार';

  @override
  String get dashScStaffPayroll => 'स्टाफ पेरोल';

  @override
  String get dashScDoubleEntry => 'डबल एंट्री अकाउंटिंग';

  @override
  String get dashScDeliveryChallan => 'डिलीवरी चालान';

  @override
  String get dashScThemeCustomization => 'थीम कस्टमाइज़ेशन';

  @override
  String get dashCardFinancialOverviewDesc =>
      'आपके बजट के मुकाबले शेष राशि, नकदी प्रवाह और खर्च के लिए गेज मीटर।';

  @override
  String get dashCardBalanceTrend => 'बैलेंस ट्रेंड';

  @override
  String get dashCardBalanceTrendDesc =>
      'पिछली अवधि की तुलना के साथ समय के साथ खाता शेष प्रवृत्ति।';

  @override
  String get dashCardExpensesStructure => 'व्यय संरचना';

  @override
  String get dashCardExpensesStructureDesc =>
      'श्रेणियों और प्रतिशत में कुल खर्च का डोनट विवरण।';

  @override
  String get dashCardCashFlowTrend => 'नकदी प्रवाह ट्रेंड';

  @override
  String get dashCardCashFlowTrendDesc =>
      'आय, व्यय और शुद्ध नकदी प्रवाह की तुलना करने वाला चार्ट।';

  @override
  String get dashCardExpCatTrend => 'व्यय श्रेणी ट्रेंड';

  @override
  String get dashCardExpCatTrendDesc =>
      'व्यय श्रेणियों में तिथि-वार खर्च दिखाने वाला चार्ट।';

  @override
  String get dashCardNatureOfSpending => 'खर्च की प्रकृति';

  @override
  String get dashCardNatureOfSpendingDesc =>
      'अत्यावश्यक, आवश्यकता और इच्छा के अनुसार खर्चों का विश्लेषण करें।';

  @override
  String get dashCardLastRecords => 'हालिया रिकॉर्ड';

  @override
  String get dashCardLastRecordsDesc =>
      'तिथि और समय के अनुसार क्रमबद्ध नवीनतम आय और व्यय प्रविष्टियां।';

  @override
  String get dashCardDailyAllowance => 'दैनिक खर्च भत्ता';

  @override
  String get dashCardDailyAllowanceDesc =>
      'शेष मासिक बजट और दिनों के आधार पर दैनिक बजट भत्ता।';

  @override
  String get dashCardNoSpendStreak => 'नो-स्पेंड स्ट्रीक';

  @override
  String get dashCardNoSpendStreakDesc =>
      'बिना दर्ज खर्च वाले लगातार दिनों और साप्ताहिक प्रगति को ट्रैक करें।';

  @override
  String get dashCardUpcomingCommitments => 'आगामी वित्तीय प्रतिबद्धताएं';

  @override
  String get dashCardUpcomingCommitmentsDesc =>
      'लंबित बिल, निर्धारित भुगतान, नवीनीकरण और ऋण/EMI देय।';

  @override
  String get dashCardSpendingCalendar => 'खर्च कैलेंडर';

  @override
  String get dashCardSpendingCalendarDesc =>
      'दैनिक खर्च की तीव्रता और विवरण दिखाने वाला मासिक कैलेंडर हीटमैप।';

  @override
  String get dashCardSavingsRateDesc =>
      'चयनित रिपोर्टिंग अवधि के दौरान बचाई गई आय का प्रतिशत।';

  @override
  String get dashAddAnalyticsCardsTitle => 'वित्तीय विश्लेषण कार्ड जोड़ें';

  @override
  String get dashAddAnalyticsCardsSub =>
      'अपने डैशबोर्ड में जोड़ने के लिए विजेट चुनें। नीचे नमूना डेटा दिखाया गया है।';

  @override
  String get dashAlreadyAdded => 'पहले से जोड़ा गया';

  @override
  String get dashSamplePreview => 'नमूना पूर्वावलोकन';

  @override
  String dashCardsSelectedCount(int count) {
    return '$count कार्ड चयनित';
  }

  @override
  String get dashAddSelectedCards => 'चयनित कार्ड जोड़ें';

  @override
  String get dashSelectPeriod => 'अवधि चुनें';

  @override
  String get dash7Days => '7 दिन';

  @override
  String get dash30Days => '30 दिन';

  @override
  String get dash90Days => '90 दिन';

  @override
  String get dashCurrentBalance => 'वर्तमान शेष';

  @override
  String dashPrevAmount(String amount) {
    return 'पिछला: $amount';
  }

  @override
  String get dashAvailableAccountBalance => 'उपलब्ध खाता शेष';

  @override
  String get dashIncomeAboveZero => 'आय (शून्य से ऊपर)';

  @override
  String get dashExpensesBelowZero => 'व्यय (शून्य से नीचे)';

  @override
  String get dashNetCashFlow => 'शुद्ध नकदी प्रवाह';

  @override
  String get dashNoRecordsFound => 'अभी तक कोई आय या व्यय रिकॉर्ड नहीं मिला।';

  @override
  String get dashNoMonthlyBudget =>
      'अभी तक कोई मासिक बजट सेट नहीं है। दैनिक खर्च सीमा की गणना के लिए बजट सेट करें।';

  @override
  String get dashSetBudget => 'बजट सेट करें';

  @override
  String dashPerDayAmount(String amount) {
    return '$amount / दिन';
  }

  @override
  String dashDaysLeftInclToday(int days) {
    return 'आज सहित $days दिन शेष';
  }

  @override
  String get dashBudget => 'बजट';

  @override
  String get dashSpent => 'खर्च';

  @override
  String get dashNext7D => 'अगले 7 दिन';

  @override
  String get dashNext15D => 'अगले 15 दिन';

  @override
  String get dashNext30D => 'अगले 30 दिन';

  @override
  String dashTotalColonAmount(String amount) {
    return 'कुल: $amount';
  }

  @override
  String dashNoPendingCommitments(int days) {
    return 'अगले $days दिनों में कोई लंबित प्रतिबद्धता नहीं है।';
  }

  @override
  String get dashDuePrefix => 'देय';

  @override
  String get dashCurrentStreak => 'वर्तमान स्ट्रीक';

  @override
  String get dashLongest => 'सबसे लंबा';

  @override
  String dashDaysCount(int days) {
    return '$days दिन';
  }

  @override
  String get dashBasedOnRecordedExpenses =>
      'दर्ज खर्चों के आधार पर (आंतरिक स्थानांतरण को छोड़कर)।';

  @override
  String get dashHighestPrefix => 'उच्चतम:';

  @override
  String dashNoSpendDaysCount(int days) {
    return 'नो-स्पेंड दिन: $days';
  }

  @override
  String get dashMust => 'अत्यावश्यक';

  @override
  String get dashNeed => 'आवश्यकता';

  @override
  String get dashWant => 'इच्छा';

  @override
  String get dashUnclassified => 'अवर्गीकृत';

  @override
  String get dashDayMon => 'सोम';

  @override
  String get dashDayTue => 'मंगल';

  @override
  String get dashDayWed => 'बुध';

  @override
  String get dashDayThu => 'गुरु';

  @override
  String get dashDayFri => 'शुक्र';

  @override
  String get dashDaySat => 'शनि';

  @override
  String get dashDaySun => 'रवि';

  @override
  String get dashMonthJanShort => 'जन';

  @override
  String get dashMonthFebShort => 'फर';

  @override
  String get dashMonthMarShort => 'मार्च';

  @override
  String get dashMonthAprShort => 'अप्रै';

  @override
  String get dashMonthMayShort => 'मई';

  @override
  String get dashMonthJunShort => 'जून';

  @override
  String get dashMonthJulShort => 'जुला';

  @override
  String get dashMonthAugShort => 'अग';

  @override
  String get dashMonthSepShort => 'सित';

  @override
  String get dashMonthOctShort => 'अक्टू';

  @override
  String get dashMonthNovShort => 'नवं';

  @override
  String get dashMonthDecShort => 'दिसं';

  @override
  String get subMobIndividualPlans => 'व्यक्तिगत प्लान';

  @override
  String get subMobTransparentPricingSub =>
      'पारदर्शी वार्षिक मूल्य — शामिल सुविधाएं देखने के लिए किसी भी प्लान पर क्लिक करें।';

  @override
  String get subMobBadgeGetStarted => 'शुरू करें';

  @override
  String get subMobBadgeEveryday => 'दैनिक वित्त';

  @override
  String get subMobBadgeSmartInv => 'स्मार्ट निवेश';

  @override
  String get subMobBadgePremium => 'प्रीमियम एक्सेस';

  @override
  String get subMobPerMoShort => '/ माह';

  @override
  String get subMobSave600 => 'सालाना ₹600 बचाएं';

  @override
  String get subMobSave3600 => 'सालाना ₹3,600 बचाएं';

  @override
  String get subMobSave4800 => 'सालाना ₹4,800 बचाएं';

  @override
  String get subMobCalcBasicTitle => 'बुनियादी वित्तीय कैलकुलेटर';

  @override
  String get subMobCalcStdTitle => 'मानक वित्तीय कैलकुलेटर';

  @override
  String get subMobCalcAdvTitle => 'उन्नत वित्तीय कैलकुलेटर';

  @override
  String get subMobCalcFullTitle => 'सभी वित्तीय कैलकुलेटर तक पूर्ण पहुंच';

  @override
  String get subMobFree1 => 'डैशबोर्ड, बजट प्लानर और बुनियादी आय/व्यय ट्रैकिंग';

  @override
  String get subMobFree2 =>
      'निवेश पोर्टफोलियो (रीबैलेंसिंग को छोड़कर) और बुनियादी ऋण मानचित्र';

  @override
  String get subMobFree3 => 'मैन्युअल बिल, नवीनीकरण और मासिक वित्तीय रिपोर्ट';

  @override
  String get subMobFree4 => 'असीमित लेनदेन, 2 वित्तीय समूह और 15 बिल विभाजन';

  @override
  String get subMobFree6 => 'वित्तीय प्लानर और 5 पृथक्करण वॉलेट';

  @override
  String get subMobFree7 => '5 स्टोर लिंक और मानक रेफ़रल पुरस्कार';

  @override
  String get subMobFree8 =>
      'बुनियादी वित्तीय विश्लेषण, पॉइंट इतिहास, कैलेंडर, नोट्स, SSL/TLS और बुनियादी सहायता';

  @override
  String get subMobStd1 => 'डैशबोर्ड, बजट प्लानर और पूर्ण आय/व्यय प्रबंधन';

  @override
  String get subMobStd2 => '5 निवेश तुलना और ऋण स्नोबॉल विश्लेषण';

  @override
  String get subMobStd3 =>
      'मैन्युअल बिल, नवीनीकरण, पॉइंट इतिहास और वारंटी वॉल्ट';

  @override
  String get subMobStd4 => 'कस्टम रिपोर्ट, डेटा निर्यात और 2 बैंक खाते';

  @override
  String get subMobStd5 => '15 वित्तीय समूह और असीमित बिल विभाजन';

  @override
  String get subMobStd7 => 'वित्तीय प्लानर और 15 पृथक्करण वॉलेट';

  @override
  String get subMobStd8 =>
      'FIN-PRO पूर्वावलोकन, वित्तीय उपकरण और ऑडिटर आमंत्रण';

  @override
  String get subMobStd9 => '10 स्टोर लिंक और 1.5x रेफ़रल पुरस्कार';

  @override
  String get subMobStd10 =>
      'मानक वित्तीय विश्लेषण, कैलेंडर, नोट्स, विज्ञापन-मुक्त पहुंच, SSL/TLS और प्राथमिकता सहायता';

  @override
  String get subMobGro1 =>
      'वित्तीय डैशबोर्ड, बजट प्लानर, आय, व्यय और पृथक्करण लक्ष्य';

  @override
  String get subMobGro2 => '10 निवेश तुलना और उन्नत ऋण मानचित्र';

  @override
  String get subMobGro3 => 'ऋण स्नोबॉल और एवलांच रणनीतियाँ';

  @override
  String get subMobGro4 =>
      'स्वचालित बिल, नवीनीकरण, वारंटी वॉल्ट और SpendWise (3 उत्पाद तक)';

  @override
  String get subMobGro5 =>
      'उन्नत रिपोर्ट, CA टैक्स पैक और पॉइंट इतिहास निर्यात';

  @override
  String get subMobGro6 => 'मैन्युअल मिलान, 5 बैंक खाते और कम शेष अलर्ट';

  @override
  String get subMobGro7 => 'जुड़ा हुआ लोग नेटवर्क, असीमित समूह और बिल विभाजन';

  @override
  String get subMobGro9 => 'वित्तीय प्लानर और असीमित पृथक्करण वॉलेट';

  @override
  String get subMobGro10 => 'पूर्ण FIN-PRO, वित्तीय उपकरण और ऑडिटर आमंत्रण';

  @override
  String get subMobGro11 =>
      '20 स्टोर लिंक और डील क्रेडिट के साथ 2x रेफ़रल पुरस्कार';

  @override
  String get subMobGro12 =>
      'उन्नत वित्तीय विश्लेषण, कैलेंडर, नोट्स, विज्ञापन-मुक्त पहुंच, SSL/TLS और समर्पित सहायता';

  @override
  String get subMobEli1 => 'संपूर्ण वित्तीय डैशबोर्ड और बजट प्लानर';

  @override
  String get subMobEli2 => 'पूर्ण आय और व्यय प्रबंधन';

  @override
  String get subMobEli3 => 'असीमित निवेश तुलना और पृथक्करण लक्ष्य';

  @override
  String get subMobEli4 => 'पूर्ण ऋण प्रबंधन और ऋण चुकौती प्लानर';

  @override
  String get subMobEli5 => 'स्वचालित बिल, नवीनीकरण और वारंटी वॉल्ट';

  @override
  String get subMobEli6 => 'पूर्ण SpendWise पहुंच';

  @override
  String get subMobEli7 =>
      'उन्नत वित्तीय रिपोर्ट, CA टैक्स पैक और डेटा निर्यात';

  @override
  String get subMobEli8 => 'ऑटो-मिलान, बल्क वाउचर ऑडिट और 10 बैंक खाते';

  @override
  String get subMobEli9 => 'पूर्ण लोग नेटवर्क और असीमित वित्तीय समूह';

  @override
  String get subMobEli10 =>
      'दस्तावेज़ अपलोड और रिमाइंडर के साथ असीमित स्प्लिट और कलेक्ट';

  @override
  String get subMobEli13 =>
      'पूर्ण FIN-PRO, वित्तीय उपकरण, दस्तावेज़ डाउनलोड और ऑडिटर आमंत्रण';

  @override
  String get subMobEli14 =>
      'असीमित स्टोर लिंक और डील क्रेडिट के साथ 3x रेफ़रल पुरस्कार';

  @override
  String get subMobEli15 =>
      'सभी वित्तीय विश्लेषण कार्ड, पॉइंट इतिहास, कैलेंडर, नोट्स, विज्ञापन-मुक्त पहुंच, SSL/TLS और समर्पित सहायता';

  @override
  String get subMobCalcBasicSalary => 'बुनियादी वेतन कैलकुलेटर';

  @override
  String get subMobCalcBasicDaily => 'बुनियादी दैनिक वित्त कैलकुलेटर';

  @override
  String get subMobCalcStdDaily => 'मानक दैनिक वित्त कैलकुलेटर';

  @override
  String get subMobCalcAdvDaily => 'उन्नत दैनिक वित्त कैलकुलेटर';

  @override
  String get subMobCalcAdvTaxSalary => 'उन्नत कर और वेतन कैलकुलेटर';

  @override
  String get subMobCalcHomeAfford => 'घर सामर्थ्य';

  @override
  String get subMobCalcLoanPrepay => 'ऋण पूर्वभुगतान';

  @override
  String get subMobCalcLumpsum => 'एकमुश्त';

  @override
  String get subMobCalcInflation => 'मुद्रास्फीति प्रभाव';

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
  String get profManageAccount => 'खाता प्रबंधित करें';

  @override
  String get profSignOutThisAccount => 'इस खाते से साइन आउट करें';

  @override
  String get profSignOutThisConfirm =>
      'क्या आप वाकई इस खाते से साइन आउट करना चाहते हैं?';

  @override
  String get profSignedOutSuccess => 'सफलतापूर्वक साइन आउट हो गया।';

  @override
  String get profSignOutAllTitle => 'सभी खातों से साइन आउट करें?';

  @override
  String get profSignOutAllConfirm =>
      'क्या आप वाकई सभी जुड़े खातों से साइन आउट करना चाहते हैं?';

  @override
  String get profSignOutAllBtn => 'सभी साइन आउट करें';

  @override
  String get profSignedOutAllSuccess => 'सभी खातों से साइन आउट हो गया।';

  @override
  String get profLocationIndia => 'IN भारत';

  @override
  String get profEnterpriseCoreFooter => 'CLIKS v2.4.0 • एंटरप्राइज कोर';

  @override
  String get profAddAccount => 'खाता जोड़ें';

  @override
  String get profSignInBeta => 'अपने BETA खाते से साइन इन करें।';

  @override
  String get profSignIn => 'साइन इन';

  @override
  String get profCreateAccount => 'खाता बनाएं';

  @override
  String get profCreateAccountSub => 'व्यक्तिगत, चाइल्ड या बिज़नेस खाता';

  @override
  String get profSecurityProtocolsUpper => 'सुरक्षा प्रोटोकॉल';

  @override
  String get profTwoFactorSoon => 'दो-कारक प्रमाणीकरण (जल्द आ रहा है)';

  @override
  String get profTwoFactorSub =>
      'डबल-लेयर MFA वर्तमान में प्लेटफ़ॉर्म द्वारा समर्थित नहीं है';

  @override
  String get profBiometricLogin => 'बायोमेट्रिक हार्डवेयर लॉगिन';

  @override
  String get profBiometricSub => 'FaceID / TouchID से अनलॉक करें';

  @override
  String get profUpdateCorpPassword => 'कॉर्पोरेट पासवर्ड अपडेट करें';

  @override
  String get profUpdateCorpPasswordSub =>
      'एक्सेस क्रेडेंशियल सुरक्षित रूप से बदलें';

  @override
  String get profNotifsPrefsUpper => 'सूचनाएं और प्राथमिकताएं';

  @override
  String get profSmsGateway => 'SMS रीयल-टाइम गेटवे';

  @override
  String get profSmsGatewaySub =>
      'SMS के माध्यम से लेखांकन पुष्टि प्राप्त करें';

  @override
  String get profEmailReportsSync => 'ईमेल रिपोर्ट सिंक';

  @override
  String get profEmailReportsSyncSub =>
      'मासिक मिलान गतिशील रूप से प्राप्त करें';

  @override
  String get profDirectPushNotifs => 'डायरेक्ट पुश सूचनाएं';

  @override
  String get profDirectPushNotifsSub => 'चालान निपटान के लिए त्वरित अलर्ट';

  @override
  String get profSystemSupportUpper => 'सिस्टम और सहायता';

  @override
  String get profSettingsSub => 'कॉन्फ़िगरेशन और ऐप सेटिंग्स प्रबंधित करें';

  @override
  String get profHelpSub => 'FAQ देखें और सहायता से संपर्क करें';

  @override
  String get profNotSignedIn => 'साइन इन नहीं है';

  @override
  String get profIdentityAccessControl => 'पहचान और पहुंच नियंत्रण';

  @override
  String get profSuperAdminUpper => 'सुपर एडमिन';

  @override
  String get profLinkedProfiles => 'लिंक्ड प्रोफ़ाइल';

  @override
  String profActiveCount(int count) {
    return '$count सक्रिय';
  }

  @override
  String get profSecurityTier => 'सुरक्षा स्तर';

  @override
  String get profBiometricEnforced => 'बायोमेट्रिक लागू';

  @override
  String get profStandardAuth => 'मानक प्रमाणीकरण';

  @override
  String get profTerritoryNode => 'क्षेत्र नोड';

  @override
  String get profIndiaNode => 'भारत (IN)';

  @override
  String get profHideProfiles => 'प्रोफ़ाइल छिपाएं';

  @override
  String get profSwitchProfile => 'प्रोफ़ाइल बदलें';

  @override
  String get profAvailableProfiles => 'उपलब्ध पहचान प्रोफ़ाइल';

  @override
  String get profNewProfile => 'नया प्रोफ़ाइल';

  @override
  String get profCreatedOn => 'निर्माण तिथि';

  @override
  String get profSignOutSessionSub =>
      'अपने सक्रिय कॉर्पोरेट सत्र से साइन आउट करें';

  @override
  String get profTerminateSessionTitle => 'सत्र समाप्त करें?';

  @override
  String get profTerminateSessionBody =>
      'क्या आप वाकई सक्रिय व्यवसाय सत्र से डिस्कनेक्ट करना चाहते हैं? आप साइन आउट हो जाएंगे।';

  @override
  String get profTerminateBtn => 'समाप्त करें';

  @override
  String get profTerminateSecureSession => 'सुरक्षित सत्र समाप्त करें';

  @override
  String get profCurrentPassword => 'वर्तमान पासवर्ड';

  @override
  String get profEnterCurrentPassword => 'वर्तमान पासवर्ड दर्ज करें';

  @override
  String get profNewPassword => 'नया पासवर्ड';

  @override
  String get profEnterNewPassword => 'नया सुरक्षित पासवर्ड दर्ज करें';

  @override
  String get profUpdateBtn => 'अपडेट करें';
}
