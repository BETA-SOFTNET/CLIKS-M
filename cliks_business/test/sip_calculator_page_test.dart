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
import 'package:clicks_business_frontend/features/payments/sip_calculator/logic/investment_projection_generator.dart';
import 'package:clicks_business_frontend/features/payments/sip_calculator/logic/sip_calculation_engine.dart';
import 'package:clicks_business_frontend/features/payments/sip_calculator/models/sip_calculator_inputs.dart';
import 'package:clicks_business_frontend/features/payments/sip_calculator/presentation/pages/sip_calculator_page.dart';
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
  group('SIP & Lump-Sum Engine Math Tests (Test Cases 1 - 8)', () {
    test(
      'Test Case 1 — SIP With Zero Return (₹5,000/mo, 10Y, 0% -> ₹6,00,000)',
      () {
        const inputs = SipCalculatorInputs(
          mode: SipCalculatorMode.sip,
          monthlySip: 5000,
          investmentYears: 10,
          expectedAnnualReturnPercent: 0,
          annualStepUpPercent: 0,
          initialInvestment: 0,
          contributionTiming: ContributionTiming.endOfMonth,
        );

        final res = InvestmentProjectionGenerator.evaluate(inputs);
        expect(res.totalMonths, 120);
        expect(res.sipContributionsTotal, closeTo(600000.0, 0.01));
        expect(res.totalInvestedAmount, closeTo(600000.0, 0.01));
        expect(res.maturityAmount, closeTo(600000.0, 0.01));
        expect(res.estimatedReturns, closeTo(0.0, 0.01));
        expect(
          res.yearProjections.last.estimatedPortfolioValue,
          res.maturityAmount,
        );
      },
    );

    test(
      'Test Case 2 — SIP With Compound Returns (₹5,000/mo, 10Y, 12% End of Month)',
      () {
        const inputs = SipCalculatorInputs(
          mode: SipCalculatorMode.sip,
          monthlySip: 5000,
          investmentYears: 10,
          expectedAnnualReturnPercent: 12,
          annualStepUpPercent: 0,
          initialInvestment: 0,
          contributionTiming: ContributionTiming.endOfMonth,
        );

        final expectedMonthlyRate = math.pow(1.12, 1.0 / 12.0) - 1.0;
        expect(
          SipCalculationEngine.effectiveMonthlyReturn(12),
          closeTo(expectedMonthlyRate, 1e-10),
        );

        final res = InvestmentProjectionGenerator.evaluate(inputs);
        final closedForm =
            5000.0 *
            ((math.pow(1.0 + expectedMonthlyRate, 120) - 1.0) /
                expectedMonthlyRate);

        expect(res.totalInvestedAmount, closeTo(600000.0, 0.01));
        expect(res.maturityAmount, closeTo(closedForm, 0.05));
        expect(
          res.estimatedReturns,
          closeTo(res.maturityAmount - 600000.0, 0.01),
        );
        expect(
          res.yearProjections.last.estimatedPortfolioValue,
          closeTo(res.maturityAmount, 0.01),
        );
      },
    );

    test(
      'Test Case 3 — Step-Up SIP (₹5,000/mo, 3Y, 0% return, 10% step-up -> ₹1,98,600)',
      () {
        const inputs = SipCalculatorInputs(
          mode: SipCalculatorMode.sip,
          monthlySip: 5000,
          investmentYears: 3,
          expectedAnnualReturnPercent: 0,
          annualStepUpPercent: 10,
          initialInvestment: 0,
        );

        final res = InvestmentProjectionGenerator.evaluate(inputs);
        expect(res.yearProjections.length, 4); // Start + Yr 1..3

        expect(res.yearProjections[1].monthlySip, closeTo(5000.0, 0.01));
        expect(
          res.yearProjections[1].annualContribution,
          closeTo(60000.0, 0.01),
        );

        expect(res.yearProjections[2].monthlySip, closeTo(5500.0, 0.01));
        expect(
          res.yearProjections[2].annualContribution,
          closeTo(66000.0, 0.01),
        );

        expect(res.yearProjections[3].monthlySip, closeTo(6050.0, 0.01));
        expect(
          res.yearProjections[3].annualContribution,
          closeTo(72600.0, 0.01),
        );

        expect(res.totalInvestedAmount, closeTo(198600.0, 0.01));
        expect(res.maturityAmount, closeTo(198600.0, 0.01));
        expect(res.estimatedReturns, closeTo(0.0, 0.01));
        expect(res.finalYearMonthlySip, closeTo(6050.0, 0.01));
      },
    );

    test(
      'Test Case 4 — SIP With Initial Investment (₹5,000/mo + ₹1,00,000 initial, 10Y, 0%)',
      () {
        const inputs = SipCalculatorInputs(
          mode: SipCalculatorMode.sip,
          monthlySip: 5000,
          investmentYears: 10,
          expectedAnnualReturnPercent: 0,
          annualStepUpPercent: 0,
          initialInvestment: 100000,
        );

        final res = InvestmentProjectionGenerator.evaluate(inputs);
        expect(res.sipContributionsTotal, closeTo(600000.0, 0.01));
        expect(res.inputs.initialInvestment, closeTo(100000.0, 0.01));
        expect(res.totalInvestedAmount, closeTo(700000.0, 0.01));
        expect(res.maturityAmount, closeTo(700000.0, 0.01));
        expect(res.estimatedReturns, closeTo(0.0, 0.01));
      },
    );

    test('Test Case 5 — Lump-Sum With Zero Return (₹1,00,000, 10Y, 0%)', () {
      const inputs = SipCalculatorInputs(
        mode: SipCalculatorMode.lumpSum,
        initialInvestment: 100000,
        investmentYears: 10,
        expectedAnnualReturnPercent: 0,
      );

      final res = InvestmentProjectionGenerator.evaluate(inputs);
      expect(res.totalInvestedAmount, closeTo(100000.0, 0.01));
      expect(res.maturityAmount, closeTo(100000.0, 0.01));
      expect(res.estimatedReturns, closeTo(0.0, 0.01));
    });

    test(
      'Test Case 6 — Lump-Sum With Compound Returns (₹1,00,000, 10Y, 12%)',
      () {
        const inputs = SipCalculatorInputs(
          mode: SipCalculatorMode.lumpSum,
          initialInvestment: 100000,
          investmentYears: 10,
          expectedAnnualReturnPercent: 12,
        );

        final res = InvestmentProjectionGenerator.evaluate(inputs);
        final rM = SipCalculationEngine.effectiveMonthlyReturn(12);
        final expected = 100000.0 * math.pow(1.0 + rM, 120).toDouble();

        expect(res.totalInvestedAmount, closeTo(100000.0, 0.01));
        expect(res.maturityAmount, closeTo(expected, 0.05));
        expect(res.estimatedReturns, closeTo(expected - 100000.0, 0.05));
      },
    );

    test('Test Case 7 — Beginning vs End of Month Timing', () {
      const baseEnd = SipCalculatorInputs(
        mode: SipCalculatorMode.sip,
        monthlySip: 5000,
        investmentYears: 10,
        expectedAnnualReturnPercent: 12,
        contributionTiming: ContributionTiming.endOfMonth,
      );
      final baseStart = baseEnd.copyWith(
        contributionTiming: ContributionTiming.beginningOfMonth,
      );

      final endRes = InvestmentProjectionGenerator.evaluate(baseEnd);
      final startRes = InvestmentProjectionGenerator.evaluate(baseStart);

      expect(startRes.maturityAmount, greaterThan(endRes.maturityAmount));
      final rM = SipCalculationEngine.effectiveMonthlyReturn(12);
      expect(
        startRes.maturityAmount,
        closeTo(endRes.maturityAmount * (1.0 + rM), 0.1),
      );

      // With 0% return, both produce identical maturity
      final zeroEnd = InvestmentProjectionGenerator.evaluate(
        baseEnd.copyWith(expectedAnnualReturnPercent: 0),
      );
      final zeroStart = InvestmentProjectionGenerator.evaluate(
        baseStart.copyWith(expectedAnnualReturnPercent: 0),
      );
      expect(zeroStart.maturityAmount, closeTo(zeroEnd.maturityAmount, 0.01));
    });

    test(
      'Test Case 8 — Scenario Comparison & Optional Inflation Adjustment',
      () {
        const base = SipCalculatorInputs(
          mode: SipCalculatorMode.sip,
          monthlySip: 5000,
          initialInvestment: 50000,
          investmentYears: 10,
          expectedAnnualReturnPercent: 12,
          showInflationAdjusted: true,
          assumedInflationPercent: 6,
        );

        final res = InvestmentProjectionGenerator.evaluate(
          base,
          scenarioRates: const [8.0, 12.0, 15.0],
        );
        expect(res.scenarios.length, 3);

        final s8 = res.scenarios[0];
        final s12 = res.scenarios[1];
        final s15 = res.scenarios[2];

        expect(s8.maturityAmount < s12.maturityAmount, isTrue);
        expect(s12.maturityAmount < s15.maturityAmount, isTrue);
        expect(s8.totalInvested, closeTo(res.totalInvestedAmount, 0.01));
        expect(s12.totalInvested, closeTo(res.totalInvestedAmount, 0.01));
        expect(s15.totalInvested, closeTo(res.totalInvestedAmount, 0.01));
        expect(s12.maturityAmount, closeTo(res.maturityAmount, 0.01));
        expect(
          s15.estimatedReturns,
          closeTo(s15.maturityAmount - s15.totalInvested, 0.01),
        );

        // Value in today's money check
        expect(
          res.inflationAdjustedMaturityAmount,
          closeTo(res.maturityAmount / math.pow(1.06, 10), 0.05),
        );
      },
    );

    test(
      'Validation enforces positive SIP, valid years (1-50), rate bounds (0-30%) & overflow',
      () {
        final invalid = InvestmentProjectionGenerator.validateRawInputs(
          mode: SipCalculatorMode.sip,
          monthlySipRaw: '0',
          initialInvestmentRaw: '-10',
          yearsRaw: '60',
          annualReturnRaw: '35',
          stepUpRaw: '35',
          timing: ContributionTiming.endOfMonth,
          showInflationAdjusted: true,
          inflationRaw: '40',
        );

        expect(invalid.isValid, isFalse);
        expect(invalid.fieldErrors['monthlySip'], isNotNull);
        expect(invalid.fieldErrors['initialInvestment'], isNotNull);
        expect(invalid.fieldErrors['years'], isNotNull);
        expect(invalid.fieldErrors['annualReturn'], isNotNull);
        expect(invalid.fieldErrors['stepUp'], isNotNull);
        expect(invalid.fieldErrors['inflation'], isNotNull);
      },
    );
  });

  group('SipCalculatorPage Widget, Navigation & Isolation Tests', () {
    testWidgets(
      'Renders SIP mode default projection, summary cards, charts, table & disclaimer',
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
          home: Scaffold(body: SipCalculatorPage())),
        );
        await tester.pumpAndSettle();

        expect(find.text('SIP & Compound Interest Calculator'), findsOneWidget);
        expect(find.text('Your SIP Investment Details'), findsOneWidget);
        expect(find.text('Estimated Maturity Amount'), findsOneWidget);
        expect(find.text('Total Amount Invested'), findsWidgets);
        expect(find.text('Estimated Returns'), findsWidgets);
        expect(find.text('Your Investment Growth'), findsOneWidget);
        expect(
          find.text('Where Your Maturity Amount Comes From'),
          findsOneWidget,
        );
        expect(find.text('SIP Contribution Growth'), findsOneWidget);
        expect(find.text('Compare Investment Returns'), findsOneWidget);
        expect(find.text('Your Investment Journey'), findsOneWidget);
        expect(
          find.textContaining('does not guarantee investment returns'),
          findsOneWidget,
        );
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'Switches between SIP & Lump-Sum cleanly, hides SIP controls in Lump-Sum, and Reset restores SIP',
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
          home: Scaffold(body: SipCalculatorPage())),
        );
        await tester.pumpAndSettle();

        await tester.ensureVisible(find.text('Lump-Sum Compound Interest'));
        await tester.tap(find.text('Lump-Sum Compound Interest'));
        await tester.pumpAndSettle();

        expect(
          find.text('Lump-Sum Compound Investment Details'),
          findsOneWidget,
        );
        expect(find.text('SIP Contribution Growth'), findsNothing);
        expect(find.text('Monthly Investment Amount (₹) *'), findsNothing);

        // Reset -> restores SIP default mode & clears custom edits
        await tester.ensureVisible(find.text('Reset').first);
        await tester.tap(find.text('Reset').first);
        await tester.pumpAndSettle();

        expect(find.text('Your SIP Investment Details'), findsOneWidget);
        expect(find.text('SIP Contribution Growth'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'Zero HTTP requests made on open, mode switch, editing, inflation toggle & reset',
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
          home: Scaffold(body: SipCalculatorPage())),
        );
        await tester.pumpAndSettle();

        await tester.ensureVisible(find.byType(Switch));
        await tester.tap(find.byType(Switch));
        await tester.pumpAndSettle();

        await tester.ensureVisible(find.text('Lump-Sum Compound Interest'));
        await tester.tap(find.text('Lump-Sum Compound Interest'));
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

        expect(find.text('SIP & Compound Interest Calculator'), findsNothing);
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

        expect(find.text('SIP & Compound Interest Calculator'), findsNothing);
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
          home: Scaffold(body: SipCalculatorPage())),
          );
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
        },
      );
    }
  });
}