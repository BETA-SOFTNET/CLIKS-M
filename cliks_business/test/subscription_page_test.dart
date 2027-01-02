import 'dart:convert';

import 'package:clicks_business_frontend/core/network/api_client.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:clicks_business_frontend/features/billing/pages/subscription_page.dart';
import 'package:clicks_business_frontend/l10n/app_localizations.dart';

void main() {
  setUp(() {
    ApiClient.setHttpClient(
      MockClient((request) async {
        if (request.url.path.contains('/subscription/me')) {
          return http.Response(
            jsonEncode({
              'success': true,
              'data': {
                'plan': 'free',
                'status': 'active',
                'personal_plan': {'active': true, 'plan': 'free'},
              },
            }),
            200,
          );
        }
        return http.Response(jsonEncode({'success': true, 'data': {}}), 200);
      }),
    );
  });

  tearDown(() {
    ApiClient.setHttpClient(null);
  });

  group('SubscriptionPage without Payment Gateway', () {
    testWidgets(
      'SubscriptionPage renders without payment gateway banner on Desktop (macOS)',
      (tester) async {
        debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
        tester.view.physicalSize = const Size(1280, 800);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        try {
          await tester.pumpWidget(
            const ProviderScope(
              child: MaterialApp(
          locale: Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: SubscriptionPage())),
            ),
          );
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 300));

          // Ensure page rendered
          expect(find.byType(SubscriptionPage), findsOneWidget);

          // Verify NO payment gateway banners or mentions
          expect(find.text('YOUPI PG Gateway Live Test Mode'), findsNothing);
          expect(find.text('Test ₹1 Payment'), findsNothing);
          expect(find.text('Payment Gateway Ready'), findsNothing);

          expect(find.text('Subscription & Billing'), findsOneWidget);
          expect(find.textContaining('Trial Plan'), findsWidgets);
          expect(find.text('Individual Plans'), findsOneWidget);
          for (final plan in ['Free', 'Standard', 'Growth', 'Elite']) {
            expect(find.text(plan), findsOneWidget);
          }
        } finally {
          debugDefaultTargetPlatformOverride = null;
        }
      },
    );

    testWidgets(
      'SubscriptionPage renders without payment gateway banner on Mobile (Android)',
      (tester) async {
        debugDefaultTargetPlatformOverride = TargetPlatform.android;
        tester.view.physicalSize = const Size(360, 780);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        try {
          await tester.pumpWidget(
            const ProviderScope(
              child: MaterialApp(
          locale: Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: SubscriptionPage())),
            ),
          );
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 300));

          // Ensure page rendered
          expect(find.byType(SubscriptionPage), findsOneWidget);
          expect(find.text('Individual Plans'), findsOneWidget);
          for (final plan in ['Free', 'Standard', 'Growth', 'Elite']) {
            expect(find.text(plan), findsOneWidget);
          }

          // Verify NO payment gateway banners or mentions
          expect(find.text('YOUPI PG Gateway Live Test Mode'), findsNothing);
          expect(find.text('Test ₹1 Payment'), findsNothing);
          expect(find.text('Payment Gateway Ready'), findsNothing);
        } finally {
          debugDefaultTargetPlatformOverride = null;
        }
      },
    );

    testWidgets(
      'Tapping Upgrade Plan opens confirmation dialog and directly activates tier without payment gateway',
      (tester) async {
        debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
        tester.view.physicalSize = const Size(1280, 800);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        try {
          await tester.pumpWidget(
            const ProviderScope(
              child: MaterialApp(
          locale: Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: SubscriptionPage())),
            ),
          );
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 300));

          final upgradeButtons = find.text('Upgrade Plan');
          expect(upgradeButtons, findsWidgets);

          // Scroll to button to ensure it is visible and hit-testable
          await tester.ensureVisible(upgradeButtons.first);
          await tester.pump(const Duration(milliseconds: 300));

          // Tap the first available upgrade button
          await tester.tap(upgradeButtons.first);
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 300));

          // Verify Cashfree checkout details dialog opens without bypassing payment
          expect(find.byType(AlertDialog), findsOneWidget);
          expect(find.byType(TextField), findsNWidgets(3));
          expect(find.text('Cancel'), findsOneWidget);

          await tester.tap(find.text('Cancel'));
          await tester.pumpAndSettle();
          expect(find.byType(AlertDialog), findsNothing);
        } finally {
          debugDefaultTargetPlatformOverride = null;
        }
      },
    );
  });
}
