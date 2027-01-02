import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:clicks_business_frontend/core/localization/fallback_localizations_delegate.dart';
import 'package:clicks_business_frontend/core/localization/locale_provider.dart';
import 'package:clicks_business_frontend/l10n/app_localizations.dart';
import 'package:clicks_business_frontend/features/settings/pages/settings_page.dart';
import 'package:clicks_business_frontend/features/settings/providers/settings_provider.dart';
import 'package:clicks_business_frontend/features/settings/repositories/settings_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('LocaleConfig & Persistence Tests', () {
    test('1. English is the default for new users', () async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      final initial = await LocaleConfig.loadInitialLocale();
      expect(initial.languageCode, 'en');
    });

    test('2. All 12 supported languages are configured with native names', () {
      expect(LocaleConfig.supportedLanguages.length, 12);
      expect(
        LocaleConfig.supportedLocales.map((l) => l.languageCode).toList(),
        <String>[
          'en',
          'ta',
          'hi',
          'te',
          'ml',
          'kn',
          'bn',
          'mr',
          'gu',
          'pa',
          'ur',
          'or',
        ],
      );
      expect(
        LocaleConfig.dropdownLabels,
        containsAll(<String>[
          'English',
          'தமிழ்',
          'हिन्दी',
          'తెలుగు',
          'മലയാളം',
          'ಕನ್ನಡ',
          'বাংলা',
          'मराठी',
          'ગુજરાતી',
          'ਪੰਜਾਬੀ',
          'اردو',
          'ଓଡ଼ିଆ',
        ]),
      );
      expect(LocaleConfig.dropdownLabels.contains('English (US)'), isFalse);
      expect(LocaleConfig.dropdownLabels.contains('English (UK)'), isFalse);
    });

    test('7/13. Legacy regional English and invalid codes migrate safely to en', () {
      expect(LocaleConfig.normalizeCode('en-US'), 'en');
      expect(LocaleConfig.normalizeCode('en-GB'), 'en');
      expect(LocaleConfig.normalizeCode('English (US)'), 'en');
      expect(LocaleConfig.normalizeCode('English (UK)'), 'en');
      expect(LocaleConfig.normalizeCode('xx-INVALID'), 'en');
      expect(LocaleConfig.normalizeCode(''), 'en');
    });

    test('6/8. Saved language persists in SharedPreferences and restores offline', () async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      final notifier = LocaleNotifier(const Locale('en'));
      await notifier.setLocaleCode('ta', accountKey: 'user@bnxmail.com');
      expect(notifier.state.languageCode, 'ta');

      final restored = await LocaleConfig.loadInitialLocale(
        accountKey: 'user@bnxmail.com',
      );
      expect(restored.languageCode, 'ta');
    });

    test('17. Account switching maintains per-account language preference', () async {
      SharedPreferences.setMockInitialValues(<String, Object>{
        LocaleConfig.accountPrefsKey('a@bnxmail.com'): 'hi',
        LocaleConfig.accountPrefsKey('b@bnxmail.com'): 'ur',
      });
      final notifier = LocaleNotifier(const Locale('en'));
      await notifier.loadForAccount('a@bnxmail.com');
      expect(notifier.state.languageCode, 'hi');

      await notifier.loadForAccount('b@bnxmail.com');
      expect(notifier.state.languageCode, 'ur');
    });

    test('19/20. Urdu uses RTL direction and switching back restores LTR', () {
      expect(LocaleConfig.isRtlCode('ur'), isTrue);
      expect(LocaleConfig.isRtlCode('en'), isFalse);
      expect(LocaleConfig.isRtlCode('ta'), isFalse);
    });
  });

  group('Settings Language Switching Workflow Tests', () {
    testWidgets(
      '3/4/7/14/16. Selecting without Save does not change app locale; Save applies; failed save retains previous locale',
      (tester) async {
        SharedPreferences.setMockInitialValues(<String, Object>{});
        final container = ProviderContainer(
          overrides: [
            initialLocaleProvider.overrideWithValue(const Locale('en')),
          ],
        );
        addTearDown(container.dispose);

        bool shouldFailSave = false;
        const snapshot = CliksSettingsState(
          accountKey: 'user@bnxmail.com',
          bundle: SettingsBundleData(
            settings: UserSettingsData(language: 'en'),
            profile: UserProfileData(name: 'Test', email: 'user@bnxmail.com'),
          ),
        );

        await tester.pumpWidget(
          UncontrolledProviderScope(
            container: container,
            child: Consumer(
              builder: (context, ref, _) {
                final locale = ref.watch(localeProvider);
                return MaterialApp(
                  locale: locale,
                  supportedLocales: LocaleConfig.supportedLocales,
                  localizationsDelegates: const [
                    AppLocalizations.delegate,
                    GlobalMaterialLocalizations.delegate,
                    GlobalWidgetsLocalizations.delegate,
                    GlobalCupertinoLocalizations.delegate,
                    FallbackMaterialLocalizationsDelegate(),
                    FallbackCupertinoLocalizationsDelegate(),
                  ],
                  home: Scaffold(
                    body: SettingsPage(
                      initialTab: 1,
                      settings: snapshot.toSnapshot(
                        activeLanguageCode: locale.languageCode,
                      ),
                      onSave: (changes) async {
                        if (shouldFailSave) {
                          throw Exception('Network error');
                        }
                        final lang = changes[SettingField.language]?.toString();
                        if (lang != null) {
                          await ref
                              .read(localeProvider.notifier)
                              .setLocaleCode(lang);
                        }
                      },
                    ),
                  ),
                );
              },
            ),
          ),
        );
        await tester.pumpAndSettle();

        // Select Hindi without clicking Save Changes -> locale stays 'en'
        await tester.tap(find.byKey(const ValueKey('dropdown-language-English')));
        await tester.pumpAndSettle();
        await tester.tap(find.text('हिन्दी').last);
        await tester.pumpAndSettle();
        expect(container.read(localeProvider).languageCode, 'en');

        // Simulate failed save -> locale stays 'en'
        shouldFailSave = true;
        await tester.tap(find.byKey(const Key('save-settings')));
        await tester.pumpAndSettle();
        expect(container.read(localeProvider).languageCode, 'en');

        // Succeed save -> locale switches to 'hi'
        shouldFailSave = false;
        await tester.tap(find.byKey(const Key('save-settings')));
        await tester.pumpAndSettle();
        expect(container.read(localeProvider).languageCode, 'hi');
      },
    );
  });
}
