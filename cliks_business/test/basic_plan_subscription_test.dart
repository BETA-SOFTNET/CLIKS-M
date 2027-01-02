import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:clicks_business_frontend/features/billing/pages/subscription_page.dart';
import 'package:clicks_business_frontend/l10n/app_localizations.dart';

void main() {
  group('Subscription plan comparison', () {
    testWidgets('shows all four plans and annual pricing on desktop', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: SubscriptionPage())),
        ),
      );
      await tester.pumpAndSettle();

      for (final plan in ['Free', 'Standard', 'Growth', 'Elite']) {
        expect(find.text(plan), findsOneWidget);
      }
      expect(find.text('₹99'), findsOneWidget);
      expect(find.text('₹199'), findsOneWidget);
      expect(find.text('₹299'), findsOneWidget);
      expect(find.text('Annual Billing Cycle'), findsOneWidget);
      expect(find.text('WHAT\'S INCLUDED'), findsNWidgets(4));
    });

    testWidgets('lays out the four plans on mobile without overflow', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(360, 780);
      tester.view.devicePixelRatio = 1;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: SubscriptionPage())),
        ),
      );
      await tester.pumpAndSettle();

      for (final plan in ['Free', 'Standard', 'Growth', 'Elite']) {
        expect(find.text(plan), findsOneWidget);
      }
      expect(tester.takeException(), isNull);
    });

    testWidgets('each more-features link opens the comparison and returns', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: SubscriptionPage())),
        ),
      );
      await tester.pumpAndSettle();

      final moreLinks = find.text('and a lot more');
      expect(moreLinks, findsNWidgets(4));

      for (final linkIndex in [0, 1, 2, 3]) {
        final link = moreLinks.at(linkIndex);
        await tester.ensureVisible(link);
        await tester.tap(link);
        await tester.pumpAndSettle();

        expect(find.text('All Plans Comparison'), findsOneWidget);
        expect(find.text('Back to Subscription'), findsOneWidget);
        expect(find.text('1. Dashboard & Accounts'), findsOneWidget);
        expect(find.text('2. Income & Expense'), findsOneWidget);
        expect(find.text('10. Payments & Documents'), findsOneWidget);
        expect(tester.takeException(), isNull);

        await tester.tap(find.text('Back to Subscription'));
        await tester.pumpAndSettle();
        expect(find.text('Individual Plans'), findsOneWidget);
      }
    });
  });
}
