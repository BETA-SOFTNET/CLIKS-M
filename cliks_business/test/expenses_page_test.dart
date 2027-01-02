import 'dart:convert';
import 'package:clicks_business_frontend/l10n/app_localizations.dart';

import 'package:clicks_business_frontend/data/expense_provider.dart';
import 'package:clicks_business_frontend/core/network/api_client.dart';
import 'package:clicks_business_frontend/features/billing/pages/expenses_page.dart';
import 'package:clicks_business_frontend/widgets/modals/add_transaction_modal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

void main() {
  setUp(() {
    ApiClient.setCliksPaymentsBaseUrl('https://api.cliksbusiness.com/api/v1');
    addTearDown(() => ApiClient.setCliksPaymentsBaseUrl(null));
  });

  ProviderContainer createContainer({
    Map<String, Map<String, dynamic>>? initialRecords,
    List<String>? requests,
  }) {
    final records = {...?initialRecords};
    final client = MockClient((request) async {
      expect(request.url.origin, 'https://api.cliksbusiness.com');
      expect(request.headers['authorization'], 'Bearer test-token');
      expect(request.headers['content-type'], 'application/json');
      final path = request.url.path;
      requests?.add('${request.method} $path');
      final id = request.url.pathSegments.last;
      switch (request.method) {
        case 'GET':
          expect(path, '/api/v1/expenses');
          return http.Response(
            jsonEncode({'success': true, 'data': records.values.toList()}),
            200,
          );
        case 'POST':
        case 'PUT':
          final recordId = request.method == 'POST' ? '11' : id;
          final body = jsonDecode(request.body) as Map<String, dynamic>;
          expect(
            body.keys,
            unorderedEquals([
              'amount',
              'category',
              'date',
              'payment_mode',
              'notes',
            ]),
          );
          expect(body['date'], matches(RegExp(r'^\d{4}-\d{2}-\d{2}$')));
          if (request.method == 'PUT') expect(records, contains(recordId));
          records[recordId] = {'id': int.parse(recordId), ...body};
          return http.Response(
            jsonEncode({
              'success': true,
              'data': {'id': int.parse(recordId), 'amount': body['amount']},
            }),
            200,
          );
        case 'DELETE':
          expect(path, '/api/v1/expenses/$id');
          expect(records.remove(id), isNotNull);
          return http.Response('{"success":true}', 200);
        default:
          throw UnsupportedError(request.method);
      }
    });
    final container = ProviderContainer(
      overrides: [
        expenseRepositoryProvider.overrideWithValue(
          ExpenseRepository(
            httpClient: client,
            tokenReader: () async => 'test-token',
          ),
        ),
      ],
    );
    addTearDown(container.dispose);
    addTearDown(client.close);
    return container;
  }

  group('ExpensesPage & Add Expense Modal Tests', () {
    Future<void> pumpExpenses(
      WidgetTester tester, {
      required Size size,
      ProviderContainer? container,
    }) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      const app = MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: ExpensesPage());
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container ?? createContainer(),
          child: app,
        ),
      );
      await tester.pumpAndSettle();
    }

    testWidgets('loads expenses and renders the empty state and KPI cards', (
      tester,
    ) async {
      final requests = <String>[];
      await pumpExpenses(
        tester,
        size: const Size(1440, 900),
        container: createContainer(requests: requests),
      );

      expect(find.text('Expenses'), findsOneWidget);
      expect(
        find.text('Monitor and control your spending habits'),
        findsOneWidget,
      );
      expect(find.text('Add Expense'), findsOneWidget);

      expect(find.text('Total Spend'), findsOneWidget);
      expect(find.text('Updated live'), findsOneWidget);
      expect(find.text('Daily Average'), findsOneWidget);
      expect(find.text('Per day analysis'), findsOneWidget);
      expect(find.text('Total Transactions'), findsOneWidget);
      expect(find.text('Across 0 categories'), findsOneWidget);
      expect(find.text('₹0'), findsNWidgets(2));
      expect(find.text('0'), findsOneWidget);

      expect(find.text('Search expenses...'), findsOneWidget);
      expect(find.text('All categories'), findsOneWidget);
      expect(find.text('All dates'), findsOneWidget);

      expect(find.text('DESCRIPTION'), findsOneWidget);
      expect(find.text('CATEGORY'), findsOneWidget);
      expect(find.text('DATE'), findsOneWidget);
      expect(find.text('METHOD'), findsOneWidget);
      expect(find.text('AMOUNT'), findsOneWidget);
      expect(find.text('ACTION'), findsOneWidget);
      expect(find.text('No expenses found.'), findsOneWidget);
      expect(requests, ['GET /api/v1/expenses']);
    });

    testWidgets(
      'creates and edits an expense using the server ID and refreshes the table',
      (tester) async {
        final requests = <String>[];
        await pumpExpenses(
          tester,
          size: const Size(1440, 900),
          container: createContainer(requests: requests),
        );

        await tester.tap(find.text('Add Expense'));
        await tester.pumpAndSettle();

        expect(find.byType(AddTransactionModal), findsOneWidget);
        expect(find.text('Description / Notes (Optional)'), findsOneWidget);
        expect(find.text('Save Expense Entry'), findsOneWidget);

        final textFields = find.descendant(
          of: find.byType(AddTransactionModal),
          matching: find.byType(TextField),
        );
        await tester.enterText(textFields.at(0), 'Office Coffee & Pantry');
        await tester.enterText(textFields.at(1), '2400');
        await tester.pumpAndSettle();

        await tester.tap(find.text('Save Expense Entry'));
        await tester.pumpAndSettle();

        expect(find.byType(AddTransactionModal), findsNothing);
        expect(find.text('No expenses found.'), findsNothing);
        expect(find.text('Office Coffee & Pantry'), findsOneWidget);
        expect(find.text('Office Rent'), findsOneWidget);
        expect(find.text('UPI'), findsOneWidget);
        expect(find.text('₹2,400'), findsWidgets);
        expect(find.text('Across 1 categories'), findsOneWidget);

        await tester.tap(find.byTooltip('Edit expense'));
        await tester.pumpAndSettle();
        expect(find.text('Edit Expense'), findsOneWidget);
        expect(find.text('Office Coffee & Pantry'), findsNWidgets(2));
        await tester.enterText(textFields.at(0), 'Pantry supplies');
        await tester.tap(find.text('Save Expense Entry'));
        await tester.pumpAndSettle();
        expect(find.text('Pantry supplies'), findsOneWidget);
        expect(requests, [
          'GET /api/v1/expenses',
          'POST /api/v1/expenses',
          'GET /api/v1/expenses',
          'PUT /api/v1/expenses/11',
          'GET /api/v1/expenses',
        ]);
      },
    );

    testWidgets(
      'supports search, category/date filters, daily average across days, and delete row',
      (tester) async {
        final today = DateTime.now();
        final threeDaysAgo = today.subtract(const Duration(days: 3));
        final requests = <String>[];
        final container = createContainer(
          requests: requests,
          initialRecords: {
            '1': {
              'id': 1,
              'notes': 'Printer Toner Cartridge',
              'amount': 3000,
              'category': 'Hardware Supplies',
              'date': today.toIso8601String().split('T').first,
              'payment_mode': 'UPI',
            },
            '2': {
              'id': 2,
              'notes': 'Airport Cab',
              'amount': 1000,
              'category': 'Travel',
              'date': threeDaysAgo.toIso8601String().split('T').first,
              'payment_mode': 'Card',
            },
          },
        );

        await pumpExpenses(
          tester,
          size: const Size(1440, 900),
          container: container,
        );

        // Total = 4,000 across 2 distinct days -> Daily Average = 2,000
        expect(find.text('₹4,000'), findsOneWidget);
        expect(find.text('₹2,000'), findsOneWidget);
        expect(find.text('2'), findsOneWidget);
        expect(find.text('Across 2 categories'), findsOneWidget);

        // Search filter
        await tester.enterText(find.byType(TextField).first, 'Printer');
        await tester.pumpAndSettle();
        expect(find.text('Printer Toner Cartridge'), findsOneWidget);
        expect(find.text('Airport Cab'), findsNothing);

        // Clear search
        await tester.enterText(find.byType(TextField).first, '');
        await tester.pumpAndSettle();
        expect(find.text('Airport Cab'), findsOneWidget);

        // Date filter: Today
        await tester.tap(find.text('All dates'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Today').last);
        await tester.pumpAndSettle();
        expect(find.text('Printer Toner Cartridge'), findsOneWidget);
        expect(find.text('Airport Cab'), findsNothing);

        // Reset date filter & test category filter
        await tester.tap(find.text('Today'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('All dates').last);
        await tester.pumpAndSettle();

        await tester.tap(find.text('All categories'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Travel').last);
        await tester.pumpAndSettle();
        expect(find.text('Airport Cab'), findsOneWidget);
        expect(find.text('Printer Toner Cartridge'), findsNothing);

        // Delete remaining visible item
        await tester.tap(find.byIcon(LucideIcons.trash2).first);
        await tester.pumpAndSettle();
        expect(find.text('No expenses found.'), findsOneWidget);
        expect(container.read(expenseEntriesProvider).requireValue.length, 1);
        expect(requests, [
          'GET /api/v1/expenses',
          'DELETE /api/v1/expenses/2',
          'GET /api/v1/expenses',
        ]);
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
          await pumpExpenses(tester, size: size);
          await tester.ensureVisible(find.text('No expenses found.'));
          await tester.pumpAndSettle();
          expect(find.text('Expenses'), findsOneWidget);
        },
      );
    }
  });

  group('Fixed Expense Repository End-to-End Tests', () {
    test(
      'parses live GET /expenses (id:97, id:96) and merges Fixed Expense schedule from /transactions',
      () async {
        final client = MockClient((request) async {
          if (request.url.path == '/api/v1/expenses') {
            return http.Response(
              jsonEncode({
                'success': true,
                'data': [
                  {
                    'id': 97,
                    'user_id': 61,
                    'account_id': null,
                    'category': null,
                    'amount': '9000',
                    'description': 'renttt',
                    'date': null,
                    'is_recurring': 0,
                    'notes': null,
                    'created_at': '2026-12-28T08:41:28.023Z',
                    'updated_at': '2026-12-28T08:41:28.023Z',
                    'expense_number': 'EXP-2026-023',
                    'expense_date': '2026-12-28',
                    'expense_status': 'paid',
                    'category_name': 'Travel',
                    'subcategory': 'renttt',
                    'payee_name': 'renttt',
                    'expense_amount': '9000',
                    'payment_mode': 'Bank Transfer',
                    'transaction_reference': 'optionall',
                    'recurring_type': null,
                    'time': null,
                  },
                  {
                    'id': 96,
                    'user_id': 61,
                    'account_id': null,
                    'category': null,
                    'amount': '5000',
                    'description': 'house rent',
                    'date': null,
                    'is_recurring': 0,
                    'notes': null,
                    'created_at': '2026-12-28T08:37:14.432Z',
                    'updated_at': '2026-12-28T08:37:14.432Z',
                    'expense_number': 'EXP-2026-432',
                    'expense_date': '2026-12-28',
                    'expense_status': 'paid',
                    'category_name': 'Travel',
                    'subcategory': 'house rent',
                    'payee_name': 'house rent',
                    'expense_amount': '5000',
                    'payment_mode': 'Bank Transfer',
                    'transaction_reference': 'optinal',
                    'recurring_type': null,
                    'time': null,
                  },
                ],
                'message': 'Expenses retrieved successfully',
              }),
              200,
            );
          }
          if (request.url.path == '/api/v1/transactions') {
            return http.Response(
              jsonEncode({
                'success': true,
                'data': [
                  {
                    'id': 501,
                    'type': 'Expense',
                    'title': 'renttt',
                    'description': 'renttt',
                    'amount': '9000',
                    'date': '2026-12-28',
                    'category': 'Travel',
                    'schedule': 'Monthly',
                    'frequency': 'monthly',
                    'recurring': true,
                    'time': '02:10 pm',
                  },
                ],
              }),
              200,
            );
          }
          return http.Response('{"success":true,"data":[]}', 200);
        });
        addTearDown(client.close);

        final repo = ExpenseRepository(
          accountKey: 'user@bnxmail.com',
          httpClient: client,
          tokenReader: () async => 'test-token',
        );

        final list = await repo.list();
        expect(list.length, 2);

        final renttt = list.firstWhere((e) => e.id == '97');
        expect(renttt.amount, 9000.0);
        expect(renttt.category, 'Travel');
        expect(renttt.payeeName, 'renttt');
        expect(renttt.paymentMode, 'Bank Transfer');
        expect(renttt.date, DateTime(2026, 12, 28));
        expect(renttt.hasMissingDetails, isFalse);
        expect(renttt.isRecurring, isTrue);
        expect(renttt.schedule, 'Monthly');
        expect(renttt.recurringType, 'monthly');
        expect(renttt.time, '02:10 pm');

        final houseRent = list.firstWhere((e) => e.id == '96');
        expect(houseRent.amount, 5000.0);
        expect(houseRent.category, 'Travel');
        expect(houseRent.hasMissingDetails, isFalse);
      },
    );

    test(
      'Fixed Expense save() mirrors schedule, recurring, and time to /transactions',
      () async {
        final capturedBodies = <String, Map<String, dynamic>>{};
        final client = MockClient((request) async {
          capturedBodies[request.url.path] =
              jsonDecode(request.body) as Map<String, dynamic>;
          if (request.url.path == '/api/v1/expenses') {
            return http.Response(
              jsonEncode({
                'success': true,
                'data': {
                  'id': 98,
                  'amount': '9000',
                  'expense_date': '2026-12-28',
                  'category_name': 'Travel',
                  'payment_mode': 'Bank Transfer',
                  'is_recurring': 0,
                  'recurring_type': null,
                },
              }),
              201,
            );
          }
          return http.Response('{"success":true,"data":{"id":601}}', 201);
        });
        addTearDown(client.close);

        final repo = ExpenseRepository(
          accountKey: 'user@bnxmail.com',
          httpClient: client,
          tokenReader: () async => 'test-token',
        );

        final saved = await repo.save(
          category: 'Travel',
          amount: 9000,
          date: DateTime(2026, 12, 28),
          paymentMode: 'Bank Transfer',
          notes: '[Fixed] renttt',
          description: 'renttt',
          payeeName: 'renttt',
          subcategory: 'renttt',
          isRecurring: true,
          recurringType: 'Monthly',
          time: '02:10 pm',
          expenseStatus: 'paid',
        );

        expect(saved, isNotNull);
        expect(saved!.id, '98');
        expect(saved.isRecurring, isTrue);
        expect(saved.schedule, 'Monthly');
        expect(saved.recurringType, 'Monthly');
        expect(saved.time, '02:10 pm');

        final txBody = capturedBodies['/api/v1/transactions'];
        expect(txBody, isNotNull);
        expect(txBody!['schedule'], 'Monthly');
        expect(txBody['frequency'], 'monthly');
        expect(txBody['recurring'], isTrue);
        expect(txBody['is_recurring'], isTrue);
        expect(txBody['time'], '02:10 pm');
      },
    );

    test(
      'parses live Additional Expense (id:98) and save() mirrors additional/one-time to /transactions',
      () async {
        final capturedBodies = <String, Map<String, dynamic>>{};
        final client = MockClient((request) async {
          if (request.method == 'POST') {
            capturedBodies[request.url.path] =
                jsonDecode(request.body) as Map<String, dynamic>;
            if (request.url.path == '/api/v1/expenses') {
              return http.Response(
                jsonEncode({
                  'success': true,
                  'data': {
                    'id': 98,
                    'user_id': 61,
                    'account_id': null,
                    'category': null,
                    'amount': '8000',
                    'description': 'house rent',
                    'date': null,
                    'is_recurring': 0,
                    'notes': null,
                    'expense_number': 'EXP-2026-192',
                    'expense_date': '2026-12-28',
                    'expense_status': 'paid',
                    'category_name': 'Travel',
                    'subcategory': 'house rent',
                    'payee_name': 'house rent',
                    'expense_amount': '8000',
                    'payment_mode': 'Bank Transfer',
                    'transaction_reference': 'optinal daa',
                    'recurring_type': null,
                    'time': null,
                  },
                }),
                201,
              );
            }
            return http.Response('{"success":true,"data":{"id":602}}', 201);
          }
          if (request.url.path == '/api/v1/expenses') {
            return http.Response(
              jsonEncode({
                'success': true,
                'data': [
                  {
                    'id': 98,
                    'amount': '8000',
                    'description': 'house rent',
                    'is_recurring': 0,
                    'notes': null,
                    'expense_date': '2026-12-28',
                    'expense_status': 'paid',
                    'category_name': 'Travel',
                    'payee_name': 'house rent',
                    'payment_mode': 'Bank Transfer',
                    'transaction_reference': 'optinal daa',
                    'recurring_type': null,
                    'time': null,
                  },
                ],
              }),
              200,
            );
          }
          if (request.url.path == '/api/v1/transactions') {
            return http.Response(
              jsonEncode({
                'success': true,
                'data': [
                  {
                    'id': 602,
                    'type': 'Expense',
                    'title': 'house rent',
                    'description': 'house rent',
                    'amount': '8000',
                    'date': '2026-12-28',
                    'category': 'Travel',
                    'schedule': 'additional',
                    'frequency': 'additional',
                    'recurring': false,
                    'time': '02:16 pm',
                  },
                ],
              }),
              200,
            );
          }
          return http.Response('{"success":true,"data":[]}', 200);
        });
        addTearDown(client.close);

        final repo = ExpenseRepository(
          accountKey: 'user@bnxmail.com',
          httpClient: client,
          tokenReader: () async => 'test-token',
        );

        final saved = await repo.save(
          category: 'Travel',
          amount: 8000,
          date: DateTime(2026, 12, 28),
          paymentMode: 'Bank Transfer',
          notes: '[Add] house rent',
          description: 'house rent',
          payeeName: 'house rent',
          subcategory: 'house rent',
          isRecurring: false,
          recurringType: 'additional',
          time: '02:16 pm',
          expenseStatus: 'paid',
        );

        expect(saved, isNotNull);
        expect(saved!.id, '98');
        expect(saved.amount, 8000.0);
        expect(saved.category, 'Travel');
        expect(saved.isRecurring, isFalse);
        expect(saved.recurringType, 'additional');
        expect(saved.time, '02:16 pm');

        final txBody = capturedBodies['/api/v1/transactions'];
        expect(txBody, isNotNull);
        expect(txBody!['schedule'], 'additional');
        expect(txBody['recurring'], isFalse);
        expect(txBody['time'], '02:16 pm');

        final listed = await repo.list();
        expect(listed.length, 1);
        expect(listed.first.id, '98');
        expect(listed.first.isRecurring, isFalse);
        expect(listed.first.recurringType, 'additional');
        expect(listed.first.schedule, 'additional');
        expect(listed.first.time, '02:16 pm');
      },
    );

    test(
      'parses live Fixed Expense POST /expenses (id:99, Food, 6000) and forwards account_id when selected',
      () async {
        final capturedBodies = <String, Map<String, dynamic>>{};
        final client = MockClient((request) async {
          capturedBodies[request.url.path] =
              jsonDecode(request.body) as Map<String, dynamic>;
          if (request.url.path == '/api/v1/expenses') {
            return http.Response(
              jsonEncode({
                'success': true,
                'data': {
                  'id': 99,
                  'user_id': 61,
                  'account_id': null,
                  'category': null,
                  'amount': '6000',
                  'description': 'house rent',
                  'date': null,
                  'is_recurring': 0,
                  'notes': null,
                  'created_at': '2026-12-28T08:52:42.577Z',
                  'updated_at': '2026-12-28T08:52:42.577Z',
                  'expense_number': 'EXP-2026-577',
                  'expense_date': '2026-12-28',
                  'expense_status': 'paid',
                  'category_name': 'Food',
                  'subcategory': 'house rent',
                  'payee_name': 'house rent',
                  'expense_amount': '6000',
                  'payment_mode': 'Bank Transfer',
                  'transaction_reference': 'optinaldaa',
                  'recurring_type': null,
                  'time': null,
                },
                'message': 'Expense recorded successfully',
              }),
              201,
            );
          }
          return http.Response('{"success":true,"data":{"id":603}}', 201);
        });
        addTearDown(client.close);

        final repo = ExpenseRepository(
          accountKey: 'user@bnxmail.com',
          httpClient: client,
          tokenReader: () async => 'test-token',
        );

        final saved = await repo.save(
          category: 'Food',
          amount: 6000,
          date: DateTime(2026, 12, 28),
          paymentMode: 'Bank Transfer',
          notes: 'optinaldaa',
          description: 'house rent',
          payeeName: 'house rent',
          subcategory: 'house rent',
          accountId: '42',
          isRecurring: true,
          recurringType: 'Monthly',
          time: '02:25 pm',
          transactionReference: 'optinaldaa',
          expenseStatus: 'paid',
        );

        expect(saved, isNotNull);
        expect(saved!.id, '99');
        expect(saved.amount, 6000.0);
        expect(saved.category, 'Food');
        expect(saved.payeeName, 'house rent');
        expect(saved.transactionReference, 'optinaldaa');
        expect(saved.accountId, '42');
        expect(saved.isRecurring, isTrue);
        expect(saved.schedule, 'Monthly');

        final expBody = capturedBodies['/api/v1/expenses']!;
        expect(expBody['amount'], 6000);
        expect(expBody['category'], 'Food');
        expect(expBody['category_name'], 'Food');
        expect(expBody['description'], 'house rent');
        expect(expBody['name'], 'house rent');
        expect(expBody['title'], 'house rent');
        expect(expBody['payee_name'], 'house rent');
        expect(expBody['subcategory'], 'house rent');
        expect(expBody['payment_mode'], 'Bank Transfer');
        expect(expBody['payment_method'], 'Bank Transfer');
        expect(expBody['transaction_reference'], 'optinaldaa');
        expect(expBody['account_id'], 42);
      },
    );
  });
}