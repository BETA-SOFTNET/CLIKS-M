import 'dart:convert';

import 'package:clicks_business_frontend/core/network/api_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:clicks_business_frontend/features/billing/pages/tax_deductions_page.dart';
import 'package:clicks_business_frontend/l10n/app_localizations.dart';

void main() {
  setUp(() {
    ApiClient.setHttpClient(
      MockClient((_) async {
        return http.Response(jsonEncode({'success': true, 'data': []}), 200);
      }),
    );
  });

  tearDown(() {
    ApiClient.setHttpClient(null);
  });

  group('Tax & Deductions Page (cliks.beta-softnet.com/books/tax-deductions) Tests', () {
    testWidgets('Renders all sections on Desktop (1440x900) without any overflow',
        (tester) async {
      tester.view.physicalSize = const Size(1440, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
          locale: Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
              body: TaxDeductionsPage(),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Header
      expect(find.text('Tax & Deductions'), findsOneWidget);
      expect(find.text('Calculate and manage your annual tax liability'), findsOneWidget);
      expect(find.text('FY 2026-27'), findsOneWidget);
      expect(find.text('Export Summary'), findsOneWidget);

      // Stat Cards
      expect(find.text('ESTIMATED TAX'), findsOneWidget);
      expect(find.text('TOTAL PAID'), findsOneWidget);
      expect(find.text('DUE AMOUNT'), findsOneWidget);
      expect(find.text('POTENTIAL REFUND'), findsOneWidget);

      // Annual Tax Breakdown Card + Saved Records Tab
      expect(find.text('Annual Tax Breakdown'), findsNWidgets(2));
      expect(find.text('Gross Annual Income'), findsOneWidget);
      expect(find.text('TDS Already Paid'), findsOneWidget);
      expect(find.text('STANDARD DEDUCTIONS'), findsOneWidget);
      expect(find.text('EPF'), findsOneWidget);
      expect(find.text('ESI'), findsOneWidget);
      expect(find.text('Prof Tax'), findsOneWidget);
      expect(find.text('ADDITIONAL TAX SAVINGS'), findsOneWidget);
      expect(find.text('Section 80C, 80D, etc.'), findsOneWidget);
      expect(find.text('Update Tax Records'), findsOneWidget);

      // Quick Calculator
      expect(find.text('Quick Calculator'), findsOneWidget);
      expect(find.text('Taxable Base'), findsOneWidget);
      expect(find.text('View Detailed Projection'), findsOneWidget);

      // Tax Compliance (Card + Saved Records Tab)
      expect(find.text('Tax Compliance'), findsNWidgets(2));
      expect(find.text('ITR-1'), findsOneWidget);
      expect(find.text('Click to Calculate'), findsOneWidget);
      expect(find.text('AY 2027-28'), findsOneWidget);

      // Ensure no exceptions or overflows
      expect(tester.takeException(), isNull);
    });

    testWidgets('Renders cleanly on Mobile (360x780) without overflow',
        (tester) async {
      tester.view.physicalSize = const Size(360, 780);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
          locale: Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
              body: TaxDeductionsPage(),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('FY 2026-27'), findsOneWidget);
      expect(find.text('New Regime'), findsOneWidget);
      expect(find.text('Export Summary'), findsOneWidget);
      expect(find.text('ESTIMATED TAX'), findsOneWidget);
      expect(find.text('Update Tax Records'), findsOneWidget);
      expect(find.text('Quick Calculator'), findsOneWidget);
      expect(find.text('Tax Compliance'), findsNWidgets(2));

      // Ensure zero overflow on mobile
      expect(tester.takeException(), isNull);
    });

    testWidgets('Renders cleanly on 320px narrow mobile without overflow',
        (tester) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
          locale: Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
              body: TaxDeductionsPage(),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('FY 2026-27'), findsOneWidget);
      expect(find.text('New Regime'), findsOneWidget);
      expect(find.text('Export Summary'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('Export Summary and Detailed Projection dialogs open and function',
        (tester) async {
      tester.view.physicalSize = const Size(1280, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
          locale: Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
              body: TaxDeductionsPage(),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Tap Export Summary
      await tester.tap(find.text('Export Summary'));
      await tester.pumpAndSettle();

      expect(find.textContaining('Tax_Summary_FY_FY 2026-27.pdf'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();

      // Tap View Detailed Projection
      await tester.tap(find.text('View Detailed Projection'));
      await tester.pumpAndSettle();

      expect(
        find.text('Detailed Tax Projection — FY 2026-27 (AY 2027-28)'),
        findsOneWidget,
      );
      expect(find.text('Taxable Income'), findsOneWidget);

      // Dismiss projection dialog
      await tester.tap(find.byIcon(LucideIcons.x));
      await tester.pumpAndSettle();
      expect(
        find.text('Detailed Tax Projection — FY 2026-27 (AY 2027-28)'),
        findsNothing,
      );
    });

    testWidgets('Tax calculation updates on ITR-1 Click to Calculate',
        (tester) async {
      tester.view.physicalSize = const Size(1280, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
          locale: Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
              body: TaxDeductionsPage(),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Tap ITR-1 Click to Calculate
      await tester.tap(find.text('Click to Calculate'));
      await tester.pumpAndSettle();

      // Check snackbar
      expect(find.textContaining('Tax records updated for FY 2026-27'), findsOneWidget);

      // Check taxable base under default New Regime (1200000 - 75000 = 1125000)
      expect(find.text('₹1125000'), findsWidgets);

      // Switch to Old Regime and verify Old Regime taxable base (1200000 - 224000 = 976000)
      await tester.tap(find.text('New Regime'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Old Regime').last);
      await tester.pumpAndSettle();
      expect(find.text('₹976000'), findsWidgets);
      expect(tester.takeException(), isNull);
    });
  });
}
