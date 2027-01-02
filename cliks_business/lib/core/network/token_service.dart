import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Abstraction over encrypted key-value storage so tests can inject an
/// in-memory or failing store without platform channels.
abstract class SecureKeyValueStore {
  Future<String?> read(String key);
  Future<void> write(String key, String value);
  Future<void> delete(String key);
  Future<Map<String, String>> readAll();
}

class _FlutterSecureStorageAdapter implements SecureKeyValueStore {
  static const FlutterSecureStorage _storage = FlutterSecureStorage(
    aOptions: AndroidOptions(),
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.first_unlock_this_device,
    ),
    mOptions: MacOsOptions(
      accessibility: KeychainAccessibility.first_unlock_this_device,
    ),
  );

  @override
  Future<String?> read(String key) => _storage.read(key: key);

  @override
  Future<void> write(String key, String value) =>
      _storage.write(key: key, value: value);

  @override
  Future<void> delete(String key) => _storage.delete(key: key);

  @override
  Future<Map<String, String>> readAll() => _storage.readAll();
}

class _WebVolatileSessionStore implements SecureKeyValueStore {
  final Map<String, String> _memory = <String, String>{};

  @override
  Future<String?> read(String key) async => _memory[key];

  @override
  Future<void> write(String key, String value) async {
    _memory[key] = value;
  }

  @override
  Future<void> delete(String key) async {
    _memory.remove(key);
  }

  @override
  Future<Map<String, String>> readAll() async =>
      Map<String, String>.from(_memory);
}

/// Secure token and session persistence service.
///
/// - On Android, iOS, macOS, Windows, and Linux: uses `FlutterSecureStorage`
///   (Keystore / Keychain / DPAPI / libsecret) with zero plaintext fallback.
/// - On Flutter Web (`kIsWeb`): keeps tokens in volatile memory only (never
///   `localStorage` or `sessionStorage`), pending backend `HttpOnly; Secure`
///   cookie sessions.
/// - Automatically migrates legacy `.bnx_local_store.json` plaintext sessions
///   into secure storage and deletes the legacy file only after verification.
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
  static const _kAccountTokensPrefix = 'bnx_acct_tokens_';
  static const _kExplicitlyLoggedOut = 'bnx_user_explicitly_logged_out';
  static const _kQuickActionShortcuts = 'books_console_enabled_shortcut_ids_v1';

  static final SecureKeyValueStore _defaultNativeStore =
      _FlutterSecureStorageAdapter();
  static final SecureKeyValueStore _webVolatileStore =
      _WebVolatileSessionStore();
  static SecureKeyValueStore? _testStoreOverride;

  static SecureKeyValueStore get _store {
    if (_testStoreOverride != null) return _testStoreOverride!;
    if (kIsWeb) return _webVolatileStore;
    return _defaultNativeStore;
  }

  static String? cachedAccessToken;

  /// In-memory read-through cache populated exclusively from [_store].
  /// Never persisted to plaintext files.
  static final Map<String, String> _cache = <String, String>{};
  static bool _initialized = false;
  static Future<void>? _initFuture;
  static Future<void>? _migrationFuture;
  static bool _migrationDone = false;
  static bool _storageFailed = false;

  static bool get hasStorageFailure => _storageFailed;

  @visibleForTesting
  static void setSecureStoreForTest(SecureKeyValueStore? store) {
    _testStoreOverride = store;
    _cache.clear();
    cachedAccessToken = null;
    _initialized = false;
    _initFuture = null;
    _migrationFuture = null;
    _migrationDone = false;
    _storageFailed = false;
  }

  static String _kSettingsKey(String email) =>
      'bnx_user_settings_${email.trim().toLowerCase()}';

  static String _kAvatarKey(String email) =>
      'bnx_user_avatar_${email.trim().toLowerCase()}';

  static String _kBizOnboardedKey(String email) =>
      'bnx_biz_onboarded_${email.trim().toLowerCase()}';

  static String _kAccountTokensKey(String email) =>
      '$_kAccountTokensPrefix${email.trim().toLowerCase()}';

  static String _kQuickActionShortcutsFor(String accountKey) =>
      '${_kQuickActionShortcuts}_${accountKey.trim().toLowerCase()}';

  static File? _resolveLegacyPlaintextFile() {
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
      return File('${baseDir.path}/.bnx_local_store.json');
    } catch (_) {
      return null;
    }
  }

  /// Ensures secure storage is loaded and any legacy `.bnx_local_store.json`
  /// credentials have been safely migrated and verified before deletion.
  static Future<void> ensureInitialized() {
    if (_initialized) return Future<void>.value();
    return _initFuture ??= _performInit().whenComplete(() {
      _initFuture = null;
    });
  }

  static Future<void> _performInit() async {
    try {
      final all = await _store.readAll();
      _cache
        ..clear()
        ..addAll(all);
      _storageFailed = false;
    } catch (e) {
      _storageFailed = true;
      _cache.clear();
      cachedAccessToken = null;
      if (kDebugMode) {
        debugPrint('[TOKEN SERVICE] Secure storage read error: ${e.runtimeType}');
      }
      return;
    }

    await _migrateLegacyFileIfNeeded();

    final access = _cache[_kAccess];
    if (isUsableSessionToken(access)) {
      cachedAccessToken = access;
    } else {
      cachedAccessToken = null;
    }
    _initialized = true;
  }

  static Future<void> _migrateLegacyFileIfNeeded() {
    if (_migrationDone || kIsWeb || _testStoreOverride != null) {
      _migrationDone = true;
      return Future<void>.value();
    }
    return _migrationFuture ??= _runLegacyMigration().whenComplete(() {
      _migrationFuture = null;
    });
  }

  static Future<void> _runLegacyMigration() async {
    final legacyFile = _resolveLegacyPlaintextFile();
    if (legacyFile == null || !legacyFile.existsSync()) {
      _migrationDone = true;
      return;
    }

    try {
      final rawContent = await legacyFile.readAsString();
      if (rawContent.trim().isEmpty) {
        await legacyFile.delete();
        _migrationDone = true;
        return;
      }

      final decoded = jsonDecode(rawContent);
      if (decoded is! Map) {
        _migrationDone = true;
        return;
      }

      final legacyMap = <String, String>{};
      decoded.forEach((k, v) {
        if (k != null && v != null) {
          legacyMap[k.toString()] = v.toString();
        }
      });

      // Extract per-account tokens out of legacy registry JSON into isolated
      // per-account secure keys so registry metadata does not hold secrets.
      final rawRegistry = legacyMap[_kSavedAccountsRegistry];
      if (rawRegistry != null && rawRegistry.isNotEmpty) {
        try {
          final regList = jsonDecode(rawRegistry);
          if (regList is List) {
            final sanitizedRegistry = <Map<String, dynamic>>[];
            for (final item in regList) {
              if (item is! Map) continue;
              final entry = Map<String, dynamic>.from(item);
              final email =
                  (entry['email']?.toString() ?? '').trim().toLowerCase();
              final accAccess = entry.remove('accessToken')?.toString();
              final accRefresh = entry.remove('refreshToken')?.toString() ?? '';
              if (email.isNotEmpty && isUsableSessionToken(accAccess)) {
                final tokKey = _kAccountTokensKey(email);
                if (!_cache.containsKey(tokKey)) {
                  final tokJson = jsonEncode({
                    'accessToken': accAccess!.trim(),
                    'refreshToken': accRefresh.trim(),
                  });
                  await _store.write(tokKey, tokJson);
                  _cache[tokKey] = tokJson;
                }
              }
              if (email.isNotEmpty) {
                sanitizedRegistry.add(entry);
              }
            }
            legacyMap[_kSavedAccountsRegistry] = jsonEncode(sanitizedRegistry);
          }
        } catch (_) {}
      }

      for (final entry in legacyMap.entries) {
        if (!_cache.containsKey(entry.key) || _cache[entry.key]!.isEmpty) {
          await _store.write(entry.key, entry.value);
          _cache[entry.key] = entry.value;
        }
      }

      // Verify active access token survived secure write before deleting plaintext.
      final expectedAccess = legacyMap[_kAccess];
      if (isUsableSessionToken(expectedAccess)) {
        final verified = await _store.read(_kAccess);
        if (verified == null || verified.isEmpty) {
          throw StateError('Secure storage verification failed.');
        }
      }

      await legacyFile.delete();
      _migrationDone = true;
    } catch (e) {
      _storageFailed = true;
      if (kDebugMode) {
        debugPrint(
          '[TOKEN SERVICE] Legacy session migration failed: ${e.runtimeType}',
        );
      }
    }
  }

  static Future<void> _safeWrite({
    required String key,
    required String value,
  }) async {
    await ensureInitialized();
    try {
      await _store.write(key, value);
      _cache[key] = value;
      _storageFailed = false;
    } catch (e) {
      _storageFailed = true;
      if (kDebugMode) {
        debugPrint('[TOKEN SERVICE] Secure write failed: ${e.runtimeType}');
      }
      rethrow;
    }
  }

  static Future<String?> _safeRead({required String key}) async {
    await ensureInitialized();
    if (_cache.containsKey(key)) return _cache[key];
    try {
      final val = await _store.read(key);
      if (val != null) {
        _cache[key] = val;
      }
      _storageFailed = false;
      return val;
    } catch (e) {
      _storageFailed = true;
      if (kDebugMode) {
        debugPrint('[TOKEN SERVICE] Secure read failed: ${e.runtimeType}');
      }
      return null;
    }
  }

  static Future<void> _safeDelete({required String key}) async {
    await ensureInitialized();
    try {
      await _store.delete(key);
      _cache.remove(key);
      _storageFailed = false;
    } catch (e) {
      _storageFailed = true;
      if (kDebugMode) {
        debugPrint('[TOKEN SERVICE] Secure delete failed: ${e.runtimeType}');
      }
    }
  }

  static Future<List<String>?> getQuickActionShortcuts({
    String? accountKey,
  }) async {
    try {
      final resolvedKey =
          (accountKey ?? await getUserEmail() ?? '').trim().toLowerCase();
      if (resolvedKey.isEmpty) return null;
      final raw = await _safeRead(key: _kQuickActionShortcutsFor(resolvedKey));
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

  static Future<void> saveQuickActionShortcuts(
    List<String> ids, {
    String? accountKey,
  }) async {
    try {
      final resolvedKey =
          (accountKey ?? await getUserEmail() ?? '').trim().toLowerCase();
      if (resolvedKey.isEmpty) return;
      await _safeWrite(
        key: _kQuickActionShortcutsFor(resolvedKey),
        value: jsonEncode(ids),
      );
    } catch (_) {}
  }

  static Future<void> _safeDeleteAll() async {
    await ensureInitialized();
    final keysToDelete = _cache.keys.where((k) {
      return !(k.startsWith('bnx_biz_onboarded_') ||
          k.startsWith('bnx_user_settings_') ||
          k.startsWith('bnx_user_avatar_') ||
          k.startsWith('${_kQuickActionShortcuts}_') ||
          k.startsWith('cliks_bills_cache_') ||
          k == _kExplicitlyLoggedOut);
    }).toList();

    for (final k in keysToDelete) {
      await _safeDelete(key: k);
    }
  }

  // ── Tokens ─────────────────────────────────────────────────────────────────

  static Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
    String? expectedAccount,
  }) async {
    await ensureInitialized();
    final activeEmail = (_cache[_kEmail] ?? '').trim().toLowerCase();
    final targetEmail = expectedAccount?.trim().toLowerCase();
    if (targetEmail != null &&
        targetEmail.isNotEmpty &&
        activeEmail.isNotEmpty &&
        activeEmail != targetEmail) {
      return;
    }

    cachedAccessToken = accessToken;
    await _safeWrite(key: _kAccess, value: accessToken);
    await _safeWrite(key: _kRefresh, value: refreshToken);
    if (targetEmail != null &&
        targetEmail.isNotEmpty &&
        activeEmail == targetEmail) {
      await _safeWrite(
        key: _kAccountTokensKey(targetEmail),
        value: jsonEncode({
          'accessToken': accessToken,
          'refreshToken': refreshToken,
        }),
      );
    }
  }

  static Future<String?> getAccessToken() async {
    await ensureInitialized();
    if (_storageFailed) return null;
    if (cachedAccessToken != null && cachedAccessToken!.isNotEmpty) {
      return cachedAccessToken;
    }
    cachedAccessToken = await _safeRead(key: _kAccess);
    return cachedAccessToken;
  }

  static Future<String?> getRefreshToken() async {
    if (_storageFailed) return null;
    return _safeRead(key: _kRefresh);
  }

  static Future<bool> saveCliksTokens({
    required String accessToken,
    String refreshToken = '',
    String? accountKey,
    String? expectedBnxAccessToken,
  }) async {
    await ensureInitialized();
    if (_storageFailed) return false;
    final email = _cache[_kEmail]?.trim().toLowerCase() ?? '';
    if (email.isEmpty ||
        (accountKey != null && accountKey.trim().toLowerCase() != email) ||
        (expectedBnxAccessToken != null &&
            activeBnxTokenForCliks(email) != expectedBnxAccessToken)) {
      return false;
    }
    await _safeWrite(
      key: '$_kCliksSessionPrefix$email',
      value: jsonEncode({
        'accessToken': accessToken.trim(),
        'refreshToken': refreshToken.trim(),
      }),
    );
    await _safeDelete(key: _kCliksAccess);
    await _safeDelete(key: _kCliksRefresh);
    return true;
  }

  static String? activeBnxTokenForCliks(String accountKey) {
    if (_storageFailed) return null;
    if (_cache[_kExplicitlyLoggedOut] == 'true' ||
        _cache[_kEmail]?.trim().toLowerCase() != accountKey.trim().toLowerCase()) {
      return null;
    }
    final token = cachedAccessToken ?? _cache[_kAccess];
    return isUsableSessionToken(token) ? token : null;
  }

  static Future<String?> getCliksAccessToken({String? accountKey}) async {
    await ensureInitialized();
    if (_storageFailed) return null;
    final cliksToken = _readCliksSession(
      accountKey: accountKey,
    )?['accessToken'];
    return isUsableSessionToken(cliksToken) ? cliksToken : null;
  }

  static Future<String?> getCliksRefreshToken() async {
    await ensureInitialized();
    if (_storageFailed) return null;
    return _readCliksSession()?['refreshToken'];
  }

  static Map<String, String>? _readCliksSession({String? accountKey}) {
    final email = _cache[_kEmail]?.trim().toLowerCase() ?? '';
    if (email.isEmpty ||
        (accountKey != null && accountKey.trim().toLowerCase() != email)) {
      return null;
    }
    final saved = _cache['$_kCliksSessionPrefix$email'];
    if (saved != null) {
      try {
        return Map<String, String>.from(jsonDecode(saved) as Map);
      } on FormatException {
        return null;
      } on TypeError {
        return null;
      }
    }
    final legacyAccess = _cache[_kCliksAccess];
    if (legacyAccess == null) return null;
    return {
      'accessToken': legacyAccess,
      'refreshToken': _cache[_kCliksRefresh] ?? '',
    };
  }

  static Future<void> _migrateLegacyCliksSession(String? email) async {
    final accessToken = _cache.remove(_kCliksAccess);
    final refreshToken = _cache.remove(_kCliksRefresh);
    if (accessToken != null) {
      await _safeDelete(key: _kCliksAccess);
    }
    if (refreshToken != null) {
      await _safeDelete(key: _kCliksRefresh);
    }
    if (email == null || email.isEmpty || !isUsableSessionToken(accessToken)) {
      return;
    }
    final sessionKey = '$_kCliksSessionPrefix$email';
    if (!_cache.containsKey(sessionKey)) {
      await _safeWrite(
        key: sessionKey,
        value: jsonEncode({
          'accessToken': accessToken,
          'refreshToken': refreshToken ?? '',
        }),
      );
    }
  }

  static Future<void> clearCliksTokens() async {
    await ensureInitialized();
    final email = _cache[_kEmail]?.trim().toLowerCase();
    if (email != null && email.isNotEmpty) {
      await _safeDelete(key: '$_kCliksSessionPrefix$email');
    }
    await _safeDelete(key: _kCliksAccess);
    await _safeDelete(key: _kCliksRefresh);
  }

  // Reject synthetic offline/dev tokens; only backend-issued tokens are valid.
  static bool isUsableSessionToken(String? token) {
    final value = token?.trim() ?? '';
    return value.isNotEmpty &&
        !value.startsWith('token_') &&
        !value.startsWith('offline_token_');
  }

  static Future<void> clearTokens() async {
    await ensureInitialized();
    cachedAccessToken = null;
    final email = _cache[_kEmail]?.trim().toLowerCase();
    await _safeDelete(key: _kAccess);
    await _safeDelete(key: _kRefresh);
    await clearCliksTokens();
    if (email != null && email.isNotEmpty) {
      await _safeDelete(key: _kAccountTokensKey(email));
    }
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
    final val = await _safeRead(key: _kExplicitlyLoggedOut);
    return val == 'true';
  }

  static Future<void> setExplicitlyLoggedOut(bool value) async {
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
    await ensureInitialized();
    if (email != null && email.isNotEmpty) {
      final cleanEmail = email.trim().toLowerCase();
      final previous = _cache[_kEmail]?.trim().toLowerCase();
      if (previous != cleanEmail) {
        await _migrateLegacyCliksSession(previous);
      }
      await _safeWrite(key: _kEmail, value: cleanEmail);
      final token = await getAccessToken();
      final refresh = await getRefreshToken() ?? '';
      if (token != null && token.isNotEmpty) {
        await _safeWrite(
          key: _kAccountTokensKey(cleanEmail),
          value: jsonEncode({
            'accessToken': token,
            'refreshToken': refresh,
          }),
        );
        await saveAccountToRegistry({
          'id': cleanEmail,
          'email': cleanEmail,
          'name': name ?? cleanEmail.split('@').first,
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
      return (val != null && val.isNotEmpty) ? val : null;
    }
    final globalVal = await _safeRead(key: _kGlobalAvatar);
    return (globalVal != null && globalVal.isNotEmpty) ? globalVal : null;
  }

  static Future<void> saveUserAvatar(String email, String avatar) async {
    final cleanEmail = email.trim().toLowerCase();
    if (cleanEmail.isNotEmpty) {
      if (avatar.isNotEmpty) {
        await _safeWrite(key: _kAvatarKey(cleanEmail), value: avatar);
      } else {
        await _safeDelete(key: _kAvatarKey(cleanEmail));
      }
      return;
    }
    if (avatar.isNotEmpty) {
      await _safeWrite(key: _kGlobalAvatar, value: avatar);
    } else {
      await _safeDelete(key: _kGlobalAvatar);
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

  static Future<Map<String, String>?> getAccountTokens(String email) async {
    final cleanEmail = email.trim().toLowerCase();
    if (cleanEmail.isEmpty) return null;
    final raw = await _safeRead(key: _kAccountTokensKey(cleanEmail));
    if (raw == null || raw.isEmpty) return null;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map) {
        return decoded.map((k, v) => MapEntry(k.toString(), v.toString()));
      }
    } catch (_) {}
    return null;
  }

  static Future<List<Map<String, dynamic>>>
  getSavedAccountsFromRegistry() async {
    final raw = await _safeRead(key: _kSavedAccountsRegistry);
    if (raw == null || raw.isEmpty) return [];
    try {
      final decoded = jsonDecode(raw);
      if (decoded is List) {
        final list = <Map<String, dynamic>>[];
        for (final item in decoded) {
          if (item is! Map) continue;
          final map = Map<String, dynamic>.from(item);
          final email = (map['email']?.toString() ?? '').trim().toLowerCase();
          if (email.isEmpty) continue;
          // Strip any legacy inline tokens from registry view; read from
          // isolated per-account secure key instead.
          map.remove('accessToken');
          map.remove('refreshToken');
          final tok = await getAccountTokens(email);
          if (tok != null) {
            if (tok['accessToken'] != null) {
              map['accessToken'] = tok['accessToken'];
            }
            if (tok['refreshToken'] != null) {
              map['refreshToken'] = tok['refreshToken'];
            }
          }
          list.add(map);
        }
        return list;
      }
    } catch (_) {}
    return [];
  }

  static Future<void> saveAccountToRegistry(
    Map<String, dynamic> account,
  ) async {
    final email = (account['email']?.toString() ?? '').trim().toLowerCase();
    if (email.isEmpty) return;

    final sanitizedIncoming = Map<String, dynamic>.from(account);
    final incomingAccess = sanitizedIncoming.remove('accessToken')?.toString();
    final incomingRefresh =
        sanitizedIncoming.remove('refreshToken')?.toString() ?? '';
    if (isUsableSessionToken(incomingAccess)) {
      await _safeWrite(
        key: _kAccountTokensKey(email),
        value: jsonEncode({
          'accessToken': incomingAccess!.trim(),
          'refreshToken': incomingRefresh.trim(),
        }),
      );
    }

    final userId = (sanitizedIncoming['userId'] ?? sanitizedIncoming['user_id'] ?? '')
        .toString()
        .trim()
        .toLowerCase();
    final raw = await _safeRead(key: _kSavedAccountsRegistry);
    final existing = <Map<String, dynamic>>[];
    if (raw != null && raw.isNotEmpty) {
      try {
        final decoded = jsonDecode(raw);
        if (decoded is List) {
          for (final item in decoded) {
            if (item is Map) {
              final m = Map<String, dynamic>.from(item);
              m.remove('accessToken');
              m.remove('refreshToken');
              existing.add(m);
            }
          }
        }
      } catch (_) {}
    }

    final updated = existing.where((a) {
      final aEmail = (a['email']?.toString() ?? '').trim().toLowerCase();
      final aUserId = (a['userId'] ?? a['user_id'] ?? '')
          .toString()
          .trim()
          .toLowerCase();
      if (aEmail == email) return false;
      if (userId.isNotEmpty && aUserId.isNotEmpty && aUserId == userId) {
        return false;
      }
      return true;
    }).toList();
    final previous = existing.where((a) {
      final aEmail = (a['email']?.toString() ?? '').trim().toLowerCase();
      return aEmail == email;
    }).firstOrNull;
    updated.add({
      ...?previous,
      ...sanitizedIncoming,
      'email': email,
      'id': email,
    });
    await _safeWrite(key: _kSavedAccountsRegistry, value: jsonEncode(updated));
  }

  static Future<void> removeAccountFromRegistry(String email) async {
    await ensureInitialized();
    final cleanEmail = email.trim().toLowerCase();
    final raw = await _safeRead(key: _kSavedAccountsRegistry);
    final existing = <Map<String, dynamic>>[];
    if (raw != null && raw.isNotEmpty) {
      try {
        final decoded = jsonDecode(raw);
        if (decoded is List) {
          for (final item in decoded) {
            if (item is Map) {
              existing.add(Map<String, dynamic>.from(item));
            }
          }
        }
      } catch (_) {}
    }
    final updated = existing
        .where(
          (a) => (a['email']?.toString() ?? '').toLowerCase() != cleanEmail,
        )
        .toList();
    await _safeWrite(key: _kSavedAccountsRegistry, value: jsonEncode(updated));
    await _safeDelete(key: _kAccountTokensKey(cleanEmail));

    if (_cache[_kEmail]?.trim().toLowerCase() == cleanEmail) {
      await clearCliksTokens();
      cachedAccessToken = null;
      await _safeDelete(key: _kAccess);
      await _safeDelete(key: _kRefresh);
      await _safeDelete(key: _kEmail);
      await _safeDelete(key: _kName);
    } else {
      await _safeDelete(key: '$_kCliksSessionPrefix$cleanEmail');
    }
  }

  static Future<void> switchActiveAccountSession(String id) async {
    await ensureInitialized();
    final clean = id.trim().toLowerCase();
    final previous = (await getUserEmail())?.trim().toLowerCase();
    final accounts = await getSavedAccountsFromRegistry();
    final target = accounts.firstWhere(
      (a) => (a['email']?.toString() ?? '').toLowerCase() == clean,
      orElse: () => {},
    );
    if (target.isEmpty) return;

    if (previous != null && previous.isNotEmpty && previous != clean) {
      await _migrateLegacyCliksSession(previous);
      final outgoingAccess = _cache[_kAccess];
      final outgoingRefresh = _cache[_kRefresh] ?? '';
      if (isUsableSessionToken(outgoingAccess)) {
        await _safeWrite(
          key: _kAccountTokensKey(previous),
          value: jsonEncode({
            'accessToken': outgoingAccess!,
            'refreshToken': outgoingRefresh,
          }),
        );
      }
    }

    final targetTokens = await getAccountTokens(clean);
    final accessToken =
        targetTokens?['accessToken'] ?? target['accessToken']?.toString();
    final refreshToken =
        targetTokens?['refreshToken'] ??
        target['refreshToken']?.toString() ??
        '';
    cachedAccessToken = isUsableSessionToken(accessToken) ? accessToken : null;
    if (isUsableSessionToken(accessToken)) {
      await _safeWrite(key: _kAccess, value: accessToken!);
    } else {
      await _safeDelete(key: _kAccess);
    }
    if (isUsableSessionToken(refreshToken)) {
      await _safeWrite(key: _kRefresh, value: refreshToken);
    } else {
      await _safeDelete(key: _kRefresh);
    }

    await _safeWrite(key: _kEmail, value: clean);
    await _safeWrite(
      key: _kName,
      value: target['name']?.toString() ?? clean.split('@').first,
    );

    final updated = accounts.map((acc) {
      final accEmail = (acc['email']?.toString() ?? '').toLowerCase();
      final sanitized = Map<String, dynamic>.from(acc)
        ..remove('accessToken')
        ..remove('refreshToken');
      return {...sanitized, 'isPrimary': accEmail == clean};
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

  // ── Income Type Overrides (Fixed / Additional) ─────────────────────────────

  static String _kIncomeTypesKey(String accountKey) =>
      'cliks_income_types_${accountKey.trim().toLowerCase()}';

  static Future<Map<String, String>> getIncomeTypesMap(
    String accountKey,
  ) async {
    final clean = accountKey.trim().toLowerCase();
    if (clean.isEmpty) return const <String, String>{};
    final raw = await _safeRead(key: _kIncomeTypesKey(clean));
    if (raw == null || raw.isEmpty) return const <String, String>{};
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map) {
        return decoded.map(
          (k, v) => MapEntry(k.toString(), v.toString()),
        );
      }
    } catch (_) {}
    return const <String, String>{};
  }

  static Future<void> setIncomeTypeOverride(
    String accountKey,
    String incomeId,
    String incomeType,
  ) async {
    final clean = accountKey.trim().toLowerCase();
    final id = incomeId.trim();
    if (clean.isEmpty || id.isEmpty) return;
    final map = Map<String, String>.from(await getIncomeTypesMap(clean));
    map[id] = incomeType;
    await _safeWrite(key: _kIncomeTypesKey(clean), value: jsonEncode(map));
  }

  static Future<void> removeIncomeTypeOverride(
    String accountKey,
    String incomeId,
  ) async {
    final clean = accountKey.trim().toLowerCase();
    final id = incomeId.trim();
    if (clean.isEmpty || id.isEmpty) return;
    final map = Map<String, String>.from(await getIncomeTypesMap(clean));
    if (map.remove(id) != null) {
      await _safeWrite(key: _kIncomeTypesKey(clean), value: jsonEncode(map));
    }
  }

  static String _kScheduledExpensesKey(String accountKey) =>
      'cliks_scheduled_expenses_${accountKey.trim().toLowerCase()}';

  static Future<String?> getScheduledExpensesJson(String accountKey) {
    final clean = accountKey.trim().toLowerCase();
    return _safeRead(
      key: _kScheduledExpensesKey(clean.isEmpty ? 'default' : clean),
    );
  }

  static Future<void> setScheduledExpensesJson(
    String accountKey,
    String rawJson,
  ) {
    final clean = accountKey.trim().toLowerCase();
    return _safeWrite(
      key: _kScheduledExpensesKey(clean.isEmpty ? 'default' : clean),
      value: rawJson,
    );
  }

  // ── Bills & Reminders Local Cache ──────────────────────────────────────────

  static String _kBillsCacheKey(String accountKey) =>
      'cliks_bills_cache_${accountKey.trim().toLowerCase()}';

  static Future<List<Map<String, dynamic>>> getCachedBills(
    String accountKey,
  ) async {
    final clean = accountKey.trim().toLowerCase();
    if (clean.isEmpty) return const <Map<String, dynamic>>[];
    final raw = await _safeRead(key: _kBillsCacheKey(clean));
    if (raw == null || raw.isEmpty) return const <Map<String, dynamic>>[];
    try {
      final decoded = jsonDecode(raw);
      if (decoded is List) {
        return decoded
            .whereType<Map>()
            .map((e) => Map<String, dynamic>.from(e))
            .toList();
      }
    } catch (_) {}
    return const <Map<String, dynamic>>[];
  }

  static Future<void> saveCachedBills(
    String accountKey,
    List<Map<String, dynamic>> bills,
  ) async {
    final clean = accountKey.trim().toLowerCase();
    if (clean.isEmpty) return;
    await _safeWrite(key: _kBillsCacheKey(clean), value: jsonEncode(bills));
  }
}
