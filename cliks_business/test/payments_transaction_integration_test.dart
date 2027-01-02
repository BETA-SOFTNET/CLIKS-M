import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:clicks_business_frontend/l10n/app_localizations.dart';

import 'package:clicks_business_frontend/core/network/api_client.dart';
import 'package:clicks_business_frontend/core/network/api_exception.dart';
import 'package:clicks_business_frontend/core/network/token_service.dart';
import 'package:clicks_business_frontend/data/account_provider.dart';
import 'package:clicks_business_frontend/features/auth/notifiers/auth_notifier.dart';
import 'package:clicks_business_frontend/features/payments/models/transaction_models.dart';
import 'package:clicks_business_frontend/features/payments/pages/transaction_page.dart';
import 'package:clicks_business_frontend/features/payments/providers/transaction_providers.dart';
import 'package:clicks_business_frontend/features/payments/repositories/payments_repository.dart';
import 'package:clicks_business_frontend/models/account_model.dart';
import 'package:clicks_business_frontend/widgets/modals/add_transaction_modal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

class _TestAuthNotifier extends AuthNotifier {
  _TestAuthNotifier({bool initialLoggedIn = true})
    : super(initialState: AuthState(isLoggedIn: initialLoggedIn));

  void setLoggedIn(bool value) {
    state = AuthState(isLoggedIn: value);
  }
}

final class _PaymentsStorageOverride extends IOOverrides {
  _PaymentsStorageOverride(this.storage);

  final Directory storage;

  @override
  Directory createDirectory(String path) =>
      path.endsWith('com.bnxmail.app') ? storage : super.createDirectory(path);
}

class _TestAccountsNotifier extends StateNotifier<List<AccountModel>>
    implements AccountsNotifier {
  _TestAccountsNotifier(super.initial);

  void setAccounts(List<AccountModel> next) {
    state = next;
  }

  @override
  Future<void> loadMailboxes() async {}

  @override
  void clear() {
    state = [
      const AccountModel(
        id: 'loading',
        name: 'User',
        email: '',
        avatarColor: Color(0xFF195BAC),
        isActive: true,
      ),
    ];
  }

  @override
  AccountModel get activeAccount =>
      state.firstWhere((a) => a.isActive, orElse: () => state.first);

  @override
  String get activeAccountId => activeAccount.id;

  @override
  Future<void> switchAccount(String id, [WidgetRef? ref]) async {
    final clean = id.trim().toLowerCase();
    state = state
        .map(
          (a) => a.copyWith(
            isActive:
                a.email.toLowerCase() == clean || a.id.toLowerCase() == clean,
          ),
        )
        .toList();
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _StubPaymentsRepository extends PaymentsRepository {
  final Future<PaymentReportSummary> Function(String accountKey)?
  onFetchReports;
  final Future<ScopedCapabilityState<PaymentPartyOption>> Function(
    String accountKey,
  )?
  onFetchCustomers;
  final Future<ScopedCapabilityState<PaymentPartyOption>> Function(
    String accountKey,
  )?
  onFetchSuppliers;
  final Future<void> Function(String accountKey, ReceivePaymentRequest request)?
  onReceivePayment;
  final Future<void> Function(String accountKey, PaySupplierRequest request)?
  onPaySupplier;

  const _StubPaymentsRepository({
    this.onFetchReports,
    this.onFetchCustomers,
    this.onFetchSuppliers,
    this.onReceivePayment,
    this.onPaySupplier,
  });

  @override
  Future<List<RecordedPayment>> fetchRecordedPayments({
    required String accountKey,
  }) async => const [];

  @override
  Future<PaymentReportSummary> fetchPaymentReports({
    required String accountKey,
  }) async {
    if (onFetchReports != null) return onFetchReports!(accountKey);
    return const PaymentReportSummary(
      totalInflowPaise: 5000000,
      totalOutflowPaise: 2200000,
    );
  }

  @override
  Future<ScopedCapabilityState<PaymentPartyOption>> fetchCustomers({
    required String accountKey,
  }) async {
    if (onFetchCustomers != null) return onFetchCustomers!(accountKey);
    return super.fetchCustomers(accountKey: accountKey);
  }

  @override
  Future<ScopedCapabilityState<PaymentPartyOption>> fetchSuppliers({
    required String accountKey,
  }) async {
    if (onFetchSuppliers != null) return onFetchSuppliers!(accountKey);
    return super.fetchSuppliers(accountKey: accountKey);
  }

  @override
  Future<void> receivePayment({
    required String accountKey,
    required ReceivePaymentRequest request,
  }) async {
    if (onReceivePayment != null) {
      return onReceivePayment!(accountKey, request);
    }
  }

  @override
  Future<void> paySupplier({
    required String accountKey,
    required PaySupplierRequest request,
  }) async {
    if (onPaySupplier != null) {
      return onPaySupplier!(accountKey, request);
    }
  }
}

AccountModel _makeAccount(String email, String name, {bool isActive = true}) {
  return AccountModel(
    id: email,
    name: name,
    email: email,
    avatarColor: const Color(0xFF195BAC),
    isActive: isActive,
  );
}

void main() {
  test(
    'recorded payments paginate and reject an unconfirmed creation',
    () async {
      final pages = <String?>[];
      final client = MockClient((request) async {
        expect(request.url.path, '/api/v1/transactions');
        if (request.method == 'POST') {
          return http.Response('{"success":true,"data":{}}', 201);
        }
        final page = request.url.queryParameters['page'];
        pages.add(page);
        return http.Response(
          jsonEncode({
            'data': {
              'transactions': [
                if (page == '1')
                  for (var id = 1; id <= 20; id++)
                    {'id': id, 'type': 'credit', 'amount': '0.10'}
                else ...[
                  {'id': 20, 'type': 'credit', 'amount': '0.10'},
                  {'id': 21, 'type': 'debit', 'amount': '0.20'},
                ],
              ],
            },
          }),
          200,
        );
      });
      addTearDown(client.close);
      final repository = PaymentsRepository(
        httpClient: client,
        tokenReader: () async => 'test-token',
      );
      final records = await repository.fetchRecordedPayments(
        accountKey: 'account',
      );
      expect(pages, ['1', '2']);
      expect(records, hasLength(21));
      expect(records.last.isIncome, isFalse);
      expect(records.last.amountPaise, 20);
      await expectLater(
        repository.createRecordedPayment(
          accountKey: 'account',
          isIncome: true,
          description: 'Consulting',
          amountPaise: 10,
          date: DateTime(2026, 12, 17),
          category: 'Consulting',
          paymentMode: 'UPI',
          notes: '',
        ),
        throwsA(
          isA<PaymentSubmissionException>().having(
            (error) => error.statusCode,
            'statusCode',
            502,
          ),
        ),
      );
    },
  );

  test('rejects missing and expired BNX sessions before SSO', () async {
    const account = 'expiry-test@bnxmail.com';
    final storage = await Directory.systemTemp.createTemp('cliks-expiry-');
    addTearDown(() => storage.delete(recursive: true));
    await IOOverrides.runWithIOOverrides(() async {
      final client = MockClient((_) async => fail('Unexpected API call'));
      final repository = PaymentsRepository(httpClient: client);
      final expiredPayload = base64Url
          .encode(utf8.encode(jsonEncode({'exp': 1})))
          .replaceAll('=', '');
      try {
        await TokenService.saveUserInfo(email: account);
        for (final token in [
          '',
          'eyJhbGciOiJIUzI1NiJ9.$expiredPayload.signature',
        ]) {
          await TokenService.saveTokens(
            accessToken: token,
            refreshToken: 'mock-refresh-token',
          );
          await expectLater(
            repository.fetchPaymentReports(accountKey: account),
            throwsA(
              isA<PaymentSubmissionException>().having(
                (error) => error.statusCode,
                'statusCode',
                401,
              ),
            ),
          );
        }
      } finally {
        client.close();
        await TokenService.clearAll();
      }
    }, _PaymentsStorageOverride(storage));
  });

  test(
    'rejects invalid SSO payloads and shares a valid concurrent exchange',
    () async {
      const account = 'concurrent-test@bnxmail.com';
      final storage = await Directory.systemTemp.createTemp(
        'cliks-concurrent-',
      );
      addTearDown(() => storage.delete(recursive: true));
      await IOOverrides.runWithIOOverrides(() async {
        var exchanges = 0;
        final allowExchange = Completer<void>();
        final exchangeStarted = Completer<void>();
        final client = MockClient((request) async {
          if (request.url.path.endsWith('/auth/sso')) {
            exchanges++;
            if (exchanges == 1) return http.Response('invalid JSON', 200);
            if (exchanges == 2) return http.Response('{"data":{}}', 200);
            if (exchanges == 3) {
              exchangeStarted.complete();
              await allowExchange.future;
            }
            return http.Response(
              '{"data":{"accessToken":"cliks-test-access"}}',
              200,
            );
          }
          expect(request.headers['Authorization'], 'Bearer cliks-test-access');
          return http.Response('{"data":{"total_inflow":100}}', 200);
        });
        final repository = PaymentsRepository(httpClient: client);
        try {
          await TokenService.saveUserInfo(email: account);
          await TokenService.saveTokens(
            accessToken: 'test-bnx-access',
            refreshToken: '',
          );
          for (var attempt = 0; attempt < 2; attempt++) {
            await expectLater(
              repository.fetchPaymentReports(accountKey: account),
              throwsA(
                isA<PaymentSubmissionException>().having(
                  (error) => error.statusCode,
                  'statusCode',
                  502,
                ),
              ),
            );
          }
          final first = repository.fetchPaymentReports(accountKey: account);
          final second = repository.fetchPaymentReports(accountKey: account);
          await exchangeStarted.future;
          allowExchange.complete();
          final reports = await Future.wait([first, second]);
          expect(reports.map((report) => report.totalInflowPaise), [
            10000,
            10000,
          ]);
          expect(exchanges, 3);

          await TokenService.clearTokens();
          await expectLater(
            repository.fetchPaymentReports(accountKey: account),
            throwsA(isA<PaymentSubmissionException>()),
          );
          await TokenService.saveTokens(
            accessToken: 'test-new-bnx-access',
            refreshToken: '',
          );
          await repository.fetchPaymentReports(accountKey: account);
          expect(exchanges, 4);
        } finally {
          client.close();
          await TokenService.clearAll();
        }
      }, _PaymentsStorageOverride(storage));
    },
  );

  test('preserves report totals and exposes invalid register IDs', () {
    final report = PaymentReportSummary.fromResponseMap({
      'data': {
        'total_inflow': 100,
        'total_outflow': 50,
        'available_balance': 75,
        'net_cash_balance': 25,
        'accounts': [
          {'account_name': 'Cash'},
        ],
      },
    });
    expect(report.accounts, isNull);
    expect(report.accountsError, 'Missing or invalid payment account ID.');
    expect(report.totalInflowPaise, 10000);
    expect(report.totalOutflowPaise, 5000);
    expect(report.availableBalancePaise, 7500);
    expect(report.netCashBalancePaise, 2500);
    expect(
      PaymentReportSummary.fromResponseMap({
        'data': {
          'accounts': [
            {'account_id': 42, 'account_name': 'Cash'},
          ],
        },
      }).accounts?.single.id,
      42,
    );
  });

  test(
    'exchanges BNX sign-in, renews on 401, and reads report sections',
    () async {
      final storage = await Directory.systemTemp.createTemp(
        'cliks-payments-test-',
      );
      addTearDown(() => storage.delete(recursive: true));
      await IOOverrides.runWithIOOverrides(() async {
        const account = 'payments-test@bnxmail.com';
        await TokenService.saveTokens(
          accessToken: 'mock-bnx-session',
          refreshToken: '',
        );
        await TokenService.saveUserInfo(email: account);
        var exchanges = 0;
        var reports = 0;
        final client = MockClient((request) async {
          if (request.url.path == '/api/v1/auth/sso') {
            expect(request.method, 'POST');
            expect(jsonDecode(request.body), {
              'bnxToken': 'mock-bnx-session',
              'appType': 'BUSINESS',
            });
            exchanges++;
            return http.Response(
              jsonEncode({
                'success': true,
                'data': {'accessToken': 'cliks-session-$exchanges'},
              }),
              200,
            );
          }
          expect(request.url.path, '/api/v1/payments/reports');
          reports++;
          if (reports == 1) {
            expect(request.headers['Authorization'], 'Bearer cliks-session-1');
            return http.Response('{}', 401);
          }
          expect(request.headers['Authorization'], 'Bearer cliks-session-2');
          return http.Response(
            jsonEncode({
              'success': true,
              'data': {
                'receivables': [
                  {'id': 1, 'party_name': 'Acme', 'paid_amount': '12.50'},
                ],
                'payables': [
                  {'id': 2, 'supplier_name': 'Supplier', 'amount': 5},
                ],
                'accounts': [
                  {'id': 3, 'account_name': 'Cash', 'balance': '40.25'},
                ],
                'overdueInvoices': [
                  {'id': 4, 'due_date': '2026-12-01', 'total_amount': 25},
                ],
              },
            }),
            200,
          );
        });
        final repository = PaymentsRepository(httpClient: client);
        try {
          final report = await repository.fetchPaymentReports(
            accountKey: account,
          );
          expect(report.receivables?.single.partyName, 'Acme');
          expect(report.payables?.single.partyName, 'Supplier');
          expect(report.accounts?.single.name, 'Cash');
          expect(report.overdueInvoices?.single.date, '2026-12-01');
          expect(report.totalInflowPaise, 1250);
          expect(report.totalOutflowPaise, 500);
          expect(report.availableBalancePaise, 4025);

          await repository.fetchPaymentReports(accountKey: account);
          await expectLater(
            repository.fetchPaymentReports(accountKey: 'another@bnxmail.com'),
            throwsA(
              isA<PaymentSubmissionException>().having(
                (error) => error.statusCode,
                'statusCode',
                401,
              ),
            ),
          );
          expect(exchanges, 2);
          expect(reports, 3);
        } finally {
          client.close();
          await TokenService.removeAccountFromRegistry(account);
          await TokenService.clearAll();
        }
      }, _PaymentsStorageOverride(storage));
    },
  );

  group('API Configuration, Auth & Strict JSON Client', () {
    test('buildCliksPaymentsUri avoids duplicating /api/v1 prefix', () {
      final uri1 = ApiClient.buildCliksPaymentsUri(
        '/payments/reports',
        baseUrlOverride: 'https://api.cliks.in/api/v1/',
      );
      final uri2 = ApiClient.buildCliksPaymentsUri(
        '/api/v1/payments/reports',
        baseUrlOverride: 'https://api.cliks.in/api/v1',
      );
      expect(uri1.toString(), 'https://api.cliks.in/api/v1/payments/reports');
      expect(uri2.toString(), 'https://api.cliks.in/api/v1/payments/reports');
    });

    test(
      'sends Bearer token, refreshes once on 401, and rejects success:false on 200',
      () async {
        var token = 'expired-token';
        var calls = 0;
        final mockClient = MockClient((request) async {
          calls++;
          expect(request.headers['Content-Type'], 'application/json');
          if (request.url.path.endsWith('/payments/reports')) {
            if (request.headers['Authorization'] == 'Bearer expired-token') {
              return http.Response(jsonEncode({'message': 'Expired'}), 401);
            }
            expect(request.headers['Authorization'], 'Bearer fresh-token');
            return http.Response(
              jsonEncode({
                'success': true,
                'data': {'total_inflow': 50000, 'total_outflow': 22000},
              }),
              200,
            );
          }
          return http.Response(
            jsonEncode({'success': false, 'message': 'Invalid customer'}),
            200,
          );
        });

        final repo = PaymentsRepository(
          baseUrlOverride: 'https://api.cliks.in/api/v1',
          httpClient: mockClient,
          tokenReader: () async => token,
          refreshHandler: () async {
            token = 'fresh-token';
            return true;
          },
        );

        final summary = await repo.fetchPaymentReports(
          accountKey: 'alice@bnxmail.com',
        );
        expect(calls, 2);
        expect(summary.totalInflowPaise, 5000000);
        expect(summary.totalOutflowPaise, 2200000);

        await expectLater(
          () => repo.receivePayment(
            accountKey: 'alice@bnxmail.com',
            request: const ReceivePaymentRequest(
              customerId: 12,
              amountPaise: 50000,
              paymentMode: 'UPI',
            ),
          ),
          throwsA(
            isA<PaymentSubmissionException>().having(
              (e) => e.message,
              'message',
              'Invalid customer',
            ),
          ),
        );
      },
    );

    test(
      'does not fall back to mocks on 404 or retry POST on timeout',
      () async {
        var postCalls = 0;
        final mockClient = MockClient((request) async {
          if (request.method == 'POST') {
            postCalls++;
            throw TimeoutException('Timed out');
          }
          return http.Response(jsonEncode({'message': 'Not found'}), 404);
        });

        await expectLater(
          () => ApiClient.requestCliksJson(
            method: 'GET',
            path: '/payments/reports',
            baseUrlOverride: 'https://api.cliks.in/api/v1',
            httpClient: mockClient,
            tokenReader: () async => 'token',
          ),
          throwsA(
            isA<ApiException>().having((e) => e.statusCode, 'statusCode', 404),
          ),
        );

        await expectLater(
          () => ApiClient.requestCliksJson(
            method: 'POST',
            path: '/payments/receive',
            body: const {
              'customer_id': 12,
              'amount': 500,
              'payment_mode': 'UPI',
            },
            baseUrlOverride: 'https://api.cliks.in/api/v1',
            httpClient: mockClient,
            tokenReader: () async => 'token',
          ),
          throwsA(
            isA<ApiException>().having((e) => e.statusCode, 'statusCode', 408),
          ),
        );
        expect(postCalls, 1);
      },
    );
  });

  group('Monetary Parsing & Report Response Edge Cases', () {
    test(
      'MoneyAmount avoids float rounding bugs and formats Indian commas',
      () {
        expect(MoneyAmount.tryParseInputToPaise('19.99'), 1999);
        expect(MoneyAmount.tryParseInputToPaise('500'), 50000);
        expect(MoneyAmount.toJsonNumber(1999), 19.99);
        expect(MoneyAmount.toJsonNumber(50000), 500);
        expect(MoneyAmount.formatRupees(5000000), '₹ 50,000');
        expect(MoneyAmount.formatRupees(1999), '₹ 19.99');
        expect(MoneyAmount.formatRupees(0), '₹ 0');
      },
    );

    test('PaymentReportSummary distinguishes zero, null, and malformed', () {
      final zero = PaymentReportSummary.fromResponseMap({
        'success': true,
        'data': {'total_inflow': 0, 'total_outflow': 0},
      });
      expect(zero.totalInflowPaise, 0);
      expect(zero.totalOutflowPaise, 0);

      final nullable = PaymentReportSummary.fromResponseMap({
        'success': true,
        'data': {'total_inflow': 5000, 'total_outflow': null},
      });
      expect(nullable.totalInflowPaise, 500000);
      expect(nullable.totalOutflowPaise, isNull);

      expect(
        () => PaymentReportSummary.fromResponseMap({
          'success': true,
          'data': {'total_inflow': 'invalid-number', 'total_outflow': 100},
        }),
        throwsFormatException,
      );
    });

    test(
      'PaymentsRepository submits exact receive and pay-supplier payloads and parses field errors',
      () async {
        final recordedRequests = <Map<String, dynamic>>[];
        final mockClient = MockClient((request) async {
          final decoded = jsonDecode(request.body) as Map<String, dynamic>;
          recordedRequests.add({'path': request.url.path, 'body': decoded});

          if (request.url.path.endsWith('/payments/receive')) {
            return http.Response(jsonEncode({'success': true}), 200);
          }
          if (request.url.path.endsWith('/payments/pay-supplier')) {
            if (decoded['amount'] == 9999) {
              return http.Response(
                jsonEncode({
                  'success': false,
                  'message': 'Validation failed',
                  'errors': {'amount': 'Exceeds payable limit'},
                }),
                422,
              );
            }
            return http.Response(jsonEncode({'success': true}), 200);
          }
          return http.Response('{}', 404);
        });

        final repo = PaymentsRepository(
          baseUrlOverride: 'https://api.cliks.in/api/v1',
          httpClient: mockClient,
          tokenReader: () async => 'jwt',
        );

        await repo.receivePayment(
          accountKey: 'alice@bnxmail.com',
          request: const ReceivePaymentRequest(
            customerId: 12,
            amountPaise: 50000,
            paymentMode: 'UPI',
          ),
        );
        expect(recordedRequests.last['body'], {
          'customer_id': 12,
          'amount': 500,
          'payment_mode': 'UPI',
        });

        await repo.paySupplier(
          accountKey: 'alice@bnxmail.com',
          request: const PaySupplierRequest(
            supplierId: 5,
            amountPaise: 100000,
            paymentMode: 'Bank Transfer',
          ),
        );
        expect(recordedRequests.last['body'], {
          'supplier_id': 5,
          'amount': 1000,
          'payment_mode': 'Bank Transfer',
        });

        await expectLater(
          () => repo.paySupplier(
            accountKey: 'alice@bnxmail.com',
            request: const PaySupplierRequest(
              supplierId: 5,
              amountPaise: 999900,
              paymentMode: 'Bank Transfer',
            ),
          ),
          throwsA(
            isA<PaymentSubmissionException>().having(
              (e) => e.fieldErrors['amount'],
              'fieldErrors[amount]',
              'Exceeds payable limit',
            ),
          ),
        );
      },
    );
  });

  group('TransactionPage UI, Scoping & Form Integration', () {
    testWidgets('Add Transaction persists and refreshes both payment tabs', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(390, 780);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final saved = <Map<String, dynamic>>[];
      var reportReads = 0;
      var rejectedExpense = false;
      final client = MockClient((request) async {
        expect(request.headers['Authorization'], 'Bearer test-token');
        if (request.url.path == '/api/v1/payments/reports') {
          expect(request.method, 'GET');
          reportReads++;
          return http.Response(
            jsonEncode({
              'success': true,
              'data': {
                'total_inflow': saved.isEmpty ? 0 : 344,
                'total_outflow': saved.length < 2 ? 0 : 125.50,
                'available_balance': saved.length < 2 ? 344 : 218.50,
                'net_cash_balance': saved.length < 2 ? 344 : 218.50,
              },
            }),
            200,
          );
        }
        expect(request.url.path, '/api/v1/transactions');
        if (request.method == 'POST') {
          final record = jsonDecode(request.body) as Map<String, dynamic>;
          if (record['type'] == 'Expense' && !rejectedExpense) {
            rejectedExpense = true;
            return http.Response(
              '{"success":false,"message":"Payment rejected"}',
              400,
            );
          }
          final id = saved.length + 1;
          saved.add({'id': id, ...record});
          return http.Response(
            jsonEncode({
              'success': true,
              'data': {'id': id},
            }),
            201,
          );
        }
        expect(request.method, 'GET');
        expect(request.url.queryParameters['page'], '1');
        return http.Response(
          jsonEncode({
            'success': true,
            'data': {'transactions': saved},
          }),
          200,
        );
      });
      addTearDown(client.close);
      Widget app() => ProviderScope(
        overrides: [
          authProvider.overrideWith((_) => _TestAuthNotifier()),
          accountsProvider.overrideWith(
            (_) => _TestAccountsNotifier([
              _makeAccount('alice@bnxmail.com', 'Alice'),
            ]),
          ),
          paymentsRepositoryProvider.overrideWithValue(
            PaymentsRepository(
              httpClient: client,
              tokenReader: () async => 'test-token',
            ),
          ),
        ],
        child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: TransactionPage()),
      );
      await tester.pumpWidget(app());
      await tester.pumpAndSettle();
      await tester.tap(find.text('Add Transaction'));
      await tester.pumpAndSettle();

      final form = find.byType(AddTransactionModal);
      expect(form, findsOneWidget);
      expect(find.text('Income (Money In)'), findsOneWidget);
      expect(find.text('Received From / Description'), findsOneWidget);
      expect(find.text('Save Income Entry'), findsOneWidget);
      expect(find.text('UPI'), findsOneWidget);

      final fields = find.descendant(
        of: form,
        matching: find.byType(TextField),
      );
      final category = find
          .descendant(of: form, matching: find.byType(DropdownButton<String>))
          .first;
      await tester.enterText(fields.at(0), 'Consulting income');
      await tester.enterText(fields.at(1), '344');
      await tester.ensureVisible(category);
      await tester.tap(category);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Consulting').last);
      await tester.pumpAndSettle();
      final saveIncome = find.text('Save Income Entry');
      await tester.ensureVisible(saveIncome);
      await tester.tap(saveIncome);
      await tester.pumpAndSettle();
      expect(find.text('Recorded income'), findsOneWidget);
      expect(find.text('Consulting income'), findsOneWidget);
      expect(find.text('₹344'), findsOneWidget);
      expect(saved.single, containsPair('type', 'Income'));

      await tester.ensureVisible(find.text('Add Transaction'));
      await tester.tap(find.text('Add Transaction'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Expense (Money Out)'));
      await tester.pumpAndSettle();
      expect(find.text('Paid To / Description'), findsOneWidget);
      await tester.enterText(fields.at(0), 'Office stationery');
      await tester.enterText(fields.at(1), '125.50');
      await tester.enterText(fields.at(2), 'Receipt 42');
      await tester.ensureVisible(category);
      await tester.tap(category);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Hardware Supplies').last);
      await tester.pumpAndSettle();
      final save = find.text('Save Expense Entry');
      await tester.ensureVisible(save);
      await tester.tap(save);
      await tester.pumpAndSettle();
      expect(form, findsOneWidget);
      expect(find.text('Payment rejected'), findsOneWidget);
      expect(saved, hasLength(1));
      await tester.ensureVisible(save);
      await tester.tap(save);
      await tester.pumpAndSettle();

      expect(form, findsNothing);
      expect(find.text('Recorded expenses'), findsOneWidget);
      expect(find.text('Office stationery'), findsOneWidget);
      expect(find.text('Consulting income'), findsNothing);
      expect(find.text('₹125.50'), findsOneWidget);
      expect(saved, hasLength(2));
      expect(saved.last, containsPair('amount', 125.50));
      expect(saved.last, containsPair('category', 'Hardware Supplies'));
      expect(saved.last, containsPair('payment_method', 'upi'));
      expect(saved.last, containsPair('notes', 'Receipt 42'));
      expect(reportReads, 3);

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pumpAndSettle();
      await tester.pumpWidget(app());
      await tester.pumpAndSettle();
      expect(find.text('Consulting income'), findsOneWidget);
      expect(saved, hasLength(2));
    });

    testWidgets(
      'shows Select an account and blocks requests when no account is selected',
      (tester) async {
        var reportCalls = 0;
        final authNotifier = _TestAuthNotifier(initialLoggedIn: true);
        final accountsNotifier = _TestAccountsNotifier(const [
          AccountModel(
            id: 'loading',
            name: 'User',
            email: '',
            avatarColor: Color(0xFF195BAC),
            isActive: true,
          ),
        ]);

        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              authProvider.overrideWith((_) => authNotifier),
              accountsProvider.overrideWith((_) => accountsNotifier),
              paymentsRepositoryProvider.overrideWithValue(
                _StubPaymentsRepository(
                  onFetchReports: (_) async {
                    reportCalls++;
                    return const PaymentReportSummary(
                      totalInflowPaise: 100,
                      totalOutflowPaise: 100,
                    );
                  },
                ),
              ),
            ],
            child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: TransactionPage()),
          ),
        );
        await tester.pumpAndSettle();

        expect(reportCalls, 0);
        expect(find.text('Select an account'), findsWidgets);
        expect(find.text('Acme Corp'), findsNothing);
        expect(find.text('Zenith Retail'), findsNothing);
        expect(find.text('ACC-DEFL'), findsNothing);
      },
    );

    testWidgets(
      'renders live reports on desktop & mobile without hardcoded values or overflow',
      (tester) async {
        for (final size in const [Size(1280, 800), Size(390, 844)]) {
          tester.view.physicalSize = size;
          tester.view.devicePixelRatio = 1.0;
          addTearDown(() {
            tester.view.resetPhysicalSize();
            tester.view.resetDevicePixelRatio();
          });

          final authNotifier = _TestAuthNotifier();
          final accountsNotifier = _TestAccountsNotifier([
            _makeAccount('alice@bnxmail.com', 'Alice'),
          ]);

          await tester.pumpWidget(
            ProviderScope(
              key: ValueKey(size),
              overrides: [
                authProvider.overrideWith((_) => authNotifier),
                accountsProvider.overrideWith((_) => accountsNotifier),
                paymentsRepositoryProvider.overrideWithValue(
                  _StubPaymentsRepository(
                    onFetchReports: (_) async => const PaymentReportSummary(
                      totalInflowPaise: 5000000,
                      totalOutflowPaise: 2200000,
                    ),
                  ),
                ),
              ],
              child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: TransactionPage()),
            ),
          );
          await tester.pumpAndSettle();

          expect(find.text('TOTAL INFLOW (INCOME)'), findsOneWidget);
          expect(find.text('₹ 50,000'), findsOneWidget);
          expect(find.text('TOTAL OUTFLOW (EXPENSE)'), findsOneWidget);
          expect(find.text('₹ 22,000'), findsOneWidget);
          expect(find.text('AVAILABLE BALANCES'), findsOneWidget);
          expect(find.text('NET CASH BALANCE'), findsOneWidget);
          expect(find.text('Unavailable'), findsWidgets);
          // Never invent 28,000 combined balance or sample rows
          expect(find.text('₹ 28,000'), findsNothing);
          expect(find.text('Acme Corp'), findsNothing);
          expect(
            find.text('Customer Income Records Unavailable'),
            findsOneWidget,
          );

          // Check all 4 tabs render cleanly without overflow
          final payablesTab = find.text('Expenses (Outflow)');
          await tester.ensureVisible(payablesTab);
          await tester.pumpAndSettle();
          await tester.tap(payablesTab);
          await tester.pumpAndSettle();
          expect(
            find.text('Supplier Expense Records Unavailable'),
            findsOneWidget,
          );

          final registersTab = find.text('Bank & Cash Registers');
          await tester.ensureVisible(registersTab);
          await tester.pumpAndSettle();
          await tester.tap(registersTab);
          await tester.pumpAndSettle();
          expect(
            find.text('Bank & Cash Registers Unavailable'),
            findsOneWidget,
          );
          expect(
            find.text('Internal Fund Transfers Unavailable'),
            findsOneWidget,
          );

          final overdueTab = find.text('Overdue Reminders');
          await tester.ensureVisible(overdueTab);
          await tester.pumpAndSettle();
          await tester.tap(overdueTab);
          await tester.pumpAndSettle();
          expect(find.text('Overdue Reminders Unavailable'), findsOneWidget);

          expect(tester.takeException(), isNull);
        }
      },
    );

    testWidgets(
      'distinguishes confirmed zero, null, and error with retry recovery',
      (tester) async {
        var shouldFail = true;
        final authNotifier = _TestAuthNotifier();
        final accountsNotifier = _TestAccountsNotifier([
          _makeAccount('alice@bnxmail.com', 'Alice'),
        ]);

        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              authProvider.overrideWith((_) => authNotifier),
              accountsProvider.overrideWith((_) => accountsNotifier),
              paymentsRepositoryProvider.overrideWithValue(
                _StubPaymentsRepository(
                  onFetchReports: (_) async {
                    if (shouldFail) {
                      throw const PaymentSubmissionException(
                        statusCode: 500,
                        message: 'Reports service unavailable',
                      );
                    }
                    return const PaymentReportSummary(
                      totalInflowPaise: 0,
                      totalOutflowPaise: null,
                    );
                  },
                ),
              ),
            ],
            child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: TransactionPage()),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Failed'), findsNWidgets(4));
        expect(find.text('Reports service unavailable'), findsWidgets);
        expect(find.text('Unable to Load Records'), findsOneWidget);

        shouldFail = false;
        await tester.tap(find.text('Retry').first);
        await tester.pumpAndSettle();

        expect(find.text('₹ 0'), findsOneWidget);
        expect(find.text('Unavailable'), findsWidgets);
      },
    );

    testWidgets(
      'account switch clears previous data immediately and ignores late Account-A response',
      (tester) async {
        final accountACompleter = Completer<PaymentReportSummary>();
        final accountBCompleter = Completer<PaymentReportSummary>();
        final authNotifier = _TestAuthNotifier();
        final accountsNotifier = _TestAccountsNotifier([
          _makeAccount('alice@bnxmail.com', 'Alice', isActive: true),
          _makeAccount('bob@bnxmail.com', 'Bob', isActive: false),
        ]);

        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              authProvider.overrideWith((_) => authNotifier),
              accountsProvider.overrideWith((_) => accountsNotifier),
              paymentsRepositoryProvider.overrideWithValue(
                _StubPaymentsRepository(
                  onFetchReports: (key) {
                    if (key == 'alice@bnxmail.com') {
                      return accountACompleter.future;
                    }
                    return accountBCompleter.future;
                  },
                ),
              ),
            ],
            child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: TransactionPage()),
          ),
        );
        await tester.pump();
        expect(find.text('Loading...'), findsNWidgets(4));

        // Switch to Bob while Alice's request is still pending
        await accountsNotifier.switchAccount('bob@bnxmail.com');
        await tester.pump();

        // Complete Alice's request AFTER switching to Bob
        accountACompleter.complete(
          const PaymentReportSummary(
            totalInflowPaise: 9999900,
            totalOutflowPaise: 8888800,
            receivables: [
              PaymentLedgerRecord(
                id: 'Alice receipt',
                accountKey: 'alice@bnxmail.com',
              ),
            ],
          ),
        );
        await tester.pump();

        // Account A's figures MUST NOT appear under Account B
        expect(find.text('₹ 99,999'), findsNothing);
        expect(find.text('Alice receipt'), findsNothing);
        expect(find.text('Loading...'), findsNWidgets(4));

        // Now complete Bob's request
        accountBCompleter.complete(
          const PaymentReportSummary(
            totalInflowPaise: 120000,
            totalOutflowPaise: 30000,
            receivables: [
              PaymentLedgerRecord(
                id: 'Bob receipt',
                accountKey: 'bob@bnxmail.com',
              ),
            ],
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('₹ 1,200'), findsOneWidget);
        expect(find.text('₹ 300'), findsOneWidget);
        expect(find.text('₹ 99,999'), findsNothing);
        expect(find.text('Bob receipt'), findsOneWidget);
        expect(find.text('Alice receipt'), findsNothing);
      },
    );

    testWidgets(
      'Receive Payment accepts a customer ID when directory lookup is unavailable',
      (tester) async {
        tester.view.physicalSize = const Size(1280, 900);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        ReceivePaymentRequest? submitted;

        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              authProvider.overrideWith((_) => _TestAuthNotifier()),
              accountsProvider.overrideWith(
                (_) => _TestAccountsNotifier([
                  _makeAccount('alice@bnxmail.com', 'Alice'),
                ]),
              ),
              paymentsRepositoryProvider.overrideWithValue(
                _StubPaymentsRepository(
                  onFetchReports: (_) async => const PaymentReportSummary(
                    totalInflowPaise: 0,
                    totalOutflowPaise: 0,
                  ),
                  onReceivePayment: (_, request) async {
                    submitted = request;
                  },
                ),
              ),
            ],
            child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: TransactionPage()),
          ),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.byTooltip('Customer and supplier payments'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Receive payment'));
        await tester.pumpAndSettle();

        final submit = find.text('Finalize Payment Collection');
        await tester.ensureVisible(submit);
        await tester.tap(submit);
        await tester.pumpAndSettle();
        expect(find.text('Enter a valid customer ID.'), findsOneWidget);
        expect(submitted, isNull);

        await tester.enterText(find.byType(TextField).first, '12');
        await tester.enterText(find.byType(TextFormField), '500');
        await tester.ensureVisible(submit);
        await tester.tap(submit);
        await tester.pumpAndSettle();
        expect(submitted?.customerId, 12);
        expect(submitted?.amountPaise, 50000);
      },
    );

    testWidgets(
      'Receive Payment form prevents duplicate submits, keeps values on error, and refreshes active context on success',
      (tester) async {
        tester.view.physicalSize = const Size(1280, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        var inflowPaise = 5000000;
        var submitCompleter = Completer<void>();
        var submitCount = 0;

        final authNotifier = _TestAuthNotifier();
        final accountsNotifier = _TestAccountsNotifier([
          _makeAccount('alice@bnxmail.com', 'Alice'),
        ]);

        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              authProvider.overrideWith((_) => authNotifier),
              accountsProvider.overrideWith((_) => accountsNotifier),
              paymentsRepositoryProvider.overrideWithValue(
                _StubPaymentsRepository(
                  onFetchReports: (_) async => PaymentReportSummary(
                    totalInflowPaise: inflowPaise,
                    totalOutflowPaise: 2200000,
                  ),
                  onFetchCustomers: (key) async => ScopedCapabilityState.loaded(
                    accountKey: key,
                    items: [
                      PaymentPartyOption(
                        id: 12,
                        name: 'Verified Buyer Co',
                        accountKey: key,
                      ),
                    ],
                  ),
                  onReceivePayment: (key, req) async {
                    submitCount++;
                    await submitCompleter.future;
                    inflowPaise += req.amountPaise;
                  },
                ),
              ),
            ],
            child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: TransactionPage()),
          ),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.byTooltip('Customer and supplier payments'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Receive payment'));
        await tester.pumpAndSettle();

        // Select customer
        await tester.tap(find.byType(DropdownButton<int>));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Verified Buyer Co').last);
        await tester.pumpAndSettle();

        // Enter amount 500
        await tester.enterText(find.byType(TextFormField), '500');
        await tester.pump();

        // Tap submit twice while first request is in-flight
        await tester.tap(find.text('Finalize Payment Collection'));
        await tester.pump();
        await tester.tap(find.text('Submitting...'), warnIfMissed: false);
        await tester.pump();
        expect(submitCount, 1);

        // Fail first attempt; values must be preserved
        submitCompleter.completeError(
          const PaymentSubmissionException(
            statusCode: 422,
            message: 'Validation failed',
            fieldErrors: {'amount': 'Limit exceeded'},
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Validation failed'), findsOneWidget);
        expect(find.text('Limit exceeded'), findsOneWidget);
        expect(find.text('500'), findsOneWidget);

        // Retry with valid completion -> refreshes report to ₹ 50,500
        submitCompleter = Completer<void>();
        await tester.tap(find.text('Finalize Payment Collection'));
        await tester.pump();
        submitCompleter.complete();
        await tester.pumpAndSettle();

        expect(find.text('Record Customer Payment'), findsNothing);
        expect(find.text('₹ 50,500'), findsOneWidget);
      },
    );

    testWidgets(
      'Receive Payment closes and ignores refresh if account switches mid-submission',
      (tester) async {
        tester.view.physicalSize = const Size(1280, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        final submitCompleter = Completer<void>();
        var aliceReports = 5000000;
        var bobRefreshCalls = 0;

        final authNotifier = _TestAuthNotifier();
        final accountsNotifier = _TestAccountsNotifier([
          _makeAccount('alice@bnxmail.com', 'Alice', isActive: true),
          _makeAccount('bob@bnxmail.com', 'Bob', isActive: false),
        ]);

        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              authProvider.overrideWith((_) => authNotifier),
              accountsProvider.overrideWith((_) => accountsNotifier),
              paymentsRepositoryProvider.overrideWithValue(
                _StubPaymentsRepository(
                  onFetchReports: (key) async {
                    if (key == 'bob@bnxmail.com') {
                      bobRefreshCalls++;
                      return const PaymentReportSummary(
                        totalInflowPaise: 100000,
                        totalOutflowPaise: 0,
                      );
                    }
                    return PaymentReportSummary(
                      totalInflowPaise: aliceReports,
                      totalOutflowPaise: 0,
                    );
                  },
                  onFetchCustomers: (key) async => ScopedCapabilityState.loaded(
                    accountKey: key,
                    items: [
                      PaymentPartyOption(
                        id: 12,
                        name: 'Alice Customer',
                        accountKey: key,
                      ),
                    ],
                  ),
                  onReceivePayment: (_, req) => submitCompleter.future,
                ),
              ),
            ],
            child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: TransactionPage()),
          ),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.byTooltip('Customer and supplier payments'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Receive payment'));
        await tester.pumpAndSettle();
        await tester.tap(find.byType(DropdownButton<int>));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Alice Customer').last);
        await tester.pumpAndSettle();
        await tester.enterText(find.byType(TextFormField), '500');
        await tester.tap(find.text('Finalize Payment Collection'));
        await tester.pump();

        // Switch account to Bob while Alice's mutation is still in-flight
        await accountsNotifier.switchAccount('bob@bnxmail.com');
        await tester.pumpAndSettle();
        expect(bobRefreshCalls, 1);

        // Alice's mutation completes late -> must NOT trigger an extra refresh on Bob
        aliceReports += 50000;
        submitCompleter.complete();
        await tester.pumpAndSettle();
        expect(bobRefreshCalls, 1);
        expect(find.text('₹ 1,000'), findsOneWidget);
      },
    );

    testWidgets(
      'Pay Supplier form submits verified payload and refreshes reports on success',
      (tester) async {
        tester.view.physicalSize = const Size(1280, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        var outflowPaise = 2200000;
        PaySupplierRequest? capturedRequest;

        final authNotifier = _TestAuthNotifier();
        final accountsNotifier = _TestAccountsNotifier([
          _makeAccount('alice@bnxmail.com', 'Alice'),
        ]);

        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              authProvider.overrideWith((_) => authNotifier),
              accountsProvider.overrideWith((_) => accountsNotifier),
              paymentsRepositoryProvider.overrideWithValue(
                _StubPaymentsRepository(
                  onFetchReports: (_) async => PaymentReportSummary(
                    totalInflowPaise: 5000000,
                    totalOutflowPaise: outflowPaise,
                  ),
                  onFetchSuppliers: (key) async => ScopedCapabilityState.loaded(
                    accountKey: key,
                    items: [
                      PaymentPartyOption(
                        id: 5,
                        name: 'Verified Supplier Ltd',
                        accountKey: key,
                      ),
                    ],
                  ),
                  onPaySupplier: (key, req) async {
                    capturedRequest = req;
                    outflowPaise += req.amountPaise;
                  },
                ),
              ),
            ],
            child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: TransactionPage()),
          ),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.byTooltip('Customer and supplier payments'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Pay supplier'));
        await tester.pumpAndSettle();

        await tester.tap(find.byType(DropdownButton<int>));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Verified Supplier Ltd').last);
        await tester.pumpAndSettle();

        await tester.enterText(find.byType(TextFormField), '1000');
        await tester.tap(find.text('Disburse Supplier Funds'));
        await tester.pumpAndSettle();

        expect(capturedRequest, isNotNull);
        expect(capturedRequest!.supplierId, 5);
        expect(capturedRequest!.amountPaise, 100000);
        expect(capturedRequest!.paymentMode, 'Bank Transfer');
        expect(find.text('Record Supplier Disbursement'), findsNothing);
        expect(find.text('₹ 23,000'), findsOneWidget);
      },
    );

    testWidgets(
      'Receive Payment sheet remains usable on 360px mobile with keyboard open',
      (tester) async {
        tester.view.physicalSize = const Size(360, 780);
        tester.view.devicePixelRatio = 1.0;
        tester.view.viewInsets = const FakeViewPadding(bottom: 260);
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
          tester.view.resetViewInsets();
        });

        final authNotifier = _TestAuthNotifier();
        final accountsNotifier = _TestAccountsNotifier([
          _makeAccount('alice@bnxmail.com', 'Alice'),
        ]);

        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              authProvider.overrideWith((_) => authNotifier),
              accountsProvider.overrideWith((_) => accountsNotifier),
              paymentsRepositoryProvider.overrideWithValue(
                const _StubPaymentsRepository(),
              ),
            ],
            child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: TransactionPage()),
          ),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.byTooltip('Customer and supplier payments'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Receive payment'));
        await tester.pumpAndSettle();

        expect(find.text('Record Customer Payment'), findsOneWidget);
        expect(find.text('Finalize Payment Collection'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  });
}