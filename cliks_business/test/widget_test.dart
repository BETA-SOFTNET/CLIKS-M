import 'dart:convert';

import 'package:clicks_business_frontend/core/network/api_client.dart';
import 'package:clicks_business_frontend/core/network/token_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:clicks_business_frontend/main.dart';

void main() {
  setUp(() async {
    ApiClient.setHttpClient(
      MockClient((_) async {
        return http.Response(jsonEncode({'success': true, 'data': {}}), 200);
      }),
    );
  });

  tearDown(() async {
    ApiClient.setHttpClient(null);
    await TokenService.clearAll();
  });

  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      const ProviderScope(
        child: CliksBusinessApp(),
      ),
    );

    // Verify that the app widget renders.
    expect(find.byType(CliksBusinessApp), findsOneWidget);
  });
}

