// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Gujarati (`gu`).
class AppLocalizationsGu extends AppLocalizations {
  AppLocalizationsGu([String locale = 'gu']) : super(locale);

  @override
  String get appTitle => 'ક્લિક્સ';

  @override
  String get navBooks => 'હિસાબ';

  @override
  String get navPayments => 'ચુકવણી';

  @override
  String get navSocial => 'સોશિયલ';

  @override
  String get navDashboard => 'ડેશબોર્ડ';

  @override
  String get navAccounts => 'ખાતા';

  @override
  String get navIncome => 'આવક';

  @override
  String get navExpense => 'ખર્ચ';

  @override
  String get navPurchases => 'ખરીદી';

  @override
  String get navFalc => 'ફાલ્ક';

  @override
  String get navReport => 'રિપોર્ટ';

  @override
  String get navSettings => 'સેટિંગ્સ';

  @override
  String get navHelpSupport => 'મદદ અને સપોર્ટ';

  @override
  String get navReferEarn => 'રેફર કરો અને કમાઓ';

  @override
  String get navTransaction => 'વ્યવહાર';

  @override
  String get navSegregation => 'વિભાજન';

  @override
  String get navSplitCollect => 'સ્પ્લિટ અને કલેક્ટ';

  @override
  String get navPlanner => 'પ્લાનર';

  @override
  String get navPeople => 'લોકો';

  @override
  String get navProfile => 'પ્રોફાઇલ';

  @override
  String get navInventory => 'ઇન્વેન્ટરી';

  @override
  String get navFinPro => 'ફિનપ્રો';

  @override
  String get navSubscription => 'સબ્સ્ક્રિપ્શન';

  @override
  String get navTradingDocs => 'ટ્રેડિંગ ડૉક્સ';

  @override
  String get navPartnerLaunch => 'પાર્ટનર લોન્ચ';

  @override
  String get actionAddIncome => '+ આવક ઉમેરો';

  @override
  String get actionAddExpense => '+ ખર્ચ ઉમેરો';

  @override
  String get actionSaveChanges => 'ફેરફારો સાચવો';

  @override
  String get actionSaving => 'સાચવી રહ્યું છે…';

  @override
  String get actionCancel => 'રદ કરો';

  @override
  String get actionClose => 'બંધ કરો';

  @override
  String get actionRetry => 'ફરી પ્રયાસ કરો';

  @override
  String get actionEdit => 'સંપાદિત કરો';

  @override
  String get actionDelete => 'કાઢી નાખો';

  @override
  String get actionSyncData => 'ડેટા સિંક કરો';

  @override
  String get actionDownloadPdf => 'PDF ડાઉનલોડ કરો';

  @override
  String get settingsTitle => 'સેટિંગ્સ';

  @override
  String get settingsTabGeneral => 'સામાન્ય';

  @override
  String get settingsTabSecurity => 'સુરક્ષા';

  @override
  String get settingsTabNotifications => 'સૂચનાઓ';

  @override
  String get settingsTabAppearance => 'દેખાવ';

  @override
  String get settingsTabSubscription => 'સબ્સ્ક્રિપ્શન';

  @override
  String get settingsAppSection => 'એપ્લિકેશન સેટિંગ્સ';

  @override
  String get settingsLanguageLabel => 'ભાષા';

  @override
  String get settingsDefaultCurrency => 'ડિફોલ્ટ ચલણ';

  @override
  String get settingsTimezone => 'ટાઇમઝોન';

  @override
  String get settingsDateFormat => 'તારીખ ફોર્મેટ';

  @override
  String get settingsNumberFormat => 'નંબર ફોર્મેટ';

  @override
  String get settingsSavedSuccess => 'સેટિંગ્સ સફળતાપૂર્વક સાચવવામાં આવી.';

  @override
  String get settingsSaveError =>
      'ફેરફારો સાચવી શકાયા નથી. કૃપા કરીને ફરી પ્રયાસ કરો.';

  @override
  String get dashboardTitle => 'બુક્સ કન્સોલ';

  @override
  String get dashboardTotalIncome => 'કુલ આવક';

  @override
  String get dashboardTotalExpense => 'કુલ ખર્ચ';

  @override
  String get dashboardNetBalance => 'ચોખ્ખું બેલેન્સ';

  @override
  String get purchasesTitle => 'ખરીદી અને લોયલ્ટી પોઇન્ટ્સ';

  @override
  String get purchasesNoRecords => 'આ ખાતા માટે કોઈ ખરીદી મળી નથી.';

  @override
  String get peopleTitle => 'પીપલ નેટવર્ક';

  @override
  String get notificationsTitle => 'સૂચનાઓ';

  @override
  String get notificationsEmpty => 'કોઈ નવી સૂચના નથી.';

  @override
  String get authSignIn => 'સાઇન ઇન';

  @override
  String get authSignUp => 'સાઇન અપ';

  @override
  String get commonLoading => 'લોડ થઈ રહ્યું છે…';

  @override
  String get commonSearchHint => 'શોધો…';

  @override
  String get falcDownloadDocument => 'દસ્તાવેજ ડાઉનલોડ કરો';

  @override
  String itemCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count આઇટમ',
      one: '1 આઇટમ',
      zero: 'કોઈ આઇટમ નથી',
    );
    return '$_temp0';
  }

  @override
  String get booksCustomiseDashboard => 'ડેશબોર્ડ કસ્ટમાઇઝ કરો';

  @override
  String get booksQuickActionCenter => 'ઝડપી ક્રિયા કેન્દ્ર';

  @override
  String get booksIncomeVsExpense => 'આવક વિરુદ્ધ ખર્ચ';

  @override
  String get booksFundSegregation => 'ફંડ વિભાજન';

  @override
  String get plannerTitle => 'ચુકવણી પ્લાનર';

  @override
  String get plannerTabPaymentPlanner => 'ચુકવણી પ્લાનર';

  @override
  String get plannerTabMyPlans => 'મારી યોજનાઓ';

  @override
  String get plannerSchedulePayment => 'ચુકવણી શેડ્યૂલ કરો';

  @override
  String get plannerFilterAll => 'બધા';

  @override
  String get plannerFilterSend => 'મોકલો';

  @override
  String get plannerFilterReceived => 'મળેલ';

  @override
  String get splitTitle => 'સ્પ્લિટ અને કલેક્ટ';

  @override
  String get splitCreateNew => 'સ્પ્લિટ બનાવો';

  @override
  String get splitNoGroups => 'હજી સુધી કોઈ સ્પ્લિટ જૂથ નથી.';

  @override
  String get segregationTitle => 'ફંડ વિભાજન';

  @override
  String get segregationSetupWallet => 'લક્ષ્ય વૉલેટ સેટ કરો';

  @override
  String get segregationAddFunds => 'ફંડ ઉમેરો';

  @override
  String get segregationClaimGoal => 'લક્ષ્ય ક્લેમ કરો';

  @override
  String get segregationNoWallets => 'હજી સુધી કોઈ લક્ષ્ય વૉલેટ નથી.';

  @override
  String get transactionTitle => 'વ્યવહારો';

  @override
  String get transactionTabReceivables => 'લેવાના';

  @override
  String get transactionTabPayables => 'ચૂકવવાના';

  @override
  String get transactionTabRegisters => 'રજિસ્ટર';

  @override
  String get transactionTabOverdue => 'બાકી મુદત';

  @override
  String get transactionAddTitle => 'વ્યવહાર ઉમેરો';

  @override
  String get transactionReceivePayment => 'ચુકવણી મેળવો';

  @override
  String get transactionPaySupplier => 'સપ્લાયરને ચૂકવો';

  @override
  String get peopleAddContact => 'સંપર્ક ઉમેરો';

  @override
  String get peopleLogTransaction => 'વ્યવહાર નોંધો';

  @override
  String get peopleToReceive => 'લેવાના';

  @override
  String get peopleToPay => 'ચૂકવવાના';

  @override
  String get peopleTabContacts => 'સંપર્કો';

  @override
  String get peopleTabGroups => 'નાણાકીય જૂથો';

  @override
  String get peopleTabRequests => 'વિનંતીઓ';

  @override
  String get peopleTabGlobalLedger => 'વૈશ્વિક ખાતાવહી';

  @override
  String get peoplePendingRequest => 'બાકી વિનંતી';

  @override
  String get peopleEnrollNewContact => 'નવો સંપર્ક ઉમેરો';

  @override
  String get peopleFullName => 'પૂરું નામ *';

  @override
  String get peopleNetworkRole => 'નેટવર્ક ભૂમિકા';

  @override
  String get peopleCompanyLabel => 'કંપનીનું નામ';

  @override
  String get peoplePhoneContact => 'ફોન નંબર *';

  @override
  String get peopleEmailAddress => 'ઇ-મેલ (bnxmail) *';

  @override
  String get peopleCreateContactNode => 'સંપર્ક બનાવો';

  @override
  String get peopleNewFinancialGroup => 'નવું નાણાકીય જૂથ';

  @override
  String get peopleGroupTitle => 'જૂથનું શીર્ષક *';

  @override
  String get peopleGroupModel => 'જૂથ નાણાકીય મોડેલ';

  @override
  String get peopleCreateGroup => 'જૂથ બનાવો';

  @override
  String get peopleOpenLedger => 'ખાતાવહી ખોલો';

  @override
  String get peopleContributed => 'યોગદાન';

  @override
  String get peopleExpenses => 'ખર્ચ';

  @override
  String get falcSubtitle =>
      'તમારા વ્યક્તિગત નાણાંની ગણતરી, તુલના અને આયોજન કરો.';

  @override
  String get falcReset => 'રીસેટ કરો';

  @override
  String get falcExportCsv => 'CSV નિકાસ કરો';

  @override
  String get falcPrint => 'પ્રિન્ટ કરો';

  @override
  String get falcNormalDownload => 'સામાન્ય ડાઉનલોડ';

  @override
  String get falcPasswordProtectedDownload => 'પાસવર્ડ સુરક્ષિત ડાઉનલોડ';

  @override
  String get falcSetPassword => 'પાસવર્ડ સેટ કરો *';

  @override
  String get falcConfirmPassword => 'પાસવર્ડની પુષ્ટિ કરો *';

  @override
  String get falcSecureDownload => 'સુરક્ષિત ડાઉનલોડ';

  @override
  String get reportTitle => 'નાણાકીય અહેવાલો';

  @override
  String get reportMonthly => 'માસિક અહેવાલ';

  @override
  String get reportIncomeExpenses => 'આવક અને ખર્ચ';

  @override
  String get reportIncomeStatement => 'આવક નિવેદન';

  @override
  String get reportExpenseStatement => 'ખર્ચ નિવેદન';

  @override
  String get purchaseSubtitle =>
      'તમારા ખરીદી બિલ, સ્ટોર મુજબ લોયલ્ટી બેલેન્સ અને વોરંટી ઉત્પાદનોને એક જગ્યાએ ટ્રૅક કરો.';

  @override
  String get purchaseActiveIntegrations => 'સક્રિય સ્ટોર જોડાણો';

  @override
  String get purchaseRequestedByMerchant => 'વેપારી દ્વારા વિનંતી';

  @override
  String get purchaseAccept => 'સ્વીકારો';

  @override
  String get purchaseReject => 'નકારો';

  @override
  String get purchaseLoyaltyPoints => 'લોયલ્ટી પોઇન્ટ્સ';

  @override
  String get purchaseAvailableBalance => 'ઉપલબ્ધ બેલેન્સ';

  @override
  String get purchaseLifetimeEarned => 'કુલ કમાયેલ';

  @override
  String get purchaseTotalRedeemed => 'કુલ વપરાયેલ';

  @override
  String get purchaseLinkStore => 'સ્ટોર લિંક કરો';

  @override
  String get purchaseTabStoreBalances => 'સ્ટોર પોઇન્ટ્સ અને બેલેન્સ';

  @override
  String get purchaseTabPointLedger => 'પોઇન્ટ ઇતિહાસ ખાતાવહી';

  @override
  String get purchaseTabInvoices => 'ખરીદી બિલો';

  @override
  String get purchaseTabWarranty => 'વોરંટી ઉત્પાદનો';

  @override
  String get purchaseNoStoreLoyalty => 'કોઈ સ્ટોર લોયલ્ટી પોઇન્ટ્સ મળ્યા નથી';

  @override
  String get purchaseViewItems => 'આઇટમ જુઓ >';

  @override
  String get purchaseSearchInvoice => 'બિલ # શોધો...';

  @override
  String get purchaseFilterByShop => 'દુકાન મુજબ ફિલ્ટર કરો';

  @override
  String get purchaseAllAccounts => 'બધા ખાતા';
}
