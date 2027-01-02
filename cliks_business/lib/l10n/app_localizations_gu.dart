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
  String get incomeSubtitle => 'તમારા આવકના સ્ત્રોતોને ટ્રૅક કરો અને મેનેજ કરો';

  @override
  String get incomeTabFixed => 'નિશ્ચિત આવક';

  @override
  String get incomeTabAdditional => 'વધારાની આવક';

  @override
  String get incomeMobileTabAll => 'બધા';

  @override
  String get incomeMobileTabFixed => 'નિશ્ચિત';

  @override
  String get incomeMobileTabAdditional => 'વધારાની';

  @override
  String get incomeAdd => 'આવક ઉમેરો';

  @override
  String get incomeAddFixed => 'નિશ્ચિત આવક ઉમેરો';

  @override
  String get incomeAddAdditional => 'વધારાની આવક ઉમેરો';

  @override
  String get incomeEdit => 'આવક સંપાદિત કરો';

  @override
  String get incomeEditFixed => 'નિશ્ચિત આવક સંપાદિત કરો';

  @override
  String get incomeEditAdditional => 'વધારાની આવક સંપાદિત કરો';

  @override
  String get incomeAddedSuccess => 'આવક ઉમેરવામાં આવી.';

  @override
  String get incomeUpdatedSuccess => 'આવક અપડેટ કરવામાં આવી.';

  @override
  String incomeDeletedSuccess(String source) {
    return '$source કાઢી નાખવામાં આવ્યું.';
  }

  @override
  String get incomeDeleteDialogTitle => 'આવકની નોંધ કાઢી નાખો';

  @override
  String incomeDeleteConfirm(String source, String amount) {
    return 'શું તમે ખરેખર \"$source\" (₹$amount) ને કાઢી નાખવા માંગો છો?';
  }

  @override
  String get incomeDeleteError => 'આવકની નોંધ કાઢી શકાઈ નથી.';

  @override
  String get incomeSaveError =>
      'આવકની નોંધ સાચવી શકાઈ નથી. કૃપા કરીને ફરી પ્રયાસ કરો.';

  @override
  String get incomeSelectAccountTitle => 'ખાતું પસંદ કરો';

  @override
  String get incomeSelectAccountBody =>
      'આવકની નોંધો જોવા અને મેનેજ કરવા માટે સાઇન ઇન કરો અને સક્રિય ખાતું પસંદ કરો.';

  @override
  String get incomeSearchHint => 'આવકના સ્ત્રોતો શોધો...';

  @override
  String get incomeFilter => 'ફિલ્ટર';

  @override
  String get incomeFilterTitle => 'આવક ફિલ્ટર કરો';

  @override
  String get incomeReset => 'રીસેટ';

  @override
  String get incomeCategoryLabel => 'શ્રેણી';

  @override
  String get incomeDateRangeLabel => 'તારીખ શ્રેણી';

  @override
  String get incomeAllAccounts => 'બધા ખાતા';

  @override
  String get incomeRecurringRevenue => 'આવર્તક આવક';

  @override
  String get incomeRecurringShort => 'આવર્તક';

  @override
  String get incomeMonthlyStable => 'માસિક સ્થિર આવક';

  @override
  String get incomeActiveSources => 'સક્રિય સ્ત્રોતો';

  @override
  String get incomeSourcesShort => 'સ્ત્રોતો';

  @override
  String incomeActiveCountLabel(int count) {
    return '$count સક્રિય';
  }

  @override
  String incomeRecordedEntries(int count) {
    return '$count નોંધાયેલ એન્ટ્રીઓ';
  }

  @override
  String incomeAcrossCategories(int count) {
    return '$count શ્રેણીઓમાં';
  }

  @override
  String get incomeLoadingServer => 'સર્વર પરથી લોડ થઈ રહ્યું છે...';

  @override
  String get incomeEmpty => 'કોઈ આવકની નોંધ મળી નથી.';

  @override
  String get incomeEmptyForAccount => 'આ ખાતા માટે કોઈ આવકની નોંધ મળી નથી.';

  @override
  String get incomeColName => 'નામ';

  @override
  String get incomeColDescription => 'વર્ણન';

  @override
  String get incomeColDate => 'તારીખ';

  @override
  String get incomeColSchedule => 'શેડ્યૂલ';

  @override
  String get incomeColTime => 'સમય';

  @override
  String get incomeColAmount => 'રકમ';

  @override
  String get incomeColActions => 'ક્રિયાઓ';

  @override
  String get incomeFieldAmount => 'રકમ';

  @override
  String get incomeFieldAmountRequired => 'રકમ (₹) *';

  @override
  String get incomeFieldDate => 'તારીખ';

  @override
  String get incomeFieldDateRequired => 'તારીખ *';

  @override
  String get incomeFieldTime => 'સમય';

  @override
  String get incomeFieldSchedule => 'શેડ્યૂલ';

  @override
  String get incomeFieldPaymentMode => 'ચુકવણીની રીત';

  @override
  String get incomeFieldNotes => 'નોંધો';

  @override
  String get incomeFieldSourceRequired => 'સ્ત્રોતનું નામ *';

  @override
  String get incomeHintSource => 'દા.ત. ક્લાયન્ટ ચુકવણી, વેચાણ, પગાર';

  @override
  String get incomeHintFixedSource => 'દા.ત. માસિક પગાર, બોનસ';

  @override
  String get incomeFieldDescription => 'વર્ણન';

  @override
  String get incomeHintDescription => 'વૈકલ્પિક વિગતો...';

  @override
  String get incomeFieldNotesOptional => 'નોંધો / સંદર્ભ (વૈકલ્પિક)';

  @override
  String get incomeHintNotes => 'દા.ત. વ્યવહાર ID, રસીદ #, અથવા ટિપ્પણી';

  @override
  String get incomeFieldAccountRequired => 'ખાતું *';

  @override
  String get incomeSelectAccountHint => 'ખાતું પસંદ કરો';

  @override
  String get incomeAssociatedWallet => 'સંકળાયેલ વૉલેટ';

  @override
  String get incomeNoWallet => 'કોઈ વૉલેટ નથી';

  @override
  String get incomeValidationSourceRequired => 'સ્ત્રોતનું નામ જરૂરી છે';

  @override
  String get incomeValidationIncomeSourceRequired => 'આવકનો સ્ત્રોત જરૂરી છે';

  @override
  String get incomeValidationAmountInvalid => 'માન્ય રકમ દાખલ કરો';

  @override
  String get incomeActionView => 'જુઓ';

  @override
  String get incomeActionSave => 'સાચવો';

  @override
  String get incomeActionSaveIncome => 'આવક સાચવો';

  @override
  String get incomeScheduleMonthly => 'માસિક';

  @override
  String get incomeScheduleWeekly => 'સાપ્તાહિક';

  @override
  String get incomeScheduleQuarterly => 'ત્રિમાસિક';

  @override
  String get incomeScheduleYearly => 'વાર્ષિક';

  @override
  String get incomeScheduleDaily => 'દૈનિક';

  @override
  String get incomeScheduleOneTime => 'એક વખત';

  @override
  String get incomeDateAll => 'બધી તારીખો';

  @override
  String get incomeDateToday => 'આજે';

  @override
  String get incomeDateThisWeek => 'આ અઠવાડિયે';

  @override
  String get incomeDateThisMonth => 'આ મહિને';

  @override
  String get incomeDateLastMonth => 'ગયા મહિને';

  @override
  String get incomeDateThisYear => 'આ વર્ષે';

  @override
  String get incomeCatAll => 'બધી શ્રેણીઓ';

  @override
  String get incomeCatSalesRevenue => 'વેચાણ અને આવક';

  @override
  String get incomeCatClientRetainer => 'ક્લાયન્ટ રિટેઇનર';

  @override
  String get incomeCatBusiness => 'વ્યવસાય';

  @override
  String get incomeCatFreelance => 'ફ્રીલાન્સ';

  @override
  String get incomeCatInvestmentReturn => 'રોકાણ વળતર';

  @override
  String get incomeCatInvestment => 'રોકાણ';

  @override
  String get incomeCatConsulting => 'કન્સલ્ટિંગ';

  @override
  String get incomeCatSalary => 'પગાર';

  @override
  String get incomeCatRentIncome => 'ભાડાની આવક';

  @override
  String get incomeCatDividends => 'ડિવિડન્ડ';

  @override
  String get incomeCatGift => 'ભેટ';

  @override
  String get incomeCatBonus => 'બોનસ';

  @override
  String get incomeCatOtherIncome => 'અન્ય આવક';

  @override
  String get incomeCatOther => 'અન્ય';

  @override
  String get incomePayUpi => 'યુપીઆઈ (UPI)';

  @override
  String get incomePayBankTransfer => 'બેંક ટ્રાન્સફર';

  @override
  String get incomePayCash => 'રોકડ';

  @override
  String get incomePayCard => 'કાર્ડ';

  @override
  String get incomePayCheque => 'ચેક';

  @override
  String get incomePayNetBanking => 'નેટ બેંકિંગ';

  @override
  String get expenseTitle => 'ખર્ચ';

  @override
  String get expenseSubtitle =>
      'તમારી ખર્ચ કરવાની ટેવ પર નજર રાખો અને નિયંત્રણ કરો';

  @override
  String get expenseTotalSpend => 'કુલ ખર્ચ';

  @override
  String get expenseUpdatedLive => 'લાઇવ અપડેટ';

  @override
  String get expenseDailyAverage => 'દૈનિક સરેરાશ';

  @override
  String get expenseDailyAvgShort => 'દૈનિક સરેરાશ';

  @override
  String get expensePerDayAnalysis => 'દૈનિક વિશ્લેષણ';

  @override
  String get expenseTotalTransactions => 'કુલ વ્યવહારો';

  @override
  String get expenseRecordsLabel => 'રેકોર્ડ્સ';

  @override
  String expenseAcrossCategories(int count) {
    return '$count શ્રેણીઓમાં';
  }

  @override
  String get expenseSearchHint => 'ખર્ચ શોધો...';

  @override
  String get expenseFilterTitle => 'ખર્ચ ફિલ્ટર કરો';

  @override
  String get expenseTabExpenses => 'ખર્ચ';

  @override
  String get expenseTabFixed => 'નિશ્ચિત ખર્ચ';

  @override
  String get expenseTabAdditional => 'વધારાનો ખર્ચ';

  @override
  String get expenseTabSpendWise => 'SpendWise';

  @override
  String get expenseNoExpensesFound => 'કોઈ ખર્ચ મળ્યો નથી.';

  @override
  String get expenseNoRecordsCreate =>
      'કોઈ રેકોર્ડ મળ્યા નથી. બનાવવા માટે ઉપરના ઉમેરો બટન પર ક્લિક કરો.';

  @override
  String get expenseDeleteConfirmTitle => 'ખર્ચ કાઢી નાખવો?';

  @override
  String expenseDeleteConfirmMessage(String title, String amount) {
    return 'શું તમે ખરેખર \"$title\" ($amount) કાઢી નાખવા માંગો છો?';
  }

  @override
  String get expenseDeletedSuccess => 'ખર્ચ કાઢી નાખ્યો.';

  @override
  String get expenseDeleteError => 'ખર્ચ કાઢી શકાયો નહીં.';

  @override
  String get expenseLoadError => 'ખર્ચ લોડ કરી શક્યા નહીં.';

  @override
  String expenseIncompleteWarning(int count) {
    return '$count ખર્ચ રેકોર્ડમાં વિગતો ખૂટે છે. ખૂટતી રકમ કુલ રકમમાં સામેલ નથી.';
  }

  @override
  String get expenseCatOfficeRent => 'ઓફિસ ભાડું';

  @override
  String get expenseCatUtilities => 'ઉપયોગિતાઓ';

  @override
  String get expenseCatUtilitiesBills => 'ઉપયોગિતાઓ અને બિલ';

  @override
  String get expenseCatHardwareSupplies => 'હાર્ડવેર સામાન';

  @override
  String get expenseCatSuppliesHardware => 'સામાન અને હાર્ડવેર';

  @override
  String get expenseCatStaffPayroll => 'સ્ટાફ અને પગાર';

  @override
  String get expenseCatTravel => 'મુસાફરી';

  @override
  String get expenseCatTravelFuel => 'મુસાફરી અને ઇંધણ';

  @override
  String get expenseCatSoftwareTools => 'સોફ્ટવેર અને ટૂલ્સ';

  @override
  String get expenseCatFoodTea => 'ખોરાક અને ચા';

  @override
  String get expenseCatFoodRefreshments => 'ખોરાક અને નાસ્તો';

  @override
  String get expenseCatOther => 'અન્ય ખર્ચ';

  @override
  String get expenseCatGeneral => 'સામાન્ય';

  @override
  String get expenseDateLast7Days => 'છેલ્લા 7 દિવસ';

  @override
  String get expenseDateThisQuarter => 'આ ત્રિમાસિક';

  @override
  String get expenseTypeFixed => 'નિશ્ચિત';

  @override
  String get expenseTypeAdditional => 'વધારાનો';

  @override
  String get expenseTooltipEdit => 'ખર્ચ સંપાદિત કરો';

  @override
  String get expenseTooltipDelete => 'ખર્ચ કાઢી નાખો';

  @override
  String get expenseSourceNameLabel => 'સ્રોતનું નામ';

  @override
  String get expenseAddFixedTitle => 'નિશ્ચિત ખર્ચ ઉમેરો';

  @override
  String get expenseEditFixedTitle => 'નિશ્ચિત ખર્ચ સંપાદિત કરો';

  @override
  String get expenseAddAdditionalTitle => 'વધારાનો ખર્ચ ઉમેરો';

  @override
  String get expenseEditAdditionalTitle => 'વધારાનો ખર્ચ સંપાદિત કરો';

  @override
  String get expenseAddFixedButton => 'નિશ્ચિત ખર્ચ ઉમેરો';

  @override
  String get expenseAddAdditionalButton => 'વધારાનો ખર્ચ ઉમેરો';

  @override
  String get expenseAddSpendWiseButton => 'SpendWise ઉત્પાદન ઉમેરો';

  @override
  String get expenseFieldNameRequired => 'ખર્ચનું નામ *';

  @override
  String get expenseHintFixedName => 'દા.ત. ઓફિસ ભાડું';

  @override
  String get expenseHintAdditionalName => 'દા.ત. તાત્કાલિક લેપટોપ રિપેર';

  @override
  String get expenseSyncError =>
      'સ્થાનિક રીતે સાચવ્યું; સર્વર સાથે સિંક કરી શકાયું નહીં.';

  @override
  String get expenseSpendWiseSubtitle =>
      'માલિકીના ઉત્પાદનો, વોરંટી અને જાળવણી અથવા ચાલુ ખર્ચને ટ્રેક કરો.';

  @override
  String get expenseSpendWiseTotalProducts => 'કુલ ઉત્પાદનો';

  @override
  String get expenseSpendWiseTotalPurchase => 'કુલ ખરીદ મૂલ્ય';

  @override
  String get expenseSpendWiseTotalAdditional => 'કુલ વધારાનો ખર્ચ';

  @override
  String get expenseSpendWiseEmpty =>
      'હજી સુધી કોઈ SpendWise ઉત્પાદન નથી. ઉમેરવા માટે ઉપર + SpendWise ઉત્પાદન ઉમેરો પર ક્લિક કરો.';

  @override
  String expenseSpendWiseRowSummary(String purchase, String additional) {
    return 'ખરીદી: $purchase • વધારાનો: $additional';
  }

  @override
  String get expenseSpendWiseFieldName => 'ઉત્પાદનનું નામ *';

  @override
  String get expenseSpendWiseFieldPurchase => 'ખરીદ મૂલ્ય (₹) *';

  @override
  String get expenseSpendWiseFieldAdditional => 'વધારાનો ખર્ચ (₹)';

  @override
  String get expenseEditTitle => 'ખર્ચ સંપાદિત કરો';

  @override
  String get expenseAddedSuccess => 'ખર્ચ ઉમેર્યો.';

  @override
  String get expenseUpdatedSuccess => 'ખર્ચ અપડેટ કર્યો.';

  @override
  String get expenseSaveError => 'ખર્ચ સાચવી શકાયો નહીં.';

  @override
  String get expenseRecordedSuccess => 'ખર્ચ નોંધાયો.';

  @override
  String get expenseSaveEntryButton => 'ખર્ચ એન્ટ્રી સાચવો';

  @override
  String get expenseFieldSourceNameRequired => 'સ્રોતનું નામ *';

  @override
  String get expenseFieldPaidToDesc => 'ચૂકવેલ / વિગત';

  @override
  String get expenseTabMoneyOut => 'ખર્ચ (પૈસા બહાર)';

  @override
  String get expenseAccountChangedReopen =>
      'સક્રિય ખાતું બદલાયું છે. સંપાદિત કરવા માટે ખર્ચ ફરીથી ખોલો.';

  @override
  String get expenseValidationEnterDesc => 'કૃપા કરીને વિગત દાખલ કરો';

  @override
  String get expenseValidationEnterAmount => 'કૃપા કરીને માન્ય રકમ દાખલ કરો';

  @override
  String get expenseValidationSelectCategory => 'કૃપા કરીને શ્રેણી પસંદ કરો';

  @override
  String get expenseNotesRefLabel => 'નોંધ / સંદર્ભ (વૈકલ્પિક)';

  @override
  String get expenseNotesRefHint =>
      'દા.ત. ટ્રાન્ઝેક્શન આઈડી, રસીદ #, અથવા નોંધ';

  @override
  String get expenseCloseDialogTooltip => 'સંવાદ બંધ કરો';

  @override
  String get expenseCatFood => 'ખોરાક';

  @override
  String get expenseCatShopping => 'ખરીદી';

  @override
  String get expenseCatRent => 'ભાડું';

  @override
  String get expenseCatEducation => 'શિક્ષણ';

  @override
  String get expenseCatMedical => 'તબીબી';

  @override
  String get expenseCatEntertainment => 'મનોરંજન';

  @override
  String get expenseCatFuel => 'ઇંધણ';

  @override
  String get expenseCatBills => 'બિલ';

  @override
  String get expenseHintHouseRent => 'દા.ત. ઘરનું ભાડું, ઇન્ટરનેટ બિલ';

  @override
  String get purchaseSubtitle =>
      'એક જ જગ્યાએ તમારા ક્રોસ-સ્ટોર ખરીદી બિલ, સ્ટોર મુજબ લોયલ્ટી બેલેન્સ અને વોરંટી ઉત્પાદનોને ટ્રેક કરો.';

  @override
  String get purchaseSyncData => 'ડેટા સિંક કરો';

  @override
  String get purchaseSyncing => 'સિંક થઈ રહ્યું છે...';

  @override
  String get purchaseLinkStore => 'સ્ટોર લિંક કરો';

  @override
  String get purchaseLinkAStore => 'સ્ટોર જોડો';

  @override
  String get purchaseSelectAccountBody =>
      'ખરીદી અને લોયલ્ટી વિગતો જોવા માટે સાઇન ઇન કરો અને સક્રિય ખાતું પસંદ કરો.';

  @override
  String purchaseIntegrationAccepted(String name) {
    return 'એકીકરણ \"$name\" સ્વીકારવામાં આવ્યું.';
  }

  @override
  String purchaseIntegrationUpdated(String name) {
    return 'એકીકરણ \"$name\" અપડેટ કરવામાં આવ્યું.';
  }

  @override
  String get purchaseIntegrationUpdateError => 'એકીકરણ અપડેટ કરવામાં નિષ્ફળ.';

  @override
  String get purchaseActiveStoreIntegrations => 'સક્રિય સ્ટોર એકીકરણ';

  @override
  String purchaseActiveStoresCount(int count) {
    return '$count સક્રિય સ્ટોર્સ';
  }

  @override
  String get purchaseNoStoresLinked =>
      'હજી સુધી કોઈ સ્ટોર લિંક થયેલ નથી. કનેક્ટ કરવા માટે સ્ટોર લિંક કરો પર ટૅપ કરો.';

  @override
  String get purchaseAccept => 'સ્વીકારો';

  @override
  String get purchaseReject => 'નકારો';

  @override
  String get purchaseStatusAccepted => 'સ્વીકૃત';

  @override
  String get purchaseStatusRejected => 'નકાર્યું';

  @override
  String get purchaseStatusPending => 'બાકી';

  @override
  String get purchaseStatusPaid => 'ચૂકવેલ';

  @override
  String get purchaseLoyaltyPoints => 'લોયલ્ટી પોઈન્ટ્સ';

  @override
  String get purchaseAvailableBalanceUpper => 'ઉપલબ્ધ બેલેન્સ';

  @override
  String get purchaseLifetimeEarnedUpper => 'કુલ કમાયેલા';

  @override
  String get purchaseTotalRedeemedUpper => 'કુલ રિડીમ કરેલા';

  @override
  String purchasePointsValue(String points) {
    return '$points પોઈન્ટ્સ';
  }

  @override
  String get purchaseTabStoreBalances => 'સ્ટોર પોઈન્ટ્સ અને બેલેન્સ';

  @override
  String get purchaseTabPointLedger => 'પોઈન્ટ હિસ્ટ્રી લેજર';

  @override
  String get purchaseTabInvoices => 'ખરીદી ઇન્વોઇસ';

  @override
  String get purchaseTabWarranty => 'વોરંટી ઉત્પાદનો';

  @override
  String get purchasePointsAcrossStores => 'સ્ટોર્સમાં કમાયેલા પોઈન્ટ્સ';

  @override
  String get purchasePointsAcrossStoresDesc =>
      'દરેક CLIKS Business સ્ટોરમાં તમે કેટલા લોયલ્ટી પોઈન્ટ્સ એકત્રિત કર્યા છે અને તેની કિંમત જુઓ.';

  @override
  String get purchaseNoStoreLoyaltyPoints =>
      'કોઈ સ્ટોર લોયલ્ટી પોઈન્ટ્સ મળ્યા નથી';

  @override
  String get purchaseNoStoreLoyaltyPointsDesc =>
      'જ્યારે પણ તમે બિલિંગ માટે CLIKS Business નો ઉપયોગ કરતા કોઈપણ સ્ટોરમાંથી વસ્તુઓ ખરીદો છો, ત્યારે તે દુકાનના લોયલ્ટી પોઈન્ટ્સ અહીં આપમેળે દેખાશે.';

  @override
  String purchaseMerchantIdLabel(String id) {
    return 'વેપારી આઈડી: $id';
  }

  @override
  String purchaseViewStoreBills(int count) {
    return 'સ્ટોર બિલ જુઓ ($count)';
  }

  @override
  String get purchaseSummaryTitle => 'લોયલ્ટી પોઈન્ટ્સ અને ખરીદી સારાંશ';

  @override
  String get purchaseAvailablePoints => 'ઉપલબ્ધ પોઈન્ટ્સ';

  @override
  String get purchaseLifetimeEarned => 'કુલ કમાયેલા';

  @override
  String get purchaseTotalRedeemed => 'કુલ રિડીમ કરેલા';

  @override
  String get purchaseLoading => 'લોડ થઈ રહ્યું છે...';

  @override
  String get purchaseUnavailable => 'અનુપલબ્ધ';

  @override
  String get purchaseColMerchant => 'વેપારી';

  @override
  String get purchaseColPointsEarned => 'કમાયેલા પોઈન્ટ્સ';

  @override
  String get purchaseColInvoiceRef => 'ઇન્વોઇસ સંદર્ભ';

  @override
  String purchaseAllStoreInvoices(int count) {
    return 'બધા સ્ટોર ઇન્વોઇસ ($count)';
  }

  @override
  String purchaseStoreInvoices(String store, int count) {
    return '$store ઇન્વોઇસ ($count)';
  }

  @override
  String get purchaseInvoicesSubtitle =>
      'સર્વર દ્વારા પરત કરાયેલ ડિજિટલ ખરીદી બિલ બતાવી રહ્યું છે';

  @override
  String purchaseAccountLabel(String id) {
    return 'ખાતું #$id';
  }

  @override
  String get purchaseSearchInvoiceHint => 'ઇન્વોઇસ # શોધો...';

  @override
  String get purchaseFilterByShop => 'દુકાન દ્વારા ફિલ્ટર કરો';

  @override
  String get purchaseGstTaxUpper => 'જીએસટી કર';

  @override
  String get purchaseViewItems => 'વસ્તુઓ જુઓ >';

  @override
  String get purchaseWarrantyUnavailableTitle => 'વોરંટી ટ્રેકિંગ અનુપલબ્ધ';

  @override
  String get purchaseWarrantyUnavailableDesc =>
      'વર્તમાન Books Purchases API કરારમાં કોઈ વોરંટી ટ્રેકિંગ એન્ડપોઇન્ટ વ્યાખ્યાયિત નથી.';

  @override
  String get purchaseSelectStoreTitle => 'કનેક્ટેડ સ્ટોર પસંદ કરો';

  @override
  String get purchaseSelectStoreSubtitle =>
      'ચોક્કસ સ્ટોર માટે ઇન્વોઇસ અને લોયલ્ટી પોઈન્ટ્સ ફિલ્ટર કરો';

  @override
  String get purchaseAllStoresCombined => 'બધા સ્ટોર્સ (સંયુક્ત)';

  @override
  String get purchaseAllStoresCombinedDesc =>
      'બધા વેપારીઓના ખરીદી બિલ અને પોઈન્ટ્સ બતાવો';

  @override
  String get purchaseNoMerchantsAvailable => 'કોઈ વેપારી ઉપલબ્ધ નથી.';

  @override
  String get purchaseSelectArrow => 'પસંદ કરો →';

  @override
  String purchaseInvoiceNumber(String id) {
    return 'ઇન્વોઇસ #$id';
  }

  @override
  String get purchaseUnableLoadInvoice => 'ઇન્વોઇસ વિગતો લોડ કરવામાં અસમર્થ.';

  @override
  String get purchaseNoLineItems =>
      'આ ઇન્વોઇસ માટે કોઈ વસ્તુ વિગતો ઉપલબ્ધ નથી.';

  @override
  String purchaseQtyRate(String qty, String price) {
    return 'જથ્થો: $qty × ₹$price';
  }

  @override
  String get purchaseGrandTotal => 'કુલ રકમ';

  @override
  String get purchaseRulesTitle => 'લોયલ્ટી પોઈન્ટ્સ નિયમો અને કેલ્ક્યુલેટર';

  @override
  String get purchaseRulesSubtitle =>
      'CLIKS Business માં સ્ટોર સેટિંગ્સ દ્વારા નિયંત્રિત';

  @override
  String get purchaseRulesEarningTitle => '1. કમાણીનો ગુણોત્તર';

  @override
  String get purchaseRulesEarningDesc =>
      'CLIKS Business માં ગોઠવેલ સ્ટોર કમાણી દર.';

  @override
  String get purchaseRulesRedemptionTitle => '2. રિડેમ્પશન ગુણોત્તર';

  @override
  String get purchaseRulesRedemptionDesc =>
      'ચેકઆઉટ પર પોઈન્ટ્સ રોકડ ડિસ્કાઉન્ટમાં બદલાય છે.';

  @override
  String get purchaseRulesCalcLabel => 'ખરીદી રકમ માટે ગણતરી કરો (₹):';

  @override
  String get purchaseRulesPointsEarned => 'કમાયેલા પોઈન્ટ્સ:';

  @override
  String get purchaseRulesRedemptionValue => 'રિડેમ્પશન રોકડ મૂલ્ય:';

  @override
  String get acctTitle => 'ફાઇનાન્સ';

  @override
  String get acctSubtitle =>
      'તમારી આવક, નિશ્ચિત ખર્ચ અને દૈનિક ખર્ચને એક જ જગ્યાએ ટ્રેક કરો.';

  @override
  String get acctSelectAccountBody => 'ફાઇનાન્સ જોવા માટે ખાતું પસંદ કરો.';

  @override
  String get acctRequestFailed =>
      'વિનંતી નિષ્ફળ ગઈ. કૃપા કરીને ફરી પ્રયાસ કરો.';

  @override
  String get acctTotalIncomeUpper => 'કુલ આવક';

  @override
  String get acctTotalExpensesUpper => 'કુલ ખર્ચ';

  @override
  String get acctMonthlySavingsUpper => 'માસિક બચત';

  @override
  String get acctNetWorthUpper => 'ચોખ્ખી સંપત્તિ';

  @override
  String get acctTaxDeductions => 'કર અને કપાત';

  @override
  String get acctEstimatedTaxDueUpper => 'અંદાજિત બાકી કર';

  @override
  String get acctTotalTaxPaid => 'ચૂકવેલ કુલ કર';

  @override
  String get acctAllTimePL => 'કુલ નફો/નુકસાન';

  @override
  String get acctMobileTabOverview => 'સારાંશ';

  @override
  String get acctMobileTabBudgetGoals => 'બજેટ અને લક્ષ્યો';

  @override
  String get acctMobileTabLoansDebt => 'લોન અને દેવું';

  @override
  String get acctMobileTabBillsTaxes => 'બિલ અને કર';

  @override
  String get acctBudgetPlanner => 'બજેટ પ્લાનર';

  @override
  String get acctMonthlyBudgetLimitUpper => 'માસિક બજેટ મર્યાદા';

  @override
  String get acctSetMonthlyBudgetLimit => 'માસિક બજેટ મર્યાદા સેટ કરો';

  @override
  String get acctMonthlyLimitLabel => 'માસિક મર્યાદા';

  @override
  String get acctInvalidBudgetError => 'માન્ય માસિક બજેટ રકમ દાખલ કરો.';

  @override
  String get acctMonthlyBudgetUpdated => 'માસિક બજેટ અપડેટ થયું.';

  @override
  String get acctEditLimit => 'મર્યાદા સંપાદિત કરો';

  @override
  String get acctExpensesUpper => 'ખર્ચ';

  @override
  String get acctRemainingUpper => 'બાકી';

  @override
  String get acctUsage => 'વપરાશ';

  @override
  String get acctFinanceSettings => 'ફાઇનાન્સ સેટિંગ્સ';

  @override
  String get acctCurrency => 'ચલણ';

  @override
  String get acctFiscalYearStart => 'નાણાકીય વર્ષની શરૂઆત';

  @override
  String get acctMonthJan01 => 'જાન્યુઆરી (01)';

  @override
  String get acctMonthApr04 => 'એપ્રિલ (04)';

  @override
  String get acctMonthJul07 => 'જુલાઈ (07)';

  @override
  String get acctFinanceSettingsUpdated => 'ફાઇનાન્સ સેટિંગ્સ અપડેટ થયા.';

  @override
  String get acctSegregationGoals => 'વિભાજન લક્ષ્યો';

  @override
  String get acctGoalsSubtitle =>
      'તમારા નાણાકીય લક્ષ્યો અને એકંદર બચત પ્રગતિને ટ્રેક કરો.';

  @override
  String get acctAddGoal => 'લક્ષ્ય ઉમેરો';

  @override
  String get acctAddSegregationGoal => 'વિભાજન લક્ષ્ય ઉમેરો';

  @override
  String get acctGoalNameRequired => 'લક્ષ્યનું નામ *';

  @override
  String get acctHintGoalName => 'દા.ત. કટોકટી ભંડોળ';

  @override
  String get acctTargetAmountRequired => 'લક્ષ્ય રકમ (₹) *';

  @override
  String get acctInvalidGoalError => 'માન્ય લક્ષ્યનું નામ અને રકમ દાખલ કરો.';

  @override
  String acctGoalCreated(String name) {
    return 'લક્ષ્ય \"$name\" બનાવ્યું.';
  }

  @override
  String get acctGoalsCreated => 'બનાવેલા લક્ષ્યો';

  @override
  String get acctTotalGoalValue => 'કુલ લક્ષ્ય મૂલ્ય';

  @override
  String get acctTotalAmountSaved => 'કુલ બચાવેલ રકમ';

  @override
  String get acctRemainingAmount => 'બાકી રકમ';

  @override
  String get acctMonthlyContributionRequired => 'જરૂરી માસિક યોગદાન';

  @override
  String get acctOverallProgressPct => 'એકંદર પ્રગતિ (%)';

  @override
  String get acctNoGoalsMobile =>
      'હજી સુધી કોઈ લક્ષ્ય નથી. બનાવવા માટે + લક્ષ્ય ઉમેરો પર ટૅપ કરો.';

  @override
  String acctRemainingPrefix(String amount) {
    return 'બાકી: $amount';
  }

  @override
  String get acctInvestmentPortfolio => 'રોકાણ પોર્ટફોલિયો';

  @override
  String get acctInvestmentPortfolioUpper => 'રોકાણ પોર્ટફોલિયો';

  @override
  String get acctAddInvestment => 'રોકાણ ઉમેરો';

  @override
  String get acctAddAssetToPortfolio => 'પોર્ટફોલિયોમાં સંપત્તિ ઉમેરો';

  @override
  String get acctAssetNameRequired => 'સંપત્તિનું નામ *';

  @override
  String get acctHintAssetName => 'દા.ત. નિફ્ટી 50 ઇન્ડેક્સ';

  @override
  String get acctAssetTypeUpper => 'સંપત્તિનો પ્રકાર';

  @override
  String get acctAssetMutualFund => 'મ્યુચ્યુઅલ ફંડ';

  @override
  String get acctAssetStocks => 'શેર';

  @override
  String get acctAssetEtf => 'ઈટીએફ';

  @override
  String get acctAssetBonds => 'બોન્ડ્સ';

  @override
  String get acctAssetGold => 'સોનું';

  @override
  String get acctAssetRealEstate => 'રિયલ એસ્ટેટ';

  @override
  String get acctAmountInvestedRequired => 'રોકાણ કરેલ રકમ (₹) *';

  @override
  String get acctCurrentValueLabel => 'વર્તમાન મૂલ્ય (₹)';

  @override
  String get acctPurchaseDateUpper => 'ખરીદીની તારીખ';

  @override
  String get acctNotesOptionalUpper => 'નોંધો (વૈકલ્પિક)';

  @override
  String get acctHintLongTermSip => 'દા.ત. લાંબા ગાળાની એસઆઈપી';

  @override
  String get acctInvalidAssetError => 'સંપત્તિનું નામ અને માન્ય રકમ દાખલ કરો.';

  @override
  String get acctConfirmAssetAddition => 'સંપત્તિ ઉમેરવાની પુષ્ટિ કરો';

  @override
  String get acctMarketValue => 'બજાર મૂલ્ય';

  @override
  String get acctMarketValueUpper => 'બજાર મૂલ્ય';

  @override
  String get acctCostBasis => 'ખર્ચ આધાર';

  @override
  String get acctCostBasisUpper => 'ખર્ચ આધાર';

  @override
  String get acctTotalPrincipalInvested => 'કુલ મૂળ રોકાણ';

  @override
  String get acctEmptyPortfolio =>
      'તમારો પોર્ટફોલિયો ખાલી છે. તમારી પ્રથમ સંપત્તિ ઉમેરો!';

  @override
  String get acctNoHoldingsMobile =>
      'હજી સુધી કોઈ હોલ્ડિંગ નથી. ટ્રેક કરવા માટે + રોકાણ ઉમેરો પર ટૅપ કરો.';

  @override
  String get acctInvestmentRemoved => 'રોકાણ દૂર કર્યું.';

  @override
  String get acctSalaryPensionRecords => 'પગાર અને પેન્શન રેકોર્ડ્સ';

  @override
  String get acctAddSalary => 'પગાર ઉમેરો';

  @override
  String get acctAddSalaryRecord => 'પગાર રેકોર્ડ ઉમેરો';

  @override
  String get acctEmployerRequired => 'નોકરીદાતા *';

  @override
  String get acctHintEmployer => 'દા.ત. ટેક કોર્પ';

  @override
  String get acctInvalidSalaryError => 'નોકરીદાતા અને માન્ય રકમ દાખલ કરો.';

  @override
  String get acctSalarySaved => 'પગાર રેકોર્ડ સાચવ્યો.';

  @override
  String get acctSaveSalary => 'પગાર સાચવો';

  @override
  String get acctSalary => 'પગાર';

  @override
  String get acctRecordPension => 'પેન્શન નોંધો';

  @override
  String get acctRecordPensionContribution => 'પેન્શન યોગદાન નોંધો';

  @override
  String get acctFundNameRequired => 'ફંડનું નામ *';

  @override
  String get acctHintFundName => 'દા.ત. એનપીએસ';

  @override
  String get acctInvalidPensionError => 'ફંડનું નામ અને માન્ય રકમ દાખલ કરો.';

  @override
  String get acctPensionSaved => 'પેન્શન યોગદાન સાચવ્યું.';

  @override
  String get acctSavePension => 'પેન્શન સાચવો';

  @override
  String get acctPension => 'પેન્શન';

  @override
  String get acctNoSalaryPension => 'કોઈ પગાર અથવા પેન્શન રેકોર્ડ મળ્યો નથી.';

  @override
  String get acctPropertyRentRecords => 'મિલકત અને ભાડા રેકોર્ડ્સ';

  @override
  String get acctAddProperty => 'મિલકત ઉમેરો';

  @override
  String get acctPropertyNameRequired => 'મિલકતનું નામ *';

  @override
  String get acctHintPropertyName => 'દા.ત. 2BHK ફ્લેટ';

  @override
  String get acctTypeLabel => 'પ્રકાર';

  @override
  String get acctPropResidential => 'રહેણાંક';

  @override
  String get acctPropCommercial => 'વ્યાપારી';

  @override
  String get acctPropLand => 'જમીન';

  @override
  String get acctPropertyValueRequired => 'મિલકત મૂલ્ય (₹) *';

  @override
  String get acctMonthlyRentRequired => 'માસિક ભાડું (₹) *';

  @override
  String get acctInvalidPropertyError => 'મિલકતનું નામ અને મૂલ્ય દાખલ કરો.';

  @override
  String get acctPropertyApiUnavailable => 'મિલકત API હાલમાં અનુપલબ્ધ છે.';

  @override
  String get acctSaveProperty => 'મિલકત સાચવો';

  @override
  String get acctProperty => 'મિલકત';

  @override
  String get acctNoPropertyRecords => 'કોઈ મિલકત રેકોર્ડ મળ્યો નથી.';

  @override
  String get acctRecordRent => 'ભાડું નોંધો';

  @override
  String get acctRentReceived => 'મળેલ';

  @override
  String get acctRentPaid => 'ચૂકવેલ';

  @override
  String get acctInvalidAmountError => 'માન્ય રકમ દાખલ કરો.';

  @override
  String get acctRentRecorded => 'ભાડું નોંધાયું.';

  @override
  String get acctSaveRent => 'ભાડું સાચવો';

  @override
  String get acctLoanMap => 'લોન નકશો';

  @override
  String get acctLoanMapDebt => 'લોન નકશો અને દેવું';

  @override
  String get acctLoanMapSubtitle =>
      'બહુવિધ લોન મેનેજ કરો, બાકી બેલેન્સ ટ્રેક કરો અને ઝડપી દેવું ચૂકવવાની યોજના બનાવો.';

  @override
  String get acctAddLoan => 'લોન ઉમેરો';

  @override
  String get acctSaveLoan => 'લોન સાચવો';

  @override
  String get acctLoanNameUpper => 'લોનનું નામ';

  @override
  String get acctLoanTypeUpper => 'લોનનો પ્રકાર';

  @override
  String get acctLoanPersonal => 'પર્સનલ લોન';

  @override
  String get acctLoanHome => 'હોમ લોન';

  @override
  String get acctLoanVehicle => 'વાહન લોન';

  @override
  String get acctLoanEducation => 'શિક્ષણ લોન';

  @override
  String get acctLoanBusiness => 'બિઝનેસ લોન';

  @override
  String get acctLoanCreditCard => 'ક્રેડિટ કાર્ડ';

  @override
  String get acctLenderNameUpper => 'ધિરાણકર્તાનું નામ';

  @override
  String get acctOriginalLoanAmountUpper => 'મૂળ લોન રકમ';

  @override
  String get acctOutstandingPrincipalUpper => 'વર્તમાન બાકી મુદ્દલ';

  @override
  String get acctAnnualInterestRateUpper => 'વાર્ષિક વ્યાજ દર (%)';

  @override
  String get acctMonthlyEmiUpper => 'માસિક ઈએમઆઈ';

  @override
  String get acctRemainingTenureUpper => 'બાકી મુદત (મહિના)';

  @override
  String get acctLoanStartDateUpper => 'લોન શરૂઆતની તારીખ';

  @override
  String get acctNextEmiDueDateUpper => 'આગામી ઈએમઆઈ તારીખ';

  @override
  String get acctEnableEmiReminders => 'ઈએમઆઈ રિમાઇન્ડર્સ સક્ષમ કરો';

  @override
  String get acctRemindMe => 'મને યાદ અપાવો';

  @override
  String acctDaysBefore(int days) {
    return '$days દિવસ પહેલાં';
  }

  @override
  String get acctInvalidLoanError => 'લોનનું નામ અને મુદ્દલ દાખલ કરો.';

  @override
  String acctLoanSaved(String name) {
    return 'લોન \"$name\" સાચવી.';
  }

  @override
  String get acctTotalOutstandingDebtUpper => 'કુલ બાકી દેવું';

  @override
  String get acctCurrentPrincipalDesc => 'વર્તમાન મુદ્દલ અને ચાર્જ';

  @override
  String get acctTotalMonthlyEmiUpper => 'કુલ માસિક ઈએમઆઈ';

  @override
  String get acctActiveLoanMinPayments => 'સક્રિય લોન લઘુત્તમ હપ્તા';

  @override
  String get acctActiveLoansUpper => 'સક્રિય લોન';

  @override
  String get acctLoansNotSettled => 'સંપૂર્ણપણે ન ચૂકવેલ લોન';

  @override
  String get acctEstimatedDebtFreeDateUpper => 'અંદાજિત દેવા-મુક્ત તારીખ';

  @override
  String get acctEstimateBasedOnPlan => 'વર્તમાન યોજના આધારિત અંદાજ';

  @override
  String get acctNotCalculated => 'ગણતરી કરેલ નથી';

  @override
  String get acctYourLoans => 'તમારી લોન';

  @override
  String get acctRemoveLoanTooltip => 'લોન દૂર કરો';

  @override
  String get acctUpcomingEmiReminders => 'આગામી ઈએમઆઈ રિમાઇન્ડર્સ';

  @override
  String get acctNoUpcomingEmi => 'આગામી કોઈ ઈએમઆઈ તારીખ ઉપલબ્ધ નથી.';

  @override
  String get acctDebtPayoffPlanner => 'દેવું ચૂકવણી પ્લાનર';

  @override
  String get acctDebtPayoffDisclaimer =>
      'અંદાજિત પરિણામો માસિક ઘટતા બેલેન્સ વ્યાજ પર આધારિત છે.';

  @override
  String get acctAdditionalMonthlyRepaymentUpper => 'વધારાની માસિક ચુકવણી';

  @override
  String get acctDebtSnowball => 'ડેટ સ્નોબોલ';

  @override
  String get acctDebtAvalanche => 'ડેટ એવલાન્ચ';

  @override
  String get acctSnowball => 'સ્નોબોલ';

  @override
  String get acctAvalanche => 'એવલાન્ચ';

  @override
  String get acctEstimatedRemainingInterestUpper => 'અંદાજિત બાકી વ્યાજ';

  @override
  String get acctEstimatedInterestSavingsUpper => 'અંદાજિત વ્યાજ બચત';

  @override
  String get acctEstimatedMonthsSavedUpper => 'અંદાજિત બચેલા મહિના';

  @override
  String get acctRecommendedOrder => 'ભલામણ કરેલ ક્રમ';

  @override
  String get acctNoLoansToPrioritize => 'પ્રાથમિકતા આપવા માટે કોઈ લોન નથી.';

  @override
  String get acctMonthlyPaymentAllocation => 'માસિક ચુકવણી ફાળવણી';

  @override
  String get acctNoPaymentsToAllocate => 'ફાળવવા માટે કોઈ ચુકવણી નથી.';

  @override
  String get acctOutstanding => 'બાકી';

  @override
  String get acctMonthlyEmi => 'માસિક ઈએમઆઈ';

  @override
  String get acctActive => 'સક્રિય';

  @override
  String get acctDebtFreeStatusEmpty =>
      'દેવા-મુક્ત સ્થિતિ • ચુકવણી સમયરેખા ગણવા માટે લોન ઉમેરો.';

  @override
  String acctEstimatedDebtFreeMonths(int months) {
    return 'અંદાજે $months મહિનામાં દેવા-મુક્ત.';
  }

  @override
  String acctLoansTrackedUnderPlan(String plan) {
    return '$plan યોજના હેઠળ સક્રિય લોન ટ્રેક કરેલ છે.';
  }

  @override
  String get acctBillsReminders => 'બિલ અને રિમાઇન્ડર્સ';

  @override
  String get acctAddBill => 'બિલ ઉમેરો';

  @override
  String get acctAddBillReminder => 'બિલ રિમાઇન્ડર ઉમેરો';

  @override
  String get acctBillNameUpper => 'બિલનું નામ';

  @override
  String get acctAmountUpper => 'રકમ';

  @override
  String get acctCycleUpper => 'ચક્ર';

  @override
  String get acctCreateBill => 'બિલ બનાવો';

  @override
  String get acctInvalidBillError => 'બિલનું નામ અને માન્ય રકમ દાખલ કરો.';

  @override
  String acctBillCreated(String name) {
    return 'બિલ \"$name\" બનાવ્યું.';
  }

  @override
  String get acctNoRecurringBills =>
      'કોઈ રિકરિંગ બિલ સેટ નથી. તમારું પ્રથમ બિલ રિમાઇન્ડર ઉમેરો!';

  @override
  String get acctNoRecurringBillsMobile =>
      'કોઈ રિકરિંગ બિલ નથી. બનાવવા માટે + બિલ ઉમેરો પર ટૅપ કરો.';

  @override
  String get acctBillDeleted => 'બિલ કાઢી નાખ્યું.';

  @override
  String acctBillNamedDeleted(String name) {
    return 'બિલ \"$name\" કાઢી નાખ્યું.';
  }

  @override
  String acctBillSaved(String name) {
    return 'બિલ \"$name\" સાચવ્યું.';
  }

  @override
  String get acctBillDefaultName => 'બિલ';

  @override
  String get acctStatusPaid => 'ચૂકવેલ';

  @override
  String get acctStatusOverdue => 'મુદત વીતી ગયેલ';

  @override
  String get acctStatusPending => 'બાકી';

  @override
  String get acctToPay => 'ચૂકવવાના';

  @override
  String get acctToReceive => 'મેળવવાના';

  @override
  String get acctPaidCheck => 'ચૂકવેલ ✓';

  @override
  String get acctMarkPaid => 'ચૂકવેલ ચિહ્નિત કરો';

  @override
  String get acctReferenceNameRequired => 'સંદર્ભ નામ *';

  @override
  String get acctPaymentType => 'ચુકવણી પ્રકાર';

  @override
  String get acctRepeatCycle => 'પુનરાવર્તન ચક્ર';

  @override
  String get acctInvalidReferenceBillError =>
      'સંદર્ભ નામ અને માન્ય રકમ દાખલ કરો.';

  @override
  String get peopleSubtitle =>
      'વ્યક્તિગત સંબંધો, એડવાન્સ, મિત્રતાપૂર્ણ લોન ટ્રેક કરો અને લેજર એલર્ટ સેટ કરો.';

  @override
  String get peopleSelectAccountFirst => 'પહેલા ખાતું પસંદ કરો.';

  @override
  String get peopleSelectAccountBody =>
      'પીપલ નેટવર્ક સંપર્કો, જૂથો, વિનંતીઓ અને લેજર રેકોર્ડ્સ લોડ કરવા માટે ટોચના બારમાં સક્રિય ખાતું પસંદ કરો.';

  @override
  String get peopleActionFailed =>
      'ક્રિયા નિષ્ફળ ગઈ. કૃપા કરીને ફરી પ્રયાસ કરો.';

  @override
  String get peopleDispatchAlert => 'એલર્ટ મોકલો';

  @override
  String get peopleSearch => 'શોધો';

  @override
  String get peopleLogTransaction => 'વ્યવહાર નોંધો';

  @override
  String get peopleAddContact => 'સંપર્ક ઉમેરો';

  @override
  String get peopleAddPeopleContact => 'પીપલ સંપર્ક ઉમેરો';

  @override
  String get peopleContacts => 'સંપર્કો';

  @override
  String get peopleGroups => 'જૂથો';

  @override
  String peopleAllContactsCount(int count) {
    return 'બધા સંપર્કો ($count)';
  }

  @override
  String get peopleSettled => 'ચૂકતે થયેલ';

  @override
  String get peopleFilterContacts => 'સંપર્કો ફિલ્ટર કરો';

  @override
  String get peopleToReceiveUpper => 'મેળવવાના';

  @override
  String get peopleToPayUpper => 'ચૂકવવાના';

  @override
  String get peopleTotalLabel => 'કુલ';

  @override
  String get peopleReceivedLabel => 'મળેલ';

  @override
  String get peoplePaidLabel => 'ચૂકવેલ';

  @override
  String get peopleUnavailable => 'અનુપલબ્ધ';

  @override
  String get peopleSearchModalTitle => 'લોકો અને લેજર શોધો';

  @override
  String get peopleSearchModalHint => 'સંપર્કો, જૂથો, લેજર મેમો શોધો...';

  @override
  String get peopleSearchBarHint =>
      'સંપર્કો, જૂથો, લેજર મેમો અથવા એલર્ટ શોધો...';

  @override
  String get peopleClear => 'સાફ કરો';

  @override
  String get peopleDone => 'પૂર્ણ';

  @override
  String get peopleTabFinancialGroups => 'નાણાકીય જૂથો';

  @override
  String get peopleTabRequests => 'વિનંતીઓ';

  @override
  String get peopleTabGlobalLedger => 'ગ્લોબલ લેજર';

  @override
  String get peopleTabRepaymentAlerts => 'ચુકવણી એલર્ટ્સ';

  @override
  String get peopleAll => 'બધા';

  @override
  String get peopleDefault => 'ડિફોલ્ટ';

  @override
  String get peopleConnected => 'જોડાયેલ';

  @override
  String get peopleDeclined => 'નકાર્યું';

  @override
  String get peoplePendingRequest => 'બાકી વિનંતી';

  @override
  String get peopleHasCompany => 'કંપની છે';

  @override
  String get peopleNoCompany => 'કંપની નથી';

  @override
  String get peopleHasPhone => 'ફોન છે';

  @override
  String get peopleHasEmail => 'ઇમેઇલ છે';

  @override
  String get peopleColProfileContact => 'પ્રોફાઇલ સંપર્ક';

  @override
  String get peopleColClassification => 'વર્ગીકરણ';

  @override
  String get peopleColCompanyLink => 'કંપની / લિંક';

  @override
  String get peopleColPhoneEmail => 'ફોન / ઇમેઇલ';

  @override
  String get peopleColNetExposure => 'ચોખ્ખી સ્થિતિ';

  @override
  String get peopleContactActionsTooltip => 'સંપર્ક ક્રિયાઓ';

  @override
  String get peoplePinContact => 'સંપર્ક પિન કરો';

  @override
  String get peopleUnpinContact => 'સંપર્ક અનપિન કરો';

  @override
  String get peopleEditProfile => 'પ્રોફાઇલ સંપાદિત કરો';

  @override
  String get peopleDeleteContact => 'સંપર્ક કાઢી નાખો';

  @override
  String get peopleContactDeleted => 'સંપર્ક કાઢી નાખ્યો.';

  @override
  String get peopleContactCreatedPending =>
      'વ્યક્તિ બનાવી અને આમંત્રણ વિનંતી મોકલી';

  @override
  String peopleContactAdded(String name) {
    return 'સંપર્ક \'$name\' ઉમેર્યો.';
  }

  @override
  String peopleContactUpdated(String name) {
    return 'સંપર્ક \'$name\' અપડેટ કર્યો.';
  }

  @override
  String get peopleContactProfileUpdated => 'સંપર્ક પ્રોફાઇલ અપડેટ થયું.';

  @override
  String get peopleContactProfileUpdateFailed =>
      'સંપર્ક પ્રોફાઇલ અપડેટ કરવામાં નિષ્ફળ.';

  @override
  String get peopleEditContactProfile => 'સંપર્ક પ્રોફાઇલ સંપાદિત કરો';

  @override
  String get peopleSaveProfileChanges => 'પ્રોફાઇલ ફેરફારો સાચવો';

  @override
  String get peopleBackToPeople => 'લોકો પર પાછા જાઓ';

  @override
  String get peopleNetBalanceUpper => 'ચોખ્ખું બેલેન્સ';

  @override
  String get peopleScheduleReminder => 'રિમાઇન્ડર શેડ્યૂલ કરો';

  @override
  String get peopleNoContactTransactions =>
      'આ સંપર્ક માટે હજી સુધી કોઈ વ્યવહાર નોંધાયો નથી.';

  @override
  String get peopleTransactionLogged => 'વ્યવહાર સફળતાપૂર્વક નોંધાયો.';

  @override
  String get peopleTransactionDeleted => 'વ્યવહાર કાઢી નાખ્યો.';

  @override
  String get peopleDeleteTransactionTooltip => 'વ્યવહાર કાઢી નાખો';

  @override
  String get peopleFailedLoadRecords => 'રેકોર્ડ્સ લોડ કરવામાં નિષ્ફળ.';

  @override
  String get peopleFinancialGroupsTitle => 'નાણાકીય જૂથો અને સિન્ડિકેટ્સ';

  @override
  String get peopleFinancialGroupsSubtitle =>
      'ચકાસાયેલ @bnxmail.com ભાગીદારો સાથે સહયોગી લેજર, સંયુક્ત બિઝનેસ પૂલ અને ક્રેડિટ સર્કલ.';

  @override
  String get peopleCreateGroup => 'જૂથ બનાવો';

  @override
  String get peopleCreateFirstGroup => 'તમારું પ્રથમ જૂથ બનાવો';

  @override
  String get peopleUnableLoadGroups => 'નાણાકીય જૂથો લોડ કરી શક્યા નહીં.';

  @override
  String get peopleNoGroupsTitle => 'હજી સુધી કોઈ નાણાકીય જૂથ નથી';

  @override
  String get peopleNoGroupsDesc =>
      'સંયુક્ત સિન્ડિકેટ, બચત સર્કલ અથવા પ્રોજેક્ટ ખર્ચ પૂલ બનાવો. @bnxmail.com સરનામા દ્વારા ભાગીદારોને આમંત્રિત કરો.';

  @override
  String get peopleModelSyndicateUpper => 'બિઝનેસ સિન્ડિકેટ';

  @override
  String get peopleModelSavingsUpper => 'બચત અને યોગદાન પૂલ';

  @override
  String get peopleModelProjectUpper => 'પ્રોજેક્ટ ખર્ચ';

  @override
  String get peopleModelLendingUpper => 'ધિરાણ અને ક્રેડિટ સર્કલ';

  @override
  String get peopleModelSyndicate => 'બિઝનેસ સિન્ડિકેટ';

  @override
  String get peopleModelSavings => 'બચત અને યોગદાન પૂલ';

  @override
  String get peopleModelProject => 'પ્રોજેક્ટ ખર્ચ';

  @override
  String get peopleModelLending => 'ધિરાણ અને ક્રેડિટ સર્કલ';

  @override
  String get peopleCollaborativeGroup => 'સહયોગી નાણાકીય જૂથ';

  @override
  String get peopleContributedUpper => 'યોગદાન';

  @override
  String get peopleOpenLedger => 'લેજર ખોલો';

  @override
  String peopleGroupCreated(String name) {
    return 'જૂથ \'$name\' બનાવ્યું.';
  }

  @override
  String get peopleGroupDeleted => 'જૂથ કાઢી નાખ્યું.';

  @override
  String get peopleDeleteGroup => 'જૂથ કાઢી નાખો';

  @override
  String get peopleBackToGroups => 'જૂથો પર પાછા જાઓ';

  @override
  String get peopleIncomingRequestsTitle => 'આવતી વિનંતીઓ અને આમંત્રણો';

  @override
  String get peopleIncomingRequestsSubtitle =>
      'તમારા @bnxmail.com સરનામા પર મોકલેલ સંપર્ક જોડાણો અને નાણાકીય જૂથ આમંત્રણો.';

  @override
  String peopleRoleLabel(String role) {
    return 'ભૂમિકા: $role';
  }

  @override
  String get peopleJoinedGroup => 'જૂથમાં જોડાયા.';

  @override
  String get peopleRequestAccepted => 'વિનંતી સ્વીકારવામાં આવી.';

  @override
  String get peopleInvitationDeclined => 'આમંત્રણ નકારવામાં આવ્યું.';

  @override
  String get peopleRequestDeclined => 'વિનંતી નકારવામાં આવી.';

  @override
  String get peopleJoin => 'જોડાઓ';

  @override
  String get peopleJoinGroup => 'જૂથમાં જોડાઓ';

  @override
  String get peopleAccept => 'સ્વીકારો';

  @override
  String get peopleDecline => 'નકારો';

  @override
  String get peopleUnableLoadRequests => 'આવતી વિનંતીઓ લોડ કરી શક્યા નહીં.';

  @override
  String get peopleNoPendingRequests => 'કોઈ બાકી સંપર્ક વિનંતી નથી';

  @override
  String get peopleNoPendingRequestsDesc =>
      'જ્યારે કોઈ તમારું @bnxmail.com સરનામું તેમની ડિરેક્ટરીમાં ઉમેરે છે, ત્યારે તમે અહીં તેમની જોડાણ વિનંતી સ્વીકારી અથવા નકારી શકો છો.';

  @override
  String get peopleSentLent => 'મોકલેલ / ઉધાર આપેલ';

  @override
  String get peopleReceivedBorrowed => 'મળેલ / ઉધાર લીધેલ';

  @override
  String get peopleColExecutionDate => 'અમલ તારીખ';

  @override
  String get peopleColNetworkContact => 'નેટવર્ક સંપર્ક';

  @override
  String get peopleColActivityDesc => 'પ્રવૃત્તિ વિગત';

  @override
  String get peopleColLedgerFlow => 'લેજર પ્રવાહ';

  @override
  String get peopleSortHighLow => 'વધુ → ઓછું';

  @override
  String get peopleSortLowHigh => 'ઓછું → વધુ';

  @override
  String get peopleNoP2pActivities => 'કોઈ નોંધાયેલ P2P પ્રવૃત્તિ મળી નથી.';

  @override
  String get peopleColDueDate => 'નિયત તારીખ';

  @override
  String get peopleColContact => 'સંપર્ક';

  @override
  String get peopleColMemo => 'મેમો';

  @override
  String get peopleCompleted => 'પૂર્ણ';

  @override
  String get peopleZeroPendingAlerts => 'કોઈ બાકી એલર્ટ શેડ્યૂલ કરેલ નથી.';

  @override
  String get peopleAlertSent => 'ચુકવણી એલર્ટ મોકલ્યું.';

  @override
  String get peopleSend => 'મોકલો';

  @override
  String get peopleDeleteReminderTooltip => 'રિમાઇન્ડર કાઢી નાખો';

  @override
  String get peopleReminderRemoved => 'રિમાઇન્ડર દૂર કર્યું.';

  @override
  String get peopleMarkPending => 'બાકી ચિહ્નિત કરો';

  @override
  String get peopleMarkCompleted => 'પૂર્ણ ચિહ્નિત કરો';

  @override
  String get peopleAlertMarkedPending => 'એલર્ટ બાકી ચિહ્નિત કર્યું.';

  @override
  String get peopleAlertMarkedCompleted => 'એલર્ટ પૂર્ણ ચિહ્નિત કર્યું.';

  @override
  String get peopleUpdateContactTitle => 'પીપલ સંપર્ક અપડેટ કરો';

  @override
  String get peopleEnrollContactTitle => 'નવો સંપર્ક નોંધો';

  @override
  String get peopleEnrollSubtitle =>
      'તેમના ચકાસાયેલ @bnxmail.com સરનામા દ્વારા જોડાઓ.';

  @override
  String get peopleSelectNetworkRole => 'નેટવર્ક ભૂમિકા પસંદ કરો';

  @override
  String get peopleFullIdentityNameRequired => 'પૂરું ઓળખ નામ *';

  @override
  String get peopleHintIdentityName => 'દા.ત. કાર્તિક';

  @override
  String get peopleNetworkRole => 'નેટવર્ક ભૂમિકા';

  @override
  String get peopleNetworkRoleRequired => 'નેટવર્ક ભૂમિકા *';

  @override
  String get peopleCompanyLabel => 'કંપની લેબલ';

  @override
  String get peopleHintCompany => 'દા.ત. ડંડર મિફ્લિન';

  @override
  String get peoplePhoneContactRequired => 'ફોન સંપર્ક *';

  @override
  String get peopleEmailBnxRequired => 'ઈ-મેઇલ સરનામું (bnxmail) *';

  @override
  String get peopleOnlyBnxAcceptedNote =>
      'ફક્ત @bnxmail.com સ્વીકાર્ય છે. મંજૂરી માટે વિનંતી મોકલવામાં આવશે.';

  @override
  String get peopleCreateContactNode => 'સંપર્ક નોડ બનાવો';

  @override
  String get peopleRoleFriend => 'મિત્ર';

  @override
  String get peopleRoleFamily => 'પરિવાર';

  @override
  String get peopleRoleColleague => 'સાથીદાર';

  @override
  String get peopleRoleBusinessPartner => 'બિઝનેસ પાર્ટનર';

  @override
  String get peopleRoleClient => 'ગ્રાહક';

  @override
  String get peopleRoleVendor => 'વિક્રેતા';

  @override
  String get peopleRoleOthersCustom => 'અન્ય (કસ્ટમ)';

  @override
  String get peopleErrNameRequired => 'પૂરું નામ જરૂરી છે';

  @override
  String get peopleErrNameMin => 'નામ ઓછામાં ઓછા 2 અક્ષરોનું હોવું જોઈએ';

  @override
  String get peopleErrPhoneRequired => 'મોબાઇલ નંબર જરૂરી છે';

  @override
  String get peopleErrPhoneInvalid => 'માન્ય ફોન નંબર દાખલ કરો';

  @override
  String get peopleErrEmailRequired => 'ઈ-મેઇલ (@bnxmail.com) સરનામું જરૂરી છે';

  @override
  String get peopleErrEmailBnx =>
      'ફક્ત @bnxmail.com સ્વીકાર્ય છે (દા.ત. name@bnxmail.com)';

  @override
  String get peopleErrSaveContact =>
      'સંપર્ક સાચવવામાં નિષ્ફળ. કૃપા કરીને ફરી પ્રયાસ કરો.';

  @override
  String get peopleErrAccountChanged =>
      'સક્રિય ખાતું બદલાયું છે. ચાલુ રાખવા માટે આ ફોર્મ ફરીથી ખોલો.';

  @override
  String get peopleNewFinancialGroup => 'નવું નાણાકીય જૂથ';

  @override
  String get peopleNewGroupSubtitle =>
      'ચકાસાયેલ @bnxmail.com ભાગીદારો સાથે સહિયારું સિન્ડિકેટ અથવા પૂલ બનાવો.';

  @override
  String get peopleCloseDialogTooltip => 'સંવાદ બંધ કરો';

  @override
  String get peopleGroupTitleLabel => 'જૂથ શીર્ષક';

  @override
  String get peopleHintGroupTitle => 'દા.ત. Q4 ઇન્વેન્ટરી સિન્ડિકેટ';

  @override
  String get peopleDescPurposeLabel => 'વિગત અને હેતુ';

  @override
  String get peopleHintDescPurpose =>
      'મૂડી ઉદ્દેશ્યો, ખર્ચ મર્યાદા અથવા પતાવટ આવર્તન લખો...';

  @override
  String get peopleGroupFinancialModel => 'જૂથ નાણાકીય મોડેલ';

  @override
  String get peopleTargetPoolOptional => 'લક્ષ્ય પૂલ રકમ (વૈકલ્પિક)';

  @override
  String get peopleInviteGroupPartners =>
      'જૂથ ભાગીદારોને આમંત્રિત કરો (ફક્ત @bnxmail.com)';

  @override
  String get peopleHintPartnerName => 'નામ';

  @override
  String get peopleAdd => 'ઉમેરો';

  @override
  String get peoplePartnerInviteNote =>
      'ભાગીદારોને તેમના @bnxmail.com સરનામા પર આમંત્રણ મળશે.';

  @override
  String get peopleCreateGroupSendInvites => 'જૂથ બનાવો અને આમંત્રણો મોકલો';

  @override
  String get peopleRoleMember => 'સભ્ય';

  @override
  String get peopleRoleAdmin => 'એડમિન';

  @override
  String get peopleRoleViewer => 'દર્શક';

  @override
  String get peopleErrValidBnx => 'માન્ય @bnxmail.com સરનામું દાખલ કરો.';

  @override
  String get peopleErrPartnerAdded => 'ભાગીદાર પહેલેથી ઉમેરાયેલ છે.';

  @override
  String get peopleErrGroupNameMin =>
      'જૂથનું નામ ઓછામાં ઓછા 2 અક્ષરોનું હોવું જોઈએ';

  @override
  String get peopleErrCreateGroup =>
      'નાણાકીય જૂથ બનાવવામાં નિષ્ફળ. કૃપા કરીને ફરી પ્રયાસ કરો.';

  @override
  String get peopleShareSummaryTooltip => 'સારાંશ શેર કરો';

  @override
  String get peopleLedgerSummaryCopied => 'લેજર સારાંશ ક્લિપબોર્ડ પર કોપી થયો.';

  @override
  String get peopleConsolidatedLedgerUpper => 'એકીકૃત લેજર સ્થિતિ';

  @override
  String get peopleDirectLedgerUpper => 'સીધી લેજર પ્રવૃત્તિ';

  @override
  String get peopleSearchEntriesHint => 'એન્ટ્રી શોધો...';

  @override
  String get peopleZeroFinancialAssets => 'કોઈ નાણાકીય એન્ટ્રી નોંધાયેલી નથી.';

  @override
  String get peopleLent => 'ઉધાર આપેલ';

  @override
  String get peopleBorrowed => 'ઉધાર લીધેલ';

  @override
  String get peopleLentUpper => 'ઉધાર આપેલ';

  @override
  String get peopleBorrowedUpper => 'ઉધાર લીધેલ';

  @override
  String get peopleEditEntryTooltip => 'એન્ટ્રી સંપાદિત કરો';

  @override
  String get peopleDeleteEntryTooltip => 'એન્ટ્રી કાઢી નાખો';

  @override
  String get peopleMaturityDueAlertsUpper => 'મેચ્યોરિટી એલર્ટ્સ';

  @override
  String get peopleAllAccountsCleared => 'બધા ખાતા ચોખ્ખા છે.';

  @override
  String get peopleMaturityReminder => 'મેચ્યોરિટી રિમાઇન્ડર';

  @override
  String get peopleEditAlarmTooltip => 'એલાર્મ સંપાદિત કરો';

  @override
  String get peopleDeleteAlarmTooltip => 'એલાર્મ કાઢી નાખો';

  @override
  String get peopleEditEntryUpper => 'એન્ટ્રી સંપાદિત કરો';

  @override
  String get peopleLogNewEntryUpper => 'નવી એન્ટ્રી નોંધો';

  @override
  String get peopleDirectionUpper => 'દિશા';

  @override
  String get peopleILentMoney => 'મેં પૈસા ઉધાર આપ્યા (+)';

  @override
  String get peopleIBorrowedMoney => 'મેં પૈસા ઉધાર લીધા (-)';

  @override
  String get peopleDateUpper => 'તારીખ';

  @override
  String get peopleMemoNarrativeUpper => 'મેમો / વિગત';

  @override
  String get peopleHintRegistryNote => 'રજિસ્ટ્રી નોંધ...';

  @override
  String get peopleUpdateEntry => 'એન્ટ્રી અપડેટ કરો';

  @override
  String get peopleSubmitEntry => 'એન્ટ્રી સબમિટ કરો';

  @override
  String get peopleEditMaturityAlarmUpper => 'મેચ્યોરિટી એલાર્મ સંપાદિત કરો';

  @override
  String get peopleSetMaturityAlarmUpper => 'મેચ્યોરિટી એલાર્મ સેટ કરો';

  @override
  String get peoplePurposeDetailsUpper => 'હેતુ / વિગતો';

  @override
  String get peopleHintHandloanDate => 'દા.ત. હાથઉછી પરત તારીખ';

  @override
  String get peopleDueMaturityUpper => 'નિયત મેચ્યોરિટી';

  @override
  String get peopleUpdateAlarm => 'એલાર્મ અપડેટ કરો';

  @override
  String get peopleEnableAlarm => 'એલાર્મ સક્ષમ કરો';

  @override
  String get peopleCancelEntry => 'એન્ટ્રી રદ કરો';

  @override
  String get peopleCancelAlarm => 'એલાર્મ રદ કરો';

  @override
  String get peopleRecordTransaction => 'વ્યવહાર નોંધો';

  @override
  String get peopleSetMaturityDue => 'મેચ્યોરિટી નિયત કરો';

  @override
  String get peopleErrAmountPositive => '0 થી વધુ માન્ય રકમ દાખલ કરો.';

  @override
  String get peopleErrAlarmPurpose => 'એલાર્મ માટે હેતુ / વિગતો દાખલ કરો.';

  @override
  String get peopleErrExpectedAmount => 'માન્ય અપેક્ષિત રકમ દાખલ કરો.';

  @override
  String get peopleTxUpdated => 'વ્યવહાર અપડેટ થયો.';

  @override
  String get peopleTxRecorded => 'વ્યવહાર નોંધાયો.';

  @override
  String get peopleAlarmUpdated => 'મેચ્યોરિટી એલાર્મ અપડેટ થયો.';

  @override
  String get peopleAlarmEnabled => 'મેચ્યોરિટી એલાર્મ સક્ષમ થયો.';

  @override
  String get peopleAlarmRemoved => 'મેચ્યોરિટી એલાર્મ દૂર કર્યો.';

  @override
  String get peopleLogP2pTitle => 'P2P વ્યવહાર નોંધો';

  @override
  String get peopleLogP2pSubtitle =>
      'પીપલ સંપર્ક સાથે આપેલ કે મળેલ પૈસા નોંધો.';

  @override
  String get peopleTargetContactRequired => 'લક્ષ્ય સંપર્ક *';

  @override
  String get peopleSelectAccountChooseContact =>
      'સંપર્ક પસંદ કરવા માટે ખાતું પસંદ કરો.';

  @override
  String get peopleUnableLoadContacts => 'સંપર્કો લોડ કરી શક્યા નહીં.';

  @override
  String get peopleNoContactsFirst =>
      'કોઈ સંપર્ક મળ્યો નથી. પહેલા પીપલ સંપર્ક ઉમેરો.';

  @override
  String get peopleSelectContactHint => 'સંપર્ક પસંદ કરો...';

  @override
  String get peopleDirectionRequired => 'વ્યવહાર દિશા *';

  @override
  String get peopleIGaveLent => 'મેં આપ્યા / ઉધાર આપ્યા';

  @override
  String get peopleIGotReceived => 'મને મળ્યા / લીધા';

  @override
  String get peopleDateRequired => 'તારીખ *';

  @override
  String get peopleNotesDescription => 'નોંધ / વિગત';

  @override
  String get peopleHintLunchSplit => 'દા.ત. લંચ સ્પ્લિટ અથવા મિત્રતાપૂર્ણ લોન';

  @override
  String get peopleSaveTransaction => 'વ્યવહાર સાચવો';

  @override
  String get peopleErrSelectValidContact =>
      'તમારી પીપલ ડિરેક્ટરીમાંથી માન્ય સંપર્ક પસંદ કરો';

  @override
  String get peopleErrAmountExceeds => 'રકમ મહત્તમ મર્યાદા કરતા વધારે છે';

  @override
  String get peopleErrLogTxFailed =>
      'વ્યવહાર નોંધવામાં નિષ્ફળ. કૃપા કરીને ફરી પ્રયાસ કરો.';

  @override
  String get peopleScheduleReturnReminder => 'પરત રિમાઇન્ડર શેડ્યૂલ કરો';

  @override
  String get peopleMemoLabelRequired => 'મેમો લેબલ / નોંધ *';

  @override
  String get peopleHintFollowUpAdvance => 'દા.ત. એડવાન્સ પર ફોલો-અપ';

  @override
  String get peopleMaturityDueDateRequired => 'મેચ્યોરિટી / નિયત તારીખ *';

  @override
  String get peopleErrEnterMemo => 'રિમાઇન્ડર મેમો અથવા નોંધ દાખલ કરો';

  @override
  String get peopleReminderScheduled =>
      'ચુકવણી એલર્ટ સફળતાપૂર્વક શેડ્યૂલ થયું.';

  @override
  String get peopleErrScheduleReminder =>
      'રિમાઇન્ડર શેડ્યૂલ કરવામાં નિષ્ફળ. કૃપા કરીને ફરી પ્રયાસ કરો.';

  @override
  String get peopleSyndicateUpper => 'સિન્ડિકેટ';

  @override
  String get peopleRecordEntry => 'એન્ટ્રી નોંધો';

  @override
  String get peopleInviteMember => 'સભ્ય આમંત્રિત કરો';

  @override
  String get peopleNetBalancesOverview => 'ચોખ્ખું બેલેન્સ અને સારાંશ';

  @override
  String get peopleTotalContributedUpper => 'કુલ યોગદાન';

  @override
  String get peopleNetFundInHandUpper => 'હાથમાં ચોખ્ખું ભંડોળ';

  @override
  String get peopleTargetPoolUpper => 'લક્ષ્ય પૂલ';

  @override
  String get peopleOpenPool => 'ખુલ્લો પૂલ';

  @override
  String get peopleToGivePrivateUpper => 'આપવાના (ખાનગી)';

  @override
  String get peopleOnlyYou => 'ફક્ત તમે';

  @override
  String get peopleMemberPositionsTitle => 'સભ્યોની નાણાકીય સ્થિતિ અને બાકી';

  @override
  String get peopleNoMembersInvite =>
      'હજી સુધી કોઈ સભ્ય નથી. @bnxmail.com નો ઉપયોગ કરીને ભાગીદારોને આમંત્રિત કરો.';

  @override
  String get peopleColMember => 'સભ્ય';

  @override
  String get peopleColRoleStatus => 'ભૂમિકા / સ્થિતિ';

  @override
  String get peopleColTotalPaid => 'કુલ ચૂકવેલ';

  @override
  String get peopleColContributed => 'યોગદાન';

  @override
  String get peopleColOwed => 'બાકી';

  @override
  String get peopleColNetBalance => 'ચોખ્ખું બેલેન્સ';

  @override
  String get peopleColMoneyToGive => 'આપવાના પૈસા';

  @override
  String get peopleEditNote => 'નોંધ સંપાદિત કરો';

  @override
  String get peopleSharedEntriesTitle => 'સહિયારી નાણાકીય એન્ટ્રીઓ';

  @override
  String get peopleNoGroupTxYet =>
      'હજી સુધી કોઈ નાણાકીય વ્યવહાર નોંધાયો નથી. યોગદાન, ખર્ચ અથવા પતાવટ નોંધવા માટે \"એન્ટ્રી નોંધો\" પર ક્લિક કરો.';

  @override
  String get peopleGroupEntry => 'જૂથ એન્ટ્રી';

  @override
  String get peopleGroupGovernanceTitle => 'જૂથ સંચાલન અને ભાગીદારો';

  @override
  String get peopleInvitePartner => 'ભાગીદાર આમંત્રિત કરો';

  @override
  String get peopleMyPrivateNote => 'મારી ખાનગી નોંધ (ફક્ત મારા માટે)';

  @override
  String get peopleAddNoteToGive => '+ આપવાની નોંધ';

  @override
  String get peopleNoPrivateCommitment =>
      'હજી સુધી કોઈ ખાનગી પ્રતિબદ્ધતા સેટ નથી';

  @override
  String get peoplePendingInvite => 'બાકી આમંત્રણ';

  @override
  String get peopleActiveMember => 'સક્રિય સભ્ય';

  @override
  String get peopleRemove => 'દૂર કરો';

  @override
  String get peopleMemberRemoved => 'સભ્ય દૂર કર્યો.';

  @override
  String get peopleGroupTxDeleted => 'જૂથ વ્યવહાર કાઢી નાખ્યો.';

  @override
  String get peoplePrivateNoteSaved => 'ખાનગી નોંધ સાચવી (ફક્ત તમને દેખાશે).';

  @override
  String get peoplePrivateNoteDeleted => 'ખાનગી નોંધ કાઢી નાખી.';

  @override
  String get peopleGroupTxAdded => 'જૂથ વ્યવહાર ઉમેર્યો.';

  @override
  String get peopleRecordGroupTx => 'જૂથ વ્યવહાર નોંધો';

  @override
  String get peopleTitleDescRequired => 'શીર્ષક / વિગત *';

  @override
  String get peopleHintSupplierBatch =>
      'દા.ત. સપ્લાયર બેચ પેમેન્ટ અથવા પ્રારંભિક મૂડી';

  @override
  String get peopleSaveEntry => 'એન્ટ્રી સાચવો';

  @override
  String get peopleEntryType => 'એન્ટ્રી પ્રકાર';

  @override
  String get peopleEntryGroupExpense => 'જૂથ ખર્ચ';

  @override
  String get peopleEntryMemberDeposit => 'સભ્ય જમા';

  @override
  String get peopleEntryMemberLoan => 'સભ્ય લોન';

  @override
  String get peopleEntrySettlement => 'પતાવટ';

  @override
  String get peopleErrTitleDescRequired => 'શીર્ષક / વિગત જરૂરી છે.';

  @override
  String get peopleErrSaveEntry => 'એન્ટ્રી સાચવવામાં નિષ્ફળ.';

  @override
  String get peopleInvitePartnerToGroup => 'જૂથમાં ભાગીદાર આમંત્રિત કરો';

  @override
  String get peoplePartnerName => 'ભાગીદારનું નામ';

  @override
  String get peopleHintRamesh => 'દા.ત. રમેશ પટેલ';

  @override
  String get peoplePartnerBnxEmailRequired => 'ભાગીદાર @bnxmail.com ઇમેઇલ *';

  @override
  String get peopleOnlyOfficialBnx =>
      'ફક્ત અધિકૃત @bnxmail.com ખાતાઓ જ નાણાકીય આમંત્રણો મેળવી શકે છે';

  @override
  String get peopleAssignedAccessRole => 'સોંપેલ એક્સેસ ભૂમિકા';

  @override
  String get peopleDispatchInvitation => 'આમંત્રણ મોકલો';

  @override
  String get peopleRoleMemberDesc => 'સભ્ય (લેજર જોઈ શકે અને યોગદાન આપી શકે)';

  @override
  String get peopleRoleManagerDesc =>
      'મેનેજર (વ્યવહારો નોંધી અને સંપાદિત કરી શકે)';

  @override
  String get peopleRoleAuditorDesc => 'ઓડિટર (ફક્ત વાંચવા માટે નાણાકીય ઓડિટર)';

  @override
  String get peoplePrivateMemberNote => 'ખાનગી સભ્ય નોંધ';

  @override
  String get peopleOnlyVisibleToYou => 'ફક્ત તમને દેખાશે';

  @override
  String get peopleTargetMemberUpper => 'લક્ષ્ય સભ્ય';

  @override
  String get peopleHowMuchGive => 'તમે કેટલા પૈસા આપશો? ';

  @override
  String get peoplePrivateMemoOptional => 'ખાનગી મેમો / કારણ (વૈકલ્પિક)';

  @override
  String get peopleHintRawMaterials =>
      'દા.ત. કાચા માલના હિસ્સા માટે, આવતા મંગળવારે ચૂકતે થશે...';

  @override
  String get peoplePrivateNotePrivacy =>
      'આ નોંધ અને રકમ અન્ય કોઈપણ જૂથ સભ્ય અથવા એડમિનને ક્યારેય દેખાશે નહીં.';

  @override
  String get peopleSavePrivateNote => 'ખાનગી નોંધ સાચવો';

  @override
  String peopleMaturesDate(String date) {
    return 'પરિપક્વતા: $date';
  }

  @override
  String peopleFilterColumnTooltip(String column) {
    return '$column ફિલ્ટર કરો';
  }

  @override
  String get peopleNoMatchingContacts => 'કોઈ મેળ ખાતા સંપર્કો મળ્યા નથી.';

  @override
  String get peopleTotalExpensesUpper => 'કુલ ખર્ચ';

  @override
  String peopleContactPinned(String name) {
    return '$name ટોચ પર પિન કર્યું.';
  }

  @override
  String peopleMembersCount(int count) {
    return 'સભ્યો ($count)';
  }

  @override
  String peopleTransactionsCount(int count) {
    return 'વ્યવહારો ($count)';
  }

  @override
  String get peopleAmountUpper => 'રકમ (₹)';

  @override
  String get peoplePayableUpper => 'દેવું';

  @override
  String peoplePendingCountParen(int count) {
    return '($count બાકી)';
  }

  @override
  String peopleContactUnpinned(String name) {
    return '$name અનપિન કર્યું.';
  }

  @override
  String peopleContactConnectionsCount(int count) {
    return 'સંપર્ક જોડાણો ($count)';
  }

  @override
  String peopleInvitedBy(String name) {
    return '$name દ્વારા આમંત્રિત';
  }

  @override
  String peopleInvitationSentTo(String email) {
    return '$email ને આમંત્રણ મોકલવામાં આવ્યું.';
  }

  @override
  String peopleInvitedCount(int count) {
    return '$count આમંત્રિત';
  }

  @override
  String peopleActiveCount(int count) {
    return '$count સક્રિય';
  }

  @override
  String peoplePendingInvitationsCount(int count) {
    return 'બાકી આમંત્રણો ($count)';
  }

  @override
  String get peopleExpectedUpper => 'અપેક્ષિત (₹)';

  @override
  String peopleReviewAllCount(int count) {
    return 'બધાની સમીક્ષા કરો ($count)';
  }

  @override
  String peoplePoolGoal(String amount) {
    return 'પૂલ લક્ષ્ય: $amount';
  }

  @override
  String get peopleClaimCapRequired => 'દાવાની મર્યાદા (₹) *';

  @override
  String get peopleReceivableUpper => 'લેણું';

  @override
  String peopleCollectedPercent(int percent) {
    return '$percent% એકત્રિત';
  }

  @override
  String peopleGroupInvitesCount(int count) {
    return 'નાણાકીય જૂથ આમંત્રણો ($count)';
  }

  @override
  String get txnTotalOutflowUpper => 'કુલ જાવક (ખર્ચ)';

  @override
  String txnCustomerPaymentRecorded(String amount) {
    return 'ગ્રાહક ચુકવણી રેકોર્ડ થઈ ($amount).';
  }

  @override
  String txnSupplierPaymentRecorded(String amount) {
    return 'સપ્લાયર ચુકવણી રેકોર્ડ થઈ ($amount).';
  }

  @override
  String get txnEndpointUnavailable =>
      'આ વિભાગ માટે બેકએન્ડ એન્ડપોઇન્ટ ઉપલબ્ધ નથી.';

  @override
  String get txnDisburseSupplierFunds => 'સપ્લાયર ભંડોળ ચૂકવો';

  @override
  String get txnSubmitting => 'સબમિટ થઈ રહ્યું છે...';

  @override
  String get txnAddTransaction => 'વ્યવહાર ઉમેરો';

  @override
  String get txnColInvoiceLinked => 'લિંક કરેલ ઇન્વોઇસ';

  @override
  String get txnColDueDate => 'નિયત તારીખ';

  @override
  String get txnNoCustomerReceiptsDesc =>
      'આ ખાતા માટે કોઈ ગ્રાહક ચુકવણી રસીદ મળી નથી.';

  @override
  String get txnReceivePaymentDesc => 'ગ્રાહક પાસેથી મળેલા પૈસા રેકોર્ડ કરો';

  @override
  String get txnFailed => 'નિષ્ફળ';

  @override
  String get txnColCustomerName => 'ગ્રાહકનું નામ';

  @override
  String get txnTabIncomeInflow => 'આવક (આવક)';

  @override
  String get txnRegistersUnavailableTitle => 'બેંક અને રોકડ રજિસ્ટર અનુપલબ્ધ';

  @override
  String get txnOutflow => 'જાવક';

  @override
  String get txnNoOverdueReceivablesDesc =>
      'આ ખાતા માટે કોઈ મુદત વીતેલું લેણું મળ્યું નથી.';

  @override
  String get txnAddTransactionLower => 'વ્યવહાર ઉમેરો';

  @override
  String get txnSupplierIdLabel => 'સપ્લાયર આઈડી';

  @override
  String txnNoTxMatchQuery(String query) {
    return '\"$query\" સાથે મેળ ખાતા કોઈ વ્યવહારો નથી.';
  }

  @override
  String get txnPaidAmountOutflowLabel => 'ચૂકવેલ રકમ (જાવક, ₹)';

  @override
  String get txnAvailableBalancesUpper => 'ઉપલબ્ધ બેલેન્સ';

  @override
  String get txnEnterIdHint => 'તમારા રેકોર્ડમાંથી આઈડી દાખલ કરો';

  @override
  String get txnOverdueUnavailableTitle => 'મુદત વીતેલા રિમાઇન્ડર્સ અનુપલબ્ધ';

  @override
  String get txnErrSelectSupportedMode => 'સમર્થિત ચુકવણી માધ્યમ પસંદ કરો.';

  @override
  String get txnColSupplier => 'સપ્લાયર';

  @override
  String get txnSelectSupplierLabel => 'સપ્લાયર પસંદ કરો';

  @override
  String get txnUnableLoadRecords => 'રેકોર્ડ લોડ કરવામાં અસમર્થ';

  @override
  String get txnNoRegistersDesc =>
      'ચુકવણી રિપોર્ટમાં આ ખાતા માટે કોઈ રજિસ્ટર નથી.';

  @override
  String get txnRequestFailed => 'વિનંતી નિષ્ફળ ગઈ.';

  @override
  String get txnPaidAmountReceiptLabel => 'મળેલ રકમ (રસીદ, ₹)';

  @override
  String get txnDisbursementModeLabel => 'ચુકવણી માધ્યમ';

  @override
  String get txnFailedLoadDirectory => 'ડિરેક્ટરી લોડ કરવામાં નિષ્ફળ.';

  @override
  String get txnSearchTransactionsTooltip => 'વ્યવહારો શોધો';

  @override
  String get txnRegistersUnavailableDesc =>
      'બેંક અથવા રોકડ રજિસ્ટર બેલેન્સ લોડ કરવા માટે કોઈ બેકએન્ડ એન્ડપોઇન્ટ ઉપલબ્ધ નથી.';

  @override
  String get txnReadOnly => 'ફક્ત વાંચવા માટે';

  @override
  String get txnRecordSupplierDisbursement => 'સપ્લાયર ચુકવણી રેકોર્ડ કરો';

  @override
  String get txnSelectAccountViewRecords =>
      'ચુકવણી રેકોર્ડ જોતા પહેલા ખાતું પસંદ કરો અથવા સાઇન ઇન કરો.';

  @override
  String get txnColPaidAmount => 'ચૂકવેલ રકમ';

  @override
  String get txnSubtitle =>
      'તમારી બધી નાણાકીય નોંધો, આવક, ખર્ચ અને ખાતાઓ રેકોર્ડ અને ટ્રેક કરો.';

  @override
  String get txnNoMatchingRecords => 'કોઈ મેળ ખાતા રેકોર્ડ નથી';

  @override
  String get txnNoSupplierPaymentsDesc =>
      'આ ખાતા માટે કોઈ સપ્લાયર ચુકવણી રેકોર્ડ મળ્યો નથી.';

  @override
  String get txnNoSupplierPayments => 'કોઈ સપ્લાયર ચુકવણી મળી નથી.';

  @override
  String get txnNoRegistersTitle => 'કોઈ બેંક અથવા રોકડ રજિસ્ટર નથી';

  @override
  String get txnLiveUpper => 'લાઇવ';

  @override
  String get txnNoCustomerReceipts => 'કોઈ ગ્રાહક ચુકવણી રસીદ મળી નથી.';

  @override
  String get txnTitle => 'વ્યવહારો';

  @override
  String get txnLoadingSemantics => 'વ્યવહારો લોડ થઈ રહ્યા છે';

  @override
  String get txnReadOnlyTooltip =>
      'બેકએન્ડ કરારમાં રિમાઇન્ડર ક્રિયાઓ ઉપલબ્ધ નથી';

  @override
  String get txnCashUpper => 'રોકડ';

  @override
  String get txnClearSearchTooltip => 'શોધ સાફ કરો';

  @override
  String get txnSearchRecordsHint => 'રેકોર્ડ શોધો';

  @override
  String get txnErrValidPositiveAmount => 'માન્ય ધન રકમ દાખલ કરો.';

  @override
  String get txnNoSuppliersForAccount => 'આ ખાતા માટે કોઈ સપ્લાયર મળ્યા નથી';

  @override
  String get txnSelectCustomerLabel => 'ગ્રાહક પસંદ કરો';

  @override
  String get txnRecordCustomerPayment => 'ગ્રાહક ચુકવણી રેકોર્ડ કરો';

  @override
  String get txnCustomerRecordsUnavailable => 'ગ્રાહક આવક રેકોર્ડ અનુપલબ્ધ';

  @override
  String get txnCustomerIdLabel => 'ગ્રાહક આઈડી';

  @override
  String get txnTabBankCashRegisters => 'બેંક અને રોકડ રજિસ્ટર';

  @override
  String get txnPaymentFallback => 'ચુકવણી';

  @override
  String get txnErrSelectValidSupplier => 'માન્ય સપ્લાયર પસંદ કરો.';

  @override
  String get txnColOverduePeriod => 'મુદત વીતેલો સમયગાળો';

  @override
  String txnAccountPrefix(String account) {
    return 'ખાતું: $account';
  }

  @override
  String get txnColOverdueBalance => 'મુદત વીતેલું બેલેન્સ';

  @override
  String get txnCloseSearchTooltip => 'શોધ બંધ કરો';

  @override
  String get txnSelectAccountViewRegisters =>
      'બેંક અને રોકડ રજિસ્ટર જોવા માટે ખાતું પસંદ કરો.';

  @override
  String txnMissingBackendContract(String contract) {
    return 'ખૂટતો બેકએન્ડ કરાર: $contract';
  }

  @override
  String get txnChooseCustomerHint => 'ગ્રાહક પસંદ કરો';

  @override
  String get txnCouldNotLoadRecorded =>
      'રેકોર્ડ કરેલા વ્યવહારો લોડ થઈ શક્યા નથી.';

  @override
  String txnOfTotal(String total) {
    return '$total માંથી';
  }

  @override
  String get txnTabOverdueReminders => 'મુદત વીતેલા રિમાઇન્ડર્સ';

  @override
  String get txnInflow => 'આવક';

  @override
  String txnErrAmountExceedsMax(String max) {
    return 'રકમ $max થી વધુ ન હોઈ શકે';
  }

  @override
  String get txnColOriginalAmount => 'મૂળ રકમ';

  @override
  String get txnErrFixHighlightedFields =>
      'કૃપા કરીને હાઇલાઇટ કરેલ ફીલ્ડ્સ સુધારો.';

  @override
  String get txnOverdueCardTitle => 'મુદત વીતેલા ગ્રાહક ખાતાના રિમાઇન્ડર્સ';

  @override
  String txnAccountNo(String number) {
    return 'ખાતા નંબર: $number';
  }

  @override
  String get txnFailedLoadReports => 'ચુકવણી રિપોર્ટ લોડ કરવામાં નિષ્ફળ.';

  @override
  String get txnTotalInflowUpper => 'કુલ આવક (આવક)';

  @override
  String get txnLoadingDirectory => 'ચકાસાયેલ ડિરેક્ટરી લોડ થઈ રહી છે...';

  @override
  String get txnPaySupplierDesc => 'સપ્લાયરને કરેલી ચુકવણી રેકોર્ડ કરો';

  @override
  String get txnColDate => 'તારીખ';

  @override
  String get txnDirectoryUnavailableHelper =>
      'ડિરેક્ટરી શોધ ઉપલબ્ધ નથી. સબમિટ કરતા પહેલા આઈડી ચકાસો.';

  @override
  String get txnReceivePayment => 'ચુકવણી મેળવો';

  @override
  String get txnColMode => 'માધ્યમ';

  @override
  String get txnColInvoiceLinkedId => 'લિંક કરેલ ઇન્વોઇસ આઈડી';

  @override
  String get txnErrSelectValidCustomer => 'માન્ય ગ્રાહક પસંદ કરો.';

  @override
  String get txnColReceiptId => 'રસીદ આઈડી';

  @override
  String get txnPaymentModeLabel => 'ચુકવણી માધ્યમ';

  @override
  String get txnColCustomer => 'ગ્રાહક';

  @override
  String get txnChooseSupplierHint => 'સપ્લાયર પસંદ કરો';

  @override
  String get txnAvailable => 'ઉપલબ્ધ';

  @override
  String get txnRetryTransactions => 'વ્યવહારો ફરી પ્રયાસ કરો';

  @override
  String get txnColReconciliation => 'મેળવણી';

  @override
  String get txnCurrentBalance => 'વર્તમાન બેલેન્સ:';

  @override
  String get txnNoCustomersForAccount => 'આ ખાતા માટે કોઈ ગ્રાહક મળ્યા નથી';

  @override
  String get txnTabExpensesOutflow => 'ખર્ચ (જાવક)';

  @override
  String get txnErrEnterValidSupplierId => 'માન્ય સપ્લાયર આઈડી દાખલ કરો.';

  @override
  String get txnSelectAccountBanner =>
      'ચુકવણી રિપોર્ટ લોડ કરવા અને વ્યવહારો રેકોર્ડ કરવા માટે ખાતું પસંદ કરો.';

  @override
  String get txnSupplierRecordsUnavailable => 'સપ્લાયર ખર્ચ રેકોર્ડ અનુપલબ્ધ';

  @override
  String get txnErrSubmitPayment =>
      'અત્યારે ચુકવણી સબમિટ કરી શકાતી નથી. કૃપા કરીને ફરી પ્રયાસ કરો.';

  @override
  String get txnNoOverdueReminders => 'કોઈ મુદત વીતેલા રિમાઇન્ડર્સ મળ્યા નથી.';

  @override
  String get txnNetCashBalanceUpper => 'ચોખ્ખું રોકડ બેલેન્સ';

  @override
  String get txnColActions => 'ક્રિયાઓ';

  @override
  String get txnPaySupplier => 'સપ્લાયરને ચુકવણી કરો';

  @override
  String get txnColReference => 'સંદર્ભ';

  @override
  String get txnSelectAccountToRecord =>
      'ચુકવણી રેકોર્ડ કરવા માટે ખાતું પસંદ કરો.';

  @override
  String get txnSelectAccountShort => 'ખાતું પસંદ કરો';

  @override
  String get txnErrEnterValidCustomerId => 'માન્ય ગ્રાહક આઈડી દાખલ કરો.';

  @override
  String get txnColReminderStatus => 'રિમાઇન્ડર સ્થિતિ';

  @override
  String get txnFinalizePaymentCollection => 'ચુકવણી સંગ્રહ અંતિમ કરો';

  @override
  String get txnEngineBannerUpper => 'ચુકવણી અને રોકડ પ્રવાહ એન્જિન';

  @override
  String get segFilterTargetMet => 'લક્ષ્ય પૂર્ણ થયું';

  @override
  String get segSelectAccountBody =>
      'અલગ કરેલા લક્ષ્ય વોલેટ્સ લોડ અને મેનેજ કરવા માટે ટોચના બારમાં સક્રિય ખાતું પસંદ કરો.';

  @override
  String segWalletCreated(String name) {
    return 'વોલેટ \'$name\' બનાવવામાં આવ્યું.';
  }

  @override
  String get segEmptyWalletsDesc =>
      'અલગ હેતુ-આધારિત બકેટ્સ સેટઅપ કરો! ઉદાહરણ તરીકે, ભવિષ્યના સાધનો, સ્ટેશનરી અથવા ટેક્સ ડિપોઝિટ માટે પૈસા અનામત રાખો.';

  @override
  String get segFilterInProgress => 'પ્રગતિમાં';

  @override
  String get segTargetAmountUpper => 'લક્ષ્ય રકમ (₹)';

  @override
  String get segNoSegregatedWallets => 'કોઈ અલગ વોલેટ્સ નથી';

  @override
  String get segErrEnterPurposeItem => 'હેતુ અથવા વસ્તુનું નામ દાખલ કરો.';

  @override
  String get segFailedLoadWallets => 'અલગ કરેલા વોલેટ્સ લોડ કરવામાં નિષ્ફળ.';

  @override
  String get segDescriptionOptionalUpper => 'વર્ણન (વૈકલ્પિક)';

  @override
  String get segNoMatchingWallets => 'કોઈ મેળ ખાતા વોલેટ્સ નથી';

  @override
  String get segWalletUpdated => 'વોલેટ અપડેટ થયું.';

  @override
  String get segSetupPurposeWallet => 'હેતુ વોલેટ સેટઅપ કરો';

  @override
  String get segCloseWalletSearchTooltip => 'વોલેટ શોધ બંધ કરો';

  @override
  String get segSavedAllocated => 'ફાળવેલ બચત';

  @override
  String get segFailedDeleteWallet => 'વોલેટ કાઢી નાખવામાં નિષ્ફળ.';

  @override
  String get segTargetAccomplishmentUpper => 'લક્ષ્ય સિદ્ધિ';

  @override
  String segWalletsCount(int count) {
    return '$count વોલેટ્સ';
  }

  @override
  String get segErrValidTargetAmount => '₹0 થી વધુ માન્ય લક્ષ્ય રકમ દાખલ કરો.';

  @override
  String segFundsAddedTo(String name) {
    return '$name માં ભંડોળ ઉમેરવામાં આવ્યું.';
  }

  @override
  String segClaimedFromSuccess(String name, String amount) {
    return '$name માંથી $amount મેળવ્યા.';
  }

  @override
  String get segSetupTargetWallet => 'લક્ષ્ય વોલેટ સેટઅપ કરો';

  @override
  String get segNoAllocatedFunds => 'દાવો કરવા માટે કોઈ ફાળવેલ ભંડોળ નથી.';

  @override
  String get segLocked => 'લોક કરેલ';

  @override
  String segClaimGoalConfirm(String name, String amount) {
    return '\"$name\" માંથી $amount તમારા સામાન્ય બેલેન્સમાં પાછા મેળવવા છે?';
  }

  @override
  String get segClaimGoalTitle => 'લક્ષ્ય ભંડોળનો દાવો કરવો છે?';

  @override
  String get segAllocationLedger => 'ફાળવણી ખાતાવહી';

  @override
  String get segFailedUpdateWallet => 'વોલેટ અપડેટ કરવામાં નિષ્ફળ.';

  @override
  String segTargetDateMet(String date) {
    return 'લક્ષ્ય તારીખ: $date · લક્ષ્ય પૂર્ણ થયું';
  }

  @override
  String get segActivateIsolatedContainer => 'અલગ કન્ટેનર સક્રિય કરો';

  @override
  String get segEditWallet => 'વોલેટ સંપાદિત કરો';

  @override
  String get segAddCash => 'રોકડ ઉમેરો';

  @override
  String get segTargetWalletsActive => 'સક્રિય લક્ષ્ય વોલેટ્સ';

  @override
  String segWalletDeleted(String name) {
    return 'વોલેટ \'$name\' કાઢી નાખવામાં આવ્યું.';
  }

  @override
  String get segUnableLoadHistory => 'ફાળવણી ઇતિહાસ લોડ કરવામાં અસમર્થ.';

  @override
  String get segTargetCapAmountUpper => 'લક્ષ્ય મહત્તમ રકમ (INR)';

  @override
  String segTargetDateDueToday(String date) {
    return 'લક્ષ્ય તારીખ: $date · આજે નિયત';
  }

  @override
  String get segGoalCompletionTarget => 'લક્ષ્ય પૂર્ણતા લક્ષ્યાંક';

  @override
  String get segTransferredFromStandard =>
      'સામાન્ય બેલેન્સમાંથી પૈસા ટ્રાન્સફર થાય છે.';

  @override
  String get segTreasuryActiveUpper => 'તિજોરી સક્રિય';

  @override
  String get segExecutePush => 'ટ્રાન્સફર અમલમાં મૂકો';

  @override
  String get segTargetDateExpiryUpper => 'લક્ષ્ય તારીખ (સમાપ્તિ તારીખ)';

  @override
  String get segRecorded => 'રેકોર્ડ કરેલ';

  @override
  String get segTitle => 'અલગીકરણ વોલેટ્સ';

  @override
  String get segEditGoalWallet => 'લક્ષ્ય વોલેટ સંપાદિત કરો';

  @override
  String get segErrEnterWalletName => 'વોલેટનું નામ દાખલ કરો.';

  @override
  String get segTotalIsolatedFunds => 'કુલ અલગ કરેલ ભંડોળ';

  @override
  String get segBadgeTargetMetUpper => '🎯 લક્ષ્ય પૂર્ણ';

  @override
  String get segBadgeGrowingUpper => '🌱 વધી રહ્યું છે';

  @override
  String get segNoAllocationsYet => 'હજુ સુધી કોઈ ફાળવણી રેકોર્ડ થઈ નથી.';

  @override
  String segSavedProgress(String saved, String target) {
    return 'બચત: $saved / $target';
  }

  @override
  String get segTotalIsolated => 'કુલ અલગ કરેલ';

  @override
  String get segClaimGoalBtn => 'લક્ષ્ય મેળવો!';

  @override
  String get segErrValidAmountPositive => '₹0 થી વધુ માન્ય રકમ દાખલ કરો';

  @override
  String get segDeleteWalletTitle => 'લક્ષ્ય વોલેટ કાઢી નાખવું છે?';

  @override
  String get segTargetingWalletUpper => 'લક્ષ્ય વોલેટ';

  @override
  String get segSubtitle =>
      'ચોક્કસ વ્યવસાયિક જરૂરિયાતો માટે ભંડોળ અલગ અને સુરક્ષિત રાખવા લક્ષ્ય-આધારિત વોલેટ્સ બનાવો.';

  @override
  String get segHintBriefRationale => 'આ અલગીકરણ માટે સંક્ષિપ્ત કારણ...';

  @override
  String get segPurposeItemNameUpper => 'હેતુ / વસ્તુનું નામ';

  @override
  String get segTargetAccomplishment => 'લક્ષ્ય સિદ્ધિ';

  @override
  String get segAllocationValueUpper => 'ફાળવણી મૂલ્ય (INR)';

  @override
  String get segSearchWalletsHint => 'હેતુ વોલેટ્સ શોધો';

  @override
  String get segHintPurposeItem => 'દા.ત. ઓફિસ પ્રિન્ટર, ભાવિ સ્ટોક';

  @override
  String get segTargetWalletsActiveUpper => 'સક્રિય લક્ષ્ય વોલેટ્સ';

  @override
  String get segErrCreateWallet =>
      'વોલેટ બનાવી શકાયું નથી. કૃપા કરીને ફરી પ્રયાસ કરો.';

  @override
  String get segFilterAllContainers => 'બધા કન્ટેનર્સ';

  @override
  String segTargetDateLabel(String date) {
    return 'લક્ષ્ય તારીખ: $date';
  }

  @override
  String segDeleteWalletConfirm(String name) {
    return '\"$name\" કાઢી નાખવું છે? આ ક્રિયા પૂર્વવત્ કરી શકાશે નહીં.';
  }

  @override
  String get segErrValidPositiveAmount => 'માન્ય ધન રકમ દાખલ કરો.';

  @override
  String get segSearchWalletsTooltip => 'વોલેટ્સ શોધો';

  @override
  String get segEngineBannerUpper => 'હેતુ વોલેટ્સ અને અનામત';

  @override
  String get segFilterClaimed => 'મેળવેલ';

  @override
  String get segChooseTargetDateTooltip => 'લક્ષ્ય તારીખ પસંદ કરો';

  @override
  String get segTotalIsolatedFundsUpper => 'કુલ અલગ કરેલ ભંડોળ';

  @override
  String get segSelectedWalletUpper => 'પસંદ કરેલ વોલેટ';

  @override
  String get segNoWalletsMatchFilter =>
      'આ ફિલ્ટર સાથે કોઈ વોલેટ મેળ ખાતું નથી.';

  @override
  String get segTargetCeiling => 'લક્ષ્ય મર્યાદા';

  @override
  String get segProcessing => 'પ્રક્રિયા થઈ રહી છે...';

  @override
  String get segDescriptiveNotesUpper => 'વર્ણનાત્મક નોંધો';

  @override
  String segTargetDateDaysRemaining(String date, int days) {
    return 'લક્ષ્ય તારીખ: $date · $days દિવસ બાકી';
  }

  @override
  String get segClaimGoalFailed =>
      'લક્ષ્ય મેળવવામાં નિષ્ફળ. કૃપા કરીને ફરી પ્રયાસ કરો.';

  @override
  String get segTransactionFailed =>
      'વ્યવહાર નિષ્ફળ ગયો. કૃપા કરીને ફરી પ્રયાસ કરો.';

  @override
  String get segFundSegregationTitle => 'ભંડોળ અલગીકરણ';

  @override
  String get segBadgeClaimedUpper => 'મેળવેલ';

  @override
  String get segWalletNameUpper => 'વોલેટનું નામ';

  @override
  String get segWalletDetailsTooltip => 'વોલેટ વિગતો';

  @override
  String get segGoalCompletionTargetUpper => 'લક્ષ્ય પૂર્ણતા લક્ષ્યાંક';

  @override
  String get segErrChooseTargetDate => 'લક્ષ્ય તારીખ પસંદ કરો.';

  @override
  String get segAllocationHistoryUpper => 'ફાળવણી ઇતિહાસ';

  @override
  String get splitPermViewDesc => 'ખર્ચ અને બેલેન્સ જોઈ શકે છે';

  @override
  String splitParticipantsCountUpper(int count) {
    return 'સહભાગીઓ ($count)';
  }

  @override
  String get splitDesignatedPermissionUpper => 'નિયુક્ત ઍક્સેસ પરવાનગી';

  @override
  String get splitPairSaved => 'પેયર / કમ્બાઇન સાચવ્યું.';

  @override
  String get splitCreateTicketTitle => 'સ્પ્લિટ ટિકિટ બનાવો';

  @override
  String splitSettledAmount(String amount) {
    return 'પતાવટ: $amount';
  }

  @override
  String get splitSortRecent => 'તાજેતરનું';

  @override
  String get splitEditSplitTicket => 'સ્પ્લિટ ટિકિટ સંપાદિત કરો';

  @override
  String get splitUnpinTicket => 'ટિકિટ અનપિન કરો';

  @override
  String get splitErrUpdateTicket => 'ટિકિટ અપડેટ કરવામાં નિષ્ફળ.';

  @override
  String splitRemovedFromTicket(String name) {
    return '$name ને ટિકિટમાંથી દૂર કર્યા.';
  }

  @override
  String splitSettlementsCountUpper(int count) {
    return 'પતાવટ ($count)';
  }

  @override
  String get splitSupportsFormats =>
      'PNG, JPG, WEBP, અથવા PDF (20MB સુધી) સપોર્ટેડ';

  @override
  String get splitDescriptionLabel => 'વર્ણન';

  @override
  String get splitCustomSettlementTitle => 'કસ્ટમ ખર્ચ પતાવટ';

  @override
  String get splitPaymentHandlerRequired =>
      'ચુકવણી હેન્ડલર (સંયુક્ત ચુકવણી સંભાળે છે) *';

  @override
  String splitJoinedTitle(String title) {
    return '\"$title\" માં જોડાયા.';
  }

  @override
  String splitPendingCount(int count) {
    return 'બાકી ($count)';
  }

  @override
  String get splitWhoPaid => 'કોણે ચૂકવ્યું?';

  @override
  String get splitSettlementFlowUpper => 'પતાવટ પ્રવાહ';

  @override
  String splitSelectExpensePaidByUpper(String name) {
    return '$name દ્વારા ચૂકવેલ ખર્ચ પસંદ કરો';
  }

  @override
  String get splitTotalSpentUpper => 'કુલ ખર્ચ';

  @override
  String get splitDeleteTicket => 'ટિકિટ કાઢી નાખો';

  @override
  String splitSearchGroupsHint(int count) {
    return '$count જૂથો, ટિકિટો શોધો...';
  }

  @override
  String get splitHintParticipantKarthik => 'સહભાગીનું નામ (દા.ત. કાર્તિક)';

  @override
  String get splitIndividualBalancesUpper => 'વ્યક્તિગત બેલેન્સ';

  @override
  String get splitErrValidBnxEmail =>
      'માન્ય @bnxmail.com ઇમેઇલ સરનામું દાખલ કરો.';

  @override
  String get splitErrPasswordMin4 => 'પાસવર્ડ ઓછામાં ઓછા 4 અક્ષરોનો હોવો જોઈએ.';

  @override
  String get splitBackToAllTickets => 'બધી ટિકિટો પર પાછા જાઓ';

  @override
  String get splitSortAmount => 'રકમ';

  @override
  String get splitInviteShort => '+ આમંત્રણ';

  @override
  String get splitFilterSortGroups => 'જૂથો ફિલ્ટર અને સૉર્ટ કરો';

  @override
  String get splitSettlementBadge => 'પતાવટ';

  @override
  String get splitSearchTicketsHint => 'સ્પ્લિટ ટિકિટો શોધો...';

  @override
  String get splitSubtitle =>
      'સંયુક્ત બિલ વિભાજિત કરો, ખર્ચ ટ્રૅક કરો અને ટીમના સભ્યો સાથે બેલેન્સ સરળ બનાવો.';

  @override
  String get splitErrSelectHandler => 'ચુકવણી હેન્ડલર પસંદ કરો.';

  @override
  String get splitLoggedExpensesUpper => 'નોંધાયેલા ખર્ચ';

  @override
  String splitRecordedSettlementOf(String amount) {
    return '$amount ની પતાવટ રેકોર્ડ થઈ.';
  }

  @override
  String get splitSharesAllocationsUpper => 'હિસ્સાની ફાળવણી';

  @override
  String get splitCreatorAdmin => 'નિર્માતા અને એડમિન';

  @override
  String get splitHintFamilyCouple => 'દા.ત. પરિવાર, યુગલ, રૂમમેટ્સ';

  @override
  String get splitPairCombineNameOptional => 'પેયર / કમ્બાઇન નામ (વૈકલ્પિક)';

  @override
  String splitTypeLabel(String type) {
    return '$type વિભાજન';
  }

  @override
  String splitMembersCount(int count) {
    return '$count સભ્યો';
  }

  @override
  String get splitSortName => 'નામ';

  @override
  String get splitErrPasswordsMismatch => 'પાસવર્ડ મેળ ખાતા નથી.';

  @override
  String splitTicketCreated(String title) {
    return 'સ્પ્લિટ ટિકિટ \'$title\' બનાવવામાં આવી.';
  }

  @override
  String splitPinnedCount(int count) {
    return 'પિન કરેલ ($count)';
  }

  @override
  String splitChargedPaidLine(String charged, String paid) {
    return 'ચાર્જ $charged, ચૂકવેલ $paid';
  }

  @override
  String get splitSavePairCombine => 'પેયર / કમ્બાઇન સાચવો';

  @override
  String get splitTicketTitleHint => 'ટિકિટ શીર્ષક';

  @override
  String get splitNoActiveTicketsDesc =>
      'સાથીદારો સાથે ખર્ચ ટ્રૅક કરવા માટે નવી સ્પ્લિટ ટિકિટ બનાવો.';

  @override
  String get splitFillShareAmount => 'હિસ્સાની રકમ ભરો';

  @override
  String get splitErrSelect2Members => 'જોડવા માટે 2 અથવા વધુ સભ્યો પસંદ કરો.';

  @override
  String get splitSettlementRemoved => 'પતાવટ દૂર કરાઈ.';

  @override
  String get splitMakeAdmin => 'એડમિન બનાવો';

  @override
  String get splitInviteMemberTitle => 'સ્પ્લિટમાં સભ્યને આમંત્રિત કરો';

  @override
  String get splitHintRahulSharma => 'દા.ત. રાહુલ શર્મા';

  @override
  String get splitCopyStatementSummary => 'સ્ટેટમેન્ટ સારાંશ કૉપિ કરો';

  @override
  String get splitExpenseAdded => 'ખર્ચ ઉમેરવામાં આવ્યો.';

  @override
  String get splitExpenseRemoved => 'ખર્ચ દૂર કરાયો.';

  @override
  String get splitNoExpensesRecordedYet => 'હજુ સુધી કોઈ ખર્ચ રેકોર્ડ થયો નથી';

  @override
  String splitCurrencyGroupUpper(String currency) {
    return '$currency જૂથ';
  }

  @override
  String get splitHintMin4Chars => 'ઓછામાં ઓછા 4 અક્ષરો દાખલ કરો';

  @override
  String get splitPinToTop => 'ટોચ પર પિન કરો';

  @override
  String get splitAllAllocationsMatch =>
      'બધી ફાળવણી કુલ સાથે સંપૂર્ણ રીતે મેળ ખાય છે!';

  @override
  String get splitTicketTitleUpper => 'ટિકિટ શીર્ષક';

  @override
  String get splitSelectAccountBody =>
      'સ્પ્લિટ ખર્ચ લોડ અને મેનેજ કરવા માટે ટોચના બારમાં સક્રિય ખાતું પસંદ કરો.';

  @override
  String get splitNoExpensesDesc =>
      'આ સ્પ્લિટ ટિકિટમાં ડિનર, મુસાફરી ખર્ચ અથવા ટીમ બિલ રેકોર્ડ કરવા માટે \"+ ખર્ચ ઉમેરો\" પર ક્લિક કરો.';

  @override
  String get splitSettle => 'પતાવટ કરો';

  @override
  String get splitErrEnterTicketTitle => 'કૃપા કરીને ટિકિટ શીર્ષક દાખલ કરો.';

  @override
  String get splitNormalDownload => 'સામાન્ય ડાઉનલોડ';

  @override
  String get splitMemberNameOptionalUpper => 'સભ્યનું નામ (વૈકલ્પિક)';

  @override
  String get splitPermEditDesc => 'ખર્ચ રેકોર્ડ અને ઉમેરી શકે છે';

  @override
  String get splitPreparing => 'તૈયાર થઈ રહ્યું છે...';

  @override
  String get splitShareWhatsApp => 'WhatsApp દ્વારા શેર કરો';

  @override
  String get splitErrFailedAddExpense => 'ખર્ચ ઉમેરવામાં નિષ્ફળ.';

  @override
  String get splitHintGoaTrip => 'દા.ત. ગોવા ટ્રિપ, ઓફિસ લંચ સ્પ્લિટ';

  @override
  String get splitFailedLoadTickets => 'સ્પ્લિટ ટિકિટો લોડ કરવામાં નિષ્ફળ.';

  @override
  String get splitPairCombineMembersTitle => 'સભ્યોને પેયર / કમ્બાઇન કરો';

  @override
  String splitCappedAtDebt(String debt) {
    return 'દેવાદારના ચોખ્ખા બાકી દેવા ($debt) પર મર્યાદિત';
  }

  @override
  String get splitMemberPermsUpdated => 'સભ્યની પરવાનગીઓ અપડેટ થઈ.';

  @override
  String get splitFilterSortTooltip => 'ફિલ્ટર અને સૉર્ટ';

  @override
  String get splitEditExpenseTitle => 'ખર્ચ સંપાદિત કરો';

  @override
  String get splitHintDinnerUber => 'દા.ત. ડિનર, ઉબેર, ફ્લાઇટ ટિકિટ';

  @override
  String get splitNoSettlementsYet => 'હજુ સુધી કોઈ પતાવટ રેકોર્ડ થઈ નથી';

  @override
  String get splitAcceptAndJoin => 'સ્વીકારો અને જોડાઓ';

  @override
  String get splitExpenseUpdated => 'ખર્ચ અપડેટ થયો.';

  @override
  String splitActiveParenCount(int count) {
    return 'સક્રિય ($count)';
  }

  @override
  String get splitNoActiveTickets => 'કોઈ સક્રિય સ્પ્લિટ ટિકિટ નથી';

  @override
  String get splitErrEnterValidAmount => 'માન્ય રકમ દાખલ કરો.';

  @override
  String get splitNewTicket => 'નવી સ્પ્લિટ ટિકિટ';

  @override
  String get splitShareAllocationsUpper => 'હિસ્સાની ફાળવણી';

  @override
  String get splitJoined => 'જોડાયેલ';

  @override
  String get splitPasswordProtectedSub =>
      'તમારા બ્રાઉઝરમાં સ્થાનિક રીતે એન્ક્રિપ્ટ કરો. ખોલવા માટે આ પાસવર્ડ જરૂરી છે.';

  @override
  String get splitSortedByPrefix => 'સૉર્ટ કરેલ: ';

  @override
  String get splitTitle => 'સ્પ્લિટવાઇઝ અને કલેક્ટ';

  @override
  String splitInvitationResentTo(String email) {
    return '$email ને આમંત્રણ ફરી મોકલવામાં આવ્યું.';
  }

  @override
  String get splitPairCombineDesc =>
      'એક વ્યક્તિ 2+ સભ્યોની ચુકવણી સંભાળે છે; અંતિમ વિભાજન તેમની વચ્ચે સમાન રીતે વહેંચાય છે.';

  @override
  String get splitTicketDeleted => 'ટિકિટ કાઢી નાખવામાં આવી.';

  @override
  String get splitTicketUpdated => 'ટિકિટ અપડેટ થઈ.';

  @override
  String splitPaidBy(String name) {
    return '$name દ્વારા ચૂકવેલ';
  }

  @override
  String get splitFilterExpensesHint => 'ખર્ચ ફિલ્ટર કરો...';

  @override
  String get splitViewOnly => 'ફક્ત જુઓ';

  @override
  String get splitSendInvitation => 'આમંત્રણ મોકલો';

  @override
  String splitErrExceedsDebt(String debt) {
    return 'રકમ બાકી દેવા ($debt) કરતાં વધુ ન હોઈ શકે.';
  }

  @override
  String get splitMemberShareUpper => 'સભ્યનો હિસ્સો';

  @override
  String get splitErrUpdateExpense => 'ખર્ચ અપડેટ કરી શકાયો નથી.';

  @override
  String splitAcceptedInviteFor(String name) {
    return '$name માટે આમંત્રણ સ્વીકાર્યું.';
  }

  @override
  String get splitErrRecordSettlement =>
      'પતાવટ રેકોર્ડ કરી શકાઈ નથી. કૃપા કરીને ફરી પ્રયાસ કરો.';

  @override
  String splitDeclinedCount(int count) {
    return 'નકાર્યું ($count)';
  }

  @override
  String get splitRecordExpenseTitle => 'ખર્ચ રેકોર્ડ કરો';

  @override
  String get splitEquallyBtn => 'સમાન વિભાજિત કરો';

  @override
  String get splitAcceptOnBehalf => 'વતી સ્વીકારો';

  @override
  String get splitAddExpenseBtn => 'ખર્ચ ઉમેરો';

  @override
  String get splitNormalDownloadSub => 'મૂળ દસ્તાવેજ ડાઉનલોડ કરો.';

  @override
  String get splitStrictlyBnxmail => 'ફક્ત @bnxmail.com';

  @override
  String get splitHintParticipantJohn => 'સહભાગીનું નામ (દા.ત. જોન ડો)';

  @override
  String get splitErrSelectWhoPaid => 'કોણે ચૂકવ્યું તે પસંદ કરો.';

  @override
  String splitDeclinedTitle(String title) {
    return '\"$title\" નકાર્યું.';
  }

  @override
  String get splitRecordSettlement => 'પતાવટ રેકોર્ડ કરો';

  @override
  String get splitMemberEmailUpper =>
      'સભ્યનું ઇમેઇલ સરનામું (@BNXMAIL.COM ફરજિયાત)';

  @override
  String get splitErrValidAmountGtZero => '₹0 થી વધુ માન્ય રકમ દાખલ કરો.';

  @override
  String get splitCustomizeSharesBtn => 'હિસ્સા કસ્ટમાઇઝ કરો';

  @override
  String get splitSimplifiedDebtsUpper => 'સરળ કરેલ દેવાં';

  @override
  String get splitSetPasswordUpper => 'પાસવર્ડ સેટ કરો *';

  @override
  String get splitOnlyBnxAllowed =>
      'ફક્ત @bnxmail.com ઇમેઇલ સરનામાંની મંજૂરી છે.';

  @override
  String splitSettledCount(int count) {
    return 'પતાવટ ($count)';
  }

  @override
  String get splitAmountInrLabel => 'રકમ (₹)';

  @override
  String get splitGroupCurrencyUpper => 'જૂથ ચલણ';

  @override
  String get splitErrDownloadPdf => 'PDF ડાઉનલોડ કરવામાં નિષ્ફળ.';

  @override
  String get splitConfirmPasswordUpper => 'પાસવર્ડની પુષ્ટિ કરો *';

  @override
  String get splitInviteMemberBtn => '+ સભ્યને આમંત્રિત કરો';

  @override
  String get splitPairCombine => 'પેયર / કમ્બાઇન';

  @override
  String get splitResendInvite => 'આમંત્રણ ફરી મોકલો';

  @override
  String splitTotalWithDate(String amount, Object date) {
    return 'કુલ: $amount • $date';
  }

  @override
  String get splitErrEnterBothNameEmail =>
      'સહભાગીનું નામ અને @bnxmail.com ઇમેઇલ બંને દાખલ કરો.';

  @override
  String get splitAllSettledForExpense =>
      'આ ખર્ચ માટે તમામ બેલેન્સ પતાવટ થઈ ગયા છે';

  @override
  String get splitErrSettlementPositive =>
      '₹0 થી વધુ માન્ય પતાવટ રકમ દાખલ કરો.';

  @override
  String get splitSelectMembersFirst => 'પહેલા સભ્યો પસંદ કરો';

  @override
  String get splitErrEnterDesc => 'વર્ણન દાખલ કરો.';

  @override
  String splitMembersBalancesCount(int count) {
    return 'સભ્યો અને બેલેન્સ ($count)';
  }

  @override
  String splitRequestRole(String role) {
    return 'સ્પ્લિટ વિનંતી: $role';
  }

  @override
  String get splitSecureDownload => 'સુરક્ષિત ડાઉનલોડ';

  @override
  String get splitShareStatement => 'સ્ટેટમેન્ટ શેર કરો';

  @override
  String get splitCustomSettlementSub =>
      'ચોક્કસ ખરીદી સાથે જોડાયેલ દેવાની પતાવટ કરો';

  @override
  String get splitOptionalDetails => 'વૈકલ્પિક વિગતો';

  @override
  String get splitMemberSingular => 'સભ્ય';

  @override
  String get splitSelect2MoreMembers =>
      'જોડવા માટે 2 અથવા વધુ સભ્યો પસંદ કરો *';

  @override
  String splitAllBalancesSimplified(int count) {
    return '$count ખર્ચ માટે તમામ બેલેન્સ સરળ કરાયા';
  }

  @override
  String get splitPermAdminDesc => 'સંપૂર્ણ એડમિન ઍક્સેસ અને નિયંત્રણો';

  @override
  String get splitSplittingProtocol => 'વિભાજન પદ્ધતિ';

  @override
  String splitRemainingToAllocate(String amount) {
    return 'ફાળવવાનું બાકી: ₹$amount';
  }

  @override
  String get splitShareEmail => 'ઇમેઇલ દ્વારા શેર કરો';

  @override
  String get splitOwnerAdmin => 'માલિક અને એડમિન';

  @override
  String get splitAddParticipantFirst =>
      'ખર્ચ રેકોર્ડ કરતા પહેલા આ ટિકિટમાં એક સહભાગી ઉમેરો.';

  @override
  String get splitErrEnterExpenseDesc => 'ખર્ચનું વર્ણન દાખલ કરો.';

  @override
  String get splitPasswordProtectedDownload => 'પાસવર્ડ સુરક્ષિત ડાઉનલોડ';

  @override
  String get splitStatus => 'સ્થિતિ';

  @override
  String get splitTotalGroupOutlayUpper => 'કુલ જૂથ ખર્ચ';

  @override
  String get splitErrCreateTicket =>
      'સ્પ્લિટ ટિકિટ બનાવવામાં નિષ્ફળ. કૃપા કરીને ફરી પ્રયાસ કરો.';

  @override
  String get splitLogExpense => 'ખર્ચ નોંધો';

  @override
  String get splitSettlementRecorded => 'પતાવટ રેકોર્ડ થઈ.';

  @override
  String get splitStatementCopied =>
      'સ્ટેટમેન્ટ સારાંશ ક્લિપબોર્ડ પર કૉપિ થયો!';

  @override
  String get splitMoreSharingOptions => 'વધુ શેરિંગ વિકલ્પો';

  @override
  String get splitParticipantAlreadyAdded => 'સહભાગી પહેલેથી જ ઉમેરાયેલ છે.';

  @override
  String splitGroupsCount(int count) {
    return '$count જૂથો';
  }

  @override
  String get splitReset => 'રીસેટ';

  @override
  String get splitAesNote =>
      'AES-256 વડે સ્થાનિક રીતે એન્ક્રિપ્ટ થયેલ. પાસવર્ડ ક્યારેય કોઈ સર્વર પર મોકલવામાં આવતા નથી.';

  @override
  String get splitCustomPay => 'કસ્ટમ પે';

  @override
  String get splitAdminCreatorUpper => 'એડમિન / નિર્માતા';

  @override
  String get splitOutstandingDebtUpper => 'બાકી દેવું';

  @override
  String get splitDownloadDocument => 'દસ્તાવેજ ડાઉનલોડ કરો';

  @override
  String get splitEqualSplit => 'સમાન વિભાજન';

  @override
  String get splitCreateTicketBtn => 'ટિકિટ બનાવો';

  @override
  String get splitUploadReceiptPrompt =>
      'ઇન્વોઇસ / રસીદની નકલ અપલોડ કરવા ક્લિક કરો';

  @override
  String get splitSettlementAmountUpper => 'પતાવટની રકમ (₹)';

  @override
  String get splitNoExpensesFound => 'કોઈ ખર્ચ મળ્યો નથી';

  @override
  String get splitAttachExpensesUpper => 'તમારા ખર્ચ જોડો';

  @override
  String get splitNoDescProvided => 'કોઈ વર્ણન આપવામાં આવ્યું નથી.';

  @override
  String get splitErrTicketTitleRequired => 'ટિકિટ શીર્ષક જરૂરી છે.';

  @override
  String get splitMemberPlural => 'સભ્યો';

  @override
  String get splitYou => 'તમે';

  @override
  String splitOwes(String from, String to) {
    return '$from → $to ને આપવાના છે';
  }

  @override
  String get splitEditTicket => 'ટિકિટ સંપાદિત કરો';

  @override
  String get splitSortBy => 'સૉર્ટ કરો';

  @override
  String get splitHintReenterPass => 'પાસવર્ડ ફરી દાખલ કરો';

  @override
  String splitAllCount(int count) {
    return 'બધા ($count)';
  }

  @override
  String splitSessionsCount(int count) {
    return '$count સત્રો';
  }

  @override
  String get splitExpenseDescription => 'ખર્ચનું વર્ણન';

  @override
  String get splitDescriptionUpper => 'વર્ણન';

  @override
  String get splitEditAccess => 'સંપાદન ઍક્સેસ';

  @override
  String get reportTitle => 'નાણાકીય અહેવાલો';

  @override
  String get reportSubtitle =>
      'તમારા વ્યક્તિગત નાણાં, ખર્ચ, બચત, રોકાણો અને નાણાકીય જવાબદારીઓની સંપૂર્ણ માહિતી.';

  @override
  String get reportTotalExpenses => 'કુલ ખર્ચ';

  @override
  String get reportNetSavings => 'ચોખ્ખી બચત';

  @override
  String get reportNetSavingsUpper => 'ચોખ્ખી બચત';

  @override
  String get reportAllReports => 'બધા અહેવાલો';

  @override
  String get reportCatIncomeExpenses => 'આવક અને ખર્ચ';

  @override
  String get reportCatFinancialPlanning => 'નાણાકીય આયોજન';

  @override
  String get reportCatInvestments => 'રોકાણો';

  @override
  String get reportCatTaxDeductions => 'કર અને કપાત';

  @override
  String get reportCatPaymentsTransactions => 'ચુકવણી અને વ્યવહારો';

  @override
  String get reportCatPurchasesLoyalty => 'ખરીદી અને લોયલ્ટી';

  @override
  String get reportCatRenewalsBills => 'રિન્યુઅલ અને બિલ';

  @override
  String get reportViewReportArrow => 'અહેવાલ જુઓ →';

  @override
  String get reportIncomeStatementTitle => 'આવક નિવેદન';

  @override
  String get reportIncomeStatementDesc =>
      'સ્રોત, શ્રેણી, તારીખ, ચુકવણી પદ્ધતિ અને રકમ સાથે વિગતવાર આવક રેકોર્ડ્સ.';

  @override
  String get reportExpenseStatementTitle => 'ખર્ચ નિવેદન';

  @override
  String get reportExpenseStatementDesc =>
      'સ્રોત, શ્રેણી, તારીખ, ચુકવણી પદ્ધતિ અને રકમ સાથે વિગતવાર ખર્ચ રેકોર્ડ્સ.';

  @override
  String get reportIncomeVsExpenseTitle => 'આવક વિરુદ્ધ ખર્ચ';

  @override
  String get reportIncomeVsExpenseDesc =>
      'કુલ આવક, કુલ ખર્ચ અને બાકીની બચતની તુલના કરો.';

  @override
  String get reportCategoryExpensesTitle => 'શ્રેણી મુજબ ખર્ચ';

  @override
  String get reportCategoryExpensesDesc =>
      'શ્રેણી મુજબ જૂથબદ્ધ ખર્ચનું વિશ્લેષણ કરો.';

  @override
  String get reportIncomeSourceTitle => 'આવક સ્રોત વિશ્લેષણ';

  @override
  String get reportIncomeSourceDesc =>
      'વિવિધ આવકના સ્રોતોમાંથી થતી આવકનું વિશ્లేષણ કરો.';

  @override
  String get reportAccountBalanceTitle => 'ખાતા બેલેન્સ અહેવાલ';

  @override
  String get reportAccountBalanceDesc =>
      'ખાતા મુજબનું બેલેન્સ અને કુલ ઉપલબ્ધ બેલેન્સ દર્શાવો.';

  @override
  String get reportBudgetVsActualTitle => 'બજેટ વિરુદ્ધ વાસ્તવિક';

  @override
  String get reportBudgetVsActualDesc =>
      'ફાળવેલ બજેટની વાસ્તવિક ખર્ચ અને બાકી બજેટ સાથે તુલના કરો.';

  @override
  String get reportSavingsReportTitle => 'બચત અહેવાલ';

  @override
  String get reportSavingsReportDesc =>
      'આવક, ખર્ચ, ચોખ્ખી બચત અને બચતના વલણોનું વિશ્લેષણ કરો.';

  @override
  String get reportGoalsReportTitle => 'નાણાકીય લક્ષ્યો અહેવાલ';

  @override
  String get reportGoalsReportDesc =>
      'લક્ષ્ય રકમ, બચાવેલ રકમ, બાકી રકમ અને પૂર્ણતાની પ્રગતિ દર્શાવો.';

  @override
  String get reportNetWorthReportTitle => 'ચોખ્ખી સંપત્તિ અહેવાલ';

  @override
  String get reportNetWorthReportDesc =>
      'સંપત્તિ, જવાબદારીઓ અને ગણતરી કરેલ ચોખ્ખી સંપત્તિ દર્શાવો.';

  @override
  String get reportInvestmentPortfolioDesc =>
      'રોકાણ હોલ્ડિંગ્સ, રોકાણ કરેલ રકમ અને વર્તમાન મૂલ્ય દર્શાવો.';

  @override
  String get reportInvestmentPerfTitle => 'રોકાણ કામગીરી';

  @override
  String get reportInvestmentPerfDesc =>
      'રોકાણ નફો, નુકસાન, વળતર અને ઐતિહાસિક કામગીરી દર્શાવો.';

  @override
  String get reportTaxDeductionsTitle => 'કર અને કપાત અહેવાલ';

  @override
  String get reportTaxDeductionsDesc =>
      'કુલ વાર્ષિક આવક, કર વ્યવસ્થા, પાત્ર કપાત, કરપાત્ર આવક અને અંદાજિત કર દર્શાવો.';

  @override
  String get reportTdsTaxTitle => 'TDS અને કર ચુકવણી અહેવાલ';

  @override
  String get reportTdsTaxDesc =>
      'TDS, એડવાન્સ ટેક્સ, સ્વ-આકારણી કર, ચૂકવેલ કુલ કર, બાકી રકમ અને સંભવિત રિફંડ દર્શાવો.';

  @override
  String get reportTransactionStatementTitle => 'વ્યવહાર નિવેદન';

  @override
  String get reportTransactionStatementDesc =>
      'વિગતવાર વ્યવહાર રેકોર્ડ્સ અને ચુકવણીની માહિતી દર્શાવો.';

  @override
  String get reportReceivablesTitle => 'લેણાં અહેવાલ';

  @override
  String get reportReceivablesDesc =>
      'મેળવવાની રકમ, મળેલી રકમ અને બાકી બેલેન્સ દર્શાવો.';

  @override
  String get reportPayablesTitle => 'ચૂકવવાપાત્ર અહેવાલ';

  @override
  String get reportPayablesDesc =>
      'ચૂકવવાની રકમ, ચૂકવેલ રકમ અને બાકી બેલેન્સ દર્શાવો.';

  @override
  String get reportPersonalLendingTitle => 'વ્યક્તિગત ધિરાણ નિવેદન';

  @override
  String get reportPersonalLendingDesc =>
      'વ્યક્તિગત ધિરાણ, ઉધાર, ચુકવણી અને બાકી બેલેન્સ દર્શાવો.';

  @override
  String get reportSplitCollectTitle => 'સ્પ્લિટ અને કલેક્ટ અહેવાલ';

  @override
  String get reportSplitCollectDesc =>
      'વહેંચાયેલ ખર્ચ, સહભાગી યોગદાન, એકત્રિત રકમ અને બાકી પતાવટ દર્શાવો.';

  @override
  String get reportPurchaseHistoryTitle => 'ખરીદી ઇતિહાસ';

  @override
  String get reportPurchaseHistoryDesc =>
      'ખરીદી રેકોર્ડ્સ, સ્ટોર વિગતો, ઇન્વોઇસ માહિતી અને ખરીદી રકમ દર્શાવો.';

  @override
  String get reportLoyaltyPointsTitle => 'લોયલ્ટી પોઇન્ટ્સ અહેવાલ';

  @override
  String get reportLoyaltyPointsDesc =>
      'મેળવેલ, વપરાયેલ અને ઉપલબ્ધ લોયલ્ટી પોઇન્ટ્સ દર્શાવો.';

  @override
  String get reportRenewalStatusTitle => 'રિન્યુઅલ સ્થિતિ અહેવાલ';

  @override
  String get reportRenewalStatusDesc =>
      'સક્રિય, ટૂંક સમયમાં સમાપ્ત થનાર અને સમાપ્ત થયેલ રિન્યુઅલ રેકોર્ડ્સ દર્શાવો.';

  @override
  String get reportUpcomingRenewalTitle => 'આગામી રિન્યુઅલ ખર્ચ';

  @override
  String get reportUpcomingRenewalDesc =>
      'આગામી રિન્યુઅલ, તારીખો અને અપેક્ષિત ખર્ચ દર્શાવો.';

  @override
  String get reportBillsScheduledTitle => 'બિલ અને નિર્ધારિત ચુકવણીઓ';

  @override
  String get reportBillsScheduledDesc =>
      'આગામી બિલ, નિર્ધારિત ચુકવણી, પૂર્ણ ચુકવણી અને બાકી રકમ દર્શાવો.';

  @override
  String get reportFinanceAnalytics => 'ફાઇનાન્સ એનાલિટિક્સ';

  @override
  String get reportIncomeVsExpenseComp => 'આવક વિરુદ્ધ ખર્ચ તુલના';

  @override
  String get reportIncomeAndExpensesOpt => 'આવક અને ખર્ચ';

  @override
  String get reportIncomeOnlyOpt => 'માત્ર આવક';

  @override
  String get reportExpensesOnlyOpt => 'માત્ર ખર્ચ';

  @override
  String get reportInteractiveAnalytics => 'ઇન્ટરેક્ટિવ એનાલિટિક્સ';

  @override
  String get reportCategoryBreakdown => 'શ્રેણી વિભાજન';

  @override
  String get reportMonthlySavingsGrowth => 'માસિક બચત વૃદ્ધિ';

  @override
  String get reportNoExpenseCats => 'હજુ સુધી કોઈ ખર્ચ શ્રેણી નોંધાઈ નથી.';

  @override
  String get reportNoCatEntriesYear =>
      'પસંદ કરેલ વર્ષ માટે કોઈ શ્રેણી નોંધ નથી.';

  @override
  String get reportNoMonthlyRecordsYear =>
      'પસંદ કરેલ વર્ષ માટે કોઈ માસિક આવક કે ખર્ચ રેકોર્ડ મળ્યો નથી.';

  @override
  String get reportReportsEngine => 'રિપોર્ટ્સ એન્જિન';

  @override
  String get reportMonthlyReport => 'માસિક અહેવાલ';

  @override
  String get reportQuarterlyReport => 'ત્રિમાસિક અહેવાલ';

  @override
  String get reportAnnualReport => 'વાર્ષિક અહેવાલ';

  @override
  String get reportMonthlyStmtSummary => 'માસિક નિવેદન સારાંશ';

  @override
  String get reportQuarterlyStmtSummary => 'ત્રિમાસિક નિવેદન સારાંશ';

  @override
  String get reportAnnualStmtSummary => 'વાર્ષિક નિવેદન સારાંશ';

  @override
  String get reportGeneratedDynamic => 'CLIKS Books દ્વારા જનરેટ થયેલ';

  @override
  String get reportIncomeSummaryUpper => 'આવક સારાંશ';

  @override
  String get reportExpenseSummaryUpper => 'ખર્ચ સારાંશ';

  @override
  String get reportSavingsSummaryUpper => 'બચત સારાંશ';

  @override
  String get reportBudgetSummaryUpper => 'બજેટ સારાંશ';

  @override
  String get reportNoTxnHistory =>
      'પસંદ કરેલ સમયગાળા માટે કોઈ વ્યવહાર ઇતિહાસ મળ્યો નથી.';

  @override
  String get reportExportCsv => 'CSV નિકાસ';

  @override
  String get reportExportExcel => 'Excel નિકાસ';

  @override
  String get reportExportPdf => 'PDF નિકાસ';

  @override
  String get reportExportPdfPrint => 'PDF નિકાસ / પ્રિન્ટ';

  @override
  String get reportPrint => 'પ્રિન્ટ';

  @override
  String get reportLocalPreviewNote =>
      'CLIKS Books રેકોર્ડ્સમાંથી સ્થાનિક રીતે જનરેટ (માત્ર પૂર્વાવલોકન).';

  @override
  String get reportCopySummary => 'સારાંશ કૉપિ કરો';

  @override
  String reportSummaryCopied(String mode) {
    return '$mode સારાંશ ક્લિપબોર્ડ પર કૉપિ થયો.';
  }

  @override
  String reportExportedFeedback(String format, String title) {
    return '$title નિકાસ થયું ($format).';
  }

  @override
  String reportStmtCsvExported(String period) {
    return '$period CSV નિકાસ થયું.';
  }

  @override
  String reportStmtExcelExported(String period) {
    return '$period Excel નિકાસ થયું.';
  }

  @override
  String reportMonthlyStatementTitle(String period) {
    return 'માસિક નિવેદન ($period)';
  }

  @override
  String reportMonthlyStatementDesc(String period) {
    return '$period માટે માસિક નાણાકીય નિવેદન.';
  }

  @override
  String get reportCsvBooksStatement => 'CLIKS Books નિવેદન';

  @override
  String get reportCsvIncomeSummary => 'આવક સારાંશ';

  @override
  String get reportCsvExpenseSummary => 'ખર્ચ સારાંશ';

  @override
  String get reportCsvSavingsSummary => 'બચત સારાંશ';

  @override
  String get reportCsvBudgetSummary => 'બજેટ સારાંશ';

  @override
  String get reportCsvColTitle => 'શીર્ષક';

  @override
  String get reportCsvColPaymentMode => 'ચુકવણી મોડ';

  @override
  String get reportCsvColAmountInr => 'રકમ (INR)';

  @override
  String get reportCardStock => 'સ્ટોક';

  @override
  String get reportCardTotalItems => 'કુલ વસ્તુઓ';

  @override
  String get reportCardTotalValue => 'કુલ મૂલ્ય';

  @override
  String get reportCardLowStock => 'ઓછો સ્ટોક';

  @override
  String reportCardLowStockItems(int count) {
    return '$count વસ્તુઓ';
  }

  @override
  String get reportCardPeople => 'લોકો';

  @override
  String get reportCardTotalContacts => 'કુલ સંપર્કો';

  @override
  String get reportCardToReceive => 'લેવાનું';

  @override
  String get reportCardToPay => 'ચૂકવવાનું';

  @override
  String get reportCardFinance => 'નાણાં';

  @override
  String get reportCardTracking => 'ટ્રેકિંગ';

  @override
  String get reportCardActive => 'સક્રિય';

  @override
  String get reportCardUpdates => 'અપડેટ્સ';

  @override
  String get reportCardRealtime => 'રીઅલ-ટાઇમ';

  @override
  String get reportCardFinancialContacts => 'નાણાકીય સંપર્કો';

  @override
  String get reportCardBankers => 'બેંકર્સ';

  @override
  String get reportCardAdvisors => 'સલાહકારો';

  @override
  String get reportCardAuditors => 'ઓડિટર્સ';

  @override
  String get reportViewDetails => 'વિગતો જુઓ';

  @override
  String get reportPdfFinancialOverview => 'નાણાકીય ઝાંખી';

  @override
  String get reportPdfMetric => 'માપદંડ';

  @override
  String get reportPdfValue => 'મૂલ્ય';

  @override
  String get reportPdfIncomeEntries => 'આવક નોંધો';

  @override
  String get reportPdfExpenseEntries => 'ખર્ચ નોંધો';

  @override
  String get reportPdfRecentIncome => 'તાજેતરના આવક રેકોર્ડ્સ';

  @override
  String get reportPdfRecentExpense => 'તાજેતરના ખર્ચ રેકોર્ડ્સ';

  @override
  String get reportPdfSource => 'સ્રોત';

  @override
  String get reportPdfCategory => 'શ્રેણી';

  @override
  String get reportPdfMode => 'મોડ';

  @override
  String get reportPdfDescription => 'વર્ણન';

  @override
  String get reportAllCategories => 'બધી શ્રેણીઓ';

  @override
  String get reportAllSources => 'બધા સ્રોતો';

  @override
  String get reportAllStatuses => 'બધી સ્થિતિઓ';

  @override
  String get reportAllRecords => 'બધા રેકોર્ડ્સ';

  @override
  String get reportStatusUpcoming => 'આગામી';

  @override
  String get reportStatusCompleted => 'પૂર્ણ';

  @override
  String get reportStatusOverdue => 'મુદત વીતેલ';

  @override
  String get reportStatusExpiringSoon => 'ટૂંકમાં સમાપ્ત';

  @override
  String get reportStatusExpired => 'સમાપ્ત';

  @override
  String get reportAllDates => 'બધી તારીખો';

  @override
  String get reportStart => 'શરૂઆત';

  @override
  String get reportEnd => 'અંત';

  @override
  String get reportAllFinancialYears => 'બધા નાણાકીય વર્ષો';

  @override
  String get reportAllRegimes => 'બધી વ્યવસ્થાઓ';

  @override
  String get reportNewRegime => 'નવી વ્યવસ્થા';

  @override
  String get reportOldRegime => 'જૂની વ્યવસ્થા';

  @override
  String get reportDatePlaceholder => 'દિ-મ-વર્ષ';

  @override
  String get reportPeriod => 'સમયગાળો';

  @override
  String get reportTo => 'થી';

  @override
  String get reportVisualizationView => 'વિઝ્યુઅલાઇઝેશન વ્યૂ';

  @override
  String get reportTabularView => 'કોષ્ટક વ્યૂ';

  @override
  String get reportIntegratedGraphView => 'સંકલિત ગ્રાફ વ્યૂ';

  @override
  String get reportDualSplitView => 'ડ્યુઅલ સ્પ્લિટ વ્યૂ';

  @override
  String get reportTotalRecordsColon => 'કુલ રેકોર્ડ્સ:';

  @override
  String get reportTotalIncomeColon => 'કુલ આવક:';

  @override
  String get reportTotalExpensesColon => 'કુલ ખર્ચ:';

  @override
  String get reportCategoriesColon => 'શ્રેણીઓ:';

  @override
  String get reportSourcesColon => 'સ્રોતો:';

  @override
  String get reportTotalAccountsColon => 'કુલ ખાતાઓ:';

  @override
  String get reportTotalAvailBalColon => 'કુલ ઉપલબ્ધ બેલેન્સ:';

  @override
  String get reportTotalProfitLossColon => 'કુલ નફો / નુકસાન:';

  @override
  String get reportOverallReturnColon => 'એકંદર વળતર:';

  @override
  String get reportTaxYearsColon => 'કર વર્ષો:';

  @override
  String get reportTotalEstTaxColon => 'કુલ અંદાજિત કર:';

  @override
  String get reportActiveColon => 'સક્રિય:';

  @override
  String get reportExpiringSoonColon => 'ટૂંકમાં સમાપ્ત:';

  @override
  String get reportExpiredColon => 'સમાપ્ત:';

  @override
  String get reportUpcomingRenewalsColon => 'આગામી રિન્યુઅલ:';

  @override
  String get reportExpectedRenewalCostColon => 'અપેક્ષિત રિન્યુઅલ ખર્ચ:';

  @override
  String get reportUpcomingColon => 'આગામી:';

  @override
  String get reportCompletedColon => 'પૂર્ણ:';

  @override
  String get reportOverdueColon => 'મુદત વીતેલ:';

  @override
  String get reportTotalTxnsColon => 'કુલ વ્યવહારો:';

  @override
  String get reportTotalVolumeColon => 'કુલ વોલ્યુમ:';

  @override
  String get reportTotalOutstandingColon => 'કુલ બાકી:';

  @override
  String get reportTotalObligationsColon => 'કુલ જવાબદારીઓ:';

  @override
  String get reportTotalOutPayablesColon => 'કુલ બાકી ચૂકવવાપાત્ર:';

  @override
  String get reportTotalLentColon => 'કુલ આપેલ ઉધાર:';

  @override
  String get reportTotalBorrowedColon => 'કુલ લીધેલ ઉધાર:';

  @override
  String get reportNetPositionColon => 'ચોખ્ખી સ્થિતિ:';

  @override
  String get reportTotalSharedColon => 'કુલ વહેંચાયેલ:';

  @override
  String get reportPendingSettlementsColon => 'બાકી પતાવટ:';

  @override
  String get reportNetSavingsColon => 'ચોખ્ખી બચત:';

  @override
  String reportPeriodLabel(String period) {
    return 'સમયગાળો: $period';
  }

  @override
  String get reportChartBar => 'બાર';

  @override
  String get reportChartLine => 'લાઇન';

  @override
  String get reportChartPie => 'પાઇ';

  @override
  String get reportAxisBalance => 'બેલેન્સ';

  @override
  String get reportAxisInvested => 'રોકાણ';

  @override
  String get reportAxisTaxableIncome => 'કરપાત્ર આવક';

  @override
  String get reportAxisExpectedCost => 'અપેક્ષિત ખર્ચ';

  @override
  String get reportAxisRenewals => 'રિન્યુઅલ';

  @override
  String get reportAxisVolume => 'વોલ્યુમ';

  @override
  String get reportAxisOutstanding => 'બાકી';

  @override
  String get reportAxisCollected => 'એકત્રિત';

  @override
  String get reportAxisCurrentValue => 'વર્તમાન મૂલ્ય';

  @override
  String get reportAxisEstimatedTax => 'અંદાજિત કર';

  @override
  String get reportAxisPending => 'બાકી';

  @override
  String get reportAxisAccountName => 'ખાતાનું નામ';

  @override
  String get reportAxisHolding => 'હોલ્ડિંગ';

  @override
  String get reportAxisRenewal => 'રિન્યુઅલ';

  @override
  String get reportAxisPerson => 'વ્યક્તિ';

  @override
  String get reportAxisLender => 'ધિરાણકર્તા / પ્રતિપક્ષ';

  @override
  String get reportAxisDirection => 'દિશા';

  @override
  String get reportAxisSplit => 'સ્પ્લિટ';

  @override
  String get reportAxisFinancialYear => 'નાણાકીય વર્ષ';

  @override
  String get reportAxisStatus => 'સ્થિતિ';

  @override
  String get reportNoData => 'કોઈ ડેટા નથી';

  @override
  String get reportNoRecordsPeriod =>
      'પસંદ કરેલ સમયગાળા માટે કોઈ રેકોર્ડ મળ્યો નથી.';

  @override
  String get reportNoExpenseRecords => 'કોઈ ખર્ચ રેકોર્ડ મળ્યો નથી.';

  @override
  String get reportAboutChart => 'આ ચાર્ટ વિશે';

  @override
  String get reportChartDescCategoryExp =>
      'દરેક ખર્ચ શ્રેણીમાં કુલ ખર્ચ જુઓ. પાઇ વિભાગો દરેક શ્રેણીનો હિસ્સો દર્શાવે છે.';

  @override
  String get reportChartDescIncomeSrc =>
      'દરેક સ્રોતમાંથી આવકની તુલના કરો અને કુલમાં દરેકનું યોગદાન જુઓ.';

  @override
  String get reportChartDescAccountBal =>
      'પસંદ કરેલ ખાતાઓમાં ઉપલબ્ધ બેલેન્સની તુલના કરો.';

  @override
  String get reportChartDescInvestment =>
      'દરેક હોલ્ડિંગના વર્તમાન મૂલ્ય સાથે રોકાણ કરેલ રકમની તુલના કરો.';

  @override
  String get reportChartDescTax =>
      'નાણાકીય વર્ષ અને પસંદ કરેલ વ્યવસ્થા મુજબ કરપાત્ર આવક અને અંદાજિત કરની તુલના કરો.';

  @override
  String get reportChartDescRenewalStatus =>
      'સક્રિય, ટૂંકમાં સમાપ્ત અને સમાપ્ત સ્થિતિ મુજબ રિન્યુઅલ ગણો.';

  @override
  String get reportChartDescUpcomingRenewal =>
      'પસંદ કરેલ સમયગાળામાં આગામી રિન્યુઅલના અપેક્ષિત ખર્ચની તુલના કરો.';

  @override
  String get reportChartDescBills =>
      'પસંદ કરેલ તારીખો માટે સ્થિતિ મુજબ નિર્ધારિત ચુકવણી રકમની તુલના કરો.';

  @override
  String get reportChartDescTxn =>
      'પસંદ કરેલ શ્રેણીઓ અને તારીખ શ્રેણી માટે મહિના મુજબ વ્યવહાર વોલ્યુમની સમીક્ષા કરો.';

  @override
  String get reportChartDescReceivables =>
      'સંપર્ક મુજબ તમને મળવાપાત્ર બાકી બેલેન્સની તુલના કરો.';

  @override
  String get reportChartDescPayables =>
      'ધિરાણકર્તાઓ અને અન્ય પક્ષોને તમારે ચૂકવવાના બાકી બેલેન્સની તુલના કરો.';

  @override
  String get reportChartDescLending =>
      'પસંદ કરેલ સમયગાળા અને સ્થિતિ માટે આપેલ અને લીધેલ કુલ રકમની તુલના કરો.';

  @override
  String get reportChartDescSplit =>
      'દરેક સ્પ્લિટ માટે એકત્રિત રકમ અને હજુ બાકી બેલેન્સની તુલના કરો.';

  @override
  String get reportChartDescExpenseStmt =>
      'માસિક કુલ પસંદ કરેલ શ્રેણીઓ અને તારીખ શ્રેણીમાં ખર્ચ દર્શાવે છે.';

  @override
  String get reportChartDescIncomeVsExp =>
      'દરેક મહિના માટે આવક અને ખર્ચની સાથે-સાથે તુલના કરો.';

  @override
  String get reportChartDescIncomeStmt =>
      'માસિક કુલ પસંદ કરેલ સ્રોતો અને તારીખ શ્રેણીમાંથી આવક દર્શાવે છે.';

  @override
  String get reportSegments => 'વિભાગો';

  @override
  String reportNotRepresented(String amount) {
    return 'દર્શાવેલ નથી (₹$amount)';
  }

  @override
  String get reportColEntries => 'નોંધો';

  @override
  String get reportColShare => 'હિસ્સો';

  @override
  String get reportColTotalSpent => 'કુલ ખર્ચ';

  @override
  String get reportColIncomeSource => 'આવક સ્રોત';

  @override
  String get reportColTotalIncome => 'કુલ આવક';

  @override
  String get reportColAccountName => 'ખાતાનું નામ';

  @override
  String get reportColAccountType => 'ખાતાનો પ્રકાર';

  @override
  String get reportColBalance => 'બેલેન્સ';

  @override
  String get reportColHolding => 'હોલ્ડિંગ';

  @override
  String get reportColInvested => 'રોકાણ';

  @override
  String get reportColCurrentValue => 'વર્તમાન મૂલ્ય';

  @override
  String get reportColProfitLoss => 'નફો / નુકસાન';

  @override
  String get reportColReturnPct => 'વળતર %';

  @override
  String get reportColFinancialYear => 'નાણાકીય વર્ષ';

  @override
  String get reportColRegime => 'વ્યવસ્થા';

  @override
  String get reportColGrossIncome => 'કુલ આવક';

  @override
  String get reportColEligibleDeductions => 'પાત્ર કપાત';

  @override
  String get reportColTaxableIncome => 'કરપાત્ર આવક';

  @override
  String get reportColRenewalName => 'રિન્યુઅલ નામ';

  @override
  String get reportColExpiryDate => 'સમાપ્તિ તારીખ';

  @override
  String get reportColStatus => 'સ્થિતિ';

  @override
  String get reportColRenewal => 'રિન્યુઅલ';

  @override
  String get reportColRenewalDate => 'રિન્યુઅલ તારીખ';

  @override
  String get reportColBillingCycle => 'બિલિંગ ચક્ર';

  @override
  String get reportColExpectedCost => 'અપેક્ષિત ખર્ચ';

  @override
  String get reportColBillPayment => 'બિલ / ચુકવણી';

  @override
  String get reportColDueDate => 'નિયત તારીખ';

  @override
  String get reportColDescription => 'વર્ણન';

  @override
  String get reportColType => 'પ્રકાર';

  @override
  String get reportColPerson => 'વ્યક્તિ';

  @override
  String get reportColToReceive => 'લેવાનું';

  @override
  String get reportColReceived => 'મળેલ';

  @override
  String get reportColOutstanding => 'બાકી';

  @override
  String get reportColLenderCounterparty => 'ધિરાણકર્તા / પ્રતિપક્ષ';

  @override
  String get reportColTotalPayable => 'કુલ ચૂકવવાપાત્ર';

  @override
  String get reportColPaid => 'ચૂકવેલ';

  @override
  String get reportColDirection => 'દિશા';

  @override
  String get reportColGroupExpense => 'જૂથ / ખર્ચ';

  @override
  String get reportColTotalShared => 'કુલ વહેંચાયેલ';

  @override
  String get reportColCollected => 'એકત્રિત';

  @override
  String get reportColPending => 'બાકી';

  @override
  String get reportColPeriod => 'સમયગાળો';

  @override
  String get reportColIncome => 'આવક';

  @override
  String get reportColExpenses => 'ખર્ચ';

  @override
  String get reportColRemainingSavings => 'બાકી બચત';

  @override
  String get reportColDescPayee => 'વર્ણન / મેળવનાર';

  @override
  String get reportColPaymentMethod => 'ચુકવણી પદ્ધતિ';

  @override
  String get reportColSource => 'સ્રોત';

  @override
  String get falcTitle => 'Falc';

  @override
  String get falcSubtitle =>
      'તમારા વ્યક્તિગત નાણાંની ગણતરી કરો, તુલना કરો અને આયોજન કરો.';

  @override
  String get falcSearchHint => 'કેલ્ક્યુલેટર શોધો...';

  @override
  String get falcFilterByCategory => 'શ્રેણી મુજબ ફિલ્టర్ કરો';

  @override
  String get falcAllCalculators => 'બધા કેલ્ક્યુલેટર';

  @override
  String get falcNoCalculatorsFound => 'કોઈ કેલ્ક્યુલેટર મળ્યા નથી';

  @override
  String get falcCalculate => 'ગણતરી કરો';

  @override
  String get falcCatLoanDebt => 'લોન અને દેવું';

  @override
  String get falcCatSavingsInvestment => 'બચત અને રોકાણ';

  @override
  String get falcCatTaxSalary => 'કર અને પગાર';

  @override
  String get falcCatFinancialPlanning => 'નાણાકીય આયોજન';

  @override
  String get falcCatDailyFinance => 'દૈનિક નાણાં';

  @override
  String get falcHintAmount => 'રકમ દાખલ કરો';

  @override
  String get falcHintRate => 'ટકાવારી દાખલ કરો';

  @override
  String get falcHintCount => 'પૂર્ણાંક દાખલ કરો';

  @override
  String get falcHintValue => 'મૂલ્ય દાખલ કરો';

  @override
  String get falcHintYears => 'વર્ષ દાખલ કરો';

  @override
  String get falcHintMonths => 'મહિના દાખલ કરો';

  @override
  String get falcHintSelectOption => 'એક વિકલ્પ પસંદ કરો';

  @override
  String get falcDefaultAssumptions =>
      'ઉદાહરણરૂપ અંદાજ. વાસ્તવિક શરતો અલગ હોઈ શકે છે.';

  @override
  String get falcErrRequired => 'આ ફીલ્ડ જરૂરી છે.';

  @override
  String get falcErrValidNumber => 'માન્ય સંખ્યા દાખલ કરો.';

  @override
  String get falcErrWholeNumber => 'પૂર્ણાંક દાખલ કરો.';

  @override
  String get falcErrValidOption => 'માન્ય વિકલ્પ પસંદ કરો.';

  @override
  String falcErrRange(String min, String max) {
    return '$min થી $max વચ્ચે મૂલ્ય દાખલ કરો.';
  }

  @override
  String get falcErrExceedsLimits =>
      'આ ગણતરી સમર્થિત મર્યાદા કરતાં વધી ગઈ છે. ઇનપુટ મૂલ્યો ઘટાડો.';

  @override
  String get falcErrOutsideRange => 'ગણતરી મૂલ્ય સમર્થિત શ્રેણીની બહાર છે.';

  @override
  String get falcErrInvalidNumberFormat => 'ગણતરીમાં અમાન્ય સંખ્યા ફોર્મેટ છે.';

  @override
  String get falcErrCalcFailed =>
      'ગણતરી નિષ્ફળ ગઈ. મૂલ્યો તપાસો અને ફરી પ્રયાસ કરો.';

  @override
  String get falcCalcNotAvailable => 'આ કેલ્ક્યુલેટર ઉપલબ્ધ નથી.';

  @override
  String get falcExportError =>
      'અહેવાલ નિકાસ કે પ્રિન્ટ કરી શકાયો નહીં. કૃપા કરીને ફરી પ્રયાસ કરો.';

  @override
  String get falcFinancialBaseline => 'નાણાકીય આધારરેખા';

  @override
  String get falcRunSimulation => 'સિમ્યુલેશન ચલાવો';

  @override
  String get falcVisualBreakdown => 'વિઝ્યુઅલ વિભાજન';

  @override
  String get falcNoResultsToChart => 'ચાર્ટ કરવા માટે હજુ કોઈ પરિણામ નથી.';

  @override
  String get falcCsvExportCompleted => 'CSV નિકાસ પૂર્ણ થયું.';

  @override
  String get falcPdfProtectedExportCompleted =>
      'પાસવર્ડ-સુરક્ષિત PDF નિકાસ પૂર્ણ થયું.';

  @override
  String get falcPdfExportCompleted => 'PDF નિકાસ પૂર્ણ થયું.';

  @override
  String get falcPdfExportCancelled => 'PDF નિકાસ રદ થયું.';

  @override
  String get falcPrintAccepted => 'પ્રિન્ટ વિનંતી સ્વીકારાઈ.';

  @override
  String get falcPrintCancelled => 'પ્રિન્ટિંગ રદ થયું.';

  @override
  String get falcChartCashVsEmi => 'રોકડ વિરુદ્ધ EMI કુલ ખર્ચ';

  @override
  String get falcChartCashBalance => 'ખરીદી પહેલાં અને પછીનું રોકડ બેલેન્સ';

  @override
  String get falcChartProjected30Day => 'અંદાજિત ૩૦-દિવસનો રોકડ પ્રવાહ';

  @override
  String get falcCashPurchase => 'રોકડ ખરીદી';

  @override
  String get falcEmiPurchase => 'EMI ખરીદી';

  @override
  String get falcBeforePurchase => 'ખરીદી પહેલાં';

  @override
  String get falcImmediatelyAfter => 'તરત પછી';

  @override
  String get falcCashScenario => 'રોકડ સ્થિતિ';

  @override
  String get falcEmiScenario => 'EMI સ્થિતિ';

  @override
  String get falcPrincipal => 'મુદ્દલ';

  @override
  String get falcInterest => 'વ્યાજ';

  @override
  String get falcDeposited => 'જમા કરેલ';

  @override
  String get falcOriginalInterest => 'મૂળ વ્યાજ';

  @override
  String get falcWithPrepayment => 'પૂર્વચુકવણી સાથે';

  @override
  String get falcLoanATotal => 'લોન A કુલ';

  @override
  String get falcLoanBTotal => 'લોન B કુલ';

  @override
  String get falcEstReturns => 'અંદાજિત વળતર';

  @override
  String get falcNeeds => 'જરૂરિયાતો';

  @override
  String get falcWants => 'ઇચ્છાઓ';

  @override
  String get falcSavings => 'બચત';

  @override
  String get falcInterestRatePa => 'વ્યાજ દર (વાર્ષિક)';

  @override
  String get falcInterestShare => 'વ્યાજ હિસ્સો';

  @override
  String get falcParticularsUpper => 'વિગતો';

  @override
  String get falcCashPurchaseUpper => 'રોકડ ખરીદી';

  @override
  String get falcEmiPurchaseUpper => 'EMI ખરીદી';

  @override
  String get falcDifferenceUpper => 'તફાવત';

  @override
  String get falcRunSimPrompt =>
      'ખરીદી ખર્ચ અને રોકડ પ્રવાહની તુલના કરવા સિમ્યુલેશન ચલાવો.';

  @override
  String get falcImmediatePayment => 'તાત્કાલિક ચુકવણી';

  @override
  String get falcProjectedBalance30 => 'અંદાજિત બેલેન્સ (૩૦ દિવસ)';

  @override
  String get falcRemainingAfterReserve => 'બાકી ઉપલબ્ધ (રિઝર્વ પછી)';

  @override
  String get falcYearUpper => 'વર્ષ';

  @override
  String get falcAgeUpper => 'ઉંમર';

  @override
  String get falcOpeningBalanceUpper => 'શરૂઆતનું બેલેન્સ';

  @override
  String get falcAnnualInvestmentUpper => 'વાર્ષિક રોકાણ';

  @override
  String get falcCumulativeInvestmentUpper => 'સંચિત રોકાણ';

  @override
  String get falcAnnualReturnsUpper => 'વાર્ષિક વળતર';

  @override
  String get falcClosingCorpusUpper => 'અંતિમ ભંડોળ';

  @override
  String get falcEnterRetirementPrompt =>
      'અંદાજ જોવા માટે નિવૃત્તિની વિગતો દાખલ કરો.';

  @override
  String get falcPeriodEndingUpper => 'સમયગાળો અંત';

  @override
  String get falcContributionUpper => 'યોગદાન';

  @override
  String get falcInterestReturnsUpper => 'વ્યાજ / વળતર';

  @override
  String get falcAccumulatedBalanceUpper => 'સંચિત બેલેન્સ';

  @override
  String get falcNoProjections => 'દર્શાવવા માટે કોઈ રોકાણ અંદાજ નથી.';

  @override
  String falcYearN(int n) {
    return 'વર્ષ $n';
  }

  @override
  String falcMonthN(int n) {
    return 'મહિનો $n';
  }

  @override
  String get falcPaymentUpper => 'ચુકવણી';

  @override
  String get falcPrincipalPaidUpper => 'ચૂકવેલ મુદ્દલ';

  @override
  String get falcInterestPaidUpper => 'ચૂકવેલ વ્યાજ';

  @override
  String get falcBalanceUpper => 'બેલેન્સ';

  @override
  String get falcNoRepayments => 'દર્શાવવા માટે કોઈ ચુકવણી નથી.';

  @override
  String get falcEmiScheduleError =>
      'EMI ચુકવણી શેડ્યૂલ જનરેટ કરી શકાયું નહીં.';

  @override
  String get falcEmiScheduleTitle => 'EMI ચુકવણી શેડ્યૂલ';

  @override
  String get falcMonthUpper => 'મહિનો';

  @override
  String get falcEmiUpper => 'EMI';

  @override
  String get falcTotalMonthsUpper => 'કુલ મહિના';

  @override
  String get falcMonthlyEmiUpper => 'માસિક EMI';

  @override
  String get falcTotalInterestUpper => 'કુલ વ્યાજ';

  @override
  String get falcTotalRepaymentUpper => 'કુલ ચુકવણી';

  @override
  String falcMonthsUnit(String count) {
    return '$count મહિના';
  }

  @override
  String get falcPdfBrandHeading => 'CLIKS Personal Finance - નાણાકીય અહેવાલો';

  @override
  String get falcPdfReportDetailsUpper => 'અહેવાલ વિગતો';

  @override
  String get falcPdfSectionUpper => 'વિભાગ';

  @override
  String get falcPdfMetricParamUpper => 'માપદંડ / પરિમાણ';

  @override
  String get falcPdfValueUpper => 'મૂલ્ય';

  @override
  String get falcPdfInput => 'ઇનપુટ';

  @override
  String get falcPdfResult => 'પરિણામ';

  @override
  String get falcPdfBreakdown => 'વિભાજન';

  @override
  String get falcPdfRepaymentSchedule => 'ચુકવણી શેડ્યૂલ';

  @override
  String falcPdfFooterGenerated(String date) {
    return 'જનરેટ $date | CLIKS Personal Finance';
  }

  @override
  String falcPdfPageOf(int page, int total) {
    return 'પાનું $page / $total';
  }

  @override
  String get falcPdfPeriodAllDates => 'સમયગાળો: બધી તારીખો';

  @override
  String falcPdfScheduleRow(
    String emi,
    String interest,
    String principal,
    String balance,
  ) {
    return 'EMI: $emi; ચૂકવેલ મુદ્દલ: $principal; ચૂકવેલ વ્યાજ: $interest; બેલેન્સ: $balance';
  }

  @override
  String get falcCsvCalculator => 'કેલ્ક્યુલેટર';

  @override
  String get falcCsvSection => 'વિભાગ';

  @override
  String get falcCsvInputs => 'ઇનપુટ્સ';

  @override
  String get falcCsvResults => 'પરિણામો';

  @override
  String get falcCsvExplanation => 'સમજૂતી';

  @override
  String get falcCsvAssumptions => 'ધારણાઓ';

  @override
  String get falcCalcEmiTitle => 'EMI કેલ્ક્યુલેટર';

  @override
  String get falcCalcEmiDesc =>
      'માસિક લોન EMI, કુલ વ્યાજ અને ચુકવણી શેડ્યૂલની ગણતરી કરો.';

  @override
  String get falcCalcHomeLoanTitle => 'હોમ લોન કેલ્ક્યુલેટર';

  @override
  String get falcCalcHomeLoanDesc =>
      'હોમ લોન EMI, કુલ વ્યાજ અને અમોર્ટાઇઝેશનની ગણતરી કરો.';

  @override
  String get falcCalcVehicleLoanTitle => 'વાહન લોન કેલ્ક્યુલેટર';

  @override
  String get falcCalcVehicleLoanDesc =>
      'કાર અને બાઇક લોનના માસિક EMI અને વ્યાજની ગણતરી કરો.';

  @override
  String get falcCalcLoanInterestTitle => 'લોન વ્યાજ કેલ્ક્યુલેટર';

  @override
  String get falcCalcLoanInterestDesc =>
      'કુલ લોન વ્યાજ અને અસરકારક ઉધાર ખર્ચની ગણતરી કરો.';

  @override
  String get falcCalcLoanEligibilityTitle => 'લોન પાત્રતા કેલ્ક્યુલેટર';

  @override
  String get falcCalcLoanEligibilityDesc =>
      'આવક અને વર્તમાન જવાબદારીઓના આધારે લોન પાત્રતાનો અંદાજ લગાવો.';

  @override
  String get falcCalcLoanPrepaymentTitle => 'લોન પૂર્વચુકવણી કેલ્ક્યુલેટર';

  @override
  String get falcCalcLoanPrepaymentDesc =>
      'વધારાની માસિક ચુકવણી દ્વારા વ્યાજ બચતની ગણતરી કરો.';

  @override
  String get falcCalcLoanComparisonTitle => 'લોન તુલના કેલ્ક્યુલેટર';

  @override
  String get falcCalcLoanComparisonDesc =>
      'EMI અને કુલ વ્યાજ પર બે લોન ઑફર્સની સાથે-સાથે તુલना કરો.';

  @override
  String get falcCalcLoanProcFeeTitle => 'લોન પ્રોસેસિંગ ફી કેલ્ક્યુલેટર';

  @override
  String get falcCalcLoanProcFeeDesc =>
      'લોન ફી, કર, અન્ય ચાર્જ અને ચોખ્ખા વિતરણનો અંદાજ લગાવો.';

  @override
  String get falcCalcDtiTitle => 'દેવા-આવક ગુણોત્તર કેલ્ક્યુલેટર';

  @override
  String get falcCalcDtiDesc =>
      'દેવાની ચુકવણી માટે વપરાતી માસિક આવકની ટકાવારી ગણો.';

  @override
  String get falcCalcCreditPayoffTitle => 'ક્રેડિટ કાર્ડ ચુકવણી કેલ્ક્યુલેટર';

  @override
  String get falcCalcCreditPayoffDesc =>
      'ક્રેડિટ કાર્ડ દેવાની ચુકવણીનો સમયગાળો અને કુલ વ્યાજનો અંદાજ લગાવો.';

  @override
  String get falcCalcCreditMinTitle =>
      'ક્રેડિટ કાર્ડ લઘુત્તમ ચુકવણી કેલ્ક્યુલેટર';

  @override
  String get falcCalcCreditMinDesc =>
      'તમારી લઘુત્તમ ચુકવણી ટકાવારી અને મર્યાદાનો ઉપયોગ કરીને કાર્ડ ચુકવણીનો અંદાજ લગાવો.';

  @override
  String get falcCalcCreditUtilTitle => 'ક્રેડિટ કાર્ડ વપરાશ કેલ્ક્યુલેટર';

  @override
  String get falcCalcCreditUtilDesc =>
      'તમારા ક્રેડિટ વપરાશ અને બાકી ઉપલબ્ધ મર્યાદાની ગણતરી કરો.';

  @override
  String get falcCalcSipTitle => 'SIP કેલ્ક્યુલેટર';

  @override
  String get falcCalcSipDesc =>
      'માસિક SIP રોકાણના અંદાજિત ભવિષ્ય મૂલ્યની ગણતરી કરો.';

  @override
  String get falcCalcLumpsumTitle => 'લમ્પસમ કેલ્ક્યુલેટર';

  @override
  String get falcCalcLumpsumDesc =>
      'એક વખતના લમ્પસમ રોકાણનું ભવિષ્ય મૂલ્ય ગણો.';

  @override
  String get falcCalcFdTitle => 'FD કેલ્ક્યુલેટર';

  @override
  String get falcCalcFdDesc =>
      'ફિક્સ્ડ ડિપોઝિટ પાકતી રકમ અને ખાતરીપૂર્વકનું વ્યાજ ગણો.';

  @override
  String get falcCalcRdTitle => 'RD કેલ્ક્યુલેટર';

  @override
  String get falcCalcRdDesc =>
      'રિકરિંગ ડિપોઝિટ પાકતી રકમ અને મળેલું વ્યાજ ગણો.';

  @override
  String get falcCalcPpfTitle => 'PPF કેલ્ક્યુલેટર';

  @override
  String get falcCalcPpfDesc =>
      'અંદાજિત PPF પાકતી મુદત અને કરમુક્ત વળતરની ગણતરી કરો.';

  @override
  String get falcCalcNpsTitle => 'NPS કેલ્ક્યુલેટર';

  @override
  String get falcCalcNpsDesc =>
      'નેશનલ પેન્શન સિસ્ટમ કોર્પસ, લમ્પસમ અને વાર્ષિકીનો અંદાજ લગાવો.';

  @override
  String get falcCalcEpfTitle => 'EPF કેલ્ક્યુલેટર';

  @override
  String get falcCalcEpfDesc =>
      'અંદાજિત કર્મચારી ભવિષ્ય નિધિ નિવૃત્તિ ભંડોળની ગણતરી કરો.';

  @override
  String get falcCalcSimpleIntTitle => 'સાદું વ્યાજ કેલ્ક્યુલેટર';

  @override
  String get falcCalcSimpleIntDesc => 'સાદું વ્યાજ અને કુલ પાકતી કિંમત ગણો.';

  @override
  String get falcCalcCompIntTitle => 'ચક્રવૃદ્ધિ વ્યાજ કેલ્ક્યુલેટર';

  @override
  String get falcCalcCompIntDesc =>
      'કસ્ટમાઇઝ કરી શકાય તેવી આવર્તનોમાં ચક્રવૃદ્ધિ વ્યાજની ગણતરી કરો.';

  @override
  String get falcCalcCagrTitle => 'CAGR કેલ્ક્યુલેટર';

  @override
  String get falcCalcCagrDesc =>
      'રોકાણના વાર્ષિક ચક્રવૃદ્ધિ વૃદ્ધિ દરની ગણતરી કરો.';

  @override
  String get falcCalcRoiTitle => 'ROI કેલ્ક્યુલેટર';

  @override
  String get falcCalcRoiDesc => 'રોકાણ પર ટકાવારી વળતર અને ચોખ્ખો નફો ગણો.';

  @override
  String get falcCalcSwpTitle => 'SWP કેલ્ક્યુલેટર';

  @override
  String get falcCalcSwpDesc =>
      'વ્યવસ્થિત માસિક ઉપાડ અને બાકી ભંડોળની ગણતરી કરો.';

  @override
  String get falcCalcChitTitle => 'ચિટ ફંડ કેલ્ક્યુલેટર';

  @override
  String get falcCalcChitDesc =>
      'તમારી ધારણાઓનો ઉપયોગ કરીને ચિટ યોગદાન, ડિવિડન્ડ અને ચૂકવણીનો અંદાજ લગાવો.';

  @override
  String get falcCalcIncomeTaxTitle => 'આવકવેરા કેલ્ક્યુલેટર';

  @override
  String get falcCalcIncomeTaxDesc =>
      'ચકાસાયેલ નાણાકીય વર્ષના સ્લેબનો ઉપયોગ કરીને વાર્ષિક ભારતીય આવકવેરાનો અંદાજ લગાવો.';

  @override
  String get falcCalcTaxRegimeTitle =>
      'જૂની વિરુદ્ધ નવી કર વ્યવસ્થા કેલ્ક્યુલેટર';

  @override
  String get falcCalcTaxRegimeDesc =>
      'બંને વ્યવસ્થાઓ હેઠળ ભારતીય આવકવેરાની જવાબદારીઓની તુલના કરો.';

  @override
  String get falcCalcGstTitle => 'GST કેલ્ક્યુલેટર';

  @override
  String get falcCalcGstDesc =>
      'CGST/SGST વિભાજન સાથે GST-સહિત અને GST-સિવાયની રકમ ગણો.';

  @override
  String get falcCalcTdsTitle => 'TDS કેલ્ક્યુલેટર';

  @override
  String get falcCalcTdsDesc =>
      'સ્રોત પર કર કપાત અને ચોખ્ખી ચૂકવવાપાત્ર રકમનો અંદાજ લગાવો.';

  @override
  String get falcCalcHraTitle => 'HRA કેલ્ક્યુલેટર';

  @override
  String get falcCalcHraDesc => 'પાત્ર કલમ 10(13A) HRA કર મુક્તિની ગણતરી કરો.';

  @override
  String get falcCalcSalaryTitle => 'પગાર કેલ્ક્યુલેટર';

  @override
  String get falcCalcSalaryDesc =>
      'કુલ CTC અને અંદાજિત માસિક ટેક-હોમ પગારની ગણતરી કરો.';

  @override
  String get falcCalcSalaryHikeTitle => 'પગાર વધારો કેલ્ક્યુલેટર';

  @override
  String get falcCalcSalaryHikeDesc =>
      'પગાર વધારાની રકમ અને સુધારેલ CTC ની ગણતરી કરો.';

  @override
  String get falcCalcGratuityTitle => 'ગ્રેચ્યુઇટી કેલ્ક્યુલેટર';

  @override
  String get falcCalcGratuityDesc =>
      'ગ્રેચ્યુઇટી ચુકવણી અધિનિયમ હેઠળ પાત્ર ગ્રેચ્યુઇટીની ગણતરી કરો.';

  @override
  String get falcCalcLeaveDedTitle => 'રજા કપાત કેલ્ક્યુલેટર';

  @override
  String get falcCalcLeaveDedDesc =>
      'તમારી કંપનીની નીતિ મુજબ બિન-પગારી રજા પગાર કપાતની ગણતરી કરો.';

  @override
  String get falcCalcRetirementTitle => 'નિવૃત્તિ અને ભવિષ્ય સંપત્તિ આયોજક';

  @override
  String get falcCalcRetirementDesc =>
      'તમારી નિવૃત્તિ બચતનો અંદાજ લગાવો અને જરૂરી ભંડોળની ગણતરી કરો.';

  @override
  String get falcCalcHomeAffordTitle => 'ઘર ખરીદવાની ક્ષમતા કેલ્ક્યુલેટર';

  @override
  String get falcCalcHomeAffordDesc =>
      'આવક અને ડાઉન પેમેન્ટના આધારે પરવડે તેવા ઘરની કિંમતનો અંદાજ લગાવો.';

  @override
  String get falcCalcNetWorthTitle => 'ચોખ્ખી સંપત્તિ કેલ્ક્યુલેટર';

  @override
  String get falcCalcNetWorthDesc =>
      'કુલ સંપત્તિમાંથી કુલ જવાબદારીઓ બાદ કરીને ગણતરી કરો.';

  @override
  String get falcCalcMonthlyBudgetTitle => 'માસિક બજેટ કેલ્ક્યુલેટર';

  @override
  String get falcCalcMonthlyBudgetDesc =>
      'આવક સામે જરૂરિયાતો, ઇચ્છાઓ અને બચત ફાળવણીનું વિશ્લેષણ કરો.';

  @override
  String get falcCalcFinSimTitle => 'નાણાકીય સિમ્યુલેટર';

  @override
  String get falcCalcFinSimDesc =>
      'તમારા આગામી ૩૦ દિવસના રોકડ પ્રવાહ સામે રોકડ ખરીદી અને EMI ફાઇનાન્સિંગની તુલના કરો.';

  @override
  String get falcCalcPriceCompTitle => 'કિંમત તુલના કેલ્ક્યુલેટર';

  @override
  String get falcCalcPriceCompDesc =>
      'વધુ સારું મૂલ્ય શોધવા માટે બે પેકેજ કદની યુનિટ કિંમતોની તુલના કરો.';

  @override
  String get falcCalcElecCostTitle => 'વીજળી ખર્ચ કેલ્ક્યુલેટર';

  @override
  String get falcCalcElecCostDesc =>
      'ઉપકરણોના દૈનિક અને માસિક વીજળી ખર્ચની ગણતરી કરો.';

  @override
  String get falcCalcFuelCostTitle => 'ઇંધણ ખર્ચ કેલ્ક્યુલેટર';

  @override
  String get falcCalcFuelCostDesc =>
      'દૈનિક, માસિક અને વાર્ષિક મુસાફરી ઇંધણ ખર્ચની ગણતરી કરો.';

  @override
  String get falcCalcPercentageTitle => 'ટકાવારી કેલ્ક્યુલેટર';

  @override
  String get falcCalcPercentageDesc =>
      'ઝડપી ટકાવારી અને ગુણોત્તર ટકાવારીની ગણતરી કરો.';

  @override
  String get falcCalcDiscountTitle => 'ડિસ્કાઉન્ટ કેલ્ક્યુલેટર';

  @override
  String get falcCalcDiscountDesc =>
      'ટકાવારી ડિસ્કાઉન્ટ પછી અંતિમ કિંમત અને બચત ગણો.';

  @override
  String get falcCalcGoldTitle => 'સોનું ખરીદી કેલ્ક્યુલેટર';

  @override
  String get falcCalcGoldDesc =>
      'સોનાની કિંમત, મેકિંગ અને વેસ્ટેજ ચાર્જ, GST અને અંતિમ કિંમતનો અંદાજ લગાવો.';

  @override
  String get falcCalcCurrencyTitle => 'ચલણ કન્વર્ટર';

  @override
  String get falcCalcCurrencyDesc =>
      'વપરાશકર્તાએ દાખલ કરેલ વિનિમય દરનો ઉપયોગ કરીને ચલણ વચ્ચે રકમ રૂપાંતરિત કરો.';

  @override
  String get falcOptMonths => 'મહિના';

  @override
  String get falcOptYears => 'વર્ષ';

  @override
  String get falcOptCash => 'રોકડ';

  @override
  String get falcOptPercentage => 'ટકાવારી';

  @override
  String get falcOptFlatAmount => 'નિશ્ચિત રકમ';

  @override
  String get falcOptDeductedFromLoan => 'લોનમાંથી બાદ કરેલ';

  @override
  String get falcOptPaidSeparately => 'અલગથી ચૂકવેલ';

  @override
  String get falcOptYearly => 'વાર્ષિક';

  @override
  String get falcOptHalfYearly => 'અર્ધવાર્ષિક';

  @override
  String get falcOptQuarterly => 'ત્રિમાसिक';

  @override
  String get falcOptMonthly => 'માસિક';

  @override
  String get falcOptAddGst => 'GST ઉમેરો (અલગ)';

  @override
  String get falcOptRemoveGst => 'GST દૂર કરો (સહિત)';

  @override
  String get falcOptMetroCity => 'મેટ્રો (દિલ્હી/મુંબઈ/કોલકાતા/ચેન્નાઈ)';

  @override
  String get falcOptNonMetroCity => 'નોન-મેટ્રો શહેર';

  @override
  String get falcOptPctGoldValue => 'સોનાના મૂલ્યની ટકાવારી';

  @override
  String get falcOptFixedAmount => 'નિશ્ચિત રકમ';

  @override
  String get falcOptPctAofB => 'B ના A% કેટલા?';

  @override
  String get falcOptRatioPct => 'A એ B ના કેટલા % છે?';

  @override
  String get falcLblLoanAmount => 'લોનની રકમ';

  @override
  String get falcLblHomeLoanAmount => 'હોમ લોન રકમ';

  @override
  String get falcLblVehicleLoanAmount => 'વાહન લોન રકમ';

  @override
  String get falcLblLoanPrincipal => 'લોન મુદ્દલ';

  @override
  String get falcLblPrincipalAmount => 'મુદ્દલ રકમ';

  @override
  String get falcLblMonthlyEmi => 'માસિક EMI';

  @override
  String get falcLblTotalInterest => 'કુલ વ્યાજ';

  @override
  String get falcLblTotalRepayment => 'કુલ ચુકવણી';

  @override
  String get falcLblTotalPayment => 'કુલ ચુકવણી';

  @override
  String get falcLblTotalPayments => 'કુલ ચુકવણીઓ';

  @override
  String get falcLblLoanTenure => 'લોનનો સમયગાળો';

  @override
  String get falcLblTenureUnit => 'સમયગાળાનો એકમ';

  @override
  String get falcLblTenureYears => 'સમયગાળો (વર્ષ)';

  @override
  String get falcLblTenureMonths => 'સમયગાળો (મહિના)';

  @override
  String get falcLblDurationYears => 'સમયગાળો (વર્ષ)';

  @override
  String get falcLblDurationMonths => 'સમયગાળો (મહિના)';

  @override
  String get falcLblTimeYears => 'સમય (વર્ષ)';

  @override
  String get falcLblEffectiveCostPct => 'અસરકારક ખર્ચ %';

  @override
  String get falcLblEligibleLoanAmount => 'પાત્ર લોન રકમ';

  @override
  String get falcLblMaxAffordableEmi => 'મહત્તમ પરવડે તેવો EMI';

  @override
  String get falcLblFoirRatioApplied => 'લાગુ કરેલ FOIR ગુણોત્તર';

  @override
  String get falcLblGrossMonthlyIncome => 'કુલ માસિક આવક';

  @override
  String get falcLblExistingMonthlyEmis => 'વર્તમાન માસિક EMI';

  @override
  String get falcLblFoirLimitPct => 'FOIR મર્યાદા (%)';

  @override
  String get falcLblInterestSaved => 'બચાવેલ વ્યાજ';

  @override
  String get falcLblMonthsSaved => 'બચાવેલ મહિના';

  @override
  String get falcLblRegularMonthlyEmi => 'નિયમિત માસિક EMI';

  @override
  String get falcLblNewInterest => 'નવું વ્યાજ';

  @override
  String get falcLblOriginalLoanTenure => 'મૂળ લોન સમયગાળો';

  @override
  String get falcLblNewPayoffDuration => 'નવો ચુકવણી સમયગાળો';

  @override
  String get falcLblExtraMonthlyPrepay => 'વધારાની માસિક પૂર્વચુકવણી';

  @override
  String get falcLblBetterOption => 'વધુ સારો વિકલ્પ';

  @override
  String get falcLblLoanA => 'લોન A';

  @override
  String get falcLblLoanB => 'લોન B';

  @override
  String get falcLblBothEqual => 'બંને સમાન';

  @override
  String get falcLblLoanAEmi => 'લોન A EMI';

  @override
  String get falcLblLoanBEmi => 'લોન B EMI';

  @override
  String get falcLblLoanATotalInt => 'લોન A કુલ વ્યાજ';

  @override
  String get falcLblLoanBTotalInt => 'લોન B કુલ વ્યાજ';

  @override
  String get falcLblLoanATotalRepay => 'લોન A કુલ ચુકવણી';

  @override
  String get falcLblLoanBTotalRepay => 'લોન B કુલ ચુકવણી';

  @override
  String get falcLblLoanAPrincipal => 'લોન A મુદ્દલ';

  @override
  String get falcLblLoanARate => 'લોન A દર (%)';

  @override
  String get falcLblLoanATenure => 'લોન A સમયગાળો';

  @override
  String get falcLblLoanATenureUnit => 'લોન A સમયગાળાનો એકમ';

  @override
  String get falcLblLoanBPrincipal => 'લોન B મુદ્દલ';

  @override
  String get falcLblLoanBRate => 'લોન B દર (%)';

  @override
  String get falcLblLoanBTenure => 'લોન B સમયગાળો';

  @override
  String get falcLblLoanBTenureUnit => 'લોન B સમયગાળાનો એકમ';

  @override
  String get falcLblProcessingFee => 'પ્રોસેસિંગ ફી';

  @override
  String get falcLblProcessingFeeType => 'પ્રોસેસિંગ ફી પ્રકાર';

  @override
  String get falcLblTaxOnProcFee => 'પ્રોસેસિંગ ફી પર કર';

  @override
  String get falcLblTaxOnProcFeePct => 'પ્રોસેસિંગ ફી પર કર (%)';

  @override
  String get falcLblOtherCharges => 'અન્ય ચાર્જ';

  @override
  String get falcLblFeePaymentMethod => 'ફી ચુકવણી પદ્ધતિ';

  @override
  String get falcLblTotalCharges => 'કુલ ચાર્જ';

  @override
  String get falcLblNetLoanDisbursement => 'ચોખ્ખું લોન વિતરણ';

  @override
  String get falcLblDtiRatio => 'દેવા-આવક ગુણોત્તર';

  @override
  String get falcLblTotalMonthlyDebtPay => 'કુલ માસિક દેવાની ચુકવણી';

  @override
  String get falcLblRemainingIncome => 'બાકી આવક';

  @override
  String get falcLblMonthlyDebt => 'માસિક દેવું';

  @override
  String get falcLblMonthlyIncome => 'માસિક આવક';

  @override
  String get falcLblRiskBand => 'જોખમ સ્તર';

  @override
  String get falcLblLowRisk => 'ઓછું જોખમ';

  @override
  String get falcLblModerateRisk => 'મધ્યમ જોખમ';

  @override
  String get falcLblElevatedRisk => 'વધુ જોખમ';

  @override
  String get falcLblHighRisk => 'ઉચ્ચ જોખમ';

  @override
  String get falcLblCardBalance => 'કાર્ડ બેલેન્સ';

  @override
  String get falcLblOutstandingCardBal => 'બાકી કાર્ડ બેલેન્સ';

  @override
  String get falcLblFixedMonthlyPay => 'નિશ્ચિત માસિક ચુકવણી';

  @override
  String get falcLblMonthsToPayOff => 'ચૂકવવાના મહિના';

  @override
  String get falcLblEstPayoffDuration => 'અંદાજિત ચુકવણી સમયગાળો';

  @override
  String get falcLblMinPayPct => 'લઘુત્તમ ચુકવણી (%)';

  @override
  String get falcLblMinPayAmount => 'લઘુત્તમ ચુકવણી રકમ';

  @override
  String get falcLblCreditUtilization => 'ક્રેડિટ વપરાશ';

  @override
  String get falcLblAvailableLimit => 'ઉપલબ્ધ મર્યાદા';

  @override
  String get falcLblUsedCredit => 'વપરાયેલ ક્રેડિટ';

  @override
  String get falcLblTotalCreditLimit => 'કુલ ક્રેડિટ મર્યાદા';

  @override
  String get falcLblMonthlyInvestment => 'માસિક રોકાણ';

  @override
  String get falcLblMonthlySipAmount => 'માસિક SIP રકમ';

  @override
  String get falcLblExpectedReturnPa => 'અપેક્ષિત વળતર (% વાર્षिक)';

  @override
  String get falcLblExpectedReturnPct => 'અપેક્ષિત વળતર (%)';

  @override
  String get falcLblMaturityAmount => 'પાકતી રકમ';

  @override
  String get falcLblTotalInvested => 'કુલ રોકાણ';

  @override
  String get falcLblTotalInvestedAmt => 'કુલ રોકાણ કરેલ રકમ';

  @override
  String get falcLblEstimatedReturns => 'અંદાજિત વળતર';

  @override
  String get falcLblLumpsumAmount => 'લમ્પસમ રકમ';

  @override
  String get falcLblDepositAmount => 'ડિપોઝિટ રકમ';

  @override
  String get falcLblCompoundingFreq => 'ચક્રવૃદ્ધિ આવર્તન';

  @override
  String get falcLblMaturityGuaranteed => 'પાકતી રકમ (ખાતરી)';

  @override
  String get falcLblInterestEarned => 'મળેલું વ્યાજ';

  @override
  String get falcLblMonthlyDeposit => 'માસિક ડિપોઝિટ';

  @override
  String get falcLblTotalDeposited => 'કુલ જમા';

  @override
  String get falcLblPrincipalDeposited => 'જમા મુદ્દલ';

  @override
  String get falcLblAnnualDepositPpf => 'વાર્ષિક ડિપોઝિટ (મહત્તમ ₹1.5L)';

  @override
  String get falcLblTenureMin15 => 'સમયગાળો (ઓછામાં ઓછા ૧૫ વર્ષ)';

  @override
  String get falcLblPpfRate => 'PPF વ્યાજ દર (% વાર્ષિક)';

  @override
  String get falcLblPpfMaturityValue => 'PPF પાકતી કિંમત';

  @override
  String get falcLblTaxFreeInterest => 'કરમુક્ત વ્યાજ';

  @override
  String get falcLblMonthlyNpsContrib => 'માસિક NPS યોગદાન';

  @override
  String get falcLblAnnuityAllocPct => 'વાર્ષિકી ફાળવણી (%)';

  @override
  String get falcLblEstNpsCorpus => 'અંદાજિત NPS કોર્પસ';

  @override
  String get falcLblLumpsumWithdrawal => 'લમ્પસમ ઉપાડ';

  @override
  String get falcLblAnnuityCorpus => 'વાર્ષિકી કોર્પસ';

  @override
  String get falcLblTotalContribution => 'કુલ યોગદાન';

  @override
  String get falcLblTotalContributions => 'કુલ યોગદાન';

  @override
  String get falcLblMonthlyBasicDa => 'માસિક બેઝિક + DA';

  @override
  String get falcLblEmployeeSharePct => 'કર્મચારી હિસ્સો (%)';

  @override
  String get falcLblEmployerEpfSharePct => 'નોકરીદાતા EPF હિસ્સો (%)';

  @override
  String get falcLblEpfInterestRate => 'EPF વ્યાજ દર (%)';

  @override
  String get falcLblEstEpfCorpus => 'અંદાજિત EPF કોર્પસ';

  @override
  String get falcLblInitialValue => 'પ્રારંભિક મૂલ્ય';

  @override
  String get falcLblFinalValue => 'અંતિમ મૂલ્ય';

  @override
  String get falcLblAmountInvested => 'રોકાણ કરેલ રકમ';

  @override
  String get falcLblAmountReturned => 'પરત મળેલ રકમ';

  @override
  String get falcLblNetGainLoss => 'ચોખ્ખો નફો / નુકસાન';

  @override
  String get falcLblInitialCorpus => 'પ્રારંભિક ભંડોળ';

  @override
  String get falcLblMonthlyWithdrawal => 'માસિક ઉપાડ';

  @override
  String get falcLblTotalWithdrawn => 'કુલ ઉપાડ';

  @override
  String get falcLblChitValue => 'ચિટ મૂલ્ય';

  @override
  String get falcLblAuctionDiscountPct => 'હરાજી ડિસ્કાઉન્ટ (%)';

  @override
  String get falcLblForemanCommPct => 'ફોરમેન કમિશન (%)';

  @override
  String get falcLblEstNetPayout => 'અંદાજિત ચોખ્ખી ચૂકવણી';

  @override
  String get falcLblAuctionDiscountAmt => 'હરાજી ડિસ્કાઉન્ટ રકમ';

  @override
  String get falcLblForemanCommSep => 'ફોરમેન કમિશન (અલગથી દર્શાવેલ)';

  @override
  String get falcLblEstDividend => 'અંદાજિત ડિવિડન્ડ';

  @override
  String get falcLblEstMonthlyDivMember => 'સભ્ય દીઠ અંદાજિત માસિક ડિવિડન્ડ';

  @override
  String get falcLblEstNetBenefit => 'અંદાજિત ચોખ્ખો લાભ';

  @override
  String get falcLblGrossAnnualSalary => 'કુલ વાર્ષિક પગાર';

  @override
  String get falcLblEligibleViaDed => 'પાત્ર VI-A કપાત (જૂની)';

  @override
  String get falcLblTotalTaxLiability => 'કુલ કર જવાબદારી';

  @override
  String get falcLblStandardDeduction => 'સ્ટાન્ડર્ડ ડિડક્શન';

  @override
  String get falcLblSlabTaxBefore87A => 'સ્લેબ કર (87A રિબેટ પહેલાં)';

  @override
  String get falcLblSection87ARebate => 'કલમ 87A રિબેટ';

  @override
  String get falcLblHealthEdCess => 'આરોગ્ય અને શિક્ષણ સેસ (૪%)';

  @override
  String get falcLblEffectiveTaxRate => 'અસરકારક કર દર';

  @override
  String get falcLblRecommendedRegime => 'ભલામણ કરેલ વ્યવસ્થા';

  @override
  String get falcLblTaxSaved => 'બચાવેલ કર';

  @override
  String get falcLblNewRegimeTax => 'નવી વ્યવસ્થા કર';

  @override
  String get falcLblOldRegimeTax => 'જૂની વ્યવસ્થા કર';

  @override
  String get falcLblEligibleDed80C => 'પાત્ર કપાત (80C/80D/વગેરે)';

  @override
  String get falcLblGstSlabPct => 'GST સ્લેબ (%)';

  @override
  String get falcLblCalcMode => 'ગણતરી મોડ';

  @override
  String get falcLblBaseAmtExclGst => 'મૂળ રકમ (GST સિવાય)';

  @override
  String get falcLblTotalGst => 'કુલ GST';

  @override
  String get falcLblTotalAmtInclGst => 'કુલ રકમ (GST સહિત)';

  @override
  String get falcLblCgstSgstEach => 'CGST / SGST (દરેક)';

  @override
  String get falcLblGrossPayment => 'કુલ ચુકવણી';

  @override
  String get falcLblApplicableTdsPct => 'લાગુ TDS (%)';

  @override
  String get falcLblTdsAmount => 'TDS રકમ';

  @override
  String get falcLblNetPayment => 'ચોખ્ખી ચુકવણી';

  @override
  String get falcLblAnnualBasicDa => 'વાર્ષિક બેઝિક + DA';

  @override
  String get falcLblAnnualHraReceived => 'મળેલ વાર્ષિક HRA';

  @override
  String get falcLblAnnualRentPaid => 'ચૂકવેલ વાર્ષિક ભાડું';

  @override
  String get falcLblCityTier => 'શહેર શ્રેણી';

  @override
  String get falcLblExemptHra => 'કરમુક્ત HRA (કલમ 10(13A))';

  @override
  String get falcLblTaxableHra => 'કરપાત્ર HRA';

  @override
  String get falcLblRentMinus10Basic => 'ચૂકવેલ ભાડું - ૧૦% બેઝિક';

  @override
  String get falcLbl50OfBasic => 'બેઝિકના ૫૦%';

  @override
  String get falcLbl40OfBasic => 'બેઝિકના ૪૦%';

  @override
  String get falcLblAnnualCtc => 'વાર્ષિક CTC';

  @override
  String get falcLblAnnualEmpEpf => 'વાર્ષિક કર્મચારી EPF';

  @override
  String get falcLblAnnualProfTax => 'વાર્ષિક વ્યવસાય વેરો';

  @override
  String get falcLblEstMonthlyTakeHome => 'અંદાજિત માસિક ટેક-હોમ';

  @override
  String get falcLblAnnualTakeHome => 'વાર્ષિક ટેક-હોમ';

  @override
  String get falcLblEstAnnualTaxNew => 'અંદાજિત વાર્ષિક કર (નવું)';

  @override
  String get falcLblAnnualEpfPlusPt => 'વાર્ષિક EPF + વ્ય. વેરો';

  @override
  String get falcLblCurrentMonthlySalary => 'વર્તમાન માસિક પગાર';

  @override
  String get falcLblHikePct => 'વધારાની ટકાવારી (%)';

  @override
  String get falcLblRevisedSalary => 'સુધારેલ પગાર';

  @override
  String get falcLblIncrementAmount => 'વધારાની રકમ';

  @override
  String get falcLblAnnualRevisedCtc => 'વાર્ષિક સુધારેલ CTC';

  @override
  String get falcLblLastBasicDa => 'છેલ્લે લીધેલ માસિક બેઝિક + DA';

  @override
  String get falcLblCompletedYears => 'પૂર્ણ કરેલ સેવા વર્ષો';

  @override
  String get falcLblEstGratuity => 'અંદાજિત ગ્રેચ્યુઇટી';

  @override
  String get falcLblEligibilityStatus => 'પાત્રતા સ્થિતિ';

  @override
  String get falcLblEligible5Plus => 'પાત્ર (૫+ વર્ષ)';

  @override
  String get falcLblNotEligible5 => 'અપાત્ર (< ૫ વર્ષ)';

  @override
  String get falcLblMonthlyGrossSalary => 'માસિક કુલ પગાર';

  @override
  String get falcLblPolicyWorkingDays => 'નીતિ કાર્યકારી દિવસો / મહિનો';

  @override
  String get falcLblUnpaidLeaveDays => 'બિન-પગારી રજાના દિવસો';

  @override
  String get falcLblLeaveDeduction => 'રજા કપાત';

  @override
  String get falcLblNetSalaryPayable => 'ચૂકવવાપાત્ર ચોખ્ખો પગાર';

  @override
  String get falcLblPerDayRate => 'દૈનિક દર';

  @override
  String get falcLblCurrentAge => 'વર્તમાન ઉંમર';

  @override
  String get falcLblRetirementAge => 'નિવૃત્તિ ઉંમર';

  @override
  String get falcLblExistingRetSavings => 'વર્તમાન નિવૃત્તિ બચત';

  @override
  String get falcLblExpRetDurYears => 'અપેક્ષિત નિવૃત્તિ સમયગાળો (વર્ષ)';

  @override
  String get falcLblExpAnnualInvRet => 'અપેક્ષિત વાર્ષિક રોકાણ વળતર (%)';

  @override
  String get falcLblExpAnnualInflation => 'અપેક્ષિત વાર્ષિક ફુગાવાનો દર (%)';

  @override
  String get falcLblCurrMonthlyLiving => 'વર્તમાન માસિક જીવનનિર્વાહ ખર્ચ';

  @override
  String get falcLblExpPostRetReturn => 'નિવૃત્તિ પછીનું અપેક્ષિત વળતર (%)';

  @override
  String get falcLblYearsUntilRet => 'નિવૃત્તિ સુધીના વર્ષો';

  @override
  String get falcLblEstRetCorpus => 'અંદાજિત નિવૃત્તિ ભંડોળ';

  @override
  String get falcLblReqRetCorpus => 'જરૂરી નિવૃત્તિ ભંડોળ';

  @override
  String get falcLblEstInvReturns => 'અંદાજિત રોકાણ વળતર';

  @override
  String get falcLblInflAdjRetExp => 'ફુગાવા-સમાયોજિત માસિક નિવૃત્તિ ખર્ચ';

  @override
  String get falcLblRetSurplusShortfall => 'નિવૃત્તિ ભંડોળ વધારો કે ઘટ';

  @override
  String get falcLblReqMonthlyInv => 'જરૂરી માસિક રોકાણ';

  @override
  String get falcLblAvailDownPay => 'ઉપલબ્ધ ડાઉન પેમેન્ટ';

  @override
  String get falcLblHomeLoanRate => 'હોમ લોન દર (%)';

  @override
  String get falcLblAffordableHomePrice => 'પરવડે તેવા ઘરની કિંમત';

  @override
  String get falcLblMaxHomeLoan => 'મહત્તમ હોમ લોન';

  @override
  String get falcLblMaxMonthlyEmi45 => 'મહત્તમ માસિક EMI (૪૫%)';

  @override
  String get falcLblCashBankBal => 'રોકડ અને બેંક બેલેન્સ';

  @override
  String get falcLblSavingsInvestments => 'બચત અને રોકાણ';

  @override
  String get falcLblPropertyAssets => 'મિલકત અને સંપત્તિ';

  @override
  String get falcLblOutstandingLoans => 'બાકી લોન';

  @override
  String get falcLblOtherLiabilities => 'અન્ય જવાબદારીઓ';

  @override
  String get falcLblTotalAssets => 'કુલ સંપત્તિ';

  @override
  String get falcLblTotalLiabilities => 'કુલ જવાબદારીઓ';

  @override
  String get falcLblUnallocatedBal => 'ફાળવણી વગરનું / બેલેન્સ';

  @override
  String get falcLblTotalAllocated => 'કુલ ફાળવેલ';

  @override
  String get falcLblSavingsRate => 'બચત દર';

  @override
  String get falcLblPurchaseName => 'ખરીદીનું નામ';

  @override
  String get falcLblPurchaseAmount => 'ખરીદીની રકમ';

  @override
  String get falcLblAvailLiquidBal => 'ઉપલબ્ધ લિક્વિડ બેલેન્સ';

  @override
  String get falcLblExpConfIncome30 => 'અપેક્ષિત આવક — આગામી ૩૦ દિવસ';

  @override
  String get falcLblUpcomingBills30 => 'આગામી બિલ — આગામી ૩૦ દિવસ';

  @override
  String get falcLblExistingEmis30 => 'વર્તમાન EMI — આગામી ૩૦ દિવસ';

  @override
  String get falcLblPlannedSavings30 => 'આયોજિત બચત — આગામી ૩૦ દિવસ';

  @override
  String get falcLblEmergencyReserve => 'કટોકટી અનામત';

  @override
  String get falcLblEmiDownPayment => 'EMI ડાઉન પેમેન્ટ';

  @override
  String get falcLblEmiAnnualRate => 'EMI વાર્ષિક દર (%)';

  @override
  String get falcLblEmiTenureMonths => 'EMI સમયગાળો (મહિના)';

  @override
  String get falcLblAvailBalBefore => 'ખરીદી પહેલાં ઉપલબ્ધ બેલેન્સ';

  @override
  String get falcLblImmPurchasePay => 'તાત્કાલિક ખરીદી ચુકવણી';

  @override
  String get falcLblTotalLoanInterest => 'કુલ લોન વ્યાજ';

  @override
  String get falcLblTotalPurchaseCost => 'કુલ ખરીદી ખર્ચ';

  @override
  String get falcLblSavingsImpact => 'બચત અસર';

  @override
  String get falcLblReserveImpact => 'કટોકટી અનામત અસર';

  @override
  String get falcLblRemainingAvailCash => 'બાકી ઉપલબ્ધ રોકડ';

  @override
  String get falcLblBetterValue => 'વધુ સારું મૂલ્ય';

  @override
  String get falcLblOptionA => 'વિકલ્પ A';

  @override
  String get falcLblOptionB => 'વિકલ્પ B';

  @override
  String get falcLblEqualValue => 'સમાન મૂલ્ય';

  @override
  String get falcLblNotCalculated => 'ગણતરી કરેલ નથી';

  @override
  String get falcLblOptionAPrice => 'વિકલ્પ A કિંમત';

  @override
  String get falcLblOptionAQty => 'વિકલ્પ A જથ્થો / વજન';

  @override
  String get falcLblOptionBPrice => 'વિકલ્પ B કિંમત';

  @override
  String get falcLblOptionBQty => 'વિકલ્પ B જથ્થો / વજન';

  @override
  String get falcLblOptionAUnitPrice => 'વિકલ્પ A યુનિટ કિંમત';

  @override
  String get falcLblOptionBUnitPrice => 'વિકલ્પ B યુનિટ કિંમત';

  @override
  String get falcLblApplianceWatts => 'ઉપકરણ પાવર (વોટ)';

  @override
  String get falcLblUsageHoursDay => 'વપરાશ કલાક / દિવસ';

  @override
  String get falcLblElecTariffKwh => 'વીજળી દર / kWh';

  @override
  String get falcLblMonthlyElecCost => 'માસિક વીજળી ખર્ચ';

  @override
  String get falcLblDailyUnitsKwh => 'દૈનિક યુનિટ (kWh)';

  @override
  String get falcLblDailyCost => 'દૈનિક ખર્ચ';

  @override
  String get falcLblAnnualCost => 'વાર્ષિક ખર્ચ';

  @override
  String get falcLblDailyTravelKm => 'દૈનિક મુસાફરી અંતર (કિમી)';

  @override
  String get falcLblFuelEfficiency => 'ઇંધણ કાર્યક્ષમતા (કિમી/લિટર)';

  @override
  String get falcLblPricePerLitre => 'લિટર દીઠ કિંમત';

  @override
  String get falcLblCommutingDays => 'મહિનામાં મુસાફરીના દિવસો';

  @override
  String get falcLblMonthlyFuelCost => 'માસિક ઇંધણ ખર્ચ';

  @override
  String get falcLblDailyFuelCost => 'દૈનિક ઇંધણ ખર્ચ';

  @override
  String get falcLblAnnualFuelCost => 'વાર્ષિક ઇંધણ ખર્ચ';

  @override
  String get falcLblMonthlyFuelCons => 'માસિક ઇંધણ વપરાશ';

  @override
  String get falcLblValuePercentage => 'મૂલ્ય / ટકાવારી';

  @override
  String get falcLblBaseTotalValue => 'મૂળ / કુલ મૂલ્ય';

  @override
  String get falcLblOriginalPrice => 'મૂળ કિંમત';

  @override
  String get falcLblDiscountPct => 'ડિસ્કાઉન્ટ (%)';

  @override
  String get falcLblFinalPrice => 'અંતિમ કિંમત';

  @override
  String get falcLblYouSave => 'તમારી બચત';

  @override
  String get falcLblGoldWeightGrams => 'સોનાનું વજન (ગ્રામ)';

  @override
  String get falcLblGoldPriceGram => 'ગ્રામ દીઠ સોનાનો ભાવ';

  @override
  String get falcLblMakingChargesType => 'મેકિંગ ચાર્જ પ્રકાર';

  @override
  String get falcLblMakingCharges => 'મેકિંગ ચાર્જ';

  @override
  String get falcLblWastagePct => 'વેસ્ટેજ (%)';

  @override
  String get falcLblGoldValue => 'સોનાની કિંમત';

  @override
  String get falcLblWastageAmount => 'વેસ્ટેજ રકમ';

  @override
  String get falcLblFinalPurchasePrice => 'અંતિમ ખરીદી કિંમત';

  @override
  String get falcLblFromCurrency => 'કયા ચલણમાંથી';

  @override
  String get falcLblToCurrency => 'કયા ચલણમાં';

  @override
  String get falcLblExchangeRate => 'વિનિમય દર';

  @override
  String falcLblConvertedCur(String cur) {
    return 'રૂપાંતરિત ($cur)';
  }

  @override
  String falcLblManualExRate(String cur) {
    return 'મેન્યુઅલ વિનિમય દર (1 $cur)';
  }

  @override
  String get falcExpReducingEmi => 'ઘટતા બેલેન્સ માસિક ચક્રવૃદ્ધિ EMI સૂત્ર.';

  @override
  String get falcExpStdLoanInterest =>
      'પ્રમાણભૂત માસિક ઘટતા-બેલેન્સ લોન વ્યાજ ગણતરી.';

  @override
  String get falcExpPrepayment =>
      'શૂન્ય પૂર્વચુકવણી દંડ સાથે સતત વધારાની માસિક મુદ્દલ ચુકવણી ધારે છે.';

  @override
  String get falcExpLoanComp =>
      'બે ઘટતા-બેલેન્સ લોન ઑફર્સમાં કુલ ચુકવણીની તુલના કરે છે.';

  @override
  String get falcExpEmiAssump =>
      'અંદાજિત ઘટતા-બેલેન્સ EMI. વાસ્તવિક ચાર્જ અને દર ફેરફાર અલગ હોઈ શકે છે.';

  @override
  String get falcExpMarketMonthly =>
      'બજાર-લિંક્ડ વળતર અંદાજિત છે, ખાતરીપૂર્વક નથી; માસિક ચક્રવૃદ્ધિ.';

  @override
  String get falcExpMarketAnnual =>
      'વાર્ષિક ચક્રવૃદ્ધિ ધારીને બજાર-લિંક્ડ વળતરનો અંદાજ લગાવ્યો છે.';

  @override
  String get falcExpFdReturns => 'કર પહેલાં અંદાજિત ફિક્સ્ડ ડિપોઝિટ વળતર.';

  @override
  String get falcExpRdModel =>
      'ભારતીય બેંક RD પ્રમાણભૂત ત્રિમાસિક ચક્રવૃદ્ધિ મોડેલ.';

  @override
  String get falcExpPpfLaw =>
      'મહત્તમ ₹1,50,000/વર્ષ PPF મર્યાદા લાગુ; ભારતીય કાયદા હેઠળ EEE કરમુક્ત.';

  @override
  String get falcExpNpsRule =>
      'બજાર-લિંક્ડ NPS અંદાજ; ૬૦ વર્ષની ઉંમરે ઓછામાં ઓછી ૪૦% વાર્ષિકી ફાળવણી.';

  @override
  String get falcExpEpfNote => 'ઉદાહરણરૂપ EPF અંદાજ, સત્તાવાર EPFO નિવેદન નથી.';

  @override
  String get falcExpBudget =>
      'માસિક આવક સામે ફાળવેલ જરૂરિયાતો, ઇચ્છાઓ અને બચતની તુલના કરે છે.';

  @override
  String get falcExpPriceComp =>
      'બે વિકલ્પોમાં યુનિટ દીઠ કિંમત (ગ્રામ, મિલી, નંગ વગેરે) ની તુલના કરે છે.';

  @override
  String get falcExpElec => 'મહિનાના ૩૦ દિવસમાં ૧ kWh = ૧,૦૦૦ વોટ-કલાક.';

  @override
  String get falcExpFuel =>
      'સ્થિર ઇંધણ ભાવ, મુસાફરી અંતર અને વાહન કાર્યક્ષમતા ધારે છે.';

  @override
  String get falcExpPct => 'પ્રમાણભૂત દ્વિદિશ ટકાવારી ગણતરી.';

  @override
  String get falcExpGold =>
      'મેકિંગ ચાર્જ પસંદ કરેલ નિશ્ચિત કે ટકાવારી પદ્ધતિથી ગણાય છે. વેસ્ટેજ સોનાની કિંમતની ટકાવારી છે; કુલ રકમ પર GST લાગુ પડે છે.';

  @override
  String get falcExpCurrency =>
      'મેન્યુઅલ વિનિમય દર મોડ (લાઇવ FX ફીડ નથી; દર વપરાશકર્તા દ્વારા આપેલ).';

  @override
  String get falcExpSimNote =>
      'માત્ર સિમ્યુલેશન — કોઈ વાસ્તવિક વ્યવહાર નથી. EMI સ્થિતિ ૩૦ દિવસમાં એક હપ્તો ધારે છે.';

  @override
  String get falcExpRetirementNote =>
      'અંદાજિત વળતરની ખાતરી નથી. રોકાણ મહિનાના અંતે થાય છે. કર અને ફી બાકાત છે.';

  @override
  String falcExpTaxCompare(String fy) {
    return 'ચકાસાયેલ ભારતીય કર સ્લેબનો ઉપયોગ કરીને $fy માટે તુલना.';
  }

  @override
  String falcExpTaxSlabs(String fy) {
    return '$fy માટે ચકાસાયેલ ભારતીય આવકવેરા સ્લેબનો ઉપયોગ કરીને ગણતરી કરેલ.';
  }

  @override
  String falcExpSalaryTax(String fy) {
    return 'નવી કર વ્યવસ્થા ($fy) હેઠળ કર્મચારી EPF અને વ્યવસાય વેરો બાદ કરીને અંદાજિત.';
  }

  @override
  String falcExpDiscountPct(String pct) {
    return 'મૂળ MRP પર $pct% ડિસ્કાઉન્ટ લાગુ પડે છે.';
  }

  @override
  String falcExpGstMode(String rate, String mode) {
    return 'મોડ: $rate% GST પર $mode.';
  }

  @override
  String falcExpLeavePolicy(String days) {
    return 'કંપનીની નીતિ (મહિને $days દિવસ) મુજબ ગણતરી કરેલ.';
  }

  @override
  String falcExpCompoundN(String n) {
    return 'A = P × (1 + r/n)^(n×t), વર્ષે n = $n ચક્રવૃદ્ધિ સમયગાળા.';
  }

  @override
  String falcExpFoirPct(String pct) {
    return 'વર્તમાન EMI પછી $pct% FOIR ગુણોત્તર ધારે છે.';
  }

  @override
  String get falcExpHomeAffordFoir =>
      'કુલ માસિક આવકના ૪૫% સુધી હોમ લોન EMI માટે ફાળવે છે.';

  @override
  String get falcExpHraRule =>
      'જૂની કર વ્યવસ્થા હેઠળ ૩ વૈધાનિક શરતોમાંથી લઘુત્તમ રકમ પર HRA મુક્તિ લાગુ પડે છે.';

  @override
  String get falcExpGratuityFormula =>
      'ગ્રેચ્યુઇટી કાયદાનું સૂત્ર: (છેલ્લું બેઝિક + DA) × (15/26) × પૂર્ણ વર્ષો (૫+ વર્ષ જરૂરી).';

  @override
  String get falcExpTdsNote =>
      'યોગ્ય કર દર દાખલ કરો; કલમ મર્યાદા અને PAN નિયમો આપમેળે તપાસાતા નથી.';

  @override
  String get falcExpCcMinPay =>
      'ચુકવણી એ બેલેન્સની ટકાવારી અથવા નિશ્ચિત લઘુત્તમ રકમમાંથી જે વધુ હોય તે છે. નવી ખરીદી સામેલ નથી.';

  @override
  String get falcExpSwpNote =>
      'બજાર-લિંક્ડ વળતર ધારણા; મહિનાના અંતે ઉપાડ થાય છે.';

  @override
  String get falcExpChitNote =>
      'સરળ અંદાજ: દાખલ કરેલ માસિક ડિવિડન્ડને સંપૂર્ણ સમયગાળાથી ગુણીને હરાજી ડિસ્કાઉન્ટ પછી ચિટ ચૂકવણીમાં ઉમેરવામાં આવે છે. ફોરમેન કમિશન અલગથી દર્શાવેલ છે.';

  @override
  String get falcExpCagrFormula => 'CAGR = (અંતિમ / પ્રારંભિક)^(૧ / વર્ષ) - ૧.';

  @override
  String get falcExpRoiFormula =>
      'ROI = ((અંતિમ મૂલ્ય - પ્રારંભિક રોકાણ) / પ્રારંભિક રોકાણ) × ૧૦૦.';

  @override
  String get falcExpNetWorthFormula =>
      'ચોખ્ખી સંપત્તિ = કુલ સંપત્તિ - કુલ જવાબદારીઓ.';

  @override
  String get falcExpDtiFormula =>
      'DTI = (કુલ માસિક દેવાની જવાબદારીઓ / કુલ માસિક આવક) × ૧૦૦.';

  @override
  String get tradingDocsHeroTitle => 'સોશિયલ ટ્રેડિંગ અને વેલ્થ એકેડેમી';

  @override
  String get tradingDocsHeroMainValue => '૪ માસ્ટરી એકેડેમી';

  @override
  String get tradingDocsHeroSubtitle =>
      'સ્ટોક ટ્રેડિંગ, સ્વચાલિત રોકાણ, મ્યુચ્યુઅલ ફંડ અથવા સુરક્ષિત સોવરેન ગોલ્ડ બોન્ડમાં નિપુણતા મેળવો';

  @override
  String get tradingDocsBadgeCampus => 'સંકલિત વેલ્થ કેમ્પસ';

  @override
  String get tradingDocsChipModulesLabel => 'કોર્સ મોડ્યુલ્સ';

  @override
  String get tradingDocsChipModulesValue => '૨૫ પાઠ';

  @override
  String get tradingDocsChipSandboxLabel => 'ટ્રેડિંગ સેન્ડબોક્સ';

  @override
  String get tradingDocsChipSandboxValue => 'રીઅલટાઇમ પેપર';

  @override
  String get tradingDocsChipCertLabel => 'પ્રમાણપત્ર';

  @override
  String get tradingDocsChipCertValue => 'SEBI અનુરૂપ';

  @override
  String get tradingDocsBannerTitle => 'સોશિયલ ટ્રેડિંગ અને ફાઇનાન્સ એકેડેમી';

  @override
  String get tradingDocsBannerSubtitle =>
      'આજે જ તમારી નાણાકીય શીખવાની સફર શરૂ કરો. સરળ, સ્ટેપ-બાય-સ્ટેપ પાઠ સાથે સ્ટોક ટ્રેડિંગ, સ્વચાલિત રોકાણ, મ્યુચ્યુઅલ ફંડ અથવા સુરક્ષિત ગોલ્ડ બોન્ડમાં નિપુણતા મેળવવા નીચેનો કોર્સ પસંદ કરો.';

  @override
  String get tradingDocsCourse1Title => 'એન્ટરપ્રાઇઝ ટ્રેડિંગ એકેડેમી';

  @override
  String get tradingDocsCourse1Badge => 'સ્ટોક ટ્રેડિંગ';

  @override
  String get tradingDocsCourse1Desc =>
      'સ્ટોક ચાર્ટ વાંચવા, કંપનીના નાણાકીય આંકડાઓનું વિશ્લેષણ કરવા અને સરળ ટ્રેડિંગ વ્યૂહરચનાઓ શીખવા માટે ૨૫ પાઠનો સંપૂર્ણ કોર્સ.';

  @override
  String get tradingDocsCourse2Title => 'SIP વેલ્થ બિલ્ડર';

  @override
  String get tradingDocsCourse2Badge => 'SIP અને ચક્રવૃદ્ધિ';

  @override
  String get tradingDocsCourse2Desc =>
      'વ્યવસ્થિત યોજનાઓ કેવી રીતે સેટ કરવી, માસિક બચત આપમેળે કેવી રીતે વધારવી અને લક્ષ્યો સુધી પહોંચવા ચક્રવૃદ્ધિનો ઉપયોગ કેવી રીતે કરવો તે જાણો.';

  @override
  String get tradingDocsCourse3Title => 'મ્યુચ્યુઅલ ફંડ્સ માસ્ટરક્લાસ';

  @override
  String get tradingDocsCourse3Badge => 'મ્યુચ્યુઅલ ફંડ્સ';

  @override
  String get tradingDocsCourse3Desc =>
      'શ્રેષ્ઠ પ્રદર્શન કરતા ફંડ પસંદ કરવા, ઇન્ડેક્સ ફંડ સમજવા અને રોકાણ ફી ઘટાડવા પર સરળ માસ્ટરક્લાસ.';

  @override
  String get tradingDocsCourse4Title => 'વૈકલ્પિક અસ્કયામતો અને દેવું';

  @override
  String get tradingDocsCourse4Badge => 'સોનું અને સુરક્ષિત બોન્ડ';

  @override
  String get tradingDocsCourse4Desc =>
      'સુરક્ષિત સરકારી યોજનાઓ, ગોલ્ડ બોન્ડ અને ભાડાની રિયલ એસ્ટેટમાંથી સ્થિર વળતર મેળવવા માટે વ્યાવસાયિક માર્ગદર્શિકા.';

  @override
  String get tradingDocsCourse5Title => 'ક્રિપ્ટો અને Web3 આવશ્યક બાબતો';

  @override
  String get tradingDocsCourse5Badge => 'ક્રિપ્ટો અને WEB3';

  @override
  String get tradingDocsCourse5Desc =>
      'સ્માર્ટ કોન્ટ્રાક્ટ્સ, વિકેન્દ્રિત એક્સચેન્જો અને ભારતીય ક્રિપ્ટો કર નિયમો સમજાવતો ૨૫ પાઠનો વ્યવહારુ કોર્સ.';

  @override
  String get tradingDocsCourse6Title => 'બિટકોઇન માસ્ટરક્લાસ';

  @override
  String get tradingDocsCourse6Badge => 'બિટકોઇન હાર્ડ મની';

  @override
  String get tradingDocsCourse6Desc =>
      'બિટકોઇન માઇનિંગ, 21M હાર્ડ કેપ અને કોલ્ડ સ્ટોરેજ વોલેટ્સની વિગતો આપતો ૨૫ પાઠનો વ્યાવસાયિક અભ્યાસક્રમ.';

  @override
  String get tradingDocsLaunchTrack => 'લર્નિંગ ટ્રેક શરૂ કરો';

  @override
  String get partnerLaunchTitle => 'પાર્ટનર લોન્ચ ડેસ્ક (PLD)';

  @override
  String get partnerLaunchComingSoon => 'ટૂંક સમયમાં આવી રહ્યું છે';

  @override
  String get partnerLaunchStayTuned =>
      'જોડાયેલા રહો! કંઈક રોમાંચક આવી રહ્યું છે.';

  @override
  String get partnerLaunchRocketSemantic => 'વાદળોમાંથી ઉડાન ભરતું લીલું રોકેટ';

  @override
  String get falcLblAnnualInterestRate => 'વાર્ષિક વ્યાજ દર (%)';

  @override
  String get falcLblAnnualRate => 'વાર્ષિક દર (%)';

  @override
  String get falcLblInterestRatePaPct => 'વ્યાજ દર (% વા.)';

  @override
  String get falcLblInterestRate => 'વ્યાજ દર';

  @override
  String get falcLblCagrPct => 'CAGR %';

  @override
  String get falcLblRoiPct => 'ROI %';

  @override
  String get falcLblCompoundInterest => 'ચક્રવૃદ્ધિ વ્યાજ';

  @override
  String get falcLblSimpleInterest => 'સાદું વ્યાજ';

  @override
  String get falcLblEstMarketReturns => 'અંદાજિત બજાર વળતર';

  @override
  String get falcLblEstMaturityValue => 'અંદાજિત પાકતી મૂલ્ય';

  @override
  String get falcLblEstMonthlyPayment => 'અંદાજિત માસિક ચુકવણી';

  @override
  String get falcLblExistingEmis => 'હાલના EMI';

  @override
  String get falcLblFinancialYear => 'નાણાકીય વર્ષ';

  @override
  String get falcLblGrossAnnualIncome => 'કુલ વાર્ષિક આવક';

  @override
  String get falcLblGstPct => 'GST (%)';

  @override
  String get falcLblGstExclusive => 'GST સિવાય';

  @override
  String get falcLblGstInclusive => 'GST સહિત';

  @override
  String get falcLblInvestedAmount => 'રોકાણ કરેલી રકમ';

  @override
  String get falcLblMonthlyContribution => 'માસિક યોગદાન';

  @override
  String get falcLblMonthlyNetIncome => 'માસિક ચોખ્ખી આવક';

  @override
  String get falcLblNetWorth => 'નેટ વર્થ';

  @override
  String get falcLblNewRegime => 'નવી વ્યવસ્થા';

  @override
  String get falcLblOldRegime => 'જૂની વ્યવસ્થા';

  @override
  String get falcLblOutstandingBalance => 'બાકી બેલેન્સ';

  @override
  String get falcLblPaymentMethod => 'ચુકવણી પદ્ધતિ';

  @override
  String get falcLblProjBalAfter30 => '30 દિવસ પછી અંદાજિત બેલેન્સ';

  @override
  String get falcLblRemainingBalance => 'બાકી રહેલ બેલેન્સ';

  @override
  String get falcLblTaxAmount => 'કર રકમ';

  @override
  String get falcLblTaxRegime => 'કર વ્યવસ્થા';

  @override
  String get falcLblTaxableIncome => 'કરપાત્ર આવક';

  @override
  String get falcLblTotalAmount => 'કુલ રકમ';

  @override
  String get falcLblTotalGrowth => 'કુલ વૃદ્ધિ';

  @override
  String get falcLblTotalInterestEarned => 'મેળવેલ કુલ વ્યાજ';

  @override
  String get falcLblTotalSavings => 'કુલ બચત';

  @override
  String get falcLblYearsToRetirement => 'નિવૃત્તિ માટેનાં વર્ષો';

  @override
  String get falcOptDeductedFromLoanAmt => 'લોનની રકમમાંથી બાદ';

  @override
  String get falcOptChargesPaidSep => 'ચાર્જ અલગથી ચૂકવેલ';

  @override
  String get falcExpAnnualDedExceedCtc =>
      'વાર્ષિક કપાત વાર્ષિક CTC કરતાં વધુ છે.';

  @override
  String get falcExpChargesExceedLoan => 'ચાર્જ લોનની રકમ કરતાં વધુ છે.';

  @override
  String get falcExpDiscountsExceedOrig =>
      'ડિસ્કાઉન્ટ મૂળ કિંમત કરતાં વધુ ન હોઈ શકે.';

  @override
  String get falcExpMinPayNoCover =>
      'લઘુત્તમ ચુકવણી વ્યાજને આવરી લેતી નથી; બેલેન્સ ઘટશે નહીં.';

  @override
  String get falcExpMonthlyPayExceedInt =>
      'માસિક ચુકવણી પ્રથમ મહિનાના વ્યાજ કરતાં વધુ હોવી જોઈએ.';

  @override
  String get falcExpRetireGtCurrent =>
      'નિવૃત્તિ વય વર્તમાન વય કરતાં વધુ હોવી જોઈએ.';

  @override
  String get falcExpClearWithin100Yrs =>
      'આ ચુકવણી 100 વર્ષમાં બેલેન્સ પૂરું કરશે નહીં.';

  @override
  String get falcExpUnpaidExceedWorking =>
      'પગાર વિનાની રજાના દિવસો મહિનાના કામકાજના દિવસોથી વધુ ન હોઈ શકે.';

  @override
  String get falcExpEpfConstBasic =>
      'સ્થિર મૂળ પગાર અને EPFO દ્વારા જાહેર કરાયેલ વાર્ષિક વ્યાજ દર ધારે છે.';

  @override
  String get falcExpConstAprNoFees => 'સ્થિર APR, કોઈ નવી ખરીદી કે લેટ ફી નથી.';

  @override
  String get falcExpDirectHike =>
      'વર્તમાન માસિક/વાર્ષિક પગાર પર સીધો ટકાવારી વધારો.';

  @override
  String get falcExpEstActualDiffer =>
      'અંદાજિત પરિણામ; વાસ્તવિક શરતો અને રાઉન્ડિંગ અલગ હોઈ શકે છે.';

  @override
  String get falcExpGrowthVary =>
      'ઉદાહરણરૂપ વૃદ્ધિ અંદાજ. વાસ્તવિક વળતર બદલાઈ શકે છે.';

  @override
  String get falcExpNpsVerify =>
      'ઉદાહરણરૂપ NPS ગણતરી. લાગુ પડતા NPS નિયમો ચકાસો.';

  @override
  String get falcExpProcFeeTax =>
      'કર માત્ર પ્રોસેસિંગ ફી પર લાગુ થાય છે. અન્ય ચાર્જ દાખલ કર્યા મુજબ ઉમેરવામાં આવે છે; ધિરાણકર્તા મુજબ કરની રીત અલગ હોઈ શકે છે.';

  @override
  String get falcExpUtilExceed100 =>
      'જો બેલેન્સ ફાળવેલ મર્યાદા કરતાં વધી જાય તો ઉપયોગ 100% થી વધી શકે છે.';

  @override
  String falcExpFdCompoundedN(String n) {
    return 'ફિક્સ્ડ ડિપોઝિટ વળતર વર્ષમાં $n વખત ચક્રવૃદ્ધિ થાય છે (જો લાગુ હોય તો TDS પહેલાં).';
  }

  @override
  String get finProCancel => 'રદ કરો';

  @override
  String get finProSend => 'મોકલો';

  @override
  String get finProIcaiTitle => 'ICAI સભ્ય ઓળખપત્ર ચકાસો';

  @override
  String get finProIcaiSubtitle =>
      'સંસ્થાકીય CA માન્યતા માટે તમારા સત્તાવાર સભ્યપદ રેકોર્ડ સબમિટ કરો.';

  @override
  String get finProIcaiSubmittedMsg =>
      'સંસ્થાકીય ચકાસણી માટે ICAI ઓળખપત્રો સફળતાપૂર્વક સબમિટ થયા છે.';

  @override
  String get finProIcaiFullName => 'CA નું પૂરું નામ';

  @override
  String get finProIcaiFullNameHint => 'દા.ત. CA રાજેશ શર્મા';

  @override
  String get finProIcaiFirmName => 'ફર્મ / પ્રેક્ટિસનું નામ';

  @override
  String get finProIcaiFirmNameHint => 'દા.ત. શર્મા એન્ડ એસોસિએટ્સ LLP';

  @override
  String get finProIcaiMembershipNo => 'ICAI સભ્યપદ / રજિ. નં.';

  @override
  String get finProIcaiEmail => 'વ્યાવસાયિક ઇમેઇલ';

  @override
  String get finProIcaiCopLabel => 'સર્ટિફિકેટ ઓફ પ્રેક્ટિસ (COP)';

  @override
  String get finProIcaiDesignationLabel => 'સભ્ય હોદ્દો';

  @override
  String get finProIcaiChapterLabel => 'ICAI પ્રાદેશિક કાઉન્સિલ ચેપ્ટર';

  @override
  String get finProIcaiAddressLabel => 'વ્યાવસાયિક ઓફિસનું સરનામું';

  @override
  String get finProIcaiAddressHint =>
      'નોંધાયેલ પ્રેક્ટિસ સરનામું, શહેર, રાજ્ય અને પિનકોડ દાખલ કરો...';

  @override
  String get finProIcaiSubmitShort => 'ચકાસણી સબમિટ કરો';

  @override
  String get finProIcaiSubmitFull => 'ICAI ચકાસણી માટે સબમિટ કરો';

  @override
  String get finProCopActive => 'સક્રિય';

  @override
  String get finProCopInactive => 'નિષ્ક્રિય';

  @override
  String get finProCopApplied => 'અરજી કરેલ';

  @override
  String get finProCopUnderRenewal => 'નવીકરણ હેઠળ';

  @override
  String get finProDesigAca => 'એસોસિએટ સભ્ય (ACA)';

  @override
  String get finProDesigFca => 'ફેલો સભ્ય (FCA)';

  @override
  String get finProErrFullName => 'કૃપા કરીને તમારું CA પૂરું નામ દાખલ કરો.';

  @override
  String get finProErrRegNo =>
      'કૃપા કરીને માન્ય 6-અંકનો ICAI સભ્યપદ / રજિ. નં. દાખલ કરો.';

  @override
  String get finProErrFirmName =>
      'કૃપા કરીને તમારી ફર્મ / પ્રેક્ટિસનું નામ દાખલ કરો.';

  @override
  String get finProErrProfEmail =>
      'કૃપા કરીને માન્ય સત્તાવાર વ્યાવસાયિક ઇમેઇલ દાખલ કરો.';

  @override
  String get finProRegisterClientTitle => 'નવા કરદાતા ક્લાયન્ટની નોંધણી કરો';

  @override
  String get finProTaxpayerFullName => 'કરદાતાનું પૂરું નામ';

  @override
  String get finProEmailAddressUpper => 'ઇમેઇલ સરનામું';

  @override
  String get finProTaxRegimeUpper => 'ટેક્સ વ્યવસ્થા';

  @override
  String get finProNewTaxRegime => 'નવી ટેક્સ વ્યવસ્થા';

  @override
  String get finProOldTaxRegime => 'જૂની ટેક્સ વ્યવસ્થા';

  @override
  String get finProEstAnnualIncome => 'અંદાજિત વાર્ષિક આવક (₹)';

  @override
  String get finProRegisterClientBtn => 'ક્લાયન્ટ નોંધણી કરો';

  @override
  String get finProRequestDocTitle => 'કરદાતા પાસેથી દસ્તાવેજની વિનંતી કરો';

  @override
  String get finProSelectClientUpper => 'ક્લાયન્ટ પસંદ કરો';

  @override
  String get finProSelectClientPlaceholder => 'ક્લાયન્ટ પસંદ કરો...';

  @override
  String get finProRequestTitleUpper => 'વિનંતીનું શીર્ષક';

  @override
  String get finProRequestTitleHint => 'દા.ત. Form 16 Q4, Q1 GST લેજર...';

  @override
  String get finProDescInstructionsUpper => 'વર્ણન / સૂચનાઓ';

  @override
  String get finProDescInstructionsHint =>
      'કૃપા કરીને ક્લાયન્ટ માટેની સૂચનાઓનું વર્ણન કરો...';

  @override
  String get finProDocCategoryUpper => 'દસ્તાવેજ શ્રેણી';

  @override
  String get finProPriorityUpper => 'પ્રાથમિકતા';

  @override
  String get finProPriorityLow => 'ઓછી';

  @override
  String get finProPriorityMedium => 'મધ્યમ';

  @override
  String get finProPriorityHigh => 'ઉચ્ચ';

  @override
  String get finProPriorityCritical => 'ગંભીર';

  @override
  String get finProDocRequestIssued =>
      'દસ્તાવેજ વિનંતી સફળતાપૂર્વક જારી કરવામાં આવી છે.';

  @override
  String get finProIssueRequestBtn => 'વિનંતી જારી કરો';

  @override
  String get finProVerifyInvoiceHeader => 'વેન્ડર ઇન્વોઇસની ચકાસણી કરો';

  @override
  String get finProVendorGstin => 'વેન્ડર GSTIN';

  @override
  String get finProVendorName => 'વેન્ડરનું નામ';

  @override
  String get finProInvoiceTotalInr => 'ઇન્વોઇસની કુલ રકમ (INR)';

  @override
  String get finProGstRatePct => 'GST દર %';

  @override
  String get finProMatchGstr2b => 'GSTR-2B મેચ કરો';

  @override
  String get finProSettleReconciliationBtn => 'સમાધાન સ્થિતિ સેટલ કરો';

  @override
  String get finProInviteTeamTitle => 'નવા ટીમ સભ્યને આમંત્રિત કરો';

  @override
  String get finProEmailMailIdUpper => 'ઇમેઇલ સરનામું (મેઇલ ID)';

  @override
  String get finProProposedRoleUpper => 'સૂચિત ભૂમિકા / હોદ્દો';

  @override
  String get finProSendInvitationBtn => 'આમંત્રણ મોકલો';

  @override
  String get finProErrValidEmail => 'કૃપા કરીને માન્ય ઇમેઇલ સરનામું દાખલ કરો.';

  @override
  String finProInvitationSentTo(String email) {
    return '$email ને આમંત્રણ મોકલવામાં આવ્યું';
  }

  @override
  String get finProAssignTaskTitle => 'પ્રેક્ટિસ ઓપરેશન કાર્ય સોંપો';

  @override
  String get finProOwnerEmailLabel =>
      'વ્યવસાય માલિકનો ઇમેઇલ (સિંક અને સૂચના માટે) *';

  @override
  String get finProTaskDescTitleUpper => 'કાર્ય વર્ણન શીર્ષક';

  @override
  String get finProTaskDescHint => 'રિટર્ન ડ્રાફ્ટ કરો, રોકાણ કપાત ચકાસો...';

  @override
  String get finProDueDateUpper => 'નિયત તારીખ';

  @override
  String get finProRequireDocUpload =>
      'ક્લાયન્ટ પાસેથી દસ્તાવેજ અપલોડ જરૂરી છે';

  @override
  String get finProAssignTaskBtn => 'કાર્ય સોંપો';

  @override
  String finProTaskAssignedNamed(String title, String client) {
    return 'ઓપરેશન કાર્ય \"$title\" સફળતાપૂર્વક $client ને સોંપવામાં આવ્યું.';
  }

  @override
  String finProTaskAssignedGeneric(String client) {
    return 'ઓપરેશન કાર્ય સફળતાપૂર્વક $client ને સોંપવામાં આવ્યું.';
  }

  @override
  String get finProFintechChecklistTitle =>
      'FIN-PRO-સોંપાયેલ કમ્પ્લાયન્સ ચેકલિસ્ટ';

  @override
  String get finProFintechChecklistDesc =>
      'આ તમારા કનેક્ટેડ FIN-PRO દ્વારા તમારા ખાતાને સોંપવામાં આવેલ લાઇવ કમ્પ્લાયન્સ અને ઓડિટ ક્રિયાઓ છે. રીઅલ ટાઇમમાં સ્થિતિ સિંક કરવા માટે તેમને \'પૂર્ણ\' અથવા \'પ્રગતિમાં\' તરીકે ચિહ્નિત કરો.';

  @override
  String get finProTaskDetailsUpper => 'કાર્ય વિગતો';

  @override
  String get finProFilingStatusActionUpper => 'ફાઇલિંગ સ્થિતિ / ક્રિયા';

  @override
  String get finProUploadedLabel => 'અપલોડ થયેલ';

  @override
  String get finProAccountantConnection => 'એકાઉન્ટન્ટ\nકનેક્શન';

  @override
  String get finProConnectedBadge => 'જોડાયેલ';

  @override
  String finProAuthAccountantPartner(String date) {
    return 'અધિકૃત એકાઉન્ટન્ટ પાર્ટનર • $date થી જોડાયેલ';
  }

  @override
  String get finProSecurityClearanceTitle =>
      'સુરક્ષા મંજૂરી અને વહેંચાયેલ વિશેષાધિકારો:';

  @override
  String get finProPrivGstTitle => 'GST અને ટેક્સ રેકોર્ડ તપાસો';

  @override
  String get finProPrivGstSub => 'ઇનપુટ ક્રેડિટ અને ફાઇલિંગ સ્થિતિ ચકાસે છે';

  @override
  String get finProPrivFraudTitle =>
      'ઇન્વોઇસ અને છેતરપિંડીના જોખમોનું વિશ્લેષણ કરો';

  @override
  String get finProPrivFraudSub =>
      'શંકાસ્પદ ચુકવણીઓ અને વેરિઅન્સ સ્કોર્સ ફ્લેગ કરે છે';

  @override
  String get finProPrivIntlTitle => 'આંતરરાષ્ટ્રીય ખાતાઓ મેપ કરો';

  @override
  String get finProPrivIntlSub => 'IFRS / US GAAP લેઆઉટ મેપિંગ';

  @override
  String get finProPrivBankTitle => 'બેંક ફીડ વ્યવહારોનું સમાધાન કરો';

  @override
  String get finProPrivBankSub => 'ઇનબાઉન્ડ લેજર ચુકવણીઓ મેચ કરે છે';

  @override
  String get finProPortalCredsTitle =>
      'સરકારી અને કમ્પ્લાયન્સ પોર્ટલ ઓળખપત્રો (ખાનગી શેરિંગ)';

  @override
  String get finProPortalCredsDesc =>
      'તમે તેને શેર કરવાનું પસંદ કરો તે પછી જ તમારા કનેક્ટેડ ચાર્ટર્ડ એકાઉન્ટન્ટ / ઓડિટર આ ઓળખપત્રોને ઍક્સેસ કરી શકે છે.';

  @override
  String get finProShowPassword => 'પાસવર્ડ બતાવો';

  @override
  String get finProStatusLabel => 'સ્થિતિ: ';

  @override
  String get finProSharedWithCa => 'CA સાથે શેર કરેલ';

  @override
  String get finProNotShared => 'શેર કરેલ નથી';

  @override
  String finProSaveSharePortal(String portal) {
    return 'સાચવો અને CA સાથે $portal શેર કરો';
  }

  @override
  String get finProPortalsSupportedTitle =>
      'સમર્થિત કમ્પ્લાયન્સ અને ટેક્સ પોર્ટલ્સ';

  @override
  String get finProPaymentHistoryTitle => 'વ્યાવસાયિક સેવા ચુકવણી ઇતિહાસ';

  @override
  String get finProNoPaymentHistory =>
      'હજુ સુધી કોઈ ચુકવણી ઇતિહાસ નોંધાયેલ નથી.';

  @override
  String get finProChatHint => 'તમારા FIN-PRO પાર્ટનરને તમારો સંદેશ લખો...';

  @override
  String get finProIcaiAuditTitle => 'ICAI ઓળખપત્ર ઓડિટ અને ચકાસણી';

  @override
  String get finProIcaiAuditSubtitle =>
      'FIN-PRO સ્યુટ માટે વૈધાનિક ચાર્ટર્ડ એકાઉન્ટન્ટ નોંધણી માન્યતા';

  @override
  String get finProIcaiCopStatusLabel => 'સર્ટિફિકેટ ઓફ પ્રેક્ટિસ (COP) સ્થિતિ';

  @override
  String get finProIcaiDesigClassLabel => 'હોદ્દો / વર્ગીकरण';

  @override
  String get finProIcaiJurisdictionLabel => 'પ્રાદેશિક કાઉન્સિલ અધિકારક્ષેત્ર';

  @override
  String get finProIcaiRegOfficeLabel => 'નોંધાયેલ ઓફિસનું સરનામું';

  @override
  String get finProIcaiRegOfficeHint =>
      'ICAI રેકોર્ડ મુજબ ફર્મ અથવા પ્રેક્ટિસનું નોંધાયેલ સરનામું દાખલ કરો';

  @override
  String get finProIcaiSubmitInstitutional => 'સંસ્થાકીય ચકાસણી માટે સબમિટ કરો';

  @override
  String get finProCopActiveValid => 'સક્રિય (માન્ય COP ધરાવનાર)';

  @override
  String get finProCopInactiveTransfer => 'નિષ્ક્રિય / ટ્રાન્સફર હેઠળ';

  @override
  String get finProTabHome => 'હોમ';

  @override
  String get finProTabClients => 'ક્લાયન્ટ્સ';

  @override
  String get finProTabTasks => 'કાર્યો';

  @override
  String get finProTabTeams => 'ટીમો';

  @override
  String get finProTabTimeTracking => 'સમય ટ્રેકિંગ';

  @override
  String get finProTabWorkpaper => 'વર્કપેપર';

  @override
  String get finProTabSmartVouching => 'સ્માર્ટ વાઉચિંગ અને સેમ્પલર';

  @override
  String get finProTabFixedAsset => 'સ્થાયી મિલકત અને ઘસારો';

  @override
  String get finProTabDirectBrs => 'ડાયરેક્ટ બેંક BRS એન્જિન';

  @override
  String get finProTabRuleBook => 'નિયમ પુસ્તિકા';

  @override
  String get finProTabConsult => 'પરામર્શ';

  @override
  String get finProTabReports => 'અહેવાલો';

  @override
  String get finProTabSeniorCa => 'સીનિયર CA';

  @override
  String get finProTabTaxAuditor => 'ટેક્સ ઓડિટર';

  @override
  String get finProHeroTitle => 'ઓડિટર અને એડવાઇઝરી વર્કસ્પેસ';

  @override
  String get finProHeroSubtitle =>
      'વૈધાનિક અને ટેક્સ ઓડિટ મોડ્યુલ્સ અને ICAI ડિજિટલ વર્કપેપર્સ';

  @override
  String get finProBadgeIcaiVerified => 'ICAI ચકાસાયેલ';

  @override
  String get finProBadgeActivePractice => 'સક્રિય પ્રેક્ટિસ';

  @override
  String get finProComplianceScore => 'કમ્પ્લાયન્સ સ્કોર';

  @override
  String get finProStatutoryTrackers => 'વૈધાનિક ટ્રેકર્સ';

  @override
  String get finProClientPortfolios => 'ક્લાયન્ટ પોર્ટફોલિયો';

  @override
  String get finProIcaiDetailsBtn => 'ICAI વિગતો';

  @override
  String get finProVerifyIcaiBtn => 'ICAI ચકાસો';

  @override
  String get finProAddClientBtn => 'ક્લાયન્ટ ઉમેરો';

  @override
  String get finProHeroBanner => 'FIN-PRO ફર્મ એડવાઇઝરી વર્કસ્પેસ';

  @override
  String get finProActiveAuditsLabel => 'સક્રિય કમ્પ્લાયન્સ ઓડિટ';

  @override
  String get finProSigningPartner => 'સાઇનિંગ પાર્ટનર / ઓડિટર';

  @override
  String get finProIcaiAccreditedBadge => 'ICAI માન્યતા પ્રાપ્ત';

  @override
  String get finProVerificationRequiredBadge => 'ચકાસણી જરૂરી છે';

  @override
  String get finProVerifyIcaiPrompt =>
      'સ્વચાલિત UDIN જનરેશન અને વૈધાનિક ઈ-ફાઇલિંગ સક્ષમ કરવા માટે ICAI સભ્યપદ અને COP ચકાસો.';

  @override
  String get finProVerifyIcaiCredsBtn => 'ICAI ઓળખપત્ર ચકાસો';

  @override
  String get finProCredsVerifiedBtn => 'ઓળખપત્ર ચકાસાયેલ';

  @override
  String get finProStatTotalClients => 'કુલ પ્રેક્ટિસ ક્લાયન્ટ્સ';

  @override
  String get finProStatActiveTaxpayers => 'સક્રિય કરદાતા પોર્ટલ';

  @override
  String get finProStatAwaitingUploads => 'ક્લાયન્ટ અપલોડની રાહ';

  @override
  String get finProStatOutboundPending => 'આઉટબાઉન્ડ વિનંતીઓ બાકી';

  @override
  String get finProStatOpenTasks => 'ખુલ્લા કમ્પ્લાયન્સ કાર્યો';

  @override
  String get finProStatChecklistItems => 'ફાઇલિંગ ચેકલિસ્ટ આઇટમ્સ';

  @override
  String get finProStatTimesheetRecords => 'ટાઇમશીટ રેકોર્ડ્સ';

  @override
  String get finProStatLoggedBlocks => 'લોગ કરેલ કન્સલ્ટિંગ બ્લોક્સ';

  @override
  String get finProQuickActionsTitle => 'ઝડપી પ્રેક્ટિસ ક્રિયાઓ';

  @override
  String get finProQuickAddClient => 'નવો પ્રેક્ટિસ ક્લાયન્ટ ઉમેરો';

  @override
  String get finProQuickRequestDoc => 'ક્લાયન્ટ દસ્તાવેજની વિનંતી કરો';

  @override
  String get finProQuickCreateTask => 'ઓપરેશન કાર્ય બનાવો';

  @override
  String get finProActivateFinPro => 'FIN-PRO સક્રિય કરો';

  @override
  String get finProSelectPlanPrompt =>
      'સક્રિય કરવા માટે FIN-PRO સબ્સ્ક્રિપ્શન પ્લાન પસંદ કરો:';

  @override
  String get finProActivateBtn => 'સક્રિય કરો';

  @override
  String get finProRunComplianceScan => 'કમ્પ્લાયન્સ સ્કેન ચલાવો';

  @override
  String get finProRunScanBtn => 'સ્કેન ચલાવો';

  @override
  String get finProNoClientsScan =>
      'કમ્પ્લાયન્સ સ્કેન ચલાવવા માટે કોઈ કનેક્ટેડ ક્લાયન્ટ મળ્યા નથી.';

  @override
  String get finProNoIssuesDetected => 'કોઈ કમ્પ્લાયન્સ સમસ્યા મળી નથી.';

  @override
  String get finProCloseBtn => 'બંધ કરો';

  @override
  String get finProBackToTeams => 'ટીમો પર પાછા જાઓ';

  @override
  String get finProTeamInvitationsTitle => 'ટીમ આમંત્રણો અને વિનંતીઓ';

  @override
  String get finProTeamInvitationsSub =>
      'જોડાવાની વિનંતીઓ મંજૂર કરો અથવા બાકી આમંત્રણો ટ્રેક કરો.';

  @override
  String get finProNoPendingRequests => 'કોઈ બાકી વિનંતીઓ નથી';

  @override
  String get finProNoPendingRequestsSub =>
      'તમામ ટીમ આમંત્રણો અને સભ્ય વિનંતીઓ સંપૂર્ણપણે પ્રક્રિયા થઈ ગઈ છે.';

  @override
  String get finProIncomingInvitations => 'આવતા આમંત્રણો';

  @override
  String get finProOutgoingInvitations => 'જતા આમંત્રણો';

  @override
  String get finProAcceptBtn => 'સ્વીકારો';

  @override
  String get finProDeclineBtn => 'નકારો';

  @override
  String get finProRevokeBtn => 'રદ કરો';

  @override
  String get finProInvitationAccepted => 'આમંત્રણ સ્વીકારાયું';

  @override
  String get finProInvitationDeclined => 'આમંત્રણ નકારાયું';

  @override
  String get finProInvitationRevoked => 'આમંત્રણ રદ કરાયું';

  @override
  String get finProReportsTitle => 'ફાઇલિંગ કમ્પ્લાયન્સ અને માસ્ટર શીટ્સ';

  @override
  String get finProCompileMasterBtn => 'માસ્ટર ઓડિટ શીટ સંકલિત કરો';

  @override
  String get finProNoClientsInDb =>
      'વર્કસ્પેસ ડેટાબેઝમાં કોઈ પ્રેક્ટિસ ક્લાયન્ટ નોંધાયેલ નથી.';

  @override
  String get subHeaderTitle => 'સબ્સ્ક્રિપ્શન અને બિલિંગ';

  @override
  String get subHeaderSubtitle =>
      'તમારું સબ્સ્ક્રિપ્શન, સુવિધાઓ અને બિલિંગ ઇતિહાસ મેનેજ કરો.';

  @override
  String get subAnnualBillingCycle => 'વાર્ષિક બિલિંગ ચક્ર';

  @override
  String get subMonthlyBillingCycle => 'માસિક બિલિંગ ચક્ર';

  @override
  String get subActiveUpper => 'સક્રિય';

  @override
  String get subLoading => 'લોડ થઈ રહ્યું છે...';

  @override
  String get subFreePlan => 'ફ્રી પ્લાન';

  @override
  String get subConnectAccountPrompt =>
      'તમારા સક્રિય સબ્સ્ક્રિપ્શનની વિગતો જોવા માટે તમારું ખાતું કનેક્ટ કરો.';

  @override
  String subIncludedViaBundle(String plan, String email) {
    return '$plan બંડલ દ્વારા સમાવિષ્ટ ($email).';
  }

  @override
  String subActiveForUser(String user, String tier) {
    return '$user ($tier) માટે સક્રિય.';
  }

  @override
  String get subNextRenewalUpper => 'આગલું નવીકરણ';

  @override
  String get subSubscriptionUpper => 'સબ્સ્ક્રિપ્શન';

  @override
  String get subActivePlanPrefix => 'સક્રિય પ્લાન:  ';

  @override
  String get subPaymentNotConfirmedTitle => 'ચુકવણીની પુષ્ટિ થઈ નથી';

  @override
  String get subOrderNotFoundDefault =>
      'Cliks ને આ ઓર્ડર અથવા તેનું ચકાસણી એન્ડપોઇન્ટ મળ્યું નથી (HTTP 404). ફરીથી ચુકવણી કરતા પહેલા તમારો ઓર્ડર સંદર્ભ સાચવો અને સપોર્ટનો સંપર્ક કરો.';

  @override
  String get subRecheckStatus => 'સ્થિતિ ફરી તપાસો';

  @override
  String subPlanActivated(String plan) {
    return 'પ્લાન સક્રિય થયો: $plan';
  }

  @override
  String subPaymentStatusPendingMsg(String orderId, String status) {
    return 'ઓર્ડર $orderId માટે ચુકવણી હાલમાં \"$status\" છે. નવો ચાર્જ બનાવ્યા વિના ફરી ચકાસવા માટે સ્થિતિ ફરી તપાસો પર ટૅપ કરો.';
  }

  @override
  String subCouldNotConfirmOrder(String orderId, String statusSuffix) {
    return 'Cliks ઓર્ડર $orderId$statusSuffix ની પુષ્ટિ કરી શક્યું નથી. ફરી ચુકવણી કર્યા વિના ચકાસણી ફરી કરવા માટે સ્થિતિ ફરી તપાસો પર ટૅપ કરો.';
  }

  @override
  String subIncompleteCashfreeSession(String orderId) {
    return 'સર્વરે ઓર્ડર $orderId માટે અપૂર્ણ Cashfree સત્ર પરત કર્યું છે.';
  }

  @override
  String get subPaymentCancelled => 'ચુકવણી રદ કરવામાં આવી.';

  @override
  String subCashfreeConnectFailed(String orderId) {
    return 'Cliks ઓર્ડર $orderId માટે Cashfree ચેકઆઉટ સાથે કનેક્ટ થઈ શક્યું નથી. ફરી ચુકવણી કરતા પહેલા તમારો ઓર્ડર સંદર્ભ સાચવો અને સપોર્ટનો સંપર્ક કરો.';
  }

  @override
  String subUpgradePlanTitle(String plan) {
    return 'પ્લાન અપગ્રેડ કરો — $plan';
  }

  @override
  String subMonthlyAmountChip(int amount) {
    return 'માસિક (₹$amount)';
  }

  @override
  String subAnnualAmountChip(int amount) {
    return 'વાર્ષિક (₹$amount)';
  }

  @override
  String get subCustomerNameLabel => 'ગ્રાહકનું નામ';

  @override
  String get subCustomerEmailLabel => 'ગ્રાહકનો ઇમેઇલ';

  @override
  String get subCustomerPhoneLabel => 'ગ્રાહકનો ફોન (10 અંક)';

  @override
  String subOrderCreated(String orderId) {
    return 'ઓર્ડર બનાવ્યો: $orderId';
  }

  @override
  String subEnvironmentLabel(String env, String mode) {
    return 'પર્યાવરણ: $env ($mode)';
  }

  @override
  String get subOpenCashfreePayment => 'Cashfree ચુકવણી ખોલો';

  @override
  String get subErrFieldsRequired => 'નામ, ઇમેઇલ અને ફોન જરૂરી છે.';

  @override
  String subCreateOrderAmount(int amount) {
    return 'ઓર્ડર બનાવો (₹$amount)';
  }

  @override
  String subPlanVerifiedMsg(String status, String tier) {
    return 'પ્લાન ચકાસાયો ($status): $tier';
  }

  @override
  String get subVerifyActivatePlan => 'પ્લાન ચકાસો અને સક્રિય કરો';

  @override
  String get subAllPlansComparison => 'તમામ પ્લાનની તુલના';

  @override
  String get subAllPlansComparisonSub =>
      'સંપૂર્ણ 10-શ્રેણી સુવિધા તુલના વિસ્તૃત અથવા સંકુચિત કરવા ક્લિક કરો.';

  @override
  String get subAnnualToggle => 'વાર્ષિક';

  @override
  String get subSave20 => '20% બચાવો';

  @override
  String get subMonthlyToggle => 'માસિક';

  @override
  String get subPerMonthSlash => ' / મહિનો';

  @override
  String get subPerYearSlash => ' / વર્ષ';

  @override
  String get subFreeForever => 'હંમેશા માટે મફત';

  @override
  String subBilledMonthly(String price) {
    return 'માસિક બિલિંગ ($price/મહિનો)';
  }

  @override
  String get subProcessing => 'પ્રક્રિયા થઈ રહી છે...';

  @override
  String get subYourCurrentPlan => 'તમારો વર્તમાન પ્લાન';

  @override
  String get subYourActivePlan => 'તમારો સક્રિય પ્લાન';

  @override
  String get subSwitchToFree => 'ફ્રી પર સ્વિચ કરો';

  @override
  String get subUpgradeYourPlan => 'તમારો પ્લાન અપગ્રેડ કરો';

  @override
  String get subUpgradePlanBtn => 'પ્લાન અપગ્રેડ કરો';

  @override
  String get subDowngradeToFreeMsg =>
      'ફ્રી પર ડાઉનગ્રેડ કરવા માટે સપોર્ટનો સંપર્ક કરો અથવા નવીકરણ રદ કરો.';

  @override
  String get subWhatsIncludedUpper => 'શું શામેલ છે';

  @override
  String get subBackToSubscription => 'સબ્સ્ક્રિપ્શન પર પાછા જાઓ';

  @override
  String get subPlatformFeatures => 'પ્લેટફોર્મ સુવિધાઓ';

  @override
  String get subCompareQuotas => 'ચોક્કસ ક્વોટા અને પરિમાણોની તુલના કરો';

  @override
  String get subBillingHistoryTitle => 'બિલિંગ અને સ્ટેટમેન્ટ ઇતિહાસ';

  @override
  String get subInvoiceIdUpper => 'ઇન્વોઇસ ID';

  @override
  String get subBillingDateUpper => 'બિલિંગ તારીખ';

  @override
  String get subTierDetailsUpper => 'ટાયર વિગતો';

  @override
  String get subStatusUpper => 'સ્થિતિ';

  @override
  String get subAmountPaidUpper => 'ચૂકવેલ રકમ';

  @override
  String get subStatusPaid => 'ચૂકવેલ';

  @override
  String subSaveAmount(String amount) {
    return '₹$amount બચાવો';
  }

  @override
  String subEquivalentPerMonth(int amount) {
    return '(દર મહિને ₹$amount ની સમકક્ષ)';
  }

  @override
  String get subPlanFree => 'ફ્રી';

  @override
  String get subPlanStandard => 'સ્ટાન્ડર્ડ';

  @override
  String get subPlanGrowth => 'ગ્રોથ';

  @override
  String get subPlanElite => 'એલિટ';

  @override
  String get subPlanFreeWho =>
      'રોજિંદા ખરીદદારો અને સામાન્ય ખર્ચ ટ્રેકર્સ માટે.';

  @override
  String get subPlanStandardWho =>
      'સક્રિય બજેટર્સ, પરિવારો અને નિયમિત બિલ-વિભાજકો માટે.';

  @override
  String get subPlanGrowthWho =>
      'વધતા રોકાણકારો, પાવર બજેટર્સ અને સક્રિય ડીલ શોધનારાઓ માટે.';

  @override
  String get subPlanEliteWho =>
      'સંપત્તિ આયોજકો, સક્રિય રોકાણકારો અને SME ડીલ સહભાગીઓ માટે.';

  @override
  String get subAnnualBillStandard => 'વાર્ષિક ₹1,188 બિલ. વર્ષે ₹600 બચાવો.';

  @override
  String get subAnnualBillGrowth => 'વાર્ષિક ₹2,388 બિલ. વર્ષે ₹3,600 બચાવો.';

  @override
  String get subAnnualBillElite => 'વાર્ષિક ₹3,588 બિલ. વર્ષે ₹4,800 બચાવો.';

  @override
  String get subHeroWatchYour => 'જુઓ તમારી ';

  @override
  String get subHeroMoneyWorld => 'નાણાકીય દુનિયા';

  @override
  String get subHeroGrow => ' વધતા';

  @override
  String subShowCalcsLabel(String tier) {
    return '$tier કેલ્ક્યુલેટર બતાવો';
  }

  @override
  String subHideCalcsLabel(String tier) {
    return '$tier કેલ્ક્યુલેટર છુપાવો';
  }

  @override
  String get subCompareSubtitle =>
      'Free, Standard, Growth અને Elite માં 10 શ્રેણીઓ અને 60 સુવિધાઓની તુલના કરો.';

  @override
  String subBilledAnnuallyAt(String price) {
    return 'વાર્ષિક બિલિંગ $price / વર્ષ';
  }

  @override
  String get subCellAvailable => 'ઉપલબ્ધ';

  @override
  String get subCellLocked => 'લૉક કરેલ';

  @override
  String get subCellBasic => 'બેઝિક';

  @override
  String get subCellAdvanced => 'એડવાન્स्ड';

  @override
  String get subCellFullAccess => 'સંપૂર્ણ ઍક્સેસ';

  @override
  String get subCellNotListed => 'સૂચિબદ્ધ નથી';

  @override
  String get subCatDashboardTracking => 'ડેશબોર્ડ અને ટ્રેકિંગ';

  @override
  String get subCatInvestments => 'રોકાણ';

  @override
  String get subCatLoansDebt => 'લોન અને દેવું';

  @override
  String get subCatBillsRenewals => 'બિલ અને નવીકરણ';

  @override
  String get subCatReports => 'અહેવાલો';

  @override
  String get subCatBanking => 'બેંકિંગ';

  @override
  String get subCatGroupsSplits => 'જૂથો અને સ્પ્લિટ્સ';

  @override
  String get subCatPlannerWallets => 'પ્લાનર અને વોલેટ્સ';

  @override
  String get subCatStoreRewards => 'સ્ટોર લિંક્સ અને રિવોર્ડ્સ';

  @override
  String get subCatAnalyticsExtras => 'વિશ્લેષણ અને વધારાની સુવિધાઓ';

  @override
  String get subCatSecuritySupport => 'સુરક્ષા અને સપોર્ટ';

  @override
  String get subFeatDashFree =>
      'ડેશબોર્ડ, બજેટ પ્લાનર, બેઝિક આવક/ખર્ચ ટ્રેકિંગ';

  @override
  String get subFeatDashStandard =>
      'ડેશબોર્ડ, બજેટ પ્લાનર, સંપૂર્ણ આવક/ખર્ચ વ્યવસ્થાપન';

  @override
  String get subFeatDashGrowth =>
      'નાણાકીય ડેશબોર્ડ, બજેટ પ્લાનર, આવક, ખર્ચ, સેગ્રિગેશન ગોલ્સ';

  @override
  String get subFeatDashElite =>
      'સંપૂર્ણ નાણાકીય ડેશબોર્ડ, બજેટ પ્લાનર, સંપૂર્ણ આવક અને ખર્ચ વ્યવસ્થાપન';

  @override
  String get subFeatInvFree => 'રોકાણ પોર્ટફોલિયો (રીબેલેન્સિંગ સિવાય)';

  @override
  String get subFeatInvStandard => '5 રોકાણ તુલનાઓ';

  @override
  String get subFeatInvGrowth => '10 રોકાણ તુલનાઓ';

  @override
  String get subFeatInvElite => 'અમર્યાદિત રોકાણ તુલનાઓ અને સેગ્રિગેશન ગોલ્સ';

  @override
  String get subFeatLoanFree => 'બેઝિક લોન મેપ';

  @override
  String get subFeatLoanStandard => 'ડેટ સ્નોબોલ વિશ્લેષણ';

  @override
  String get subFeatLoanGrowth => 'એડવાન્સ્ડ લોન મેપ, ડેટ સ્નોબોલ અને એવેલાન્ચ';

  @override
  String get subFeatLoanElite =>
      'સંપૂર્ણ લોન વ્યવસ્થાપન અને દેવું ચુકવણી પ્લાનર';

  @override
  String get subFeatBillsFree => 'મેન્યુઅલ બિલ અને નવીકરણ';

  @override
  String get subFeatBillsStandard =>
      'મેન્યુઅલ બિલ, નવીકરણ, પોઇન્ટ ઇતિહાસ, વોરંટી વોલ્ટ';

  @override
  String get subFeatBillsGrowth =>
      'ઓટોમેટિક બિલ, નવીકરણ, વોરંટી વોલ્ટ, SpendWise (3 ઉત્પાદનો સુધી)';

  @override
  String get subFeatBillsElite =>
      'ઓટોમેટિક બિલ, નવીકરણ, વોરંટી વોલ્ટ, સંપૂર્ણ SpendWise';

  @override
  String get subFeatRepFree => 'માસિક નાણાકીય અહેવાલો';

  @override
  String get subFeatRepStandard => 'કસ્ટમ અહેવાલો, ડેટા નિકાસ';

  @override
  String get subFeatRepGrowth =>
      'એડવાન્સ્ડ અહેવાલો, CA ટેક્સ પેક, પોઇન્ટ ઇતિહાસ નિકાસ';

  @override
  String get subFeatRepElite => 'એડવાન્સ્ડ અહેવાલો, CA ટેક્સ પેક, ડેટા નિકાસ';

  @override
  String get subFeatBankFree => 'અમર્યાદિત વ્યવહારો';

  @override
  String get subFeatBankStandard => '2 બેંક ખાતા';

  @override
  String get subFeatBankGrowth =>
      'મેન્યુઅલ સમાધાન, 5 બેંક ખાતા, લો-બેલેન્સ ચેતવણીઓ';

  @override
  String get subFeatBankElite => 'ઓટો-સમાધાન, બલ્ક વાઉચર ઓડિટ, 10 બેંક ખાતા';

  @override
  String get subFeatGroupFree => '2 નાણાકીય જૂથો, 15 બિલ સ્પ્લિટ્સ';

  @override
  String get subFeatGroupStandard => '15 નાણાકીય જૂથો, અમર્યાદિત બિલ સ્પ્લિટ્સ';

  @override
  String get subFeatGroupGrowth =>
      'કનેક્ટેડ પીપલ નેટવર્ક, અમર્યાદિત જૂથો અને બિલ સ્પ્લિટ્સ';

  @override
  String get subFeatGroupElite =>
      'સંપૂર્ણ પીપલ નેટવર્ક, અમર્યાદિત જૂથો, દસ્તાવેજ અપલોડ અને રિમાઇન્ડર્સ સાથે સ્પ્લિટ એન્ડ કલેક્ટ';

  @override
  String get subFeatPlanFree => 'નાણાકીય પ્લાનર, 5 સેગ્રિગેશન વોલેટ્સ';

  @override
  String get subFeatPlanStandard => 'નાણાકીય પ્લાનર, 15 સેગ્રિગેશન વોલેટ્સ';

  @override
  String get subFeatPlanGrowth =>
      'નાણાકીય પ્લાનર, અમર્યાદિત સેગ્રિગેશન વોલેટ્સ';

  @override
  String get subFeatFinProStandard =>
      'FIN-PRO પૂર્વાવલોકન, નાણાકીય સાધનો, ઓડિટર આમંત્રણો';

  @override
  String get subFeatFinProGrowth =>
      'સંપૂર્ણ FIN-PRO, નાણાકીય સાધનો, ઓડિટર આમંત્રણો';

  @override
  String get subFeatFinProElite =>
      'સંપૂર્ણ FIN-PRO, નાણાકીય સાધનો, દસ્તાવેજ ડાઉનલોડ, ઓડિટર આમંત્રણો';

  @override
  String get subFeatStoreFree => '5 સ્ટોર લિંક્સ, સ્ટાન્ડર્ડ રેફરલ રિવોર્ડ્સ';

  @override
  String get subFeatStoreStandard => '10 સ્ટોર લિંક્સ, 1.5× રેફરલ રિવોર્ડ્સ';

  @override
  String get subFeatStoreGrowth =>
      '20 સ્ટોર લિંક્સ, ડીલ ક્રેડિટ્સ સાથે 2× રેફરલ રિવોર્ડ્સ';

  @override
  String get subFeatStoreElite =>
      'અમર્યાદિત સ્ટોર લિંક્સ, ડીલ ક્રેડિટ્સ સાથે 3× રેફરલ રિવોર્ડ્સ';

  @override
  String get subFeatAnaFree => 'બેઝિક વિશ્લેષણ, પોઇન્ટ ઇતિહાસ, કેલેન્ડર, નોટ્સ';

  @override
  String get subFeatAnaStandard =>
      'સ્ટાન્ડર્ડ વિશ્લેષણ, કેલેન્ડર, નોટ્સ, જાહેરાત-મુક્ત';

  @override
  String get subFeatAnaGrowth =>
      'એડવાન્સ્ડ વિશ્લેષણ, કેલેન્ડર, નોટ્સ, જાહેરાત-મુક્ત';

  @override
  String get subFeatAnaElite =>
      'તમામ વિશ્લેષણ કાર્ડ્સ, પોઇન્ટ ઇતિહાસ, કેલેન્ડર, નોટ્સ, જાહેરાત-મુક્ત';

  @override
  String get subFeatSecFree => 'SSL/TLS, બેઝિક સપોર્ટ';

  @override
  String get subFeatSecStandard => 'SSL/TLS, અગ્રતા સપોર્ટ';

  @override
  String get subFeatSecGrowthElite => 'SSL/TLS, સમર્પિત સપોર્ટ';

  @override
  String get plannerSubtitle =>
      'આગામી ટ્રાન્સફર અને કલેક્શન સરળતાથી શેડ્યૂલ અને મેનેજ કરો.';

  @override
  String get plannerTabPaymentPlanner => 'પેમેન્ટ પ્લાનર';

  @override
  String get plannerTabMyPlans => 'મારા પ્લાન્સ';

  @override
  String get plannerSchedulePayment => 'ચુકવણી શેડ્યૂલ કરો';

  @override
  String get plannerEditScheduledPayment => 'શેડ્યૂલ કરેલ ચુકવણી સંપાદित કરો';

  @override
  String get plannerScheduleNewPayment => 'નવી ચુકવણી શેડ્યૂલ કરો';

  @override
  String get plannerSelectAccountFirst => 'પહેલા એક ખાતું પસંદ કરો.';

  @override
  String get plannerPaymentScheduledSuccess => 'ચુકવણી સફળતાપૂર્વક શેડ્યૂલ થઈ.';

  @override
  String get plannerPaymentUpdatedSuccess => 'શેડ્યૂલ કરેલ ચુકવણી અપડેટ થઈ.';

  @override
  String get plannerActionFailed =>
      'ક્રિયા નિષ્ફળ ગઈ. કૃપા કરીને ફરી પ્રયાस કરો.';

  @override
  String get plannerFailedToLoad => 'શેડ્યૂલ કરેલ ચુકવણીઓ લોડ કરવામાં નિષ્ફળ.';

  @override
  String get plannerTotalScheduledUpper => 'કુલ શેડ્યૂલ';

  @override
  String get plannerTotalSendedUpper => 'કુલ મોકલેલ';

  @override
  String get plannerTotalReceivedUpper => 'કુલ પ્રાપ્ત';

  @override
  String get plannerPendingTaskUpper => 'બાકી કાર્ય';

  @override
  String get plannerTotalScheduled => 'કુલ શેડ્યૂલ';

  @override
  String get plannerTotalSended => 'કુલ મોકલેલ';

  @override
  String get plannerTotalReceived => 'કુલ પ્રાપ્ત';

  @override
  String get plannerPendingTask => 'બાકી કાર્ય';

  @override
  String plannerNPlans(int count) {
    return '$count પ્લાન્સ';
  }

  @override
  String plannerNActive(int count) {
    return '$count સક્રિય';
  }

  @override
  String get plannerBannerUpper => 'રિકરિંગ પેમેન્ટ પ્લાનર';

  @override
  String get plannerAutoScheduleUpper => 'ઓટો-શેડ્યૂલ';

  @override
  String get plannerFilterAll => 'બધા';

  @override
  String get plannerFilterSend => 'મોકલો';

  @override
  String get plannerFilterReceived => 'પ્રાપ્ત';

  @override
  String get plannerSearchSchedules => 'શેડ્યૂલ શોધો...';

  @override
  String get plannerMarkPending => 'બાકી તરીકે ચિહ્નિત કરો';

  @override
  String get plannerMarkCompleted => 'પૂર્ણ તરીકે ચિહ્નિત કરો';

  @override
  String get plannerStatusUpdated => 'સ્થિતિ અપડેટ થઈ.';

  @override
  String get plannerPaymentDeleted => 'શેડ્યૂલ કરેલ ચુકવણી કાઢી નાખી.';

  @override
  String get plannerNoScheduledPayments => 'કોઈ શેડ્યૂલ કરેલ ચુકવણી મળી નથી.';

  @override
  String get plannerSelectAccountTitle => 'એક ખાતું પસંદ કરો';

  @override
  String get plannerSelectAccountBody =>
      'શેડ્યૂલ કરેલ ચુકવણીઓ લોડ અને મેનેજ કરવા માટે ટોચના બારમાં સક્રિય ખાતું પસંદ કરો.';

  @override
  String get plannerAccountChangedErr =>
      'સક્રિય ખાતું બદલાયું છે. ચાલુ રાખવા માટે આ ફોર્મ ફરીથી ખોલો.';

  @override
  String get plannerFailedToSchedule =>
      'ચુકવણી શેડ્યૂલ કરવામાં નિષ્ફળ. કૃપા કરીને ફરી પ્રયાસ કરો.';

  @override
  String get plannerIAmSending => 'હું મોકલું છું';

  @override
  String get plannerIAmReceiving => 'હું મેળવું છું';

  @override
  String get plannerReferenceNameUpper => 'સંદર્ભ નામ';

  @override
  String get plannerReferenceNameHint => 'દા.ત. માસિક ભાડું, ક્લાયન્ટ ચુકવણી';

  @override
  String get plannerAmountInrUpper => 'રકમ (₹)';

  @override
  String get plannerScheduledDateUpper => 'શેડ્યૂલ તારીખ';

  @override
  String get plannerAddGoalTitle => 'નાણાકીય લક્ષ્ય ઉમેરો';

  @override
  String get plannerGoalTitleLabel => 'લક્ષ્ય શીર્ષक';

  @override
  String get plannerSaveGoalBtn => 'લક્ષ્ય સાચવો';

  @override
  String get myPlansSubtitle =>
      'એક જ જગ્યાએ તમારા નાણાકીય પ્લાન્સ બનાવો, મેનેજ કરો અને ટ્રેક કરો.';

  @override
  String get myPlansLocalNotice => 'પ્લાન્સ હાલમાં આ ઉપકરણ પર સંગ્રહિત છે.';

  @override
  String get myPlansAddPlan => 'પ્લાન ઉમેરો';

  @override
  String get myPlansEditPlan => 'પ્લાન સંપાદિત કરો';

  @override
  String get myPlansDeletePlan => 'પ્લાન કાઢી નાખો';

  @override
  String get myPlansEnterPlanName => 'કૃપા કરીને પ્લાનનું નામ દાખલ કરો.';

  @override
  String get myPlansTotalPlansUpper => 'કુલ પ્લાન્સ';

  @override
  String get myPlansTotalBudgetUpper => 'કુલ આયોજિત બજેટ';

  @override
  String get myPlansTotalSavedUpper => 'કુલ બચત';

  @override
  String get myPlansTotalPaidUpper => 'કુલ ચૂકવેલ રકમ';

  @override
  String get myPlansCompletedUpper => 'પૂર્ણ થયેલ પ્લાન્સ';

  @override
  String get myPlansRemainingUpper => 'બાકી જરૂરી ભંડોળ';

  @override
  String get myPlansEmptyInitial =>
      'હજુ સુધી કોઈ પ્લાન નથી. શરૂ કરવા માટે પ્લાન ઉમેરો પસંદ કરો.';

  @override
  String get myPlansEmptyFiltered =>
      'તમારી વર્તમાન શોધ અથવા ફિલ્ટર્સ સાથે કોઈ પ્લાન મેળ ખાતો નથી.';

  @override
  String get myPlansSearchHint => 'પ્લાન્સ શોધો';

  @override
  String get myPlansAllCategories => 'તમામ શ્રેણીઓ';

  @override
  String get myPlansAllStatuses => 'તમામ સ્થિતિઓ';

  @override
  String get myPlansCatEducation => 'શિક્ષણ';

  @override
  String get myPlansCatWedding => 'લગ્ન';

  @override
  String get myPlansCatTravel => 'મુસાફરી';

  @override
  String get myPlansCatHealthcare => 'આરોગ્યસેવા';

  @override
  String get myPlansCatHome => 'ઘર';

  @override
  String get myPlansStatusUpcoming => 'આગામી';

  @override
  String get myPlansStatusInProgress => 'ચાલુ';

  @override
  String get myPlansStatusCompleted => 'પૂર્ણ';

  @override
  String get myPlansPlannedBudget => 'આયોજિત બજેટ';

  @override
  String get myPlansSaved => 'બચાવેલ';

  @override
  String get myPlansRemaining => 'બાકી';

  @override
  String myPlansPctReady(String pct) {
    return '$pct% તૈયાર';
  }

  @override
  String get myPlansReset => 'રીસેટ';

  @override
  String get myPlansSavePlan => 'પ્લાન સાચવો';

  @override
  String get myPlansPlanDetails => 'પ્લાનની વિગતો';

  @override
  String get myPlansPlanName => 'પ્લાનનું નામ';

  @override
  String get myPlansNameYourPlan => 'તમારા પ્લાનનું નામ આપો';

  @override
  String get myPlansCategory => 'શ્રેણી';

  @override
  String get myPlansTargetDate => 'લક્ષ્ય તારીખ';

  @override
  String get myPlansOptionalTargetDate => 'વૈકલ્પિક લક્ષ્ય તારીખ';

  @override
  String get myPlansStatus => 'સ્થિતિ';

  @override
  String get myPlansNotesOptional => 'નોંધો (વૈકલ્પિક)';

  @override
  String get myPlansNotesHint => 'તમારા પ્લાન વિશે વિગતો ઉમેરો';

  @override
  String get myPlansPaymentsFunding => 'ચુકવણી અને ભંડોળ';

  @override
  String get myPlansCalcSummary => 'ગણતરીનો સારાંશ';

  @override
  String get myPlansFinancialBreakdown => 'નાણાકીય વિભાજન';

  @override
  String get myPlansEnterValidExpenses =>
      'તમારું ભંડોળ વિભાજન જોવા માટે માન્ય ખર્ચ દાખલ કરો.';

  @override
  String get subTrialWorkspaceRunning =>
      'તમારું વર્કસ્પેસ Books ટ્રાયલ પ્લાન પર ચાલી રહ્યું છે.';

  @override
  String subTrialDaysRemaining(int days) {
    return '$days દિવસ બાકી';
  }

  @override
  String get topNavOpenMenu => 'મેનૂ ખોલો';

  @override
  String get topNavGlobalSearch => 'ગ્લોબલ શોધ';

  @override
  String get topNavGlobalSearchHint => 'શોધ — પેજ, ટૂલ્સ, ફીચર્સ';

  @override
  String get topNavSearchPagesHint => 'પેજ, ફીચર્સ અને ટૂલ્સ શોધો...';

  @override
  String topNavFeaturesFound(int count) {
    return '$count ફીચર્સ મળ્યાં';
  }

  @override
  String get topNavSearchNavHint => '↑↓ નેવિગેટ  •  Enter પસંદ  •  Esc બંધ કરો';

  @override
  String get topNavSearchNoMatch => 'કોઈ મેળ ખાતું પેજ નથી. મેનૂ નામ અજમાવો.';

  @override
  String get topNavQuickToolbar => 'ક્વિક ટૂલબાર';

  @override
  String get topNavPosSettings => 'POS સેટિંગ્સ';

  @override
  String get topNavPosMenu => 'POS મેનૂ';

  @override
  String get topNavSelectPosWarehouse => 'POS વેરહાઉસ પસંદ કરો';

  @override
  String get topNavHoldCarts => 'હોલ્ડ કાર્ટ્સ';

  @override
  String get topNavSalesHistory => 'વેચાણ ઇતિહાસ';

  @override
  String get topNavQuickAddProduct => 'ઝડપી પ્રોડક્ટ ઉમેરો';

  @override
  String get topNavFinProAuditHub => 'FIN-PRO ઓડિટ હબ';

  @override
  String get topNavAccountSettings => 'એકાઉન્ટ સેટિંગ્સ';

  @override
  String get topNavOpenToolbar => 'ટૂલબાર ખોલો';

  @override
  String get topNavCloseToolbar => 'ટૂલબાર બંધ કરો';

  @override
  String get topNavUserFallback => 'વપરાશકર્તા';

  @override
  String get topNavPldShort => 'PLD';

  @override
  String topNavPointsLabel(String points) {
    return '$points પોઇન્ટ્સ';
  }

  @override
  String topNavUnreadCount(int count) {
    return '$count ન વાંચેલ';
  }

  @override
  String get topNavMarkAllRead => 'બધું વાંચેલું ચિહ્નિત કરો';

  @override
  String get topNavMarkAsRead => 'વાંચેલું ચિહ્નિત કરો';

  @override
  String get topNavRead => 'વાંચેલું';

  @override
  String get topNavNoNotifications => 'હજી સુધી કોઈ સૂચનાઓ નથી.';

  @override
  String get topNavNotificationFallback => 'સૂચના';

  @override
  String get topNavLedger => 'ખાતાવહી';

  @override
  String get topNavCatSystem => 'સિસ્ટમ';

  @override
  String get topNavCatAudit => 'ઓડિટ';

  @override
  String get topNavKindPage => 'પેજ';

  @override
  String get topNavKindModule => 'મોડ્યુલ';

  @override
  String get topNavSearchTitleAccounting => 'હિસાબ અને ખાતાવહી';

  @override
  String get topNavSearchDescAccounting =>
      'ડબલ-એન્ટ્રી જનરલ લેજર, ડે-બુક અને ખાતાઓ';

  @override
  String get topNavSearchTitleProfileKyc => 'વપરાશકર્તા પ્રોફાઇલ અને KYC';

  @override
  String get topNavSearchDescProfileKyc =>
      'પ્રોફાઇલ વિગતો, વ્યવસાયનું નામ અને ઇમેઇલ';

  @override
  String get topNavSearchTitleBooksWs => 'બુક્સ વર્કસ્પેસ';

  @override
  String get topNavSearchDescBooksWs => 'એન્ટરપ્રાઇઝ ERP, ઇન્વોઇસિંગ અને ખાતાઓ';

  @override
  String get topNavSearchDescFinPro =>
      'ચાર્ટર્ડ એકાઉન્ટન્ટ પોર્ટલ, કલમ 43B(h) MSME અને ફોર્મ 3CD';

  @override
  String get topNavSearchDescPlanner =>
      'નિર્ધારિત અને આગામી ચુકવણીની યોજના બનાવો';

  @override
  String get topNavSearchTitleEduPlanner => 'શિક્ષણ ફી અને સેમેસ્ટર પ્લાનર';

  @override
  String get topNavSearchDescEduPlanner =>
      'શૈક્ષણિક ખર્ચ અને સેમેસ્ટર ચુકવણીની યોજના બનાવો';

  @override
  String get topNavSearchDescDashboard => 'તમારા ખાતાઓ અને બેલેન્સની ઝલક';

  @override
  String get topNavSearchDescFalc =>
      'બચત, લોન અને કર માટે નાણાકીય કેલ્ક્યુલેટર';

  @override
  String get topNavSearchDescIncome => 'આવક અને મળેલી ચુકવણી';

  @override
  String get topNavSearchDescExpenses =>
      'તમારા વ્યવસાયના ખર્ચ રેકોર્ડ કરો અને સમીક્ષા કરો';

  @override
  String get topNavSearchDescPurchases => 'ખરીદી ઇન્વોઇસ અને વિગતો';

  @override
  String get topNavSearchTitleReports => 'રિપોર્ટ્સ અને એનાલિટિક્સ';

  @override
  String get topNavSearchDescReports => 'વ્યવસાય રિપોર્ટ્સ અને નાણાકીય માહિતી';

  @override
  String get topNavSearchTitlePaymentsWs => 'પેમેન્ટ્સ વર્કસ્પેસ';

  @override
  String get topNavSearchDescPaymentsWs => 'વ્યવહારો, આયોજન અને નાણાકીય સાધનો';

  @override
  String get topNavSearchDescTransactions =>
      'ચુકવણી વ્યવહારોની સમીક્ષા અને સંચાલન કરો';

  @override
  String get topNavSearchDescSegregation =>
      'ચુકવણીઓને વર્ગીકૃત અને વ્યવસ્થિત કરો';

  @override
  String get topNavSearchDescSplitCollect =>
      'વહેંચાયેલા ખર્ચને વિભાજિત કરો અને ચુકવણી એકત્રિત કરો';

  @override
  String get topNavSearchTitleFinTools => 'નાણાકીય સાધનો';

  @override
  String get topNavSearchDescFinTools =>
      'સિમ્યુલેટર્સ, નાણાકીય યોજનાઓ અને રોકાણ સાધનો';

  @override
  String get topNavSearchDescPeople => 'લોકો, સંપર્કો અને સંબંધિત રેકોર્ડ્સ';

  @override
  String get topNavSearchDescTradingDocs =>
      'નાણાકીય શિક્ષણ અને ટ્રેડિંગ સંસાધનો';

  @override
  String get topNavSearchTitlePld => 'પાર્ટનર લોન્ચ ડેસ્ક';

  @override
  String get topNavSearchDescPld =>
      'પાર્ટનર લોન્ચ ડેસ્ક — ટૂંક સમયમાં આવી રહ્યું છે';

  @override
  String get topNavSearchDescReferEarn => 'સંપર્કોને આમંત્રિત અને રેફર કરો';

  @override
  String get topNavSearchDescSettings => 'તમારી એપ્લિકેશન પસંદગીઓ ગોઠવો';

  @override
  String get topNavSearchDescHelp => 'સપોર્ટ અને માર્ગદર્શન';

  @override
  String get acctMenuPrimaryToast => 'એકાઉન્ટ પ્રાથમિક તરીકે સેટ છે.';

  @override
  String get acctMenuMakePrimary => 'પ્રાથમિક બનાવો';

  @override
  String get acctMenuManageAccount => 'તમારું એકાઉન્ટ મેનેજ કરો';

  @override
  String get acctMenuManageBranches => 'શાખાઓ મેનેજ કરો';

  @override
  String get acctMenuManageSubIds => 'SubIDs મેનેજ કરો';

  @override
  String get acctMenuAddAnother => 'બીજું એકાઉન્ટ ઉમેરો';

  @override
  String get acctMenuSignOutAll => 'બધા એકાઉન્ટમાંથી સાઇન આઉટ કરો';

  @override
  String get acctMenuSignOut => 'સાઇન આઉટ';

  @override
  String get dashSubtitle =>
      'તમારી અંગત નાણાકીય અને કામગીરીની વિગતો મોનિટર કરો.';

  @override
  String get dashAllTime => 'બધો સમય';

  @override
  String get dashCalendar => 'કેલેન્ડર';

  @override
  String get dashCustomiseDashboard => 'ડેશબોર્ડ કસ્ટમાઇઝ કરો';

  @override
  String get dashCustomize => 'કસ્ટમાઇઝ';

  @override
  String get dashFromLabel => 'થી:';

  @override
  String get dashToLabel => 'સુધી:';

  @override
  String get dashIncomeRecorded => 'નોંધાયેલ આવક';

  @override
  String get dashRecordedSpend => 'નોંધાયેલ ખર્ચ';

  @override
  String get dashSafeToSpend => 'ખર્ચવા માટે સુરક્ષિત';

  @override
  String get dashDeficitBalance => 'ખાધ બેલેન્સ';

  @override
  String get dashActiveInvestmentsUpper => 'સક્રિય\nરોકાણો';

  @override
  String get dashPortfolioValue => 'પોર્ટફોલિયો મૂલ્ય';

  @override
  String get dashActivePeopleUpper => 'સક્રિય લોકો';

  @override
  String dashContactsCount(int count) {
    return '$count સંપર્કો';
  }

  @override
  String get dashSavedContacts => 'સાચવેલા સંપર્કો';

  @override
  String get dashActiveSegregationsUpper => 'સક્રિય\nવિભાજન';

  @override
  String dashRecordsCount(int count) {
    return '$count રેકોર્ડ્સ';
  }

  @override
  String get dashActiveGoals => 'સક્રિય લક્ષ્યો';

  @override
  String get dashQuickActionCenter => 'ક્વિક એક્શન સેન્ટર';

  @override
  String get dashManage => 'મેનેજ કરો';

  @override
  String get dashManageShortcuts => 'શૉર્ટકટ્સ મેનેજ કરો';

  @override
  String get dashFinancialInsights => 'નાણાકીય માહિતી';

  @override
  String get dashAddCards => 'કાર્ડ્સ ઉમેરો';

  @override
  String dashIncomeVsExpenseActivity(int year) {
    return '$year માટે માસિક આવક અને ખર્ચ પ્રવૃત્તિ.';
  }

  @override
  String dashNoMatchingTransactionsYear(int year) {
    return '$year માટે કોઈ મેળ ખાતા વ્યવહારો નથી.';
  }

  @override
  String dashIncShort(String amount) {
    return 'આવક: $amount';
  }

  @override
  String dashExpShort(String amount) {
    return 'ખર્ચ: $amount';
  }

  @override
  String get dashActiveWalletsUpper => 'સક્રિય વૉલેટ્સ';

  @override
  String dashEstablishedCount(int count) {
    return '$count સ્થાપિત';
  }

  @override
  String get dashTargetSavedUpper => 'લક્ષ્ય બચત';

  @override
  String get dashSummaryKpiCards => 'સારાંશ KPI કાર્ડ્સ';

  @override
  String get dashIncomeVsExpenseChart => 'આવક વિરુદ્ધ ખર્ચ ચાર્ટ';

  @override
  String get dashFundSegregationCard => 'ફંડ વિભાજન કાર્ડ';

  @override
  String get dashConfigureQuickActions => 'ક્વિક એક્શન્સ ગોઠવો';

  @override
  String get dashConfigureQuickActionsSub =>
      'તમારા સૌથી વધુ વપરાતા વર્કફ્લોને સીધા ડેશબોર્ડ પર પિન કરો.';

  @override
  String get dashSaveConfiguration => 'ગોઠવણી સાચવો';

  @override
  String dashShortcutsActiveCount(int active, int total) {
    return '$total માંથી $active શૉર્ટકટ્સ સક્રિય';
  }

  @override
  String dashActiveCountShort(int active, int total) {
    return '$total માંથી $active સક્રિય';
  }

  @override
  String get dashSelectAll => 'બધું પસંદ કરો';

  @override
  String get dashDeselectAll => 'બધું નાપસંદ કરો';

  @override
  String get dashScNewInvoice => 'નવું ઇન્વોઇસ';

  @override
  String get dashScSalesOrders => 'સેલ્સ ઓર્ડર્સ';

  @override
  String get dashScAddProduct => 'પ્રોડક્ટ ઉમેરો';

  @override
  String get dashScPosBilling => 'POS બિલિંગ';

  @override
  String get dashScAttendance => 'હાજરી';

  @override
  String get dashScSuppliers => 'સપ્લાયર્સ';

  @override
  String get dashScAddCustomer => 'ગ્રાહક ઉમેરો';

  @override
  String get dashScNewPurchasePo => 'નવું ખરીદી PO';

  @override
  String get dashScStaffClaim => 'સ્ટાફ ક્લેમ';

  @override
  String get dashScOnboardStaff => 'સ્ટાફ ઉમેરો';

  @override
  String get dashScGstRecords => 'GST રેકોર્ડ્સ';

  @override
  String get dashScMarketingHub => 'માર્કેટિંગ હબ';

  @override
  String get dashScPurchaseBills => 'ખરીદી બિલો';

  @override
  String get dashScNewPurchaseBill => 'નવું ખરીદી બિલ';

  @override
  String get dashScPurchaseReturns => 'ખરીદી રિટર્ન';

  @override
  String get dashScNewPurchaseReturn => 'નવું ખરીદી રિટર્ન';

  @override
  String get dashScSalesReturns => 'વેચાણ રિટર્ન';

  @override
  String get dashScStockManagement => 'સ્ટોક મેનેજમેન્ટ';

  @override
  String get dashScGodownWarehouse => 'ગોડાઉન/વેરહાઉસ';

  @override
  String get dashScBarcodeGenerator => 'બારકોડ જનરેટર';

  @override
  String get dashScPaymentsLedger => 'પેમેન્ટ્સ લેજર';

  @override
  String get dashScCompanyWallet => 'કંપની વૉલેટ';

  @override
  String get dashScLoyaltyRewards => 'લોયલ્ટી રિવોર્ડ્સ';

  @override
  String get dashScStaffPayroll => 'સ્ટાફ પગાર';

  @override
  String get dashScDoubleEntry => 'ડબલ એન્ટ્રી એકાઉન્ટિંગ';

  @override
  String get dashScDeliveryChallan => 'ડિલિવરી ચલણ';

  @override
  String get dashScThemeCustomization => 'થીમ કસ્ટમાઇઝેશન';

  @override
  String get dashCardFinancialOverviewDesc =>
      'બજેટ સામે બેલેન્સ, કેશ ફ્લો અને ખર્ચ માટે ગેજ મીટર.';

  @override
  String get dashCardBalanceTrend => 'બેલેન્સ ટ્રેન્ડ';

  @override
  String get dashCardBalanceTrendDesc =>
      'અગાઉના સમયગાળાની સરખામણી સાથે ખાતાના બેલેન્સનો ટ્રેન્ડ.';

  @override
  String get dashCardExpensesStructure => 'ખર્ચનું માળખું';

  @override
  String get dashCardExpensesStructureDesc =>
      'શ્રેણીઓ અને ટકાવારીમાં કુલ ખર્ચનું વિભાજન.';

  @override
  String get dashCardCashFlowTrend => 'કેશ ફ્લો ટ્રેન્ડ';

  @override
  String get dashCardCashFlowTrendDesc =>
      'આવક, ખર્ચ અને ચોખ્ખા કેશ ફ્લોની સરખામણી કરતો ચાર્ટ.';

  @override
  String get dashCardExpCatTrend => 'ખર્ચ શ્રેણી ટ્રેન્ડ';

  @override
  String get dashCardExpCatTrendDesc =>
      'ખર્ચની શ્રેણીઓમાં તારીખ મુજબનો ખર્ચ દર્શાવતો ચાર્ટ.';

  @override
  String get dashCardNatureOfSpending => 'ખર્ચનો પ્રકાર';

  @override
  String get dashCardNatureOfSpendingDesc =>
      'ફરજિયાત, જરૂરિયાત અને ઇચ્છા મુજબ ખર્ચનું વિશ્લેષણ કરો.';

  @override
  String get dashCardLastRecords => 'છેલ્લા રેકોર્ડ્સ';

  @override
  String get dashCardLastRecordsDesc =>
      'તારીખ અને સમય મુજબ ગોઠવેલી નવીનતમ આવક અને ખર્ચની નોંધો.';

  @override
  String get dashCardDailyAllowance => 'દૈનિક ખર્ચ મર્યાદા';

  @override
  String get dashCardDailyAllowanceDesc =>
      'બાકીના માસિક બજેટ અને દિવસોના આધારે દૈનિક મર્યાદા.';

  @override
  String get dashCardNoSpendStreak => 'ખર્ચ-વિનાની શ્રેણી';

  @override
  String get dashCardNoSpendStreakDesc =>
      'ખર્ચ વિનાના સતત દિવસો અને સાપ્તાહિક પ્રગતિ ટ્રૅક કરો.';

  @override
  String get dashCardUpcomingCommitments => 'આગામી નાણાકીય જવાબદારીઓ';

  @override
  String get dashCardUpcomingCommitmentsDesc =>
      'બાકી બિલો, નિર્ધારિત ચુકવણી, નવીકરણ અને લોન/EMI બાકી.';

  @override
  String get dashCardSpendingCalendar => 'ખર્ચ કેલેન્ડર';

  @override
  String get dashCardSpendingCalendarDesc =>
      'દૈનિક ખર્ચની તીવ્રતા અને વિગતો દર્શાવતું માસિક કેલેન્ડર.';

  @override
  String get dashCardSavingsRateDesc =>
      'પસંદ કરેલ સમયગાળા દરમિયાન બચાવેલી આવકની ટકાવારી.';

  @override
  String get dashAddAnalyticsCardsTitle => 'નાણાકીય વિશ્લેષણ કાર્ડ્સ ઉમેરો';

  @override
  String get dashAddAnalyticsCardsSub =>
      'તમારા ડેશબોર્ડમાં ઉમેરવા માટે વિજેટ્સ પસંદ કરો.';

  @override
  String get dashAlreadyAdded => 'પહેલેથી ઉમેરેલ છે';

  @override
  String get dashSamplePreview => 'નમૂના પૂર્વાવલોકન';

  @override
  String dashCardsSelectedCount(int count) {
    return '$count કાર્ડ્સ પસંદ';
  }

  @override
  String get dashAddSelectedCards => 'પસંદ કરેલ કાર્ડ્સ ઉમેરો';

  @override
  String get dashSelectPeriod => 'સમયગાળો પસંદ કરો';

  @override
  String get dash7Days => '7 દિવસ';

  @override
  String get dash30Days => '30 દિવસ';

  @override
  String get dash90Days => '90 દિવસ';

  @override
  String get dashCurrentBalance => 'વર્તમાન બેલેન્સ';

  @override
  String dashPrevAmount(String amount) {
    return 'અગાઉ: $amount';
  }

  @override
  String get dashAvailableAccountBalance => 'ઉપલબ્ધ ખાતાનું બેલેન્સ';

  @override
  String get dashIncomeAboveZero => 'આવક (શૂન્યથી ઉપર)';

  @override
  String get dashExpensesBelowZero => 'ખર્ચ (શૂન્યથી નીચે)';

  @override
  String get dashNetCashFlow => 'ચોખ્ખો કેશ ફ્લો';

  @override
  String get dashNoRecordsFound =>
      'હજી સુધી કોઈ આવક કે ખર્ચના રેકોર્ડ મળ્યા નથી.';

  @override
  String get dashNoMonthlyBudget => 'હજી સુધી માસિક બજેટ સેટ કરેલ નથી.';

  @override
  String get dashSetBudget => 'બજેટ સેટ કરો';

  @override
  String dashPerDayAmount(String amount) {
    return '$amount / દિવસ';
  }

  @override
  String dashDaysLeftInclToday(int days) {
    return 'આજ સહિત $days દિવસ બાકી';
  }

  @override
  String get dashBudget => 'બજેટ';

  @override
  String get dashSpent => 'ખર્ચેલ';

  @override
  String get dashNext7D => 'આગલા 7દિ';

  @override
  String get dashNext15D => 'આગલા 15દિ';

  @override
  String get dashNext30D => 'આગલા 30દિ';

  @override
  String dashTotalColonAmount(String amount) {
    return 'કુલ: $amount';
  }

  @override
  String dashNoPendingCommitments(int days) {
    return 'આગલા $days દિવસોમાં કોઈ બાકી જવાબદારી નથી.';
  }

  @override
  String get dashDuePrefix => 'નિયત તારીખ';

  @override
  String get dashCurrentStreak => 'વર્તમાન શ્રેણી';

  @override
  String get dashLongest => 'સૌથી લાંબી';

  @override
  String dashDaysCount(int days) {
    return '$days દિવસ';
  }

  @override
  String get dashBasedOnRecordedExpenses => 'નોંધાયેલા ખર્ચના આધારે.';

  @override
  String get dashHighestPrefix => 'સૌથી વધુ:';

  @override
  String dashNoSpendDaysCount(int days) {
    return 'ખર્ચ-વિનાના દિવસો: $days';
  }

  @override
  String get dashMust => 'ફરજિયાત';

  @override
  String get dashNeed => 'જરૂરિયાત';

  @override
  String get dashWant => 'ઇચ્છા';

  @override
  String get dashUnclassified => 'અવર્ગીકૃત';

  @override
  String get dashDayMon => 'સોમ';

  @override
  String get dashDayTue => 'મંગળ';

  @override
  String get dashDayWed => 'બુધ';

  @override
  String get dashDayThu => 'ગુરુ';

  @override
  String get dashDayFri => 'શુક્ર';

  @override
  String get dashDaySat => 'શનિ';

  @override
  String get dashDaySun => 'રવિ';

  @override
  String get dashMonthJanShort => 'જાન્યુ';

  @override
  String get dashMonthFebShort => 'ફેબ્રુ';

  @override
  String get dashMonthMarShort => 'માર્ચ';

  @override
  String get dashMonthAprShort => 'એપ્રિ';

  @override
  String get dashMonthMayShort => 'મે';

  @override
  String get dashMonthJunShort => 'જૂન';

  @override
  String get dashMonthJulShort => 'જુલા';

  @override
  String get dashMonthAugShort => 'ઓગ';

  @override
  String get dashMonthSepShort => 'સપ્ટે';

  @override
  String get dashMonthOctShort => 'ઓક્ટો';

  @override
  String get dashMonthNovShort => 'નવે';

  @override
  String get dashMonthDecShort => 'ડિસે';

  @override
  String get subMobIndividualPlans => 'વ્યક્તિગત પ્લાન્સ';

  @override
  String get subMobTransparentPricingSub =>
      'પારદર્શક વાર્ષિક કિંમત — સામેલ સુવિધાઓ જોવા કોઈપણ પ્લાન પર ક્લિક કરો.';

  @override
  String get subMobBadgeGetStarted => 'શરૂ કરો';

  @override
  String get subMobBadgeEveryday => 'રોજિંદા નાણાં';

  @override
  String get subMobBadgeSmartInv => 'સ્માર્ટ રોકાણ';

  @override
  String get subMobBadgePremium => 'પ્રીમિયમ ઍક્સેસ';

  @override
  String get subMobPerMoShort => '/ મહિનો';

  @override
  String get subMobSave600 => 'વાર્ષિક ₹600 બચાવો';

  @override
  String get subMobSave3600 => 'વાર્ષિક ₹3,600 બચાવો';

  @override
  String get subMobSave4800 => 'વાર્ષિક ₹4,800 બચાવો';

  @override
  String get subMobCalcBasicTitle => 'મૂળભૂત નાણાકીય કેલ્ક્યુલેટર';

  @override
  String get subMobCalcStdTitle => 'સ્ટાન્ડર્ડ નાણાકીય કેલ્ક્યુલેટર';

  @override
  String get subMobCalcAdvTitle => 'અદ્યતન નાણાકીય કેલ્ક્યુલેટર';

  @override
  String get subMobCalcFullTitle => 'નાણાકીય કેલ્ક્યુલેટરની સંપૂર્ણ ઍક્સેસ';

  @override
  String get subMobFree1 =>
      'ડેશબોર્ડ, બજેટ પ્લાનર અને મૂળભૂત આવક/ખર્ચ ટ્રેકિંગ';

  @override
  String get subMobFree2 => 'રોકાણ પોર્ટફોલિયો અને મૂળભૂત લોન મેપ';

  @override
  String get subMobFree3 => 'મેન્યુઅલ બિલો, નવીકરણ અને માસિક નાણાકીય રિપોર્ટ્સ';

  @override
  String get subMobFree4 =>
      'અમર્યાદિત વ્યવહારો, 2 નાણાકીય જૂથો અને 15 બિલ વિભાજન';

  @override
  String get subMobFree6 => 'ફાઇનાન્શિયલ પ્લાનર અને 5 સેગ્રિગેશન વૉલેટ્સ';

  @override
  String get subMobFree7 => '5 સ્ટોર લિંક્સ અને સ્ટાન્ડર્ડ રેફરલ રિવોર્ડ્સ';

  @override
  String get subMobFree8 =>
      'મૂળભૂત નાણાકીય વિશ્લેષણ, પોઇન્ટ ઇતિહાસ, કેલેન્ડર, નોંધો, SSL/TLS અને મૂળભૂત સપોર્ટ';

  @override
  String get subMobStd1 => 'ડેશબોર્ડ, બજેટ પ્લાનર અને સંપૂર્ણ આવક/ખર્ચ સંચાલન';

  @override
  String get subMobStd2 => '5 રોકાણ સરખામણીઓ અને દેવું સ્નોબોલ વિશ્લેષણ';

  @override
  String get subMobStd3 =>
      'મેન્યુઅલ બિલો, નવીકરણ, પોઇન્ટ ઇતિહાસ અને વોરંટી વોલ્ટ';

  @override
  String get subMobStd4 => 'કસ્ટમ રિપોર્ટ્સ, ડેટા એક્સપોર્ટ અને 2 બેંક ખાતા';

  @override
  String get subMobStd5 => '15 નાણાકીય જૂથો અને અમર્યાદિત બિલ વિભાજન';

  @override
  String get subMobStd7 => 'ફાઇનાન્શિયલ પ્લાનર અને 15 સેગ્રિગેશન વૉલેટ્સ';

  @override
  String get subMobStd8 =>
      'FIN-PRO પૂર્વાવલોકન, નાણાકીય સાધનો અને ઓડિટર આમંત્રણો';

  @override
  String get subMobStd9 => '10 સ્ટોર લિંક્સ અને 1.5x રેફરલ રિવોર્ડ્સ';

  @override
  String get subMobStd10 =>
      'સ્ટાન્ડર્ડ નાણાકીય વિશ્લેષણ, કેલેન્ડર, નોંધો, જાહેરાત-મુક્ત ઍક્સેસ, SSL/TLS અને પ્રાથમિકતા સપોર્ટ';

  @override
  String get subMobGro1 =>
      'નાણાકીય ડેશબોર્ડ, બજેટ પ્લાનર, આવક, ખર્ચ અને વિભાજન લક્ષ્યો';

  @override
  String get subMobGro2 => '10 રોકાણ સરખામણીઓ અને અદ્યતન લોન મેપ';

  @override
  String get subMobGro3 => 'દેવું સ્નોબોલ અને એવલાન્ચ વ્યૂહરચના';

  @override
  String get subMobGro4 =>
      'ઓટોમેટિક બિલો, નવીકરણ, વોરંટી વોલ્ટ અને SpendWise (3 ઉત્પાદનો સુધી)';

  @override
  String get subMobGro5 =>
      'અદ્યતન રિપોર્ટ્સ, CA ટેક્સ પેક અને પોઇન્ટ ઇતિહાસ એક્સપોર્ટ';

  @override
  String get subMobGro6 =>
      'મેન્યુઅલ મિલાવટ, 5 બેંક ખાતા અને ઓછા બેલેન્સની ચેતવણીઓ';

  @override
  String get subMobGro7 =>
      'જોડાયેલ લોકોનું નેટવર્ક, અમર્યાદિત જૂથો અને બિલ વિભાજન';

  @override
  String get subMobGro9 =>
      'ફાઇનાન્શિયલ પ્લાનર અને અમર્યાદિત સેગ્રિગેશન વૉલેટ્સ';

  @override
  String get subMobGro10 => 'સંપૂર્ણ FIN-PRO, નાણાકીય સાધનો અને ઓડિટર આમંત્રણો';

  @override
  String get subMobGro11 =>
      '20 સ્ટોર લિંક્સ અને ડીલ ક્રેડિટ્સ સાથે 2x રેફરલ રિવોર્ડ્સ';

  @override
  String get subMobGro12 =>
      'અદ્યતન નાણાકીય વિશ્લેષણ, કેલેન્ડર, નોંધો, જાહેરાત-મુક્ત ઍક્સેસ, SSL/TLS અને સમર્પિત સપોર્ટ';

  @override
  String get subMobEli1 => 'સંપૂર્ણ નાણાકીય ડેશબોર્ડ અને બજેટ પ્લાનર';

  @override
  String get subMobEli2 => 'સંપૂર્ણ આવક અને ખર્ચ સંચાલન';

  @override
  String get subMobEli3 => 'અમર્યાદિત રોકાણ સરખામણીઓ અને વિભાજન લક્ષ્યો';

  @override
  String get subMobEli4 => 'સંપૂર્ણ લોન સંચાલન અને દેવું ચુકવણી પ્લાનર';

  @override
  String get subMobEli5 => 'ઓટોમેટિક બિલો, નવીકરણ અને વોરંટી વોલ્ટ';

  @override
  String get subMobEli6 => 'સંપૂર્ણ SpendWise ઍક્સેસ';

  @override
  String get subMobEli7 =>
      'અદ્યતન નાણાકીય રિપોર્ટ્સ, CA ટેક્સ પેક અને ડેટા એક્સપોર્ટ';

  @override
  String get subMobEli8 => 'ઓટો-મિલાવટ, બલ્ક વાઉચર ઓડિટ અને 10 બેંક ખાતા';

  @override
  String get subMobEli9 => 'સંપૂર્ણ લોકોનું નેટવર્ક અને અમર્યાદિત નાણાકીય જૂથો';

  @override
  String get subMobEli10 =>
      'દસ્તાવેજ અપલોડ અને રિમાઇન્ડર્સ સાથે અમર્યાદિત સ્પ્લિટ અને કલેક્ટ';

  @override
  String get subMobEli13 =>
      'સંપૂર્ણ FIN-PRO, નાણાકીય સાધનો, દસ્તાવેજ ડાઉનલોડ અને ઓડિટર આમંત્રણો';

  @override
  String get subMobEli14 =>
      'અમર્યાદિત સ્ટોર લિંક્સ અને ડીલ ક્રેડિટ્સ સાથે 3x રેફરલ રિવોર્ડ્સ';

  @override
  String get subMobEli15 =>
      'બધા નાણાકીય વિશ્લેષણ કાર્ડ્સ, પોઇન્ટ ઇતિહાસ, કેલેન્ડર, નોંધો, જાહેરાત-મુક્ત ઍક્સેસ, SSL/TLS અને સમર્પિત સપોર્ટ';

  @override
  String get subMobCalcBasicSalary => 'મૂળભૂત પગાર કેલ્ક્યુલેટર';

  @override
  String get subMobCalcBasicDaily => 'મૂળભૂત દૈનિક નાણાકીય કેલ્ક્યુલેટર';

  @override
  String get subMobCalcStdDaily => 'સ્ટાન્ડર્ડ દૈનિક નાણાકીય કેલ્ક્યુલેટર';

  @override
  String get subMobCalcAdvDaily => 'અદ્યતન દૈનિક નાણાકીય કેલ્ક્યુલેટર';

  @override
  String get subMobCalcAdvTaxSalary => 'અદ્યતન કર અને પગાર કેલ્ક્યુલેટર';

  @override
  String get subMobCalcHomeAfford => 'ઘર ખરીદવાની ક્ષમતા';

  @override
  String get subMobCalcLoanPrepay => 'લોન પૂર્વચુકવણી';

  @override
  String get subMobCalcLumpsum => 'લમ્પસમ';

  @override
  String get subMobCalcInflation => 'ફુગાવાની અસર';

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
  String get profManageAccount => 'એકાઉન્ટ મેનેજ કરો';

  @override
  String get profSignOutThisAccount => 'આ એકાઉન્ટમાંથી સાઇન આઉટ કરો';

  @override
  String get profSignOutThisConfirm =>
      'શું તમે ખરેખર આ એકાઉન્ટમાંથી સાઇન આઉટ કરવા માંગો છો?';

  @override
  String get profSignedOutSuccess => 'સફળતાપૂર્વક સાઇન આઉટ થયું.';

  @override
  String get profSignOutAllTitle => 'બધા એકાઉન્ટમાંથી સાઇન આઉટ કરવું છે?';

  @override
  String get profSignOutAllConfirm =>
      'શું તમે ખરેખર બધા જોડાયેલા એકાઉન્ટમાંથી સાઇન આઉટ કરવા માંગો છો?';

  @override
  String get profSignOutAllBtn => 'બધા સાઇન આઉટ';

  @override
  String get profSignedOutAllSuccess => 'બધા એકાઉન્ટમાંથી સાઇન આઉટ થયું.';

  @override
  String get profLocationIndia => 'IN ભારત';

  @override
  String get profEnterpriseCoreFooter => 'CLIKS v2.4.0 • એન્ટરપ્રાઇઝ કોર';

  @override
  String get profAddAccount => 'એકાઉન્ટ ઉમેરો';

  @override
  String get profSignInBeta => 'તમારા BETA એકાઉન્ટથી સાઇન ઇન કરો.';

  @override
  String get profSignIn => 'સાઇન ઇન';

  @override
  String get profCreateAccount => 'એકાઉન્ટ બનાવો';

  @override
  String get profCreateAccountSub => 'અંગત, ચાઇલ્ડ અથવા બિઝનેસ એકાઉન્ટ';

  @override
  String get profSecurityProtocolsUpper => 'સુરક્ષા પ્રોટોકોલ્સ';

  @override
  String get profTwoFactorSoon => 'ટુ-ફેક્ટર ઓથેન્ટિકેશન (ટૂંક સમયમાં)';

  @override
  String get profTwoFactorSub => 'ડબલ-લેયર MFA હાલમાં પ્લેટફોર્મ પર ઉપલબ્ધ નથી';

  @override
  String get profBiometricLogin => 'બાયોમેટ્રિક હાર્ડવેર લોગિન';

  @override
  String get profBiometricSub => 'FaceID / TouchID વડે અનલૉક કરો';

  @override
  String get profUpdateCorpPassword => 'કોર્પોરેટ પાસવર્ડ અપડેટ કરો';

  @override
  String get profUpdateCorpPasswordSub => 'ઍક્સેસ ઓળખપત્રો સુરक्षित રીતે બદલો';

  @override
  String get profNotifsPrefsUpper => 'સૂચનાઓ અને પસંદગીઓ';

  @override
  String get profSmsGateway => 'SMS રિયਲ-ટાઇમ ગેટવે';

  @override
  String get profSmsGatewaySub => 'SMS દ્વારા એકાઉન્ટિંગ પુષ્ટિ મેળવો';

  @override
  String get profEmailReportsSync => 'ઇમેઇલ રિપોર્ટ્સ સિંક';

  @override
  String get profEmailReportsSyncSub => 'માસિક મિલાવટ મેળવો';

  @override
  String get profDirectPushNotifs => 'ડાયરેક્ટ પુશ સૂચનાઓ';

  @override
  String get profDirectPushNotifsSub => 'ઇન્વોઇસ પતાવટ માટે ત્વરિત ચેતવણીઓ';

  @override
  String get profSystemSupportUpper => 'સિસ્ટમ અને સપોર્ટ';

  @override
  String get profSettingsSub => 'ગોઠવણીઓ અને એપ સેટिंग્સ મેનેજ કરો';

  @override
  String get profHelpSub => 'FAQ જુઓ અને સપોર્ટનો સંપર્ક કરો';

  @override
  String get profNotSignedIn => 'સાઇન ઇન નથી';

  @override
  String get profIdentityAccessControl => 'ઓળખ અને ઍક્સેસ નિયંત્રણ';

  @override
  String get profSuperAdminUpper => 'સુપર એડમિન';

  @override
  String get profLinkedProfiles => 'લિંક કરેલ પ્રોફાઇલ્સ';

  @override
  String profActiveCount(int count) {
    return '$count સક્રિય';
  }

  @override
  String get profSecurityTier => 'સુરક્ષા સ્તર';

  @override
  String get profBiometricEnforced => 'બાયોમેટ્રિક ફરજિયાત';

  @override
  String get profStandardAuth => 'સ્ટાન્ડર્ડ ઓથ';

  @override
  String get profTerritoryNode => 'વિસ્તાર નોડ';

  @override
  String get profIndiaNode => 'ભારત (IN)';

  @override
  String get profHideProfiles => 'પ્રોફાઇલ્સ છુપાવો';

  @override
  String get profSwitchProfile => 'પ્રોફાઇલ બદલો';

  @override
  String get profAvailableProfiles => 'ઉપલબ્ધ ઓળખ પ્રોફાઇલ્સ';

  @override
  String get profNewProfile => 'નવું પ્રોફાઇલ';

  @override
  String get profCreatedOn => 'બનાવેલ તારીખ';

  @override
  String get profSignOutSessionSub =>
      'તમારા સક્રિય કોર્પોરેટ સત્રમાંથી સાઇન આઉટ કરો';

  @override
  String get profTerminateSessionTitle => 'સત્ર સમાપ્ત કરવું છે?';

  @override
  String get profTerminateSessionBody =>
      'શું તમે ખરેખર સક્રિય બિઝનેસ સત્રમાંથી ડિસ્કનેક્ટ કરવા માંગો છો?';

  @override
  String get profTerminateBtn => 'સમાપ્ત કરો';

  @override
  String get profTerminateSecureSession => 'સુરક્ષિત સત્ર સમાપ્ત કરો';

  @override
  String get profCurrentPassword => 'વર્તમાન પાસવર્ડ';

  @override
  String get profEnterCurrentPassword => 'વર્તમાન પાસવર્ડ દાખલ કરો';

  @override
  String get profNewPassword => 'નવો પાસવર્ડ';

  @override
  String get profEnterNewPassword => 'નવો સુરક્ષિત પાસવર્ડ દાખલ કરો';

  @override
  String get profUpdateBtn => 'અપડેટ કરો';
}
