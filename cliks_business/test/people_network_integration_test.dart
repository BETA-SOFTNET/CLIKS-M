import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:clicks_business_frontend/core/network/api_exception.dart';
import 'package:clicks_business_frontend/features/payments/models/transaction_models.dart';
import 'package:clicks_business_frontend/features/payments/providers/transaction_providers.dart';
import 'package:clicks_business_frontend/features/people/models/people_models.dart';
import 'package:clicks_business_frontend/features/people/pages/people_page.dart';
import 'package:clicks_business_frontend/features/people/providers/people_providers.dart';
import 'package:clicks_business_frontend/features/people/repositories/people_repository.dart';
import 'package:clicks_business_frontend/features/people/widgets/enroll_contact_dialog.dart';
import 'package:clicks_business_frontend/l10n/app_localizations.dart';

void main() {
  group('PeopleRepository API contracts', () {
    test(
      'parses GET /people, POST /people, and rejects success:false',
      () async {
        final requests = <String>[];
        final client = MockClient((req) async {
          requests.add('${req.method} ${req.url.path}');
          expect(req.headers['Authorization'], 'Bearer test-token');
          if (req.method == 'GET' && req.url.path.endsWith('/people')) {
            return http.Response(
              jsonEncode({
                'success': true,
                'data': [
                  {
                    'id': 1,
                    'name': 'Karthik',
                    'phone': '9876543210',
                    'bnxmail': 'karthik@bnxmail.com',
                    'net_balance': 500,
                  },
                ],
              }),
              200,
            );
          }
          if (req.method == 'POST' && req.url.path.endsWith('/people')) {
            final body = jsonDecode(req.body) as Map<String, dynamic>;
            expect(body['name'], 'Karthik');
            expect(body['role_type'], 'Friend');
            expect(body['phone'], '9876543210');
            expect(body['bnxmail'], 'karthik@bnxmail.com');
            return http.Response(
              jsonEncode({
                'success': true,
                'data': {'id': 1, 'name': 'Karthik'},
              }),
              200,
            );
          }
          return http.Response(
            jsonEncode({'success': false, 'message': 'Validation failed'}),
            200,
          );
        });

        final repo = PeopleRepository(
          httpClient: client,
          baseUrlOverride: 'https://api.cliks.in/api/v1',
          tokenReader: () async => 'test-token',
        );

        final contacts = await repo.listPeople();
        expect(contacts, hasLength(1));
        expect(contacts.first.name, 'Karthik');
        expect(contacts.first.netBalancePaise, 50000);

        final created = await repo.createPerson(
          name: 'Karthik',
          roleType: 'Friend',
          phone: '9876543210',
          bnxmail: 'karthik@bnxmail.com',
        );
        expect(created.id, 1);

        expect(() => repo.deletePerson(99), throwsA(isA<ApiException>()));
        expect(requests, contains('GET /api/v1/people'));
        expect(requests, contains('POST /api/v1/people'));
      },
    );

    test(
      'supports requests, transactions, reminders, and groups endpoints',
      () async {
        final calls = <String>[];
        final client = MockClient((req) async {
          calls.add('${req.method} ${req.url.path}');
          if (req.method == 'GET' &&
              req.url.path.endsWith('/people/requests/incoming')) {
            return http.Response(
              jsonEncode({
                'success': true,
                'data': [
                  {
                    'id': 7,
                    'sender_name': 'Meera',
                    'sender_bnxmail': 'meera@bnxmail.com',
                    'type': 'contact',
                  },
                ],
              }),
              200,
            );
          }
          if (req.method == 'POST' &&
              req.url.path.endsWith('/people/requests/7/respond')) {
            final body = jsonDecode(req.body) as Map<String, dynamic>;
            expect(body['action'], 'accept');
            return http.Response(jsonEncode({'success': true}), 200);
          }
          if (req.method == 'POST' &&
              req.url.path.endsWith('/people/1/transactions')) {
            final body = jsonDecode(req.body) as Map<String, dynamic>;
            expect(body['type'], 'gave');
            expect(body['amount'], 500);
            return http.Response(
              jsonEncode({
                'success': true,
                'data': {'id': 21, 'amount': 500},
              }),
              200,
            );
          }
          if (req.method == 'POST' &&
              req.url.path.endsWith('/people/1/reminders')) {
            final body = jsonDecode(req.body) as Map<String, dynamic>;
            expect(body['due_date'], '2026-12-20');
            return http.Response(jsonEncode({'success': true}), 200);
          }
          if (req.method == 'GET' && req.url.path.endsWith('/people/groups')) {
            return http.Response(
              jsonEncode({
                'success': true,
                'data': [
                  {'id': 10, 'name': 'Flatmates', 'members': []},
                ],
              }),
              200,
            );
          }
          if (req.method == 'POST' &&
              req.url.path.endsWith('/people/groups/10/transactions')) {
            final body = jsonDecode(req.body) as Map<String, dynamic>;
            expect(body['paid_by'], 42);
            expect(body['amount'], 500);
            return http.Response(jsonEncode({'success': true}), 200);
          }
          return http.Response(jsonEncode({'success': true, 'data': []}), 200);
        });

        final repo = PeopleRepository(
          httpClient: client,
          baseUrlOverride: 'https://api.cliks.in/api/v1',
          tokenReader: () async => 'test-token',
        );

        final reqs = await repo.listIncomingRequests();
        expect(reqs.single.senderName, 'Meera');
        await repo.respondToRequest(requestId: 7, action: 'accept');

        final tx = await repo.createPersonTransaction(
          personId: 1,
          type: 'gave',
          amountPaise: 50000,
          date: '2026-12-16',
          notes: 'Lunch split',
        );
        expect(tx.id, 21);

        await repo.createReminder(
          personId: 1,
          amountPaise: 50000,
          dueDate: '2026-12-20',
          note: 'Follow up',
        );

        final groups = await repo.listGroups();
        expect(groups.single.name, 'Flatmates');
        await repo.createGroupTransaction(
          groupId: groups.single.id,
          amountPaise: 50000,
          description: 'Lunch',
          paidBy: 42,
        );
        expect(calls, contains('POST /api/v1/people/groups/10/transactions'));
        expect(calls, contains('POST /api/v1/people/requests/7/respond'));
        expect(calls, contains('POST /api/v1/people/1/transactions'));
        expect(calls, contains('POST /api/v1/people/1/reminders'));
      },
    );
  });

  group('PeoplePage UI & Account Scoping', () {
    Widget buildTestHost({
      Key? hostKey,
      required PeopleRepository repo,
      required TransactionAccountContext accountContext,
      Size size = const Size(1280, 800),
    }) {
      return ProviderScope(
        key: hostKey,
        overrides: [
          peopleRepositoryProvider.overrideWithValue(repo),
          transactionAccountContextProvider.overrideWithValue(accountContext),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: MediaQuery(
            data: MediaQueryData(size: size),
            child: const PeoplePage(),
          ),
        ),
      );
    }

    testWidgets('shows Select an account when no account is selected', (
      tester,
    ) async {
      final repo = PeopleRepository(
        httpClient: MockClient(
          (_) async =>
              http.Response(jsonEncode({'success': true, 'data': []}), 200),
        ),
        baseUrlOverride: 'https://api.cliks.in/api/v1',
        tokenReader: () async => 'token',
      );

      await tester.pumpWidget(
        buildTestHost(
          repo: repo,
          accountContext: const TransactionAccountContext(
            isAccountSelected: false,
            userAccountKey: '',
            accountDisplayName: '',
            accountEmail: '',
            showroomScope: '',
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('People Network'), findsOneWidget);
      expect(find.text('Select an account'), findsOneWidget);
    });

    testWidgets(
      'renders all 5 tabs cleanly with empty states on desktop and 360px mobile without overflow',
      (tester) async {
        final repo = PeopleRepository(
          httpClient: MockClient(
            (_) async =>
                http.Response(jsonEncode({'success': true, 'data': []}), 200),
          ),
          baseUrlOverride: 'https://api.cliks.in/api/v1',
          tokenReader: () async => 'token',
        );

        const ctx = TransactionAccountContext(
          isAccountSelected: true,
          userAccountKey: 'acc_1',
          accountDisplayName: 'Danesh',
          accountEmail: 'danesh@bnxmail.com',
          showroomScope: 'HQ',
          selectedFinancialAccountId: 1,
        );

        for (final size in const [Size(1280, 800), Size(360, 800)]) {
          tester.view.physicalSize = size;
          tester.view.devicePixelRatio = 1.0;
          addTearDown(tester.view.resetPhysicalSize);
          addTearDown(tester.view.resetDevicePixelRatio);

          await tester.pumpWidget(
            buildTestHost(
              hostKey: ValueKey(size),
              repo: repo,
              accountContext: ctx,
              size: size,
            ),
          );
          await tester.pumpAndSettle();

          expect(find.text('People Network'), findsOneWidget);
          expect(find.text('TO RECEIVE'), findsOneWidget);
          expect(find.text('TO PAY'), findsOneWidget);
          expect(find.text('No matching contacts found.'), findsOneWidget);

          // Ensure no legacy hardcoded mock contacts remain
          expect(find.textContaining('Rahul tewatiya'), findsNothing);
          expect(find.textContaining('Acme Corp'), findsNothing);

          Future<void> tapTab(String label) async {
            final finder = find.text(label);
            await tester.ensureVisible(finder);
            await tester.pumpAndSettle();
            await tester.tap(finder);
            await tester.pumpAndSettle();
          }

          await tapTab('Financial Groups');
          expect(find.text('No Financial Groups Yet'), findsOneWidget);

          await tapTab('Requests');
          expect(find.text('No Pending Contact Requests'), findsOneWidget);

          await tapTab('Global Ledger');
          expect(find.text('No logged P2P activities found.'), findsOneWidget);

          await tapTab('Repayment Alerts');
          expect(find.text('Zero pending alerts scheduled.'), findsOneWidget);
          expect(find.text('Dispatch Alert'), findsOneWidget);
        }
      },
    );

    testWidgets(
      'switching accounts drops late responses from previous account',
      (tester) async {
        final accountACompleter = Completer<http.Response>();
        var callCount = 0;

        final repo = PeopleRepository(
          httpClient: MockClient((req) {
            if (req.url.path.endsWith('/people')) {
              callCount++;
              if (callCount == 1) {
                return accountACompleter.future;
              }
              return Future.value(
                http.Response(
                  jsonEncode({
                    'success': true,
                    'data': [
                      {
                        'id': 2,
                        'name': 'Account B Contact',
                        'phone': '9999988888',
                        'bnxmail': 'b@bnxmail.com',
                        'net_balance': 250,
                      },
                    ],
                  }),
                  200,
                ),
              );
            }
            return Future.value(
              http.Response(jsonEncode({'success': true, 'data': []}), 200),
            );
          }),
          baseUrlOverride: 'https://api.cliks.in/api/v1',
          tokenReader: () async => 'token',
        );

        final ctxNotifier = StateProvider<TransactionAccountContext>(
          (ref) => const TransactionAccountContext(
            isAccountSelected: true,
            userAccountKey: 'account_A',
            accountDisplayName: 'A',
            accountEmail: 'a@bnxmail.com',
            showroomScope: 'A',
            selectedFinancialAccountId: 1,
          ),
        );

        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              peopleRepositoryProvider.overrideWithValue(repo),
              transactionAccountContextProvider.overrideWith(
                (ref) => ref.watch(ctxNotifier),
              ),
            ],
            child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: PeoplePage()),
          ),
        );
        await tester.pump();

        final container = ProviderScope.containerOf(
          tester.element(find.byType(PeoplePage)),
        );

        // Switch to account B before account A finishes loading
        container
            .read(ctxNotifier.notifier)
            .state = const TransactionAccountContext(
          isAccountSelected: true,
          userAccountKey: 'account_B',
          accountDisplayName: 'B',
          accountEmail: 'b@bnxmail.com',
          showroomScope: 'B',
          selectedFinancialAccountId: 2,
        );
        await tester.pumpAndSettle();

        expect(find.text('Account B Contact'), findsOneWidget);

        // Complete stale Account A response
        accountACompleter.complete(
          http.Response(
            jsonEncode({
              'success': true,
              'data': [
                {
                  'id': 1,
                  'name': 'Stale Account A Contact',
                  'phone': '1111122222',
                  'bnxmail': 'a@bnxmail.com',
                  'net_balance': 999,
                },
              ],
            }),
            200,
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Account B Contact'), findsOneWidget);
        expect(find.text('Stale Account A Contact'), findsNothing);
      },
    );

    testWidgets(
      'EnrollContactDialog submits POST /people with validated fields',
      (tester) async {
        Map<String, dynamic>? postedBody;
        final repo = PeopleRepository(
          httpClient: MockClient((req) async {
            if (req.method == 'POST' && req.url.path.endsWith('/people')) {
              postedBody = jsonDecode(req.body) as Map<String, dynamic>;
              return http.Response(
                jsonEncode({
                  'success': true,
                  'data': {
                    'id': 15,
                    'name': postedBody!['name'],
                    'phone': postedBody!['phone'],
                    'bnxmail': postedBody!['bnxmail'],
                  },
                }),
                200,
              );
            }
            return http.Response(
              jsonEncode({'success': true, 'data': []}),
              200,
            );
          }),
          baseUrlOverride: 'https://api.cliks.in/api/v1',
          tokenReader: () async => 'token',
        );

        PeopleContact? savedResult;
        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              peopleRepositoryProvider.overrideWithValue(repo),
              transactionAccountContextProvider.overrideWithValue(
                const TransactionAccountContext(
                  isAccountSelected: true,
                  userAccountKey: 'acc_1',
                  accountDisplayName: 'Danesh',
                  accountEmail: 'danesh@bnxmail.com',
                  showroomScope: 'HQ',
                  selectedFinancialAccountId: 1,
                ),
              ),
            ],
            child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
                body: EnrollContactDialog(onSaved: (c) => savedResult = c),
              ),
            ),
          ),
        );

        await tester.enterText(find.byType(TextField).at(0), 'Karthik');
        await tester.enterText(find.byType(TextField).at(1), 'Dunder Mifflin');
        await tester.enterText(find.byType(TextField).at(2), '9876543210');
        await tester.enterText(
          find.byType(TextField).at(3),
          'karthik@bnxmail.com',
        );
        final createContact = find.text('Add Contact');
        await tester.ensureVisible(createContact);
        await tester.tap(createContact);
        await tester.pumpAndSettle();

        expect(postedBody, {
          'name': 'Karthik',
          'role_type': 'Friend',
          'company': 'Dunder Mifflin',
          'phone': '9876543210',
          'bnxmail': 'karthik@bnxmail.com',
        });
        expect(savedResult?.id, 15);
      },
    );
  });
}
