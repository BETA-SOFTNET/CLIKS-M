import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';

/// Secure token and session persistence service.
/// Uses resilient local persistent storage on desktop/web platforms (.bnx_local_store.json)
/// without hardcoded values, reflecting active authenticated user credentials.
class TokenService {
  static const _kAccess = 'bnx_access_token';
  static const _kRefresh = 'bnx_refresh_token';
  static const _kCliksAccess = 'cliks_access_token';
  static const _kCliksRefresh = 'cliks_refresh_token';
  static const _kEmail = 'bnx_user_email';
  static const _kName = 'bnx_user_name';
  static const _kGlobalAvatar = 'bnx_user_avatar_global';
  static const _kSavedAccountsRegistry = 'bnx_saved_accounts_registry';
  static const _kCliksSessionPrefix = 'cliks_session_';
  static const _kExplicitlyLoggedOut = 'bnx_user_explicitly_logged_out';
  static const _kQuickActionShortcuts = 'books_console_enabled_shortcut_ids_v1';

  static String? _cachedAccessToken;
  static String? get cachedAccessToken {
    _ensureFallbackLoaded();
    return _cachedAccessToken;
  }

  static set cachedAccessToken(String? val) {
    _cachedAccessToken = val;
  }

  static final Map<String, String> _memoryFallback = {};
  static bool _fallbackLoaded = false;

  static String _kSettingsKey(String email) =>
      'bnx_user_settings_${email.trim().toLowerCase()}';

  static String _kAvatarKey(String email) =>
      'bnx_user_avatar_${email.trim().toLowerCase()}';

  static String _kBizOnboardedKey(String email) =>
      'bnx_biz_onboarded_${email.trim().toLowerCase()}';

  static File? _resolveFallbackFile() {
    try {
      if (kIsWeb) return null;
      Directory? baseDir;
      if (Platform.isMacOS) {
        final home = Platform.environment['HOME'];
        if (home != null && home.isNotEmpty) {
          baseDir = Directory(
            '$home/Library/Application Support/com.bnxmail.app',
          );
        }
      } else if (Platform.isLinux) {
        final home = Platform.environment['HOME'];
        if (home != null && home.isNotEmpty) {
          baseDir = Directory('$home/.config/com.bnxmail.app');
        }
      } else if (Platform.isWindows) {
        final appData = Platform.environment['APPDATA'];
        if (appData != null && appData.isNotEmpty) {
          baseDir = Directory('$appData/com.bnxmail.app');
        }
      }
      baseDir ??= Directory('${Directory.systemTemp.path}/com.bnxmail.app');
      if (!baseDir.existsSync()) {
        baseDir.createSync(recursive: true);
      }
      return File('${baseDir.path}/.bnx_local_store.json');
    } catch (_) {
      return null;
    }
  }

  static void _ensureFallbackLoaded() {
    if (_fallbackLoaded) return;
    _fallbackLoaded = true;
    try {
      final file = _resolveFallbackFile();
      if (file != null && file.existsSync()) {
        final content = file.readAsStringSync();
        if (content.isNotEmpty) {
          final decoded = jsonDecode(content);
          if (decoded is Map) {
            decoded.forEach((k, v) {
              if (k != null && v != null) {
                _memoryFallback[k.toString()] = v.toString();
              }
            });
          }
        }
      }
      if (_memoryFallback.containsKey(_kAccess)) {
        cachedAccessToken = _memoryFallback[_kAccess];
      }
    } catch (e) {
      debugPrint('[TOKEN SERVICE] Fallback storage read error: $e');
    }
  }

  static void _persistFallback() {
    try {
      final file = _resolveFallbackFile();
      if (file != null) {
        file.writeAsStringSync(jsonEncode(_memoryFallback));
      }
    } catch (e) {
      debugPrint('[TOKEN SERVICE] Fallback storage persist error: $e');
    }
  }

  static Future<void> _safeWrite({
    required String key,
    required String value,
  }) async {
    _ensureFallbackLoaded();
    _memoryFallback[key] = value;
    _persistFallback();
  }

  static Future<String?> _safeRead({required String key}) async {
    _ensureFallbackLoaded();
    return _memoryFallback[key];
  }

  static Future<void> _safeDelete({required String key}) async {
    _ensureFallbackLoaded();
    _memoryFallback.remove(key);
    _persistFallback();
  }

  static Future<List<String>?> getQuickActionShortcuts() async {
    try {
      final raw = await _safeRead(key: _kQuickActionShortcuts);
      if (raw == null || raw.isEmpty) return null;
      final decoded = jsonDecode(raw);
      if (decoded is List) {
        return decoded
            .map((e) => e?.toString().trim() ?? '')
            .where((e) => e.isNotEmpty)
            .toList();
      }
    } catch (_) {}
    return null;
  }

  static Future<void> saveQuickActionShortcuts(List<String> ids) async {
    try {
      await _safeWrite(
        key: _kQuickActionShortcuts,
        value: jsonEncode(ids),
      );
    } catch (_) {}
  }

  static Future<void> _safeDeleteAll() async {
    _ensureFallbackLoaded();
    final preserved = <String, String>{};
    _memoryFallback.forEach((k, v) {
      if (k.startsWith('bnx_biz_onboarded_') ||
          k.startsWith('bnx_user_settings_') ||
          k.startsWith('bnx_user_avatar_') ||
          k == _kExplicitlyLoggedOut ||
          k == _kSavedAccountsRegistry) {
        preserved[k] = v;
      }
    });
    _memoryFallback.clear();
    _memoryFallback.addAll(preserved);
    _persistFallback();
  }

  // ── Tokens ─────────────────────────────────────────────────────────────────

  static Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    cachedAccessToken = accessToken;
    await _safeWrite(key: _kAccess, value: accessToken);
    await _safeWrite(key: _kRefresh, value: refreshToken);
  }

  static Future<String?> getAccessToken() async {
    if (cachedAccessToken != null && cachedAccessToken!.isNotEmpty) {
      return cachedAccessToken;
    }
    _ensureFallbackLoaded();
    cachedAccessToken = await _safeRead(key: _kAccess);
    return cachedAccessToken;
  }

  static Future<String?> getRefreshToken() async => _safeRead(key: _kRefresh);

  static Future<bool> saveCliksTokens({
    required String accessToken,
    String refreshToken = '',
    String? accountKey,
    String? expectedBnxAccessToken,
  }) async {
    _ensureFallbackLoaded();
    final email = _memoryFallback[_kEmail]?.trim().toLowerCase() ?? '';
    if (email.isEmpty ||
        (accountKey != null && accountKey.trim().toLowerCase() != email) ||
        (expectedBnxAccessToken != null &&
            activeBnxTokenForCliks(email) != expectedBnxAccessToken)) {
      return false;
    }
    _memoryFallback['$_kCliksSessionPrefix$email'] = jsonEncode({
      'accessToken': accessToken.trim(),
      'refreshToken': refreshToken.trim(),
    });
    _memoryFallback.remove(_kCliksAccess);
    _memoryFallback.remove(_kCliksRefresh);
    _persistFallback();
    return true;
  }

  static String? activeBnxTokenForCliks(String accountKey) {
    _ensureFallbackLoaded();
    if (_memoryFallback[_kExplicitlyLoggedOut] == 'true' ||
        _memoryFallback[_kEmail]?.trim().toLowerCase() != accountKey) {
      return null;
    }
    final token = _cachedAccessToken ?? _memoryFallback[_kAccess];
    return isUsableSessionToken(token) ? token : null;
  }

  static Future<String?> getCliksAccessToken({String? accountKey}) async {
    final cliksToken = _readCliksSession(
      accountKey: accountKey,
    )?['accessToken'];
    return isUsableSessionToken(cliksToken) ? cliksToken : null;
  }

  static Future<String?> getCliksRefreshToken() async =>
      _readCliksSession()?['refreshToken'];

  static Map<String, String>? _readCliksSession({String? accountKey}) {
    _ensureFallbackLoaded();
    final email = _memoryFallback[_kEmail]?.trim().toLowerCase() ?? '';
    if (email.isEmpty ||
        (accountKey != null && accountKey.trim().toLowerCase() != email)) {
      return null;
    }
    final saved = _memoryFallback['$_kCliksSessionPrefix$email'];
    if (saved != null) {
      try {
        return Map<String, String>.from(jsonDecode(saved) as Map);
      } on FormatException {
        return null;
      } on TypeError {
        return null;
      }
    }
    final legacyAccess = _memoryFallback[_kCliksAccess];
    if (legacyAccess == null) return null;
    return {
      'accessToken': legacyAccess,
      'refreshToken': _memoryFallback[_kCliksRefresh] ?? '',
    };
  }

  static void _migrateLegacyCliksSession(String? email) {
    final accessToken = _memoryFallback.remove(_kCliksAccess);
    final refreshToken = _memoryFallback.remove(_kCliksRefresh);
    if (email == null || email.isEmpty || !isUsableSessionToken(accessToken)) {
      return;
    }
    _memoryFallback.putIfAbsent(
      '$_kCliksSessionPrefix$email',
      () => jsonEncode({
        'accessToken': accessToken,
        'refreshToken': refreshToken ?? '',
      }),
    );
  }

  static Future<void> clearCliksTokens() async {
    _ensureFallbackLoaded();
    final email = _memoryFallback[_kEmail]?.trim().toLowerCase();
    if (email != null) _memoryFallback.remove('$_kCliksSessionPrefix$email');
    _memoryFallback.remove(_kCliksAccess);
    _memoryFallback.remove(_kCliksRefresh);
    _persistFallback();
  }

  // Reject the synthetic offline/dev tokens generated by the old code.
  // Only the backend can verify the authenticity and expiry of a real token.
  static bool isUsableSessionToken(String? token) {
    final value = token?.trim() ?? '';
    return value.isNotEmpty &&
        !value.startsWith('token_') &&
        !value.startsWith('offline_token_');
  }

  static Future<void> clearTokens() async {
    _ensureFallbackLoaded();
    cachedAccessToken = null;
    await _safeDelete(key: _kAccess);
    await _safeDelete(key: _kRefresh);
    await clearCliksTokens();
    final email = _memoryFallback[_kEmail];
    final accounts = await getSavedAccountsFromRegistry();
    for (final account in accounts) {
      if (account['email'] == email) {
        account.remove('accessToken');
        account.remove('refreshToken');
      }
    }
    await _safeWrite(key: _kSavedAccountsRegistry, value: jsonEncode(accounts));
  }

  static Future<void> clearAll() async {
    cachedAccessToken = null;
    await _safeDeleteAll();
  }

  static Future<bool> isLoggedIn() async {
    final token = await getAccessToken();
    return isUsableSessionToken(token);
  }

  static Future<bool> isExplicitlyLoggedOut() async {
    _ensureFallbackLoaded();
    final val = await _safeRead(key: _kExplicitlyLoggedOut);
    return val == 'true';
  }

  static Future<void> setExplicitlyLoggedOut(bool value) async {
    _ensureFallbackLoaded();
    if (value) {
      await _safeWrite(key: _kExplicitlyLoggedOut, value: 'true');
    } else {
      await _safeDelete(key: _kExplicitlyLoggedOut);
    }
  }

  // ── User Info & Active Session ─────────────────────────────────────────────

  static Future<String?> getUserEmail() async {
    final email = await _safeRead(key: _kEmail);
    if (email != null && email.isNotEmpty) return email;
    final registry = await getSavedAccountsFromRegistry();
    if (registry.isNotEmpty) {
      final regEmail = registry.first['email']?.toString();
      if (regEmail != null && regEmail.isNotEmpty) return regEmail;
    }
    return null;
  }

  static Future<String?> getUserName() async {
    final name = await _safeRead(key: _kName);
    if (name != null && name.isNotEmpty) return name;
    final email = await getUserEmail();
    if (email != null && email.isNotEmpty) {
      return email.split('@').first;
    }
    return null;
  }

  static Future<void> saveUserInfo({String? email, String? name}) async {
    if (email != null && email.isNotEmpty) {
      final cleanEmail = email.trim().toLowerCase();
      _ensureFallbackLoaded();
      final previous = _memoryFallback[_kEmail]?.trim().toLowerCase();
      if (previous != cleanEmail) _migrateLegacyCliksSession(previous);
      await _safeWrite(key: _kEmail, value: cleanEmail);
      final token = await getAccessToken();
      if (token != null && token.isNotEmpty) {
        await saveAccountToRegistry({
          'id': cleanEmail,
          'email': cleanEmail,
          'name': name ?? cleanEmail.split('@').first,
          'accessToken': token,
          'refreshToken': await getRefreshToken() ?? '',
          'isPrimary': true,
        });
      }
    }
    if (name != null && name.isNotEmpty) {
      await _safeWrite(key: _kName, value: name);
    }
  }

  // ── User Avatar ────────────────────────────────────────────────────────────

  static Future<String?> getUserAvatar(String email) async {
    final cleanEmail = email.trim().toLowerCase();
    if (cleanEmail.isNotEmpty) {
      final val = await _safeRead(key: _kAvatarKey(cleanEmail));
      if (val != null && val.isNotEmpty) return val;
    }
    final globalVal = await _safeRead(key: _kGlobalAvatar);
    return (globalVal != null && globalVal.isNotEmpty) ? globalVal : null;
  }

  static Future<void> saveUserAvatar(String email, String avatar) async {
    final cleanEmail = email.trim().toLowerCase();
    if (avatar.isNotEmpty) {
      await _safeWrite(key: _kGlobalAvatar, value: avatar);
      if (cleanEmail.isNotEmpty) {
        await _safeWrite(key: _kAvatarKey(cleanEmail), value: avatar);
      }
    } else {
      await _safeDelete(key: _kGlobalAvatar);
      if (cleanEmail.isNotEmpty) {
        await _safeDelete(key: _kAvatarKey(cleanEmail));
      }
    }
  }

  // ── User Settings ──────────────────────────────────────────────────────────

  static Future<Map<String, dynamic>?> getUserSettings(String email) async {
    final cleanEmail = email.trim().toLowerCase();
    if (cleanEmail.isEmpty) return null;
    final str = await _safeRead(key: _kSettingsKey(cleanEmail));
    if (str != null && str.isNotEmpty) {
      try {
        final decoded = jsonDecode(str);
        if (decoded is Map<String, dynamic>) return decoded;
        if (decoded is Map) return Map<String, dynamic>.from(decoded);
      } catch (_) {}
    }
    return null;
  }

  static Future<void> saveUserSettings(
    String email,
    Map<String, dynamic> data,
  ) async {
    final cleanEmail = email.trim().toLowerCase();
    if (cleanEmail.isNotEmpty) {
      final existing = await getUserSettings(cleanEmail) ?? {};
      final merged = {...existing, ...data};
      await _safeWrite(
        key: _kSettingsKey(cleanEmail),
        value: jsonEncode(merged),
      );
    }
  }

  // ── Multi-Account Registry ─────────────────────────────────────────────────

  static Future<List<Map<String, dynamic>>>
  getSavedAccountsFromRegistry() async {
    final raw = await _safeRead(key: _kSavedAccountsRegistry);
    if (raw == null || raw.isEmpty) return [];
    try {
      final decoded = jsonDecode(raw);
      if (decoded is List) {
        return decoded.map((e) => Map<String, dynamic>.from(e as Map)).toList();
      }
    } catch (_) {}
    return [];
  }

  static Future<void> saveAccountToRegistry(
    Map<String, dynamic> account,
  ) async {
    final email = (account['email']?.toString() ?? '').trim().toLowerCase();
    if (email.isEmpty) return;
    final existing = await getSavedAccountsFromRegistry();
    final updated = existing
        .where((a) => (a['email']?.toString() ?? '').toLowerCase() != email)
        .toList();
    final previous = existing.where((a) => a['email'] == email).firstOrNull;
    updated.add({...?previous, ...account, 'email': email, 'id': email});
    await _safeWrite(key: _kSavedAccountsRegistry, value: jsonEncode(updated));
  }

  static Future<void> removeAccountFromRegistry(String email) async {
    final cleanEmail = email.trim().toLowerCase();
    final existing = await getSavedAccountsFromRegistry();
    final updated = existing
        .where(
          (a) => (a['email']?.toString() ?? '').toLowerCase() != cleanEmail,
        )
        .toList();
    await _safeWrite(key: _kSavedAccountsRegistry, value: jsonEncode(updated));
    if (_memoryFallback[_kEmail]?.trim().toLowerCase() == cleanEmail) {
      await clearCliksTokens();
    } else {
      await _safeDelete(key: '$_kCliksSessionPrefix$cleanEmail');
    }
  }

  static Future<void> switchActiveAccountSession(String id) async {
    final clean = id.trim().toLowerCase();
    final previous = (await getUserEmail())?.trim().toLowerCase();
    final accounts = await getSavedAccountsFromRegistry();
    final target = accounts.firstWhere(
      (a) => (a['email']?.toString() ?? '').toLowerCase() == clean,
      orElse: () => {},
    );
    if (previous != clean) {
      _migrateLegacyCliksSession(previous);
      final outgoingAccess = _memoryFallback.remove(_kAccess);
      final outgoingRefresh = _memoryFallback.remove(_kRefresh);
      for (final account in accounts) {
        if (account['email'] == previous &&
            isUsableSessionToken(outgoingAccess)) {
          account['accessToken'] = outgoingAccess;
          account['refreshToken'] = outgoingRefresh ?? '';
        }
      }
      final accessToken = target['accessToken']?.toString();
      cachedAccessToken = accessToken;
      if (isUsableSessionToken(accessToken)) {
        _memoryFallback[_kAccess] = accessToken!;
        _memoryFallback[_kRefresh] = target['refreshToken']?.toString() ?? '';
      }
    }
    _memoryFallback[_kEmail] = clean;
    _memoryFallback[_kName] =
        target['name']?.toString() ?? clean.split('@').first;

    final updated = accounts.map((acc) {
      final accEmail = (acc['email']?.toString() ?? '').toLowerCase();
      return {...acc, 'isPrimary': accEmail == clean};
    }).toList();
    await _safeWrite(key: _kSavedAccountsRegistry, value: jsonEncode(updated));
  }

  // ── Business Onboarding ────────────────────────────────────────────────────

  static Future<void> setBusinessOnboardingCompleted(
    String email, {
    bool completed = true,
  }) async {
    final clean = email.trim().toLowerCase();
    if (clean.isNotEmpty) {
      await _safeWrite(
        key: _kBizOnboardedKey(clean),
        value: completed ? 'true' : 'false',
      );
    }
  }

  static Future<bool> isBusinessOnboardingCompleted(String email) async {
    final clean = email.trim().toLowerCase();
    if (clean.isEmpty) return false;
    final val = await _safeRead(key: _kBizOnboardedKey(clean));
    return val == 'true';
  }
}
