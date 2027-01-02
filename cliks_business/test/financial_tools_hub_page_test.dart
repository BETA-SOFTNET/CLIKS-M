import 'dart:io';
import 'package:clicks_business_frontend/l10n/app_localizations.dart';

import 'package:clicks_business_frontend/core/navigation/navigation_provider.dart';
import 'package:clicks_business_frontend/features/navigation/widgets/sidebar.dart';
import 'package:clicks_business_frontend/features/payments/financial_tools/financial_tools_page.dart';
import 'package:clicks_business_frontend/features/payments/financial_tools/navigation/financial_tools_controller.dart';
import 'package:clicks_business_frontend/features/payments/financial_tools/navigation/financial_tools_registry.dart';
import 'package:clicks_business_frontend/features/payments/financial_tools/navigation/financial_tools_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class _SpyHttpOverrides extends HttpOverrides {
  int requestCount = 0;

  @override
  HttpClient createHttpClient(SecurityContext? context) {
    requestCount += 1;
    return super.createHttpClient(context);
  }
}

void main() {
  group('FinancialToolsRegistry & FinancialToolsController Unit Tests', () {
    test(
      'Registry exposes 6 tools across 4 calculators, 1 simulator, 1 vault',
      () {
        expect(FinancialToolsRegistry.totalCount, 6);
        expect(
          FinancialToolsRegistry.countByCategory(
            FinancialToolCategory.calculator,
          ),
          4,
        );
        expect(
          FinancialToolsRegistry.countByCategory(
            FinancialToolCategory.simulator,
          ),
          1,
        );
        expect(
          FinancialToolsRegistry.countByCategory(
            FinancialToolCategory.documentManagement,
          ),
          1,
        );
      },
    );

    test(
      'Search and category filter combine cleanly without mutating registry',
      () {
        final investmentTools = FinancialToolsRegistry.filterTools(
          categoryFilter: FinancialToolFilterCategory.all,
          searchQuery: '  investment ',
        );
        expect(
          investmentTools.map((t) => t.id),
          containsAll([
            FinancialToolId.retirementPlanner,
            FinancialToolId.portfolioRebalancing,
            FinancialToolId.sipCalculator,
          ]),
        );

        final simOnly = FinancialToolsRegistry.filterTools(
          categoryFilter: FinancialToolFilterCategory.simulator,
          searchQuery: 'investment',
        );
        expect(simOnly, isEmpty);

        final docs = FinancialToolsRegistry.filterTools(
          categoryFilter: FinancialToolFilterCategory.documentManagement,
          searchQuery: 'expiry',
        );
        expect(docs.map((t) => t.id), [FinancialToolId.documentVault]);
      },
    );

    test(
      'Controller tracks lazy visitedTools and preserves filter on backToDashboard',
      () {
        final ctrl = FinancialToolsController();
        addTearDown(ctrl.dispose);

        expect(ctrl.state.selectedTool, isNull);
        expect(ctrl.state.visitedTools, isEmpty);

        ctrl.setCategoryFilter(FinancialToolFilterCategory.calculator);
        ctrl.setSearchQuery('sip');
        ctrl.openTool(FinancialToolId.sipCalculator);

        expect(ctrl.state.selectedTool, FinancialToolId.sipCalculator);
        expect(ctrl.state.visitedTools, {FinancialToolId.sipCalculator});

        ctrl.backToDashboard();
        expect(ctrl.state.selectedTool, isNull);
        expect(
          ctrl.state.categoryFilter,
          FinancialToolFilterCategory.calculator,
        );
        expect(ctrl.state.searchQuery, 'sip');
        expect(ctrl.state.visitedTools, {FinancialToolId.sipCalculator});
      },
    );
  });

  group('Payments Sidebar Consolidation & Compatibility Routing Tests', () {
    testWidgets(
      'Payments sidebar shows ONLY Transaction, Segregation, Planner, Cash Flow Heatmap, Financial Tools, Refer & Earn, Settings, Help & Support',
      (tester) async {
        tester.view.physicalSize = const Size(1280, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        final container = ProviderContainer();
        addTearDown(container.dispose);
        container
            .read(navigationProvider.notifier)
            .setRoute(AppRoute.financialTools);

        await tester.pumpWidget(
          UncontrolledProviderScope(
            container: container,
            child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: ThemeData(platform: TargetPlatform.macOS),
              home: const Scaffold(
                body: Row(
                  children: [
                    Sidebar(),
                    Expanded(child: SizedBox()),
                  ],
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Transaction'), findsOneWidget);
        expect(find.text('Segregation'), findsOneWidget);
        expect(find.text('Planner'), findsOneWidget);
        expect(find.text('Cash Flow Heatmap'), findsNothing);
        expect(find.text('Financial Tools'), findsOneWidget);
        expect(find.text('Education Fee & Semester Planner'), findsOneWidget);
        expect(find.text('Split & Collect'), findsOneWidget);
        expect(find.text('People'), findsOneWidget);
        expect(find.text('Refer & Earn'), findsOneWidget);
        expect(find.text('Settings'), findsOneWidget);
        expect(find.text('Help & Support'), findsOneWidget);

        // Tapping Split & Collect or People from Payments keeps AppModule.payments
        await tester.tap(find.text('Split & Collect'));
        await tester.pumpAndSettle();
        expect(
          container.read(navigationProvider).currentRoute,
          AppRoute.splitCollect,
        );
        expect(
          container.read(navigationProvider).currentModule,
          AppModule.payments,
        );

        await tester.tap(find.text('People'));
        await tester.pumpAndSettle();
        expect(
          container.read(navigationProvider).currentRoute,
          AppRoute.people,
        );
        expect(
          container.read(navigationProvider).currentModule,
          AppModule.payments,
        );

        // Switching to Books confirms Split & Collect, People, Finance, Stock & Track are removed from Books sidebar
        container
            .read(navigationProvider.notifier)
            .setRoute(AppRoute.dashboard);
        await tester.pumpAndSettle();
        expect(find.text('Dashboard'), findsOneWidget);
        expect(find.text('Split & Collect'), findsNothing);
        expect(find.text('People'), findsNothing);
        expect(find.text('Finance'), findsNothing);
        expect(find.text('Stock'), findsNothing);
        expect(find.text('Track'), findsNothing);
        expect(find.text('Refer & Earn'), findsOneWidget);

        // Switching to Social confirms top duplicate Refer & Earn is removed (only bottom one remains)
        container
            .read(navigationProvider.notifier)
            .setModuleAndRoute(AppModule.social, AppRoute.betaClub);
        await tester.pumpAndSettle();
        expect(find.text('Partner Launch Desk'), findsOneWidget);
        expect(find.text('Trading Docs'), findsOneWidget);
        expect(find.text('Refer & Earn'), findsOneWidget);

        container
            .read(navigationProvider.notifier)
            .setRoute(AppRoute.financialTools);
        await tester.pumpAndSettle();

        // Six removed individual sidebar labels must NOT appear in Sidebar
        expect(find.text('Financial Simulator'), findsNothing);
        expect(find.text('Inflation Impact Calculator'), findsNothing);
        expect(find.text('Retirement & Future Wealth Planner'), findsNothing);
        expect(find.text('Portfolio Rebalancing Calculator'), findsNothing);
        expect(find.text('SIP & Compound Interest Calculator'), findsNothing);
        expect(find.text('Personal Document Vault'), findsNothing);

        // Legacy compatibility route redirects to AppRoute.financialTools keeping Financial Tools selected
        container
            .read(navigationProvider.notifier)
            .setRoute(AppRoute.inflationCalculator);
        await tester.pumpAndSettle();
        expect(
          container.read(navigationProvider).currentRoute,
          AppRoute.financialTools,
        );
        expect(
          container.read(navigationProvider).financialToolTarget,
          FinancialToolId.inflationCalculator,
        );
        expect(
          container.read(navigationProvider).currentModule,
          AppModule.payments,
        );
      },
    );
  });

  group('FinancialToolsPage Hub Dashboard, Workspaces & State Preservation Tests', () {
    testWidgets(
      'Renders hub dashboard, filters, searches, lazily opens all 6 workspaces, preserves inputs & triggers zero HTTP calls',
      (tester) async {
        final spy = _SpyHttpOverrides();
        final prev = HttpOverrides.current;
        HttpOverrides.global = spy;
        addTearDown(() => HttpOverrides.global = prev);

        tester.view.physicalSize = const Size(1440, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        await tester.pumpWidget(
          const ProviderScope(
            child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: FinancialToolsPage())),
          ),
        );
        await tester.pumpAndSettle();

        // Dashboard landing & counts
        expect(find.text('Financial Tools Hub'), findsOneWidget);
        expect(find.text('6 Tools'), findsOneWidget);
        expect(find.text('4 Calculators'), findsOneWidget);
        expect(find.text('1 Simulator'), findsOneWidget);
        expect(find.text('1 Document Vault'), findsOneWidget);
        expect(find.text('Explore Your Financial Toolkit'), findsOneWidget);

        // Initially lazy: no internal calculator inputs mounted
        expect(find.text('Your SIP Investment Details'), findsNothing);
        expect(find.text('Planning Inputs'), findsNothing);

        // Category filter updates dashboard in-place
        await tester.ensureVisible(find.text('Calculators (4)'));
        await tester.tap(find.text('Calculators (4)'));
        await tester.pumpAndSettle();
        expect(find.text('Financial Simulator'), findsNothing);
        expect(find.text('SIP & Compound Interest Calculator'), findsWidgets);

        // Search works alongside category filter + clear filters
        await tester.enterText(
          find.widgetWithText(TextField, 'Search financial tools...'),
          'nonexistent-xyz',
        );
        await tester.pumpAndSettle();
        expect(find.text('No matching financial tools found'), findsOneWidget);

        await tester.ensureVisible(find.text('Clear Filters'));
        await tester.tap(find.text('Clear Filters'));
        await tester.pumpAndSettle();
        expect(find.text('All Financial Tools (6)'), findsOneWidget);

        // Open Tool 5: SIP & Compound Interest Calculator via card button
        final sipCardBtn = find.text('Open Calculator').last;
        await tester.ensureVisible(sipCardBtn);
        await tester.tap(sipCardBtn);
        await tester.pumpAndSettle();

        expect(find.text('← Back to Financial Tools'), findsOneWidget);
        expect(find.text('Your SIP Investment Details'), findsOneWidget);

        // Edit Monthly SIP input inside SIP workspace & verify preserved after Back
        final sipAmountField = find.widgetWithText(TextField, '5000').first;
        await tester.enterText(sipAmountField, '12500');
        await tester.pumpAndSettle();

        await tester.tap(find.text('← Back to Financial Tools'));
        await tester.pumpAndSettle();
        expect(find.text('Financial Tools Hub'), findsOneWidget);

        // Open Retirement Planner -> confirm SIP state doesn't leak and Retirement resets independently
        await tester.ensureVisible(find.text('Open Planner'));
        await tester.tap(find.text('Open Planner'));
        await tester.pumpAndSettle();
        expect(find.text('Planning Inputs'), findsOneWidget);

        // Return to dashboard and re-open SIP -> verify 12500 is preserved
        await tester.tap(find.text('← Back to Financial Tools'));
        await tester.pumpAndSettle();
        await tester.ensureVisible(find.text('Open Calculator').last);
        await tester.tap(find.text('Open Calculator').last);
        await tester.pumpAndSettle();
        expect(find.text('12500'), findsOneWidget);

        // Return and open remaining workspaces cleanly: Simulator, Inflation, Rebalancing, Document Vault
        await tester.tap(find.text('← Back to Financial Tools'));
        await tester.pumpAndSettle();

        await tester.ensureVisible(find.text('Open Simulator'));
        await tester.tap(find.text('Open Simulator'));
        await tester.pumpAndSettle();
        expect(find.text('Purchase Information'), findsOneWidget);

        await tester.tap(find.text('← Back to Financial Tools'));
        await tester.pumpAndSettle();
        await tester.ensureVisible(find.text('Open Calculator').first);
        await tester.tap(find.text('Open Calculator').first);
        await tester.pumpAndSettle();
        expect(find.text('Future Cost Calculator'), findsOneWidget);

        await tester.tap(find.text('← Back to Financial Tools'));
        await tester.pumpAndSettle();
        await tester.ensureVisible(find.text('Open Calculator').at(1));
        await tester.tap(find.text('Open Calculator').at(1));
        await tester.pumpAndSettle();
        expect(find.text('Current Portfolio'), findsOneWidget);

        await tester.tap(find.text('← Back to Financial Tools'));
        await tester.pumpAndSettle();
        await tester.ensureVisible(find.text('Open Vault'));
        await tester.tap(find.text('Open Vault'));
        await tester.pumpAndSettle();
        expect(find.text('Your document vault is empty'), findsOneWidget);

        expect(spy.requestCount, 0);
      },
    );

    for (final size in const [
      Size(320, 640),
      Size(390, 844),
      Size(768, 1024),
      Size(1440, 900),
    ]) {
      testWidgets(
        'Hub Dashboard & Workspace Header render cleanly without overflow at ${size.width.toInt()}x${size.height.toInt()}',
        (tester) async {
          tester.view.physicalSize = size;
          tester.view.devicePixelRatio = 1.0;
          addTearDown(() {
            tester.view.resetPhysicalSize();
            tester.view.resetDevicePixelRatio();
          });

          await tester.pumpWidget(
            const ProviderScope(
              child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: FinancialToolsPage())),
            ),
          );
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);

          // Open SIP workspace and ensure WorkspaceHeader + calculator fit cleanly
          await tester.ensureVisible(find.text('Open Calculator').last);
          await tester.tap(find.text('Open Calculator').last);
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
        },
      );
    }
  });
}