import 'package:clicks_business_frontend/features/falc/views/falc_page.dart';
import 'package:clicks_business_frontend/features/social/pages/trading_docs_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:clicks_business_frontend/l10n/app_localizations.dart';

Widget _wrapWithMobileShell(Widget child, Key barKey) {
  return ProviderScope(
    child: MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
        extendBody: true,
        body: SafeArea(
          bottom: false,
          child: child,
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.fromLTRB(16, 6, 16, 32),
          child: Container(
            key: barKey,
            height: 62,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(36),
            ),
          ),
        ),
      ),
    ),
  );
}

void main() {
  testWidgets(
    'Social -> Learning Tracks scrolls Bitcoin Masterclass above floating bar and opens track',
    (tester) async {
      tester.view.physicalSize = const Size(360, 740);
      tester.view.devicePixelRatio = 1.0;
      tester.view.padding = const FakeViewPadding(bottom: 24);
      addTearDown(tester.view.reset);

      const barKey = Key('floating-nav-bar-social');
      await tester.pumpWidget(_wrapWithMobileShell(const TradingDocsPage(), barKey));
      await tester.pumpAndSettle();

      final scrollable = find.byType(Scrollable).first;
      await tester.scrollUntilVisible(
        find.text('Bitcoin Masterclass'),
        300,
        scrollable: scrollable,
      );
      await tester.drag(scrollable, const Offset(0, -600));
      await tester.pumpAndSettle();

      final cardRect = tester.getRect(
        find
            .ancestor(
              of: find.text('Bitcoin Masterclass'),
              matching: find.byType(Container),
            )
            .first,
      );
      final launchRect =
          tester.getRect(find.text('Launch Learning Track').last);
      final navBarRect = tester.getRect(find.byKey(barKey));

      expect(cardRect.bottom, lessThan(navBarRect.top));
      expect(launchRect.bottom, lessThan(navBarRect.top));

      await tester.tap(find.text('Launch Learning Track').last);
      await tester.pumpAndSettle();

      expect(
        find.descendant(
          of: find.byType(Dialog),
          matching: find.text('BITCOIN HARD MONEY'),
        ),
        findsOneWidget,
      );
      expect(find.text('Close'), findsOneWidget);
    },
  );

  testWidgets(
    'Books -> Calculators scrolls Gold Purchase Calculator above floating bar and opens calculator',
    (tester) async {
      tester.view.physicalSize = const Size(360, 740);
      tester.view.devicePixelRatio = 1.0;
      tester.view.padding = const FakeViewPadding(bottom: 24);
      addTearDown(tester.view.reset);

      const barKey = Key('floating-nav-bar-falc');
      await tester.pumpWidget(_wrapWithMobileShell(const FalcPage(), barKey));
      await tester.pumpAndSettle();

      final scrollable = find.byType(Scrollable).first;
      await tester.scrollUntilVisible(
        find.text('Gold Purchase Calculator'),
        300,
        scrollable: scrollable,
      );
      await tester.drag(scrollable, const Offset(0, -600));
      await tester.pumpAndSettle();

      final cardFinder = find
          .ancestor(
            of: find.text('Gold Purchase Calculator'),
            matching: find.byType(AnimatedContainer),
          )
          .first;
      await tester.ensureVisible(cardFinder);
      await tester.pumpAndSettle();

      final cardRect = tester.getRect(cardFinder);
      final chevronRect = tester.getRect(
        find.descendant(
          of: cardFinder,
          matching: find.byIcon(Icons.chevron_right_rounded),
        ),
      );
      final navBarRect = tester.getRect(find.byKey(barKey));

      expect(cardRect.bottom, lessThan(navBarRect.top));
      expect(chevronRect.bottom, lessThan(navBarRect.top));

      await tester.tap(cardFinder);
      await tester.pumpAndSettle();

      expect(
        find.descendant(
          of: find.byType(Dialog),
          matching: find.text('Gold Purchase Calculator'),
        ),
        findsOneWidget,
      );
    },
  );
}
