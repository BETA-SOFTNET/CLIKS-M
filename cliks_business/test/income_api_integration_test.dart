import 'dart:async';
import 'dart:convert';
import 'package:clicks_business_frontend/l10n/app_localizations.dart';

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
      final capturedRequests = <http.Request>[];
      final client = MockClient((request) async {
        capturedRequests.add(request);
        if (request.url.path.endsWith('/transactions')) {
          return http.Response(jsonEncode({'success': true, 'data': []}), 200);
        }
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
      final captured = capturedRequests.first;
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
        'title': 'Freelance',
        'name': 'Freelance',
        'amount': 15000,
        'date': '2026-12-14',
        'account_id': 1,
        'notes': 'UI project',
        'description': 'UI project',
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
        'title': 'Freelance Development',
        'name': 'Freelance Development',
        'amount': 18000,
        'date': '2026-12-14',
        'account_id': 1,
        'notes': 'Updated project payment',
        'description': 'Updated project payment',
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

    test('Fixed Income POST /income sends live web payload structure', () async {
      late http.Request captured;
      final client = MockClient((request) async {
        captured = request;
        return http.Response(
          jsonEncode({
            'success': true,
            'data': {'id': 75, 'amount': 45000},
          }),
          201,
        );
      });

      final repo = IncomeRepository(
        httpClient: client,
        tokenReader: () async => 'test-jwt-token',
        baseUrlOverride: testBaseUrl,
      );

      final created = await repo.createIncome(
        accountKey: 'user@bnxmail.com',
        payload: IncomeMutationPayload(
          source: 'monthly',
          amount: 45000,
          date: DateTime(2026, 12, 28),
          category: 'Business',
          paymentMode: 'Bank Transfer',
          notes: 'Sample fixed income',
          incomeType: 'fixed',
          isRecurring: true,
          schedule: 'Monthly',
        ),
      );

      expect(created?.id, '75');
      expect(jsonDecode(captured.body), {
        'source': 'monthly',
        'title': 'monthly',
        'name': 'monthly',
        'description': 'Sample fixed income',
        'amount': 45000,
        'category': 'Business',
        'date': '2026-12-28',
        'frequency': 'monthly',
        'schedule': 'Monthly',
        'notes': 'Sample fixed income',
        'payment_method': 'Bank Transfer',
        'payment_mode': 'Bank Transfer',
        'recurring': true,
        'is_recurring': true,
        'income_type': 'fixed',
      });
    });

    test(
      'Additional Income POST /income sends [Add] prefix, one-time frequency/schedule, and recurring false',
      () async {
        late http.Request captured;
        final client = MockClient((request) async {
          captured = request;
          return http.Response(
            jsonEncode({
              'success': true,
              'data': {'id': 76, 'amount': 5000},
            }),
            201,
          );
        });

        final repo = IncomeRepository(
          httpClient: client,
          tokenReader: () async => 'test-jwt-token',
          baseUrlOverride: testBaseUrl,
        );

        final created = await repo.createIncome(
          accountKey: 'user@bnxmail.com',
          payload: IncomeMutationPayload(
            source: 'monthly',
            amount: 5000,
            date: DateTime(2026, 12, 28),
            category: 'Business',
            paymentMode: 'Bank Transfer',
            notes: 'Sample additional income',
            incomeType: 'additional',
            isRecurring: false,
          ),
        );

        expect(created?.id, '76');
        expect(jsonDecode(captured.body), {
          'source': '[Add] monthly',
          'title': '[Add] monthly',
          'name': '[Add] monthly',
          'description': 'Sample additional income',
          'amount': 5000,
          'category': 'Business',
          'date': '2026-12-28',
          'frequency': 'one-time',
          'schedule': 'One-time',
          'notes': 'Sample additional income',
          'payment_method': 'Bank Transfer',
          'payment_mode': 'Bank Transfer',
          'recurring': false,
          'is_recurring': false,
          'income_type': 'additional',
        });
      },
    );

    test(
      'parses live Fixed Income (id:85) and Additional Income (id:88) POST /income responses',
      () async {
        final client = MockClient((request) async {
          final body = jsonDecode(request.body) as Map<String, dynamic>;
          if (body['recurring'] == true) {
            return http.Response(
              jsonEncode({
                'success': true,
                'data': {
                  'id': 85,
                  'user_id': 61,
                  'account_id': null,
                  'source': 'monthly income',
                  'amount': '5000',
                  'frequency': 'monthly',
                  'category': 'Business',
                  'date': '2026-12-28',
                  'notes': 'fgg',
                  'created_at': '2026-12-28T08:17:34.919Z',
                  'updated_at': '2026-12-28T08:17:34.919Z',
                },
                'message': 'Income created',
              }),
              201,
            );
          }
          return http.Response(
            jsonEncode({
              'success': true,
              'data': {
                'id': 88,
                'user_id': 61,
                'account_id': null,
                'source': 'monthly daaaa',
                'amount': '7000',
                'frequency': 'one-time',
                'category': 'Business',
                'date': '2026-12-28',
                'notes': 'buhbnij',
                'created_at': '2026-12-28T08:24:07.469Z',
                'updated_at': '2026-12-28T08:24:07.469Z',
              },
              'message': 'Income created',
            }),
            201,
          );
        });

        final repo = IncomeRepository(
          httpClient: client,
          tokenReader: () async => 'test-jwt-token',
          baseUrlOverride: testBaseUrl,
        );

        final fixed = await repo.createIncome(
          accountKey: 'user@bnxmail.com',
          payload: IncomeMutationPayload(
            source: 'monthly income',
            amount: 5000,
            date: DateTime(2026, 12, 28),
            category: 'Business',
            paymentMode: 'Bank Transfer',
            notes: 'fgg',
            incomeType: 'fixed',
            isRecurring: true,
            schedule: 'Monthly',
          ),
        );

        expect(fixed, isNotNull);
        expect(fixed!.id, '85');
        expect(fixed.displaySource, 'monthly income');
        expect(fixed.amount, 5000.0);
        expect(fixed.category, 'Business');
        expect(fixed.notes, 'fgg');
        expect(fixed.frequency, 'monthly');
        expect(fixed.displaySchedule, 'Monthly');
        expect(fixed.incomeType, 'fixed');
        expect(fixed.isRecurring, isTrue);

        final additional = await repo.createIncome(
          accountKey: 'user@bnxmail.com',
          payload: IncomeMutationPayload(
            source: 'monthly daaaa',
            amount: 7000,
            date: DateTime(2026, 12, 28),
            category: 'Business',
            paymentMode: 'Bank Transfer',
            notes: 'buhbnij',
            incomeType: 'additional',
            isRecurring: false,
          ),
        );

        expect(additional, isNotNull);
        expect(additional!.id, '88');
        expect(additional.displaySource, 'monthly daaaa');
        expect(additional.amount, 7000.0);
        expect(additional.category, 'Business');
        expect(additional.notes, 'buhbnij');
        expect(additional.frequency, 'one-time');
        expect(additional.incomeType, 'additional');
        expect(additional.isRecurring, isFalse);
      },
    );

    test(
      'paginates /income and /transactions, excludes expenses, and prevents duplicate counting',
      () async {
        final client = MockClient((request) async {
          final page = request.url.queryParameters['page'] ?? '1';
          if (request.url.path.endsWith('/income')) {
            if (page == '1') {
              return http.Response(
                jsonEncode({
                  'success': true,
                  'data': [
                    {
                      'id': 75,
                      'source': 'Retainer',
                      'amount': '45,000',
                      'date': '2026-12-28',
                      'frequency': 'monthly',
                      'recurring': true,
                    },
                    {
                      'id': 76,
                      'source': 'Bonus',
                      'amount': 5000,
                      'date': '2026-12-28',
                      'frequency': 'one-time',
                      'recurring': false,
                    },
                  ],
                  'meta': {'page': 1, 'limit': 2, 'total': 3, 'totalPages': 2},
                }),
                200,
              );
            }
            return http.Response(
              jsonEncode({
                'success': true,
                'data': [
                  {
                    'id': 76, // Duplicate across page boundary
                    'source': 'Bonus',
                    'amount': 5000,
                    'date': '2026-12-28',
                    'frequency': 'one-time',
                    'recurring': false,
                  },
                  {
                    'id': 77,
                    'source': 'Consulting',
                    'amount': 10000,
                    'date': '2026-12-27',
                  },
                ],
                'meta': {'page': 2, 'limit': 2, 'total': 3, 'totalPages': 2},
              }),
              200,
            );
          }

          if (request.url.path.endsWith('/transactions')) {
            return http.Response(
              jsonEncode({
                'success': true,
                'data': [
                  {
                    'id': 129,
                    'type': 'income',
                    'name': 'Retainer',
                    'amount': 45000,
                    'schedule': 'Weekly',
                    'date': '2026-12-28',
                  },
                  {
                    'id': 130,
                    'type': 'income',
                    'name': '[Add] Bonus',
                    'amount': 5000,
                    'schedule': 'One-time',
                    'date': '2026-12-28',
                  },
                  {
                    'id': 131,
                    'type': 'expense',
                    'name': 'Office Rent',
                    'amount': 12000,
                    'date': '2026-12-28',
                  },
                  {
                    'id': 132,
                    'type': 'income',
                    'name': 'Direct Sale',
                    'amount': 2000,
                    'schedule': 'One-time',
                    'date': '2026-12-26',
                  },
                ],
                'meta': {'page': 1, 'limit': 10, 'total': 4, 'totalPages': 1},
              }),
              200,
            );
          }
          return http.Response('Not Found', 404);
        });

        final repo = IncomeRepository(
          httpClient: client,
          tokenReader: () async => 'test-jwt-token',
          baseUrlOverride: testBaseUrl,
        );

        final entries = await repo.listIncome(accountKey: 'user@bnxmail.com');
        // 3 unique /income entries (75, 76, 77) + 1 unlinked income transaction (tx:132).
        // Expense 131 is excluded; mirror transactions 129 and 130 are not double-counted.
        expect(entries, hasLength(4));
        final total = entries.fold<double>(0.0, (s, e) => s + e.amount);
        expect(total, 62000);

        final retainer = entries.firstWhere((e) => e.id == '75');
        expect(retainer.incomeType, 'fixed');
        expect(retainer.frequency, 'monthly');
        expect(retainer.schedule, 'Weekly'); // Preserved without overwriting

        final bonus = entries.firstWhere((e) => e.id == '76');
        expect(bonus.incomeType, 'additional');

        final directSale = entries.firstWhere((e) => e.id == 'tx:132');
        // Plain one-time transaction without [Add] or recurring:false is NOT Additional Income.
        expect(directSale.incomeType, 'income');
      },
    );

    test(
      'classifies web [Add] One-time transaction as additional and strips prefix for display',
      () {
        final entry = IncomeApiEntry.fromJson(const {
          'id': 130,
          'type': 'income',
          'name': '[Add] Side Project',
          'amount': '5,000',
          'schedule': 'One-time',
          'date': '2026-12-28',
        }, originEndpoint: 'transactions');

        expect(entry.incomeType, 'additional');
        expect(entry.isRecurring, isFalse);
        expect(entry.source, '[Add] Side Project');
        expect(entry.displaySource, 'Side Project');
      },
    );

    test(
      'explicit recurring:false with frequency:monthly is NOT classified as fixed',
      () {
        final entry = IncomeApiEntry.fromJson(const {
          'id': 201,
          'source': 'One-off Consulting',
          'amount': 12000,
          'date': '2026-12-28',
          'frequency': 'monthly',
          'recurring': false,
        }, originEndpoint: 'income');

        expect(entry.incomeType, 'income');
        expect(entry.isRecurring, isFalse);
      },
    );

    test(
      'deduplicates mirrored /transactions with null account_id while preserving legitimate identical /income records',
      () async {
        final client = MockClient((request) async {
          if (request.url.path.endsWith('/income')) {
            return http.Response(
              jsonEncode({
                'success': true,
                'data': [
                  {
                    'id': 301,
                    'source': 'bonus',
                    'amount': 2500,
                    'date': '2026-12-28',
                    'account_id': 1,
                    'frequency': 'monthly',
                    'recurring': true,
                  },
                  {
                    'id': 302,
                    'source': 'bonus',
                    'amount': 2500,
                    'date': '2026-12-28',
                    'account_id': 1,
                    'frequency': 'monthly',
                    'recurring': true,
                  },
                  {
                    'id': 303,
                    'source': '[Add] bonus+',
                    'amount': 2600,
                    'date': '2026-12-28',
                    'account_id': 1,
                    'frequency': 'one-time',
                  },
                ],
              }),
              200,
            );
          }
          if (request.url.path.endsWith('/transactions')) {
            return http.Response(
              jsonEncode({
                'success': true,
                'data': [
                  {
                    'id': 901,
                    'type': 'income',
                    'name': 'bonus',
                    'amount': 2500,
                    'date': '2026-12-28',
                    // Mirrored transaction missing account_id
                    'schedule': 'Monthly',
                  },
                  {
                    'id': 902,
                    'type': 'income',
                    'name': 'bonus',
                    'amount': 2500,
                    'date': '2026-12-28',
                    'schedule': 'Monthly',
                  },
                  {
                    'id': 903,
                    'type': 'income',
                    'name': '[Add] bonus+',
                    'amount': 2600,
                    'date': '2026-12-28',
                    'schedule': 'One-time',
                  },
                ],
              }),
              200,
            );
          }
          return http.Response('Not Found', 404);
        });

        final repo = IncomeRepository(
          httpClient: client,
          tokenReader: () async => 'test-jwt-token',
          baseUrlOverride: testBaseUrl,
        );

        final entries = await repo.listIncome(accountKey: 'user@bnxmail.com');
        // Both identical legitimate 'bonus' entries preserved, all 3 mirrors deduplicated.
        expect(entries, hasLength(3));
        expect(entries.fold<double>(0, (s, e) => s + e.amount), 7600);
        expect(entries.where((e) => e.incomeType == 'fixed'), hasLength(2));
        final addEntry = entries.singleWhere((e) => e.incomeType == 'additional');
        expect(addEntry.displaySource, 'bonus+');
      },
    );

    test(
      'paginates nested data.items with hasMore flag',
      () async {
        final client = MockClient((request) async {
          final page = request.url.queryParameters['page'] ?? '1';
          if (request.url.path.endsWith('/income')) {
            if (page == '1') {
              return http.Response(
                jsonEncode({
                  'success': true,
                  'data': {
                    'items': [
                      {
                        'id': 401,
                        'source': 'Retainer A',
                        'amount': 10000,
                        'date': '2026-12-01',
                        'recurring': true,
                      },
                    ],
                  },
                  'meta': {'page': 1, 'hasMore': true},
                }),
                200,
              );
            }
            return http.Response(
              jsonEncode({
                'success': true,
                'data': {
                  'items': [
                    {
                      'id': 402,
                      'source': '[Add] Spot Bonus',
                      'amount': 3000,
                      'date': '2026-12-02',
                    },
                  ],
                },
                'meta': {'page': 2, 'hasMore': false},
              }),
              200,
            );
          }
          return http.Response(jsonEncode({'success': true, 'data': []}), 200);
        });

        final repo = IncomeRepository(
          httpClient: client,
          tokenReader: () async => 'test-jwt-token',
          baseUrlOverride: testBaseUrl,
        );

        final entries = await repo.listIncome(accountKey: 'user@bnxmail.com');
        expect(entries, hasLength(2));
        expect(entries[0].incomeType, 'fixed');
        expect(entries[1].incomeType, 'additional');
      },
    );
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
          child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: IncomePage()),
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
            child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: IncomePage()),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Salary'), findsOneWidget);
        expect(find.text('₹85,000'), findsWidgets);

        // Open Add Income dialog
        await tester.tap(find.text('Add Income'));
        await tester.pumpAndSettle();

        await tester.enterText(
          find.widgetWithText(TextFormField, 'Source Name *'),
          'Freelance',
        );
        await tester.enterText(
          find.widgetWithText(TextFormField, 'Amount (₹) *'),
          '15000',
        );
        await tester.enterText(
          find.widgetWithText(TextFormField, 'Notes / Reference (Optional)'),
          'UI project',
        );

        // Select Account in dialog
        await tester.tap(find.text('Select an account'));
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
          child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: IncomePage()),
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

    testWidgets(
      'Fixed Income, Additional Income tabs, and summary cards match deduplicated backend data',
      (tester) async {
        tester.view.physicalSize = const Size(1280, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        final client = MockClient((request) async {
          if (request.url.path.endsWith('/accounts')) {
            return http.Response(jsonEncode({'success': true, 'data': []}), 200);
          }
          if (request.url.path.endsWith('/goal-wallets')) {
            return http.Response(jsonEncode({'success': true, 'data': []}), 200);
          }
          if (request.url.path.endsWith('/income')) {
            return http.Response(
              jsonEncode({
                'success': true,
                'data': [
                  {
                    'id': 501,
                    'source': 'bonus',
                    'amount': 2500,
                    'date': '2026-12-28',
                    'frequency': 'monthly',
                    'recurring': true,
                  },
                  {
                    'id': 502,
                    'source': '[Add] bonus+',
                    'amount': 2600,
                    'date': '2026-12-28',
                    'frequency': 'one-time',
                    'recurring': false,
                  },
                  {
                    'id': 503,
                    'source': 'Client Project',
                    'amount': 5000,
                    'date': '2026-12-20',
                    'frequency': 'monthly',
                    'recurring': false,
                  },
                ],
              }),
              200,
            );
          }
          if (request.url.path.endsWith('/transactions')) {
            return http.Response(
              jsonEncode({
                'success': true,
                'data': [
                  {
                    'id': 801,
                    'type': 'income',
                    'name': 'bonus',
                    'amount': 2500,
                    'date': '2026-12-28',
                    'schedule': 'Monthly',
                  },
                  {
                    'id': 802,
                    'type': 'income',
                    'name': '[Add] bonus+',
                    'amount': 2600,
                    'date': '2026-12-28',
                    'schedule': 'One-time',
                  },
                ],
              }),
              200,
            );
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
              incomeAccountKeyProvider.overrideWith((ref) => 'user@bnxmail.com'),
              incomeRepositoryProvider.overrideWith((ref) => repo),
            ],
            child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: IncomePage()),
          ),
        );
        await tester.pumpAndSettle();

        // Summary cards: Total = 2500 + 2600 + 5000 = 10,100; Recurring = 2,500; Active = 3
        expect(find.text('₹10,100'), findsOneWidget);
        expect(find.text('₹2,500'), findsWidgets);
        expect(find.text('3'), findsOneWidget);

        // Fixed Income tab shows only 'bonus'
        await tester.tap(find.text('Fixed Income'));
        await tester.pumpAndSettle();
        expect(find.text('bonus'), findsOneWidget);
        expect(find.text('bonus+'), findsNothing);
        expect(find.text('Client Project'), findsNothing);

        // Additional Income tab shows only 'bonus+' (prefix stripped)
        await tester.tap(find.text('Additional Income'));
        await tester.pumpAndSettle();
        expect(find.text('bonus+'), findsOneWidget);
        expect(find.text('bonus'), findsNothing);
        expect(find.text('Client Project'), findsNothing);
        expect(tester.takeException(), isNull);
      },
    );
  });

  tearDown(() {
    ApiClient.setCliksPaymentsBaseUrl(null);
  });
}