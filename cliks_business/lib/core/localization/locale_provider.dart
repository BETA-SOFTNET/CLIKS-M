import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

@immutable
class SupportedLanguage {
  final String code;
  final String englishName;
  final String nativeName;
  final bool isRtl;

  const SupportedLanguage({
    required this.code,
    required this.englishName,
    required this.nativeName,
    this.isRtl = false,
  });

  Locale get locale => Locale(code);
}

class LocaleConfig {
  const LocaleConfig._();

  static const String defaultLocaleCode = 'en';
  static const String globalPrefsKey = 'cliks_app_locale_v1';

  static String accountPrefsKey(String accountKey) =>
      'cliks_app_locale_v1_${accountKey.trim().toLowerCase()}';

  static const List<SupportedLanguage> supportedLanguages = <SupportedLanguage>[
    SupportedLanguage(code: 'en', englishName: 'English', nativeName: 'English'),
    SupportedLanguage(code: 'ta', englishName: 'Tamil', nativeName: 'தமிழ்'),
    SupportedLanguage(code: 'hi', englishName: 'Hindi', nativeName: 'हिन्दी'),
    SupportedLanguage(code: 'te', englishName: 'Telugu', nativeName: 'తెలుగు'),
    SupportedLanguage(code: 'ml', englishName: 'Malayalam', nativeName: 'മലയാളം'),
    SupportedLanguage(code: 'kn', englishName: 'Kannada', nativeName: 'ಕನ್ನಡ'),
    SupportedLanguage(code: 'bn', englishName: 'Bengali', nativeName: 'বাংলা'),
    SupportedLanguage(code: 'mr', englishName: 'Marathi', nativeName: 'मराठी'),
    SupportedLanguage(code: 'gu', englishName: 'Gujarati', nativeName: 'ગુજરાતી'),
    SupportedLanguage(code: 'pa', englishName: 'Punjabi', nativeName: 'ਪੰਜਾਬੀ'),
    SupportedLanguage(
      code: 'ur',
      englishName: 'Urdu',
      nativeName: 'اردو',
      isRtl: true,
    ),
    SupportedLanguage(code: 'or', englishName: 'Odia', nativeName: 'ଓଡ଼ିଆ'),
  ];

  static final List<Locale> supportedLocales = supportedLanguages
      .map((l) => l.locale)
      .toList(growable: false);

  static const List<String> dropdownLabels = <String>[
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
  ];

  /// Normalizes any saved/backend/UI language string (including legacy
  /// regional English codes like `en-US`, `en-GB`, `English (US)`, `English (UK)`)
  /// into a supported 2-letter locale code, defaulting to `'en'`.
  static String normalizeCode(String? raw) {
    final cleaned = (raw ?? '').trim().toLowerCase();
    if (cleaned.isEmpty) return defaultLocaleCode;

    if (cleaned == 'en-us' ||
        cleaned == 'en_us' ||
        cleaned == 'en-gb' ||
        cleaned == 'en_gb' ||
        cleaned == 'english (us)' ||
        cleaned == 'english (uk)' ||
        cleaned == 'english') {
      return 'en';
    }

    final base = cleaned.split(RegExp(r'[-_]')).first;
    for (final lang in supportedLanguages) {
      if (lang.code == base ||
          lang.englishName.toLowerCase() == cleaned ||
          lang.nativeName.toLowerCase() == cleaned) {
        return lang.code;
      }
    }
    return defaultLocaleCode;
  }

  static SupportedLanguage byCode(String? code) {
    final normalized = normalizeCode(code);
    return supportedLanguages.firstWhere(
      (l) => l.code == normalized,
      orElse: () => supportedLanguages.first,
    );
  }

  static String labelForCode(String? code) => byCode(code).nativeName;

  static bool isRtlCode(String? code) => byCode(code).isRtl;

  /// Loads the persisted startup locale before `runApp()` so the first frame
  /// renders in the saved language without an English flash.
  static Future<Locale> loadInitialLocale({String? accountKey}) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final cleanAccount = accountKey?.trim().toLowerCase() ?? '';
      String? stored;
      if (cleanAccount.isNotEmpty) {
        stored = prefs.getString(accountPrefsKey(cleanAccount));
      }
      stored ??= prefs.getString(globalPrefsKey);
      final normalized = normalizeCode(stored);
      if (stored != null && stored != normalized) {
        await prefs.setString(globalPrefsKey, normalized);
      }
      return Locale(normalized);
    } catch (_) {
      return const Locale(defaultLocaleCode);
    }
  }
}

/// Overridden in `main()` with the preloaded startup locale.
final initialLocaleProvider = Provider<Locale>(
  (ref) => const Locale(LocaleConfig.defaultLocaleCode),
);

class LocaleNotifier extends StateNotifier<Locale> {
  LocaleNotifier(Locale initial) : super(initial);

  String get currentCode => LocaleConfig.normalizeCode(state.languageCode);

  /// Updates the global locale and persists it to [SharedPreferences]
  /// (both globally and for [accountKey] when provided).
  Future<void> setLocaleCode(
    String rawCode, {
    String? accountKey,
  }) async {
    final normalized = LocaleConfig.normalizeCode(rawCode);
    final nextLocale = Locale(normalized);
    if (state.languageCode != nextLocale.languageCode) {
      state = nextLocale;
    }
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(LocaleConfig.globalPrefsKey, normalized);
      final cleanAccount = accountKey?.trim().toLowerCase() ?? '';
      if (cleanAccount.isNotEmpty) {
        await prefs.setString(
          LocaleConfig.accountPrefsKey(cleanAccount),
          normalized,
        );
      }
    } catch (_) {}
  }

  /// Restores the saved locale for [accountKey] on account switch/login
  /// without letting one account overwrite another account's preference.
  Future<void> loadForAccount(String? accountKey) async {
    final cleanAccount = accountKey?.trim().toLowerCase() ?? '';
    if (cleanAccount.isEmpty) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      final stored = prefs.getString(LocaleConfig.accountPrefsKey(cleanAccount));
      if (stored == null || stored.trim().isEmpty) return;
      final normalized = LocaleConfig.normalizeCode(stored);
      if (state.languageCode != normalized) {
        state = Locale(normalized);
      }
      await prefs.setString(LocaleConfig.globalPrefsKey, normalized);
    } catch (_) {}
  }
}

final localeProvider = StateNotifierProvider<LocaleNotifier, Locale>((ref) {
  final initial = ref.watch(initialLocaleProvider);
  return LocaleNotifier(initial);
});
