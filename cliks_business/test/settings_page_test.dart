import 'package:clicks_business_frontend/features/settings/pages/settings_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:clicks_business_frontend/l10n/app_localizations.dart';

void main() {
  SettingsSnapshot buildSnapshot() => SettingsSnapshot(
        accountKey: 'daneshkumar2526@bnxmail.com',
        fields: {
          SettingField.fullName: 'daneshkumar2526',
          SettingField.email: 'daneshkumar2526@bnxmail.com',
          SettingField.phone: '',
          SettingField.applicationName: 'CLIKS Business',
          SettingField.currency: 'INR — Indian Rupee',
          SettingField.timezone: 'Asia/Kolkata (IST)',
          SettingField.language: 'English (US)',
          SettingField.dateFormat: 'DD/MM/YYYY',
          SettingField.numberFormat: '1,00,000.00',
          SettingField.twoFactor: true,
          SettingField.emailNotifications: true,
          SettingField.pushNotifications: true,
          SettingField.smsNotifications: false,
          SettingField.weeklyReports: true,
          SettingField.emailDigest: false,
          SettingField.darkMode: false,
          SettingField.compactMode: false,
          SettingField.fontSize: 'Medium',
          SettingField.developerMode: false,
        },
        editableFields: {
          SettingField.fullName,
          SettingField.email,
          SettingField.phone,
          SettingField.applicationName,
          SettingField.currency,
          SettingField.timezone,
          SettingField.language,
          SettingField.dateFormat,
          SettingField.numberFormat,
          SettingField.currentPassword,
          SettingField.newPassword,
          SettingField.confirmPassword,
          SettingField.twoFactor,
          SettingField.emailNotifications,
          SettingField.pushNotifications,
          SettingField.smsNotifications,
          SettingField.weeklyReports,
          SettingField.emailDigest,
          SettingField.darkMode,
          SettingField.compactMode,
          SettingField.fontSize,
          SettingField.developerMode,
        },
        options: {
          SettingField.currency: ['INR — Indian Rupee', 'USD — US Dollar'],
          SettingField.timezone: ['Asia/Kolkata (IST)', 'UTC'],
          SettingField.language: ['English (US)'],
          SettingField.dateFormat: ['DD/MM/YYYY', 'MM/DD/YYYY'],
          SettingField.numberFormat: ['1,00,000.00', '100,000.00'],
          SettingField.fontSize: ['Small', 'Medium', 'Large'],
        },
        currentPlan: 'Trial Plan',
        renewalDate: '29 Dec 2026',
        subscriptionStatus: 'Active',
        finProVerified: false,
      );

  Future<void> pumpSettings(
    WidgetTester tester, {
    required Size size,
    int initialTab = 0,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
          body: SettingsPage(
            settings: buildSnapshot(),
            initialTab: initialTab,
            onSave: (_) async {},
            onUpgradePlan: () {},
            onVerifyIcai: () {},
            onBackup: () {},
            onExport: () {},
            onImport: () {},
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('SettingsPage renders all 8 tabs with compact typography on desktop', (
    tester,
  ) async {
    await pumpSettings(tester, size: const Size(1440, 900));

    // Header typography is compact (22px heading, 12px subtitle)
    final heading = tester.widget<Text>(find.text('Settings'));
    expect(heading.style?.fontSize, 22);

    // Tab 0: Profile
    expect(find.text('Upload Profile Image'), findsOneWidget);
    expect(find.text('Profile Information'), findsOneWidget);
    expect(find.text('FULL NAME'), findsOneWidget);
    expect(find.text('EMAIL ADDRESS'), findsOneWidget);
    expect(find.text('PHONE NUMBER'), findsOneWidget);
    expect(tester.takeException(), isNull);

    // Tab 1: General
    await tester.tap(find.byKey(const Key('settings-tab-1')));
    await tester.pumpAndSettle();
    expect(find.text('Application Settings'), findsOneWidget);
    expect(find.text('APPLICATION NAME'), findsOneWidget);
    expect(find.text('DEFAULT CURRENCY'), findsOneWidget);
    expect(find.text('TIMEZONE'), findsOneWidget);
    expect(find.text('LANGUAGE'), findsOneWidget);
    expect(find.text('DATE FORMAT'), findsOneWidget);
    expect(find.text('NUMBER FORMAT'), findsOneWidget);
    expect(tester.takeException(), isNull);

    // Tab 2: Security
    await tester.tap(find.byKey(const Key('settings-tab-2')));
    await tester.pumpAndSettle();
    expect(find.text('Security Settings'), findsOneWidget);
    expect(find.text('CURRENT PASSWORD'), findsOneWidget);
    expect(find.text('NEW PASSWORD'), findsOneWidget);
    expect(find.text('CONFIRM PASSWORD'), findsOneWidget);
    expect(find.text('SESSION TIMEOUT (MINUTES)'), findsOneWidget);
    expect(find.text('Enable Two-Factor Authentication'), findsOneWidget);
    expect(tester.takeException(), isNull);

    // Tab 3: Notifications
    await tester.tap(find.byKey(const Key('settings-tab-3')));
    await tester.pumpAndSettle();
    expect(find.text('Notification Preferences'), findsOneWidget);
    expect(find.text('Email Notifications'), findsOneWidget);
    expect(find.text('Push Notifications'), findsOneWidget);
    expect(find.text('SMS Notifications'), findsOneWidget);
    expect(find.text('Weekly Reports'), findsOneWidget);
    expect(find.text('Email Digest'), findsOneWidget);
    expect(tester.takeException(), isNull);

    // Tab 4: Appearance
    await tester.tap(find.byKey(const Key('settings-tab-4')));
    await tester.pumpAndSettle();
    expect(find.text('Appearance & Theme'), findsOneWidget);
    expect(find.text('Dark Mode'), findsOneWidget);
    expect(find.text('Compact Mode'), findsOneWidget);
    expect(find.text('FONT SIZE'), findsOneWidget);
    expect(tester.takeException(), isNull);

    // Tab 5: Billing
    await tester.tap(find.byKey(const Key('settings-tab-5')));
    await tester.pumpAndSettle();
    expect(find.text('Billing & Subscription'), findsOneWidget);
    expect(find.text('Trial Plan'), findsOneWidget);
    expect(find.text('29 Dec 2026'), findsOneWidget);
    expect(find.text('Active'), findsOneWidget);
    expect(find.text('Upgrade Plan'), findsOneWidget);
    expect(tester.takeException(), isNull);

    // Tab 6: Advanced
    await tester.tap(find.byKey(const Key('settings-tab-6')));
    await tester.pumpAndSettle();
    expect(find.text('Advanced Configuration'), findsOneWidget);
    expect(find.text('Developer Mode'), findsOneWidget);
    expect(find.text('Backup Settings'), findsOneWidget);
    expect(find.text('Restore Data'), findsOneWidget);
    expect(find.text('Export Settings'), findsOneWidget);
    expect(find.text('Import Settings'), findsOneWidget);
    expect(tester.takeException(), isNull);

    // Tab 7: FIN-PRO
    await tester.tap(find.byKey(const Key('settings-tab-7')));
    await tester.pumpAndSettle();
    expect(
      find.text('Chartered Accountant (ICAI) Credential Gate'),
      findsOneWidget,
    );
    expect(find.text('Verify ICAI Credentials'), findsOneWidget);
    expect(
      find.text('FIN-PRO Dashboard & Subscription Locked'),
      findsOneWidget,
    );
    expect(find.text('Verify ICAI Credentials Now'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('SettingsPage renders all 8 tabs cleanly on mobile', (
    tester,
  ) async {
    for (var i = 0; i < 8; i++) {
      await pumpSettings(tester, size: const Size(390, 844), initialTab: i);
      expect(tester.takeException(), isNull);
    }
  });
}