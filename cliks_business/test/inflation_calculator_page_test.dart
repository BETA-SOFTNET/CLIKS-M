import 'dart:io';
import 'package:clicks_business_frontend/l10n/app_localizations.dart';

import 'package:clicks_business_frontend/core/navigation/navigation_provider.dart';
import 'package:clicks_business_frontend/features/navigation/widgets/sidebar.dart';
import 'package:clicks_business_frontend/features/payments/logic/inflation_impact_calculator.dart';
import 'package:clicks_business_frontend/features/payments/pages/inflation_calculator_page.dart';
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
  Finder fieldByHint(String hint) => find.byWidgetPredicate(
    (w) => w is TextField && w.decoration?.hintText == hint,
  );

  group('InflationImpactCalculator Financial Math Tests (1 - 7)', () {
    test(
      'Test 1: Standard future cost (₹1,00,000, 6%, 5 years -> ₹1,33,822.56)',
      () {
        final outcome = InflationImpactCalculator.validateRawInputs(
          mode: InflationCalculatorMode.futureCost,
          amountRaw: '1,00,000',
          inflationRateRaw: '6',
          yearsRaw: '5',
        );
        expect(outcome.isValid, isTrue);

        final result = InflationImpactCalculator.evaluate(
          outcome.validatedInput!,
        );
        expect(result.futureCost, closeTo(133822.56, 0.01));
        expect(result.additionalAmountRequired, closeTo(33822.56, 0.01));
        expect(result.cumulativeInflationPercent, closeTo(33.82256, 0.001));
        expect(
          InflationImpactCalculator.formatInr(result.futureCost),
          '₹1,33,822.56',
        );
        expect(result.yearlyProjections.length, 6); // Today + Year 1..5
        expect(result.yearlyProjections[0].projectedCost, 100000.0);
        expect(result.yearlyProjections[1].projectedCost, 106000.0);
        expect(result.yearlyProjections[2].projectedCost, 112360.0);
        expect(
          result.yearlyProjections[5].projectedCost,
          closeTo(133822.56, 0.01),
        );
      },
    );

    test(
      'Test 2: Zero inflation leaves future cost unchanged at ₹1,00,000',
      () {
        final outcome = InflationImpactCalculator.validateRawInputs(
          mode: InflationCalculatorMode.futureCost,
          amountRaw: '100000',
          inflationRateRaw: '0',
          yearsRaw: '10',
        );
        expect(outcome.isValid, isTrue);

        final result = InflationImpactCalculator.evaluate(
          outcome.validatedInput!,
        );
        expect(result.futureCost, 100000.0);
        expect(result.additionalAmountRequired, 0.0);
        expect(result.cumulativeInflationPercent, 0.0);
        expect(
          InflationImpactCalculator.formatInr(result.futureCost),
          '₹1,00,000',
        );
      },
    );

    test('Test 3: Purchasing power (₹1,00,000, 6%, 5 years -> ₹74,725.82)', () {
      final outcome = InflationImpactCalculator.validateRawInputs(
        mode: InflationCalculatorMode.purchasingPower,
        amountRaw: '100000',
        inflationRateRaw: '6',
        yearsRaw: '5',
      );
      expect(outcome.isValid, isTrue);

      final result = InflationImpactCalculator.evaluate(
        outcome.validatedInput!,
      );
      expect(result.futurePurchasingPower, closeTo(74725.82, 0.01));
      expect(result.purchasingPowerLost, closeTo(25274.18, 0.01));
      expect(result.purchasingPowerReductionPercent, closeTo(25.274, 0.01));
      expect(
        InflationImpactCalculator.formatInr(result.futurePurchasingPower),
        '₹74,725.82',
      );
      expect(result.futureCost, closeTo(133822.56, 0.01));
    });

    test(
      'Test 4: High inflation (₹1,00,000, 10%, 10 years -> ₹2,59,374.25)',
      () {
        final outcome = InflationImpactCalculator.validateRawInputs(
          mode: InflationCalculatorMode.futureCost,
          amountRaw: '100000',
          inflationRateRaw: '10',
          yearsRaw: '10',
        );
        expect(outcome.isValid, isTrue);

        final result = InflationImpactCalculator.evaluate(
          outcome.validatedInput!,
        );
        expect(result.futureCost, closeTo(259374.25, 0.01));
        expect(
          InflationImpactCalculator.formatInr(result.futureCost),
          '₹2,59,374.25',
        );
      },
    );

    test('Test 5: Required future savings target & surplus/annuity math', () {
      final outcome = InflationImpactCalculator.validateRawInputs(
        mode: InflationCalculatorMode.requiredSavings,
        amountRaw: '100000',
        inflationRateRaw: '6',
        yearsRaw: '5',
        currentSavingsRaw: '50000',
        expectedReturnRateRaw: '8',
      );
      expect(outcome.isValid, isTrue);

      final result = InflationImpactCalculator.evaluate(
        outcome.validatedInput!,
      );
      expect(result.futureCost, closeTo(133822.56, 0.01));
      expect(result.remainingSavingsRequirement, closeTo(83822.56, 0.01));
      expect(result.existingSavingsSurplus, 0.0);
      // 50,000 * 1.08^5 = 73,466.40
      expect(result.projectedSavingsAtHorizon, closeTo(73466.40, 0.05));
      expect(result.estimatedMonthlyContribution, greaterThan(0.0));

      // Verify existing savings surplus case is preserved (not hidden)
      final surplusOutcome = InflationImpactCalculator.validateRawInputs(
        mode: InflationCalculatorMode.requiredSavings,
        amountRaw: '100000',
        inflationRateRaw: '6',
        yearsRaw: '5',
        currentSavingsRaw: '150000',
      );
      final surplusResult = InflationImpactCalculator.evaluate(
        surplusOutcome.validatedInput!,
      );
      expect(surplusResult.remainingSavingsRequirement, 0.0);
      expect(surplusResult.existingSavingsSurplus, closeTo(16177.44, 0.02));
    });

    test(
      'Test 6: Scenario comparison compares 3%, 6% and 9% strictly ordered',
      () {
        final outcome = InflationImpactCalculator.validateAndCompareScenarios(
          mode: InflationCalculatorMode.futureCost,
          currentAmount: 100000,
          years: 5,
          rawRates: const ['3', '6', '9'],
        );
        expect(outcome.isValid, isTrue);
        expect(outcome.scenarios.length, 3);

        final s3 = outcome.scenarios[0];
        final s6 = outcome.scenarios[1];
        final s9 = outcome.scenarios[2];

        expect(s3.projectedFutureCost, closeTo(115927.41, 0.05));
        expect(s6.projectedFutureCost, closeTo(133822.56, 0.05));
        expect(s9.projectedFutureCost, closeTo(153862.40, 0.05));
        expect(s3.projectedFutureCost < s6.projectedFutureCost, isTrue);
        expect(s6.projectedFutureCost < s9.projectedFutureCost, isTrue);
        expect(s3.differenceFromLowest, 0.0);
        expect(s9.differenceFromLowest, greaterThan(s6.differenceFromLowest));
      },
    );

    test('Test 7: Invalid inputs are rejected cleanly at field level', () {
      final negAmount = InflationImpactCalculator.validateRawInputs(
        mode: InflationCalculatorMode.futureCost,
        amountRaw: '-10000',
        inflationRateRaw: '6',
        yearsRaw: '5',
      );
      expect(negAmount.isValid, isFalse);
      expect(negAmount.fieldErrors['amount'], isNotNull);

      final negRate = InflationImpactCalculator.validateRawInputs(
        mode: InflationCalculatorMode.futureCost,
        amountRaw: '100000',
        inflationRateRaw: '-2',
        yearsRaw: '5',
      );
      expect(negRate.isValid, isFalse);
      expect(negRate.fieldErrors['inflationRate'], isNotNull);

      final zeroAmount = InflationImpactCalculator.validateRawInputs(
        mode: InflationCalculatorMode.futureCost,
        amountRaw: '0',
        inflationRateRaw: '6',
        yearsRaw: '5',
      );
      expect(zeroAmount.isValid, isFalse);
      expect(zeroAmount.fieldErrors['amount'], isNotNull);

      final emptyYears = InflationImpactCalculator.validateRawInputs(
        mode: InflationCalculatorMode.futureCost,
        amountRaw: '100000',
        inflationRateRaw: '6',
        yearsRaw: '',
      );
      expect(emptyYears.isValid, isFalse);
      expect(emptyYears.fieldErrors['years'], isNotNull);

      final badDecimal = InflationImpactCalculator.validateRawInputs(
        mode: InflationCalculatorMode.futureCost,
        amountRaw: '12.34.56',
        inflationRateRaw: '6..0',
        yearsRaw: '5',
      );
      expect(badDecimal.isValid, isFalse);
      expect(badDecimal.fieldErrors['amount'], isNotNull);
      expect(badDecimal.fieldErrors['inflationRate'], isNotNull);

      final hugeAmount = InflationImpactCalculator.validateRawInputs(
        mode: InflationCalculatorMode.futureCost,
        amountRaw: '99999999999999',
        inflationRateRaw: '6',
        yearsRaw: '5',
      );
      expect(hugeAmount.isValid, isFalse);
      expect(hugeAmount.fieldErrors['amount'], isNotNull);

      final excessiveDuration = InflationImpactCalculator.validateRawInputs(
        mode: InflationCalculatorMode.futureCost,
        amountRaw: '100000',
        inflationRateRaw: '6',
        yearsRaw: '250',
      );
      expect(excessiveDuration.isValid, isFalse);
      expect(excessiveDuration.fieldErrors['years'], isNotNull);
    });
  });

  group('InflationCalculatorPage UI, Navigation & Isolation Tests (8 - 10)', () {
    testWidgets(
      'Starts clean with empty state and no fabricated projection numbers',
      (tester) async {
        tester.view.physicalSize = const Size(1440, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        await tester.pumpWidget(
          const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: InflationCalculatorPage())),
        );
        await tester.pumpAndSettle();

        expect(find.text('Inflation Impact Calculator'), findsOneWidget);
        expect(find.text('FINANCIAL PLANNING TOOL'), findsOneWidget);
        expect(
          find.text(
            'Enter your financial assumptions and tap Calculate Impact',
          ),
          findsOneWidget,
        );
        expect(find.text('₹1,33,822.56'), findsNothing);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'Test 8 & Test 9: Mode switching clears stale results; Reset clears all fields & outputs',
      (tester) async {
        tester.view.physicalSize = const Size(1440, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        await tester.pumpWidget(
          const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: InflationCalculatorPage())),
        );
        await tester.pumpAndSettle();

        // Calculate Mode 1 (Future Cost)
        await tester.enterText(
          fieldByHint('e.g. 100000 (Laptop or purchase cost today)'),
          '100000',
        );
        await tester.enterText(
          fieldByHint('e.g. 6.0 (user-entered assumption)'),
          '6',
        );
        await tester.enterText(fieldByHint('e.g. 5'), '5');
        await tester.pump();

        await tester.ensureVisible(find.text('Calculate Impact'));
        await tester.tap(find.text('Calculate Impact'));
        await tester.pumpAndSettle();

        expect(find.text('₹1,33,822.56'), findsWidgets);
        expect(find.text('Future Cost Growth'), findsOneWidget);
        expect(find.text('Purchasing Power Decline'), findsNothing);

        // Compare scenarios using Example: 3% / 6% / 9%
        await tester.ensureVisible(find.text('Example: 3% / 6% / 9%'));
        await tester.tap(find.text('Example: 3% / 6% / 9%'));
        await tester.pumpAndSettle();
        expect(find.text('Scenario A'), findsOneWidget);
        expect(find.text('₹1,53,862.40'), findsWidgets);

        // Test 8: Switch to Mode 2 (Purchasing Power) -> clears Mode 1 results & charts
        await tester.ensureVisible(find.text('Purchasing Power Calculator'));
        await tester.tap(find.text('Purchasing Power Calculator'));
        await tester.pumpAndSettle();

        expect(find.text('Purchasing Power Impact'), findsOneWidget);
        expect(find.text('Future Cost Growth'), findsNothing);
        expect(
          find.text(
            'Enter your financial assumptions and tap Calculate Impact',
          ),
          findsOneWidget,
        );

        await tester.ensureVisible(find.text('Calculate Impact'));
        await tester.tap(find.text('Calculate Impact'));
        await tester.pumpAndSettle();

        expect(find.text('Purchasing Power Decline'), findsOneWidget);
        expect(find.text('₹74,725.82'), findsWidgets);

        // Switch to Mode 3 (Required Savings) -> clears Mode 2 results
        await tester.ensureVisible(find.text('Required Savings Calculator'));
        await tester.tap(find.text('Required Savings Calculator'));
        await tester.pumpAndSettle();

        expect(find.text('Future Purchase Savings Target'), findsOneWidget);
        expect(find.text('Purchasing Power Decline'), findsNothing);
        expect(find.text('₹74,725.82'), findsNothing);

        // Test 9: Reset clears all inputs, scenario assumptions & outputs
        await tester.ensureVisible(find.text('Reset Calculator'));
        await tester.tap(find.text('Reset Calculator'));
        await tester.pumpAndSettle();

        expect(
          find.text(
            'Enter your financial assumptions and tap Calculate Impact',
          ),
          findsOneWidget,
        );
        expect(find.text('Scenario A'), findsNothing);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'Test 10: Zero HTTP requests made on open, input edits, calculate, scenario compare, or reset',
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
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: InflationCalculatorPage())),
        );
        await tester.pumpAndSettle();

        await tester.enterText(
          fieldByHint('e.g. 100000 (Laptop or purchase cost today)'),
          '100000',
        );
        await tester.enterText(
          fieldByHint('e.g. 6.0 (user-entered assumption)'),
          '6',
        );
        await tester.enterText(fieldByHint('e.g. 5'), '5');
        await tester.pump();

        await tester.ensureVisible(find.text('Calculate Impact'));
        await tester.tap(find.text('Calculate Impact'));
        await tester.pumpAndSettle();

        await tester.ensureVisible(find.text('Example: 3% / 6% / 9%'));
        await tester.tap(find.text('Example: 3% / 6% / 9%'));
        await tester.pumpAndSettle();

        await tester.ensureVisible(find.text('Reset Calculator'));
        await tester.tap(find.text('Reset Calculator'));
        await tester.pumpAndSettle();

        expect(spy.requestCount, 0);
      },
    );

    testWidgets(
      'Payments Sidebar (Desktop & Mobile) navigates to consolidated AppRoute.financialTools',
      (tester) async {
        tester.view.physicalSize = const Size(1280, 800);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        final desktopContainer = ProviderContainer();
        addTearDown(desktopContainer.dispose);
        desktopContainer
            .read(navigationProvider.notifier)
            .setRoute(AppRoute.transaction);

        await tester.pumpWidget(
          UncontrolledProviderScope(
            container: desktopContainer,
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

        expect(find.text('Inflation Impact Calculator'), findsNothing);
        expect(find.text('Financial Tools'), findsOneWidget);
        await tester.tap(find.text('Financial Tools'));
        await tester.pumpAndSettle();
        expect(
          desktopContainer.read(navigationProvider).currentRoute,
          AppRoute.financialTools,
        );
        expect(
          desktopContainer.read(navigationProvider).currentModule,
          AppModule.payments,
        );

        // Mobile drawer navigation
        tester.view.physicalSize = const Size(390, 844);
        final mobileContainer = ProviderContainer();
        addTearDown(mobileContainer.dispose);
        mobileContainer
            .read(navigationProvider.notifier)
            .setRoute(AppRoute.transaction);

        await tester.pumpWidget(
          UncontrolledProviderScope(
            container: mobileContainer,
            child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: ThemeData(platform: TargetPlatform.android),
              home: const Scaffold(body: Sidebar()),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Inflation Impact Calculator'), findsNothing);
        expect(find.text('Financial Tools'), findsOneWidget);
        await tester.tap(find.text('Financial Tools'));
        await tester.pumpAndSettle();
        expect(
          mobileContainer.read(navigationProvider).currentRoute,
          AppRoute.financialTools,
        );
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
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: InflationCalculatorPage())),
          );
          await tester.pumpAndSettle();

          await tester.enterText(
            fieldByHint('e.g. 100000 (Laptop or purchase cost today)'),
            '100000',
          );
          await tester.enterText(
            fieldByHint('e.g. 6.0 (user-entered assumption)'),
            '6',
          );
          await tester.enterText(fieldByHint('e.g. 5'), '5');
          await tester.pump();

          await tester.ensureVisible(find.text('Calculate Impact'));
          await tester.tap(find.text('Calculate Impact'));
          await tester.pumpAndSettle();

          expect(tester.takeException(), isNull);
        },
      );
    }
  });
}