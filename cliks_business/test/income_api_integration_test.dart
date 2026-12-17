import 'dart:async';
import 'dart:convert';

import 'package:clicks_business_frontend/core/network/api_client.dart';
import 'package:clicks_business_frontend/core/network/api_exception.dart';
import 'package:clicks_business_frontend/features/billing/models/income_models.dart';
import 'package:clicks_business_frontend/features/billing/pages/income_page.dart';
import 'package:clicks_business_frontend/features/billing/providers/income_api_provider.dart';
import 'package:clicks_business_frontend/features/billing/repositories/income_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const testBaseUrl = 'https://api.cliksbusiness.com/api/v1';

  group('IncomeRepository API Tests', () {
    test('GET /income parses entries and sends Bearer token', () async {
      late http.Request captured;
      final client = MockClient((request) async {
        captured = request;
        return http.Response(
          jsonEncode({
            'success': true,
            'data': [
              {
                'id': 1,
                'source': 'Salary',
                'amount': 85000,
                'date': '2026-12-01',
                'account_id': 1,
                'notes': 'December salary',
              },
              {
                'id': 2,
                'source': 'Freelance',
                'amount': 15000,
                'date': '2026-12-14',
                'account_id': 2,
                'notes': 'UI project',
              },
            ],
          }),
          200,
        );
      });

      final repo = IncomeRepository(
        httpClient: client,
        tokenReader: () async => 'test-jwt-token',
        baseUrlOverride: testBaseUrl,
      );

      final entries = await repo.listIncome(accountKey: 'user@bnxmail.com');
      expect(captured.method, 'GET');
      expect(captured.url.toString(), '$testBaseUrl/income');
      expect(captured.headers['Authorization'], 'Bearer test-jwt-token');
      expect(entries, hasLength(2));
      expect(entries[0].id, '1');
      expect(entries[0].source, 'Salary');
      expect(entries[0].amount, 85000);
      expect(entries[0].accountId, '1');
      expect(entries[1].id, '2');
      expect(entries[1].accountId, '2');
    });

    test('POST /income sends exact payload and handles success', () async {
      late http.Request captured;
      final client = MockClient((request) async {
        captured = request;
        return http.Response(
          jsonEncode({
            'success': true,
            'data': {'id': 2, 'amount': 15000},
          }),
          201,
        );
      });

      final repo = IncomeRepository(
        httpClient: client,
        tokenReader: () async => 'test-jwt-token',
        baseUrlOverride: testBaseUrl,
      );

      await repo.createIncome(
        accountKey: 'user@bnxmail.com',
        payload: IncomeMutationPayload(
          source: 'Freelance',
          amount: 15000,
          date: DateTime(2026, 12, 14),
          accountId: '1',
          notes: 'UI project',
        ),
      );

      expect(captured.method, 'POST');
      expect(captured.url.toString(), '$testBaseUrl/income');
      expect(captured.headers['Authorization'], 'Bearer test-jwt-token');
      expect(jsonDecode(captured.body), {
        'source': 'Freelance',
        'amount': 15000,
        'date': '2026-12-14',
        'account_id': 1,
        'notes': 'UI project',
      });
    });

    test('PUT /income/:id updates exact record ID', () async {
      late http.Request captured;
      final client = MockClient((request) async {
        captured = request;
        return http.Response(jsonEncode({'success': true, 'data': {}}), 200);
      });

      final repo = IncomeRepository(
        httpClient: client,
        tokenReader: () async => 'test-jwt-token',
        baseUrlOverride: testBaseUrl,
      );

      await repo.updateIncome(
        accountKey: 'user@bnxmail.com',
        id: '2',
        payload: IncomeMutationPayload(
          source: 'Freelance Development',
          amount: 18000,
          date: DateTime(2026, 12, 14),
          accountId: '1',
          notes: 'Updated project payment',
        ),
      );

      expect(captured.method, 'PUT');
      expect(captured.url.toString(), '$testBaseUrl/income/2');
      expect(jsonDecode(captured.body), {
        'source': 'Freelance Development',
        'amount': 18000,
        'date': '2026-12-14',
        'account_id': 1,
        'notes': 'Updated project payment',
      });
    });

    test('DELETE /income/:id deletes exact record ID', () async {
      late http.Request captured;
      final client = MockClient((request) async {
        captured = request;
        return http.Response(jsonEncode({'success': true}), 200);
      });

      final repo = IncomeRepository(
        httpClient: client,
        tokenReader: () async => 'test-jwt-token',
        baseUrlOverride: testBaseUrl,
      );

      await repo.deleteIncome(accountKey: 'user@bnxmail.com', id: '2');
      expect(captured.method, 'DELETE');
      expect(captured.url.toString(), '$testBaseUrl/income/2');
    });

    test('rejects success:false response with ApiException', () async {
      final client = MockClient((_) async {
        return http.Response(
          jsonEncode({'success': false, 'message': 'Invalid account_id'}),
          200,
        );
      });

      final repo = IncomeRepository(
        httpClient: client,
        tokenReader: () async => 'test-jwt-token',
        baseUrlOverride: testBaseUrl,
      );

      expect(
        () => repo.listIncome(accountKey: 'user@bnxmail.com'),
        throwsA(
          isA<ApiException>().having(
            (e) => e.message,
            'message',
            'Invalid account_id',
          ),
        ),
      );
    });
  });

  group('Income Account Isolation & Race Condition Tests', () {
    test(
      'switching accounts clears previous records and ignores stale response',
      () async {
        final firstCompleter = Completer<http.Response>();
        var callCount = 0;

        final client = MockClient((request) async {
          callCount++;
          if (callCount == 1) {
            return firstCompleter.future;
          }
          return http.Response(
            jsonEncode({
              'success': true,
              'data': [
                {
                  'id': 20,
                  'source': 'Account 2 Retainer',
                  'amount': 25000,
                  'date': '2026-12-10',
                  'account_id': 2,
                },
              ],
            }),
            200,
          );
        });

        final repo = IncomeRepository(
          httpClient: client,
          tokenReader: () async => 'test-jwt-token',
          baseUrlOverride: testBaseUrl,
        );

        final notifier = IncomeNotifier(
          repository: repo,
          accountKey: 'user@bnxmail.com',
          initialFinancialAccountId: '1',
        );

        // Immediately switch to Account 2 while Account 1 request is in flight.
        await notifier.setFinancialAccount('2');
        expect(notifier.state.selectedFinancialAccountId, '2');
        expect(notifier.state.scopedEntries, hasLength(1));
        expect(
          notifier.state.scopedEntries.first.source,
          'Account 2 Retainer',
        );

        // Complete the stale Account 1 response.
        firstCompleter.complete(
          http.Response(
            jsonEncode({
              'success': true,
              'data': [
                {
                  'id': 10,
                  'source': 'Account 1 Salary',
                  'amount': 85000,
                  'date': '2026-12-01',
                  'account_id': 1,
                },
              ],
            }),
            200,
          ),
        );
        await Future<void>.delayed(Duration.zero);

        // Stale Account 1 response must NOT overwrite Account 2.
        expect(notifier.state.selectedFinancialAccountId, '2');
        expect(notifier.state.scopedEntries, hasLength(1));
        expect(
          notifier.state.scopedEntries.first.source,
          'Account 2 Retainer',
        );
      },
    );
  });

  group('IncomePage Widget CRUD & State Tests', () {
    testWidgets('shows Select an account when user is not logged in', (
      tester,
    ) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [incomeAccountKeyProvider.overrideWith((ref) => null)],
          child: const MaterialApp(home: IncomePage()),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Select an account'), findsOneWidget);
    });

    testWidgets(
      'loads, creates, edits, and deletes income entries via API and updates totals',
      (tester) async {
        tester.view.physicalSize = const Size(1280, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        final serverRecords = <Map<String, dynamic>>[
          {
            'id': 1,
            'source': 'Salary',
            'amount': 85000,
            'date': '2026-12-01',
            'account_id': 1,
            'notes': 'December salary',
          },
        ];

        final client = MockClient((request) async {
          if (request.url.path.endsWith('/accounts') &&
              request.method == 'GET') {
            return http.Response(
              jsonEncode({
                'success': true,
                'data': [
                  {'id': 1, 'name': 'Main Account', 'balance': 100000},
                  {'id': 2, 'name': 'Savings Account', 'balance': 50000},
                ],
              }),
              200,
            );
          }

          if (request.url.path.endsWith('/income') && request.method == 'GET') {
            return http.Response(
              jsonEncode({'success': true, 'data': serverRecords}),
              200,
            );
          }

          if (request.url.path.endsWith('/income') &&
              request.method == 'POST') {
            final body = jsonDecode(request.body) as Map<String, dynamic>;
            serverRecords.add({
              'id': 2,
              'source': body['source'],
              'amount': body['amount'],
              'date': body['date'],
              'account_id': body['account_id'],
              'notes': body['notes'],
            });
            return http.Response(
              jsonEncode({
                'success': true,
                'data': {'id': 2, 'amount': body['amount']},
              }),
              201,
            );
          }

          if (request.url.path.endsWith('/income/2') &&
              request.method == 'PUT') {
            final body = jsonDecode(request.body) as Map<String, dynamic>;
            final idx = serverRecords.indexWhere((r) => r['id'] == 2);
            serverRecords[idx] = {
              'id': 2,
              'source': body['source'],
              'amount': body['amount'],
              'date': body['date'],
              'account_id': body['account_id'],
              'notes': body['notes'],
            };
            return http.Response(
              jsonEncode({'success': true, 'data': serverRecords[idx]}),
              200,
            );
          }

          if (request.url.path.endsWith('/income/2') &&
              request.method == 'DELETE') {
            serverRecords.removeWhere((r) => r['id'] == 2);
            return http.Response(jsonEncode({'success': true}), 200);
          }

          return http.Response('Not Found', 404);
        });

        final repo = IncomeRepository(
          httpClient: client,
          tokenReader: () async => 'test-jwt-token',
          baseUrlOverride: testBaseUrl,
        );

        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              incomeAccountKeyProvider.overrideWith(
                (ref) => 'user@bnxmail.com',
              ),
              incomeRepositoryProvider.overrideWith((ref) => repo),
            ],
            child: const MaterialApp(home: IncomePage()),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Salary'), findsOneWidget);
        expect(find.text('₹85,000'), findsWidgets);

        // Open Add Income dialog
        await tester.tap(find.text('Add Income'));
        await tester.pumpAndSettle();

        await tester.enterText(
          find.widgetWithText(TextFormField, 'Income Source *'),
          'Freelance',
        );
        await tester.enterText(
          find.widgetWithText(TextFormField, 'Amount (₹) *'),
          '15000',
        );
        await tester.enterText(
          find.widgetWithText(TextFormField, 'Notes'),
          'UI project',
        );

        // Select Account in dialog
        await tester.tap(find.text('Account *'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Main Account').last);
        await tester.pumpAndSettle();

        await tester.tap(find.text('Save Income'));
        await tester.pumpAndSettle();

        expect(find.text('Freelance'), findsOneWidget);
        expect(find.text('₹1,00,000'), findsOneWidget);

        // Edit Freelance entry
        await tester.tap(find.byTooltip('Edit').first);
        await tester.pumpAndSettle();
        await tester.enterText(
          find.widgetWithText(TextFormField, 'Amount (₹) *'),
          '18000',
        );
        await tester.tap(find.text('Save Changes'));
        await tester.pumpAndSettle();

        expect(find.text('₹1,03,000'), findsOneWidget);

        // Delete Freelance entry
        await tester.tap(find.byTooltip('Delete').first);
        await tester.pumpAndSettle();
        await tester.tap(find.widgetWithText(ElevatedButton, 'Delete'));
        await tester.pumpAndSettle();

        expect(find.text('Freelance'), findsNothing);
        expect(find.text('₹85,000'), findsWidgets);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets('shows error state and Retry button when GET /income fails', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      var shouldFail = true;
      final client = MockClient((request) async {
        if (request.url.path.endsWith('/accounts')) {
          return http.Response(jsonEncode({'success': true, 'data': []}), 200);
        }
        if (shouldFail) {
          return http.Response(
            jsonEncode({'success': false, 'message': 'Server unavailable'}),
            500,
          );
        }
        return http.Response(jsonEncode({'success': true, 'data': []}), 200);
      });

      final repo = IncomeRepository(
        httpClient: client,
        tokenReader: () async => 'test-jwt-token',
        baseUrlOverride: testBaseUrl,
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            incomeAccountKeyProvider.overrideWith((ref) => 'user@bnxmail.com'),
            incomeRepositoryProvider.overrideWith((ref) => repo),
          ],
          child: const MaterialApp(home: IncomePage()),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Server unavailable'), findsOneWidget);
      expect(find.text('Retry'), findsOneWidget);

      shouldFail = false;
      await tester.tap(find.text('Retry'));
      await tester.pumpAndSettle();

      expect(
        find.text('No income entries found for this account.'),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    });
  });

  tearDown(() {
    ApiClient.setCliksPaymentsBaseUrl(null);
  });
}
