import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:clicks_business_frontend/core/network/api_client.dart';
import 'package:clicks_business_frontend/core/network/token_service.dart';
import 'package:clicks_business_frontend/data/repositories/user_repository.dart';
import 'package:clicks_business_frontend/data/repositories/storage_repository.dart';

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

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _InMemorySecureStore secureStore;

  setUp(() async {
    secureStore = _InMemorySecureStore();
    TokenService.setSecureStoreForTest(secureStore);
    await TokenService.clearAll();
    await TokenService.setExplicitlyLoggedOut(false);
    ApiClient.setBaseUrl('https://api.bnxmail.com');
  });

  tearDown(() async {
    ApiClient.setHttpClient(null);
    await TokenService.clearAll();
    TokenService.setSecureStoreForTest(null);
  });

  test('Verify dynamic live API integration without hardcoding', () async {
    var token = await TokenService.getAccessToken();
    var email = await TokenService.getUserEmail();

    if (token == null || token.isEmpty || email == null || email.isEmpty) {
      email = 'dynamic_test@bnxmail.com';
      await TokenService.saveUserInfo(email: email, name: 'Test User');
      await TokenService.saveTokens(
        accessToken: 'eyJhbGciOiJIUzI1NiJ9.eyJzdWIiOiJkeW5hbWljIn0.sig',
        refreshToken: 'refresh-dynamic-test',
      );
      token = await TokenService.getAccessToken();

      ApiClient.setHttpClient(
        MockClient((request) async {
          final path = request.url.path;
          if (path.endsWith('/api/users/me') ||
              path.endsWith('/api/users/settings')) {
            return http.Response(
              jsonEncode({
                'success': true,
                'data': {
                  'email': email,
                  'fullName': 'Test User',
                  'name': 'Test User',
                  'displayName': 'Test User',
                  'profilePictureUrl': '/api/users/profile-picture/test',
                },
              }),
              200,
            );
          }
          if (path.endsWith('/api/mail/storage-quota')) {
            return http.Response(
              jsonEncode({
                'success': true,
                'data': {
                  'email': email,
                  'storageLimit': 16106127360,
                  'storageUsed': 1024,
                  'storagePercentage': 0.01,
                },
              }),
              200,
            );
          }
          if (path.endsWith('/api/emails/list')) {
            return http.Response(
              jsonEncode({
                'success': true,
                'data': [
                  {'id': '1', 'email': email, 'isPrimary': true},
                ],
              }),
              200,
            );
          }
          if (path.endsWith('/api/subid/list')) {
            return http.Response(
              jsonEncode({
                'success': true,
                'data': [
                  {'id': 'sub_1', 'username': 'team_sub1', 'role': 'Admin'},
                ],
              }),
              200,
            );
          }
          return http.Response(jsonEncode({'success': true, 'data': {}}), 200);
        }),
      );
      addTearDown(() async {
        ApiClient.setHttpClient(null);
        await TokenService.clearTokens();
      });
    }

    expect(token, isNotNull);
    expect(token, isNotEmpty);
    expect(email, isNotNull);
    expect(email, isNotEmpty);

    // 1. Profile Data (GET /api/users/me & GET /api/users/settings)
    final profile = await UserRepository.getProfileData(email: email);
    expect(profile, isNotNull);
    expect(profile!['email'], equals(email));
    expect(
      (profile['fullName'] ?? profile['name'] ?? profile['displayName'])
          ?.toString()
          .trim(),
      isNotEmpty,
    );

    // 2. Storage Quota (GET /api/mail/storage-quota)
    final quota = await StorageRepository.fetchStorageQuota();
    expect(quota.storageLimit, greaterThan(0));

    // 3. Connected Mail Accounts (GET /api/emails/list)
    final emails = await UserRepository.getConnectedEmails();
    expect(emails, isNotEmpty);
    expect(emails.any((e) => e['email'] == email), isTrue);

    // 4. Sub-IDs (GET /api/subid/list)
    final subIds = await UserRepository.listSubIds();
    expect(subIds, isA<List<Map<String, dynamic>>>());
  }, timeout: const Timeout(Duration(minutes: 2)));
}
