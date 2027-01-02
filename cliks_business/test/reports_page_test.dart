import 'dart:io';

import 'package:clicks_business_frontend/core/navigation/navigation_provider.dart';
import 'package:clicks_business_frontend/data/income_provider.dart';
import 'package:clicks_business_frontend/features/billing/pages/reports_page.dart';
import 'package:clicks_business_frontend/features/billing/providers/accounting_provider.dart';
import 'package:clicks_business_frontend/features/billing/providers/books_reports_provider.dart';
import 'package:clicks_business_frontend/features/billing/repositories/books_reports_repository.dart';
import 'package:clicks_business_frontend/features/billing/reports/reports_aggregator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:clicks_business_frontend/l10n/app_localizations.dart';

class _SpyHttpOverrides extends HttpOverrides {
  int requests = 0;

  @override
  HttpClient createHttpClient(SecurityContext? context) {
    requests++;
    return super.createHttpClient(context);
  }
}

void main() {
  group('ReportsAggregator unit tests', () {
    test(
      'aggregates monthly buckets, categories, and savings growth accurately',
      () {
        final income = [
          IncomeRecord(
            id: 'inc-1',
            sourceName: 'Client Retainer',
            amount: 120000,
            category: 'Consulting',
            date: DateTime(2026, 9, 12),
            paymentMode: 'Bank Transfer',
            notes: '',
          ),
          IncomeRecord(
            id: 'inc-2',
            sourceName: 'Software License',
            amount: 80000,
            category: 'Product Sales',
            date: DateTime(2026, 11, 5),
            paymentMode: 'UPI',
            notes: '',
          ),
        ];
        final entries = [
          AccountingEntry(
            id: 'exp-1',
            title: 'Office Rent',
            category: 'Rent & Utilities',
            entryType: 'Expense',
            amount: 15000,
            paymentMode: 'Bank Transfer',
            date: '14-09-2026',
            notes: '',
          ),
          AccountingEntry(
            id: 'exp-2',
            title: 'Cloud Hosting',
            category: 'Other',
            entryType: 'Expense',
            amount: 5000,
            paymentMode: 'Card',
            date: '20-11-2026',
            notes: '',
          ),
        ];
        final budgets = [
          {
            'team': 'Ops',
            'limit': '₹50,000',
            'spent': '₹20,000',
            'status': 'Normal',
          },
        ];

        final snapshot = ReportsAggregator.aggregate(
          incomeRecords: income,
          accountingEntries: entries,
          rawBudgets: budgets,
          analyticsYear: 2026,
          analyticsFilter: FinanceAnalyticsFilter.incomeAndExpenses,
          statementType: ReportStatementType.monthly,
          statementMonth: 9,
          statementQuarter: 3,
          statementYear: 2026,
        );

        expect(snapshot.analyticsTotalIncome, 200000);
        expect(snapshot.analyticsTotalExpense, 20000);
        expect(snapshot.monthlyBuckets[8].income, 120000); // Sep
        expect(snapshot.monthlyBuckets[8].expense, 15000);
        expect(snapshot.monthlyBuckets[10].income, 80000); // Nov
        expect(snapshot.monthlyBuckets[10].expense, 5000);

        expect(snapshot.savingsGrowthMonths.length, 2);
        expect(snapshot.savingsGrowthMonths[0].label, 'Sep');
        expect(snapshot.savingsGrowthMonths[0].netSavings, 105000);
        expect(snapshot.savingsGrowthMonths[1].label, 'Nov');
        expect(snapshot.savingsGrowthMonths[1].netSavings, 75000);

        expect(snapshot.categoryBreakdown.length, 2);
        expect(snapshot.categoryBreakdown.first.category, 'Rent & Utilities');
        expect(
          snapshot.categoryBreakdown.first.percentage,
          closeTo(75.0, 0.01),
        );

        expect(snapshot.statementPeriodLabel, 'Sep 2026');
        expect(snapshot.statementIncome, 120000);
        expect(snapshot.statementExpense, 15000);
        expect(snapshot.statementSavings, 105000);
        expect(snapshot.statementBudget, 50000);
        expect(snapshot.statementTransactions.length, 2);

        final csv = snapshot.toCsvString();
        expect(csv, contains('CLIKS Books Statement,Sep 2026'));
        expect(csv, contains('Client Retainer'));
        expect(csv, contains('Office Rent'));
      },
    );

    test('supports incomeOnly filter plus quarterly and annual statements', () {
      final income = [
        IncomeRecord(
          id: 'inc-1',
          sourceName: 'Consulting Alpha',
          amount: 50000,
          category: 'Consulting',
          date: DateTime(2026, 4, 10),
          paymentMode: 'UPI',
          notes: '',
        ),
      ];
      final entries = [
        AccountingEntry(
          id: 'exp-1',
          title: 'Travel',
          category: 'Travel & Meals',
          entryType: 'Expense',
          amount: 10000,
          paymentMode: 'Card',
          date: '15-08-2026',
          notes: '',
        ),
      ];

      final q2Snapshot = ReportsAggregator.aggregate(
        incomeRecords: income,
        accountingEntries: entries,
        rawBudgets: const [],
        analyticsYear: 2026,
        analyticsFilter: FinanceAnalyticsFilter.incomeOnly,
        statementType: ReportStatementType.quarterly,
        statementMonth: 6,
        statementQuarter: 2,
        statementYear: 2026,
      );

      expect(q2Snapshot.categoryBreakdown.length, 1);
      expect(q2Snapshot.categoryBreakdown.first.category, 'Consulting');
      expect(q2Snapshot.statementPeriodLabel, 'Q2 2026');
      expect(q2Snapshot.statementIncome, 50000);
      expect(q2Snapshot.statementExpense, 0);

      final annualSnapshot = ReportsAggregator.aggregate(
        incomeRecords: income,
        accountingEntries: entries,
        rawBudgets: const [],
        analyticsYear: 2026,
        analyticsFilter: FinanceAnalyticsFilter.incomeAndExpenses,
        statementType: ReportStatementType.annual,
        statementMonth: 6,
        statementQuarter: 2,
        statementYear: 2026,
      );

      expect(annualSnapshot.statementPeriodLabel, 'Year 2026');
      expect(annualSnapshot.statementIncome, 50000);
      expect(annualSnapshot.statementExpense, 10000);
      expect(annualSnapshot.statementSavings, 40000);
      expect(annualSnapshot.statementTransactions.length, 2);
    });
  });

  group('ReportsPage widget & interaction tests', () {
    Future<void> pumpReports(
      WidgetTester tester, {
      required Size size,
      ProviderContainer? container,
    }) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final app = const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: ReportsPage());
      await tester.pumpWidget(
        container == null
            ? ProviderScope(child: app)
            : UncontrolledProviderScope(container: container, child: app),
      );
      await tester.pumpAndSettle();
    }

    testWidgets(
      'renders all 4 report sections, empty state, and makes zero HTTP calls',
      (tester) async {
        final spyHttp = _SpyHttpOverrides();
        final prevHttp = HttpOverrides.current;
        HttpOverrides.global = spyHttp;
        addTearDown(() => HttpOverrides.global = prevHttp);

        await pumpReports(tester, size: const Size(1440, 900));

        expect(find.text('Finance Analytics'), findsOneWidget);
        expect(find.text('Income vs Expense comparison'), findsOneWidget);
        expect(find.text('Stock'), findsOneWidget);
        expect(find.text('People'), findsOneWidget);
        expect(find.text('Finance'), findsOneWidget);
        expect(find.text('Financial Contacts'), findsOneWidget);
        expect(find.text('Interactive Analytics'), findsOneWidget);
        expect(find.text('Category Breakdown'), findsOneWidget);
        expect(find.text('Monthly Savings Growth'), findsOneWidget);
        expect(find.text('Reports Engine'), findsOneWidget);
        expect(find.text('Monthly Statement Summary'), findsOneWidget);
        expect(
          find.text('No transaction history found for selected timeframe.'),
          findsOneWidget,
        );
        expect(find.text('Export CSV'), findsOneWidget);
        expect(find.text('Export Excel'), findsOneWidget);
        expect(find.text('Export PDF / Print'), findsOneWidget);
        expect(spyHttp.requests, 0);
      },
    );

    testWidgets(
      'overview View Details buttons route to Stock, People, and Accounting',
      (tester) async {
        final container = ProviderContainer();
        addTearDown(container.dispose);

        await pumpReports(
          tester,
          size: const Size(1440, 900),
          container: container,
        );

        final viewDetailsButtons = find.text('View Details');
        expect(viewDetailsButtons, findsNWidgets(4));

        await tester.ensureVisible(viewDetailsButtons.at(0));
        await tester.tap(viewDetailsButtons.at(0));
        await tester.pumpAndSettle();
        expect(container.read(navigationProvider).currentRoute, AppRoute.stock);

        await tester.ensureVisible(viewDetailsButtons.at(1));
        await tester.tap(viewDetailsButtons.at(1));
        await tester.pumpAndSettle();
        expect(
          container.read(navigationProvider).currentRoute,
          AppRoute.people,
        );

        await tester.ensureVisible(viewDetailsButtons.at(2));
        await tester.tap(viewDetailsButtons.at(2));
        await tester.pumpAndSettle();
        expect(
          container.read(navigationProvider).currentRoute,
          AppRoute.accounting,
        );
      },
    );

    testWidgets(
      'switches analytics filter, statement month to Aug (live ₹42,500), reacts to new Income, and opens Export dialog',
      (tester) async {
        final testIncomes = StateProvider<List<IncomeRecord>>((ref) => const []);
        final container = ProviderContainer(
          overrides: [
            booksReportsProvider.overrideWith((ref) async {
              final incomes = ref.watch(testIncomes);
              return BooksReportsData(
                expenses: [
                  AccountingEntry(
                    id: 'aug-exp-1',
                    title: 'Office Rent',
                    category: 'Rent',
                    entryType: 'Expense',
                    amount: 42500,
                    paymentMode: 'Bank Transfer',
                    date: '15-08-2026',
                    notes: '',
                  ),
                ],
                incomes: incomes,
              );
            }),
          ],
        );
        addTearDown(container.dispose);

        await pumpReports(
          tester,
          size: const Size(1440, 900),
          container: container,
        );

        // Change Finance Analytics filter to Expenses only
        await tester.tap(find.text('Income and expenses'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Expenses only').last);
        await tester.pumpAndSettle();
        expect(find.text('Expenses only'), findsOneWidget);

        // Scroll down to Reports Engine and switch month from Jun -> Aug
        final junDropdown = find.text('Jun').last;
        await tester.ensureVisible(junDropdown);
        await tester.tap(junDropdown);
        await tester.pumpAndSettle();
        await tester.tap(find.text('Aug').last);
        await tester.pumpAndSettle();

        // Accounting entries total ₹42,500 in Aug 2026
        expect(find.text('Aug 2026'), findsOneWidget);
        expect(
          find.text('No transaction history found for selected timeframe.'),
          findsNothing,
        );
        expect(find.text('₹42,500'), findsWidgets);

        // Add live Income record in Aug 2026 and verify reactive statement update
        container.read(testIncomes.notifier).state = [
          IncomeRecord(
            id: 'live-aug-1',
            sourceName: 'Festival Sales Spike',
            amount: 100000,
            category: 'Sales',
            date: DateTime(2026, 8, 18),
            paymentMode: 'UPI',
            notes: '',
          ),
        ];
        await tester.pumpAndSettle();
        expect(find.text('Festival Sales Spike'), findsOneWidget);
        expect(find.text('₹1,00,000'), findsWidgets);

        // Open Export CSV preview modal
        final exportCsv = find.text('Export CSV');
        await tester.ensureVisible(exportCsv);
        await tester.tap(exportCsv);
        await tester.pumpAndSettle();
        expect(find.textContaining('Export CSV — Aug 2026'), findsOneWidget);
        expect(find.text('Close'), findsOneWidget);
        await tester.tap(find.text('Close'));
        await tester.pumpAndSettle();

        // Switch to Annual Report
        final reportType = find.text('Monthly Report');
        await tester.ensureVisible(reportType);
        await tester.tap(reportType);
        await tester.pumpAndSettle();
        await tester.tap(find.text('Annual Report').last);
        await tester.pumpAndSettle();
        expect(find.text('Annual Statement Summary'), findsOneWidget);
        expect(find.text('Year 2026'), findsOneWidget);
      },
    );

    for (final size in const [
      Size(320, 640),
      Size(360, 780),
      Size(768, 1024),
      Size(1440, 900),
    ]) {
      testWidgets(
        'zero overflow at ${size.width.toInt()}x${size.height.toInt()}',
        (tester) async {
          await pumpReports(tester, size: size);

          // Scroll to the bottom to exercise every nested card & footer button
          await tester.ensureVisible(find.text('Export PDF / Print'));
          await tester.pumpAndSettle();

          expect(find.text('Reports Engine'), findsOneWidget);
        },
      );
    }
  });
}
