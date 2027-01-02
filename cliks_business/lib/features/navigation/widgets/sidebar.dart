import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../core/localization/l10n_ext.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/navigation/navigation_provider.dart';
import '../../billing/providers/subscription_provider.dart';
import '../../billing/repositories/subscription_repository.dart';
import '../pages/macos_storage_page.dart';
import '../pages/mobile_storage_page.dart';
import 'sidebar_utility_rail.dart';
import '../../../widgets/modals/add_transaction_modal.dart';

class Sidebar extends ConsumerWidget {
  const Sidebar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = Localizations.of<AppLocalizations>(context, AppLocalizations);
    final navigation = ref.watch(navigationProvider);
    final isDesktopSidebar =
        Theme.of(context).platform == TargetPlatform.macOS ||
        defaultTargetPlatform == TargetPlatform.macOS ||
        Theme.of(context).platform == TargetPlatform.windows ||
        defaultTargetPlatform == TargetPlatform.windows ||
        defaultTargetPlatform == TargetPlatform.linux ||
        (kIsWeb && MediaQuery.of(context).size.width >= 1100);

    if (isDesktopSidebar) {
      return _buildMacOSSidebar(context, ref, navigation);
    }

    final double topPadding = MediaQuery.of(context).padding.top;
    final double screenWidth = MediaQuery.of(context).size.width;
    final double drawerWidth = (screenWidth * 0.85).clamp(295.0, 315.0);

    final themeColors = AppColors.of(context);
    return Container(
      width: drawerWidth,
      decoration: BoxDecoration(
        color: themeColors.sidebarBackground,
        border: Border(right: BorderSide(color: themeColors.border)),
      ),
      child: Column(
        children: [
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                // Top section - stays fixed curvy green gradient card
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.fromLTRB(16, 24 + topPadding, 16, 20),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [AppColors.primaryGreen, Color(0xFF0F5B2E)],
                    ),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(24),
                      bottomRight: Radius.circular(24),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            clipBehavior: Clip.antiAlias,
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: const Color(
                                0xFFE8F5E9,
                              ), // Light green covering the curvy square
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Image.asset(
                              'assets/cliks_logo.png',
                              width: 28,
                              height: 28,
                              fit: BoxFit.contain,
                              errorBuilder: (context, error, stackTrace) =>
                                  Image.asset(
                                    'assets/images/icon.png',
                                    width: 28,
                                    height: 28,
                                    fit: BoxFit.contain,
                                  ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          const Text(
                            'Cliks',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              letterSpacing: -0.5,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Divider(
                        height: 1,
                        thickness: 1,
                        color: Colors.white.withValues(alpha: 0.2),
                      ),
                      const SizedBox(height: 12),
                      const SidebarUtilityRail(),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Scrollable rest of the list (now inline in main ListView)
                if (navigation.currentModule == AppModule.books) ...[
                  // + Add Income & + Add Expense Action Buttons
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 6,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: InkWell(
                            onTap: () {
                              final scaffold = Scaffold.maybeOf(context);
                              if (scaffold != null && scaffold.isDrawerOpen) {
                                Navigator.pop(context);
                              }
                              showDialog(
                                context: context,
                                builder: (_) => const AddTransactionModal(
                                  initialType: TransactionType.income,
                                  showTypeTabs: false,
                                ),
                              );
                            },
                            borderRadius: BorderRadius.circular(8),
                            child: Container(
                              height: 36,
                              decoration: BoxDecoration(
                                color: const Color(0xFF10B981),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              alignment: Alignment.center,
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 4),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const Icon(
                                        LucideIcons.plus,
                                        size: 13,
                                        color: Colors.white,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        (l10n?.actionAddIncome ?? 'Add Income')
                                            .replaceFirst(RegExp(r'^\+\s*'), ''),
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: InkWell(
                            onTap: () {
                              final scaffold = Scaffold.maybeOf(context);
                              if (scaffold != null && scaffold.isDrawerOpen) {
                                Navigator.pop(context);
                              }
                              showDialog(
                                context: context,
                                builder: (_) => const AddTransactionModal(
                                  initialType: TransactionType.expense,
                                  showTypeTabs: false,
                                ),
                              );
                            },
                            borderRadius: BorderRadius.circular(8),
                            child: Container(
                              height: 36,
                              decoration: BoxDecoration(
                                color: const Color(0xFFEF4444),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              alignment: Alignment.center,
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 4),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const Icon(
                                        LucideIcons.plus,
                                        size: 13,
                                        color: Colors.white,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        (l10n?.actionAddExpense ?? 'Add Expense')
                                            .replaceFirst(RegExp(r'^\+\s*'), ''),
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Dashboard Button
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    child: InkWell(
                      onTap: () {
                        ref
                            .read(navigationProvider.notifier)
                            .setRoute(AppRoute.dashboard);
                      },
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: (navigation.currentRoute == AppRoute.dashboard)
                              ? AppColors.primaryGreen.withValues(alpha: 0.15)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color:
                                (navigation.currentRoute == AppRoute.dashboard)
                                ? AppColors.primaryGreen
                                : Colors.transparent,
                            width: 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              LucideIcons.layoutDashboard,
                              size: 20,
                              color:
                                  (navigation.currentRoute ==
                                      AppRoute.dashboard)
                                  ? AppColors.primaryGreen
                                  : AppColors.secondaryText,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                Localizations.of<AppLocalizations>(
                                      context,
                                      AppLocalizations,
                                    )?.navDashboard ??
                                    'Dashboard',
                                style: TextStyle(
                                  color:
                                      (navigation.currentRoute ==
                                          AppRoute.dashboard)
                                      ? AppColors.primaryGreen
                                      : AppColors.darkText,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  _SidebarItem(
                    icon: LucideIcons.calculator,
                    label: Localizations.of<AppLocalizations>(
                          context,
                          AppLocalizations,
                        )?.navAccounts ??
                        'Accounts',
                    isSelected: navigation.currentRoute == AppRoute.accounting,
                    onTap: () {
                      final scaffold = Scaffold.maybeOf(context);
                      if (scaffold != null && scaffold.isDrawerOpen) {
                        Navigator.pop(context);
                      }
                      ref
                          .read(navigationProvider.notifier)
                          .setRoute(AppRoute.accounting);
                    },
                  ),
                  _SidebarItem(
                    icon: LucideIcons.banknote,
                    label: Localizations.of<AppLocalizations>(
                          context,
                          AppLocalizations,
                        )?.navIncome ??
                        'Income',
                    isSelected: navigation.currentRoute == AppRoute.income,
                    onTap: () {
                      final scaffold = Scaffold.maybeOf(context);
                      if (scaffold != null && scaffold.isDrawerOpen) {
                        Navigator.pop(context);
                      }
                      ref
                          .read(navigationProvider.notifier)
                          .setRoute(AppRoute.income);
                    },
                  ),
                  _SidebarItem(
                    icon: LucideIcons.trendingDown,
                    label: Localizations.of<AppLocalizations>(
                          context,
                          AppLocalizations,
                        )?.navExpense ??
                        'Expense',
                    isSelected: navigation.currentRoute == AppRoute.expenses,
                    onTap: () {
                      final scaffold = Scaffold.maybeOf(context);
                      if (scaffold != null && scaffold.isDrawerOpen) {
                        Navigator.pop(context);
                      }
                      ref
                          .read(navigationProvider.notifier)
                          .setRoute(AppRoute.expenses);
                    },
                  ),
                  _SidebarItem(
                    icon: LucideIcons.shoppingCart,
                    label: Localizations.of<AppLocalizations>(
                          context,
                          AppLocalizations,
                        )?.navPurchases ??
                        'Purchases',
                    isSelected:
                        navigation.currentRoute == AppRoute.purchaseDetails ||
                        navigation.currentRoute == AppRoute.purchase,
                    onTap: () {
                      final scaffold = Scaffold.maybeOf(context);
                      if (scaffold != null && scaffold.isDrawerOpen) {
                        Navigator.pop(context);
                      }
                      ref
                          .read(navigationProvider.notifier)
                          .setRoute(AppRoute.purchaseDetails);
                    },
                  ),

                  _SidebarItem(
                    icon: LucideIcons.calculator,
                    label: Localizations.of<AppLocalizations>(
                          context,
                          AppLocalizations,
                        )?.navFalc ??
                        'Falc',
                    isSelected: navigation.currentRoute == AppRoute.falc,
                    onTap: () {
                      final scaffold = Scaffold.maybeOf(context);
                      if (scaffold != null && scaffold.isDrawerOpen) {
                        Navigator.pop(context);
                      }
                      ref
                          .read(navigationProvider.notifier)
                          .setRoute(AppRoute.falc);
                    },
                  ),
                  _SidebarItem(
                    icon: LucideIcons.barChart3,
                    label: Localizations.of<AppLocalizations>(
                          context,
                          AppLocalizations,
                        )?.navReport ??
                        'Report',
                    isSelected: navigation.currentRoute == AppRoute.reports,
                    onTap: () {
                      final scaffold = Scaffold.maybeOf(context);
                      if (scaffold != null && scaffold.isDrawerOpen) {
                        Navigator.pop(context);
                      }
                      ref
                          .read(navigationProvider.notifier)
                          .setRoute(AppRoute.reports);
                    },
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: Divider(
                      height: 1,
                      thickness: 1,
                      color: Color(0xFFDCF2E4),
                    ),
                  ),
                ] else if (navigation.currentModule == AppModule.payments) ...[
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          final scaffold = Scaffold.maybeOf(context);
                          if (scaffold != null && scaffold.isDrawerOpen) {
                            Navigator.pop(context);
                          }
                          showDialog(
                            context: context,
                            builder: (_) =>
                                const AddTransactionModal.forTransactions(),
                          );
                        },
                        icon: const Icon(LucideIcons.plus, size: 15),
                        label: Text(
                          l10n?.txnAddTransaction ?? 'Add Transaction',
                          style: const TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF17633D),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                  ),
                   _SidebarItem(
                    icon: LucideIcons.users,
                    label: l10n?.navPeople ?? 'People',
                    isSelected: navigation.currentRoute == AppRoute.people,
                    onTap: () {
                      final scaffold = Scaffold.maybeOf(context);
                      if (scaffold != null && scaffold.isDrawerOpen) {
                        Navigator.pop(context);
                      }
                      ref
                          .read(navigationProvider.notifier)
                          .setRoute(AppRoute.people);
                    },
                  ),
                  _SidebarItem(
                    icon: LucideIcons.history,
                    label: l10n?.navTransaction ?? 'Transaction',
                    isSelected: navigation.currentRoute == AppRoute.transaction,
                    onTap: () {
                      final scaffold = Scaffold.maybeOf(context);
                      if (scaffold != null && scaffold.isDrawerOpen) {
                        Navigator.pop(context);
                      }
                      ref
                          .read(navigationProvider.notifier)
                          .setRoute(AppRoute.transaction);
                    },
                  ),
                  _SidebarItem(
                    icon: LucideIcons.split,
                    label: l10n?.navSegregation ?? 'Segregation',
                    isSelected: navigation.currentRoute == AppRoute.segregation,
                    onTap: () {
                      final scaffold = Scaffold.maybeOf(context);
                      if (scaffold != null && scaffold.isDrawerOpen) {
                        Navigator.pop(context);
                      }
                      ref
                          .read(navigationProvider.notifier)
                          .setRoute(AppRoute.segregation);
                    },
                  ),
                  _SidebarItem(
                    icon: LucideIcons.gitPullRequest,
                    label: l10n?.navSplitCollect ?? 'Split & Collect',
                    isSelected:
                        navigation.currentRoute == AppRoute.splitCollect,
                    onTap: () {
                      final scaffold = Scaffold.maybeOf(context);
                      if (scaffold != null && scaffold.isDrawerOpen) {
                        Navigator.pop(context);
                      }
                      ref
                          .read(navigationProvider.notifier)
                          .setRoute(AppRoute.splitCollect);
                    },
                  ),
                  _SidebarItem(
                    icon: LucideIcons.calendarDays,
                    label: l10n?.navPlanner ?? 'Planner',
                    isSelected: navigation.currentRoute == AppRoute.planner,
                    onTap: () {
                      final scaffold = Scaffold.maybeOf(context);
                      if (scaffold != null && scaffold.isDrawerOpen) {
                        Navigator.pop(context);
                      }
                      ref
                          .read(navigationProvider.notifier)
                          .setRoute(AppRoute.planner);
                    },
                  ),
                 
                ] else if (navigation.currentModule == AppModule.social) ...[
                  _PartnerLaunchComingSoonItem(
                    isSelected: navigation.currentRoute == AppRoute.betaClub,
                    onTap: () {
                      final scaffold = Scaffold.maybeOf(context);

                      if (scaffold != null && scaffold.isDrawerOpen) {
                        Navigator.pop(context);
                      }

                      ref
                          .read(navigationProvider.notifier)
                          .setRoute(AppRoute.betaClub);
                    },
                  ),
                  _SidebarItem(
                    icon: LucideIcons.trendingUp,
                    label: l10n?.navTradingDocs ?? 'Trading Docs',
                    isSelected: navigation.currentRoute == AppRoute.tradingDocs,
                    onTap: () {
                      final scaffold = Scaffold.maybeOf(context);
                      if (scaffold != null && scaffold.isDrawerOpen) {
                        Navigator.pop(context);
                      }
                      ref
                          .read(navigationProvider.notifier)
                          .setRoute(AppRoute.tradingDocs);
                    },
                  ),
                ] else if (navigation.currentModule == AppModule.profile) ...[
                  _SidebarItem(
                    icon: LucideIcons.user,
                    label: l10n?.navProfile ?? 'Account Profile',
                    isSelected: navigation.currentRoute == AppRoute.profile,
                    onTap: () => ref
                        .read(navigationProvider.notifier)
                        .setRoute(AppRoute.profile),
                  ),
                ],
              ],
            ),
          ),
          _MacOSReferAndEarnTile(
            isSelected: navigation.currentRoute == AppRoute.referral,
            onTap: () {
              final scaffold = Scaffold.maybeOf(context);
              if (scaffold != null && scaffold.isDrawerOpen) {
                Navigator.pop(context);
              }
              ref.read(navigationProvider.notifier).setRoute(AppRoute.referral);
            },
          ),
          const _MobileSidebarBottomFixed(),
        ],
      ),
    );
  }

  Widget _buildMacOSSidebar(
    BuildContext context,
    WidgetRef ref,
    NavigationState navigation,
  ) {
    final l10n = Localizations.of<AppLocalizations>(context, AppLocalizations);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final themeColors = AppColors.of(context);
    return Container(
      width: 260,
      decoration: BoxDecoration(
        color: isDark ? themeColors.sidebarBackground : const Color(0xFFF0FDF4),
        border: Border(
          right: BorderSide(
            color: isDark ? themeColors.border : const Color(0xFFDCF2E4),
          ),
        ),
      ),
      child: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 12),
              children: [
                if (navigation.currentModule == AppModule.books) ...[
                  // 0. + Add Income & + Add Expense Action Buttons
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 6,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: InkWell(
                            onTap: () {
                              showDialog(
                                context: context,
                                builder: (_) => const AddTransactionModal(
                                  initialType: TransactionType.income,
                                  showTypeTabs: false,
                                ),
                              );
                            },
                            borderRadius: BorderRadius.circular(8),
                            child: Container(
                              height: 32,
                              decoration: BoxDecoration(
                                color: const Color(0xFF10B981),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              alignment: Alignment.center,
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 4),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const Icon(
                                        LucideIcons.plus,
                                        size: 13,
                                        color: Colors.white,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        (l10n?.actionAddIncome ?? 'Add Income')
                                            .replaceFirst(RegExp(r'^\+\s*'), ''),
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.w700,
                                          fontSize: 11.5,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: InkWell(
                            onTap: () {
                              showDialog(
                                context: context,
                                builder: (_) => const AddTransactionModal(
                                  initialType: TransactionType.expense,
                                  showTypeTabs: false,
                                ),
                              );
                            },
                            borderRadius: BorderRadius.circular(8),
                            child: Container(
                              height: 32,
                              decoration: BoxDecoration(
                                color: const Color(0xFFEF4444),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              alignment: Alignment.center,
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 4),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const Icon(
                                        LucideIcons.plus,
                                        size: 13,
                                        color: Colors.white,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        (l10n?.actionAddExpense ?? 'Add Expense')
                                            .replaceFirst(RegExp(r'^\+\s*'), ''),
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.w700,
                                          fontSize: 11.5,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 4),

                  // 1. Dashboard Pill
                  _buildMacOSItem(
                    icon: LucideIcons.layoutGrid,
                    label: l10n?.navDashboard ?? 'Dashboard',
                    isSelected: navigation.currentRoute == AppRoute.dashboard,
                    onTap: () {
                      ref
                          .read(navigationProvider.notifier)
                          .setRoute(AppRoute.dashboard);
                    },
                  ),

                  // 2. Accounts
                  _buildMacOSItem(
                    icon: LucideIcons.calculator,
                    label: l10n?.navAccounts ?? 'Accounts',
                    isSelected: navigation.currentRoute == AppRoute.accounting,
                    onTap: () => ref
                        .read(navigationProvider.notifier)
                        .setRoute(AppRoute.accounting),
                  ),

                  // 3. Income
                  _buildMacOSItem(
                    icon: LucideIcons.banknote,
                    label: l10n?.navIncome ?? 'Income',
                    isSelected: navigation.currentRoute == AppRoute.income,
                    onTap: () => ref
                        .read(navigationProvider.notifier)
                        .setRoute(AppRoute.income),
                  ),

                  // 4. Expense
                  _buildMacOSItem(
                    icon: LucideIcons.trendingDown,
                    label: l10n?.navExpense ?? 'Expense',
                    isSelected: navigation.currentRoute == AppRoute.expenses,
                    onTap: () => ref
                        .read(navigationProvider.notifier)
                        .setRoute(AppRoute.expenses),
                  ),

                  // 5. Purchases
                  _buildMacOSItem(
                    icon: LucideIcons.shoppingCart,
                    label: l10n?.navPurchases ?? 'Purchases',
                    isSelected:
                        navigation.currentRoute == AppRoute.purchaseDetails ||
                        navigation.currentRoute == AppRoute.purchase,
                    onTap: () => ref
                        .read(navigationProvider.notifier)
                        .setRoute(AppRoute.purchaseDetails),
                  ),

                  // Falc
                  _buildMacOSItem(
                    icon: LucideIcons.calculator,
                    label: l10n?.navFalc ?? 'Falc',
                    isSelected: navigation.currentRoute == AppRoute.falc,
                    onTap: () {
                      ref
                          .read(navigationProvider.notifier)
                          .setRoute(AppRoute.falc);
                    },
                  ),
                  // 6. Report
                  _buildMacOSItem(
                    icon: LucideIcons.barChart3,
                    label: l10n?.navReport ?? 'Report',
                    isSelected: navigation.currentRoute == AppRoute.reports,
                    onTap: () => ref
                        .read(navigationProvider.notifier)
                        .setRoute(AppRoute.reports),
                  ),
                ] else if (navigation.currentModule == AppModule.payments) ...[
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (_) =>
                                const AddTransactionModal.forTransactions(),
                          );
                        },
                        icon: const Icon(LucideIcons.plus, size: 15),
                        label: Text(
                          l10n?.txnAddTransaction ?? 'Add Transaction',
                          style: const TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF17633D),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                  ),
                  _buildMacOSItem(
                    icon: LucideIcons.users,
                    label: l10n?.navPeople ?? 'People',
                    isSelected: navigation.currentRoute == AppRoute.people,
                    onTap: () => ref
                        .read(navigationProvider.notifier)
                        .setRoute(AppRoute.people),
                  ),
                  _buildMacOSItem(
                    icon: LucideIcons.history,
                    label: l10n?.navTransaction ?? 'Transaction',
                    isSelected: navigation.currentRoute == AppRoute.transaction,
                    onTap: () => ref
                        .read(navigationProvider.notifier)
                        .setRoute(AppRoute.transaction),
                  ),
                  _buildMacOSItem(
                    icon: LucideIcons.split,
                    label: l10n?.navSegregation ?? 'Segregation',
                    isSelected: navigation.currentRoute == AppRoute.segregation,
                    onTap: () => ref
                        .read(navigationProvider.notifier)
                        .setRoute(AppRoute.segregation),
                  ),
                  _buildMacOSItem(
                    icon: LucideIcons.gitPullRequest,
                    label: l10n?.navSplitCollect ?? 'Split & Collect',
                    isSelected:
                        navigation.currentRoute == AppRoute.splitCollect,
                    onTap: () => ref
                        .read(navigationProvider.notifier)
                        .setRoute(AppRoute.splitCollect),
                  ),
                  _buildMacOSItem(
                    icon: LucideIcons.calendarDays,
                    label: l10n?.navPlanner ?? 'Planner',
                    isSelected: navigation.currentRoute == AppRoute.planner,
                    onTap: () => ref
                        .read(navigationProvider.notifier)
                        .setRoute(AppRoute.planner),
                  ),
                ] else if (navigation.currentModule == AppModule.social) ...[
                  _PartnerLaunchComingSoonItem(
                    desktop: true,
                    isSelected: navigation.currentRoute == AppRoute.betaClub,
                    onTap: () => ref
                        .read(navigationProvider.notifier)
                        .setRoute(AppRoute.betaClub),
                  ),
                  _buildMacOSItem(
                    icon: LucideIcons.fileText,
                    label: l10n?.navTradingDocs ?? 'Trading Docs',
                    isSelected: navigation.currentRoute == AppRoute.tradingDocs,
                    onTap: () => ref
                        .read(navigationProvider.notifier)
                        .setRoute(AppRoute.tradingDocs),
                  ),
                ] else if (navigation.currentModule == AppModule.profile) ...[
                  _buildMacOSItem(
                    icon: LucideIcons.user,
                    label: l10n?.navProfile ?? 'Account Profile',
                    isSelected: navigation.currentRoute == AppRoute.profile,
                    onTap: () => ref
                        .read(navigationProvider.notifier)
                        .setRoute(AppRoute.profile),
                  ),
                ],
              ],
            ),
          ),

          // Refer & Earn Section (centered with purple gift icon as in reference image)
          _buildMacOSReferAndEarn(context, ref, navigation),

          // Bottom Area (Storage, Badges, Settings, Help)
          _buildMacOSBottomSection(context, ref, navigation),
        ],
      ),
    );
  }

  Widget _buildMacOSReferAndEarn(
    BuildContext context,
    WidgetRef ref,
    NavigationState navigation,
  ) {
    return _MacOSReferAndEarnTile(
      isSelected: navigation.currentRoute == AppRoute.referral,
      onTap: () =>
          ref.read(navigationProvider.notifier).setRoute(AppRoute.referral),
    );
  }

  bool get _showStorageCard => false;

  Widget _buildMacOSBottomSection(
    BuildContext context,
    WidgetRef ref,
    NavigationState navigation,
  ) {
    final l10n = Localizations.of<AppLocalizations>(context, AppLocalizations);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final themeColors = AppColors.of(context);
    return Container(
      decoration: BoxDecoration(
        color: isDark ? themeColors.background : Colors.white,
        border: Border(
          top: BorderSide(
            color: isDark ? themeColors.border : const Color(0xFFDCF2E4),
            width: 1,
          ),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 8),

          // 1. Storage Card (Compact size) — hidden from sidebar without removing code
          if (_showStorageCard)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
              child: MouseRegion(
                cursor: SystemMouseCursors.click,
                child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  final isDesktopStorage =
                      Theme.of(context).platform == TargetPlatform.macOS ||
                      defaultTargetPlatform == TargetPlatform.macOS ||
                      Theme.of(context).platform == TargetPlatform.windows ||
                      defaultTargetPlatform == TargetPlatform.windows ||
                      defaultTargetPlatform == TargetPlatform.linux ||
                      (kIsWeb && MediaQuery.of(context).size.width >= 1100);
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => isDesktopStorage
                          ? const MacOsStoragePage()
                          : const MobileStoragePage(),
                    ),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEFF6FF),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: const Color(0xFFDBEAFE),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        LucideIcons.cloud,
                        color: Color(0xFF2563EB),
                        size: 15,
                      ),
                      const SizedBox(width: 8),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Storage',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 11.5,
                                color: Color(0xFF0F172A),
                              ),
                            ),
                            SizedBox(height: 1),
                            Text(
                              '0 KB of 1.00 GB used',
                              style: TextStyle(
                                fontSize: 9.5,
                                color: Color(0xFF475569),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: 26,
                        height: 26,
                        decoration: const BoxDecoration(
                          color: Color(0xFFDBEAFE),
                          shape: BoxShape.circle,
                        ),
                        alignment: Alignment.center,
                        child: const Text(
                          '0%',
                          style: TextStyle(
                            fontSize: 9.5,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF2563EB),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // 2. Dual Badges Capsule (Subscription Button)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
            child: Tooltip(
              message: l10n?.navSubscription ?? 'Subscription Plans',
              child: const _SubscriptionBadgesCard(isDesktop: true),
            ),
          ),

          const SizedBox(height: 4),

          // 3. Settings Item
          _buildMacOSItem(
            icon: LucideIcons.settings,
            label: l10n?.navSettings ?? 'Settings',
            isSelected: navigation.currentRoute == AppRoute.settings,
            onTap: () {
              ref
                  .read(navigationProvider.notifier)
                  .setModuleAndRoute(AppModule.books, AppRoute.settings);
            },
            trailing: const Icon(
              LucideIcons.chevronRight,
              size: 14,
              color: Color(0xFF9CA3AF),
            ),
          ),

          // 4. Help & Support Item
          _buildMacOSItem(
            icon: LucideIcons.helpCircle,
            label: l10n?.navHelpSupport ?? 'Help & Support',
            isSelected: navigation.currentRoute == AppRoute.help,
            onTap: () {
              ref
                  .read(navigationProvider.notifier)
                  .setModuleAndRoute(AppModule.books, AppRoute.help);
            },
            trailing: const Icon(
              LucideIcons.chevronRight,
              size: 14,
              color: Color(0xFF9CA3AF),
            ),
          ),

          const SizedBox(height: 10),
        ],
      ),
    );
  }

  Widget _buildMacOSDaysBadge(
    String days,
    String daysLabel,
    String line1,
    String line2,
    Color accentColor,
  ) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: const Color(0xFF111C38),
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white24, width: 1.5),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                days,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  fontSize: 10,
                  height: 1,
                ),
              ),
              Text(
                daysLabel,
                style: TextStyle(
                  color: accentColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 6,
                  height: 1,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 6),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              line1,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 9.5,
                height: 1.1,
              ),
            ),
            Text(
              line2,
              style: TextStyle(
                color: accentColor,
                fontWeight: FontWeight.bold,
                fontSize: 9.5,
                height: 1.1,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildMacOSItem({
    required IconData icon,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
    Widget? trailing,
  }) {
    return _MacOSSidebarTile(
      icon: icon,
      label: label,
      isSelected: isSelected,
      onTap: onTap,
      trailing: trailing,
      margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8.5),
    );
  }

  Widget _buildMacOSExpandable({
    required IconData icon,
    required String label,
    required List<Widget> children,
    bool isInitiallyExpanded = false,
  }) {
    return Consumer(
      builder: (context, ref, _) {
        final expandedStates = ref.watch(sidebarExpandedProvider);
        final isExpanded = expandedStates[label] ?? isInitiallyExpanded;
        return _MacOSExpandableGroup(
          icon: icon,
          label: label,
          isExpanded: isExpanded,
          onToggle: () {
            ref
                .read(sidebarExpandedProvider.notifier)
                .update((state) => {...state, label: !isExpanded});
          },
          children: children,
        );
      },
    );
  }

  Widget _buildMacOSSubItem({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
    IconData? icon,
  }) {
    return _MacOSSidebarTile(
      icon: icon,
      label: label,
      isSelected: isSelected,
      onTap: onTap,
      margin: const EdgeInsets.symmetric(vertical: 2),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    );
  }
}

// =============================================
// PARTNER LAUNCH DESK - COMING SOON (BOTH LAYOUTS)
// =============================================
// Clickable menu entry; the badge indicates the destination is not launched yet.
class _PartnerLaunchComingSoonItem extends StatelessWidget {
  const _PartnerLaunchComingSoonItem({
    this.desktop = false,
    required this.isSelected,
    required this.onTap,
  });

  final bool desktop;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = Localizations.of<AppLocalizations>(context, AppLocalizations);
    const green = Color(0xFF166534);
    const radius = BorderRadius.all(Radius.circular(10));

    return Semantics(
      button: true,
      label: l10n?.partnerLaunchTitle ?? 'Partner Launch Desk, coming soon',
      child: Tooltip(
        message: l10n?.partnerLaunchTitle ?? 'Partner Launch Desk — Coming Soon',
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: desktop ? 14 : 10,
            vertical: desktop ? 2 : 1.5,
          ),
          child: Material(
            color: isSelected ? const Color(0xFFDCF2E4) : Colors.transparent,
            borderRadius: radius,
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: onTap,
              mouseCursor: SystemMouseCursors.click,
              borderRadius: radius,
              hoverColor: green.withValues(alpha: 0.06),
              splashColor: green.withValues(alpha: 0.12),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: desktop ? 12 : 10,
                  vertical: desktop ? 8.5 : 9,
                ),
                child: Row(
                  children: [
                    Icon(
                      LucideIcons.userCheck,
                      size: desktop ? 18 : 19,
                      color: isSelected ? green : const Color(0xFF667085),
                    ),
                    SizedBox(width: desktop ? 12 : 10),
                    Expanded(
                      child: Text(
                        l10n?.partnerLaunchTitle ?? 'PARTNER LAUNCH DESK',
                        maxLines: 1,
                        softWrap: false,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                          color: isSelected ? green : const Color(0xFF667085),
                        ),
                      ),
                    ),
                    const SizedBox(width: 5),
                    const _ComingSoonBadge(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ComingSoonBadge extends StatelessWidget {
  const _ComingSoonBadge();

  @override
  Widget build(BuildContext context) {
    final l10n = Localizations.of<AppLocalizations>(context, AppLocalizations);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF7E8),
        border: Border.all(color: const Color(0xFFF8E4B5)),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        l10n?.partnerLaunchComingSoon ?? 'Coming Soon',
        maxLines: 1,
        softWrap: false,
        style: const TextStyle(
          color: Color(0xFFB7791F),
          fontSize: 9,
          fontWeight: FontWeight.w600,
          height: 1.1,
        ),
      ),
    );
  }
}

class _MacOSSidebarTile extends StatefulWidget {
  final IconData? icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final Widget? trailing;
  final EdgeInsetsGeometry margin;
  final EdgeInsetsGeometry padding;

  const _MacOSSidebarTile({
    this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.trailing,
    this.margin = const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
    this.padding = const EdgeInsets.symmetric(horizontal: 12, vertical: 8.5),
  });

  @override
  State<_MacOSSidebarTile> createState() => _MacOSSidebarTileState();
}

class _MacOSSidebarTileState extends State<_MacOSSidebarTile> {
  bool _isHovered = false;
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final themeColors = AppColors.of(context);
    final activeGreen = isDark
        ? themeColors.primaryGreen
        : const Color(0xFF166534);
    final Color bgColor;
    if (widget.isSelected) {
      bgColor = isDark
          ? themeColors.primaryGreen.withValues(alpha: 0.16)
          : const Color(0xFFDCF2E4);
    } else if (_isPressed) {
      bgColor = activeGreen.withValues(alpha: 0.12);
    } else if (_isHovered) {
      bgColor = activeGreen.withValues(alpha: 0.08);
    } else {
      bgColor = Colors.transparent;
    }

    final Color contentColor = widget.isSelected || _isHovered
        ? activeGreen
        : (isDark ? themeColors.primaryText : const Color(0xFF111827));
    final Color iconColor = widget.isSelected || _isHovered
        ? activeGreen
        : (isDark ? themeColors.secondaryText : const Color(0xFF4B5563));

    return Padding(
      padding: widget.margin,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),
        child: GestureDetector(
          onTapDown: (_) => setState(() => _isPressed = true),
          onTapUp: (_) => setState(() => _isPressed = false),
          onTapCancel: () => setState(() => _isPressed = false),
          onTap: widget.onTap,
          behavior: HitTestBehavior.opaque,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            curve: Curves.easeOutCubic,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Stack(
              children: [
                // Subtle indicator bar on the left edge ONLY when selected
                if (widget.isSelected)
                  Positioned(
                    left: 0,
                    top: 6,
                    bottom: 6,
                    width: 3.5,
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFF166534),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                Padding(
                  padding: widget.padding,
                  child: Row(
                    children: [
                      if (widget.icon != null) ...[
                        Icon(widget.icon, size: 18, color: iconColor),
                        const SizedBox(width: 12),
                      ],
                      Expanded(
                        child: Text(
                          widget.label,
                          style: TextStyle(
                            color: contentColor,
                            fontWeight: widget.isSelected
                                ? FontWeight.bold
                                : FontWeight.w600,
                            fontSize: 13.5,
                          ),
                        ),
                      ),
                      if (widget.trailing != null) widget.trailing!,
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
}

class _MacOSExpandableGroup extends StatefulWidget {
  final IconData icon;
  final String label;
  final bool isExpanded;
  final VoidCallback onToggle;
  final List<Widget> children;

  const _MacOSExpandableGroup({
    required this.icon,
    required this.label,
    required this.isExpanded,
    required this.onToggle,
    required this.children,
  });

  @override
  State<_MacOSExpandableGroup> createState() => _MacOSExpandableGroupState();
}

class _MacOSExpandableGroupState extends State<_MacOSExpandableGroup> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final isHighlighted = widget.isExpanded || _isHovered;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
          child: MouseRegion(
            cursor: SystemMouseCursors.click,
            onEnter: (_) => setState(() => _isHovered = true),
            onExit: (_) => setState(() => _isHovered = false),
            child: GestureDetector(
              onTap: widget.onToggle,
              behavior: HitTestBehavior.opaque,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 160),
                curve: Curves.easeOutCubic,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 9,
                ),
                decoration: BoxDecoration(
                  color: _isHovered
                      ? const Color(0xFF166534).withValues(alpha: 0.06)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    Icon(
                      widget.icon,
                      size: 18,
                      color: isHighlighted
                          ? const Color(0xFF166534)
                          : const Color(0xFF4B5563),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        widget.label,
                        style: TextStyle(
                          color: isHighlighted
                              ? const Color(0xFF166534)
                              : const Color(0xFF111827),
                          fontWeight: widget.isExpanded
                              ? FontWeight.bold
                              : FontWeight.w600,
                          fontSize: 13.5,
                        ),
                      ),
                    ),
                    AnimatedRotation(
                      turns: widget.isExpanded ? 0.25 : 0.0,
                      duration: const Duration(milliseconds: 180),
                      curve: Curves.easeOutCubic,
                      child: Icon(
                        LucideIcons.chevronRight,
                        size: 16,
                        color: isHighlighted
                            ? const Color(0xFF166534)
                            : const Color(0xFF9CA3AF),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        if (widget.isExpanded)
          Padding(
            padding: const EdgeInsets.only(left: 18, right: 14),
            child: Column(children: widget.children),
          ),
      ],
    );
  }
}

class _SidebarItem extends StatefulWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final Widget? trailing;
  final bool isHeader;

  const _SidebarItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.trailing,
    this.isHeader = false,
  });

  @override
  State<_SidebarItem> createState() => _SidebarItemState();
}

class _SidebarItemState extends State<_SidebarItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final trailingWidget = widget.trailing;
    final isHighlighted = widget.isSelected || _isHovered;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final themeColors = AppColors.of(context);
    final activeGreen = isDark
        ? themeColors.primaryGreen
        : const Color(0xFF166534);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 1.5),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),
        child: InkWell(
          onTap: () {
            widget.onTap();
            if (!widget.isHeader && Scaffold.of(context).isDrawerOpen) {
              Navigator.of(context).pop();
            }
          },
          borderRadius: BorderRadius.circular(10),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            curve: Curves.easeOutCubic,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
            decoration: BoxDecoration(
              color: widget.isSelected
                  ? (isDark
                        ? themeColors.primaryGreen.withValues(alpha: 0.14)
                        : const Color(0xFFDCF2E4))
                  : (_isHovered
                        ? activeGreen.withValues(alpha: 0.08)
                        : Colors.transparent),
              borderRadius: BorderRadius.circular(10),
              border: widget.isSelected && isDark
                  ? Border.all(
                      color: themeColors.primaryGreen.withValues(alpha: 0.45),
                      width: 1,
                    )
                  : null,
            ),
            child: Row(
              children: [
                Icon(
                  widget.icon,
                  size: 19,
                  color: isHighlighted
                      ? activeGreen
                      : (isDark
                            ? themeColors.secondaryText
                            : AppColors.secondaryText),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    widget.label,
                    style: TextStyle(
                      color: isHighlighted
                          ? activeGreen
                          : (isDark
                                ? themeColors.primaryText
                                : AppColors.darkText),
                      fontWeight: widget.isSelected
                          ? FontWeight.w700
                          : FontWeight.w500,
                      fontSize: 13.5,
                    ),
                  ),
                ),
                ?trailingWidget,
              ],
            ),
          ),
        ),
      ),
    );
  }
}

final sidebarExpandedProvider = StateProvider<Map<String, bool>>((ref) => {});

class _SidebarExpandable extends ConsumerWidget {
  final IconData icon;
  final String label;
  final List<Widget> children;

  const _SidebarExpandable({
    required this.icon,
    required this.label,
    required this.children,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final expandedStates = ref.watch(sidebarExpandedProvider);
    final isExpanded = expandedStates[label] ?? false;

    return Column(
      children: [
        _SidebarItem(
          icon: icon,
          label: label,
          isSelected: false,
          isHeader: true,
          onTap: () {
            ref
                .read(sidebarExpandedProvider.notifier)
                .update((state) => {...state, label: !isExpanded});
          },
          trailing: AnimatedRotation(
            turns: isExpanded ? 0.5 : 0.0,
            duration: const Duration(milliseconds: 180),
            curve: Curves.easeOutCubic,
            child: const Icon(
              LucideIcons.chevronDown,
              size: 16,
              color: AppColors.secondaryText,
            ),
          ),
        ),
        if (isExpanded)
          Padding(
            padding: const EdgeInsets.only(left: 32),
            child: Column(children: children),
          ),
      ],
    );
  }
}

class _SidebarSubItem extends StatefulWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _SidebarSubItem({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  State<_SidebarSubItem> createState() => _SidebarSubItemState();
}

class _SidebarSubItemState extends State<_SidebarSubItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final isHighlighted = widget.isSelected || _isHovered;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final themeColors = AppColors.of(context);
    final activeGreen = isDark
        ? themeColors.primaryGreen
        : const Color(0xFF166534);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 1.5),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),
        child: InkWell(
          onTap: () {
            widget.onTap();
            if (Scaffold.of(context).isDrawerOpen) {
              Navigator.of(context).pop();
            }
          },
          borderRadius: BorderRadius.circular(9),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            curve: Curves.easeOutCubic,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: widget.isSelected
                  ? (isDark
                        ? themeColors.primaryGreen.withValues(alpha: 0.16)
                        : const Color(0xFFDCF2E4))
                  : (_isHovered
                        ? activeGreen.withValues(alpha: 0.08)
                        : Colors.transparent),
              borderRadius: BorderRadius.circular(9),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    widget.label,
                    style: TextStyle(
                      color: isHighlighted
                          ? activeGreen
                          : (isDark
                                ? themeColors.secondaryText
                                : AppColors.secondaryText),
                      fontSize: 13,
                      fontWeight: widget.isSelected
                          ? FontWeight.w700
                          : FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

typedef _MobileSidebarBottomFixed = _SidebarBottomFixed;

class _SidebarBottomFixed extends ConsumerWidget {
  const _SidebarBottomFixed();

  bool get _showStorageCard => false;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = Localizations.of<AppLocalizations>(context, AppLocalizations);
    final navigation = ref.watch(navigationProvider);
    final double bottomPadding = MediaQuery.of(context).padding.bottom;

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final themeColors = AppColors.of(context);
    return Container(
      padding: EdgeInsets.fromLTRB(12, 10, 12, 10 + bottomPadding),
      decoration: BoxDecoration(
        color: isDark ? themeColors.cardSurface : Colors.white,
        border: Border(
          top: BorderSide(
            color: isDark ? themeColors.border : const Color(0xFFDCF2E4),
            width: 1,
          ),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // 1. Storage Card — hidden from sidebar without removing code
          if (_showStorageCard) ...[
            _buildStorageCard(context, ref),
            const SizedBox(height: 8),
          ],

          // 2. Dual Badges Capsule (Subscription Button)
          const _SubscriptionBadgesCard(),
          const SizedBox(height: 8),

          // 3 & 4. Settings and Help & Support in a Row (mobile view only)
          Row(
            children: [
              Expanded(
                child: _buildActionCard(
                  context: context,
                  icon: LucideIcons.settings,
                  label: Localizations.of<AppLocalizations>(
                        context,
                        AppLocalizations,
                      )?.navSettings ??
                      'Settings',
                  onTap: () {
                    final scaffold = Scaffold.maybeOf(context);
                    if (scaffold != null && scaffold.isDrawerOpen) {
                      Navigator.pop(context);
                    }
                    ref
                        .read(navigationProvider.notifier)
                        .setRoute(AppRoute.settings);
                  },
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildActionCard(
                  context: context,
                  icon: LucideIcons.helpCircle,
                  label: Localizations.of<AppLocalizations>(
                        context,
                        AppLocalizations,
                      )?.navHelpSupport ??
                      'Help & Support',
                  onTap: () {
                    final scaffold = Scaffold.maybeOf(context);
                    if (scaffold != null && scaffold.isDrawerOpen) {
                      Navigator.pop(context);
                    }
                    ref.read(navigationProvider.notifier).setRoute(AppRoute.help);
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStorageCard(BuildContext context, WidgetRef ref) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: () {
          final isDesktopStorage =
              Theme.of(context).platform == TargetPlatform.macOS ||
              defaultTargetPlatform == TargetPlatform.macOS ||
              Theme.of(context).platform == TargetPlatform.windows ||
              defaultTargetPlatform == TargetPlatform.windows ||
              defaultTargetPlatform == TargetPlatform.linux ||
              (kIsWeb && MediaQuery.of(context).size.width >= 1100);
          if (isDesktopStorage) {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (context) => const MacOsStoragePage()),
            );
          } else {
            final scaffold = Scaffold.maybeOf(context);
            if (scaffold != null && scaffold.isDrawerOpen) {
              Navigator.pop(context);
            }
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => const MobileStoragePage(),
              ),
            );
          }
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: const Color(0xFFEFF6FF),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0xFFDBEAFE), width: 1),
          ),
          child: Row(
            children: [
              const Icon(LucideIcons.cloud, color: Color(0xFF2563EB), size: 15),
              const SizedBox(width: 8),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Storage',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 11.5,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                    SizedBox(height: 1),
                    Text(
                      '0 KB of 1.00 GB used',
                      style: TextStyle(
                        fontSize: 9.5,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF475569),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 26,
                height: 26,
                decoration: const BoxDecoration(
                  color: Color(0xFFDBEAFE),
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: const Text(
                  '0%',
                  style: TextStyle(
                    fontSize: 9.5,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2563EB),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionCard({
    required BuildContext context,
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final themeColors = AppColors.of(context);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 9),
          decoration: BoxDecoration(
            color: isDark ? themeColors.cardSurface : Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: isDark ? themeColors.border : const Color(0xFFE2E8F0),
              width: 1,
            ),
          ),
          child: Row(
            children: [
              Icon(
                icon,
                size: 15,
                color: isDark
                    ? themeColors.primaryText
                    : const Color(0xFF334155),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: isDark
                        ? themeColors.primaryText
                        : const Color(0xFF1E293B),
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ),
              const SizedBox(width: 4),
              Icon(
                LucideIcons.chevronRight,
                size: 13,
                color: isDark
                    ? themeColors.secondaryText
                    : const Color(0xFF94A3B8),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SubscriptionBadgesCard extends ConsumerWidget {
  const _SubscriptionBadgesCard({this.isDesktop = false});

  final bool isDesktop;

  ({
    String subtitle,
    String daysText,
    String daysUnit,
    Color accentColor,
    Color borderColor,
  }) _resolveSubscriptionBadgeData(SubscriptionMeData? userPlan) {
    if (userPlan == null) {
      return (
        subtitle: 'TRIAL PLAN',
        daysText: '--',
        daysUnit: 'DAYS',
        accentColor: const Color(0xFFFBBF24),
        borderColor: const Color(0xFFF59E0B),
      );
    }

    int? days = userPlan.daysRemaining;
    if (days == null && userPlan.effectiveExpiry != null) {
      final diff = userPlan.effectiveExpiry!.difference(DateTime.now()).inDays;
      days = diff < 0 ? 0 : diff;
    }

    if (userPlan.isTrialPlan) {
      final expired = userPlan.trialExpired || (days != null && days <= 0);
      final displayDays = expired ? 0 : (days ?? 0);
      return (
        subtitle: expired ? 'TRIAL EXPIRED' : 'TRIAL PLAN',
        daysText: '$displayDays',
        daysUnit: displayDays == 1 ? 'DAY' : 'DAYS',
        accentColor: expired ? const Color(0xFFF87171) : const Color(0xFFFBBF24),
        borderColor: expired ? const Color(0xFFEF4444) : const Color(0xFFF59E0B),
      );
    }

    final planName = userPlan.displayPlanName.trim();
    final isFree = planName.toLowerCase() == 'free' && days == null;
    if (isFree) {
      return (
        subtitle: 'FREE PLAN',
        daysText: 'FREE',
        daysUnit: 'PLAN',
        accentColor: const Color(0xFF34D399),
        borderColor: const Color(0xFF10B981),
      );
    }

    return (
      subtitle: planName.toUpperCase(),
      daysText: days != null ? '$days' : '--',
      daysUnit: days == 1 ? 'DAY' : 'DAYS',
      accentColor: const Color(0xFFFBBF24),
      borderColor: const Color(0xFFF59E0B),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = Localizations.of<AppLocalizations>(context, AppLocalizations);
    final navigation = ref.watch(navigationProvider);
    final subState = ref.watch(subscriptionProvider);
    final badge = _resolveSubscriptionBadgeData(subState.userPlan);
    final radius = isDesktop ? 12.0 : 16.0;
    final crownBoxSize = isDesktop ? 32.0 : 34.0;
    final circleSize = isDesktop ? 36.0 : 38.0;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(radius),
        onTap: () {
          if (!isDesktop) {
            final scaffold = Scaffold.maybeOf(context);
            if (scaffold != null && scaffold.isDrawerOpen) {
              Navigator.pop(context);
            }
          }
          ref.read(navigationProvider.notifier).setRoute(AppRoute.subscription);
        },
        child: Container(
          padding: isDesktop
              ? const EdgeInsets.symmetric(horizontal: 10, vertical: 8)
              : const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: isDesktop ? const Color(0xFF0C1938) : const Color(0xFF0B1329),
            borderRadius: BorderRadius.circular(radius),
            border: navigation.currentRoute == AppRoute.subscription
                ? Border.all(
                    color: isDesktop
                        ? const Color(0xFFF2C94C)
                        : badge.borderColor,
                    width: 1.5,
                  )
                : null,
          ),
          child: Row(
            children: [
              Container(
                width: crownBoxSize,
                height: crownBoxSize,
                decoration: BoxDecoration(
                  color: const Color(0xFF292524),
                  borderRadius: BorderRadius.circular(isDesktop ? 9 : 10),
                  border: Border.all(
                    color: const Color(0xFF92400E),
                    width: 1,
                  ),
                ),
                child: Icon(
                  LucideIcons.crown,
                  size: isDesktop ? 16 : 17,
                  color: badge.borderColor,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'BOOKS',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        fontSize: isDesktop ? 11.5 : 12,
                        height: 1.15,
                        letterSpacing: 0.3,
                      ),
                    ),
                    Text(
                      badge.subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: badge.accentColor,
                        fontWeight: FontWeight.w800,
                        fontSize: isDesktop ? 9.5 : 10,
                        height: 1.15,
                        letterSpacing: 0.3,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              Container(
                width: circleSize,
                height: circleSize,
                decoration: BoxDecoration(
                  color: const Color(0xFF0B1329),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: badge.borderColor,
                    width: isDesktop ? 1.8 : 2.0,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      badge.daysText,
                      style: TextStyle(
                        color: badge.accentColor,
                        fontWeight: FontWeight.w900,
                        fontSize: isDesktop ? 10.5 : 11,
                        height: 1.0,
                      ),
                    ),
                    Text(
                      badge.daysUnit,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 6.5,
                        height: 1.1,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MacOSReferAndEarnTile extends StatefulWidget {
  final bool isSelected;
  final VoidCallback onTap;

  const _MacOSReferAndEarnTile({required this.isSelected, required this.onTap});

  @override
  State<_MacOSReferAndEarnTile> createState() => _MacOSReferAndEarnTileState();
}

class _MacOSReferAndEarnTileState extends State<_MacOSReferAndEarnTile> {
  bool _isHovered = false;
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final isHighlighted = widget.isSelected || _isHovered || _isPressed;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),
        child: GestureDetector(
          onTapDown: (_) => setState(() => _isPressed = true),
          onTapUp: (_) => setState(() => _isPressed = false),
          onTapCancel: () => setState(() => _isPressed = false),
          onTap: widget.onTap,
          behavior: HitTestBehavior.opaque,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            curve: Curves.easeOutCubic,
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: isHighlighted
                  ? const Color(0xFFF3E8FF)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isHighlighted
                    ? const Color(0xFFE9D5FF)
                    : Colors.transparent,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  LucideIcons.gift,
                  size: 18,
                  color: Color(0xFF7C3AED),
                ),
                const SizedBox(width: 8),
                Text(
                  Localizations.of<AppLocalizations>(
                        context,
                        AppLocalizations,
                      )?.navReferEarn ??
                      'Refer & Earn',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 13.5,
                    fontWeight: widget.isSelected || _isPressed
                        ? FontWeight.w800
                        : (isHighlighted ? FontWeight.w700 : FontWeight.w600),
                    color: isHighlighted
                        ? const Color(0xFF7C3AED)
                        : const Color(0xFF4B5563),
                    letterSpacing: -0.2,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
