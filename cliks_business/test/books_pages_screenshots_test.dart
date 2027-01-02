import 'dart:convert';

import 'package:clicks_business_frontend/core/localization/fallback_localizations_delegate.dart';
import 'package:clicks_business_frontend/core/localization/l10n_ext.dart';
import 'package:clicks_business_frontend/core/localization/locale_provider.dart';
import 'package:clicks_business_frontend/core/navigation/navigation_provider.dart';
import 'package:clicks_business_frontend/core/network/api_client.dart';
import 'package:clicks_business_frontend/core/network/token_service.dart';
import 'package:clicks_business_frontend/core/theme/app_theme.dart';
import 'package:clicks_business_frontend/features/navigation/shell_layout.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// All main pages in the Books (`AppModule.books`) section.
const List<AppRoute> _booksRoutes = <AppRoute>[
  AppRoute.dashboard,
  AppRoute.accounting,
  AppRoute.income,
  AppRoute.expenses,
  AppRoute.purchaseDetails,
  AppRoute.purchase,
  AppRoute.falc,
  AppRoute.reports,
  AppRoute.billing,
  AppRoute.simpleBilling,
  AppRoute.newInvoice,
  AppRoute.gst,
  AppRoute.taxDeductions,
  AppRoute.sales,
  AppRoute.newSalesOrder,
  AppRoute.customers,
  AppRoute.returns,
  AppRoute.suppliers,
  AppRoute.registerSupplier,
  AppRoute.products,
  AppRoute.stock,
  AppRoute.warehouse,
  AppRoute.staff,
  AppRoute.staffDetails,
  AppRoute.attendance,
  AppRoute.payroll,
  AppRoute.pos,
  AppRoute.marketing,
  AppRoute.barcodeGen,
  AppRoute.auditHub,
  AppRoute.fintech,
  AppRoute.subscription,
  AppRoute.track,
  AppRoute.subscriptionVault,
  AppRoute.goalBuckets,
  AppRoute.documents,
  AppRoute.help,
];

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  setUp(() {
    ApiClient.setHttpClient(
      MockClient((_) async {
        return http.Response(
          jsonEncode(<String, dynamic>{'success': true, 'data': <String, dynamic>{}}),
          200,
        );
      }),
    );
  });

  tearDown(() async {
    ApiClient.setHttpClient(null);
    await TokenService.clearAll();
  });

  for (final route in _booksRoutes) {
    testWidgets('Capture Books page screenshot: ${route.name}', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(1440, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      final container = ProviderContainer();
      addTearDown(container.dispose);

      container.read(navigationProvider.notifier).setRoute(route);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            locale: const Locale('en'),
            supportedLocales: LocaleConfig.supportedLocales,
            localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
              FallbackMaterialLocalizationsDelegate(),
              FallbackCupertinoLocalizationsDelegate(),
            ],
            home: const ShellLayout(),
          ),
        ),
      );

      // Pump bounded frames so initial layouts and short animations settle
      // without hanging on infinite shimmers or periodic timers.
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      await tester.pump(const Duration(milliseconds: 400));

      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('goldens/books/${route.name}.png'),
      );
    });
  }
}
