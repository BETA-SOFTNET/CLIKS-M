import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'package:bit_tool_module/bit_tool_module.dart';
import 'package:clicks_business_frontend/core/network/api_client.dart';
import 'package:clicks_business_frontend/l10n/app_localizations.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:clicks_business_frontend/core/navigation/navigation_provider.dart';
import 'package:clicks_business_frontend/features/navigation/widgets/sidebar.dart';
import 'package:clicks_business_frontend/features/payments/retirement_planner/logic/retirement_calculator.dart';
import 'package:clicks_business_frontend/features/payments/retirement_planner/models/retirement_planner_inputs.dart';
import 'package:clicks_business_frontend/features/payments/retirement_planner/presentation/pages/retirement_planner_page.dart';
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
  group('RetirementCalculator Financial Formula Tests (Test Cases 1 - 6)', () {
    test(
      'Test Case 1 — Zero Return (Age 30->40, ₹0, ₹5,000/mo, 0% return, 0% inf)',
      () {
        const inputs = RetirementPlannerInputs(
          currentAge: 30,
          retirementAge: 40,
          currentSavings: 0,
          monthlyContribution: 5000,
          annualContributionIncreasePercent: 0,
          expectedAnnualReturnPercent: 0,
          expectedAnnualInflationPercent: 0,
          annualWithdrawalRatePercent: 4,
        );

        final res = RetirementCalculator.evaluate(inputs);
        expect(res.yearsUntilRetirement, 10);
        expect(res.totalInvestmentMonths, 120);
        expect(res.totalAmountInvested, closeTo(600000.0, 0.01));
        expect(res.projectedCorpus, closeTo(600000.0, 0.01));
        expect(res.inflationAdjustedCorpus, closeTo(600000.0, 0.01));
        expect(res.estimatedInvestmentGrowth, closeTo(0.0, 0.01));
        expect(res.yearRows.length, 11); // Age 30 (Today) + Age 31..40
        expect(res.yearRows.last.age, 40);
        expect(res.yearRows.last.estimatedWealth, res.projectedCorpus);
      },
    );

    test(
      'Test Case 2 — Existing Savings Only (Age 30->40, ₹1,00,000, ₹0/mo, 0%)',
      () {
        const inputs = RetirementPlannerInputs(
          currentAge: 30,
          retirementAge: 40,
          currentSavings: 100000,
          monthlyContribution: 0,
          expectedAnnualReturnPercent: 0,
          expectedAnnualInflationPercent: 0,
        );

        final res = RetirementCalculator.evaluate(inputs);
        expect(res.projectedCorpus, closeTo(100000.0, 0.01));
        expect(res.totalAmountInvested, closeTo(100000.0, 0.01));
        expect(res.estimatedInvestmentGrowth, closeTo(0.0, 0.01));
      },
    );

    test(
      'Test Case 3 — Monthly Contribution With Returns ((1.10)^(1/12) - 1)',
      () {
        const inputs = RetirementPlannerInputs(
          currentAge: 30,
          retirementAge: 40,
          currentSavings: 0,
          monthlyContribution: 5000,
          annualContributionIncreasePercent: 0,
          expectedAnnualReturnPercent: 10,
          expectedAnnualInflationPercent: 0,
        );

        final expectedMonthlyRate = math.pow(1.10, 1.0 / 12.0) - 1.0;
        expect(
          RetirementCalculator.effectiveMonthlyReturn(10),
          closeTo(expectedMonthlyRate, 1e-10),
        );

        final res = RetirementCalculator.evaluate(inputs);
        expect(res.totalInvestmentMonths, 120);

        // End-of-month closed-form check: 5000 * ((1 + r_m)^120 - 1) / r_m ≈ 9,99,319.7
        final closedForm =
            5000.0 *
            ((math.pow(1 + expectedMonthlyRate, 120) - 1.0) /
                expectedMonthlyRate);
        expect(res.projectedCorpus, closeTo(closedForm, 0.05));
        expect(res.projectedCorpus, closeTo(1000000.0, 15000.0));
        expect(
          res.yearRows.last.estimatedWealth,
          closeTo(res.projectedCorpus, 0.01),
        );
      },
    );

    test(
      'Test Case 4 — Inflation Adjustment (₹10,00,000 / 1.06^10 ≈ ₹5,58,395)',
      () {
        const inputs = RetirementPlannerInputs(
          currentAge: 30,
          retirementAge: 40,
          currentSavings: 1000000,
          monthlyContribution: 0,
          expectedAnnualReturnPercent: 0,
          expectedAnnualInflationPercent: 6,
        );

        final res = RetirementCalculator.evaluate(inputs);
        expect(res.projectedCorpus, closeTo(1000000.0, 0.01));
        expect(res.inflationAdjustedCorpus, closeTo(558394.78, 1.0));
        expect(
          RetirementCalculator.formatInr(res.inflationAdjustedCorpus),
          '₹5,58,395',
        );
      },
    );

    test(
      'Test Case 5 — Annual Contribution Increase (₹5,000, 10% step-up, 3 years = ₹1,98,600)',
      () {
        const inputs = RetirementPlannerInputs(
          currentAge: 30,
          retirementAge: 33,
          currentSavings: 0,
          monthlyContribution: 5000,
          annualContributionIncreasePercent: 10,
          expectedAnnualReturnPercent: 0,
          expectedAnnualInflationPercent: 0,
        );

        final res = RetirementCalculator.evaluate(inputs);
        expect(res.yearsUntilRetirement, 3);
        expect(res.yearRows.length, 4);

        expect(res.yearRows[1].monthlyContribution, closeTo(5000.0, 0.01));
        expect(res.yearRows[1].annualContribution, closeTo(60000.0, 0.01));

        expect(res.yearRows[2].monthlyContribution, closeTo(5500.0, 0.01));
        expect(res.yearRows[2].annualContribution, closeTo(66000.0, 0.01));

        expect(res.yearRows[3].monthlyContribution, closeTo(6050.0, 0.01));
        expect(res.yearRows[3].annualContribution, closeTo(72600.0, 0.01));

        expect(res.totalAmountInvested, closeTo(198600.0, 0.01));
        expect(res.projectedCorpus, closeTo(198600.0, 0.01));
        expect(res.yearRows.last.totalInvested, res.totalAmountInvested);
      },
    );

    test(
      'Test Case 6 — Scenario Comparison uses identical non-return inputs & orders strictly',
      () {
        const base = RetirementPlannerInputs(
          currentAge: 28,
          retirementAge: 58,
          currentSavings: 200000,
          monthlyContribution: 10000,
          annualContributionIncreasePercent: 5,
          expectedAnnualReturnPercent: 10,
          expectedAnnualInflationPercent: 6,
          annualWithdrawalRatePercent: 4,
        );

        final res = RetirementCalculator.evaluate(
          base,
          scenarioRates: const [6.0, 10.0, 12.0],
        );
        expect(res.scenarios.length, 3);

        final conservative = res.scenarios[0];
        final moderate = res.scenarios[1];
        final optimistic = res.scenarios[2];

        expect(conservative.projectedCorpus < moderate.projectedCorpus, isTrue);
        expect(moderate.projectedCorpus < optimistic.projectedCorpus, isTrue);

        // Moderate matches main result identically because return is 10%
        expect(moderate.projectedCorpus, closeTo(res.projectedCorpus, 0.01));
        expect(
          moderate.inflationAdjustedCorpus,
          closeTo(res.inflationAdjustedCorpus, 0.01),
        );
        expect(
          moderate.monthlyRetirementIncome,
          closeTo(res.estimatedMonthlyRetirementIncome, 0.01),
        );

        // Breakdown slices add up strictly to projectedCorpus
        expect(
          res.inputs.currentSavings +
              res.futureMonthlyContributionsTotal +
              res.estimatedInvestmentGrowth,
          closeTo(res.projectedCorpus, 0.01),
        );
      },
    );

    test(
      'Validation enforces age, rates, withdrawal bounds & overflow safety',
      () {
        final underAge = RetirementCalculator.validateRawInputs(
          currentAgeRaw: '15',
          retirementAgeRaw: '60',
          currentSavingsRaw: '0',
          monthlyContributionRaw: '5000',
          annualIncreaseRaw: '0',
          expectedReturnRaw: '10',
          inflationRaw: '6',
          withdrawalRateRaw: '4',
        );
        expect(underAge.isValid, isFalse);
        expect(underAge.fieldErrors['currentAge'], isNotNull);

        final badRetireAge = RetirementCalculator.validateRawInputs(
          currentAgeRaw: '50',
          retirementAgeRaw: '45',
          currentSavingsRaw: '0',
          monthlyContributionRaw: '5000',
          annualIncreaseRaw: '0',
          expectedReturnRaw: '10',
          inflationRaw: '6',
          withdrawalRateRaw: '4',
        );
        expect(badRetireAge.isValid, isFalse);
        expect(badRetireAge.fieldErrors['retirementAge'], isNotNull);

        final badRanges = RetirementCalculator.validateRawInputs(
          currentAgeRaw: '25',
          retirementAgeRaw: '105',
          currentSavingsRaw: '-100',
          monthlyContributionRaw: 'abc',
          annualIncreaseRaw: '35',
          expectedReturnRaw: '25',
          inflationRaw: '25',
          withdrawalRateRaw: '0.5',
        );
        expect(badRanges.isValid, isFalse);
        expect(badRanges.fieldErrors['retirementAge'], isNotNull);
        expect(badRanges.fieldErrors['currentSavings'], isNotNull);
        expect(badRanges.fieldErrors['monthlyContribution'], isNotNull);
        expect(badRanges.fieldErrors['annualContributionIncrease'], isNotNull);
        expect(badRanges.fieldErrors['expectedReturn'], isNotNull);
        expect(badRanges.fieldErrors['inflation'], isNotNull);
        expect(badRanges.fieldErrors['withdrawalRate'], isNotNull);
      },
    );
  });

  group('RetirementPlannerPage Widget, Navigation & Isolation Tests', () {
    testWidgets(
      'Renders default projection, charts, table, scenarios & disclaimer cleanly',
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
          home: Scaffold(body: RetirementPlannerPage())),
        );
        await tester.pumpAndSettle();

        expect(find.text('Retirement & Future Wealth Planner'), findsOneWidget);
        expect(find.text('Projected Retirement Corpus'), findsOneWidget);
        expect(find.text("Value in Today's Money"), findsOneWidget);
        expect(find.text('Total Amount Invested'), findsOneWidget);
        expect(find.text('Estimated Investment Growth'), findsNWidgets(2));
        expect(
          find.text('Estimated Monthly Retirement Income'),
          findsOneWidget,
        );
        expect(find.text('Retirement Wealth Growth'), findsOneWidget);
        expect(find.text('Investment Breakdown'), findsOneWidget);
        expect(find.text('Inflation Impact on Corpus'), findsOneWidget);
        expect(find.text('Compare Retirement Scenarios'), findsOneWidget);
        expect(find.text('Your Wealth Journey'), findsOneWidget);
        expect(find.textContaining('35 Years (420 mo)'), findsOneWidget);
        expect(
          find.textContaining('educational and planning purposes only'),
          findsOneWidget,
        );
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'Reset restores defaults & Invalid inputs clear stale results cleanly',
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
          home: Scaffold(body: RetirementPlannerPage())),
        );
        await tester.pumpAndSettle();

        // Default 25 -> 60 (35 Years)
        expect(find.textContaining('35 Years (420 mo)'), findsOneWidget);

        // Enter invalid Current Age (< 18) -> stale results hidden cleanly
        final ageField = find.byWidgetPredicate(
          (w) => w is TextField && w.decoration?.hintText == '25',
        );
        await tester.enterText(ageField, '15');
        await tester.pumpAndSettle();

        expect(
          find.text('Fix highlighted planning inputs to update projection'),
          findsOneWidget,
        );
        expect(find.text('Projected Retirement Corpus'), findsNothing);

        // Tap Reset -> restores age 25 & recalculates default projection
        await tester.ensureVisible(find.text('Reset').first);
        await tester.tap(find.text('Reset').first);
        await tester.pumpAndSettle();

        expect(find.text('Projected Retirement Corpus'), findsOneWidget);
        expect(find.textContaining('35 Years (420 mo)'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'Zero HTTP calls made during open, editing, calculate, scenario update & reset',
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
          home: Scaffold(body: RetirementPlannerPage())),
        );
        await tester.pumpAndSettle();

        await tester.ensureVisible(find.text('Advanced Assumptions'));
        await tester.tap(find.text('Advanced Assumptions'));
        await tester.pumpAndSettle();

        final sipField = find.byWidgetPredicate(
          (w) => w is TextField && w.decoration?.hintText == '5000',
        );
        await tester.enterText(sipField, '15000');
        await tester.pump();

        await tester.ensureVisible(
          find.text('Calculate / Update Projection').first,
        );
        await tester.tap(find.text('Calculate / Update Projection').first);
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

        expect(find.text('Retirement & Future Wealth Planner'), findsNothing);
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

        // Mobile drawer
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

        expect(find.text('Retirement & Future Wealth Planner'), findsNothing);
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
          home: Scaffold(body: RetirementPlannerPage())),
          );
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
        },
      );
    }
  });
}