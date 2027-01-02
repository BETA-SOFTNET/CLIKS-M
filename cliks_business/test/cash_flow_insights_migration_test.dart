import 'package:clicks_business_frontend/core/navigation/navigation_provider.dart';
import 'package:clicks_business_frontend/features/dashboard/dashboard_page.dart';
import 'package:clicks_business_frontend/features/dashboard/widgets/cash_flow_insights_view.dart';
import 'package:clicks_business_frontend/features/navigation/shell_layout.dart';
import 'package:clicks_business_frontend/features/navigation/widgets/sidebar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:clicks_business_frontend/l10n/app_localizations.dart';

void main() {
  group('Cash Flow Insights Dashboard Migration Tests', () {
    testWidgets(
      'Dashboard switches cleanly between Overview and Cash Flow Insights without leaving Dashboard',
      (tester) async {
        tester.view.physicalSize = const Size(1440, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final container = ProviderContainer();
        addTearDown(container.dispose);

        await tester.pumpWidget(
          UncontrolledProviderScope(
            container: container,
            child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: ThemeData(platform: TargetPlatform.macOS),
              home: const ShellLayout(),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.byType(DashboardPage), findsOneWidget);
        expect(find.text('Net Balance'), findsOneWidget);
        expect(find.text('Cash Flow Insights'), findsOneWidget);
        expect(find.byType(CashFlowInsightsView), findsNothing);

        // Select Cash Flow Insights tab inside Dashboard
        await tester.tap(find.text('Cash Flow Insights'));
        await tester.pumpAndSettle();

        expect(
          container.read(navigationProvider).currentRoute,
          AppRoute.dashboard,
        );
        expect(
          container.read(navigationProvider).currentModule,
          AppModule.books,
        );
        expect(find.byType(CashFlowInsightsView), findsOneWidget);
        expect(find.text('PEAK SPENDING DAY'), findsOneWidget);
        expect(find.text('Saturday (₹ 4.4k)'), findsOneWidget);
        expect(find.text('LOWEST SPENDING DAY'), findsOneWidget);
        expect(find.text('Wednesday (₹ 220)'), findsOneWidget);
        expect(find.text('WEEKEND VS WEEKDAY'), findsOneWidget);
        expect(find.text('+185% Higher'), findsOneWidget);
        expect(find.text('MONTHLY TOTAL OUTFLOW'), findsOneWidget);
        expect(find.text('₹ 51200'), findsOneWidget);
        expect(find.text('Spending Intensity Heatmap'), findsOneWidget);
        expect(find.text('Weekday Outflow Breakdown'), findsOneWidget);
        expect(find.text('Cap Boundary: ₹2500'), findsOneWidget);

        // Switch back to Overview -> original dashboard widgets intact
        await tester.tap(find.text('Overview'));
        await tester.pumpAndSettle();
        expect(find.byType(CashFlowInsightsView), findsNothing);
        expect(find.text('Net Balance'), findsOneWidget);
      },
    );

    testWidgets(
      'Heatmap cell selection, weekday bar selection, and Set Spending Boundary dialog update boundary live',
      (tester) async {
        tester.view.physicalSize = const Size(1440, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final container = ProviderContainer();
        addTearDown(container.dispose);
        container.read(navigationProvider.notifier).setDashboardTab(1);

        await tester.pumpWidget(
          UncontrolledProviderScope(
            container: container,
            child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: DashboardPage()),
          ),
        );
        await tester.pumpAndSettle();

        // Tap a weekday bar label ('Sat') to inspect weekday details
        await tester.ensureVisible(find.text('Sat').last);
        await tester.tap(find.text('Sat').last);
        await tester.pumpAndSettle();
        expect(find.textContaining('Sat Outflow: ₹4420'), findsOneWidget);

        // Open Set Spending Boundary modal and save new boundary
        await tester.ensureVisible(find.text('Set Spending Boundary'));
        await tester.tap(find.text('Set Spending Boundary'));
        await tester.pumpAndSettle();
        expect(find.text('Set Peak Day Cap'), findsOneWidget);

        // Slide boundary to max (5000) via slider drag
        final slider = find.byType(Slider);
        await tester.drag(slider, const Offset(400, 0));
        await tester.pumpAndSettle();

        await tester.tap(find.text('Save Boundary Cap'));
        await tester.pumpAndSettle();

        final updatedCap = container.read(cashFlowSpendingBoundaryProvider);
        expect(updatedCap, greaterThan(2500));
        expect(find.text('Cap Boundary: ₹$updatedCap'), findsOneWidget);
        // Existing spending total remains unchanged
        expect(find.text('₹ 51200'), findsOneWidget);
      },
    );

    testWidgets(
      'Shows empty state when dailySpendingOverride has zero/empty spending',
      (tester) async {
        await tester.pumpWidget(
          const ProviderScope(
            child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
                body: SingleChildScrollView(
                  child: CashFlowInsightsView(dailySpendingOverride: []),
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('No spending data available'), findsOneWidget);
        expect(
          find.text(
            'Once spending transactions are recorded, your daily spending patterns will appear here.',
          ),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'Payments sidebar excludes Cash Flow Heatmap and legacy AppRoute.cashFlowHeatmap redirects to Dashboard Cash Flow Insights',
      (tester) async {
        tester.view.physicalSize = const Size(1440, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final container = ProviderContainer();
        addTearDown(container.dispose);
        container
            .read(navigationProvider.notifier)
            .setModuleAndRoute(AppModule.payments, AppRoute.transaction);

        await tester.pumpWidget(
          UncontrolledProviderScope(
            container: container,
            child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: ThemeData(platform: TargetPlatform.macOS),
              home: const ShellLayout(),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(
          find.descendant(
            of: find.byType(Sidebar),
            matching: find.text('Cash Flow Heatmap'),
          ),
          findsNothing,
        );
        expect(
          find.descendant(
            of: find.byType(Sidebar),
            matching: find.text('Education Fee & Semester Planner'),
          ),
          findsOneWidget,
        );

        // Legacy route redirects seamlessly to Dashboard -> Cash Flow Insights tab
        container
            .read(navigationProvider.notifier)
            .setRoute(AppRoute.cashFlowHeatmap);
        await tester.pumpAndSettle();

        expect(
          container.read(navigationProvider).currentRoute,
          AppRoute.dashboard,
        );
        expect(
          container.read(navigationProvider).currentModule,
          AppModule.books,
        );
        expect(container.read(navigationProvider).dashboardTabIndex, 1);
        expect(find.byType(CashFlowInsightsView), findsOneWidget);
      },
    );

    for (final size in const [
      Size(320, 640),
      Size(360, 780),
      Size(768, 1024),
      Size(1440, 900),
    ]) {
      testWidgets(
        'Cash Flow Insights renders with zero overflow at ${size.width.toInt()}x${size.height.toInt()}',
        (tester) async {
          tester.view.physicalSize = size;
          tester.view.devicePixelRatio = 1.0;
          addTearDown(tester.view.resetPhysicalSize);
          addTearDown(tester.view.resetDevicePixelRatio);

          final container = ProviderContainer();
          addTearDown(container.dispose);
          container.read(navigationProvider.notifier).setDashboardTab(1);

          await tester.pumpWidget(
            UncontrolledProviderScope(
              container: container,
              child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: DashboardPage()),
            ),
          );
          await tester.pumpAndSettle();

          await tester.ensureVisible(find.text('Weekday Outflow Breakdown'));
          await tester.pumpAndSettle();
          expect(find.text('Weekday Outflow Breakdown'), findsOneWidget);
        },
      );
    }
  });
}
