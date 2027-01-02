// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Telugu (`te`).
class AppLocalizationsTe extends AppLocalizations {
  AppLocalizationsTe([String locale = 'te']) : super(locale);

  @override
  String get appTitle => 'క్లిక్స్';

  @override
  String get navBooks => 'పుస్తకాలు';

  @override
  String get navPayments => 'చెల్లింపులు';

  @override
  String get navSocial => 'సోషల్';

  @override
  String get navDashboard => 'డాష్‌బోర్డ్';

  @override
  String get navAccounts => 'ఖాతాలు';

  @override
  String get navIncome => 'ఆదాయం';

  @override
  String get navExpense => 'ఖర్చు';

  @override
  String get navPurchases => 'కొనుగోళ్లు';

  @override
  String get navFalc => 'ఫాల్క్';

  @override
  String get navReport => 'నివేదిక';

  @override
  String get navSettings => 'సెట్టింగ్‌లు';

  @override
  String get navHelpSupport => 'సహాయం & మద్దతు';

  @override
  String get navReferEarn => 'రెఫర్ చేయండి & సంపాదించండి';

  @override
  String get navTransaction => 'లావాదేవీ';

  @override
  String get navSegregation => 'విభజన';

  @override
  String get navSplitCollect => 'స్ప్లిట్ & కలెక్ట్';

  @override
  String get navPlanner => 'ప్లానర్';

  @override
  String get navPeople => 'వ్యక్తులు';

  @override
  String get navProfile => 'ప్రొఫైల్';

  @override
  String get navInventory => 'ఇన్వెంటరీ';

  @override
  String get navFinPro => 'ఫిన్‌ప్రో';

  @override
  String get navSubscription => 'సభ్యత్వం';

  @override
  String get navTradingDocs => 'ట్రేడింగ్ డాక్స్';

  @override
  String get navPartnerLaunch => 'పార్టనర్ లాంచ్';

  @override
  String get actionAddIncome => '+ ఆదాయం జోడించండి';

  @override
  String get actionAddExpense => '+ ఖర్చు జోడించండి';

  @override
  String get actionSaveChanges => 'మార్పులను సేవ్ చేయండి';

  @override
  String get actionSaving => 'సేవ్ చేస్తోంది…';

  @override
  String get actionCancel => 'రద్దు చేయండి';

  @override
  String get actionClose => 'మూసివేయండి';

  @override
  String get actionRetry => 'మళ్లీ ప్రయత్నించండి';

  @override
  String get actionEdit => 'సవరించండి';

  @override
  String get actionDelete => 'తొలగించండి';

  @override
  String get actionSyncData => 'డేటా సింక్ చేయండి';

  @override
  String get actionDownloadPdf => 'PDF డౌన్‌లోడ్ చేయండి';

  @override
  String get settingsTitle => 'సెట్టింగ్‌లు';

  @override
  String get settingsTabGeneral => 'సాధారణ';

  @override
  String get settingsTabSecurity => 'భద్రత';

  @override
  String get settingsTabNotifications => 'నోటిఫికేషన్‌లు';

  @override
  String get settingsTabAppearance => 'రూపం';

  @override
  String get settingsTabSubscription => 'సభ్యత్వం';

  @override
  String get settingsAppSection => 'అప్లికేషన్ సెట్టింగ్‌లు';

  @override
  String get settingsLanguageLabel => 'భాష';

  @override
  String get settingsDefaultCurrency => 'డిఫాల్ట్ కరెన్సీ';

  @override
  String get settingsTimezone => 'సమయ మండలం';

  @override
  String get settingsDateFormat => 'తేదీ ఆకృతి';

  @override
  String get settingsNumberFormat => 'సంఖ్య ఆకృతి';

  @override
  String get settingsSavedSuccess => 'సెట్టింగ్‌లు విజయవంతంగా సేవ్ చేయబడ్డాయి.';

  @override
  String get settingsSaveError =>
      'మార్పులను సేవ్ చేయడం సాధ్యం కాలేదు. దయచేసి మళ్లీ ప్రయత్నించండి.';

  @override
  String get dashboardTitle => 'బుక్స్ కన్సోల్';

  @override
  String get dashboardTotalIncome => 'మొత్తం ఆదాయం';

  @override
  String get dashboardTotalExpense => 'మొత్తం ఖర్చు';

  @override
  String get dashboardNetBalance => 'నికర నిల్వ';

  @override
  String get purchasesTitle => 'కొనుగోళ్లు & లాయల్టీ పాయింట్లు';

  @override
  String get purchasesNoRecords => 'ఈ ఖాతాకు కొనుగోళ్లు ఏవీ కనుగొనబడలేదు.';

  @override
  String get peopleTitle => 'పీపుల్ నెట్‌వర్క్';

  @override
  String get notificationsTitle => 'నోటిఫికేషన్‌లు';

  @override
  String get notificationsEmpty => 'కొత్త నోటిఫికేషన్‌లు ఏవీ లేవు.';

  @override
  String get authSignIn => 'సైన్ ఇన్';

  @override
  String get authSignUp => 'సైన్ అప్';

  @override
  String get commonLoading => 'లోడ్ అవుతోంది…';

  @override
  String get commonSearchHint => 'వెతకండి…';

  @override
  String get falcDownloadDocument => 'డాక్యుమెంట్ డౌన్‌లోడ్ చేయండి';

  @override
  String itemCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count అంశాలు',
      one: '1 అంశం',
      zero: 'అంశాలు లేవు',
    );
    return '$_temp0';
  }

  @override
  String get incomeSubtitle =>
      'మీ ఆదాయ వనరులను ట్రాక్ చేయండి మరియు నిర్వహించండి';

  @override
  String get incomeTabFixed => 'స్థిర ఆదాయం';

  @override
  String get incomeTabAdditional => 'అదనపు ఆదాయం';

  @override
  String get incomeMobileTabAll => 'అన్నీ';

  @override
  String get incomeMobileTabFixed => 'స్థిర';

  @override
  String get incomeMobileTabAdditional => 'అదనపు';

  @override
  String get incomeAdd => 'ఆదాయం జోడించండి';

  @override
  String get incomeAddFixed => 'స్థిర ఆదాయం జోడించండి';

  @override
  String get incomeAddAdditional => 'అదనపు ఆదాయం జోడించండి';

  @override
  String get incomeEdit => 'ఆదాయం సవరించండి';

  @override
  String get incomeEditFixed => 'స్థిర ఆదాయం సవరించండి';

  @override
  String get incomeEditAdditional => 'అదనపు ఆదాయం సవరించండి';

  @override
  String get incomeAddedSuccess => 'ఆదాయం జోడించబడింది.';

  @override
  String get incomeUpdatedSuccess => 'ఆదాయం నవీకరించబడింది.';

  @override
  String incomeDeletedSuccess(String source) {
    return '$source తొలగించబడింది.';
  }

  @override
  String get incomeDeleteDialogTitle => 'ఆదాయ నమోదును తొలగించండి';

  @override
  String incomeDeleteConfirm(String source, String amount) {
    return 'మీరు ఖచ్చితంగా \"$source\" (₹$amount) ను తొలగించాలనుకుంటున్నారా?';
  }

  @override
  String get incomeDeleteError => 'ఆదాయ నమోదును తొలగించడం సాధ్యం కాలేదు.';

  @override
  String get incomeSaveError =>
      'ఆదాయ నమోదును సేవ్ చేయడం సాధ్యం కాలేదు. దయచేసి మళ్లీ ప్రయత్నించండి.';

  @override
  String get incomeSelectAccountTitle => 'ఖాతాను ఎంచుకోండి';

  @override
  String get incomeSelectAccountBody =>
      'ఆదాయ నమోదులను వీక్షించడానికి మరియు నిర్వహించడానికి సైన్ ఇన్ చేసి సక్రియ ఖాతాను ఎంచుకోండి.';

  @override
  String get incomeSearchHint => 'ఆదాయ వనరులను వెతకండి...';

  @override
  String get incomeFilter => 'ఫిల్టర్';

  @override
  String get incomeFilterTitle => 'ఆదాయాన్ని ఫిల్టర్ చేయండి';

  @override
  String get incomeReset => 'రీసెట్';

  @override
  String get incomeCategoryLabel => 'వర్గం';

  @override
  String get incomeDateRangeLabel => 'తేదీ పరిధి';

  @override
  String get incomeAllAccounts => 'అన్ని ఖాతాలు';

  @override
  String get incomeRecurringRevenue => 'పునరావృత ఆదాయం';

  @override
  String get incomeRecurringShort => 'పునరావృత';

  @override
  String get incomeMonthlyStable => 'నెలవారీ స్థిర ఆదాయం';

  @override
  String get incomeActiveSources => 'సక్రియ వనరులు';

  @override
  String get incomeSourcesShort => 'వనరులు';

  @override
  String incomeActiveCountLabel(int count) {
    return '$count సక్రియం';
  }

  @override
  String incomeRecordedEntries(int count) {
    return '$count నమోదైన ఎంట్రీలు';
  }

  @override
  String incomeAcrossCategories(int count) {
    return '$count వర్గాలలో';
  }

  @override
  String get incomeLoadingServer => 'సర్వర్ నుండి లోడ్ అవుతోంది...';

  @override
  String get incomeEmpty => 'ఆదాయ నమోదులు కనుగొనబడలేదు.';

  @override
  String get incomeEmptyForAccount => 'ఈ ఖాతా కోసం ఆదాయ నమోదులు కనుగొనబడలేదు.';

  @override
  String get incomeColName => 'పేరు';

  @override
  String get incomeColDescription => 'వివరణ';

  @override
  String get incomeColDate => 'తేదీ';

  @override
  String get incomeColSchedule => 'షెడ్యూల్';

  @override
  String get incomeColTime => 'సమయం';

  @override
  String get incomeColAmount => 'మొత్తం';

  @override
  String get incomeColActions => 'చర్యలు';

  @override
  String get incomeFieldAmount => 'మొత్తం';

  @override
  String get incomeFieldAmountRequired => 'మొత్తం (₹) *';

  @override
  String get incomeFieldDate => 'తేదీ';

  @override
  String get incomeFieldDateRequired => 'తేదీ *';

  @override
  String get incomeFieldTime => 'సమయం';

  @override
  String get incomeFieldSchedule => 'షెడ్యూల్';

  @override
  String get incomeFieldPaymentMode => 'చెల్లింపు విధానం';

  @override
  String get incomeFieldNotes => 'గమనికలు';

  @override
  String get incomeFieldSourceRequired => 'వనరు పేరు *';

  @override
  String get incomeHintSource =>
      'ఉదా. క్లయింట్ చెల్లింపు, ఉత్పత్తి అమ్మకాలు, జీతం';

  @override
  String get incomeHintFixedSource => 'ఉదా. నెలవారీ జీతం, బోనస్';

  @override
  String get incomeFieldDescription => 'వివరణ';

  @override
  String get incomeHintDescription => 'ఐచ్ఛిక వివరాలు...';

  @override
  String get incomeFieldNotesOptional => 'గమనికలు / రిఫరెన్స్ (ఐచ్ఛికం)';

  @override
  String get incomeHintNotes => 'ఉదా. లావాదేవీ ID, రసీదు #, లేదా వ్యాఖ్య';

  @override
  String get incomeFieldAccountRequired => 'ఖాతా *';

  @override
  String get incomeSelectAccountHint => 'ఖాతాను ఎంచుకోండి';

  @override
  String get incomeAssociatedWallet => 'సంబంధిత వాలెట్';

  @override
  String get incomeNoWallet => 'వాలెట్ లేదు';

  @override
  String get incomeValidationSourceRequired => 'వనరు పేరు అవసరం';

  @override
  String get incomeValidationIncomeSourceRequired => 'ఆదాయ వనరు అవసరం';

  @override
  String get incomeValidationAmountInvalid => 'సరైన మొత్తాన్ని నమోదు చేయండి';

  @override
  String get incomeActionView => 'వీక్షించండి';

  @override
  String get incomeActionSave => 'సేవ్ చేయండి';

  @override
  String get incomeActionSaveIncome => 'ఆదాయాన్ని సేవ్ చేయండి';

  @override
  String get incomeScheduleMonthly => 'నెలవారీ';

  @override
  String get incomeScheduleWeekly => 'వారానికోసారి';

  @override
  String get incomeScheduleQuarterly => 'త్రైమాసిక';

  @override
  String get incomeScheduleYearly => 'వార్షిక';

  @override
  String get incomeScheduleDaily => 'రోజువారీ';

  @override
  String get incomeScheduleOneTime => 'ఒకసారి';

  @override
  String get incomeDateAll => 'అన్ని తేదీలు';

  @override
  String get incomeDateToday => 'ఈరోజు';

  @override
  String get incomeDateThisWeek => 'ఈ వారం';

  @override
  String get incomeDateThisMonth => 'ఈ నెల';

  @override
  String get incomeDateLastMonth => 'గత నెల';

  @override
  String get incomeDateThisYear => 'ఈ సంవత్సరం';

  @override
  String get incomeCatAll => 'అన్ని వర్గాలు';

  @override
  String get incomeCatSalesRevenue => 'అమ్మకాలు & ఆదాయం';

  @override
  String get incomeCatClientRetainer => 'క్లయింట్ రిటైనర్';

  @override
  String get incomeCatBusiness => 'వ్యాపారం';

  @override
  String get incomeCatFreelance => 'ఫ్రీలాన్స్';

  @override
  String get incomeCatInvestmentReturn => 'పెట్టుబడి రాబడి';

  @override
  String get incomeCatInvestment => 'పెట్టుబడి';

  @override
  String get incomeCatConsulting => 'సంప్రదింపులు';

  @override
  String get incomeCatSalary => 'జీతం';

  @override
  String get incomeCatRentIncome => 'అద్దె ఆదాయం';

  @override
  String get incomeCatDividends => 'డివిడెండ్లు';

  @override
  String get incomeCatGift => 'బహుమతి';

  @override
  String get incomeCatBonus => 'బోనస్';

  @override
  String get incomeCatOtherIncome => 'ఇతర ఆదాయం';

  @override
  String get incomeCatOther => 'ఇతర';

  @override
  String get incomePayUpi => 'యూపీఐ (UPI)';

  @override
  String get incomePayBankTransfer => 'బ్యాంక్ బదిలీ';

  @override
  String get incomePayCash => 'నగదు';

  @override
  String get incomePayCard => 'కార్డ్';

  @override
  String get incomePayCheque => 'చెక్';

  @override
  String get incomePayNetBanking => 'నెట్ బ్యాంకింగ్';

  @override
  String get expenseTitle => 'ఖర్చులు';

  @override
  String get expenseSubtitle =>
      'మీ ఖర్చు అలవాట్లను పర్యవేక్షించండి మరియు నియంత్రించండి';

  @override
  String get expenseTotalSpend => 'మొత్తం ఖర్చు';

  @override
  String get expenseUpdatedLive => 'లైవ్‌గా నవీకరించబడింది';

  @override
  String get expenseDailyAverage => 'రోజువారీ సగటు';

  @override
  String get expenseDailyAvgShort => 'రోజువారీ సగటు';

  @override
  String get expensePerDayAnalysis => 'రోజువారీ విశ్లేషణ';

  @override
  String get expenseTotalTransactions => 'మొత్తం లావాదేవీలు';

  @override
  String get expenseRecordsLabel => 'రికార్డులు';

  @override
  String expenseAcrossCategories(int count) {
    return '$count వర్గాలలో';
  }

  @override
  String get expenseSearchHint => 'ఖర్చులను శోధించండి...';

  @override
  String get expenseFilterTitle => 'ఖర్చులను ఫిల్టర్ చేయండి';

  @override
  String get expenseTabExpenses => 'ఖర్చులు';

  @override
  String get expenseTabFixed => 'స్థిర ఖర్చు';

  @override
  String get expenseTabAdditional => 'అదనపు ఖర్చు';

  @override
  String get expenseTabSpendWise => 'SpendWise';

  @override
  String get expenseNoExpensesFound => 'ఖర్చులు ఏవీ కనుగొనబడలేదు.';

  @override
  String get expenseNoRecordsCreate =>
      'రికార్డులు లేవు. ఒకదాన్ని సృష్టించడానికి పైనున్న జోడించు బటన్‌ను క్లిక్ చేయండి.';

  @override
  String get expenseDeleteConfirmTitle => 'ఖర్చును తొలగించాలా?';

  @override
  String expenseDeleteConfirmMessage(String title, String amount) {
    return 'మీరు ఖచ్చితంగా \"$title\" ($amount) ను తొలగించాలనుకుంటున్నారా?';
  }

  @override
  String get expenseDeletedSuccess => 'ఖర్చు తొలగించబడింది.';

  @override
  String get expenseDeleteError => 'ఖర్చును తొలగించలేకపోయాము.';

  @override
  String get expenseLoadError => 'ఖర్చులను లోడ్ చేయలేకపోయాము.';

  @override
  String expenseIncompleteWarning(int count) {
    return '$count ఖర్చు రికార్డులలో వివరాలు లేవు. లేని మొత్తాలు మొత్తంలో చేర్చబడవు.';
  }

  @override
  String get expenseCatOfficeRent => 'కార్యాలయ అద్దె';

  @override
  String get expenseCatUtilities => 'యుటిలిటీస్';

  @override
  String get expenseCatUtilitiesBills => 'యుటిలిటీస్ & బిల్లులు';

  @override
  String get expenseCatHardwareSupplies => 'హార్డ్‌వేర్ సామాగ్రి';

  @override
  String get expenseCatSuppliesHardware => 'సామాగ్రి & హార్డ్‌వేర్';

  @override
  String get expenseCatStaffPayroll => 'సిబ్బంది & జీతాలు';

  @override
  String get expenseCatTravel => 'ప్రయాణం';

  @override
  String get expenseCatTravelFuel => 'ప్రయాణం & ఇంధనం';

  @override
  String get expenseCatSoftwareTools => 'సాఫ్ట్‌వేర్ & టూల్స్';

  @override
  String get expenseCatFoodTea => 'ఆహారం & టీ';

  @override
  String get expenseCatFoodRefreshments => 'ఆహారం & రిఫ్రెష్‌మెంట్లు';

  @override
  String get expenseCatOther => 'ఇతర ఖర్చు';

  @override
  String get expenseCatGeneral => 'సాధారణ';

  @override
  String get expenseDateLast7Days => 'గత 7 రోజులు';

  @override
  String get expenseDateThisQuarter => 'ఈ త్రైమాసికం';

  @override
  String get expenseTypeFixed => 'స్థిరం';

  @override
  String get expenseTypeAdditional => 'అదనపు';

  @override
  String get expenseTooltipEdit => 'ఖర్చును సవరించండి';

  @override
  String get expenseTooltipDelete => 'ఖర్చును తొలగించండి';

  @override
  String get expenseSourceNameLabel => 'మూలం పేరు';

  @override
  String get expenseAddFixedTitle => 'స్థిర ఖర్చును జోడించండి';

  @override
  String get expenseEditFixedTitle => 'స్థిర ఖర్చును సవరించండి';

  @override
  String get expenseAddAdditionalTitle => 'అదనపు ఖర్చును జోడించండి';

  @override
  String get expenseEditAdditionalTitle => 'అదనపు ఖర్చును సవరించండి';

  @override
  String get expenseAddFixedButton => 'స్థిర ఖర్చును జోడించండి';

  @override
  String get expenseAddAdditionalButton => 'అదనపు ఖర్చును జోడించండి';

  @override
  String get expenseAddSpendWiseButton => 'SpendWise ఉత్పత్తిని జోడించండి';

  @override
  String get expenseFieldNameRequired => 'ఖర్చు పేరు *';

  @override
  String get expenseHintFixedName => 'ఉదా. కార్యాలయ అద్దె';

  @override
  String get expenseHintAdditionalName => 'ఉదా. అత్యవసర ల్యాప్‌టాప్ మరమ్మతు';

  @override
  String get expenseSyncError =>
      'స్థానికంగా సేవ్ చేయబడింది; సర్వర్‌తో సింక్ చేయలేకపోయాము.';

  @override
  String get expenseSpendWiseSubtitle =>
      'సొంత ఉత్పత్తులు, వారంటీలు మరియు నిర్వహణ ఖర్చులను ట్రాక్ చేయండి.';

  @override
  String get expenseSpendWiseTotalProducts => 'మొత్తం ఉత్పత్తులు';

  @override
  String get expenseSpendWiseTotalPurchase => 'మొత్తం కొనుగోలు విలువ';

  @override
  String get expenseSpendWiseTotalAdditional => 'మొత్తం అదనపు ఖర్చులు';

  @override
  String get expenseSpendWiseEmpty =>
      'SpendWise ఉత్పత్తులు ఇంకా లేవు. జోడించడానికి పైనున్న + SpendWise ఉత్పత్తిని జోడించు పై క్లిక్ చేయండి.';

  @override
  String expenseSpendWiseRowSummary(String purchase, String additional) {
    return 'కొనుగోలు: $purchase • అదనపు: $additional';
  }

  @override
  String get expenseSpendWiseFieldName => 'ఉత్పత్తి పేరు *';

  @override
  String get expenseSpendWiseFieldPurchase => 'కొనుగోలు విలువ (₹) *';

  @override
  String get expenseSpendWiseFieldAdditional => 'అదనపు ఖర్చులు (₹)';

  @override
  String get expenseEditTitle => 'ఖర్చును సవరించండి';

  @override
  String get expenseAddedSuccess => 'ఖర్చు జోడించబడింది.';

  @override
  String get expenseUpdatedSuccess => 'ఖర్చు నవీకరించబడింది.';

  @override
  String get expenseSaveError => 'ఖర్చును సేవ్ చేయలేకపోయాము.';

  @override
  String get expenseRecordedSuccess => 'ఖర్చు నమోదు చేయబడింది.';

  @override
  String get expenseSaveEntryButton => 'ఖర్చు ఎంట్రీని సేవ్ చేయండి';

  @override
  String get expenseFieldSourceNameRequired => 'మూలం పేరు *';

  @override
  String get expenseFieldPaidToDesc => 'చెల్లించినది / వివరణ';

  @override
  String get expenseTabMoneyOut => 'ఖర్చు (డబ్బు బయటకు)';

  @override
  String get expenseAccountChangedReopen =>
      'సక్రియ ఖాతా మారింది. సవరించడానికి ఖర్చును మళ్లీ తెరవండి.';

  @override
  String get expenseValidationEnterDesc => 'దయచేసి వివరణను నమోదు చేయండి';

  @override
  String get expenseValidationEnterAmount =>
      'దయచేసి సరైన మొత్తాన్ని నమోదు చేయండి';

  @override
  String get expenseValidationSelectCategory => 'దయచేసి వర్గాన్ని ఎంచుకోండి';

  @override
  String get expenseNotesRefLabel => 'గమనికలు / రిఫరెన్స్ (ఐచ్ఛికం)';

  @override
  String get expenseNotesRefHint => 'ఉదా. లావాదేవీ ఐడి, రసీదు #, లేదా వ్యాఖ్య';

  @override
  String get expenseCloseDialogTooltip => 'డైలాగ్ మూసివేయండి';

  @override
  String get expenseCatFood => 'ఆహారం';

  @override
  String get expenseCatShopping => 'షాపింగ్';

  @override
  String get expenseCatRent => 'అద్దె';

  @override
  String get expenseCatEducation => 'విద్య';

  @override
  String get expenseCatMedical => 'వైద్యం';

  @override
  String get expenseCatEntertainment => 'వినోదం';

  @override
  String get expenseCatFuel => 'ఇంధనం';

  @override
  String get expenseCatBills => 'బిల్లులు';

  @override
  String get expenseHintHouseRent => 'ఉదా. ఇంటి అద్దె, ఇంటర్నెట్ బిల్లు';

  @override
  String get purchaseSubtitle =>
      'మీ క్రాస్-స్టోర్ కొనుగోలు బిల్లులు, స్టోర్ వారీగా లాయల్టీ బ్యాలెన్స్‌లు మరియు వారంటీ ఉత్పత్తులను ఒకే చోట ట్రాక్ చేయండి.';

  @override
  String get purchaseSyncData => 'డేటా సింక్ చేయండి';

  @override
  String get purchaseSyncing => 'సింక్ అవుతోంది...';

  @override
  String get purchaseLinkStore => 'స్టోర్ లింక్ చేయండి';

  @override
  String get purchaseLinkAStore => 'స్టోర్‌ను లింక్ చేయండి';

  @override
  String get purchaseSelectAccountBody =>
      'కొనుగోళ్లు మరియు లాయల్టీ వివరాలను చూడటానికి సైన్ ఇన్ చేసి సక్రియ ఖాతాను ఎంచుకోండి.';

  @override
  String purchaseIntegrationAccepted(String name) {
    return '\"$name\" అనుసంధానం ఆమోదించబడింది.';
  }

  @override
  String purchaseIntegrationUpdated(String name) {
    return '\"$name\" అనుసంధానం నవీకరించబడింది.';
  }

  @override
  String get purchaseIntegrationUpdateError =>
      'అనుసంధానాన్ని నవీకరించడం విఫలమైంది.';

  @override
  String get purchaseActiveStoreIntegrations => 'సక్రియ స్టోర్ అనుసంధానాలు';

  @override
  String purchaseActiveStoresCount(int count) {
    return '$count సక్రియ స్టోర్లు';
  }

  @override
  String get purchaseNoStoresLinked =>
      'ఇంకా స్టోర్లు లింక్ కాలేదు. కనెక్ట్ చేయడానికి స్టోర్ లింక్ చేయండిపై నొక్కండి.';

  @override
  String get purchaseAccept => 'ఆమోదించు';

  @override
  String get purchaseReject => 'తిరస్కరించు';

  @override
  String get purchaseStatusAccepted => 'ఆమోదించబడింది';

  @override
  String get purchaseStatusRejected => 'తిరస్కరించబడింది';

  @override
  String get purchaseStatusPending => 'పెండింగ్‌లో ఉంది';

  @override
  String get purchaseStatusPaid => 'చెల్లించబడింది';

  @override
  String get purchaseLoyaltyPoints => 'లాయల్టీ పాయింట్లు';

  @override
  String get purchaseAvailableBalanceUpper => 'అందుబాటులో ఉన్న బ్యాలెన్స్';

  @override
  String get purchaseLifetimeEarnedUpper => 'మొత్తం సంపాదించినవి';

  @override
  String get purchaseTotalRedeemedUpper => 'మొత్తం రీడీమ్ చేసినవి';

  @override
  String purchasePointsValue(String points) {
    return '$points పాయింట్లు';
  }

  @override
  String get purchaseTabStoreBalances => 'స్టోర్ పాయింట్లు & బ్యాలెన్స్‌లు';

  @override
  String get purchaseTabPointLedger => 'పాయింట్ హిస్టరీ లెడ్జర్';

  @override
  String get purchaseTabInvoices => 'కొనుగోలు ఇన్‌వాయిస్‌లు';

  @override
  String get purchaseTabWarranty => 'వారంటీ ఉత్పత్తులు';

  @override
  String get purchasePointsAcrossStores => 'స్టోర్లలో సంపాదించిన పాయింట్లు';

  @override
  String get purchasePointsAcrossStoresDesc =>
      'ప్రతి CLIKS Business స్టోర్‌లో మీరు సేకరించిన లాయల్టీ పాయింట్లు మరియు వాటి విలువను చూడండి.';

  @override
  String get purchaseNoStoreLoyaltyPoints =>
      'స్టోర్ లాయల్టీ పాయింట్లు ఏవీ కనుగొనబడలేదు';

  @override
  String get purchaseNoStoreLoyaltyPointsDesc =>
      'బిల్లింగ్ కోసం CLIKS Business ఉపయోగించే ఏదైనా స్టోర్ నుండి మీరు వస్తువులను కొనుగోలు చేసినప్పుడు, ఆ దుకాణం యొక్క లాయల్టీ పాయింట్లు ఇక్కడ స్వయంచాలకంగా కనిపిస్తాయి.';

  @override
  String purchaseMerchantIdLabel(String id) {
    return 'వ్యాపారి ఐడి: $id';
  }

  @override
  String purchaseViewStoreBills(int count) {
    return 'స్టోర్ బిల్లులను చూడండి ($count)';
  }

  @override
  String get purchaseSummaryTitle => 'లాయల్టీ పాయింట్లు & కొనుగోలు సారాంశం';

  @override
  String get purchaseAvailablePoints => 'అందుబాటులో ఉన్న పాయింట్లు';

  @override
  String get purchaseLifetimeEarned => 'మొత్తం సంపాదించినవి';

  @override
  String get purchaseTotalRedeemed => 'మొత్తం రీడీమ్ చేసినవి';

  @override
  String get purchaseLoading => 'లోడ్ అవుతోంది...';

  @override
  String get purchaseUnavailable => 'అందుబాటులో లేదు';

  @override
  String get purchaseColMerchant => 'వ్యాపారి';

  @override
  String get purchaseColPointsEarned => 'సంపాదించిన పాయింట్లు';

  @override
  String get purchaseColInvoiceRef => 'ఇన్‌వాయిస్ రిఫరెన్స్';

  @override
  String purchaseAllStoreInvoices(int count) {
    return 'అన్ని స్టోర్ ఇన్‌వాయిస్‌లు ($count)';
  }

  @override
  String purchaseStoreInvoices(String store, int count) {
    return '$store ఇన్‌వాయిస్‌లు ($count)';
  }

  @override
  String get purchaseInvoicesSubtitle =>
      'సర్వర్ అందించిన డిజిటల్ కొనుగోలు బిల్లులు చూపబడుతున్నాయి';

  @override
  String purchaseAccountLabel(String id) {
    return 'ఖాతా #$id';
  }

  @override
  String get purchaseSearchInvoiceHint => 'ఇన్‌వాయిస్ # శోధించండి...';

  @override
  String get purchaseFilterByShop => 'దుకాణం ద్వారా ఫిల్టర్ చేయండి';

  @override
  String get purchaseGstTaxUpper => 'జీఎస్టీ పన్ను';

  @override
  String get purchaseViewItems => 'వస్తువులను చూడండి >';

  @override
  String get purchaseWarrantyUnavailableTitle =>
      'వారంటీ ట్రాకింగ్ అందుబాటులో లేదు';

  @override
  String get purchaseWarrantyUnavailableDesc =>
      'ప్రస్తుత Books Purchases API ఒప్పందంలో వారంటీ ట్రాకింగ్ ఎండ్‌పాయింట్ నిర్వచించబడలేదు.';

  @override
  String get purchaseSelectStoreTitle => 'కనెక్ట్ చేసిన స్టోర్‌ను ఎంచుకోండి';

  @override
  String get purchaseSelectStoreSubtitle =>
      'నిర్దిష్ట స్టోర్ కోసం ఇన్‌వాయిస్‌లు మరియు లాయల్టీ పాయింట్లను ఫిల్టర్ చేయండి';

  @override
  String get purchaseAllStoresCombined => 'అన్ని స్టోర్లు (కలిపి)';

  @override
  String get purchaseAllStoresCombinedDesc =>
      'అన్ని వ్యాపారుల కొనుగోలు బిల్లులు మరియు పాయింట్లను చూపించు';

  @override
  String get purchaseNoMerchantsAvailable => 'వ్యాపారులు ఎవరూ అందుబాటులో లేరు.';

  @override
  String get purchaseSelectArrow => 'ఎంచుకోండి →';

  @override
  String purchaseInvoiceNumber(String id) {
    return 'ఇన్‌వాయిస్ #$id';
  }

  @override
  String get purchaseUnableLoadInvoice =>
      'ఇన్‌వాయిస్ వివరాలను లోడ్ చేయలేకపోయాము.';

  @override
  String get purchaseNoLineItems =>
      'ఈ ఇన్‌వాయిస్ కోసం వస్తువుల వివరాలు అందుబాటులో లేవు.';

  @override
  String purchaseQtyRate(String qty, String price) {
    return 'పరిమాణం: $qty × ₹$price';
  }

  @override
  String get purchaseGrandTotal => 'మొత్తం విలువ';

  @override
  String get purchaseRulesTitle => 'లాయల్టీ పాయింట్ల నియమాలు & కాలిక్యులేటర్';

  @override
  String get purchaseRulesSubtitle =>
      'CLIKS Businessలోని స్టోర్ సెట్టింగ్‌ల ద్వారా నియంత్రించబడుతుంది';

  @override
  String get purchaseRulesEarningTitle => '1. సంపాదన నిష్పత్తి';

  @override
  String get purchaseRulesEarningDesc =>
      'CLIKS Businessలో కాన్ఫిగర్ చేయబడిన స్టోర్ సంపాదన రేటు.';

  @override
  String get purchaseRulesRedemptionTitle => '2. రీడెంప్షన్ నిష్పత్తి';

  @override
  String get purchaseRulesRedemptionDesc =>
      'చెక్అవుట్ వద్ద పాయింట్లు నగదు తగ్గింపులుగా మారుతాయి.';

  @override
  String get purchaseRulesCalcLabel => 'కొనుగోలు మొత్తానికి లెక్కించండి (₹):';

  @override
  String get purchaseRulesPointsEarned => 'సంపాదించిన పాయింట్లు:';

  @override
  String get purchaseRulesRedemptionValue => 'రీడెంప్షన్ నగదు విలువ:';

  @override
  String get acctTitle => 'ఫైనాన్స్';

  @override
  String get acctSubtitle =>
      'మీ ఆదాయం, స్థిర ఖర్చులు మరియు రోజువారీ ఖర్చులను ఒకే చోట ట్రాక్ చేయండి.';

  @override
  String get acctSelectAccountBody => 'ఫైనాన్స్ చూడటానికి ఖాతాను ఎంచుకోండి.';

  @override
  String get acctRequestFailed =>
      'అభ్యర్థన విఫలమైంది. దయచేసి మళ్లీ ప్రయత్నించండి.';

  @override
  String get acctTotalIncomeUpper => 'మొత్తం ఆదాయం';

  @override
  String get acctTotalExpensesUpper => 'మొత్తం ఖర్చులు';

  @override
  String get acctMonthlySavingsUpper => 'నెలవారీ పొదుపు';

  @override
  String get acctNetWorthUpper => 'నికర విలువ';

  @override
  String get acctTaxDeductions => 'పన్ను & తగ్గింపులు';

  @override
  String get acctEstimatedTaxDueUpper => 'అంచనా పన్ను బకాయి';

  @override
  String get acctTotalTaxPaid => 'చెల్లించిన మొత్తం పన్ను';

  @override
  String get acctAllTimePL => 'మొత్తం లాభం/నష్టం';

  @override
  String get acctMobileTabOverview => 'అవలోకనం';

  @override
  String get acctMobileTabBudgetGoals => 'బడ్జెట్ & లక్ష్యాలు';

  @override
  String get acctMobileTabLoansDebt => 'రుణాలు & అప్పులు';

  @override
  String get acctMobileTabBillsTaxes => 'బిల్లులు & పన్నులు';

  @override
  String get acctBudgetPlanner => 'బడ్జెట్ ప్లానర్';

  @override
  String get acctMonthlyBudgetLimitUpper => 'నెలవారీ బడ్జెట్ పరిమితి';

  @override
  String get acctSetMonthlyBudgetLimit =>
      'నెలవారీ బడ్జెట్ పరిమితిని సెట్ చేయండి';

  @override
  String get acctMonthlyLimitLabel => 'నెలవారీ పరిమితి';

  @override
  String get acctInvalidBudgetError =>
      'సరైన నెలవారీ బడ్జెట్ మొత్తాన్ని నమోదు చేయండి.';

  @override
  String get acctMonthlyBudgetUpdated => 'నెలవారీ బడ్జెట్ నవీకరించబడింది.';

  @override
  String get acctEditLimit => 'పరిమితిని సవరించండి';

  @override
  String get acctExpensesUpper => 'ఖర్చులు';

  @override
  String get acctRemainingUpper => 'మిగిలినవి';

  @override
  String get acctUsage => 'వినియోగం';

  @override
  String get acctFinanceSettings => 'ఫైనాన్స్ సెట్టింగ్‌లు';

  @override
  String get acctCurrency => 'కరెన్సీ';

  @override
  String get acctFiscalYearStart => 'ఆర్థిక సంవత్సరం ప్రారంభం';

  @override
  String get acctMonthJan01 => 'జనవరి (01)';

  @override
  String get acctMonthApr04 => 'ఏప్రిల్ (04)';

  @override
  String get acctMonthJul07 => 'జూలై (07)';

  @override
  String get acctFinanceSettingsUpdated =>
      'ఫైనాన్స్ సెట్టింగ్‌లు నవీకరించబడ్డాయి.';

  @override
  String get acctSegregationGoals => 'విభజన లక్ష్యాలు';

  @override
  String get acctGoalsSubtitle =>
      'మీ ఆర్థిక లక్ష్యాలు మరియు మొత్తం పొదుపు పురోగతిని ట్రాక్ చేయండి.';

  @override
  String get acctAddGoal => 'లక్ష్యాన్ని జోడించండి';

  @override
  String get acctAddSegregationGoal => 'విభజన లక్ష్యాన్ని జోడించండి';

  @override
  String get acctGoalNameRequired => 'లక్ష్యం పేరు *';

  @override
  String get acctHintGoalName => 'ఉదా. అత్యవసర నిధి';

  @override
  String get acctTargetAmountRequired => 'లక్ష్య మొత్తం (₹) *';

  @override
  String get acctInvalidGoalError =>
      'సరైన లక్ష్యం పేరు మరియు మొత్తాన్ని నమోదు చేయండి.';

  @override
  String acctGoalCreated(String name) {
    return 'లక్ష్యం \"$name\" సృష్టించబడింది.';
  }

  @override
  String get acctGoalsCreated => 'సృష్టించిన లక్ష్యాలు';

  @override
  String get acctTotalGoalValue => 'మొత్తం లక్ష్య విలువ';

  @override
  String get acctTotalAmountSaved => 'ఆదా చేసిన మొత్తం';

  @override
  String get acctRemainingAmount => 'మిగిలిన మొత్తం';

  @override
  String get acctMonthlyContributionRequired => 'అవసరమైన నెలవారీ సహకారం';

  @override
  String get acctOverallProgressPct => 'మొత్తం పురోగతి (%)';

  @override
  String get acctNoGoalsMobile =>
      'ఇంకా లక్ష్యాలు లేవు. సృష్టించడానికి + లక్ష్యాన్ని జోడించండిపై నొక్కండి.';

  @override
  String acctRemainingPrefix(String amount) {
    return 'మిగిలినది: $amount';
  }

  @override
  String get acctInvestmentPortfolio => 'పెట్టుబడి పోర్ట్‌ఫోలియో';

  @override
  String get acctInvestmentPortfolioUpper => 'పెట్టుబడి పోర్ట్‌ఫోలియో';

  @override
  String get acctAddInvestment => 'పెట్టుబడిని జోడించండి';

  @override
  String get acctAddAssetToPortfolio => 'పోర్ట్‌ఫోలియోకు ఆస్తిని జోడించండి';

  @override
  String get acctAssetNameRequired => 'ఆస్తి పేరు *';

  @override
  String get acctHintAssetName => 'ఉదా. నిఫ్టీ 50 ఇండెక్స్';

  @override
  String get acctAssetTypeUpper => 'ఆస్తి రకం';

  @override
  String get acctAssetMutualFund => 'మ్యూచువల్ ఫండ్';

  @override
  String get acctAssetStocks => 'స్టాక్స్';

  @override
  String get acctAssetEtf => 'ETF';

  @override
  String get acctAssetBonds => 'బాండ్లు';

  @override
  String get acctAssetGold => 'బంగారం';

  @override
  String get acctAssetRealEstate => 'రియల్ ఎస్టేట్';

  @override
  String get acctAmountInvestedRequired => 'పెట్టుబడి మొత్తం (₹) *';

  @override
  String get acctCurrentValueLabel => 'ప్రస్తుత విలువ (₹)';

  @override
  String get acctPurchaseDateUpper => 'కొనుగోలు తేదీ';

  @override
  String get acctNotesOptionalUpper => 'గమనికలు (ఐచ్ఛికం)';

  @override
  String get acctHintLongTermSip => 'ఉదా. దీర్ఘకాలిక SIP';

  @override
  String get acctInvalidAssetError =>
      'ఆస్తి పేరు మరియు సరైన మొత్తాన్ని నమోదు చేయండి.';

  @override
  String get acctConfirmAssetAddition => 'ఆస్తి జోడింపును నిర్ధారించండి';

  @override
  String get acctMarketValue => 'మార్కెట్ విలువ';

  @override
  String get acctMarketValueUpper => 'మార్కెట్ విలువ';

  @override
  String get acctCostBasis => 'కొనుగోలు ధర';

  @override
  String get acctCostBasisUpper => 'కొనుగోలు ధర';

  @override
  String get acctTotalPrincipalInvested => 'మొత్తం అసలు పెట్టుబడి';

  @override
  String get acctEmptyPortfolio =>
      'మీ పోర్ట్‌ఫోలియో ఖాళీగా ఉంది. మీ మొదటి ఆస్తిని జోడించండి!';

  @override
  String get acctNoHoldingsMobile =>
      'ఇంకా హోల్డింగ్‌లు లేవు. ట్రాక్ చేయడానికి + పెట్టుబడిని జోడించండిపై నొక్కండి.';

  @override
  String get acctInvestmentRemoved => 'పెట్టుబడి తొలగించబడింది.';

  @override
  String get acctSalaryPensionRecords => 'జీతం & పెన్షన్ రికార్డులు';

  @override
  String get acctAddSalary => 'జీతం జోడించండి';

  @override
  String get acctAddSalaryRecord => 'జీతం రికార్డును జోడించండి';

  @override
  String get acctEmployerRequired => 'యజమాని *';

  @override
  String get acctHintEmployer => 'ఉదా. టెక్ కార్ప్';

  @override
  String get acctInvalidSalaryError =>
      'యజమాని మరియు సరైన మొత్తాన్ని నమోదు చేయండి.';

  @override
  String get acctSalarySaved => 'జీతం రికార్డు సేవ్ చేయబడింది.';

  @override
  String get acctSaveSalary => 'జీతం సేవ్ చేయండి';

  @override
  String get acctSalary => 'జీతం';

  @override
  String get acctRecordPension => 'పెన్షన్ నమోదు చేయండి';

  @override
  String get acctRecordPensionContribution => 'పెన్షన్ సహకారాన్ని నమోదు చేయండి';

  @override
  String get acctFundNameRequired => 'ఫండ్ పేరు *';

  @override
  String get acctHintFundName => 'ఉదా. NPS';

  @override
  String get acctInvalidPensionError =>
      'ఫండ్ పేరు మరియు సరైన మొత్తాన్ని నమోదు చేయండి.';

  @override
  String get acctPensionSaved => 'పెన్షన్ సహకారం సేవ్ చేయబడింది.';

  @override
  String get acctSavePension => 'పెన్షన్ సేవ్ చేయండి';

  @override
  String get acctPension => 'పెన్షన్';

  @override
  String get acctNoSalaryPension =>
      'జీతం లేదా పెన్షన్ రికార్డులు కనుగొనబడలేదు.';

  @override
  String get acctPropertyRentRecords => 'ఆస్తి & అద్దె రికార్డులు';

  @override
  String get acctAddProperty => 'ఆస్తి జోడించండి';

  @override
  String get acctPropertyNameRequired => 'ఆస్తి పేరు *';

  @override
  String get acctHintPropertyName => 'ఉదా. 2BHK ఫ్లాట్';

  @override
  String get acctTypeLabel => 'రకం';

  @override
  String get acctPropResidential => 'నివాస';

  @override
  String get acctPropCommercial => 'వాణిజ్య';

  @override
  String get acctPropLand => 'భూమి';

  @override
  String get acctPropertyValueRequired => 'ఆస్తి విలువ (₹) *';

  @override
  String get acctMonthlyRentRequired => 'నెలవారీ అద్దె (₹) *';

  @override
  String get acctInvalidPropertyError =>
      'ఆస్తి పేరు మరియు విలువను నమోదు చేయండి.';

  @override
  String get acctPropertyApiUnavailable =>
      'ఆస్తి API ప్రస్తుతం అందుబాటులో లేదు.';

  @override
  String get acctSaveProperty => 'ఆస్తిని సేవ్ చేయండి';

  @override
  String get acctProperty => 'ఆస్తి';

  @override
  String get acctNoPropertyRecords => 'ఆస్తి రికార్డులు కనుగొనబడలేదు.';

  @override
  String get acctRecordRent => 'అద్దె నమోదు చేయండి';

  @override
  String get acctRentReceived => 'అందింది';

  @override
  String get acctRentPaid => 'చెల్లించబడింది';

  @override
  String get acctInvalidAmountError => 'సరైన మొత్తాన్ని నమోదు చేయండి.';

  @override
  String get acctRentRecorded => 'అద్దె నమోదు చేయబడింది.';

  @override
  String get acctSaveRent => 'అద్దె సేవ్ చేయండి';

  @override
  String get acctLoanMap => 'రుణ మ్యాప్';

  @override
  String get acctLoanMapDebt => 'రుణ మ్యాప్ & అప్పులు';

  @override
  String get acctLoanMapSubtitle =>
      'బహుళ రుణాలను నిర్వహించండి, బకాయిలను ట్రాక్ చేయండి మరియు వేగంగా అప్పు తీర్చడానికి ప్లాన్ చేయండి.';

  @override
  String get acctAddLoan => 'రుణం జోడించండి';

  @override
  String get acctSaveLoan => 'రుణం సేవ్ చేయండి';

  @override
  String get acctLoanNameUpper => 'రుణం పేరు';

  @override
  String get acctLoanTypeUpper => 'రుణం రకం';

  @override
  String get acctLoanPersonal => 'వ్యక్తిగత రుణం';

  @override
  String get acctLoanHome => 'గృహ రుణం';

  @override
  String get acctLoanVehicle => 'వాహన రుణం';

  @override
  String get acctLoanEducation => 'విద్యా రుణం';

  @override
  String get acctLoanBusiness => 'వ్యాపార రుణం';

  @override
  String get acctLoanCreditCard => 'క్రెడిట్ కార్డ్';

  @override
  String get acctLenderNameUpper => 'రుణదాత పేరు';

  @override
  String get acctOriginalLoanAmountUpper => 'అసలు రుణ మొత్తం';

  @override
  String get acctOutstandingPrincipalUpper => 'ప్రస్తుత బకాయి అసలు';

  @override
  String get acctAnnualInterestRateUpper => 'వార్షిక వడ్డీ రేటు (%)';

  @override
  String get acctMonthlyEmiUpper => 'నెలవారీ EMI';

  @override
  String get acctRemainingTenureUpper => 'మిగిలిన కాలపరిమితి (నెలలు)';

  @override
  String get acctLoanStartDateUpper => 'రుణ ప్రారంభ తేదీ';

  @override
  String get acctNextEmiDueDateUpper => 'తదుపరి EMI గడువు తేదీ';

  @override
  String get acctEnableEmiReminders => 'EMI రిమైండర్‌లను ప్రారంభించండి';

  @override
  String get acctRemindMe => 'నాకు గుర్తు చేయండి';

  @override
  String acctDaysBefore(int days) {
    return '$days రోజుల ముందు';
  }

  @override
  String get acctInvalidLoanError => 'రుణం పేరు మరియు అసలును నమోదు చేయండి.';

  @override
  String acctLoanSaved(String name) {
    return 'రుణం \"$name\" సేవ్ చేయబడింది.';
  }

  @override
  String get acctTotalOutstandingDebtUpper => 'మొత్తం బకాయి అప్పు';

  @override
  String get acctCurrentPrincipalDesc => 'ప్రస్తుత అసలు మరియు ఛార్జీలు';

  @override
  String get acctTotalMonthlyEmiUpper => 'మొత్తం నెలవారీ EMI';

  @override
  String get acctActiveLoanMinPayments => 'సక్రియ రుణ కనీస చెల్లింపులు';

  @override
  String get acctActiveLoansUpper => 'సక్రియ రుణాలు';

  @override
  String get acctLoansNotSettled => 'పూర్తిగా తీర్చని రుణాలు';

  @override
  String get acctEstimatedDebtFreeDateUpper => 'అంచనా అప్పు-విముక్తి తేదీ';

  @override
  String get acctEstimateBasedOnPlan => 'ప్రస్తుత ప్రణాళిక ఆధారంగా అంచనా';

  @override
  String get acctNotCalculated => 'లెక్కించబడలేదు';

  @override
  String get acctYourLoans => 'మీ రుణాలు';

  @override
  String get acctRemoveLoanTooltip => 'రుణాన్ని తొలగించండి';

  @override
  String get acctUpcomingEmiReminders => 'రాబోయే EMI రిమైండర్‌లు';

  @override
  String get acctNoUpcomingEmi => 'రాబోయే EMI తేదీలు ఏవీ అందుబాటులో లేవు.';

  @override
  String get acctDebtPayoffPlanner => 'అప్పు చెల్లింపు ప్లానర్';

  @override
  String get acctDebtPayoffDisclaimer =>
      'అంచనా ఫలితాలు నెలవారీ తగ్గింపు-బ్యాలెన్స్ వడ్డీని ఉపయోగిస్తాయి.';

  @override
  String get acctAdditionalMonthlyRepaymentUpper =>
      'అదనపు నెలవారీ తిరిగి చెల్లింపు';

  @override
  String get acctDebtSnowball => 'డెట్ స్నోబాల్';

  @override
  String get acctDebtAvalanche => 'డెట్ అవలాంచ్';

  @override
  String get acctSnowball => 'స్నోబాల్';

  @override
  String get acctAvalanche => 'అవలాంచ్';

  @override
  String get acctEstimatedRemainingInterestUpper => 'అంచనా మిగిలిన వడ్డీ';

  @override
  String get acctEstimatedInterestSavingsUpper => 'అంచనా వడ్డీ పొదుపు';

  @override
  String get acctEstimatedMonthsSavedUpper => 'అంచనా ఆదా చేసిన నెలలు';

  @override
  String get acctRecommendedOrder => 'సిఫార్సు చేసిన క్రమం';

  @override
  String get acctNoLoansToPrioritize => 'ప్రాధాన్యత ఇవ్వడానికి రుణాలు లేవు.';

  @override
  String get acctMonthlyPaymentAllocation => 'నెలవారీ చెల్లింపు కేటాయింపు';

  @override
  String get acctNoPaymentsToAllocate => 'కేటాయించడానికి చెల్లింపులు లేవు.';

  @override
  String get acctOutstanding => 'బకాయి';

  @override
  String get acctMonthlyEmi => 'నెలవారీ EMI';

  @override
  String get acctActive => 'సక్రియ';

  @override
  String get acctDebtFreeStatusEmpty =>
      'అప్పు లేని స్థితి • చెల్లింపు సమయాన్ని లెక్కించడానికి రుణాన్ని జోడించండి.';

  @override
  String acctEstimatedDebtFreeMonths(int months) {
    return 'సుమారు $months నెలల్లో అప్పు లేని స్థితి.';
  }

  @override
  String acctLoansTrackedUnderPlan(String plan) {
    return '$plan ప్రణాళిక కింద సక్రియ రుణాలు ట్రాక్ చేయబడ్డాయి.';
  }

  @override
  String get acctBillsReminders => 'బిల్లులు & రిమైండర్‌లు';

  @override
  String get acctAddBill => 'బిల్లు జోడించండి';

  @override
  String get acctAddBillReminder => 'బిల్లు రిమైండర్ జోడించండి';

  @override
  String get acctBillNameUpper => 'బిల్లు పేరు';

  @override
  String get acctAmountUpper => 'మొత్తం';

  @override
  String get acctCycleUpper => 'సైకిల్';

  @override
  String get acctCreateBill => 'బిల్లు సృష్టించండి';

  @override
  String get acctInvalidBillError =>
      'బిల్లు పేరు మరియు సరైన మొత్తాన్ని నమోదు చేయండి.';

  @override
  String acctBillCreated(String name) {
    return 'బిల్లు \"$name\" సృష్టించబడింది.';
  }

  @override
  String get acctNoRecurringBills =>
      'పునరావృత బిల్లులు సెటప్ చేయబడలేదు. మీ మొదటి బిల్లు రిమైండర్‌ను జోడించండి!';

  @override
  String get acctNoRecurringBillsMobile =>
      'పునరావృత బిల్లులు లేవు. రిమైండర్ సృష్టించడానికి + బిల్లు జోడించండిపై నొక్కండి.';

  @override
  String get acctBillDeleted => 'బిల్లు తొలగించబడింది.';

  @override
  String acctBillNamedDeleted(String name) {
    return 'బిల్లు \"$name\" తొలగించబడింది.';
  }

  @override
  String acctBillSaved(String name) {
    return 'బిల్లు \"$name\" సేవ్ చేయబడింది.';
  }

  @override
  String get acctBillDefaultName => 'బిల్లు';

  @override
  String get acctStatusPaid => 'చెల్లించబడింది';

  @override
  String get acctStatusOverdue => 'గడువు ముగిసింది';

  @override
  String get acctStatusPending => 'పెండింగ్‌లో ఉంది';

  @override
  String get acctToPay => 'చెల్లించవలసినది';

  @override
  String get acctToReceive => 'స్వీకరించవలసినది';

  @override
  String get acctPaidCheck => 'చెల్లించబడింది ✓';

  @override
  String get acctMarkPaid => 'చెల్లించినట్లు గుర్తించండి';

  @override
  String get acctReferenceNameRequired => 'రిఫరెన్స్ పేరు *';

  @override
  String get acctPaymentType => 'చెల్లింపు రకం';

  @override
  String get acctRepeatCycle => 'పునరావృత సైకిల్';

  @override
  String get acctInvalidReferenceBillError =>
      'రిఫరెన్స్ పేరు మరియు సరైన మొత్తాన్ని నమోదు చేయండి.';

  @override
  String get peopleSubtitle =>
      'వ్యక్తిగత సంబంధాలు, అడ్వాన్స్‌లు, స్నేహపూర్వక రుణాలను ట్రాక్ చేయండి మరియు లెడ్జర్ అలర్ట్‌లను సెట్ చేయండి.';

  @override
  String get peopleSelectAccountFirst => 'ముందుగా ఒక ఖాతాను ఎంచుకోండి.';

  @override
  String get peopleSelectAccountBody =>
      'పీపుల్ నెట్‌వర్క్ పరిచయాలు, సమూహాలు, అభ్యర్థనలు మరియు లెడ్జర్ రికార్డులను లోడ్ చేయడానికి పై బార్‌లో సక్రియ ఖాతాను ఎంచుకోండి.';

  @override
  String get peopleActionFailed =>
      'చర్య విఫలమైంది. దయచేసి మళ్లీ ప్రయత్నించండి.';

  @override
  String get peopleDispatchAlert => 'అలర్ట్ పంపండి';

  @override
  String get peopleSearch => 'శోధించండి';

  @override
  String get peopleLogTransaction => 'లావాదేవీ నమోదు చేయండి';

  @override
  String get peopleAddContact => 'పరిచయాన్ని జోడించండి';

  @override
  String get peopleAddPeopleContact => 'పీపుల్ పరిచయాన్ని జోడించండి';

  @override
  String get peopleContacts => 'పరిచయాలు';

  @override
  String get peopleGroups => 'సమూహాలు';

  @override
  String peopleAllContactsCount(int count) {
    return 'అన్ని పరిచయాలు ($count)';
  }

  @override
  String get peopleSettled => 'పరిష్కరించబడింది';

  @override
  String get peopleFilterContacts => 'పరిచయాలను ఫిల్టర్ చేయండి';

  @override
  String get peopleToReceiveUpper => 'అందవలసినవి';

  @override
  String get peopleToPayUpper => 'చెల్లించవలసినవి';

  @override
  String get peopleTotalLabel => 'మొత్తం';

  @override
  String get peopleReceivedLabel => 'అందింది';

  @override
  String get peoplePaidLabel => 'చెల్లించబడింది';

  @override
  String get peopleUnavailable => 'అందుబాటులో లేదు';

  @override
  String get peopleSearchModalTitle => 'వ్యక్తులు & లెడ్జర్ శోధించండి';

  @override
  String get peopleSearchModalHint =>
      'పరిచయాలు, సమూహాలు, లెడ్జర్ మెమోలను శోధించండి...';

  @override
  String get peopleSearchBarHint =>
      'పరిచయాలు, సమూహాలు, లెడ్జర్ మెమోలు లేదా అలర్ట్‌లను శోధించండి...';

  @override
  String get peopleClear => 'క్లియర్';

  @override
  String get peopleDone => 'పూర్తయింది';

  @override
  String get peopleTabFinancialGroups => 'ఆర్థిక సమూహాలు';

  @override
  String get peopleTabRequests => 'అభ్యర్థనలు';

  @override
  String get peopleTabGlobalLedger => 'గ్లోబల్ లెడ్జర్';

  @override
  String get peopleTabRepaymentAlerts => 'తిరిగి చెల్లింపు అలర్ట్‌లు';

  @override
  String get peopleAll => 'అన్నీ';

  @override
  String get peopleDefault => 'డిఫాల్ట్';

  @override
  String get peopleConnected => 'కనెక్ట్ చేయబడింది';

  @override
  String get peopleDeclined => 'తిరస్కరించబడింది';

  @override
  String get peoplePendingRequest => 'పెండింగ్ అభ్యర్థన';

  @override
  String get peopleHasCompany => 'కంపెనీ ఉంది';

  @override
  String get peopleNoCompany => 'కంపెనీ లేదు';

  @override
  String get peopleHasPhone => 'ఫోన్ ఉంది';

  @override
  String get peopleHasEmail => 'ఇమెయిల్ ఉంది';

  @override
  String get peopleColProfileContact => 'ప్రొఫైల్ పరిచయం';

  @override
  String get peopleColClassification => 'వర్గీకరణ';

  @override
  String get peopleColCompanyLink => 'కంపెనీ / లింక్';

  @override
  String get peopleColPhoneEmail => 'ఫోన్ / ఇమెయిల్';

  @override
  String get peopleColNetExposure => 'నికర స్థితి';

  @override
  String get peopleContactActionsTooltip => 'పరిచయ చర్యలు';

  @override
  String get peoplePinContact => 'పరిచయాన్ని పిన్ చేయండి';

  @override
  String get peopleUnpinContact => 'పరిచయాన్ని అన్‌పిన్ చేయండి';

  @override
  String get peopleEditProfile => 'ప్రొఫైల్ సవరించండి';

  @override
  String get peopleDeleteContact => 'పరిచయాన్ని తొలగించండి';

  @override
  String get peopleContactDeleted => 'పరిచయం తొలగించబడింది.';

  @override
  String get peopleContactCreatedPending =>
      'వ్యక్తి సృష్టించబడ్డారు మరియు ఆహ్వాన అభ్యర్థన పంపబడింది';

  @override
  String peopleContactAdded(String name) {
    return 'పరిచయం \'$name\' జోడించబడింది.';
  }

  @override
  String peopleContactUpdated(String name) {
    return 'పరిచయం \'$name\' నవీకరించబడింది.';
  }

  @override
  String get peopleContactProfileUpdated => 'పరిచయ ప్రొఫైల్ నవీకరించబడింది.';

  @override
  String get peopleContactProfileUpdateFailed =>
      'పరిచయ ప్రొఫైల్ నవీకరించడం విఫలమైంది.';

  @override
  String get peopleEditContactProfile => 'పరిచయ ప్రొఫైల్ సవరించండి';

  @override
  String get peopleSaveProfileChanges => 'ప్రొఫైల్ మార్పులను సేవ్ చేయండి';

  @override
  String get peopleBackToPeople => 'వ్యక్తులకు తిరిగి వెళ్ళండి';

  @override
  String get peopleNetBalanceUpper => 'నికర బ్యాలెన్స్';

  @override
  String get peopleScheduleReminder => 'రిమైండర్ షెడ్యూల్ చేయండి';

  @override
  String get peopleNoContactTransactions =>
      'ఈ పరిచయం కోసం ఇంకా ఎటువంటి లావాదేవీలు నమోదు కాలేదు.';

  @override
  String get peopleTransactionLogged => 'లావాదేవీ విజయవంతంగా నమోదు చేయబడింది.';

  @override
  String get peopleTransactionDeleted => 'లావాదేవీ తొలగించబడింది.';

  @override
  String get peopleDeleteTransactionTooltip => 'లావాదేవీని తొలగించండి';

  @override
  String get peopleFailedLoadRecords => 'రికార్డులను లోడ్ చేయడం విఫలమైంది.';

  @override
  String get peopleFinancialGroupsTitle => 'ఆర్థిక సమూహాలు & సిండికేట్లు';

  @override
  String get peopleFinancialGroupsSubtitle =>
      'ధృవీకరించబడిన @bnxmail.com భాగస్వాములతో సహకార లెడ్జర్లు, ఉమ్మడి వ్యాపార పూల్స్ మరియు క్రెడిట్ సర్కిల్స్.';

  @override
  String get peopleCreateGroup => 'సమూహం సృష్టించండి';

  @override
  String get peopleCreateFirstGroup => 'మీ మొదటి సమూహాన్ని సృష్టించండి';

  @override
  String get peopleUnableLoadGroups => 'ఆర్థిక సమూహాలను లోడ్ చేయలేకపోయాము.';

  @override
  String get peopleNoGroupsTitle => 'ఇంకా ఆర్థిక సమూహాలు లేవు';

  @override
  String get peopleNoGroupsDesc =>
      'ఉమ్మడి సిండికేట్, పొదుపు సర్కిల్ లేదా ప్రాజెక్ట్ ఖర్చుల పూల్‌ను సృష్టించండి. @bnxmail.com చిరునామాతో భాగస్వాములను ఆహ్వానించండి.';

  @override
  String get peopleModelSyndicateUpper => 'వ్యాపార సిండికేట్';

  @override
  String get peopleModelSavingsUpper => 'పొదుపు & సహకార పూల్';

  @override
  String get peopleModelProjectUpper => 'ప్రాజెక్ట్ ఖర్చులు';

  @override
  String get peopleModelLendingUpper => 'రుణ & క్రెడిట్ సర్కిల్';

  @override
  String get peopleModelSyndicate => 'వ్యాపార సిండికేట్';

  @override
  String get peopleModelSavings => 'పొదుపు & సహకార పూల్';

  @override
  String get peopleModelProject => 'ప్రాజెక్ట్ ఖర్చులు';

  @override
  String get peopleModelLending => 'రుణ & క్రెడిట్ సర్కిల్';

  @override
  String get peopleCollaborativeGroup => 'సహకార ఆర్థిక సమూహం';

  @override
  String get peopleContributedUpper => 'సహకరించినది';

  @override
  String get peopleOpenLedger => 'లెడ్జర్ తెరవండి';

  @override
  String peopleGroupCreated(String name) {
    return 'సమూహం \'$name\' సృష్టించబడింది.';
  }

  @override
  String get peopleGroupDeleted => 'సమూహం తొలగించబడింది.';

  @override
  String get peopleDeleteGroup => 'సమూహాన్ని తొలగించండి';

  @override
  String get peopleBackToGroups => 'సమూహాలకు తిరిగి వెళ్ళండి';

  @override
  String get peopleIncomingRequestsTitle => 'వచ్చే అభ్యర్థనలు & ఆహ్వానాలు';

  @override
  String get peopleIncomingRequestsSubtitle =>
      'మీ @bnxmail.com చిరునామాకు పంపిన పరిచయ కనెక్షన్లు మరియు ఆర్థిక సమూహ ఆహ్వానాలు.';

  @override
  String peopleRoleLabel(String role) {
    return 'పాత్ర: $role';
  }

  @override
  String get peopleJoinedGroup => 'సమూహంలో చేరారు.';

  @override
  String get peopleRequestAccepted => 'అభ్యర్థన ఆమోదించబడింది.';

  @override
  String get peopleInvitationDeclined => 'ఆహ్వానం తిరస్కరించబడింది.';

  @override
  String get peopleRequestDeclined => 'అభ్యర్థన తిరస్కరించబడింది.';

  @override
  String get peopleJoin => 'చేరండి';

  @override
  String get peopleJoinGroup => 'సమూహంలో చేరండి';

  @override
  String get peopleAccept => 'ఆమోదించు';

  @override
  String get peopleDecline => 'తిరస్కరించు';

  @override
  String get peopleUnableLoadRequests => 'వచ్చే అభ్యర్థనలను లోడ్ చేయలేకపోయాము.';

  @override
  String get peopleNoPendingRequests => 'పెండింగ్ పరిచయ అభ్యర్థనలు లేవు';

  @override
  String get peopleNoPendingRequestsDesc =>
      'ఎవరైనా మీ @bnxmail.com చిరునామాను తమ డైరెక్టరీలో జోడించినప్పుడు, మీరు ఇక్కడ వారి అభ్యర్థనను ఆమోదించవచ్చు లేదా తిరస్కరించవచ్చు.';

  @override
  String get peopleSentLent => 'పంపినది / అప్పు ఇచ్చినది';

  @override
  String get peopleReceivedBorrowed => 'అందినది / అప్పు తీసుకున్నది';

  @override
  String get peopleColExecutionDate => 'నిర్వహణ తేదీ';

  @override
  String get peopleColNetworkContact => 'నెట్‌వర్క్ పరిచయం';

  @override
  String get peopleColActivityDesc => 'కార్యకలాప వివరణ';

  @override
  String get peopleColLedgerFlow => 'లెడ్జర్ ప్రవాహం';

  @override
  String get peopleSortHighLow => 'ఎక్కువ → తక్కువ';

  @override
  String get peopleSortLowHigh => 'తక్కువ → ఎక్కువ';

  @override
  String get peopleNoP2pActivities =>
      'నమోదైన P2P కార్యకలాపాలు ఏవీ కనుగొనబడలేదు.';

  @override
  String get peopleColDueDate => 'గడువు తేదీ';

  @override
  String get peopleColContact => 'పరిచయం';

  @override
  String get peopleColMemo => 'మెమో';

  @override
  String get peopleCompleted => 'పూర్తయింది';

  @override
  String get peopleZeroPendingAlerts =>
      'పెండింగ్ అలర్ట్‌లు ఏవీ షెడ్యూల్ చేయబడలేదు.';

  @override
  String get peopleAlertSent => 'తిరిగి చెల్లింపు అలర్ట్ పంపబడింది.';

  @override
  String get peopleSend => 'పంపండి';

  @override
  String get peopleDeleteReminderTooltip => 'రిమైండర్ తొలగించండి';

  @override
  String get peopleReminderRemoved => 'రిమైండర్ తొలగించబడింది.';

  @override
  String get peopleMarkPending => 'పెండింగ్‌గా గుర్తించండి';

  @override
  String get peopleMarkCompleted => 'పూర్తయినట్లు గుర్తించండి';

  @override
  String get peopleAlertMarkedPending => 'అలర్ట్ పెండింగ్‌గా గుర్తించబడింది.';

  @override
  String get peopleAlertMarkedCompleted =>
      'అలర్ట్ పూర్తయినట్లు గుర్తించబడింది.';

  @override
  String get peopleUpdateContactTitle => 'పీపుల్ పరిచయాన్ని నవీకరించండి';

  @override
  String get peopleEnrollContactTitle => 'కొత్త పరిచయాన్ని నమోదు చేయండి';

  @override
  String get peopleEnrollSubtitle =>
      'ధృవీకరించబడిన @bnxmail.com చిరునామాతో కనెక్ట్ అవ్వండి.';

  @override
  String get peopleSelectNetworkRole => 'నెట్‌వర్క్ పాత్రను ఎంచుకోండి';

  @override
  String get peopleFullIdentityNameRequired => 'పూర్తి పేరు *';

  @override
  String get peopleHintIdentityName => 'ఉదా. కార్తీక్';

  @override
  String get peopleNetworkRole => 'నెట్‌వర్క్ పాత్ర';

  @override
  String get peopleNetworkRoleRequired => 'నెట్‌వర్క్ పాత్ర *';

  @override
  String get peopleCompanyLabel => 'కంపెనీ లేబుల్';

  @override
  String get peopleHintCompany => 'ఉదా. డండర్ మిఫ్లిన్';

  @override
  String get peoplePhoneContactRequired => 'ఫోన్ నంబర్ *';

  @override
  String get peopleEmailBnxRequired => 'ఇ-మెయిల్ చిరునామా (bnxmail) *';

  @override
  String get peopleOnlyBnxAcceptedNote =>
      '@bnxmail.com మాత్రమే ఆమోదించబడుతుంది. ఆమోదం కోసం అభ్యర్థన పంపబడుతుంది.';

  @override
  String get peopleCreateContactNode => 'పరిచయాన్ని సృష్టించండి';

  @override
  String get peopleRoleFriend => 'స్నేహితుడు';

  @override
  String get peopleRoleFamily => 'కుటుంబం';

  @override
  String get peopleRoleColleague => 'సహోద్యోగి';

  @override
  String get peopleRoleBusinessPartner => 'వ్యాపార భాగస్వామి';

  @override
  String get peopleRoleClient => 'క్లయింట్';

  @override
  String get peopleRoleVendor => 'విక్రేత';

  @override
  String get peopleRoleOthersCustom => 'ఇతరులు (కస్టమ్)';

  @override
  String get peopleErrNameRequired => 'పూర్తి పేరు అవసరం';

  @override
  String get peopleErrNameMin => 'పేరు కనీసం 2 అక్షరాలు ఉండాలి';

  @override
  String get peopleErrPhoneRequired => 'మొబైల్ నంబర్ అవసరం';

  @override
  String get peopleErrPhoneInvalid => 'సరైన ఫోన్ నంబర్‌ను నమోదు చేయండి';

  @override
  String get peopleErrEmailRequired => 'ఇ-మెయిల్ (@bnxmail.com) చిరునామా అవసరం';

  @override
  String get peopleErrEmailBnx =>
      '@bnxmail.com మాత్రమే ఆమోదించబడుతుంది (ఉదా. name@bnxmail.com)';

  @override
  String get peopleErrSaveContact =>
      'పరిచయాన్ని సేవ్ చేయడం విఫలమైంది. దయచేసి మళ్లీ ప్రయత్నించండి.';

  @override
  String get peopleErrAccountChanged =>
      'సక్రియ ఖాతా మారింది. కొనసాగించడానికి ఈ ఫారమ్‌ను మళ్లీ తెరవండి.';

  @override
  String get peopleNewFinancialGroup => 'కొత్త ఆర్థిక సమూహం';

  @override
  String get peopleNewGroupSubtitle =>
      'ధృవీకరించబడిన @bnxmail.com భాగస్వాములతో భాగస్వామ్య సిండికేట్ లేదా పూల్‌ను సృష్టించండి.';

  @override
  String get peopleCloseDialogTooltip => 'డైలాగ్ మూసివేయండి';

  @override
  String get peopleGroupTitleLabel => 'సమూహం శీర్షిక';

  @override
  String get peopleHintGroupTitle => 'ఉదా. Q4 ఇన్వెంటరీ సిండికేట్';

  @override
  String get peopleDescPurposeLabel => 'వివరణ & ఉద్దేశ్యం';

  @override
  String get peopleHintDescPurpose =>
      'మూలధన లక్ష్యాలు, ఖర్చు పరిమితులు లేదా పరిష్కార ఫ్రీక్వెన్సీని వివరించండి...';

  @override
  String get peopleGroupFinancialModel => 'సమూహ ఆర్థిక నమూనా';

  @override
  String get peopleTargetPoolOptional => 'లక్ష్య పూల్ మొత్తం (ఐచ్ఛికం)';

  @override
  String get peopleInviteGroupPartners =>
      'సమూహ భాగస్వాములను ఆహ్వానించండి (@bnxmail.com మాత్రమే)';

  @override
  String get peopleHintPartnerName => 'పేరు';

  @override
  String get peopleAdd => 'జోడించు';

  @override
  String get peoplePartnerInviteNote =>
      'భాగస్వాములు తమ @bnxmail.com చిరునామాకు ఆహ్వానాన్ని అందుకుంటారు.';

  @override
  String get peopleCreateGroupSendInvites =>
      'సమూహాన్ని సృష్టించండి & ఆహ్వానాలు పంపండి';

  @override
  String get peopleRoleMember => 'సభ్యుడు';

  @override
  String get peopleRoleAdmin => 'నిర్వాహకుడు';

  @override
  String get peopleRoleViewer => 'వీక్షకుడు';

  @override
  String get peopleErrValidBnx => 'సరైన @bnxmail.com చిరునామాను నమోదు చేయండి.';

  @override
  String get peopleErrPartnerAdded => 'భాగస్వామి ఇప్పటికే జోడించబడ్డారు.';

  @override
  String get peopleErrGroupNameMin => 'సమూహం పేరు కనీసం 2 అక్షరాలు ఉండాలి';

  @override
  String get peopleErrCreateGroup =>
      'ఆర్థిక సమూహాన్ని సృష్టించడం విఫలమైంది. దయచేసి మళ్లీ ప్రయత్నించండి.';

  @override
  String get peopleShareSummaryTooltip => 'సారాంశాన్ని భాగస్వామ్యం చేయండి';

  @override
  String get peopleLedgerSummaryCopied =>
      'లెడ్జర్ సారాంశం క్లిప్‌బోర్డ్‌కు కాపీ చేయబడింది.';

  @override
  String get peopleConsolidatedLedgerUpper => 'ఏకీకృత లెడ్జర్ స్థితి';

  @override
  String get peopleDirectLedgerUpper => 'ప్రత్యక్ష లెడ్జర్ కార్యకలాపం';

  @override
  String get peopleSearchEntriesHint => 'ఎంట్రీలను శోధించండి...';

  @override
  String get peopleZeroFinancialAssets =>
      'ఎటువంటి ఆర్థిక ఎంట్రీలు నమోదు కాలేదు.';

  @override
  String get peopleLent => 'ఇచ్చినది';

  @override
  String get peopleBorrowed => 'తీసుకున్నది';

  @override
  String get peopleLentUpper => 'ఇచ్చినది';

  @override
  String get peopleBorrowedUpper => 'తీసుకున్నది';

  @override
  String get peopleEditEntryTooltip => 'ఎంట్రీని సవరించండి';

  @override
  String get peopleDeleteEntryTooltip => 'ఎంట్రీని తొలగించండి';

  @override
  String get peopleMaturityDueAlertsUpper => 'మెచ్యూరిటీ గడువు అలర్ట్‌లు';

  @override
  String get peopleAllAccountsCleared => 'అన్ని ఖాతాలు క్లియర్ చేయబడ్డాయి.';

  @override
  String get peopleMaturityReminder => 'మెచ్యూరిటీ రిమైండర్';

  @override
  String get peopleEditAlarmTooltip => 'అలారం సవరించండి';

  @override
  String get peopleDeleteAlarmTooltip => 'అలారం తొలగించండి';

  @override
  String get peopleEditEntryUpper => 'ఎంట్రీని సవరించండి';

  @override
  String get peopleLogNewEntryUpper => 'కొత్త ఎంట్రీని నమోదు చేయండి';

  @override
  String get peopleDirectionUpper => 'దిశ';

  @override
  String get peopleILentMoney => 'నేను డబ్బు ఇచ్చాను (+)';

  @override
  String get peopleIBorrowedMoney => 'నేను డబ్బు తీసుకున్నాను (-)';

  @override
  String get peopleDateUpper => 'తేదీ';

  @override
  String get peopleMemoNarrativeUpper => 'మెమో / వివరణ';

  @override
  String get peopleHintRegistryNote => 'రిజిస్ట్రీ నోట్...';

  @override
  String get peopleUpdateEntry => 'ఎంట్రీని నవీకరించండి';

  @override
  String get peopleSubmitEntry => 'ఎంట్రీని సమర్పించండి';

  @override
  String get peopleEditMaturityAlarmUpper => 'మెచ్యూరిటీ అలారం సవరించండి';

  @override
  String get peopleSetMaturityAlarmUpper => 'మెచ్యూరిటీ అలారం సెట్ చేయండి';

  @override
  String get peoplePurposeDetailsUpper => 'ఉద్దేశ్యం / వివరాలు';

  @override
  String get peopleHintHandloanDate =>
      'ఉదా. హ్యాండ్‌లోన్ తిరిగి చెల్లింపు తేదీ';

  @override
  String get peopleDueMaturityUpper => 'గడువు మెచ్యూరిటీ';

  @override
  String get peopleUpdateAlarm => 'అలారం నవీకరించండి';

  @override
  String get peopleEnableAlarm => 'అలారం ప్రారంభించండి';

  @override
  String get peopleCancelEntry => 'ఎంట్రీని రద్దు చేయండి';

  @override
  String get peopleCancelAlarm => 'అలారం రద్దు చేయండి';

  @override
  String get peopleRecordTransaction => 'లావాదేవీ నమోదు చేయండి';

  @override
  String get peopleSetMaturityDue => 'మెచ్యూరిటీ గడువు సెట్ చేయండి';

  @override
  String get peopleErrAmountPositive =>
      '0 కంటే ఎక్కువ సరైన మొత్తాన్ని నమోదు చేయండి.';

  @override
  String get peopleErrAlarmPurpose =>
      'అలారం కోసం ఉద్దేశ్యం / వివరాలను నమోదు చేయండి.';

  @override
  String get peopleErrExpectedAmount => 'సరైన ఆశించిన మొత్తాన్ని నమోదు చేయండి.';

  @override
  String get peopleTxUpdated => 'లావాదేవీ నవీకరించబడింది.';

  @override
  String get peopleTxRecorded => 'లావాదేవీ నమోదు చేయబడింది.';

  @override
  String get peopleAlarmUpdated => 'మెచ్యూరిటీ అలారం నవీకరించబడింది.';

  @override
  String get peopleAlarmEnabled => 'మెచ్యూరిటీ అలారం ప్రారంభించబడింది.';

  @override
  String get peopleAlarmRemoved => 'మెచ్యూరిటీ అలారం తొలగించబడింది.';

  @override
  String get peopleLogP2pTitle => 'P2P లావాదేవీ నమోదు చేయండి';

  @override
  String get peopleLogP2pSubtitle =>
      'పీపుల్ పరిచయంతో ఇచ్చిన లేదా అందుకున్న డబ్బును నమోదు చేయండి.';

  @override
  String get peopleTargetContactRequired => 'లక్ష్య పరిచయం *';

  @override
  String get peopleSelectAccountChooseContact =>
      'పరిచయాన్ని ఎంచుకోవడానికి ఖాతాను ఎంచుకోండి.';

  @override
  String get peopleUnableLoadContacts => 'పరిచయాలను లోడ్ చేయలేకపోయాము.';

  @override
  String get peopleNoContactsFirst =>
      'పరిచయాలు ఏవీ కనుగొనబడలేదు. ముందుగా పీపుల్ పరిచయాన్ని జోడించండి.';

  @override
  String get peopleSelectContactHint => 'పరిచయాన్ని ఎంచుకోండి...';

  @override
  String get peopleDirectionRequired => 'లావాదేవీ దిశ *';

  @override
  String get peopleIGaveLent => 'నేను ఇచ్చాను / అప్పు ఇచ్చాను';

  @override
  String get peopleIGotReceived => 'నాకు అందింది / తీసుకున్నాను';

  @override
  String get peopleDateRequired => 'తేదీ *';

  @override
  String get peopleNotesDescription => 'గమనికలు / వివరణ';

  @override
  String get peopleHintLunchSplit => 'ఉదా. లంచ్ స్ప్లిట్ లేదా స్నేహపూర్వక రుణం';

  @override
  String get peopleSaveTransaction => 'లావాదేవీ సేవ్ చేయండి';

  @override
  String get peopleErrSelectValidContact =>
      'మీ పీపుల్ డైరెక్టరీ నుండి సరైన పరిచయాన్ని ఎంచుకోండి';

  @override
  String get peopleErrAmountExceeds =>
      'మొత్తం అనుమతించబడిన గరిష్ట పరిమితిని మించిపోయింది';

  @override
  String get peopleErrLogTxFailed =>
      'లావాదేవీని నమోదు చేయడం విఫలమైంది. దయచేసి మళ్లీ ప్రయత్నించండి.';

  @override
  String get peopleScheduleReturnReminder =>
      'తిరిగి చెల్లింపు రిమైండర్ షెడ్యూల్ చేయండి';

  @override
  String get peopleMemoLabelRequired => 'మెమో లేబుల్ / నోట్ *';

  @override
  String get peopleHintFollowUpAdvance => 'ఉదా. అడ్వాన్స్‌పై ఫాలో-అప్';

  @override
  String get peopleMaturityDueDateRequired => 'మెచ్యూరిటీ / గడువు తేదీ *';

  @override
  String get peopleErrEnterMemo => 'రిమైండర్ మెమో లేదా నోట్‌ను నమోదు చేయండి';

  @override
  String get peopleReminderScheduled =>
      'తిరిగి చెల్లింపు అలర్ట్ విజయవంతంగా షెడ్యూల్ చేయబడింది.';

  @override
  String get peopleErrScheduleReminder =>
      'రిమైండర్ షెడ్యూల్ చేయడం విఫలమైంది. దయచేసి మళ్లీ ప్రయత్నించండి.';

  @override
  String get peopleSyndicateUpper => 'సిండికేట్';

  @override
  String get peopleRecordEntry => 'ఎంట్రీ నమోదు చేయండి';

  @override
  String get peopleInviteMember => 'సభ్యుడిని ఆహ్వానించండి';

  @override
  String get peopleNetBalancesOverview => 'నికర బ్యాలెన్స్‌లు & అవలోకనం';

  @override
  String get peopleTotalContributedUpper => 'మొత్తం సహకారం';

  @override
  String get peopleNetFundInHandUpper => 'చేతిలో ఉన్న నికర నిధి';

  @override
  String get peopleTargetPoolUpper => 'లక్ష్య పూల్';

  @override
  String get peopleOpenPool => 'ఓపెన్ పూల్';

  @override
  String get peopleToGivePrivateUpper => 'ఇవ్వవలసినది (ప్రైవేట్)';

  @override
  String get peopleOnlyYou => 'మీరు మాత్రమే';

  @override
  String get peopleMemberPositionsTitle =>
      'సభ్యుల ఆర్థిక స్థానాలు & నికర బకాయిలు';

  @override
  String get peopleNoMembersInvite =>
      'ఇంకా సభ్యులు లేరు. @bnxmail.com ఉపయోగించి భాగస్వాములను ఆహ్వానించండి.';

  @override
  String get peopleColMember => 'సభ్యుడు';

  @override
  String get peopleColRoleStatus => 'పాత్ర / స్థితి';

  @override
  String get peopleColTotalPaid => 'మొత్తం చెల్లించినది';

  @override
  String get peopleColContributed => 'సహకరించినది';

  @override
  String get peopleColOwed => 'బకాయి';

  @override
  String get peopleColNetBalance => 'నికర బ్యాలెన్స్';

  @override
  String get peopleColMoneyToGive => 'ఇవ్వవలసిన డబ్బు';

  @override
  String get peopleEditNote => 'నోట్ సవరించండి';

  @override
  String get peopleSharedEntriesTitle => 'భాగస్వామ్య ఆర్థిక ఎంట్రీలు';

  @override
  String get peopleNoGroupTxYet =>
      'ఇంకా ఎటువంటి ఆర్థిక లావాదేవీలు నమోదు కాలేదు. సహకారాలు, ఖర్చులు లేదా సెటిల్‌మెంట్లను నమోదు చేయడానికి \"ఎంట్రీ నమోదు చేయండి\"పై క్లిక్ చేయండి.';

  @override
  String get peopleGroupEntry => 'సమూహ ఎంట్రీ';

  @override
  String get peopleGroupGovernanceTitle => 'సమూహ పాలన & పాల్గొనేవారు';

  @override
  String get peopleInvitePartner => 'భాగస్వామిని ఆహ్వానించండి';

  @override
  String get peopleMyPrivateNote => 'నా ప్రైవేట్ నోట్ (నాకు మాత్రమే)';

  @override
  String get peopleAddNoteToGive => '+ ఇవ్వడానికి నోట్';

  @override
  String get peopleNoPrivateCommitment =>
      'ఇంకా ఎటువంటి ప్రైవేట్ నిబద్ధత సెట్ చేయబడలేదు';

  @override
  String get peoplePendingInvite => 'పెండింగ్ ఆహ్వానం';

  @override
  String get peopleActiveMember => 'సక్రియ సభ్యుడు';

  @override
  String get peopleRemove => 'తొలగించు';

  @override
  String get peopleMemberRemoved => 'సభ్యుడు తొలగించబడ్డారు.';

  @override
  String get peopleGroupTxDeleted => 'సమూహ లావాదేవీ తొలగించబడింది.';

  @override
  String get peoplePrivateNoteSaved =>
      'ప్రైవేట్ నోట్ సేవ్ చేయబడింది (మీకు మాత్రమే కనిపిస్తుంది).';

  @override
  String get peoplePrivateNoteDeleted => 'ప్రైవేట్ నోట్ తొలగించబడింది.';

  @override
  String get peopleGroupTxAdded => 'సమూహ లావాదేవీ జోడించబడింది.';

  @override
  String get peopleRecordGroupTx => 'సమూహ లావాదేవీని నమోదు చేయండి';

  @override
  String get peopleTitleDescRequired => 'శీర్షిక / వివరణ *';

  @override
  String get peopleHintSupplierBatch =>
      'ఉదా. సప్లయర్ బ్యాచ్ చెల్లింపు లేదా ప్రారంభ మూలధనం';

  @override
  String get peopleSaveEntry => 'ఎంట్రీని సేవ్ చేయండి';

  @override
  String get peopleEntryType => 'ఎంట్రీ రకం';

  @override
  String get peopleEntryGroupExpense => 'సమూహ ఖర్చు';

  @override
  String get peopleEntryMemberDeposit => 'సభ్యుని డిపాజిట్';

  @override
  String get peopleEntryMemberLoan => 'సభ్యుని రుణం';

  @override
  String get peopleEntrySettlement => 'సెటిల్‌మెంట్';

  @override
  String get peopleErrTitleDescRequired => 'శీర్షిక / వివరణ అవసరం.';

  @override
  String get peopleErrSaveEntry => 'ఎంట్రీని సేవ్ చేయడం విఫలమైంది.';

  @override
  String get peopleInvitePartnerToGroup => 'సమూహానికి భాగస్వామిని ఆహ్వానించండి';

  @override
  String get peoplePartnerName => 'భాగస్వామి పేరు';

  @override
  String get peopleHintRamesh => 'ఉదా. రమేష్ పటేల్';

  @override
  String get peoplePartnerBnxEmailRequired =>
      'భాగస్వామి @bnxmail.com ఇమెయిల్ *';

  @override
  String get peopleOnlyOfficialBnx =>
      'అధికారిక @bnxmail.com ఖాతాలు మాత్రమే ఆర్థిక ఆహ్వానాలను పొందగలవు';

  @override
  String get peopleAssignedAccessRole => 'కేటాయించిన యాక్సెస్ పాత్ర';

  @override
  String get peopleDispatchInvitation => 'ఆహ్వానాన్ని పంపండి';

  @override
  String get peopleRoleMemberDesc => 'సభ్యుడు (లెడ్జర్ చూడగలరు & సహకరించగలరు)';

  @override
  String get peopleRoleManagerDesc =>
      'నిర్వాహకుడు (లావాదేవీలను నమోదు & సవరించగలరు)';

  @override
  String get peopleRoleAuditorDesc =>
      'ఆడిటర్ (చదవడానికి మాత్రమే ఆర్థిక ఆడిటర్)';

  @override
  String get peoplePrivateMemberNote => 'ప్రైవేట్ సభ్యుని నోట్';

  @override
  String get peopleOnlyVisibleToYou => 'మీకు మాత్రమే కనిపిస్తుంది';

  @override
  String get peopleTargetMemberUpper => 'లక్ష్య సభ్యుడు';

  @override
  String get peopleHowMuchGive => 'మీరు ఎంత డబ్బు ఇస్తారు? ';

  @override
  String get peoplePrivateMemoOptional => 'ప్రైవేట్ మెమో / కారణం (ఐచ్ఛికం)';

  @override
  String get peopleHintRawMaterials =>
      'ఉదా. ముడి పదార్థాల వాటా కోసం, వచ్చే మంగళవారం సెటిల్ చేయబడుతుంది...';

  @override
  String get peoplePrivateNotePrivacy =>
      'ఈ నోట్ మరియు మొత్తం మరే ఇతర సమూహ సభ్యునికి లేదా అడ్మిన్‌కు ఎప్పటికీ కనిపించవు.';

  @override
  String get peopleSavePrivateNote => 'ప్రైవేట్ నోట్ సేవ్ చేయండి';

  @override
  String peopleMaturesDate(String date) {
    return 'మెచ్యూరిటీ: $date';
  }

  @override
  String peopleFilterColumnTooltip(String column) {
    return '$column ఫిల్టర్ చేయండి';
  }

  @override
  String get peopleNoMatchingContacts => 'సరిపోలే పరిచయాలు ఏవీ కనుగొనబడలేదు.';

  @override
  String get peopleTotalExpensesUpper => 'మొత్తం ఖర్చులు';

  @override
  String peopleContactPinned(String name) {
    return '$name పైకి పిన్ చేయబడింది.';
  }

  @override
  String peopleMembersCount(int count) {
    return 'సభ్యులు ($count)';
  }

  @override
  String peopleTransactionsCount(int count) {
    return 'లావాదేవీలు ($count)';
  }

  @override
  String get peopleAmountUpper => 'మొత్తం (₹)';

  @override
  String get peoplePayableUpper => 'చెల్లించవలసినది';

  @override
  String peoplePendingCountParen(int count) {
    return '($count పెండింగ్)';
  }

  @override
  String peopleContactUnpinned(String name) {
    return '$name అన్‌పిన్ చేయబడింది.';
  }

  @override
  String peopleContactConnectionsCount(int count) {
    return 'పరిచయ కనెక్షన్లు ($count)';
  }

  @override
  String peopleInvitedBy(String name) {
    return '$name ఆహ్వానించారు';
  }

  @override
  String peopleInvitationSentTo(String email) {
    return '$emailకు ఆహ్వానం పంపబడింది.';
  }

  @override
  String peopleInvitedCount(int count) {
    return '$count ఆహ్వానించబడ్డారు';
  }

  @override
  String peopleActiveCount(int count) {
    return '$count క్రియాశీలం';
  }

  @override
  String peoplePendingInvitationsCount(int count) {
    return 'పెండింగ్ ఆహ్వానాలు ($count)';
  }

  @override
  String get peopleExpectedUpper => 'ఆశించిన (₹)';

  @override
  String peopleReviewAllCount(int count) {
    return 'అన్నీ సమీక్షించండి ($count)';
  }

  @override
  String peoplePoolGoal(String amount) {
    return 'పూల్ లక్ష్యం: $amount';
  }

  @override
  String get peopleClaimCapRequired => 'క్లెయిమ్ పరిమితి (₹) *';

  @override
  String get peopleReceivableUpper => 'రావలసినది';

  @override
  String peopleCollectedPercent(int percent) {
    return '$percent% వసూలైంది';
  }

  @override
  String peopleGroupInvitesCount(int count) {
    return 'ఆర్థిక సమూహ ఆహ్వానాలు ($count)';
  }

  @override
  String get txnTotalOutflowUpper => 'మొత్తం ఖర్చు (వ్యయం)';

  @override
  String txnCustomerPaymentRecorded(String amount) {
    return 'కస్టమర్ చెల్లింపు రికార్డ్ చేయబడింది ($amount).';
  }

  @override
  String txnSupplierPaymentRecorded(String amount) {
    return 'సప్లయర్ చెల్లింపు రికార్డ్ చేయబడింది ($amount).';
  }

  @override
  String get txnEndpointUnavailable =>
      'ఈ విభాగానికి బ్యాకెండ్ ఎండ్‌పాయింట్ అందుబాటులో లేదు.';

  @override
  String get txnDisburseSupplierFunds => 'సప్లయర్ నిధులను చెల్లించండి';

  @override
  String get txnSubmitting => 'సమర్పిస్తోంది...';

  @override
  String get txnAddTransaction => 'లావాదేవీని జోడించండి';

  @override
  String get txnColInvoiceLinked => 'లింక్ చేసిన ఇన్వాయిస్';

  @override
  String get txnColDueDate => 'గడువు తేదీ';

  @override
  String get txnNoCustomerReceiptsDesc =>
      'ఈ ఖాతా కోసం కస్టమర్ చెల్లింపు రసీదులు ఏవీ లేవు.';

  @override
  String get txnReceivePaymentDesc =>
      'కస్టమర్ నుండి అందుకున్న డబ్బును రికార్డ్ చేయండి';

  @override
  String get txnFailed => 'విఫలమైంది';

  @override
  String get txnColCustomerName => 'కస్టమర్ పేరు';

  @override
  String get txnTabIncomeInflow => 'ఆదాయం (రాబడి)';

  @override
  String get txnRegistersUnavailableTitle =>
      'బ్యాంక్ & నగదు రిజిస్టర్లు అందుబాటులో లేవు';

  @override
  String get txnOutflow => 'ఖర్చు';

  @override
  String get txnNoOverdueReceivablesDesc =>
      'ఈ ఖాతా కోసం గడువు దాటిన రాబడులు ఏవీ లేవు.';

  @override
  String get txnAddTransactionLower => 'లావాదేవీని జోడించండి';

  @override
  String get txnSupplierIdLabel => 'సప్లయర్ ఐడి';

  @override
  String txnNoTxMatchQuery(String query) {
    return '\"$query\"కి సరిపోలే లావాదేవీలు లేవు.';
  }

  @override
  String get txnPaidAmountOutflowLabel => 'చెల్లించిన మొత్తం (వ్యయం, ₹)';

  @override
  String get txnAvailableBalancesUpper => 'అందుబాటులో ఉన్న నిల్వలు';

  @override
  String get txnEnterIdHint => 'మీ రికార్డుల నుండి ఐడిని నమోదు చేయండి';

  @override
  String get txnOverdueUnavailableTitle =>
      'గడువు దాటిన రిమైండర్లు అందుబాటులో లేవు';

  @override
  String get txnErrSelectSupportedMode =>
      'మద్దతు ఉన్న చెల్లింపు విధానాన్ని ఎంచుకోండి.';

  @override
  String get txnColSupplier => 'సప్లయర్';

  @override
  String get txnSelectSupplierLabel => 'సప్లయర్‌ను ఎంచుకోండి';

  @override
  String get txnUnableLoadRecords => 'రికార్డులను లోడ్ చేయడం సాధ్యం కాలేదు';

  @override
  String get txnNoRegistersDesc =>
      'చెల్లింపు నివేదికలో ఈ ఖాతా కోసం రిజిస్టర్లు ఏవీ లేవు.';

  @override
  String get txnRequestFailed => 'అభ్యర్థన విఫలమైంది.';

  @override
  String get txnPaidAmountReceiptLabel => 'స్వీకరించిన మొత్తం (రసీదు, ₹)';

  @override
  String get txnDisbursementModeLabel => 'చెల్లింపు విధానం';

  @override
  String get txnFailedLoadDirectory => 'డైరెక్టరీని లోడ్ చేయడం విఫలమైంది.';

  @override
  String get txnSearchTransactionsTooltip => 'లావాదేవీలను శోధించండి';

  @override
  String get txnRegistersUnavailableDesc =>
      'బ్యాంక్ లేదా నగదు రిజిస్టర్ నిల్వలను లోడ్ చేయడానికి బ్యాకెండ్ ఎండ్‌పాయింట్ లేదు.';

  @override
  String get txnReadOnly => 'చదవడానికి మాత్రమే';

  @override
  String get txnRecordSupplierDisbursement =>
      'సప్లయర్ చెల్లింపును రికార్డ్ చేయండి';

  @override
  String get txnSelectAccountViewRecords =>
      'చెల్లింపు రికార్డులను చూసే ముందు ఖాతాను ఎంచుకోండి లేదా సైన్ ఇన్ చేయండి.';

  @override
  String get txnColPaidAmount => 'చెల్లించిన మొత్తం';

  @override
  String get txnSubtitle =>
      'మీ అన్ని డబ్బు నమోదులు, ఆదాయం, ఖర్చులు మరియు ఖాతాలను రికార్డ్ చేసి ట్రాక్ చేయండి.';

  @override
  String get txnNoMatchingRecords => 'సరిపోలే రికార్డులు లేవు';

  @override
  String get txnNoSupplierPaymentsDesc =>
      'ఈ ఖాతా కోసం సప్లయర్ చెల్లింపు రికార్డులు ఏవీ లేవు.';

  @override
  String get txnNoSupplierPayments => 'సప్లయర్ చెల్లింపులు ఏవీ కనుగొనబడలేదు.';

  @override
  String get txnNoRegistersTitle => 'బ్యాంక్ లేదా నగదు రిజిస్టర్లు లేవు';

  @override
  String get txnLiveUpper => 'లైవ్';

  @override
  String get txnNoCustomerReceipts =>
      'కస్టమర్ చెల్లింపు రసీదులు ఏవీ కనుగొనబడలేదు.';

  @override
  String get txnTitle => 'లావాదేవీలు';

  @override
  String get txnLoadingSemantics => 'లావాదేవీలు లోడ్ అవుతున్నాయి';

  @override
  String get txnReadOnlyTooltip =>
      'బ్యాకెండ్ కాంట్రాక్ట్‌లో రిమైండర్ చర్యలు అందుబాటులో లేవు';

  @override
  String get txnCashUpper => 'నగదు';

  @override
  String get txnClearSearchTooltip => 'శోధనను క్లియర్ చేయండి';

  @override
  String get txnSearchRecordsHint => 'రికార్డులను శోధించండి';

  @override
  String get txnErrValidPositiveAmount =>
      'చెల్లుబాటు అయ్యే ధనాత్మక మొత్తాన్ని నమోదు చేయండి.';

  @override
  String get txnNoSuppliersForAccount => 'ఈ ఖాతాకు సప్లయర్లు ఎవరూ లేరు';

  @override
  String get txnSelectCustomerLabel => 'కస్టమర్‌ను ఎంచుకోండి';

  @override
  String get txnRecordCustomerPayment => 'కస్టమర్ చెల్లింపును రికార్డ్ చేయండి';

  @override
  String get txnCustomerRecordsUnavailable =>
      'కస్టమర్ ఆదాయ రికార్డులు అందుబాటులో లేవు';

  @override
  String get txnCustomerIdLabel => 'కస్టమర్ ఐడి';

  @override
  String get txnTabBankCashRegisters => 'బ్యాంక్ & నగదు రిజిస్టర్లు';

  @override
  String get txnPaymentFallback => 'చెల్లింపు';

  @override
  String get txnErrSelectValidSupplier =>
      'చెల్లుబాటు అయ్యే సప్లయర్‌ను ఎంచుకోండి.';

  @override
  String get txnColOverduePeriod => 'గడువు దాటిన కాలం';

  @override
  String txnAccountPrefix(String account) {
    return 'ఖాతా: $account';
  }

  @override
  String get txnColOverdueBalance => 'గడువు దాటిన బ్యాలెన్స్';

  @override
  String get txnCloseSearchTooltip => 'శోధనను మూసివేయండి';

  @override
  String get txnSelectAccountViewRegisters =>
      'బ్యాంక్ మరియు నగదు రిజిస్టర్లను చూడటానికి ఖాతాను ఎంచుకోండి.';

  @override
  String txnMissingBackendContract(String contract) {
    return 'లేని బ్యాకెండ్ కాంట్రాక్ట్: $contract';
  }

  @override
  String get txnChooseCustomerHint => 'కస్టమర్‌ను ఎంచుకోండి';

  @override
  String get txnCouldNotLoadRecorded =>
      'రికార్డ్ చేసిన లావాదేవీలను లోడ్ చేయడం సాధ్యం కాలేదు.';

  @override
  String txnOfTotal(String total) {
    return '$total లో';
  }

  @override
  String get txnTabOverdueReminders => 'గడువు దాటిన రిమైండర్లు';

  @override
  String get txnInflow => 'రాబడి';

  @override
  String txnErrAmountExceedsMax(String max) {
    return 'మొత్తం $max కంటే ఎక్కువ ఉండకూడదు';
  }

  @override
  String get txnColOriginalAmount => 'అసలు మొత్తం';

  @override
  String get txnErrFixHighlightedFields =>
      'దయచేసి హైలైట్ చేసిన ఫీల్డ్‌లను సరిదిద్దండి.';

  @override
  String get txnOverdueCardTitle =>
      'గడువు దాటిన కస్టమర్ ఖాతాల రిమైండర్లు (myBillBook)';

  @override
  String txnAccountNo(String number) {
    return 'ఖాతా సంఖ్య: $number';
  }

  @override
  String get txnFailedLoadReports =>
      'చెల్లింపు నివేదికలను లోడ్ చేయడం విఫలమైంది.';

  @override
  String get txnTotalInflowUpper => 'మొత్తం రాబడి (ఆదాయం)';

  @override
  String get txnLoadingDirectory => 'ధృవీకరించబడిన డైరెక్టరీ లోడ్ అవుతోంది...';

  @override
  String get txnPaySupplierDesc =>
      'సప్లయర్‌కు చేసిన చెల్లింపును రికార్డ్ చేయండి';

  @override
  String get txnColDate => 'తేదీ';

  @override
  String get txnDirectoryUnavailableHelper =>
      'డైరెక్టరీ శోధన అందుబాటులో లేదు. సమర్పించే ముందు ఐడిని ధృవీకరించండి.';

  @override
  String get txnReceivePayment => 'చెల్లింపు స్వీకరించండి';

  @override
  String get txnColMode => 'విధానం';

  @override
  String get txnColInvoiceLinkedId => 'లింక్ చేసిన ఇన్వాయిస్ ఐడి';

  @override
  String get txnErrSelectValidCustomer =>
      'చెల్లుబాటు అయ్యే కస్టమర్‌ను ఎంచుకోండి.';

  @override
  String get txnColReceiptId => 'రసీదు ఐడి';

  @override
  String get txnPaymentModeLabel => 'చెల్లింపు విధానం';

  @override
  String get txnColCustomer => 'కస్టమర్';

  @override
  String get txnChooseSupplierHint => 'సప్లయర్‌ను ఎంచుకోండి';

  @override
  String get txnAvailable => 'అందుబాటులో';

  @override
  String get txnRetryTransactions => 'లావాదేవీలను మళ్లీ ప్రయత్నించండి';

  @override
  String get txnColReconciliation => 'సరిపోలిక';

  @override
  String get txnCurrentBalance => 'ప్రస్తుత నిల్వ:';

  @override
  String get txnNoCustomersForAccount => 'ఈ ఖాతాకు కస్టమర్లు ఎవరూ లేరు';

  @override
  String get txnTabExpensesOutflow => 'ఖర్చులు (వ్యయం)';

  @override
  String get txnErrEnterValidSupplierId =>
      'చెల్లుబాటు అయ్యే సప్లయర్ ఐడిని నమోదు చేయండి.';

  @override
  String get txnSelectAccountBanner =>
      'చెల్లింపు నివేదికలను లోడ్ చేయడానికి మరియు లావాదేవీలను రికార్డ్ చేయడానికి ఖాతాను ఎంచుకోండి.';

  @override
  String get txnSupplierRecordsUnavailable =>
      'సప్లయర్ ఖర్చు రికార్డులు అందుబాటులో లేవు';

  @override
  String get txnErrSubmitPayment =>
      'ప్రస్తుతం చెల్లింపును సమర్పించడం సాధ్యం కాదు. దయచేసి మళ్లీ ప్రయత్నించండి.';

  @override
  String get txnNoOverdueReminders =>
      'గడువు దాటిన రిమైండర్లు ఏవీ కనుగొనబడలేదు.';

  @override
  String get txnNetCashBalanceUpper => 'నికర నగదు నిల్వ';

  @override
  String get txnColActions => 'చర్యలు';

  @override
  String get txnPaySupplier => 'సప్లయర్‌కు చెల్లించండి';

  @override
  String get txnColReference => 'రిఫరెన్స్';

  @override
  String get txnSelectAccountToRecord =>
      'చెల్లింపును రికార్డ్ చేయడానికి ఖాతాను ఎంచుకోండి.';

  @override
  String get txnSelectAccountShort => 'ఖాతాను ఎంచుకోండి';

  @override
  String get txnErrEnterValidCustomerId =>
      'చెల్లుబాటు అయ్యే కస్టమర్ ఐడిని నమోదు చేయండి.';

  @override
  String get txnColReminderStatus => 'రిమైండర్ స్థితి';

  @override
  String get txnFinalizePaymentCollection => 'చెల్లింపు సేకరణను ఖరారు చేయండి';

  @override
  String get txnEngineBannerUpper => 'చెల్లింపులు & నగదు ప్రవాహ ఇంజిన్';

  @override
  String get segFilterTargetMet => 'లక్ష్యం పూర్తయింది';

  @override
  String get segSelectAccountBody =>
      'వేరు చేసిన లక్ష్య వాలెట్లను లోడ్ చేయడానికి మరియు నిర్వహించడానికి ఎగువ బార్‌లో క్రియాశీల ఖాతాను ఎంచుకోండి.';

  @override
  String segWalletCreated(String name) {
    return 'వాలెట్ \'$name\' సృష్టించబడింది.';
  }

  @override
  String get segEmptyWalletsDesc =>
      'ప్రత్యేక ప్రయోజన-ఆధారిత బకెట్లను సెటప్ చేయండి! ఉదాహరణకు, భవిష్యత్ పరికరాలు, స్టేషనరీ లేదా పన్ను డిపాజిట్ల కోసం డబ్బును రిజర్వ్ చేయండి.';

  @override
  String get segFilterInProgress => 'ప్రగతిలో ఉంది';

  @override
  String get segTargetAmountUpper => 'లక్ష్య మొత్తం (₹)';

  @override
  String get segNoSegregatedWallets => 'వేరు చేసిన వాలెట్లు లేవు';

  @override
  String get segErrEnterPurposeItem =>
      'ప్రయోజనం లేదా వస్తువు పేరును నమోదు చేయండి.';

  @override
  String get segFailedLoadWallets =>
      'వేరు చేసిన వాలెట్లను లోడ్ చేయడం విఫలమైంది.';

  @override
  String get segDescriptionOptionalUpper => 'వివరణ (ఐచ్ఛికం)';

  @override
  String get segNoMatchingWallets => 'సరిపోలే వాలెట్లు లేవు';

  @override
  String get segWalletUpdated => 'వాలెట్ అప్‌డేట్ చేయబడింది.';

  @override
  String get segSetupPurposeWallet => 'పర్పస్ వాలెట్ సెటప్ చేయండి';

  @override
  String get segCloseWalletSearchTooltip => 'వాలెట్ శోధనను మూసివేయండి';

  @override
  String get segSavedAllocated => 'కేటాయించిన పొదుపు';

  @override
  String get segFailedDeleteWallet => 'వాలెట్‌ను తొలగించడం విఫలమైంది.';

  @override
  String get segTargetAccomplishmentUpper => 'లక్ష్య సాధన';

  @override
  String segWalletsCount(int count) {
    return '$count వాలెట్లు';
  }

  @override
  String get segErrValidTargetAmount =>
      '₹0 కంటే ఎక్కువ చెల్లుబాటు అయ్యే లక్ష్య మొత్తాన్ని నమోదు చేయండి.';

  @override
  String segFundsAddedTo(String name) {
    return '$nameకు నిధులు జోడించబడ్డాయి.';
  }

  @override
  String segClaimedFromSuccess(String name, String amount) {
    return '$name నుండి $amount క్లెయిమ్ చేయబడింది.';
  }

  @override
  String get segSetupTargetWallet => 'లక్ష్య వాలెట్‌ను సెటప్ చేయండి';

  @override
  String get segNoAllocatedFunds =>
      'క్లెయిమ్ చేయడానికి కేటాయించిన నిధులు లేవు.';

  @override
  String get segLocked => 'లాక్ చేయబడింది';

  @override
  String segClaimGoalConfirm(String name, String amount) {
    return '\"$name\" నుండి $amountని మీ సాధారణ బ్యాలెన్స్‌కు తిరిగి క్లెయిమ్ చేయాలా?';
  }

  @override
  String get segClaimGoalTitle => 'లక్ష్య నిధులను క్లెయిమ్ చేయాలా?';

  @override
  String get segAllocationLedger => 'కేటాయింపు లెడ్జర్';

  @override
  String get segFailedUpdateWallet => 'వాలెట్‌ను అప్‌డేట్ చేయడం విఫలమైంది.';

  @override
  String segTargetDateMet(String date) {
    return 'లక్ష్య తేదీ: $date · లక్ష్యం పూర్తయింది';
  }

  @override
  String get segActivateIsolatedContainer =>
      'వేరు చేసిన కంటైనర్‌ను యాక్టివేట్ చేయండి';

  @override
  String get segEditWallet => 'వాలెట్‌ను సవరించండి';

  @override
  String get segAddCash => 'నగదు జోడించండి';

  @override
  String get segTargetWalletsActive => 'క్రియాశీల లక్ష్య వాలెట్లు';

  @override
  String segWalletDeleted(String name) {
    return 'వాలెట్ \'$name\' తొలగించబడింది.';
  }

  @override
  String get segUnableLoadHistory =>
      'కేటాయింపు చరిత్రను లోడ్ చేయడం సాధ్యం కాలేదు.';

  @override
  String get segTargetCapAmountUpper => 'లక్ష్య గరిష్ట మొత్తం (INR)';

  @override
  String segTargetDateDueToday(String date) {
    return 'లక్ష్య తేదీ: $date · ఈరోజు గడువు';
  }

  @override
  String get segGoalCompletionTarget => 'లక్ష్య పూర్తి టార్గెట్';

  @override
  String get segTransferredFromStandard =>
      'సాధారణ బ్యాలెన్స్‌ల నుండి డబ్బు బదిలీ చేయబడుతుంది.';

  @override
  String get segTreasuryActiveUpper => 'ట్రెజరీ క్రియాశీలం';

  @override
  String get segExecutePush => 'బదిలీని అమలు చేయండి';

  @override
  String get segTargetDateExpiryUpper => 'లక్ష్య తేదీ (గడువు తేదీ)';

  @override
  String get segRecorded => 'నమోదు చేయబడింది';

  @override
  String get segTitle => 'సెగ్రిగేషన్ వాలెట్లు';

  @override
  String get segEditGoalWallet => 'లక్ష్య వాలెట్‌ను సవరించండి';

  @override
  String get segErrEnterWalletName => 'వాలెట్ పేరును నమోదు చేయండి.';

  @override
  String get segTotalIsolatedFunds => 'మొత్తం వేరు చేసిన నిధులు';

  @override
  String get segBadgeTargetMetUpper => '🎯 లక్ష్యం పూర్తి';

  @override
  String get segBadgeGrowingUpper => '🌱 పెరుగుతోంది';

  @override
  String get segNoAllocationsYet => 'ఇంకా కేటాయింపులు ఏవీ నమోదు కాలేదు.';

  @override
  String segSavedProgress(String saved, String target) {
    return 'పొదుపు: $saved / $target';
  }

  @override
  String get segTotalIsolated => 'మొత్తం వేరు చేసినది';

  @override
  String get segClaimGoalBtn => 'లక్ష్యాన్ని క్లెయిమ్ చేయండి!';

  @override
  String get segErrValidAmountPositive =>
      '₹0 కంటే ఎక్కువ చెల్లుబాటు అయ్యే మొత్తాన్ని నమోదు చేయండి';

  @override
  String get segDeleteWalletTitle => 'లక్ష్య వాలెట్‌ను తొలగించాలా?';

  @override
  String get segTargetingWalletUpper => 'టార్గెట్ వాలెట్';

  @override
  String get segSubtitle =>
      'నిర్దిష్ట వ్యాపార అవసరాల కోసం నిధులను వేరు చేయడానికి మరియు భద్రపరచడానికి లక్ష్య ఆధారిత వాలెట్లను సృష్టించండి.';

  @override
  String get segHintBriefRationale => 'ఈ వేర్పాటుకు సంక్షిప్త కారణం...';

  @override
  String get segPurposeItemNameUpper => 'ప్రయోజనం / వస్తువు పేరు';

  @override
  String get segTargetAccomplishment => 'లక్ష్య సాధన';

  @override
  String get segAllocationValueUpper => 'కేటాయింపు విలువ (INR)';

  @override
  String get segSearchWalletsHint => 'పర్పస్ వాలెట్లను శోధించండి';

  @override
  String get segHintPurposeItem => 'ఉదా. ఆఫీస్ ప్రింటర్, భవిష్యత్ స్టాక్';

  @override
  String get segTargetWalletsActiveUpper => 'క్రియాశీల లక్ష్య వాలెట్లు';

  @override
  String get segErrCreateWallet =>
      'వాలెట్‌ను సృష్టించడం సాధ్యం కాలేదు. దయచేసి మళ్లీ ప్రయత్నించండి.';

  @override
  String get segFilterAllContainers => 'అన్ని కంటైనర్లు';

  @override
  String segTargetDateLabel(String date) {
    return 'లక్ష్య తేదీ: $date';
  }

  @override
  String segDeleteWalletConfirm(String name) {
    return '\"$name\"ని తొలగించాలా? ఈ చర్యను రద్దు చేయడం సాధ్యం కాదు.';
  }

  @override
  String get segErrValidPositiveAmount =>
      'చెల్లుబాటు అయ్యే ధనాత్మక మొత్తాన్ని నమోదు చేయండి.';

  @override
  String get segSearchWalletsTooltip => 'వాలెట్లను శోధించండి';

  @override
  String get segEngineBannerUpper => 'పర్పస్ వాలెట్లు & రిజర్వ్‌లు';

  @override
  String get segFilterClaimed => 'క్లెయిమ్ చేయబడింది';

  @override
  String get segChooseTargetDateTooltip => 'లక్ష్య తేదీని ఎంచుకోండి';

  @override
  String get segTotalIsolatedFundsUpper => 'మొత్తం వేరు చేసిన నిధులు';

  @override
  String get segSelectedWalletUpper => 'ఎంచుకున్న వాలెట్';

  @override
  String get segNoWalletsMatchFilter =>
      'ఈ ఫిల్టర్‌కు సరిపోలే వాలెట్లు ఏవీ లేవు.';

  @override
  String get segTargetCeiling => 'లక్ష్య గరిష్ట పరిమితి';

  @override
  String get segProcessing => 'ప్రాసెస్ చేస్తోంది...';

  @override
  String get segDescriptiveNotesUpper => 'వివరణాత్మక గమనికలు';

  @override
  String segTargetDateDaysRemaining(String date, int days) {
    return 'లక్ష్య తేదీ: $date · $days రోజులు మిగిలి ఉన్నాయి';
  }

  @override
  String get segClaimGoalFailed =>
      'లక్ష్యాన్ని క్లెయిమ్ చేయడం విఫలమైంది. దయచేసి మళ్లీ ప్రయత్నించండి.';

  @override
  String get segTransactionFailed =>
      'లావాదేవీ విఫలమైంది. దయచేసి మళ్లీ ప్రయత్నించండి.';

  @override
  String get segFundSegregationTitle => 'నిధుల వేర్పాటు';

  @override
  String get segBadgeClaimedUpper => 'క్లెయిమ్ చేయబడింది';

  @override
  String get segWalletNameUpper => 'వాలెట్ పేరు';

  @override
  String get segWalletDetailsTooltip => 'వాలెట్ వివరాలు';

  @override
  String get segGoalCompletionTargetUpper => 'లక్ష్య పూర్తి టార్గెట్';

  @override
  String get segErrChooseTargetDate => 'లక్ష్య తేదీని ఎంచుకోండి.';

  @override
  String get segAllocationHistoryUpper => 'కేటాయింపు చరిత్ర';

  @override
  String get splitPermViewDesc => 'ఖర్చులు & బ్యాలెన్స్‌లను చూడగలరు';

  @override
  String splitParticipantsCountUpper(int count) {
    return 'భాగస్వాములు ($count)';
  }

  @override
  String get splitDesignatedPermissionUpper => 'కేటాయించిన యాక్సెస్ అనుమతి';

  @override
  String get splitPairSaved => 'పెయిర్ / కంబైన్ సేవ్ చేయబడింది.';

  @override
  String get splitCreateTicketTitle => 'స్ప్లిట్ టికెట్ సృష్టించండి';

  @override
  String splitSettledAmount(String amount) {
    return 'సెటిల్ అయినది: $amount';
  }

  @override
  String get splitSortRecent => 'ఇటీవలి';

  @override
  String get splitEditSplitTicket => 'స్ప్లిట్ టికెట్‌ను సవరించండి';

  @override
  String get splitUnpinTicket => 'టికెట్ అన్‌పిన్ చేయండి';

  @override
  String get splitErrUpdateTicket => 'టికెట్‌ను అప్‌డేట్ చేయడం విఫలమైంది.';

  @override
  String splitRemovedFromTicket(String name) {
    return '$nameను టికెట్ నుండి తొలగించారు.';
  }

  @override
  String splitSettlementsCountUpper(int count) {
    return 'సెటిల్‌మెంట్లు ($count)';
  }

  @override
  String get splitSupportsFormats =>
      'PNG, JPG, WEBP, లేదా PDF (20MB వరకు) మద్దతు ఇస్తుంది';

  @override
  String get splitDescriptionLabel => 'వివరణ';

  @override
  String get splitCustomSettlementTitle => 'కస్టమ్ ఖర్చు సెటిల్‌మెంట్';

  @override
  String get splitPaymentHandlerRequired =>
      'చెల్లింపు హ్యాండ్లర్ (కలిపి చెల్లింపులను నిర్వహిస్తారు) *';

  @override
  String splitJoinedTitle(String title) {
    return '\"$title\"లో చేరారు.';
  }

  @override
  String splitPendingCount(int count) {
    return 'పెండింగ్ ($count)';
  }

  @override
  String get splitWhoPaid => 'ఎవరు చెల్లించారు?';

  @override
  String get splitSettlementFlowUpper => 'సెటిల్‌మెంట్ ఫ్లో';

  @override
  String splitSelectExpensePaidByUpper(String name) {
    return '$name చెల్లించిన ఖర్చును ఎంచుకోండి';
  }

  @override
  String get splitTotalSpentUpper => 'మొత్తం ఖర్చు';

  @override
  String get splitDeleteTicket => 'టికెట్ తొలగించండి';

  @override
  String splitSearchGroupsHint(int count) {
    return '$count సమూహాలు, టికెట్లను శోధించండి...';
  }

  @override
  String get splitHintParticipantKarthik => 'భాగస్వామి పేరు (ఉదా. కార్తీక్)';

  @override
  String get splitIndividualBalancesUpper => 'వ్యక్తిగత బ్యాలెన్స్‌లు';

  @override
  String get splitErrValidBnxEmail =>
      'చెల్లుబాటు అయ్యే @bnxmail.com ఇమెయిల్ చిరునామాను నమోదు చేయండి.';

  @override
  String get splitErrPasswordMin4 => 'పాస్‌వర్డ్ కనీసం 4 అక్షరాలు ఉండాలి.';

  @override
  String get splitBackToAllTickets => 'అన్ని టికెట్లకు తిరిగి వెళ్ళండి';

  @override
  String get splitSortAmount => 'మొత్తం';

  @override
  String get splitInviteShort => '+ ఆహ్వానించు';

  @override
  String get splitFilterSortGroups => 'సమూహాలను ఫిల్టర్ & క్రమబద్ధీకరించండి';

  @override
  String get splitSettlementBadge => 'సెటిల్‌మెంట్';

  @override
  String get splitSearchTicketsHint => 'స్ప్లిట్ టికెట్లను శోధించండి...';

  @override
  String get splitSubtitle =>
      'కలిసి ఉన్న బిల్లులను విభజించండి, ఖర్చులను ట్రాక్ చేయండి మరియు బృంద సభ్యులతో బ్యాలెన్స్‌లను సులభతరం చేయండి.';

  @override
  String get splitErrSelectHandler => 'చెల్లింపు హ్యాండ్లర్‌ను ఎంచుకోండి.';

  @override
  String get splitLoggedExpensesUpper => 'నమోదు చేసిన ఖర్చులు';

  @override
  String splitRecordedSettlementOf(String amount) {
    return '$amount సెటిల్‌మెంట్ రికార్డ్ చేయబడింది.';
  }

  @override
  String get splitSharesAllocationsUpper => 'వాటా కేటాయింపులు';

  @override
  String get splitCreatorAdmin => 'సృష్టికర్త & అడ్మిన్';

  @override
  String get splitHintFamilyCouple => 'ఉదా. కుటుంబం, జంట, రూమ్‌మేట్స్';

  @override
  String get splitPairCombineNameOptional => 'పెయిర్ / కంబైన్ పేరు (ఐచ్ఛికం)';

  @override
  String splitTypeLabel(String type) {
    return '$type విభజన';
  }

  @override
  String splitMembersCount(int count) {
    return '$count సభ్యులు';
  }

  @override
  String get splitSortName => 'పేరు';

  @override
  String get splitErrPasswordsMismatch => 'పాస్‌వర్డ్‌లు సరిపోలడం లేదు.';

  @override
  String splitTicketCreated(String title) {
    return 'స్ప్లిట్ టికెట్ \'$title\' సృష్టించబడింది.';
  }

  @override
  String splitPinnedCount(int count) {
    return 'పిన్ చేయబడింది ($count)';
  }

  @override
  String splitChargedPaidLine(String charged, String paid) {
    return 'ఛార్జ్ $charged, చెల్లించినది $paid';
  }

  @override
  String get splitSavePairCombine => 'పెయిర్ / కంబైన్ సేవ్ చేయండి';

  @override
  String get splitTicketTitleHint => 'టికెట్ శీర్షిక';

  @override
  String get splitNoActiveTicketsDesc =>
      'సహోద్యోగులతో కలిసి ఖర్చులను ట్రాక్ చేయడానికి కొత్త స్ప్లిట్ టికెట్‌ను సృష్టించండి.';

  @override
  String get splitFillShareAmount => 'వాటా మొత్తాన్ని పూరించండి';

  @override
  String get splitErrSelect2Members =>
      'కలపడానికి 2 లేదా అంతకంటే ఎక్కువ సభ్యులను ఎంచుకోండి.';

  @override
  String get splitSettlementRemoved => 'సెటిల్‌మెంట్ తొలగించబడింది.';

  @override
  String get splitMakeAdmin => 'అడ్మిన్‌గా చేయండి';

  @override
  String get splitInviteMemberTitle => 'స్ప్లిట్‌కు సభ్యుడిని ఆహ్వానించండి';

  @override
  String get splitHintRahulSharma => 'ఉదా. రాహుల్ శర్మ';

  @override
  String get splitCopyStatementSummary =>
      'స్టేట్‌మెంట్ సారాంశాన్ని కాపీ చేయండి';

  @override
  String get splitExpenseAdded => 'ఖర్చు జోడించబడింది.';

  @override
  String get splitExpenseRemoved => 'ఖర్చు తొలగించబడింది.';

  @override
  String get splitNoExpensesRecordedYet => 'ఇంకా ఖర్చులు ఏవీ రికార్డ్ కాలేదు';

  @override
  String splitCurrencyGroupUpper(String currency) {
    return '$currency సమూహం';
  }

  @override
  String get splitHintMin4Chars => 'కనీసం 4 అక్షరాలు నమోదు చేయండి';

  @override
  String get splitPinToTop => 'పైకి పిన్ చేయండి';

  @override
  String get splitAllAllocationsMatch =>
      'అన్ని కేటాయింపులు మొత్తానికి సరిగ్గా సరిపోయాయి!';

  @override
  String get splitTicketTitleUpper => 'టికెట్ శీర్షిక';

  @override
  String get splitSelectAccountBody =>
      'స్ప్లిట్ ఖర్చులను లోడ్ చేయడానికి మరియు నిర్వహించడానికి ఎగువ బార్‌లో క్రియాశీల ఖాతాను ఎంచుకోండి.';

  @override
  String get splitNoExpensesDesc =>
      'ఈ స్ప్లిట్ టికెట్‌లో డిన్నర్, ప్రయాణ ఖర్చులు లేదా టీమ్ బిల్లులను రికార్డ్ చేయడానికి \"+ ఖర్చు జోడించు\" క్లిక్ చేయండి.';

  @override
  String get splitSettle => 'సెటిల్';

  @override
  String get splitErrEnterTicketTitle =>
      'దయచేసి టికెట్ శీర్షికను నమోదు చేయండి.';

  @override
  String get splitNormalDownload => 'సాధారణ డౌన్‌లోడ్';

  @override
  String get splitMemberNameOptionalUpper => 'సభ్యుని పేరు (ఐచ్ఛికం)';

  @override
  String get splitPermEditDesc => 'ఖర్చులను రికార్డ్ చేసి జోడించగలరు';

  @override
  String get splitPreparing => 'సిద్ధమవుతోంది...';

  @override
  String get splitShareWhatsApp => 'WhatsApp ద్వారా షేర్ చేయండి';

  @override
  String get splitErrFailedAddExpense => 'ఖర్చును జోడించడం విఫలమైంది.';

  @override
  String get splitHintGoaTrip => 'ఉదా. గోవా ట్రిప్, ఆఫీస్ లంచ్ స్ప్లిట్';

  @override
  String get splitFailedLoadTickets =>
      'స్ప్లిట్ టికెట్లను లోడ్ చేయడం విఫలమైంది.';

  @override
  String get splitPairCombineMembersTitle => 'సభ్యులను పెయిర్ / కంబైన్ చేయండి';

  @override
  String splitCappedAtDebt(String debt) {
    return 'రుణగ్రస్తుని నికర బకాయి అప్పు ($debt) వద్ద పరిమితం చేయబడింది';
  }

  @override
  String get splitMemberPermsUpdated => 'సభ్యుల అనుమతులు అప్‌డేట్ చేయబడ్డాయి.';

  @override
  String get splitFilterSortTooltip => 'ఫిల్టర్ & క్రమబద్ధీకరించు';

  @override
  String get splitEditExpenseTitle => 'ఖర్చును సవరించండి';

  @override
  String get splitHintDinnerUber => 'ఉదా. డిన్నర్, ఉబర్, ఫ్లైట్ టికెట్';

  @override
  String get splitNoSettlementsYet => 'ఇంకా సెటిల్‌మెంట్లు ఏవీ రికార్డ్ కాలేదు';

  @override
  String get splitAcceptAndJoin => 'ఆమోదించి చేరండి';

  @override
  String get splitExpenseUpdated => 'ఖర్చు అప్‌డేట్ చేయబడింది.';

  @override
  String splitActiveParenCount(int count) {
    return 'క్రియాశీలం ($count)';
  }

  @override
  String get splitNoActiveTickets => 'క్రియాశీల స్ప్లిట్ టికెట్లు లేవు';

  @override
  String get splitErrEnterValidAmount =>
      'చెల్లుబాటు అయ్యే మొత్తాన్ని నమోదు చేయండి.';

  @override
  String get splitNewTicket => 'కొత్త స్ప్లిట్ టికెట్';

  @override
  String get splitShareAllocationsUpper => 'వాటా కేటాయింపులు';

  @override
  String get splitJoined => 'చేరారు';

  @override
  String get splitPasswordProtectedSub =>
      'మీ బ్రౌజర్‌లో స్థానికంగా ఎన్‌క్రిప్ట్ చేయండి. తెరవడానికి ఈ పాస్‌వర్డ్ అవసరం.';

  @override
  String get splitSortedByPrefix => 'క్రమబద్ధీకరణ: ';

  @override
  String get splitTitle => 'స్ప్లిట్‌వైజ్ & కలెక్ట్';

  @override
  String splitInvitationResentTo(String email) {
    return '$emailకు ఆహ్వానం మళ్లీ పంపబడింది.';
  }

  @override
  String get splitPairCombineDesc =>
      'ఒక వ్యక్తి 2+ సభ్యుల చెల్లింపులను నిర్వహిస్తారు; తుది విభజన వారి మధ్య సమానంగా విభజించబడుతుంది.';

  @override
  String get splitTicketDeleted => 'టికెట్ తొలగించబడింది.';

  @override
  String get splitTicketUpdated => 'టికెట్ అప్‌డేట్ చేయబడింది.';

  @override
  String splitPaidBy(String name) {
    return '$name చెల్లించారు';
  }

  @override
  String get splitFilterExpensesHint => 'ఖర్చులను ఫిల్టర్ చేయండి...';

  @override
  String get splitViewOnly => 'చూడటానికి మాత్రమే';

  @override
  String get splitSendInvitation => 'ఆహ్వానం పంపండి';

  @override
  String splitErrExceedsDebt(String debt) {
    return 'మొత్తం బకాయి ఉన్న అప్పు ($debt) కంటే ఎక్కువ ఉండకూడదు.';
  }

  @override
  String get splitMemberShareUpper => 'సభ్యుని వాటా';

  @override
  String get splitErrUpdateExpense => 'ఖర్చును అప్‌డేట్ చేయడం సాధ్యం కాలేదు.';

  @override
  String splitAcceptedInviteFor(String name) {
    return '$name కోసం ఆహ్వానం ఆమోదించబడింది.';
  }

  @override
  String get splitErrRecordSettlement =>
      'సెటిల్‌మెంట్‌ను రికార్డ్ చేయడం సాధ్యం కాలేదు. దయచేసి మళ్లీ ప్రయత్నించండి.';

  @override
  String splitDeclinedCount(int count) {
    return 'తిరస్కరించబడింది ($count)';
  }

  @override
  String get splitRecordExpenseTitle => 'ఖర్చు రికార్డ్ చేయండి';

  @override
  String get splitEquallyBtn => 'సమానంగా విభజించు';

  @override
  String get splitAcceptOnBehalf => 'తరపున ఆమోదించండి';

  @override
  String get splitAddExpenseBtn => 'ఖర్చు జోడించు';

  @override
  String get splitNormalDownloadSub => 'అసలు డాక్యుమెంట్‌ను డౌన్‌లోడ్ చేయండి.';

  @override
  String get splitStrictlyBnxmail => 'ఖచ్చితంగా @bnxmail.com';

  @override
  String get splitHintParticipantJohn => 'భాగస్వామి పేరు (ఉదా. జాన్ డో)';

  @override
  String get splitErrSelectWhoPaid => 'ఎవరు చెల్లించారో ఎంచుకోండి.';

  @override
  String splitDeclinedTitle(String title) {
    return '\"$title\" తిరస్కరించబడింది.';
  }

  @override
  String get splitRecordSettlement => 'సెటిల్‌మెంట్ రికార్డ్ చేయండి';

  @override
  String get splitMemberEmailUpper =>
      'సభ్యుని ఇమెయిల్ చిరునామా (@BNXMAIL.COM తప్పనిసరి)';

  @override
  String get splitErrValidAmountGtZero =>
      '₹0 కంటే ఎక్కువ చెల్లుబాటు అయ్యే మొత్తాన్ని నమోదు చేయండి.';

  @override
  String get splitCustomizeSharesBtn => 'వాటాలను అనుకూలీకరించు';

  @override
  String get splitSimplifiedDebtsUpper => 'సరళీకృత బాకీలు';

  @override
  String get splitSetPasswordUpper => 'పాస్‌వర్డ్ సెట్ చేయండి *';

  @override
  String get splitOnlyBnxAllowed =>
      '@bnxmail.com ఇమెయిల్ చిరునామాలు మాత్రమే అనుమతించబడతాయి.';

  @override
  String splitSettledCount(int count) {
    return 'సెటిల్ అయింది ($count)';
  }

  @override
  String get splitAmountInrLabel => 'మొత్తం (₹)';

  @override
  String get splitGroupCurrencyUpper => 'సమూహ కరెన్सी';

  @override
  String get splitErrDownloadPdf => 'PDF డౌన్‌లోడ్ చేయడం విఫలమైంది.';

  @override
  String get splitConfirmPasswordUpper => 'పాస్‌వర్డ్‌ని నిర్ధారించండి *';

  @override
  String get splitInviteMemberBtn => '+ సభ్యుడిని ఆహ్వానించు';

  @override
  String get splitPairCombine => 'పెయిర్ / కంబైన్';

  @override
  String get splitResendInvite => 'ఆహ్వానం మళ్లీ పంపు';

  @override
  String splitTotalWithDate(String amount, Object date) {
    return 'మొత్తం: $amount • $date';
  }

  @override
  String get splitErrEnterBothNameEmail =>
      'భాగస్వామి పేరు మరియు @bnxmail.com ఇమెయిల్ రెండూ నమోదు చేయండి.';

  @override
  String get splitAllSettledForExpense =>
      'ఈ ఖర్చుకు అన్ని బ్యాలెన్స్‌లు సెటిల్ అయ్యాయి';

  @override
  String get splitErrSettlementPositive =>
      '₹0 కంటే ఎక్కువ చెల్లుబాటు అయ్యే సెటిల్‌మెంట్ మొత్తాన్ని నమోదు చేయండి.';

  @override
  String get splitSelectMembersFirst => 'ముందుగా సభ్యులను ఎంచుకోండి';

  @override
  String get splitErrEnterDesc => 'వివరణను నమోదు చేయండి.';

  @override
  String splitMembersBalancesCount(int count) {
    return 'సభ్యులు & బ్యాలెన్స్‌లు ($count)';
  }

  @override
  String splitRequestRole(String role) {
    return 'స్ప్లిట్ అభ్యర్థన: $role';
  }

  @override
  String get splitSecureDownload => 'సురక్షిత డౌన్‌లోడ్';

  @override
  String get splitShareStatement => 'స్టేట్‌మెంట్ షేర్ చేయండి';

  @override
  String get splitCustomSettlementSub =>
      'నిర్దిష్ట కొనుగోలుకు సంబంధించిన బాకీని సెటిల్ చేయండి';

  @override
  String get splitOptionalDetails => 'ఐచ్ఛిక వివరాలు';

  @override
  String get splitMemberSingular => 'సభ్యుడు';

  @override
  String get splitSelect2MoreMembers =>
      'కలపడానికి 2 లేదా అంతకంటే ఎక్కువ సభ్యులను ఎంచుకోండి *';

  @override
  String splitAllBalancesSimplified(int count) {
    return '$count ఖర్చుల కోసం అన్ని బ్యాలెన్స్‌లు సరళీకరించబడ్డాయి';
  }

  @override
  String get splitPermAdminDesc => 'పూర్తి అడ్మిన్ యాక్సెస్ & నియంత్రణలు';

  @override
  String get splitSplittingProtocol => 'విభజన విధానం';

  @override
  String splitRemainingToAllocate(String amount) {
    return 'కేటాయించాల్సిన మిగిలినది: ₹$amount';
  }

  @override
  String get splitShareEmail => 'ఇమెయిల్ ద్వారా షేర్ చేయండి';

  @override
  String get splitOwnerAdmin => 'యజమాని & అడ్మిన్';

  @override
  String get splitAddParticipantFirst =>
      'ఖర్చును రికార్డ్ చేసే ముందు ఈ టికెట్‌కు భాగస్వామిని జోడించండి.';

  @override
  String get splitErrEnterExpenseDesc => 'ఖర్చు వివరణను నమోదు చేయండి.';

  @override
  String get splitPasswordProtectedDownload => 'పాస్‌వర్డ్ రక్షిత డౌన్‌లోడ్';

  @override
  String get splitStatus => 'స్థితి';

  @override
  String get splitTotalGroupOutlayUpper => 'మొత్తం సమూహ వ్యయం';

  @override
  String get splitErrCreateTicket =>
      'స్ప్లిట్ టికెట్ సృష్టించడం విఫలమైంది. దయచేసి మళ్లీ ప్రయత్నించండి.';

  @override
  String get splitLogExpense => 'ఖర్చును నమోదు చేయండి';

  @override
  String get splitSettlementRecorded => 'సెటిల్‌మెంట్ రికార్డ్ చేయబడింది.';

  @override
  String get splitStatementCopied =>
      'స్టేట్‌మెంట్ సారాంశం క్లిప్‌బోర్డ్‌కు కాపీ చేయబడింది!';

  @override
  String get splitMoreSharingOptions => 'మరిన్ని షేరింగ్ ఎంపికలు';

  @override
  String get splitParticipantAlreadyAdded =>
      'భాగస్వామి ఇప్పటికే జోడించబడ్డారు.';

  @override
  String splitGroupsCount(int count) {
    return '$count సమూహాలు';
  }

  @override
  String get splitReset => 'రీసెట్';

  @override
  String get splitAesNote =>
      'AES-256తో స్థానికంగా ఎన్‌క్రిప్ట్ చేయబడింది. పాస్‌వర్డ్‌లు ఏ సర్వర్‌కు సేవ్ చేయబడవు లేదా పంపబడవు.';

  @override
  String get splitCustomPay => 'కస్టమ్ చెల్లింపు';

  @override
  String get splitAdminCreatorUpper => 'అడ్మిన్ / సృష్టికర్త';

  @override
  String get splitOutstandingDebtUpper => 'బకాయి ఉన్న అప్పు';

  @override
  String get splitDownloadDocument => 'డాక్యుమెంట్ డౌన్‌లోడ్ చేయండి';

  @override
  String get splitEqualSplit => 'సమాన విభజన';

  @override
  String get splitCreateTicketBtn => 'టికెట్ సృష్టించండి';

  @override
  String get splitUploadReceiptPrompt =>
      'ఇన్వాయిస్ / రసీదు కాపీని అప్‌లోడ్ చేయడానికి క్లిక్ చేయండి';

  @override
  String get splitSettlementAmountUpper => 'సెటిల్‌మెంట్ మొత్తం (₹)';

  @override
  String get splitNoExpensesFound => 'ఖర్చులు ఏవీ లేవు';

  @override
  String get splitAttachExpensesUpper => 'మీ ఖర్చులను జత చేయండి';

  @override
  String get splitNoDescProvided => 'వివరణ అందించబడలేదు.';

  @override
  String get splitErrTicketTitleRequired => 'టికెట్ శీర్షిక అవసరం.';

  @override
  String get splitMemberPlural => 'సభ్యులు';

  @override
  String get splitYou => 'మీరు';

  @override
  String splitOwes(String from, String to) {
    return '$from → $toకి బాకీ';
  }

  @override
  String get splitEditTicket => 'టికెట్ సవరించండి';

  @override
  String get splitSortBy => 'దీని ద్వారా క్రమబద్ధీకరించు';

  @override
  String get splitHintReenterPass => 'పాస్‌వర్డ్ మళ్లీ నమోదు చేయండి';

  @override
  String splitAllCount(int count) {
    return 'అన్నీ ($count)';
  }

  @override
  String splitSessionsCount(int count) {
    return '$count సెషన్లు';
  }

  @override
  String get splitExpenseDescription => 'ఖర్చు వివరణ';

  @override
  String get splitDescriptionUpper => 'వివరణ';

  @override
  String get splitEditAccess => 'సవరణ యాక్సెస్';

  @override
  String get reportTitle => 'ఆర్థిక నివేదికలు';

  @override
  String get reportSubtitle =>
      'మీ వ్యక్తిగత ఆర్థికాలు, ఖర్చులు, పొదుపులు, పెట్టుబడులు మరియు ఆర్థిక బాధ్యతలపై సమగ్ర సమాచారం.';

  @override
  String get reportTotalExpenses => 'మొత్తం ఖర్చులు';

  @override
  String get reportNetSavings => 'నికర పొదుపు';

  @override
  String get reportNetSavingsUpper => 'నికర పొదుపు';

  @override
  String get reportAllReports => 'అన్ని నివేదికలు';

  @override
  String get reportCatIncomeExpenses => 'ఆదాయం & ఖర్చులు';

  @override
  String get reportCatFinancialPlanning => 'ఆర్థిక ప్రణాళిక';

  @override
  String get reportCatInvestments => 'పెట్టుబడులు';

  @override
  String get reportCatTaxDeductions => 'పన్ను & మినహాయింపులు';

  @override
  String get reportCatPaymentsTransactions => 'చెల్లింపులు & లావాదేవీలు';

  @override
  String get reportCatPurchasesLoyalty => 'కొనుగోళ్లు & లాయల్టీ';

  @override
  String get reportCatRenewalsBills => 'పునరుద్ధరణలు & బిల్లులు';

  @override
  String get reportViewReportArrow => 'నివేదిక చూడండి →';

  @override
  String get reportIncomeStatementTitle => 'ఆదాయ నివేదిక';

  @override
  String get reportIncomeStatementDesc =>
      'మూలం, వర్గం, తేదీ, చెల్లింపు విధానం మరియు మొత్తంతో కూడిన వివరణాత్మక ఆదాయ రికార్డులు.';

  @override
  String get reportExpenseStatementTitle => 'ఖర్చు నివేదిక';

  @override
  String get reportExpenseStatementDesc =>
      'మూలం, వర్గం, తేదీ, చెల్లింపు విధానం మరియు మొత్తంతో కూడిన వివరణాత్మక ఖర్చు రికార్డులు.';

  @override
  String get reportIncomeVsExpenseTitle => 'ఆదాయం vs ఖర్చు';

  @override
  String get reportIncomeVsExpenseDesc =>
      'మొత్తం ఆదాయం, మొత్తం ఖర్చులు మరియు మిగిలిన పొదుపులను పోల్చండి.';

  @override
  String get reportCategoryExpensesTitle => 'వర్గం వారీగా ఖర్చులు';

  @override
  String get reportCategoryExpensesDesc =>
      'వర్గం ప్రకారం సమూహపరిచిన ఖర్చులను విశ్లేషించండి.';

  @override
  String get reportIncomeSourceTitle => 'ఆదాయ మూల విశ్లేషణ';

  @override
  String get reportIncomeSourceDesc =>
      'వివిధ ఆదాయ వనరుల నుండి వచ్చే ఆదాయాన్ని విశ్లేషించండి.';

  @override
  String get reportAccountBalanceTitle => 'ఖాతా నిల్వ నివేదిక';

  @override
  String get reportAccountBalanceDesc =>
      'ఖాతా వారీగా నిల్వలు మరియు మొత్తం అందుబాటులో ఉన్న నిల్వను చూపుతుంది.';

  @override
  String get reportBudgetVsActualTitle => 'బడ్జెట్ vs వాస్తవ ఖర్చు';

  @override
  String get reportBudgetVsActualDesc =>
      'కేటాయించిన బడ్జెట్‌ను వాస్తవ ఖర్చులు మరియు మిగిలిన బడ్జెట్‌తో పోల్చండి.';

  @override
  String get reportSavingsReportTitle => 'పొదుపు నివేదిక';

  @override
  String get reportSavingsReportDesc =>
      'ఆదాయం, ఖర్చులు, నికర పొదుపు మరియు పొదుపు ధోరణులను విశ్లేషించండి.';

  @override
  String get reportGoalsReportTitle => 'ఆర్థిక లక్ష్యాల నివేదిక';

  @override
  String get reportGoalsReportDesc =>
      'లక్ష్య మొత్తం, పొదుపు చేసిన మొత్తం, మిగిలిన మొత్తం మరియు పూర్తి పురోగతిని చూపుతుంది.';

  @override
  String get reportNetWorthReportTitle => 'నికర విలువ నివేదిక';

  @override
  String get reportNetWorthReportDesc =>
      'ఆస్తులు, బాధ్యతలు మరియు లెక్కించిన నికర విలువను చూపుతుంది.';

  @override
  String get reportInvestmentPortfolioDesc =>
      'పెట్టుబడి హోల్డింగ్స్, పెట్టుబడి పెట్టిన మొత్తాలు మరియు ప్రస్తుత విలువలను చూపుతుంది.';

  @override
  String get reportInvestmentPerfTitle => 'పెట్టుబడి పనితీరు';

  @override
  String get reportInvestmentPerfDesc =>
      'పెట్టుబడి లాభం, నష్టం, రాబడి మరియు చారిత్రక పనితీరును చూపుతుంది.';

  @override
  String get reportTaxDeductionsTitle => 'పన్ను & మినహాయింపుల నివేదిక';

  @override
  String get reportTaxDeductionsDesc =>
      'స్థూల వార్షిక ఆదాయం, పన్ను విధానం, అర్హమైన మినహాయింపులు, పన్ను పరిధిలోకి వచ్చే ఆదాయం మరియు అంచనా వేసిన పన్నును చూపుతుంది.';

  @override
  String get reportTdsTaxTitle => 'TDS & పన్ను చెల్లింపు నివేదిక';

  @override
  String get reportTdsTaxDesc =>
      'TDS, అడ్వాన్స్ పన్ను, స్వీయ మదింపు పన్ను, చెల్లించిన మొత్తం పన్ను, బకాయి మొత్తం మరియు రీఫండ్ వివరాలను చూపుతుంది.';

  @override
  String get reportTransactionStatementTitle => 'లావాదేవీ నివేదిక';

  @override
  String get reportTransactionStatementDesc =>
      'వివరణాత్మక లావాదేవీ రికార్డులు మరియు చెల్లింపు సమాచారాన్ని చూపుతుంది.';

  @override
  String get reportReceivablesTitle => 'రావలసిన మొత్తాల నివేదిక';

  @override
  String get reportReceivablesDesc =>
      'రావలసిన మొత్తాలు, అందిన మొత్తాలు మరియు బకాయి నిల్వలను చూపుతుంది.';

  @override
  String get reportPayablesTitle => 'చెల్లించాల్సిన మొత్తాల నివేదిక';

  @override
  String get reportPayablesDesc =>
      'చెల్లించాల్సిన మొత్తాలు, చెల్లించిన మొత్తాలు మరియు బకాయి నిల్వలను చూపుతుంది.';

  @override
  String get reportPersonalLendingTitle => 'వ్యక్తిగత రుణ నివేదిక';

  @override
  String get reportPersonalLendingDesc =>
      'వ్యక్తిగత అప్పు ఇవ్వడం, తీసుకోవడం, తిరిగి చెల్లింపులు మరియు బకాయి నిల్వలను చూపుతుంది.';

  @override
  String get reportSplitCollectTitle => 'స్ప్లిట్ & కలెక్ట్ నివేదిక';

  @override
  String get reportSplitCollectDesc =>
      'భాగస్వామ్య ఖర్చులు, పాల్గొనేవారి వాటాలు, వసూలైన మొత్తాలు మరియు పెండింగ్ సెటిల్మెంట్లను చూపుతుంది.';

  @override
  String get reportPurchaseHistoryTitle => 'కొనుగోలు చరిత్ర';

  @override
  String get reportPurchaseHistoryDesc =>
      'కొనుగోలు రికార్డులు, స్టోర్ వివరాలు, ఇన్వాయిస్ సమాచారం మరియు కొనుగోలు మొత్తాలను చూపుతుంది.';

  @override
  String get reportLoyaltyPointsTitle => 'లాయల్టీ పాయింట్ల నివేదిక';

  @override
  String get reportLoyaltyPointsDesc =>
      'సంపాదించిన, రీడీమ్ చేసిన మరియు అందుబాటులో ఉన్న లాయల్టీ పాయింట్లను చూపుతుంది.';

  @override
  String get reportRenewalStatusTitle => 'పునరుద్ధరణ స్థితి నివేదిక';

  @override
  String get reportRenewalStatusDesc =>
      'యాక్టివ్, త్వరలో గడువు ముగిసే మరియు గడువు ముగిసిన పునరుద్ధరణ రికార్డులను చూపుతుంది.';

  @override
  String get reportUpcomingRenewalTitle => 'రాబోయే పునరుద్ధరణ ఖర్చులు';

  @override
  String get reportUpcomingRenewalDesc =>
      'రాబోయే పునరుద్ధరణలు, తేదీలు మరియు అంచనా ఖర్చులను చూపుతుంది.';

  @override
  String get reportBillsScheduledTitle =>
      'బిల్లులు & షెడ్యూల్ చేసిన చెల్లింపులు';

  @override
  String get reportBillsScheduledDesc =>
      'రాబోయే బిల్లులు, షెడ్యూల్ చేసిన చెల్లింపులు, పూర్తయిన చెల్లింపులు మరియు గడువు దాటిన మొత్తాలను చూపుతుంది.';

  @override
  String get reportFinanceAnalytics => 'ఆర్థిక విశ్లేషణ';

  @override
  String get reportIncomeVsExpenseComp => 'ఆదాయం vs ఖర్చు పోలిక';

  @override
  String get reportIncomeAndExpensesOpt => 'ఆదాయం మరియు ఖర్చులు';

  @override
  String get reportIncomeOnlyOpt => 'ఆదాయం మాత్రమే';

  @override
  String get reportExpensesOnlyOpt => 'ఖర్చులు మాత్రమే';

  @override
  String get reportInteractiveAnalytics => 'ఇంటరాక్టివ్ విశ్లేషణ';

  @override
  String get reportCategoryBreakdown => 'వర్గం వారీ విభజన';

  @override
  String get reportMonthlySavingsGrowth => 'నెలవారీ పొదుపు వృద్ధి';

  @override
  String get reportNoExpenseCats =>
      'ఇంకా ఎటువంటి ఖర్చు వర్గాలు నమోదు చేయబడలేదు.';

  @override
  String get reportNoCatEntriesYear =>
      'ఎంచుకున్న సంవత్సరానికి వర్గం నమోదులు లేవు.';

  @override
  String get reportNoMonthlyRecordsYear =>
      'ఎంచుకున్న సంవత్సరానికి నెలవారీ ఆదాయం లేదా ఖర్చు రికార్డులు కనుగొనబడలేదు.';

  @override
  String get reportReportsEngine => 'నివేదికల ఇంజిన్';

  @override
  String get reportMonthlyReport => 'నెలవారీ నివేదిక';

  @override
  String get reportQuarterlyReport => 'త్రైమాసిక నివేదిక';

  @override
  String get reportAnnualReport => 'వార్షిక నివేదిక';

  @override
  String get reportMonthlyStmtSummary => 'నెలవారీ నివేదిక సారాంశం';

  @override
  String get reportQuarterlyStmtSummary => 'త్రైమాసిక నివేదిక సారాంశం';

  @override
  String get reportAnnualStmtSummary => 'వార్షిక నివేదిక సారాంశం';

  @override
  String get reportGeneratedDynamic => 'CLIKS Books ద్వారా రూపొందించబడింది';

  @override
  String get reportIncomeSummaryUpper => 'ఆదాయ సారాంశం';

  @override
  String get reportExpenseSummaryUpper => 'ఖర్చు సారాంశం';

  @override
  String get reportSavingsSummaryUpper => 'పొదుపు సారాంశం';

  @override
  String get reportBudgetSummaryUpper => 'బడ్జెట్ సారాంశం';

  @override
  String get reportNoTxnHistory =>
      'ఎంచుకున్న కాలానికి లావాదేవీల చరిత్ర కనుగొనబడలేదు.';

  @override
  String get reportExportCsv => 'CSV ఎగుమతి';

  @override
  String get reportExportExcel => 'Excel ఎగుమతి';

  @override
  String get reportExportPdf => 'PDF ఎగుమతి';

  @override
  String get reportExportPdfPrint => 'PDF ఎగుమతి / ప్రింట్';

  @override
  String get reportPrint => 'ప్రింట్';

  @override
  String get reportLocalPreviewNote =>
      'CLIKS Books రికార్డుల నుండి స్థానికంగా రూపొందించబడింది (ప్రివ్యూ మాత్రమే).';

  @override
  String get reportCopySummary => 'సారాంశం కాపీ చేయండి';

  @override
  String reportSummaryCopied(String mode) {
    return '$mode సారాంశం క్లిప్‌బోర్డ్‌కు కాపీ చేయబడింది.';
  }

  @override
  String reportExportedFeedback(String format, String title) {
    return '$title ఎగుమతి చేయబడింది ($format).';
  }

  @override
  String reportStmtCsvExported(String period) {
    return '$period CSV ఎగుమతి చేయబడింది.';
  }

  @override
  String reportStmtExcelExported(String period) {
    return '$period Excel ఎగుమతి చేయబడింది.';
  }

  @override
  String reportMonthlyStatementTitle(String period) {
    return 'నెలవారీ నివేదిక ($period)';
  }

  @override
  String reportMonthlyStatementDesc(String period) {
    return '$period కోసం నెలవారీ ఆర్థిక నివేదిక.';
  }

  @override
  String get reportCsvBooksStatement => 'CLIKS Books నివేదిక';

  @override
  String get reportCsvIncomeSummary => 'ఆదాయ సారాంశం';

  @override
  String get reportCsvExpenseSummary => 'ఖర్చు సారాంశం';

  @override
  String get reportCsvSavingsSummary => 'పొదుపు సారాంశం';

  @override
  String get reportCsvBudgetSummary => 'బడ్జెట్ సారాంశం';

  @override
  String get reportCsvColTitle => 'శీర్షిక';

  @override
  String get reportCsvColPaymentMode => 'చెల్లింపు విధానం';

  @override
  String get reportCsvColAmountInr => 'మొత్తం (INR)';

  @override
  String get reportCardStock => 'స్టాక్';

  @override
  String get reportCardTotalItems => 'మొత్తం వస్తువులు';

  @override
  String get reportCardTotalValue => 'మొత్తం విలువ';

  @override
  String get reportCardLowStock => 'తక్కువ స్టాక్';

  @override
  String reportCardLowStockItems(int count) {
    return '$count వస్తువులు';
  }

  @override
  String get reportCardPeople => 'వ్యక్తులు';

  @override
  String get reportCardTotalContacts => 'మొత్తం పరిచయాలు';

  @override
  String get reportCardToReceive => 'రావలసినది';

  @override
  String get reportCardToPay => 'చెల్లించాల్సినది';

  @override
  String get reportCardFinance => 'ఆర్థికం';

  @override
  String get reportCardTracking => 'ట్రాకింగ్';

  @override
  String get reportCardActive => 'యాక్టివ్';

  @override
  String get reportCardUpdates => 'అప్‌డేట్‌లు';

  @override
  String get reportCardRealtime => 'రియల్-టైమ్';

  @override
  String get reportCardFinancialContacts => 'ఆర్థిక పరిచయాలు';

  @override
  String get reportCardBankers => 'బ్యాంకర్లు';

  @override
  String get reportCardAdvisors => 'సలహాదారులు';

  @override
  String get reportCardAuditors => 'ఆడిటర్లు';

  @override
  String get reportViewDetails => 'వివరాలు చూడండి';

  @override
  String get reportPdfFinancialOverview => 'ఆర్థిక అవలోకనం';

  @override
  String get reportPdfMetric => 'కొలమానం';

  @override
  String get reportPdfValue => 'విలువ';

  @override
  String get reportPdfIncomeEntries => 'ఆదాయ నమోదులు';

  @override
  String get reportPdfExpenseEntries => 'ఖర్చు నమోదులు';

  @override
  String get reportPdfRecentIncome => 'ఇటీవలి ఆదాయ రికార్డులు';

  @override
  String get reportPdfRecentExpense => 'ఇటీవలి ఖర్చు రికార్డులు';

  @override
  String get reportPdfSource => 'మూలం';

  @override
  String get reportPdfCategory => 'వర్గం';

  @override
  String get reportPdfMode => 'విధానం';

  @override
  String get reportPdfDescription => 'వివరణ';

  @override
  String get reportAllCategories => 'అన్ని వర్గాలు';

  @override
  String get reportAllSources => 'అన్ని వనరులు';

  @override
  String get reportAllStatuses => 'అన్ని స్థితులు';

  @override
  String get reportAllRecords => 'అన్ని రికార్డులు';

  @override
  String get reportStatusUpcoming => 'రాబోయే';

  @override
  String get reportStatusCompleted => 'పూర్తయింది';

  @override
  String get reportStatusOverdue => 'గడువు దాటినవి';

  @override
  String get reportStatusExpiringSoon => 'త్వరలో గడువు ముగుస్తుంది';

  @override
  String get reportStatusExpired => 'గడువు ముగిసింది';

  @override
  String get reportAllDates => 'అన్ని తేదీలు';

  @override
  String get reportStart => 'ప్రారంభం';

  @override
  String get reportEnd => 'ముగింపు';

  @override
  String get reportAllFinancialYears => 'అన్ని ఆర్థిక సంవత్సరాలు';

  @override
  String get reportAllRegimes => 'అన్ని విధానాలు';

  @override
  String get reportNewRegime => 'కొత్త విధానం';

  @override
  String get reportOldRegime => 'పాత విధానం';

  @override
  String get reportDatePlaceholder => 'తేదీ-నెల-సంవత్సరం';

  @override
  String get reportPeriod => 'కాలం';

  @override
  String get reportTo => 'నుండి';

  @override
  String get reportVisualizationView => 'విజువలైజేషన్ వీక్షణ';

  @override
  String get reportTabularView => 'పట్టిక వీక్షణ';

  @override
  String get reportIntegratedGraphView => 'సమీకృత గ్రాఫ్ వీక్షణ';

  @override
  String get reportDualSplitView => 'ద్వంద్వ విభజన వీక్షణ';

  @override
  String get reportTotalRecordsColon => 'మొత్తం రికార్డులు:';

  @override
  String get reportTotalIncomeColon => 'మొత్తం ఆదాయం:';

  @override
  String get reportTotalExpensesColon => 'మొత్తం ఖర్చులు:';

  @override
  String get reportCategoriesColon => 'వర్గాలు:';

  @override
  String get reportSourcesColon => 'వనరులు:';

  @override
  String get reportTotalAccountsColon => 'మొత్తం ఖాతాలు:';

  @override
  String get reportTotalAvailBalColon => 'మొత్తం అందుబాటులో ఉన్న నిల్వ:';

  @override
  String get reportTotalProfitLossColon => 'మొత్తం లాభం / నష్టం:';

  @override
  String get reportOverallReturnColon => 'మొత్తం రాబడి:';

  @override
  String get reportTaxYearsColon => 'పన్ను సంవత్సరాలు:';

  @override
  String get reportTotalEstTaxColon => 'మొత్తం అంచనా పన్ను:';

  @override
  String get reportActiveColon => 'యాక్టివ్:';

  @override
  String get reportExpiringSoonColon => 'త్వరలో గడువు ముగుస్తుంది:';

  @override
  String get reportExpiredColon => 'గడువు ముగిసింది:';

  @override
  String get reportUpcomingRenewalsColon => 'రాబోయే పునరుద్ధరణలు:';

  @override
  String get reportExpectedRenewalCostColon => 'అంచనా పునరుద్ధరణ ఖర్చు:';

  @override
  String get reportUpcomingColon => 'రాబోయే:';

  @override
  String get reportCompletedColon => 'పూర్తయింది:';

  @override
  String get reportOverdueColon => 'గడువు దాటినవి:';

  @override
  String get reportTotalTxnsColon => 'మొత్తం లావాదేవీలు:';

  @override
  String get reportTotalVolumeColon => 'మొత్తం పరిమాణం:';

  @override
  String get reportTotalOutstandingColon => 'మొత్తం బకాయి:';

  @override
  String get reportTotalObligationsColon => 'మొత్తం బాధ్యతలు:';

  @override
  String get reportTotalOutPayablesColon => 'మొత్తం బకాయి చెల్లింపులు:';

  @override
  String get reportTotalLentColon => 'మొత్తం ఇచ్చిన అప్పు:';

  @override
  String get reportTotalBorrowedColon => 'మొత్తం తీసుకున్న అప్పు:';

  @override
  String get reportNetPositionColon => 'నికర స్థితి:';

  @override
  String get reportTotalSharedColon => 'మొత్తం భాగస్వామ్యం:';

  @override
  String get reportPendingSettlementsColon => 'పెండింగ్ సెటిల్మెంట్లు:';

  @override
  String get reportNetSavingsColon => 'నికర పొదుపు:';

  @override
  String reportPeriodLabel(String period) {
    return 'కాలం: $period';
  }

  @override
  String get reportChartBar => 'బార్';

  @override
  String get reportChartLine => 'లైన్';

  @override
  String get reportChartPie => 'పై';

  @override
  String get reportAxisBalance => 'నిల్వ';

  @override
  String get reportAxisInvested => 'పెట్టుబడి';

  @override
  String get reportAxisTaxableIncome => 'పన్ను విధించదగిన ఆదాయం';

  @override
  String get reportAxisExpectedCost => 'అంచనా ఖర్చు';

  @override
  String get reportAxisRenewals => 'పునరుద్ధరణలు';

  @override
  String get reportAxisVolume => 'పరిమాణం';

  @override
  String get reportAxisOutstanding => 'బకాయి';

  @override
  String get reportAxisCollected => 'వసూలైంది';

  @override
  String get reportAxisCurrentValue => 'ప్రస్తుత విలువ';

  @override
  String get reportAxisEstimatedTax => 'అంచనా పన్ను';

  @override
  String get reportAxisPending => 'పెండింగ్';

  @override
  String get reportAxisAccountName => 'ఖాతా పేరు';

  @override
  String get reportAxisHolding => 'హోల్డింగ్';

  @override
  String get reportAxisRenewal => 'పునరుద్ధరణ';

  @override
  String get reportAxisPerson => 'వ్యక్తి';

  @override
  String get reportAxisLender => 'రుణదాత / ప్రతిపక్షం';

  @override
  String get reportAxisDirection => 'దిశ';

  @override
  String get reportAxisSplit => 'స్ప్లిట్';

  @override
  String get reportAxisFinancialYear => 'ఆర్థిక సంవత్సరం';

  @override
  String get reportAxisStatus => 'స్థితి';

  @override
  String get reportNoData => 'డేటా లేదు';

  @override
  String get reportNoRecordsPeriod =>
      'ఎంచుకున్న కాలానికి రికార్డులు కనుగొనబడలేదు.';

  @override
  String get reportNoExpenseRecords => 'ఖర్చు రికార్డులు కనుగొనబడలేదు.';

  @override
  String get reportAboutChart => 'ఈ చార్ట్ గురించి';

  @override
  String get reportChartDescCategoryExp =>
      'ప్రతి ఖర్చు వర్గంలో మొత్తం ఖర్చును చూడండి. పై భాగాలు ప్రతి వర్గం వాటాను చూపుతాయి.';

  @override
  String get reportChartDescIncomeSrc =>
      'ప్రతి మూలం నుండి వచ్చే ఆదాయాన్ని పోల్చి, మొత్తానికి ఎంత దోహదం చేస్తుందో చూడండి.';

  @override
  String get reportChartDescAccountBal =>
      'ఎంచుకున్న ఖాతాలలో అందుబాటులో ఉన్న నిల్వలను పోల్చండి.';

  @override
  String get reportChartDescInvestment =>
      'ప్రతి హోల్డింగ్ యొక్క ప్రస్తుత విలువతో పెట్టుబడి పెట్టిన మొత్తాన్ని పోల్చండి.';

  @override
  String get reportChartDescTax =>
      'ఆర్థిక సంవత్సరం మరియు ఎంచుకున్న విధానం ప్రకారం పన్ను పరిధిలోకి వచ్చే ఆదాయం మరియు అంచనా పన్నును పోల్చండి.';

  @override
  String get reportChartDescRenewalStatus =>
      'యాక్టివ్, త్వరలో గడువు ముగిసే మరియు గడువు ముగిసిన స్థితి ప్రకారం పునరుద్ధరణలను లెక్కించండి.';

  @override
  String get reportChartDescUpcomingRenewal =>
      'ఎంచుకున్న కాలంలో రాబోయే పునరుద్ధరణల అంచనా ఖర్చులను పోల్చండి.';

  @override
  String get reportChartDescBills =>
      'ఎంచుకున్న తేదీల కోసం స్థితి వారీగా షెడ్యూల్ చేసిన చెల్లింపు మొత్తాలను పోల్చండి.';

  @override
  String get reportChartDescTxn =>
      'ఎంచుకున్న వర్గాలు మరియు తేదీ పరిధి కోసం నెలవారీ లావాదేవీల పరిమాణాన్ని సమీక్షించండి.';

  @override
  String get reportChartDescReceivables =>
      'పరిచయం వారీగా మీకు రావలసిన బకాయి నిల్వలను పోల్చండి.';

  @override
  String get reportChartDescPayables =>
      'రుణదాతలు మరియు ఇతర వ్యక్తులకు మీరు చెల్లించాల్సిన బకాయి నిల్వలను పోల్చండి.';

  @override
  String get reportChartDescLending =>
      'ఎంచుకున్న కాలం మరియు స్థితి కోసం ఇచ్చిన మరియు తీసుకున్న మొత్తం అప్పులను పోల్చండి.';

  @override
  String get reportChartDescSplit =>
      'ప్రతి స్ప్లిట్ కోసం వసూలైన మొత్తాలను ఇంకా పెండింగ్‌లో ఉన్న నిల్వలతో పోల్చండి.';

  @override
  String get reportChartDescExpenseStmt =>
      'నెలవారీ మొత్తాలు ఎంచుకున్న వర్గాలు మరియు తేదీ పరిధిలో ఖర్చులను చూపుతాయి.';

  @override
  String get reportChartDescIncomeVsExp =>
      'ప్రతి నెలకు ఆదాయం మరియు ఖర్చులను పక్కపక్కనే పోల్చండి.';

  @override
  String get reportChartDescIncomeStmt =>
      'నెలవారీ మొత్తాలు ఎంచుకున్న వనరులు మరియు తేదీ పరిధి నుండి ఆదాయాన్ని చూపుతాయి.';

  @override
  String get reportSegments => 'విభాగాలు';

  @override
  String reportNotRepresented(String amount) {
    return 'చూపబడనివి (₹$amount)';
  }

  @override
  String get reportColEntries => 'నమోదులు';

  @override
  String get reportColShare => 'వాటా';

  @override
  String get reportColTotalSpent => 'మొత్తం ఖర్చు';

  @override
  String get reportColIncomeSource => 'ఆదాయ మూలం';

  @override
  String get reportColTotalIncome => 'మొత్తం ఆదాయం';

  @override
  String get reportColAccountName => 'ఖాతా పేరు';

  @override
  String get reportColAccountType => 'ఖాతా రకం';

  @override
  String get reportColBalance => 'నిల్వ';

  @override
  String get reportColHolding => 'హోల్డింగ్';

  @override
  String get reportColInvested => 'పెట్టుబడి';

  @override
  String get reportColCurrentValue => 'ప్రస్తుత విలువ';

  @override
  String get reportColProfitLoss => 'లాభం / నష్టం';

  @override
  String get reportColReturnPct => 'రాబడి %';

  @override
  String get reportColFinancialYear => 'ఆర్థిక సంవత్సరం';

  @override
  String get reportColRegime => 'విధానం';

  @override
  String get reportColGrossIncome => 'స్థూల ఆదాయం';

  @override
  String get reportColEligibleDeductions => 'అర్హమైన మినహాయింపులు';

  @override
  String get reportColTaxableIncome => 'పన్ను పరిధిలోని ఆదాయం';

  @override
  String get reportColRenewalName => 'పునరుద్ధరణ పేరు';

  @override
  String get reportColExpiryDate => 'గడువు తేదీ';

  @override
  String get reportColStatus => 'స్థితి';

  @override
  String get reportColRenewal => 'పునరుద్ధరణ';

  @override
  String get reportColRenewalDate => 'పునరుద్ధరణ తేదీ';

  @override
  String get reportColBillingCycle => 'బిల్లింగ్ చక్రం';

  @override
  String get reportColExpectedCost => 'అంచనా ఖర్చు';

  @override
  String get reportColBillPayment => 'బిల్లు / చెల్లింపు';

  @override
  String get reportColDueDate => 'గడువు తేదీ';

  @override
  String get reportColDescription => 'వివరణ';

  @override
  String get reportColType => 'రకం';

  @override
  String get reportColPerson => 'వ్యక్తి';

  @override
  String get reportColToReceive => 'రావలసినది';

  @override
  String get reportColReceived => 'అందింది';

  @override
  String get reportColOutstanding => 'బకాయి';

  @override
  String get reportColLenderCounterparty => 'రుణదాత / ప్రతిపక్షం';

  @override
  String get reportColTotalPayable => 'మొత్తం చెల్లించాల్సింది';

  @override
  String get reportColPaid => 'చెల్లించబడింది';

  @override
  String get reportColDirection => 'దిశ';

  @override
  String get reportColGroupExpense => 'సమూహం / ఖర్చు';

  @override
  String get reportColTotalShared => 'మొత్తం భాగస్వామ్యం';

  @override
  String get reportColCollected => 'వసూలైంది';

  @override
  String get reportColPending => 'పెండింగ్';

  @override
  String get reportColPeriod => 'కాలం';

  @override
  String get reportColIncome => 'ఆదాయం';

  @override
  String get reportColExpenses => 'ఖర్చులు';

  @override
  String get reportColRemainingSavings => 'మిగిలిన పొదుపు';

  @override
  String get reportColDescPayee => 'వివరణ / చెల్లింపుదారు';

  @override
  String get reportColPaymentMethod => 'చెల్లింపు విధానం';

  @override
  String get reportColSource => 'మూలం';

  @override
  String get falcTitle => 'Falc';

  @override
  String get falcSubtitle =>
      'మీ వ్యక్తిగత ఆర్థికాలను లెక్కించండి, పోల్చండి మరియు ప్రణాళిక వేయండి.';

  @override
  String get falcSearchHint => 'కాలిక్యులేటర్లను శోధించండి...';

  @override
  String get falcFilterByCategory => 'వర్గం ప్రకారం ఫిల్టర్ చేయండి';

  @override
  String get falcAllCalculators => 'అన్ని కాలిక్యులేటర్లు';

  @override
  String get falcNoCalculatorsFound => 'కాలిక్యులేటర్లు కనుగొనబడలేదు';

  @override
  String get falcCalculate => 'లెక్కించండి';

  @override
  String get falcCatLoanDebt => 'రుణం & అప్పు';

  @override
  String get falcCatSavingsInvestment => 'పొదుపు & పెట్టుబడి';

  @override
  String get falcCatTaxSalary => 'పన్ను & జీతం';

  @override
  String get falcCatFinancialPlanning => 'ఆర్థిక ప్రణాళిక';

  @override
  String get falcCatDailyFinance => 'రోజువారీ ఆర్థికం';

  @override
  String get falcHintAmount => 'మొత్తాన్ని నమోదు చేయండి';

  @override
  String get falcHintRate => 'శాతాన్ని నమోదు చేయండి';

  @override
  String get falcHintCount => 'పూర్ణ సంఖ్యను నమోదు చేయండి';

  @override
  String get falcHintValue => 'విలువను నమోదు చేయండి';

  @override
  String get falcHintYears => 'సంవత్సరాలు నమోదు చేయండి';

  @override
  String get falcHintMonths => 'నెలలు నమోదు చేయండి';

  @override
  String get falcHintSelectOption => 'ఒక ఎంపికను ఎంచుకోండి';

  @override
  String get falcDefaultAssumptions =>
      'ఉదాహరణ అంచనా మాత్రమే. వాస్తవ నిబంధనలు మారవచ్చు.';

  @override
  String get falcErrRequired => 'ఈ ఫీల్డ్ అవసరం.';

  @override
  String get falcErrValidNumber => 'చెల్లుబాటు అయ్యే సంఖ్యను నమోదు చేయండి.';

  @override
  String get falcErrWholeNumber => 'పూర్ణ సంఖ్యను నమోదు చేయండి.';

  @override
  String get falcErrValidOption => 'చెల్లుబాటు అయ్యే ఎంపికను ఎంచుకోండి.';

  @override
  String falcErrRange(String min, String max) {
    return '$min నుండి $max వరకు విలువను నమోదు చేయండి.';
  }

  @override
  String get falcErrExceedsLimits =>
      'ఈ గణన మద్దతు పరిమితులను మించిపోయింది. ఇన్‌పుట్ విలువలను తగ్గించండి.';

  @override
  String get falcErrOutsideRange => 'గణన విలువ మద్దతు పరిధి వెలుపల ఉంది.';

  @override
  String get falcErrInvalidNumberFormat => 'గణనలో చెల్లని సంఖ్య ఫార్మాట్ ఉంది.';

  @override
  String get falcErrCalcFailed =>
      'గణన విఫలమైంది. విలువలను తనిఖీ చేసి మళ్లీ ప్రయత్నించండి.';

  @override
  String get falcCalcNotAvailable => 'ఈ కాలిక్యులేటర్ అందుబాటులో లేదు.';

  @override
  String get falcExportError =>
      'నివేదికను ఎగుమతి చేయడం లేదా ప్రింట్ చేయడం సాధ్యం కాలేదు. మళ్లీ ప్రయత్నించండి.';

  @override
  String get falcFinancialBaseline => 'ఆర్థిక ప్రాథమిక స్థితి';

  @override
  String get falcRunSimulation => 'సిమ్యులేషన్ నడపండి';

  @override
  String get falcVisualBreakdown => 'దృశ్య విశ్లేషణ';

  @override
  String get falcNoResultsToChart => 'చార్ట్ చేయడానికి ఇంకా ఫలితాలు లేవు.';

  @override
  String get falcCsvExportCompleted => 'CSV ఎగుమతి పూర్తయింది.';

  @override
  String get falcPdfProtectedExportCompleted =>
      'పాస్‌వర్డ్-రక్షిత PDF ఎగుమతి పూర్తయింది.';

  @override
  String get falcPdfExportCompleted => 'PDF ఎగుమతి పూర్తయింది.';

  @override
  String get falcPdfExportCancelled => 'PDF ఎగుమతి రద్దు చేయబడింది.';

  @override
  String get falcPrintAccepted => 'ప్రింట్ అభ్యర్థన ఆమోదించబడింది.';

  @override
  String get falcPrintCancelled => 'ప్రింటింగ్ రద్దు చేయబడింది.';

  @override
  String get falcChartCashVsEmi => 'నగదు vs EMI మొత్తం ఖర్చు';

  @override
  String get falcChartCashBalance =>
      'కొనుగోలుకు ముందు మరియు వెంటనే తర్వాత నగదు నిల్వ';

  @override
  String get falcChartProjected30Day => 'అంచనా 30-రోజుల నగదు ప్రవాహం';

  @override
  String get falcCashPurchase => 'నగదు కొనుగోలు';

  @override
  String get falcEmiPurchase => 'EMI కొనుగోలు';

  @override
  String get falcBeforePurchase => 'కొనుగోలుకు ముందు';

  @override
  String get falcImmediatelyAfter => 'వెంటనే తర్వాత';

  @override
  String get falcCashScenario => 'నగదు దృశ్యం';

  @override
  String get falcEmiScenario => 'EMI దృశ్యం';

  @override
  String get falcPrincipal => 'అసలు';

  @override
  String get falcInterest => 'వడ్డీ';

  @override
  String get falcDeposited => 'డిపాజిట్ చేసినది';

  @override
  String get falcOriginalInterest => 'అసలు వడ్డీ';

  @override
  String get falcWithPrepayment => 'ముందస్తు చెల్లింపుతో';

  @override
  String get falcLoanATotal => 'రుణం A మొత్తం';

  @override
  String get falcLoanBTotal => 'రుణం B మొత్తం';

  @override
  String get falcEstReturns => 'అంచనా రాబడి';

  @override
  String get falcNeeds => 'అవసరాలు';

  @override
  String get falcWants => 'కోరికలు';

  @override
  String get falcSavings => 'పొదుపు';

  @override
  String get falcInterestRatePa => 'వడ్డీ రేటు (సంవత్సరానికి)';

  @override
  String get falcInterestShare => 'వడ్డీ వాటా';

  @override
  String get falcParticularsUpper => 'వివరాలు';

  @override
  String get falcCashPurchaseUpper => 'నగదు కొనుగోలు';

  @override
  String get falcEmiPurchaseUpper => 'EMI కొనుగోలు';

  @override
  String get falcDifferenceUpper => 'తేడా';

  @override
  String get falcRunSimPrompt =>
      'కొనుగోలు ఖర్చులు మరియు నగదు ప్రవాహాన్ని పోల్చడానికి సిమ్యులేషన్ నడపండి.';

  @override
  String get falcImmediatePayment => 'తక్షణ చెల్లింపు';

  @override
  String get falcProjectedBalance30 => 'అంచనా నిల్వ (30 రోజులు)';

  @override
  String get falcRemainingAfterReserve =>
      'మిగిలిన అందుబాటులో ఉన్నది (రిజర్వ్ తర్వాత)';

  @override
  String get falcYearUpper => 'సంవత్సరం';

  @override
  String get falcAgeUpper => 'వయస్సు';

  @override
  String get falcOpeningBalanceUpper => 'ప్రారంభ నిల్వ';

  @override
  String get falcAnnualInvestmentUpper => 'వార్షిక పెట్టుబడి';

  @override
  String get falcCumulativeInvestmentUpper => 'సంచిత పెట్టుబడి';

  @override
  String get falcAnnualReturnsUpper => 'వార్షిక రాబడి';

  @override
  String get falcClosingCorpusUpper => 'ముగింపు నిధి';

  @override
  String get falcEnterRetirementPrompt =>
      'అంచనా చూడటానికి పదవీ విరమణ వివరాలను నమోదు చేయండి.';

  @override
  String get falcPeriodEndingUpper => 'కాలం ముగింపు';

  @override
  String get falcContributionUpper => 'సహకారం';

  @override
  String get falcInterestReturnsUpper => 'వడ్డీ / రాబడి';

  @override
  String get falcAccumulatedBalanceUpper => 'సంచిత నిల్వ';

  @override
  String get falcNoProjections => 'చూపడానికి పెట్టుబడి అంచనాలు లేవు.';

  @override
  String falcYearN(int n) {
    return 'సంవత్సరం $n';
  }

  @override
  String falcMonthN(int n) {
    return 'నెల $n';
  }

  @override
  String get falcPaymentUpper => 'చెల్లింపు';

  @override
  String get falcPrincipalPaidUpper => 'చెల్లించిన అసలు';

  @override
  String get falcInterestPaidUpper => 'చెల్లించిన వడ్డీ';

  @override
  String get falcBalanceUpper => 'నిల్వ';

  @override
  String get falcNoRepayments => 'చూపడానికి తిరిగి చెల్లింపులు లేవు.';

  @override
  String get falcEmiScheduleError =>
      'EMI తిరిగి చెల్లింపు షెడ్యూల్‌ను రూపొందించడం సాధ్యం కాలేదు.';

  @override
  String get falcEmiScheduleTitle => 'EMI తిరిగి చెల్లింపు షెడ్యూల్';

  @override
  String get falcMonthUpper => 'నెల';

  @override
  String get falcEmiUpper => 'EMI';

  @override
  String get falcTotalMonthsUpper => 'మొత్తం నెలలు';

  @override
  String get falcMonthlyEmiUpper => 'నెలవారీ EMI';

  @override
  String get falcTotalInterestUpper => 'మొత్తం వడ్డీ';

  @override
  String get falcTotalRepaymentUpper => 'మొత్తం తిరిగి చెల్లింపు';

  @override
  String falcMonthsUnit(String count) {
    return '$count నెలలు';
  }

  @override
  String get falcPdfBrandHeading => 'CLIKS Personal Finance - ఆర్థిక నివేదికలు';

  @override
  String get falcPdfReportDetailsUpper => 'నివేదిక వివరాలు';

  @override
  String get falcPdfSectionUpper => 'విభాగం';

  @override
  String get falcPdfMetricParamUpper => 'కొలమానం / పారామీటర్';

  @override
  String get falcPdfValueUpper => 'విలువ';

  @override
  String get falcPdfInput => 'ఇన్‌పుట్';

  @override
  String get falcPdfResult => 'ఫలితం';

  @override
  String get falcPdfBreakdown => 'విశ్లేషణ';

  @override
  String get falcPdfRepaymentSchedule => 'తిరిగి చెల్లింపు షెడ్యూల్';

  @override
  String falcPdfFooterGenerated(String date) {
    return 'రూపొందించబడింది $date | CLIKS Personal Finance';
  }

  @override
  String falcPdfPageOf(int page, int total) {
    return 'పేజీ $page / $total';
  }

  @override
  String get falcPdfPeriodAllDates => 'కాలం: అన్ని తేదీలు';

  @override
  String falcPdfScheduleRow(
    String emi,
    String interest,
    String principal,
    String balance,
  ) {
    return 'EMI: $emi; చెల్లించిన అసలు: $principal; చెల్లించిన వడ్డీ: $interest; నిల్వ: $balance';
  }

  @override
  String get falcCsvCalculator => 'కాలిక్యులేటర్';

  @override
  String get falcCsvSection => 'విభాగం';

  @override
  String get falcCsvInputs => 'ఇన్‌పుట్‌లు';

  @override
  String get falcCsvResults => 'ఫలితాలు';

  @override
  String get falcCsvExplanation => 'వివరణ';

  @override
  String get falcCsvAssumptions => 'అంచనాలు';

  @override
  String get falcCalcEmiTitle => 'EMI కాలిక్యులేటర్';

  @override
  String get falcCalcEmiDesc =>
      'నెలవారీ రుణ EMI, మొత్తం వడ్డీ మరియు తిరిగి చెల్లింపు షెడ్యూల్‌ను లెక్కించండి.';

  @override
  String get falcCalcHomeLoanTitle => 'హోమ్ లోన్ కాలిక్యులేటర్';

  @override
  String get falcCalcHomeLoanDesc =>
      'హోమ్ లోన్ EMI, మొత్తం వడ్డీ మరియు అమోర్టైజేషన్‌ను లెక్కించండి.';

  @override
  String get falcCalcVehicleLoanTitle => 'వాహన రుణ కాలిక్యులేటర్';

  @override
  String get falcCalcVehicleLoanDesc =>
      'కారు మరియు బైక్ రుణ నెలవారీ EMI మరియు వడ్డీని లెక్కించండి.';

  @override
  String get falcCalcLoanInterestTitle => 'రుణ వడ్డీ కాలిక్యులేటర్';

  @override
  String get falcCalcLoanInterestDesc =>
      'మొత్తం రుణ వడ్డీ మరియు ప్రభావవంతమైన రుణ ఖర్చును లెక్కించండి.';

  @override
  String get falcCalcLoanEligibilityTitle => 'రుణ అర్హత కాలిక్యులేటర్';

  @override
  String get falcCalcLoanEligibilityDesc =>
      'ఆదాయం మరియు ప్రస్తుత బాధ్యతల ఆధారంగా రుణ అర్హతను అంచనా వేయండి.';

  @override
  String get falcCalcLoanPrepaymentTitle =>
      'రుణ ముందస్తు చెల్లింపు కాలిక్యులేటర్';

  @override
  String get falcCalcLoanPrepaymentDesc =>
      'అదనపు నెలవారీ చెల్లింపుల ద్వారా వడ్డీ ఆదాను లెక్కించండి.';

  @override
  String get falcCalcLoanComparisonTitle => 'రుణ పోలిక కాలిక్యులేటర్';

  @override
  String get falcCalcLoanComparisonDesc =>
      'EMI మరియు మొత్తం వడ్డీ ఆధారంగా రెండు రుణ ఆఫర్లను పక్కపక్కనే పోల్చండి.';

  @override
  String get falcCalcLoanProcFeeTitle => 'రుణ ప్రాసెసింగ్ ఫీజు కాలిక్యులేటర్';

  @override
  String get falcCalcLoanProcFeeDesc =>
      'రుణ రుసుములు, పన్నులు, ఇతర ఛార్జీలు మరియు నికర విడుదలను అంచనా వేయండి.';

  @override
  String get falcCalcDtiTitle => 'రుణ-ఆదాయ నిష్పత్తి కాలిక్యులేటర్';

  @override
  String get falcCalcDtiDesc =>
      'రుణ చెల్లింపులకు ఉపయోగించే నెలవారీ ఆదాయ శాతాన్ని లెక్కించండి.';

  @override
  String get falcCalcCreditPayoffTitle =>
      'క్రెడిట్ కార్డ్ చెల్లింపు కాలిక్యులేటర్';

  @override
  String get falcCalcCreditPayoffDesc =>
      'క్రెడిట్ కార్డ్ రుణ చెల్లింపు కాలం మరియు మొత్తం వడ్డీని అంచనా వేయండి.';

  @override
  String get falcCalcCreditMinTitle =>
      'క్రెడిట్ కార్డ్ కనీస చెల్లింపు కాలిక్యులేటర్';

  @override
  String get falcCalcCreditMinDesc =>
      'మీ కనీస చెల్లింపు శాతం మరియు పరిమితిని ఉపయోగించి కార్డ్ చెల్లింపును అంచనా వేయండి.';

  @override
  String get falcCalcCreditUtilTitle => 'క్రెడిట్ కార్డ్ వినియోగ కాలిక్యులేటర్';

  @override
  String get falcCalcCreditUtilDesc =>
      'మీ క్రెడిట్ వినియోగం మరియు మిగిలిన అందుబాటులో ఉన్న పరిమితిని లెక్కించండి.';

  @override
  String get falcCalcSipTitle => 'SIP కాలిక్యులేటర్';

  @override
  String get falcCalcSipDesc =>
      'నెలవారీ SIP పెట్టుబడుల అంచనా భవిష్యత్తు విలువను లెక్కించండి.';

  @override
  String get falcCalcLumpsumTitle => 'లంప్సమ్ కాలిక్యులేటర్';

  @override
  String get falcCalcLumpsumDesc =>
      'ఒకేసారి లంప్సమ్ పెట్టుబడుల భవిష్యత్తు విలువను లెక్కించండి.';

  @override
  String get falcCalcFdTitle => 'FD కాలిక్యులేటర్';

  @override
  String get falcCalcFdDesc =>
      'ఫిక్స్‌డ్ డిపాజిట్ మెచ్యూరిటీ మొత్తం మరియు హామీ వడ్డీని లెక్కించండి.';

  @override
  String get falcCalcRdTitle => 'RD కాలిక్యులేటర్';

  @override
  String get falcCalcRdDesc =>
      'రికరింగ్ డిపాజిట్ మెచ్యూరిటీ మొత్తం మరియు సంపాదించిన వడ్డీని లెక్కించండి.';

  @override
  String get falcCalcPpfTitle => 'PPF కాలిక్యులేటర్';

  @override
  String get falcCalcPpfDesc =>
      'అంచనా వేసిన PPF మెచ్యూరిటీ మరియు పన్ను రహిత రాబడిని లెక్కించండి.';

  @override
  String get falcCalcNpsTitle => 'NPS కాలిక్యులేటర్';

  @override
  String get falcCalcNpsDesc =>
      'జాతీయ పెన్షన్ వ్యవస్థ నిధి, లంప్సమ్ మరియు యాన్యుటీని అంచనా వేయండి.';

  @override
  String get falcCalcEpfTitle => 'EPF కాలిక్యులేటర్';

  @override
  String get falcCalcEpfDesc =>
      'అంచనా వేసిన ఉద్యోగి భవిష్య నిధి పదవీ విరమణ నిధిని లెక్కించండి.';

  @override
  String get falcCalcSimpleIntTitle => 'సాధారణ వడ్డీ కాలిక్యులేటర్';

  @override
  String get falcCalcSimpleIntDesc =>
      'సాధారణ వడ్డీ మరియు మొత్తం మెచ్యూరిటీ విలువను లెక్కించండి.';

  @override
  String get falcCalcCompIntTitle => 'చక్రవడ్డీ కాలిక్యులేటర్';

  @override
  String get falcCalcCompIntDesc =>
      'అనుకూలమైన చక్రవడ్డీ ఫ్రీక్వెన్సీలలో చక్రవడ్డీని లెక్కించండి.';

  @override
  String get falcCalcCagrTitle => 'CAGR కాలిక్యులేటర్';

  @override
  String get falcCalcCagrDesc =>
      'పెట్టుబడుల వార్షిక సమ్మేళన వృద్ధి రేటును లెక్కించండి.';

  @override
  String get falcCalcRoiTitle => 'ROI కాలిక్యులేటర్';

  @override
  String get falcCalcRoiDesc =>
      'పెట్టుబడిపై శాతం రాబడి మరియు నికర లాభాన్ని లెక్కించండి.';

  @override
  String get falcCalcSwpTitle => 'SWP కాలిక్యులేటర్';

  @override
  String get falcCalcSwpDesc =>
      'క్రమబద్ధమైన నెలవారీ ఉపసంహరణలు మరియు మిగిలిన నిధిని లెక్కించండి.';

  @override
  String get falcCalcChitTitle => 'చిట్ ఫండ్ కాలిక్యులేటర్';

  @override
  String get falcCalcChitDesc =>
      'మీ అంచనాలను ఉపయోగించి చిట్ చెల్లింపులు, డివిడెండ్ మరియు మొత్తాన్ని అంచనా వేయండి.';

  @override
  String get falcCalcIncomeTaxTitle => 'ఆదాయపు పన్ను కాలిక్యులేటర్';

  @override
  String get falcCalcIncomeTaxDesc =>
      'ధృవీకరించబడిన ఆర్థిక సంవత్సరం స్లాబ్‌లను ఉపయోగించి వార్షిక భారత ఆదాయపు పన్నును అంచనా వేయండి.';

  @override
  String get falcCalcTaxRegimeTitle => 'పాత vs కొత్త పన్ను విధాన కాలిక్యులేటర్';

  @override
  String get falcCalcTaxRegimeDesc =>
      'రెండు విధానాల క్రింద భారత ఆదాయపు పన్ను బాధ్యతలను పోల్చండి.';

  @override
  String get falcCalcGstTitle => 'GST కాలిక్యులేటర్';

  @override
  String get falcCalcGstDesc =>
      'CGST/SGST విభజనతో GST-కలిపిన మరియు GST-మినహాయించిన మొత్తాలను లెక్కించండి.';

  @override
  String get falcCalcTdsTitle => 'TDS కాలిక్యులేటర్';

  @override
  String get falcCalcTdsDesc =>
      'మూలం వద్ద పన్ను మినహాయింపు మరియు నికర చెల్లించాల్సిన మొత్తాన్ని అంచనా వేయండి.';

  @override
  String get falcCalcHraTitle => 'HRA కాలిక్యులేటర్';

  @override
  String get falcCalcHraDesc =>
      'అర్హమైన సెక్షన్ 10(13A) HRA పన్ను మినహాయింపును లెక్కించండి.';

  @override
  String get falcCalcSalaryTitle => 'జీతం కాలిక్యులేటర్';

  @override
  String get falcCalcSalaryDesc =>
      'స్థూల CTC మరియు అంచనా నెలవారీ టేక్-హోమ్ జీతాన్ని లెక్కించండి.';

  @override
  String get falcCalcSalaryHikeTitle => 'జీతం పెంపు కాలిక్యులేటర్';

  @override
  String get falcCalcSalaryHikeDesc =>
      'జీతం పెంపు మొత్తం మరియు సవరించిన CTCని లెక్కించండి.';

  @override
  String get falcCalcGratuityTitle => 'గ్రాట్యుటీ కాలిక్యులేటర్';

  @override
  String get falcCalcGratuityDesc =>
      'గ్రాట్యుటీ చెల్లింపు చట్టం ప్రకారం అర్హమైన గ్రాట్యుటీని లెక్కించండి.';

  @override
  String get falcCalcLeaveDedTitle => 'సెలవు తగ్గింపు కాలిక్యులేటర్';

  @override
  String get falcCalcLeaveDedDesc =>
      'మీ కంపెనీ విధానం ప్రకారం వేతనం లేని సెలవు జీతం తగ్గింపులను లెక్కించండి.';

  @override
  String get falcCalcRetirementTitle => 'పదవీ విరమణ & భవిష్యత్ సంపద ప్లానర్';

  @override
  String get falcCalcRetirementDesc =>
      'మీ పదవీ విరమణ పొదుపులను అంచనా వేసి అవసరమైన నిధిని లెక్కించండి.';

  @override
  String get falcCalcHomeAffordTitle => 'ఇంటి కొనుగోలు సామర్థ్య కాలిక్యులేటర్';

  @override
  String get falcCalcHomeAffordDesc =>
      'ఆదాయం మరియు డౌన్ పేమెంట్ ఆధారంగా కొనుగోలు చేయగల ఇంటి ధరను అంచనా వేయండి.';

  @override
  String get falcCalcNetWorthTitle => 'నికర విలువ కాలిక్యులేటర్';

  @override
  String get falcCalcNetWorthDesc =>
      'మొత్తం ఆస్తుల నుండి మొత్తం బాధ్యతలను తీసివేసి లెక్కించండి.';

  @override
  String get falcCalcMonthlyBudgetTitle => 'నెలవారీ బడ్జెట్ కాలిక్యులేటర్';

  @override
  String get falcCalcMonthlyBudgetDesc =>
      'ఆదాయానికి అనుగుణంగా అవసరాలు, కోరికలు మరియు పొదుపు కేటాయింపును విశ్లేషించండి.';

  @override
  String get falcCalcFinSimTitle => 'ఆర్థిక సిమ్యులేటర్';

  @override
  String get falcCalcFinSimDesc =>
      'మీ తదుపరి 30 రోజుల నగదు ప్రవాహానికి అనుగుణంగా నగదు కొనుగోలు మరియు EMI ఫైనాన్సింగ్‌ను పోల్చండి.';

  @override
  String get falcCalcPriceCompTitle => 'ధర పోలిక కాలిక్యులేటర్';

  @override
  String get falcCalcPriceCompDesc =>
      'మెరుగైన విలువను కనుగొనడానికి రెండు ప్యాకేజీ పరిమాణాల యూనిట్ ధరలను పోల్చండి.';

  @override
  String get falcCalcElecCostTitle => 'విద్యుత్ ఖర్చు కాలిక్యులేటర్';

  @override
  String get falcCalcElecCostDesc =>
      'రోజువారీ మరియు నెలవారీ ఉపకరణ విద్యుత్ ఖర్చులను లెక్కించండి.';

  @override
  String get falcCalcFuelCostTitle => 'ఇంధన ఖర్చు కాలిక్యులేటర్';

  @override
  String get falcCalcFuelCostDesc =>
      'రోజువారీ, నెలవారీ మరియు వార్షిక ప్రయాణ ఇంధన ఖర్చులను లెక్కించండి.';

  @override
  String get falcCalcPercentageTitle => 'శాతం కాలిక్యులేటర్';

  @override
  String get falcCalcPercentageDesc =>
      'వేగవంతమైన శాతం మరియు నిష్పత్తి శాతం గణనలను చేయండి.';

  @override
  String get falcCalcDiscountTitle => 'డిస్కౌంట్ కాలిక్యులేటర్';

  @override
  String get falcCalcDiscountDesc =>
      'శాతం తగ్గింపు తర్వాత తుది ధర మరియు పొదుపును లెక్కించండి.';

  @override
  String get falcCalcGoldTitle => 'బంగారం కొనుగోలు కాలిక్యులేటర్';

  @override
  String get falcCalcGoldDesc =>
      'బంగారం విలువ, తయారీ & వేస్టేజ్ ఛార్జీలు, GST మరియు తుది ధరను అంచనా వేయండి.';

  @override
  String get falcCalcCurrencyTitle => 'కరెన్సీ కన్వర్టర్';

  @override
  String get falcCalcCurrencyDesc =>
      'వినియోగదారు నమోదు చేసిన మారకపు రేటును ఉపయోగించి కరెన్సీల మధ్య మొత్తాలను మార్చండి.';

  @override
  String get falcOptMonths => 'నెలలు';

  @override
  String get falcOptYears => 'సంవత్సరాలు';

  @override
  String get falcOptCash => 'నగదు';

  @override
  String get falcOptPercentage => 'శాతం';

  @override
  String get falcOptFlatAmount => 'స్థిర మొత్తం';

  @override
  String get falcOptDeductedFromLoan => 'రుణం నుండి తగ్గించబడింది';

  @override
  String get falcOptPaidSeparately => 'విడిగా చెల్లించబడింది';

  @override
  String get falcOptYearly => 'వార్షికం';

  @override
  String get falcOptHalfYearly => 'అర్ధ-వార్షಿಕం';

  @override
  String get falcOptQuarterly => 'త్రైమాసికం';

  @override
  String get falcOptMonthly => 'నెలవారీ';

  @override
  String get falcOptAddGst => 'GST జోడించు (ఎక్స్‌క్లూజివ్)';

  @override
  String get falcOptRemoveGst => 'GST తీసివేయు (ఇన్‌క్లూజివ్)';

  @override
  String get falcOptMetroCity => 'మెట్రో (ఢిల్లీ/ముంబై/కోల్‌కతా/చెన్నై)';

  @override
  String get falcOptNonMetroCity => 'నాన్-మెట్రో నగరం';

  @override
  String get falcOptPctGoldValue => 'బంగారం విలువలో శాతం';

  @override
  String get falcOptFixedAmount => 'స్థిర మొత్తం';

  @override
  String get falcOptPctAofB => 'B లో A% ఎంత?';

  @override
  String get falcOptRatioPct => 'A అనేది B లో ఎంత %?';

  @override
  String get falcLblLoanAmount => 'రుణ మొత్తం';

  @override
  String get falcLblHomeLoanAmount => 'హోమ్ లోన్ మొత్తం';

  @override
  String get falcLblVehicleLoanAmount => 'వాహన రుణ మొత్తం';

  @override
  String get falcLblLoanPrincipal => 'రుణ అసలు';

  @override
  String get falcLblPrincipalAmount => 'అసలు మొత్తం';

  @override
  String get falcLblMonthlyEmi => 'నెలవారీ EMI';

  @override
  String get falcLblTotalInterest => 'మొత్తం వడ్డీ';

  @override
  String get falcLblTotalRepayment => 'మొత్తం తిరిగి చెల్లింపు';

  @override
  String get falcLblTotalPayment => 'మొత్తం చెల్లింపు';

  @override
  String get falcLblTotalPayments => 'మొత్తం చెల్లింపులు';

  @override
  String get falcLblLoanTenure => 'రుణ కాలపరిమితి';

  @override
  String get falcLblTenureUnit => 'కాలపరిమితి యూనిట్';

  @override
  String get falcLblTenureYears => 'కాలపరిమితి (సంవత్సరాలు)';

  @override
  String get falcLblTenureMonths => 'కాలపరిమితి (నెలలు)';

  @override
  String get falcLblDurationYears => 'వ్యవధి (సంవత్సరాలు)';

  @override
  String get falcLblDurationMonths => 'వ్యవధి (నెలలు)';

  @override
  String get falcLblTimeYears => 'సమయం (సంవత్సరాలు)';

  @override
  String get falcLblEffectiveCostPct => 'ప్రభావవంతమైన ఖర్చు %';

  @override
  String get falcLblEligibleLoanAmount => 'అర్హమైన రుణ మొత్తం';

  @override
  String get falcLblMaxAffordableEmi => 'గరిష్ట భరించదగిన EMI';

  @override
  String get falcLblFoirRatioApplied => 'వర్తించిన FOIR నిష్పత్తి';

  @override
  String get falcLblGrossMonthlyIncome => 'స్థూల నెలవారీ ఆదాయం';

  @override
  String get falcLblExistingMonthlyEmis => 'ప్రస్తుత నెలవారీ EMIలు';

  @override
  String get falcLblFoirLimitPct => 'FOIR పరిమితి (%)';

  @override
  String get falcLblInterestSaved => 'ఆదా అయిన వడ్డీ';

  @override
  String get falcLblMonthsSaved => 'ఆదా అయిన నెలలు';

  @override
  String get falcLblRegularMonthlyEmi => 'సాధారణ నెలవారీ EMI';

  @override
  String get falcLblNewInterest => 'కొత్త వడ్డీ';

  @override
  String get falcLblOriginalLoanTenure => 'అసలు రుణ కాలపరిమితి';

  @override
  String get falcLblNewPayoffDuration => 'కొత్త చెల్లింపు వ్యవధి';

  @override
  String get falcLblExtraMonthlyPrepay => 'అదనపు నెలవారీ ముందస్తు చెల్లింపు';

  @override
  String get falcLblBetterOption => 'మెరుగైన ఎంపిక';

  @override
  String get falcLblLoanA => 'రుణం A';

  @override
  String get falcLblLoanB => 'రుణం B';

  @override
  String get falcLblBothEqual => 'రెండూ సమానం';

  @override
  String get falcLblLoanAEmi => 'రుణం A EMI';

  @override
  String get falcLblLoanBEmi => 'రుణం B EMI';

  @override
  String get falcLblLoanATotalInt => 'రుణం A మొత్తం వడ్డీ';

  @override
  String get falcLblLoanBTotalInt => 'రుణం B మొత్తం వడ్డీ';

  @override
  String get falcLblLoanATotalRepay => 'రుణం A మొత్తం తిరిగి చెల్లింపు';

  @override
  String get falcLblLoanBTotalRepay => 'రుణం B మొత్తం తిరిగి చెల్లింపు';

  @override
  String get falcLblLoanAPrincipal => 'రుణం A అసలు';

  @override
  String get falcLblLoanARate => 'రుణం A రేటు (%)';

  @override
  String get falcLblLoanATenure => 'రుణం A కాలపరిమితి';

  @override
  String get falcLblLoanATenureUnit => 'రుణం A కాల యూనిట్';

  @override
  String get falcLblLoanBPrincipal => 'రుణం B అసలు';

  @override
  String get falcLblLoanBRate => 'రుణం B రేటు (%)';

  @override
  String get falcLblLoanBTenure => 'రుణం B కాలపరిమితి';

  @override
  String get falcLblLoanBTenureUnit => 'రుణం B కాల యూనిట్';

  @override
  String get falcLblProcessingFee => 'ప్రాసెసింగ్ ఫీజు';

  @override
  String get falcLblProcessingFeeType => 'ప్రాసెసింగ్ ఫీజు రకం';

  @override
  String get falcLblTaxOnProcFee => 'ప్రాసెసింగ్ ఫీజుపై పన్ను';

  @override
  String get falcLblTaxOnProcFeePct => 'ప్రాసెసింగ్ ఫీజుపై పన్ను (%)';

  @override
  String get falcLblOtherCharges => 'ఇతర ఛార్జీలు';

  @override
  String get falcLblFeePaymentMethod => 'ఫీజు చెల్లింపు విధానం';

  @override
  String get falcLblTotalCharges => 'మొత్తం ఛార్జీలు';

  @override
  String get falcLblNetLoanDisbursement => 'నికర రుణ విడుదల';

  @override
  String get falcLblDtiRatio => 'రుణ-ఆదాయ నిష్పత్తి';

  @override
  String get falcLblTotalMonthlyDebtPay => 'మొత్తం నెలవారీ రుణ చెల్లింపులు';

  @override
  String get falcLblRemainingIncome => 'మిగిలిన ఆదాయం';

  @override
  String get falcLblMonthlyDebt => 'నెలవారీ అప్పు';

  @override
  String get falcLblMonthlyIncome => 'నెలవారీ ఆదాయం';

  @override
  String get falcLblRiskBand => 'రిస్క్ స్థాయి';

  @override
  String get falcLblLowRisk => 'తక్కువ రిస్క్';

  @override
  String get falcLblModerateRisk => 'మధ్యస్థ రిస్క్';

  @override
  String get falcLblElevatedRisk => 'అధిక రిస్క్';

  @override
  String get falcLblHighRisk => 'అత్యధిక రిస్క్';

  @override
  String get falcLblCardBalance => 'కార్డ్ నిల్వ';

  @override
  String get falcLblOutstandingCardBal => 'బకాయి కార్డ్ నిల్వ';

  @override
  String get falcLblFixedMonthlyPay => 'స్థిర నెలవారీ చెల్లింపు';

  @override
  String get falcLblMonthsToPayOff => 'చెల్లించడానికి పట్టే నెలలు';

  @override
  String get falcLblEstPayoffDuration => 'అంచనా చెల్లింపు వ్యవధి';

  @override
  String get falcLblMinPayPct => 'కనీస చెల్లింపు (%)';

  @override
  String get falcLblMinPayAmount => 'కనీస చెల్లింపు మొత్తం';

  @override
  String get falcLblCreditUtilization => 'క్రెడిట్ వినియోగం';

  @override
  String get falcLblAvailableLimit => 'అందుబాటులో ఉన్న పరిమితి';

  @override
  String get falcLblUsedCredit => 'వినియోగించిన క్రెడిట్';

  @override
  String get falcLblTotalCreditLimit => 'మొత్తం క్రెడిట్ పరిమితి';

  @override
  String get falcLblMonthlyInvestment => 'నెలవారీ పెట్టుబడి';

  @override
  String get falcLblMonthlySipAmount => 'నెలవారీ SIP మొత్తం';

  @override
  String get falcLblExpectedReturnPa => 'అంచనా రాబడి (% సంవత్సరానికి)';

  @override
  String get falcLblExpectedReturnPct => 'అంచనా రాబడి (%)';

  @override
  String get falcLblMaturityAmount => 'మెచ్యూరిటీ మొత్తం';

  @override
  String get falcLblTotalInvested => 'మొత్తం పెట్టుబడి';

  @override
  String get falcLblTotalInvestedAmt => 'మొత్తం పెట్టుబడి పెట్టిన మొత్తం';

  @override
  String get falcLblEstimatedReturns => 'అంచనా రాబడి';

  @override
  String get falcLblLumpsumAmount => 'లంప్సమ్ మొత్తం';

  @override
  String get falcLblDepositAmount => 'డిపాజిట్ మొత్తం';

  @override
  String get falcLblCompoundingFreq => 'చక్రవడ్డీ ఫ్రీక్వెన్సీ';

  @override
  String get falcLblMaturityGuaranteed => 'మెచ్యూరిటీ మొత్తం (హామీ)';

  @override
  String get falcLblInterestEarned => 'సంపాదించిన వడ్డీ';

  @override
  String get falcLblMonthlyDeposit => 'నెలవారీ డిపాజిట్';

  @override
  String get falcLblTotalDeposited => 'మొత్తం డిపాజిట్';

  @override
  String get falcLblPrincipalDeposited => 'డిపాజిట్ చేసిన అసలు';

  @override
  String get falcLblAnnualDepositPpf => 'వార్షిక డిపాజిట్ (గరిష్టంగా ₹1.5L)';

  @override
  String get falcLblTenureMin15 => 'కాలపరిమితి (కనీసం 15 సంవత్సరాలు)';

  @override
  String get falcLblPpfRate => 'PPF వడ్డీ రేటు (% సంవత్సరానికి)';

  @override
  String get falcLblPpfMaturityValue => 'PPF మెచ్యూరిటీ విలువ';

  @override
  String get falcLblTaxFreeInterest => 'పన్ను రహిత వడ్డీ';

  @override
  String get falcLblMonthlyNpsContrib => 'నెలవారీ NPS సహకారం';

  @override
  String get falcLblAnnuityAllocPct => 'యాన్యుటీ కేటాయింపు (%)';

  @override
  String get falcLblEstNpsCorpus => 'అంచనా NPS నిధి';

  @override
  String get falcLblLumpsumWithdrawal => 'లంప్సమ్ ఉపసంహరణ';

  @override
  String get falcLblAnnuityCorpus => 'యాన్యుటీ నిధి';

  @override
  String get falcLblTotalContribution => 'మొత్తం సహకారం';

  @override
  String get falcLblTotalContributions => 'మొత్తం సహకారాలు';

  @override
  String get falcLblMonthlyBasicDa => 'నెలవారీ బేసిక్ + DA';

  @override
  String get falcLblEmployeeSharePct => 'ఉద్యోగి వాటా (%)';

  @override
  String get falcLblEmployerEpfSharePct => 'యజమాని EPF వాటా (%)';

  @override
  String get falcLblEpfInterestRate => 'EPF వడ్డీ రేటు (%)';

  @override
  String get falcLblEstEpfCorpus => 'అంచనా EPF నిధి';

  @override
  String get falcLblInitialValue => 'ప్రారంభ విలువ';

  @override
  String get falcLblFinalValue => 'తుది విలువ';

  @override
  String get falcLblAmountInvested => 'పెట్టుబడి పెట్టిన మొత్తం';

  @override
  String get falcLblAmountReturned => 'తిరిగి వచ్చిన మొత్తం';

  @override
  String get falcLblNetGainLoss => 'నికర లాభం / నష్టం';

  @override
  String get falcLblInitialCorpus => 'ప్రారంభ నిధి';

  @override
  String get falcLblMonthlyWithdrawal => 'నెలవారీ ఉపసంహరణ';

  @override
  String get falcLblTotalWithdrawn => 'మొత్తం ఉపసంహరించినది';

  @override
  String get falcLblChitValue => 'చిట్ విలువ';

  @override
  String get falcLblAuctionDiscountPct => 'వేలం తగ్గింపు (%)';

  @override
  String get falcLblForemanCommPct => 'ఫోర్‌మ్యాన్ కమిషన్ (%)';

  @override
  String get falcLblEstNetPayout => 'అంచనా నికర చెల్లింపు';

  @override
  String get falcLblAuctionDiscountAmt => 'వేలం తగ్గింపు మొత్తం';

  @override
  String get falcLblForemanCommSep => 'ఫోర్‌మ్యాన్ కమిషన్ (విడిగా చూపబడింది)';

  @override
  String get falcLblEstDividend => 'అంచనా డివిడెండ్';

  @override
  String get falcLblEstMonthlyDivMember =>
      'ప్రతి సభ్యునికి అంచనా నెలవారీ డివిడెండ్';

  @override
  String get falcLblEstNetBenefit => 'అంచనా నికర ప్రయోజనం';

  @override
  String get falcLblGrossAnnualSalary => 'స్థూల వార్షిక జీతం';

  @override
  String get falcLblEligibleViaDed => 'అర్హమైన VI-A మినహాయింపులు (పాత)';

  @override
  String get falcLblTotalTaxLiability => 'మొత్తం పన్ను బాధ్యత';

  @override
  String get falcLblStandardDeduction => 'స్టాండర్డ్ డిడక్షన్';

  @override
  String get falcLblSlabTaxBefore87A => 'స్లాబ్ పన్ను (87A రాయితీకి ముందు)';

  @override
  String get falcLblSection87ARebate => 'సెక్షన్ 87A రాయితీ';

  @override
  String get falcLblHealthEdCess => 'ఆరోగ్య & విద్యా సెస్ (4%)';

  @override
  String get falcLblEffectiveTaxRate => 'ప్రభావవంతమైన పన్ను రేటు';

  @override
  String get falcLblRecommendedRegime => 'సిఫార్సు చేయబడిన విధానం';

  @override
  String get falcLblTaxSaved => 'ఆదా అయిన పన్ను';

  @override
  String get falcLblNewRegimeTax => 'కొత్త విధాన పన్ను';

  @override
  String get falcLblOldRegimeTax => 'పాత విధాన పన్ను';

  @override
  String get falcLblEligibleDed80C => 'అర్హమైన మినహాయింపులు (80C/80D/మొదలైనవి)';

  @override
  String get falcLblGstSlabPct => 'GST స్లాబ్ (%)';

  @override
  String get falcLblCalcMode => 'గణన విధానం';

  @override
  String get falcLblBaseAmtExclGst => 'ప్రాథమిక మొత్తం (GST మినహా)';

  @override
  String get falcLblTotalGst => 'మొత్తం GST';

  @override
  String get falcLblTotalAmtInclGst => 'మొత్తం (GSTతో సహా)';

  @override
  String get falcLblCgstSgstEach => 'CGST / SGST (ఒక్కొక్కటి)';

  @override
  String get falcLblGrossPayment => 'స్థూల చెల్లింపు';

  @override
  String get falcLblApplicableTdsPct => 'వర్తించే TDS (%)';

  @override
  String get falcLblTdsAmount => 'TDS మొత్తం';

  @override
  String get falcLblNetPayment => 'నికర చెల్లింపు';

  @override
  String get falcLblAnnualBasicDa => 'వార్షిక బేసిక్ + DA';

  @override
  String get falcLblAnnualHraReceived => 'అందిన వార్షిక HRA';

  @override
  String get falcLblAnnualRentPaid => 'చెల్లించిన వార్షిక అద్దె';

  @override
  String get falcLblCityTier => 'నగర స్థాయి';

  @override
  String get falcLblExemptHra => 'మినహాయింపు HRA (సెక్షన్ 10(13A))';

  @override
  String get falcLblTaxableHra => 'పన్ను విధించదగిన HRA';

  @override
  String get falcLblRentMinus10Basic => 'చెల్లించిన అద్దె - 10% బేసిక్';

  @override
  String get falcLbl50OfBasic => 'బేసిక్‌లో 50%';

  @override
  String get falcLbl40OfBasic => 'బేసిక్‌లో 40%';

  @override
  String get falcLblAnnualCtc => 'వార్షిక CTC';

  @override
  String get falcLblAnnualEmpEpf => 'వార్షిక ఉద్యోగి EPF';

  @override
  String get falcLblAnnualProfTax => 'వార్షిక వృత్తి పన్ను';

  @override
  String get falcLblEstMonthlyTakeHome => 'అంచనా నెలవారీ టేక్-హోమ్';

  @override
  String get falcLblAnnualTakeHome => 'వార్షిక టేక్-హోమ్';

  @override
  String get falcLblEstAnnualTaxNew => 'అంచనా వార్షిక పన్ను (కొత్తది)';

  @override
  String get falcLblAnnualEpfPlusPt => 'వార్షిక EPF + వృత్తి పన్ను';

  @override
  String get falcLblCurrentMonthlySalary => 'ప్రస్తుత నెలవారీ జీతం';

  @override
  String get falcLblHikePct => 'పెంపు శాతం (%)';

  @override
  String get falcLblRevisedSalary => 'సవరించిన జీతం';

  @override
  String get falcLblIncrementAmount => 'పెంపు మొత్తం';

  @override
  String get falcLblAnnualRevisedCtc => 'వార్షిక సవరించిన CTC';

  @override
  String get falcLblLastBasicDa => 'చివరిగా తీసుకున్న నెలవారీ బేసిక్ + DA';

  @override
  String get falcLblCompletedYears => 'పూర్తి చేసిన సేవా సంవత్సరాలు';

  @override
  String get falcLblEstGratuity => 'అంచనా గ్రాట్యుటీ';

  @override
  String get falcLblEligibilityStatus => 'అర్హత స్థితి';

  @override
  String get falcLblEligible5Plus => 'అర్హులు (5+ సంవత్సరాలు)';

  @override
  String get falcLblNotEligible5 => 'అర్హులు కాదు (< 5 సం.)';

  @override
  String get falcLblMonthlyGrossSalary => 'నెలవారీ స్థూల జీతం';

  @override
  String get falcLblPolicyWorkingDays => 'విధాన పని దినాలు / నెల';

  @override
  String get falcLblUnpaidLeaveDays => 'వేతనం లేని సెలవు రోజులు';

  @override
  String get falcLblLeaveDeduction => 'సెలవు తగ్గింపు';

  @override
  String get falcLblNetSalaryPayable => 'చెల్లించాల్సిన నికర జీతం';

  @override
  String get falcLblPerDayRate => 'రోజువారీ రేటు';

  @override
  String get falcLblCurrentAge => 'ప్రస్తుత వయస్సు';

  @override
  String get falcLblRetirementAge => 'పదవీ విరమణ వయస్సు';

  @override
  String get falcLblExistingRetSavings => 'ప్రస్తుత పదవీ విరమణ పొదుపు';

  @override
  String get falcLblExpRetDurYears => 'అంచనా పదవీ విరమణ వ్యవధి (సం.)';

  @override
  String get falcLblExpAnnualInvRet => 'అంచనా వార్షిక పెట్టుబడి రాబడి (%)';

  @override
  String get falcLblExpAnnualInflation => 'అంచనా వార్షిక ద్రవ్యోల్బణం రేటు (%)';

  @override
  String get falcLblCurrMonthlyLiving => 'ప్రస్తుత నెలవారీ జీవన ఖర్చులు';

  @override
  String get falcLblExpPostRetReturn => 'పదవీ విరమణ తర్వాత అంచనా రాబడి (%)';

  @override
  String get falcLblYearsUntilRet => 'పదవీ విరమణకు మిగిలిన సంవత్సరాలు';

  @override
  String get falcLblEstRetCorpus => 'అంచనా పదవీ విరమణ నిధి';

  @override
  String get falcLblReqRetCorpus => 'అవసరమైన పదవీ విరమణ నిధి';

  @override
  String get falcLblEstInvReturns => 'అంచనా పెట్టుబడి రాబడి';

  @override
  String get falcLblInflAdjRetExp => 'ద్రవ్యోల్బణ-సర్దుబాటు నెలవారీ ఖర్చులు';

  @override
  String get falcLblRetSurplusShortfall => 'పదవీ విరమణ నిధి మిగులు లేదా లోటు';

  @override
  String get falcLblReqMonthlyInv => 'అవసరమైన నెలవారీ పెట్టుబడి';

  @override
  String get falcLblAvailDownPay => 'అందుబాటులో ఉన్న డౌన్ పేమెంట్';

  @override
  String get falcLblHomeLoanRate => 'హోమ్ లోన్ రేటు (%)';

  @override
  String get falcLblAffordableHomePrice => 'కొనుగోలు చేయగల ఇంటి ధర';

  @override
  String get falcLblMaxHomeLoan => 'గరిష్ట హోమ్ లోన్';

  @override
  String get falcLblMaxMonthlyEmi45 => 'గరిష్ట నెలవారీ EMI (45%)';

  @override
  String get falcLblCashBankBal => 'నగదు & బ్యాంక్ నిల్వలు';

  @override
  String get falcLblSavingsInvestments => 'పొదుపు & పెట్టుబడులు';

  @override
  String get falcLblPropertyAssets => 'ఆస్తి & ఆస్తులు';

  @override
  String get falcLblOutstandingLoans => 'బకాయి రుణాలు';

  @override
  String get falcLblOtherLiabilities => 'ఇతర బాధ్యతలు';

  @override
  String get falcLblTotalAssets => 'మొత్తం ఆస్తులు';

  @override
  String get falcLblTotalLiabilities => 'మొత్తం బాధ్యతలు';

  @override
  String get falcLblUnallocatedBal => 'కేటాయించని / నిల్వ';

  @override
  String get falcLblTotalAllocated => 'మొత్తం కేటాయించినది';

  @override
  String get falcLblSavingsRate => 'పొదుపు రేటు';

  @override
  String get falcLblPurchaseName => 'కొనుగోలు పేరు';

  @override
  String get falcLblPurchaseAmount => 'కొనుగోలు మొత్తం';

  @override
  String get falcLblAvailLiquidBal => 'అందుబాటులో ఉన్న లిక్విడ్ నిల్వ';

  @override
  String get falcLblExpConfIncome30 =>
      'అంచనా ఖచ్చితమైన ఆదాయం — తదుపరి 30 రోజులు';

  @override
  String get falcLblUpcomingBills30 => 'రాబోయే బిల్లులు — తదుపరి 30 రోజులు';

  @override
  String get falcLblExistingEmis30 => 'ప్రస్తుత EMIలు — తదుపరి 30 రోజులు';

  @override
  String get falcLblPlannedSavings30 =>
      'ప్రణాళికాబద్ధమైన పొదుపు — తదుపరి 30 రోజులు';

  @override
  String get falcLblEmergencyReserve => 'అత్యవసర నిధి';

  @override
  String get falcLblEmiDownPayment => 'EMI డౌన్ పేమెంట్';

  @override
  String get falcLblEmiAnnualRate => 'EMI వార్షిక రేటు (%)';

  @override
  String get falcLblEmiTenureMonths => 'EMI కాలపరిమితి (నెలలు)';

  @override
  String get falcLblAvailBalBefore => 'కొనుగోలుకు ముందు అందుబాటులో ఉన్న నిల్వ';

  @override
  String get falcLblImmPurchasePay => 'తక్షణ కొనుగోలు చెల్లింపు';

  @override
  String get falcLblTotalLoanInterest => 'మొత్తం రుణ వడ్డీ';

  @override
  String get falcLblTotalPurchaseCost => 'మొత్తం కొనుగోలు ఖర్చు';

  @override
  String get falcLblSavingsImpact => 'పొదుపు ప్రభావం';

  @override
  String get falcLblReserveImpact => 'అత్యవసర నిధి ప్రభావం';

  @override
  String get falcLblRemainingAvailCash => 'మిగిలిన అందుబాటులో ఉన్న నగదు';

  @override
  String get falcLblBetterValue => 'మెరుగైన విలువ';

  @override
  String get falcLblOptionA => 'ఎంపిక A';

  @override
  String get falcLblOptionB => 'ఎంపిక B';

  @override
  String get falcLblEqualValue => 'సమాన విలువ';

  @override
  String get falcLblNotCalculated => 'లెక్కించబడలేదు';

  @override
  String get falcLblOptionAPrice => 'ఎంపిక A ధర';

  @override
  String get falcLblOptionAQty => 'ఎంపిక A పరిమాణం / బరువు';

  @override
  String get falcLblOptionBPrice => 'ఎంపిక B ధర';

  @override
  String get falcLblOptionBQty => 'ఎంపిక B పరిమాణం / బరువు';

  @override
  String get falcLblOptionAUnitPrice => 'ఎంపిక A యూనిట్ ధర';

  @override
  String get falcLblOptionBUnitPrice => 'ఎంపిక B యూనిట్ ధర';

  @override
  String get falcLblApplianceWatts => 'ఉపకరణ శక్తి (వాట్స్)';

  @override
  String get falcLblUsageHoursDay => 'వినియోగ గంటలు / రోజు';

  @override
  String get falcLblElecTariffKwh => 'విద్యుత్ టారిఫ్ / kWh';

  @override
  String get falcLblMonthlyElecCost => 'నెలవారీ విద్యుత్ ఖర్చు';

  @override
  String get falcLblDailyUnitsKwh => 'రోజువారీ యూనిట్లు (kWh)';

  @override
  String get falcLblDailyCost => 'రోజువారీ ఖర్చు';

  @override
  String get falcLblAnnualCost => 'వార్షిక ఖర్చు';

  @override
  String get falcLblDailyTravelKm => 'రోజువారీ ప్రయాణ దూరం (కి.మీ)';

  @override
  String get falcLblFuelEfficiency => 'మైలేజ్ (కి.మీ/లీటర్)';

  @override
  String get falcLblPricePerLitre => 'లీటర్ ధర';

  @override
  String get falcLblCommutingDays => 'నెలకు ప్రయాణ రోజులు';

  @override
  String get falcLblMonthlyFuelCost => 'నెలవారీ ఇంధన ఖర్చు';

  @override
  String get falcLblDailyFuelCost => 'రోజువారీ ఇంధన ఖర్చు';

  @override
  String get falcLblAnnualFuelCost => 'వార్షిక ఇంధన ఖర్చు';

  @override
  String get falcLblMonthlyFuelCons => 'నెలవారీ ఇంధన వినియోగం';

  @override
  String get falcLblValuePercentage => 'విలువ / శాతం';

  @override
  String get falcLblBaseTotalValue => 'ఆధార / మొత్తం విలువ';

  @override
  String get falcLblOriginalPrice => 'అసలు ధర';

  @override
  String get falcLblDiscountPct => 'తగ్గింపు (%)';

  @override
  String get falcLblFinalPrice => 'తుది ధర';

  @override
  String get falcLblYouSave => 'మీరు ఆదా చేసేది';

  @override
  String get falcLblGoldWeightGrams => 'బంగారం బరువు (గ్రాములు)';

  @override
  String get falcLblGoldPriceGram => 'గ్రాము బంగారం ధర';

  @override
  String get falcLblMakingChargesType => 'తయారీ ఛార్జీల రకం';

  @override
  String get falcLblMakingCharges => 'తయారీ ఛార్జీలు';

  @override
  String get falcLblWastagePct => 'వేస్టేజ్ (%)';

  @override
  String get falcLblGoldValue => 'బంగారం విలువ';

  @override
  String get falcLblWastageAmount => 'వేస్టేజ్ మొత్తం';

  @override
  String get falcLblFinalPurchasePrice => 'తుది కొనుగోలు ధర';

  @override
  String get falcLblFromCurrency => 'నుండి కరెన్సీ';

  @override
  String get falcLblToCurrency => 'కు కరెన్సీ';

  @override
  String get falcLblExchangeRate => 'మారకపు రేటు';

  @override
  String falcLblConvertedCur(String cur) {
    return 'మార్చబడినది ($cur)';
  }

  @override
  String falcLblManualExRate(String cur) {
    return 'మాన్యువల్ మారకపు రేటు (1 $cur)';
  }

  @override
  String get falcExpReducingEmi =>
      'తగ్గుతున్న నిల్వ నెలవారీ చక్రవడ్డీ EMI సూత్రం.';

  @override
  String get falcExpStdLoanInterest =>
      'ప్రామాణిక నెలవారీ తగ్గుతున్న నిల్వ రుణ వడ్డీ గణన.';

  @override
  String get falcExpPrepayment =>
      'ఎటువంటి పెనాల్టీ లేకుండా నిరంతర అదనపు నెలవారీ అసలు చెల్లింపును ఊహిస్తుంది.';

  @override
  String get falcExpLoanComp =>
      'రెండు తగ్గుతున్న నిల్వ రుణ ఆఫర్లలో మొత్తం తిరిగి చెల్లింపులను పోలుస్తుంది.';

  @override
  String get falcExpEmiAssump =>
      'అంచనా తగ్గుతున్న నిల్వ EMI. వాస్తవ రుణదాత ఛార్జీలు, రేటు మార్పులు మారవచ్చు.';

  @override
  String get falcExpMarketMonthly =>
      'మార్కెట్-లింక్డ్ రాబడి అంచనా మాత్రమే, హామీ లేదు; నెలవారీ చక్రవడ్డీ.';

  @override
  String get falcExpMarketAnnual =>
      'వార్షిక చక్రవడ్డీని ఊహించి మార్కెట్-లింక్డ్ రాబడి అంచనా వేయబడింది.';

  @override
  String get falcExpFdReturns =>
      'పన్నులకు ముందు అంచనా ఫిక్స్‌డ్ డిపాజిట్ రాబడి.';

  @override
  String get falcExpRdModel =>
      'భారతీయ బ్యాంక్ RD ప్రామాణిక త్రైమాసిక చక్రవడ్డీ నమూనా.';

  @override
  String get falcExpPpfLaw =>
      'గరిష్టంగా ₹1,50,000/సంవత్సరం PPF పరిమితి వర్తిస్తుంది; భారతీయ చట్టం ప్రకారం EEE పన్ను మినహాయింపు.';

  @override
  String get falcExpNpsRule =>
      'మార్కెట్-లింక్డ్ NPS అంచనా; 60 ఏళ్ల వయస్సులో కనీసం 40% యాన్యుటీ కేటాయింపు.';

  @override
  String get falcExpEpfNote =>
      'ఉదాహరణ EPF అంచనా మాత్రమే, అధికారిక EPFO నివేదిక కాదు.';

  @override
  String get falcExpBudget =>
      'నెలవారీ ఆదాయానికి అనుగుణంగా కేటాయించిన అవసరాలు, కోరికలు మరియు పొదుపులను పోలుస్తుంది.';

  @override
  String get falcExpPriceComp =>
      'రెండు ఎంపికలలో యూనిట్ ధర (గ్రాము, మి.లీ, పీస్ మొదలైనవి) పోలుస్తుంది.';

  @override
  String get falcExpElec => 'నెలకు 30 రోజుల్లో 1 kWh = 1,000 వాట్-గంటలు.';

  @override
  String get falcExpFuel =>
      'స్థిరమైన ఇంధన ధర, ప్రయాణ దూరం మరియు వాహన మైలేజ్‌ను ఊహిస్తుంది.';

  @override
  String get falcExpPct => 'ప్రామాణిక ద్విముఖ శాతం గణన.';

  @override
  String get falcExpGold =>
      'తయారీ ఛార్జీలు ఎంచుకున్న స్థిర లేదా శాతం పద్ధతిలో లెక్కించబడతాయి. వేస్టేజ్ బంగారం విలువలో శాతం; బంగారం విలువ + తయారీ + వేస్టేజ్‌పై GST వర్తిస్తుంది.';

  @override
  String get falcExpCurrency =>
      'మాన్యువల్ మారకపు రేటు మోడ్ (లైవ్ FX ఫీడ్ లేదు; రేటు వినియోగదారు ఇచ్చినది).';

  @override
  String get falcExpSimNote =>
      'సిమ్యులేషన్ మాత్రమే — నిజమైన లావాదేవీలు లేవు. EMI దృశ్యం 30 రోజుల్లో ఒక వాయిదాను ఊహిస్తుంది. 30-రోజుల నిల్వ ప్రణాళిక పొదుపును ఒకసారి తీసివేస్తుంది.';

  @override
  String get falcExpRetirementNote =>
      'అంచనా రాబడికి హామీ లేదు. పెట్టుబడులు నెలాఖరులో చేయబడతాయి. ద్రవ్యోల్బణంతో పెరిగే నెలవారీ ఉపసంహరణలను ఊహిస్తుంది. పన్ను మరియు రుసుములు మినహాయించబడ్డాయి.';

  @override
  String falcExpTaxCompare(String fy) {
    return 'ధృవీకరించబడిన భారత పన్ను స్లాబ్‌లను ఉపయోగించి $fy కోసం పక్కపక్కనే పోలిక.';
  }

  @override
  String falcExpTaxSlabs(String fy) {
    return '$fy కోసం ధృవీకరించబడిన భారత ఆదాయపు పన్ను స్లాబ్‌లను ఉపయోగించి లెక్కించబడింది.';
  }

  @override
  String falcExpSalaryTax(String fy) {
    return 'కొత్త పన్ను విధానం ($fy) క్రింద ఉద్యోగి EPF మరియు వృత్తి పన్ను తీసివేసి అంచనా వేయబడింది.';
  }

  @override
  String falcExpDiscountPct(String pct) {
    return 'అసలు MRP పై $pct% తగ్గింపు వర్తిస్తుంది.';
  }

  @override
  String falcExpGstMode(String rate, String mode) {
    return 'విధానం: $rate% GST వద్ద $mode.';
  }

  @override
  String falcExpLeavePolicy(String days) {
    return 'కంపెనీ విధానం (నెలకు $days పని దినాలు) ప్రకారం లెక్కించబడింది.';
  }

  @override
  String falcExpCompoundN(String n) {
    return 'A = P × (1 + r/n)^(n×t), ఇక్కడ n = $n చక్రవడ్డీ కాలాలు/సంవత్సరం.';
  }

  @override
  String falcExpFoirPct(String pct) {
    return 'ప్రస్తుత EMIల తర్వాత $pct% FOIR నిష్పత్తిని ఊహిస్తుంది.';
  }

  @override
  String get falcExpHomeAffordFoir =>
      'స్థూల నెలవారీ ఆదాయంలో 45% వరకు హోమ్ లోన్ EMI కోసం కేటాయిస్తుంది.';

  @override
  String get falcExpHraRule =>
      'పాత పన్ను విధానంలో 3 చట్టబద్ధమైన షరతులలో కనిష్టంగా HRA మినహాయింపు వర్తిస్తుంది.';

  @override
  String get falcExpGratuityFormula =>
      'గ్రాట్యుటీ చట్టం సూత్రం: (చివరి బేసిక్ + DA) × (15/26) × పూర్తి సంవత్సరాలు (5+ సం. అవసరం).';

  @override
  String get falcExpTdsNote =>
      'తగిన పన్ను రేటును నమోదు చేయండి; సెక్షన్ పరిమితులు, PAN నియమాలు స్వయంచాలకంగా తనిఖీ చేయబడవు.';

  @override
  String get falcExpCcMinPay =>
      'చెల్లింపు అనేది స్టేట్‌మెంట్ నిల్వ శాతంలో లేదా కనీస మొత్తంలో ఏది ఎక్కువైతే అది. కొత్త కొనుగోళ్లు చేర్చబడలేదు.';

  @override
  String get falcExpSwpNote =>
      'మార్కెట్-లింక్డ్ రాబడి అంచనా; నెలాఖరులో ఉపసంహరణలు జరుగుతాయి.';

  @override
  String get falcExpChitNote =>
      'సరళీకృత అంచనా: నమోదు చేసిన నెలవారీ డివిడెండ్‌ను పూర్తి కాలంతో గుణించి వేలం తగ్గింపు తర్వాత చిట్ చెల్లింపుకు కలుపుతారు. ఫోర్‌మ్యాన్ కమిషన్ విడిగా చూపబడింది.';

  @override
  String get falcExpCagrFormula =>
      'CAGR = (తుది / ప్రారంభ)^(1 / సంవత్సరాలు) - 1.';

  @override
  String get falcExpRoiFormula =>
      'ROI = ((తుది విలువ - ప్రారంభ పెట్టుబడి) / ప్రారంభ పెట్టుబడి) × 100.';

  @override
  String get falcExpNetWorthFormula =>
      'నికర విలువ = మొత్తం ఆస్తులు - మొత్తం బాధ్యతలు.';

  @override
  String get falcExpDtiFormula =>
      'DTI = (మొత్తం నెలవారీ రుణ బాధ్యతలు / స్థూల నెలవారీ ఆదాయం) × 100.';

  @override
  String get tradingDocsHeroTitle => 'సోషల్ ట్రేడింగ్ & వెల్త్ అకాడమీ';

  @override
  String get tradingDocsHeroMainValue => '4 మాస్టరీ అకాడమీలు';

  @override
  String get tradingDocsHeroSubtitle =>
      'స్టాక్ ట్రేడింగ్, ఆటోమేటెడ్ పెట్టుబడులు, మ్యూచువల్ ఫండ్లు లేదా సురక్షిత సావరిన్ గోల్డ్ బాండ్లలో నైపుణ్యం సాధించండి';

  @override
  String get tradingDocsBadgeCampus => 'ఇంటిగ్రేటెడ్ వెల్త్ క్యాంపస్';

  @override
  String get tradingDocsChipModulesLabel => 'కోర్సు మాడ్యూల్స్';

  @override
  String get tradingDocsChipModulesValue => '25 పాఠాలు';

  @override
  String get tradingDocsChipSandboxLabel => 'ట్రేడింగ్ శాండ్‌బాక్స్';

  @override
  String get tradingDocsChipSandboxValue => 'రియల్‌టైమ్ పేపర్';

  @override
  String get tradingDocsChipCertLabel => 'సర్టిఫికేషన్';

  @override
  String get tradingDocsChipCertValue => 'SEBI అనుగుణంగా';

  @override
  String get tradingDocsBannerTitle => 'సోషల్ ట్రేడింగ్ & ఫైనాన్స్ అకాడమీలు';

  @override
  String get tradingDocsBannerSubtitle =>
      'ఈరోజే మీ ఆర్థిక అభ్యాస ప్రయాణాన్ని ప్రారంభించండి. సులభమైన, దశలవారీ పాఠాలతో స్టాక్ ట్రేడింగ్, ఆటోమేటెడ్ పెట్టుబడులు, మ్యూచువల్ ఫండ్లు లేదా సురక్షిత గోల్డ్ బాండ్లలో నైపుణ్యం సాధించడానికి దిగువన ఉన్న కోర్సును ఎంచుకోండి.';

  @override
  String get tradingDocsCourse1Title => 'ఎంటర్‌ప్రైజ్ ట్రేడింగ్ అకాడమీ';

  @override
  String get tradingDocsCourse1Badge => 'స్టాక్ ట్రేడింగ్';

  @override
  String get tradingDocsCourse1Desc =>
      'స్టాక్ చార్ట్‌లను చదవడం, కంపెనీ ఆర్థిక వివరాలను విశ్లేషించడం మరియు సులభమైన ట్రేడింగ్ వ్యూహాలను నేర్చుకోవడానికి 25 పాఠాల పూర్తి కోర్సు.';

  @override
  String get tradingDocsCourse2Title => 'SIP వెల్త్ బిల్డర్';

  @override
  String get tradingDocsCourse2Badge => 'SIP & చక్రవడ్డీ';

  @override
  String get tradingDocsCourse2Desc =>
      'క్రమబద్ధమైన ప్రణాళికలను ఎలా సెటప్ చేయాలో, నెలవారీ పొదుపును ఆటోమేటిక్‌గా ఎలా పెంచుకోవాలో మరియు లక్ష్యాలను చేరుకోవడానికి చక్రవడ్డీని ఎలా ఉపయోగించాలో తెలుసుకోండి.';

  @override
  String get tradingDocsCourse3Title => 'మ్యూచువల్ ఫండ్స్ మాస్టర్‌క్లాస్';

  @override
  String get tradingDocsCourse3Badge => 'మ్యూచువల్ ఫండ్లు';

  @override
  String get tradingDocsCourse3Desc =>
      'ఉత్తమ పనితీరు గల ఫండ్లను ఎంచుకోవడం, ఇండెక్స్ ఫండ్లను అర్థం చేసుకోవడం మరియు పెట్టుబడి రుసుములను తగ్గించడంపై సులభమైన మాస్టర్‌క్లాస్.';

  @override
  String get tradingDocsCourse4Title => 'ప్రత్యామ్నాయ ఆస్తులు & రుణం';

  @override
  String get tradingDocsCourse4Badge => 'గోల్డ్ & సురక్షిత బాండ్లు';

  @override
  String get tradingDocsCourse4Desc =>
      'సురక్షిత ప్రభుత్వ పథకాలు, గోల్డ్ బాండ్లు మరియు అద్దె రియల్ ఎస్టేట్ నుండి స్థిరమైన రాబడిని పొందడానికి ప్రొఫెషనల్ గైడ్.';

  @override
  String get tradingDocsCourse5Title => 'క్రిప్టో & Web3 ముఖ్య అంశాలు';

  @override
  String get tradingDocsCourse5Badge => 'క్రిప్టో & WEB3';

  @override
  String get tradingDocsCourse5Desc =>
      'స్మార్ట్ కాంట్రాక్టులు, వికేంద్రీకృత ఎక్స్ఛేంజీలు మరియు భారతీయ క్రిప్టో పన్ను నియమాలను వివరించే 25 పాఠాల ఆచరణాత్మక కోర్సు.';

  @override
  String get tradingDocsCourse6Title => 'బిట్‌కాయిన్ మాస్టర్‌క్లాస్';

  @override
  String get tradingDocsCourse6Badge => 'బిట్‌కాయిన్ హార్డ్ మనీ';

  @override
  String get tradingDocsCourse6Desc =>
      'బిట్‌కాయిన్ మైనింగ్, 21M హార్డ్ క్యాప్ మరియు కోల్డ్ స్టోరేజ్ వాలెట్లను వివరించే 25 పాఠాల ప్రొఫెషనల్ పాఠ్యాంశం.';

  @override
  String get tradingDocsLaunchTrack => 'లెర్నింగ్ ట్రాక్ ప్రారంభించండి';

  @override
  String get partnerLaunchTitle => 'పార్ట్‌నర్ లాంచ్ డెస్క్ (PLD)';

  @override
  String get partnerLaunchComingSoon => 'త్వరలో వస్తోంది';

  @override
  String get partnerLaunchStayTuned =>
      'వేచి ఉండండి! అద్భుతమైనది త్వరలో రాబోతోంది.';

  @override
  String get partnerLaunchRocketSemantic =>
      'మేఘాల నుండి ఎగురుతున్న ఆకుపచ్చ రాకెట్';

  @override
  String get falcLblAnnualInterestRate => 'వార్షిక వడ్డీ రేటు (%)';

  @override
  String get falcLblAnnualRate => 'వార్షిక రేటు (%)';

  @override
  String get falcLblInterestRatePaPct => 'వడ్డీ రేటు (% సం.)';

  @override
  String get falcLblInterestRate => 'వడ్డీ రేటు';

  @override
  String get falcLblCagrPct => 'CAGR %';

  @override
  String get falcLblRoiPct => 'ROI %';

  @override
  String get falcLblCompoundInterest => 'చక్రవడ్డీ';

  @override
  String get falcLblSimpleInterest => 'సాధారణ వడ్డీ';

  @override
  String get falcLblEstMarketReturns => 'అంచనా మార్కెట్ రాబడి';

  @override
  String get falcLblEstMaturityValue => 'అంచనా మెచ్యూరిటీ విలువ';

  @override
  String get falcLblEstMonthlyPayment => 'అంచనా నెలవారీ చెల్లింపు';

  @override
  String get falcLblExistingEmis => 'ప్రస్తుత EMIలు';

  @override
  String get falcLblFinancialYear => 'ఆర్థిక సంవత్సరం';

  @override
  String get falcLblGrossAnnualIncome => 'స్థూల వార్షిక ఆదాయం';

  @override
  String get falcLblGstPct => 'GST (%)';

  @override
  String get falcLblGstExclusive => 'GST మినహా';

  @override
  String get falcLblGstInclusive => 'GST సహా';

  @override
  String get falcLblInvestedAmount => 'పెట్టుబడి పెట్టిన మొత్తం';

  @override
  String get falcLblMonthlyContribution => 'నెలవారీ సహకారం';

  @override
  String get falcLblMonthlyNetIncome => 'నెలవారీ నికర ఆదాయం';

  @override
  String get falcLblNetWorth => 'నికర విలువ';

  @override
  String get falcLblNewRegime => 'కొత్త విధానం';

  @override
  String get falcLblOldRegime => 'పాత విధానం';

  @override
  String get falcLblOutstandingBalance => 'బాకీ ఉన్న బ్యాలెన్స్';

  @override
  String get falcLblPaymentMethod => 'చెల్లింపు విధానం';

  @override
  String get falcLblProjBalAfter30 => '30 రోజుల తర్వాత అంచనా బ్యాలెన్స్';

  @override
  String get falcLblRemainingBalance => 'మిగిలిన బ్యాలెన్స్';

  @override
  String get falcLblTaxAmount => 'పన్ను మొత్తం';

  @override
  String get falcLblTaxRegime => 'పన్ను విధానం';

  @override
  String get falcLblTaxableIncome => 'పన్ను విధించదగిన ఆదాయం';

  @override
  String get falcLblTotalAmount => 'మొత్తం';

  @override
  String get falcLblTotalGrowth => 'మొత్తం వృద్ధి';

  @override
  String get falcLblTotalInterestEarned => 'సంపాదించిన మొత్తం వడ్డీ';

  @override
  String get falcLblTotalSavings => 'మొత్తం పొదుపు';

  @override
  String get falcLblYearsToRetirement => 'పదవీ విరమణకు సంవత్సరాలు';

  @override
  String get falcOptDeductedFromLoanAmt => 'రుణ మొత్తం నుండి తగ్గించబడింది';

  @override
  String get falcOptChargesPaidSep => 'ఛార్జీలు విడిగా చెల్లించబడతాయి';

  @override
  String get falcExpAnnualDedExceedCtc =>
      'వార్షిక తగ్గింపులు వార్షిక CTC కంటే ఎక్కువగా ఉన్నాయి.';

  @override
  String get falcExpChargesExceedLoan =>
      'ఛార్జీలు రుణ మొత్తం కంటే ఎక్కువగా ఉన్నాయి.';

  @override
  String get falcExpDiscountsExceedOrig =>
      'డిస్కౌంట్ అసలు ధర కంటే ఎక్కువగా ఉండకూడదు.';

  @override
  String get falcExpMinPayNoCover =>
      'కనీస చెల్లింపు వడ్డీని కవర్ చేయదు; బ్యాలెన్స్ తగ్గదు.';

  @override
  String get falcExpMonthlyPayExceedInt =>
      'నెలవారీ చెల్లింపు మొదటి నెల వడ్డీ కంటే ఎక్కువగా ఉండాలి.';

  @override
  String get falcExpRetireGtCurrent =>
      'పదవీ విరమణ వయస్సు ప్రస్తుత వయస్సు కంటే ఎక్కువగా ఉండాలి.';

  @override
  String get falcExpClearWithin100Yrs =>
      'ఈ చెల్లింపు 100 సంవత్సరాలలో బ్యాలెన్స్‌ను తీర్చదు.';

  @override
  String get falcExpUnpaidExceedWorking =>
      'వేతనం లేని సెలవు రోజులు నెలవారీ పని దినాల కంటే ఎక్కువగా ఉండకూడదు.';

  @override
  String get falcExpEpfConstBasic =>
      'స్థిరమైన బేసిక్ జీతం మరియు EPFO ప్రకటించిన వార్షిక వడ్డీ రేటును పరిగణిస్తుంది.';

  @override
  String get falcExpConstAprNoFees =>
      'స్థిర APR, కొత్త కొనుగోళ్లు లేదా ఆలస్య రుసుములు లేవు.';

  @override
  String get falcExpDirectHike =>
      'ప్రస్తుత నెలవారీ/వార్షిక జీతంపై నేరుగా శాతం పెంపు.';

  @override
  String get falcExpEstActualDiffer =>
      'అంచనా ఫలితం; అసలు నిబంధనలు మరియు రౌండింగ్ భిన్నంగా ఉండవచ్చు.';

  @override
  String get falcExpGrowthVary => 'ఉదాహరణ వృద్ధి అంచనా. అసలు రాబడులు మారవచ్చు.';

  @override
  String get falcExpNpsVerify =>
      'ఉదాహరణ NPS గణన. వర్తించే NPS నియమాలను ధృవీకరించండి.';

  @override
  String get falcExpProcFeeTax =>
      'ప్రాసెসিং ఫీజుపై మాత్రమే పన్ను వర్తిస్తుంది. ఇతర ఛార్జీలు నమోదు చేసిన విధంగా జతచేయబడతాయి; రుణదాతను బట్టి వాటి పన్ను విధానం మారవచ్చు.';

  @override
  String get falcExpUtilExceed100 =>
      'బ్యాలెన్స్ కేటాయించిన పరిమితిని మించితే వినియోగం 100% కంటే ఎక్కువ కావచ్చు.';

  @override
  String falcExpFdCompoundedN(String n) {
    return 'ఫిక్స్‌డ్ డిపాజిట్ రాబడులు సంవత్సరానికి $n సార్లు చక్రవడ్డీ అవుతాయి (వర్తిస్తే TDSకి ముందు).';
  }

  @override
  String get finProCancel => 'రద్దు చేయండి';

  @override
  String get finProSend => 'పంపండి';

  @override
  String get finProIcaiTitle => 'ICAI సభ్యత్వ ఆధారాలను ధృవీకరించండి';

  @override
  String get finProIcaiSubtitle =>
      'సంస్థాగత CA గుర్తింపు కోసం మీ అధికారిక సభ్యత్వ రికార్డులను సమర్పించండి.';

  @override
  String get finProIcaiSubmittedMsg =>
      'సంస్థాగత ధృవీకరణ కోసం ICAI ఆధారాలు విజయవంతంగా సమర్పించబడ్డాయి.';

  @override
  String get finProIcaiFullName => 'CA పూర్తి పేరు';

  @override
  String get finProIcaiFullNameHint => 'ఉదా. CA రాజేష్ శర్మ';

  @override
  String get finProIcaiFirmName => 'సంస్థ / ప్రాక్టీస్ పేరు';

  @override
  String get finProIcaiFirmNameHint => 'ఉదా. శర్మ & అసోసియేట్స్ LLP';

  @override
  String get finProIcaiMembershipNo => 'ICAI సభ్యత్వ / రిజిస్ట్రేషన్ నం.';

  @override
  String get finProIcaiEmail => 'వృత్తిపరమైన ఇమెయిల్';

  @override
  String get finProIcaiCopLabel => 'ప్రాక్టీస్ సర్టిફिकेट్ (COP)';

  @override
  String get finProIcaiDesignationLabel => 'సభ్యుని హోదా';

  @override
  String get finProIcaiChapterLabel => 'ICAI ప్రాంతీಯ కౌన్సిల్ చాప్టర్';

  @override
  String get finProIcaiAddressLabel => 'వృత్తిపరమైన కార్యాలయ చిరునాमा';

  @override
  String get finProIcaiAddressHint =>
      'నమోదిత ప్రాక్టీస్ చిరునాमा, నగరం, రాష్ట్రం మరియు పిన్‌కోడ్ నమోదు చేయండి...';

  @override
  String get finProIcaiSubmitShort => 'ధృవీకరణను సమర్పించండి';

  @override
  String get finProIcaiSubmitFull => 'ICAI ధృవీకరణ కోసం సమర్పించండి';

  @override
  String get finProCopActive => 'క్రియాశీలం';

  @override
  String get finProCopInactive => 'నిష్క్రియం';

  @override
  String get finProCopApplied => 'దరఖాస్తు చేయబడింది';

  @override
  String get finProCopUnderRenewal => 'పునరుద్ధరణలో ఉంది';

  @override
  String get finProDesigAca => 'అసోసియేట్ సభ్యుడు (ACA)';

  @override
  String get finProDesigFca => 'ఫెలో సభ్యుడు (FCA)';

  @override
  String get finProErrFullName => 'దయచేసి మీ CA పూర్తి పేరును నమోదు చేయండి.';

  @override
  String get finProErrRegNo =>
      'దయచేసి చెల్లుబాటు అయ్యే 6-అంకెల ICAI సభ్యత్వ / రిజిస్ట్రేషన్ నంబర్‌ను నమోదు చేయండి.';

  @override
  String get finProErrFirmName =>
      'దయచేసి మీ సంస్థ / ప్రాక్టీస్ పేరును నమోదు చేయండి.';

  @override
  String get finProErrProfEmail =>
      'దయచేసి చెల్లుబాటు అయ్యే అధికారిక వృత్తిపరమైన ఇమెయిల్‌ను నమోదు చేయండి.';

  @override
  String get finProRegisterClientTitle =>
      'కొత్త పన్ను చెల్లింపుదారు క్లయింట్‌ను నమోదు చేయండి';

  @override
  String get finProTaxpayerFullName => 'పన్ను చెల్లింపుదారు పూర్తి పేరు';

  @override
  String get finProEmailAddressUpper => 'ఇమెయిల్ చిరునామా';

  @override
  String get finProTaxRegimeUpper => 'పన్ను విధానం';

  @override
  String get finProNewTaxRegime => 'కొత్త పన్ను విధానం';

  @override
  String get finProOldTaxRegime => 'పాత పన్ను విధానం';

  @override
  String get finProEstAnnualIncome => 'అంచనా వార్షిక ఆదాయం (₹)';

  @override
  String get finProRegisterClientBtn => 'క్లయింట్‌ను నమోదు చేయండి';

  @override
  String get finProRequestDocTitle =>
      'పన్ను చెల్లింపుదారు నుండి పత్రాన్ని అభ్యర్థించండి';

  @override
  String get finProSelectClientUpper => 'క్లయింట్‌ను ఎంచుకోండి';

  @override
  String get finProSelectClientPlaceholder => 'క్లయింట్‌ను ఎంచుకోండి...';

  @override
  String get finProRequestTitleUpper => 'అభ్యర్థన శీర్షిక';

  @override
  String get finProRequestTitleHint => 'ఉదా. Form 16 Q4, Q1 GST లెడ్జర్...';

  @override
  String get finProDescInstructionsUpper => 'వివరణ / సూచనలు';

  @override
  String get finProDescInstructionsHint =>
      'దయచేసి క్లయింట్ కోసం సూచనలను వివరించండి...';

  @override
  String get finProDocCategoryUpper => 'పత్రం వర్గం';

  @override
  String get finProPriorityUpper => 'ప్రాధాన్యత';

  @override
  String get finProPriorityLow => 'తక్కువ';

  @override
  String get finProPriorityMedium => 'మధ్యస్థం';

  @override
  String get finProPriorityHigh => 'అధికం';

  @override
  String get finProPriorityCritical => 'క్లిష్టమైనది';

  @override
  String get finProDocRequestIssued =>
      'పత్ర అభ్యర్థన విజయవంతంగా జారీ చేయబడింది.';

  @override
  String get finProIssueRequestBtn => 'అభ్యర్థనను జారీ చేయండి';

  @override
  String get finProVerifyInvoiceHeader => 'విక్రేత ఇన్‌వాయిస్‌ను ధృవీకరించండి';

  @override
  String get finProVendorGstin => 'విక్రేత GSTIN';

  @override
  String get finProVendorName => 'విక్రేత పేరు';

  @override
  String get finProInvoiceTotalInr => 'ఇన్‌వాయిస్ మొత్తం (INR)';

  @override
  String get finProGstRatePct => 'GST రేటు %';

  @override
  String get finProMatchGstr2b => 'GSTR-2B సరిపోల్చండి';

  @override
  String get finProSettleReconciliationBtn => 'సయోధ్య స్థితిని పరిష్కరించండి';

  @override
  String get finProInviteTeamTitle => 'కొత్త బృంద సభ్యుడిని ఆహ్వానించండి';

  @override
  String get finProEmailMailIdUpper => 'ఇమెయిల్ చిరునామా (మెయిల్ ఐడి)';

  @override
  String get finProProposedRoleUpper => 'ప్రతిపాదిత పాత్ర / హోదా';

  @override
  String get finProSendInvitationBtn => 'ఆహ్వానాన్ని పంపండి';

  @override
  String get finProErrValidEmail =>
      'దయచేసి చెల్లుబాటు అయ్యే ఇమెయిల్ చిరునామాను నమోదు చేయండి.';

  @override
  String finProInvitationSentTo(String email) {
    return '$email కు ఆహ్వానం పంపబడింది';
  }

  @override
  String get finProAssignTaskTitle => 'ప్రాక్టీస్ ఆపరేషన్ పనిని కేటాయించండి';

  @override
  String get finProOwnerEmailLabel =>
      'వ్యాపార యజమాని ఇమెయిల్ (సింక్ & నోటిఫికేషన్ కోసం) *';

  @override
  String get finProTaskDescTitleUpper => 'పని వివరణ శీర్షిక';

  @override
  String get finProTaskDescHint =>
      'రిటర్న్ డ్రాఫ్ట్ చేయండి, పెట్టుబడి మినహాయింపులను ధృవీకరించండి...';

  @override
  String get finProDueDateUpper => 'గడువు తేదీ';

  @override
  String get finProRequireDocUpload => 'క్లయింట్ నుండి పత్రం అప్‌లోడ్ అవసరం';

  @override
  String get finProAssignTaskBtn => 'పనిని కేటాయించండి';

  @override
  String finProTaskAssignedNamed(String title, String client) {
    return '\"$title\" ఆపరేషన్ పని $client కు విజయవంతంగా కేటాయించబడింది.';
  }

  @override
  String finProTaskAssignedGeneric(String client) {
    return 'ఆపరేషన్ పని $client కు విజయవంతంగా కేటాయించబడింది.';
  }

  @override
  String get finProFintechChecklistTitle =>
      'FIN-PRO కేటాయించిన నిబంధనల చెక్‌లిస్ట్';

  @override
  String get finProFintechChecklistDesc =>
      'ఇవి మీ కనెక్ట్ అయిన FIN-PRO ద్వారా మీ ఖాతాకు కేటాయించబడిన లైవ్ నిబంధనల మరియు ఆడిట్ చర్యలు. నిజ సమయంలో స్థితిని సింక్ చేయడానికి వాటిని \'పూర్తయింది\' లేదా \'ప్రగతిలో ఉంది\' అని గుర్తించండి.';

  @override
  String get finProTaskDetailsUpper => 'పని వివరాలు';

  @override
  String get finProFilingStatusActionUpper => 'ఫైలింగ్ స్థితి / చర్య';

  @override
  String get finProUploadedLabel => 'అప్‌లోడ్ చేయబడింది';

  @override
  String get finProAccountantConnection => 'అకౌంటెంట్\nకనెక్షన్';

  @override
  String get finProConnectedBadge => 'కనెక్ట్ చేయబడింది';

  @override
  String finProAuthAccountantPartner(String date) {
    return 'అధికారిక అకౌంటెంట్ భాగస్వామి • $date నుండి కనెక్ట్ చేయబడింది';
  }

  @override
  String get finProSecurityClearanceTitle =>
      'భద్రతా అనుమతి & భాగస్వామ్య అధికారాలు:';

  @override
  String get finProPrivGstTitle => 'GST & పన్ను రికార్డులను తనిಖీ చేయండి';

  @override
  String get finProPrivGstSub =>
      'ఇన్‌పుట్ క్రెడిట్ & ఫైలింగ్ స్థితిని ధృవీకరిస్తుంది';

  @override
  String get finProPrivFraudTitle =>
      'ఇన్‌వాయిస్‌లు & మోసం ప్రమాదాలను విశ్లేషించండి';

  @override
  String get finProPrivFraudSub =>
      'అనుమానాస్పద చెల్లింపులు & వ్యత్యాస స్కోర్‌లను గుర్తిస్తుంది';

  @override
  String get finProPrivIntlTitle => 'అంతర్జాతీయ ఖాతాలను మ్యాప్ చేయండి';

  @override
  String get finProPrivIntlSub => 'IFRS / US GAAP లేఅవుట్ మ్యాపింగ్';

  @override
  String get finProPrivBankTitle => 'బ్యాంక్ ఫీడ్ లావాదేవీలను సరిపోల్చండి';

  @override
  String get finProPrivBankSub =>
      'ఇన్‌బౌండ్ లెడ్జర్ చెల్లింపులను సరిపోల్చుతుంది';

  @override
  String get finProPortalCredsTitle =>
      'ప్రభుత్వ & నిబంధనల పోర్టల్ ఆధారాలు (ప్రైవేట్ షేరింగ్)';

  @override
  String get finProPortalCredsDesc =>
      'మీరు వాటిని షేర్ చేయడానికి ఎంచుకున్న తర్వాతే మీ కనెక్ట్ అయిన చార్టర్డ్ అకౌంటెంట్ / ఆడిటర్ ఈ ఆధారాలను యాక్సెస్ చేయగలరు.';

  @override
  String get finProShowPassword => 'పాస్‌వర్డ్ చూపించు';

  @override
  String get finProStatusLabel => 'స్థితి: ';

  @override
  String get finProSharedWithCa => 'CA తో షేర్ చేయబడింది';

  @override
  String get finProNotShared => 'షేర్ చేయబడలేదు';

  @override
  String finProSaveSharePortal(String portal) {
    return 'సేవ్ చేసి CA తో $portal షేర్ చేయండి';
  }

  @override
  String get finProPortalsSupportedTitle =>
      'మద్దతు ఉన్న నిబంధనల & పన్ను పోర్టల్‌లు';

  @override
  String get finProPaymentHistoryTitle => 'వృత్తిపరమైన సేవా చెల్లింపు చరిత్ర';

  @override
  String get finProNoPaymentHistory => 'ఇంకా చెల్లింపు చరిత్ర నమోదు కాలేదు.';

  @override
  String get finProChatHint =>
      'మీ FIN-PRO భాగస్వామికి మీ సందేశాన్ని టైప్ చేయండి...';

  @override
  String get finProIcaiAuditTitle => 'ICAI ఆధారాల ఆడిట్ & ధృవీకరణ';

  @override
  String get finProIcaiAuditSubtitle =>
      'FIN-PRO సూట్ కోసం చట్టబద్ధమైన చార్టర్డ్ అకౌంటెంట్ రిజిస్ట్రేషన్ ధృవీకరణ';

  @override
  String get finProIcaiCopStatusLabel => 'ప్రాక్టీస్ సర్టిફికెట్ (COP) స్థితి';

  @override
  String get finProIcaiDesigClassLabel => 'హోదా / వర్గీకరణ';

  @override
  String get finProIcaiJurisdictionLabel => 'ప్రాంతీಯ కౌన్సిల్ అధికార పరిధి';

  @override
  String get finProIcaiRegOfficeLabel => 'నమోదిత కార్యాలయ చిరునామా';

  @override
  String get finProIcaiRegOfficeHint =>
      'ICAI రికార్డుల ప్రకారం సంస్థ లేదా ప్రాక్టీస్ నమోదిత చిరునామాను నమోదు చేయండి';

  @override
  String get finProIcaiSubmitInstitutional =>
      'సంస్థాగత ధృవీకరణ కోసం సమర్పించండి';

  @override
  String get finProCopActiveValid => 'క్రియాశీలం (చెల్లుబాటు అయ్యే COP ఉంది)';

  @override
  String get finProCopInactiveTransfer => 'నిష్క్రియం / బదిలీలో ఉంది';

  @override
  String get finProTabHome => 'హోమ్';

  @override
  String get finProTabClients => 'క్లయింట్లు';

  @override
  String get finProTabTasks => 'పనులు';

  @override
  String get finProTabTeams => 'బృందాలు';

  @override
  String get finProTabTimeTracking => 'సమయ ట్రాకింగ్';

  @override
  String get finProTabWorkpaper => 'వర్క్‌పేపర్';

  @override
  String get finProTabSmartVouching => 'స్మార్ట్ వౌచింగ్ & శాంప్లర్';

  @override
  String get finProTabFixedAsset => 'స్థిర ఆస్తి & తరుగుదల';

  @override
  String get finProTabDirectBrs => 'డైరెక్ట్ బ్యాంక్ BRS ఇంజిన్';

  @override
  String get finProTabRuleBook => 'నియమ పుస్తకం';

  @override
  String get finProTabConsult => 'సంప్రదించండి';

  @override
  String get finProTabReports => 'నివేదికలు';

  @override
  String get finProTabSeniorCa => 'సీనియర్ CA';

  @override
  String get finProTabTaxAuditor => 'పన్ను ఆడిటర్';

  @override
  String get finProHeroTitle => 'ఆడిటర్ & సలహా కార్యక్షేత్రం';

  @override
  String get finProHeroSubtitle =>
      'చట్టబద్ధమైన & పన్ను ఆడిట్ మాడ్యూల్స్ మరియు ICAI డిజిటల్ వర్క్‌పేపర్లు';

  @override
  String get finProBadgeIcaiVerified => 'ICAI ధృవీకరించబడింది';

  @override
  String get finProBadgeActivePractice => 'క్రియాశీల ప్రాక్టీస్';

  @override
  String get finProComplianceScore => 'నిబంధనల స్కోర్';

  @override
  String get finProStatutoryTrackers => 'చట్టబద్ధమైన ట్రాకర్లు';

  @override
  String get finProClientPortfolios => 'క్లయింట్ పోర్ట్‌ఫోలియోలు';

  @override
  String get finProIcaiDetailsBtn => 'ICAI వివరాలు';

  @override
  String get finProVerifyIcaiBtn => 'ICAI ధృవీకరించండి';

  @override
  String get finProAddClientBtn => 'క్లయింట్‌ను జోడించండి';

  @override
  String get finProHeroBanner => 'FIN-PRO సంస్థ సలహా కార్యక్షేత్రం';

  @override
  String get finProActiveAuditsLabel => 'క్రియాశీల నిబంధనల ఆడిట్లు';

  @override
  String get finProSigningPartner => 'సంతకం చేసే భాగస్వామి / ఆడిటర్';

  @override
  String get finProIcaiAccreditedBadge => 'ICAI గుర్తింపు పొందినది';

  @override
  String get finProVerificationRequiredBadge => 'ధృవీకరణ అవసరం';

  @override
  String get finProVerifyIcaiPrompt =>
      'ఆటోమేటెడ్ UDIN జనరేషన్ & చట్టబద్ధమైన ఇ-ఫైలింగ్‌ను ప్రారంభించడానికి ICAI సభ్యత్వం & COP ని ధృవీకరించండి.';

  @override
  String get finProVerifyIcaiCredsBtn => 'ICAI ఆధారాలను ధృవీకరించండి';

  @override
  String get finProCredsVerifiedBtn => 'ఆధారాలు ధృవీకరించబడ్డాయి';

  @override
  String get finProStatTotalClients => 'మొత్తం ప్రాక్టీస్ క్లయింట్లు';

  @override
  String get finProStatActiveTaxpayers =>
      'క్రియాశీల పన్ను చెల్లింపుదారుల పోర్టల్';

  @override
  String get finProStatAwaitingUploads => 'క్లయింట్ అప్‌లోడ్‌ల కోసం వేచి ఉంది';

  @override
  String get finProStatOutboundPending =>
      'అవుట్‌బౌండ్ అభ్యర్థనలు పెండింగ్‌లో ఉన్నాయి';

  @override
  String get finProStatOpenTasks => 'ఓపెన్ నిబంధనల పనులు';

  @override
  String get finProStatChecklistItems => 'ఫైలింగ్ చెక్‌లిస్ట్ అంశాలు';

  @override
  String get finProStatTimesheetRecords => 'టైమ్‌షీట్ రికార్డులు';

  @override
  String get finProStatLoggedBlocks => 'లాగ్ చేసిన కన్సల్టింగ్ బ్లాక్‌లు';

  @override
  String get finProQuickActionsTitle => 'త్వరిత ప్రాక్టీస్ చర్యలు';

  @override
  String get finProQuickAddClient => 'కొత్త ప్రాక్టీస్ క్లయింట్‌ను జోడించండి';

  @override
  String get finProQuickRequestDoc => 'క్లయింట్ పత్రాన్ని అభ్యర్థించండి';

  @override
  String get finProQuickCreateTask => 'ఆపరేషన్స్ పనిని సృష్టించండి';

  @override
  String get finProActivateFinPro => 'FIN-PRO ను యాక్టివేట్ చేయండి';

  @override
  String get finProSelectPlanPrompt =>
      'యాక్టివేట్ చేయడానికి FIN-PRO సబ్‌స్క్రిప్షన్ ప్లాన్‌ను ఎంచుకోండి:';

  @override
  String get finProActivateBtn => 'యాక్టివేట్';

  @override
  String get finProRunComplianceScan => 'నిబంధనల స్కాన్‌ను అమలు చేయండి';

  @override
  String get finProRunScanBtn => 'స్కాన్ అమలు చేయండి';

  @override
  String get finProNoClientsScan =>
      'నిబంధనల స్కాన్ అమలు చేయడానికి కనెక్ట్ అయిన క్లయింట్లు లేరు.';

  @override
  String get finProNoIssuesDetected => 'నిబంధనల సమస్యలు ఏవీ గుర్తించబడలేదు.';

  @override
  String get finProCloseBtn => 'మూసివేయండి';

  @override
  String get finProBackToTeams => 'బృందాలకు తిరిగి వెళ్ళండి';

  @override
  String get finProTeamInvitationsTitle => 'బృంద ఆహ్వానాలు & అభ్యర్థనలు';

  @override
  String get finProTeamInvitationsSub =>
      'చేరే అభ్యర్థనలను ఆమోదించండి లేదా పెండింగ్ ఆహ్వానాలను ట్రాక్ చేయండి.';

  @override
  String get finProNoPendingRequests => 'పెండింగ్ అభ్యర్థనలు లేవు';

  @override
  String get finProNoPendingRequestsSub =>
      'అన్ని బృంద ఆహ్వానాలు మరియు సభ్యుల అభ్యర్థనలు పూర్తిగా ప్రాసెస్ చేయబడ్డాయి.';

  @override
  String get finProIncomingInvitations => 'వచ్చే ఆహ్వానాలు';

  @override
  String get finProOutgoingInvitations => 'పంపిన ఆహ్వానాలు';

  @override
  String get finProAcceptBtn => 'ఆమోదించు';

  @override
  String get finProDeclineBtn => 'తిరస్కరించు';

  @override
  String get finProRevokeBtn => 'రద్దు చేయండి';

  @override
  String get finProInvitationAccepted => 'ఆహ్వానం ఆమోదించబడింది';

  @override
  String get finProInvitationDeclined => 'ఆహ్వానం తిరస్కరించబడింది';

  @override
  String get finProInvitationRevoked => 'ఆహ్వానం రద్దు చేయబడింది';

  @override
  String get finProReportsTitle => 'ఫైలింగ్ నిబంధనలు & మాస్టర్ షీట్లు';

  @override
  String get finProCompileMasterBtn => 'మాస్టర్ ఆడిట్ షీట్‌ను సంకలనం చేయండి';

  @override
  String get finProNoClientsInDb =>
      'వర్క్‌స్పేస్ డేటాబేస్‌లో ప్రాక్టీస్ క్లయింట్లు ఎవరూ నమోదు కాలేదు.';

  @override
  String get subHeaderTitle => 'సబ్‌స్క్రిప్షన్ & బిల్లింగ్';

  @override
  String get subHeaderSubtitle =>
      'మీ సబ్‌స్క్రిప్షన్, ఫీచర్లు మరియు బిల్లింగ్ చరిత్రను నిర్వహించండి.';

  @override
  String get subAnnualBillingCycle => 'వార్షిక బిల్లింగ్ సైకిల్';

  @override
  String get subMonthlyBillingCycle => 'నెలవారీ బిల్లింగ్ సైకిల్';

  @override
  String get subActiveUpper => 'క్రియాశీలం';

  @override
  String get subLoading => 'లోడ్ అవుతోంది...';

  @override
  String get subFreePlan => 'ఉచిత ప్లాన్';

  @override
  String get subConnectAccountPrompt =>
      'మీ క్రియాశీల సబ్‌స్క్రిప్షన్ వివరాలను వీక్షించడానికి మీ ఖాతాను కనెక్ట్ చేయండి.';

  @override
  String subIncludedViaBundle(String plan, String email) {
    return '$plan బండిల్ ద్వారా చేర్చబడింది ($email).';
  }

  @override
  String subActiveForUser(String user, String tier) {
    return '$user ($tier) కోసం క్రియాశీలంగా ఉంది.';
  }

  @override
  String get subNextRenewalUpper => 'తదుపరి పునరుద్ధరణ';

  @override
  String get subSubscriptionUpper => 'సబ్‌స్క్రిప్షన్';

  @override
  String get subActivePlanPrefix => 'క్రియాశీల ప్లాన్:  ';

  @override
  String get subPaymentNotConfirmedTitle => 'చెల్లింపు నిర్ధారించబడలేదు';

  @override
  String get subOrderNotFoundDefault =>
      'Cliks ఈ ఆర్డర్ లేదా దాని ధృవీకరణ ఎండ్‌పాయింట్‌ను కనుగొనలేకపోయింది (HTTP 404). మళ్లీ చెల్లించే ముందు మీ ఆర్డర్ రిఫరెన్స్‌ను ఉంచుకుని సపోర్ట్‌ను సంప్రదించండి.';

  @override
  String get subRecheckStatus => 'స్థితిని మళ్లీ తనిఖీ చేయండి';

  @override
  String subPlanActivated(String plan) {
    return 'ప్లాన్ యాక్టివేట్ అయింది: $plan';
  }

  @override
  String subPaymentStatusPendingMsg(String orderId, String status) {
    return 'ఆర్డర్ $orderId కోసం చెల్లింపు ప్రస్తుతం \"$status\" లో ఉంది. కొత్త ఛార్జీ లేకుండా మళ్లీ ధృవీకరించడానికి స్థతిని మళ్లీ తనిఖీ చేయండి పై నొక్కండి.';
  }

  @override
  String subCouldNotConfirmOrder(String orderId, String statusSuffix) {
    return 'Cliks ఆర్డర్ $orderId$statusSuffix ను నిర్ధారించలేకపోయింది. మళ్లీ చెల్లించకుండా ధృవీకరణను మళ్లీ ప్రయత్నించడానికి స్థితిని మళ్లీ తనిఖీ చేయండి పై నొక్కండి.';
  }

  @override
  String subIncompleteCashfreeSession(String orderId) {
    return 'ఆర్డర్ $orderId కోసం సర్వర్ అసంపూర్ణ Cashfree సెషన్‌ను తిరిగి ఇచ్చింది.';
  }

  @override
  String get subPaymentCancelled => 'చెల్లింపు రద్దు చేయబడింది.';

  @override
  String subCashfreeConnectFailed(String orderId) {
    return 'ఆర్డర్ $orderId కోసం Cliks Cashfree చెక్అవుట్‌కు కనెక్ట్ కాలేకపోయింది. మళ్లీ చెల్లించే ముందు మీ ఆర్డర్ రిఫరెన్స్‌ను ఉంచుకుని సపోర్ట్‌ను సంప్రదించండి.';
  }

  @override
  String subUpgradePlanTitle(String plan) {
    return 'ప్లాన్ అప్‌గ్రేడ్ చేయండి — $plan';
  }

  @override
  String subMonthlyAmountChip(int amount) {
    return 'నెలవారీ (₹$amount)';
  }

  @override
  String subAnnualAmountChip(int amount) {
    return 'వార్షికం (₹$amount)';
  }

  @override
  String get subCustomerNameLabel => 'కస్టమర్ పేరు';

  @override
  String get subCustomerEmailLabel => 'కస్టమర్ ఇమెయిల్';

  @override
  String get subCustomerPhoneLabel => 'కస్టమర్ ఫోన్ (10 అంకెలు)';

  @override
  String subOrderCreated(String orderId) {
    return 'ఆర్డర్ సృష్టించబడింది: $orderId';
  }

  @override
  String subEnvironmentLabel(String env, String mode) {
    return 'పర్యావరణం: $env ($mode)';
  }

  @override
  String get subOpenCashfreePayment => 'Cashfree చెల్లింపును తెరవండి';

  @override
  String get subErrFieldsRequired => 'పేరు, ఇమెయిల్ మరియు ఫోన్ అవసరం.';

  @override
  String subCreateOrderAmount(int amount) {
    return 'ఆర్డర్ సృష్టించండి (₹$amount)';
  }

  @override
  String subPlanVerifiedMsg(String status, String tier) {
    return 'ప్లాన్ ధృవీకరించబడింది ($status): $tier';
  }

  @override
  String get subVerifyActivatePlan => 'ప్లాన్‌ను ధృవీకరించి యాక్టివేట్ చేయండి';

  @override
  String get subAllPlansComparison => 'అన్ని ప్లాన్ల పోలిక';

  @override
  String get subAllPlansComparisonSub =>
      'పూర్తి 10-వర్గాల ఫీచర్ పోలికను విస్తరించడానికి లేదా కుదించడానికి క్లిక్ చేయండి.';

  @override
  String get subAnnualToggle => 'వార్షికం';

  @override
  String get subSave20 => '20% ఆదా చేయండి';

  @override
  String get subMonthlyToggle => 'నెలవారీ';

  @override
  String get subPerMonthSlash => ' / నెల';

  @override
  String get subPerYearSlash => ' / సంవత్సరం';

  @override
  String get subFreeForever => 'ఎప్పటికీ ఉచితం';

  @override
  String subBilledMonthly(String price) {
    return 'నెలవారీ బిల్లింగ్ ($price/నెల)';
  }

  @override
  String get subProcessing => 'ప్రాసెస్ అవుతోంది...';

  @override
  String get subYourCurrentPlan => 'మీ ప్రస్తుత ప్లాన్';

  @override
  String get subYourActivePlan => 'మీ క్రియాశీల ప్లాన్';

  @override
  String get subSwitchToFree => 'ఉచితానికి మారండి';

  @override
  String get subUpgradeYourPlan => 'మీ ప్లాన్‌ను అప్‌గ్రేడ్ చేయండి';

  @override
  String get subUpgradePlanBtn => 'ప్లాన్ అప్‌గ్రేడ్ చేయండి';

  @override
  String get subDowngradeToFreeMsg =>
      'ఉచితానికి డౌన్‌గ్రేడ్ చేయడానికి సపోర్ట్‌ను సంప్రదించండి లేదా పునరుద్ధరణను రద్దు చేయండి.';

  @override
  String get subWhatsIncludedUpper => 'ఏమి చేర్చబడ్డాయి';

  @override
  String get subBackToSubscription => 'సబ్‌స్క్రిప్షన్‌కు తిరిగి వెళ్ళండి';

  @override
  String get subPlatformFeatures => 'ప్లాట్‌ఫారమ్ ఫీచర్లు';

  @override
  String get subCompareQuotas => 'ఖచ్చితమైన కోటాలు & పారామితులను పోల్చండి';

  @override
  String get subBillingHistoryTitle => 'బిల్లింగ్ & స్టేట్‌మెంట్ చరిత్ర';

  @override
  String get subInvoiceIdUpper => 'ఇన్‌వాయిస్ ఐడి';

  @override
  String get subBillingDateUpper => 'బిల్లింగ్ తేదీ';

  @override
  String get subTierDetailsUpper => 'టైర్ వివరాలు';

  @override
  String get subStatusUpper => 'స్థితి';

  @override
  String get subAmountPaidUpper => 'చెల్లించిన మొత్తం';

  @override
  String get subStatusPaid => 'చెల్లించబడింది';

  @override
  String subSaveAmount(String amount) {
    return '₹$amount ఆదా';
  }

  @override
  String subEquivalentPerMonth(int amount) {
    return '(నెలకు ₹$amount కు సమానం)';
  }

  @override
  String get subPlanFree => 'ఉచితం';

  @override
  String get subPlanStandard => 'స్టాండర్డ్';

  @override
  String get subPlanGrowth => 'గ్రోత్';

  @override
  String get subPlanElite => 'ఎలైట్';

  @override
  String get subPlanFreeWho =>
      'రోజువారీ కొనుగోలుదారులు మరియు సాధారణ ఖర్చు ట్రాకర్ల కోసం.';

  @override
  String get subPlanStandardWho =>
      'క్రియాశీల బడ్జెటర్లు, కుటుంబాలు మరియు తరచుగా బిల్లులు పంచుకునేవారి కోసం.';

  @override
  String get subPlanGrowthWho =>
      'పెరుగుతున్న పెట్టుబడిదారులు, పవర్ బడ్జెటర్లు మరియు యాక్టివ్ డీల్ అన్వేషకుల కోసం.';

  @override
  String get subPlanEliteWho =>
      'సంపద ప్లానర్లు, క్రియాశీల పెట్టుబడిదారులు మరియు SME డీల్ భాగస్వాముల కోసం.';

  @override
  String get subAnnualBillStandard =>
      'వార్షికంగా ₹1,188 బిల్లు. సంవత్సరానికి ₹600 ఆదా చేయండి.';

  @override
  String get subAnnualBillGrowth =>
      'వార్షికంగా ₹2,388 బిల్లు. సంవత్సరానికి ₹3,600 ఆదా చేయండి.';

  @override
  String get subAnnualBillElite =>
      'వార్షికంగా ₹3,588 బిల్లు. సంవత్సరానికి ₹4,800 ఆదా చేయండి.';

  @override
  String get subHeroWatchYour => 'మీ ';

  @override
  String get subHeroMoneyWorld => 'ఆర్థిక ప్రపంచం';

  @override
  String get subHeroGrow => ' ఎదగడం చూడండి';

  @override
  String subShowCalcsLabel(String tier) {
    return '$tier కాలిక్యులేటర్లను చూపించు';
  }

  @override
  String subHideCalcsLabel(String tier) {
    return '$tier కాలిక్యులేటర్లను దాచు';
  }

  @override
  String get subCompareSubtitle =>
      'Free, Standard, Growth మరియు Elite లో 10 వర్గాలు మరియు 60 ఫీచర్లను పోల్చండి.';

  @override
  String subBilledAnnuallyAt(String price) {
    return 'వార్షిక బిల్లింగ్ $price / సం.';
  }

  @override
  String get subCellAvailable => 'అందుబాటులో ఉంది';

  @override
  String get subCellLocked => 'లాక్ చేయబడింది';

  @override
  String get subCellBasic => 'బేసిక్';

  @override
  String get subCellAdvanced => 'అధునాతన';

  @override
  String get subCellFullAccess => 'పూర్తి యాక్సెస్';

  @override
  String get subCellNotListed => 'జాబితా చేయబడలేదు';

  @override
  String get subCatDashboardTracking => 'డాష్‌బోర్డ్ & ట్రాకింగ్';

  @override
  String get subCatInvestments => 'పెట్టుబడులు';

  @override
  String get subCatLoansDebt => 'రుణాలు & అప్పు';

  @override
  String get subCatBillsRenewals => 'బిల్లులు & పునరుద్ధరణలు';

  @override
  String get subCatReports => 'నివేదికలు';

  @override
  String get subCatBanking => 'బ్యాంకింగ్';

  @override
  String get subCatGroupsSplits => 'గ్రూపులు & స్ప్లిట్లు';

  @override
  String get subCatPlannerWallets => 'ప్లానర్ & వాలెట్లు';

  @override
  String get subCatStoreRewards => 'స్టోర్ లింకులు & రివార్డులు';

  @override
  String get subCatAnalyticsExtras => 'విశ్లేషణ & అదనపు';

  @override
  String get subCatSecuritySupport => 'భద్రత & మద్దతు';

  @override
  String get subFeatDashFree =>
      'డాష్‌బోర్డ్, బడ్జెట్ ప్లానర్, బేసిక్ ఆదాయ/ఖర్చు ట్రాకింగ్';

  @override
  String get subFeatDashStandard =>
      'డాష్‌బోర్డ్, బడ్జెట్ ప్లానర్, పూర్తి ఆదాయ/ఖర్చు నిర్వహణ';

  @override
  String get subFeatDashGrowth =>
      'ఆర్థిక డాష్‌బోర్డ్, బడ్జెట్ ప్లానర్, ఆదాయం, ఖర్చులు, సెగ్రిగేషన్ లక్ష్యాలు';

  @override
  String get subFeatDashElite =>
      'పూర్తి ఆర్థిక డాష్‌బోర్డ్, బడ్జెట్ ప్లానర్, పూర్తి ఆదాయ & ఖర్చు నిర్వహణ';

  @override
  String get subFeatInvFree =>
      'పెట్టుబడి పోర్ట్‌ఫోలియో (రీబ్యాలెన్సింగ్ మినహా)';

  @override
  String get subFeatInvStandard => '5 పెట్టుబడి పోలికలు';

  @override
  String get subFeatInvGrowth => '10 పెట్టుబడి పోలికలు';

  @override
  String get subFeatInvElite =>
      'అపరిమిత పెట్టుబడి పోలికలు & సెగ్రిగేషన్ లక్ష్యాలు';

  @override
  String get subFeatLoanFree => 'బేసిక్ రుణ మ్యాప్';

  @override
  String get subFeatLoanStandard => 'డెట్ స్నోబాల్ విశ్లేషణ';

  @override
  String get subFeatLoanGrowth => 'అధునాతన రుణ మ్యాప్, డెట్ స్నోబాల్ & అవలాంచ్';

  @override
  String get subFeatLoanElite => 'పూర్తి రుణ నిర్వహణ & రుణ చెల్లింపు ప్లానర్';

  @override
  String get subFeatBillsFree => 'మాన్యువల్ బిల్లులు & పునరుద్ధరణలు';

  @override
  String get subFeatBillsStandard =>
      'మాన్యువల్ బిల్లులు, పునరుద్ధరణలు, పాయింట్ చరిత్ర, వారంటీ వాల్ట్';

  @override
  String get subFeatBillsGrowth =>
      'ఆటోమేటిక్ బిల్లులు, పునరుద్ధరణలు, వారంటీ వాల్ట్, SpendWise (3 ఉత్పత్తుల వరకు)';

  @override
  String get subFeatBillsElite =>
      'ఆటోమేటిక్ బిల్లులు, పునరుద్ధరణలు, వారంటీ వాల్ట్, పూర్తి SpendWise';

  @override
  String get subFeatRepFree => 'నెలవారీ ఆర్థిక నివేదికలు';

  @override
  String get subFeatRepStandard => 'కస్టమ్ నివేదికలు, డేటా ఎగుమతి';

  @override
  String get subFeatRepGrowth =>
      'అధునాతన నివేదికలు, CA పన్ను ప్యాక్, పాయింట్ చరిత్ర ఎగుమతి';

  @override
  String get subFeatRepElite =>
      'అధునాతన నివేదికలు, CA పన్ను ప్యాక్, డేటా ఎగుమతి';

  @override
  String get subFeatBankFree => 'అపరిమిత లావాదేవీలు';

  @override
  String get subFeatBankStandard => '2 బ్యాంక్ ఖాతాలు';

  @override
  String get subFeatBankGrowth =>
      'మాన్యువల్ సయోధ్య, 5 బ్యాంక్ ఖాతాలు, తక్కువ-బ్యాలెన్స్ హెచ్చరికలు';

  @override
  String get subFeatBankElite =>
      'ఆటో-సయోధ్య, బల్క్ వోచర్ ఆడిట్, 10 బ్యాంక్ ఖాతాలు';

  @override
  String get subFeatGroupFree => '2 ఆర్థిక గ్రూపులు, 15 బిల్ స్ప్లిట్లు';

  @override
  String get subFeatGroupStandard =>
      '15 ఆర్థిక గ్రూపులు, అపరిమిత బిల్ స్ప్లిట్లు';

  @override
  String get subFeatGroupGrowth =>
      'కనెక్ట్ అయిన పీపుల్ నెట్‌వర్క్, అపరిమిత గ్రూపులు & బిల్ స్ప్లిట్లు';

  @override
  String get subFeatGroupElite =>
      'పూర్తి పీపుల్ నెట్‌వర్క్, అపరిమిత గ్రూపులు, పత్రం అప్‌లోడ్ & రిమైండర్‌లతో స్ప్లిట్ అండ్ కలెక్ట్';

  @override
  String get subFeatPlanFree => 'ఆర్థిక ప్లానర్, 5 సెగ్రిగేషన్ వాలెట్లు';

  @override
  String get subFeatPlanStandard => 'ఆర్థిక ప్లానర్, 15 సెగ్రిగేషన్ వాలెట్లు';

  @override
  String get subFeatPlanGrowth =>
      'ఆర్థిక ప్లానర్, అపరిమిత సెగ్రిగేషన్ వాలెట్లు';

  @override
  String get subFeatFinProStandard =>
      'FIN-PRO ప్రివ్యూ, ఆర్థిక సాధనాలు, ఆడిటర్ ఆహ్వానాలు';

  @override
  String get subFeatFinProGrowth =>
      'పూర్తి FIN-PRO, ఆర్థిక సాధనాలు, ఆడిటర్ ఆహ్వానాలు';

  @override
  String get subFeatFinProElite =>
      'పూర్తి FIN-PRO, ఆర్థిక సాధనాలు, పత్రం డౌన్‌లోడ్, ఆడిటర్ ఆహ్వానాలు';

  @override
  String get subFeatStoreFree =>
      '5 స్టోర్ లింకులు, స్టాండర్డ్ రిఫరల్ రివార్డులు';

  @override
  String get subFeatStoreStandard =>
      '10 స్టోర్ లింకులు, 1.5× రిఫరల్ రివార్డులు';

  @override
  String get subFeatStoreGrowth =>
      '20 స్టోర్ లింకులు, డీల్ క్రెడిట్‌లతో 2× రిఫరల్ రివార్డులు';

  @override
  String get subFeatStoreElite =>
      'అపరిమిత స్టోర్ లింకులు, డీల్ క్రెడిట్‌లతో 3× రిఫరల్ రివార్డులు';

  @override
  String get subFeatAnaFree =>
      'బేసిక్ విశ్లేషణ, పాయింట్ చరిత్ర, క్యాలెండర్, నోట్స్';

  @override
  String get subFeatAnaStandard =>
      'స్టాండర్డ్ విశ్లేషణ, క్యాలెండర్, నోట్స్, యాడ్-ఫ్రీ';

  @override
  String get subFeatAnaGrowth =>
      'అధునాతన విశ్లేషణ, క్యాలెండర్, నోట్స్, యాడ్-ఫ్రీ';

  @override
  String get subFeatAnaElite =>
      'అన్ని విశ్లేషణ కార్డులు, పాయింట్ చరిత్ర, క్యాలెండర్, నోట్స్, యాడ్-ఫ్రీ';

  @override
  String get subFeatSecFree => 'SSL/TLS, బేసిక్ మద్దతు';

  @override
  String get subFeatSecStandard => 'SSL/TLS, ప్రాధాన్యత మద్దతు';

  @override
  String get subFeatSecGrowthElite => 'SSL/TLS, ప్రత్యేక మద్దతు';

  @override
  String get plannerSubtitle =>
      'రాబోయే బదిలీలు మరియు వసూళ్లను సులభంగా షెడ్యూల్ చేయండి మరియు నిర్వహించండి.';

  @override
  String get plannerTabPaymentPlanner => 'చెల్లింపు ప్లానర్';

  @override
  String get plannerTabMyPlans => 'నా ప్లాన్లు';

  @override
  String get plannerSchedulePayment => 'చెల్లింపును షెడ్యూల్ చేయండి';

  @override
  String get plannerEditScheduledPayment =>
      'షెడ్యూల్ చేసిన చెల్లింపును సవరించండి';

  @override
  String get plannerScheduleNewPayment => 'కొత్త చెల్లింపును షెడ్యూల్ చేయండి';

  @override
  String get plannerSelectAccountFirst => 'ముందుగా ఒక ఖాతాను ఎంచుకోండి.';

  @override
  String get plannerPaymentScheduledSuccess =>
      'చెల్లింపు విజయవంతంగా షెడ్యూల్ చేయబడింది.';

  @override
  String get plannerPaymentUpdatedSuccess =>
      'షెడ్యూల్ చేసిన చెల్లింపు నవీకరించబడింది.';

  @override
  String get plannerActionFailed =>
      'చర్య విఫలమైంది. దయచేసి మళ్లీ ప్రయత్నించండి.';

  @override
  String get plannerFailedToLoad =>
      'షెడ్యూల్ చేసిన చెల్లింపులను లోడ్ చేయడంలో విఫలమైంది.';

  @override
  String get plannerTotalScheduledUpper => 'మొత్తం షెడ్యూల్';

  @override
  String get plannerTotalSendedUpper => 'మొత్తం పంపినవి';

  @override
  String get plannerTotalReceivedUpper => 'మొత్తం స్వీకరించినవి';

  @override
  String get plannerPendingTaskUpper => 'పెండింగ్ పని';

  @override
  String get plannerTotalScheduled => 'మొత్తం షెడ్యూల్';

  @override
  String get plannerTotalSended => 'మొత్తం పంపినవి';

  @override
  String get plannerTotalReceived => 'మొత్తం స్వీకరించినవి';

  @override
  String get plannerPendingTask => 'పెండింగ్ పని';

  @override
  String plannerNPlans(int count) {
    return '$count ప్లాన్లు';
  }

  @override
  String plannerNActive(int count) {
    return '$count క్రియాశీలం';
  }

  @override
  String get plannerBannerUpper => 'పునరావృత చెల్లింపు ప్లానర్';

  @override
  String get plannerAutoScheduleUpper => 'ఆటో-షెడ్యూల్';

  @override
  String get plannerFilterAll => 'అన్నీ';

  @override
  String get plannerFilterSend => 'పంపండి';

  @override
  String get plannerFilterReceived => 'స్వీకరించినవి';

  @override
  String get plannerSearchSchedules => 'షెడ్యూల్‌లను శోధించండి...';

  @override
  String get plannerMarkPending => 'పెండింగ్‌గా గుర్తించండి';

  @override
  String get plannerMarkCompleted => 'పూర్తయినట్లు గుర్తించండి';

  @override
  String get plannerStatusUpdated => 'స్థితి నవీకరించబడింది.';

  @override
  String get plannerPaymentDeleted => 'షెడ్యూల్ చేసిన చెల్లింపు తొలగించబడింది.';

  @override
  String get plannerNoScheduledPayments =>
      'షెడ్యూల్ చేసిన చెల్లింపులు ఏవీ కనుగొనబడలేదు.';

  @override
  String get plannerSelectAccountTitle => 'ఒక ఖాతాను ఎంచుకోండి';

  @override
  String get plannerSelectAccountBody =>
      'షెడ్యూల్ చేసిన చెల్లింపులను లోడ్ చేయడానికి మరియు నిర్వహించడానికి ఎగువ బార్‌లో క్రియాశీల ఖాతాను ఎంచుకోండి.';

  @override
  String get plannerAccountChangedErr =>
      'క్రియాశీల ఖాతా మారింది. కొనసాగించడానికి ఈ ఫారమ్‌ను మళ్లీ తెరవండి.';

  @override
  String get plannerFailedToSchedule =>
      'చెల్లింపును షెడ్యూల్ చేయడంలో విఫలమైంది. దయచేసి మళ్లీ ప్రయత్నించండి.';

  @override
  String get plannerIAmSending => 'నేను పంపుతున్నాను';

  @override
  String get plannerIAmReceiving => 'నేను స్వీకరిస్తున్నాను';

  @override
  String get plannerReferenceNameUpper => 'రిఫరెన్స్ పేరు';

  @override
  String get plannerReferenceNameHint =>
      'ఉదా. నెలవారీ అద్దె, క్లయింట్ చెల్లింపు';

  @override
  String get plannerAmountInrUpper => 'మొత్తం (₹)';

  @override
  String get plannerScheduledDateUpper => 'షెడ్యూల్ తేదీ';

  @override
  String get plannerAddGoalTitle => 'ఆర్థిక లక్ష్యాన్ని జోడించండి';

  @override
  String get plannerGoalTitleLabel => 'లక్ష్య శీర్షిక';

  @override
  String get plannerSaveGoalBtn => 'లక్ష్యాన్ని సేవ్ చేయండి';

  @override
  String get myPlansSubtitle =>
      'మీ ఆర్థిక ప్రణాళికలను ఒకే చోట సృష్టించండి, నిర్వహించండి మరియు ట్రాక్ చేయండి.';

  @override
  String get myPlansLocalNotice =>
      'ప్లాన్లు ప్రస్తుతం ఈ పరికరంలో నిల్వ చేయబడ్డాయి.';

  @override
  String get myPlansAddPlan => 'ప్లాన్ జోడించండి';

  @override
  String get myPlansEditPlan => 'ప్లాన్ సవరించండి';

  @override
  String get myPlansDeletePlan => 'ప్లాన్ తొలగించండి';

  @override
  String get myPlansEnterPlanName => 'దయచేసి ప్లాన్ పేరును నమోదు చేయండి.';

  @override
  String get myPlansTotalPlansUpper => 'మొత్తం ప్లాన్లు';

  @override
  String get myPlansTotalBudgetUpper => 'మొత్తం ప్రణాళికాబద్ధమైన బడ్జెట్';

  @override
  String get myPlansTotalSavedUpper => 'మొత్తం పొదుపు';

  @override
  String get myPlansTotalPaidUpper => 'మొత్తం చెల్లించిన మొత్తం';

  @override
  String get myPlansCompletedUpper => 'పూర్తయిన ప్లాన్లు';

  @override
  String get myPlansRemainingUpper => 'మిగిలిన నిధుల అవసరం';

  @override
  String get myPlansEmptyInitial =>
      'ఇంకా ప్లాన్లు లేవు. ప్రారంభించడానికి ప్లాన్ జోడించండి ఎంచుకోండి.';

  @override
  String get myPlansEmptyFiltered =>
      'మీ ప్రస్తుత శోధన లేదా ఫిల్టర్‌లకు సరిపోయే ప్లాన్లు లేవు.';

  @override
  String get myPlansSearchHint => 'ప్లాన్లను శోధించండి';

  @override
  String get myPlansAllCategories => 'అన్ని వర్గాలు';

  @override
  String get myPlansAllStatuses => 'అన్ని స్థితులు';

  @override
  String get myPlansCatEducation => 'విద్య';

  @override
  String get myPlansCatWedding => 'వివాహం';

  @override
  String get myPlansCatTravel => 'ప్రయాణం';

  @override
  String get myPlansCatHealthcare => 'ఆరోగ్య సంరక్షణ';

  @override
  String get myPlansCatHome => 'ఇల్లు';

  @override
  String get myPlansStatusUpcoming => 'రాబోయే';

  @override
  String get myPlansStatusInProgress => 'ప్రగతిలో ఉంది';

  @override
  String get myPlansStatusCompleted => 'పూర్తయింది';

  @override
  String get myPlansPlannedBudget => 'ప్రణాళికాబద్ధమైన బడ్జెట్';

  @override
  String get myPlansSaved => 'పొదుపు';

  @override
  String get myPlansRemaining => 'మిగిలినది';

  @override
  String myPlansPctReady(String pct) {
    return '$pct% సిద్ధం';
  }

  @override
  String get myPlansReset => 'రీసెట్';

  @override
  String get myPlansSavePlan => 'ప్లాన్ సేవ్ చేయండి';

  @override
  String get myPlansPlanDetails => 'ప్లాన్ వివరాలు';

  @override
  String get myPlansPlanName => 'ప్లాన్ పేరు';

  @override
  String get myPlansNameYourPlan => 'మీ ప్లాన్‌కు పేరు పెట్టండి';

  @override
  String get myPlansCategory => 'వర్గం';

  @override
  String get myPlansTargetDate => 'లక్ష్య తేదీ';

  @override
  String get myPlansOptionalTargetDate => 'ఐచ్ఛిక లక్ష్య తేదీ';

  @override
  String get myPlansStatus => 'స్థితి';

  @override
  String get myPlansNotesOptional => 'గమనికలు (ఐచ్ఛికం)';

  @override
  String get myPlansNotesHint => 'మీ ప్లాన్ గురించి వివరాలను జోడించండి';

  @override
  String get myPlansPaymentsFunding => 'చెల్లింపులు & నిధులు';

  @override
  String get myPlansCalcSummary => 'గణన సారాంశం';

  @override
  String get myPlansFinancialBreakdown => 'ఆర్థిక విభజన';

  @override
  String get myPlansEnterValidExpenses =>
      'మీ నిధుల విభజనను చూడటానికి చెల్లుబాటు అయ్యే ఖర్చులను నమోదు చేయండి.';

  @override
  String get subTrialWorkspaceRunning =>
      'మీ వర్క్‌స్పేస్ Books ట్రయల్ ప్లాన్‌లో నడుస్తోంది.';

  @override
  String subTrialDaysRemaining(int days) {
    return '$days రోజులు మిగిలి ఉన్నాయి';
  }

  @override
  String get topNavOpenMenu => 'మెనూ తెరవండి';

  @override
  String get topNavGlobalSearch => 'గ్లోబల్ శోధన';

  @override
  String get topNavGlobalSearchHint =>
      'గ్లోబల్ శోధన — పేజీలు, సాధనాలు, ఫీచర్లు';

  @override
  String get topNavSearchPagesHint =>
      'పేజీలు, ఫీచర్లు మరియు సాధనాలను శోధించండి...';

  @override
  String topNavFeaturesFound(int count) {
    return '$count ఫీచర్లు కనుగొనబడ్డాయి';
  }

  @override
  String get topNavSearchNavHint =>
      '↑↓ నావిగేట్  •  Enter ఎంచుకోండి  •  Esc మూసివేయండి';

  @override
  String get topNavSearchNoMatch =>
      'సరిపోయే పేజీ లేదు. మెనూ పేరుతో ప్రయత్నించండి.';

  @override
  String get topNavQuickToolbar => 'త్వరిత టూల్‌బార్';

  @override
  String get topNavPosSettings => 'POS సెట్టింగ్‌లు';

  @override
  String get topNavPosMenu => 'POS మెనూ';

  @override
  String get topNavSelectPosWarehouse => 'POS గిడ్డంగిని ఎంచుకోండి';

  @override
  String get topNavHoldCarts => 'హోల్డ్ కార్ట్‌లు';

  @override
  String get topNavSalesHistory => 'అమ్మకాల చరిత్ర';

  @override
  String get topNavQuickAddProduct => 'ఉత్పత్తిని త్వరగా జోడించండి';

  @override
  String get topNavFinProAuditHub => 'FIN-PRO ఆడిట్ హబ్';

  @override
  String get topNavAccountSettings => 'ఖాతా సెట్టింగ్‌లు';

  @override
  String get topNavOpenToolbar => 'టూల్‌బార్ తెరవండి';

  @override
  String get topNavCloseToolbar => 'టూల్‌బార్ మూసివేయండి';

  @override
  String get topNavUserFallback => 'వినియోగదారు';

  @override
  String get topNavPldShort => 'PLD';

  @override
  String topNavPointsLabel(String points) {
    return '$points పాయింట్లు';
  }

  @override
  String topNavUnreadCount(int count) {
    return '$count చదవనివి';
  }

  @override
  String get topNavMarkAllRead => 'అన్నింటినీ చదివినట్లు గుర్తించండి';

  @override
  String get topNavMarkAsRead => 'చదివినట్లు గుర్తించండి';

  @override
  String get topNavRead => 'చదివినది';

  @override
  String get topNavNoNotifications => 'ఇంకా నోటిఫికేషన్లు లేవు.';

  @override
  String get topNavNotificationFallback => 'నోటిఫికేషన్';

  @override
  String get topNavLedger => 'లెడ్జర్';

  @override
  String get topNavCatSystem => 'సిస్టమ్';

  @override
  String get topNavCatAudit => 'ఆడిట్';

  @override
  String get topNavKindPage => 'పేజీ';

  @override
  String get topNavKindModule => 'మాడ్యూల్';

  @override
  String get topNavSearchTitleAccounting => 'అకౌంటింగ్ & లెడ్జర్';

  @override
  String get topNavSearchDescAccounting =>
      'డబుల్-ఎంట్రీ జనరల్ లెడ్జర్, డేబుక్ & ఖాతాల చార్ట్';

  @override
  String get topNavSearchTitleProfileKyc => 'వినియోగదారు ప్రొఫైల్ & KYC';

  @override
  String get topNavSearchDescProfileKyc =>
      'ప్రొఫైల్ వివరాలు, వ్యాపార పేరు, అవతార్ మరియు ఇమెయిల్';

  @override
  String get topNavSearchTitleBooksWs => 'బుక్స్ వర్క్‌స్పేస్';

  @override
  String get topNavSearchDescBooksWs =>
      'ఎంటర్‌ప్రైజ్ ERP, ఇన్‌వాయిసింగ్ & ఖాతాలు';

  @override
  String get topNavSearchDescFinPro =>
      'చార్టర్డ్ అకౌంటెంట్ పోర్టల్, సెక్షన్ 43B(h) MSME & ఫారం 3CD';

  @override
  String get topNavSearchDescPlanner =>
      'షెడ్యూల్ చేసిన మరియు రాబోయే చెల్లింపులను ప్లాన్ చేయండి';

  @override
  String get topNavSearchTitleEduPlanner => 'విద్యా ఫీజు & సెమిస్టర్ ప్లానర్';

  @override
  String get topNavSearchDescEduPlanner =>
      'విద్యా ఖర్చులు మరియు సెమిస్టర్ చెల్లింపులను ప్లాన్ చేయండి';

  @override
  String get topNavSearchDescDashboard => 'మీ ఖాతాలు మరియు నిల్వల అవలోకనం';

  @override
  String get topNavSearchDescFalc =>
      'పొదుపు, రుణాలు మరియు పన్నుల కోసం ఆర్థిక కాలిక్యులేటర్లు';

  @override
  String get topNavSearchDescIncome => 'ఆదాయం మరియు అందుకున్న చెల్లింపులు';

  @override
  String get topNavSearchDescExpenses =>
      'మీ వ్యాపార ఖర్చులను నమోదు చేసి సమీక్షించండి';

  @override
  String get topNavSearchDescPurchases =>
      'కొనుగోలు ఇన్‌వాయిస్‌లు మరియు వివరాలు';

  @override
  String get topNavSearchTitleReports => 'నివేదికలు & విశ్లేషణ';

  @override
  String get topNavSearchDescReports =>
      'వ్యాపార నివేదికలు మరియు ఆర్థిక అంతర్దృష్టులు';

  @override
  String get topNavSearchTitlePaymentsWs => 'చెల్లింపుల వర్క్‌స్పేస్';

  @override
  String get topNavSearchDescPaymentsWs =>
      'లావాదేవీలు, ప్రణాళిక మరియు ఆర్థిక సాధనాలు';

  @override
  String get topNavSearchDescTransactions =>
      'చెల్లింపు లావాదేవీలను సమీక్షించి నిర్వహించండి';

  @override
  String get topNavSearchDescSegregation =>
      'చెల్లింపులను వర్గీకరించి నిర్వహించండి';

  @override
  String get topNavSearchDescSplitCollect =>
      'పంచుకున్న ఖర్చులను విభజించి చెల్లింపులను వసూలు చేయండి';

  @override
  String get topNavSearchTitleFinTools => 'ఆర్థిక సాధనాలు';

  @override
  String get topNavSearchDescFinTools =>
      'సిమ్యులేటర్లు, ఆర్థిక ప్రణాళికలు మరియు పెట్టుబడి సాధనాలు';

  @override
  String get topNavSearchDescPeople =>
      'వ్యక్తులు, పరిచయాలు మరియు సంబంధిత రికార్డులు';

  @override
  String get topNavSearchDescTradingDocs =>
      'ఆర్థిక అభ్యాసం మరియు ట్రేడింగ్ వనరులు';

  @override
  String get topNavSearchTitlePld => 'పార్టనర్ లాంచ్ డెస్క్';

  @override
  String get topNavSearchDescPld => 'పార్టనర్ లాంచ్ డెస్క్ — త్వరలో వస్తోంది';

  @override
  String get topNavSearchDescReferEarn => 'పరిచయాలను ఆహ్వానించి రిఫర్ చేయండి';

  @override
  String get topNavSearchDescSettings =>
      'మీ అప్లికేషన్ ప్రాధాన్యతలను కాన్ఫిగర్ చేయండి';

  @override
  String get topNavSearchDescHelp => 'మద్దతు మరియు మార్గదర్శకత్వం';

  @override
  String get acctMenuPrimaryToast => 'ఖాతా ప్రాథమికంగా సెట్ చేయబడింది.';

  @override
  String get acctMenuMakePrimary => 'ప్రాథమికంగా చేయండి';

  @override
  String get acctMenuManageAccount => 'మీ ఖాతాను నిర్వహించండి';

  @override
  String get acctMenuManageBranches => 'శాఖలను నిర్వహించండి';

  @override
  String get acctMenuManageSubIds => 'SubIDs నిర్వహించండి';

  @override
  String get acctMenuAddAnother => 'మరో ఖాతాను జోడించండి';

  @override
  String get acctMenuSignOutAll => 'అన్ని ఖాతాల నుండి సైన్ అవుట్ చేయండి';

  @override
  String get acctMenuSignOut => 'సైన్ అవుట్';

  @override
  String get dashSubtitle =>
      'మీ వ్యక్తిగత ఆర్థిక మరియు కార్యాచరణ వివరాలను పర్యవేక్షించండి.';

  @override
  String get dashAllTime => 'అన్ని సమయాలు';

  @override
  String get dashCalendar => 'క్యాలెండర్';

  @override
  String get dashCustomiseDashboard => 'డాష్‌బోర్డ్ అనుకూలీకరించండి';

  @override
  String get dashCustomize => 'అనుకూలీకరించు';

  @override
  String get dashFromLabel => 'నుండి:';

  @override
  String get dashToLabel => 'వరకు:';

  @override
  String get dashIncomeRecorded => 'నమోదైన ఆదాయం';

  @override
  String get dashRecordedSpend => 'నమోదైన ఖర్చు';

  @override
  String get dashSafeToSpend => 'ఖర్చు చేయడానికి సురక్షితం';

  @override
  String get dashDeficitBalance => 'లోటు నిల్వ';

  @override
  String get dashActiveInvestmentsUpper => 'క్రియాశీల\nపెట్టుబడులు';

  @override
  String get dashPortfolioValue => 'పోర్ట్‌ఫోలియో విలువ';

  @override
  String get dashActivePeopleUpper => 'క్రియాశీల వ్యక్తులు';

  @override
  String dashContactsCount(int count) {
    return '$count పరిచయాలు';
  }

  @override
  String get dashSavedContacts => 'సేవ్ చేసిన పరిచయాలు';

  @override
  String get dashActiveSegregationsUpper => 'క్రియాశీల\nవిభజనలు';

  @override
  String dashRecordsCount(int count) {
    return '$count రికార్డులు';
  }

  @override
  String get dashActiveGoals => 'క్రియాశీల లక్ష్యాలు';

  @override
  String get dashQuickActionCenter => 'త్వరిత చర్య కేంద్రం';

  @override
  String get dashManage => 'నిర్వహించు';

  @override
  String get dashManageShortcuts => 'షార్ట్‌కట్‌లను నిర్వహించండి';

  @override
  String get dashFinancialInsights => 'ఆర్థిక అంతర్దృష్టులు';

  @override
  String get dashAddCards => 'కార్డులను జోడించండి';

  @override
  String dashIncomeVsExpenseActivity(int year) {
    return '$year కోసం నెలవారీ ఆదాయం మరియు ఖర్చు కార్యకలాపం.';
  }

  @override
  String dashNoMatchingTransactionsYear(int year) {
    return '$year కోసం సరిపోయే లావాదేవీలు లేవు.';
  }

  @override
  String dashIncShort(String amount) {
    return 'ఆదాయం: $amount';
  }

  @override
  String dashExpShort(String amount) {
    return 'ఖర్చు: $amount';
  }

  @override
  String get dashActiveWalletsUpper => 'క్రియాశీల వాలెట్లు';

  @override
  String dashEstablishedCount(int count) {
    return '$count స్థాపించబడ్డాయి';
  }

  @override
  String get dashTargetSavedUpper => 'లక్ష్య పొదుపు';

  @override
  String get dashSummaryKpiCards => 'సారాంశ KPI కార్డులు';

  @override
  String get dashIncomeVsExpenseChart => 'ఆదాయం vs ఖర్చు చార్ట్';

  @override
  String get dashFundSegregationCard => 'నిధుల విభజన కార్డ్';

  @override
  String get dashConfigureQuickActions => 'త్వరిత చర్యలను కాన్ఫిగర్ చేయండి';

  @override
  String get dashConfigureQuickActionsSub =>
      'మీరు తరచుగా ఉపయోగించే వర్క్‌ఫ్లోలను నేరుగా డాష్‌బోర్డ్‌కు పిన్ చేయండి.';

  @override
  String get dashSaveConfiguration => 'కాన్ఫిగరేషన్ సేవ్ చేయండి';

  @override
  String dashShortcutsActiveCount(int active, int total) {
    return '$total లో $active షార్ట్‌కట్‌లు క్రియాశీలం';
  }

  @override
  String dashActiveCountShort(int active, int total) {
    return '$total లో $active క్రియాశీలం';
  }

  @override
  String get dashSelectAll => 'అన్నీ ఎంచుకోండి';

  @override
  String get dashDeselectAll => 'అన్నీ ఎంపిక తీసివేయండి';

  @override
  String get dashScNewInvoice => 'కొత్త ఇన్‌వాయిస్';

  @override
  String get dashScSalesOrders => 'అమ్మకపు ఆర్డర్లు';

  @override
  String get dashScAddProduct => 'ఉత్పత్తిని జోడించండి';

  @override
  String get dashScPosBilling => 'POS బిల్లింగ్';

  @override
  String get dashScAttendance => 'హాజరు';

  @override
  String get dashScSuppliers => 'సరఫరాదారులు';

  @override
  String get dashScAddCustomer => 'కస్టమర్‌ని జోడించండి';

  @override
  String get dashScNewPurchasePo => 'కొత్త కొనుగోలు PO';

  @override
  String get dashScStaffClaim => 'సిబ్బంది క్లెయిమ్';

  @override
  String get dashScOnboardStaff => 'సిబ్బందిని చేర్చుకోండి';

  @override
  String get dashScGstRecords => 'GST రికార్డులు';

  @override
  String get dashScMarketingHub => 'మార్కెటింగ్ హబ్';

  @override
  String get dashScPurchaseBills => 'కొనుగోలు బిల్లులు';

  @override
  String get dashScNewPurchaseBill => 'కొత్త కొనుగోలు బిల్లు';

  @override
  String get dashScPurchaseReturns => 'కొనుగోలు రిటర్న్‌లు';

  @override
  String get dashScNewPurchaseReturn => 'కొత్త కొనుగోలు రిటర్న్';

  @override
  String get dashScSalesReturns => 'అమ్మకాల రిటర్న్‌లు';

  @override
  String get dashScStockManagement => 'స్టాక్ నిర్వహణ';

  @override
  String get dashScGodownWarehouse => 'గోడౌన్/గిడ్డంగి';

  @override
  String get dashScBarcodeGenerator => 'బార్‌కోడ్ జనరేటర్';

  @override
  String get dashScPaymentsLedger => 'చెల్లింపుల లెడ్జర్';

  @override
  String get dashScCompanyWallet => 'కంపెనీ వాలెట్';

  @override
  String get dashScLoyaltyRewards => 'లాయల్టీ రివార్డులు';

  @override
  String get dashScStaffPayroll => 'సిబ్బంది పేరోల్';

  @override
  String get dashScDoubleEntry => 'డబుల్ ఎంట్రీ అకౌంటింగ్';

  @override
  String get dashScDeliveryChallan => 'డెలివరీ చలాన్';

  @override
  String get dashScThemeCustomization => 'థీమ్ అనుకూలీకరణ';

  @override
  String get dashCardFinancialOverviewDesc =>
      'మీ బడ్జెట్‌కు వ్యతిరేకంగా నిల్వ, నగదు ప్రవాహం మరియు ఖర్చు మీటర్లు.';

  @override
  String get dashCardBalanceTrend => 'నిల్వ ధోరణి';

  @override
  String get dashCardBalanceTrendDesc =>
      'మునుపటి కాలంతో పోలికతో ఖాతా నిల్వ ధోరణి.';

  @override
  String get dashCardExpensesStructure => 'ఖర్చుల నిర్మాణం';

  @override
  String get dashCardExpensesStructureDesc =>
      'వర్గాలు మరియు శాతాలలో మొత్తం ఖర్చుల డోనట్ విభజన.';

  @override
  String get dashCardCashFlowTrend => 'నగదు ప్రవాహ ధోరణి';

  @override
  String get dashCardCashFlowTrendDesc =>
      'ఆదాయం, ఖర్చులు మరియు నికర నగదు ప్రవాహాన్ని పోల్చే చార్ట్.';

  @override
  String get dashCardExpCatTrend => 'ఖర్చు వర్గ ధోరణి';

  @override
  String get dashCardExpCatTrendDesc =>
      'ఖర్చు వర్గాలలో తేదీ వారీగా ఖర్చును చూపే చార్ట్.';

  @override
  String get dashCardNatureOfSpending => 'ఖర్చు స్వభావం';

  @override
  String get dashCardNatureOfSpendingDesc =>
      'తప్పనిసరి, అవసరం మరియు కోరిక ప్రకారం ఖర్చులను విశ్లేషించండి.';

  @override
  String get dashCardLastRecords => 'ఇటీవలి రికార్డులు';

  @override
  String get dashCardLastRecordsDesc =>
      'తేదీ మరియు సమయం ప్రకారం క్రమబద్ధీకరించిన తాజా ఆదాయ, ఖర్చు నమోదులు.';

  @override
  String get dashCardDailyAllowance => 'రోజువారీ ఖర్చు పరిమితి';

  @override
  String get dashCardDailyAllowanceDesc =>
      'మిగిలిన నెలవారీ బడ్జెట్ మరియు రోజుల ఆధారంగా రోజువారీ పరిమితి.';

  @override
  String get dashCardNoSpendStreak => 'ఖర్చు లేని వరుస రోజులు';

  @override
  String get dashCardNoSpendStreakDesc =>
      'ఖర్చు లేని వరుస రోజులు మరియు వారపు పురోగతిని ట్రాక్ చేయండి.';

  @override
  String get dashCardUpcomingCommitments => 'రాబోయే ఆర్థిక బాధ్యతలు';

  @override
  String get dashCardUpcomingCommitmentsDesc =>
      'పెండింగ్ బిల్లులు, షెడ్యూల్ చేసిన చెల్లింపులు, పునరుద్ధరణలు మరియు EMI బకాయిలు.';

  @override
  String get dashCardSpendingCalendar => 'ఖర్చు క్యాలెండర్';

  @override
  String get dashCardSpendingCalendarDesc =>
      'రోజువారీ ఖర్చు తీవ్రత మరియు వివరాలను చూపే నెలవారీ క్యాలెండർ.';

  @override
  String get dashCardSavingsRateDesc => 'ఎంచుకున్న కాలంలో ఆదా చేసిన ఆదాయ శాతం.';

  @override
  String get dashAddAnalyticsCardsTitle =>
      'ఆర్థిక విశ్లేషణ కార్డులను జోడించండి';

  @override
  String get dashAddAnalyticsCardsSub =>
      'మీ డాష్‌బోర్డ్‌కు జోడించడానికి విడ్జెట్‌లను ఎంచుకోండి. క్రింద నమూనా డేటా ఉంది.';

  @override
  String get dashAlreadyAdded => 'ఇప్పటికే జోడించబడింది';

  @override
  String get dashSamplePreview => 'నమూనా ప్రివ్యూ';

  @override
  String dashCardsSelectedCount(int count) {
    return '$count కార్డులు ఎంచుకోబడ్డాయి';
  }

  @override
  String get dashAddSelectedCards => 'ఎంచుకున్న కార్డులను జోడించండి';

  @override
  String get dashSelectPeriod => 'కాలాన్ని ఎంచుకోండి';

  @override
  String get dash7Days => '7 రోజులు';

  @override
  String get dash30Days => '30 రోజులు';

  @override
  String get dash90Days => '90 రోజులు';

  @override
  String get dashCurrentBalance => 'ప్రస్తుత నిల్వ';

  @override
  String dashPrevAmount(String amount) {
    return 'మునుపటి: $amount';
  }

  @override
  String get dashAvailableAccountBalance => 'అందుబాటులో ఉన్న ఖాతా నిల్వ';

  @override
  String get dashIncomeAboveZero => 'ఆదాయం (సున్నా కంటే ఎక్కువ)';

  @override
  String get dashExpensesBelowZero => 'ఖర్చులు (సున్నా కంటే తక్కువ)';

  @override
  String get dashNetCashFlow => 'నికర నగదు ప్రవాహం';

  @override
  String get dashNoRecordsFound =>
      'ఇంకా ఆదాయం లేదా ఖర్చు రికార్డులు కనుగొనబడలేదు.';

  @override
  String get dashNoMonthlyBudget =>
      'నెలవారీ బడ్జెట్ ఇంకా సెట్ చేయబడలేదు. రోజువారీ ఖర్చు పరిమితి కోసం బడ్జెట్ సెట్ చేయండి.';

  @override
  String get dashSetBudget => 'బడ్జెట్ సెట్ చేయండి';

  @override
  String dashPerDayAmount(String amount) {
    return '$amount / రోజు';
  }

  @override
  String dashDaysLeftInclToday(int days) {
    return 'ఈ రోజుతో సహా $days రోజులు మిగిలాయి';
  }

  @override
  String get dashBudget => 'బడ్జెట్';

  @override
  String get dashSpent => 'ఖర్చు చేసింది';

  @override
  String get dashNext7D => 'తదుపరి 7రో';

  @override
  String get dashNext15D => 'తదుపరి 15రో';

  @override
  String get dashNext30D => 'తదుపరి 30రో';

  @override
  String dashTotalColonAmount(String amount) {
    return 'మొత్తం: $amount';
  }

  @override
  String dashNoPendingCommitments(int days) {
    return 'రాబోయే $days రోజులలో పెండింగ్ బాధ్యతలు లేవు.';
  }

  @override
  String get dashDuePrefix => 'గడువు';

  @override
  String get dashCurrentStreak => 'ప్రస్తుత వరుస';

  @override
  String get dashLongest => 'అత్యధికం';

  @override
  String dashDaysCount(int days) {
    return '$days రోజులు';
  }

  @override
  String get dashBasedOnRecordedExpenses =>
      'నమోదైన ఖర్చుల ఆధారంగా (అంతర్గత బదిలీలు మినహా).';

  @override
  String get dashHighestPrefix => 'అత్యధికం:';

  @override
  String dashNoSpendDaysCount(int days) {
    return 'ఖర్చు లేని రోజులు: $days';
  }

  @override
  String get dashMust => 'తప్పనిసరి';

  @override
  String get dashNeed => 'అవసరం';

  @override
  String get dashWant => 'కోరిక';

  @override
  String get dashUnclassified => 'వర్గీకరించనిది';

  @override
  String get dashDayMon => 'సోమ';

  @override
  String get dashDayTue => 'మంగళ';

  @override
  String get dashDayWed => 'బుధ';

  @override
  String get dashDayThu => 'గురు';

  @override
  String get dashDayFri => 'శుక్ర';

  @override
  String get dashDaySat => 'శని';

  @override
  String get dashDaySun => 'ఆది';

  @override
  String get dashMonthJanShort => 'జన';

  @override
  String get dashMonthFebShort => 'ఫిబ్ర';

  @override
  String get dashMonthMarShort => 'మార్చి';

  @override
  String get dashMonthAprShort => 'ఏప్రి';

  @override
  String get dashMonthMayShort => 'మే';

  @override
  String get dashMonthJunShort => 'జూన్';

  @override
  String get dashMonthJulShort => 'జులై';

  @override
  String get dashMonthAugShort => 'ఆగ';

  @override
  String get dashMonthSepShort => 'సెప్టెం';

  @override
  String get dashMonthOctShort => 'అక్టో';

  @override
  String get dashMonthNovShort => 'నవం';

  @override
  String get dashMonthDecShort => 'డిసెం';

  @override
  String get subMobIndividualPlans => 'వ్యక్తిగత ప్లాన్‌లు';

  @override
  String get subMobTransparentPricingSub =>
      'పారదర్శక వార్షిక ధర — చేర్చబడిన ఫీచర్లను చూడటానికి ఏదైనా ప్లాన్‌పై క్లిక్ చేయండి.';

  @override
  String get subMobBadgeGetStarted => 'ప్రారంభించండి';

  @override
  String get subMobBadgeEveryday => 'రోజువారీ ఆర్థికం';

  @override
  String get subMobBadgeSmartInv => 'స్మార్ట్ పెట్టుబడి';

  @override
  String get subMobBadgePremium => 'ప్రీమియం యాక్సెస్';

  @override
  String get subMobPerMoShort => '/ నెల';

  @override
  String get subMobSave600 => 'ఏడాదికి ₹600 ఆదా';

  @override
  String get subMobSave3600 => 'ఏడాదికి ₹3,600 ఆదా';

  @override
  String get subMobSave4800 => 'ఏడాదికి ₹4,800 ఆదా';

  @override
  String get subMobCalcBasicTitle => 'ప్రాథమిక ఆర్థిక కాలిక్యులేటర్లు';

  @override
  String get subMobCalcStdTitle => 'ప్రామాణిక ఆర్థిక కాలిక్యులేటర్లు';

  @override
  String get subMobCalcAdvTitle => 'అధునాతన ఆర్థిక కాలిక్యులేటర్లు';

  @override
  String get subMobCalcFullTitle => 'ఆర్థిక కాలిక్యులేటర్లకు పూర్తి యాక్సెస్';

  @override
  String get subMobFree1 =>
      'డాష్‌బోర్డ్, బడ్జెట్ ప్లానర్ & ప్రాథమిక ఆదాయ/ఖర్చు ట్రాకింగ్';

  @override
  String get subMobFree2 => 'పెట్టుబడి పోర్ట్‌ఫోలియో & ప్రాథమిక రుణ మ్యాప్';

  @override
  String get subMobFree3 =>
      'మాన్యువల్ బిల్లులు, పునరుద్ధరణలు & నెలవారీ ఆర్థిక నివేదికలు';

  @override
  String get subMobFree4 =>
      'అపరిమిత లావాదేవీలు, 2 ఆర్థిక సమూహాలు & 15 బిల్లు విభజనలు';

  @override
  String get subMobFree6 => 'ఫైనాన్షియల్ ప్లానర్ & 5 సెగ్రిగేషన్ వాలెట్లు';

  @override
  String get subMobFree7 => '5 స్టోర్ లింక్‌లు & ప్రామాణిక రిఫరల్ రివార్డులు';

  @override
  String get subMobFree8 =>
      'ప్రాథమిక ఆర్థిక విశ్లేషణ, పాయింట్ చరిత్ర, క్యాలెండర్, నోట్స్, SSL/TLS & ప్రాథమిక మద్దతు';

  @override
  String get subMobStd1 =>
      'డాష్‌బోర్డ్, బడ్జెట్ ప్లానర్ & పూర్తి ఆదాయ/ఖర్చు నిర్వహణ';

  @override
  String get subMobStd2 => '5 పెట్టుబడి పోలికలు & రుణ స్నోబాల్ విశ్లేషణ';

  @override
  String get subMobStd3 =>
      'మాన్యువల్ బిల్లులు, పునరుద్ధరణలు, పాయింట్ చరిత్ర & వారంటీ వాల్ట్';

  @override
  String get subMobStd4 => 'కస్టమ్ నివేదికలు, డేటా ఎగుమతి & 2 బ్యాంక్ ఖాతాలు';

  @override
  String get subMobStd5 => '15 ఆర్థిక సమూహాలు & అపరిమిత బిల్లు విభజనలు';

  @override
  String get subMobStd7 => 'ఫైనాన్షియల్ ప్లానర్ & 15 సెగ్రిగేషన్ వాలెట్లు';

  @override
  String get subMobStd8 =>
      'FIN-PRO ప్రివ్యూ, ఆర్థిక సాధనాలు & ఆడిటర్ ఆహ్వానాలు';

  @override
  String get subMobStd9 => '10 స్టోర్ లింక్‌లు & 1.5x రిఫరల్ రివార్డులు';

  @override
  String get subMobStd10 =>
      'ప్రామాణిక ఆర్థిక విశ్లేషణ, క్యాలెండర్, నోట్స్, ప్రకటనలు లేని యాక్సెస్, SSL/TLS & ప్రాధాన్యత మద్దతు';

  @override
  String get subMobGro1 =>
      'ఫైనాన్షియల్ డాష్‌బోర్డ్, బడ్జెట్ ప్లానర్, ఆదాయం, ఖర్చులు & విభజన లక్ష్యాలు';

  @override
  String get subMobGro2 => '10 పెట్టుబడి పోలికలు & అధునాతన రుణ మ్యాప్';

  @override
  String get subMobGro3 => 'రుణ స్నోబాల్ & అవలాంచ్ వ్యూహాలు';

  @override
  String get subMobGro4 =>
      'ఆటోమేటిక్ బిల్లులు, పునరుద్ధరణలు, వారంటీ వాల్ట్ & SpendWise (3 ఉత్పత్తుల వరకు)';

  @override
  String get subMobGro5 =>
      'అధునాతన నివేదికలు, CA పన్ను ప్యాక్ & పాయింట్ చరిత్ర ఎగుమతి';

  @override
  String get subMobGro6 =>
      'మాన్యువల్ సయోధ్య, 5 బ్యాంక్ ఖాతాలు & తక్కువ నిల్వ హెచ్చరికలు';

  @override
  String get subMobGro7 =>
      'కనెక్ట్ అయిన వ్యక్తుల నెట్‌వర్క్, అపరిమిత సమూహాలు & బిల్లు విభజనలు';

  @override
  String get subMobGro9 => 'ఫైనాన్షియల్ ప్లానర్ & అపరిమిత సెగ్రిగేషన్ వాలెట్లు';

  @override
  String get subMobGro10 => 'పూర్తి FIN-PRO, ఆర్థిక సాధనాలు & ఆడిటర్ ఆహ్వానాలు';

  @override
  String get subMobGro11 =>
      '20 స్టోర్ లింక్‌లు & డీల్ క్రెడిట్‌లతో 2x రిఫరల్ రివార్డులు';

  @override
  String get subMobGro12 =>
      'అధునాతన ఆర్థిక విశ్లేషణ, క్యాలెండర్, నోట్స్, ప్రకటనలు లేని యాక్సెస్, SSL/TLS & ప్రత్యేక మద్దతు';

  @override
  String get subMobEli1 => 'పూర్తి ఫైనాన్షియల్ డాష్‌బోర్డ్ & బడ్జెట్ ప్లానర్';

  @override
  String get subMobEli2 => 'పూర్తి ఆదాయం & ఖర్చు నిర్వహణ';

  @override
  String get subMobEli3 => 'అపరిమిత పెట్టుబడి పోలికలు & విభజన లక్ష్యాలు';

  @override
  String get subMobEli4 => 'పూర్తి రుణ నిర్వహణ & రుణ చెల్లింపు ప్లానర్';

  @override
  String get subMobEli5 => 'ఆటోమేటిక్ బిల్లులు, పునరుద్ధరణలు & వారంటీ వాల్ట్';

  @override
  String get subMobEli6 => 'పూర్తి SpendWise యాక్సెస్';

  @override
  String get subMobEli7 =>
      'అధునాతన ఆర్థిక నివేదికలు, CA పన్ను ప్యాక్ & డేటా ఎగుమతి';

  @override
  String get subMobEli8 => 'ఆటో-సయోధ్య, బల్క్ వోచర్ ఆడిట్ & 10 బ్యాంక్ ఖాతాలు';

  @override
  String get subMobEli9 =>
      'పూర్తి వ్యక్తుల నెట్‌వర్క్ & అపరిమిత ఆర్థిక సమూహాలు';

  @override
  String get subMobEli10 =>
      'డాక్యుమెంట్ అప్‌లోడ్ & రిమైండర్‌లతో అపరిమిత స్ప్లిట్ & కలెక్ట్';

  @override
  String get subMobEli13 =>
      'పూర్తి FIN-PRO, ఆర్థిక సాధనాలు, డాక్యుమెంట్ డౌన్‌లోడ్ & ఆడిటర్ ఆహ్వానాలు';

  @override
  String get subMobEli14 =>
      'అపరిమిత స్టోర్ లింక్‌లు & డీల్ క్రెడిట్‌లతో 3x రిఫరల్ రివార్డులు';

  @override
  String get subMobEli15 =>
      'అన్ని ఆర్థిక విశ్లేషణ కార్డులు, పాయింట్ చరిత్ర, క్యాలెండర్, నోట్స్, ప్రకటనలు లేని యాక్సెస్, SSL/TLS & ప్రత్యేక మద్దతు';

  @override
  String get subMobCalcBasicSalary => 'ప్రాథమిక జీతం కాలిక్యులేటర్';

  @override
  String get subMobCalcBasicDaily => 'ప్రాథమిక రోజువారీ ఆర్థిక కాలిక్యులేటర్లు';

  @override
  String get subMobCalcStdDaily => 'ప్రామాణిక రోజువారీ ఆర్థిక కాలిక్యులేటర్లు';

  @override
  String get subMobCalcAdvDaily => 'అధునాతన రోజువారీ ఆర్థిక కాలిక్యులేటర్లు';

  @override
  String get subMobCalcAdvTaxSalary => 'అధునాతన పన్ను & జీతం కాలిక్యులేటర్లు';

  @override
  String get subMobCalcHomeAfford => 'ఇంటి కొనుగోలు సామర్థ్యం';

  @override
  String get subMobCalcLoanPrepay => 'రుణ ముందస్తు చెల్లింపు';

  @override
  String get subMobCalcLumpsum => 'లంప్సమ్';

  @override
  String get subMobCalcInflation => 'ద్రవ్యోల్బణ ప్రభావం';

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
  String get profManageAccount => 'ఖాతాను నిర్వహించండి';

  @override
  String get profSignOutThisAccount => 'ఈ ఖాతా నుండి సైన్ అవుట్ చేయండి';

  @override
  String get profSignOutThisConfirm =>
      'మీరు ఖచ్చితంగా ఈ ఖాతా నుండి సైన్ అవుట్ చేయాలనుకుంటున్నారా?';

  @override
  String get profSignedOutSuccess => 'విజయవంతంగా సైన్ అవుట్ అయ్యారు.';

  @override
  String get profSignOutAllTitle => 'అన్ని ఖాతాల నుండి సైన్ అవుట్ చేయాలా?';

  @override
  String get profSignOutAllConfirm =>
      'మీరు ఖచ్చితంగా కనెక్ట్ చేసిన అన్ని ఖాతాల నుండి సైన్ అవుట్ చేయాలనుకుంటున్నారా?';

  @override
  String get profSignOutAllBtn => 'అన్నీ సైన్ అవుట్';

  @override
  String get profSignedOutAllSuccess => 'అన్ని ఖాతాల నుండి సైన్ అవుట్ అయ్యారు.';

  @override
  String get profLocationIndia => 'IN భారత్';

  @override
  String get profEnterpriseCoreFooter => 'CLIKS v2.4.0 • ఎంటర్‌ప్రైజ్ కోర్';

  @override
  String get profAddAccount => 'ఖాతాను జోడించండి';

  @override
  String get profSignInBeta => 'మీ BETA ఖాతాతో సైన్ ఇన్ చేయండి.';

  @override
  String get profSignIn => 'సైన్ ఇన్';

  @override
  String get profCreateAccount => 'ఖాతాను సృష్టించండి';

  @override
  String get profCreateAccountSub => 'వ్యక్తిగత, చైల్డ్ లేదా వ్యాపార ఖాతా';

  @override
  String get profSecurityProtocolsUpper => 'భద్రతా ప్రోటోకాల్‌లు';

  @override
  String get profTwoFactorSoon => 'రెండు-కారకాల ప్రమాణీకరణ (త్వరలో)';

  @override
  String get profTwoFactorSub =>
      'డబుల్-లేయర్ MFA ప్రస్తుతం ప్లాట్‌ఫారమ్‌లో అందుబాటులో లేదు';

  @override
  String get profBiometricLogin => 'బయోమెట్రిక్ హార్డ్‌వేర్ లాగిన్';

  @override
  String get profBiometricSub => 'FaceID / TouchID తో అన్‌లాక్ చేయండి';

  @override
  String get profUpdateCorpPassword =>
      'కార్పొరేట్ పాస్‌వర్డ్‌ను అప్‌డేట్ చేయండి';

  @override
  String get profUpdateCorpPasswordSub =>
      'యాక్సెస్ ఆధారాలను సురక్షితంగా మార్చండి';

  @override
  String get profNotifsPrefsUpper => 'నోటిఫికేషన్లు & ప్రాధాన్యతలు';

  @override
  String get profSmsGateway => 'SMS రియల్-టైమ్ గేట్‌వే';

  @override
  String get profSmsGatewaySub => 'SMS ద్వారా అకౌంటింగ్ నిర్ధారణలను పొందండి';

  @override
  String get profEmailReportsSync => 'ఇమెయిల్ నివేదికల సింక్';

  @override
  String get profEmailReportsSyncSub => 'నెలవారీ సయోధ్యలను పొందండి';

  @override
  String get profDirectPushNotifs => 'డైరెక్ట్ పుష్ నోటిఫికేషన్లు';

  @override
  String get profDirectPushNotifsSub =>
      'ఇన్‌వాయిస్ సెటిల్‌మెంట్‌ల కోసం తక్షణ హెచ్చరికలు';

  @override
  String get profSystemSupportUpper => 'సిస్టమ్ & మద్దతు';

  @override
  String get profSettingsSub =>
      'కాన్ఫిగరేషన్లు మరియు యాప్ సెట్టింగ్‌లను నిర్వహించండి';

  @override
  String get profHelpSub => 'FAQ లను చూడండి మరియు మద్దతును సంప్రదించండి';

  @override
  String get profNotSignedIn => 'సైన్ ఇన్ కాలేదు';

  @override
  String get profIdentityAccessControl => 'గుర్తింపు & యాక్సెస్ నియంత్రణ';

  @override
  String get profSuperAdminUpper => 'సూపర్ అడ్మిన్';

  @override
  String get profLinkedProfiles => 'లింక్ చేసిన ప్రొఫైల్స్';

  @override
  String profActiveCount(int count) {
    return '$count క్రియాశీలం';
  }

  @override
  String get profSecurityTier => 'భద్రతా స్థాయి';

  @override
  String get profBiometricEnforced => 'బయోమెట్రిక్ అమలులో ఉంది';

  @override
  String get profStandardAuth => 'ప్రామాణిక ప్రామాణీకరణ';

  @override
  String get profTerritoryNode => 'ప్రాంత నోడ్';

  @override
  String get profIndiaNode => 'భారత్ (IN)';

  @override
  String get profHideProfiles => 'ప్రొఫైల్స్ దాచు';

  @override
  String get profSwitchProfile => 'ప్రొఫైల్ మార్చండి';

  @override
  String get profAvailableProfiles => 'అందుబాటులో ఉన్న గుర్తింపు ప్రొఫైల్స్';

  @override
  String get profNewProfile => 'కొత్త ప్రొఫైల్';

  @override
  String get profCreatedOn => 'సృష్టించిన తేదీ';

  @override
  String get profSignOutSessionSub =>
      'మీ క్రియాశీల కార్పొరేట్ సెషన్ నుండి సైన్ అవుట్ చేయండి';

  @override
  String get profTerminateSessionTitle => 'సెషన్‌ను ముగించాలా?';

  @override
  String get profTerminateSessionBody =>
      'మీరు ఖచ్చితంగా క్రియాశీల వ్యాపార సెషన్ నుండి డిస్‌కనెక్ట్ చేయాలనుకుంటున్నారా? మీరు సైన్ అవుట్ అవుతారు.';

  @override
  String get profTerminateBtn => 'ముగించు';

  @override
  String get profTerminateSecureSession => 'సురక్షిత సెషన్‌ను ముగించండి';

  @override
  String get profCurrentPassword => 'ప్రస్తుత పాస్‌వర్డ్';

  @override
  String get profEnterCurrentPassword => 'ప్రస్తుత పాస్‌వర్డ్‌ను నమోదు చేయండి';

  @override
  String get profNewPassword => 'కొత్త పాస్‌వర్డ్';

  @override
  String get profEnterNewPassword =>
      'కొత్త సురక్షిత పాస్‌వర్డ్‌ను నమోదు చేయండి';

  @override
  String get profUpdateBtn => 'అప్‌డేట్ చేయండి';
}
