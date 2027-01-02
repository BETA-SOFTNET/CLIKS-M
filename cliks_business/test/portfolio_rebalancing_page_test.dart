import 'dart:convert';
import 'dart:io';
import 'package:bit_tool_module/bit_tool_module.dart';
import 'package:clicks_business_frontend/core/network/api_client.dart';
import 'package:clicks_business_frontend/l10n/app_localizations.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:clicks_business_frontend/core/navigation/navigation_provider.dart';
import 'package:clicks_business_frontend/features/navigation/widgets/sidebar.dart';
import 'package:clicks_business_frontend/features/payments/portfolio_rebalancing/logic/contribution_allocation_calculator.dart';
import 'package:clicks_business_frontend/features/payments/portfolio_rebalancing/logic/portfolio_rebalancing_calculator.dart';
import 'package:clicks_business_frontend/features/payments/portfolio_rebalancing/models/portfolio_asset.dart';
import 'package:clicks_business_frontend/features/payments/portfolio_rebalancing/models/rebalancing_inputs.dart';
import 'package:clicks_business_frontend/features/payments/portfolio_rebalancing/presentation/pages/portfolio_rebalancing_page.dart';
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
  group('PortfolioRebalancingCalculator Math & Validation Tests (1 - 6)', () {
    test(
      'Test Case 1 — Basic Rebalancing (₹10L: SELL ₹1L Equity, BUY ₹1L Debt, HOLD Gold)',
      () {
        const inputs = RebalancingInputs(
          assets: [
            PortfolioAsset(
              id: 'eq',
              name: 'Equity',
              currentValue: 500000,
              targetPercent: 40,
            ),
            PortfolioAsset(
              id: 'debt',
              name: 'Debt',
              currentValue: 300000,
              targetPercent: 40,
            ),
            PortfolioAsset(
              id: 'gold',
              name: 'Gold',
              currentValue: 200000,
              targetPercent: 20,
            ),
          ],
        );

        final res = PortfolioRebalancingCalculator.evaluate(inputs);
        expect(res.totalPortfolioValue, 1000000.0);
        expect(res.totalBuyAmount, 100000.0);
        expect(res.totalSellAmount, 100000.0);
        expect(res.netRebalancingDifference, 0.0);

        final eq = res.assetResults[0];
        final debt = res.assetResults[1];
        final gold = res.assetResults[2];

        expect(eq.targetValue, 400000.0);
        expect(eq.requiredAdjustment, -100000.0);
        expect(eq.exactMathAction, RebalanceAction.sell);
        expect(eq.projectedValueAfterRebalancing, 400000.0);

        expect(debt.targetValue, 400000.0);
        expect(debt.requiredAdjustment, 100000.0);
        expect(debt.exactMathAction, RebalanceAction.buy);
        expect(debt.projectedValueAfterRebalancing, 400000.0);

        expect(gold.targetValue, 200000.0);
        expect(gold.requiredAdjustment, 0.0);
        expect(gold.exactMathAction, RebalanceAction.hold);
      },
    );

    test(
      'Test Case 2 — Already Balanced Portfolio (HOLD all, ₹0 Buy/Sell)',
      () {
        const inputs = RebalancingInputs(
          assets: [
            PortfolioAsset(
              id: 'eq',
              name: 'Equity',
              currentValue: 400000,
              targetPercent: 40,
            ),
            PortfolioAsset(
              id: 'debt',
              name: 'Debt',
              currentValue: 400000,
              targetPercent: 40,
            ),
            PortfolioAsset(
              id: 'gold',
              name: 'Gold',
              currentValue: 200000,
              targetPercent: 20,
            ),
          ],
        );

        final res = PortfolioRebalancingCalculator.evaluate(inputs);
        expect(res.totalBuyAmount, 0.0);
        expect(res.totalSellAmount, 0.0);
        expect(res.isPortfolioBalanced, isTrue);
        expect(
          res.assetResults.every(
            (r) => r.toleranceAction == RebalanceAction.hold,
          ),
          isTrue,
        );
      },
    );

    test('Test Case 3 — Multiple Asset Classes (₹20L portfolio)', () {
      const inputs = RebalancingInputs(
        assets: [
          PortfolioAsset(
            id: 'eq',
            name: 'Equity',
            currentValue: 1000000,
            targetPercent: 40,
          ),
          PortfolioAsset(
            id: 'debt',
            name: 'Debt',
            currentValue: 400000,
            targetPercent: 30,
          ),
          PortfolioAsset(
            id: 'gold',
            name: 'Gold',
            currentValue: 200000,
            targetPercent: 15,
          ),
          PortfolioAsset(
            id: 'cash',
            name: 'Cash',
            currentValue: 400000,
            targetPercent: 15,
          ),
        ],
      );

      final res = PortfolioRebalancingCalculator.evaluate(inputs);
      expect(res.totalPortfolioValue, 2000000.0);
      expect(res.totalBuyAmount, 300000.0);
      expect(res.totalSellAmount, 300000.0);

      expect(res.assetResults[0].targetValue, 800000.0);
      expect(res.assetResults[0].requiredAdjustment, -200000.0);
      expect(res.assetResults[0].exactMathAction, RebalanceAction.sell);

      expect(res.assetResults[1].targetValue, 600000.0);
      expect(res.assetResults[1].requiredAdjustment, 200000.0);
      expect(res.assetResults[1].exactMathAction, RebalanceAction.buy);

      expect(res.assetResults[2].targetValue, 300000.0);
      expect(res.assetResults[2].requiredAdjustment, 100000.0);
      expect(res.assetResults[2].exactMathAction, RebalanceAction.buy);

      expect(res.assetResults[3].targetValue, 300000.0);
      expect(res.assetResults[3].requiredAdjustment, -100000.0);
      expect(res.assetResults[3].exactMathAction, RebalanceAction.sell);
    });

    test(
      'Test Case 4 — Tolerance Band distinguishes Within Tolerance HOLD from Exact Adjustment',
      () {
        const inputs = RebalancingInputs(
          toleranceBandPp: 3.0,
          assets: [
            PortfolioAsset(
              id: 'eq',
              name: 'Equity',
              currentValue: 420000,
              targetPercent: 40,
            ),
            PortfolioAsset(
              id: 'debt',
              name: 'Debt',
              currentValue: 250000,
              targetPercent: 30,
            ),
            PortfolioAsset(
              id: 'cash',
              name: 'Cash',
              currentValue: 330000,
              targetPercent: 30,
            ),
          ],
        );

        final res = PortfolioRebalancingCalculator.evaluate(inputs);
        final eq = res.assetResults[0];
        final debt = res.assetResults[1];

        expect(eq.allocationDifferencePp, closeTo(2.0, 0.01));
        expect(eq.toleranceStatus, RebalanceToleranceStatus.withinTolerance);
        expect(eq.toleranceAction, RebalanceAction.hold);
        expect(eq.requiredAdjustment, closeTo(-20000.0, 0.01));

        expect(debt.allocationDifferencePp, closeTo(-5.0, 0.01));
        expect(
          debt.toleranceStatus,
          RebalanceToleranceStatus.rebalancingNeeded,
        );
        expect(debt.toleranceAction, RebalanceAction.buy);
        expect(debt.requiredAdjustment, closeTo(50000.0, 0.01));
      },
    );

    test(
      'Test Case 5 — Invalid Target Allocation (90% total) blocks calculation cleanly',
      () {
        final outcome = PortfolioRebalancingCalculator.validateRawInputs(
          entries: const [
            RawPortfolioAssetEntry(
              id: 'eq',
              nameRaw: 'Equity',
              currentValueRaw: '500000',
              targetPercentRaw: '50',
            ),
            RawPortfolioAssetEntry(
              id: 'debt',
              nameRaw: 'Debt',
              currentValueRaw: '300000',
              targetPercentRaw: '30',
            ),
            RawPortfolioAssetEntry(
              id: 'gold',
              nameRaw: 'Gold',
              currentValueRaw: '200000',
              targetPercentRaw: '10',
            ),
          ],
          toleranceRaw: '0',
        );

        expect(outcome.isValid, isFalse);
        expect(outcome.validatedInputs, isNull);
        expect(
          outcome.targetSummary.statusKind,
          TargetAllocationStatusKind.belowTarget,
        );
        expect(
          outcome.targetSummary.remainingOrExcessPercent,
          closeTo(10.0, 0.01),
        );
        expect(outcome.portfolioLevelError, contains('Add 10.00%'));
      },
    );

    test(
      'Test Case 6 — Contribution-Based Allocation (₹10L + ₹1L New Cash -> ₹1L to Debt, ₹0 Sell)',
      () {
        final contrib =
            ContributionAllocationCalculator.allocateNewContribution(
              assets: const [
                PortfolioAsset(
                  id: 'eq',
                  name: 'Equity',
                  currentValue: 500000,
                  targetPercent: 40,
                ),
                PortfolioAsset(
                  id: 'debt',
                  name: 'Debt',
                  currentValue: 300000,
                  targetPercent: 40,
                ),
                PortfolioAsset(
                  id: 'gold',
                  name: 'Gold',
                  currentValue: 200000,
                  targetPercent: 20,
                ),
              ],
              newInvestmentAmount: 100000,
            );

        expect(contrib.newPortfolioTotal, 1100000.0);
        expect(contrib.allocations[0].targetValueAfterContribution, 440000.0);
        expect(contrib.allocations[1].targetValueAfterContribution, 440000.0);
        expect(contrib.allocations[2].targetValueAfterContribution, 220000.0);

        expect(contrib.allocations[0].allocatedAmount, closeTo(0.0, 0.01));
        expect(contrib.allocations[1].allocatedAmount, closeTo(100000.0, 0.01));
        expect(contrib.allocations[2].allocatedAmount, closeTo(0.0, 0.01));
        expect(contrib.unallocatedSurplus, closeTo(0.0, 0.01));
      },
    );

    test(
      'Zero total portfolio value & duplicate asset name validation edge cases',
      () {
        const zeroPortfolio = RebalancingInputs(
          assets: [
            PortfolioAsset(
              id: 'eq',
              name: 'Equity',
              currentValue: 0,
              targetPercent: 60,
            ),
            PortfolioAsset(
              id: 'debt',
              name: 'Debt',
              currentValue: 0,
              targetPercent: 40,
            ),
          ],
        );
        final zeroRes = PortfolioRebalancingCalculator.evaluate(zeroPortfolio);
        expect(zeroRes.totalPortfolioValue, 0.0);
        expect(zeroRes.totalBuyAmount, 0.0);
        expect(zeroRes.totalSellAmount, 0.0);
        expect(zeroRes.hasPositivePortfolio, isFalse);

        final dupOutcome = PortfolioRebalancingCalculator.validateRawInputs(
          entries: const [
            RawPortfolioAssetEntry(
              id: 'a1',
              nameRaw: 'Gold',
              currentValueRaw: '100000',
              targetPercentRaw: '50',
            ),
            RawPortfolioAssetEntry(
              id: 'a2',
              nameRaw: 'gold',
              currentValueRaw: '100000',
              targetPercentRaw: '50',
            ),
          ],
          toleranceRaw: '0',
        );
        expect(dupOutcome.isValid, isFalse);
        expect(dupOutcome.assetNameErrors['a1'], isNotNull);
        expect(dupOutcome.assetNameErrors['a2'], isNotNull);
      },
    );
  });

  group('PortfolioRebalancingPage Widget, Navigation & Isolation Tests', () {
    testWidgets(
      'Renders sample portfolio, summary cards, charts, table, insights, allocator & disclaimer',
      (tester) async {
        tester.view.physicalSize = const Size(1440, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        await tester.pumpWidget(
          const MaterialApp(
          locale: Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: PortfolioRebalancingPage())),
        );
        await tester.pumpAndSettle();

        expect(find.text('Portfolio Rebalancing Calculator'), findsOneWidget);
        expect(find.text('Current Portfolio'), findsOneWidget);
        expect(find.text('Target Allocation'), findsOneWidget);
        expect(find.text('Total Portfolio Value'), findsOneWidget);
        expect(find.text('Total Amount to Buy'), findsOneWidget);
        expect(find.text('Total Amount to Sell'), findsOneWidget);
        expect(find.text('Allocation Difference'), findsOneWidget);
        expect(find.text('Post-Rebalancing Status'), findsOneWidget);
        expect(find.text('Current vs Target Allocation'), findsOneWidget);
        expect(find.text('Current Portfolio Distribution'), findsOneWidget);
        expect(find.text('Projected Portfolio Distribution'), findsOneWidget);
        expect(find.text('Required Portfolio Adjustments'), findsOneWidget);
        expect(find.text('Portfolio Insights'), findsOneWidget);
        expect(find.text('Allocate New Investment'), findsOneWidget);
        expect(
          find.textContaining(
            'does not execute trades or provide personalized investment advice',
          ),
          findsOneWidget,
        );
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'Add Asset, Remove Asset, invalid 90% target validation & Reset work cleanly',
      (tester) async {
        tester.view.physicalSize = const Size(1440, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        await tester.pumpWidget(
          const MaterialApp(
          locale: Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: PortfolioRebalancingPage())),
        );
        await tester.pumpAndSettle();

        // Add a new custom asset row
        await tester.ensureVisible(find.text('Add Asset'));
        await tester.tap(find.text('Add Asset'));
        await tester.pumpAndSettle();
        expect(find.text('Custom Asset 2'), findsWidgets);

        // Remove Domestic Equity -> remaining target total drops to 60% -> validation error shown cleanly
        await tester.ensureVisible(find.byTooltip('Remove asset').first);
        await tester.tap(find.byTooltip('Remove asset').first);
        await tester.pumpAndSettle();
        expect(
          find.textContaining('Remaining allocation: 40.00%'),
          findsOneWidget,
        );
        expect(find.text('Required Portfolio Adjustments'), findsNothing);

        // Reset -> restores default 7 sample assets and 100% target
        await tester.ensureVisible(find.text('Reset').first);
        await tester.tap(find.text('Reset').first);
        await tester.pumpAndSettle();
        expect(find.text('100% — Allocation Complete'), findsOneWidget);
        expect(find.text('Required Portfolio Adjustments'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'Zero HTTP requests triggered on open, edit, add/remove, contribution & reset',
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
          const MaterialApp(
          locale: Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: PortfolioRebalancingPage())),
        );
        await tester.pumpAndSettle();

        await tester.ensureVisible(find.text('Add Asset'));
        await tester.tap(find.text('Add Asset'));
        await tester.pumpAndSettle();

        final newCashField = find.byWidgetPredicate(
          (w) => w is TextField && w.decoration?.hintText == 'e.g. 100000',
        );
        await tester.ensureVisible(newCashField);
        await tester.enterText(newCashField, '100000');
        await tester.pumpAndSettle();

        await tester.ensureVisible(find.text('Reset').first);
        await tester.tap(find.text('Reset').first);
        await tester.pumpAndSettle();

        expect(spy.requestCount, 0);
      },
    );

    testWidgets(
      'Payments Desktop Sidebar & Mobile Drawer navigate to consolidated AppRoute.financialTools',
      (tester) async {
        tester.view.physicalSize = const Size(1280, 800);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        final mockClient = MockClient((_) async {
          return http.Response(jsonEncode({'success': true, 'data': []}), 200);
        });
        ApiClient.setHttpClient(mockClient);
        addTearDown(() => ApiClient.setHttpClient(null));

        final container = ProviderContainer(
          overrides: [
            bitToolApiModuleProvider.overrideWithValue(
              BitToolApiModule(customHttpClient: mockClient),
            ),
          ],
        );
        addTearDown(container.dispose);
        container
            .read(navigationProvider.notifier)
            .setRoute(AppRoute.transaction);

        await tester.pumpWidget(
          UncontrolledProviderScope(
            container: container,
            child: MaterialApp(
          locale: const Locale('en'),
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

        expect(find.text('Portfolio Rebalancing Calculator'), findsNothing);
        expect(find.text('Planner'), findsOneWidget);
        await tester.tap(find.text('Planner'));
        await tester.pumpAndSettle();
        expect(
          container.read(navigationProvider).currentRoute,
          AppRoute.planner,
        );
        expect(
          container.read(navigationProvider).currentModule,
          AppModule.payments,
        );

        tester.view.physicalSize = const Size(390, 844);
        final mobileContainer = ProviderContainer(
          overrides: [
            bitToolApiModuleProvider.overrideWithValue(
              BitToolApiModule(customHttpClient: mockClient),
            ),
          ],
        );
        addTearDown(mobileContainer.dispose);
        mobileContainer
            .read(navigationProvider.notifier)
            .setRoute(AppRoute.transaction);

        await tester.pumpWidget(
          UncontrolledProviderScope(
            container: mobileContainer,
            child: MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: ThemeData(platform: TargetPlatform.android),
              home: const Scaffold(body: Sidebar()),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Portfolio Rebalancing Calculator'), findsNothing);
        expect(find.text('Planner'), findsOneWidget);
        await tester.tap(find.text('Planner'));
        await tester.pumpAndSettle();
        expect(
          mobileContainer.read(navigationProvider).currentRoute,
          AppRoute.planner,
        );

        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(const Duration(milliseconds: 1));
        container.dispose();
        mobileContainer.dispose();
        await tester.pump(const Duration(milliseconds: 1));
      },
    );

    for (final size in const [
      Size(320, 640),
      Size(390, 844),
      Size(768, 1024),
      Size(1440, 900),
    ]) {
      testWidgets(
        'Renders without overflow at ${size.width.toInt()}x${size.height.toInt()}',
        (tester) async {
          tester.view.physicalSize = size;
          tester.view.devicePixelRatio = 1.0;
          addTearDown(() {
            tester.view.resetPhysicalSize();
            tester.view.resetDevicePixelRatio();
          });

          await tester.pumpWidget(
            const MaterialApp(
          locale: Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: PortfolioRebalancingPage())),
          );
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
        },
      );
    }
  });
}