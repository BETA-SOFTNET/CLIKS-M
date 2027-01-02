import 'dart:io';
import 'package:clicks_business_frontend/l10n/app_localizations.dart';

import 'package:clicks_business_frontend/core/navigation/navigation_provider.dart';
import 'package:clicks_business_frontend/features/navigation/widgets/sidebar.dart';
import 'package:clicks_business_frontend/features/payments/logic/financial_simulator_calculator.dart';
import 'package:clicks_business_frontend/features/payments/pages/financial_simulator_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class _RecordingHttpOverrides extends HttpOverrides {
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

  Future<void> enterValidCashScenario(WidgetTester tester) async {
    await tester.enterText(
      fieldByHint('e.g. Workstation Laptop, Car, Bike'),
      'Workstation Laptop',
    );
    await tester.enterText(fieldByHint('Enter purchase amount'), '75000');
    await tester.enterText(
      fieldByHint('Spendable cash or bank amount'),
      '100000',
    );
    await tester.enterText(
      fieldByHint('Salary or confirmed income expected within 30 days'),
      '50000',
    );
    await tester.enterText(
      fieldByHint('Rent, utilities, commitments'),
      '20000',
    );
    await tester.enterText(fieldByHint('Existing repayments'), '10000');
    await tester.enterText(fieldByHint('Savings to preserve'), '15000');
    await tester.enterText(fieldByHint('Protected buffer'), '25000');
    await tester.pump();
  }

  group('FinancialSimulatorCalculator Unit Tests (A - G)', () {
    test(
      'Test A: Valid Cash simulation calculates exact INR capacities & balances',
      () {
        final validation = FinancialSimulatorCalculator.validateRawInputs(
          purchaseNameRaw: 'MacBook Pro',
          purchaseAmountRaw: '75,000',
          paymentMode: SimulatorPaymentMode.cash,
          downPaymentRaw: '',
          annualInterestRateRaw: '',
          emiTenureRaw: '',
          availableLiquidBalanceRaw: '1,00,000',
          expectedIncomeRaw: '50,000',
          upcomingBillsRaw: '20,000',
          existingEmiRaw: '10,000',
          plannedSavingsRaw: '15,000',
          emergencyReserveRaw: '25,000',
        );

        expect(validation.isValid, isTrue);
        final result = FinancialSimulatorCalculator.evaluate(
          validation.validatedInput!,
        );

        expect(result.fundsBeforePurchase, 105000.0);
        expect(result.safeSpendingCapacity, 80000.0);
        expect(result.remainingSafeSpendingCapacity, 5000.0);
        expect(result.projectedBalanceAfterUpfront, 30000.0);
        expect(result.monthlyCashFlowBeforeNewEmi, 5000.0);
        expect(result.monthlyCashFlowAfterNewEmi, 5000.0);
        expect(result.exceedsSafeSpendingCapacity, isFalse);
        expect(result.breachesEmergencyReserve, isFalse);
        expect(result.producesNegativeProjectedBalance, isFalse);
        expect(result.monthlyEmi, isNull);
        expect(result.totalPurchaseCost, 75000.0);
        expect(
          FinancialSimulatorCalculator.formatInr(result.fundsBeforePurchase),
          '₹1,05,000',
        );
        expect(
          FinancialSimulatorCalculator.formatInr(result.safeSpendingCapacity),
          '₹80,000',
        );
        expect(
          FinancialSimulatorCalculator.formatInr(
            result.remainingSafeSpendingCapacity,
          ),
          '₹5,000',
        );
        expect(
          FinancialSimulatorCalculator.formatInr(
            result.projectedBalanceAfterUpfront,
          ),
          '₹30,000',
        );
      },
    );

    test(
      'Test B: Valid EMI simulation computes exact principal, EMI, interest & total cost',
      () {
        final validation = FinancialSimulatorCalculator.validateRawInputs(
          purchaseNameRaw: 'Workstation',
          purchaseAmountRaw: '75000',
          paymentMode: SimulatorPaymentMode.emi,
          downPaymentRaw: '15000',
          annualInterestRateRaw: '12',
          emiTenureRaw: '12',
          availableLiquidBalanceRaw: '100000',
          expectedIncomeRaw: '50000',
          upcomingBillsRaw: '20000',
          existingEmiRaw: '10000',
          plannedSavingsRaw: '15000',
          emergencyReserveRaw: '25000',
        );

        expect(validation.isValid, isTrue);
        final result = FinancialSimulatorCalculator.evaluate(
          validation.validatedInput!,
        );

        expect(result.financedPrincipal, 60000.0);
        expect(result.monthlyEmi, closeTo(5330.93, 0.05));
        expect(result.totalInstalments, closeTo(63971.13, 0.25));
        expect(result.estimatedInterest, closeTo(3971.13, 0.25));
        expect(result.totalPurchaseCost, closeTo(78971.13, 0.25));
        expect(result.projectedBalanceAfterUpfront, 90000.0); // 105000 - 15000
        expect(
          result.monthlyCashFlowAfterNewEmi,
          closeTo(5000.0 - 5330.93, 0.05),
        );
        expect(result.producesNegativeMonthlyCashFlow, isTrue);
        expect(
          FinancialSimulatorCalculator.formatInr(result.monthlyEmi!),
          '₹5,331',
        );
      },
    );

    test(
      'Test C: Zero-interest EMI divides financed principal evenly with zero interest',
      () {
        final validation = FinancialSimulatorCalculator.validateRawInputs(
          purchaseNameRaw: 'No-Cost EMI Phone',
          purchaseAmountRaw: '24000',
          paymentMode: SimulatorPaymentMode.emi,
          downPaymentRaw: '0',
          annualInterestRateRaw: '0',
          emiTenureRaw: '12',
          availableLiquidBalanceRaw: '50000',
          expectedIncomeRaw: '40000',
          upcomingBillsRaw: '10000',
          existingEmiRaw: '0',
          plannedSavingsRaw: '5000',
          emergencyReserveRaw: '10000',
        );

        expect(validation.isValid, isTrue);
        final result = FinancialSimulatorCalculator.evaluate(
          validation.validatedInput!,
        );

        expect(result.financedPrincipal, 24000.0);
        expect(result.monthlyEmi, closeTo(2000.0, 0.001));
        expect(result.totalInstalments, closeTo(24000.0, 0.001));
        expect(result.estimatedInterest, 0.0);
        expect(result.totalPurchaseCost, closeTo(24000.0, 0.001));
      },
    );

    test(
      'Test D: Validation rejects down payment > purchase price, negative, blank, and non-numeric inputs',
      () {
        final invalidDown = FinancialSimulatorCalculator.validateRawInputs(
          purchaseNameRaw: 'Scooter',
          purchaseAmountRaw: '50000',
          paymentMode: SimulatorPaymentMode.emi,
          downPaymentRaw: '60000',
          annualInterestRateRaw: '10',
          emiTenureRaw: '12',
          availableLiquidBalanceRaw: '100000',
          expectedIncomeRaw: '0',
          upcomingBillsRaw: '0',
          existingEmiRaw: '0',
          plannedSavingsRaw: '0',
          emergencyReserveRaw: '0',
        );
        expect(invalidDown.isValid, isFalse);
        expect(
          invalidDown.fieldErrors['downPayment'],
          'Down payment cannot exceed purchase amount.',
        );

        final blankAndNegative = FinancialSimulatorCalculator.validateRawInputs(
          purchaseNameRaw: '',
          purchaseAmountRaw: '-100',
          paymentMode: SimulatorPaymentMode.emi,
          downPaymentRaw: 'abc',
          annualInterestRateRaw: '120',
          emiTenureRaw: '0',
          availableLiquidBalanceRaw: '',
          expectedIncomeRaw: 'xyz',
          upcomingBillsRaw: '0',
          existingEmiRaw: '0',
          plannedSavingsRaw: '0',
          emergencyReserveRaw: '0',
        );
        expect(blankAndNegative.isValid, isFalse);
        expect(blankAndNegative.fieldErrors['purchaseName'], isNotNull);
        expect(blankAndNegative.fieldErrors['purchaseAmount'], isNotNull);
        expect(blankAndNegative.fieldErrors['downPayment'], isNotNull);
        expect(blankAndNegative.fieldErrors['annualInterestRate'], isNotNull);
        expect(blankAndNegative.fieldErrors['emiTenure'], isNotNull);
        expect(
          blankAndNegative.fieldErrors['availableLiquidBalance'],
          isNotNull,
        );
        expect(blankAndNegative.fieldErrors['expectedIncome'], isNotNull);
      },
    );

    test(
      'Test E: Flags emergency reserve breach accurately when projected balance dips into reserve',
      () {
        final validation = FinancialSimulatorCalculator.validateRawInputs(
          purchaseNameRaw: 'Car Down Payment',
          purchaseAmountRaw: '110000',
          paymentMode: SimulatorPaymentMode.cash,
          downPaymentRaw: '',
          annualInterestRateRaw: '',
          emiTenureRaw: '',
          availableLiquidBalanceRaw: '120000',
          expectedIncomeRaw: '0',
          upcomingBillsRaw: '0',
          existingEmiRaw: '0',
          plannedSavingsRaw: '0',
          emergencyReserveRaw: '50000',
        );

        expect(validation.isValid, isTrue);
        final result = FinancialSimulatorCalculator.evaluate(
          validation.validatedInput!,
        );

        expect(result.fundsBeforePurchase, 120000.0);
        expect(result.safeSpendingCapacity, 70000.0);
        expect(result.projectedBalanceAfterUpfront, 10000.0);
        expect(result.remainingSafeSpendingCapacity, -40000.0);
        expect(result.exceedsSafeSpendingCapacity, isTrue);
        expect(result.breachesEmergencyReserve, isTrue);
        expect(result.producesNegativeProjectedBalance, isFalse);
      },
    );

    test(
      'Test F: Preserves negative monthly cash flow instead of clamping to zero',
      () {
        final validation = FinancialSimulatorCalculator.validateRawInputs(
          purchaseNameRaw: 'Bike',
          purchaseAmountRaw: '60000',
          paymentMode: SimulatorPaymentMode.emi,
          downPaymentRaw: '0',
          annualInterestRateRaw: '0',
          emiTenureRaw: '12',
          availableLiquidBalanceRaw: '80000',
          expectedIncomeRaw: '30000',
          upcomingBillsRaw: '25000',
          existingEmiRaw: '10000',
          plannedSavingsRaw: '5000',
          emergencyReserveRaw: '10000',
        );

        expect(validation.isValid, isTrue);
        final result = FinancialSimulatorCalculator.evaluate(
          validation.validatedInput!,
        );

        // Baseline flow = 30000 - 25000 - 10000 - 5000 = -10000
        expect(result.monthlyCashFlowBeforeNewEmi, -10000.0);
        // New EMI = 5000 => -15000
        expect(result.monthlyCashFlowAfterNewEmi, closeTo(-15000.0, 0.01));
        expect(result.producesNegativeMonthlyCashFlow, isTrue);
        expect(
          FinancialSimulatorCalculator.formatInr(
            result.monthlyCashFlowAfterNewEmi,
          ),
          '-₹15,000',
        );
      },
    );

    test(
      'Test G: Supports large INR values cleanly with Indian grouping formatting',
      () {
        final validation = FinancialSimulatorCalculator.validateRawInputs(
          purchaseNameRaw: 'Commercial Property',
          purchaseAmountRaw: '500000000',
          paymentMode: SimulatorPaymentMode.cash,
          downPaymentRaw: '',
          annualInterestRateRaw: '',
          emiTenureRaw: '',
          availableLiquidBalanceRaw: '600000000',
          expectedIncomeRaw: '0',
          upcomingBillsRaw: '0',
          existingEmiRaw: '0',
          plannedSavingsRaw: '0',
          emergencyReserveRaw: '50000000',
        );

        expect(validation.isValid, isTrue);
        final result = FinancialSimulatorCalculator.evaluate(
          validation.validatedInput!,
        );

        expect(result.safeSpendingCapacity, 550000000.0);
        expect(result.projectedBalanceAfterUpfront, 100000000.0);
        expect(result.remainingSafeSpendingCapacity, 50000000.0);
        expect(
          FinancialSimulatorCalculator.formatInr(result.input.purchaseAmount),
          '₹50,00,00,000',
        );
      },
    );
  });

  group('FinancialSimulatorPage Widget, Navigation & API-Isolation Tests (H - J)', () {
    testWidgets(
      'Starts empty with required prompt and hides EMI fields in Cash mode',
      (tester) async {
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
          home: Scaffold(body: FinancialSimulatorPage())),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Financial Simulator'), findsOneWidget);
        expect(
          find.text('SIMULATION ONLY – NO REAL TRANSACTIONS'),
          findsOneWidget,
        );
        expect(
          find.text(
            'Enter your financial details and purchase scenario to calculate the potential impact.',
          ),
          findsOneWidget,
        );
        expect(find.text('EMI & Financing Details'), findsNothing);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'Test H & Test I: Run Cash -> Reset clears all; Switch Cash -> EMI -> Cash clears stale EMI fields/results',
      (tester) async {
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
          home: Scaffold(body: FinancialSimulatorPage())),
          ),
        );
        await tester.pumpAndSettle();

        // Run valid Cash simulation
        await enterValidCashScenario(tester);
        await tester.ensureVisible(find.text('Run Simulation'));
        await tester.tap(find.text('Run Simulation'));
        await tester.pumpAndSettle();

        expect(find.text('Safe Spending Capacity'), findsWidgets);
        expect(find.text('₹80,000'), findsWidgets);
        expect(find.text('Projected Balance'), findsOneWidget);
        expect(find.text('₹30,000'), findsWidgets);

        // Test I: Switch to EMI mode -> previous result clears and EMI fields appear
        await tester.ensureVisible(find.text('EMI'));
        await tester.tap(find.text('EMI'));
        await tester.pumpAndSettle();

        expect(find.text('EMI & Financing Details'), findsOneWidget);
        expect(find.text('Projected Balance'), findsNothing);
        expect(
          find.text(
            'Inputs changed since your last run. Press Run Simulation to compute updated projections.',
          ),
          findsOneWidget,
        );

        // Enter EMI inputs & run simulation
        await tester.enterText(fieldByHint('0'), '15000');
        final twelveFields = fieldByHint('e.g. 12');
        await tester.enterText(twelveFields.at(0), '12');
        await tester.enterText(twelveFields.at(1), '12');
        await tester.pump();

        await tester.ensureVisible(find.text('Run Simulation'));
        await tester.tap(find.text('Run Simulation'));
        await tester.pumpAndSettle();

        expect(find.text('Monthly EMI'), findsWidgets);
        expect(find.text('₹5,331'), findsWidgets);

        // Switch back to Cash -> EMI fields hidden & stale EMI results cleared
        await tester.ensureVisible(find.text('Cash'));
        await tester.tap(find.text('Cash'));
        await tester.pumpAndSettle();

        expect(find.text('EMI & Financing Details'), findsNothing);
        expect(find.text('Monthly EMI'), findsNothing);
        expect(find.text('₹5,331'), findsNothing);

        // Test H: Reset clears all inputs & resets to initial empty state
        await tester.ensureVisible(find.text('Reset'));
        await tester.tap(find.text('Reset'));
        await tester.pumpAndSettle();

        expect(
          find.text(
            'Enter your financial details and purchase scenario to calculate the potential impact.',
          ),
          findsOneWidget,
        );
        expect(find.text('Workstation Laptop'), findsNothing);
        expect(find.text('75000'), findsNothing);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'Test J: Zero HTTP requests triggered during open, editing, mode switch, calculation & reset',
      (tester) async {
        final spy = _RecordingHttpOverrides();
        final previousOverrides = HttpOverrides.current;
        HttpOverrides.global = spy;
        addTearDown(() => HttpOverrides.global = previousOverrides);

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
          home: Scaffold(body: FinancialSimulatorPage())),
          ),
        );
        await tester.pumpAndSettle();

        await enterValidCashScenario(tester);
        await tester.ensureVisible(find.text('Run Simulation'));
        await tester.tap(find.text('Run Simulation'));
        await tester.pumpAndSettle();

        await tester.ensureVisible(find.text('EMI'));
        await tester.tap(find.text('EMI'));
        await tester.pumpAndSettle();

        await tester.ensureVisible(find.text('Reset'));
        await tester.tap(find.text('Reset'));
        await tester.pumpAndSettle();

        expect(spy.requestCount, 0);
      },
    );

    testWidgets(
      'Payments Desktop Sidebar & Mobile Drawer navigate to consolidated AppRoute.financialTools',
      (tester) async {
        // Desktop Sidebar check
        tester.view.physicalSize = const Size(1280, 800);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        final container = ProviderContainer();
        addTearDown(container.dispose);
        container
            .read(navigationProvider.notifier)
            .setRoute(AppRoute.transaction);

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

        expect(find.text('Financial Simulator'), findsNothing);
        expect(find.text('Financial Tools'), findsOneWidget);
        await tester.tap(find.text('Financial Tools'));
        await tester.pumpAndSettle();
        expect(
          container.read(navigationProvider).currentRoute,
          AppRoute.financialTools,
        );
        expect(
          container.read(navigationProvider).currentModule,
          AppModule.payments,
        );

        // Legacy route redirects into Financial Tools Hub
        container
            .read(navigationProvider.notifier)
            .setRoute(AppRoute.financialSimulator);
        expect(
          container.read(navigationProvider).currentRoute,
          AppRoute.financialTools,
        );

        // Mobile Drawer check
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

        expect(find.text('Financial Simulator'), findsNothing);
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
        'Renders cleanly without overflow at ${size.width.toInt()}x${size.height.toInt()}',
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
          home: Scaffold(body: FinancialSimulatorPage()),
              ),
            ),
          );
          await tester.pumpAndSettle();

          await enterValidCashScenario(tester);
          await tester.ensureVisible(find.text('Run Simulation'));
          await tester.tap(find.text('Run Simulation'));
          await tester.pumpAndSettle();

          expect(tester.takeException(), isNull);
        },
      );
    }
  });
}