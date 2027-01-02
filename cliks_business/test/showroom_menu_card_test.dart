import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:clicks_business_frontend/features/navigation/widgets/macos_showroom_menu_card.dart';
import 'package:clicks_business_frontend/features/navigation/shell_layout.dart';
import 'package:clicks_business_frontend/l10n/app_localizations.dart';

void main() {
  testWidgets('MacOSShowroomMenuCard renders all items correctly matching reference design',
      (tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: Center(
              child: MacOSShowroomMenuCard(),
            ),
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();

    // Verify Scope Header
    expect(find.text('BRANCH / SHOWROOM'), findsOneWidget);
    expect(find.text('SCOPE'), findsOneWidget);
    expect(find.text('1'), findsOneWidget);
    expect(find.text('REGISTERED'), findsOneWidget);

    // Verify All Showrooms card
    expect(find.text('All Showrooms'), findsOneWidget);
    expect(find.text('Company-wide consolidated data'), findsOneWidget);

    // Verify Individual Showrooms section
    expect(find.text('INDIVIDUAL SHOWROOMS'), findsOneWidget);
    expect(find.text('Main Showroom'), findsOneWidget);
    expect(find.text('MAIN-01 • Chennai • Main HQ'), findsOneWidget);

    // Verify Bottom Action Button
    expect(find.text('Manage Showrooms & Stock'), findsOneWidget);
  });

  testWidgets('TopNavBar & ShellLayout do not show Showroom selector pill',
      (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1.0;

    try {
      await tester.pumpWidget(
        const ProviderScope(
          child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: ShellLayout(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('All Showrooms (Consoli...'), findsNothing);
      expect(find.byType(MacOSShowroomMenuCard), findsNothing);
    } finally {
      debugDefaultTargetPlatformOverride = null;
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    }
  });
}
