import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:clicks_business_frontend/features/dashboard/dashboard_page.dart';
import 'package:clicks_business_frontend/l10n/app_localizations.dart';

void main() {
  testWidgets('Golden capture: Books Console Desktop Upper & Full Render', (tester) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          debugShowCheckedModeBanner: false,
          theme: ThemeData(platform: TargetPlatform.macOS),
          home: const Scaffold(
            body: DashboardPage(),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(DashboardPage),
      matchesGoldenFile('goldens/books_console_desktop_top.png'),
    );

    await tester.drag(find.byType(SingleChildScrollView), const Offset(0, -1100));
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(DashboardPage),
      matchesGoldenFile('goldens/books_console_desktop_mid.png'),
    );

    await tester.drag(find.byType(SingleChildScrollView), const Offset(0, -1200));
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(DashboardPage),
      matchesGoldenFile('goldens/books_console_desktop_bottom.png'),
    );
  });

  testWidgets('Golden capture: Books Console Mobile Viewport', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          debugShowCheckedModeBanner: false,
          theme: ThemeData(platform: TargetPlatform.android),
          home: const Scaffold(
            body: DashboardPage(),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(DashboardPage),
      matchesGoldenFile('goldens/books_console_mobile_top.png'),
    );
  });
}
