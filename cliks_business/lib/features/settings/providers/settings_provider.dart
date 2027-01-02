import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/localization/locale_provider.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/theme/theme_provider.dart';
import '../../billing/providers/income_api_provider.dart';
import '../pages/settings_models.dart';
import '../repositories/settings_repository.dart';

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  return const SettingsRepository();
});

@immutable
class CliksSettingsState {
  final String accountKey;
  final bool isLoading;
  final SettingsBundleData bundle;
  final String? errorMessage;

  final Map<String, Object?> extraFields;

  const CliksSettingsState({
    required this.accountKey,
    this.isLoading = false,
    this.bundle = const SettingsBundleData(),
    this.extraFields = const {},
    this.errorMessage,
  });

  static String _currencyLabel(String raw) {
    final code = raw.trim().toUpperCase();
    if (code.startsWith('USD')) return 'USD — US Dollar';
    if (code.startsWith('EUR')) return 'EUR — Euro';
    if (code.startsWith('GBP')) return 'GBP — British Pound';
    return 'INR — Indian Rupee';
  }

  static String _currencyCode(String label) {
    final upper = label.trim().toUpperCase();
    if (upper.startsWith('USD')) return 'USD';
    if (upper.startsWith('EUR')) return 'EUR';
    if (upper.startsWith('GBP')) return 'GBP';
    return 'INR';
  }

  static String _languageLabel(String raw) => LocaleConfig.labelForCode(raw);

  static String _languageCode(String label) => LocaleConfig.normalizeCode(label);

  SettingsSnapshot toSnapshot({
    String? activeLanguageCode,
    bool? activeDarkMode,
  }) {
    final s = bundle.settings;
    final p = bundle.profile;
    final st = bundle.storage;
    final effectiveLanguage =
        (activeLanguageCode != null && activeLanguageCode.isNotEmpty)
            ? activeLanguageCode
            : s.language;
    return SettingsSnapshot(
      accountKey: accountKey,
      fields: {
        ...extraFields,
        SettingField.fullName: p.name,
        SettingField.email: extraFields[SettingField.email] ?? p.email,
        SettingField.phone: p.phone,
        SettingField.applicationName:
            extraFields[SettingField.applicationName] ?? 'CLIKS Business',
        SettingField.currency: _currencyLabel(s.currency),
        SettingField.timezone:
            extraFields[SettingField.timezone] ?? 'Asia/Kolkata (IST)',
        SettingField.language: _languageLabel(effectiveLanguage),
        SettingField.dateFormat:
            extraFields[SettingField.dateFormat] ?? 'DD/MM/YYYY',
        SettingField.numberFormat:
            extraFields[SettingField.numberFormat] ?? '1,00,000.00',
        SettingField.emailNotifications: s.notificationsEnabled,
        SettingField.pushNotifications:
            (extraFields[SettingField.pushNotifications] as bool?) ?? true,
        SettingField.smsNotifications:
            (extraFields[SettingField.smsNotifications] as bool?) ?? false,
        SettingField.weeklyReports:
            (extraFields[SettingField.weeklyReports] as bool?) ?? false,
        SettingField.emailDigest:
            (extraFields[SettingField.emailDigest] as bool?) ?? true,
        SettingField.twoFactor:
            (extraFields[SettingField.twoFactor] as bool?) ?? false,
        SettingField.darkMode:
            activeDarkMode ?? (s.theme.toLowerCase() == 'dark'),
        SettingField.compactMode:
            (extraFields[SettingField.compactMode] as bool?) ?? false,
        SettingField.developerMode:
            (extraFields[SettingField.developerMode] as bool?) ?? false,
      },
      editableFields: const {
        SettingField.fullName,
        SettingField.businessName,
        SettingField.email,
        SettingField.phone,
        SettingField.gstNumber,
        SettingField.website,
        SettingField.companyAddress,
        SettingField.city,
        SettingField.applicationName,
        SettingField.currency,
        SettingField.timezone,
        SettingField.language,
        SettingField.dateFormat,
        SettingField.numberFormat,
        SettingField.currentPassword,
        SettingField.newPassword,
        SettingField.confirmPassword,
        SettingField.sessionTimeout,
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
      options: const {
        SettingField.currency: [
          'INR — Indian Rupee',
          'USD — US Dollar',
          'EUR — Euro',
          'GBP — British Pound',
        ],
        SettingField.language: LocaleConfig.dropdownLabels,
        SettingField.timezone: [
          'Asia/Kolkata (IST)',
          'UTC',
          'America/New_York (EST)',
          'Europe/London (GMT)',
        ],
        SettingField.dateFormat: ['DD/MM/YYYY', 'MM/DD/YYYY', 'YYYY-MM-DD'],
        SettingField.numberFormat: [
          '1,00,000.00',
          '100,000.00',
          '1.00.000,00',
        ],
        SettingField.sessionTimeout: ['15 min', '30 min', '1 hour', 'Never'],
        SettingField.fontSize: ['Small', 'Medium', 'Large'],
      },
      currentPlan: bundle.profile.currentPlan ??
          ((st != null && st.plan.isNotEmpty) ? st.plan : null),
      renewalDate: bundle.profile.renewalDate,
      subscriptionStatus: bundle.profile.subscriptionStatus,
    );
  }

  CliksSettingsState copyWith({
    bool? isLoading,
    SettingsBundleData? bundle,
    Map<String, Object?>? extraFields,
    String? errorMessage,
    bool clearError = false,
  }) {
    return CliksSettingsState(
      accountKey: accountKey,
      isLoading: isLoading ?? this.isLoading,
      bundle: bundle ?? this.bundle,
      extraFields: extraFields ?? this.extraFields,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

class CliksSettingsNotifier extends StateNotifier<CliksSettingsState> {
  final SettingsRepository _repository;
  final Future<void> Function(String languageCode)? _onLanguageApplied;
  final Future<void> Function(bool isDarkMode)? _onThemeApplied;
  int _gen = 0;

  CliksSettingsNotifier({
    required this._repository,
    required String accountKey,
    this._onLanguageApplied,
    this._onThemeApplied,
  }) : super(CliksSettingsState(accountKey: accountKey)) {
    if (accountKey.isNotEmpty) {
      refresh();
    }
  }

  Future<void> refresh() async {
    if (state.accountKey.isEmpty) return;
    final gen = ++_gen;
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final bundle = await _repository.fetchAll(accountKey: state.accountKey);
      if (!mounted || gen != _gen) return;
      state = state.copyWith(isLoading: false, bundle: bundle);
    } catch (e) {
      if (!mounted || gen != _gen) return;
      state = state.copyWith(isLoading: false, errorMessage: e.toString());
    }
  }

  Future<void> saveChanges(Map<String, Object?> changes) async {
    if (state.accountKey.isEmpty) return;

    var nextProfile = state.bundle.profile;
    var nextSettings = state.bundle.settings;

    if (changes.containsKey(SettingField.fullName) ||
        changes.containsKey(SettingField.phone)) {
      final name =
          changes[SettingField.fullName]?.toString() ?? nextProfile.name;
      final phone =
          changes[SettingField.phone]?.toString() ?? nextProfile.phone;
      final updated = await _repository.updateProfile(
        accountKey: state.accountKey,
        name: name,
        phone: phone,
      );
      nextProfile = UserProfileData(
        name: updated.name,
        email: nextProfile.email,
        phone: updated.phone,
      );
    }

    if (changes.containsKey(SettingField.currency) ||
        changes.containsKey(SettingField.language) ||
        changes.containsKey(SettingField.emailNotifications) ||
        changes.containsKey(SettingField.darkMode)) {
      final rawCurrency = changes[SettingField.currency]?.toString();
      final currency = rawCurrency != null
          ? CliksSettingsState._currencyCode(rawCurrency)
          : nextSettings.currency;
      final rawLanguage = changes[SettingField.language]?.toString();
      final language = rawLanguage != null
          ? CliksSettingsState._languageCode(rawLanguage)
          : LocaleConfig.normalizeCode(nextSettings.language);
      final notificationsEnabled =
          changes[SettingField.emailNotifications] is bool
          ? changes[SettingField.emailNotifications] as bool
          : nextSettings.notificationsEnabled;
      final theme = changes.containsKey(SettingField.darkMode)
          ? ((changes[SettingField.darkMode] == true) ? 'dark' : 'light')
          : nextSettings.theme;

      try {
        nextSettings = await _repository.updateSettings(
          accountKey: state.accountKey,
          currency: currency,
          language: language,
          notificationsEnabled: notificationsEnabled,
          theme: theme,
        );
      } on ApiException catch (e) {
        // If the backend validates language against a smaller enum and
        // rejects a supported frontend locale with HTTP 400, persist the
        // remaining settings with `'en'` on the server while keeping the
        // chosen language locally in SharedPreferences.
        if (e.statusCode == 400 &&
            rawLanguage != null &&
            language != 'en' &&
            e.message.toLowerCase().contains('language')) {
          nextSettings = await _repository.updateSettings(
            accountKey: state.accountKey,
            currency: currency,
            language: 'en',
            notificationsEnabled: notificationsEnabled,
            theme: theme,
          );
        } else {
          rethrow;
        }
      }

      if (rawLanguage != null) {
        await _onLanguageApplied?.call(language);
      }
      if (changes.containsKey(SettingField.darkMode)) {
        await _onThemeApplied?.call(theme == 'dark');
      }
    }

    final nextExtra = Map<String, Object?>.from(state.extraFields)
      ..addAll(changes);

    state = state.copyWith(
      extraFields: nextExtra,
      bundle: SettingsBundleData(
        settings: nextSettings,
        profile: nextProfile,
        storage: state.bundle.storage,
      ),
    );
  }
}

final cliksSettingsProvider =
    StateNotifierProvider.autoDispose<CliksSettingsNotifier, CliksSettingsState>(
      (ref) {
        final accountKey = ref.watch(incomeAccountKeyProvider) ?? '';
        final repo = ref.watch(settingsRepositoryProvider);
        return CliksSettingsNotifier(
          repository: repo,
          accountKey: accountKey,
          onLanguageApplied: (code) => ref
              .read(localeProvider.notifier)
              .setLocaleCode(code, accountKey: accountKey),
          onThemeApplied: (isDark) => ref
              .read(themeModeProvider.notifier)
              .setDarkMode(isDark, accountKey: accountKey),
        );
      },
    );
