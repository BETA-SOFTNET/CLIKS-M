import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/auth/notifiers/auth_notifier.dart';
import '../../features/payments/financial_tools/navigation/financial_tools_route.dart';

enum AppModule { books, payments, social, profile }

enum AppRoute {
  dashboard,
  profile,
  manageAccount,
  meetup,
  billing,
  simpleBilling,
  people,
  accounting,
  expenses,
  income,
  gst,
  falc,
  sales,
  customers,
  returns,
  purchase,
  suppliers,
  registerSupplier,
  inventory,
  products,
  stock,
  warehouse,
  hr,
  staff,
  attendance,
  payroll,
  pos,
  reports,
  marketing,
  rewards,
  barcodeGen,
  auditHub,
  fintech,
  subscription,
  settings,
  storage,
  help,
  tradingDocs,
  betaClub,
  wallet,
  transaction,
  segregation,
  referral,
  splitCollect,
  planner,
  newInvoice,
  recordExpense,
  lodgeStaffClaim,
  generateEWayBill,
  generateEInvoice,
  invoiceTemplates,
  newSalesOrder,
  addCustomer,
  newCustomerReturn,
  newSupplierReturn,
  newPO,
  newPurchaseBill,
  purchaseReturn,
  registerProduct,
  adjustStock,
  warehouseTransfer,
  registerWarehouse,
  goodsInwardReceipt,
  interWarehouseTransfer,
  secureAuditExport,
  recordAccountingEntry,
  manualPunchEntry,
  regularizeMissedPunch,
  allocateEmployeeLoan,
  processMonthlyPayroll,
  scheduleReturnReminder,
  track,
  subscriptionVault,
  eventVault,
  debtPayoff,
  goalBuckets,
  documents,
  gratitudeJournal,
  noSpendChallenge,
  cashFlowHeatmap,
  financialTools,
  educationPlanner,
  // Legacy enum values kept only for compatibility redirects into AppRoute.financialTools.
  financialSimulator,
  inflationCalculator,
  retirementPlanner,
  portfolioRebalancing,
  sipCalculator,
  personalDocumentVault,
  purchaseDetails,
  staffDetails,
  taxDeductions,
}

class NavigationState {
  final AppModule currentModule;
  final AppRoute currentRoute;
  final FinancialToolId? financialToolTarget;
  final int dashboardTabIndex;

  NavigationState({
    this.currentModule = AppModule.books,
    this.currentRoute = AppRoute.dashboard,
    this.financialToolTarget,
    this.dashboardTabIndex = 0,
  });

  NavigationState copyWith({
    AppModule? currentModule,
    AppRoute? currentRoute,
    FinancialToolId? financialToolTarget,
    bool clearFinancialToolTarget = false,
    int? dashboardTabIndex,
  }) {
    return NavigationState(
      currentModule: currentModule ?? this.currentModule,
      currentRoute: currentRoute ?? this.currentRoute,
      financialToolTarget: clearFinancialToolTarget
          ? null
          : (financialToolTarget ?? this.financialToolTarget),
      dashboardTabIndex: dashboardTabIndex ?? this.dashboardTabIndex,
    );
  }
}

class NavigationNotifier extends StateNotifier<NavigationState> {
  NavigationNotifier() : super(NavigationState());

  void setModule(AppModule module) {
    state = state.copyWith(currentModule: module);
  }

  /// Opens the consolidated Financial Tools Hub at its dashboard or a specific tool.
  void openFinancialTool([FinancialToolId? toolId]) {
    state = state.copyWith(
      currentModule: AppModule.payments,
      currentRoute: AppRoute.financialTools,
      financialToolTarget: toolId,
      clearFinancialToolTarget: toolId == null,
    );
  }

  void setDashboardTab(int index) {
    state = state.copyWith(
      currentModule: AppModule.books,
      currentRoute: AppRoute.dashboard,
      dashboardTabIndex: index.clamp(0, 1),
    );
  }

  void setRoute(AppRoute route) {
    if (route == AppRoute.cashFlowHeatmap) {
      state = state.copyWith(
        currentModule: AppModule.books,
        currentRoute: AppRoute.dashboard,
        dashboardTabIndex: 1,
        clearFinancialToolTarget: true,
      );
      return;
    }

    final compatibilityTool = _legacyToolForRoute(route);
    if (compatibilityTool != null) {
      openFinancialTool(compatibilityTool);
      return;
    }

    AppModule module = state.currentModule;
    switch (route) {
      case AppRoute.wallet:
      case AppRoute.transaction:
      case AppRoute.segregation:
      case AppRoute.planner:
      case AppRoute.cashFlowHeatmap:
      case AppRoute.financialTools:
      case AppRoute.educationPlanner:
      case AppRoute.splitCollect:
      case AppRoute.people:
      case AppRoute.financialSimulator:
      case AppRoute.inflationCalculator:
      case AppRoute.retirementPlanner:
      case AppRoute.portfolioRebalancing:
      case AppRoute.sipCalculator:
      case AppRoute.personalDocumentVault:
        module = AppModule.payments;
        break;
      case AppRoute.meetup:
      case AppRoute.betaClub:
      case AppRoute.rewards:
      case AppRoute.tradingDocs:
        module = AppModule.social;
        break;
      case AppRoute.profile:
      case AppRoute.settings:
      case AppRoute.manageAccount:
      case AppRoute.storage:
        module = AppModule.profile;
        break;
      default:
        if (route == AppRoute.referral &&
            state.currentModule == AppModule.social) {
          module = AppModule.social;
        } else {
          module = AppModule.books;
        }
        break;
    }
    state = state.copyWith(
      currentRoute: route,
      currentModule: module,
      dashboardTabIndex: route == AppRoute.dashboard
          ? 0
          : state.dashboardTabIndex,
      clearFinancialToolTarget: true,
    );
  }

  static FinancialToolId? _legacyToolForRoute(AppRoute route) {
    switch (route) {
      case AppRoute.financialSimulator:
        return FinancialToolId.simulator;
      case AppRoute.inflationCalculator:
        return FinancialToolId.inflationCalculator;
      case AppRoute.retirementPlanner:
        return FinancialToolId.retirementPlanner;
      case AppRoute.portfolioRebalancing:
        return FinancialToolId.portfolioRebalancing;
      case AppRoute.sipCalculator:
        return FinancialToolId.sipCalculator;
      case AppRoute.personalDocumentVault:
        return FinancialToolId.documentVault;
      default:
        return null;
    }
  }

  void setModuleAndRoute(AppModule module, AppRoute route) {
    state = state.copyWith(currentModule: module, currentRoute: route);
  }

  void resetToDashboard() {
    state = NavigationState(
      currentModule: AppModule.books,
      currentRoute: AppRoute.dashboard,
      dashboardTabIndex: 0,
    );
  }
}

final navigationProvider =
    StateNotifierProvider<NavigationNotifier, NavigationState>((ref) {
      ref.watch(authProvider.select((s) => s.isLoggedIn));
      return NavigationNotifier();
    });

/// Dedicated split-screen provider for mobile calculator view
final mobileCalculatorSplitScreenProvider = StateProvider<bool>((ref) => false);

/// Controls visibility of the FIN-PRO button in the top navigation bar (defaults to true)
final finProTopButtonVisibleProvider = StateProvider<bool>((ref) => true);
