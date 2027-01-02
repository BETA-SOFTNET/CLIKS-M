import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:clicks_business_frontend/core/network/api_exception.dart';
import 'package:clicks_business_frontend/features/payments/models/transaction_models.dart';
import 'package:clicks_business_frontend/features/payments/pages/planner_page.dart';
import 'package:clicks_business_frontend/features/payments/pages/segregation_page.dart';
import 'package:clicks_business_frontend/features/payments/pages/split_collect_page.dart';
import 'package:clicks_business_frontend/features/payments/providers/planner_providers.dart';
import 'package:clicks_business_frontend/features/payments/providers/segregation_providers.dart';
import 'package:clicks_business_frontend/features/payments/providers/split_providers.dart';
import 'package:clicks_business_frontend/features/payments/providers/transaction_providers.dart';
import 'package:clicks_business_frontend/features/payments/repositories/planner_repository.dart';
import 'package:clicks_business_frontend/features/payments/repositories/segregation_repository.dart';
import 'package:clicks_business_frontend/features/payments/repositories/split_repository.dart';
import 'package:clicks_business_frontend/l10n/app_localizations.dart';

void main() {
  const activeAccount = TransactionAccountContext(
    isAccountSelected: true,
    userAccountKey: 'acc_1',
    accountDisplayName: 'Danesh',
    accountEmail: 'danesh@bnxmail.com',
    showroomScope: 'HQ',
    selectedFinancialAccountId: 1,
  );

  const missingAccount = TransactionAccountContext(
    isAccountSelected: false,
    userAccountKey: '',
    accountDisplayName: '',
    accountEmail: '',
    showroomScope: '',
  );

  group('Segregation / Goal Wallets API & UI', () {
    test(
      'supports GET, POST, deposit, DELETE /goal-wallets and rejects success:false',
      () async {
        final client = MockClient((req) async {
          expect(req.headers['Authorization'], 'Bearer tok');
          if (req.method == 'GET' && req.url.path.endsWith('/goal-wallets')) {
            return http.Response(
              jsonEncode({
                'success': true,
                'data': [
                  {
                    'id': 1,
                    'name': 'Emergency Fund',
                    'target_amount': 100000,
                    'current_amount': 45000,
                  },
                ],
              }),
              200,
            );
          }
          if (req.method == 'POST' && req.url.path.endsWith('/goal-wallets')) {
            final body = jsonDecode(req.body) as Map<String, dynamic>;
            expect(body['name'], 'Emergency Fund');
            expect(body['target_amount'], 100000);
            expect(body['description'], 'Rainy day reserve');
            return http.Response(
              jsonEncode({
                'success': true,
                'data': {'id': 1, 'name': 'Emergency Fund'},
              }),
              200,
            );
          }
          if (req.method == 'POST' &&
              req.url.path.endsWith('/goal-wallets/1/transactions')) {
            final body = jsonDecode(req.body) as Map<String, dynamic>;
            expect(body['type'], 'deposit');
            expect(body['amount'], 5000);
            return http.Response(
              jsonEncode({
                'success': true,
                'data': {'current_amount': 50000},
              }),
              200,
            );
          }
          return http.Response(
            jsonEncode({'success': false, 'message': 'Cannot delete'}),
            200,
          );
        });

        final repo = SegregationRepository(
          httpClient: client,
          baseUrlOverride: 'https://api.cliksbusiness.com/api/v1',
          tokenReader: () async => 'tok',
        );

        final list = await repo.listWallets();
        expect(list.single.name, 'Emergency Fund');
        expect(list.single.currentAmountPaise, 4500000);

        final created = await repo.createWallet(
          name: 'Emergency Fund',
          targetAmountPaise: 10000000,
          targetDate: '2027-06-01',
          description: 'Rainy day reserve',
        );
        expect(created.id, 1);
        expect(created.notes, 'Rainy day reserve');

        final updatedBal = await repo.recordTransaction(
          walletId: 1,
          type: 'deposit',
          amountPaise: 500000,
          notes: 'Monthly saving',
        );
        expect(updatedBal, 5000000);

        expect(() => repo.deleteWallet(1), throwsA(isA<ApiException>()));
      },
    );

    testWidgets(
      'SegregationPage handles missing account and renders cleanly on desktop & 360px mobile',
      (tester) async {
        final repo = SegregationRepository(
          httpClient: MockClient(
            (_) async =>
                http.Response(jsonEncode({'success': true, 'data': []}), 200),
          ),
          baseUrlOverride: 'https://api.cliksbusiness.com/api/v1',
          tokenReader: () async => 'tok',
        );

        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              segregationRepositoryProvider.overrideWithValue(repo),
              transactionAccountContextProvider.overrideWithValue(
                missingAccount,
              ),
            ],
            child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: SegregationPage()),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.text('Select an account'), findsOneWidget);

        for (final size in const [Size(1280, 800), Size(360, 800)]) {
          tester.view.physicalSize = size;
          tester.view.devicePixelRatio = 1.0;
          addTearDown(tester.view.resetPhysicalSize);
          addTearDown(tester.view.resetDevicePixelRatio);

          await tester.pumpWidget(
            ProviderScope(
              key: ValueKey(size),
              overrides: [
                segregationRepositoryProvider.overrideWithValue(repo),
                transactionAccountContextProvider.overrideWithValue(
                  activeAccount,
                ),
              ],
              child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: SegregationPage()),
            ),
          );
          await tester.pumpAndSettle();
          expect(find.text('Segregation Wallets'), findsOneWidget);
          expect(find.text('No Segregated Wallets'), findsOneWidget);
        }
      },
    );
  });

  group('Split & Collect API & UI', () {
    test(
      'supports /split-expenses list, create, addExpense, invite, delete',
      () async {
        final client = MockClient((req) async {
          if (req.method == 'GET' && req.url.path.endsWith('/split-expenses')) {
            return http.Response(
              jsonEncode({
                'success': true,
                'data': [
                  {
                    'id': 'split-uuid-1',
                    'title': 'Goa Trip',
                    'total_amount': 12000,
                    'participants': [
                      {
                        'id': 'member-uuid-1',
                        'name': 'Karthik',
                        'bnxmail': 'karthik@bnxmail.com',
                      },
                    ],
                  },
                ],
              }),
              200,
            );
          }
          if (req.method == 'POST' &&
              req.url.path.endsWith('/split-expenses')) {
            return http.Response(
              jsonEncode({
                'success': true,
                'data': {'id': 1, 'title': 'Goa Trip'},
              }),
              200,
            );
          }
          return http.Response(jsonEncode({'success': true}), 200);
        });

        final repo = SplitRepository(
          httpClient: client,
          baseUrlOverride: 'https://api.cliksbusiness.com/api/v1',
          tokenReader: () async => 'tok',
        );

        final splits = await repo.listSplits();
        expect(splits.single.title, 'Goa Trip');
        expect(splits.single.totalAmountPaise, 1200000);

        final created = await repo.createSplit(
          title: 'Goa Trip',
          participants: [
            {'name': 'Karthik', 'bnxmail': 'karthik@bnxmail.com'},
          ],
        );
        expect(created.id, '1');

        await repo.addExpense(
          splitId: '1',
          description: 'Hotel',
          amountPaise: 600000,
          paidBy: 'member-uuid-1',
        );
        await repo.inviteParticipant(
          splitId: '1',
          bnxmail: 'friend@bnxmail.com',
        );
        await repo.deleteSplit('1');
      },
    );

    testWidgets(
      'SplitCollectPage renders empty state without mock tickets on desktop & 360px mobile',
      (tester) async {
        final repo = SplitRepository(
          httpClient: MockClient(
            (_) async =>
                http.Response(jsonEncode({'success': true, 'data': []}), 200),
          ),
          baseUrlOverride: 'https://api.cliksbusiness.com/api/v1',
          tokenReader: () async => 'tok',
        );

        for (final size in const [Size(1280, 800), Size(360, 800)]) {
          tester.view.physicalSize = size;
          tester.view.devicePixelRatio = 1.0;
          addTearDown(tester.view.resetPhysicalSize);
          addTearDown(tester.view.resetDevicePixelRatio);

          await tester.pumpWidget(
            ProviderScope(
              key: ValueKey(size),
              overrides: [
                splitRepositoryProvider.overrideWithValue(repo),
                transactionAccountContextProvider.overrideWithValue(
                  activeAccount,
                ),
              ],
              child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: SplitCollectPage()),
            ),
          );
          await tester.pumpAndSettle();
          expect(find.text('Splitwise & Collect'), findsOneWidget);
          expect(find.text('No Active Split Tickets'), findsOneWidget);
          expect(find.text('marina trip'), findsNothing);
        }
      },
    );
  });

  group('Planner & Goals API & UI', () {
    test(
      'supports /planned-payments and /finance-plus/goals endpoints',
      () async {
        final client = MockClient((req) async {
          if (req.method == 'GET' &&
              req.url.path.endsWith('/planned-payments')) {
            return http.Response(
              jsonEncode({
                'success': true,
                'data': [
                  {
                    'id': 1,
                    'title': 'House Rent',
                    'amount': 18000,
                    'due_date': '2026-12-05',
                    'status': 'pending',
                  },
                ],
              }),
              200,
            );
          }
          if (req.method == 'POST' &&
              req.url.path.endsWith('/planned-payments')) {
            final body = jsonDecode(req.body) as Map<String, dynamic>;
            expect(body['type'], 'receive');
            return http.Response(
              jsonEncode({
                'success': true,
                'data': {'id': 1, 'title': 'House Rent'},
              }),
              200,
            );
          }
          if (req.method == 'PUT' &&
              req.url.path.endsWith('/planned-payments/1')) {
            final body = jsonDecode(req.body) as Map<String, dynamic>;
            expect(body['type'], 'send');
            return http.Response(jsonEncode({'success': true}), 200);
          }
          if (req.method == 'GET' &&
              req.url.path.endsWith('/finance-plus/goals')) {
            return http.Response(
              jsonEncode({
                'success': true,
                'data': [
                  {
                    'id': 4,
                    'title': 'Office Expansion',
                    'target_amount': 500000,
                  },
                ],
              }),
              200,
            );
          }
          return http.Response(jsonEncode({'success': true}), 200);
        });

        final repo = PlannerRepository(
          httpClient: client,
          baseUrlOverride: 'https://api.cliksbusiness.com/api/v1',
          tokenReader: () async => 'tok',
        );

        final planned = await repo.listPlannedPayments();
        expect(planned.single.title, 'House Rent');
        expect(planned.single.amountPaise, 1800000);

        final created = await repo.createPlannedPayment(
          title: 'House Rent',
          amountPaise: 1800000,
          dueDate: '2026-12-05',
          type: 'receive',
        );
        expect(created.id, 1);
        expect(created.isReceive, isTrue);
        await repo.updatePlannedPayment(paymentId: created.id, type: 'send');

        final goals = await repo.listFinancialGoals();
        expect(goals.single.title, 'Office Expansion');
      },
    );

    testWidgets(
      'PlannerPage drops stale Account-A responses on account switch',
      (tester) async {
        final completerA = Completer<http.Response>();
        var callCount = 0;

        final repo = PlannerRepository(
          httpClient: MockClient((req) {
            if (req.url.path.endsWith('/planned-payments')) {
              callCount++;
              if (callCount == 1) return completerA.future;
              return Future.value(
                http.Response(
                  jsonEncode({
                    'success': true,
                    'data': [
                      {
                        'id': 2,
                        'title': 'Account B Rent',
                        'amount': 9000,
                        'due_date': '2026-12-10',
                        'status': 'pending',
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
          baseUrlOverride: 'https://api.cliksbusiness.com/api/v1',
          tokenReader: () async => 'tok',
        );

        final ctxNotifier = StateProvider<TransactionAccountContext>(
          (ref) => activeAccount,
        );

        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              plannerRepositoryProvider.overrideWithValue(repo),
              transactionAccountContextProvider.overrideWith(
                (ref) => ref.watch(ctxNotifier),
              ),
            ],
            child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: PlannerPage()),
          ),
        );
        await tester.pump();

        final container = ProviderScope.containerOf(
          tester.element(find.byType(PlannerPage)),
        );
        container
            .read(ctxNotifier.notifier)
            .state = const TransactionAccountContext(
          isAccountSelected: true,
          userAccountKey: 'acc_2',
          accountDisplayName: 'B',
          accountEmail: 'b@bnxmail.com',
          showroomScope: 'B',
          selectedFinancialAccountId: 2,
        );
        await tester.pumpAndSettle();
        expect(find.text('Account B Rent'), findsOneWidget);

        completerA.complete(
          http.Response(
            jsonEncode({
              'success': true,
              'data': [
                {
                  'id': 1,
                  'title': 'Stale Account A Rent',
                  'amount': 5000,
                  'due_date': '2026-12-01',
                  'status': 'pending',
                },
              ],
            }),
            200,
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Account B Rent'), findsOneWidget);
        expect(find.text('Stale Account A Rent'), findsNothing);
      },
    );
  });
}
