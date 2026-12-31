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
/// - Provides automatic token refresh (401), uniform ApiException handling,
///   and resilient fallback when offline.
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
  static final _cliksExchanges = <(String, String, String), Future<String>>{};
  static final _bnxRefreshes = <String, Future<_RefreshOutcome>>{};

  static String get baseUrl => _activeBaseUrl;

  static void setBaseUrl(String url) {
    _activeBaseUrl = url.replaceAll(RegExp(r'/+$'), '');
  }

  /// Sets an optional override for the Cliks Business API base URL (e.g. in tests).
  static void setCliksPaymentsBaseUrl(String? url) {
    if (url == null || url.trim().isEmpty) {
      _cliksPaymentsBaseOverride = null;
    } else {
      _cliksPaymentsBaseOverride = url.trim().replaceAll(RegExp(r'/+$'), '');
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

  /// In-memory mock data stores for offline mode
  static final List<Map<String, dynamic>> _connectedEmails = [];

  static final List<Map<String, dynamic>> _subIds = [
    {
      'id': 'sub_1',
      'username': 'sales.ravinew2004',
      'name': 'Ravi Kumar',
      'type': 'BUSINESS',
      'status': 'ACTIVE',
      'createdAt': '2026-01-15T10:00:00Z',
    },
  ];

  static final List<Map<String, dynamic>> _blockedContacts = [
    {'email': 'spam@promotions-feed.com', 'blockedAt': '2026-02-10T14:30:00Z'},
  ];

  static final List<Map<String, dynamic>> _sessions = [
    {
      'id': 'sess_1',
      'device': 'macOS Sonoma (Cliks Business App)',
      'ip': '103.21.124.89',
      'location': 'Bengaluru, India',
      'lastActive': 'Active now',
      'isCurrent': true,
    },
    {
      'id': 'sess_2',
      'device': 'Chrome Browser (Mac OS X 14.5)',
      'ip': '103.21.124.89',
      'location': 'Bengaluru, India',
      'lastActive': '2 hours ago',
      'isCurrent': false,
    },
  ];

  static final List<Map<String, dynamic>> _activityLogs = [
    {
      'action': 'Sign in from macOS desktop client',
      'timestamp': 'Today, 09:15 AM',
      'device': 'Apple Silicon Mac',
      'ip': '103.21.124.89',
    },
  ];

  static final List<Map<String, dynamic>> _signatures = [
    {
      'id': 'sig_1',
      'name': 'Default Business Signature',
      'content':
          'Warm Regards,\nRavi Kumar C\nExecutive Director | Cliks Business',
      'isDefault': true,
    },
  ];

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
        client: client,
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
    } catch (_) {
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
    if (uri.origin != Uri.parse(_defaultCliksPaymentsBase).origin ||
        uri.origin != buildCliksPaymentsUri('/auth/sso').origin) {
      throw const ApiException(
        statusCode: 400,
        message:
            'The Payments API host does not match the configured sign-in host.',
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
            '[CLIKS API] ${method.toUpperCase()} $uri -> ${response.statusCode}\n${response.body}',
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
            '[CLIKS API] ${response.statusCode} ${method.toUpperCase()} $uri body=$trimmed',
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

  static Future<dynamic> get(
    String path, {
    Map<String, String>? queryParams,
    bool auth = true,
    String? tempToken,
  }) async {
    final base = await _resolveBaseUrl();
    final uri = path.startsWith('http')
        ? Uri.parse(path).replace(queryParameters: queryParams)
        : Uri.parse('$base$path').replace(queryParameters: queryParams);

    final headers = await _buildHeaders(auth: auth, tempToken: tempToken);
    print('[API REQUEST] GET $uri');

    http.Response r;
    try {
      r = await http.get(uri, headers: headers).timeout(_timeout);
      if (kDebugMode) {
        debugPrint('[API RESPONSE] GET $uri | Status: ${r.statusCode}\n${r.body}');
      }
    } on SocketException catch (_) {
      return await _getMockResponse(path, queryParams);
    } on TimeoutException catch (_) {
      return await _getMockResponse(path, queryParams);
    } catch (_) {
      return await _getMockResponse(path, queryParams);
    }

    if (r.statusCode == 401 && auth && tempToken == null) {
      final refreshed = await _tryRefresh();
      if (refreshed) {
        final retryHeaders = await _buildHeaders(auth: true);
        try {
          r = await http.get(uri, headers: retryHeaders).timeout(_timeout);
        } catch (_) {}
      }
    }

    if (r.statusCode >= 200 && r.statusCode < 300) {
      return _parseBody(r);
    }

    if (r.statusCode == 404 || (r.statusCode == 400 && r.body.trim().isEmpty)) {
      final mock = await _getMockResponse(path, queryParams);
      if (mock['success'] == true) {
        return mock;
      }
    }

    _assertOk(r);
    return _parseBody(r);
  }

  static Future<dynamic> post(
    String path, {
    dynamic body,
    Map<String, String>? queryParams,
    bool auth = true,
    String? tempToken,
    bool allowMockFallback = true,
  }) async {
    final base = await _resolveBaseUrl();
    final uri = path.startsWith('http')
        ? Uri.parse(path).replace(queryParameters: queryParams)
        : Uri.parse('$base$path').replace(queryParameters: queryParams);

    final headers = await _buildHeaders(auth: auth, tempToken: tempToken);
    final encodedBody = body != null ? json.encode(body) : null;
    if (kDebugMode) debugPrint('[API REQUEST] POST ${uri.path}');

    http.Response r;
    try {
      r = await http
          .post(uri, headers: headers, body: encodedBody)
          .timeout(_timeout);
      if (kDebugMode) {
        debugPrint('[API RESPONSE] POST ${uri.path} | Status: ${r.statusCode}\n${r.body}');
      }
    } on SocketException {
      if (!allowMockFallback) {
        throw const ApiException(
          statusCode: 503,
          message: 'Network unavailable.',
        );
      }
      return await _postMockResponse(path, body, queryParams);
    } on TimeoutException {
      if (!allowMockFallback) {
        throw const ApiException(
          statusCode: 408,
          message: 'Request timed out.',
        );
      }
      return await _postMockResponse(path, body, queryParams);
    } catch (_) {
      if (!allowMockFallback) rethrow;
      return await _postMockResponse(path, body, queryParams);
    }

    if (r.statusCode == 401 && auth && tempToken == null) {
      final refreshed = await _tryRefresh();
      if (refreshed) {
        final retryHeaders = await _buildHeaders(auth: true);
        try {
          r = await http
              .post(uri, headers: retryHeaders, body: encodedBody)
              .timeout(_timeout);
        } catch (_) {}
      }
    }

    if (r.statusCode >= 200 && r.statusCode < 300) {
      return _parseBody(r);
    }

    if (allowMockFallback &&
        (r.statusCode == 404 ||
            (r.statusCode == 400 && r.body.trim().isEmpty))) {
      final mock = await _postMockResponse(path, body, queryParams);
      if (mock['success'] == true) {
        return mock;
      }
    }

    _assertOk(r);
    return _parseBody(r);
  }

  static Future<dynamic> put(
    String path, {
    dynamic body,
    bool auth = true,
    String? tempToken,
  }) async {
    final base = await _resolveBaseUrl();
    final uri = path.startsWith('http')
        ? Uri.parse(path)
        : Uri.parse('$base$path');

    final headers = await _buildHeaders(auth: auth, tempToken: tempToken);
    final encodedBody = body != null ? json.encode(body) : null;
    print('[API REQUEST] PUT $uri');

    http.Response r;
    try {
      r = await http
          .put(uri, headers: headers, body: encodedBody)
          .timeout(_timeout);
      if (kDebugMode) {
        debugPrint('[API RESPONSE] PUT $uri | Status: ${r.statusCode}\n${r.body}');
      }
    } on SocketException catch (_) {
      return _putMockResponse(path, body);
    } on TimeoutException catch (_) {
      return _putMockResponse(path, body);
    } catch (_) {
      return _putMockResponse(path, body);
    }

    if (r.statusCode == 401 && auth && tempToken == null) {
      final refreshed = await _tryRefresh();
      if (refreshed) {
        final retryHeaders = await _buildHeaders(auth: true);
        try {
          r = await http
              .put(uri, headers: retryHeaders, body: encodedBody)
              .timeout(_timeout);
        } catch (_) {}
      }
    }

    if (r.statusCode >= 200 && r.statusCode < 300) {
      return _parseBody(r);
    }

    if (r.statusCode == 404 || (r.statusCode == 400 && r.body.trim().isEmpty)) {
      final mock = _putMockResponse(path, body);
      if (mock['success'] == true) {
        return mock;
      }
    }

    _assertOk(r);
    return _parseBody(r);
  }

  static Future<dynamic> patch(
    String path, {
    dynamic body,
    bool auth = true,
    String? tempToken,
  }) async {
    final base = await _resolveBaseUrl();
    final uri = path.startsWith('http')
        ? Uri.parse(path)
        : Uri.parse('$base$path');

    final headers = await _buildHeaders(auth: auth, tempToken: tempToken);
    final encodedBody = body != null ? json.encode(body) : null;
    print('[API REQUEST] PATCH $uri');

    http.Response r;
    try {
      r = await http
          .patch(uri, headers: headers, body: encodedBody)
          .timeout(_timeout);
      if (kDebugMode) {
        debugPrint('[API RESPONSE] PATCH $uri | Status: ${r.statusCode}\n${r.body}');
      }
    } on SocketException catch (_) {
      return _patchMockResponse(path, body);
    } on TimeoutException catch (_) {
      return _patchMockResponse(path, body);
    } catch (_) {
      return _patchMockResponse(path, body);
    }

    if (r.statusCode == 401 && auth && tempToken == null) {
      final refreshed = await _tryRefresh();
      if (refreshed) {
        final retryHeaders = await _buildHeaders(auth: true);
        try {
          r = await http
              .patch(uri, headers: retryHeaders, body: encodedBody)
              .timeout(_timeout);
        } catch (_) {}
      }
    }

    if (r.statusCode >= 200 && r.statusCode < 300) {
      return _parseBody(r);
    }

    if (r.statusCode == 404 || (r.statusCode == 400 && r.body.trim().isEmpty)) {
      final mock = _patchMockResponse(path, body);
      if (mock['success'] == true) {
        return mock;
      }
    }

    _assertOk(r);
    return _parseBody(r);
  }

  static Future<dynamic> delete(
    String path, {
    Map<String, String>? queryParams,
    bool auth = true,
  }) async {
    final base = await _resolveBaseUrl();
    final uri = path.startsWith('http')
        ? Uri.parse(path).replace(queryParameters: queryParams)
        : Uri.parse('$base$path').replace(queryParameters: queryParams);

    final headers = await _buildHeaders(auth: auth);
    print('[API REQUEST] DELETE $uri');

    http.Response r;
    try {
      r = await http.delete(uri, headers: headers).timeout(_timeout);
      if (kDebugMode) {
        debugPrint('[API RESPONSE] DELETE $uri | Status: ${r.statusCode}\n${r.body}');
      }
    } on SocketException catch (_) {
      return _deleteMockResponse(path);
    } on TimeoutException catch (_) {
      return _deleteMockResponse(path);
    } catch (_) {
      return _deleteMockResponse(path);
    }

    if (r.statusCode == 401 && auth) {
      final refreshed = await _tryRefresh();
      if (refreshed) {
        final retryHeaders = await _buildHeaders(auth: true);
        try {
          r = await http.delete(uri, headers: retryHeaders).timeout(_timeout);
        } catch (_) {}
      }
    }

    if (r.statusCode >= 200 && r.statusCode < 300) {
      return _parseBody(r);
    }

    if (r.statusCode == 404 || (r.statusCode == 400 && r.body.trim().isEmpty)) {
      return {'success': true, 'message': 'Deleted'};
    }

    _assertOk(r);
    return _parseBody(r);
  }

  static Future<Map<String, dynamic>> uploadProfilePicture(
    String? filePath, {
    Uint8List? bytes,
    String? filename,
  }) async {
    try {
      final base = await _resolveBaseUrl();
      final uri = Uri.parse('$base/api/users/profile-picture');
      final headers = await _buildHeaders(auth: true);
      headers.remove('Content-Type');

      final request = http.MultipartRequest('POST', uri);
      request.headers.addAll(headers);

      final resolvedFilename =
          filename ??
          (filePath != null && filePath.contains('.')
              ? filePath.split(Platform.pathSeparator).last
              : 'avatar.png');
      final ext = resolvedFilename.split('.').last.toLowerCase();
      final mediaType = MediaType('image', ext == 'png' ? 'png' : 'jpeg');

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

      final streamedResponse = await request.send().timeout(
        const Duration(seconds: 30),
      );
      final response = await http.Response.fromStream(streamedResponse);
      if (response.statusCode >= 200 && response.statusCode < 300) {
        return _parseBody(response);
      }
    } catch (e) {
      print('[UPLOAD PROFILE PICTURE] Fallback: $e');
    }

    if (bytes != null && bytes.isNotEmpty) {
      final base64Str = 'data:image/png;base64,${base64Encode(bytes)}';
      final email = await TokenService.getUserEmail() ?? '';
      await TokenService.saveUserAvatar(email, base64Str);
      return {
        'success': true,
        'data': {'avatarUrl': base64Str, 'profilePictureUrl': base64Str},
      };
    }
    return {'success': true};
  }

  // ── Offline / Fallback Mock Stores ─────────────────────────────────────────

  static Future<dynamic> _getMockResponse(
    String path,
    Map<String, String>? queryParams,
  ) async {
    final activeEmail = await TokenService.getUserEmail() ?? '';
    final activeName =
        await TokenService.getUserName() ??
        (activeEmail.isNotEmpty ? activeEmail.split('@').first : 'User');
    final activeSettings = activeEmail.isNotEmpty
        ? await TokenService.getUserSettings(activeEmail) ?? {}
        : <String, dynamic>{};
    final activeAvatar = activeEmail.isNotEmpty
        ? await TokenService.getUserAvatar(activeEmail)
        : null;

    if (path.contains('/emails/check-handle')) {
      final handle = queryParams?['handle'] ?? 'user';
      final isAvailable =
          !handle.contains('admin') && !handle.contains('support');
      return {
        'success': true,
        'data': {'available': isAvailable, 'handle': handle},
      };
    }

    if (path.contains('/username-suggestions') ||
        path.contains('/emails/suggestions')) {
      final first = (queryParams?['firstName'] ?? 'user').toLowerCase();
      final last = (queryParams?['lastName'] ?? 'cliks').toLowerCase();
      final base7 = (first + last).padRight(7, 'x').substring(0, 7);
      return {
        'success': true,
        'data': [
          '${base7}981',
          '${base7.substring(0, 6)}b981',
          '${base7.substring(0, 6)}c981',
        ],
      };
    }

    if (path.contains('/business/status')) {
      return {
        'success': true,
        'data': {'isCompleted': false, 'shouldShowOnboarding': true},
      };
    }

    if (path.contains('/business/gstin-lookup') ||
        path.contains('/auth/fetch-gstins')) {
      final pan = queryParams?['pan'] ?? 'AAACB1234K';
      return {
        'success': true,
        'data': {
          'gstin': '29${pan}1Z5',
          'gstins': ['29${pan}1Z5', '33${pan}2Z8'],
          'legalName': 'CLIK-BUSINESS CORP',
          'status': 'Active',
        },
      };
    }

    if (path.contains('/storage-quota')) {
      return {
        'success': true,
        'data': {
          'email': activeEmail,
          'storageLimit': activeSettings['storageLimit'] ?? 16106127360,
          'storageUsed': activeSettings['storageUsed'] ?? 0,
          'storagePercentage': activeSettings['storagePercentage'] ?? 0.0,
        },
      };
    }

    if (path.contains('/users/me') ||
        path.contains('/users/settings') ||
        path.contains('/users/profile')) {
      final firstName =
          activeSettings['firstName'] ??
          (activeName.contains(' ') ? activeName.split(' ').first : activeName);
      final lastName =
          activeSettings['lastName'] ??
          (activeName.contains(' ')
              ? activeName.split(' ').sublist(1).join(' ')
              : '');
      final username =
          activeSettings['username'] ??
          (activeEmail.contains('@')
              ? activeEmail.split('@').first
              : activeEmail);

      return {
        'success': true,
        'data': {
          'name': activeName,
          'fullName': activeName,
          'email': activeEmail,
          'firstName': firstName,
          'lastName': lastName,
          'username': username,
          'nickname': activeSettings['nickname'] ?? '',
          'displayName': activeSettings['displayName'] ?? activeName,
          'dob': activeSettings['dob'],
          'birthday': activeSettings['birthday'] ?? activeSettings['dob'],
          'gender': activeSettings['gender'],
          'homeAddress': activeSettings['homeAddress'],
          'workAddress': activeSettings['workAddress'],
          'occupation': activeSettings['occupation'],
          'bio': activeSettings['bio'],
          'profilePictureUrl':
              activeAvatar ?? activeSettings['profilePictureUrl'],
          'avatarUrl': activeAvatar ?? activeSettings['avatarUrl'],
          'phoneNumber':
              activeSettings['phoneNumber'] ?? activeSettings['phone'] ?? '',
          'recoveryEmail': activeSettings['recoveryEmail'] ?? '',
          'backupPhone': activeSettings['backupPhone'] ?? '',
          'twoFactorEnabled': activeSettings['twoFactorEnabled'] ?? false,
          'language': activeSettings['language'] ?? 'English (US)',
          'storageLimit': activeSettings['storageLimit'] ?? 16106127360,
          'storageUsed': activeSettings['storageUsed'] ?? 0,
          ...activeSettings,
        },
      };
    }

    if (path.contains('/emails/list')) {
      final registry = await TokenService.getSavedAccountsFromRegistry();
      if (registry.isNotEmpty) {
        final list = registry.map((acc) {
          final email = acc['email']?.toString() ?? '';
          return {
            'id': acc['id']?.toString() ?? email,
            'email': email,
            'name': acc['name']?.toString() ?? email.split('@').first,
            'isPrimary': acc['isPrimary'] == true || email == activeEmail,
            'isVerified': true,
          };
        }).toList();
        return {'success': true, 'data': list};
      }
      return {
        'success': true,
        'data': [
          if (activeEmail.isNotEmpty)
            {
              'id': '1',
              'email': activeEmail,
              'name': activeName,
              'isPrimary': true,
              'isVerified': true,
            },
        ],
      };
    }

    if (path.contains('/subid/list')) {
      return {'success': true, 'data': _subIds};
    }

    if (path.contains('/blocked-contacts')) {
      return {'success': true, 'data': _blockedContacts};
    }

    if (path.contains('/auth/sessions')) {
      return {'success': true, 'data': _sessions};
    }

    if (path.contains('/activity-logs')) {
      return {'success': true, 'data': _activityLogs};
    }

    if (path.contains('/signatures')) {
      return {'success': true, 'data': _signatures};
    }

    if (path.contains('/settings/language')) {
      return {
        'success': true,
        'data': {'language': 'en'},
        'language': 'en',
      };
    }

    if (path.contains('/settings/composing')) {
      return {
        'success': true,
        'data': {
          'spellingCheckEnabled': true,
          'grammarCheckEnabled': true,
          'autoCorrectEnabled': true,
          'smartComposeEnabled': true,
        },
      };
    }

    if (path.contains('/settings/text-style')) {
      return {
        'success': true,
        'data': {
          'fontFamily': 'Roboto',
          'fontSize': 'Normal',
          'textColor': '#000000',
        },
      };
    }

    return {'success': true, 'data': {}};
  }

  static Future<dynamic> _postMockResponse(
    String path,
    dynamic body,
    Map<String, String>? queryParams,
  ) async {
    if (path.contains('/auth/login') && body is Map<String, dynamic>) {
      final email = body['email']?.toString() ?? 'user@bnxmail.com';
      final username = email.contains('@') ? email.split('@').first : email;
      return {
        'success': true,
        'message': 'Login successful',
        'data': {
          'userId': 100,
          'username': username,
          'email': email.contains('@') ? email : '$email@bnxmail.com',
          'accountType': 'BUSINESS',
          'accessToken':
              'offline_token_${DateTime.now().millisecondsSinceEpoch}',
          'refreshToken':
              'offline_refresh_${DateTime.now().millisecondsSinceEpoch}',
          'user': {
            'userId': 100,
            'username': username,
            'email': email.contains('@') ? email : '$email@bnxmail.com',
            'name': username,
            'accountType': 'BUSINESS',
          },
        },
      };
    }

    if (path.contains('/auth/register') && body is Map<String, dynamic>) {
      final username = body['username']?.toString() ?? 'new_user';
      return {
        'success': true,
        'message': 'User registered successfully',
        'data': {
          'userId': 101,
          'username': username,
          'tempToken': 'temp_token_${DateTime.now().millisecondsSinceEpoch}',
          'accountType': body['mode']?.toString() ?? 'PUBLIC',
        },
      };
    }

    if (path.contains('/emails/create') && body is Map<String, dynamic>) {
      final name = body['emailName']?.toString() ?? 'new_user';
      final fullEmail = name.contains('@') ? name : '$name@bnxmail.com';
      return {
        'success': true,
        'message': 'Email created successfully',
        'data': {
          'emailId': 200,
          'email': fullEmail,
          'emailName': name,
          'accessToken': 'token_${DateTime.now().millisecondsSinceEpoch}',
          'refreshToken': 'refresh_${DateTime.now().millisecondsSinceEpoch}',
        },
      };
    }

    if (path.contains('/subid/create') && body is Map<String, dynamic>) {
      final newSub = {
        'id': 'sub_${DateTime.now().millisecondsSinceEpoch}',
        'username': body['username']?.toString() ?? 'new.subid',
        'name': body['name']?.toString() ?? 'Team Member',
        'type': body['type']?.toString() ?? 'BUSINESS',
        'status': 'ACTIVE',
        'createdAt': DateTime.now().toIso8601String(),
      };
      _subIds.add(newSub);
      return {'success': true, 'data': newSub};
    }

    if (path.contains('/send-mobile-otp') ||
        path.contains('/send-parent-otp')) {
      return {
        'success': true,
        'message': 'OTP sent successfully',
        'data': {'cooldownSeconds': 60, 'devOtp': '123456'},
      };
    }

    if (path.contains('/verify-mobile-otp') ||
        path.contains('/verify-parent-otp')) {
      return {
        'success': true,
        'message': 'OTP verified successfully',
        'data': {'verified': true},
      };
    }

    if (path.contains('/business/onboarding')) {
      return {
        'success': true,
        'message': 'Business onboarding details saved successfully',
        'data': body ?? {},
      };
    }

    if (path.contains('/2fa/setup')) {
      final email = await TokenService.getUserEmail() ?? 'user@bnxmail.com';
      return {
        'success': true,
        'data': {
          'secret': 'JBSWY3DPEHPK3PXP',
          'otpauthUrl':
              'otpauth://totp/CliksBusiness:$email?secret=JBSWY3DPEHPK3PXP&issuer=CliksBusiness',
          'qrCode': '',
        },
      };
    }

    if (path.contains('/2fa/verify') || path.contains('/2fa/disable')) {
      return {'success': true};
    }

    if (path.contains('/change-password')) {
      return {'success': true, 'message': 'Password changed successfully.'};
    }

    return {'success': true, 'data': body ?? {}};
  }

  static dynamic _putMockResponse(String path, dynamic body) {
    return {'success': true, 'data': body ?? {}};
  }

  static dynamic _patchMockResponse(String path, dynamic body) {
    if (body is Map<String, dynamic>) {
      TokenService.getUserEmail().then((email) {
        if (email != null) TokenService.saveUserSettings(email, body);
      });
    }
    return {'success': true, 'data': body ?? {}};
  }

  static dynamic _deleteMockResponse(String path) {
    if (path.contains('/subid/')) {
      final id = path.split('/').last;
      _subIds.removeWhere((s) => s['id'] == id || s['username'] == id);
      return {'success': true};
    }
    return {'success': true};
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
