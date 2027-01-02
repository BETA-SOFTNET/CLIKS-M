import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:clicks_business_frontend/core/navigation/navigation_provider.dart';
import 'package:clicks_business_frontend/data/income_provider.dart';
import 'package:clicks_business_frontend/features/billing/providers/accounting_provider.dart';
import 'package:clicks_business_frontend/features/dashboard/analytics/dashboard_analytics_aggregator.dart';
import 'package:clicks_business_frontend/features/dashboard/dashboard_page.dart';
import 'package:clicks_business_frontend/features/dashboard/widgets/configure_quick_actions_dialog.dart';
import 'package:clicks_business_frontend/widgets/modals/add_transaction_modal.dart';
import 'package:clicks_business_frontend/l10n/app_localizations.dart';

void main() {
  group('DashboardAnalyticsAggregator Pure Logic & Date Tests', () {
    test(
      'formats Indian currency, compact ticks, and negative balances accurately',
      () {
        expect(formatInrCurrency(0), '₹0');
        expect(formatInrCurrency(150000), '₹1,50,000');
        expect(formatInrCurrency(-42500), '-₹42,500');
        expect(formatInrCurrency(2500, showPositiveSign: true), '+₹2,500');
        expect(formatCompactInr(42500), '₹42.5K');
        expect(formatCompactInr(150000), '₹1.5L');
      },
    );

    test(
      'anchors 6M and 12M window to current local date (Dec 1, 2026) and reconciles categories',
      () {
        final now = DateTime(2026, 12, 1);
        final incomeRecords = [
          IncomeRecord(
            id: '1',
            sourceName: 'Retainer',
            amount: 50000,
            category: 'Client Retainer',
            date: DateTime(2026, 8, 10),
            paymentMode: 'Bank Transfer',
          ),
          IncomeRecord(
            id: '1', // duplicate id should not double-count
            sourceName: 'Retainer',
            amount: 50000,
            category: 'Client Retainer',
            date: DateTime(2026, 8, 10),
            paymentMode: 'Bank Transfer',
          ),
        ];

        final accountingEntries = [
          AccountingEntry(
            id: 'e1',
            title: 'Rent',
            category: 'Rent & Utilities',
            entryType: 'Expense',
            amount: 15000,
            paymentMode: 'Bank Transfer',
            date: '08-08-2026',
            notes: '',
          ),
          AccountingEntry(
            id: 'e2',
            title: 'Tea',
            category: 'Office Expenses',
            entryType: 'Expense',
            amount: 4500,
            paymentMode: 'UPI',
            date: '07-08-2026',
            notes: '',
          ),
          AccountingEntry(
            id: 't1',
            title: 'Self Transfer',
            category: 'Internal Transfer',
            entryType: 'Transfer',
            amount: 25000,
            paymentMode: 'Bank Transfer',
            date: '09-08-2026',
            notes: '',
          ),
          AccountingEntry(
            id: 'j1',
            title: 'Year End Adjustment',
            category: 'Adjustment',
            entryType: 'Journal Entry',
            amount: 12000,
            paymentMode: 'Journal',
            date: '09-08-2026',
            notes: '',
          ),
        ];

        final snapshot6M = DashboardAnalyticsAggregator.aggregate(
          incomeRecords: incomeRecords,
          accountingEntries: accountingEntries,
          rawBudgets: const [],
          rawSubscriptions: const [],
          monthsWindow: 6,
          now: now,
        );

        expect(snapshot6M.periodRangeLabel, "Jul '26 – Dec '26");
        expect(snapshot6M.defaultHeatmapMonth, DateTime(2026, 12, 1));
        expect(snapshot6M.monthlySeries.length, 6);
        expect(snapshot6M.monthlySeries.first.label, "Jul '26");
        expect(snapshot6M.monthlySeries.last.label, "Dec '26");
        expect(snapshot6M.totalIncome, 50000);
        expect(snapshot6M.totalExpenses, 19500);
        expect(snapshot6M.netBalance, 30500);

        // Reconciliation check: Doughnut categories sum == window expenses
        expect(snapshot6M.categoryBreakdownSum, snapshot6M.windowExpenses);
        expect(snapshot6M.expenseCategories.length, 2);

        final snapshot12M = DashboardAnalyticsAggregator.aggregate(
          incomeRecords: incomeRecords,
          accountingEntries: accountingEntries,
          rawBudgets: const [],
          rawSubscriptions: const [],
          monthsWindow: 12,
          now: now,
        );
        expect(snapshot12M.periodRangeLabel, "Jan '26 – Dec '26");
        expect(snapshot12M.monthlySeries.length, 12);
      },
    );

    test(
      'separates department team budgets from personal category budgets honestly',
      () {
        final now = DateTime(2026, 12, 1);
        final accountingEntries = [
          AccountingEntry(
            id: 'e1',
            title: 'Rent',
            category: 'Rent & Utilities',
            entryType: 'Expense',
            amount: 15000,
            paymentMode: 'Bank Transfer',
            date: '08-08-2026',
            notes: '',
          ),
        ];

        // Team-only department budgets must NOT masquerade as personal budgets
        final deptSnapshot = DashboardAnalyticsAggregator.aggregate(
          incomeRecords: const [],
          accountingEntries: accountingEntries,
          rawBudgets: [
            {
              'team': 'Engineering & IT',
              'limit': '₹1,50,000',
              'spent': '₹45,000',
            },
          ],
          rawSubscriptions: const [],
          now: now,
        );
        expect(deptSnapshot.reconciledBudgets, isEmpty);
        expect(deptSnapshot.hasDepartmentOnlyBudgets, isTrue);
        expect(
          deptSnapshot.budgetUnavailableReason,
          contains('department allocations'),
        );

        // Genuine matching category budgets DO reconcile directly against ledger spend
        final personalSnapshot = DashboardAnalyticsAggregator.aggregate(
          incomeRecords: const [],
          accountingEntries: accountingEntries,
          rawBudgets: [
            {'category': 'Rent & Utilities', 'limit': '₹12,000'},
          ],
          rawSubscriptions: const [],
          now: now,
        );
        expect(personalSnapshot.reconciledBudgets.length, 1);
        expect(personalSnapshot.reconciledBudgets.first.actualSpent, 15000);
        expect(personalSnapshot.reconciledBudgets.first.remaining, -3000);
        expect(
          personalSnapshot.reconciledBudgets.first.status,
          BudgetHealthStatus.overBudget,
        );
      },
    );

    test('computes honest empty state when no records exist', () {
      final snapshot = DashboardAnalyticsAggregator.aggregate(
        incomeRecords: const [],
        accountingEntries: const [],
        rawBudgets: const [],
        rawSubscriptions: const [],
        now: DateTime(2026, 12, 1),
      );

      expect(snapshot.totalIncome, 0);
      expect(snapshot.totalExpenses, 0);
      expect(snapshot.netBalance, 0);
      expect(snapshot.monthlySeries, isEmpty);
      expect(snapshot.expenseCategories, isEmpty);
      expect(snapshot.reconciledBudgets, isEmpty);
      expect(snapshot.dailySpendingMap, isEmpty);
      expect(snapshot.recurringSummary.isEmpty, isTrue);
      expect(snapshot.hasAccountBalanceSource, isFalse);
      expect(snapshot.hasSavingsGoalSource, isFalse);
    });

    test(
      'computes date-aware recurring schedules relative to current date (Dec 1, 2026)',
      () {
        final snapshot = DashboardAnalyticsAggregator.aggregate(
          incomeRecords: const [],
          accountingEntries: const [],
          rawBudgets: const [],
          rawSubscriptions: [
            {
              'name': 'AWS Cloud',
              'vendor': 'AWS',
              'category': 'Software / SaaS',
              'freq': 'Monthly',
              'nextDue': '15-08-2026',
              'status': 'Active',
              'cost': '₹12,000',
            },
            {
              'name': 'Google Workspace',
              'vendor': 'Google',
              'category': 'Software / SaaS',
              'freq': 'Monthly',
              'nextDue': '01-09-2026',
              'status': 'Active',
              'cost': '₹4,800',
            },
            {
              'name': 'Domain',
              'vendor': 'Registrar',
              'category': 'Utilities',
              'freq': 'Annual',
              'nextDue': '01-01-2027',
              'status': 'Active',
              'cost': '₹12,000',
            },
            {
              'name': 'Legacy Tool',
              'vendor': 'Vendor',
              'category': 'Tools',
              'freq': '',
              'nextDue': '10-08-2026',
              'status': 'Active',
              'cost': '₹1,000',
            },
          ],
          now: DateTime(2026, 12, 1),
        );

        expect(snapshot.recurringSummary.items.length, 4);
        // 12000 + 4800 + (12000/12 = 1000) + 1000 = 18800
        expect(
          snapshot.recurringSummary.totalMonthlyCommitted,
          closeTo(18800.0, 0.01),
        );

        expect(
          snapshot.recurringSummary.items[0].dueState,
          RecurringDueState.upcoming,
        );
        expect(
          snapshot.recurringSummary.items[0].scheduleDisplayText,
          'Next: Dec 15, 2026',
        );

        expect(
          snapshot.recurringSummary.items[1].dueState,
          RecurringDueState.dueToday,
        );
        expect(
          snapshot.recurringSummary.items[1].scheduleDisplayText,
          'Due today · Dec 01, 2026',
        );

        expect(
          snapshot.recurringSummary.items[3].dueState,
          RecurringDueState.recordedDateOnly,
        );
        expect(
          snapshot.recurringSummary.items[3].scheduleDisplayText,
          'Recorded date: Aug 10, 2026',
        );
      },
    );
  });

  group('Dashboard UI Integration, Responsiveness & Regression Tests', () {
    testWidgets(
      'Desktop 1440x900 renders Executive Hero, Analytics Center & Panels without simulator or overflow',
      (tester) async {
        tester.view.physicalSize = const Size(1440, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        final container = ProviderContainer();
        addTearDown(container.dispose);

        await tester.pumpWidget(
          UncontrolledProviderScope(
            container: container,
            child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: ThemeData(platform: TargetPlatform.macOS),
              home: const Scaffold(body: DashboardPage()),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Financial Analytics Center'), findsOneWidget);
        expect(find.text('Monthly Inflow vs Outflow'), findsOneWidget);
        expect(find.text('Category Spend Breakdown'), findsOneWidget);
        expect(find.text('Monthly Cash Flow Trend'), findsOneWidget);
        expect(find.text('Budget vs Actual'), findsOneWidget);
        expect(
          find.text('No matching personal budgets available'),
          findsOneWidget,
        );
        expect(find.text('Daily Spending Heatmap'), findsOneWidget);
        expect(find.text('Savings Progress'), findsOneWidget);
        expect(
          find.text('Create a savings goal to track progress.'),
          findsOneWidget,
        );
        expect(find.text('Account Balance Distribution'), findsOneWidget);
        expect(
          find.text('Account balance data is unavailable'),
          findsOneWidget,
        );
        expect(find.text('Recurring Commitments'), findsOneWidget);
        expect(find.text('What-If Financial Simulator'), findsNothing);
        expect(find.text('Simulate Cash Purchase'), findsNothing);
        expect(tester.takeException(), isNull);

        // Add live income and ensure KPI reacts immediately
        container
            .read(incomeEntriesProvider.notifier)
            .addRecord(
              IncomeRecord(
                id: 'inc_live_1',
                sourceName: 'Enterprise Retainer',
                amount: 100000,
                category: 'Client Retainer',
                date: DateTime(2026, 12, 1),
                paymentMode: 'Bank Transfer',
                isRecurring: true,
              ),
            );
        await tester.pumpAndSettle();

        expect(find.text('₹1,00,000'), findsWidgets);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'Tablet 768x1024 renders single-column charts & balanced KPI without overflow',
      (tester) async {
        tester.view.physicalSize = const Size(768, 1024);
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
          home: Scaffold(body: DashboardPage())),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets('Mobile 320x640 renders without overflow', (tester) async {
      tester.view.physicalSize = const Size(320, 640);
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
          home: Scaffold(body: DashboardPage())),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });

    testWidgets('Quick Action buttons and Customise dialog work', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      final container = ProviderContainer();
      addTearDown(container.dispose);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: DashboardPage())),
        ),
      );
      await tester.pumpAndSettle();

      // 1. Tap Add Income in Quick Action Center -> opens AddTransactionModal
      await tester.ensureVisible(find.text('Add Income'));
      await tester.tap(find.text('Add Income'));
      await tester.pumpAndSettle();
      expect(find.byType(AddTransactionModal), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(find.byType(AddTransactionModal), findsNothing);

      // 2. Tap Customise -> opens ConfigureQuickActionsDialog
      await tester.ensureVisible(find.text('Customise'));
      await tester.tap(find.text('Customise'));
      await tester.pumpAndSettle();
      expect(find.byType(ConfigureQuickActionsDialog), findsOneWidget);
      await tester.tap(find.text('Save Configuration'));
      await tester.pumpAndSettle();
      expect(find.byType(ConfigureQuickActionsDialog), findsNothing);

      // 3. Test View Joint Expenses navigation callback
      await tester.ensureVisible(find.text('View Joint Expenses'));
      await tester.tap(find.text('View Joint Expenses'));
      await tester.pumpAndSettle();
      expect(
        container.read(navigationProvider).currentRoute,
        AppRoute.splitCollect,
      );
    });

    testWidgets('Dashboard search filters quick actions & module rows live', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(1280, 900);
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
          home: Scaffold(body: DashboardPage())),
        ),
      );
      await tester.pumpAndSettle();

      await tester.enterText(
        find.widgetWithText(TextField, 'Find modules, assets...'),
        'Inventory',
      );
      await tester.pumpAndSettle();

      expect(find.text('Inventory & Stocks'), findsOneWidget);
      expect(find.text('Finance'), findsNothing);
      expect(tester.takeException(), isNull);
    });
  });
}
