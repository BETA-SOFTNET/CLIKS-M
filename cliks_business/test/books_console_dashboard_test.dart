import 'dart:convert';
import 'package:clicks_business_frontend/l10n/app_localizations.dart';

import 'package:clicks_business_frontend/features/dashboard/dashboard_page.dart';
import 'package:clicks_business_frontend/features/dashboard/models/books_console_models.dart';
import 'package:clicks_business_frontend/features/dashboard/repositories/books_console_repository.dart';
import 'package:clicks_business_frontend/features/dashboard/viewmodels/books_console_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

class _FakeBooksConsoleRepository implements BooksConsoleRepository {
  const _FakeBooksConsoleRepository();

  @override
  BooksConsoleDashboardData getInitialData({
    required BooksConsoleTimeframe timeframe,
    required int year,
  }) {
    return BooksConsoleDashboardData(
      timeframe: timeframe,
      selectedYear: year,
      kpis: const BooksConsoleKpis(
        totalIncome: 0,
        totalExpenses: 0,
        netBalance: 0,
        activeInvestments: 0,
        activePeopleCount: 0,
        activeSegregationsCount: 0,
      ),
      monthlySeries: const [],
      hasTransactionsForYear: false,
      fundSegregation: const FundSegregationSummary(
        activeWalletsCount: 0,
        targetSavedAmount: 0,
      ),
    );
  }

  @override
  Future<BooksConsoleDashboardData> fetchDashboardData({
    required BooksConsoleTimeframe timeframe,
    required int year,
    DateTime? customFromDate,
    DateTime? customToDate,
  }) async {
    final hasTx = timeframe == BooksConsoleTimeframe.allTime;
    return BooksConsoleDashboardData(
      timeframe: timeframe,
      selectedYear: year,
      kpis: BooksConsoleKpis(
        totalIncome: hasTx ? 12500 : 0,
        totalExpenses: hasTx ? 4200 : 0,
        netBalance: hasTx ? 8300 : 0,
        activeInvestments: 0,
        activePeopleCount: 0,
        activeSegregationsCount: 0,
      ),
      monthlySeries: const [],
      hasTransactionsForYear: hasTx,
      fundSegregation: const FundSegregationSummary(
        activeWalletsCount: 0,
        targetSavedAmount: 0,
      ),
    );
  }
}

void main() {
  group('Books Console Dashboard MVVM & UI', () {
    Future<void> pumpDashboard(
      WidgetTester tester, {
      required Size size,
    }) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: DashboardPage()),
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    testWidgets('renders Books Console matching screenshots on desktop', (
      tester,
    ) async {
      await pumpDashboard(tester, size: const Size(1440, 900));

      expect(find.text('Books Console'), findsOneWidget);
      expect(
        find.text('Monitor your personal finance & operational intelligence suite.'),
        findsOneWidget,
      );
      expect(find.text('FY 2026-27'), findsOneWidget);
      expect(find.text('Customise Dashboard'), findsOneWidget);

      // 6 KPI cards
      expect(find.text('TOTAL INCOME'), findsOneWidget);
      expect(find.text('TOTAL EXPENSES'), findsOneWidget);
      expect(find.text('NET BALANCE'), findsOneWidget);
      expect(find.text('ACTIVE\nINVESTMENTS'), findsOneWidget);
      expect(find.text('ACTIVE PEOPLE'), findsOneWidget);
      expect(find.text('ACTIVE\nSEGREGATIONS'), findsOneWidget);
      expect(find.text('0 Contacts'), findsOneWidget);
      expect(find.text('0 Records'), findsOneWidget);

      // Quick Action Center
      expect(find.text('Quick Action Center'), findsOneWidget);
      expect(find.text('Accounts'), findsOneWidget);
      expect(find.text('Purchases'), findsOneWidget);
      expect(find.text('Income'), findsOneWidget);
      expect(find.text('Expense'), findsOneWidget);
      expect(find.text('People'), findsOneWidget);
      expect(find.text('Segregation'), findsOneWidget);
      expect(find.text('Manage Shortcuts'), findsOneWidget);

      // Financial Insights & Income vs Expense
      expect(find.text('Financial Insights'), findsOneWidget);
      expect(find.text('Add Cards'), findsOneWidget);
      expect(find.text('Income vs Expense'), findsOneWidget);
      expect(find.text('No matching transactions for 2026.'), findsOneWidget);
      expect(find.text('2026'), findsOneWidget);
      expect(find.text('Income and expenses'), findsOneWidget);

      // Month labels & interactive tooltip on tap
      expect(find.text('May'), findsOneWidget);
      await tester.tap(find.text('May'));
      await tester.pumpAndSettle();
      expect(find.text('Inc: ₹0'), findsOneWidget);
      expect(find.text('Exp: ₹0'), findsOneWidget);

      // Fund Segregation
      await tester.scrollUntilVisible(
        find.text('Fund Segregation'),
        150,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
      expect(find.text('Fund Segregation'), findsOneWidget);
      expect(find.text('Manage'), findsOneWidget);
      expect(find.text('ACTIVE WALLETS'), findsOneWidget);
      expect(find.text('0 Established'), findsOneWidget);
      expect(find.text('TARGET SAVED'), findsOneWidget);

      expect(tester.takeException(), isNull);
    });

    testWidgets('renders cleanly on mobile without overflow', (tester) async {
      await pumpDashboard(tester, size: const Size(390, 844));
      expect(find.text('Books Console'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    test('BooksConsoleViewModel updates timeframe and year via repository', () async {
      final container = ProviderContainer(
        overrides: [
          booksConsoleRepositoryProvider.overrideWithValue(
            const _FakeBooksConsoleRepository(),
          ),
        ],
      );
      addTearDown(container.dispose);

      final initial = container.read(booksConsoleViewModelProvider);
      expect(initial.timeframe, BooksConsoleTimeframe.fy2026_27);
      expect(initial.selectedYear, 2026);
      expect(initial.data.kpis.totalIncome, 0);

      await container
          .read(booksConsoleViewModelProvider.notifier)
          .selectTimeframe(BooksConsoleTimeframe.allTime);
      final updated = container.read(booksConsoleViewModelProvider);
      expect(updated.timeframe, BooksConsoleTimeframe.allTime);
      expect(updated.data.hasTransactionsForYear, isTrue);
      expect(updated.data.kpis.totalIncome, greaterThan(0));
    });

    test(
      'ApiBooksConsoleRepository aggregates /income, /expenses, and /transactions without dropping or double-counting',
      () async {
        final mockClient = MockClient((request) async {
          final path = request.url.path;
          final page = request.url.queryParameters['page'] ?? '1';
          if (path.endsWith('/income')) {
            return http.Response(
              jsonEncode({
                'success': true,
                'data': [
                  {
                    'id': 1,
                    'source': 'Consulting',
                    'amount': 985565,
                    'date': '2026-06-15',
                    'account_id': null,
                  },
                ],
              }),
              200,
            );
          }
          if (path.endsWith('/expenses')) {
            if (page == '1') {
              return http.Response(
                jsonEncode({
                  'success': true,
                  'pagination': {'currentPage': 1, 'totalPages': 2},
                  'data': [
                    {
                      'id': 1,
                      'payee_name': 'Office Rent',
                      'amount': 1000000,
                      'date': '15-05-2026',
                      'account_id': null,
                    },
                  ],
                }),
                200,
              );
            }
            return http.Response(
              jsonEncode({
                'success': true,
                'pagination': {'currentPage': 2, 'totalPages': 2},
                'data': [
                  {
                    'id': 2,
                    'payee_name': 'Vendor Bill',
                    'amount': 429332,
                    'date': '2027-01-10',
                    'account_id': null,
                  },
                ],
              }),
              200,
            );
          }
          if (path.endsWith('/transactions')) {
            return http.Response(
              jsonEncode({
                'success': true,
                'data': [
                  // Overlapping income (should NOT double count)
                  {
                    'id': 10,
                    'type': 'income',
                    'income_id': 1,
                    'amount': 985565,
                    'date': '2026-06-15',
                  },
                  // Unique income in /transactions (should be included)
                  {
                    'id': 11,
                    'type': 'inflow',
                    'amount': 820000,
                    'date': '2026-08-01',
                  },
                  // Unique expense in /transactions (should be included)
                  {
                    'id': 12,
                    'type': 'expense',
                    'amount': 81555,
                    'date': '2026-07-01',
                  },
                  // Transfer (should NOT count as expense)
                  {
                    'id': 13,
                    'type': 'transfer',
                    'amount': 50000,
                    'date': '2026-07-02',
                  },
                  // Outside FY 2026-27 (should be excluded)
                  {
                    'id': 14,
                    'type': 'income',
                    'amount': 99999,
                    'date': '2026-03-20',
                  },
                ],
              }),
              200,
            );
          }
          return http.Response(jsonEncode({'success': true, 'data': []}), 200);
        });

        final repo = ApiBooksConsoleRepository(
          accountKey: 'user@bnxmail.com',
          httpClient: mockClient,
          tokenReader: () async => 'test-token',
          baseUrlOverride: 'https://example.test/api/v1',
        );

        final data = await repo.fetchDashboardData(
          timeframe: BooksConsoleTimeframe.fy2026_27,
          year: 2026,
        );

        expect(data.kpis.totalIncome, 1805565);
        expect(data.kpis.totalExpenses, 1510887);
        expect(data.kpis.netBalance, 294678);
        // Jan 2027 expense (month index 0) is included in FY 2026-27 monthlySeries
        expect(data.monthlySeries[0].expense, 429332);
      },
    );
  });
}