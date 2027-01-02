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
  String get incomeSubtitle =>
      'तुमचे उत्पन्नाचे स्रोत ट्रॅक करा आणि व्यवस्थापित करा';

  @override
  String get incomeTabFixed => 'निश्चित उत्पन्न';

  @override
  String get incomeTabAdditional => 'अतिरिक्त उत्पन्न';

  @override
  String get incomeMobileTabAll => 'सर्व';

  @override
  String get incomeMobileTabFixed => 'निश्चित';

  @override
  String get incomeMobileTabAdditional => 'अतिरिक्त';

  @override
  String get incomeAdd => 'उत्पन्न जोडा';

  @override
  String get incomeAddFixed => 'निश्चित उत्पन्न जोडा';

  @override
  String get incomeAddAdditional => 'अतिरिक्त उत्पन्न जोडा';

  @override
  String get incomeEdit => 'उत्पन्न संपादित करा';

  @override
  String get incomeEditFixed => 'निश्चित उत्पन्न संपादित करा';

  @override
  String get incomeEditAdditional => 'अतिरिक्त उत्पन्न संपादित करा';

  @override
  String get incomeAddedSuccess => 'उत्पन्न जोडले.';

  @override
  String get incomeUpdatedSuccess => 'उत्पन्न अद्यतनित केले.';

  @override
  String incomeDeletedSuccess(String source) {
    return '$source हटवले.';
  }

  @override
  String get incomeDeleteDialogTitle => 'उत्पन्न नोंद हटवा';

  @override
  String incomeDeleteConfirm(String source, String amount) {
    return 'तुम्हाला खात्री आहे की तुम्ही \"$source\" (₹$amount) हटवू इच्छिता?';
  }

  @override
  String get incomeDeleteError => 'उत्पन्न नोंद हटवता आली नाही.';

  @override
  String get incomeSaveError =>
      'उत्पन्न नोंद जतन करता आली नाही. कृपया पुन्हा प्रयत्न करा.';

  @override
  String get incomeSelectAccountTitle => 'खाते निवडा';

  @override
  String get incomeSelectAccountBody =>
      'उत्पन्न नोंदी पाहण्यासाठी आणि व्यवस्थापित करण्यासाठी साइन इन करा आणि सक्रिय खाते निवडा.';

  @override
  String get incomeSearchHint => 'उत्पन्नाचे स्रोत शोधा...';

  @override
  String get incomeFilter => 'फिल्टर';

  @override
  String get incomeFilterTitle => 'उत्पन्न फिल्टर करा';

  @override
  String get incomeReset => 'रीसेट';

  @override
  String get incomeCategoryLabel => 'श्रेणी';

  @override
  String get incomeDateRangeLabel => 'तारीख श्रेणी';

  @override
  String get incomeAllAccounts => 'सर्व खाती';

  @override
  String get incomeRecurringRevenue => 'आवर्ती महसूल';

  @override
  String get incomeRecurringShort => 'आवर्ती';

  @override
  String get incomeMonthlyStable => 'मासिक स्थिर उत्पन्न';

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
    return '$count नोंदवलेल्या नोंदी';
  }

  @override
  String incomeAcrossCategories(int count) {
    return '$count श्रेणींमध्ये';
  }

  @override
  String get incomeLoadingServer => 'सर्व्हरवरून लोड होत आहे...';

  @override
  String get incomeEmpty => 'कोणत्याही उत्पन्न नोंदी आढळल्या नाहीत.';

  @override
  String get incomeEmptyForAccount =>
      'या खात्यासाठी कोणत्याही उत्पन्न नोंदी आढळल्या नाहीत.';

  @override
  String get incomeColName => 'नाव';

  @override
  String get incomeColDescription => 'वर्णन';

  @override
  String get incomeColDate => 'तारीख';

  @override
  String get incomeColSchedule => 'वेळापत्रक';

  @override
  String get incomeColTime => 'वेळ';

  @override
  String get incomeColAmount => 'रक्कम';

  @override
  String get incomeColActions => 'क्रिया';

  @override
  String get incomeFieldAmount => 'रक्कम';

  @override
  String get incomeFieldAmountRequired => 'रक्कम (₹) *';

  @override
  String get incomeFieldDate => 'तारीख';

  @override
  String get incomeFieldDateRequired => 'तारीख *';

  @override
  String get incomeFieldTime => 'वेळ';

  @override
  String get incomeFieldSchedule => 'वेळापत्रक';

  @override
  String get incomeFieldPaymentMode => 'पेमेंट पद्धत';

  @override
  String get incomeFieldNotes => 'टिपा';

  @override
  String get incomeFieldSourceRequired => 'स्रोत नाव *';

  @override
  String get incomeHintSource => 'उदा. क्लायंट पेमेंट, विक्री, पगार';

  @override
  String get incomeHintFixedSource => 'उदा. मासिक पगार, बोनस';

  @override
  String get incomeFieldDescription => 'वर्णन';

  @override
  String get incomeHintDescription => 'पर्यायी तपशील...';

  @override
  String get incomeFieldNotesOptional => 'टिपा / संदर्भ (पर्यायी)';

  @override
  String get incomeHintNotes => 'उदा. व्यवहार आयडी, पावती #, किंवा टिप्पणी';

  @override
  String get incomeFieldAccountRequired => 'खाते *';

  @override
  String get incomeSelectAccountHint => 'खाते निवडा';

  @override
  String get incomeAssociatedWallet => 'संलग्न वॉलेट';

  @override
  String get incomeNoWallet => 'वॉलेट नाही';

  @override
  String get incomeValidationSourceRequired => 'स्रोत नाव आवश्यक आहे';

  @override
  String get incomeValidationIncomeSourceRequired =>
      'उत्पन्नाचा स्रोत आवश्यक आहे';

  @override
  String get incomeValidationAmountInvalid => 'वैध रक्कम प्रविष्ट करा';

  @override
  String get incomeActionView => 'पहा';

  @override
  String get incomeActionSave => 'जतन करा';

  @override
  String get incomeActionSaveIncome => 'उत्पन्न जतन करा';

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
  String get incomeScheduleOneTime => 'एकदाच';

  @override
  String get incomeDateAll => 'सर्व तारखा';

  @override
  String get incomeDateToday => 'आज';

  @override
  String get incomeDateThisWeek => 'हा आठवडा';

  @override
  String get incomeDateThisMonth => 'हा महिना';

  @override
  String get incomeDateLastMonth => 'मागील महिना';

  @override
  String get incomeDateThisYear => 'हे वर्ष';

  @override
  String get incomeCatAll => 'सर्व श्रेणी';

  @override
  String get incomeCatSalesRevenue => 'विक्री आणि महसूल';

  @override
  String get incomeCatClientRetainer => 'क्लायंट रिटेनर';

  @override
  String get incomeCatBusiness => 'व्यवसाय';

  @override
  String get incomeCatFreelance => 'फ्रीलान्स';

  @override
  String get incomeCatInvestmentReturn => 'गुंतवणूक परतावा';

  @override
  String get incomeCatInvestment => 'गुंतवणूक';

  @override
  String get incomeCatConsulting => 'सल्लामसलत';

  @override
  String get incomeCatSalary => 'पगार';

  @override
  String get incomeCatRentIncome => 'भाडे उत्पन्न';

  @override
  String get incomeCatDividends => 'लाभांश';

  @override
  String get incomeCatGift => 'भेट';

  @override
  String get incomeCatBonus => 'बोनस';

  @override
  String get incomeCatOtherIncome => 'इतर उत्पन्न';

  @override
  String get incomeCatOther => 'इतर';

  @override
  String get incomePayUpi => 'यूपीआय (UPI)';

  @override
  String get incomePayBankTransfer => 'बँक ट्रान्सफर';

  @override
  String get incomePayCash => 'रोख';

  @override
  String get incomePayCard => 'कार्ड';

  @override
  String get incomePayCheque => 'चेक';

  @override
  String get incomePayNetBanking => 'नेट बँकिंग';

  @override
  String get expenseTitle => 'खर्च';

  @override
  String get expenseSubtitle =>
      'तुमच्या खर्चाच्या सवयींवर लक्ष ठेवा आणि नियंत्रण ठेवा';

  @override
  String get expenseTotalSpend => 'एकूण खर्च';

  @override
  String get expenseUpdatedLive => 'थेट अपडेट';

  @override
  String get expenseDailyAverage => 'दैनिक सरासरी';

  @override
  String get expenseDailyAvgShort => 'दैनिक सरासरी';

  @override
  String get expensePerDayAnalysis => 'दररोजचे विश्लेषण';

  @override
  String get expenseTotalTransactions => 'एकूण व्यवहार';

  @override
  String get expenseRecordsLabel => 'नोंदी';

  @override
  String expenseAcrossCategories(int count) {
    return '$count श्रेणींमध्ये';
  }

  @override
  String get expenseSearchHint => 'खर्च शोधा...';

  @override
  String get expenseFilterTitle => 'खर्च फिल्टर करा';

  @override
  String get expenseTabExpenses => 'खर्च';

  @override
  String get expenseTabFixed => 'निश्चित खर्च';

  @override
  String get expenseTabAdditional => 'अतिरिक्त खर्च';

  @override
  String get expenseTabSpendWise => 'SpendWise';

  @override
  String get expenseNoExpensesFound => 'कोणतेही खर्च आढळले नाहीत.';

  @override
  String get expenseNoRecordsCreate =>
      'नोंदी आढळल्या नाहीत. नवीन तयार करण्यासाठी वरील जोडा बटणावर क्लिक करा.';

  @override
  String get expenseDeleteConfirmTitle => 'खर्च हटवायचा का?';

  @override
  String expenseDeleteConfirmMessage(String title, String amount) {
    return 'तुम्हाला \"$title\" ($amount) हटवायचे आहे याची खात्री आहे का?';
  }

  @override
  String get expenseDeletedSuccess => 'खर्च हटवला.';

  @override
  String get expenseDeleteError => 'खर्च हटवता आला नाही.';

  @override
  String get expenseLoadError => 'खर्च लोड करता आले नाहीत.';

  @override
  String expenseIncompleteWarning(int count) {
    return '$count खर्च नोंदींमध्ये तपशील अपूर्ण आहे. अपूर्ण रकमा एकूण रकमेत मोजल्या जात नाहीत.';
  }

  @override
  String get expenseCatOfficeRent => 'कार्यालय भाडे';

  @override
  String get expenseCatUtilities => 'उपयुक्तता';

  @override
  String get expenseCatUtilitiesBills => 'उपयुक्तता आणि बिले';

  @override
  String get expenseCatHardwareSupplies => 'हार्डवेअर साहित्य';

  @override
  String get expenseCatSuppliesHardware => 'साहित्य आणि हार्डवेअर';

  @override
  String get expenseCatStaffPayroll => 'कर्मचारी आणि पगार';

  @override
  String get expenseCatTravel => 'प्रवास';

  @override
  String get expenseCatTravelFuel => 'प्रवास आणि इंधन';

  @override
  String get expenseCatSoftwareTools => 'सॉफ्टवेअर आणि साधने';

  @override
  String get expenseCatFoodTea => 'अन्न आणि चहा';

  @override
  String get expenseCatFoodRefreshments => 'अन्न आणि अल्पोपहार';

  @override
  String get expenseCatOther => 'इतर खर्च';

  @override
  String get expenseCatGeneral => 'सामान्य';

  @override
  String get expenseDateLast7Days => 'मागील ७ दिवस';

  @override
  String get expenseDateThisQuarter => 'ही तिमाही';

  @override
  String get expenseTypeFixed => 'निश्चित';

  @override
  String get expenseTypeAdditional => 'अतिरिक्त';

  @override
  String get expenseTooltipEdit => 'खर्च संपादित करा';

  @override
  String get expenseTooltipDelete => 'खर्च हटवा';

  @override
  String get expenseSourceNameLabel => 'स्रोताचे नाव';

  @override
  String get expenseAddFixedTitle => 'निश्चित खर्च जोडा';

  @override
  String get expenseEditFixedTitle => 'निश्चित खर्च संपादित करा';

  @override
  String get expenseAddAdditionalTitle => 'अतिरिक्त खर्च जोडा';

  @override
  String get expenseEditAdditionalTitle => 'अतिरिक्त खर्च संपादित करा';

  @override
  String get expenseAddFixedButton => 'निश्चित खर्च जोडा';

  @override
  String get expenseAddAdditionalButton => 'अतिरिक्त खर्च जोडा';

  @override
  String get expenseAddSpendWiseButton => 'SpendWise उत्पादन जोडा';

  @override
  String get expenseFieldNameRequired => 'खर्चाचे नाव *';

  @override
  String get expenseHintFixedName => 'उदा. कार्यालय भाडे';

  @override
  String get expenseHintAdditionalName => 'उदा. तात्काळ लॅपटॉप दुरुस्ती';

  @override
  String get expenseSyncError =>
      'स्थानिक पातळीवर जतन केले; सर्व्हरशी सिंक करता आले नाही.';

  @override
  String get expenseSpendWiseSubtitle =>
      'मालकीची उत्पादने, वॉरंटी आणि देखभाल किंवा चालू खर्चाचा मागोवा घ्या.';

  @override
  String get expenseSpendWiseTotalProducts => 'एकूण उत्पादने';

  @override
  String get expenseSpendWiseTotalPurchase => 'एकूण खरेदी मूल्य';

  @override
  String get expenseSpendWiseTotalAdditional => 'एकूण अतिरिक्त खर्च';

  @override
  String get expenseSpendWiseEmpty =>
      'अद्याप कोणतेही SpendWise उत्पादन नाही. जोडण्यासाठी वरील + SpendWise उत्पादन जोडा वर क्लिक करा.';

  @override
  String expenseSpendWiseRowSummary(String purchase, String additional) {
    return 'खरेदी: $purchase • अतिरिक्त: $additional';
  }

  @override
  String get expenseSpendWiseFieldName => 'उत्पादनाचे नाव *';

  @override
  String get expenseSpendWiseFieldPurchase => 'खरेदी मूल्य (₹) *';

  @override
  String get expenseSpendWiseFieldAdditional => 'अतिरिक्त खर्च (₹)';

  @override
  String get expenseEditTitle => 'खर्च संपादित करा';

  @override
  String get expenseAddedSuccess => 'खर्च जोडला.';

  @override
  String get expenseUpdatedSuccess => 'खर्च अपडेट केला.';

  @override
  String get expenseSaveError => 'खर्च जतन करता आला नाही.';

  @override
  String get expenseRecordedSuccess => 'खर्च नोंदवला.';

  @override
  String get expenseSaveEntryButton => 'खर्चाची नोंद जतन करा';

  @override
  String get expenseFieldSourceNameRequired => 'स्रोताचे नाव *';

  @override
  String get expenseFieldPaidToDesc => 'दिलेले / तपशील';

  @override
  String get expenseTabMoneyOut => 'खर्च (पैसे बाहेर)';

  @override
  String get expenseAccountChangedReopen =>
      'सक्रिय खाते बदलले आहे. संपादित करण्यासाठी खर्च पुन्हा उघडा.';

  @override
  String get expenseValidationEnterDesc => 'कृपया तपशील प्रविष्ट करा';

  @override
  String get expenseValidationEnterAmount => 'कृपया वैध रक्कम प्रविष्ट करा';

  @override
  String get expenseValidationSelectCategory => 'कृपया श्रेणी निवडा';

  @override
  String get expenseNotesRefLabel => 'टीपा / संदर्भ (ऐच्छिक)';

  @override
  String get expenseNotesRefHint => 'उदा. व्यवहार आयडी, पावती #, किंवा टीप';

  @override
  String get expenseCloseDialogTooltip => 'संवाद बंद करा';

  @override
  String get expenseCatFood => 'अन्न';

  @override
  String get expenseCatShopping => 'खरेदी';

  @override
  String get expenseCatRent => 'भाडे';

  @override
  String get expenseCatEducation => 'शिक्षण';

  @override
  String get expenseCatMedical => 'वैद्यकीय';

  @override
  String get expenseCatEntertainment => 'मनोरंजन';

  @override
  String get expenseCatFuel => 'इंधन';

  @override
  String get expenseCatBills => 'बिले';

  @override
  String get expenseHintHouseRent => 'उदा. घर भाडे, इंटरनेट बिल';

  @override
  String get purchaseSubtitle =>
      'तुमची क्रॉस-स्टोअर खरेदी बिले, स्टोअरनिहाय लॉयल्टी शिल्लक आणि वॉरंटी उत्पादने एकाच ठिकाणी ट्रॅक करा.';

  @override
  String get purchaseSyncData => 'डेटा सिंक करा';

  @override
  String get purchaseSyncing => 'सिंक होत आहे...';

  @override
  String get purchaseLinkStore => 'स्टोअर लिंक करा';

  @override
  String get purchaseLinkAStore => 'स्टोअर जोडा';

  @override
  String get purchaseSelectAccountBody =>
      'खरेदी आणि लॉयल्टी तपशील पाहण्यासाठी साइन इन करा आणि सक्रिय खाते निवडा.';

  @override
  String purchaseIntegrationAccepted(String name) {
    return 'एकत्रीकरण \"$name\" स्वीकारले.';
  }

  @override
  String purchaseIntegrationUpdated(String name) {
    return 'एकत्रीकरण \"$name\" अद्यतनित केले.';
  }

  @override
  String get purchaseIntegrationUpdateError =>
      'एकत्रीकरण अद्यतनित करण्यात अयशस्वी.';

  @override
  String get purchaseActiveStoreIntegrations => 'सक्रिय स्टोअर एकत्रीकरणे';

  @override
  String purchaseActiveStoresCount(int count) {
    return '$count सक्रिय स्टोअर्स';
  }

  @override
  String get purchaseNoStoresLinked =>
      'अद्याप कोणतेही स्टोअर लिंक केलेले नाही. जोडण्यासाठी स्टोअर लिंक करा वर टॅप करा.';

  @override
  String get purchaseAccept => 'स्वीकारा';

  @override
  String get purchaseReject => 'नाकारा';

  @override
  String get purchaseStatusAccepted => 'स्वीकृत';

  @override
  String get purchaseStatusRejected => 'नाकारले';

  @override
  String get purchaseStatusPending => 'प्रलंबित';

  @override
  String get purchaseStatusPaid => 'भरलेले';

  @override
  String get purchaseLoyaltyPoints => 'लॉयल्टी पॉइंट्स';

  @override
  String get purchaseAvailableBalanceUpper => 'उपलब्ध शिल्लक';

  @override
  String get purchaseLifetimeEarnedUpper => 'एकूण कमावलेले';

  @override
  String get purchaseTotalRedeemedUpper => 'एकूण वापरलेले';

  @override
  String purchasePointsValue(String points) {
    return '$points पॉइंट्स';
  }

  @override
  String get purchaseTabStoreBalances => 'स्टोअर पॉइंट्स आणि शिल्लक';

  @override
  String get purchaseTabPointLedger => 'पॉइंट इतिहास खाते';

  @override
  String get purchaseTabInvoices => 'खरेदी पावत्या';

  @override
  String get purchaseTabWarranty => 'वॉरंटी उत्पादने';

  @override
  String get purchasePointsAcrossStores => 'स्टोअरमध्ये कमावलेले पॉइंट्स';

  @override
  String get purchasePointsAcrossStoresDesc =>
      'प्रत्येक CLIKS Business स्टोअरमध्ये तुम्ही किती लॉयल्टी पॉइंट्स गोळा केले आहेत आणि त्यांचे मूल्य पहा.';

  @override
  String get purchaseNoStoreLoyaltyPoints =>
      'कोणतेही स्टोअर लॉयल्टी पॉइंट्स आढळले नाहीत';

  @override
  String get purchaseNoStoreLoyaltyPointsDesc =>
      'जेव्हा तुम्ही बिलिंगसाठी CLIKS Business वापरणाऱ्या कोणत्याही स्टोअरमधून वस्तू खरेदी करता, तेव्हा त्या दुकानाचे लॉयल्टी पॉइंट्स येथे आपोआप दिसतील.';

  @override
  String purchaseMerchantIdLabel(String id) {
    return 'व्यापारी आयडी: $id';
  }

  @override
  String purchaseViewStoreBills(int count) {
    return 'स्टोअर बिले पहा ($count)';
  }

  @override
  String get purchaseSummaryTitle => 'लॉयल्टी पॉइंट्स आणि खरेदी सारांश';

  @override
  String get purchaseAvailablePoints => 'उपलब्ध पॉइंट्स';

  @override
  String get purchaseLifetimeEarned => 'एकूण कमावलेले';

  @override
  String get purchaseTotalRedeemed => 'एकूण वापरलेले';

  @override
  String get purchaseLoading => 'लोड होत आहे...';

  @override
  String get purchaseUnavailable => 'अनुपलब्ध';

  @override
  String get purchaseColMerchant => 'व्यापारी';

  @override
  String get purchaseColPointsEarned => 'कमावलेले पॉइंट्स';

  @override
  String get purchaseColInvoiceRef => 'पावती संदर्भ';

  @override
  String purchaseAllStoreInvoices(int count) {
    return 'सर्व स्टोअर पावत्या ($count)';
  }

  @override
  String purchaseStoreInvoices(String store, int count) {
    return '$store पावत्या ($count)';
  }

  @override
  String get purchaseInvoicesSubtitle =>
      'सर्व्हरद्वारे परत केलेली डिजिटल खरेदी बिले दर्शवत आहे';

  @override
  String purchaseAccountLabel(String id) {
    return 'खाते #$id';
  }

  @override
  String get purchaseSearchInvoiceHint => 'पावती # शोधा...';

  @override
  String get purchaseFilterByShop => 'दुकानानुसार फिल्टर करा';

  @override
  String get purchaseGstTaxUpper => 'जीएसटी कर';

  @override
  String get purchaseViewItems => 'वस्तू पहा >';

  @override
  String get purchaseWarrantyUnavailableTitle => 'वॉरंटी ट्रॅकिंग अनुपलब्ध';

  @override
  String get purchaseWarrantyUnavailableDesc =>
      'सध्याच्या Books Purchases API करारामध्ये कोणताही वॉरंटी ट्रॅकिंग एंडपॉइंट परिभाषित केलेला नाही.';

  @override
  String get purchaseSelectStoreTitle => 'जोडलेले स्टोअर निवडा';

  @override
  String get purchaseSelectStoreSubtitle =>
      'विशिष्ट स्टोअरसाठी पावत्या आणि लॉयल्टी पॉइंट्स फिल्टर करा';

  @override
  String get purchaseAllStoresCombined => 'सर्व स्टोअर्स (एकत्रित)';

  @override
  String get purchaseAllStoresCombinedDesc =>
      'सर्व व्यापाऱ्यांची खरेदी बिले आणि पॉइंट्स दाखवा';

  @override
  String get purchaseNoMerchantsAvailable => 'कोणतेही व्यापारी उपलब्ध नाहीत.';

  @override
  String get purchaseSelectArrow => 'निवडा →';

  @override
  String purchaseInvoiceNumber(String id) {
    return 'पावती #$id';
  }

  @override
  String get purchaseUnableLoadInvoice => 'पावती तपशील लोड करता आला नाही.';

  @override
  String get purchaseNoLineItems =>
      'या पावतीसाठी कोणतेही वस्तू तपशील उपलब्ध नाहीत.';

  @override
  String purchaseQtyRate(String qty, String price) {
    return 'प्रमाण: $qty × ₹$price';
  }

  @override
  String get purchaseGrandTotal => 'एकूण रक्कम';

  @override
  String get purchaseRulesTitle => 'लॉयल्टी पॉइंट्स नियम आणि कॅल्क्युलेटर';

  @override
  String get purchaseRulesSubtitle =>
      'CLIKS Business मधील स्टोअर सेटिंग्जद्वारे नियंत्रित';

  @override
  String get purchaseRulesEarningTitle => '१. कमावण्याचे प्रमाण';

  @override
  String get purchaseRulesEarningDesc =>
      'CLIKS Business मध्ये कॉन्फिगर केलेला स्टोअर दर.';

  @override
  String get purchaseRulesRedemptionTitle => '२. रिडेम्प्शन प्रमाण';

  @override
  String get purchaseRulesRedemptionDesc =>
      'चेकआउटवर पॉइंट्स रोख सवलतीत रूपांतरित होतात.';

  @override
  String get purchaseRulesCalcLabel => 'खरेदी रकमेसाठी मोजा (₹):';

  @override
  String get purchaseRulesPointsEarned => 'कमावलेले पॉइंट्स:';

  @override
  String get purchaseRulesRedemptionValue => 'रिडेम्प्शन रोख मूल्य:';

  @override
  String get acctTitle => 'वित्त';

  @override
  String get acctSubtitle =>
      'तुमचे उत्पन्न, निश्चित खर्च आणि दैनंदिन खर्च एकाच ठिकाणी ट्रॅक करा.';

  @override
  String get acctSelectAccountBody => 'वित्त पाहण्यासाठी एक खाते निवडा.';

  @override
  String get acctRequestFailed =>
      'विनंती अयशस्वी झाली. कृपया पुन्हा प्रयत्न करा.';

  @override
  String get acctTotalIncomeUpper => 'एकूण उत्पन्न';

  @override
  String get acctTotalExpensesUpper => 'एकूण खर्च';

  @override
  String get acctMonthlySavingsUpper => 'मासिक बचत';

  @override
  String get acctNetWorthUpper => 'निव्वळ संपत्ती';

  @override
  String get acctTaxDeductions => 'कर आणि वजावट';

  @override
  String get acctEstimatedTaxDueUpper => 'अंदाजे देय कर';

  @override
  String get acctTotalTaxPaid => 'एकूण भरलेला कर';

  @override
  String get acctAllTimePL => 'एकूण नफा/तोटा';

  @override
  String get acctMobileTabOverview => 'सारांश';

  @override
  String get acctMobileTabBudgetGoals => 'बजेट आणि उद्दिष्टे';

  @override
  String get acctMobileTabLoansDebt => 'कर्ज';

  @override
  String get acctMobileTabBillsTaxes => 'बिले आणि कर';

  @override
  String get acctBudgetPlanner => 'बजेट नियोजक';

  @override
  String get acctMonthlyBudgetLimitUpper => 'मासिक बजेट मर्यादा';

  @override
  String get acctSetMonthlyBudgetLimit => 'मासिक बजेट मर्यादा सेट करा';

  @override
  String get acctMonthlyLimitLabel => 'मासिक मर्यादा';

  @override
  String get acctInvalidBudgetError => 'वैध मासिक बजेट रक्कम प्रविष्ट करा.';

  @override
  String get acctMonthlyBudgetUpdated => 'मासिक बजेट अद्यतनित केले.';

  @override
  String get acctEditLimit => 'मर्यादा संपादित करा';

  @override
  String get acctExpensesUpper => 'खर्च';

  @override
  String get acctRemainingUpper => 'उरलेले';

  @override
  String get acctUsage => 'वापर';

  @override
  String get acctFinanceSettings => 'वित्त सेटिंग्ज';

  @override
  String get acctCurrency => 'चलन';

  @override
  String get acctFiscalYearStart => 'आर्थिक वर्ष प्रारंभ';

  @override
  String get acctMonthJan01 => 'जानेवारी (01)';

  @override
  String get acctMonthApr04 => 'एप्रिल (04)';

  @override
  String get acctMonthJul07 => 'जुलै (07)';

  @override
  String get acctFinanceSettingsUpdated => 'वित्त सेटिंग्ज अद्यतनित केल्या.';

  @override
  String get acctSegregationGoals => 'विभाजन उद्दिष्टे';

  @override
  String get acctGoalsSubtitle =>
      'तुमची आर्थिक उद्दिष्टे आणि एकूण बचत प्रगती ट्रॅक करा.';

  @override
  String get acctAddGoal => 'उद्दिष्ट जोडा';

  @override
  String get acctAddSegregationGoal => 'विभाजन उद्दिष्ट जोडा';

  @override
  String get acctGoalNameRequired => 'उद्दिष्टाचे नाव *';

  @override
  String get acctHintGoalName => 'उदा. आपत्कालीन निधी';

  @override
  String get acctTargetAmountRequired => 'लक्ष्य रक्कम (₹) *';

  @override
  String get acctInvalidGoalError =>
      'वैध उद्दिष्टाचे नाव आणि रक्कम प्रविष्ट करा.';

  @override
  String acctGoalCreated(String name) {
    return 'उद्दिष्ट \"$name\" तयार केले.';
  }

  @override
  String get acctGoalsCreated => 'तयार केलेली उद्दिष्टे';

  @override
  String get acctTotalGoalValue => 'एकूण उद्दिष्ट मूल्य';

  @override
  String get acctTotalAmountSaved => 'एकूण बचत केलेली रक्कम';

  @override
  String get acctRemainingAmount => 'उरलेली रक्कम';

  @override
  String get acctMonthlyContributionRequired => 'आवश्यक मासिक योगदान';

  @override
  String get acctOverallProgressPct => 'एकूण प्रगती (%)';

  @override
  String get acctNoGoalsMobile =>
      'अद्याप कोणतेही उद्दिष्ट नाही. तयार करण्यासाठी + उद्दिष्ट जोडा वर टॅप करा.';

  @override
  String acctRemainingPrefix(String amount) {
    return 'उरलेले: $amount';
  }

  @override
  String get acctInvestmentPortfolio => 'गुंतवणूक पोर्टफोलिओ';

  @override
  String get acctInvestmentPortfolioUpper => 'गुंतवणूक पोर्टफोलिओ';

  @override
  String get acctAddInvestment => 'गुंतवणूक जोडा';

  @override
  String get acctAddAssetToPortfolio => 'पोर्टफोलिओमध्ये मालमत्ता जोडा';

  @override
  String get acctAssetNameRequired => 'मालमत्तेचे नाव *';

  @override
  String get acctHintAssetName => 'उदा. निफ्टी ५० इंडेक्स';

  @override
  String get acctAssetTypeUpper => 'मालमत्तेचा प्रकार';

  @override
  String get acctAssetMutualFund => 'म्युच्युअल फंड';

  @override
  String get acctAssetStocks => 'समभाग';

  @override
  String get acctAssetEtf => 'ईटीएफ';

  @override
  String get acctAssetBonds => 'रोखे';

  @override
  String get acctAssetGold => 'सोने';

  @override
  String get acctAssetRealEstate => 'रिअल इस्टेट';

  @override
  String get acctAmountInvestedRequired => 'गुंतवलेली रक्कम (₹) *';

  @override
  String get acctCurrentValueLabel => 'सध्याचे मूल्य (₹)';

  @override
  String get acctPurchaseDateUpper => 'खरेदी तारीख';

  @override
  String get acctNotesOptionalUpper => 'टीपा (ऐच्छिक)';

  @override
  String get acctHintLongTermSip => 'उदा. दीर्घकालीन एसआयपी';

  @override
  String get acctInvalidAssetError =>
      'मालमत्तेचे नाव आणि वैध रक्कम प्रविष्ट करा.';

  @override
  String get acctConfirmAssetAddition => 'मालमत्ता जोडण्याची पुष्टी करा';

  @override
  String get acctMarketValue => 'बाजार मूल्य';

  @override
  String get acctMarketValueUpper => 'बाजार मूल्य';

  @override
  String get acctCostBasis => 'खर्च आधार';

  @override
  String get acctCostBasisUpper => 'खर्च आधार';

  @override
  String get acctTotalPrincipalInvested => 'एकूण मूळ गुंतवणूक';

  @override
  String get acctEmptyPortfolio =>
      'तुमचा पोर्टफोलिओ रिकामा आहे. तुमची पहिली मालमत्ता जोडा!';

  @override
  String get acctNoHoldingsMobile =>
      'अद्याप कोणतेही होल्डिंग नोंदवलेले नाही. ट्रॅक करण्यासाठी + गुंतवणूक जोडा वर टॅप करा.';

  @override
  String get acctInvestmentRemoved => 'गुंतवणूक काढली.';

  @override
  String get acctSalaryPensionRecords => 'पगार आणि पेन्शन नोंदी';

  @override
  String get acctAddSalary => 'पगार जोडा';

  @override
  String get acctAddSalaryRecord => 'पगार नोंद जोडा';

  @override
  String get acctEmployerRequired => 'नियोक्ता *';

  @override
  String get acctHintEmployer => 'उदा. टेक कॉर्प';

  @override
  String get acctInvalidSalaryError => 'नियोक्ता आणि वैध रक्कम प्रविष्ट करा.';

  @override
  String get acctSalarySaved => 'पगार नोंद जतन केली.';

  @override
  String get acctSaveSalary => 'पगार जतन करा';

  @override
  String get acctSalary => 'पगार';

  @override
  String get acctRecordPension => 'पेन्शन नोंदवा';

  @override
  String get acctRecordPensionContribution => 'पेन्शन योगदान नोंदवा';

  @override
  String get acctFundNameRequired => 'फंडाचे नाव *';

  @override
  String get acctHintFundName => 'उदा. एनपीएस';

  @override
  String get acctInvalidPensionError =>
      'फंडाचे नाव आणि वैध रक्कम प्रविष्ट करा.';

  @override
  String get acctPensionSaved => 'पेन्शन योगदान जतन केले.';

  @override
  String get acctSavePension => 'पेन्शन जतन करा';

  @override
  String get acctPension => 'पेन्शन';

  @override
  String get acctNoSalaryPension =>
      'कोणत्याही पगार किंवा पेन्शन नोंदी आढळल्या नाहीत.';

  @override
  String get acctPropertyRentRecords => 'मालमत्ता आणि भाडे नोंदी';

  @override
  String get acctAddProperty => 'मालमत्ता जोडा';

  @override
  String get acctPropertyNameRequired => 'मालमत्तेचे नाव *';

  @override
  String get acctHintPropertyName => 'उदा. 2BHK फ्लॅट';

  @override
  String get acctTypeLabel => 'प्रकार';

  @override
  String get acctPropResidential => 'निवासी';

  @override
  String get acctPropCommercial => 'व्यावसायिक';

  @override
  String get acctPropLand => 'जमीन';

  @override
  String get acctPropertyValueRequired => 'मालमत्ता मूल्य (₹) *';

  @override
  String get acctMonthlyRentRequired => 'मासिक भाडे (₹) *';

  @override
  String get acctInvalidPropertyError =>
      'मालमत्तेचे नाव आणि मूल्य प्रविष्ट करा.';

  @override
  String get acctPropertyApiUnavailable => 'मालमत्ता API सध्या अनुपलब्ध आहे.';

  @override
  String get acctSaveProperty => 'मालमत्ता जतन करा';

  @override
  String get acctProperty => 'मालमत्ता';

  @override
  String get acctNoPropertyRecords => 'कोणत्याही मालमत्ता नोंदी आढळल्या नाहीत.';

  @override
  String get acctRecordRent => 'भाडे नोंदवा';

  @override
  String get acctRentReceived => 'प्राप्त';

  @override
  String get acctRentPaid => 'दिलेले';

  @override
  String get acctInvalidAmountError => 'वैध रक्कम प्रविष्ट करा.';

  @override
  String get acctRentRecorded => 'भाडे नोंदवले.';

  @override
  String get acctSaveRent => 'भाडे जतन करा';

  @override
  String get acctLoanMap => 'कर्ज नकाशा';

  @override
  String get acctLoanMapDebt => 'कर्ज नकाशा आणि देणे';

  @override
  String get acctLoanMapSubtitle =>
      'अनेक कर्जे व्यवस्थापित करा, थकबाकी ट्रॅक करा आणि जलद कर्जफेडीचे नियोजन करा.';

  @override
  String get acctAddLoan => 'कर्ज जोडा';

  @override
  String get acctSaveLoan => 'कर्ज जतन करा';

  @override
  String get acctLoanNameUpper => 'कर्जाचे नाव';

  @override
  String get acctLoanTypeUpper => 'कर्जाचा प्रकार';

  @override
  String get acctLoanPersonal => 'वैयक्तिक कर्ज';

  @override
  String get acctLoanHome => 'गृह कर्ज';

  @override
  String get acctLoanVehicle => 'वाहन कर्ज';

  @override
  String get acctLoanEducation => 'शैक्षणिक कर्ज';

  @override
  String get acctLoanBusiness => 'व्यवसाय कर्ज';

  @override
  String get acctLoanCreditCard => 'क्रेडिट कार्ड';

  @override
  String get acctLenderNameUpper => 'कर्जदात्याचे नाव';

  @override
  String get acctOriginalLoanAmountUpper => 'मूळ कर्ज रक्कम';

  @override
  String get acctOutstandingPrincipalUpper => 'सध्याची थकीत मुद्दल';

  @override
  String get acctAnnualInterestRateUpper => 'वार्षिक व्याज दर (%)';

  @override
  String get acctMonthlyEmiUpper => 'मासिक ईएमआय';

  @override
  String get acctRemainingTenureUpper => 'उरलेला कालावधी (महिने)';

  @override
  String get acctLoanStartDateUpper => 'कर्ज सुरू तारीख';

  @override
  String get acctNextEmiDueDateUpper => 'पुढील ईएमआय देय तारीख';

  @override
  String get acctEnableEmiReminders => 'ईएमआय स्मरणपत्रे सक्षम करा';

  @override
  String get acctRemindMe => 'मला आठवण करून द्या';

  @override
  String acctDaysBefore(int days) {
    return '$days दिवस आधी';
  }

  @override
  String get acctInvalidLoanError => 'कर्जाचे नाव आणि मुद्दल प्रविष्ट करा.';

  @override
  String acctLoanSaved(String name) {
    return 'कर्ज \"$name\" जतन केले.';
  }

  @override
  String get acctTotalOutstandingDebtUpper => 'एकूण थकीत कर्ज';

  @override
  String get acctCurrentPrincipalDesc => 'सध्याची मुद्दल आणि शुल्क';

  @override
  String get acctTotalMonthlyEmiUpper => 'एकूण मासिक ईएमआय';

  @override
  String get acctActiveLoanMinPayments => 'सक्रिय कर्ज किमान हप्ते';

  @override
  String get acctActiveLoansUpper => 'सक्रिय कर्जे';

  @override
  String get acctLoansNotSettled => 'पूर्णपणे न फेडलेली कर्जे';

  @override
  String get acctEstimatedDebtFreeDateUpper => 'अंदाजे कर्जमुक्त तारीख';

  @override
  String get acctEstimateBasedOnPlan => 'सध्याच्या योजनेवर आधारित अंदाज';

  @override
  String get acctNotCalculated => 'मोजलेले नाही';

  @override
  String get acctYourLoans => 'तुमची कर्जे';

  @override
  String get acctRemoveLoanTooltip => 'कर्ज काढा';

  @override
  String get acctUpcomingEmiReminders => 'आगामी ईएमआय स्मरणपत्रे';

  @override
  String get acctNoUpcomingEmi => 'आगामी ईएमआय तारखा उपलब्ध नाहीत.';

  @override
  String get acctDebtPayoffPlanner => 'कर्जफेड नियोजक';

  @override
  String get acctDebtPayoffDisclaimer =>
      'अंदाजित परिणाम मासिक कमी होणाऱ्या शिल्लक व्याजावर आधारित आहेत.';

  @override
  String get acctAdditionalMonthlyRepaymentUpper => 'अतिरिक्त मासिक परतफेड';

  @override
  String get acctDebtSnowball => 'डेट स्नोबॉल';

  @override
  String get acctDebtAvalanche => 'डेट एव्हलांच';

  @override
  String get acctSnowball => 'स्नोबॉल';

  @override
  String get acctAvalanche => 'एव्हलांच';

  @override
  String get acctEstimatedRemainingInterestUpper => 'अंदाजे उरलेले व्याज';

  @override
  String get acctEstimatedInterestSavingsUpper => 'अंदाजे व्याज बचत';

  @override
  String get acctEstimatedMonthsSavedUpper => 'अंदाजे वाचलेले महिने';

  @override
  String get acctRecommendedOrder => 'शिफारस केलेला क्रम';

  @override
  String get acctNoLoansToPrioritize =>
      'प्राधान्य देण्यासाठी कोणतेही कर्ज नाही.';

  @override
  String get acctMonthlyPaymentAllocation => 'मासिक हप्ता वाटप';

  @override
  String get acctNoPaymentsToAllocate => 'वाटप करण्यासाठी कोणतेही हप्ते नाहीत.';

  @override
  String get acctOutstanding => 'थकबाकी';

  @override
  String get acctMonthlyEmi => 'मासिक ईएमआय';

  @override
  String get acctActive => 'सक्रिय';

  @override
  String get acctDebtFreeStatusEmpty =>
      'कर्जमुक्त स्थिती • परतफेडीचा कालावधी मोजण्यासाठी कर्ज जोडा.';

  @override
  String acctEstimatedDebtFreeMonths(int months) {
    return 'अंदाजे $months महिन्यांत कर्जमुक्त.';
  }

  @override
  String acctLoansTrackedUnderPlan(String plan) {
    return '$plan योजनेअंतर्गत सक्रिय कर्जे ट्रॅक केली आहेत.';
  }

  @override
  String get acctBillsReminders => 'बिले आणि स्मरणपत्रे';

  @override
  String get acctAddBill => 'बिल जोडा';

  @override
  String get acctAddBillReminder => 'बिल स्मरणपत्र जोडा';

  @override
  String get acctBillNameUpper => 'बिलाचे नाव';

  @override
  String get acctAmountUpper => 'रक्कम';

  @override
  String get acctCycleUpper => 'चक्र';

  @override
  String get acctCreateBill => 'बिल तयार करा';

  @override
  String get acctInvalidBillError => 'बिलाचे नाव आणि वैध रक्कम प्रविष्ट करा.';

  @override
  String acctBillCreated(String name) {
    return 'बिल \"$name\" तयार केले.';
  }

  @override
  String get acctNoRecurringBills =>
      'कोणतीही आवर्ती बिले सेट केलेली नाहीत. तुमचे पहिले बिल स्मरणपत्र जोडा!';

  @override
  String get acctNoRecurringBillsMobile =>
      'कोणतीही आवर्ती बिले नाहीत. तयार करण्यासाठी + बिल जोडा वर टॅप करा.';

  @override
  String get acctBillDeleted => 'बिल हटवले.';

  @override
  String acctBillNamedDeleted(String name) {
    return 'बिल \"$name\" हटवले.';
  }

  @override
  String acctBillSaved(String name) {
    return 'बिल \"$name\" जतन केले.';
  }

  @override
  String get acctBillDefaultName => 'बिल';

  @override
  String get acctStatusPaid => 'भरलेले';

  @override
  String get acctStatusOverdue => 'मुदत संपलेली';

  @override
  String get acctStatusPending => 'प्रलंबित';

  @override
  String get acctToPay => 'द्यायचे';

  @override
  String get acctToReceive => 'घ्यायचे';

  @override
  String get acctPaidCheck => 'भरलेले ✓';

  @override
  String get acctMarkPaid => 'भरलेले चिन्हांकित करा';

  @override
  String get acctReferenceNameRequired => 'संदर्भ नाव *';

  @override
  String get acctPaymentType => 'पेमेंट प्रकार';

  @override
  String get acctRepeatCycle => 'पुनरावृत्ती चक्र';

  @override
  String get acctInvalidReferenceBillError =>
      'संदर्भ नाव आणि वैध रक्कम प्रविष्ट करा.';

  @override
  String get peopleSubtitle =>
      'वैयक्तिक संबंध, आगाऊ रकमा, मैत्रीपूर्ण कर्जे ट्रॅक करा आणि खाते सूचना सेट करा.';

  @override
  String get peopleSelectAccountFirst => 'प्रथम एक खाते निवडा.';

  @override
  String get peopleSelectAccountBody =>
      'पीपल नेटवर्क संपर्क, गट, विनंत्या आणि खाते नोंदी लोड करण्यासाठी वरच्या बारमध्ये सक्रिय खाते निवडा.';

  @override
  String get peopleActionFailed =>
      'कृती अयशस्वी झाली. कृपया पुन्हा प्रयत्न करा.';

  @override
  String get peopleDispatchAlert => 'सूचना पाठवा';

  @override
  String get peopleSearch => 'शोधा';

  @override
  String get peopleLogTransaction => 'व्यवहार नोंदवा';

  @override
  String get peopleAddContact => 'संपर्क जोडा';

  @override
  String get peopleAddPeopleContact => 'पीपल संपर्क जोडा';

  @override
  String get peopleContacts => 'संपर्क';

  @override
  String get peopleGroups => 'गट';

  @override
  String peopleAllContactsCount(int count) {
    return 'सर्व संपर्क ($count)';
  }

  @override
  String get peopleSettled => 'निकाली काढलेले';

  @override
  String get peopleFilterContacts => 'संपर्क फिल्टर करा';

  @override
  String get peopleToReceiveUpper => 'घ्यायचे';

  @override
  String get peopleToPayUpper => 'द्यायचे';

  @override
  String get peopleTotalLabel => 'एकूण';

  @override
  String get peopleReceivedLabel => 'प्राप्त';

  @override
  String get peoplePaidLabel => 'भरलेले';

  @override
  String get peopleUnavailable => 'अनुपलब्ध';

  @override
  String get peopleSearchModalTitle => 'लोक आणि खाते शोधा';

  @override
  String get peopleSearchModalHint => 'संपर्क, गट, खाते टीपा शोधा...';

  @override
  String get peopleSearchBarHint => 'संपर्क, गट, खाते टीपा किंवा सूचना शोधा...';

  @override
  String get peopleClear => 'साफ करा';

  @override
  String get peopleDone => 'पूर्ण';

  @override
  String get peopleTabFinancialGroups => 'आर्थिक गट';

  @override
  String get peopleTabRequests => 'विनंत्या';

  @override
  String get peopleTabGlobalLedger => 'जागतिक खाते';

  @override
  String get peopleTabRepaymentAlerts => 'परतफेड सूचना';

  @override
  String get peopleAll => 'सर्व';

  @override
  String get peopleDefault => 'डीफॉल्ट';

  @override
  String get peopleConnected => 'जोडलेले';

  @override
  String get peopleDeclined => 'नाकारलेले';

  @override
  String get peoplePendingRequest => 'प्रलंबित विनंती';

  @override
  String get peopleHasCompany => 'कंपनी आहे';

  @override
  String get peopleNoCompany => 'कंपनी नाही';

  @override
  String get peopleHasPhone => 'फोन आहे';

  @override
  String get peopleHasEmail => 'ईमेल आहे';

  @override
  String get peopleColProfileContact => 'प्रोफाइल संपर्क';

  @override
  String get peopleColClassification => 'वर्गीकरण';

  @override
  String get peopleColCompanyLink => 'कंपनी / लिंक';

  @override
  String get peopleColPhoneEmail => 'फोन / ईमेल';

  @override
  String get peopleColNetExposure => 'निव्वळ स्थिती';

  @override
  String get peopleContactActionsTooltip => 'संपर्क क्रिया';

  @override
  String get peoplePinContact => 'संपर्क पिन करा';

  @override
  String get peopleUnpinContact => 'संपर्क अनपिन करा';

  @override
  String get peopleEditProfile => 'प्रोफाइल संपादित करा';

  @override
  String get peopleDeleteContact => 'संपर्क हटवा';

  @override
  String get peopleContactDeleted => 'संपर्क हटवला.';

  @override
  String get peopleContactCreatedPending =>
      'व्यक्ती तयार केली आणि आमंत्रण विनंती पाठवली';

  @override
  String peopleContactAdded(String name) {
    return 'संपर्क \'$name\' जोडला.';
  }

  @override
  String peopleContactUpdated(String name) {
    return 'संपर्क \'$name\' अद्यतनित केला.';
  }

  @override
  String get peopleContactProfileUpdated => 'संपर्क प्रोफाइल अद्यतनित केले.';

  @override
  String get peopleContactProfileUpdateFailed =>
      'संपर्क प्रोफाइल अद्यतनित करण्यात अयशस्वी.';

  @override
  String get peopleEditContactProfile => 'संपर्क प्रोफाइल संपादित करा';

  @override
  String get peopleSaveProfileChanges => 'प्रोफाइल बदल जतन करा';

  @override
  String get peopleBackToPeople => 'लोकांकडे परत जा';

  @override
  String get peopleNetBalanceUpper => 'निव्वळ शिल्लक';

  @override
  String get peopleScheduleReminder => 'स्मरणपत्र शेड्यूल करा';

  @override
  String get peopleNoContactTransactions =>
      'या संपर्कासाठी अद्याप कोणतेही व्यवहार नोंदवलेले नाहीत.';

  @override
  String get peopleTransactionLogged => 'व्यवहार यशस्वीरित्या नोंदवला.';

  @override
  String get peopleTransactionDeleted => 'व्यवहार हटवला.';

  @override
  String get peopleDeleteTransactionTooltip => 'व्यवहार हटवा';

  @override
  String get peopleFailedLoadRecords => 'नोंदी लोड करण्यात अयशस्वी.';

  @override
  String get peopleFinancialGroupsTitle => 'आर्थिक गट आणि सिंडिकेट';

  @override
  String get peopleFinancialGroupsSubtitle =>
      'सत्यापित @bnxmail.com भागीदारांसह सहयोगी खाती, संयुक्त व्यवसाय पूल आणि क्रेडिट मंडळे.';

  @override
  String get peopleCreateGroup => 'गट तयार करा';

  @override
  String get peopleCreateFirstGroup => 'तुमचा पहिला गट तयार करा';

  @override
  String get peopleUnableLoadGroups => 'आर्थिक गट लोड करता आले नाहीत.';

  @override
  String get peopleNoGroupsTitle => 'अद्याप कोणतेही आर्थिक गट नाहीत';

  @override
  String get peopleNoGroupsDesc =>
      'संयुक्त सिंडिकेट, बचत मंडळ किंवा प्रकल्प खर्च पूल तयार करा. @bnxmail.com पत्त्याद्वारे भागीदारांना आमंत्रित करा.';

  @override
  String get peopleModelSyndicateUpper => 'व्यवसाय सिंडिकेट';

  @override
  String get peopleModelSavingsUpper => 'बचत आणि योगदान पूल';

  @override
  String get peopleModelProjectUpper => 'प्रकल्प खर्च';

  @override
  String get peopleModelLendingUpper => 'कर्ज आणि क्रेडिट मंडळ';

  @override
  String get peopleModelSyndicate => 'व्यवसाय सिंडिकेट';

  @override
  String get peopleModelSavings => 'बचत आणि योगदान पूल';

  @override
  String get peopleModelProject => 'प्रकल्प खर्च';

  @override
  String get peopleModelLending => 'कर्ज आणि क्रेडिट मंडळ';

  @override
  String get peopleCollaborativeGroup => 'सहयोगी आर्थिक गट';

  @override
  String get peopleContributedUpper => 'योगदान';

  @override
  String get peopleOpenLedger => 'खाते उघडा';

  @override
  String peopleGroupCreated(String name) {
    return 'गट \'$name\' तयार केला.';
  }

  @override
  String get peopleGroupDeleted => 'गट हटवला.';

  @override
  String get peopleDeleteGroup => 'गट हटवा';

  @override
  String get peopleBackToGroups => 'गटांकडे परत जा';

  @override
  String get peopleIncomingRequestsTitle => 'येणाऱ्या विनंत्या आणि आमंत्रणे';

  @override
  String get peopleIncomingRequestsSubtitle =>
      'तुमच्या @bnxmail.com पत्त्यावर पाठवलेले संपर्क कनेक्शन आणि आर्थिक गट आमंत्रणे.';

  @override
  String peopleRoleLabel(String role) {
    return 'भूमिका: $role';
  }

  @override
  String get peopleJoinedGroup => 'गटात सामील झाला.';

  @override
  String get peopleRequestAccepted => 'विनंती स्वीकारली.';

  @override
  String get peopleInvitationDeclined => 'आमंत्रण नाकारले.';

  @override
  String get peopleRequestDeclined => 'विनंती नाकारली.';

  @override
  String get peopleJoin => 'सामील व्हा';

  @override
  String get peopleJoinGroup => 'गटात सामील व्हा';

  @override
  String get peopleAccept => 'स्वीकारा';

  @override
  String get peopleDecline => 'नाकारा';

  @override
  String get peopleUnableLoadRequests =>
      'येणाऱ्या विनंत्या लोड करता आल्या नाहीत.';

  @override
  String get peopleNoPendingRequests =>
      'कोणत्याही प्रलंबित संपर्क विनंत्या नाहीत';

  @override
  String get peopleNoPendingRequestsDesc =>
      'जेव्हा कोणी तुमचा @bnxmail.com पत्ता त्यांच्या निर्देशिकेत जोडते, तेव्हा तुम्ही येथे त्यांची कनेक्शन विनंती स्वीकारू किंवा नाकारू शकता.';

  @override
  String get peopleSentLent => 'पाठवले / उसने दिले';

  @override
  String get peopleReceivedBorrowed => 'प्राप्त / उसने घेतले';

  @override
  String get peopleColExecutionDate => 'अंमलबजावणी तारीख';

  @override
  String get peopleColNetworkContact => 'नेटवर्क संपर्क';

  @override
  String get peopleColActivityDesc => 'कृती वर्णन';

  @override
  String get peopleColLedgerFlow => 'खाते प्रवाह';

  @override
  String get peopleSortHighLow => 'जास्त → कमी';

  @override
  String get peopleSortLowHigh => 'कमी → जास्त';

  @override
  String get peopleNoP2pActivities => 'कोणत्याही P2P कृती आढळल्या नाहीत.';

  @override
  String get peopleColDueDate => 'देय तारीख';

  @override
  String get peopleColContact => 'संपर्क';

  @override
  String get peopleColMemo => 'मेमो';

  @override
  String get peopleCompleted => 'पूर्ण';

  @override
  String get peopleZeroPendingAlerts => 'कोणत्याही प्रलंबित सूचना नाहीत.';

  @override
  String get peopleAlertSent => 'परतफेड सूचना पाठवली.';

  @override
  String get peopleSend => 'पाठवा';

  @override
  String get peopleDeleteReminderTooltip => 'स्मरणपत्र हटवा';

  @override
  String get peopleReminderRemoved => 'स्मरणपत्र काढले.';

  @override
  String get peopleMarkPending => 'प्रलंबित चिन्हांकित करा';

  @override
  String get peopleMarkCompleted => 'पूर्ण चिन्हांकित करा';

  @override
  String get peopleAlertMarkedPending => 'सूचना प्रलंबित चिन्हांकित केली.';

  @override
  String get peopleAlertMarkedCompleted => 'सूचना पूर्ण चिन्हांकित केली.';

  @override
  String get peopleUpdateContactTitle => 'पीपल संपर्क अद्यतनित करा';

  @override
  String get peopleEnrollContactTitle => 'नवीन संपर्क नोंदवा';

  @override
  String get peopleEnrollSubtitle =>
      'त्यांच्या सत्यापित @bnxmail.com पत्त्याद्वारे कनेक्ट करा.';

  @override
  String get peopleSelectNetworkRole => 'नेटवर्क भूमिका निवडा';

  @override
  String get peopleFullIdentityNameRequired => 'पूर्ण ओळख नाव *';

  @override
  String get peopleHintIdentityName => 'उदा. कार्तिक';

  @override
  String get peopleNetworkRole => 'नेटवर्क भूमिका';

  @override
  String get peopleNetworkRoleRequired => 'नेटवर्क भूमिका *';

  @override
  String get peopleCompanyLabel => 'कंपनी लेबल';

  @override
  String get peopleHintCompany => 'उदा. डंडर मिफ्लिन';

  @override
  String get peoplePhoneContactRequired => 'फोन संपर्क *';

  @override
  String get peopleEmailBnxRequired => 'ई-मेल पत्ता (bnxmail) *';

  @override
  String get peopleOnlyBnxAcceptedNote =>
      'केवळ @bnxmail.com स्वीकारले जाते. मंजुरीसाठी विनंती पाठवली जाईल.';

  @override
  String get peopleCreateContactNode => 'संपर्क नोड तयार करा';

  @override
  String get peopleRoleFriend => 'मित्र';

  @override
  String get peopleRoleFamily => 'कुटुंब';

  @override
  String get peopleRoleColleague => 'सहकारी';

  @override
  String get peopleRoleBusinessPartner => 'व्यवसाय भागीदार';

  @override
  String get peopleRoleClient => 'ग्राहक';

  @override
  String get peopleRoleVendor => 'विक्रेता';

  @override
  String get peopleRoleOthersCustom => 'इतर (कस्टम)';

  @override
  String get peopleErrNameRequired => 'पूर्ण नाव आवश्यक आहे';

  @override
  String get peopleErrNameMin => 'नाव किमान २ अक्षरांचे असावे';

  @override
  String get peopleErrPhoneRequired => 'मोबाइल क्रमांक आवश्यक आहे';

  @override
  String get peopleErrPhoneInvalid => 'वैध फोन क्रमांक प्रविष्ट करा';

  @override
  String get peopleErrEmailRequired => 'ई-मेल (@bnxmail.com) पत्ता आवश्यक आहे';

  @override
  String get peopleErrEmailBnx =>
      'केवळ @bnxmail.com स्वीकारले जाते (उदा. name@bnxmail.com)';

  @override
  String get peopleErrSaveContact =>
      'संपर्क जतन करण्यात अयशस्वी. कृपया पुन्हा प्रयत्न करा.';

  @override
  String get peopleErrAccountChanged =>
      'सक्रिय खाते बदलले आहे. सुरू ठेवण्यासाठी हा फॉर्म पुन्हा उघडा.';

  @override
  String get peopleNewFinancialGroup => 'नवीन आर्थिक गट';

  @override
  String get peopleNewGroupSubtitle =>
      'सत्यापित @bnxmail.com भागीदारांसह सामायिक सिंडिकेट किंवा पूल तयार करा.';

  @override
  String get peopleCloseDialogTooltip => 'संवाद बंद करा';

  @override
  String get peopleGroupTitleLabel => 'गट शीर्षक';

  @override
  String get peopleHintGroupTitle => 'उदा. Q4 इन्व्हेंटरी सिंडिकेट';

  @override
  String get peopleDescPurposeLabel => 'वर्णन आणि उद्देश';

  @override
  String get peopleHintDescPurpose =>
      'भांडवल उद्दिष्टे, खर्च मर्यादा किंवा निपटारा वारंवारता लिहा...';

  @override
  String get peopleGroupFinancialModel => 'गट आर्थिक मॉडेल';

  @override
  String get peopleTargetPoolOptional => 'लक्ष्य पूल रक्कम (ऐच्छिक)';

  @override
  String get peopleInviteGroupPartners =>
      'गट भागीदारांना आमंत्रित करा (केवळ @bnxmail.com)';

  @override
  String get peopleHintPartnerName => 'नाव';

  @override
  String get peopleAdd => 'जोडा';

  @override
  String get peoplePartnerInviteNote =>
      'भागीदारांना त्यांच्या @bnxmail.com पत्त्यावर आमंत्रण मिळेल.';

  @override
  String get peopleCreateGroupSendInvites => 'गट तयार करा आणि आमंत्रणे पाठवा';

  @override
  String get peopleRoleMember => 'सदस्य';

  @override
  String get peopleRoleAdmin => 'प्रशासक';

  @override
  String get peopleRoleViewer => 'दर्शक';

  @override
  String get peopleErrValidBnx => 'वैध @bnxmail.com पत्ता प्रविष्ट करा.';

  @override
  String get peopleErrPartnerAdded => 'भागीदार आधीच जोडला आहे.';

  @override
  String get peopleErrGroupNameMin => 'गटाचे नाव किमान २ अक्षरांचे असावे';

  @override
  String get peopleErrCreateGroup =>
      'आर्थिक गट तयार करण्यात अयशस्वी. कृपया पुन्हा प्रयत्न करा.';

  @override
  String get peopleShareSummaryTooltip => 'सारांश शेअर करा';

  @override
  String get peopleLedgerSummaryCopied => 'खाते सारांश क्लिपबोर्डवर कॉपी केला.';

  @override
  String get peopleConsolidatedLedgerUpper => 'एकत्रित खाते स्थिती';

  @override
  String get peopleDirectLedgerUpper => 'थेट खाते क्रियाकलाप';

  @override
  String get peopleSearchEntriesHint => 'नोंदी शोधा...';

  @override
  String get peopleZeroFinancialAssets => 'कोणत्याही आर्थिक नोंदी नाहीत.';

  @override
  String get peopleLent => 'उसने दिले';

  @override
  String get peopleBorrowed => 'उसने घेतले';

  @override
  String get peopleLentUpper => 'उसने दिले';

  @override
  String get peopleBorrowedUpper => 'उसने घेतले';

  @override
  String get peopleEditEntryTooltip => 'नोंद संपादित करा';

  @override
  String get peopleDeleteEntryTooltip => 'नोंद हटवा';

  @override
  String get peopleMaturityDueAlertsUpper => 'मुदतपूर्ती सूचना';

  @override
  String get peopleAllAccountsCleared => 'सर्व खाती साफ आहेत.';

  @override
  String get peopleMaturityReminder => 'मुदतपूर्ती स्मरणपत्र';

  @override
  String get peopleEditAlarmTooltip => 'अलार्म संपादित करा';

  @override
  String get peopleDeleteAlarmTooltip => 'अलार्म हटवा';

  @override
  String get peopleEditEntryUpper => 'नोंद संपादित करा';

  @override
  String get peopleLogNewEntryUpper => 'नवीन नोंद करा';

  @override
  String get peopleDirectionUpper => 'दिशा';

  @override
  String get peopleILentMoney => 'मी पैसे उसने दिले (+)';

  @override
  String get peopleIBorrowedMoney => 'मी पैसे उसने घेतले (-)';

  @override
  String get peopleDateUpper => 'तारीख';

  @override
  String get peopleMemoNarrativeUpper => 'मेमो / तपशील';

  @override
  String get peopleHintRegistryNote => 'नोंदवही टीप...';

  @override
  String get peopleUpdateEntry => 'नोंद अद्यतनित करा';

  @override
  String get peopleSubmitEntry => 'नोंद सबमिट करा';

  @override
  String get peopleEditMaturityAlarmUpper => 'मुदतपूर्ती अलार्म संपादित करा';

  @override
  String get peopleSetMaturityAlarmUpper => 'मुदतपूर्ती अलार्म सेट करा';

  @override
  String get peoplePurposeDetailsUpper => 'उद्देश / तपशील';

  @override
  String get peopleHintHandloanDate => 'उदा. हातउसन परतफेड तारीख';

  @override
  String get peopleDueMaturityUpper => 'देय मुदतपूर्ती';

  @override
  String get peopleUpdateAlarm => 'अलार्म अद्यतनित करा';

  @override
  String get peopleEnableAlarm => 'अलार्म सक्षम करा';

  @override
  String get peopleCancelEntry => 'नोंद रद्द करा';

  @override
  String get peopleCancelAlarm => 'अलार्म रद्द करा';

  @override
  String get peopleRecordTransaction => 'व्यवहार नोंदवा';

  @override
  String get peopleSetMaturityDue => 'मुदतपूर्ती सेट करा';

  @override
  String get peopleErrAmountPositive =>
      '० पेक्षा जास्त वैध रक्कम प्रविष्ट करा.';

  @override
  String get peopleErrAlarmPurpose => 'अलार्मसाठी उद्देश / तपशील प्रविष्ट करा.';

  @override
  String get peopleErrExpectedAmount => 'वैध अपेक्षित रक्कम प्रविष्ट करा.';

  @override
  String get peopleTxUpdated => 'व्यवहार अद्यतनित केला.';

  @override
  String get peopleTxRecorded => 'व्यवहार नोंदवला.';

  @override
  String get peopleAlarmUpdated => 'मुदतपूर्ती अलार्म अद्यतनित केला.';

  @override
  String get peopleAlarmEnabled => 'मुदतपूर्ती अलार्म सक्षम केला.';

  @override
  String get peopleAlarmRemoved => 'मुदतपूर्ती अलार्म काढला.';

  @override
  String get peopleLogP2pTitle => 'P2P व्यवहार नोंदवा';

  @override
  String get peopleLogP2pSubtitle =>
      'पीपल संपर्कासह दिलेले किंवा घेतलेले पैसे नोंदवा.';

  @override
  String get peopleTargetContactRequired => 'लक्ष्य संपर्क *';

  @override
  String get peopleSelectAccountChooseContact =>
      'संपर्क निवडण्यासाठी खाते निवडा.';

  @override
  String get peopleUnableLoadContacts => 'संपर्क लोड करता आले नाहीत.';

  @override
  String get peopleNoContactsFirst =>
      'कोणतेही संपर्क आढळले नाहीत. प्रथम पीपल संपर्क जोडा.';

  @override
  String get peopleSelectContactHint => 'संपर्क निवडा...';

  @override
  String get peopleDirectionRequired => 'व्यवहार दिशा *';

  @override
  String get peopleIGaveLent => 'मी दिले / उसने दिले';

  @override
  String get peopleIGotReceived => 'मला मिळाले / घेतले';

  @override
  String get peopleDateRequired => 'तारीख *';

  @override
  String get peopleNotesDescription => 'टीपा / वर्णन';

  @override
  String get peopleHintLunchSplit =>
      'उदा. जेवणाचे विभाजन किंवा मैत्रीपूर्ण कर्ज';

  @override
  String get peopleSaveTransaction => 'व्यवहार जतन करा';

  @override
  String get peopleErrSelectValidContact =>
      'तुमच्या पीपल निर्देशिकेतून वैध संपर्क निवडा';

  @override
  String get peopleErrAmountExceeds => 'रक्कम कमाल मर्यादेपेक्षा जास्त आहे';

  @override
  String get peopleErrLogTxFailed =>
      'व्यवहार नोंदवण्यात अयशस्वी. कृपया पुन्हा प्रयत्न करा.';

  @override
  String get peopleScheduleReturnReminder => 'परतफेड स्मरणपत्र शेड्यूल करा';

  @override
  String get peopleMemoLabelRequired => 'मेमो लेबल / टीप *';

  @override
  String get peopleHintFollowUpAdvance => 'उदा. आगाऊ रकमेचा पाठपुरावा';

  @override
  String get peopleMaturityDueDateRequired => 'मुदतपूर्ती / देय तारीख *';

  @override
  String get peopleErrEnterMemo => 'स्मरणपत्र मेमो किंवा टीप प्रविष्ट करा';

  @override
  String get peopleReminderScheduled =>
      'परतफेड सूचना यशस्वीरित्या शेड्यूल केली.';

  @override
  String get peopleErrScheduleReminder =>
      'स्मरणपत्र शेड्यूल करण्यात अयशस्वी. कृपया पुन्हा प्रयत्न करा.';

  @override
  String get peopleSyndicateUpper => 'सिंडिकेट';

  @override
  String get peopleRecordEntry => 'नोंद करा';

  @override
  String get peopleInviteMember => 'सदस्य आमंत्रित करा';

  @override
  String get peopleNetBalancesOverview => 'निव्वळ शिल्लक आणि सारांश';

  @override
  String get peopleTotalContributedUpper => 'एकूण योगदान';

  @override
  String get peopleNetFundInHandUpper => 'हातातील निव्वळ निधी';

  @override
  String get peopleTargetPoolUpper => 'लक्ष्य पूल';

  @override
  String get peopleOpenPool => 'खुला पूल';

  @override
  String get peopleToGivePrivateUpper => 'द्यायचे (खाजगी)';

  @override
  String get peopleOnlyYou => 'फक्त तुम्ही';

  @override
  String get peopleMemberPositionsTitle => 'सदस्यांची आर्थिक स्थिती आणि थकबाकी';

  @override
  String get peopleNoMembersInvite =>
      'अद्याप कोणतेही सदस्य नाहीत. @bnxmail.com वापरून भागीदारांना आमंत्रित करा.';

  @override
  String get peopleColMember => 'सदस्य';

  @override
  String get peopleColRoleStatus => 'भूमिका / स्थिती';

  @override
  String get peopleColTotalPaid => 'एकूण भरलेले';

  @override
  String get peopleColContributed => 'योगदान';

  @override
  String get peopleColOwed => 'देणे';

  @override
  String get peopleColNetBalance => 'निव्वळ शिल्लक';

  @override
  String get peopleColMoneyToGive => 'द्यायचे पैसे';

  @override
  String get peopleEditNote => 'टीप संपादित करा';

  @override
  String get peopleSharedEntriesTitle => 'सामायिक आर्थिक नोंदी';

  @override
  String get peopleNoGroupTxYet =>
      'अद्याप कोणतेही आर्थिक व्यवहार नोंदवलेले नाहीत. योगदान, खर्च किंवा निपटारा नोंदवण्यासाठी \"नोंद करा\" वर क्लिक करा.';

  @override
  String get peopleGroupEntry => 'गट नोंद';

  @override
  String get peopleGroupGovernanceTitle => 'गट प्रशासन आणि सहभागी';

  @override
  String get peopleInvitePartner => 'भागीदार आमंत्रित करा';

  @override
  String get peopleMyPrivateNote => 'माझी खाजगी टीप (फक्त माझ्यासाठी)';

  @override
  String get peopleAddNoteToGive => '+ देण्यासाठी टीप';

  @override
  String get peopleNoPrivateCommitment =>
      'अद्याप कोणतीही खाजगी बांधिलकी सेट केलेली नाही';

  @override
  String get peoplePendingInvite => 'प्रलंबित आमंत्रण';

  @override
  String get peopleActiveMember => 'सक्रिय सदस्य';

  @override
  String get peopleRemove => 'काढा';

  @override
  String get peopleMemberRemoved => 'सदस्य काढला.';

  @override
  String get peopleGroupTxDeleted => 'गट व्यवहार हटवला.';

  @override
  String get peoplePrivateNoteSaved =>
      'खाजगी टीप जतन केली (फक्त तुम्हाला दिसेल).';

  @override
  String get peoplePrivateNoteDeleted => 'खाजगी टीप हटवली.';

  @override
  String get peopleGroupTxAdded => 'गट व्यवहार जोडला.';

  @override
  String get peopleRecordGroupTx => 'गट व्यवहार नोंदवा';

  @override
  String get peopleTitleDescRequired => 'शीर्षक / वर्णन *';

  @override
  String get peopleHintSupplierBatch =>
      'उदा. पुरवठादार बॅच पेमेंट किंवा प्रारंभिक भांडवल';

  @override
  String get peopleSaveEntry => 'नोंद जतन करा';

  @override
  String get peopleEntryType => 'नोंद प्रकार';

  @override
  String get peopleEntryGroupExpense => 'गट खर्च';

  @override
  String get peopleEntryMemberDeposit => 'सदस्य ठेव';

  @override
  String get peopleEntryMemberLoan => 'सदस्य कर्ज';

  @override
  String get peopleEntrySettlement => 'निपटारा';

  @override
  String get peopleErrTitleDescRequired => 'शीर्षक / वर्णन आवश्यक आहे.';

  @override
  String get peopleErrSaveEntry => 'नोंद जतन करण्यात अयशस्वी.';

  @override
  String get peopleInvitePartnerToGroup => 'गटात भागीदार आमंत्रित करा';

  @override
  String get peoplePartnerName => 'भागीदाराचे नाव';

  @override
  String get peopleHintRamesh => 'उदा. रमेश पटेल';

  @override
  String get peoplePartnerBnxEmailRequired => 'भागीदार @bnxmail.com ईमेल *';

  @override
  String get peopleOnlyOfficialBnx =>
      'फक्त अधिकृत @bnxmail.com खात्यांनाच आर्थिक आमंत्रणे मिळू शकतात';

  @override
  String get peopleAssignedAccessRole => 'नेमलेली प्रवेश भूमिका';

  @override
  String get peopleDispatchInvitation => 'आमंत्रण पाठवा';

  @override
  String get peopleRoleMemberDesc =>
      'सदस्य (खाते पाहू शकतात आणि योगदान देऊ शकतात)';

  @override
  String get peopleRoleManagerDesc =>
      'व्यवस्थापक (व्यवहार नोंदवू आणि संपादित करू शकतात)';

  @override
  String get peopleRoleAuditorDesc =>
      'लेखापरीक्षक (फक्त वाचनीय आर्थिक लेखापरीक्षक)';

  @override
  String get peoplePrivateMemberNote => 'खाजगी सदस्य टीप';

  @override
  String get peopleOnlyVisibleToYou => 'फक्त तुम्हाला दिसेल';

  @override
  String get peopleTargetMemberUpper => 'लक्ष्य सदस्य';

  @override
  String get peopleHowMuchGive => 'तुम्ही किती पैसे द्याल? ';

  @override
  String get peoplePrivateMemoOptional => 'खाजगी मेमो / कारण (ऐच्छिक)';

  @override
  String get peopleHintRawMaterials =>
      'उदा. कच्च्या मालाच्या वाट्यासाठी, पुढील मंगळवारी निकाली काढले जाईल...';

  @override
  String get peoplePrivateNotePrivacy =>
      'ही टीप आणि रक्कम इतर कोणत्याही गट सदस्याला किंवा प्रशासकाला कधीही दिसणार नाही.';

  @override
  String get peopleSavePrivateNote => 'खाजगी टीप जतन करा';

  @override
  String peopleMaturesDate(String date) {
    return 'परिपक्वता: $date';
  }

  @override
  String peopleFilterColumnTooltip(String column) {
    return '$column फिल्टर करा';
  }

  @override
  String get peopleNoMatchingContacts => 'जुळणारे संपर्क आढळले नाहीत.';

  @override
  String get peopleTotalExpensesUpper => 'एकूण खर्च';

  @override
  String peopleContactPinned(String name) {
    return '$name शीर्षस्थानी पिन केले.';
  }

  @override
  String peopleMembersCount(int count) {
    return 'सदस्य ($count)';
  }

  @override
  String peopleTransactionsCount(int count) {
    return 'व्यवहार ($count)';
  }

  @override
  String get peopleAmountUpper => 'रक्कम (₹)';

  @override
  String get peoplePayableUpper => 'देणे बाकी';

  @override
  String peoplePendingCountParen(int count) {
    return '($count प्रलंबित)';
  }

  @override
  String peopleContactUnpinned(String name) {
    return '$name अनपिन केले.';
  }

  @override
  String peopleContactConnectionsCount(int count) {
    return 'संपर्क जोडण्या ($count)';
  }

  @override
  String peopleInvitedBy(String name) {
    return '$name यांनी आमंत्रित केले';
  }

  @override
  String peopleInvitationSentTo(String email) {
    return '$email ला आमंत्रण पाठवले.';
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
    return 'प्रलंबित आमंत्रणे ($count)';
  }

  @override
  String get peopleExpectedUpper => 'अपेक्षित (₹)';

  @override
  String peopleReviewAllCount(int count) {
    return 'सर्व तपासा ($count)';
  }

  @override
  String peoplePoolGoal(String amount) {
    return 'पूल ध्येय: $amount';
  }

  @override
  String get peopleClaimCapRequired => 'दावा मर्यादा (₹) *';

  @override
  String get peopleReceivableUpper => 'येणे बाकी';

  @override
  String peopleCollectedPercent(int percent) {
    return '$percent% गोळा';
  }

  @override
  String peopleGroupInvitesCount(int count) {
    return 'आर्थिक गट आमंत्रणे ($count)';
  }

  @override
  String get txnTotalOutflowUpper => 'एकूण जावक (खर्च)';

  @override
  String txnCustomerPaymentRecorded(String amount) {
    return 'ग्राहक पेमेंट नोंदवले ($amount).';
  }

  @override
  String txnSupplierPaymentRecorded(String amount) {
    return 'पुरवठादार पेमेंट नोंदवले ($amount).';
  }

  @override
  String get txnEndpointUnavailable =>
      'या विभागासाठी बॅकएंड एंडपॉइंट उपलब्ध नाही.';

  @override
  String get txnDisburseSupplierFunds => 'पुरवठादार निधी वितरित करा';

  @override
  String get txnSubmitting => 'सबमिट करत आहे...';

  @override
  String get txnAddTransaction => 'व्यवहार जोडा';

  @override
  String get txnColInvoiceLinked => 'लिंक केलेला इनव्हॉइस';

  @override
  String get txnColDueDate => 'देय तारीख';

  @override
  String get txnNoCustomerReceiptsDesc =>
      'या खात्यासाठी कोणतीही ग्राहक पेमेंट पावती नाही.';

  @override
  String get txnReceivePaymentDesc => 'ग्राहकाकडून मिळालेले पैसे नोंदवा';

  @override
  String get txnFailed => 'अयशस्वी';

  @override
  String get txnColCustomerName => 'ग्राहकाचे नाव';

  @override
  String get txnTabIncomeInflow => 'उत्पन्न (आवक)';

  @override
  String get txnRegistersUnavailableTitle => 'बँक आणि रोख नोंदवही अनुपलब्ध';

  @override
  String get txnOutflow => 'जावक';

  @override
  String get txnNoOverdueReceivablesDesc =>
      'या खात्यासाठी कोणतीही थकीत येणी आढळली नाहीत.';

  @override
  String get txnAddTransactionLower => 'व्यवहार जोडा';

  @override
  String get txnSupplierIdLabel => 'पुरवठादार आयडी';

  @override
  String txnNoTxMatchQuery(String query) {
    return '\"$query\" शी जुळणारे कोणतेही व्यवहार नाहीत.';
  }

  @override
  String get txnPaidAmountOutflowLabel => 'भरलेली रक्कम (जावक, ₹)';

  @override
  String get txnAvailableBalancesUpper => 'उपलब्ध शिल्लक';

  @override
  String get txnEnterIdHint => 'तुमच्या नोंदींमधून आयडी प्रविष्ट करा';

  @override
  String get txnOverdueUnavailableTitle => 'थकीत स्मरणपत्रे अनुपलब्ध';

  @override
  String get txnErrSelectSupportedMode => 'समर्थित पेमेंट पद्धत निवडा.';

  @override
  String get txnColSupplier => 'पुरवठादार';

  @override
  String get txnSelectSupplierLabel => 'पुरवठादार निवडा';

  @override
  String get txnUnableLoadRecords => 'नोंदी लोड करण्यात अक्षम';

  @override
  String get txnNoRegistersDesc =>
      'पेमेंट अहवालात या खात्यासाठी कोणतीही नोंदवही नाही.';

  @override
  String get txnRequestFailed => 'विनंती अयशस्वी.';

  @override
  String get txnPaidAmountReceiptLabel => 'मिळालेली रक्कम (पावती, ₹)';

  @override
  String get txnDisbursementModeLabel => 'वितरण पद्धत';

  @override
  String get txnFailedLoadDirectory => 'निर्देशिका लोड करण्यात अयशस्वी.';

  @override
  String get txnSearchTransactionsTooltip => 'व्यवहार शोधा';

  @override
  String get txnRegistersUnavailableDesc =>
      'बँक किंवा रोख नोंदवही शिल्लक लोड करण्यासाठी बॅकएंड एंडपॉइंट उपलब्ध नाही.';

  @override
  String get txnReadOnly => 'फक्त वाचनीय';

  @override
  String get txnRecordSupplierDisbursement => 'पुरवठादार वितरण नोंदवा';

  @override
  String get txnSelectAccountViewRecords =>
      'पेमेंट नोंदी पाहण्यापूर्वी खाते निवडा किंवा साइन इन करा.';

  @override
  String get txnColPaidAmount => 'भरलेली रक्कम';

  @override
  String get txnSubtitle =>
      'तुमच्या सर्व पैशांच्या नोंदी, उत्पन्न, खर्च आणि खाती नोंदवा आणि ट्रॅक करा.';

  @override
  String get txnNoMatchingRecords => 'जुळणाऱ्या नोंदी नाहीत';

  @override
  String get txnNoSupplierPaymentsDesc =>
      'या खात्यासाठी कोणतीही पुरवठादार पेमेंट नोंद नाही.';

  @override
  String get txnNoSupplierPayments => 'कोणतीही पुरवठादार पेमेंट आढळली नाहीत.';

  @override
  String get txnNoRegistersTitle => 'कोणतीही बँक किंवा रोख नोंदवही नाही';

  @override
  String get txnLiveUpper => 'लाइव्ह';

  @override
  String get txnNoCustomerReceipts =>
      'कोणत्याही ग्राहक पेमेंट पावत्या आढळल्या नाहीत.';

  @override
  String get txnTitle => 'व्यवहार';

  @override
  String get txnLoadingSemantics => 'व्यवहार लोड होत आहेत';

  @override
  String get txnReadOnlyTooltip => 'बॅकएंड करारात स्मरणपत्र कृती उपलब्ध नाहीत';

  @override
  String get txnCashUpper => 'रोख';

  @override
  String get txnClearSearchTooltip => 'शोध साफ करा';

  @override
  String get txnSearchRecordsHint => 'नोंदी शोधा';

  @override
  String get txnErrValidPositiveAmount => 'वैध धन रक्कम प्रविष्ट करा.';

  @override
  String get txnNoSuppliersForAccount =>
      'या खात्यासाठी कोणताही पुरवठादार आढळला नाही';

  @override
  String get txnSelectCustomerLabel => 'ग्राहक निवडा';

  @override
  String get txnRecordCustomerPayment => 'ग्राहक पेमेंट नोंदवा';

  @override
  String get txnCustomerRecordsUnavailable => 'ग्राहक उत्पन्न नोंदी अनुपलब्ध';

  @override
  String get txnCustomerIdLabel => 'ग्राहक आयडी';

  @override
  String get txnTabBankCashRegisters => 'बँक आणि रोख नोंदवही';

  @override
  String get txnPaymentFallback => 'पेमेंट';

  @override
  String get txnErrSelectValidSupplier => 'वैध पुरवठादार निवडा.';

  @override
  String get txnColOverduePeriod => 'थकीत कालावधी';

  @override
  String txnAccountPrefix(String account) {
    return 'खाते: $account';
  }

  @override
  String get txnColOverdueBalance => 'थकीत शिल्लक';

  @override
  String get txnCloseSearchTooltip => 'शोध बंद करा';

  @override
  String get txnSelectAccountViewRegisters =>
      'बँक आणि रोख नोंदवही पाहण्यासाठी खाते निवडा.';

  @override
  String txnMissingBackendContract(String contract) {
    return 'गहाळ बॅकएंड करार: $contract';
  }

  @override
  String get txnChooseCustomerHint => 'ग्राहक निवडा';

  @override
  String get txnCouldNotLoadRecorded => 'नोंदवलेले व्यवहार लोड होऊ शकले नाहीत.';

  @override
  String txnOfTotal(String total) {
    return '$total पैकी';
  }

  @override
  String get txnTabOverdueReminders => 'थकीत स्मरणपत्रे';

  @override
  String get txnInflow => 'आवक';

  @override
  String txnErrAmountExceedsMax(String max) {
    return 'रक्कम $max पेक्षा जास्त असू शकत नाही';
  }

  @override
  String get txnColOriginalAmount => 'मूळ रक्कम';

  @override
  String get txnErrFixHighlightedFields =>
      'कृपया हायलाइट केलेली फील्ड दुरुस्त करा.';

  @override
  String get txnOverdueCardTitle => 'थकीत ग्राहक खाते स्मरणपत्रे (myBillBook)';

  @override
  String txnAccountNo(String number) {
    return 'खाते क्रमांक: $number';
  }

  @override
  String get txnFailedLoadReports => 'पेमेंट अहवाल लोड करण्यात अयशस्वी.';

  @override
  String get txnTotalInflowUpper => 'एकूण आवक (उत्पन्न)';

  @override
  String get txnLoadingDirectory => 'पडताळलेली निर्देशिका लोड होत आहे...';

  @override
  String get txnPaySupplierDesc => 'पुरवठादाराला केलेले पेमेंट नोंदवा';

  @override
  String get txnColDate => 'तारीख';

  @override
  String get txnDirectoryUnavailableHelper =>
      'निर्देशिका शोध उपलब्ध नाही. सबमिट करण्यापूर्वी आयडी तपासा.';

  @override
  String get txnReceivePayment => 'पेमेंट स्वीकारा';

  @override
  String get txnColMode => 'पद्धत';

  @override
  String get txnColInvoiceLinkedId => 'लिंक केलेला इनव्हॉइस आयडी';

  @override
  String get txnErrSelectValidCustomer => 'वैध ग्राहक निवडा.';

  @override
  String get txnColReceiptId => 'पावती आयडी';

  @override
  String get txnPaymentModeLabel => 'पेमेंट पद्धत';

  @override
  String get txnColCustomer => 'ग्राहक';

  @override
  String get txnChooseSupplierHint => 'पुरवठादार निवडा';

  @override
  String get txnAvailable => 'उपलब्ध';

  @override
  String get txnRetryTransactions => 'व्यवहार पुन्हा प्रयत्न करा';

  @override
  String get txnColReconciliation => 'जुळवणी';

  @override
  String get txnCurrentBalance => 'सध्याची शिल्लक:';

  @override
  String get txnNoCustomersForAccount =>
      'या खात्यासाठी कोणताही ग्राहक आढळला नाही';

  @override
  String get txnTabExpensesOutflow => 'खर्च (जावक)';

  @override
  String get txnErrEnterValidSupplierId => 'वैध पुरवठादार आयडी प्रविष्ट करा.';

  @override
  String get txnSelectAccountBanner =>
      'पेमेंट अहवाल लोड करण्यासाठी आणि व्यवहार नोंदवण्यासाठी खाते निवडा.';

  @override
  String get txnSupplierRecordsUnavailable => 'पुरवठादार खर्च नोंदी अनुपलब्ध';

  @override
  String get txnErrSubmitPayment =>
      'सध्या पेमेंट सबमिट करता येत नाही. कृपया पुन्हा प्रयत्न करा.';

  @override
  String get txnNoOverdueReminders => 'कोणतीही थकीत स्मरणपत्रे आढळली नाहीत.';

  @override
  String get txnNetCashBalanceUpper => 'निव्वळ रोख शिल्लक';

  @override
  String get txnColActions => 'कृती';

  @override
  String get txnPaySupplier => 'पुरवठादाराला पैसे द्या';

  @override
  String get txnColReference => 'संदर्भ';

  @override
  String get txnSelectAccountToRecord => 'पेमेंट नोंदवण्यासाठी खाते निवडा.';

  @override
  String get txnSelectAccountShort => 'खाते निवडा';

  @override
  String get txnErrEnterValidCustomerId => 'वैध ग्राहक आयडी प्रविष्ट करा.';

  @override
  String get txnColReminderStatus => 'स्मरणपत्र स्थिती';

  @override
  String get txnFinalizePaymentCollection => 'पेमेंट संकलन अंतिम करा';

  @override
  String get txnEngineBannerUpper => 'पेमेंट आणि रोख प्रवाह इंजिन';

  @override
  String get segFilterTargetMet => 'लक्ष्य पूर्ण झाले';

  @override
  String get segSelectAccountBody =>
      'विभागलेले लक्ष्य वॉलेट्स लोड आणि व्यवस्थापित करण्यासाठी वरच्या बारमध्ये सक्रिय खाते निवडा.';

  @override
  String segWalletCreated(String name) {
    return 'वॉलेट \'$name\' तयार केले.';
  }

  @override
  String get segEmptyWalletsDesc =>
      'वेगळे उद्देश-आधारित बकेट सेटअप करा! उदाहरणार्थ, भविष्यातील उपकरणे, स्टेशनरी किंवा कर ठेवींसाठी निधी राखीव ठेवा.';

  @override
  String get segFilterInProgress => 'प्रगतीपथावर';

  @override
  String get segTargetAmountUpper => 'लक्ष्य रक्कम (₹)';

  @override
  String get segNoSegregatedWallets => 'विभागलेले वॉलेट्स नाहीत';

  @override
  String get segErrEnterPurposeItem => 'उद्देश किंवा वस्तूचे नाव प्रविष्ट करा.';

  @override
  String get segFailedLoadWallets => 'विभागलेले वॉलेट्स लोड करण्यात अयशस्वी.';

  @override
  String get segDescriptionOptionalUpper => 'वर्णन (ऐच्छिक)';

  @override
  String get segNoMatchingWallets => 'जुळणारे वॉलेट्स नाहीत';

  @override
  String get segWalletUpdated => 'वॉलेट अपडेट केले.';

  @override
  String get segSetupPurposeWallet => 'उद्देश वॉलेट सेटअप करा';

  @override
  String get segCloseWalletSearchTooltip => 'वॉलेट शोध बंद करा';

  @override
  String get segSavedAllocated => 'वाटप केलेली बचत';

  @override
  String get segFailedDeleteWallet => 'वॉलेट हटवण्यात अयशस्वी.';

  @override
  String get segTargetAccomplishmentUpper => 'लक्ष्य प्राप्ती';

  @override
  String segWalletsCount(int count) {
    return '$count वॉलेट्स';
  }

  @override
  String get segErrValidTargetAmount =>
      '₹0 पेक्षा जास्त वैध लक्ष्य रक्कम प्रविष्ट करा.';

  @override
  String segFundsAddedTo(String name) {
    return '$name मध्ये निधी जोडला.';
  }

  @override
  String segClaimedFromSuccess(String name, String amount) {
    return '$name मधून $amount प्राप्त केले.';
  }

  @override
  String get segSetupTargetWallet => 'लक्ष्य वॉलेट सेटअप करा';

  @override
  String get segNoAllocatedFunds =>
      'दावा करण्यासाठी कोणताही वाटप केलेला निधी नाही.';

  @override
  String get segLocked => 'लॉक केलेले';

  @override
  String segClaimGoalConfirm(String name, String amount) {
    return '\"$name\" मधून $amount तुमच्या सामान्य शिल्लकीत परत घ्यायचे का?';
  }

  @override
  String get segClaimGoalTitle => 'लक्ष्य निधीचा दावा करायचा का?';

  @override
  String get segAllocationLedger => 'वाटप खातेवही';

  @override
  String get segFailedUpdateWallet => 'वॉलेट अपडेट करण्यात अयशस्वी.';

  @override
  String segTargetDateMet(String date) {
    return 'लक्ष्य तारीख: $date · लक्ष्य पूर्ण झाले';
  }

  @override
  String get segActivateIsolatedContainer => 'वेगळा कंटेनर सक्रिय करा';

  @override
  String get segEditWallet => 'वॉलेट संपादित करा';

  @override
  String get segAddCash => 'रोख जोडा';

  @override
  String get segTargetWalletsActive => 'सक्रिय लक्ष्य वॉलेट्स';

  @override
  String segWalletDeleted(String name) {
    return 'वॉलेट \'$name\' हटवले.';
  }

  @override
  String get segUnableLoadHistory => 'वाटप इतिहास लोड करण्यात अक्षम.';

  @override
  String get segTargetCapAmountUpper => 'लक्ष्य कमाल रक्कम (INR)';

  @override
  String segTargetDateDueToday(String date) {
    return 'लक्ष्य तारीख: $date · आज देय';
  }

  @override
  String get segGoalCompletionTarget => 'लक्ष्य पूर्णता ध्येय';

  @override
  String get segTransferredFromStandard =>
      'सामान्य शिल्लकीतून पैसे हस्तांतरित केले जातात.';

  @override
  String get segTreasuryActiveUpper => 'कोषागार सक्रिय';

  @override
  String get segExecutePush => 'हस्तांतरण करा';

  @override
  String get segTargetDateExpiryUpper => 'लक्ष्य तारीख (समाप्ती तारीख)';

  @override
  String get segRecorded => 'नोंदवले';

  @override
  String get segTitle => 'विभागणी वॉलेट्स';

  @override
  String get segEditGoalWallet => 'लक्ष्य वॉलेट संपादित करा';

  @override
  String get segErrEnterWalletName => 'वॉलेटचे नाव प्रविष्ट करा.';

  @override
  String get segTotalIsolatedFunds => 'एकूण वेगळा केलेला निधी';

  @override
  String get segBadgeTargetMetUpper => '🎯 लक्ष्य पूर्ण';

  @override
  String get segBadgeGrowingUpper => '🌱 वाढत आहे';

  @override
  String get segNoAllocationsYet => 'अद्याप कोणतेही वाटप नोंदवलेले नाही.';

  @override
  String segSavedProgress(String saved, String target) {
    return 'बचत: $saved / $target';
  }

  @override
  String get segTotalIsolated => 'एकूण वेगळे केलेले';

  @override
  String get segClaimGoalBtn => 'लक्ष्य दावा करा!';

  @override
  String get segErrValidAmountPositive =>
      '₹0 पेक्षा जास्त वैध रक्कम प्रविष्ट करा';

  @override
  String get segDeleteWalletTitle => 'लक्ष्य वॉलेट हटवायचे का?';

  @override
  String get segTargetingWalletUpper => 'लक्ष्य वॉलेट';

  @override
  String get segSubtitle =>
      'विशिष्ट व्यावसायिक गरजांसाठी निधी वेगळा आणि सुरक्षित ठेवण्यासाठी लक्ष्य-आधारित वॉलेट्स तयार करा.';

  @override
  String get segHintBriefRationale => 'या विभागणीचे संक्षिप्त कारण...';

  @override
  String get segPurposeItemNameUpper => 'उद्देश / वस्तूचे नाव';

  @override
  String get segTargetAccomplishment => 'लक्ष्य प्राप्ती';

  @override
  String get segAllocationValueUpper => 'वाटप मूल्य (INR)';

  @override
  String get segSearchWalletsHint => 'उद्देश वॉलेट्स शोधा';

  @override
  String get segHintPurposeItem => 'उदा. ऑफिस प्रिंटर, भविष्यातील स्टॉक';

  @override
  String get segTargetWalletsActiveUpper => 'सक्रिय लक्ष्य वॉलेट्स';

  @override
  String get segErrCreateWallet =>
      'वॉलेट तयार करण्यात अक्षम. कृपया पुन्हा प्रयत्न करा.';

  @override
  String get segFilterAllContainers => 'सर्व कंटेनर्स';

  @override
  String segTargetDateLabel(String date) {
    return 'लक्ष्य तारीख: $date';
  }

  @override
  String segDeleteWalletConfirm(String name) {
    return '\"$name\" हटवायचे का? ही कृती पूर्ववत करता येणार नाही.';
  }

  @override
  String get segErrValidPositiveAmount => 'वैध धन रक्कम प्रविष्ट करा.';

  @override
  String get segSearchWalletsTooltip => 'वॉलेट्स शोधा';

  @override
  String get segEngineBannerUpper => 'उद्देश वॉलेट्स आणि राखीव निधी';

  @override
  String get segFilterClaimed => 'दावा केलेला';

  @override
  String get segChooseTargetDateTooltip => 'लक्ष्य तारीख निवडा';

  @override
  String get segTotalIsolatedFundsUpper => 'एकूण वेगळा केलेला निधी';

  @override
  String get segSelectedWalletUpper => 'निवडलेले वॉलेट';

  @override
  String get segNoWalletsMatchFilter =>
      'या फिल्टरशी जुळणारे कोणतेही वॉलेट नाही.';

  @override
  String get segTargetCeiling => 'लक्ष्य मर्यादा';

  @override
  String get segProcessing => 'प्रक्रिया सुरू आहे...';

  @override
  String get segDescriptiveNotesUpper => 'वर्णनात्मक टिपा';

  @override
  String segTargetDateDaysRemaining(String date, int days) {
    return 'लक्ष्य तारीख: $date · $days दिवस शिल्लक';
  }

  @override
  String get segClaimGoalFailed =>
      'लक्ष्य दावा करण्यात अयशस्वी. कृपया पुन्हा प्रयत्न करा.';

  @override
  String get segTransactionFailed =>
      'व्यवहार अयशस्वी. कृपया पुन्हा प्रयत्न करा.';

  @override
  String get segFundSegregationTitle => 'निधी विभागणी';

  @override
  String get segBadgeClaimedUpper => 'दावा केलेला';

  @override
  String get segWalletNameUpper => 'वॉलेटचे नाव';

  @override
  String get segWalletDetailsTooltip => 'वॉलेट तपशील';

  @override
  String get segGoalCompletionTargetUpper => 'लक्ष्य पूर्णता ध्येय';

  @override
  String get segErrChooseTargetDate => 'लक्ष्य तारीख निवडा.';

  @override
  String get segAllocationHistoryUpper => 'वाटप इतिहास';

  @override
  String get splitPermViewDesc => 'खर्च आणि शिल्लक पाहू शकतात';

  @override
  String splitParticipantsCountUpper(int count) {
    return 'सहभागी ($count)';
  }

  @override
  String get splitDesignatedPermissionUpper => 'नियुक्त प्रवेश परवानगी';

  @override
  String get splitPairSaved => 'पेअर / कंबाइन जतन केले.';

  @override
  String get splitCreateTicketTitle => 'स्प्लिट तिकीट तयार करा';

  @override
  String splitSettledAmount(String amount) {
    return 'सेटल: $amount';
  }

  @override
  String get splitSortRecent => 'अलीकडील';

  @override
  String get splitEditSplitTicket => 'स्प्लिट तिकीट संपादित करा';

  @override
  String get splitUnpinTicket => 'तिकीट अनपिन करा';

  @override
  String get splitErrUpdateTicket => 'तिकीट अपडेट करण्यात अयशस्वी.';

  @override
  String splitRemovedFromTicket(String name) {
    return '$name यांना तिकिटातून काढले.';
  }

  @override
  String splitSettlementsCountUpper(int count) {
    return 'सेटलमेंट्स ($count)';
  }

  @override
  String get splitSupportsFormats =>
      'PNG, JPG, WEBP, किंवा PDF (20MB पर्यंत) समर्थित';

  @override
  String get splitDescriptionLabel => 'वर्णन';

  @override
  String get splitCustomSettlementTitle => 'कस्टम खर्च सेटलमेंट';

  @override
  String get splitPaymentHandlerRequired =>
      'पेमेंट हँडलर (एकत्रित पेमेंट हाताळतो) *';

  @override
  String splitJoinedTitle(String title) {
    return '\"$title\" मध्ये सामील झालात.';
  }

  @override
  String splitPendingCount(int count) {
    return 'प्रलंबित ($count)';
  }

  @override
  String get splitWhoPaid => 'कोणी पैसे दिले?';

  @override
  String get splitSettlementFlowUpper => 'सेटलमेंट प्रवाह';

  @override
  String splitSelectExpensePaidByUpper(String name) {
    return '$name यांनी भरलेला खर्च निवडा';
  }

  @override
  String get splitTotalSpentUpper => 'एकूण खर्च';

  @override
  String get splitDeleteTicket => 'तिकीट हटवा';

  @override
  String splitSearchGroupsHint(int count) {
    return '$count गट, तिकिटे शोधा...';
  }

  @override
  String get splitHintParticipantKarthik => 'सहभागीचे नाव (उदा. कार्तिक)';

  @override
  String get splitIndividualBalancesUpper => 'वैयक्तिक शिल्लक';

  @override
  String get splitErrValidBnxEmail =>
      'वैध @bnxmail.com ईमेल पत्ता प्रविष्ट करा.';

  @override
  String get splitErrPasswordMin4 => 'पासवर्ड किमान ४ वर्णांचा असावा.';

  @override
  String get splitBackToAllTickets => 'सर्व तिकिटांवर परत जा';

  @override
  String get splitSortAmount => 'रक्कम';

  @override
  String get splitInviteShort => '+ आमंत्रित';

  @override
  String get splitFilterSortGroups => 'गट फिल्टर आणि क्रमवारी करा';

  @override
  String get splitSettlementBadge => 'सेटलमेंट';

  @override
  String get splitSearchTicketsHint => 'स्प्लिट तिकिटे शोधा...';

  @override
  String get splitSubtitle =>
      'संयुक्त बिले विभाजित करा, खर्च ट्रॅक करा आणि टीम सदस्यांसह शिल्लक सोपी करा.';

  @override
  String get splitErrSelectHandler => 'पेमेंट हँडलर निवडा.';

  @override
  String get splitLoggedExpensesUpper => 'नोंदवलेले खर्च';

  @override
  String splitRecordedSettlementOf(String amount) {
    return '$amount ची सेटलमेंट नोंदवली.';
  }

  @override
  String get splitSharesAllocationsUpper => 'वाटा वाटप';

  @override
  String get splitCreatorAdmin => 'निर्माता आणि प्रशासक';

  @override
  String get splitHintFamilyCouple => 'उदा. कुटुंब, जोडपे, रूममेट्स';

  @override
  String get splitPairCombineNameOptional => 'पेअर / कंबाइन नाव (ऐच्छिक)';

  @override
  String splitTypeLabel(String type) {
    return '$type विभागणी';
  }

  @override
  String splitMembersCount(int count) {
    return '$count सदस्य';
  }

  @override
  String get splitSortName => 'नाव';

  @override
  String get splitErrPasswordsMismatch => 'पासवर्ड जुळत नाहीत.';

  @override
  String splitTicketCreated(String title) {
    return 'स्प्लिट तिकीट \'$title\' तयार केले.';
  }

  @override
  String splitPinnedCount(int count) {
    return 'पिन केलेले ($count)';
  }

  @override
  String splitChargedPaidLine(String charged, String paid) {
    return 'आकारले $charged, भरले $paid';
  }

  @override
  String get splitSavePairCombine => 'पेअर / कंबाइन जतन करा';

  @override
  String get splitTicketTitleHint => 'तिकीट शीर्षक';

  @override
  String get splitNoActiveTicketsDesc =>
      'सहकाऱ्यांसोबत खर्च ट्रॅक करण्यासाठी नवीन स्प्लिट तिकीट तयार करा.';

  @override
  String get splitFillShareAmount => 'वाटा रक्कम भरा';

  @override
  String get splitErrSelect2Members =>
      'एकत्र करण्यासाठी २ किंवा अधिक सदस्य निवडा.';

  @override
  String get splitSettlementRemoved => 'सेटलमेंट काढली.';

  @override
  String get splitMakeAdmin => 'प्रशासक बनवा';

  @override
  String get splitInviteMemberTitle => 'स्प्लिटमध्ये सदस्याला आमंत्रित करा';

  @override
  String get splitHintRahulSharma => 'उदा. राहुल शर्मा';

  @override
  String get splitCopyStatementSummary => 'स्टेटमेंट सारांश कॉपी करा';

  @override
  String get splitExpenseAdded => 'खर्च जोडला.';

  @override
  String get splitExpenseRemoved => 'खर्च काढला.';

  @override
  String get splitNoExpensesRecordedYet => 'अद्याप कोणताही खर्च नोंदवलेला नाही';

  @override
  String splitCurrencyGroupUpper(String currency) {
    return '$currency गट';
  }

  @override
  String get splitHintMin4Chars => 'किमान ४ वर्ण प्रविष्ट करा';

  @override
  String get splitPinToTop => 'शीर्षस्थानी पिन करा';

  @override
  String get splitAllAllocationsMatch => 'सर्व वाटप एकूण रकमेसी अचूक जुळते!';

  @override
  String get splitTicketTitleUpper => 'तिकीट शीर्षक';

  @override
  String get splitSelectAccountBody =>
      'स्प्लिट खर्च लोड आणि व्यवस्थापित करण्यासाठी वरच्या बारमध्ये सक्रिय खाते निवडा.';

  @override
  String get splitNoExpensesDesc =>
      'या स्प्लिट तिकिटात जेवण, प्रवास खर्च किंवा टीम बिले नोंदवण्यासाठी \"+ खर्च जोडा\" वर क्लिक करा.';

  @override
  String get splitSettle => 'सेटल करा';

  @override
  String get splitErrEnterTicketTitle => 'कृपया तिकीट शीर्षक प्रविष्ट करा.';

  @override
  String get splitNormalDownload => 'सामान्य डाउनलोड';

  @override
  String get splitMemberNameOptionalUpper => 'सदस्याचे नाव (ऐच्छिक)';

  @override
  String get splitPermEditDesc => 'खर्च नोंदवू आणि जोडू शकतात';

  @override
  String get splitPreparing => 'तयार करत आहे...';

  @override
  String get splitShareWhatsApp => 'WhatsApp द्वारे शेअर करा';

  @override
  String get splitErrFailedAddExpense => 'खर्च जोडण्यात अयशस्वी.';

  @override
  String get splitHintGoaTrip => 'उदा. गोवा ट्रिप, ऑफिस लंच स्प्लिट';

  @override
  String get splitFailedLoadTickets => 'स्प्लिट तिकिटे लोड करण्यात अयशस्वी.';

  @override
  String get splitPairCombineMembersTitle => 'सदस्यांना पेअर / कंबाइन करा';

  @override
  String splitCappedAtDebt(String debt) {
    return 'कर्जदाराच्या निव्वळ थकीत कर्जावर ($debt) मर्यादित';
  }

  @override
  String get splitMemberPermsUpdated => 'सदस्य परवानग्या अपडेट केल्या.';

  @override
  String get splitFilterSortTooltip => 'फिल्टर आणि क्रमवारी';

  @override
  String get splitEditExpenseTitle => 'खर्च संपादित करा';

  @override
  String get splitHintDinnerUber => 'उदा. डिनर, उबर, फ्लाइट तिकीट';

  @override
  String get splitNoSettlementsYet => 'अद्याप कोणतीही सेटलमेंट नोंदवलेली नाही';

  @override
  String get splitAcceptAndJoin => 'स्वीकारा आणि सामील व्हा';

  @override
  String get splitExpenseUpdated => 'खर्च अपडेट केला.';

  @override
  String splitActiveParenCount(int count) {
    return 'सक्रिय ($count)';
  }

  @override
  String get splitNoActiveTickets => 'सक्रिय स्प्लिट तिकिटे नाहीत';

  @override
  String get splitErrEnterValidAmount => 'वैध रक्कम प्रविष्ट करा.';

  @override
  String get splitNewTicket => 'नवीन स्प्लिट तिकीट';

  @override
  String get splitShareAllocationsUpper => 'वाटा वाटप';

  @override
  String get splitJoined => 'सामील';

  @override
  String get splitPasswordProtectedSub =>
      'तुमच्या ब्राउझरमध्ये स्थानिकरीत्या एनक्रिप्ट करा. उघडण्यासाठी हा पासवर्ड आवश्यक आहे.';

  @override
  String get splitSortedByPrefix => 'क्रमवारी: ';

  @override
  String get splitTitle => 'स्प्लिटवाइज आणि कलेक्ट';

  @override
  String splitInvitationResentTo(String email) {
    return '$email ला आमंत्रण पुन्हा पाठवले.';
  }

  @override
  String get splitPairCombineDesc =>
      'एक व्यक्ती २+ सदस्यांचे पेमेंट हाताळतो; अंतिम विभागणी त्यांच्यात समान होते.';

  @override
  String get splitTicketDeleted => 'तिकीट हटवले.';

  @override
  String get splitTicketUpdated => 'तिकीट अपडेट केले.';

  @override
  String splitPaidBy(String name) {
    return '$name यांनी भरले';
  }

  @override
  String get splitFilterExpensesHint => 'खर्च फिल्टर करा...';

  @override
  String get splitViewOnly => 'फक्त पाहण्यासाठी';

  @override
  String get splitSendInvitation => 'आमंत्रण पाठवा';

  @override
  String splitErrExceedsDebt(String debt) {
    return 'रक्कम थकीत कर्जापेक्षा ($debt) जास्त असू शकत नाही.';
  }

  @override
  String get splitMemberShareUpper => 'सदस्य वाटा';

  @override
  String get splitErrUpdateExpense => 'खर्च अपडेट करता आला नाही.';

  @override
  String splitAcceptedInviteFor(String name) {
    return '$name साठी आमंत्रण स्वीकारले.';
  }

  @override
  String get splitErrRecordSettlement =>
      'सेटलमेंट नोंदवता आली नाही. कृपया पुन्हा प्रयत्न करा.';

  @override
  String splitDeclinedCount(int count) {
    return 'नाकारलेले ($count)';
  }

  @override
  String get splitRecordExpenseTitle => 'खर्च नोंदवा';

  @override
  String get splitEquallyBtn => 'समान विभागा';

  @override
  String get splitAcceptOnBehalf => 'वतीने स्वीकारा';

  @override
  String get splitAddExpenseBtn => 'खर्च जोडा';

  @override
  String get splitNormalDownloadSub => 'मूळ दस्तऐवज डाउनलोड करा.';

  @override
  String get splitStrictlyBnxmail => 'फक्त @bnxmail.com';

  @override
  String get splitHintParticipantJohn => 'सहभागीचे नाव (उदा. जॉन डो)';

  @override
  String get splitErrSelectWhoPaid => 'कोणी पैसे दिले ते निवडा.';

  @override
  String splitDeclinedTitle(String title) {
    return '\"$title\" नाकारले.';
  }

  @override
  String get splitRecordSettlement => 'सेटलमेंट नोंदवा';

  @override
  String get splitMemberEmailUpper => 'सदस्य ईमेल पत्ता (@BNXMAIL.COM आवश्यक)';

  @override
  String get splitErrValidAmountGtZero =>
      '₹0 पेक्षा जास्त वैध रक्कम प्रविष्ट करा.';

  @override
  String get splitCustomizeSharesBtn => 'वाटे सानुकूलित करा';

  @override
  String get splitSimplifiedDebtsUpper => 'सोपी केलेली देणी';

  @override
  String get splitSetPasswordUpper => 'पासवर्ड सेट करा *';

  @override
  String get splitOnlyBnxAllowed =>
      'फक्त @bnxmail.com ईमेल पत्त्यांना परवानगी आहे.';

  @override
  String splitSettledCount(int count) {
    return 'सेटल ($count)';
  }

  @override
  String get splitAmountInrLabel => 'रक्कम (₹)';

  @override
  String get splitGroupCurrencyUpper => 'गट चलन';

  @override
  String get splitErrDownloadPdf => 'PDF डाउनलोड करण्यात अयशस्वी.';

  @override
  String get splitConfirmPasswordUpper => 'पासवर्डची पुष्टी करा *';

  @override
  String get splitInviteMemberBtn => '+ सदस्य आमंत्रित करा';

  @override
  String get splitPairCombine => 'पेअर / कंबाइन';

  @override
  String get splitResendInvite => 'आमंत्रण पुन्हा पाठवा';

  @override
  String splitTotalWithDate(String amount, Object date) {
    return 'एकूण: $amount • $date';
  }

  @override
  String get splitErrEnterBothNameEmail =>
      'सहभागीचे नाव आणि @bnxmail.com ईमेल दोन्ही प्रविष्ट करा.';

  @override
  String get splitAllSettledForExpense =>
      'या खर्चाची सर्व शिल्लक सेटल झाली आहे';

  @override
  String get splitErrSettlementPositive =>
      '₹0 पेक्षा जास्त वैध सेटलमेंट रक्कम प्रविष्ट करा.';

  @override
  String get splitSelectMembersFirst => 'आधी सदस्य निवडा';

  @override
  String get splitErrEnterDesc => 'वर्णन प्रविष्ट करा.';

  @override
  String splitMembersBalancesCount(int count) {
    return 'सदस्य आणि शिल्लक ($count)';
  }

  @override
  String splitRequestRole(String role) {
    return 'स्प्लिट विनंती: $role';
  }

  @override
  String get splitSecureDownload => 'सुरक्षित डाउनलोड';

  @override
  String get splitShareStatement => 'स्टेटमेंट शेअर करा';

  @override
  String get splitCustomSettlementSub =>
      'विशिष्ट खरेदीशी संबंधित कर्ज सेटल करा';

  @override
  String get splitOptionalDetails => 'ऐच्छिक तपशील';

  @override
  String get splitMemberSingular => 'सदस्य';

  @override
  String get splitSelect2MoreMembers =>
      'एकत्र करण्यासाठी २ किंवा अधिक सदस्य निवडा *';

  @override
  String splitAllBalancesSimplified(int count) {
    return '$count खर्चांसाठी सर्व शिल्लक सोपी केली';
  }

  @override
  String get splitPermAdminDesc => 'पूर्ण प्रशासक प्रवेश आणि नियंत्रणे';

  @override
  String get splitSplittingProtocol => 'विभागणी पद्धत';

  @override
  String splitRemainingToAllocate(String amount) {
    return 'वाटपासाठी शिल्लक: ₹$amount';
  }

  @override
  String get splitShareEmail => 'ईमेलद्वारे शेअर करा';

  @override
  String get splitOwnerAdmin => 'मालक आणि प्रशासक';

  @override
  String get splitAddParticipantFirst =>
      'खर्च नोंदवण्यापूर्वी या तिकिटात एक सहभागी जोडा.';

  @override
  String get splitErrEnterExpenseDesc => 'खर्चाचे वर्णन प्रविष्ट करा.';

  @override
  String get splitPasswordProtectedDownload => 'पासवर्ड संरक्षित डाउनलोड';

  @override
  String get splitStatus => 'स्थिती';

  @override
  String get splitTotalGroupOutlayUpper => 'एकूण गट खर्च';

  @override
  String get splitErrCreateTicket =>
      'स्प्लिट तिकीट तयार करण्यात अयशस्वी. कृपया पुन्हा प्रयत्न करा.';

  @override
  String get splitLogExpense => 'खर्च नोंदवा';

  @override
  String get splitSettlementRecorded => 'सेटलमेंट नोंदवली.';

  @override
  String get splitStatementCopied => 'स्टेटमेंट सारांश क्लिपबोर्डवर कॉपी केला!';

  @override
  String get splitMoreSharingOptions => 'अधिक शेअरिंग पर्याय';

  @override
  String get splitParticipantAlreadyAdded => 'सहभागी आधीच जोडला आहे.';

  @override
  String splitGroupsCount(int count) {
    return '$count गट';
  }

  @override
  String get splitReset => 'रीसेट';

  @override
  String get splitAesNote =>
      'AES-256 ने स्थानिकरीत्या एनक्रिप्ट केलेले. पासवर्ड कधीही कोणत्याही सर्व्हरवर पाठवले जात नाहीत.';

  @override
  String get splitCustomPay => 'कस्टम पेमेंट';

  @override
  String get splitAdminCreatorUpper => 'प्रशासक / निर्माता';

  @override
  String get splitOutstandingDebtUpper => 'थकीत कर्ज';

  @override
  String get splitDownloadDocument => 'दस्तऐवज डाउनलोड करा';

  @override
  String get splitEqualSplit => 'समान विभागणी';

  @override
  String get splitCreateTicketBtn => 'तिकीट तयार करा';

  @override
  String get splitUploadReceiptPrompt =>
      'इनव्हॉइस / पावती प्रत अपलोड करण्यासाठी क्लिक करा';

  @override
  String get splitSettlementAmountUpper => 'सेटलमेंट रक्कम (₹)';

  @override
  String get splitNoExpensesFound => 'कोणतेही खर्च आढळले नाहीत';

  @override
  String get splitAttachExpensesUpper => 'तुमचे खर्च जोडा';

  @override
  String get splitNoDescProvided => 'कोणतेही वर्णन दिलेले नाही.';

  @override
  String get splitErrTicketTitleRequired => 'तिकीट शीर्षक आवश्यक आहे.';

  @override
  String get splitMemberPlural => 'सदस्य';

  @override
  String get splitYou => 'तुम्ही';

  @override
  String splitOwes(String from, String to) {
    return '$from → $to ला देणे आहे';
  }

  @override
  String get splitEditTicket => 'तिकीट संपादित करा';

  @override
  String get splitSortBy => 'क्रमवारी';

  @override
  String get splitHintReenterPass => 'पासवर्ड पुन्हा प्रविष्ट करा';

  @override
  String splitAllCount(int count) {
    return 'सर्व ($count)';
  }

  @override
  String splitSessionsCount(int count) {
    return '$count सत्रे';
  }

  @override
  String get splitExpenseDescription => 'खर्चाचे वर्णन';

  @override
  String get splitDescriptionUpper => 'वर्णन';

  @override
  String get splitEditAccess => 'संपादन प्रवेश';

  @override
  String get reportTitle => 'आर्थिक अहवाल';

  @override
  String get reportSubtitle =>
      'तुमच्या वैयक्तिक वित्त, खर्च, बचत, गुंतवणूक आणि आर्थिक जबाबदाऱ्यांची सविस्तर माहिती.';

  @override
  String get reportTotalExpenses => 'एकूण खर्च';

  @override
  String get reportNetSavings => 'निव्वळ बचत';

  @override
  String get reportNetSavingsUpper => 'निव्वळ बचत';

  @override
  String get reportAllReports => 'सर्व अहवाल';

  @override
  String get reportCatIncomeExpenses => 'उत्पन्न आणि खर्च';

  @override
  String get reportCatFinancialPlanning => 'आर्थिक नियोजन';

  @override
  String get reportCatInvestments => 'गुंतवणूक';

  @override
  String get reportCatTaxDeductions => 'कर आणि वजावट';

  @override
  String get reportCatPaymentsTransactions => 'देयके आणि व्यवहार';

  @override
  String get reportCatPurchasesLoyalty => 'खरेदी आणि लॉयल्टी';

  @override
  String get reportCatRenewalsBills => 'नूतनीकरण आणि बिले';

  @override
  String get reportViewReportArrow => 'अहवाल पहा →';

  @override
  String get reportIncomeStatementTitle => 'उत्पन्न विवरण';

  @override
  String get reportIncomeStatementDesc =>
      'स्रोत, श्रेणी, तारीख, पेमेंट पद्धत आणि रकमेसह सविस्तर उत्पन्न नोंदी.';

  @override
  String get reportExpenseStatementTitle => 'खर्च विवरण';

  @override
  String get reportExpenseStatementDesc =>
      'स्रोत, श्रेणी, तारीख, पेमेंट पद्धत आणि रकमेसह सविस्तर खर्च नोंदी.';

  @override
  String get reportIncomeVsExpenseTitle => 'उत्पन्न विरुद्ध खर्च';

  @override
  String get reportIncomeVsExpenseDesc =>
      'एकूण उत्पन्न, एकूण खर्च आणि शिल्लक बचत यांची तुलना करा.';

  @override
  String get reportCategoryExpensesTitle => 'श्रेणीनुसार खर्च';

  @override
  String get reportCategoryExpensesDesc =>
      'श्रेणीनुसार गटबद्ध खर्चाचे विश्लेषण करा.';

  @override
  String get reportIncomeSourceTitle => 'उत्पन्न स्रोत विश्लेषण';

  @override
  String get reportIncomeSourceDesc =>
      'विविध उत्पन्न स्रोतांमधून मिळालेल्या उत्पन्नाचे विश्लेषण करा.';

  @override
  String get reportAccountBalanceTitle => 'खाते शिल्लक अहवाल';

  @override
  String get reportAccountBalanceDesc =>
      'खात्यानुसार शिल्लक आणि एकूण उपलब्ध शिल्लक दाखवा.';

  @override
  String get reportBudgetVsActualTitle => 'अंदाजपत्रक विरुद्ध प्रत्यक्ष';

  @override
  String get reportBudgetVsActualDesc =>
      'वाटप केलेल्या अंदाजपत्रकाची प्रत्यक्ष खर्च आणि शिल्लक अंदाजपत्रकाशी तुलना करा.';

  @override
  String get reportSavingsReportTitle => 'बचत अहवाल';

  @override
  String get reportSavingsReportDesc =>
      'उत्पन्न, खर्च, निव्वळ बचत आणि बचतीचे कल यांचे विश्लेषण करा.';

  @override
  String get reportGoalsReportTitle => 'आर्थिक उद्दिष्टे अहवाल';

  @override
  String get reportGoalsReportDesc =>
      'उद्दिष्ट रक्कम, बचत रक्कम, उर्वरित रक्कम आणि पूर्तता प्रगती दाखवा.';

  @override
  String get reportNetWorthReportTitle => 'निव्वळ संपत्ती अहवाल';

  @override
  String get reportNetWorthReportDesc =>
      'मालमत्ता, दायित्वे आणि मोजलेली निव्वळ संपत्ती दाखवा.';

  @override
  String get reportInvestmentPortfolioDesc =>
      'गुंतवणूक होल्डिंग्स, गुंतवलेली रक्कम आणि सध्याचे मूल्य दाखवा.';

  @override
  String get reportInvestmentPerfTitle => 'गुंतवणूक कामगिरी';

  @override
  String get reportInvestmentPerfDesc =>
      'गुंतवणुकीचा नफा, तोटा, परतावा आणि ऐतिहासिक कामगिरी दाखवा.';

  @override
  String get reportTaxDeductionsTitle => 'कर आणि वजावट अहवाल';

  @override
  String get reportTaxDeductionsDesc =>
      'एकूण वार्षिक उत्पन्न, कर प्रणाली, पात्र वजावट, करपात्र उत्पन्न आणि अंदाजित कर दाखवा.';

  @override
  String get reportTdsTaxTitle => 'TDS आणि कर भरणा अहवाल';

  @override
  String get reportTdsTaxDesc =>
      'TDS, आगाऊ कर, स्व-निर्धारण कर, भरलेला एकूण कर, देय रक्कम आणि संभाव्य परतावा दाखवा.';

  @override
  String get reportTransactionStatementTitle => 'व्यवहार विवरण';

  @override
  String get reportTransactionStatementDesc =>
      'सविस्तर व्यवहार नोंदी आणि पेमेंट माहिती दाखवा.';

  @override
  String get reportReceivablesTitle => 'येणे रक्कम अहवाल';

  @override
  String get reportReceivablesDesc =>
      'येणे रक्कम, मिळालेली रक्कम आणि थकीत शिल्लक दाखवा.';

  @override
  String get reportPayablesTitle => 'देय रक्कम अहवाल';

  @override
  String get reportPayablesDesc =>
      'देय रक्कम, भरलेली रक्कम आणि थकीत शिल्लक दाखवा.';

  @override
  String get reportPersonalLendingTitle => 'वैयक्तिक कर्ज विवरण';

  @override
  String get reportPersonalLendingDesc =>
      'वैयक्तिक कर्ज देणे, घेणे, परतफेड आणि थकीत शिल्लक दाखवा.';

  @override
  String get reportSplitCollectTitle => 'स्प्लिट आणि कलेक्ट अहवाल';

  @override
  String get reportSplitCollectDesc =>
      'सामायिक खर्च, सहभागी योगदान, गोळा केलेली रक्कम आणि प्रलंबित सेटलमेंट दाखवा.';

  @override
  String get reportPurchaseHistoryTitle => 'खरेदी इतिहास';

  @override
  String get reportPurchaseHistoryDesc =>
      'खरेदी नोंदी, दुकान तपशील, बीजक माहिती आणि खरेदी रक्कम दाखवा.';

  @override
  String get reportLoyaltyPointsTitle => 'लॉयल्टी पॉइंट्स अहवाल';

  @override
  String get reportLoyaltyPointsDesc =>
      'मिळवलेले, वापरलेले आणि उपलब्ध लॉयल्टी पॉइंट्स दाखवा.';

  @override
  String get reportRenewalStatusTitle => 'नूतनीकरण स्थिती अहवाल';

  @override
  String get reportRenewalStatusDesc =>
      'सक्रिय, लवकरच संपणारे आणि कालबाह्य झालेले नूतनीकरण नोंदी दाखवा.';

  @override
  String get reportUpcomingRenewalTitle => 'आगामी नूतनीकरण खर्च';

  @override
  String get reportUpcomingRenewalDesc =>
      'आगामी नूतनीकरण, तारखा आणि अपेक्षित खर्च दाखवा.';

  @override
  String get reportBillsScheduledTitle => 'बिले आणि नियोजित देयके';

  @override
  String get reportBillsScheduledDesc =>
      'आगामी बिले, नियोजित देयके, पूर्ण देयके आणि थकीत रक्कम दाखवा.';

  @override
  String get reportFinanceAnalytics => 'वित्त विश्लेषण';

  @override
  String get reportIncomeVsExpenseComp => 'उत्पन्न विरुद्ध खर्च तुलना';

  @override
  String get reportIncomeAndExpensesOpt => 'उत्पन्न आणि खर्च';

  @override
  String get reportIncomeOnlyOpt => 'फक्त उत्पन्न';

  @override
  String get reportExpensesOnlyOpt => 'फक्त खर्च';

  @override
  String get reportInteractiveAnalytics => 'इंटरअॅक्टिव्ह विश्लेषण';

  @override
  String get reportCategoryBreakdown => 'श्रेणीनुसार विभाजन';

  @override
  String get reportMonthlySavingsGrowth => 'मासिक बचत वाढ';

  @override
  String get reportNoExpenseCats =>
      'अद्याप कोणतीही खर्च श्रेणी नोंदवलेली नाही.';

  @override
  String get reportNoCatEntriesYear =>
      'निवडलेल्या वर्षासाठी कोणतीही श्रेणी नोंद नाही.';

  @override
  String get reportNoMonthlyRecordsYear =>
      'निवडलेल्या वर्षासाठी कोणतेही मासिक उत्पन्न किंवा खर्च नोंदी आढळल्या नाहीत.';

  @override
  String get reportReportsEngine => 'अहवाल इंजिन';

  @override
  String get reportMonthlyReport => 'मासिक अहवाल';

  @override
  String get reportQuarterlyReport => 'त्रैमासिक अहवाल';

  @override
  String get reportAnnualReport => 'वार्षिक अहवाल';

  @override
  String get reportMonthlyStmtSummary => 'मासिक विवरण सारांश';

  @override
  String get reportQuarterlyStmtSummary => 'त्रैमासिक विवरण सारांश';

  @override
  String get reportAnnualStmtSummary => 'वार्षिक विवरण सारांश';

  @override
  String get reportGeneratedDynamic => 'CLIKS Books द्वारे तयार केलेले';

  @override
  String get reportIncomeSummaryUpper => 'उत्पन्न सारांश';

  @override
  String get reportExpenseSummaryUpper => 'खर्च सारांश';

  @override
  String get reportSavingsSummaryUpper => 'बचत सारांश';

  @override
  String get reportBudgetSummaryUpper => 'अंदाजपत्रक सारांश';

  @override
  String get reportNoTxnHistory =>
      'निवडलेल्या कालावधीसाठी कोणताही व्यवहार इतिहास आढळला नाही.';

  @override
  String get reportExportCsv => 'CSV निर्यात';

  @override
  String get reportExportExcel => 'Excel निर्यात';

  @override
  String get reportExportPdf => 'PDF निर्यात';

  @override
  String get reportExportPdfPrint => 'PDF निर्यात / प्रिंट';

  @override
  String get reportPrint => 'प्रिंट करा';

  @override
  String get reportLocalPreviewNote =>
      'CLIKS Books नोंदींवरून स्थानिक पातळीवर तयार केलेले (फक्त पूर्वावलोकन).';

  @override
  String get reportCopySummary => 'सारांश कॉपी करा';

  @override
  String reportSummaryCopied(String mode) {
    return '$mode सारांश क्लिपबोर्डवर कॉपी केला.';
  }

  @override
  String reportExportedFeedback(String format, String title) {
    return '$title निर्यात केले ($format).';
  }

  @override
  String reportStmtCsvExported(String period) {
    return '$period CSV निर्यात केले.';
  }

  @override
  String reportStmtExcelExported(String period) {
    return '$period Excel निर्यात केले.';
  }

  @override
  String reportMonthlyStatementTitle(String period) {
    return 'मासिक विवरण ($period)';
  }

  @override
  String reportMonthlyStatementDesc(String period) {
    return '$period साठी मासिक आर्थिक विवरण.';
  }

  @override
  String get reportCsvBooksStatement => 'CLIKS Books विवरण';

  @override
  String get reportCsvIncomeSummary => 'उत्पन्न सारांश';

  @override
  String get reportCsvExpenseSummary => 'खर्च सारांश';

  @override
  String get reportCsvSavingsSummary => 'बचत सारांश';

  @override
  String get reportCsvBudgetSummary => 'अंदाजपत्रक सारांश';

  @override
  String get reportCsvColTitle => 'शीर्षक';

  @override
  String get reportCsvColPaymentMode => 'पेमेंट पद्धत';

  @override
  String get reportCsvColAmountInr => 'रक्कम (INR)';

  @override
  String get reportCardStock => 'साठा';

  @override
  String get reportCardTotalItems => 'एकूण वस्तू';

  @override
  String get reportCardTotalValue => 'एकूण मूल्य';

  @override
  String get reportCardLowStock => 'कमी साठा';

  @override
  String reportCardLowStockItems(int count) {
    return '$count वस्तू';
  }

  @override
  String get reportCardPeople => 'लोक';

  @override
  String get reportCardTotalContacts => 'एकूण संपर्क';

  @override
  String get reportCardToReceive => 'येणे';

  @override
  String get reportCardToPay => 'देणे';

  @override
  String get reportCardFinance => 'वित्त';

  @override
  String get reportCardTracking => 'ट्रॅकिंग';

  @override
  String get reportCardActive => 'सक्रिय';

  @override
  String get reportCardUpdates => 'अपडेट्स';

  @override
  String get reportCardRealtime => 'रिअल-टाइम';

  @override
  String get reportCardFinancialContacts => 'आर्थिक संपर्क';

  @override
  String get reportCardBankers => 'बँकर्स';

  @override
  String get reportCardAdvisors => 'सल्लागार';

  @override
  String get reportCardAuditors => 'लेखापरीक्षक';

  @override
  String get reportViewDetails => 'तपशील पहा';

  @override
  String get reportPdfFinancialOverview => 'आर्थिक आढावा';

  @override
  String get reportPdfMetric => 'मापदंड';

  @override
  String get reportPdfValue => 'मूल्य';

  @override
  String get reportPdfIncomeEntries => 'उत्पन्न नोंदी';

  @override
  String get reportPdfExpenseEntries => 'खर्च नोंदी';

  @override
  String get reportPdfRecentIncome => 'अलीकडील उत्पन्न नोंदी';

  @override
  String get reportPdfRecentExpense => 'अलीकडील खर्च नोंदी';

  @override
  String get reportPdfSource => 'स्रोत';

  @override
  String get reportPdfCategory => 'श्रेणी';

  @override
  String get reportPdfMode => 'पद्धत';

  @override
  String get reportPdfDescription => 'वर्णन';

  @override
  String get reportAllCategories => 'सर्व श्रेण्या';

  @override
  String get reportAllSources => 'सर्व स्रोत';

  @override
  String get reportAllStatuses => 'सर्व स्थिती';

  @override
  String get reportAllRecords => 'सर्व नोंदी';

  @override
  String get reportStatusUpcoming => 'आगामी';

  @override
  String get reportStatusCompleted => 'पूर्ण';

  @override
  String get reportStatusOverdue => 'थकीत';

  @override
  String get reportStatusExpiringSoon => 'लवकरच संपणारे';

  @override
  String get reportStatusExpired => 'कालबाह्य';

  @override
  String get reportAllDates => 'सर्व तारखा';

  @override
  String get reportStart => 'सुरुवात';

  @override
  String get reportEnd => 'शेवट';

  @override
  String get reportAllFinancialYears => 'सर्व आर्थिक वर्षे';

  @override
  String get reportAllRegimes => 'सर्व प्रणाली';

  @override
  String get reportNewRegime => 'नवीन प्रणाली';

  @override
  String get reportOldRegime => 'जुनी प्रणाली';

  @override
  String get reportDatePlaceholder => 'दि-म-वर्ष';

  @override
  String get reportPeriod => 'कालावधी';

  @override
  String get reportTo => 'ते';

  @override
  String get reportVisualizationView => 'व्हिज्युअलायझेशन दृश्य';

  @override
  String get reportTabularView => 'तक्ता दृश्य';

  @override
  String get reportIntegratedGraphView => 'एकत्रित आलेख दृश्य';

  @override
  String get reportDualSplitView => 'दुहेरी विभाजन दृश्य';

  @override
  String get reportTotalRecordsColon => 'एकूण नोंदी:';

  @override
  String get reportTotalIncomeColon => 'एकूण उत्पन्न:';

  @override
  String get reportTotalExpensesColon => 'एकूण खर्च:';

  @override
  String get reportCategoriesColon => 'श्रेण्या:';

  @override
  String get reportSourcesColon => 'स्रोत:';

  @override
  String get reportTotalAccountsColon => 'एकूण खाती:';

  @override
  String get reportTotalAvailBalColon => 'एकूण उपलब्ध शिल्लक:';

  @override
  String get reportTotalProfitLossColon => 'एकूण नफा / तोटा:';

  @override
  String get reportOverallReturnColon => 'एकूण परतावा:';

  @override
  String get reportTaxYearsColon => 'कर वर्षे:';

  @override
  String get reportTotalEstTaxColon => 'एकूण अंदाजित कर:';

  @override
  String get reportActiveColon => 'सक्रिय:';

  @override
  String get reportExpiringSoonColon => 'लवकरच संपणारे:';

  @override
  String get reportExpiredColon => 'कालबाह्य:';

  @override
  String get reportUpcomingRenewalsColon => 'आगामी नूतनीकरण:';

  @override
  String get reportExpectedRenewalCostColon => 'अपेक्षित नूतनीकरण खर्च:';

  @override
  String get reportUpcomingColon => 'आगामी:';

  @override
  String get reportCompletedColon => 'पूर्ण:';

  @override
  String get reportOverdueColon => 'थकीत:';

  @override
  String get reportTotalTxnsColon => 'एकूण व्यवहार:';

  @override
  String get reportTotalVolumeColon => 'एकूण प्रमाण:';

  @override
  String get reportTotalOutstandingColon => 'एकूण थकीत:';

  @override
  String get reportTotalObligationsColon => 'एकूण दायित्वे:';

  @override
  String get reportTotalOutPayablesColon => 'एकूण थकीत देयके:';

  @override
  String get reportTotalLentColon => 'एकूण दिलेले कर्ज:';

  @override
  String get reportTotalBorrowedColon => 'एकूण घेतलेले कर्ज:';

  @override
  String get reportNetPositionColon => 'निव्वळ स्थिती:';

  @override
  String get reportTotalSharedColon => 'एकूण सामायिक:';

  @override
  String get reportPendingSettlementsColon => 'प्रलंबित सेटलमेंट:';

  @override
  String get reportNetSavingsColon => 'निव्वळ बचत:';

  @override
  String reportPeriodLabel(String period) {
    return 'कालावधी: $period';
  }

  @override
  String get reportChartBar => 'बार';

  @override
  String get reportChartLine => 'लाइन';

  @override
  String get reportChartPie => 'पाय';

  @override
  String get reportAxisBalance => 'शिल्लक';

  @override
  String get reportAxisInvested => 'गुंतवलेले';

  @override
  String get reportAxisTaxableIncome => 'करपात्र उत्पन्न';

  @override
  String get reportAxisExpectedCost => 'अपेक्षित खर्च';

  @override
  String get reportAxisRenewals => 'नूतनीकरण';

  @override
  String get reportAxisVolume => 'प्रमाण';

  @override
  String get reportAxisOutstanding => 'थकीत';

  @override
  String get reportAxisCollected => 'गोळा केलेले';

  @override
  String get reportAxisCurrentValue => 'सध्याचे मूल्य';

  @override
  String get reportAxisEstimatedTax => 'अंदाजित कर';

  @override
  String get reportAxisPending => 'प्रलंबित';

  @override
  String get reportAxisAccountName => 'खात्याचे नाव';

  @override
  String get reportAxisHolding => 'होल्डिंग';

  @override
  String get reportAxisRenewal => 'नूतनीकरण';

  @override
  String get reportAxisPerson => 'व्यक्ती';

  @override
  String get reportAxisLender => 'कर्जदार / प्रतिपक्ष';

  @override
  String get reportAxisDirection => 'दिशा';

  @override
  String get reportAxisSplit => 'स्प्लिट';

  @override
  String get reportAxisFinancialYear => 'आर्थिक वर्ष';

  @override
  String get reportAxisStatus => 'स्थिती';

  @override
  String get reportNoData => 'डेटा नाही';

  @override
  String get reportNoRecordsPeriod =>
      'निवडलेल्या कालावधीसाठी कोणत्याही नोंदी आढळल्या नाहीत.';

  @override
  String get reportNoExpenseRecords => 'कोणत्याही खर्च नोंदी आढळल्या नाहीत.';

  @override
  String get reportAboutChart => 'या तक्त्याबद्दल';

  @override
  String get reportChartDescCategoryExp =>
      'प्रत्येक खर्च श्रेणीतील एकूण खर्च पहा. पाय भाग प्रत्येक श्रेणीचा वाटा दाखवतात.';

  @override
  String get reportChartDescIncomeSrc =>
      'प्रत्येक स्रोतातील उत्पन्नाची तुलना करा आणि एकूण उत्पन्नातील वाटा पहा.';

  @override
  String get reportChartDescAccountBal =>
      'निवडलेल्या खात्यांमधील उपलब्ध शिल्लक तुलना करा.';

  @override
  String get reportChartDescInvestment =>
      'प्रत्येक होल्डिंगच्या सध्याच्या मूल्याशी गुंतवलेल्या रकमेची तुलना करा.';

  @override
  String get reportChartDescTax =>
      'आर्थिक वर्ष आणि निवडलेल्या प्रणालीनुसार करपात्र उत्पन्न आणि अंदाजित कराची तुलना करा.';

  @override
  String get reportChartDescRenewalStatus =>
      'सक्रिय, लवकरच संपणारे आणि कालबाह्य स्थितीनुसार नूतनीकरण मोजा.';

  @override
  String get reportChartDescUpcomingRenewal =>
      'निवडलेल्या कालावधीत आगामी नूतनीकरणाच्या अपेक्षित खर्चाची तुलना करा.';

  @override
  String get reportChartDescBills =>
      'निवडलेल्या तारखांसाठी स्थितीनुसार नियोजित देयक रकमांची तुलना करा.';

  @override
  String get reportChartDescTxn =>
      'निवडलेल्या श्रेण्या आणि तारीख मर्यादेसाठी महिन्यानुसार व्यवहार प्रमाण तपासा.';

  @override
  String get reportChartDescReceivables =>
      'संपर्कानुसार तुम्हाला येणे असलेल्या थकीत शिल्लकीची तुलना करा.';

  @override
  String get reportChartDescPayables =>
      'कर्जदार आणि इतर पक्षांना तुम्हाला देणे असलेल्या थकीत शिल्लकीची तुलना करा.';

  @override
  String get reportChartDescLending =>
      'निवडलेल्या कालावधी आणि स्थितीसाठी दिलेली आणि घेतलेली एकूण कर्ज रक्कम तुलना करा.';

  @override
  String get reportChartDescSplit =>
      'प्रत्येक स्प्लिटसाठी गोळा केलेली रक्कम आणि प्रलंबित शिल्लक यांची तुलना करा.';

  @override
  String get reportChartDescExpenseStmt =>
      'मासिक एकूण रक्कम निवडलेल्या श्रेण्या आणि तारीख मर्यादेतील खर्च दर्शवते.';

  @override
  String get reportChartDescIncomeVsExp =>
      'प्रत्येक महिन्यासाठी उत्पन्न आणि खर्चाची शेजारी-शेजारी तुलना करा.';

  @override
  String get reportChartDescIncomeStmt =>
      'मासिक एकूण रक्कम निवडलेल्या स्रोतांमधून आणि तारीख मर्यादेतील उत्पन्न दर्शवते.';

  @override
  String get reportSegments => 'विभाग';

  @override
  String reportNotRepresented(String amount) {
    return 'दर्शवलेले नाही (₹$amount)';
  }

  @override
  String get reportColEntries => 'नोंदी';

  @override
  String get reportColShare => 'वाटा';

  @override
  String get reportColTotalSpent => 'एकूण खर्च';

  @override
  String get reportColIncomeSource => 'उत्पन्न स्रोत';

  @override
  String get reportColTotalIncome => 'एकूण उत्पन्न';

  @override
  String get reportColAccountName => 'खात्याचे नाव';

  @override
  String get reportColAccountType => 'खात्याचा प्रकार';

  @override
  String get reportColBalance => 'शिल्लक';

  @override
  String get reportColHolding => 'होल्डिंग';

  @override
  String get reportColInvested => 'गुंतवलेले';

  @override
  String get reportColCurrentValue => 'सध्याचे मूल्य';

  @override
  String get reportColProfitLoss => 'नफा / तोटा';

  @override
  String get reportColReturnPct => 'परतावा %';

  @override
  String get reportColFinancialYear => 'आर्थिक वर्ष';

  @override
  String get reportColRegime => 'प्रणाली';

  @override
  String get reportColGrossIncome => 'सकल उत्पन्न';

  @override
  String get reportColEligibleDeductions => 'पात्र वजावट';

  @override
  String get reportColTaxableIncome => 'करपात्र उत्पन्न';

  @override
  String get reportColRenewalName => 'नूतनीकरण नाव';

  @override
  String get reportColExpiryDate => 'कालबाह्य तारीख';

  @override
  String get reportColStatus => 'स्थिती';

  @override
  String get reportColRenewal => 'नूतनीकरण';

  @override
  String get reportColRenewalDate => 'नूतनीकरण तारीख';

  @override
  String get reportColBillingCycle => 'बिलिंग चक्र';

  @override
  String get reportColExpectedCost => 'अपेक्षित खर्च';

  @override
  String get reportColBillPayment => 'बिल / देयक';

  @override
  String get reportColDueDate => 'अंतिम तारीख';

  @override
  String get reportColDescription => 'वर्णन';

  @override
  String get reportColType => 'प्रकार';

  @override
  String get reportColPerson => 'व्यक्ती';

  @override
  String get reportColToReceive => 'येणे';

  @override
  String get reportColReceived => 'मिळाले';

  @override
  String get reportColOutstanding => 'थकीत';

  @override
  String get reportColLenderCounterparty => 'कर्जदार / प्रतिपक्ष';

  @override
  String get reportColTotalPayable => 'एकूण देय';

  @override
  String get reportColPaid => 'भरलेले';

  @override
  String get reportColDirection => 'दिशा';

  @override
  String get reportColGroupExpense => 'गट / खर्च';

  @override
  String get reportColTotalShared => 'एकूण सामायिक';

  @override
  String get reportColCollected => 'गोळा केलेले';

  @override
  String get reportColPending => 'प्रलंबित';

  @override
  String get reportColPeriod => 'कालावधी';

  @override
  String get reportColIncome => 'उत्पन्न';

  @override
  String get reportColExpenses => 'खर्च';

  @override
  String get reportColRemainingSavings => 'शिल्लक बचत';

  @override
  String get reportColDescPayee => 'वर्णन / प्राप्तकर्ता';

  @override
  String get reportColPaymentMethod => 'पेमेंट पद्धत';

  @override
  String get reportColSource => 'स्रोत';

  @override
  String get falcTitle => 'Falc';

  @override
  String get falcSubtitle =>
      'तुमच्या वैयक्तिक वित्ताची गणना करा, तुलना करा आणि नियोजन करा.';

  @override
  String get falcSearchHint => 'कॅल्क्युलेटर शोधा...';

  @override
  String get falcFilterByCategory => 'श्रेणीनुसार फिल्टर करा';

  @override
  String get falcAllCalculators => 'सर्व कॅल्क्युलेटर';

  @override
  String get falcNoCalculatorsFound => 'कोणतेही कॅल्क्युलेटर आढळले नाहीत';

  @override
  String get falcCalculate => 'गणना करा';

  @override
  String get falcCatLoanDebt => 'कर्ज आणि देणे';

  @override
  String get falcCatSavingsInvestment => 'बचत आणि गुंतवणूक';

  @override
  String get falcCatTaxSalary => 'कर आणि पगार';

  @override
  String get falcCatFinancialPlanning => 'आर्थिक नियोजन';

  @override
  String get falcCatDailyFinance => 'दैनिक वित्त';

  @override
  String get falcHintAmount => 'रक्कम टाका';

  @override
  String get falcHintRate => 'टक्केवारी टाका';

  @override
  String get falcHintCount => 'पूर्ण संख्या टाका';

  @override
  String get falcHintValue => 'मूल्य टाका';

  @override
  String get falcHintYears => 'वर्षे टाका';

  @override
  String get falcHintMonths => 'महिने टाका';

  @override
  String get falcHintSelectOption => 'एक पर्याय निवडा';

  @override
  String get falcDefaultAssumptions =>
      'उदाहरणात्मक अंदाज. प्रत्यक्ष अटी वेगळ्या असू शकतात.';

  @override
  String get falcErrRequired => 'हे क्षेत्र आवश्यक आहे.';

  @override
  String get falcErrValidNumber => 'वैध संख्या टाका.';

  @override
  String get falcErrWholeNumber => 'पूर्ण संख्या टाका.';

  @override
  String get falcErrValidOption => 'वैध पर्याय निवडा.';

  @override
  String falcErrRange(String min, String max) {
    return '$min ते $max मधील मूल्य टाका.';
  }

  @override
  String get falcErrExceedsLimits =>
      'ही गणना समर्थित मर्यादेपेक्षा जास्त आहे. इनपुट मूल्ये कमी करा.';

  @override
  String get falcErrOutsideRange => 'गणना मूल्य समर्थित मर्यादेबाहेर आहे.';

  @override
  String get falcErrInvalidNumberFormat => 'गणनेत अवैध संख्या स्वरूप आहे.';

  @override
  String get falcErrCalcFailed =>
      'गणना अयशस्वी झाली. मूल्ये तपासा आणि पुन्हा प्रयत्न करा.';

  @override
  String get falcCalcNotAvailable => 'हा कॅल्क्युलेटर उपलब्ध नाही.';

  @override
  String get falcExportError =>
      'अहवाल निर्यात किंवा प्रिंट करता आला नाही. कृपया पुन्हा प्रयत्न करा.';

  @override
  String get falcFinancialBaseline => 'आर्थिक पाया';

  @override
  String get falcRunSimulation => 'सिम्युलेशन चालवा';

  @override
  String get falcVisualBreakdown => 'दृश्य विश्लेषण';

  @override
  String get falcNoResultsToChart => 'तक्त्यासाठी अद्याप कोणतेही परिणाम नाहीत.';

  @override
  String get falcCsvExportCompleted => 'CSV निर्यात पूर्ण झाले.';

  @override
  String get falcPdfProtectedExportCompleted =>
      'पासवर्ड-संरक्षित PDF निर्यात पूर्ण झाले.';

  @override
  String get falcPdfExportCompleted => 'PDF निर्यात पूर्ण झाले.';

  @override
  String get falcPdfExportCancelled => 'PDF निर्यात रद्द केले.';

  @override
  String get falcPrintAccepted => 'प्रिंट विनंती स्वीकारली.';

  @override
  String get falcPrintCancelled => 'प्रिंटिंग रद्द केले.';

  @override
  String get falcChartCashVsEmi => 'रोख विरुद्ध EMI एकूण खर्च';

  @override
  String get falcChartCashBalance => 'खरेदीपूर्वी आणि लगेच नंतरची रोख शिल्लक';

  @override
  String get falcChartProjected30Day => 'अंदाजित ३० दिवसांचा रोख प्रवाह';

  @override
  String get falcCashPurchase => 'रोख खरेदी';

  @override
  String get falcEmiPurchase => 'EMI खरेदी';

  @override
  String get falcBeforePurchase => 'खरेदीपूर्वी';

  @override
  String get falcImmediatelyAfter => 'लगेच नंतर';

  @override
  String get falcCashScenario => 'रोख परिस्थिती';

  @override
  String get falcEmiScenario => 'EMI परिस्थिती';

  @override
  String get falcPrincipal => 'मुद्दल';

  @override
  String get falcInterest => 'व्याज';

  @override
  String get falcDeposited => 'जमा केलेले';

  @override
  String get falcOriginalInterest => 'मूळ व्याज';

  @override
  String get falcWithPrepayment => 'मुदतपूर्व परतफेडीसह';

  @override
  String get falcLoanATotal => 'कर्ज A एकूण';

  @override
  String get falcLoanBTotal => 'कर्ज B एकूण';

  @override
  String get falcEstReturns => 'अंदाजित परतावा';

  @override
  String get falcNeeds => 'गरजा';

  @override
  String get falcWants => 'इच्छा';

  @override
  String get falcSavings => 'बचत';

  @override
  String get falcInterestRatePa => 'व्याज दर (वार्षिक)';

  @override
  String get falcInterestShare => 'व्याज वाटा';

  @override
  String get falcParticularsUpper => 'तपशील';

  @override
  String get falcCashPurchaseUpper => 'रोख खरेदी';

  @override
  String get falcEmiPurchaseUpper => 'EMI खरेदी';

  @override
  String get falcDifferenceUpper => 'फरक';

  @override
  String get falcRunSimPrompt =>
      'खरेदी खर्च आणि रोख प्रवाहाची तुलना करण्यासाठी सिम्युलेशन चालवा.';

  @override
  String get falcImmediatePayment => 'तात्काळ पेमेंट';

  @override
  String get falcProjectedBalance30 => 'अंदाजित शिल्लक (३० दिवस)';

  @override
  String get falcRemainingAfterReserve => 'उर्वरित उपलब्ध (राखीव नंतर)';

  @override
  String get falcYearUpper => 'वर्ष';

  @override
  String get falcAgeUpper => 'वय';

  @override
  String get falcOpeningBalanceUpper => 'सुरुवातीची शिल्लक';

  @override
  String get falcAnnualInvestmentUpper => 'वार्षिक गुंतवणूक';

  @override
  String get falcCumulativeInvestmentUpper => 'एकत्रित गुंतवणूक';

  @override
  String get falcAnnualReturnsUpper => 'वार्षिक परतावा';

  @override
  String get falcClosingCorpusUpper => 'अंतिम निधी';

  @override
  String get falcEnterRetirementPrompt =>
      'अंदाज पाहण्यासाठी निवृत्तीचे तपशील टाका.';

  @override
  String get falcPeriodEndingUpper => 'कालावधी शेवट';

  @override
  String get falcContributionUpper => 'योगदान';

  @override
  String get falcInterestReturnsUpper => 'व्याज / परतावा';

  @override
  String get falcAccumulatedBalanceUpper => 'संचित शिल्लक';

  @override
  String get falcNoProjections => 'दाखवण्यासाठी कोणतेही गुंतवणूक अंदाज नाहीत.';

  @override
  String falcYearN(int n) {
    return 'वर्ष $n';
  }

  @override
  String falcMonthN(int n) {
    return 'महिना $n';
  }

  @override
  String get falcPaymentUpper => 'देयक';

  @override
  String get falcPrincipalPaidUpper => 'भरलेले मुद्दल';

  @override
  String get falcInterestPaidUpper => 'भरलेले व्याज';

  @override
  String get falcBalanceUpper => 'शिल्लक';

  @override
  String get falcNoRepayments => 'दाखवण्यासाठी कोणतीही परतफेड नाही.';

  @override
  String get falcEmiScheduleError => 'EMI परतफेड वेळापत्रक तयार करता आले नाही.';

  @override
  String get falcEmiScheduleTitle => 'EMI परतफेड वेळापत्रक';

  @override
  String get falcMonthUpper => 'महिना';

  @override
  String get falcEmiUpper => 'EMI';

  @override
  String get falcTotalMonthsUpper => 'एकूण महिने';

  @override
  String get falcMonthlyEmiUpper => 'मासिक EMI';

  @override
  String get falcTotalInterestUpper => 'एकूण व्याज';

  @override
  String get falcTotalRepaymentUpper => 'एकूण परतफेड';

  @override
  String falcMonthsUnit(String count) {
    return '$count महिने';
  }

  @override
  String get falcPdfBrandHeading => 'CLIKS Personal Finance - आर्थिक अहवाल';

  @override
  String get falcPdfReportDetailsUpper => 'अहवाल तपशील';

  @override
  String get falcPdfSectionUpper => 'विभाग';

  @override
  String get falcPdfMetricParamUpper => 'मापदंड / पॅरामीटर';

  @override
  String get falcPdfValueUpper => 'मूल्य';

  @override
  String get falcPdfInput => 'इनपुट';

  @override
  String get falcPdfResult => 'निकाल';

  @override
  String get falcPdfBreakdown => 'तपशील';

  @override
  String get falcPdfRepaymentSchedule => 'परतफेड वेळापत्रक';

  @override
  String falcPdfFooterGenerated(String date) {
    return 'तयार $date | CLIKS Personal Finance';
  }

  @override
  String falcPdfPageOf(int page, int total) {
    return 'पृष्ठ $page / $total';
  }

  @override
  String get falcPdfPeriodAllDates => 'कालावधी: सर्व तारखा';

  @override
  String falcPdfScheduleRow(
    String emi,
    String interest,
    String principal,
    String balance,
  ) {
    return 'EMI: $emi; भरलेले मुद्दल: $principal; भरलेले व्याज: $interest; शिल्लक: $balance';
  }

  @override
  String get falcCsvCalculator => 'कॅल्क्युलेटर';

  @override
  String get falcCsvSection => 'विभाग';

  @override
  String get falcCsvInputs => 'इनपुट';

  @override
  String get falcCsvResults => 'निकाल';

  @override
  String get falcCsvExplanation => 'स्पष्टीकरण';

  @override
  String get falcCsvAssumptions => 'गृहीतके';

  @override
  String get falcCalcEmiTitle => 'EMI कॅल्क्युलेटर';

  @override
  String get falcCalcEmiDesc =>
      'मासिक कर्ज EMI, एकूण व्याज आणि परतफेड वेळापत्रक मोजा.';

  @override
  String get falcCalcHomeLoanTitle => 'गृहकर्ज कॅल्क्युलेटर';

  @override
  String get falcCalcHomeLoanDesc =>
      'गृहकर्ज EMI, एकूण व्याज आणि परतफेड तपशील मोजा.';

  @override
  String get falcCalcVehicleLoanTitle => 'वाहन कर्ज कॅल्क्युलेटर';

  @override
  String get falcCalcVehicleLoanDesc =>
      'कार आणि बाईक कर्जाचे मासिक EMI आणि व्याज मोजा.';

  @override
  String get falcCalcLoanInterestTitle => 'कर्ज व्याज कॅल्क्युलेटर';

  @override
  String get falcCalcLoanInterestDesc =>
      'एकूण कर्ज व्याज आणि प्रभावी कर्ज खर्च मोजा.';

  @override
  String get falcCalcLoanEligibilityTitle => 'कर्ज पात्रता कॅल्क्युलेटर';

  @override
  String get falcCalcLoanEligibilityDesc =>
      'उत्पन्न आणि सध्याच्या जबाबदाऱ्यांवर आधारित कर्ज पात्रतेचा अंदाज लावा.';

  @override
  String get falcCalcLoanPrepaymentTitle =>
      'कर्ज मुदतपूर्व परतफेड कॅल्क्युलेटर';

  @override
  String get falcCalcLoanPrepaymentDesc =>
      'अतिरिक्त मासिक परतफेडीद्वारे व्याज बचत मोजा.';

  @override
  String get falcCalcLoanComparisonTitle => 'कर्ज तुलना कॅल्क्युलेटर';

  @override
  String get falcCalcLoanComparisonDesc =>
      'EMI आणि एकूण व्याजावर दोन कर्ज प्रस्तावांची शेजारी तुलना करा.';

  @override
  String get falcCalcLoanProcFeeTitle => 'कर्ज प्रक्रिया शुल्क कॅल्क्युलेटर';

  @override
  String get falcCalcLoanProcFeeDesc =>
      'कर्ज शुल्क, कर, इतर शुल्क आणि निव्वळ वितरणाचा अंदाज लावा.';

  @override
  String get falcCalcDtiTitle => 'कर्ज-उत्पन्न प्रमाण कॅल्क्युलेटर';

  @override
  String get falcCalcDtiDesc =>
      'कर्ज परतफेडीसाठी वापरल्या जाणाऱ्या मासिक उत्पन्नाची टक्केवारी मोजा.';

  @override
  String get falcCalcCreditPayoffTitle => 'क्रेडिट कार्ड परतफेड कॅल्क्युलेटर';

  @override
  String get falcCalcCreditPayoffDesc =>
      'क्रेडिट कार्ड कर्ज परतफेडीचा कालावधी आणि एकूण व्याजाचा अंदाज लावा.';

  @override
  String get falcCalcCreditMinTitle => 'क्रेडिट कार्ड किमान देयक कॅल्क्युलेटर';

  @override
  String get falcCalcCreditMinDesc =>
      'तुमची किमान देयक टक्केवारी आणि मर्यादा वापरून कार्ड परतफेडीचा अंदाज लावा.';

  @override
  String get falcCalcCreditUtilTitle => 'क्रेडिट कार्ड वापर कॅल्क्युलेटर';

  @override
  String get falcCalcCreditUtilDesc =>
      'तुमचा क्रेडिट वापर आणि शिल्लक उपलब्ध मर्यादा मोजा.';

  @override
  String get falcCalcSipTitle => 'SIP कॅल्क्युलेटर';

  @override
  String get falcCalcSipDesc =>
      'मासिक SIP गुंतवणुकीचे अंदाजित भविष्यकालीन मूल्य मोजा.';

  @override
  String get falcCalcLumpsumTitle => 'एकमुस्त गुंतवणूक कॅल्क्युलेटर';

  @override
  String get falcCalcLumpsumDesc =>
      'एकदाच केलेल्या एकमुस्त गुंतवणुकीचे भविष्यकालीन मूल्य मोजा.';

  @override
  String get falcCalcFdTitle => 'FD कॅल्क्युलेटर';

  @override
  String get falcCalcFdDesc =>
      'मुदत ठेवीची मुदतपूर्ती रक्कम आणि हमी व्याज मोजा.';

  @override
  String get falcCalcRdTitle => 'RD कॅल्क्युलेटर';

  @override
  String get falcCalcRdDesc =>
      'आवर्ती ठेवीची मुदतपूर्ती रक्कम आणि मिळालेले व्याज मोजा.';

  @override
  String get falcCalcPpfTitle => 'PPF कॅल्क्युलेटर';

  @override
  String get falcCalcPpfDesc =>
      'अंदाजित PPF मुदतपूर्ती आणि करमुक्त परतावा मोजा.';

  @override
  String get falcCalcNpsTitle => 'NPS कॅल्क्युलेटर';

  @override
  String get falcCalcNpsDesc =>
      'राष्ट्रीय पेन्शन प्रणाली निधी, एकमुस्त आणि वार्षिकीचा अंदाज लावा.';

  @override
  String get falcCalcEpfTitle => 'EPF कॅल्क्युलेटर';

  @override
  String get falcCalcEpfDesc =>
      'अंदाजित कर्मचारी भविष्य निर्वाह निधी निवृत्ती रक्कम मोजा.';

  @override
  String get falcCalcSimpleIntTitle => 'सरळव्याज कॅल्क्युलेटर';

  @override
  String get falcCalcSimpleIntDesc =>
      'सरळव्याज आणि एकूण मुदतपूर्ती मूल्य मोजा.';

  @override
  String get falcCalcCompIntTitle => 'चक्रवाढ व्याज कॅल्क्युलेटर';

  @override
  String get falcCalcCompIntDesc =>
      'निवडलेल्या वारंवारतेनुसार चक्रवाढ व्याज मोजा.';

  @override
  String get falcCalcCagrTitle => 'CAGR कॅल्क्युलेटर';

  @override
  String get falcCalcCagrDesc => 'गुंतवणुकीचा वार्षिक चक्रवाढ वाढीचा दर मोजा.';

  @override
  String get falcCalcRoiTitle => 'ROI कॅल्क्युलेटर';

  @override
  String get falcCalcRoiDesc =>
      'गुंतवणुकीवरील टक्केवारी परतावा आणि निव्वळ नफा मोजा.';

  @override
  String get falcCalcSwpTitle => 'SWP कॅल्क्युलेटर';

  @override
  String get falcCalcSwpDesc => 'नियमित मासिक पैसे काढणे आणि शिल्लक निधी मोजा.';

  @override
  String get falcCalcChitTitle => 'चिट फंड कॅल्क्युलेटर';

  @override
  String get falcCalcChitDesc =>
      'तुमच्या गृहीतकांचा वापर करून चिट योगदान, लाभांश आणि रकमेचा अंदाज लावा.';

  @override
  String get falcCalcIncomeTaxTitle => 'आयकर कॅल्क्युलेटर';

  @override
  String get falcCalcIncomeTaxDesc =>
      'पडताळलेल्या आर्थिक वर्ष स्लॅबनुसार वार्षिक भारतीय आयकराचा अंदाज लावा.';

  @override
  String get falcCalcTaxRegimeTitle =>
      'जुनी विरुद्ध नवीन कर प्रणाली कॅल्क्युलेटर';

  @override
  String get falcCalcTaxRegimeDesc =>
      'दोन्ही प्रणालींमधील भारतीय आयकर दायित्वांची तुलना करा.';

  @override
  String get falcCalcGstTitle => 'GST कॅल्क्युलेटर';

  @override
  String get falcCalcGstDesc =>
      'CGST/SGST विभाजनासह GST-सह आणि GST-वगळून रक्कम मोजा.';

  @override
  String get falcCalcTdsTitle => 'TDS कॅल्क्युलेटर';

  @override
  String get falcCalcTdsDesc =>
      'स्रोत कर कपात आणि निव्वळ देय रकमेचा अंदाज लावा.';

  @override
  String get falcCalcHraTitle => 'HRA कॅल्क्युलेटर';

  @override
  String get falcCalcHraDesc => 'पात्र कलम 10(13A) HRA कर सवलत मोजा.';

  @override
  String get falcCalcSalaryTitle => 'पगार कॅल्क्युलेटर';

  @override
  String get falcCalcSalaryDesc =>
      'एकूण CTC आणि अंदाजित मासिक टेक-होम पगार मोजा.';

  @override
  String get falcCalcSalaryHikeTitle => 'पगार वाढ कॅल्क्युलेटर';

  @override
  String get falcCalcSalaryHikeDesc => 'पगार वाढ रक्कम आणि सुधारित CTC मोजा.';

  @override
  String get falcCalcGratuityTitle => 'ग्रॅच्युइटी कॅल्क्युलेटर';

  @override
  String get falcCalcGratuityDesc =>
      'ग्रॅच्युइटी पेमेंट कायद्यांतर्गत पात्र ग्रॅच्युइटी मोजा.';

  @override
  String get falcCalcLeaveDedTitle => 'रजा कपात कॅल्क्युलेटर';

  @override
  String get falcCalcLeaveDedDesc =>
      'तुमच्या कंपनीच्या धोरणानुसार बिनपगारी रजा पगार कपात मोजा.';

  @override
  String get falcCalcRetirementTitle =>
      'निवृत्ती आणि भविष्यकालीन संपत्ती नियोजक';

  @override
  String get falcCalcRetirementDesc =>
      'तुमच्या निवृत्ती बचतीचा अंदाज घ्या आणि आवश्यक निधी मोजा.';

  @override
  String get falcCalcHomeAffordTitle => 'घर खरेदी क्षमता कॅल्क्युलेटर';

  @override
  String get falcCalcHomeAffordDesc =>
      'उत्पन्न आणि डाउन पेमेंटवर आधारित परवडणाऱ्या घराची किंमत अंदाजित करा.';

  @override
  String get falcCalcNetWorthTitle => 'निव्वळ संपत्ती कॅल्क्युलेटर';

  @override
  String get falcCalcNetWorthDesc =>
      'एकूण मालमत्तेतून एकूण दायित्वे वजा करून मोजा.';

  @override
  String get falcCalcMonthlyBudgetTitle => 'मासिक अंदाजपत्रक कॅल्क्युलेटर';

  @override
  String get falcCalcMonthlyBudgetDesc =>
      'उत्पन्नानुसार गरजा, इच्छा आणि बचत वाटपाचे विश्लेषण करा.';

  @override
  String get falcCalcFinSimTitle => 'आर्थिक सिम्युलेटर';

  @override
  String get falcCalcFinSimDesc =>
      'तुमच्या पुढील ३० दिवसांच्या रोख प्रवाहाच्या तुलनेत रोख खरेदी आणि EMI फायनान्सिंगची तुलना करा.';

  @override
  String get falcCalcPriceCompTitle => 'किंमत तुलना कॅल्क्युलेटर';

  @override
  String get falcCalcPriceCompDesc =>
      'चांगले मूल्य शोधण्यासाठी दोन पॅकेज आकारांच्या युनिट किमतींची तुलना करा.';

  @override
  String get falcCalcElecCostTitle => 'वीज खर्च कॅल्क्युलेटर';

  @override
  String get falcCalcElecCostDesc => 'उपकरणांचा दैनिक आणि मासिक वीज खर्च मोजा.';

  @override
  String get falcCalcFuelCostTitle => 'इंधन खर्च कॅल्क्युलेटर';

  @override
  String get falcCalcFuelCostDesc =>
      'दैनिक, मासिक आणि वार्षिक प्रवास इंधन खर्च मोजा.';

  @override
  String get falcCalcPercentageTitle => 'टक्केवारी कॅल्क्युलेटर';

  @override
  String get falcCalcPercentageDesc =>
      'जलद टक्केवारी आणि गुणोत्तर टक्केवारी गणना करा.';

  @override
  String get falcCalcDiscountTitle => 'सवलत कॅल्क्युलेटर';

  @override
  String get falcCalcDiscountDesc =>
      'टक्केवारी सवलतीनंतर अंतिम किंमत आणि बचत मोजा.';

  @override
  String get falcCalcGoldTitle => 'सोने खरेदी कॅल्क्युलेटर';

  @override
  String get falcCalcGoldDesc =>
      'सोन्याचे मूल्य, घडणावळ आणि घट शुल्क, GST आणि अंतिम किंमत अंदाजित करा.';

  @override
  String get falcCalcCurrencyTitle => 'चलन परिवर्तक';

  @override
  String get falcCalcCurrencyDesc =>
      'वापरकर्त्याने दिलेल्या विनिमय दराचा वापर करून चलनांमध्ये रक्कम रूपांतरित करा.';

  @override
  String get falcOptMonths => 'महिने';

  @override
  String get falcOptYears => 'वर्षे';

  @override
  String get falcOptCash => 'रोख';

  @override
  String get falcOptPercentage => 'टक्केवारी';

  @override
  String get falcOptFlatAmount => 'निश्चित रक्कम';

  @override
  String get falcOptDeductedFromLoan => 'कर्जातून वजा केले';

  @override
  String get falcOptPaidSeparately => 'स्वतंत्रपणे भरलेले';

  @override
  String get falcOptYearly => 'वार्षिक';

  @override
  String get falcOptHalfYearly => 'अर्धवार्षिक';

  @override
  String get falcOptQuarterly => 'त्रैमासिक';

  @override
  String get falcOptMonthly => 'मासिक';

  @override
  String get falcOptAddGst => 'GST जोडा (वगळून)';

  @override
  String get falcOptRemoveGst => 'GST काढा (समाविष्ट)';

  @override
  String get falcOptMetroCity => 'मेट्रो (दिल्ली/मुंबई/कोलकाता/चेन्नई)';

  @override
  String get falcOptNonMetroCity => 'नॉन-मेट्रो शहर';

  @override
  String get falcOptPctGoldValue => 'सोन्याच्या मूल्याची टक्केवारी';

  @override
  String get falcOptFixedAmount => 'निश्चित रक्कम';

  @override
  String get falcOptPctAofB => 'B चे A% किती?';

  @override
  String get falcOptRatioPct => 'A हे B चे किती % आहे?';

  @override
  String get falcLblLoanAmount => 'कर्ज रक्कम';

  @override
  String get falcLblHomeLoanAmount => 'गृहकर्ज रक्कम';

  @override
  String get falcLblVehicleLoanAmount => 'वाहन कर्ज रक्कम';

  @override
  String get falcLblLoanPrincipal => 'कर्ज मुद्दल';

  @override
  String get falcLblPrincipalAmount => 'मुद्दल रक्कम';

  @override
  String get falcLblMonthlyEmi => 'मासिक EMI';

  @override
  String get falcLblTotalInterest => 'एकूण व्याज';

  @override
  String get falcLblTotalRepayment => 'एकूण परतफेड';

  @override
  String get falcLblTotalPayment => 'एकूण देयक';

  @override
  String get falcLblTotalPayments => 'एकूण देयके';

  @override
  String get falcLblLoanTenure => 'कर्ज कालावधी';

  @override
  String get falcLblTenureUnit => 'कालावधी एकक';

  @override
  String get falcLblTenureYears => 'कालावधी (वर्षे)';

  @override
  String get falcLblTenureMonths => 'कालावधी (महिने)';

  @override
  String get falcLblDurationYears => 'कालावधी (वर्षे)';

  @override
  String get falcLblDurationMonths => 'कालावधी (महिने)';

  @override
  String get falcLblTimeYears => 'वेळ (वर्षे)';

  @override
  String get falcLblEffectiveCostPct => 'प्रभावी खर्च %';

  @override
  String get falcLblEligibleLoanAmount => 'पात्र कर्ज रक्कम';

  @override
  String get falcLblMaxAffordableEmi => 'कमाल परवडणारा EMI';

  @override
  String get falcLblFoirRatioApplied => 'लागू FOIR प्रमाण';

  @override
  String get falcLblGrossMonthlyIncome => 'एकूण मासिक उत्पन्न';

  @override
  String get falcLblExistingMonthlyEmis => 'सध्याचे मासिक EMI';

  @override
  String get falcLblFoirLimitPct => 'FOIR मर्यादा (%)';

  @override
  String get falcLblInterestSaved => 'बचत झालेले व्याज';

  @override
  String get falcLblMonthsSaved => 'वाचलेले महिने';

  @override
  String get falcLblRegularMonthlyEmi => 'नियमित मासिक EMI';

  @override
  String get falcLblNewInterest => 'नवीन व्याज';

  @override
  String get falcLblOriginalLoanTenure => 'मूळ कर्ज कालावधी';

  @override
  String get falcLblNewPayoffDuration => 'नवीन परतफेड कालावधी';

  @override
  String get falcLblExtraMonthlyPrepay => 'अतिरिक्त मासिक मुदतपूर्व परतफेड';

  @override
  String get falcLblBetterOption => 'उत्तम पर्याय';

  @override
  String get falcLblLoanA => 'कर्ज A';

  @override
  String get falcLblLoanB => 'कर्ज B';

  @override
  String get falcLblBothEqual => 'दोन्ही समान';

  @override
  String get falcLblLoanAEmi => 'कर्ज A EMI';

  @override
  String get falcLblLoanBEmi => 'कर्ज B EMI';

  @override
  String get falcLblLoanATotalInt => 'कर्ज A एकूण व्याज';

  @override
  String get falcLblLoanBTotalInt => 'कर्ज B एकूण व्याज';

  @override
  String get falcLblLoanATotalRepay => 'कर्ज A एकूण परतफेड';

  @override
  String get falcLblLoanBTotalRepay => 'कर्ज B एकूण परतफेड';

  @override
  String get falcLblLoanAPrincipal => 'कर्ज A मुद्दल';

  @override
  String get falcLblLoanARate => 'कर्ज A दर (%)';

  @override
  String get falcLblLoanATenure => 'कर्ज A कालावधी';

  @override
  String get falcLblLoanATenureUnit => 'कर्ज A कालावधी एकक';

  @override
  String get falcLblLoanBPrincipal => 'कर्ज B मुद्दल';

  @override
  String get falcLblLoanBRate => 'कर्ज B दर (%)';

  @override
  String get falcLblLoanBTenure => 'कर्ज B कालावधी';

  @override
  String get falcLblLoanBTenureUnit => 'कर्ज B कालावधी एकक';

  @override
  String get falcLblProcessingFee => 'प्रक्रिया शुल्क';

  @override
  String get falcLblProcessingFeeType => 'प्रक्रिया शुल्क प्रकार';

  @override
  String get falcLblTaxOnProcFee => 'प्रक्रिया शुल्कावरील कर';

  @override
  String get falcLblTaxOnProcFeePct => 'प्रक्रिया शुल्कावरील कर (%)';

  @override
  String get falcLblOtherCharges => 'इतर शुल्क';

  @override
  String get falcLblFeePaymentMethod => 'शुल्क भरणा पद्धत';

  @override
  String get falcLblTotalCharges => 'एकूण शुल्क';

  @override
  String get falcLblNetLoanDisbursement => 'निव्वळ कर्ज वितरण';

  @override
  String get falcLblDtiRatio => 'कर्ज-उत्पन्न प्रमाण';

  @override
  String get falcLblTotalMonthlyDebtPay => 'एकूण मासिक कर्ज देयके';

  @override
  String get falcLblRemainingIncome => 'शिल्लक उत्पन्न';

  @override
  String get falcLblMonthlyDebt => 'मासिक कर्ज';

  @override
  String get falcLblMonthlyIncome => 'मासिक उत्पन्न';

  @override
  String get falcLblRiskBand => 'धोका पातळी';

  @override
  String get falcLblLowRisk => 'कमी धोका';

  @override
  String get falcLblModerateRisk => 'मध्यम धोका';

  @override
  String get falcLblElevatedRisk => 'वाढलेला धोका';

  @override
  String get falcLblHighRisk => 'अत्यधिक धोका';

  @override
  String get falcLblCardBalance => 'कार्ड शिल्लक';

  @override
  String get falcLblOutstandingCardBal => 'थकीत कार्ड शिल्लक';

  @override
  String get falcLblFixedMonthlyPay => 'निश्चित मासिक देयक';

  @override
  String get falcLblMonthsToPayOff => 'परतफेडीचे महिने';

  @override
  String get falcLblEstPayoffDuration => 'अंदाजित परतफेड कालावधी';

  @override
  String get falcLblMinPayPct => 'किमान देयक (%)';

  @override
  String get falcLblMinPayAmount => 'किमान देयक रक्कम';

  @override
  String get falcLblCreditUtilization => 'क्रेडिट वापर';

  @override
  String get falcLblAvailableLimit => 'उपलब्ध मर्यादा';

  @override
  String get falcLblUsedCredit => 'वापरलेले क्रेडिट';

  @override
  String get falcLblTotalCreditLimit => 'एकूण क्रेडिट मर्यादा';

  @override
  String get falcLblMonthlyInvestment => 'मासिक गुंतवणूक';

  @override
  String get falcLblMonthlySipAmount => 'मासिक SIP रक्कम';

  @override
  String get falcLblExpectedReturnPa => 'अपेक्षित परतावा (% वार्षिक)';

  @override
  String get falcLblExpectedReturnPct => 'अपेक्षित परतावा (%)';

  @override
  String get falcLblMaturityAmount => 'मुदतपूर्ती रक्कम';

  @override
  String get falcLblTotalInvested => 'एकूण गुंतवणूक';

  @override
  String get falcLblTotalInvestedAmt => 'एकूण गुंतवलेली रक्कम';

  @override
  String get falcLblEstimatedReturns => 'अंदाजित परतावा';

  @override
  String get falcLblLumpsumAmount => 'एकमुस्त रक्कम';

  @override
  String get falcLblDepositAmount => 'ठेव रक्कम';

  @override
  String get falcLblCompoundingFreq => 'चक्रवाढ वारंवारता';

  @override
  String get falcLblMaturityGuaranteed => 'मुदतपूर्ती रक्कम (हमी)';

  @override
  String get falcLblInterestEarned => 'मिळालेले व्याज';

  @override
  String get falcLblMonthlyDeposit => 'मासिक ठेव';

  @override
  String get falcLblTotalDeposited => 'एकूण जमा';

  @override
  String get falcLblPrincipalDeposited => 'जमा मुद्दल';

  @override
  String get falcLblAnnualDepositPpf => 'वार्षिक ठेव (कमाल ₹1.5L)';

  @override
  String get falcLblTenureMin15 => 'कालावधी (किमान १५ वर्षे)';

  @override
  String get falcLblPpfRate => 'PPF व्याज दर (% वार्षिक)';

  @override
  String get falcLblPpfMaturityValue => 'PPF मुदतपूर्ती मूल्य';

  @override
  String get falcLblTaxFreeInterest => 'करमुक्त व्याज';

  @override
  String get falcLblMonthlyNpsContrib => 'मासिक NPS योगदान';

  @override
  String get falcLblAnnuityAllocPct => 'वार्षिकी वाटप (%)';

  @override
  String get falcLblEstNpsCorpus => 'अंदाजित NPS निधी';

  @override
  String get falcLblLumpsumWithdrawal => 'एकमुस्त काढणे';

  @override
  String get falcLblAnnuityCorpus => 'वार्षिकी निधी';

  @override
  String get falcLblTotalContribution => 'एकूण योगदान';

  @override
  String get falcLblTotalContributions => 'एकूण योगदाने';

  @override
  String get falcLblMonthlyBasicDa => 'मासिक मूळ पगार + DA';

  @override
  String get falcLblEmployeeSharePct => 'कर्मचारी हिस्सा (%)';

  @override
  String get falcLblEmployerEpfSharePct => 'मालकाचा EPF हिस्सा (%)';

  @override
  String get falcLblEpfInterestRate => 'EPF व्याज दर (%)';

  @override
  String get falcLblEstEpfCorpus => 'अंदाजित EPF निधी';

  @override
  String get falcLblInitialValue => 'सुरुवातीचे मूल्य';

  @override
  String get falcLblFinalValue => 'अंतिम मूल्य';

  @override
  String get falcLblAmountInvested => 'गुंतवलेली रक्कम';

  @override
  String get falcLblAmountReturned => 'परत मिळालेली रक्कम';

  @override
  String get falcLblNetGainLoss => 'निव्वळ नफा / तोटा';

  @override
  String get falcLblInitialCorpus => 'सुरुवातीचा निधी';

  @override
  String get falcLblMonthlyWithdrawal => 'मासिक काढणे';

  @override
  String get falcLblTotalWithdrawn => 'एकूण काढलेले';

  @override
  String get falcLblChitValue => 'चिट मूल्य';

  @override
  String get falcLblAuctionDiscountPct => 'लिलाव सवलत (%)';

  @override
  String get falcLblForemanCommPct => 'फोरमॅन कमिशन (%)';

  @override
  String get falcLblEstNetPayout => 'अंदाजित निव्वळ रक्कम';

  @override
  String get falcLblAuctionDiscountAmt => 'लिलाव सवलत रक्कम';

  @override
  String get falcLblForemanCommSep => 'फोरमॅन कमिशन (स्वतंत्रपणे दर्शवलेले)';

  @override
  String get falcLblEstDividend => 'अंदाजित लाभांश';

  @override
  String get falcLblEstMonthlyDivMember => 'प्रति सदस्य अंदाजित मासिक लाभांश';

  @override
  String get falcLblEstNetBenefit => 'अंदाजित निव्वळ फायदा';

  @override
  String get falcLblGrossAnnualSalary => 'एकूण वार्षिक पगार';

  @override
  String get falcLblEligibleViaDed => 'पात्र VI-A वजावट (जुनी)';

  @override
  String get falcLblTotalTaxLiability => 'एकूण कर दायित्व';

  @override
  String get falcLblStandardDeduction => 'मानक वजावट';

  @override
  String get falcLblSlabTaxBefore87A => 'स्लॅब कर (87A सवलतीपूर्वी)';

  @override
  String get falcLblSection87ARebate => 'कलम 87A सवलत';

  @override
  String get falcLblHealthEdCess => 'आरोग्य आणि शिक्षण उपकर (४%)';

  @override
  String get falcLblEffectiveTaxRate => 'प्रभावी कर दर';

  @override
  String get falcLblRecommendedRegime => 'शिफारस केलेली प्रणाली';

  @override
  String get falcLblTaxSaved => 'वाचलेला कर';

  @override
  String get falcLblNewRegimeTax => 'नवीन प्रणाली कर';

  @override
  String get falcLblOldRegimeTax => 'जुनी प्रणाली कर';

  @override
  String get falcLblEligibleDed80C => 'पात्र वजावट (80C/80D/इ.)';

  @override
  String get falcLblGstSlabPct => 'GST स्लॅब (%)';

  @override
  String get falcLblCalcMode => 'गणना पद्धत';

  @override
  String get falcLblBaseAmtExclGst => 'मूळ रक्कम (GST वगळून)';

  @override
  String get falcLblTotalGst => 'एकूण GST';

  @override
  String get falcLblTotalAmtInclGst => 'एकूण रक्कम (GST सह)';

  @override
  String get falcLblCgstSgstEach => 'CGST / SGST (प्रत्येकी)';

  @override
  String get falcLblGrossPayment => 'एकूण देयक';

  @override
  String get falcLblApplicableTdsPct => 'लागू TDS (%)';

  @override
  String get falcLblTdsAmount => 'TDS रक्कम';

  @override
  String get falcLblNetPayment => 'निव्वळ देयक';

  @override
  String get falcLblAnnualBasicDa => 'वार्षिक मूळ पगार + DA';

  @override
  String get falcLblAnnualHraReceived => 'मिळालेले वार्षिक HRA';

  @override
  String get falcLblAnnualRentPaid => 'भरलेले वार्षिक भाडे';

  @override
  String get falcLblCityTier => 'शहर श्रेणी';

  @override
  String get falcLblExemptHra => 'सवलत HRA (कलम 10(13A))';

  @override
  String get falcLblTaxableHra => 'करपात्र HRA';

  @override
  String get falcLblRentMinus10Basic => 'भरलेले भाडे - १०% मूळ';

  @override
  String get falcLbl50OfBasic => 'मूळ पगाराच्या ५०%';

  @override
  String get falcLbl40OfBasic => 'मूळ पगाराच्या ४०%';

  @override
  String get falcLblAnnualCtc => 'वार्षिक CTC';

  @override
  String get falcLblAnnualEmpEpf => 'वार्षिक कर्मचारी EPF';

  @override
  String get falcLblAnnualProfTax => 'वार्षिक व्यवसाय कर';

  @override
  String get falcLblEstMonthlyTakeHome => 'अंदाजित मासिक टेक-होम';

  @override
  String get falcLblAnnualTakeHome => 'वार्षिक टेक-होम';

  @override
  String get falcLblEstAnnualTaxNew => 'अंदाजित वार्षिक कर (नवीन)';

  @override
  String get falcLblAnnualEpfPlusPt => 'वार्षिक EPF + व्य. कर';

  @override
  String get falcLblCurrentMonthlySalary => 'सध्याचा मासिक पगार';

  @override
  String get falcLblHikePct => 'वाढ टक्केवारी (%)';

  @override
  String get falcLblRevisedSalary => 'सुधारित पगार';

  @override
  String get falcLblIncrementAmount => 'वाढ रक्कम';

  @override
  String get falcLblAnnualRevisedCtc => 'वार्षिक सुधारित CTC';

  @override
  String get falcLblLastBasicDa => 'शेवटचा मासिक मूळ पगार + DA';

  @override
  String get falcLblCompletedYears => 'पूर्ण केलेली सेवा वर्षे';

  @override
  String get falcLblEstGratuity => 'अंदाजित ग्रॅच्युइटी';

  @override
  String get falcLblEligibilityStatus => 'पात्रता स्थिती';

  @override
  String get falcLblEligible5Plus => 'पात्र (५+ वर्षे)';

  @override
  String get falcLblNotEligible5 => 'अपात्र (< ५ वर्षे)';

  @override
  String get falcLblMonthlyGrossSalary => 'मासिक एकूण पगार';

  @override
  String get falcLblPolicyWorkingDays => 'धोरण कामाचे दिवस / महिना';

  @override
  String get falcLblUnpaidLeaveDays => 'बिनपगारी रजा दिवस';

  @override
  String get falcLblLeaveDeduction => 'रजा कपात';

  @override
  String get falcLblNetSalaryPayable => 'देय निव्वळ पगार';

  @override
  String get falcLblPerDayRate => 'प्रतिदिन दर';

  @override
  String get falcLblCurrentAge => 'सध्याचे वय';

  @override
  String get falcLblRetirementAge => 'निवृत्तीचे वय';

  @override
  String get falcLblExistingRetSavings => 'सध्याची निवृत्ती बचत';

  @override
  String get falcLblExpRetDurYears => 'अपेक्षित निवृत्ती कालावधी (वर्षे)';

  @override
  String get falcLblExpAnnualInvRet => 'अपेक्षित वार्षिक गुंतवणूक परतावा (%)';

  @override
  String get falcLblExpAnnualInflation => 'अपेक्षित वार्षिक महागाई दर (%)';

  @override
  String get falcLblCurrMonthlyLiving => 'सध्याचा मासिक राहणीमान खर्च';

  @override
  String get falcLblExpPostRetReturn => 'निवृत्तीनंतरचा अपेक्षित परतावा (%)';

  @override
  String get falcLblYearsUntilRet => 'निवृत्तीपर्यंतची वर्षे';

  @override
  String get falcLblEstRetCorpus => 'अंदाजित निवृत्ती निधी';

  @override
  String get falcLblReqRetCorpus => 'आवश्यक निवृत्ती निधी';

  @override
  String get falcLblEstInvReturns => 'अंदाजित गुंतवणूक परतावा';

  @override
  String get falcLblInflAdjRetExp => 'महागाई-समायोजित मासिक निवृत्ती खर्च';

  @override
  String get falcLblRetSurplusShortfall => 'निवृत्ती निधी अतिरिक्त किंवा तूट';

  @override
  String get falcLblReqMonthlyInv => 'आवश्यक मासिक गुंतवणूक';

  @override
  String get falcLblAvailDownPay => 'उपलब्ध डाउन पेमेंट';

  @override
  String get falcLblHomeLoanRate => 'गृहकर्ज दर (%)';

  @override
  String get falcLblAffordableHomePrice => 'परवडणारी घराची किंमत';

  @override
  String get falcLblMaxHomeLoan => 'कमाल गृहकर्ज';

  @override
  String get falcLblMaxMonthlyEmi45 => 'कमाल मासिक EMI (४५%)';

  @override
  String get falcLblCashBankBal => 'रोख आणि बँक शिल्लक';

  @override
  String get falcLblSavingsInvestments => 'बचत आणि गुंतवणूक';

  @override
  String get falcLblPropertyAssets => 'मालमत्ता आणि संपत्ती';

  @override
  String get falcLblOutstandingLoans => 'थकीत कर्जे';

  @override
  String get falcLblOtherLiabilities => 'इतर दायित्वे';

  @override
  String get falcLblTotalAssets => 'एकूण मालमत्ता';

  @override
  String get falcLblTotalLiabilities => 'एकूण दायित्वे';

  @override
  String get falcLblUnallocatedBal => 'अवाटप / शिल्लक';

  @override
  String get falcLblTotalAllocated => 'एकूण वाटप';

  @override
  String get falcLblSavingsRate => 'बचत दर';

  @override
  String get falcLblPurchaseName => 'खरेदीचे नाव';

  @override
  String get falcLblPurchaseAmount => 'खरेदी रक्कम';

  @override
  String get falcLblAvailLiquidBal => 'उपलब्ध रोख शिल्लक';

  @override
  String get falcLblExpConfIncome30 =>
      'अपेक्षित निश्चित उत्पन्न — पुढील ३० दिवस';

  @override
  String get falcLblUpcomingBills30 => 'आगामी बिले — पुढील ३० दिवस';

  @override
  String get falcLblExistingEmis30 => 'सध्याचे EMI — पुढील ३० दिवस';

  @override
  String get falcLblPlannedSavings30 => 'नियोजित बचत — पुढील ३० दिवस';

  @override
  String get falcLblEmergencyReserve => 'आपत्कालीन राखीव निधी';

  @override
  String get falcLblEmiDownPayment => 'EMI डाउन पेमेंट';

  @override
  String get falcLblEmiAnnualRate => 'EMI वार्षिक दर (%)';

  @override
  String get falcLblEmiTenureMonths => 'EMI कालावधी (महिने)';

  @override
  String get falcLblAvailBalBefore => 'खरेदीपूर्वी उपलब्ध शिल्लक';

  @override
  String get falcLblImmPurchasePay => 'तात्काळ खरेदी देयक';

  @override
  String get falcLblTotalLoanInterest => 'एकूण कर्ज व्याज';

  @override
  String get falcLblTotalPurchaseCost => 'एकूण खरेदी खर्च';

  @override
  String get falcLblSavingsImpact => 'बचत परिणाम';

  @override
  String get falcLblReserveImpact => 'आपत्कालीन राखीव परिणाम';

  @override
  String get falcLblRemainingAvailCash => 'शिल्लक उपलब्ध रोख';

  @override
  String get falcLblBetterValue => 'उत्तम मूल्य';

  @override
  String get falcLblOptionA => 'पर्याय A';

  @override
  String get falcLblOptionB => 'पर्याय B';

  @override
  String get falcLblEqualValue => 'समान मूल्य';

  @override
  String get falcLblNotCalculated => 'मोजलेले नाही';

  @override
  String get falcLblOptionAPrice => 'पर्याय A किंमत';

  @override
  String get falcLblOptionAQty => 'पर्याय A प्रमाण / वजन';

  @override
  String get falcLblOptionBPrice => 'पर्याय B किंमत';

  @override
  String get falcLblOptionBQty => 'पर्याय B प्रमाण / वजन';

  @override
  String get falcLblOptionAUnitPrice => 'पर्याय A युनिट किंमत';

  @override
  String get falcLblOptionBUnitPrice => 'पर्याय B युनिट किंमत';

  @override
  String get falcLblApplianceWatts => 'उपकरण शक्ती (वॅट्स)';

  @override
  String get falcLblUsageHoursDay => 'वापर तास / दिवस';

  @override
  String get falcLblElecTariffKwh => 'वीज दर / kWh';

  @override
  String get falcLblMonthlyElecCost => 'मासिक वीज खर्च';

  @override
  String get falcLblDailyUnitsKwh => 'दैनिक युनिट्स (kWh)';

  @override
  String get falcLblDailyCost => 'दैनिक खर्च';

  @override
  String get falcLblAnnualCost => 'वार्षिक खर्च';

  @override
  String get falcLblDailyTravelKm => 'दैनिक प्रवास अंतर (किमी)';

  @override
  String get falcLblFuelEfficiency => 'इंधन कार्यक्षमता (किमी/लिटर)';

  @override
  String get falcLblPricePerLitre => 'प्रति लिटर किंमत';

  @override
  String get falcLblCommutingDays => 'दरमहा प्रवासाचे दिवस';

  @override
  String get falcLblMonthlyFuelCost => 'मासिक इंधन खर्च';

  @override
  String get falcLblDailyFuelCost => 'दैनिक इंधन खर्च';

  @override
  String get falcLblAnnualFuelCost => 'वार्षिक इंधन खर्च';

  @override
  String get falcLblMonthlyFuelCons => 'मासिक इंधन वापर';

  @override
  String get falcLblValuePercentage => 'मूल्य / टक्केवारी';

  @override
  String get falcLblBaseTotalValue => 'मूळ / एकूण मूल्य';

  @override
  String get falcLblOriginalPrice => 'मूळ किंमत';

  @override
  String get falcLblDiscountPct => 'सवलत (%)';

  @override
  String get falcLblFinalPrice => 'अंतिम किंमत';

  @override
  String get falcLblYouSave => 'तुमची बचत';

  @override
  String get falcLblGoldWeightGrams => 'सोन्याचे वजन (ग्रॅम)';

  @override
  String get falcLblGoldPriceGram => 'प्रति ग्रॅम सोन्याचा भाव';

  @override
  String get falcLblMakingChargesType => 'घडणावळ प्रकार';

  @override
  String get falcLblMakingCharges => 'घडणावळ';

  @override
  String get falcLblWastagePct => 'घट (%)';

  @override
  String get falcLblGoldValue => 'सोन्याचे मूल्य';

  @override
  String get falcLblWastageAmount => 'घट रक्कम';

  @override
  String get falcLblFinalPurchasePrice => 'अंतिम खरेदी किंमत';

  @override
  String get falcLblFromCurrency => 'कोणत्या चलनातून';

  @override
  String get falcLblToCurrency => 'कोणत्या चलनात';

  @override
  String get falcLblExchangeRate => 'विनिमय दर';

  @override
  String falcLblConvertedCur(String cur) {
    return 'रूपांतरित ($cur)';
  }

  @override
  String falcLblManualExRate(String cur) {
    return 'मॅन्युअल विनिमय दर (1 $cur)';
  }

  @override
  String get falcExpReducingEmi => 'कमी होणारी शिल्लक मासिक चक्रवाढ EMI सूत्र.';

  @override
  String get falcExpStdLoanInterest =>
      'मानक मासिक कमी होणारी शिल्लक कर्ज व्याज गणना.';

  @override
  String get falcExpPrepayment =>
      'शून्य मुदतपूर्व दंडासह नियमित अतिरिक्त मासिक मुद्दल परतफेड गृहीत धरली आहे.';

  @override
  String get falcExpLoanComp =>
      'दोन कमी होणाऱ्या शिल्लक कर्ज प्रस्तावांमधील एकूण परतफेडीची तुलना करते.';

  @override
  String get falcExpEmiAssump =>
      'अंदाजित कमी होणारी शिल्लक EMI. प्रत्यक्ष शुल्क आणि दर बदल भिन्न असू शकतात.';

  @override
  String get falcExpMarketMonthly =>
      'बाजार-आधारित परतावा अंदाजित आहे, हमी नाही; मासिक चक्रवाढ.';

  @override
  String get falcExpMarketAnnual =>
      'वार्षिक चक्रवाढ गृहीत धरून बाजार-आधारित परतावा अंदाजित केला आहे.';

  @override
  String get falcExpFdReturns => 'करापूर्वीचा अंदाजित मुदत ठेव परतावा.';

  @override
  String get falcExpRdModel => 'भारतीय बँक RD मानक त्रैमासिक चक्रवाढ मॉडेल.';

  @override
  String get falcExpPpfLaw =>
      'कमाल ₹1,50,000/वर्ष PPF मर्यादा लागू; भारतीय कायद्यानुसार EEE करमुक्त.';

  @override
  String get falcExpNpsRule =>
      'बाजार-आधारित NPS अंदाज; वयाच्या ६० व्या वर्षी किमान ४०% वार्षिकी वाटप.';

  @override
  String get falcExpEpfNote => 'उदाहरणात्मक EPF अंदाज, अधिकृत EPFO विवरण नाही.';

  @override
  String get falcExpBudget =>
      'मासिक उत्पन्नाशी वाटप केलेल्या गरजा, इच्छा आणि बचतीची तुलना करते.';

  @override
  String get falcExpPriceComp =>
      'दोन पर्यायांमधील प्रति युनिट (ग्रॅम, मिली, नग इ.) खर्चाची तुलना करते.';

  @override
  String get falcExpElec => 'दरमहा ३० दिवसांत १ kWh = १,००० वॅट-तास.';

  @override
  String get falcExpFuel =>
      'स्थिर इंधन किंमत, प्रवास अंतर आणि वाहन कार्यक्षमता गृहीत धरते.';

  @override
  String get falcExpPct => 'मानक द्विदिश टक्केवारी गणना.';

  @override
  String get falcExpGold =>
      'निवडलेल्या निश्चित किंवा टक्केवारी पद्धतीने घडणावळ मोजली जाते. घट ही सोन्याच्या मूल्याची टक्केवारी आहे; एकूण रकमेवर GST लागू होतो.';

  @override
  String get falcExpCurrency =>
      'मॅन्युअल विनिमय दर पद्धत (लाइव्ह FX फीड नाही; दर वापरकर्त्याने दिलेला).';

  @override
  String get falcExpSimNote =>
      'फक्त सिम्युलेशन — कोणतेही प्रत्यक्ष व्यवहार नाहीत. EMI परिस्थिती ३० दिवसांत एक हप्ता गृहीत धरते.';

  @override
  String get falcExpRetirementNote =>
      'अंदाजित परताव्याची हमी नाही. गुंतवणूक महिन्याच्या शेवटी केली जाते. कर आणि शुल्क वगळले आहेत.';

  @override
  String falcExpTaxCompare(String fy) {
    return 'पडताळलेल्या भारतीय कर स्लॅबनुसार $fy साठी तुलना.';
  }

  @override
  String falcExpTaxSlabs(String fy) {
    return '$fy साठी पडताळलेल्या भारतीय आयकर स्लॅबनुसार मोजलेले.';
  }

  @override
  String falcExpSalaryTax(String fy) {
    return 'नवीन कर प्रणाली ($fy) अंतर्गत कर्मचारी EPF आणि व्यवसाय कर वजा करून अंदाजित.';
  }

  @override
  String falcExpDiscountPct(String pct) {
    return 'मूळ MRP वर $pct% सवलत लागू होते.';
  }

  @override
  String falcExpGstMode(String rate, String mode) {
    return 'पद्धत: $rate% GST वर $mode.';
  }

  @override
  String falcExpLeavePolicy(String days) {
    return 'कंपनीच्या धोरणानुसार (दरमहा $days दिवस) मोजलेले.';
  }

  @override
  String falcExpCompoundN(String n) {
    return 'A = P × (1 + r/n)^(n×t), वर्षाला n = $n चक्रवाढ कालावधी.';
  }

  @override
  String falcExpFoirPct(String pct) {
    return 'सध्याच्या EMI नंतर $pct% FOIR प्रमाण गृहीत धरते.';
  }

  @override
  String get falcExpHomeAffordFoir =>
      'एकूण मासिक उत्पन्नाच्या ४५% पर्यंत गृहकर्ज EMI साठी वाटप करते.';

  @override
  String get falcExpHraRule =>
      'जुन्या कर प्रणालीत ३ वैधानिक अटींपैकी किमान रकमेस HRA सवलत लागू होते.';

  @override
  String get falcExpGratuityFormula =>
      'ग्रॅच्युइटी कायदा सूत्र: (शेवटचा मूळ + DA) × (15/26) × पूर्ण वर्षे (५+ वर्षे आवश्यक).';

  @override
  String get falcExpTdsNote =>
      'योग्य कर दर टाका; कलम मर्यादा आणि PAN नियम आपोआप तपासले जात नाहीत.';

  @override
  String get falcExpCcMinPay =>
      'देयक म्हणजे शिल्लक रकमेची टक्केवारी किंवा किमान रक्कम यापैकी मोठी रक्कम होय. नवीन खरेदी समाविष्ट नाही.';

  @override
  String get falcExpSwpNote =>
      'बाजार-आधारित परतावा गृहीतक; महिन्याच्या शेवटी पैसे काढले जातात.';

  @override
  String get falcExpChitNote =>
      'सोपा अंदाज: प्रविष्ट केलेला मासिक लाभांश पूर्ण कालावधीने गुणून लिलाव सवलतीनंतर चिट रकमेत जोडला जातो. फोरमॅन कमिशन स्वतंत्रपणे दर्शवले आहे.';

  @override
  String get falcExpCagrFormula =>
      'CAGR = (अंतिम / प्रारंभिक)^(१ / वर्षे) - १.';

  @override
  String get falcExpRoiFormula =>
      'ROI = ((अंतिम मूल्य - प्रारंभिक गुंतवणूक) / प्रारंभिक गुंतवणूक) × १००.';

  @override
  String get falcExpNetWorthFormula =>
      'निव्वळ संपत्ती = एकूण मालमत्ता - एकूण दायित्वे.';

  @override
  String get falcExpDtiFormula =>
      'DTI = (एकूण मासिक कर्ज जबाबदाऱ्या / एकूण मासिक उत्पन्न) × १००.';

  @override
  String get tradingDocsHeroTitle => 'सोशल ट्रेडिंग आणि वेल्थ अकादमी';

  @override
  String get tradingDocsHeroMainValue => '४ मास्टरी अकादमी';

  @override
  String get tradingDocsHeroSubtitle =>
      'स्टॉक ट्रेडिंग, स्वयंचलित गुंतवणूक, म्युच्युअल फंड किंवा सुरक्षित सॉवरेन गोल्ड बाँड्समध्ये प्राविण्य मिळवा';

  @override
  String get tradingDocsBadgeCampus => 'एकात्मिक वेल्थ कॅम्पस';

  @override
  String get tradingDocsChipModulesLabel => 'कोर्स मॉड्यूल्स';

  @override
  String get tradingDocsChipModulesValue => '२५ धडे';

  @override
  String get tradingDocsChipSandboxLabel => 'ट्रेडिंग सँडबॉक्स';

  @override
  String get tradingDocsChipSandboxValue => 'रिअलटाइम पेपर';

  @override
  String get tradingDocsChipCertLabel => 'प्रमाणपत्र';

  @override
  String get tradingDocsChipCertValue => 'SEBI सुसंगत';

  @override
  String get tradingDocsBannerTitle => 'सोशल ट्रेडिंग आणि फायनान्स अकादमी';

  @override
  String get tradingDocsBannerSubtitle =>
      'आजच तुमच्या आर्थिक शिक्षणाचा प्रवास सुरू करा. सोप्या, टप्प्याटप्प्याने धड्यांसह स्टॉक ट्रेडिंग, स्वयंचलित गुंतवणूक, म्युच्युअल फंड किंवा सुरक्षित गोल्ड बाँड्समध्ये प्राविण्य मिळवण्यासाठी खालील एक कोर्स निवडा.';

  @override
  String get tradingDocsCourse1Title => 'एंटरप्राइज ट्रेडिंग अकादमी';

  @override
  String get tradingDocsCourse1Badge => 'स्टॉक ट्रेडिंग';

  @override
  String get tradingDocsCourse1Desc =>
      'स्टॉक चार्ट वाचणे, कंपनीच्या आर्थिक बाबींचे विश्लेषण करणे आणि सोप्या ट्रेडिंग धोरणे शिकण्यासाठी २५ धड्यांचा संपूर्ण कोर्स.';

  @override
  String get tradingDocsCourse2Title => 'SIP वेल्थ बिल्डर';

  @override
  String get tradingDocsCourse2Badge => 'SIP आणि चक्रवाढ';

  @override
  String get tradingDocsCourse2Desc =>
      'पद्धतशीर योजना कशा तयार कराव्यात, मासिक बचत आपोआप कशी वाढवावी आणि ध्येये गाठण्यासाठी चक्रवाढ कशी वापरावी हे जाणून घ्या.';

  @override
  String get tradingDocsCourse3Title => 'म्युच्युअल फंड मास्टरक्लास';

  @override
  String get tradingDocsCourse3Badge => 'म्युच्युअल फंड';

  @override
  String get tradingDocsCourse3Desc =>
      'सर्वोत्तम कामगिरी करणारे फंड निवडणे, इंडेक्स फंड समजून घेणे आणि गुंतवणूक शुल्क कमी करणे यावरील सोपा मास्टरक्लास.';

  @override
  String get tradingDocsCourse4Title => 'पर्यायी मालमत्ता आणि कर्जरोखे';

  @override
  String get tradingDocsCourse4Badge => 'सोने आणि सुरक्षित बाँड्स';

  @override
  String get tradingDocsCourse4Desc =>
      'सुरक्षित सरकारी योजना, गोल्ड बाँड्स आणि भाड्याच्या रिअल इस्टेटमधून स्थिर परतावा मिळवण्यासाठी व्यावसायिक मार्गदर्शक.';

  @override
  String get tradingDocsCourse5Title => 'क्रिप्टो आणि Web3 मूलतत्त्वे';

  @override
  String get tradingDocsCourse5Badge => 'क्रिप्टो आणि WEB3';

  @override
  String get tradingDocsCourse5Desc =>
      'स्मार्ट कॉन्ट्रॅक्ट्स, विकेंद्रित एक्सचेंजेस आणि भारतीय क्रिप्टो कर नियम समजावून सांगणारा २५ धड्यांचा व्यावहारिक कोर्स.';

  @override
  String get tradingDocsCourse6Title => 'बिटकॉइन मास्टरक्लास';

  @override
  String get tradingDocsCourse6Badge => 'बिटकॉइन हार्ड मनी';

  @override
  String get tradingDocsCourse6Desc =>
      'बिटकॉइन मायनिंग, 21M हार्ड कॅप आणि कोल्ड स्टोरेज वॉलेट्सची माहिती देणारा २५ धड्यांचा व्यावसायिक अभ्यासक्रम.';

  @override
  String get tradingDocsLaunchTrack => 'लर्निंग ट्रॅक सुरू करा';

  @override
  String get partnerLaunchTitle => 'पार्टनर लॉन्च डेस्क (PLD)';

  @override
  String get partnerLaunchComingSoon => 'लवकरच येत आहे';

  @override
  String get partnerLaunchStayTuned =>
      'जोडून राहा! काहीतरी रोमांचक लवकरच येत आहे.';

  @override
  String get partnerLaunchRocketSemantic =>
      'ढगांमधून उड्डाण करणारे हिरवे रॉकेट';

  @override
  String get falcLblAnnualInterestRate => 'वार्षिक व्याजदर (%)';

  @override
  String get falcLblAnnualRate => 'वार्षिक दर (%)';

  @override
  String get falcLblInterestRatePaPct => 'व्याजदर (% प्र.व.)';

  @override
  String get falcLblInterestRate => 'व्याजदर';

  @override
  String get falcLblCagrPct => 'CAGR %';

  @override
  String get falcLblRoiPct => 'ROI %';

  @override
  String get falcLblCompoundInterest => 'चक्रवाढ व्याज';

  @override
  String get falcLblSimpleInterest => 'सरळ व्याज';

  @override
  String get falcLblEstMarketReturns => 'अंदाजित बाजार परतावा';

  @override
  String get falcLblEstMaturityValue => 'अंदाजित परिपक्वता मूल्य';

  @override
  String get falcLblEstMonthlyPayment => 'अंदाजित मासिक पेमेंट';

  @override
  String get falcLblExistingEmis => 'विद्यमान ईएमआय';

  @override
  String get falcLblFinancialYear => 'आर्थिक वर्ष';

  @override
  String get falcLblGrossAnnualIncome => 'एकूण वार्षिक उत्पन्न';

  @override
  String get falcLblGstPct => 'जीएसटी (%)';

  @override
  String get falcLblGstExclusive => 'जीएसटी वगळून';

  @override
  String get falcLblGstInclusive => 'जीएसटी सहित';

  @override
  String get falcLblInvestedAmount => 'गुंतवलेली रक्कम';

  @override
  String get falcLblMonthlyContribution => 'मासिक योगदान';

  @override
  String get falcLblMonthlyNetIncome => 'मासिक निव्वळ उत्पन्न';

  @override
  String get falcLblNetWorth => 'निव्वळ संपत्ती';

  @override
  String get falcLblNewRegime => 'नवीन कर प्रणाली';

  @override
  String get falcLblOldRegime => 'जुनी कर प्रणाली';

  @override
  String get falcLblOutstandingBalance => 'थकित शिल्लक';

  @override
  String get falcLblPaymentMethod => 'पेमेंट पद्धत';

  @override
  String get falcLblProjBalAfter30 => '३० दिवसांनंतर अंदाजित शिल्लक';

  @override
  String get falcLblRemainingBalance => 'उर्वरित शिल्लक';

  @override
  String get falcLblTaxAmount => 'कर रक्कम';

  @override
  String get falcLblTaxRegime => 'कर प्रणाली';

  @override
  String get falcLblTaxableIncome => 'करपात्र उत्पन्न';

  @override
  String get falcLblTotalAmount => 'एकूण रक्कम';

  @override
  String get falcLblTotalGrowth => 'एकूण वाढ';

  @override
  String get falcLblTotalInterestEarned => 'मिळालेले एकूण व्याज';

  @override
  String get falcLblTotalSavings => 'एकूण बचत';

  @override
  String get falcLblYearsToRetirement => 'निवृत्तीची वर्षे';

  @override
  String get falcOptDeductedFromLoanAmt => 'कर्जाच्या रकमेतून वजा';

  @override
  String get falcOptChargesPaidSep => 'शुल्क स्वतंत्रपणे भरले';

  @override
  String get falcExpAnnualDedExceedCtc =>
      'वार्षिक कपात वार्षिक CTC पेक्षा जास्त आहे.';

  @override
  String get falcExpChargesExceedLoan =>
      'शुल्क कर्जाच्या रकमेपेक्षा जास्त आहे.';

  @override
  String get falcExpDiscountsExceedOrig =>
      'सवलत मूळ किमतीपेक्षा जास्त असू शकत नाही.';

  @override
  String get falcExpMinPayNoCover =>
      'किमान पेमेंट व्याज भरत नाही; शिल्लक कमी होणार नाही.';

  @override
  String get falcExpMonthlyPayExceedInt =>
      'मासिक पेमेंट पहिल्या महिन्याच्या व्याजापेक्षा जास्त असावे.';

  @override
  String get falcExpRetireGtCurrent =>
      'निवृत्तीचे वय सध्याच्या वयापेक्षा जास्त असावे.';

  @override
  String get falcExpClearWithin100Yrs =>
      'हे पेमेंट १०० वर्षांत शिल्लक संपवणार नाही.';

  @override
  String get falcExpUnpaidExceedWorking =>
      'बिनपगारी रजेचे दिवस महिन्याच्या कामकाजाच्या दिवसांपेक्षा जास्त असू शकत नाहीत.';

  @override
  String get falcExpEpfConstBasic =>
      'स्थिर मूळ वेतन आणि EPFO ने जाहीर केलेला वार्षिक व्याजदर गृहीत धरला आहे.';

  @override
  String get falcExpConstAprNoFees =>
      'स्थिर APR, नवीन खरेदी किंवा विलंब शुल्क नाही.';

  @override
  String get falcExpDirectHike =>
      'सध्याच्या मासिक/वार्षिक वेतनावर थेट टक्केवारी वाढ.';

  @override
  String get falcExpEstActualDiffer =>
      'अंदाजित निकाल; प्रत्यक्ष अटी आणि पूर्णांक भिन्न असू शकतात.';

  @override
  String get falcExpGrowthVary =>
      'प्रातिनिधिक वाढीचा अंदाज. प्रत्यक्ष परतावा बदलू शकतो.';

  @override
  String get falcExpNpsVerify => 'प्रातिनिधिक NPS गणना. लागू NPS नियम तपासा.';

  @override
  String get falcExpProcFeeTax =>
      'कर फक्त प्रोसेसिंग शुल्कावर लागू होतो. इतर शुल्क प्रविष्ट केल्याप्रमाणे जोडले जातात; कर्जदात्यानुसार त्यांची कर आकारणी भिन्न असू शकते.';

  @override
  String get falcExpUtilExceed100 =>
      'शिल्लक निश्चित मर्यादेपेक्षा जास्त झाल्यास वापर १००% पेक्षा जास्त होऊ शकतो.';

  @override
  String falcExpFdCompoundedN(String n) {
    return 'मुदत ठेव परतावा वर्षातून $n वेळा चक्रवाढ होतो (लागू असल्यास TDS पूर्वी).';
  }

  @override
  String get finProCancel => 'रद्द करा';

  @override
  String get finProSend => 'पाठवा';

  @override
  String get finProIcaiTitle => 'ICAI सदस्य प्रमाणपत्रे सत्यापित करा';

  @override
  String get finProIcaiSubtitle =>
      'संस्थात्मक CA मान्यतेसाठी तुमचे अधिकृत सदस्यत्व रेकॉर्ड सबमिट करा.';

  @override
  String get finProIcaiSubmittedMsg =>
      'संस्थात्मक पडताळणीसाठी ICAI प्रमाणपत्रे यशस्वीरित्या सबमिट केली गेली.';

  @override
  String get finProIcaiFullName => 'CA पूर्ण नाव';

  @override
  String get finProIcaiFullNameHint => 'उदा. CA राजेश शर्मा';

  @override
  String get finProIcaiFirmName => 'फर्म / प्रॅक्टिसचे नाव';

  @override
  String get finProIcaiFirmNameHint => 'उदा. शर्मा अँड असोसिएट्स LLP';

  @override
  String get finProIcaiMembershipNo => 'ICAI सदस्यत्व / नोंदणी क्र.';

  @override
  String get finProIcaiEmail => 'व्यावसायिक ईमेल';

  @override
  String get finProIcaiCopLabel => 'प्रॅक्टिस प्रमाणपत्र (COP)';

  @override
  String get finProIcaiDesignationLabel => 'सदस्य पदनाम';

  @override
  String get finProIcaiChapterLabel => 'ICAI प्रादेशिक परिषद चॅप्टर';

  @override
  String get finProIcaiAddressLabel => 'व्यावसायिक कार्यालयाचा पत्ता';

  @override
  String get finProIcaiAddressHint =>
      'नोंदणीकृत प्रॅक्टिस पत्ता, शहर, राज्य आणि पिनकोड प्रविष्ट करा...';

  @override
  String get finProIcaiSubmitShort => 'पडताळणी सबमिट करा';

  @override
  String get finProIcaiSubmitFull => 'ICAI पडताळणीसाठी सबमिट करा';

  @override
  String get finProCopActive => 'सक्रिय';

  @override
  String get finProCopInactive => 'निष्क्रिय';

  @override
  String get finProCopApplied => 'अर्ज केलेला';

  @override
  String get finProCopUnderRenewal => 'नूतनीकरणाधीन';

  @override
  String get finProDesigAca => 'असोसिएट सदस्य (ACA)';

  @override
  String get finProDesigFca => 'फेलो सदस्य (FCA)';

  @override
  String get finProErrFullName => 'कृपया तुमचे CA पूर्ण नाव प्रविष्ट करा.';

  @override
  String get finProErrRegNo =>
      'कृपया वैध 6-अंकी ICAI सदस्यत्व / नोंदणी क्र. प्रविष्ट करा.';

  @override
  String get finProErrFirmName =>
      'कृपया तुमच्या फर्म / प्रॅक्टिसचे नाव प्रविष्ट करा.';

  @override
  String get finProErrProfEmail =>
      'कृपया वैध अधिकृत व्यावसायिक ईमेल प्रविष्ट करा.';

  @override
  String get finProRegisterClientTitle => 'नवीन करदाता क्लायंट नोंदणी करा';

  @override
  String get finProTaxpayerFullName => 'करदात्याचे पूर्ण नाव';

  @override
  String get finProEmailAddressUpper => 'ईमेल पत्ता';

  @override
  String get finProTaxRegimeUpper => 'कर प्रणाली';

  @override
  String get finProNewTaxRegime => 'नवीन कर प्रणाली';

  @override
  String get finProOldTaxRegime => 'जुनी कर प्रणाली';

  @override
  String get finProEstAnnualIncome => 'अंदाजित वार्षिक उत्पन्न (₹)';

  @override
  String get finProRegisterClientBtn => 'क्लायंट नोंदणी करा';

  @override
  String get finProRequestDocTitle => 'करदात्याकडून दस्तऐवजाची विनंती करा';

  @override
  String get finProSelectClientUpper => 'क्लायंट निवडा';

  @override
  String get finProSelectClientPlaceholder => 'क्लायंट निवडा...';

  @override
  String get finProRequestTitleUpper => 'विनंती शीर्षक';

  @override
  String get finProRequestTitleHint => 'उदा. Form 16 Q4, Q1 GST लेजर...';

  @override
  String get finProDescInstructionsUpper => 'वर्णन / सूचना';

  @override
  String get finProDescInstructionsHint =>
      'कृपया क्लायंटसाठी सूचनांचे वर्णन करा...';

  @override
  String get finProDocCategoryUpper => 'दस्तऐवज श्रेणी';

  @override
  String get finProPriorityUpper => 'प्राधान्य';

  @override
  String get finProPriorityLow => 'कमी';

  @override
  String get finProPriorityMedium => 'मध्यम';

  @override
  String get finProPriorityHigh => 'उच्च';

  @override
  String get finProPriorityCritical => 'गंभीर';

  @override
  String get finProDocRequestIssued =>
      'दस्तऐवज विनंती यशस्वीरित्या जारी केली गेली.';

  @override
  String get finProIssueRequestBtn => 'विनंती जारी करा';

  @override
  String get finProVerifyInvoiceHeader => 'विक्रेता बीजक सत्यापित करा';

  @override
  String get finProVendorGstin => 'विक्रेता GSTIN';

  @override
  String get finProVendorName => 'विक्रेत्याचे नाव';

  @override
  String get finProInvoiceTotalInr => 'बीजक एकूण रक्कम (INR)';

  @override
  String get finProGstRatePct => 'GST दर %';

  @override
  String get finProMatchGstr2b => 'GSTR-2B जुळवा';

  @override
  String get finProSettleReconciliationBtn => 'मेळ स्थिती निकाली काढा';

  @override
  String get finProInviteTeamTitle => 'नवीन टीम सदस्याला आमंत्रित करा';

  @override
  String get finProEmailMailIdUpper => 'ईमेल पत्ता (मेल आयडी)';

  @override
  String get finProProposedRoleUpper => 'प्रस्तावित भूमिका / पदनाम';

  @override
  String get finProSendInvitationBtn => 'आमंत्रण पाठवा';

  @override
  String get finProErrValidEmail => 'कृपया वैध ईमेल पत्ता प्रविष्ट करा.';

  @override
  String finProInvitationSentTo(String email) {
    return '$email ला आमंत्रण पाठवले';
  }

  @override
  String get finProAssignTaskTitle => 'प्रॅक्टिस ऑपरेशन कार्य सोपवा';

  @override
  String get finProOwnerEmailLabel =>
      'व्यवसाय मालकाचा ईमेल (सिंक आणि सूचनेसाठी) *';

  @override
  String get finProTaskDescTitleUpper => 'कार्य वर्णन शीर्षक';

  @override
  String get finProTaskDescHint =>
      'रिटर्न ड्राफ्ट करा, गुंतवणूक वजावट तपासा...';

  @override
  String get finProDueDateUpper => 'देय तारीख';

  @override
  String get finProRequireDocUpload => 'क्लायंटकडून दस्तऐवज अपलोड आवश्यक आहे';

  @override
  String get finProAssignTaskBtn => 'कार्य सोपवा';

  @override
  String finProTaskAssignedNamed(String title, String client) {
    return 'ऑपरेशन कार्य \"$title\" यशस्वीरित्या $client ला सोपवले गेले.';
  }

  @override
  String finProTaskAssignedGeneric(String client) {
    return 'ऑपरेशन कार्य यशस्वीरित्या $client ला सोपवले गेले.';
  }

  @override
  String get finProFintechChecklistTitle =>
      'FIN-PRO ने सोपवलेली अनुपालन चेकलिस्ट';

  @override
  String get finProFintechChecklistDesc =>
      'तुमच्या जोडलेल्या FIN-PRO ने तुमच्या खात्याला सोपवलेल्या या थेट अनुपालन आणि ऑडिट कृती आहेत. रिअल टाइममध्ये स्थिती सिंक करण्यासाठी त्यांना \'पूर्ण\' किंवा \'प्रगतीपथावर\' म्हणून चिन्हांकित करा.';

  @override
  String get finProTaskDetailsUpper => 'कार्य तपशील';

  @override
  String get finProFilingStatusActionUpper => 'फाइलिंग स्थिती / कृती';

  @override
  String get finProUploadedLabel => 'अपलोड केले';

  @override
  String get finProAccountantConnection => 'अकाउंटंट\nकनेक्शन';

  @override
  String get finProConnectedBadge => 'जोडलेले';

  @override
  String finProAuthAccountantPartner(String date) {
    return 'अधिकृत अकाउंटंट पार्टनर • $date पासून जोडलेले';
  }

  @override
  String get finProSecurityClearanceTitle =>
      'सुरक्षा मंजुरी आणि सामायिक विशेषाधिकार:';

  @override
  String get finProPrivGstTitle => 'GST आणि कर रेकॉर्ड तपासा';

  @override
  String get finProPrivGstSub => 'इनपुट क्रेडिट आणि फाइलिंग स्थिती तपासते';

  @override
  String get finProPrivFraudTitle => 'बीजक आणि फसवणूक जोखमींचे विश्लेषण करा';

  @override
  String get finProPrivFraudSub =>
      'संशयास्पद पेमेंट आणि तफावत स्कोअर चिन्हांकित करते';

  @override
  String get finProPrivIntlTitle => 'आंतरराष्ट्रीय खाती मॅप करा';

  @override
  String get finProPrivIntlSub => 'IFRS / US GAAP लेआउट मॅपिंग';

  @override
  String get finProPrivBankTitle => 'बँक फीड व्यवहारांचा मेळ घाला';

  @override
  String get finProPrivBankSub => 'इनबाउंड लेजर पेमेंट जुळवते';

  @override
  String get finProPortalCredsTitle =>
      'सरकारी आणि अनुपालन पोर्टल प्रमाणपत्रे (खाजगी शेअरिंग)';

  @override
  String get finProPortalCredsDesc =>
      'तुम्ही ते शेअर करण्याचे निवडल्यानंतरच तुमचे जोडलेले चार्टर्ड अकाउंटंट / ऑडिटर या प्रमाणपत्रांमध्ये प्रवेश करू शकतात.';

  @override
  String get finProShowPassword => 'पासवर्ड दाखवा';

  @override
  String get finProStatusLabel => 'स्थिती: ';

  @override
  String get finProSharedWithCa => 'CA सोबत शेअर केले';

  @override
  String get finProNotShared => 'शेअर केलेले नाही';

  @override
  String finProSaveSharePortal(String portal) {
    return 'जतन करा आणि CA सोबत $portal शेअर करा';
  }

  @override
  String get finProPortalsSupportedTitle => 'समर्थित अनुपालन आणि कर पोर्टल';

  @override
  String get finProPaymentHistoryTitle => 'व्यावसायिक सेवा पेमेंट इतिहास';

  @override
  String get finProNoPaymentHistory =>
      'अद्याप कोणताही पेमेंट इतिहास नोंदवलेला नाही.';

  @override
  String get finProChatHint => 'तुमच्या FIN-PRO पार्टनरला संदेश टाइप करा...';

  @override
  String get finProIcaiAuditTitle => 'ICAI प्रमाणपत्र ऑडिट आणि पडताळणी';

  @override
  String get finProIcaiAuditSubtitle =>
      'FIN-PRO सूटसाठी वैधानिक चार्टर्ड अकाउंटंट नोंदणी पडताळणी';

  @override
  String get finProIcaiCopStatusLabel => 'प्रॅक्टिस प्रमाणपत्र (COP) स्थिती';

  @override
  String get finProIcaiDesigClassLabel => 'पदनाम / वर्गीकरण';

  @override
  String get finProIcaiJurisdictionLabel => 'प्रादेशिक परिषद कार्यक्षेत्र';

  @override
  String get finProIcaiRegOfficeLabel => 'नोंदणीकृत कार्यालयाचा पत्ता';

  @override
  String get finProIcaiRegOfficeHint =>
      'ICAI रेकॉर्डनुसार फर्म किंवा प्रॅक्टिसचा नोंदणीकृत पत्ता प्रविष्ट करा';

  @override
  String get finProIcaiSubmitInstitutional =>
      'संस्थात्मक पडताळणीसाठी सबमिट करा';

  @override
  String get finProCopActiveValid => 'सक्रिय (वैध COP धारक)';

  @override
  String get finProCopInactiveTransfer => 'निष्क्रिय / हस्तांतरणाधीन';

  @override
  String get finProTabHome => 'होम';

  @override
  String get finProTabClients => 'क्लायंट्स';

  @override
  String get finProTabTasks => 'कार्ये';

  @override
  String get finProTabTeams => 'टीम्स';

  @override
  String get finProTabTimeTracking => 'वेळ ट्रॅकिंग';

  @override
  String get finProTabWorkpaper => 'वर्कपेपर';

  @override
  String get finProTabSmartVouching => 'स्मार्ट व्हाउचिंग आणि सॅम्पलर';

  @override
  String get finProTabFixedAsset => 'स्थिर मालमत्ता आणि घसारा';

  @override
  String get finProTabDirectBrs => 'डायरेक्ट बँक BRS इंजिन';

  @override
  String get finProTabRuleBook => 'नियम पुस्तिका';

  @override
  String get finProTabConsult => 'सल्लामसलत';

  @override
  String get finProTabReports => 'अहवाल';

  @override
  String get finProTabSeniorCa => 'वरिष्ठ CA';

  @override
  String get finProTabTaxAuditor => 'कर लेखापरीक्षक';

  @override
  String get finProHeroTitle => 'ऑडिटर आणि सल्लागार कार्यक्षेत्र';

  @override
  String get finProHeroSubtitle =>
      'वैधानिक आणि कर ऑडिट मॉड्यूल्स आणि ICAI डिजिटल वर्कपेपर्स';

  @override
  String get finProBadgeIcaiVerified => 'ICAI सत्यापित';

  @override
  String get finProBadgeActivePractice => 'सक्रिय प्रॅक्टिस';

  @override
  String get finProComplianceScore => 'अनुपालन स्कोअर';

  @override
  String get finProStatutoryTrackers => 'वैधानिक ट्रॅकर्स';

  @override
  String get finProClientPortfolios => 'क्लायंट पोर्टफोलिओ';

  @override
  String get finProIcaiDetailsBtn => 'ICAI तपशील';

  @override
  String get finProVerifyIcaiBtn => 'ICAI सत्यापित करा';

  @override
  String get finProAddClientBtn => 'क्लायंट जोडा';

  @override
  String get finProHeroBanner => 'FIN-PRO फर्म सल्लागार कार्यक्षेत्र';

  @override
  String get finProActiveAuditsLabel => 'सक्रिय अनुपालन ऑडिट';

  @override
  String get finProSigningPartner => 'स्वाक्षरी करणारा भागीदार / ऑडिटर';

  @override
  String get finProIcaiAccreditedBadge => 'ICAI मान्यताप्राप्त';

  @override
  String get finProVerificationRequiredBadge => 'पडताळणी आवश्यक';

  @override
  String get finProVerifyIcaiPrompt =>
      'स्वयंचलित UDIN निर्मिती आणि वैधानिक ई-फायलिंग सक्षम करण्यासाठी ICAI सदस्यत्व आणि COP सत्यापित करा.';

  @override
  String get finProVerifyIcaiCredsBtn => 'ICAI प्रमाणपत्रे सत्यापित करा';

  @override
  String get finProCredsVerifiedBtn => 'प्रमाणपत्रे सत्यापित';

  @override
  String get finProStatTotalClients => 'एकूण प्रॅक्टिस क्लायंट्स';

  @override
  String get finProStatActiveTaxpayers => 'सक्रिय करदाता पोर्टल';

  @override
  String get finProStatAwaitingUploads => 'क्लायंट अपलोडची प्रतीक्षा';

  @override
  String get finProStatOutboundPending => 'आउटबाउंड विनंत्या प्रलंबित';

  @override
  String get finProStatOpenTasks => 'खुली अनुपालन कार्ये';

  @override
  String get finProStatChecklistItems => 'फाइलिंग चेकलिस्ट आयटम';

  @override
  String get finProStatTimesheetRecords => 'टाइमशीट रेकॉर्ड';

  @override
  String get finProStatLoggedBlocks => 'नोंदवलेले सल्लामसलत ब्लॉक्स';

  @override
  String get finProQuickActionsTitle => 'जलद प्रॅक्टिस कृती';

  @override
  String get finProQuickAddClient => 'नवीन प्रॅक्टिस क्लायंट जोडा';

  @override
  String get finProQuickRequestDoc => 'क्लायंट दस्तऐवजाची विनंती करा';

  @override
  String get finProQuickCreateTask => 'ऑपरेशन कार्य तयार करा';

  @override
  String get finProActivateFinPro => 'FIN-PRO सक्रिय करा';

  @override
  String get finProSelectPlanPrompt =>
      'सक्रिय करण्यासाठी FIN-PRO सबस्क्रिप्शन योजना निवडा:';

  @override
  String get finProActivateBtn => 'सक्रिय करा';

  @override
  String get finProRunComplianceScan => 'अनुपालन स्कॅन चालवा';

  @override
  String get finProRunScanBtn => 'स्कॅन चालवा';

  @override
  String get finProNoClientsScan =>
      'अनुपालन स्कॅन चालवण्यासाठी कोणतेही जोडलेले क्लायंट सापडले नाहीत.';

  @override
  String get finProNoIssuesDetected => 'कोणतीही अनुपालन समस्या आढळली नाही.';

  @override
  String get finProCloseBtn => 'बंद करा';

  @override
  String get finProBackToTeams => 'टीम्सवर परत जा';

  @override
  String get finProTeamInvitationsTitle => 'टीम आमंत्रणे आणि विनंत्या';

  @override
  String get finProTeamInvitationsSub =>
      'सामील होण्याच्या विनंत्या मंजूर करा किंवा प्रलंबित आमंत्रणे ट्रॅक करा.';

  @override
  String get finProNoPendingRequests => 'कोणतीही प्रलंबित विनंती नाही';

  @override
  String get finProNoPendingRequestsSub =>
      'सर्व टीम आमंत्रणे आणि सदस्य विनंत्या पूर्णपणे प्रक्रिया केल्या गेल्या आहेत.';

  @override
  String get finProIncomingInvitations => 'येणारी आमंत्रणे';

  @override
  String get finProOutgoingInvitations => 'पाठवलेली आमंत्रणे';

  @override
  String get finProAcceptBtn => 'स्वीकारा';

  @override
  String get finProDeclineBtn => 'नाकारा';

  @override
  String get finProRevokeBtn => 'रद्द करा';

  @override
  String get finProInvitationAccepted => 'आमंत्रण स्वीकारले';

  @override
  String get finProInvitationDeclined => 'आमंत्रण नाकारले';

  @override
  String get finProInvitationRevoked => 'आमंत्रण रद्द केले';

  @override
  String get finProReportsTitle => 'फाइलिंग अनुपालन आणि मास्टर शीट्स';

  @override
  String get finProCompileMasterBtn => 'मास्टर ऑडिट शीट संकलित करा';

  @override
  String get finProNoClientsInDb =>
      'कार्यक्षेत्र डेटाबेसमध्ये कोणतेही प्रॅक्टिस क्लायंट नोंदणीकृत नाहीत.';

  @override
  String get subHeaderTitle => 'सबस्क्रिप्शन आणि बिलिंग';

  @override
  String get subHeaderSubtitle =>
      'तुमचे सबस्क्रिप्शन, वैशिष्ट्ये आणि बिलिंग इतिहास व्यवस्थापित करा.';

  @override
  String get subAnnualBillingCycle => 'वार्षिक बिलिंग चक्र';

  @override
  String get subMonthlyBillingCycle => 'मासिक बिलिंग चक्र';

  @override
  String get subActiveUpper => 'सक्रिय';

  @override
  String get subLoading => 'लोड होत आहे...';

  @override
  String get subFreePlan => 'मोफत प्लॅन';

  @override
  String get subConnectAccountPrompt =>
      'तुमच्या सक्रिय सबस्क्रिप्शनचे तपशील पाहण्यासाठी तुमचे खाते कनेक्ट करा.';

  @override
  String subIncludedViaBundle(String plan, String email) {
    return '$plan बंडलद्वारे समाविष्ट ($email).';
  }

  @override
  String subActiveForUser(String user, String tier) {
    return '$user ($tier) साठी सक्रिय.';
  }

  @override
  String get subNextRenewalUpper => 'पुढील नूतनीकरण';

  @override
  String get subSubscriptionUpper => 'सबस्क्रिप्शन';

  @override
  String get subActivePlanPrefix => 'सक्रिय प्लॅन:  ';

  @override
  String get subPaymentNotConfirmedTitle => 'पेमेंटची पुष्टी झाली नाही';

  @override
  String get subOrderNotFoundDefault =>
      'Cliks ला हा ऑर्डर किंवा त्याचा पडताळणी एंडपॉइंट सापडला नाही (HTTP 404). पुन्हा पेमेंट करण्यापूर्वी तुमचा ऑर्डर संदर्भ जतन करा आणि सपोर्टशी संपर्क साधा.';

  @override
  String get subRecheckStatus => 'स्थिती पुन्हा तपासा';

  @override
  String subPlanActivated(String plan) {
    return 'प्लॅन सक्रिय झाला: $plan';
  }

  @override
  String subPaymentStatusPendingMsg(String orderId, String status) {
    return 'ऑर्डर $orderId साठी पेमेंट सध्या \"$status\" आहे. नवीन शुल्क न आकारता पुन्हा पडताळणी करण्यासाठी स्थिती पुन्हा तपासा वर टॅप करा.';
  }

  @override
  String subCouldNotConfirmOrder(String orderId, String statusSuffix) {
    return 'Cliks ऑर्डर $orderId$statusSuffix ची पुष्टी करू शकले नाही. पुन्हा पेमेंट न करता पडताळणी पुन्हा करण्यासाठी स्थिती पुन्हा तपासा वर टॅप करा.';
  }

  @override
  String subIncompleteCashfreeSession(String orderId) {
    return 'सर्व्हरने ऑर्डर $orderId साठी अपूर्ण Cashfree सत्र परत केले.';
  }

  @override
  String get subPaymentCancelled => 'पेमेंट रद्द केले.';

  @override
  String subCashfreeConnectFailed(String orderId) {
    return 'Cliks ऑर्डर $orderId साठी Cashfree चेकआउटशी कनेक्ट होऊ शकले नाही. पुन्हा पेमेंट करण्यापूर्वी तुमचा ऑर्डर संदर्भ जतन करा आणि सपोर्टशी संपर्क साधा.';
  }

  @override
  String subUpgradePlanTitle(String plan) {
    return 'प्लॅन अपग्रेड करा — $plan';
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
  String get subCustomerNameLabel => 'ग्राहकाचे नाव';

  @override
  String get subCustomerEmailLabel => 'ग्राहकाचा ईमेल';

  @override
  String get subCustomerPhoneLabel => 'ग्राहकाचा फोन (10 अंक)';

  @override
  String subOrderCreated(String orderId) {
    return 'ऑर्डर तयार केला: $orderId';
  }

  @override
  String subEnvironmentLabel(String env, String mode) {
    return 'वातावरण: $env ($mode)';
  }

  @override
  String get subOpenCashfreePayment => 'Cashfree पेमेंट उघडा';

  @override
  String get subErrFieldsRequired => 'नाव, ईमेल आणि फोन आवश्यक आहेत.';

  @override
  String subCreateOrderAmount(int amount) {
    return 'ऑर्डर तयार करा (₹$amount)';
  }

  @override
  String subPlanVerifiedMsg(String status, String tier) {
    return 'प्लॅन सत्यापित ($status): $tier';
  }

  @override
  String get subVerifyActivatePlan => 'प्लॅन सत्यापित करा आणि सक्रिय करा';

  @override
  String get subAllPlansComparison => 'सर्व प्लॅन्सची तुलना';

  @override
  String get subAllPlansComparisonSub =>
      'संपूर्ण 10-श्रेणी वैशिष्ट्य तुलना विस्तृत किंवा संकुचित करण्यासाठी क्लिक करा.';

  @override
  String get subAnnualToggle => 'वार्षिक';

  @override
  String get subSave20 => '20% वाचवा';

  @override
  String get subMonthlyToggle => 'मासिक';

  @override
  String get subPerMonthSlash => ' / महिना';

  @override
  String get subPerYearSlash => ' / वर्ष';

  @override
  String get subFreeForever => 'कायमचे मोफत';

  @override
  String subBilledMonthly(String price) {
    return 'मासिक बिल ($price/महिना)';
  }

  @override
  String get subProcessing => 'प्रक्रिया सुरू आहे...';

  @override
  String get subYourCurrentPlan => 'तुमचा सध्याचा प्लॅन';

  @override
  String get subYourActivePlan => 'तुमचा सक्रिय प्लॅन';

  @override
  String get subSwitchToFree => 'मोफतवर स्विच करा';

  @override
  String get subUpgradeYourPlan => 'तुमचा प्लॅन अपग्रेड करा';

  @override
  String get subUpgradePlanBtn => 'प्लॅन अपग्रेड करा';

  @override
  String get subDowngradeToFreeMsg =>
      'मोफतवर डाउनग्रेड करण्यासाठी सपोर्टशी संपर्क साधा किंवा नूतनीकरण रद्द करा.';

  @override
  String get subWhatsIncludedUpper => 'काय समाविष्ट आहे';

  @override
  String get subBackToSubscription => 'सबस्क्रिप्शनवर परत जा';

  @override
  String get subPlatformFeatures => 'प्लॅटफॉर्म वैशिष्ट्ये';

  @override
  String get subCompareQuotas => 'अचूक कोटा आणि पॅरामीटर्सची तुलना करा';

  @override
  String get subBillingHistoryTitle => 'बिलिंग आणि स्टेटमेंट इतिहास';

  @override
  String get subInvoiceIdUpper => 'बीजक आयडी';

  @override
  String get subBillingDateUpper => 'बिलिंग तारीख';

  @override
  String get subTierDetailsUpper => 'टियर तपशील';

  @override
  String get subStatusUpper => 'स्थिती';

  @override
  String get subAmountPaidUpper => 'भरलेली रक्कम';

  @override
  String get subStatusPaid => 'भरले';

  @override
  String subSaveAmount(String amount) {
    return '₹$amount वाचवा';
  }

  @override
  String subEquivalentPerMonth(int amount) {
    return '(दरमहा ₹$amount च्या समतुल्य)';
  }

  @override
  String get subPlanFree => 'मोफत';

  @override
  String get subPlanStandard => 'स्टँडर्ड';

  @override
  String get subPlanGrowth => 'ग्रोथ';

  @override
  String get subPlanElite => 'एलिट';

  @override
  String get subPlanFreeWho =>
      'दैनंदिन खरेदीदार आणि सामान्य खर्च ट्रॅकर्ससाठी.';

  @override
  String get subPlanStandardWho =>
      'सक्रिय बजेटर्स, कुटुंबे आणि नियमित बिल विभागणाऱ्यांसाठी.';

  @override
  String get subPlanGrowthWho =>
      'वाढत्या गुंतवणूकदारांसाठी, पॉवर बजेटर्स आणि सक्रिय डील शोधणाऱ्यांसाठी.';

  @override
  String get subPlanEliteWho =>
      'संपत्ती नियोजक, सक्रिय गुंतवणूकदार आणि SME डील सहभागींसाठी.';

  @override
  String get subAnnualBillStandard => 'वार्षिक ₹1,188 बिल. वर्षाला ₹600 वाचवा.';

  @override
  String get subAnnualBillGrowth => 'वार्षिक ₹2,388 बिल. वर्षाला ₹3,600 वाचवा.';

  @override
  String get subAnnualBillElite => 'वार्षिक ₹3,588 बिल. वर्षाला ₹4,800 वाचवा.';

  @override
  String get subHeroWatchYour => 'पहा तुमचे ';

  @override
  String get subHeroMoneyWorld => 'आर्थिक जग';

  @override
  String get subHeroGrow => ' वाढताना';

  @override
  String subShowCalcsLabel(String tier) {
    return '$tier कॅल्क्युलेटर दाखवा';
  }

  @override
  String subHideCalcsLabel(String tier) {
    return '$tier कॅल्क्युलेटर लपवा';
  }

  @override
  String get subCompareSubtitle =>
      'Free, Standard, Growth आणि Elite मधील 10 श्रेणी आणि 60 वैशिष्ट्यांची तुलना करा.';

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
  String get subCellAdvanced => 'प्रगत';

  @override
  String get subCellFullAccess => 'पूर्ण प्रवेश';

  @override
  String get subCellNotListed => 'सूचीबद्ध नाही';

  @override
  String get subCatDashboardTracking => 'डॅशबोर्ड आणि ट्रॅकिंग';

  @override
  String get subCatInvestments => 'गुंतवणूक';

  @override
  String get subCatLoansDebt => 'कर्ज आणि देणी';

  @override
  String get subCatBillsRenewals => 'बिले आणि नूतनीकरण';

  @override
  String get subCatReports => 'अहवाल';

  @override
  String get subCatBanking => 'बँकिंग';

  @override
  String get subCatGroupsSplits => 'गट आणि विभागणी';

  @override
  String get subCatPlannerWallets => 'प्लॅनर आणि वॉलेट्स';

  @override
  String get subCatStoreRewards => 'स्टोअर लिंक्स आणि बक्षिसे';

  @override
  String get subCatAnalyticsExtras => 'विश्लेषण आणि अतिरिक्त';

  @override
  String get subCatSecuritySupport => 'सुरक्षा आणि समर्थन';

  @override
  String get subFeatDashFree =>
      'डॅशबोर्ड, बजेट प्लॅनर, बेसिक उत्पन्न/खर्च ट्रॅकिंग';

  @override
  String get subFeatDashStandard =>
      'डॅशबोर्ड, बजेट प्लॅनर, पूर्ण उत्पन्न/खर्च व्यवस्थापन';

  @override
  String get subFeatDashGrowth =>
      'आर्थिक डॅशबोर्ड, बजेट प्लॅनर, उत्पन्न, खर्च, सेग्रिगेशन उद्दिष्टे';

  @override
  String get subFeatDashElite =>
      'संपूर्ण आर्थिक डॅशबोर्ड, बजेट प्लॅनर, पूर्ण उत्पन्न आणि खर्च व्यवस्थापन';

  @override
  String get subFeatInvFree => 'गुंतवणूक पोर्टफोलिओ (रीबॅलन्सिंग वगळून)';

  @override
  String get subFeatInvStandard => '5 गुंतवणूक तुलना';

  @override
  String get subFeatInvGrowth => '10 गुंतवणूक तुलना';

  @override
  String get subFeatInvElite =>
      'अमर्यादित गुंतवणूक तुलना आणि सेग्रिगेशन उद्दिष्टे';

  @override
  String get subFeatLoanFree => 'बेसिक कर्ज नकाशा';

  @override
  String get subFeatLoanStandard => 'डेट स्नोबॉल विश्लेषण';

  @override
  String get subFeatLoanGrowth => 'प्रगत कर्ज नकाशा, डेट स्नोबॉल आणि अव्हॅलांच';

  @override
  String get subFeatLoanElite => 'पूर्ण कर्ज व्यवस्थापन आणि कर्जफेड प्लॅनर';

  @override
  String get subFeatBillsFree => 'मॅन्युअल बिले आणि नूतनीकरण';

  @override
  String get subFeatBillsStandard =>
      'मॅन्युअल बिले, नूतनीकरण, पॉइंट इतिहास, वॉरंटी व्हॉल्ट';

  @override
  String get subFeatBillsGrowth =>
      'स्वयंचलित बिले, नूतनीकरण, वॉरंटी व्हॉल्ट, SpendWise (3 उत्पादनांपर्यंत)';

  @override
  String get subFeatBillsElite =>
      'स्वयंचलित बिले, नूतनीकरण, वॉरंटी व्हॉल्ट, पूर्ण SpendWise';

  @override
  String get subFeatRepFree => 'मासिक आर्थिक अहवाल';

  @override
  String get subFeatRepStandard => 'कस्टम अहवाल, डेटा एक्सपोर्ट';

  @override
  String get subFeatRepGrowth =>
      'प्रगत अहवाल, CA टॅक्स पॅक, पॉइंट इतिहास एक्सपोर्ट';

  @override
  String get subFeatRepElite => 'प्रगत अहवाल, CA टॅक्स पॅक, डेटा एक्सपोर्ट';

  @override
  String get subFeatBankFree => 'अमर्यादित व्यवहार';

  @override
  String get subFeatBankStandard => '2 बँक खाती';

  @override
  String get subFeatBankGrowth => 'मॅन्युअल मेळ, 5 बँक खाती, कमी-शिल्लक सूचना';

  @override
  String get subFeatBankElite => 'ऑटो-मेळ, बल्क व्हाउचर ऑडिट, 10 बँक खाती';

  @override
  String get subFeatGroupFree => '2 आर्थिक गट, 15 बिल विभागणी';

  @override
  String get subFeatGroupStandard => '15 आर्थिक गट, अमर्यादित बिल विभागणी';

  @override
  String get subFeatGroupGrowth =>
      'कनेक्टेड पीपल नेटवर्क, अमर्यादित गट आणि बिल विभागणी';

  @override
  String get subFeatGroupElite =>
      'पूर्ण पीपल नेटवर्क, अमर्यादित गट, दस्तऐवज अपलोड आणि रिमाइंडर्ससह स्प्लिट आणि कलेक्ट';

  @override
  String get subFeatPlanFree => 'आर्थिक प्लॅनर, 5 सेग्रिगेशन वॉलेट्स';

  @override
  String get subFeatPlanStandard => 'आर्थिक प्लॅनर, 15 सेग्रिगेशन वॉलेट्स';

  @override
  String get subFeatPlanGrowth => 'आर्थिक प्लॅनर, अमर्यादित सेग्रिगेशन वॉलेट्स';

  @override
  String get subFeatFinProStandard =>
      'FIN-PRO पूर्वावलोकन, आर्थिक साधने, ऑडिटर आमंत्रणे';

  @override
  String get subFeatFinProGrowth =>
      'पूर्ण FIN-PRO, आर्थिक साधने, ऑडिटर आमंत्रणे';

  @override
  String get subFeatFinProElite =>
      'पूर्ण FIN-PRO, आर्थिक साधने, दस्तऐवज डाउनलोड, ऑडिटर आमंत्रणे';

  @override
  String get subFeatStoreFree => '5 स्टोअर लिंक्स, मानक रेफरल बक्षिसे';

  @override
  String get subFeatStoreStandard => '10 स्टोअर लिंक्स, 1.5× रेफरल बक्षिसे';

  @override
  String get subFeatStoreGrowth =>
      '20 स्टोअर लिंक्स, डील क्रेडिट्ससह 2× रेफरल बक्षिसे';

  @override
  String get subFeatStoreElite =>
      'अमर्यादित स्टोअर लिंक्स, डील क्रेडिट्ससह 3× रेफरल बक्षिसे';

  @override
  String get subFeatAnaFree => 'बेसिक विश्लेषण, पॉइंट इतिहास, कॅलेंडर, नोट्स';

  @override
  String get subFeatAnaStandard =>
      'मानक विश्लेषण, कॅलेंडर, नोट्स, जाहिरात-मुक्त';

  @override
  String get subFeatAnaGrowth =>
      'प्रगत विश्लेषण, कॅलेंडर, नोट्स, जाहिरात-मुक्त';

  @override
  String get subFeatAnaElite =>
      'सर्व विश्लेषण कार्ड्स, पॉइंट इतिहास, कॅलेंडर, नोट्स, जाहिरात-मुक्त';

  @override
  String get subFeatSecFree => 'SSL/TLS, बेसिक समर्थन';

  @override
  String get subFeatSecStandard => 'SSL/TLS, प्राधान्य समर्थन';

  @override
  String get subFeatSecGrowthElite => 'SSL/TLS, समर्पित समर्थन';

  @override
  String get plannerSubtitle =>
      'येणारे ट्रान्सफर आणि कलेक्शन सहजपणे शेड्यूल आणि व्यवस्थापित करा.';

  @override
  String get plannerTabPaymentPlanner => 'पेमेंट प्लॅनर';

  @override
  String get plannerTabMyPlans => 'माझे प्लॅन्स';

  @override
  String get plannerSchedulePayment => 'पेमेंट शेड्यूल करा';

  @override
  String get plannerEditScheduledPayment => 'शेड्यूल केलेले पेमेंट संपादित करा';

  @override
  String get plannerScheduleNewPayment => 'नवीन पेमेंट शेड्यूल करा';

  @override
  String get plannerSelectAccountFirst => 'प्रथम खाते निवडा.';

  @override
  String get plannerPaymentScheduledSuccess =>
      'पेमेंट यशस्वीरित्या शेड्यूल झाले.';

  @override
  String get plannerPaymentUpdatedSuccess =>
      'शेड्यूल केलेले पेमेंट अपडेट झाले.';

  @override
  String get plannerActionFailed =>
      'कृती अयशस्वी झाली. कृपया पुन्हा प्रयत्न करा.';

  @override
  String get plannerFailedToLoad =>
      'शेड्यूल केलेले पेमेंट लोड करण्यात अयशस्वी.';

  @override
  String get plannerTotalScheduledUpper => 'एकूण शेड्यूल';

  @override
  String get plannerTotalSendedUpper => 'एकूण पाठवलेले';

  @override
  String get plannerTotalReceivedUpper => 'एकूण प्राप्त';

  @override
  String get plannerPendingTaskUpper => 'प्रलंबित कार्य';

  @override
  String get plannerTotalScheduled => 'एकूण शेड्यूल';

  @override
  String get plannerTotalSended => 'एकूण पाठवलेले';

  @override
  String get plannerTotalReceived => 'एकूण प्राप्त';

  @override
  String get plannerPendingTask => 'प्रलंबित कार्य';

  @override
  String plannerNPlans(int count) {
    return '$count प्लॅन्स';
  }

  @override
  String plannerNActive(int count) {
    return '$count सक्रिय';
  }

  @override
  String get plannerBannerUpper => 'आवर्ती पेमेंट प्लॅनर';

  @override
  String get plannerAutoScheduleUpper => 'ऑटो-शेड्यूल';

  @override
  String get plannerFilterAll => 'सर्व';

  @override
  String get plannerFilterSend => 'पाठवा';

  @override
  String get plannerFilterReceived => 'प्राप्त';

  @override
  String get plannerSearchSchedules => 'शेड्यूल शोधा...';

  @override
  String get plannerMarkPending => 'प्रलंबित म्हणून चिन्हांकित करा';

  @override
  String get plannerMarkCompleted => 'पूर्ण म्हणून चिन्हांकित करा';

  @override
  String get plannerStatusUpdated => 'स्थिती अपडेट झाली.';

  @override
  String get plannerPaymentDeleted => 'शेड्यूल केलेले पेमेंट हटवले.';

  @override
  String get plannerNoScheduledPayments =>
      'कोणतेही शेड्यूल केलेले पेमेंट आढळले नाही.';

  @override
  String get plannerSelectAccountTitle => 'खाते निवडा';

  @override
  String get plannerSelectAccountBody =>
      'शेड्यूल केलेले पेमेंट लोड आणि व्यवस्थापित करण्यासाठी वरच्या बारमध्ये सक्रिय खाते निवडा.';

  @override
  String get plannerAccountChangedErr =>
      'सक्रिय खाते बदलले आहे. सुरू ठेवण्यासाठी हा फॉर्म पुन्हा उघडा.';

  @override
  String get plannerFailedToSchedule =>
      'पेमेंट शेड्यूल करण्यात अयशस्वी. कृपया पुन्हा प्रयत्न करा.';

  @override
  String get plannerIAmSending => 'मी पाठवत आहे';

  @override
  String get plannerIAmReceiving => 'मी प्राप्त करत आहे';

  @override
  String get plannerReferenceNameUpper => 'संदर्भ नाव';

  @override
  String get plannerReferenceNameHint => 'उदा. मासिक भाडे, क्लायंट पेमेंट';

  @override
  String get plannerAmountInrUpper => 'रक्कम (₹)';

  @override
  String get plannerScheduledDateUpper => 'शेड्यूल तारीख';

  @override
  String get plannerAddGoalTitle => 'आर्थिक उद्दिष्ट जोडा';

  @override
  String get plannerGoalTitleLabel => 'उद्दिष्ट शीर्षक';

  @override
  String get plannerSaveGoalBtn => 'उद्दिष्ट जतन करा';

  @override
  String get myPlansSubtitle =>
      'एकाच ठिकाणी तुमचे आर्थिक प्लॅन्स तयार करा, व्यवस्थापित करा आणि ट्रॅक करा.';

  @override
  String get myPlansLocalNotice => 'प्लॅन्स सध्या या डिव्हाइसवर साठवलेले आहेत.';

  @override
  String get myPlansAddPlan => 'प्लॅन जोडा';

  @override
  String get myPlansEditPlan => 'प्लॅन संपादित करा';

  @override
  String get myPlansDeletePlan => 'प्लॅन हटवा';

  @override
  String get myPlansEnterPlanName => 'कृपया प्लॅनचे नाव प्रविष्ट करा.';

  @override
  String get myPlansTotalPlansUpper => 'एकूण प्लॅन्स';

  @override
  String get myPlansTotalBudgetUpper => 'एकूण नियोजित बजेट';

  @override
  String get myPlansTotalSavedUpper => 'एकूण बचत';

  @override
  String get myPlansTotalPaidUpper => 'एकूण भरलेली रक्कम';

  @override
  String get myPlansCompletedUpper => 'पूर्ण झालेले प्लॅन्स';

  @override
  String get myPlansRemainingUpper => 'उर्वरित आवश्यक निधी';

  @override
  String get myPlansEmptyInitial =>
      'अद्याप कोणतेही प्लॅन्स नाहीत. सुरू करण्यासाठी प्लॅन जोडा निवडा.';

  @override
  String get myPlansEmptyFiltered =>
      'तुमच्या सध्याच्या शोध किंवा फिल्टरशी कोणताही प्लॅन जुळत नाही.';

  @override
  String get myPlansSearchHint => 'प्लॅन्स शोधा';

  @override
  String get myPlansAllCategories => 'सर्व श्रेणी';

  @override
  String get myPlansAllStatuses => 'सर्व स्थिती';

  @override
  String get myPlansCatEducation => 'शिक्षण';

  @override
  String get myPlansCatWedding => 'लग्न';

  @override
  String get myPlansCatTravel => 'प्रवास';

  @override
  String get myPlansCatHealthcare => 'आरोग्यसेवा';

  @override
  String get myPlansCatHome => 'घर';

  @override
  String get myPlansStatusUpcoming => 'आगामी';

  @override
  String get myPlansStatusInProgress => 'प्रगतीपथावर';

  @override
  String get myPlansStatusCompleted => 'पूर्ण';

  @override
  String get myPlansPlannedBudget => 'नियोजित बजेट';

  @override
  String get myPlansSaved => 'बचत';

  @override
  String get myPlansRemaining => 'उर्वरित';

  @override
  String myPlansPctReady(String pct) {
    return '$pct% तयार';
  }

  @override
  String get myPlansReset => 'रीसेट';

  @override
  String get myPlansSavePlan => 'प्लॅन जतन करा';

  @override
  String get myPlansPlanDetails => 'प्लॅन तपशील';

  @override
  String get myPlansPlanName => 'प्लॅनचे नाव';

  @override
  String get myPlansNameYourPlan => 'तुमच्या प्लॅनला नाव द्या';

  @override
  String get myPlansCategory => 'श्रेणी';

  @override
  String get myPlansTargetDate => 'लक्ष्य तारीख';

  @override
  String get myPlansOptionalTargetDate => 'पर्यायी लक्ष्य तारीख';

  @override
  String get myPlansStatus => 'स्थिती';

  @override
  String get myPlansNotesOptional => 'नोंदी (पर्यायी)';

  @override
  String get myPlansNotesHint => 'तुमच्या प्लॅनबद्दल तपशील जोडा';

  @override
  String get myPlansPaymentsFunding => 'पेमेंट आणि निधी';

  @override
  String get myPlansCalcSummary => 'गणना सारांश';

  @override
  String get myPlansFinancialBreakdown => 'आर्थिक विभाजन';

  @override
  String get myPlansEnterValidExpenses =>
      'तुमचे निधी विभाजन पाहण्यासाठी वैध खर्च प्रविष्ट करा.';

  @override
  String get subTrialWorkspaceRunning =>
      'तुमचे कार्यक्षेत्र Books ट्रायल प्लॅनवर चालत आहे.';

  @override
  String subTrialDaysRemaining(int days) {
    return '$days दिवस शिल्लक';
  }

  @override
  String get topNavOpenMenu => 'मेनू उघडा';

  @override
  String get topNavGlobalSearch => 'जागतिक शोध';

  @override
  String get topNavGlobalSearchHint => 'शोध — पृष्ठे, साधने, वैशिष्ट्ये';

  @override
  String get topNavSearchPagesHint => 'पृष्ठे, वैशिष्ट्ये आणि साधने शोधा...';

  @override
  String topNavFeaturesFound(int count) {
    return '$count वैशिष्ट्ये सापडली';
  }

  @override
  String get topNavSearchNavHint =>
      '↑↓ नेव्हिगेट  •  Enter निवडा  •  Esc बंद करा';

  @override
  String get topNavSearchNoMatch =>
      'जुळणारे पृष्ठ आढळले नाही. मेनू नाव वापरून पहा.';

  @override
  String get topNavQuickToolbar => 'जलद टूलबार';

  @override
  String get topNavPosSettings => 'POS सेटिंग्ज';

  @override
  String get topNavPosMenu => 'POS मेनू';

  @override
  String get topNavSelectPosWarehouse => 'POS गोदाम निवडा';

  @override
  String get topNavHoldCarts => 'होल्ड कार्ट्स';

  @override
  String get topNavSalesHistory => 'विक्री इतिहास';

  @override
  String get topNavQuickAddProduct => 'उत्पादन पटकन जोडा';

  @override
  String get topNavFinProAuditHub => 'FIN-PRO ऑडिट हब';

  @override
  String get topNavAccountSettings => 'खाते सेटिंग्ज';

  @override
  String get topNavOpenToolbar => 'टूलबार उघडा';

  @override
  String get topNavCloseToolbar => 'टूलबार बंद करा';

  @override
  String get topNavUserFallback => 'वापरकर्ता';

  @override
  String get topNavPldShort => 'PLD';

  @override
  String topNavPointsLabel(String points) {
    return '$points गुण';
  }

  @override
  String topNavUnreadCount(int count) {
    return '$count न वाचलेले';
  }

  @override
  String get topNavMarkAllRead => 'सर्व वाचलेले म्हणून चिन्हांकित करा';

  @override
  String get topNavMarkAsRead => 'वाचलेले म्हणून चिन्हांकित करा';

  @override
  String get topNavRead => 'वाचलेले';

  @override
  String get topNavNoNotifications => 'अद्याप कोणत्याही सूचना नाहीत.';

  @override
  String get topNavNotificationFallback => 'सूचना';

  @override
  String get topNavLedger => 'खातेवही';

  @override
  String get topNavCatSystem => 'सिस्टम';

  @override
  String get topNavCatAudit => 'ऑडिट';

  @override
  String get topNavKindPage => 'पृष्ठ';

  @override
  String get topNavKindModule => 'मॉड्यूल';

  @override
  String get topNavSearchTitleAccounting => 'लेखा आणि खातेवही';

  @override
  String get topNavSearchDescAccounting =>
      'डबल-एंट्री जनरल लेजर, डे-बुक आणि खात्यांचा तक्ता';

  @override
  String get topNavSearchTitleProfileKyc => 'वापरकर्ता प्रोफाइल आणि KYC';

  @override
  String get topNavSearchDescProfileKyc =>
      'प्रोफाइल तपशील, व्यवसायाचे नाव आणि ईमेल';

  @override
  String get topNavSearchTitleBooksWs => 'बुक्स कार्यक्षेत्र';

  @override
  String get topNavSearchDescBooksWs => 'एंटरप्राइझ ERP, इनव्हॉइसिंग आणि खाती';

  @override
  String get topNavSearchDescFinPro =>
      'चार्टर्ड अकाउंटंट पोर्टल, कलम 43B(h) MSME आणि फॉर्म 3CD';

  @override
  String get topNavSearchDescPlanner => 'नियोजित आणि आगामी पेमेंटचे नियोजन करा';

  @override
  String get topNavSearchTitleEduPlanner => 'शिक्षण शुल्क आणि सेमिस्टर प्लॅनर';

  @override
  String get topNavSearchDescEduPlanner =>
      'शैक्षणिक खर्च आणि सेमिस्टर पेमेंटचे नियोजन करा';

  @override
  String get topNavSearchDescDashboard => 'तुमची खाती आणि शिल्लक रकमेचा आढावा';

  @override
  String get topNavSearchDescFalc =>
      'बचत, कर्ज आणि करांसाठी आर्थिक कॅल्क्युलेटर';

  @override
  String get topNavSearchDescIncome => 'उत्पन्न आणि प्राप्त देयके';

  @override
  String get topNavSearchDescExpenses =>
      'तुमचे व्यावसायिक खर्च नोंदवा आणि तपासा';

  @override
  String get topNavSearchDescPurchases => 'खरेदी पावत्या आणि तपशील';

  @override
  String get topNavSearchTitleReports => 'अहवाल आणि विश्लेषण';

  @override
  String get topNavSearchDescReports => 'व्यावसायिक अहवाल आणि आर्थिक माहिती';

  @override
  String get topNavSearchTitlePaymentsWs => 'पेमेंट्स कार्यक्षेत्र';

  @override
  String get topNavSearchDescPaymentsWs => 'व्यवहार, नियोजन आणि आर्थिक साधने';

  @override
  String get topNavSearchDescTransactions =>
      'पेमेंट व्यवहारांची तपासणी आणि व्यवस्थापन करा';

  @override
  String get topNavSearchDescSegregation =>
      'पेमेंट्सचे वर्गीकरण आणि व्यवस्था करा';

  @override
  String get topNavSearchDescSplitCollect =>
      'सामायिक खर्च वाटा आणि पेमेंट गोळा करा';

  @override
  String get topNavSearchTitleFinTools => 'आर्थिक साधने';

  @override
  String get topNavSearchDescFinTools =>
      'सिम्युलेटर, आर्थिक योजना आणि गुंतवणूक साधने';

  @override
  String get topNavSearchDescPeople => 'लोक, संपर्क आणि संबंधित नोंदी';

  @override
  String get topNavSearchDescTradingDocs =>
      'आर्थिक शिक्षण आणि ट्रेडिंग संसाधने';

  @override
  String get topNavSearchTitlePld => 'पार्टनर लाँच डेस्क';

  @override
  String get topNavSearchDescPld => 'पार्टनर लाँच डेस्क — लवकरच येत आहे';

  @override
  String get topNavSearchDescReferEarn => 'संपर्कांना आमंत्रित आणि रेफर करा';

  @override
  String get topNavSearchDescSettings =>
      'तुमच्या अ‍ॅप्लिकेशन प्राधान्ये कॉन्फिगर करा';

  @override
  String get topNavSearchDescHelp => 'सहाय्य आणि मार्गदर्शन';

  @override
  String get acctMenuPrimaryToast => 'खाते प्राथमिक म्हणून सेट केले आहे.';

  @override
  String get acctMenuMakePrimary => 'प्राथमिक करा';

  @override
  String get acctMenuManageAccount => 'तुमचे खाते व्यवस्थापित करा';

  @override
  String get acctMenuManageBranches => 'शाखा व्यवस्थापित करा';

  @override
  String get acctMenuManageSubIds => 'SubIDs व्यवस्थापित करा';

  @override
  String get acctMenuAddAnother => 'आणखी एक खाते जोडा';

  @override
  String get acctMenuSignOutAll => 'सर्व खात्यांमधून साइन आउट करा';

  @override
  String get acctMenuSignOut => 'साइन आउट';

  @override
  String get dashSubtitle => 'तुमचे वैयक्तिक वित्त आणि कामकाजाची माहिती तपासा.';

  @override
  String get dashAllTime => 'सर्व काळ';

  @override
  String get dashCalendar => 'कॅलेंडर';

  @override
  String get dashCustomiseDashboard => 'डॅशबोर्ड सानुकूलित करा';

  @override
  String get dashCustomize => 'सानुकूलित करा';

  @override
  String get dashFromLabel => 'पासून:';

  @override
  String get dashToLabel => 'पर्यंत:';

  @override
  String get dashIncomeRecorded => 'नोंदवलेले उत्पन्न';

  @override
  String get dashRecordedSpend => 'नोंदवलेला खर्च';

  @override
  String get dashSafeToSpend => 'खर्चासाठी सुरक्षित';

  @override
  String get dashDeficitBalance => 'तूट शिल्लक';

  @override
  String get dashActiveInvestmentsUpper => 'सक्रिय\nगुंतवणूक';

  @override
  String get dashPortfolioValue => 'पोर्टफोलिओ मूल्य';

  @override
  String get dashActivePeopleUpper => 'सक्रिय लोक';

  @override
  String dashContactsCount(int count) {
    return '$count संपर्क';
  }

  @override
  String get dashSavedContacts => 'जतन केलेले संपर्क';

  @override
  String get dashActiveSegregationsUpper => 'सक्रिय\nविभाजन';

  @override
  String dashRecordsCount(int count) {
    return '$count नोंदी';
  }

  @override
  String get dashActiveGoals => 'सक्रिय ध्येये';

  @override
  String get dashQuickActionCenter => 'जलद कृती केंद्र';

  @override
  String get dashManage => 'व्यवस्थापित करा';

  @override
  String get dashManageShortcuts => 'शॉर्टकट्स व्यवस्थापित करा';

  @override
  String get dashFinancialInsights => 'आर्थिक माहिती';

  @override
  String get dashAddCards => 'कार्ड्स जोडा';

  @override
  String dashIncomeVsExpenseActivity(int year) {
    return '$year साठी मासिक उत्पन्न आणि खर्च क्रियाकलाप.';
  }

  @override
  String dashNoMatchingTransactionsYear(int year) {
    return '$year साठी कोणतेही जुळणारे व्यवहार नाहीत.';
  }

  @override
  String dashIncShort(String amount) {
    return 'उत्पन्न: $amount';
  }

  @override
  String dashExpShort(String amount) {
    return 'खर्च: $amount';
  }

  @override
  String get dashActiveWalletsUpper => 'सक्रिय वॉलेट्स';

  @override
  String dashEstablishedCount(int count) {
    return '$count स्थापित';
  }

  @override
  String get dashTargetSavedUpper => 'ध्येय बचत';

  @override
  String get dashSummaryKpiCards => 'सारांश KPI कार्ड्स';

  @override
  String get dashIncomeVsExpenseChart => 'उत्पन्न विरुद्ध खर्च चार्ट';

  @override
  String get dashFundSegregationCard => 'निधी विभाजन कार्ड';

  @override
  String get dashConfigureQuickActions => 'जलद कृती कॉन्फिगर करा';

  @override
  String get dashConfigureQuickActionsSub =>
      'तुमचे सर्वाधिक वापरले जाणारे वर्कफ्लो थेट डॅशबोर्डवर पिन करा.';

  @override
  String get dashSaveConfiguration => 'कॉन्फिगरेशन जतन करा';

  @override
  String dashShortcutsActiveCount(int active, int total) {
    return '$total पैकी $active शॉर्टकट सक्रिय';
  }

  @override
  String dashActiveCountShort(int active, int total) {
    return '$total पैकी $active सक्रिय';
  }

  @override
  String get dashSelectAll => 'सर्व निवडा';

  @override
  String get dashDeselectAll => 'सर्व निवड रद्द करा';

  @override
  String get dashScNewInvoice => 'नवीन पावती';

  @override
  String get dashScSalesOrders => 'विक्री ऑर्डर';

  @override
  String get dashScAddProduct => 'उत्पादन जोडा';

  @override
  String get dashScPosBilling => 'POS बिलिंग';

  @override
  String get dashScAttendance => 'उपस्थिती';

  @override
  String get dashScSuppliers => 'पुरवठादार';

  @override
  String get dashScAddCustomer => 'ग्राहक जोडा';

  @override
  String get dashScNewPurchasePo => 'नवीन खरेदी PO';

  @override
  String get dashScStaffClaim => 'कर्मचारी दावा';

  @override
  String get dashScOnboardStaff => 'कर्मचारी नोंदणी';

  @override
  String get dashScGstRecords => 'GST नोंदी';

  @override
  String get dashScMarketingHub => 'मार्केटिंग हब';

  @override
  String get dashScPurchaseBills => 'खरेदी बिले';

  @override
  String get dashScNewPurchaseBill => 'नवीन खरेदी बिल';

  @override
  String get dashScPurchaseReturns => 'खरेदी परतावा';

  @override
  String get dashScNewPurchaseReturn => 'नवीन खरेदी परतावा';

  @override
  String get dashScSalesReturns => 'विक्री परतावा';

  @override
  String get dashScStockManagement => 'स्टॉक व्यवस्थापन';

  @override
  String get dashScGodownWarehouse => 'गोदाम/वेअरहाऊस';

  @override
  String get dashScBarcodeGenerator => 'बारकोड जनरेटर';

  @override
  String get dashScPaymentsLedger => 'पेमेंट्स खातेवही';

  @override
  String get dashScCompanyWallet => 'कंपनी वॉलेट';

  @override
  String get dashScLoyaltyRewards => 'लॉयल्टी रिवॉर्ड्स';

  @override
  String get dashScStaffPayroll => 'कर्मचारी पगार';

  @override
  String get dashScDoubleEntry => 'डबल एंट्री अकाउंटिंग';

  @override
  String get dashScDeliveryChallan => 'डिलिव्हरी चलन';

  @override
  String get dashScThemeCustomization => 'थीम सानुकूलन';

  @override
  String get dashCardFinancialOverviewDesc =>
      'बजेटच्या तुलनेत शिल्लक, रोख प्रवाह आणि खर्चाचे गेज मीटर.';

  @override
  String get dashCardBalanceTrend => 'शिल्लक कल';

  @override
  String get dashCardBalanceTrendDesc =>
      'मागील कालावधीच्या तुलनेसह खाते शिल्लक कल.';

  @override
  String get dashCardExpensesStructure => 'खर्च रचना';

  @override
  String get dashCardExpensesStructureDesc =>
      'श्रेण्या आणि टक्केवारीनुसार एकूण खर्चाचे विभाजन.';

  @override
  String get dashCardCashFlowTrend => 'रोख प्रवाह कल';

  @override
  String get dashCardCashFlowTrendDesc =>
      'उत्पन्न, खर्च आणि निव्वळ रोख प्रवाहाची तुलना करणारा चार्ट.';

  @override
  String get dashCardExpCatTrend => 'खर्च श्रेणी कल';

  @override
  String get dashCardExpCatTrendDesc =>
      'खर्च श्रेण्यांमधील तारीखनिहाय खर्च दर्शवणारा चार्ट.';

  @override
  String get dashCardNatureOfSpending => 'खर्चाचे स्वरूप';

  @override
  String get dashCardNatureOfSpendingDesc =>
      'अत्यावश्यक, गरज आणि इच्छा यानुसार खर्चाचे विश्लेषण करा.';

  @override
  String get dashCardLastRecords => 'अलीकडील नोंदी';

  @override
  String get dashCardLastRecordsDesc =>
      'तारीख आणि वेळेनुसार क्रमवारी लावलेल्या नवीनतम उत्पन्न आणि खर्च नोंदी.';

  @override
  String get dashCardDailyAllowance => 'दैनिक खर्च मर्यादा';

  @override
  String get dashCardDailyAllowanceDesc =>
      'उरलेल्या मासिक बजेट आणि दिवसांवर आधारित दैनिक मर्यादा.';

  @override
  String get dashCardNoSpendStreak => 'खर्च-विना सलग दिवस';

  @override
  String get dashCardNoSpendStreakDesc =>
      'खर्च नसलेले सलग दिवस आणि साप्ताहिक प्रगती ट्रॅक करा.';

  @override
  String get dashCardUpcomingCommitments => 'आगामी आर्थिक दायित्वे';

  @override
  String get dashCardUpcomingCommitmentsDesc =>
      'प्रलंबित बिले, नियोजित देयके, नूतनीकरण आणि कर्ज/EMI थकबाकी.';

  @override
  String get dashCardSpendingCalendar => 'खर्च कॅलेंडर';

  @override
  String get dashCardSpendingCalendarDesc =>
      'दैनिक खर्चाची तीव्रता आणि तपशील दर्शवणारे मासिक कॅलेंडर.';

  @override
  String get dashCardSavingsRateDesc =>
      'निवडलेल्या कालावधीत वाचवलेल्या उत्पन्नाची टक्केवारी.';

  @override
  String get dashAddAnalyticsCardsTitle => 'आर्थिक विश्लेषण कार्ड्स जोडा';

  @override
  String get dashAddAnalyticsCardsSub =>
      'तुमच्या डॅशबोर्डवर जोडण्यासाठी विजेट्स निवडा.';

  @override
  String get dashAlreadyAdded => 'आधीच जोडले';

  @override
  String get dashSamplePreview => 'नमुना पूर्वावलोकन';

  @override
  String dashCardsSelectedCount(int count) {
    return '$count कार्ड्स निवडली';
  }

  @override
  String get dashAddSelectedCards => 'निवडलेली कार्ड्स जोडा';

  @override
  String get dashSelectPeriod => 'कालावधी निवडा';

  @override
  String get dash7Days => '७ दिवस';

  @override
  String get dash30Days => '३० दिवस';

  @override
  String get dash90Days => '९० दिवस';

  @override
  String get dashCurrentBalance => 'सध्याची शिल्लक';

  @override
  String dashPrevAmount(String amount) {
    return 'मागील: $amount';
  }

  @override
  String get dashAvailableAccountBalance => 'उपलब्ध खाते शिल्लक';

  @override
  String get dashIncomeAboveZero => 'उत्पन्न (शून्यापेक्षा जास्त)';

  @override
  String get dashExpensesBelowZero => 'खर्च (शून्यापेक्षा कमी)';

  @override
  String get dashNetCashFlow => 'निव्वळ रोख प्रवाह';

  @override
  String get dashNoRecordsFound =>
      'अद्याप कोणतेही उत्पन्न किंवा खर्च नोंदी आढळल्या नाहीत.';

  @override
  String get dashNoMonthlyBudget => 'अद्याप मासिक बजेट सेट केलेले नाही.';

  @override
  String get dashSetBudget => 'बजेट सेट करा';

  @override
  String dashPerDayAmount(String amount) {
    return '$amount / दिवस';
  }

  @override
  String dashDaysLeftInclToday(int days) {
    return 'आजसह $days दिवस शिल्लक';
  }

  @override
  String get dashBudget => 'बजेट';

  @override
  String get dashSpent => 'खर्च झालेले';

  @override
  String get dashNext7D => 'पुढील ७दि';

  @override
  String get dashNext15D => 'पुढील १५दि';

  @override
  String get dashNext30D => 'पुढील ३०दि';

  @override
  String dashTotalColonAmount(String amount) {
    return 'एकूण: $amount';
  }

  @override
  String dashNoPendingCommitments(int days) {
    return 'पुढील $days दिवसांत कोणतेही प्रलंबित दायित्व नाही.';
  }

  @override
  String get dashDuePrefix => 'देय तारीख';

  @override
  String get dashCurrentStreak => 'सध्याची मालिका';

  @override
  String get dashLongest => 'सर्वाधिक';

  @override
  String dashDaysCount(int days) {
    return '$days दिवस';
  }

  @override
  String get dashBasedOnRecordedExpenses => 'नोंदवलेल्या खर्चावर आधारित.';

  @override
  String get dashHighestPrefix => 'सर्वोच्च:';

  @override
  String dashNoSpendDaysCount(int days) {
    return 'खर्च-विना दिवस: $days';
  }

  @override
  String get dashMust => 'अत्यावश्यक';

  @override
  String get dashNeed => 'गरज';

  @override
  String get dashWant => 'इच्छा';

  @override
  String get dashUnclassified => 'अवर्गीकृत';

  @override
  String get dashDayMon => 'सोम';

  @override
  String get dashDayTue => 'मंगळ';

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
  String get dashMonthJanShort => 'जाने';

  @override
  String get dashMonthFebShort => 'फेब्रु';

  @override
  String get dashMonthMarShort => 'मार्च';

  @override
  String get dashMonthAprShort => 'एप्रि';

  @override
  String get dashMonthMayShort => 'मे';

  @override
  String get dashMonthJunShort => 'जून';

  @override
  String get dashMonthJulShort => 'जुलै';

  @override
  String get dashMonthAugShort => 'ऑग';

  @override
  String get dashMonthSepShort => 'सप्टें';

  @override
  String get dashMonthOctShort => 'ऑक्टो';

  @override
  String get dashMonthNovShort => 'नोव्हें';

  @override
  String get dashMonthDecShort => 'डिसें';

  @override
  String get subMobIndividualPlans => 'वैयक्तिक योजना';

  @override
  String get subMobTransparentPricingSub =>
      'पारदर्शक वार्षिक किंमत — समाविष्ट वैशिष्ट्ये पाहण्यासाठी कोणत्याही योजनेवर क्लिक करा.';

  @override
  String get subMobBadgeGetStarted => 'सुरू करा';

  @override
  String get subMobBadgeEveryday => 'दैनिक वित्त';

  @override
  String get subMobBadgeSmartInv => 'स्मार्ट गुंतवणूक';

  @override
  String get subMobBadgePremium => 'प्रीमियम प्रवेश';

  @override
  String get subMobPerMoShort => '/ महिना';

  @override
  String get subMobSave600 => 'वार्षिक ₹600 वाचवा';

  @override
  String get subMobSave3600 => 'वार्षिक ₹3,600 वाचवा';

  @override
  String get subMobSave4800 => 'वार्षिक ₹4,800 वाचवा';

  @override
  String get subMobCalcBasicTitle => 'मूलभूत आर्थिक कॅल्क्युलेटर';

  @override
  String get subMobCalcStdTitle => 'मानक आर्थिक कॅल्क्युलेटर';

  @override
  String get subMobCalcAdvTitle => 'प्रगत आर्थिक कॅल्क्युलेटर';

  @override
  String get subMobCalcFullTitle => 'आर्थिक कॅल्क्युलेटरवर पूर्ण प्रवेश';

  @override
  String get subMobFree1 =>
      'डॅशबोर्ड, बजेट प्लॅनर आणि मूलभूत उत्पन्न/खर्च ट्रॅकिंग';

  @override
  String get subMobFree2 => 'गुंतवणूक पोर्टफोलिओ आणि मूलभूत कर्ज नकाशा';

  @override
  String get subMobFree3 => 'मॅन्युअल बिले, नूतनीकरण आणि मासिक आर्थिक अहवाल';

  @override
  String get subMobFree4 => 'अमर्यादित व्यवहार, २ आर्थिक गट आणि १५ बिल विभाजन';

  @override
  String get subMobFree6 => 'आर्थिक प्लॅनर आणि ५ विभाजन वॉलेट्स';

  @override
  String get subMobFree7 => '५ स्टोअर लिंक्स आणि मानक रेफरल रिवॉर्ड्स';

  @override
  String get subMobFree8 =>
      'मूलभूत आर्थिक विश्लेषण, पॉइंट इतिहास, कॅलेंडर, नोट्स, SSL/TLS आणि मूलभूत सहाय्य';

  @override
  String get subMobStd1 =>
      'डॅशबोर्ड, बजेट प्लॅनर आणि पूर्ण उत्पन्न/खर्च व्यवस्थापन';

  @override
  String get subMobStd2 => '५ गुंतवणूक तुलना आणि कर्ज स्नोबॉल विश्लेषण';

  @override
  String get subMobStd3 =>
      'मॅन्युअल बिले, नूतनीकरण, पॉइंट इतिहास आणि वॉरंटी व्हॉल्ट';

  @override
  String get subMobStd4 => 'कस्टम अहवाल, डेटा निर्यात आणि २ बँक खाती';

  @override
  String get subMobStd5 => '१५ आर्थिक गट आणि अमर्यादित बिल विभाजन';

  @override
  String get subMobStd7 => 'आर्थिक प्लॅनर आणि १५ विभाजन वॉलेट्स';

  @override
  String get subMobStd8 =>
      'FIN-PRO पूर्वावलोकन, आर्थिक साधने आणि ऑडिटर आमंत्रणे';

  @override
  String get subMobStd9 => '१० स्टोअर लिंक्स आणि १.५x रेफरल रिवॉर्ड्स';

  @override
  String get subMobStd10 =>
      'मानक आर्थिक विश्लेषण, कॅलेंडर, नोट्स, जाहिरात-मुक्त प्रवेश, SSL/TLS आणि प्राधान्य सहाय्य';

  @override
  String get subMobGro1 =>
      'आर्थिक डॅशबोर्ड, बजेट प्लॅनर, उत्पन्न, खर्च आणि विभाजन ध्येये';

  @override
  String get subMobGro2 => '१० गुंतवणूक तुलना आणि प्रगत कर्ज नकाशा';

  @override
  String get subMobGro3 => 'कर्ज स्नोबॉल आणि अव्हलांच धोरणे';

  @override
  String get subMobGro4 =>
      'स्वयंचलित बिले, नूतनीकरण, वॉरंटी व्हॉल्ट आणि SpendWise (३ उत्पादने पर्यंत)';

  @override
  String get subMobGro5 => 'प्रगत अहवाल, CA कर पॅक आणि पॉइंट इतिहास निर्यात';

  @override
  String get subMobGro6 => 'मॅन्युअल जुळवणी, ५ बँक खाती आणि कमी शिल्लक सूचना';

  @override
  String get subMobGro7 => 'जोडलेले लोक नेटवर्क, अमर्यादित गट आणि बिल विभाजन';

  @override
  String get subMobGro9 => 'आर्थिक प्लॅनर आणि अमर्यादित विभाजन वॉलेट्स';

  @override
  String get subMobGro10 => 'पूर्ण FIN-PRO, आर्थिक साधने आणि ऑडिटर आमंत्रणे';

  @override
  String get subMobGro11 =>
      '२० स्टोअर लिंक्स आणि डील क्रेडिटसह २x रेफरल रिवॉर्ड्स';

  @override
  String get subMobGro12 =>
      'प्रगत आर्थिक विश्लेषण, कॅलेंडर, नोट्स, जाहिरात-मुक्त प्रवेश, SSL/TLS आणि समर्पित सहाय्य';

  @override
  String get subMobEli1 => 'संपूर्ण आर्थिक डॅशबोर्ड आणि बजेट प्लॅनर';

  @override
  String get subMobEli2 => 'पूर्ण उत्पन्न आणि खर्च व्यवस्थापन';

  @override
  String get subMobEli3 => 'अमर्यादित गुंतवणूक तुलना आणि विभाजन ध्येये';

  @override
  String get subMobEli4 => 'पूर्ण कर्ज व्यवस्थापन आणि कर्ज परतफेड प्लॅनर';

  @override
  String get subMobEli5 => 'स्वयंचलित बिले, नूतनीकरण आणि वॉरंटी व्हॉल्ट';

  @override
  String get subMobEli6 => 'पूर्ण SpendWise प्रवेश';

  @override
  String get subMobEli7 => 'प्रगत आर्थिक अहवाल, CA कर पॅक आणि डेटा निर्यात';

  @override
  String get subMobEli8 => 'ऑटो-जुळवणी, बल्क व्हाउचर ऑडिट आणि १० बँक खाती';

  @override
  String get subMobEli9 => 'पूर्ण लोक नेटवर्क आणि अमर्यादित आर्थिक गट';

  @override
  String get subMobEli10 =>
      'दस्तऐवज अपलोड आणि स्मरणपत्रांसह अमर्यादित स्प्लिट आणि कलेक्ट';

  @override
  String get subMobEli13 =>
      'पूर्ण FIN-PRO, आर्थिक साधने, दस्तऐवज डाउनलोड आणि ऑडिटर आमंत्रणे';

  @override
  String get subMobEli14 =>
      'अमर्यादित स्टोअर लिंक्स आणि डील क्रेडिटसह ३x रेफरल रिवॉर्ड्स';

  @override
  String get subMobEli15 =>
      'सर्व आर्थिक विश्लेषण कार्ड्स, कॅलेंडर, नोट्स, जाहिरात-मुक्त प्रवेश, SSL/TLS आणि समर्पित सहाय्य';

  @override
  String get subMobCalcBasicSalary => 'मूलभूत पगार कॅल्क्युलेटर';

  @override
  String get subMobCalcBasicDaily => 'मूलभूत दैनिक वित्त कॅल्क्युलेटर';

  @override
  String get subMobCalcStdDaily => 'मानक दैनिक वित्त कॅल्क्युलेटर';

  @override
  String get subMobCalcAdvDaily => 'प्रगत दैनिक वित्त कॅल्क्युलेटर';

  @override
  String get subMobCalcAdvTaxSalary => 'प्रगत कर आणि पगार कॅल्क्युलेटर';

  @override
  String get subMobCalcHomeAfford => 'घर परवडण्याची क्षमता';

  @override
  String get subMobCalcLoanPrepay => 'कर्ज पूर्वपरतफेड';

  @override
  String get subMobCalcLumpsum => 'एकत्रित रक्कम';

  @override
  String get subMobCalcInflation => 'महागाईचा परिणाम';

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
  String get profManageAccount => 'खाते व्यवस्थापित करा';

  @override
  String get profSignOutThisAccount => 'या खात्यातून साइन आउट करा';

  @override
  String get profSignOutThisConfirm =>
      'तुम्हाला खात्री आहे की तुम्हाला या खात्यातून साइन आउट करायचे आहे?';

  @override
  String get profSignedOutSuccess => 'यशस्वीरित्या साइन आउट झाले.';

  @override
  String get profSignOutAllTitle => 'सर्व खात्यांमधून साइन आउट करायचे?';

  @override
  String get profSignOutAllConfirm =>
      'तुम्हाला खात्री आहे की तुम्हाला जोडलेल्या सर्व खात्यांमधून साइन आउट करायचे आहे?';

  @override
  String get profSignOutAllBtn => 'सर्व साइन आउट';

  @override
  String get profSignedOutAllSuccess => 'सर्व खात्यांमधून साइन आउट झाले.';

  @override
  String get profLocationIndia => 'IN भारत';

  @override
  String get profEnterpriseCoreFooter => 'CLIKS v2.4.0 • एंटरप्राइझ कोअर';

  @override
  String get profAddAccount => 'खाते जोडा';

  @override
  String get profSignInBeta => 'तुमच्या BETA खात्याने साइन इन करा.';

  @override
  String get profSignIn => 'साइन इन';

  @override
  String get profCreateAccount => 'खाते तयार करा';

  @override
  String get profCreateAccountSub => 'वैयक्तिक, चाइल्ड किंवा व्यवसाय खाते';

  @override
  String get profSecurityProtocolsUpper => 'सुरक्षा प्रोटोकॉल';

  @override
  String get profTwoFactorSoon => 'द्वि-घटक प्रमाणीकरण (लवकरच)';

  @override
  String get profTwoFactorSub => 'डबल-लेयर MFA सध्या प्लॅटफॉर्मवर समर्थित नाही';

  @override
  String get profBiometricLogin => 'बायोमेट्रिक हार्डवेअर लॉगिन';

  @override
  String get profBiometricSub => 'FaceID / TouchID ने अनलॉक करा';

  @override
  String get profUpdateCorpPassword => 'कॉर्पोरेट पासवर्ड अपडेट करा';

  @override
  String get profUpdateCorpPasswordSub => 'प्रवेश तपशील सुरक्षितपणे बदला';

  @override
  String get profNotifsPrefsUpper => 'सूचना आणि प्राधान्ये';

  @override
  String get profSmsGateway => 'SMS रिअल-टाइम गेटवे';

  @override
  String get profSmsGatewaySub => 'SMS द्वारे लेखा पुष्टीकरण प्राप्त करा';

  @override
  String get profEmailReportsSync => 'ईमेल अहवाल सिंक';

  @override
  String get profEmailReportsSyncSub => 'मासिक जुळवणी प्राप्त करा';

  @override
  String get profDirectPushNotifs => 'थेट पुश सूचना';

  @override
  String get profDirectPushNotifsSub => 'पावती सेटलमेंटसाठी त्वरित सूचना';

  @override
  String get profSystemSupportUpper => 'सिस्टम आणि सहाय्य';

  @override
  String get profSettingsSub => 'कॉन्फिगरेशन आणि अ‍ॅप सेटिंग्ज व्यवस्थापित करा';

  @override
  String get profHelpSub => 'FAQ पहा आणि सहाय्याशी संपर्क साधा';

  @override
  String get profNotSignedIn => 'साइन इन केलेले नाही';

  @override
  String get profIdentityAccessControl => 'ओळख आणि प्रवेश नियंत्रण';

  @override
  String get profSuperAdminUpper => 'सुपर अ‍ॅडमिन';

  @override
  String get profLinkedProfiles => 'जोडलेली प्रोफाइल्स';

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
  String get profTerritoryNode => 'प्रदेश नोड';

  @override
  String get profIndiaNode => 'भारत (IN)';

  @override
  String get profHideProfiles => 'प्रोफाइल्स लपवा';

  @override
  String get profSwitchProfile => 'प्रोफाइल बदला';

  @override
  String get profAvailableProfiles => 'उपलब्ध ओळख प्रोफाइल्स';

  @override
  String get profNewProfile => 'नवीन प्रोफाइल';

  @override
  String get profCreatedOn => 'तयार केल्याची तारीख';

  @override
  String get profSignOutSessionSub =>
      'तुमच्या सक्रिय कॉर्पोरेट सत्रातून साइन आउट करा';

  @override
  String get profTerminateSessionTitle => 'सत्र समाप्त करायचे?';

  @override
  String get profTerminateSessionBody =>
      'तुम्हाला खात्री आहे की तुम्हाला सक्रिय व्यवसाय सत्रातून डिस्कनेक्ट करायचे आहे?';

  @override
  String get profTerminateBtn => 'समाप्त करा';

  @override
  String get profTerminateSecureSession => 'सुरक्षित सत्र समाप्त करा';

  @override
  String get profCurrentPassword => 'सध्याचा पासवर्ड';

  @override
  String get profEnterCurrentPassword => 'सध्याचा पासवर्ड प्रविष्ट करा';

  @override
  String get profNewPassword => 'नवीन पासवर्ड';

  @override
  String get profEnterNewPassword => 'नवीन सुरक्षित पासवर्ड प्रविष्ट करा';

  @override
  String get profUpdateBtn => 'अपडेट करा';
}
