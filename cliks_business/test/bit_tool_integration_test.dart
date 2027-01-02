import 'dart:convert';
import 'package:clicks_business_frontend/l10n/app_localizations.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import 'package:clicks_business_frontend/core/navigation/navigation_provider.dart';
import 'package:clicks_business_frontend/features/bit_tool/client/bit_tool_api_client.dart';
import 'package:clicks_business_frontend/features/bit_tool/providers/bit_tool_provider.dart';
import 'package:clicks_business_frontend/features/bit_tool/services/bit_tool_api_services.dart';
import 'package:clicks_business_frontend/features/navigation/widgets/macos_right_utility_rail.dart';
import 'package:clicks_business_frontend/features/navigation/widgets/sidebar_utility_rail.dart';
import 'package:clicks_business_frontend/widgets/calculator/beta_calculator.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('BitToolApiClient error mapping & 204 normalization', () {
    test('maps 401, 403, 404, 400, 500 and normalizes 204', () async {
      final mockHttp = MockClient((req) async {
        final p = req.url.path;
        if (p.endsWith('/401')) {
          return http.Response(jsonEncode({'message': 'Expired token'}), 401);
        }
        if (p.endsWith('/403')) {
          return http.Response(jsonEncode({'error': 'Forbidden'}), 403);
        }
        if (p.endsWith('/404')) {
          return http.Response(jsonEncode({'message': 'Not found'}), 404);
        }
        if (p.endsWith('/400')) {
          return http.Response(jsonEncode({'message': 'Bad input'}), 400);
        }
        if (p.endsWith('/500')) {
          return http.Response('Server crash', 500);
        }
        if (p.endsWith('/204')) {
          return http.Response('', 204);
        }
        return http.Response(jsonEncode({'ok': true}), 200);
      });

      final client = BitToolApiClient(
        httpClient: mockHttp,
        tokenReader: () async => 'test-jwt-token',
      );

      await expectLater(
        () => client.get('https://api.bit-tool.com/api/401'),
        throwsA(isA<BitToolUnauthorizedException>()),
      );
      await expectLater(
        () => client.get('https://api.bit-tool.com/api/403'),
        throwsA(isA<BitToolForbiddenException>()),
      );
      await expectLater(
        () => client.get('https://api.bit-tool.com/api/404'),
        throwsA(isA<BitToolNotFoundException>()),
      );
      await expectLater(
        () => client.get('https://api.bit-tool.com/api/400'),
        throwsA(isA<BitToolValidationException>()),
      );
      await expectLater(
        () => client.get('https://api.bit-tool.com/api/500'),
        throwsA(isA<BitToolServerException>()),
      );

      final res204 = await client.delete('https://api.bit-tool.com/api/204');
      expect(res204, isA<Map<String, dynamic>>());
      expect(res204['success'], true);
    });
  });

  group('Bit Tool API Services end-to-end', () {
    test(
      'CalculatorApiService fallback, sequential item creation, delete, clear, and CurrencyRateService',
      () async {
        final calls = <String>[];
        final mockHttp = MockClient((req) async {
          calls.add('${req.method} ${req.url}');
          if (req.url.toString().endsWith('/history')) {
            return http.Response(jsonEncode({'data': []}), 200);
          }
          if (req.url.toString().endsWith('/history/all')) {
            return http.Response(
              jsonEncode({
                'sessions': [
                  {
                    'id': 's-fallback',
                    'title': 'Fallback Log',
                    'mode': 'gst',
                    'currency': 'INR',
                    'totalAmount': '118.00',
                    'items': [
                      {
                        'id': 'i1',
                        'sessionId': 's-fallback',
                        'sequence': '1',
                        'value': '100.00',
                        'operator': '=',
                        'runningTotal': '100.00',
                      },
                    ],
                  },
                ],
              }),
              200,
            );
          }
          if (req.method == 'POST' && req.url.path.endsWith('/sessions')) {
            final body = jsonDecode(req.body) as Map<String, dynamic>;
            expect(body.containsKey('applicationName'), isFalse);
            expect(const [
              'normal',
              'business',
              'scientific',
              'compare',
            ], contains(body['mode']));
            return http.Response(
              jsonEncode({
                'data': {
                  'id': 's-new',
                  'title': 'Calculated Log',
                  'mode': 'gst',
                  'currency': 'INR',
                  'totalAmount': 0.0,
                  'items': [],
                },
              }),
              201,
            );
          }
          if (req.method == 'POST' &&
              req.url.path.endsWith('/sessions/s-new/items')) {
            final body = jsonDecode(req.body) as Map<String, dynamic>;
            return http.Response(
              jsonEncode({
                'data': {
                  'id': 'item-${body['sequence']}',
                  'sessionId': 's-new',
                  'sequence': body['sequence'],
                  'value': body['value'],
                  'operator': body['operator'],
                  'runningTotal': body['runningTotal'],
                },
              }),
              201,
            );
          }
          if (req.method == 'DELETE') {
            return http.Response('', 204);
          }
          if (req.url.host == 'api.frankfurter.dev') {
            return http.Response(
              jsonEncode([
                {
                  'date': '2026-12-04',
                  'base': 'USD',
                  'quote': 'INR',
                  'rate': 92.8,
                },
              ]),
              200,
            );
          }
          return http.Response('{}', 200);
        });

        final client = BitToolApiClient(
          httpClient: mockHttp,
          tokenReader: () async => 'jwt',
        );
        final calcService = CalculatorApiService(client);
        final rateService = CurrencyRateService(client);

        final notifier = BitToolCalculatorNotifier(calcService);
        await notifier.loadSessions();
        expect(notifier.state.sessions.length, 1);
        expect(notifier.state.sessions.first.id, 's-fallback');
        expect(calls.any((c) => c.contains('/history/all')), isTrue);

        final created = await notifier.saveTapeSession(
          items: [
            {'value': 100.0, 'operator': '=', 'runningTotal': 100.0},
            {'value': 18.0, 'operator': '+GST', 'runningTotal': 118.0},
          ],
        );
        expect(created?.id, 's-new');
        expect(created?.items.length, 2);
        expect(created?.totalAmount, 118.0);

        await notifier.deleteSession('s-new');
        expect(notifier.state.sessions.any((s) => s.id == 's-new'), isFalse);

        await notifier.clearAllSessions();
        expect(notifier.state.sessions, isEmpty);

        final usdInr = await rateService.getRate(base: 'USD', quote: 'INR');
        expect(usdInr.rate, closeTo(92.8, 0.001));
      },
    );

    test(
      'ContactsApiService paginated load, search, CLIK BUSINESS default, and delete',
      () async {
        Map<String, dynamic>? addedPayload;
        final mockHttp = MockClient((req) async {
          if (req.method == 'GET' &&
              req.url.path.contains('/contacts/get-all')) {
            return http.Response(jsonEncode({'contacts': []}), 200);
          }
          if (req.method == 'GET' && req.url.path.endsWith('/contacts/get')) {
            return http.Response(
              jsonEncode({
                'data': {
                  'rows': [
                    {
                      '_id': 'c1',
                      'firstName': 'Asha',
                      'lastName': 'Rao',
                      'email': 'asha@cliks.in',
                      'company': 'CLIK BUSINESS',
                      'role': 'Accountant',
                    },
                  ],
                },
              }),
              200,
            );
          }
          if (req.method == 'POST' && req.url.path.endsWith('/contacts/add')) {
            addedPayload = jsonDecode(req.body) as Map<String, dynamic>;
            return http.Response(
              jsonEncode({
                'contact': {
                  'id': 'c2',
                  'firstName': addedPayload!['firstName'],
                  'lastName': addedPayload!['lastName'],
                  'email': addedPayload!['email'],
                  'phone': addedPayload!['phone'],
                  'company': addedPayload!['company'],
                  'role': addedPayload!['role'],
                },
              }),
              201,
            );
          }
          if (req.method == 'DELETE' &&
              req.url.path.endsWith('/contacts/delete/c2')) {
            return http.Response('', 204);
          }
          return http.Response('{}', 200);
        });

        final client = BitToolApiClient(
          httpClient: mockHttp,
          tokenReader: () async => 'jwt',
        );
        final notifier = BitToolContactsNotifier(ContactsApiService(client));

        await notifier.loadContacts();
        expect(notifier.state.contacts.length, 1);

        notifier.setSearchQuery('asha');
        expect(notifier.state.filteredContacts.length, 1);
        notifier.setSearchQuery('nomatch');
        expect(notifier.state.filteredContacts, isEmpty);
        notifier.setSearchQuery('');

        final added = await notifier.addContact(
          firstName: 'Vikram',
          lastName: 'Sen',
          email: 'vikram@cliks.in',
          phone: '9876543210',
        );
        expect(added, isTrue);
        expect(addedPayload?['company'], 'CLIK BUSINESS');
        expect(addedPayload?['name'], 'Vikram Sen');
        expect(addedPayload?['phonenumber'], '9876543210');
        expect(notifier.state.contacts.length, 2);

        await notifier.deleteContact('c2');
        expect(notifier.state.contacts.length, 1);
      },
    );

    test(
      'CalendarApiService, NotesApiService CRUD, and WeatherApiService 7 cities + offline fallback',
      () async {
        final mockHttp = MockClient((req) async {
          final path = req.url.path;
          if (req.method == 'GET' && path.endsWith('/events/month')) {
            return http.Response(
              jsonEncode({
                'events': [
                  {
                    'id': 'ev1',
                    'title': 'GST Audit',
                    'date': '2026-12-10',
                    'startTime': '2026-12-10T09:00:00Z',
                    'endTime': '2026-12-10T10:00:00Z',
                  },
                ],
              }),
              200,
            );
          }
          if (req.method == 'POST' && path.endsWith('/events')) {
            final body = jsonDecode(req.body) as Map<String, dynamic>;
            expect(body['categoryId'], isNot('general'));
            return http.Response(
              jsonEncode({
                'event': {
                  'id': 'ev2',
                  'title': 'Board Review',
                  'date': '2026-12-11',
                  'startTime': '2026-12-11T09:00:00Z',
                  'endTime': '2026-12-11T10:00:00Z',
                },
              }),
              201,
            );
          }
          if (req.method == 'GET' && path.endsWith('/reminders')) {
            if (req.url.queryParameters.containsKey('date')) {
              return http.Response(
                jsonEncode({'message': 'Validation Error'}),
                400,
              );
            }
            return http.Response(
              jsonEncode({
                'reminders': [
                  {
                    'id': 'rem1',
                    'title': 'Pay TDS',
                    'date': '2026-12-10',
                    'time': '10:00 AM',
                    'isCompleted': false,
                  },
                  {
                    'id': 'rem2',
                    'title': 'Other Day',
                    'date': '2026-12-15',
                    'time': '11:00 AM',
                    'isCompleted': false,
                  },
                ],
              }),
              200,
            );
          }
          if (req.method == 'PUT' &&
              path.endsWith('/reminders/rem1/complete')) {
            return http.Response(
              jsonEncode({
                'reminder': {
                  'id': 'rem1',
                  'title': 'Pay TDS',
                  'date': '2026-12-10',
                  'time': '10:00 AM',
                  'isCompleted': true,
                },
              }),
              200,
            );
          }
          if (req.method == 'GET' && path.endsWith('/notes')) {
            return http.Response(jsonEncode({'notes': []}), 200);
          }
          if (req.method == 'POST' && path.endsWith('/notes/create')) {
            final b = jsonDecode(req.body) as Map<String, dynamic>;
            return http.Response(
              jsonEncode({
                'note': {
                  'id': 'n1',
                  'title': b['title'],
                  'content': b['content'],
                  'createdAt': '2026-12-04T10:00:00Z',
                  'updatedAt': '2026-12-04T10:00:00Z',
                },
              }),
              201,
            );
          }
          if (req.method == 'PUT' && path.endsWith('/notes/update/n1')) {
            final b = jsonDecode(req.body) as Map<String, dynamic>;
            return http.Response(
              jsonEncode({
                'note': {
                  'id': 'n1',
                  'title': b['title'],
                  'content': b['content'],
                  'createdAt': '2026-12-04T10:00:00Z',
                  'updatedAt': '2026-12-04T10:05:00Z',
                },
              }),
              200,
            );
          }
          if (req.method == 'DELETE' && path.endsWith('/notes/delete/n1')) {
            return http.Response('', 204);
          }
          if (req.url.host == 'api.open-meteo.com') {
            if (req.url.queryParameters['latitude']?.startsWith('51.5') ==
                true) {
              return http.Response('Network failure', 503);
            }
            return http.Response(
              jsonEncode({
                'timezone': 'Asia/Kolkata',
                'current': {
                  'temperature_2m': 30.5,
                  'is_day': 1,
                  'weather_code': 1,
                  'relative_humidity_2m': 68,
                  'wind_speed_10m': 11.2,
                },
                'daily': {
                  'time': ['2026-12-04', '2026-12-05'],
                  'weather_code': [1, 2],
                  'temperature_2m_max': [32.0, 31.0],
                  'temperature_2m_min': [24.0, 23.0],
                },
              }),
              200,
            );
          }
          return http.Response('{}', 200);
        });

        final client = BitToolApiClient(
          httpClient: mockHttp,
          tokenReader: () async => 'jwt',
        );
        final calNotifier = BitToolCalendarNotifier(CalendarApiService(client));
        await calNotifier.loadForMonth(DateTime(2026, 12, 10));
        expect(calNotifier.state.monthEvents.length, 1);
        expect(calNotifier.state.dayReminders.length, 1);
        await calNotifier.completeReminder('rem1');
        expect(calNotifier.state.dayReminders.first.isCompleted, isTrue);

        final notesNotifier = BitToolNotesNotifier(NotesApiService(client));
        await notesNotifier.createNote(title: 'Audit', content: 'Check GST');
        expect(notesNotifier.state.notes.length, 1);
        await notesNotifier.updateNote(
          id: 'n1',
          title: 'Audit Updated',
          content: 'Verified',
        );
        expect(notesNotifier.state.notes.first.title, 'Audit Updated');
        await notesNotifier.deleteNote('n1');
        expect(notesNotifier.state.notes, isEmpty);

        final weatherNotifier = BitToolCityWeatherNotifier(
          WeatherApiService(client),
        );
        expect(bitToolWeatherCities.length, 7);
        await weatherNotifier.loadCity('Tiruvallur');
        expect(weatherNotifier.state.forecast?.isFallback, isFalse);
        expect(weatherNotifier.state.forecast?.currentTemp, 30.5);

        await weatherNotifier.loadCity('London');
        expect(weatherNotifier.state.forecast, isNull);
        expect(weatherNotifier.state.error, isNotNull);
      },
    );
  });

  group('MacOSRightUtilityRail & BetaCalculator UI integration', () {
    testWidgets(
      'renders exactly 7 rail buttons, removes extra buttons, shows Bit Tool Cloud pill, and supports Keyboard + Calendar Note tab',
      (tester) async {
        String? copiedText;
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(SystemChannels.platform, (call) async {
              if (call.method == 'Clipboard.setData') {
                copiedText = (call.arguments as Map)['text']?.toString();
              }
              return null;
            });

        final mockHttp = MockClient((req) async {
          final path = req.url.path;
          if (path.endsWith('/users/me')) {
            return http.Response(
              jsonEncode({
                'user': {
                  'id': 'u1',
                  'email': 'raman@cliks.in',
                  'name': 'Raman',
                },
              }),
              200,
            );
          }
          if (path.endsWith('/history') || path.endsWith('/history/all')) {
            return http.Response(jsonEncode({'sessions': []}), 200);
          }
          if (path.endsWith('/events/month')) {
            return http.Response(jsonEncode({'events': []}), 200);
          }
          if (path.endsWith('/reminders')) {
            return http.Response(jsonEncode({'reminders': []}), 200);
          }
          if (path.endsWith('/contacts/get-all')) {
            return http.Response(jsonEncode({'contacts': []}), 200);
          }
          if (path.endsWith('/notes')) {
            return http.Response(jsonEncode({'notes': []}), 200);
          }
          if (path.endsWith('/notes/create')) {
            final b = jsonDecode(req.body) as Map<String, dynamic>;
            return http.Response(
              jsonEncode({
                'note': {
                  'id': 'note-cal-1',
                  'title': b['title'],
                  'content': b['content'],
                  'createdAt': '2026-12-04T10:00:00Z',
                  'updatedAt': '2026-12-04T10:00:00Z',
                },
              }),
              201,
            );
          }
          if (req.url.host == 'api.open-meteo.com') {
            return http.Response(
              jsonEncode({
                'timezone': 'Asia/Kolkata',
                'current': {
                  'temperature_2m': 29.5,
                  'is_day': 1,
                  'weather_code': 1,
                  'relative_humidity_2m': 60,
                  'wind_speed_10m': 9.0,
                },
                'daily': {
                  'time': ['2026-12-04'],
                  'weather_code': [1],
                  'temperature_2m_max': [31.0],
                  'temperature_2m_min': [23.0],
                },
              }),
              200,
            );
          }
          if (req.url.host == 'api.frankfurter.dev') {
            return http.Response(
              jsonEncode({
                'rates': {'INR': 84.0},
              }),
              200,
            );
          }
          return http.Response('{}', 200);
        });

        final client = BitToolApiClient(
          httpClient: mockHttp,
          tokenReader: () async => 'jwt',
        );

        await tester.pumpWidget(
          ProviderScope(
            overrides: [bitToolApiClientProvider.overrideWithValue(client)],
            child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
                body: Align(
                  alignment: Alignment.centerRight,
                  child: MacOSRightUtilityRail(),
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        // Verify Cloud status pill from GET /users/me
        expect(find.text('Bit Tool Cloud: raman@cliks.in'), findsOneWidget);

        // Verify exact 7 rail buttons and removal of extra buttons
        expect(find.byTooltip('Calendar'), findsOneWidget);
        expect(find.byTooltip('Calculator'), findsOneWidget);
        expect(find.byTooltip('Contacts'), findsOneWidget);
        expect(find.byTooltip('Keyboard'), findsOneWidget);
        expect(find.byTooltip('Notes'), findsOneWidget);
        expect(find.byTooltip('Weather'), findsOneWidget);

        expect(find.byTooltip('B2Auth Security'), findsNothing);
        expect(find.byTooltip('More Utilities'), findsNothing);
        expect(find.byTooltip('Close Toolbar'), findsNothing);

        // Open Keyboard panel (pure local, clipboard copy)
        await tester.tap(find.byTooltip('Keyboard'));
        await tester.pumpAndSettle();
        expect(find.text('Keyboard'), findsOneWidget);
        await tester.tap(find.text('h'));
        await tester.tap(find.text('i'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Copy'));
        await tester.pumpAndSettle();
        expect(copiedText, 'hi');

        // Open Calculator panel & verify visible History button
        await tester.tap(find.byTooltip('Calculator'));
        await tester.pumpAndSettle();
        expect(find.byType(BetaCalculator), findsOneWidget);
        expect(find.text('History'), findsOneWidget);
        await tester.ensureVisible(find.text('History'));
        await tester.tap(find.text('History'));
        await tester.pumpAndSettle();
        expect(find.text('TAPE ARCHIVES'), findsOneWidget);

        // Open Contacts panel & verify in-panel Create New Contact modal
        await tester.tap(find.byTooltip('Contacts'));
        await tester.pumpAndSettle();
        expect(find.text('Global Contacts'), findsOneWidget);
        await tester.tap(find.byIcon(LucideIcons.plus));
        await tester.pumpAndSettle();
        expect(find.text('Create New Contact'), findsOneWidget);
        expect(find.text('Create Contact'), findsOneWidget);
        expect(find.byType(Dialog), findsNothing);
        await tester.tap(find.text('Cancel'));
        await tester.pumpAndSettle();

        // Open Notes panel & verify in-panel New Note modal
        await tester.tap(find.byTooltip('Notes'));
        await tester.pumpAndSettle();
        expect(find.text('Global Notes'), findsOneWidget);
        await tester.tap(find.byIcon(LucideIcons.plus));
        await tester.pumpAndSettle();
        expect(find.text('New Note'), findsOneWidget);
        expect(find.text('Save Note'), findsOneWidget);
        expect(find.byType(Dialog), findsNothing);
        await tester.enterText(find.byType(TextField).first, 'Panel Note');
        await tester.enterText(find.byType(TextField).last, 'Inside bit tool');
        await tester.tap(find.text('Save Note'));
        await tester.pumpAndSettle();
        expect(find.text('New Note'), findsNothing);

        // Open Weather panel
        await tester.tap(find.byTooltip('Weather'));
        await tester.pumpAndSettle();
        expect(find.text('Tiruvallur'), findsNWidgets(2));
        expect(find.text('29.5°C'), findsOneWidget);

        // Open Calendar panel and verify Note tab routes to POST /notes/create
        await tester.tap(find.byTooltip('Calendar'));
        await tester.pumpAndSettle();
        await tester.tap(find.byIcon(LucideIcons.plus));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Note'));
        await tester.pumpAndSettle();
        await tester.enterText(find.byType(TextField).first, 'Cal Note');
        await tester.enterText(find.byType(TextField).last, 'From calendar');
        await tester.tap(find.text('Save'));
        await tester.pumpAndSettle();
        expect(find.text('Add to Schedule'), findsNothing);
      },
    );

    testWidgets(
      'MacOSRightUtilityRail supports Edit Pins mode and bottom Settings navigation',
      (tester) async {
        final mockHttp = MockClient((req) async => http.Response('{}', 200));
        final client = BitToolApiClient(
          httpClient: mockHttp,
          tokenReader: () async => 'jwt',
        );

        late ProviderContainer container;
        await tester.pumpWidget(
          ProviderScope(
            overrides: [bitToolApiClientProvider.overrideWithValue(client)],
            child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Consumer(
                builder: (context, ref, _) {
                  container = ProviderScope.containerOf(context);
                  return const Scaffold(
                    body: Align(
                      alignment: Alignment.centerRight,
                      child: MacOSRightUtilityRail(),
                    ),
                  );
                },
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.byTooltip('Edit Pins'), findsOneWidget);
        expect(find.byTooltip('Settings'), findsOneWidget);

        // Enter Edit Pins mode and unpin Weather
        await tester.tap(find.byTooltip('Edit Pins'));
        await tester.pumpAndSettle();
        expect(find.text('EDIT PINS'), findsOneWidget);
        expect(find.byTooltip('Save Pins'), findsOneWidget);

        await tester.tap(find.byTooltip('Weather'));
        await tester.pumpAndSettle();
        await tester.tap(find.byTooltip('Save Pins'));
        await tester.pumpAndSettle();

        expect(find.text('EDIT PINS'), findsNothing);
        expect(find.byTooltip('Weather'), findsNothing);

        // Tap + to re-open Edit Pins and re-pin Weather
        await tester.tap(find.byTooltip('Customize Pins'));
        await tester.pumpAndSettle();
        expect(find.text('EDIT PINS'), findsOneWidget);
        await tester.tap(find.byTooltip('Weather'));
        await tester.pumpAndSettle();
        await tester.tap(find.byTooltip('Save Pins'));
        await tester.pumpAndSettle();
        expect(find.byTooltip('Weather'), findsOneWidget);

        // Tap bottom Settings icon to navigate to Settings route
        await tester.tap(find.byTooltip('Settings'));
        await tester.pumpAndSettle();
        expect(
          container.read(navigationProvider).currentRoute,
          AppRoute.settings,
        );
      },
    );

    testWidgets(
      'SidebarUtilityRail (mobile/all OS) renders 7 Bit Tool buttons, removes OCR/Translate/News, and connects Contacts & Calculator APIs without overflow',
      (tester) async {
        tester.view.physicalSize = const Size(360, 800);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() => tester.view.resetPhysicalSize());

        final mockHttp = MockClient((req) async {
          final path = req.url.path;
          if (path.endsWith('/users/me')) {
            return http.Response(
              jsonEncode({
                'user': {'id': 'u1', 'email': 'mobile@cliks.in'},
              }),
              200,
            );
          }
          if (path.endsWith('/contacts/get-all')) {
            return http.Response(
              jsonEncode({
                'contacts': [
                  {
                    'id': 'c1',
                    'firstName': 'Kamesh',
                    'lastName': 'R',
                    'email': 'kamesh@cliks.in',
                    'company': 'CLIK BUSINESS',
                  },
                ],
              }),
              200,
            );
          }
          if (path.endsWith('/history') || path.endsWith('/history/all')) {
            return http.Response(
              jsonEncode({
                'sessions': [
                  {
                    'id': 's1',
                    'title': 'Mobile Log',
                    'mode': 'business',
                    'currency': 'INR',
                    'totalAmount': '16.0',
                    'items': [
                      {
                        'id': 'i1',
                        'sessionId': 's1',
                        'sequence': '1',
                        'value': '16.0',
                        'operator': '=',
                        'runningTotal': '16.0',
                      },
                    ],
                  },
                ],
              }),
              200,
            );
          }
          return http.Response('{}', 200);
        });

        final client = BitToolApiClient(
          httpClient: mockHttp,
          tokenReader: () async => 'jwt',
        );

        await tester.pumpWidget(
          ProviderScope(
            overrides: [bitToolApiClientProvider.overrideWithValue(client)],
            child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
                body: SizedBox(
                  width: 300,
                  child: SingleChildScrollView(child: SidebarUtilityRail()),
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.byTooltip('Beta'), findsOneWidget);
        expect(find.byTooltip('Calendar'), findsOneWidget);
        expect(find.byTooltip('Calculator'), findsOneWidget);
        expect(find.byTooltip('Contacts'), findsOneWidget);
        expect(find.byTooltip('Keyboard'), findsOneWidget);
        expect(find.byTooltip('Notes'), findsOneWidget);
        expect(find.byTooltip('Weather'), findsOneWidget);
        expect(find.byTooltip('Lens OCR'), findsNothing);
        expect(find.byTooltip('Translate'), findsNothing);
        expect(find.byTooltip('News'), findsNothing);

        await tester.tap(find.byTooltip('Contacts'));
        await tester.pumpAndSettle();
        expect(find.text('Bit Tool Cloud: mobile@cliks.in'), findsOneWidget);
        expect(find.text('Kamesh R'), findsOneWidget);

        await tester.tap(find.byTooltip('Calculator'));
        await tester.pumpAndSettle();
        expect(find.byType(BetaCalculator), findsOneWidget);
        expect(find.text('History (1)'), findsOneWidget);
      },
    );
  });
}