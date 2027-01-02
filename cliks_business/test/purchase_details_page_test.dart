import 'dart:convert';
import 'package:clicks_business_frontend/l10n/app_localizations.dart';

import 'package:clicks_business_frontend/features/billing/pages/purchase_details_page.dart';
import 'package:clicks_business_frontend/features/billing/providers/purchase_details_provider.dart';
import 'package:clicks_business_frontend/features/billing/repositories/purchase_details_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

PurchaseDetailsRepository _emptyMockPurchaseRepo() {
  final client = MockClient((request) async {
    final path = request.url.path;
    if (path.endsWith('/customer-loyalty/wallet')) {
      return http.Response(
        jsonEncode({
          'success': true,
          'data': {'total_points': 0, 'value_inr': 0},
        }),
        200,
      );
    }
    if (path.endsWith('/finance-plus/loyalty')) {
      return http.Response(
        jsonEncode({
          'success': true,
          'data': {
            'available_points': 0,
            'lifetime_earned': '0',
            'total_redeemed': '0',
          },
        }),
        200,
      );
    }
    return http.Response(jsonEncode({'success': true, 'data': []}), 200);
  });
  return PurchaseDetailsRepository(
    httpClient: client,
    tokenReader: () async => 'test-token',
    baseUrlOverride: 'https://api.cliksbusiness.com/api/v1',
  );
}

void main() {
  group('Purchase Details Page Tests', () {
    testWidgets('Renders all sections on Desktop (1440x900) without any overflow', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(1440, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            purchaseAccountKeyProvider.overrideWith((ref) => 'user@bnxmail.com'),
            purchaseDetailsRepositoryProvider.overrideWith(
              (ref) => _emptyMockPurchaseRepo(),
            ),
          ],
          child: const MaterialApp(
          locale: Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: PurchaseDetailsPage())),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Purchases & Loyalty Points'), findsOneWidget);
      expect(find.text('Sync Data'), findsOneWidget);
      expect(find.text('Active Store Integrations'), findsOneWidget);
      expect(find.text('No integrations available.'), findsOneWidget);
      expect(find.text('Overall Loyalty Points Wallet'), findsOneWidget);
      expect(find.text('0 pts'), findsOneWidget);
      expect(find.text('No merchants available.'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('Renders cleanly on Mobile (360x780) without overflow', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(360, 780);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            purchaseAccountKeyProvider.overrideWith((ref) => 'user@bnxmail.com'),
            purchaseDetailsRepositoryProvider.overrideWith(
              (ref) => _emptyMockPurchaseRepo(),
            ),
          ],
          child: const MaterialApp(
          locale: Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: PurchaseDetailsPage())),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Sync Data'), findsOneWidget);
      expect(find.text('Link Store'), findsOneWidget);
      expect(find.text('Active Store Integrations'), findsOneWidget);
      expect(find.text('Overall Loyalty Points Wallet'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('Points Rules dialog opens and closes cleanly', (tester) async {
      tester.view.physicalSize = const Size(1280, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            purchaseAccountKeyProvider.overrideWith((ref) => 'user@bnxmail.com'),
            purchaseDetailsRepositoryProvider.overrideWith(
              (ref) => _emptyMockPurchaseRepo(),
            ),
          ],
          child: const MaterialApp(
          locale: Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: PurchaseDetailsPage())),
        ),
      );
      await tester.pumpAndSettle();

      await tester.ensureVisible(find.text('Points Rules'));
      await tester.tap(find.text('Points Rules'));
      await tester.pumpAndSettle();
      expect(find.text('Loyalty Wallet Summary'), findsOneWidget);
      await tester.tap(find.text('Close'));
      await tester.pumpAndSettle();
      expect(find.text('Loyalty Wallet Summary'), findsNothing);
    });
  });
}