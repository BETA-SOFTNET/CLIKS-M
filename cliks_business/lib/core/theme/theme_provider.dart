import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Immutable appearance preferences model for Settings -> Appearance.
@immutable
class AppearancePreferences {
  final ThemeMode themeMode;
  final bool compactMode;
  final String fontSize; // 'Small', 'Medium', 'Large'

  const AppearancePreferences({
    this.themeMode = ThemeMode.light,
    this.compactMode = false,
    this.fontSize = 'Medium',
  });

  bool get isDarkMode => themeMode == ThemeMode.dark;

  AppearancePreferences copyWith({
    ThemeMode? themeMode,
    bool? compactMode,
    String? fontSize,
  }) {
    return AppearancePreferences(
      themeMode: themeMode ?? this.themeMode,
      compactMode: compactMode ?? this.compactMode,
      fontSize: fontSize ?? this.fontSize,
    );
  }
}

class ThemeConfig {
  const ThemeConfig._();

  static const String globalPrefsKey = 'cliks_app_theme_mode_v1';

  static String accountPrefsKey(String accountKey) =>
      'cliks_app_theme_mode_v1_${accountKey.trim().toLowerCase()}';

  static ThemeMode normalizeThemeMode(String? raw) {
    final cleaned = (raw ?? '').trim().toLowerCase();
    if (cleaned == 'dark' || cleaned == 'thememode.dark') {
      return ThemeMode.dark;
    }
    return ThemeMode.light;
  }

  static String serializeThemeMode(ThemeMode mode) =>
      mode == ThemeMode.dark ? 'dark' : 'light';

  /// Loads the persisted startup theme before `runApp()` so the first frame
  /// renders in the saved theme without a light-mode flash.
  static Future<ThemeMode> loadInitialThemeMode({String? accountKey}) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final cleanAccount = accountKey?.trim().toLowerCase() ?? '';
      String? stored;
      if (cleanAccount.isNotEmpty) {
        stored = prefs.getString(accountPrefsKey(cleanAccount));
      }
      stored ??= prefs.getString(globalPrefsKey);
      return normalizeThemeMode(stored);
    } catch (_) {
      return ThemeMode.light;
    }
  }
}

/// Overridden in `main()` with the preloaded startup theme mode.
final initialThemeModeProvider = Provider<ThemeMode>(
  (ref) => ThemeMode.light,
);

/// Single authoritative Riverpod source of global application [ThemeMode].
class ThemeModeNotifier extends StateNotifier<ThemeMode> {
  ThemeModeNotifier(super.initial);

  bool get isDarkMode => state == ThemeMode.dark;

  /// Updates the global [ThemeMode] and persists it to [SharedPreferences]
  /// (both globally and for [accountKey] when provided).
  Future<void> setThemeMode(
    ThemeMode mode, {
    String? accountKey,
  }) async {
    if (state != mode) {
      state = mode;
    }
    try {
      final prefs = await SharedPreferences.getInstance();
      final serialized = ThemeConfig.serializeThemeMode(mode);
      await prefs.setString(ThemeConfig.globalPrefsKey, serialized);
      final cleanAccount = accountKey?.trim().toLowerCase() ?? '';
      if (cleanAccount.isNotEmpty) {
        await prefs.setString(
          ThemeConfig.accountPrefsKey(cleanAccount),
          serialized,
        );
      }
    } catch (_) {}
  }

  Future<void> setDarkMode(
    bool enabled, {
    String? accountKey,
  }) {
    return setThemeMode(
      enabled ? ThemeMode.dark : ThemeMode.light,
      accountKey: accountKey,
    );
  }

  /// Restores the saved theme for [accountKey] on account switch/login
  /// without letting one account overwrite another account's preference.
  Future<void> loadForAccount(String? accountKey) async {
    final cleanAccount = accountKey?.trim().toLowerCase() ?? '';
    if (cleanAccount.isEmpty) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      final stored = prefs.getString(ThemeConfig.accountPrefsKey(cleanAccount));
      if (stored == null || stored.trim().isEmpty) return;
      final nextMode = ThemeConfig.normalizeThemeMode(stored);
      if (state != nextMode) {
        state = nextMode;
      }
      await prefs.setString(
        ThemeConfig.globalPrefsKey,
        ThemeConfig.serializeThemeMode(nextMode),
      );
    } catch (_) {}
  }
}

final themeModeProvider = StateNotifierProvider<ThemeModeNotifier, ThemeMode>(
  (ref) {
    final initial = ref.watch(initialThemeModeProvider);
    return ThemeModeNotifier(initial);
  },
);
