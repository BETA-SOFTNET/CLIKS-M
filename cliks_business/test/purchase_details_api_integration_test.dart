import 'dart:async';
import 'dart:convert';
import 'package:clicks_business_frontend/l10n/app_localizations.dart';

import 'package:clicks_business_frontend/core/network/api_client.dart';
import 'package:clicks_business_frontend/core/network/api_exception.dart';
import 'package:clicks_business_frontend/features/billing/pages/purchase_details_page.dart';
import 'package:clicks_business_frontend/features/billing/providers/purchase_details_provider.dart';
import 'package:clicks_business_frontend/features/billing/repositories/purchase_details_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const testBaseUrl = 'https://api.cliksbusiness.com/api/v1';

  group('PurchaseDetailsRepository API Tests', () {
    test('fetches purchases, invoice details, wallet, stats, merchants, and integrations with Bearer auth', () async {
      final capturedRequests = <http.Request>[];
      final client = MockClient((request) async {
        capturedRequests.add(request);
        final path = request.url.path;
        if (path.endsWith('/finance-plus/purchases')) {
          return http.Response(
            jsonEncode({
              'success': true,
              'data': [
                {
                  'id': 101,
                  'merchant': 'SuperMart',
                  'amount': 1250,
                  'date': '2026-12-12',
                  'points_earned': 12,
                  'account_id': 1,
                },
              ],
            }),
            200,
          );
        }
        if (path.endsWith('/finance-plus/invoices/101')) {
          return http.Response(
            jsonEncode({
              'success': true,
              'data': {
                'id': 101,
                'items': [
                  {
                    'name': 'Product A',
                    'quantity': 2,
                    'price': 500,
                    'total': 1000,
                  },
                  {
                    'name': 'Product B',
                    'quantity': 1,
                    'price': 250,
                    'total': 250,
                  },
                ],
                'grand_total': 1250,
              },
            }),
            200,
          );
        }
        if (path.endsWith('/customer-loyalty/wallet')) {
          return http.Response(
            jsonEncode({
              'success': true,
              'data': {'total_points': 450, 'value_inr': 450},
            }),
            200,
          );
        }
        if (path.endsWith('/finance-plus/loyalty')) {
          return http.Response(
            jsonEncode({
              'success': true,
              'data': {
                'available_points': 450,
                'lifetime_earned': '1200',
                'total_redeemed': '750',
              },
            }),
            200,
          );
        }
        if (path.endsWith('/customer-loyalty/merchants')) {
          return http.Response(
            jsonEncode({
              'success': true,
              'data': [
                {'id': 1, 'name': 'SuperMart'},
                {'id': 2, 'name': 'Fresh Store'},
              ],
            }),
            200,
          );
        }
        if (path.endsWith('/finance-plus/integrations')) {
          return http.Response(
            jsonEncode({
              'success': true,
              'data': [
                {'id': 1, 'name': 'Integration Example', 'status': 'pending'},
              ],
            }),
            200,
          );
        }
        if (path.endsWith('/finance-plus/integrations/1/respond') &&
            request.method == 'POST') {
          expect(jsonDecode(request.body), {'action': 'accept'});
          return http.Response(jsonEncode({'success': true}), 200);
        }
        return http.Response('Not Found', 404);
      });

      final repo = PurchaseDetailsRepository(
        httpClient: client,
        tokenReader: () async => 'test-jwt-token',
        baseUrlOverride: testBaseUrl,
      );

      final purchases = await repo.getPurchases(accountKey: 'user@bnxmail.com');
      expect(purchases, hasLength(1));
      expect(purchases.first.id, '101');
      expect(purchases.first.merchant, 'SuperMart');
      expect(purchases.first.amount, 1250);
      expect(purchases.first.pointsEarned, 12);

      final invoice = await repo.getInvoiceDetails(
        accountKey: 'user@bnxmail.com',
        purchaseId: '101',
      );
      expect(invoice.items, hasLength(2));
      expect(invoice.grandTotal, 1250);

      final wallet = await repo.getLoyaltyWallet(accountKey: 'user@bnxmail.com');
      expect(wallet.totalPoints, 450);
      expect(wallet.valueInr, 450);

      final stats = await repo.getLoyaltyStats(accountKey: 'user@bnxmail.com');
      expect(stats.availablePoints, 450);
      expect(stats.lifetimeEarned, 1200);
      expect(stats.totalEarned, 1200);
      expect(stats.totalRedeemed, 750);

      final merchants = await repo.getMerchants(accountKey: 'user@bnxmail.com');
      expect(merchants, hasLength(2));
      expect(merchants[0].name, 'SuperMart');

      final integrations = await repo.getIntegrations(
        accountKey: 'user@bnxmail.com',
      );
      expect(integrations.single.status, 'pending');

      await repo.respondToIntegration(
        accountKey: 'user@bnxmail.com',
        id: '1',
        action: 'accept',
      );

      for (final req in capturedRequests) {
        expect(req.headers['Authorization'], 'Bearer test-jwt-token');
      }
    });

    test('throws ApiException on success:false and FormatException on malformed list', () async {
      final failClient = MockClient((_) async {
        return http.Response(
          jsonEncode({'success': false, 'message': 'Access denied'}),
          200,
        );
      });
      final failRepo = PurchaseDetailsRepository(
        httpClient: failClient,
        tokenReader: () async => 'test-jwt-token',
        baseUrlOverride: testBaseUrl,
      );

      expect(
        () => failRepo.getPurchases(accountKey: 'user@bnxmail.com'),
        throwsA(
          isA<ApiException>().having((e) => e.message, 'message', 'Access denied'),
        ),
      );

      final malformedClient = MockClient((_) async {
        return http.Response(
          jsonEncode({'success': true, 'data': 'not-a-list'}),
          200,
        );
      });
      final malformedRepo = PurchaseDetailsRepository(
        httpClient: malformedClient,
        tokenReader: () async => 'test-jwt-token',
        baseUrlOverride: testBaseUrl,
      );

      expect(
        () => malformedRepo.getPurchases(accountKey: 'user@bnxmail.com'),
        throwsA(isA<FormatException>()),
      );
    });
  });

  group('Purchase Details Account Isolation Tests', () {
    test('switching accounts clears previous purchases and ignores stale responses', () async {
      final firstPurchasesCompleter = Completer<http.Response>();
      var purchaseCalls = 0;

      final client = MockClient((request) async {
        final path = request.url.path;
        if (path.endsWith('/finance-plus/purchases')) {
          purchaseCalls++;
          if (purchaseCalls == 1) {
            return firstPurchasesCompleter.future;
          }
          return http.Response(
            jsonEncode({
              'success': true,
              'data': [
                {
                  'id': 202,
                  'merchant': 'Savings Store',
                  'amount': 500,
                  'date': '2026-12-15',
                  'points_earned': 5,
                  'account_id': 2,
                },
              ],
            }),
            200,
          );
        }
        if (path.endsWith('/customer-loyalty/wallet')) {
          return http.Response(
            jsonEncode({
              'success': true,
              'data': {'total_points': 0, 'value_inr': 0},
            }),
            200,
          );
        }
        if (path.endsWith('/finance-plus/loyalty-stats')) {
          return http.Response(
            jsonEncode({
              'success': true,
              'data': {'total_earned': 0, 'total_redeemed': 0},
            }),
            200,
          );
        }
        return http.Response(jsonEncode({'success': true, 'data': []}), 200);
      });

      final repo = PurchaseDetailsRepository(
        httpClient: client,
        tokenReader: () async => 'test-jwt-token',
        baseUrlOverride: testBaseUrl,
      );

      final notifier = PurchaseDetailsNotifier(
        repository: repo,
        accountKey: 'user@bnxmail.com',
        initialFinancialAccountId: '1',
      );

      await notifier.setFinancialAccount('2');
      expect(notifier.state.selectedFinancialAccountId, '2');
      expect(notifier.state.scopedPurchases, hasLength(1));
      expect(notifier.state.scopedPurchases.first.merchant, 'Savings Store');

      // Complete stale Account 1 response.
      firstPurchasesCompleter.complete(
        http.Response(
          jsonEncode({
            'success': true,
            'data': [
              {
                'id': 101,
                'merchant': 'Main Store',
                'amount': 1250,
                'date': '2026-12-12',
                'points_earned': 12,
                'account_id': 1,
              },
            ],
          }),
          200,
        ),
      );
      await Future<void>.delayed(Duration.zero);

      expect(notifier.state.selectedFinancialAccountId, '2');
      expect(notifier.state.scopedPurchases, hasLength(1));
      expect(notifier.state.scopedPurchases.first.merchant, 'Savings Store');
    });
  });

  group('PurchaseDetailsPage Widget Tests', () {
    testWidgets('renders real API data, opens invoice details on demand, and accepts integration', (tester) async {
      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      var integrationStatus = 'pending';
      var invoiceCalls = 0;

      final client = MockClient((request) async {
        final path = request.url.path;
        if (path.endsWith('/accounts')) {
          return http.Response(
            jsonEncode({
              'success': true,
              'data': [
                {'id': 1, 'name': 'Main Account', 'balance': 50000},
              ],
            }),
            200,
          );
        }
        if (path.endsWith('/finance-plus/purchases')) {
          return http.Response(
            jsonEncode({
              'success': true,
              'data': [
                {
                  'id': 101,
                  'merchant': 'SuperMart',
                  'amount': 1250,
                  'date': '2026-12-12',
                  'points_earned': 12,
                  'account_id': 1,
                },
              ],
            }),
            200,
          );
        }
        if (path.endsWith('/finance-plus/invoices/101')) {
          invoiceCalls++;
          return http.Response(
            jsonEncode({
              'success': true,
              'data': {
                'id': 101,
                'items': [
                  {
                    'name': 'Product A',
                    'quantity': 2,
                    'price': 500,
                    'total': 1000,
                  },
                ],
                'grand_total': 1250,
              },
            }),
            200,
          );
        }
        if (path.endsWith('/customer-loyalty/wallet')) {
          return http.Response(
            jsonEncode({
              'success': true,
              'data': {'total_points': 450, 'value_inr': 450},
            }),
            200,
          );
        }
        if (path.endsWith('/finance-plus/loyalty')) {
          return http.Response(
            jsonEncode({
              'success': true,
              'data': {
                'available_points': 450,
                'lifetime_earned': '1200',
                'total_redeemed': '750',
              },
            }),
            200,
          );
        }
        if (path.endsWith('/customer-loyalty/merchants')) {
          return http.Response(
            jsonEncode({
              'success': true,
              'data': [
                {'id': 1, 'name': 'SuperMart'},
              ],
            }),
            200,
          );
        }
        if (path.endsWith('/finance-plus/integrations')) {
          return http.Response(
            jsonEncode({
              'success': true,
              'data': [
                {
                  'id': 1,
                  'name': 'Integration Example',
                  'status': integrationStatus,
                },
              ],
            }),
            200,
          );
        }
        if (path.endsWith('/finance-plus/integrations/1/respond') &&
            request.method == 'POST') {
          integrationStatus = 'accepted';
          return http.Response(jsonEncode({'success': true}), 200);
        }
        return http.Response('Not Found', 404);
      });

      final repo = PurchaseDetailsRepository(
        httpClient: client,
        tokenReader: () async => 'test-jwt-token',
        baseUrlOverride: testBaseUrl,
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            purchaseAccountKeyProvider.overrideWith((ref) => 'user@bnxmail.com'),
            purchaseDetailsRepositoryProvider.overrideWith((ref) => repo),
          ],
          child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: PurchaseDetailsPage()),
        ),
      );
      await tester.pumpAndSettle();

      // Invoice is not pre-fetched during initial page load.
      expect(invoiceCalls, 0);

      expect(find.text('450 pts'), findsOneWidget);
      expect(find.text('Total Earned: 1,200 pts'), findsOneWidget);
      expect(find.text('Total Redeemed: 750 pts'), findsOneWidget);
      expect(find.text('Integration Example'), findsOneWidget);
      expect(find.text('Accept'), findsOneWidget);

      // Accept integration & verify refresh
      await tester.tap(find.text('Accept'));
      await tester.pumpAndSettle();
      expect(find.text('ACCEPTED'), findsOneWidget);

      // Switch to Purchase Invoices tab and open invoice details on demand
      await tester.tap(find.text('Purchase Invoices'));
      await tester.pumpAndSettle();
      expect(find.text('#101'), findsOneWidget);
      expect(find.text('₹1,250'), findsOneWidget);

      await tester.tap(find.text('View Items >'));
      await tester.pumpAndSettle();
      expect(invoiceCalls, 1);
      expect(find.text('Product A'), findsOneWidget);
      expect(find.text('Grand Total'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });

  tearDown(() {
    ApiClient.setCliksPaymentsBaseUrl(null);
  });
}