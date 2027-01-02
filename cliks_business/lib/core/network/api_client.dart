import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'api_exception.dart';
import 'token_service.dart';

/// Central HTTP Client for all BNX Mail & Cliks Business API calls.
///
/// Communicates with:
/// - Real live BNX API: https://api.bnxmail.com
/// - Optional developer backend through the BNX_API_URL build setting
/// - Provides automatic token refresh (401) and uniform ApiException handling.
class ApiClient {
  static const String _defaultRemoteBase = 'https://api.bnxmail.com';
  static const String _envBnxApiUrl = String.fromEnvironment('BNX_API_URL');
  static const String _defaultCliksPaymentsBase =
      'https://api.cliksbusiness.com/api/v1';
  static const String _envCliksApiUrl = String.fromEnvironment(
    'CLIKS_API_URL',
    defaultValue: String.fromEnvironment('VITE_API_URL'),
  );

  static String _activeBaseUrl = _envBnxApiUrl.trim().isEmpty
      ? _defaultRemoteBase
      : _envBnxApiUrl.trim().replaceAll(RegExp(r'/+$'), '');
  static String? _cliksPaymentsBaseOverride;
  static http.Client? _testHttpClient;
  static final _cliksExchanges = <(String, String, String), Future<String>>{};
  static final _bnxRefreshes = <String, Future<_RefreshOutcome>>{};

  /// Sets an optional [http.Client] for tests (e.g. `MockClient`).
  @visibleForTesting
  static void setHttpClient(http.Client? client) {
    _testHttpClient = client;
  }

  static String get baseUrl => _activeBaseUrl;

  static void setBaseUrl(String url) {
    _activeBaseUrl = url.replaceAll(RegExp(r'/+$'), '');
  }

  static const Set<String> _trustedCliksOrigins = <String>{
    'https://api.cliksbusiness.com',
    'https://staging-api.cliksbusiness.com',
    'https://qa-api.cliksbusiness.com',
    'https://cliks.beta-softnet.com',
  };

  /// Returns whether [uri] belongs to an authorized Click Payments environment.
  static bool isTrustedCliksOrigin(Uri uri) {
    if (!uri.hasScheme || uri.host.trim().isEmpty) return false;
    final origin = uri.origin.toLowerCase();
    if (uri.scheme == 'https' && _trustedCliksOrigins.contains(origin)) {
      return true;
    }
    if (_envCliksApiUrl.trim().isNotEmpty) {
      final envUri = Uri.tryParse(_envCliksApiUrl.trim());
      if (envUri != null && envUri.hasScheme && envUri.host.isNotEmpty) {
        final isLocalHttp =
            envUri.scheme == 'http' &&
            (envUri.host == 'localhost' || envUri.host == '127.0.0.1');
        if ((envUri.scheme == 'https' || isLocalHttp) &&
            envUri.origin.toLowerCase() == origin) {
          return true;
        }
      }
    }
    return false;
  }

  /// Sets an optional override for the Cliks Business API base URL (e.g. in tests).
  static void setCliksPaymentsBaseUrl(String? url) {
    final next = (url == null || url.trim().isEmpty)
        ? null
        : url.trim().replaceAll(RegExp(r'/+$'), '');
    if (next != _cliksPaymentsBaseOverride) {
      _cliksPaymentsBaseOverride = next;
      _cliksExchanges.clear();
    }
  }

  /// Resolves the Cliks Business API base URL from runtime override,
  /// `--dart-define=CLIKS_API_URL` (or `VITE_API_URL`), or the project's
  /// existing Cliks Business backend host without duplicating `/api/v1`.
  static String resolveCliksPaymentsBaseUrl() {
    final candidate =
        (_cliksPaymentsBaseOverride != null &&
            _cliksPaymentsBaseOverride!.isNotEmpty)
        ? _cliksPaymentsBaseOverride!
        : (_envCliksApiUrl.trim().isNotEmpty
              ? _envCliksApiUrl.trim()
              : _defaultCliksPaymentsBase);
    return candidate.replaceAll(RegExp(r'/+$'), '');
  }

  /// Builds a URI under [resolveCliksPaymentsBaseUrl] without duplicating `/api/v1`.
  static Uri buildCliksPaymentsUri(
    String path, {
    String? baseUrlOverride,
    Map<String, String>? queryParams,
  }) {
    final rawBase =
        (baseUrlOverride != null && baseUrlOverride.trim().isNotEmpty)
        ? baseUrlOverride.trim().replaceAll(RegExp(r'/+$'), '')
        : resolveCliksPaymentsBaseUrl();
    var normalizedPath = path.trim();
    if (!normalizedPath.startsWith('/')) {
      normalizedPath = '/$normalizedPath';
    }
    if (rawBase.endsWith('/api/v1') && normalizedPath.startsWith('/api/v1/')) {
      normalizedPath = normalizedPath.substring('/api/v1'.length);
    } else if (rawBase.endsWith('/api/v1') && normalizedPath == '/api/v1') {
      normalizedPath = '';
    }
    final uri = Uri.parse('$rawBase$normalizedPath');
    return queryParams == null || queryParams.isEmpty
        ? uri
        : uri.replace(queryParameters: queryParams);
  }

  static const Duration _timeout = Duration(seconds: 15);

  static Future<String> _resolveBaseUrl() async => _activeBaseUrl;

  static Future<Map<String, String>> _buildHeaders({
    bool auth = true,
    String? tempToken,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };
    if (tempToken != null && tempToken.isNotEmpty) {
      headers['Authorization'] = 'Bearer $tempToken';
    } else if (auth) {
      final token = await TokenService.getAccessToken();
      if (token != null && token.isNotEmpty) {
        headers['Authorization'] = 'Bearer $token';
      }
    }
    return headers;
  }

  static Map<String, dynamic> _parseBody(http.Response response) {
    try {
      final decoded = json.decode(response.body);
      if (decoded is Map<String, dynamic>) return decoded;
      return {'data': decoded, 'success': true};
    } catch (_) {
      return {
        'message': response.body,
        'success': response.statusCode >= 200 && response.statusCode < 300,
      };
    }
  }

  static ApiException _toException(http.Response r) {
    final body = _parseBody(r);
    final msg =
        body['message']?.toString() ??
        body['error']?.toString() ??
        (body['data'] is Map ? body['data']['message']?.toString() : null) ??
        'Request failed (${r.statusCode})';
    return ApiException(statusCode: r.statusCode, message: msg);
  }

  static void _assertOk(http.Response r) {
    if (r.statusCode < 200 || r.statusCode >= 300) {
      throw _toException(r);
    }
  }

  static Future<bool> _tryRefresh({
    http.Client? client,
    String? expectedAccount,
    Duration timeout = _timeout,
  }) async {
    final outcome = await _tryRefreshOutcome(
      client: client,
      expectedAccount: expectedAccount,
      timeout: timeout,
    );
    return outcome.status == _RefreshStatus.success;
  }

  static Future<_RefreshOutcome> _tryRefreshOutcome({
    http.Client? client,
    String? expectedAccount,
    Duration timeout = _timeout,
  }) async {
    final activeAccount =
        (await TokenService.getUserEmail())?.trim().toLowerCase() ?? '';
    final targetAccount = expectedAccount?.trim().toLowerCase();
    if (targetAccount != null &&
        targetAccount.isNotEmpty &&
        activeAccount != targetAccount) {
      return const _RefreshOutcome(
        _RefreshStatus.definitiveAuthFailure,
        statusCode: 401,
        message: 'Sign in to Cliks to use Payments.',
      );
    }
    if (await TokenService.isExplicitlyLoggedOut()) {
      return const _RefreshOutcome(
        _RefreshStatus.definitiveAuthFailure,
        statusCode: 401,
        message: 'Sign in to Cliks to use Payments.',
      );
    }
    final refresh = await TokenService.getRefreshToken();
    if (refresh == null || refresh.trim().isEmpty) {
      return const _RefreshOutcome(
        _RefreshStatus.definitiveAuthFailure,
        statusCode: 401,
        message: 'Sign in to BNXMail again to renew your Cliks session.',
      );
    }

    final dedupKey = activeAccount.isEmpty ? '_default' : activeAccount;
    final inFlight = _bnxRefreshes.putIfAbsent(
      dedupKey,
      () => _executeRefresh(
        refresh: refresh.trim(),
        activeAccount: activeAccount,
        client: client ?? _testHttpClient,
        timeout: timeout,
      ),
    );
    try {
      return await inFlight;
    } finally {
      if (identical(_bnxRefreshes[dedupKey], inFlight)) {
        _bnxRefreshes.remove(dedupKey);
      }
    }
  }

  static Future<_RefreshOutcome> _executeRefresh({
    required String refresh,
    required String activeAccount,
    http.Client? client,
    required Duration timeout,
  }) async {
    try {
      final base = await _resolveBaseUrl();
      final uri = Uri.parse('$base/api/auth/refresh');
      final headers = const {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      };
      final encoded = json.encode({'refreshToken': refresh});
      final r = await (client != null
              ? client.post(uri, headers: headers, body: encoded)
              : http.post(uri, headers: headers, body: encoded))
          .timeout(timeout);

      if (r.statusCode == 200) {
        final body = _parseBody(r);
        final data = body['data'] as Map<String, dynamic>? ?? body;
        final newAccess = data['accessToken']?.toString().trim() ?? '';
        final rotatedRefresh = data['refreshToken']?.toString().trim() ?? '';
        final newRefresh =
            rotatedRefresh.isNotEmpty ? rotatedRefresh : refresh;
        if (!TokenService.isUsableSessionToken(newAccess) ||
            !_canUseCliksToken(newAccess)) {
          return const _RefreshOutcome(
            _RefreshStatus.definitiveAuthFailure,
            statusCode: 401,
            message: 'Sign in to BNXMail again to renew your Cliks session.',
          );
        }
        final currentAccount =
            (await TokenService.getUserEmail())?.trim().toLowerCase() ?? '';
        if (currentAccount != activeAccount ||
            await TokenService.isExplicitlyLoggedOut()) {
          return const _RefreshOutcome(
            _RefreshStatus.definitiveAuthFailure,
            statusCode: 401,
            message: 'Sign in to Cliks to use Payments.',
          );
        }
        await TokenService.saveTokens(
          accessToken: newAccess,
          refreshToken: newRefresh,
          expectedAccount: activeAccount,
        );
        return const _RefreshOutcome(_RefreshStatus.success);
      }

      if (r.statusCode == 400 || r.statusCode == 401 || r.statusCode == 403) {
        return const _RefreshOutcome(
          _RefreshStatus.definitiveAuthFailure,
          statusCode: 401,
          message: 'Sign in to BNXMail again to renew your Cliks session.',
        );
      }

      return _RefreshOutcome(
        _RefreshStatus.serverError,
        statusCode: r.statusCode >= 500 ? r.statusCode : 502,
        message: 'Authentication service is temporarily unavailable (${r.statusCode}).',
      );
    } on TimeoutException {
      return const _RefreshOutcome(
        _RefreshStatus.networkError,
        statusCode: 408,
        message: 'Session renewal timed out. Please try again.',
      );
    } on SocketException {
      return const _RefreshOutcome(
        _RefreshStatus.networkError,
        statusCode: 503,
        message: 'Network unavailable. Could not reach authentication server.',
      );
    } on http.ClientException catch (e) {
      return _RefreshOutcome(
        _RefreshStatus.networkError,
        statusCode: 503,
        message: e.message.isNotEmpty
            ? e.message
            : 'Network unavailable. Could not reach authentication server.',
      );
    } on FormatException {
      return const _RefreshOutcome(
        _RefreshStatus.serverError,
        statusCode: 502,
        message: 'Authentication server returned an invalid response.',
      );
    } on Exception {
      return const _RefreshOutcome(
        _RefreshStatus.serverError,
        statusCode: 500,
        message: 'Could not renew session. Please try again.',
      );
    }
  }

  /// Refreshes the active session access token using the stored refresh token.
  static Future<bool> refreshSession() => _tryRefresh();

  static const _missingCliksSession = ApiException(
    statusCode: 401,
    message: 'Sign in to Cliks to use Payments.',
  );

  // A JWT's expiration can be checked locally. Signature verification and
  // opaque token expiration still belong to the issuing server.
  static bool _canUseCliksToken(String? token) {
    if (!TokenService.isUsableSessionToken(token)) return false;
    final value = token!.trim();
    if (value.contains(RegExp(r'[\s\x00-\x1f\x7f]'))) return false;
    final parts = value.split('.');
    if (parts.length != 3) return true;
    if (parts.any((part) => part.isEmpty)) return false;
    try {
      final header = jsonDecode(
        utf8.decode(base64Url.decode(base64Url.normalize(parts[0]))),
      );
      final payload = jsonDecode(
        utf8.decode(base64Url.decode(base64Url.normalize(parts[1]))),
      );
      if (header is! Map || payload is! Map) return false;
      final expiresAt = payload['exp'];
      return expiresAt == null ||
          (expiresAt is num &&
              expiresAt.isFinite &&
              expiresAt * 1000 > DateTime.now().millisecondsSinceEpoch);
    } on FormatException {
      return false;
    }
  }

  /// Resolves the account's Payments token for multipart requests.
  static Future<String> cliksPaymentsAccessToken({
    String? accountKey,
    String? baseUrlOverride,
    required http.Client client,
  }) => _getCliksPaymentsToken(
    accountKey: accountKey,
    baseUrlOverride: baseUrlOverride,
    client: client,
    timeout: _timeout,
  );

  static Future<void> _refreshBnxSessionForCliks({
    required String account,
    required http.Client client,
    required Duration timeout,
  }) async {
    final outcome = await _tryRefreshOutcome(
      client: client,
      expectedAccount: account,
      timeout: timeout,
    );
    if (outcome.status == _RefreshStatus.success) {
      return;
    }
    throw ApiException(
      statusCode: outcome.statusCode ??
          (outcome.status == _RefreshStatus.definitiveAuthFailure ? 401 : 503),
      message: outcome.message ??
          (outcome.status == _RefreshStatus.definitiveAuthFailure
              ? 'Sign in to BNXMail again to renew your Cliks session.'
              : 'Could not reach authentication server. Please try again.'),
    );
  }

  static Future<String> _getCliksPaymentsToken({
    required String? accountKey,
    required String? baseUrlOverride,
    required http.Client client,
    required Duration timeout,
    String? rejectedToken,
  }) async {
    final account = (accountKey ?? await TokenService.getUserEmail())
        ?.trim()
        .toLowerCase();
    if (account == null || account.isEmpty) throw _missingCliksSession;
    var bnxToken = TokenService.activeBnxTokenForCliks(account);
    if (bnxToken == null) throw _missingCliksSession;

    final uri = buildCliksPaymentsUri(
      '/auth/sso',
      baseUrlOverride: baseUrlOverride,
    );
    if (!isTrustedCliksOrigin(uri) ||
        uri.origin != buildCliksPaymentsUri('/auth/sso').origin) {
      throw const ApiException(
        statusCode: 400,
        message:
            'The Payments API host is not an authorized Click environment.',
      );
    }

    final cached = await TokenService.getCliksAccessToken(accountKey: account);
    if (TokenService.activeBnxTokenForCliks(account) != bnxToken) {
      throw _missingCliksSession;
    }
    if (cached != null &&
        cached != rejectedToken &&
        _canUseCliksToken(cached)) {
      return cached;
    }

    var refreshedBnx = false;
    if (!_canUseCliksToken(bnxToken)) {
      await _refreshBnxSessionForCliks(
        account: account,
        client: client,
        timeout: timeout,
      );
      refreshedBnx = true;
      bnxToken = TokenService.activeBnxTokenForCliks(account);
      if (bnxToken == null || !_canUseCliksToken(bnxToken)) {
        throw const ApiException(
          statusCode: 401,
          message: 'Sign in to BNXMail again to renew your Cliks session.',
        );
      }
    }

    Future<String> runExchange(String activeBnx) async {
      final key = (uri.toString(), account, activeBnx);
      final exchange = _cliksExchanges.putIfAbsent(
        key,
        () => _exchangeCliksToken(uri, client, timeout, account, activeBnx),
      );
      try {
        final token = await exchange;
        if (TokenService.activeBnxTokenForCliks(account) != activeBnx) {
          throw _missingCliksSession;
        }
        return token;
      } finally {
        if (identical(_cliksExchanges[key], exchange)) {
          _cliksExchanges.remove(key);
        }
      }
    }

    try {
      return await runExchange(bnxToken);
    } on ApiException catch (e) {
      if (e.statusCode != 401 || refreshedBnx) {
        rethrow;
      }
      final rejectedBnx = bnxToken;
      await _refreshBnxSessionForCliks(
        account: account,
        client: client,
        timeout: timeout,
      );
      final updatedBnx = TokenService.activeBnxTokenForCliks(account);
      if (updatedBnx == null ||
          updatedBnx == rejectedBnx ||
          !_canUseCliksToken(updatedBnx)) {
        rethrow;
      }
      return await runExchange(updatedBnx);
    }
  }

  static Future<String> _exchangeCliksToken(
    Uri uri,
    http.Client client,
    Duration timeout,
    String account,
    String bnxToken,
  ) async {
    try {
      final request = http.Request('POST', uri)
        ..followRedirects = false
        ..headers.addAll({
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        })
        ..body = json.encode({'bnxToken': bnxToken, 'appType': 'BUSINESS'});
      final response = await client
          .send(request)
          .then(http.Response.fromStream)
          .timeout(timeout);
      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw ApiException(
          statusCode: response.statusCode,
          message:
              'Cliks Payments could not connect your session (${response.statusCode}).',
        );
      }
      final decoded = json.decode(response.body);
      final data = decoded is Map ? decoded['data'] ?? decoded : null;
      final token = data is Map ? data['accessToken'] : null;
      if (decoded is! Map ||
          decoded['success'] == false ||
          token is! String ||
          !_canUseCliksToken(token)) {
        throw const ApiException(
          statusCode: 502,
          message: 'Cliks Payments did not return a session token.',
        );
      }
      final user = data is Map ? data['user'] : null;
      final userEmail = user is Map ? user['email'] : null;
      if (userEmail is String && userEmail.trim().toLowerCase() != account) {
        throw const ApiException(
          statusCode: 401,
          message: 'Cliks Payments returned a session for a different account.',
        );
      }
      final stored = await TokenService.saveCliksTokens(
        accessToken: token,
        accountKey: account,
        expectedBnxAccessToken: bnxToken,
      );
      if (!stored) throw _missingCliksSession;
      return token;
    } on TimeoutException {
      throw const ApiException(
        statusCode: 408,
        message: 'Cliks Payments sign-in timed out. Try again.',
      );
    } on IOException {
      throw const ApiException(
        statusCode: 503,
        message: 'Could not reach Cliks Payments.',
      );
    } on http.ClientException {
      throw const ApiException(
        statusCode: 503,
        message: 'Could not reach Cliks Payments.',
      );
    } on FormatException {
      throw const ApiException(
        statusCode: 502,
        message: 'Cliks Payments returned an invalid sign-in response.',
      );
    }
  }

  /// Executes an authenticated JSON request against the Cliks Business API
  /// without falling back to offline mocks or retrying ambiguous timeouts.
  static Future<Map<String, dynamic>> requestCliksJson({
    required String method,
    required String path,
    Map<String, dynamic>? body,
    Map<String, String>? queryParams,
    String? accountKey,
    String? baseUrlOverride,
    http.Client? httpClient,
    Future<String?> Function()? tokenReader,
    Future<bool> Function()? refreshHandler,
    Duration timeout = _timeout,
  }) async {
    final uri = buildCliksPaymentsUri(
      path,
      baseUrlOverride: baseUrlOverride,
      queryParams: queryParams,
    );
    final client = httpClient ?? http.Client();
    final ownsClient = httpClient == null;
    Future<String> readToken({String? rejectedToken}) async {
      final token =
          (await (tokenReader == null
                  ? _getCliksPaymentsToken(
                      accountKey: accountKey,
                      baseUrlOverride: baseUrlOverride,
                      client: client,
                      timeout: timeout,
                      rejectedToken: rejectedToken,
                    )
                  : tokenReader()))
              ?.trim();
      if (token == null || token.isEmpty) {
        throw _missingCliksSession;
      }
      return token;
    }

    Map<String, String> headersWithToken(String token) => <String, String>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $token',
      if (method.toUpperCase() == 'GET') ...const <String, String>{
        'Cache-Control': 'no-cache, no-store, must-revalidate',
        'Pragma': 'no-cache',
      },
    };

    final encodedBody = body != null ? json.encode(body) : null;

    Future<http.Response> sendOnce(Map<String, String> headers) {
      switch (method.toUpperCase()) {
        case 'GET':
          return client.get(uri, headers: headers).timeout(timeout);
        case 'POST':
          return client
              .post(uri, headers: headers, body: encodedBody)
              .timeout(timeout);
        case 'PUT':
          return client
              .put(uri, headers: headers, body: encodedBody)
              .timeout(timeout);
        case 'PATCH':
          return client
              .patch(uri, headers: headers, body: encodedBody)
              .timeout(timeout);
        case 'DELETE':
          return client.delete(uri, headers: headers).timeout(timeout);
        default:
          throw ApiException(
            statusCode: 400,
            message: 'Unsupported HTTP method: $method',
          );
      }
    }

    Future<http.Response> send(Map<String, String> headers) async {
      try {
        final response = await sendOnce(headers);
        if (kDebugMode) {
          debugPrint(
            '[CLIKS API] ${method.toUpperCase()} ${uri.path} -> ${response.statusCode}',
          );
        }
        return response;
      } on TimeoutException {
        if (kDebugMode) {
          debugPrint('[CLIKS API] TIMEOUT ${method.toUpperCase()} $uri');
        }
        throw ApiException(
          statusCode: 408,
          message: method.toUpperCase() == 'GET'
              ? 'The server took too long to respond. Please try again.'
              : 'The server took too long to respond. Check whether the operation completed before trying again.',
        );
      } on SocketException {
        if (kDebugMode) {
          debugPrint('[CLIKS API] SOCKET ERROR ${method.toUpperCase()} $uri');
        }
        throw const ApiException(
          statusCode: 503,
          message: 'Network unavailable. Could not reach Cliks server.',
        );
      } on http.ClientException catch (e) {
        if (kDebugMode) {
          debugPrint(
            '[CLIKS API] CLIENT ERROR ${method.toUpperCase()} $uri -> ${e.message}',
          );
        }
        throw ApiException(
          statusCode: 503,
          message: e.message.isNotEmpty
              ? e.message
              : 'Network request failed. Please try again.',
        );
      }
    }

    try {
      if (kDebugMode) {
        debugPrint('[CLIKS API] ${method.toUpperCase()} $uri');
      }
      final token = await readToken();
      var response = await send(headersWithToken(token));
      if (response.statusCode == 401 && refreshHandler != null) {
        var refreshed = false;
        try {
          refreshed = await refreshHandler();
        } on Exception catch (error) {
          if (kDebugMode) {
            debugPrint(
              '[CLIKS API] Session refresh failed: ${error.runtimeType}',
            );
          }
        }
        if (refreshed) {
          response = await send(headersWithToken(await readToken()));
        }
      } else if (response.statusCode == 401 && tokenReader == null) {
        final refreshed = await readToken(rejectedToken: token);
        response = await send(headersWithToken(refreshed));
      }
      if (response.statusCode == 401) {
        throw const ApiException(
          statusCode: 401,
          message: 'Cliks Payments could not verify this session.',
        );
      }

      final trimmed = response.body.trim();
      Map<String, dynamic> decodedMap;
      if (trimmed.isEmpty) {
        decodedMap = <String, dynamic>{
          'success': response.statusCode >= 200 && response.statusCode < 300,
        };
      } else {
        dynamic decoded;
        try {
          decoded = json.decode(trimmed);
        } catch (_) {
          if (response.statusCode >= 200 && response.statusCode < 300) {
            throw const ApiException(
              statusCode: 502,
              message: 'Invalid response format from server.',
            );
          }
          throw ApiException(
            statusCode: response.statusCode,
            message: 'Request failed (${response.statusCode})',
          );
        }
        if (decoded is Map<String, dynamic>) {
          decodedMap = decoded;
        } else if (decoded is Map) {
          decodedMap = Map<String, dynamic>.from(decoded);
        } else {
          throw const ApiException(
            statusCode: 502,
            message: 'Unexpected response payload from server.',
          );
        }
      }

      if (response.statusCode < 200 || response.statusCode >= 300) {
        if (kDebugMode) {
          debugPrint(
            '[CLIKS API] ${response.statusCode} ${method.toUpperCase()} ${uri.path}',
          );
        }
        final msg =
            _extractErrorMessage(decodedMap) ??
            'Request failed (${response.statusCode})';
        throw ApiException(
          statusCode: response.statusCode,
          message: msg,
          responseBody: decodedMap,
        );
      }

      if (decodedMap['success'] == false) {
        final msg =
            _extractErrorMessage(decodedMap) ??
            'Operation was rejected by the server.';
        throw ApiException(
          statusCode: response.statusCode,
          message: msg,
          responseBody: decodedMap,
        );
      }

      return decodedMap;
    } finally {
      if (ownsClient) {
        client.close();
      }
    }
  }

  static String? _extractErrorMessage(Map<String, dynamic> body) {
    final errObj = body['error'];
    if (errObj is Map && errObj['message'] != null) {
      final msg = errObj['message'].toString().trim();
      if (msg.isNotEmpty) return msg;
    }
    final direct = body['message'] ?? body['error'] ?? body['msg'];
    if (direct != null && direct.toString().trim().isNotEmpty) {
      return direct.toString().trim();
    }
    final data = body['data'];
    if (data is Map) {
      final nested = data['message'] ?? data['error'];
      if (nested != null && nested.toString().trim().isNotEmpty) {
        return nested.toString().trim();
      }
    }
    return null;
  }

  // ── Public HTTP Methods ───────────────────────────────────────────────────

  static Future<dynamic> _requestJson({
    required String method,
    required String path,
    dynamic body,
    Map<String, String>? queryParams,
    bool auth = true,
    String? tempToken,
  }) async {
    final base = await _resolveBaseUrl();
    final rawUri = path.startsWith('http')
        ? Uri.parse(path)
        : Uri.parse('$base$path');
    final uri = queryParams == null || queryParams.isEmpty
        ? rawUri
        : rawUri.replace(queryParameters: queryParams);

    final encodedBody = body != null ? json.encode(body) : null;
    final upperMethod = method.toUpperCase();
    final client = _testHttpClient ?? http.Client();
    final ownsClient = _testHttpClient == null;

    Future<http.Response> sendOnce(Map<String, String> headers) {
      switch (upperMethod) {
        case 'GET':
          return client.get(uri, headers: headers).timeout(_timeout);
        case 'POST':
          return client
              .post(uri, headers: headers, body: encodedBody)
              .timeout(_timeout);
        case 'PUT':
          return client
              .put(uri, headers: headers, body: encodedBody)
              .timeout(_timeout);
        case 'PATCH':
          return client
              .patch(uri, headers: headers, body: encodedBody)
              .timeout(_timeout);
        case 'DELETE':
          return client.delete(uri, headers: headers).timeout(_timeout);
        default:
          throw ApiException(
            statusCode: 400,
            message: 'Unsupported HTTP method: $method',
          );
      }
    }

    try {

    Future<http.Response> send(Map<String, String> headers) async {
      try {
        if (kDebugMode) {
          debugPrint('[API REQUEST] $upperMethod ${uri.path}');
        }
        final response = await sendOnce(headers);
        if (kDebugMode) {
          debugPrint(
            '[API RESPONSE] $upperMethod ${uri.path} | Status: ${response.statusCode}',
          );
        }
        return response;
      } on TimeoutException {
        throw ApiException(
          statusCode: 408,
          message: upperMethod == 'GET'
              ? 'The server took too long to respond. Please try again.'
              : 'The server took too long to respond. Check whether the operation completed before trying again.',
        );
      } on SocketException {
        throw const ApiException(
          statusCode: 503,
          message: 'Network unavailable. Could not reach server.',
        );
      } on http.ClientException catch (e) {
        throw ApiException(
          statusCode: 503,
          message: e.message.isNotEmpty
              ? e.message
              : 'Network request failed. Please try again.',
        );
      }
    }

    final headers = await _buildHeaders(auth: auth, tempToken: tempToken);
    var r = await send(headers);

    if (r.statusCode == 401 && auth && tempToken == null) {
      final refreshed = await _tryRefresh();
      if (refreshed) {
        final retryHeaders = await _buildHeaders(auth: true);
        r = await send(retryHeaders);
      }
    }

    final trimmed = r.body.trim();
    if (trimmed.isEmpty) {
      if (r.statusCode < 200 || r.statusCode >= 300) {
        throw ApiException(
          statusCode: r.statusCode,
          message: 'Request failed (${r.statusCode})',
        );
      }
      return <String, dynamic>{'success': true};
    }

    dynamic decoded;
    try {
      decoded = json.decode(trimmed);
    } on FormatException {
      if (r.statusCode >= 200 && r.statusCode < 300) {
        throw const ApiException(
          statusCode: 502,
          message: 'Invalid response format from server.',
        );
      }
      throw ApiException(
        statusCode: r.statusCode,
        message: 'Request failed (${r.statusCode})',
      );
    }

    final Map<String, dynamic> decodedMap;
    if (decoded is Map<String, dynamic>) {
      decodedMap = decoded;
    } else if (decoded is Map) {
      decodedMap = Map<String, dynamic>.from(decoded);
    } else {
      if (r.statusCode < 200 || r.statusCode >= 300) {
        throw ApiException(
          statusCode: r.statusCode,
          message: 'Request failed (${r.statusCode})',
        );
      }
      return <String, dynamic>{'data': decoded, 'success': true};
    }

    if (r.statusCode < 200 || r.statusCode >= 300) {
      final msg =
          _extractErrorMessage(decodedMap) ??
          'Request failed (${r.statusCode})';
      throw ApiException(
        statusCode: r.statusCode,
        message: msg,
        responseBody: decodedMap,
      );
    }

    if (decodedMap['success'] == false) {
      final msg =
          _extractErrorMessage(decodedMap) ??
          'Operation was rejected by the server.';
      throw ApiException(
        statusCode: r.statusCode,
        message: msg,
        responseBody: decodedMap,
      );
    }

    return decodedMap;
    } finally {
      if (ownsClient) {
        client.close();
      }
    }
  }

  static Future<dynamic> get(
    String path, {
    Map<String, String>? queryParams,
    bool auth = true,
    String? tempToken,
  }) => _requestJson(
    method: 'GET',
    path: path,
    queryParams: queryParams,
    auth: auth,
    tempToken: tempToken,
  );

  static Future<dynamic> post(
    String path, {
    dynamic body,
    Map<String, String>? queryParams,
    bool auth = true,
    String? tempToken,
    bool allowMockFallback = false,
  }) => _requestJson(
    method: 'POST',
    path: path,
    body: body,
    queryParams: queryParams,
    auth: auth,
    tempToken: tempToken,
  );

  static Future<dynamic> put(
    String path, {
    dynamic body,
    bool auth = true,
    String? tempToken,
  }) => _requestJson(
    method: 'PUT',
    path: path,
    body: body,
    auth: auth,
    tempToken: tempToken,
  );

  static Future<dynamic> patch(
    String path, {
    dynamic body,
    bool auth = true,
    String? tempToken,
  }) => _requestJson(
    method: 'PATCH',
    path: path,
    body: body,
    auth: auth,
    tempToken: tempToken,
  );

  static Future<dynamic> delete(
    String path, {
    Map<String, String>? queryParams,
    bool auth = true,
  }) => _requestJson(
    method: 'DELETE',
    path: path,
    queryParams: queryParams,
    auth: auth,
  );

  static Future<Map<String, dynamic>> uploadProfilePicture(
    String? filePath, {
    Uint8List? bytes,
    String? filename,
  }) async {
    final base = await _resolveBaseUrl();
    final uri = Uri.parse('$base/api/users/profile-picture');
    final resolvedFilename =
        filename ??
        (filePath != null && filePath.contains('.')
            ? filePath.split(Platform.pathSeparator).last
            : 'avatar.png');
    final ext = resolvedFilename.split('.').last.toLowerCase();
    final mediaType = MediaType('image', ext == 'png' ? 'png' : 'jpeg');

    Future<http.MultipartRequest> buildRequest() async {
      final headers = await _buildHeaders(auth: true);
      headers.remove('Content-Type');
      final request = http.MultipartRequest('POST', uri);
      request.headers.addAll(headers);

      if (bytes != null && bytes.isNotEmpty) {
        request.files.add(
          http.MultipartFile.fromBytes(
            'file',
            bytes,
            filename: resolvedFilename,
            contentType: mediaType,
          ),
        );
      } else if (filePath != null && filePath.isNotEmpty) {
        if (filePath.startsWith('data:image/') ||
            filePath.contains(';base64,')) {
          final commaIndex = filePath.indexOf(',');
          final base64Str = commaIndex != -1
              ? filePath.substring(commaIndex + 1)
              : filePath;
          request.files.add(
            http.MultipartFile.fromBytes(
              'file',
              base64Decode(base64Str.trim()),
              filename: resolvedFilename,
              contentType: mediaType,
            ),
          );
        } else {
          final file = File(filePath);
          if (file.existsSync()) {
            request.files.add(
              await http.MultipartFile.fromPath(
                'file',
                filePath,
                filename: resolvedFilename,
                contentType: mediaType,
              ),
            );
          }
        }
      }
      return request;
    }

    Future<http.Response> sendUpload() async {
      try {
        final request = await buildRequest();
        final streamedResponse = await request.send().timeout(
          const Duration(seconds: 30),
        );
        return await http.Response.fromStream(streamedResponse);
      } on TimeoutException {
        throw const ApiException(
          statusCode: 408,
          message: 'Profile picture upload timed out. Please try again.',
        );
      } on SocketException {
        throw const ApiException(
          statusCode: 503,
          message: 'Network unavailable. Could not upload profile picture.',
        );
      } on http.ClientException catch (e) {
        throw ApiException(
          statusCode: 503,
          message: e.message.isNotEmpty
              ? e.message
              : 'Network request failed while uploading profile picture.',
        );
      }
    }

    var response = await sendUpload();
    if (response.statusCode == 401) {
      final refreshed = await _tryRefresh();
      if (refreshed) {
        response = await sendUpload();
      }
    }

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw _toException(response);
    }

    final parsed = _parseBody(response);
    if (parsed['success'] == false) {
      throw ApiException(
        statusCode: response.statusCode,
        message:
            _extractErrorMessage(parsed) ?? 'Failed to upload profile picture.',
        responseBody: parsed,
      );
    }
    return parsed;
  }
}

enum _RefreshStatus {
  success,
  definitiveAuthFailure,
  networkError,
  serverError,
}

class _RefreshOutcome {
  final _RefreshStatus status;
  final int? statusCode;
  final String? message;

  const _RefreshOutcome(this.status, {this.statusCode, this.message});
}
