import 'dart:convert';
import 'dart:io';

import 'package:clicks_business_frontend/core/network/api_client.dart';
import 'package:clicks_business_frontend/core/network/api_exception.dart';
import 'package:clicks_business_frontend/core/network/token_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

String _buildJwt({
  required int expSeconds,
  String sub = 'user-1',
  String email = 'user1@bnxmail.com',
}) {
  final header = base64Url.encode(
    utf8.encode(jsonEncode({'alg': 'HS256', 'typ': 'JWT'})),
  ).replaceAll('=', '');
  final payload = base64Url.encode(
    utf8.encode(jsonEncode({'sub': sub, 'email': email, 'exp': expSeconds})),
  ).replaceAll('=', '');
  return '$header.$payload.sig';
}

class _InMemorySecureStore implements SecureKeyValueStore {
  final Map<String, String> data = <String, String>{};

  @override
  Future<String?> read(String key) async => data[key];

  @override
  Future<void> write(String key, String value) async {
    data[key] = value;
  }

  @override
  Future<void> delete(String key) async {
    data.remove(key);
  }

  @override
  Future<Map<String, String>> readAll() async =>
      Map<String, String>.from(data);
}

class _FailingSecureStore implements SecureKeyValueStore {
  @override
  Future<String?> read(String key) async => throw StateError('Keychain locked');

  @override
  Future<void> write(String key, String value) async =>
      throw StateError('Keychain locked');

  @override
  Future<void> delete(String key) async => throw StateError('Keychain locked');

  @override
  Future<Map<String, String>> readAll() async =>
      throw StateError('Keychain locked');
}

void main() {
  late int futureExp;
  late int pastExp;
  late _InMemorySecureStore secureStore;

  setUp(() async {
    final nowSec = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    futureExp = nowSec + 3600;
    pastExp = nowSec - 3600;

    secureStore = _InMemorySecureStore();
    TokenService.setSecureStoreForTest(secureStore);
    await TokenService.clearAll();
    await TokenService.setExplicitlyLoggedOut(false);
    ApiClient.setBaseUrl('https://api.bnxmail.com');
  });

  tearDown(() async {
    await TokenService.clearAll();
    TokenService.setSecureStoreForTest(null);
  });

  test(
    'expired BNXMail token refreshes via /api/auth/refresh, exchanges via /auth/sso, and completes Cliks request',
    () async {
      final expiredBnx = _buildJwt(expSeconds: pastExp, email: 'alice@bnxmail.com');
      final freshBnx = _buildJwt(expSeconds: futureExp, email: 'alice@bnxmail.com');
      final freshCliks = _buildJwt(expSeconds: futureExp, email: 'alice@bnxmail.com');

      await TokenService.saveUserInfo(email: 'alice@bnxmail.com', name: 'Alice');
      await TokenService.saveTokens(
        accessToken: expiredBnx,
        refreshToken: 'refresh-old-1',
      );

      var refreshCalls = 0;
      var ssoCalls = 0;
      var peopleCalls = 0;

      final client = MockClient((req) async {
        if (req.url.path == '/api/auth/refresh') {
          refreshCalls++;
          final body = jsonDecode(req.body) as Map<String, dynamic>;
          expect(body['refreshToken'], 'refresh-old-1');
          return http.Response(
            jsonEncode({
              'accessToken': freshBnx,
              'refreshToken': 'refresh-rotated-2',
            }),
            200,
          );
        }
        if (req.url.path == '/api/v1/auth/sso') {
          ssoCalls++;
          final body = jsonDecode(req.body) as Map<String, dynamic>;
          expect(body['bnxToken'], freshBnx);
          expect(body['appType'], 'BUSINESS');
          return http.Response(
            jsonEncode({
              'success': true,
              'data': {
                'accessToken': freshCliks,
                'user': {'email': 'alice@bnxmail.com'},
              },
            }),
            200,
          );
        }
        if (req.url.path == '/api/v1/people') {
          peopleCalls++;
          expect(req.headers['Authorization'], 'Bearer $freshCliks');
          return http.Response(
            jsonEncode({'success': true, 'data': []}),
            200,
          );
        }
        return http.Response('Not found', 404);
      });

      final res = await ApiClient.requestCliksJson(
        method: 'GET',
        path: '/people',
        accountKey: 'alice@bnxmail.com',
        httpClient: client,
      );

      expect(res['success'], isTrue);
      expect(refreshCalls, 1);
      expect(ssoCalls, 1);
      expect(peopleCalls, 1);
      expect(await TokenService.getAccessToken(), freshBnx);
      expect(await TokenService.getRefreshToken(), 'refresh-rotated-2');
      expect(
        await TokenService.getCliksAccessToken(accountKey: 'alice@bnxmail.com'),
        freshCliks,
      );
    },
  );

  test(
    'Cliks 401 triggers single recovery retry and prevents infinite retry loops',
    () async {
      final validBnx = _buildJwt(expSeconds: futureExp, email: 'alice@bnxmail.com');
      final staleCliks = _buildJwt(expSeconds: futureExp, email: 'alice@bnxmail.com', sub: 'stale');
      final renewedBnx = _buildJwt(expSeconds: futureExp + 100, email: 'alice@bnxmail.com');
      final renewedCliks = _buildJwt(expSeconds: futureExp + 100, email: 'alice@bnxmail.com', sub: 'new');

      await TokenService.saveUserInfo(email: 'alice@bnxmail.com', name: 'Alice');
      await TokenService.saveTokens(
        accessToken: validBnx,
        refreshToken: 'refresh-1',
      );
      await TokenService.saveCliksTokens(
        accessToken: staleCliks,
        accountKey: 'alice@bnxmail.com',
      );

      var peopleCalls = 0;
      var ssoCalls = 0;
      var refreshCalls = 0;

      final client = MockClient((req) async {
        if (req.url.path == '/api/v1/people') {
          peopleCalls++;
          // Always return 401 to verify single retry limit.
          return http.Response(
            jsonEncode({'success': false, 'message': 'Unauthorized'}),
            401,
          );
        }
        if (req.url.path == '/api/v1/auth/sso') {
          ssoCalls++;
          final body = jsonDecode(req.body) as Map<String, dynamic>;
          if (body['bnxToken'] == validBnx) {
            return http.Response(jsonEncode({'success': false}), 401);
          }
          return http.Response(
            jsonEncode({
              'success': true,
              'data': {
                'accessToken': renewedCliks,
                'user': {'email': 'alice@bnxmail.com'},
              },
            }),
            200,
          );
        }
        if (req.url.path == '/api/auth/refresh') {
          refreshCalls++;
          return http.Response(
            jsonEncode({
              'accessToken': renewedBnx,
              'refreshToken': 'refresh-2',
            }),
            200,
          );
        }
        return http.Response('Not found', 404);
      });

      await expectLater(
        () => ApiClient.requestCliksJson(
          method: 'GET',
          path: '/people',
          accountKey: 'alice@bnxmail.com',
          httpClient: client,
        ),
        throwsA(
          isA<ApiException>().having((e) => e.statusCode, 'statusCode', 401),
        ),
      );

      expect(peopleCalls, 2); // Initial attempt + 1 recovery retry
      expect(refreshCalls, 1);
      expect(ssoCalls, 2); // Rejected validBnx + renewedBnx
    },
  );

  test(
    'rejected refresh token throws 401 requiring sign-in',
    () async {
      final expiredBnx = _buildJwt(expSeconds: pastExp, email: 'alice@bnxmail.com');
      await TokenService.saveUserInfo(email: 'alice@bnxmail.com', name: 'Alice');
      await TokenService.saveTokens(
        accessToken: expiredBnx,
        refreshToken: 'revoked-refresh',
      );

      final client = MockClient((req) async {
        if (req.url.path == '/api/auth/refresh') {
          return http.Response(
            jsonEncode({'message': 'Refresh token revoked'}),
            401,
          );
        }
        return http.Response('Unexpected', 500);
      });

      await expectLater(
        () => ApiClient.requestCliksJson(
          method: 'GET',
          path: '/people',
          accountKey: 'alice@bnxmail.com',
          httpClient: client,
        ),
        throwsA(
          isA<ApiException>().having((e) => e.statusCode, 'statusCode', 401),
        ),
      );
    },
  );

  test(
    'network failure during refresh throws 503 without clearing tokens or forcing 401',
    () async {
      final expiredBnx = _buildJwt(expSeconds: pastExp, email: 'alice@bnxmail.com');
      await TokenService.saveUserInfo(email: 'alice@bnxmail.com', name: 'Alice');
      await TokenService.saveTokens(
        accessToken: expiredBnx,
        refreshToken: 'valid-refresh',
      );

      final client = MockClient((req) async {
        if (req.url.path == '/api/auth/refresh') {
          throw const SocketException('No internet');
        }
        return http.Response('Unexpected', 500);
      });

      await expectLater(
        () => ApiClient.requestCliksJson(
          method: 'GET',
          path: '/people',
          accountKey: 'alice@bnxmail.com',
          httpClient: client,
        ),
        throwsA(
          isA<ApiException>().having((e) => e.statusCode, 'statusCode', 503),
        ),
      );

      // Refresh token must remain intact after a transient network error.
      expect(await TokenService.getRefreshToken(), 'valid-refresh');
    },
  );

  test(
    'concurrent requests share a single /api/auth/refresh and /auth/sso call',
    () async {
      final expiredBnx = _buildJwt(expSeconds: pastExp, email: 'alice@bnxmail.com');
      final freshBnx = _buildJwt(expSeconds: futureExp, email: 'alice@bnxmail.com');
      final freshCliks = _buildJwt(expSeconds: futureExp, email: 'alice@bnxmail.com');

      await TokenService.saveUserInfo(email: 'alice@bnxmail.com', name: 'Alice');
      await TokenService.saveTokens(
        accessToken: expiredBnx,
        refreshToken: 'refresh-concurrent',
      );

      var refreshCalls = 0;
      var ssoCalls = 0;
      var peopleCalls = 0;

      final client = MockClient((req) async {
        if (req.url.path == '/api/auth/refresh') {
          refreshCalls++;
          await Future<void>.delayed(const Duration(milliseconds: 30));
          return http.Response(
            jsonEncode({
              'accessToken': freshBnx,
              'refreshToken': 'refresh-concurrent-2',
            }),
            200,
          );
        }
        if (req.url.path == '/api/v1/auth/sso') {
          ssoCalls++;
          await Future<void>.delayed(const Duration(milliseconds: 30));
          return http.Response(
            jsonEncode({
              'success': true,
              'data': {
                'accessToken': freshCliks,
                'user': {'email': 'alice@bnxmail.com'},
              },
            }),
            200,
          );
        }
        if (req.url.path == '/api/v1/people') {
          peopleCalls++;
          return http.Response(
            jsonEncode({'success': true, 'data': []}),
            200,
          );
        }
        return http.Response('Not found', 404);
      });

      final results = await Future.wait([
        ApiClient.requestCliksJson(
          method: 'GET',
          path: '/people',
          accountKey: 'alice@bnxmail.com',
          httpClient: client,
        ),
        ApiClient.requestCliksJson(
          method: 'GET',
          path: '/people',
          accountKey: 'alice@bnxmail.com',
          httpClient: client,
        ),
        ApiClient.requestCliksJson(
          method: 'GET',
          path: '/people',
          accountKey: 'alice@bnxmail.com',
          httpClient: client,
        ),
      ]);

      expect(results.every((r) => r['success'] == true), isTrue);
      expect(refreshCalls, 1);
      expect(ssoCalls, 1);
      expect(peopleCalls, 3);
    },
  );

  test(
    'account switching isolates tokens and explicit logout blocks recovery',
    () async {
      final expiredAliceBnx = _buildJwt(expSeconds: pastExp, email: 'alice@bnxmail.com');
      final freshAliceBnx = _buildJwt(expSeconds: futureExp, email: 'alice@bnxmail.com');
      final aliceCliks = _buildJwt(expSeconds: futureExp, email: 'alice@bnxmail.com');
      final bobBnx = _buildJwt(expSeconds: futureExp, email: 'bob@bnxmail.com');
      final bobCliks = _buildJwt(expSeconds: futureExp, email: 'bob@bnxmail.com');

      await TokenService.saveTokens(
        accessToken: expiredAliceBnx,
        refreshToken: 'alice-refresh',
      );
      await TokenService.saveUserInfo(email: 'alice@bnxmail.com', name: 'Alice');
      await TokenService.saveTokens(
        accessToken: bobBnx,
        refreshToken: 'bob-refresh',
      );
      await TokenService.saveUserInfo(email: 'bob@bnxmail.com', name: 'Bob');

      final client = MockClient((req) async {
        if (req.url.path == '/api/auth/refresh') {
          final body = jsonDecode(req.body) as Map<String, dynamic>;
          expect(body['refreshToken'], 'alice-refresh');
          return http.Response(
            jsonEncode({
              'accessToken': freshAliceBnx,
              'refreshToken': 'alice-refresh-2',
            }),
            200,
          );
        }
        if (req.url.path == '/api/v1/auth/sso') {
          final body = jsonDecode(req.body) as Map<String, dynamic>;
          final bnx = body['bnxToken'] as String;
          if (bnx == bobBnx) {
            return http.Response(
              jsonEncode({
                'success': true,
                'data': {
                  'accessToken': bobCliks,
                  'user': {'email': 'bob@bnxmail.com'},
                },
              }),
              200,
            );
          }
          return http.Response(
            jsonEncode({
              'success': true,
              'data': {
                'accessToken': aliceCliks,
                'user': {'email': 'alice@bnxmail.com'},
              },
            }),
            200,
          );
        }
        if (req.url.path == '/api/v1/people') {
          return http.Response(jsonEncode({'success': true, 'data': []}), 200);
        }
        return http.Response('Not found', 404);
      });

      // Active account is Bob: calling with Alice's accountKey must be rejected.
      await expectLater(
        () => ApiClient.requestCliksJson(
          method: 'GET',
          path: '/people',
          accountKey: 'alice@bnxmail.com',
          httpClient: client,
        ),
        throwsA(
          isA<ApiException>().having((e) => e.statusCode, 'statusCode', 401),
        ),
      );

      // Bob's request succeeds.
      final bobRes = await ApiClient.requestCliksJson(
        method: 'GET',
        path: '/people',
        accountKey: 'bob@bnxmail.com',
        httpClient: client,
      );
      expect(bobRes['success'], isTrue);

      // Switch to Alice: her expired token refreshes and exchanges cleanly.
      await TokenService.switchActiveAccountSession('alice@bnxmail.com');
      final aliceRes = await ApiClient.requestCliksJson(
        method: 'GET',
        path: '/people',
        accountKey: 'alice@bnxmail.com',
        httpClient: client,
      );
      expect(aliceRes['success'], isTrue);

      // Explicit logout blocks token access/recovery.
      await TokenService.setExplicitlyLoggedOut(true);
      await expectLater(
        () => ApiClient.requestCliksJson(
          method: 'GET',
          path: '/people',
          accountKey: 'alice@bnxmail.com',
          httpClient: client,
        ),
        throwsA(
          isA<ApiException>().having((e) => e.statusCode, 'statusCode', 401),
        ),
      );
    },
  );

  test(
    'secure token read/write/delete, expectedAccount isolation, and logout cleanup',
    () async {
      final aliceToken = _buildJwt(expSeconds: futureExp, email: 'alice@bnxmail.com');
      final bobToken = _buildJwt(expSeconds: futureExp, email: 'bob@bnxmail.com');

      await TokenService.saveUserInfo(email: 'alice@bnxmail.com', name: 'Alice');
      await TokenService.saveTokens(
        accessToken: aliceToken,
        refreshToken: 'refresh-alice',
        expectedAccount: 'alice@bnxmail.com',
      );
      expect(await TokenService.getAccessToken(), aliceToken);

      // Registry metadata must not contain inline tokens.
      final rawReg = secureStore.data['bnx_saved_accounts_registry'] ?? '';
      expect(rawReg.contains(aliceToken), isFalse);
      expect(rawReg.contains('refresh-alice'), isFalse);

      // Stale expectedAccount write must not overwrite Bob's active tokens.
      await TokenService.saveUserInfo(email: 'bob@bnxmail.com', name: 'Bob');
      await TokenService.saveTokens(
        accessToken: bobToken,
        refreshToken: 'refresh-bob',
        expectedAccount: 'bob@bnxmail.com',
      );
      await TokenService.saveTokens(
        accessToken: aliceToken,
        refreshToken: 'refresh-alice',
        expectedAccount: 'alice@bnxmail.com',
      );
      expect(await TokenService.getAccessToken(), bobToken);

      // Logout clears Bob's active and per-account tokens.
      await TokenService.clearTokens();
      expect(await TokenService.getAccessToken(), isNull);
      expect(await TokenService.getRefreshToken(), isNull);
      expect(await TokenService.getAccountTokens('bob@bnxmail.com'), isNull);
      // Alice's isolated per-account tokens remain intact.
      final aliceStored = await TokenService.getAccountTokens('alice@bnxmail.com');
      expect(aliceStored?['accessToken'], aliceToken);
      expect(aliceStored?['refreshToken'], 'refresh-alice');
    },
  );

  test(
    'secure storage failure fails safely without plaintext fallback',
    () async {
      TokenService.setSecureStoreForTest(_FailingSecureStore());
      expect(await TokenService.getAccessToken(), isNull);
      expect(TokenService.hasStorageFailure, isTrue);
      expect(await TokenService.isLoggedIn(), isFalse);
    },
  );
}
