import 'dart:convert';

import 'package:clicks_business_frontend/core/network/api_client.dart';
import 'package:clicks_business_frontend/core/network/api_exception.dart';
import 'package:clicks_business_frontend/core/network/token_service.dart';
import 'package:clicks_business_frontend/data/repositories/subscription_repository.dart';
import 'package:clicks_business_frontend/features/bit_tool/client/bit_tool_api_client.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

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

String _buildJwt({required int expSeconds, required String email}) {
  final header = base64Url
      .encode(utf8.encode(jsonEncode({'alg': 'HS256', 'typ': 'JWT'})))
      .replaceAll('=', '');
  final payload = base64Url
      .encode(
        utf8.encode(jsonEncode({'sub': 'u1', 'email': email, 'exp': expSeconds})),
      )
      .replaceAll('=', '');
  return '$header.$payload.sig';
}

void main() {
  late int futureExp;

  setUp(() async {
    futureExp = DateTime.now().millisecondsSinceEpoch ~/ 1000 + 3600;
    TokenService.setSecureStoreForTest(_InMemorySecureStore());
    await TokenService.clearAll();
    await TokenService.setExplicitlyLoggedOut(false);
    ApiClient.setCliksPaymentsBaseUrl(null);
    SubscriptionRepository.clearVerifiedSubscriptions();
  });

  tearDown(() async {
    ApiClient.setCliksPaymentsBaseUrl(null);
    SubscriptionRepository.clearVerifiedSubscriptions();
    await TokenService.clearAll();
    TokenService.setSecureStoreForTest(null);
  });

  test('isTrustedCliksOrigin allows production and staging, rejects untrusted hosts', () {
    expect(
      ApiClient.isTrustedCliksOrigin(
        Uri.parse('https://api.cliksbusiness.com/api/v1/auth/sso'),
      ),
      isTrue,
    );
    expect(
      ApiClient.isTrustedCliksOrigin(
        Uri.parse('https://staging-api.cliksbusiness.com/api/v1/auth/sso'),
      ),
      isTrue,
    );
    expect(
      ApiClient.isTrustedCliksOrigin(
        Uri.parse('https://evil.example.com/api/v1/auth/sso'),
      ),
      isFalse,
    );
  });

  test('untrusted baseUrlOverride is rejected with HTTP 400 before sending tokens', () async {
    final bnx = _buildJwt(expSeconds: futureExp, email: 'alice@bnxmail.com');
    await TokenService.saveTokens(accessToken: bnx, refreshToken: 'r1');
    await TokenService.saveUserInfo(email: 'alice@bnxmail.com', name: 'Alice');

    var called = false;
    final client = MockClient((_) async {
      called = true;
      return http.Response('{}', 200);
    });

    await expectLater(
      () => ApiClient.requestCliksJson(
        method: 'GET',
        path: '/people',
        accountKey: 'alice@bnxmail.com',
        baseUrlOverride: 'https://evil.example.com/api/v1',
        httpClient: client,
      ),
      throwsA(
        isA<ApiException>().having((e) => e.statusCode, 'statusCode', 400),
      ),
    );
    expect(called, isFalse);
  });

  test('SubscriptionRepository.getBusinessSubscription uses requestCliksJson and isolates cache by environment', () async {
    final bnx = _buildJwt(expSeconds: futureExp, email: 'alice@bnxmail.com');
    final cliks = _buildJwt(expSeconds: futureExp, email: 'alice@bnxmail.com');
    await TokenService.saveTokens(accessToken: bnx, refreshToken: 'r1');
    await TokenService.saveUserInfo(email: 'alice@bnxmail.com', name: 'Alice');
    await TokenService.saveCliksTokens(
      accessToken: cliks,
      accountKey: 'alice@bnxmail.com',
    );

    final client = MockClient((req) async {
      expect(req.headers['Authorization'], 'Bearer $cliks');
      if (req.url.path.endsWith('/business/subscription/alice%40bnxmail.com')) {
        return http.Response(
          jsonEncode({
            'success': true,
            'data': {'plan_name': 'Growth', 'is_verified': true},
          }),
          200,
        );
      }
      return http.Response(jsonEncode({'success': false}), 404);
    });

    final sub = await SubscriptionRepository.getBusinessSubscription(
      'alice@bnxmail.com',
      httpClient: client,
    );
    expect(sub?['plan_name'], 'Growth');

    // Recording verified subscription in prod must not leak to staging cache.
    SubscriptionRepository.recordVerifiedSubscription(
      userEmail: 'alice@bnxmail.com',
      planName: 'Enterprise',
      tierNumber: 4,
      paymentId: 'pay_1',
      orderId: 'ord_1',
    );
    ApiClient.setCliksPaymentsBaseUrl('https://staging-api.cliksbusiness.com/api/v1');
    final stagingSub = await SubscriptionRepository.getBusinessSubscription(
      'alice@bnxmail.com',
      httpClient: client,
    );
    expect(stagingSub?['plan_name'], 'Growth');
  });

  test('BitToolApiClient refreshes once on 401 and never sends tokens to third-party hosts', () async {
    var currentToken = 'expired-token';
    var refreshCalls = 0;
    var bitToolCalls = 0;

    final mockHttp = MockClient((req) async {
      if (req.url.host == 'api.open-meteo.com') {
        expect(req.headers.containsKey('Authorization'), isFalse);
        return http.Response(jsonEncode({'current_weather': {}}), 200);
      }
      if (req.url.host == 'api.bit-tool.com') {
        bitToolCalls++;
        if (req.headers['Authorization'] == 'Bearer expired-token') {
          return http.Response(jsonEncode({'message': 'Expired'}), 401);
        }
        expect(req.headers['Authorization'], 'Bearer fresh-token');
        return http.Response(jsonEncode({'data': []}), 200);
      }
      return http.Response('Not found', 404);
    });

    final client = BitToolApiClient(
      httpClient: mockHttp,
      tokenReader: () async => currentToken,
      refreshHandler: () async {
        refreshCalls++;
        currentToken = 'fresh-token';
        return true;
      },
    );

    // Third-party call must not include Authorization header even if includeAuth=true.
    await client.get(
      '${BitToolApiConfig.openMeteoBaseUrl}/forecast?latitude=12&longitude=77',
      includeAuth: true,
    );

    // BitTool call triggers single refresh and succeeds on retry.
    final res = await client.get('${BitToolApiConfig.bitToolBaseUrl}/calculator/history');
    expect(res, isA<Map<String, dynamic>>());
    expect(refreshCalls, 1);
    expect(bitToolCalls, 2);
  });
}
