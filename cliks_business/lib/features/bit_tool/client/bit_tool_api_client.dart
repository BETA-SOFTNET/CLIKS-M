import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../../../core/network/api_client.dart';
import '../../../core/network/token_service.dart';

class BitToolApiConfig {
  static const String bnxBaseUrl = 'https://api.bnxmail.com/api';
  static const String bitToolBaseUrl = 'https://api.bit-tool.com/api';
  static const String openMeteoBaseUrl = 'https://api.open-meteo.com/v1';
  static const String geocodingBaseUrl = 'https://api.bigdatacloud.net/data';
  static const String frankfurterBaseUrl = 'https://api.frankfurter.dev/v2';
  static const Duration timeout = Duration(seconds: 15);
}

class BitToolApiException implements Exception {
  final int? statusCode;
  final String message;

  const BitToolApiException(this.message, {this.statusCode});

  @override
  String toString() => statusCode != null
      ? 'BitToolApiException($statusCode): $message'
      : message;
}

class BitToolUnauthorizedException extends BitToolApiException {
  const BitToolUnauthorizedException(super.message) : super(statusCode: 401);
}

class BitToolForbiddenException extends BitToolApiException {
  const BitToolForbiddenException(super.message) : super(statusCode: 403);
}

class BitToolNotFoundException extends BitToolApiException {
  const BitToolNotFoundException(super.message) : super(statusCode: 404);
}

class BitToolValidationException extends BitToolApiException {
  const BitToolValidationException(super.message, {super.statusCode = 400});
}

class BitToolServerException extends BitToolApiException {
  const BitToolServerException(super.message, {super.statusCode = 500});
}

typedef AccessTokenReader = Future<String?> Function();
typedef RefreshSessionHandler = Future<bool> Function();

class BitToolApiClient {
  final http.Client _httpClient;
  final AccessTokenReader _tokenReader;
  final RefreshSessionHandler _refreshHandler;

  BitToolApiClient({
    http.Client? httpClient,
    AccessTokenReader? tokenReader,
    RefreshSessionHandler? refreshHandler,
  }) : _httpClient = httpClient ?? http.Client(),
       _tokenReader = tokenReader ?? TokenService.getAccessToken,
       _refreshHandler = refreshHandler ?? ApiClient.refreshSession;

  static bool isTrustedAuthUrl(Uri uri) {
    final origin = uri.origin.toLowerCase();
    return origin == Uri.parse(BitToolApiConfig.bnxBaseUrl).origin.toLowerCase() ||
        origin == Uri.parse(BitToolApiConfig.bitToolBaseUrl).origin.toLowerCase() ||
        origin == Uri.parse(ApiClient.baseUrl).origin.toLowerCase();
  }

  Future<Map<String, String>> _buildHeaders({
    required Uri uri,
    bool includeAuth = true,
  }) async {
    final headers = <String, String>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };
    if (includeAuth && isTrustedAuthUrl(uri)) {
      final token = (await _tokenReader())?.trim();
      if (token != null && token.isNotEmpty) {
        headers['Authorization'] = 'Bearer $token';
      }
    }
    return headers;
  }

  Future<dynamic> _executeWithRetry(
    Uri uri,
    Future<http.Response> Function(Map<String, String> headers) sendFn, {
    required bool includeAuth,
    required bool allowRetryOn401,
  }) async {
    final canAttachAuth = includeAuth && isTrustedAuthUrl(uri);
    final headers = await _buildHeaders(uri: uri, includeAuth: canAttachAuth);
    http.Response res;
    try {
      res = await sendFn(headers).timeout(BitToolApiConfig.timeout);
    } on TimeoutException {
      throw const BitToolApiException('Request timed out.', statusCode: 408);
    } on SocketException {
      throw const BitToolApiException(
        'Network unavailable.',
        statusCode: 503,
      );
    } on http.ClientException catch (e) {
      throw BitToolApiException(
        e.message.isNotEmpty ? e.message : 'Network request failed.',
        statusCode: 503,
      );
    }

    if (res.statusCode == 401 && canAttachAuth && allowRetryOn401) {
      final refreshed = await _refreshHandler();
      if (refreshed) {
        final retryHeaders = await _buildHeaders(uri: uri, includeAuth: true);
        try {
          res = await sendFn(retryHeaders).timeout(BitToolApiConfig.timeout);
        } on TimeoutException {
          throw const BitToolApiException('Request timed out.', statusCode: 408);
        } on SocketException {
          throw const BitToolApiException(
            'Network unavailable.',
            statusCode: 503,
          );
        } on http.ClientException catch (e) {
          throw BitToolApiException(
            e.message.isNotEmpty ? e.message : 'Network request failed.',
            statusCode: 503,
          );
        }
      }
    }

    return _handleResponse(res);
  }

  Future<dynamic> get(String url, {bool includeAuth = true}) {
    final uri = Uri.parse(url);
    return _executeWithRetry(
      uri,
      (headers) => _httpClient.get(uri, headers: headers),
      includeAuth: includeAuth,
      allowRetryOn401: true,
    );
  }

  Future<dynamic> post(
    String url, {
    Object? body,
    bool includeAuth = true,
    bool allowRetryOn401 = false,
  }) {
    final uri = Uri.parse(url);
    final encoded = body == null ? null : jsonEncode(body);
    return _executeWithRetry(
      uri,
      (headers) => _httpClient.post(uri, headers: headers, body: encoded),
      includeAuth: includeAuth,
      allowRetryOn401: allowRetryOn401,
    );
  }

  Future<dynamic> put(
    String url, {
    Object? body,
    bool includeAuth = true,
  }) {
    final uri = Uri.parse(url);
    final encoded = body == null ? null : jsonEncode(body);
    return _executeWithRetry(
      uri,
      (headers) => _httpClient.put(uri, headers: headers, body: encoded),
      includeAuth: includeAuth,
      allowRetryOn401: true,
    );
  }

  Future<dynamic> delete(String url, {bool includeAuth = true}) {
    final uri = Uri.parse(url);
    return _executeWithRetry(
      uri,
      (headers) => _httpClient.delete(uri, headers: headers),
      includeAuth: includeAuth,
      allowRetryOn401: true,
    );
  }

  dynamic _handleResponse(http.Response res) {
    final code = res.statusCode;
    final trimmed = res.body.trim();

    if (code >= 200 && code < 300) {
      if (code == 204 || trimmed.isEmpty) {
        return <String, dynamic>{'success': true, 'statusCode': 204};
      }
      return jsonDecode(trimmed);
    }

    String errMsg = 'Request failed with status $code';
    if (trimmed.isNotEmpty) {
      try {
        final decoded = jsonDecode(trimmed);
        if (decoded is Map<String, dynamic>) {
          final m = decoded['message'] ?? decoded['error'] ?? decoded['msg'];
          final details = decoded['errors'] ?? decoded['details'];
          if (m != null && m.toString().trim().isNotEmpty) {
            errMsg = m.toString().trim();
          }
          if (details != null) {
            errMsg = '$errMsg ($details)';
          }
        }
      } catch (_) {
        errMsg = trimmed;
      }
    }

    if (code == 401) {
      throw BitToolUnauthorizedException(errMsg);
    }
    if (code == 403) {
      throw BitToolForbiddenException(errMsg);
    }
    if (code == 404) {
      throw BitToolNotFoundException(errMsg);
    }
    if (code == 400 || code == 422) {
      throw BitToolValidationException(errMsg, statusCode: code);
    }
    if (code >= 500) {
      throw BitToolServerException(errMsg, statusCode: code);
    }
    throw BitToolApiException(errMsg, statusCode: code);
  }
}
