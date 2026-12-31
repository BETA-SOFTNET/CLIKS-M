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
  String get booksCustomiseDashboard => 'డాష్‌బోర్డ్ అనుకూలీకరించండి';

  @override
  String get booksQuickActionCenter => 'త్వరిత చర్య కేంద్రం';

  @override
  String get booksIncomeVsExpense => 'ఆదాయం vs ఖర్చు';

  @override
  String get booksFundSegregation => 'నిధుల విభజన';

  @override
  String get plannerTitle => 'చెల్లింపు ప్లానర్';

  @override
  String get plannerTabPaymentPlanner => 'చెల్లింపు ప్లానర్';

  @override
  String get plannerTabMyPlans => 'నా ప్రణాళికలు';

  @override
  String get plannerSchedulePayment => 'చెల్లింపు షెడ్యూల్ చేయండి';

  @override
  String get plannerFilterAll => 'అన్నీ';

  @override
  String get plannerFilterSend => 'పంపు';

  @override
  String get plannerFilterReceived => 'స్వీకరించబడింది';

  @override
  String get splitTitle => 'స్ప్లిట్ & కలెక్ట్';

  @override
  String get splitCreateNew => 'స్ప్లిట్ సృష్టించండి';

  @override
  String get splitNoGroups => 'ఇంకా స్ప్లిట్ గ్రూపులు లేవు.';

  @override
  String get segregationTitle => 'నిధుల విభజన';

  @override
  String get segregationSetupWallet => 'లక్ష్య వాలెట్ సెట్ చేయండి';

  @override
  String get segregationAddFunds => 'నిధులు జోడించండి';

  @override
  String get segregationClaimGoal => 'లక్ష్యాన్ని క్లెయిమ్ చేయండి';

  @override
  String get segregationNoWallets => 'ఇంకా లక్ష్య వాలెట్లు లేవు.';

  @override
  String get transactionTitle => 'లావాదేవీలు';

  @override
  String get transactionTabReceivables => 'రావలసినవి';

  @override
  String get transactionTabPayables => 'చెల్లించవలసినవి';

  @override
  String get transactionTabRegisters => 'రిజిస్టర్లు';

  @override
  String get transactionTabOverdue => 'గడువు మించినవి';

  @override
  String get transactionAddTitle => 'లావాదేవీ జోడించండి';

  @override
  String get transactionReceivePayment => 'చెల్లింపు స్వీకరించండి';

  @override
  String get transactionPaySupplier => 'సరఫరాదారుకు చెల్లించండి';

  @override
  String get peopleAddContact => 'సంప్రదింపు జోడించండి';

  @override
  String get peopleLogTransaction => 'లావాదేవీ నమోదు చేయండి';

  @override
  String get peopleToReceive => 'రావలసినది';

  @override
  String get peopleToPay => 'చెల్లించవలసినది';

  @override
  String get peopleTabContacts => 'సంప్రదింపులు';

  @override
  String get peopleTabGroups => 'ఆర్థిక సమూహాలు';

  @override
  String get peopleTabRequests => 'అభ్యర్థనలు';

  @override
  String get peopleTabGlobalLedger => 'గ్లోబల్ లెడ్జర్';

  @override
  String get peoplePendingRequest => 'పెండింగ్ అభ్యర్థన';

  @override
  String get peopleEnrollNewContact => 'కొత్త సంప్రదింపు చేర్చండి';

  @override
  String get peopleFullName => 'పూర్తి పేరు *';

  @override
  String get peopleNetworkRole => 'నెట్‌వర్క్ పాత్ర';

  @override
  String get peopleCompanyLabel => 'కంపెనీ పేరు';

  @override
  String get peoplePhoneContact => 'ఫోన్ నంబర్ *';

  @override
  String get peopleEmailAddress => 'ఇ-మెయిల్ (bnxmail) *';

  @override
  String get peopleCreateContactNode => 'సంప్రదింపు సృష్టించండి';

  @override
  String get peopleNewFinancialGroup => 'కొత్త ఆర్థిక సమూహం';

  @override
  String get peopleGroupTitle => 'సమూహం శీర్షిక *';

  @override
  String get peopleGroupModel => 'సమూహ ఆర్థిక నమూనా';

  @override
  String get peopleCreateGroup => 'సమూహం సృష్టించండి';

  @override
  String get peopleOpenLedger => 'లెడ్జర్ తెరవండి';

  @override
  String get peopleContributed => 'విరాళం';

  @override
  String get peopleExpenses => 'ఖర్చులు';

  @override
  String get falcSubtitle =>
      'మీ వ్యక్తిగత ఆర్థికాలను లెక్కించండి, పోల్చండి మరియు ప్లాన్ చేయండి.';

  @override
  String get falcReset => 'రీసెట్';

  @override
  String get falcExportCsv => 'CSV ఎగుమతి';

  @override
  String get falcPrint => 'ప్రింట్';

  @override
  String get falcNormalDownload => 'సాధారణ డౌన్‌లోడ్';

  @override
  String get falcPasswordProtectedDownload => 'పాస్‌వర్డ్ రక్షిత డౌన్‌లోడ్';

  @override
  String get falcSetPassword => 'పాస్‌వర్డ్ సెట్ చేయండి *';

  @override
  String get falcConfirmPassword => 'పాస్‌వర్డ్ నిర్ధారించండి *';

  @override
  String get falcSecureDownload => 'సురక్షిత డౌన్‌లోడ్';

  @override
  String get reportTitle => 'ఆర్థిక నివేదికలు';

  @override
  String get reportMonthly => 'నెలవారీ నివేదిక';

  @override
  String get reportIncomeExpenses => 'ఆదాయం & ఖర్చులు';

  @override
  String get reportIncomeStatement => 'ఆదాయ ప్రకటన';

  @override
  String get reportExpenseStatement => 'వ్యయ ప్రకటన';

  @override
  String get purchaseSubtitle =>
      'మీ క్రాస్-స్టోర్ కొనుగోలు బిల్లులు, స్టోర్ వారీగా లాయల్టీ బ్యాలెన్స్‌లు మరియు వారంటీ ఉత్పత్తులను ఒకే చోట ట్రాక్ చేయండి.';

  @override
  String get purchaseActiveIntegrations => 'సక్రియ స్టోర్ అనుసంధానాలు';

  @override
  String get purchaseRequestedByMerchant => 'వ్యాపారి అభ్యర్థించారు';

  @override
  String get purchaseAccept => 'ఆమోదించు';

  @override
  String get purchaseReject => 'తిరస్కరించు';

  @override
  String get purchaseLoyaltyPoints => 'లాయల్టీ పాయింట్లు';

  @override
  String get purchaseAvailableBalance => 'అందుబాటులో ఉన్న నిల్వ';

  @override
  String get purchaseLifetimeEarned => 'మొత్తం సంపాదించినది';

  @override
  String get purchaseTotalRedeemed => 'మొత్తం వినియోగించినది';

  @override
  String get purchaseLinkStore => 'స్టోర్ లింక్ చేయండి';

  @override
  String get purchaseTabStoreBalances => 'స్టోర్ పాయింట్లు & నిల్వలు';

  @override
  String get purchaseTabPointLedger => 'పాయింట్ చరిత్ర లెడ్జర్';

  @override
  String get purchaseTabInvoices => 'కొనుగోలు ఇన్‌వాయిస్‌లు';

  @override
  String get purchaseTabWarranty => 'వారంటీ ఉత్పత్తులు';

  @override
  String get purchaseNoStoreLoyalty => 'స్టోర్ లాయల్టీ పాయింట్లు లేవు';

  @override
  String get purchaseViewItems => 'అంశాలు చూడండి >';

  @override
  String get purchaseSearchInvoice => 'ఇన్‌వాయిస్ # వెతకండి...';

  @override
  String get purchaseFilterByShop => 'దుకాణం ద్వారా ఫిల్టర్ చేయండి';

  @override
  String get purchaseAllAccounts => 'అన్ని ఖాతాలు';
}
