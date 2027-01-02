import 'package:clicks_business_frontend/features/navigation/pages/macos_storage_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:clicks_business_frontend/l10n/app_localizations.dart';

void main() {
  testWidgets(
    'MacOsStoragePage loads Beta, BNX Mail, Cliks, and Cliks Business asset logos without broken ErrorWidgets',
    (tester) async {
      tester.view.physicalSize = const Size(1440, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        const ProviderScope(child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: MacOsStoragePage())),
      );
      await tester.pumpAndSettle();

      final imageWidgets = tester
          .widgetList<Image>(find.byType(Image))
          .toList();
      final assetNames = imageWidgets
          .map((img) => img.image)
          .whereType<AssetImage>()
          .map((asset) => asset.assetName)
          .toList();

      expect(assetNames, isNotEmpty);
      expect(assetNames.any((n) => n.endsWith('/')), isFalse);
      expect(assetNames.any((n) => n.contains('beta_logo.png')), isTrue);
      expect(assetNames.any((n) => n.contains('bnx_mail_logo.png')), isTrue);
      expect(assetNames.any((n) => n.contains('cliks_logo.png')), isTrue);
      expect(
        assetNames.any((n) => n.contains('cliks_business_img.png')),
        isTrue,
      );
      expect(find.byType(ErrorWidget), findsNothing);
    },
  );
}
