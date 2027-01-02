import 'dart:ui';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:bit_tool_calculator_module/bit_tool_calculator_module.dart';
import 'package:bit_tool_module/bit_tool_module.dart'
    show
        bitToolCalculatorMainViewProvider,
        bitToolMobileCalculatorSplitScreenProvider;
import '../../core/localization/l10n_ext.dart';
import '../../core/network/token_service.dart';
import '../../core/theme/app_colors.dart';
import '../../core/navigation/navigation_provider.dart';
import '../../core/sync/app_data_sync_service.dart';
import '../../data/account_provider.dart';
import 'widgets/sidebar.dart';
import 'widgets/top_nav_bar.dart';
import 'widgets/macos_right_utility_rail.dart';
import 'widgets/macos_account_menu_card.dart';
import '../billing/pages/billing_page.dart';
import '../billing/pages/simple_billing_page.dart';
import '../people/pages/people_page.dart';
import '../dashboard/dashboard_page.dart';
import '../help/pages/help_page.dart';
import '../payments/pages/rewards_page.dart';
import '../social/pages/trading_docs_page.dart';
import '../social/pages/beta_club_page.dart';
import '../payments/pages/wallet_page.dart';
import '../payments/pages/transaction_page.dart';
import '../payments/pages/segregation_page.dart';
import '../payments/pages/split_collect_page.dart';
import '../payments/pages/planner_page.dart';
import '../payments/pages/referral_page.dart';
import '../profile/pages/profile_page.dart';
import '../settings/pages/connected_settings_page.dart';
import '../billing/pages/new_invoice_page.dart';
import '../billing/pages/accounting_page.dart';
import '../billing/pages/purchase_details_page.dart';
import '../billing/pages/tax_deductions_page.dart';
import '../billing/pages/staff_details_page.dart';
import '../billing/pages/expenses_page.dart';
import '../billing/pages/gst_page.dart';
import '../billing/pages/orders_page.dart';
import '../billing/pages/customers_page.dart';
import '../billing/pages/returns_page.dart';
import '../billing/pages/products_page.dart';
import '../billing/pages/stock_page.dart';
import '../billing/pages/warehouse_page.dart';
import '../billing/pages/staff_page.dart';
import '../billing/pages/attendance_page.dart';
import '../billing/widgets/attendance_panels.dart';
import '../billing/pages/payroll_page.dart';
import '../billing/widgets/payroll_panels.dart';
import '../billing/pages/pos_page.dart';
import '../billing/pages/reports_page.dart';
import '../billing/pages/marketing_page.dart';
import '../../widgets/modals/finance_modals.dart';
import '../../widgets/modals/sales_modals.dart';
import '../billing/pages/barcode_gen_page.dart';
import '../billing/pages/audit_hub_page.dart';
import '../billing/pages/fintech_page.dart';
import '../billing/pages/subscription_page.dart';
import '../billing/pages/money_tracker_page.dart';
import '../billing/pages/goal_buckets_page.dart';
import '../billing/pages/documents_page.dart';
import '../billing/pages/subscription_vault_page.dart';
import '../payments/financial_tools/financial_tools_page.dart';
import '../payments/education_planner/education_planner_page.dart';
import '../purchases/pages/purchase_invoice_page.dart';
import '../purchases/pages/suppliers_page.dart';
import '../purchases/pages/register_supplier_page.dart';
import '../billing/pages/new_sales_order_page.dart';
import '../../widgets/modals/purchase_modals.dart';
import '../../widgets/modals/inventory_modals.dart';
import '../people/widgets/schedule_reminder_panel.dart';
import '../billing/pages/income_page.dart';
import '../falc/views/falc_page.dart';
double mobileFloatingNavBarBottomGap(BuildContext context) {
  final bottomInset = MediaQuery.paddingOf(context).bottom;
  return bottomInset > 0 ? bottomInset + 8.0 : 12.0;
}

/// Bottom clearance needed for mobile scrollables rendered inside [ShellLayout]
/// when `extendBody: true` places the floating bottom navigation bar over the body.
double mobileFloatingNavBarClearance(BuildContext context) {
  final isMacOS = Theme.of(context).platform == TargetPlatform.macOS;
  final width = MediaQuery.sizeOf(context).width;
  if (isMacOS || width >= 1100) return 0.0;
  return 76.0 + mobileFloatingNavBarBottomGap(context);
}

class ShellLayout extends ConsumerStatefulWidget {
  const ShellLayout({super.key});

  @override
  ConsumerState<ShellLayout> createState() => _ShellLayoutState();
}

class _ShellLayoutState extends ConsumerState<ShellLayout> {
  AppModule? _lastModule;
  bool _slideForward = true;
  int _refreshKey = 0;
  double? _splitCalculatorHeight;
  bool _userExplicitlyChoseSplit = false;

  @override
  Widget build(BuildContext context) {
    final navigation = ref.watch(navigationProvider);
    final isDesktop = MediaQuery.of(context).size.width >= 1100;
    final isMacOS = !kIsWeb && defaultTargetPlatform == TargetPlatform.macOS;
    final isWindows =
        !kIsWeb && defaultTargetPlatform == TargetPlatform.windows;
    final isLinux = !kIsWeb && defaultTargetPlatform == TargetPlatform.linux;
    final isDesktopPlatform =
        isMacOS || isWindows || isLinux || (kIsWeb && isDesktop);
    final isMainCalculator =
        !isDesktopPlatform &&
        !isDesktop &&
        ref.watch(bitToolCalculatorMainViewProvider);
    final isSplitOnly =
        !isDesktopPlatform &&
        !isDesktop &&
        (ref.watch(mobileCalculatorSplitScreenProvider) ||
            ref.watch(bitToolMobileCalculatorSplitScreenProvider));
    final isSplitCalculator = isMainCalculator || isSplitOnly;
    final isProfileModule = navigation.currentModule == AppModule.profile;
    final headerColor = (!isDesktop && isProfileModule)
        ? AppColors.primaryGreen
        : AppColors.headerBackground;

    ref.listen(navigationProvider, (prev, next) {
      if (prev != next) {
        if (ref.read(macosAccountMenuVisibleProvider)) {
          ref.read(macosAccountMenuVisibleProvider.notifier).state = false;
        }
        if (prev?.currentRoute != next.currentRoute) {
          ref
              .read(appDataSyncServiceProvider)
              .onRouteChanged(next.currentRoute);
        }
        if ((prev?.currentRoute != next.currentRoute ||
                prev?.currentModule != next.currentModule) &&
            ref.read(bitToolCalculatorMainViewProvider)) {
          ref.read(bitToolCalculatorMainViewProvider.notifier).state = false;
        }
      }
    });

    ref.listen<bool>(bitToolMobileCalculatorSplitScreenProvider, (prev, next) {
      if (next &&
          prev != true &&
          !_userExplicitlyChoseSplit &&
          !isDesktopPlatform &&
          !isDesktop) {
        ref.read(bitToolMobileCalculatorSplitScreenProvider.notifier).state =
            false;
        ref.read(mobileCalculatorSplitScreenProvider.notifier).state = false;
        ref.read(bitToolCalculatorMainViewProvider.notifier).state = true;
      }
    });

    ref.listen<bool>(mobileCalculatorSplitScreenProvider, (prev, next) {
      if (next &&
          prev != true &&
          !_userExplicitlyChoseSplit &&
          !isDesktopPlatform &&
          !isDesktop) {
        ref.read(mobileCalculatorSplitScreenProvider.notifier).state = false;
        ref.read(bitToolMobileCalculatorSplitScreenProvider.notifier).state =
            false;
        ref.read(bitToolCalculatorMainViewProvider.notifier).state = true;
      }
    });

    if (navigation.currentRoute == AppRoute.storage ||
        navigation.currentRoute == AppRoute.manageAccount) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(navigationProvider.notifier).setRoute(AppRoute.dashboard);
      });
    }

    // Track directional animations
    if (_lastModule != navigation.currentModule) {
      final modules = [
        AppModule.books,
        AppModule.payments,
        AppModule.social,
        AppModule.profile,
      ];
      final prevIndex = _lastModule != null ? modules.indexOf(_lastModule!) : 0;
      final newIndex = modules.indexOf(navigation.currentModule);
      if (prevIndex != -1 && newIndex != -1) {
        _slideForward = newIndex >= prevIndex;
      }
      _lastModule = navigation.currentModule;
    }

    final isOverlay =
        navigation.currentRoute == AppRoute.recordExpense ||
        navigation.currentRoute == AppRoute.lodgeStaffClaim ||
        navigation.currentRoute == AppRoute.generateEWayBill ||
        navigation.currentRoute == AppRoute.generateEInvoice ||
        navigation.currentRoute == AppRoute.invoiceTemplates ||
        navigation.currentRoute == AppRoute.newSalesOrder ||
        navigation.currentRoute == AppRoute.addCustomer ||
        navigation.currentRoute == AppRoute.newCustomerReturn ||
        navigation.currentRoute == AppRoute.newSupplierReturn ||
        navigation.currentRoute == AppRoute.newPO ||
        navigation.currentRoute == AppRoute.newPurchaseBill ||
        navigation.currentRoute == AppRoute.purchaseReturn ||
        navigation.currentRoute == AppRoute.registerProduct ||
        navigation.currentRoute == AppRoute.adjustStock ||
        navigation.currentRoute == AppRoute.warehouseTransfer ||
        navigation.currentRoute == AppRoute.registerWarehouse ||
        navigation.currentRoute == AppRoute.goodsInwardReceipt ||
        navigation.currentRoute == AppRoute.interWarehouseTransfer ||
        navigation.currentRoute == AppRoute.secureAuditExport ||
        navigation.currentRoute == AppRoute.recordAccountingEntry ||
        navigation.currentRoute == AppRoute.registerSupplier ||
        navigation.currentRoute == AppRoute.scheduleReturnReminder ||
        navigation.currentRoute == AppRoute.allocateEmployeeLoan ||
        navigation.currentRoute == AppRoute.processMonthlyPayroll ||
        navigation.currentRoute == AppRoute.manualPunchEntry ||
        navigation.currentRoute == AppRoute.regularizeMissedPunch;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: headerColor,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: PopScope(
        canPop:
            (navigation.currentModule == AppModule.books &&
                navigation.currentRoute == AppRoute.dashboard) &&
            !isOverlay &&
            !isSplitCalculator,
        onPopInvoked: (didPop) {
          if (didPop) return;

          if (isSplitCalculator) {
            setState(() {
              _splitCalculatorHeight = null;
              _userExplicitlyChoseSplit = false;
            });
            ref.read(mobileCalculatorSplitScreenProvider.notifier).state =
                false;
            ref
                    .read(bitToolMobileCalculatorSplitScreenProvider.notifier)
                    .state =
                false;
            ref.read(bitToolCalculatorMainViewProvider.notifier).state = false;
            return;
          }

          if (isOverlay) {
            final baseRoute = () {
              if (navigation.currentRoute == AppRoute.recordExpense ||
                  navigation.currentRoute == AppRoute.lodgeStaffClaim) {
                return AppRoute.expenses;
              }
              if (navigation.currentRoute == AppRoute.generateEWayBill ||
                  navigation.currentRoute == AppRoute.generateEInvoice) {
                return AppRoute.gst;
              }
              if (navigation.currentRoute == AppRoute.invoiceTemplates) {
                return AppRoute.billing;
              }
              if (navigation.currentRoute == AppRoute.newSalesOrder) {
                return AppRoute.sales;
              }
              if (navigation.currentRoute == AppRoute.addCustomer) {
                return AppRoute.customers;
              }
              if (navigation.currentRoute == AppRoute.newCustomerReturn ||
                  navigation.currentRoute == AppRoute.newSupplierReturn) {
                return AppRoute.returns;
              }
              if (navigation.currentRoute == AppRoute.newPO ||
                  navigation.currentRoute == AppRoute.newPurchaseBill ||
                  navigation.currentRoute == AppRoute.purchaseReturn) {
                return AppRoute.purchase;
              }
              if (navigation.currentRoute == AppRoute.registerProduct) {
                return AppRoute.products;
              }
              if (navigation.currentRoute == AppRoute.registerSupplier) {
                return AppRoute.suppliers;
              }
              if (navigation.currentRoute == AppRoute.manualPunchEntry ||
                  navigation.currentRoute == AppRoute.regularizeMissedPunch) {
                return AppRoute.attendance;
              }
              if (navigation.currentRoute == AppRoute.allocateEmployeeLoan ||
                  navigation.currentRoute == AppRoute.processMonthlyPayroll) {
                return AppRoute.payroll;
              }
              if (navigation.currentRoute == AppRoute.adjustStock ||
                  navigation.currentRoute == AppRoute.warehouseTransfer ||
                  navigation.currentRoute == AppRoute.registerWarehouse ||
                  navigation.currentRoute == AppRoute.goodsInwardReceipt ||
                  navigation.currentRoute == AppRoute.interWarehouseTransfer ||
                  navigation.currentRoute == AppRoute.secureAuditExport ||
                  navigation.currentRoute == AppRoute.recordAccountingEntry) {
                return AppRoute.stock;
              }
              if (navigation.currentRoute == AppRoute.newInvoice) {
                return AppRoute.billing;
              }
              return navigation.currentModule == AppModule.payments
                  ? AppRoute.people
                  : (navigation.currentModule == AppModule.social
                        ? AppRoute.betaClub
                        : AppRoute.dashboard);
            }();
            ref.read(navigationProvider.notifier).setRoute(baseRoute);
            return;
          }

          final mainRoute = () {
            switch (navigation.currentModule) {
              case AppModule.books:
                return AppRoute.dashboard;
              case AppModule.payments:
                return AppRoute.people;
              case AppModule.social:
                return AppRoute.betaClub;
              case AppModule.profile:
                return AppRoute.profile;
            }
          }();

          if (navigation.currentRoute == AppRoute.newInvoice) {
            ref.read(navigationProvider.notifier).setRoute(AppRoute.billing);
            return;
          }

          if (navigation.currentRoute != mainRoute) {
            ref
                .read(navigationProvider.notifier)
                .setModuleAndRoute(navigation.currentModule, mainRoute);
          } else {
            ref
                .read(navigationProvider.notifier)
                .setModuleAndRoute(AppModule.books, AppRoute.dashboard);
          }
        },
        child: Scaffold(
          extendBody: true,
          body: Stack(
            children: [
              // Seamless header & status bar background filler for mobile
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: MediaQuery.of(context).padding.top + 64,
                child: ColoredBox(color: headerColor),
              ),
              // Main Body Content
              SafeArea(
                bottom: false,
                child: Column(
                  children: [
                    const TopNavBar(),
                    Expanded(
                      child: Row(
                        children: [
                          if (isDesktop &&
                              navigation.currentModule != AppModule.profile &&
                              navigation.currentRoute != AppRoute.subscription)
                            const Sidebar(),
                          Expanded(
                            child: RefreshIndicator(
                              notificationPredicate: (notification) =>
                                  notification.metrics.axis == Axis.vertical,
                              color: AppColors.primaryGreen,
                              backgroundColor:
                                  AppColors.of(context).cardSurface,
                              strokeWidth: 2.5,
                              displacement: 20,
                              onRefresh: () async {
                                setState(() {
                                  _refreshKey++;
                                });
                                await ref
                                    .read(appDataSyncServiceProvider)
                                    .refreshForRoute(
                                      navigation.currentRoute,
                                      force: true,
                                    );
                              },
                              child: GestureDetector(
                                onTap: () {
                                  FocusScope.of(context).unfocus();
                                },
                                child: () {
                                  final content = () {
                                    final baseRoute = () {
                                      if (navigation.currentRoute ==
                                              AppRoute.recordExpense ||
                                          navigation.currentRoute ==
                                              AppRoute.lodgeStaffClaim) {
                                        return AppRoute.expenses;
                                      }
                                      if (navigation.currentRoute ==
                                              AppRoute.generateEWayBill ||
                                          navigation.currentRoute ==
                                              AppRoute.generateEInvoice) {
                                        return AppRoute.gst;
                                      }
                                      if (navigation.currentRoute ==
                                          AppRoute.invoiceTemplates) {
                                        return AppRoute.billing;
                                      }
                                      if (navigation.currentRoute ==
                                          AppRoute.newSalesOrder) {
                                        return AppRoute.sales;
                                      }
                                      if (navigation.currentRoute ==
                                          AppRoute.addCustomer) {
                                        return AppRoute.customers;
                                      }
                                      if (navigation.currentRoute ==
                                              AppRoute.newCustomerReturn ||
                                          navigation.currentRoute ==
                                              AppRoute.newSupplierReturn) {
                                        return AppRoute.returns;
                                      }
                                      if (navigation.currentRoute ==
                                              AppRoute.newPO ||
                                          navigation.currentRoute ==
                                              AppRoute.newPurchaseBill ||
                                          navigation.currentRoute ==
                                              AppRoute.purchaseReturn) {
                                        return AppRoute.purchase;
                                      }
                                      if (navigation.currentRoute ==
                                          AppRoute.registerProduct) {
                                        return AppRoute.products;
                                      }
                                      if (navigation.currentRoute ==
                                          AppRoute.registerSupplier) {
                                        return AppRoute.suppliers;
                                      }
                                      if (navigation.currentRoute ==
                                              AppRoute.manualPunchEntry ||
                                          navigation.currentRoute ==
                                              AppRoute.regularizeMissedPunch) {
                                        return AppRoute.attendance;
                                      }
                                      if (navigation.currentRoute ==
                                              AppRoute.allocateEmployeeLoan ||
                                          navigation.currentRoute ==
                                              AppRoute.processMonthlyPayroll) {
                                        return AppRoute.payroll;
                                      }
                                      if (navigation.currentRoute ==
                                              AppRoute.adjustStock ||
                                          navigation.currentRoute ==
                                              AppRoute.warehouseTransfer ||
                                          navigation.currentRoute ==
                                              AppRoute.registerWarehouse ||
                                          navigation.currentRoute ==
                                              AppRoute.goodsInwardReceipt ||
                                          navigation.currentRoute ==
                                              AppRoute.interWarehouseTransfer ||
                                          navigation.currentRoute ==
                                              AppRoute.secureAuditExport ||
                                          navigation.currentRoute ==
                                              AppRoute.recordAccountingEntry) {
                                        return AppRoute.stock;
                                      }
                                      if (navigation.currentRoute ==
                                          AppRoute.newInvoice) {
                                        return AppRoute.billing;
                                      }
                                      return navigation.currentModule ==
                                              AppModule.payments
                                          ? AppRoute.transaction
                                          : (navigation.currentModule ==
                                                    AppModule.social
                                                ? AppRoute.betaClub
                                                : AppRoute.dashboard);
                                    }();

                                    if (isOverlay) {
                                      return Stack(
                                        key: ValueKey(
                                          '${navigation.currentRoute}_$_refreshKey',
                                        ),
                                        children: [
                                          _getPage(baseRoute),
                                          Positioned.fill(
                                            child: ClipRect(
                                              child: BackdropFilter(
                                                filter: ImageFilter.blur(
                                                  sigmaX: 0,
                                                  sigmaY: 0,
                                                ),
                                                child: Container(
                                                  color: Colors.black
                                                      .withValues(alpha: 0.3),
                                                  child: Align(
                                                    alignment:
                                                        Alignment.bottomCenter,
                                                    child: _getPage(
                                                      navigation.currentRoute,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      );
                                    }
                                    return _getPage(navigation.currentRoute);
                                  }();

                                  final renderedPage = isDesktopPlatform
                                      ? KeyedSubtree(
                                          key: ValueKey(
                                            '${navigation.currentRoute}_$_refreshKey',
                                          ),
                                          child: content,
                                        )
                                      : AnimatedSwitcher(
                                          duration: const Duration(
                                            milliseconds: 300,
                                          ),
                                          transitionBuilder:
                                              (child, animation) {
                                                final slideAnimation =
                                                    Tween<Offset>(
                                                      begin: _slideForward
                                                          ? const Offset(
                                                              0.08,
                                                              0,
                                                            )
                                                          : const Offset(
                                                              -0.08,
                                                              0,
                                                            ),
                                                      end: Offset.zero,
                                                    ).animate(
                                                      CurvedAnimation(
                                                        parent: animation,
                                                        curve:
                                                            Curves.easeOutCubic,
                                                      ),
                                                    );
                                                return FadeTransition(
                                                  opacity: animation,
                                                  child: SlideTransition(
                                                    position: slideAnimation,
                                                    child: child,
                                                  ),
                                                );
                                              },
                                          child: content,
                                        );

                                  if (isMainCalculator && !isSplitOnly) {
                                    return _buildMobileSplitCalculator(
                                      context,
                                      ref,
                                      isFullScreen: true,
                                    );
                                  }

                                  if (isSplitOnly) {
                                    return LayoutBuilder(
                                      builder: (context, constraints) {
                                        final totalHeight =
                                            constraints.maxHeight;
                                        final minHeight = 160.0;
                                        final maxHeight = (totalHeight - 170.0)
                                            .clamp(minHeight, totalHeight);
                                        final calcHeight =
                                            (_splitCalculatorHeight ??
                                                    (totalHeight * 0.46))
                                                .clamp(minHeight, maxHeight);

                                        return Column(
                                          children: [
                                            Expanded(
                                              child: ClipRect(
                                                child: renderedPage,
                                              ),
                                            ),
                                            if (!isOverlay)
                                              _buildStylishBottomBar(
                                                context,
                                                ref,
                                                navigation,
                                                bottomPaddingOverride: 8.0,
                                              ),
                                            SizedBox(
                                              height: calcHeight,
                                              child: _buildMobileSplitCalculator(
                                                context,
                                                ref,
                                                isFullScreen: false,
                                                onDragUpdate: (deltaY) {
                                                  setState(() {
                                                    final current =
                                                        _splitCalculatorHeight ??
                                                        calcHeight;
                                                    _splitCalculatorHeight =
                                                        (current - deltaY)
                                                            .clamp(
                                                              minHeight,
                                                              maxHeight,
                                                            );
                                                  });
                                                },
                                              ),
                                            ),
                                          ],
                                        );
                                      },
                                    );
                                  }

                                  return renderedPage;
                                }(),
                              ),
                            ),
                          ),
                          if (isDesktopPlatform &&
                              isDesktop &&
                              navigation.currentModule != AppModule.profile &&
                              ref.watch(macosBetaAppsVisibleProvider))
                            const MacOSRightUtilityRail(),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Top-Right Account Settings Dropdown Menu Overlay (Desktop, Narrow & Mobile)
              if (ref.watch(macosAccountMenuVisibleProvider)) ...[
                Positioned.fill(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () {
                      ref.read(macosAccountMenuVisibleProvider.notifier).state =
                          false;
                    },
                    child: const ColoredBox(color: Colors.transparent),
                  ),
                ),
                Positioned(
                  top: 68 + MediaQuery.of(context).padding.top,
                  right: isDesktop ? 24 : 12,
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: MediaQuery.sizeOf(context).width - 24,
                      maxHeight: MediaQuery.sizeOf(context).height - 96,
                    ),
                    child: const MacOSAccountMenuCard(),
                  ),
                ),
              ],
            ],
          ),
          bottomNavigationBar: (!isDesktop && !isOverlay && !isSplitCalculator)
              ? _buildStylishBottomBar(context, ref, navigation)
              : null,
          drawer: (isDesktop || navigation.currentModule == AppModule.profile)
              ? null
              : const Drawer(child: Sidebar()),
        ),
      ),
    );
  }

  Widget _buildMobileSplitCalculator(
    BuildContext context,
    WidgetRef ref, {
    bool isFullScreen = false,
    void Function(double deltaY)? onDragUpdate,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: isFullScreen
            ? BorderRadius.zero
            : const BorderRadius.vertical(top: Radius.circular(20)),
        border: isFullScreen ? null : Border.all(color: AppColors.border),
        boxShadow: isFullScreen
            ? null
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.08),
                  blurRadius: 12,
                  offset: const Offset(0, -4),
                ),
              ],
      ),
      child: Column(
        children: [
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onVerticalDragUpdate: isFullScreen
                ? null
                : (details) => onDragUpdate?.call(details.delta.dy),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: isFullScreen
                    ? BorderRadius.zero
                    : const BorderRadius.vertical(top: Radius.circular(20)),
                border: const Border(
                  bottom: BorderSide(color: AppColors.border, width: 0.8),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (!isFullScreen)
                    Center(
                      child: Container(
                        width: 48,
                        height: 5,
                        margin: const EdgeInsets.only(bottom: 6),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade400,
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                    ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: const Color(0xFFECFDF5),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: const Color(0xFFBBF7D0),
                              ),
                            ),
                            child: const Icon(
                              LucideIcons.calculator,
                              size: 16,
                              color: Color(0xFF15803D),
                            ),
                          ),
                          const SizedBox(width: 10),
                          const Text(
                            'BitTool Calculator',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: AppColors.darkText,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          OutlinedButton.icon(
                            onPressed: () {
                              if (isFullScreen) {
                                _userExplicitlyChoseSplit = true;
                                ref
                                        .read(
                                          bitToolCalculatorMainViewProvider
                                              .notifier,
                                        )
                                        .state =
                                    false;
                                ref
                                        .read(
                                          bitToolMobileCalculatorSplitScreenProvider
                                              .notifier,
                                        )
                                        .state =
                                    true;
                              } else {
                                _userExplicitlyChoseSplit = false;
                                ref
                                        .read(
                                          mobileCalculatorSplitScreenProvider
                                              .notifier,
                                        )
                                        .state =
                                    false;
                                ref
                                        .read(
                                          bitToolMobileCalculatorSplitScreenProvider
                                              .notifier,
                                        )
                                        .state =
                                    false;
                                ref
                                        .read(
                                          bitToolCalculatorMainViewProvider
                                              .notifier,
                                        )
                                        .state =
                                    true;
                              }
                            },
                            icon: const Icon(LucideIcons.columns2, size: 14),
                            label: Text(isFullScreen ? 'Split' : 'Full'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: const Color(0xFF0F172A),
                              side: const BorderSide(color: Color(0xFFE2E8F0)),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 6,
                              ),
                              minimumSize: Size.zero,
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              textStyle: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          InkWell(
                            onTap: () {
                              setState(() {
                                _splitCalculatorHeight = null;
                                _userExplicitlyChoseSplit = false;
                              });
                              ref
                                      .read(
                                        mobileCalculatorSplitScreenProvider
                                            .notifier,
                                      )
                                      .state =
                                  false;
                              ref
                                      .read(
                                        bitToolMobileCalculatorSplitScreenProvider
                                            .notifier,
                                      )
                                      .state =
                                  false;
                              ref
                                      .read(
                                        bitToolCalculatorMainViewProvider
                                            .notifier,
                                      )
                                      .state =
                                  false;
                            },
                            borderRadius: BorderRadius.circular(16),
                            child: Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: Colors.grey.shade100,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                LucideIcons.x,
                                size: 15,
                                color: AppColors.secondaryText,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: SafeArea(
              top: false,
              bottom: true,
              child: BitToolCalculatorModule(
                tokenProvider: () => TokenService.getAccessToken(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStylishBottomBar(
    BuildContext context,
    WidgetRef ref,
    NavigationState navigation, {
    double? bottomPaddingOverride,
  }) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isCompact = screenWidth < 700;
    // Elevate floating tabs slightly above the system footer / navigation bar area
    final double bottomPadding =
        bottomPaddingOverride ?? mobileFloatingNavBarBottomGap(context);
    final themeColors = AppColors.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      color: Colors.transparent,
      padding: EdgeInsets.fromLTRB(0, 6, 0, bottomPadding),
      child: Center(
        heightFactor: 1.0,
        child: Container(
          width: double.infinity,
          constraints: BoxConstraints(maxWidth: isCompact ? double.infinity : 480),
          margin: EdgeInsets.symmetric(horizontal: isCompact ? 16 : 32),
          padding: EdgeInsets.symmetric(
            vertical: isCompact ? 10 : 11,
            horizontal: isCompact ? 12 : 16,
          ),
          decoration: BoxDecoration(
            color: themeColors.cardSurface,
            borderRadius: BorderRadius.circular(36),
            border: isDark ? Border.all(color: themeColors.border) : null,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: isDark ? 0.35 : 0.10),
                blurRadius: 18,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: LayoutBuilder(
            builder: (context, barConstraints) {
              final l10n = context.l10n;
              final tabRow = Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildBottomTab(
                    context,
                    ref,
                    navigation,
                    AppModule.books,
                    LucideIcons.bookOpen,
                    l10n.navBooks,
                    isCompact,
                  ),
                  _buildBottomTab(
                    context,
                    ref,
                    navigation,
                    AppModule.payments,
                    LucideIcons.wallet,
                    l10n.navPayments,
                    isCompact,
                  ),
                  _buildBottomTab(
                    context,
                    ref,
                    navigation,
                    AppModule.social,
                    LucideIcons.messageCircle,
                    l10n.navSocial,
                    isCompact,
                  ),
                  _buildBottomTab(
                    context,
                    ref,
                    navigation,
                    AppModule.profile,
                    LucideIcons.user,
                    l10n.navProfile,
                    isCompact,
                  ),
                ],
              );
              if (barConstraints.maxWidth < 360) {
                return FittedBox(fit: BoxFit.scaleDown, child: tabRow);
              }
              return tabRow;
            },
          ),
        ),
      ),
    );
  }

  Widget _buildBottomTab(
    BuildContext context,
    WidgetRef ref,
    NavigationState navigation,
    AppModule module,
    IconData icon,
    String label, [
    bool isCompact = false,
  ]) {
    final isActive = navigation.currentModule == module;
    final themeColors = AppColors.of(context);
    return Semantics(
      button: true,
      selected: isActive,
      label: label,
      child: Tooltip(
        message: label,
        child: GestureDetector(
          onTap: () => _switchToModule(ref, module),
          behavior: HitTestBehavior.opaque,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 350),
            curve: Curves.easeInOutCubic,
            padding: EdgeInsets.symmetric(
              horizontal: isCompact ? (isActive ? 16 : 12) : 18,
              vertical: isCompact ? 10 : 11,
            ),
            decoration: BoxDecoration(
              color: isActive ? AppColors.primaryGreen : Colors.transparent,
              borderRadius: BorderRadius.circular(26),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  icon,
                  color: isActive ? Colors.white : themeColors.secondaryText,
                  size: isCompact ? 20 : 22,
                ),
                AnimatedSize(
                  duration: const Duration(milliseconds: 350),
                  curve: Curves.easeInOutCubic,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (isActive) ...[
                        SizedBox(width: isCompact ? 6 : 8),
                        Text(
                          label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: isCompact ? 13 : 14,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _getPage(AppRoute route) {
    switch (route) {
      case AppRoute.dashboard:
        return DashboardPage(key: ValueKey(route));
      case AppRoute.meetup:
        return BetaClubPage(key: ValueKey(route));
      case AppRoute.billing:
        return BillingPage(key: ValueKey(route));
      case AppRoute.simpleBilling:
        return SimpleBillingPage(key: ValueKey(route));
      case AppRoute.people:
        return PeoplePage(key: ValueKey(route));
      case AppRoute.help:
        return HelpPage(key: ValueKey(route));
      case AppRoute.rewards:
        return RewardsPage(key: ValueKey(route));
      case AppRoute.tradingDocs:
        return TradingDocsPage(key: ValueKey(route));
      case AppRoute.betaClub:
        return BetaClubPage(key: ValueKey(route));
      case AppRoute.wallet:
        return WalletPage(key: ValueKey(route));
      case AppRoute.transaction:
        return TransactionPage(key: ValueKey(route));
      case AppRoute.segregation:
        return SegregationPage(key: ValueKey(route));
      case AppRoute.splitCollect:
        return SplitCollectPage(key: ValueKey(route));
      case AppRoute.planner:
        return PlannerPage(key: ValueKey(route));
      case AppRoute.referral:
        return ReferralPage(key: ValueKey(route));
      case AppRoute.profile:
        return ProfilePage(key: ValueKey(route));
      case AppRoute.manageAccount:
      case AppRoute.storage:
        return DashboardPage(key: ValueKey(AppRoute.dashboard));
      case AppRoute.settings:
        return ConnectedSettingsPage(key: ValueKey(route));
      case AppRoute.newInvoice:
        return NewInvoicePage(key: ValueKey(route));
      case AppRoute.accounting:
        return AccountingPage(key: ValueKey(route));
      case AppRoute.income:
        return const IncomePage();
      case AppRoute.expenses:
        return ExpensesPage(key: ValueKey(route));
     case AppRoute.falc:
  return const FalcPage();

      case AppRoute.gst:
        return GstPage(key: ValueKey(route));
      case AppRoute.sales:
        return OrdersPage(key: ValueKey(route));
      case AppRoute.customers:
        return CustomersPage(key: ValueKey(route));
      case AppRoute.returns:
        return ReturnsPage(key: ValueKey(route));
      case AppRoute.purchase:
        return PurchaseInvoicePage(key: ValueKey(route));
      case AppRoute.purchaseDetails:
        return PurchaseDetailsPage(key: ValueKey(route));
      case AppRoute.taxDeductions:
        return TaxDeductionsPage(key: ValueKey(route));
      case AppRoute.suppliers:
        return SuppliersPage(key: ValueKey(route));
      case AppRoute.registerSupplier:
        return RegisterSupplierPage(key: ValueKey(route));
      case AppRoute.products:
        return ProductsPage(key: ValueKey(route));
      case AppRoute.stock:
        return StockPage(key: ValueKey(route));
      case AppRoute.warehouse:
        return WarehousePage(key: ValueKey(route));
      case AppRoute.hr:
      case AppRoute.staff:
        return StaffPage(key: ValueKey(route));
      case AppRoute.staffDetails:
        return StaffDetailsPage(key: ValueKey(route));
      case AppRoute.attendance:
        return AttendancePage(key: ValueKey(route));
      case AppRoute.manualPunchEntry:
        return ManualPunchPanel(key: ValueKey(route));
      case AppRoute.regularizeMissedPunch:
        return RegularizePunchPanel(key: ValueKey(route));
      case AppRoute.payroll:
        return PayrollPage(key: ValueKey(route));
      case AppRoute.allocateEmployeeLoan:
        return EmployeeLoanPanel(key: ValueKey(route));
      case AppRoute.processMonthlyPayroll:
        return ProcessPayrollPanel(key: ValueKey(route));
      case AppRoute.pos:
        return PosPage(key: ValueKey(route));
      case AppRoute.reports:
        return ReportsPage(key: ValueKey(route));
      case AppRoute.marketing:
        return MarketingPage(key: ValueKey(route));
      case AppRoute.barcodeGen:
        return BarcodeGenPage(key: ValueKey(route));
      case AppRoute.auditHub:
        return AuditHubPage(key: ValueKey(route));
      case AppRoute.fintech:
        return FintechPage(key: ValueKey(route));
      case AppRoute.subscription:
        return SubscriptionPage(key: ValueKey(route));
      case AppRoute.recordExpense:
        return RecordExpenseModal(key: ValueKey(route));
      case AppRoute.lodgeStaffClaim:
        return LodgeStaffClaimModal(key: ValueKey(route));
      case AppRoute.generateEWayBill:
        return GenerateEWayBillModal(key: ValueKey(route));
      case AppRoute.generateEInvoice:
        return GenerateEInvoiceModal(key: ValueKey(route));
      case AppRoute.invoiceTemplates:
        return InvoiceTemplatesModal(key: ValueKey(route));
      case AppRoute.newSalesOrder:
        return NewSalesOrderPage(key: ValueKey(AppRoute.newSalesOrder));
      case AppRoute.addCustomer:
        return AddCustomerModal(key: ValueKey(route));
      case AppRoute.newCustomerReturn:
        return NewCustomerReturnModal(key: ValueKey(route));
      case AppRoute.newSupplierReturn:
        return NewSupplierReturnModal(key: ValueKey(route));
      case AppRoute.newPO:
        return NewPOModal(key: ValueKey(route));
      case AppRoute.newPurchaseBill:
        return NewPurchaseBillModal(key: ValueKey(route));
      case AppRoute.purchaseReturn:
        return PurchaseReturnModal(key: ValueKey(route));
      case AppRoute.registerProduct:
        return RegisterProductModal(key: ValueKey(route));
      case AppRoute.adjustStock:
        return AdjustStockModal(key: ValueKey(route));
      case AppRoute.warehouseTransfer:
        return WarehouseTransferModal(key: ValueKey(route));
      case AppRoute.registerWarehouse:
        return RegisterWarehouseModal(key: ValueKey(route));
      case AppRoute.goodsInwardReceipt:
        return GoodsInwardReceiptModal(key: ValueKey(route));
      case AppRoute.interWarehouseTransfer:
        return InterWarehouseTransferModal(key: ValueKey(route));
      case AppRoute.secureAuditExport:
        return SecureAuditExportModal(key: ValueKey(route));
      case AppRoute.recordAccountingEntry:
        return RecordAccountingEntryModal(key: ValueKey(route));
      case AppRoute.scheduleReturnReminder:
        return ScheduleReturnReminderPanel(key: ValueKey(route));
      case AppRoute.track:
        return MoneyTrackerPage(key: ValueKey(route));
      case AppRoute.subscriptionVault:
        return SubscriptionVaultPage(key: ValueKey(route));
      case AppRoute.goalBuckets:
      case AppRoute.debtPayoff:
        return GoalBucketsPage(key: ValueKey(route));
      case AppRoute.documents:
        return DocumentsPage(key: ValueKey(route));
      case AppRoute.cashFlowHeatmap:
        return DashboardPage(key: const ValueKey(AppRoute.dashboard));
      case AppRoute.educationPlanner:
        return EducationPlannerPage(key: ValueKey(route));
      case AppRoute.financialTools:
      case AppRoute.financialSimulator:
      case AppRoute.inflationCalculator:
      case AppRoute.retirementPlanner:
      case AppRoute.portfolioRebalancing:
      case AppRoute.sipCalculator:
      case AppRoute.personalDocumentVault:
        final activeAccountId = ref.watch(
          activeAccountProvider.select((acc) => acc.id),
        );
        final targetTool = ref.watch(
          navigationProvider.select((n) => n.financialToolTarget),
        );
        return FinancialToolsPage(
          key: ValueKey('financialTools_$activeAccountId'),
          initialTool: targetTool,
        );
      default:
        return Center(
          key: ValueKey(route),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                LucideIcons.construction,
                size: 64,
                color: AppColors.border,
              ),
              const SizedBox(height: 16),
              Text(
                'Page ${route.name} is under construction',
                style: const TextStyle(color: AppColors.secondaryText),
              ),
            ],
          ),
        );
    }
  }

  void _switchToModule(WidgetRef ref, AppModule module) {
    if (ref.read(bitToolCalculatorMainViewProvider)) {
      ref.read(bitToolCalculatorMainViewProvider.notifier).state = false;
    }
    if (_userExplicitlyChoseSplit) {
      setState(() {
        _userExplicitlyChoseSplit = false;
        _splitCalculatorHeight = null;
      });
    }
    if (module == AppModule.books) {
      ref
          .read(navigationProvider.notifier)
          .setModuleAndRoute(AppModule.books, AppRoute.dashboard);
    } else if (module == AppModule.payments) {
      ref
          .read(navigationProvider.notifier)
          .setModuleAndRoute(AppModule.payments, AppRoute.people);
    } else if (module == AppModule.social) {
      ref
          .read(navigationProvider.notifier)
          .setModuleAndRoute(AppModule.social, AppRoute.betaClub);
    } else if (module == AppModule.profile) {
      ref
          .read(navigationProvider.notifier)
          .setModuleAndRoute(AppModule.profile, AppRoute.profile);
    }
  }
}
