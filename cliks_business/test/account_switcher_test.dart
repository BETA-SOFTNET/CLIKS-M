import 'package:flutter_test/flutter_test.dart';
import 'package:clicks_business_frontend/core/network/token_service.dart';
import 'package:clicks_business_frontend/data/account_provider.dart';
import 'package:clicks_business_frontend/data/repositories/auth_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    await TokenService.clearAll();
  });

  test('Profile Account Switcher keeps only valid/recoverable sessions and deduplicates by userId/email', () async {
    // 1. Save active login account
    await TokenService.saveTokens(
      accessToken: 'jwt.valid.access1',
      refreshToken: 'jwt.valid.refresh1',
    );
    await TokenService.saveUserInfo(
      email: 'alpha@bnxmail.com',
      name: 'Alpha User',
    );

    // 2. Save second account with only a refresh token (recoverable session)
    await TokenService.saveAccountToRegistry({
      'email': 'beta@bnxmail.com',
      'name': 'Beta User',
      'userId': 'u_2',
      'accessToken': '',
      'refreshToken': 'jwt.valid.refresh2',
    });

    // 3. Save stale entry with neither access nor refresh token -> must be excluded
    await TokenService.saveAccountToRegistry({
      'email': 'stale@bnxmail.com',
      'name': 'Stale User',
      'accessToken': '',
      'refreshToken': '',
    });

    // 4. Save duplicate userId entry -> must be deduplicated
    await TokenService.saveAccountToRegistry({
      'email': 'beta_dup@bnxmail.com',
      'name': 'Beta Dup',
      'userId': 'u_2',
      'accessToken': 'jwt.valid.access2',
      'refreshToken': 'jwt.valid.refresh2',
    });

    final notifier = AccountsNotifier();
    await notifier.loadMailboxes();

    final emails = notifier.state.map((a) => a.email).toList();
    expect(emails, contains('alpha@bnxmail.com'));
    expect(emails, contains('beta_dup@bnxmail.com'));
    expect(emails, isNot(contains('stale@bnxmail.com')));
    expect(emails, isNot(contains('beta@bnxmail.com')));
  });

  test('Account switching, single-account sign out, and clearAll behave cleanly', () async {
    await TokenService.saveTokens(
      accessToken: 'jwt.access.one',
      refreshToken: 'jwt.refresh.one',
    );
    await TokenService.saveUserInfo(
      email: 'one@bnxmail.com',
      name: 'One',
    );
    await TokenService.saveAccountToRegistry({
      'email': 'two@bnxmail.com',
      'name': 'Two',
      'accessToken': 'jwt.access.two',
      'refreshToken': 'jwt.refresh.two',
    });

    await TokenService.switchActiveAccountSession('two@bnxmail.com');
    expect(await TokenService.getUserEmail(), 'two@bnxmail.com');
    expect(await TokenService.getAccessToken(), 'jwt.access.two');

    await TokenService.removeAccountFromRegistry('one@bnxmail.com');
    final afterSingleRemoval = await TokenService.getSavedAccountsFromRegistry();
    expect(afterSingleRemoval.length, 1);
    expect(afterSingleRemoval.first['email'], 'two@bnxmail.com');

    await TokenService.clearAll();
    expect(await TokenService.getSavedAccountsFromRegistry(), isEmpty);
  });

  test('logoutSpecificAccount signs out only active account and switches cleanly to remaining account', () async {
    await TokenService.saveTokens(
      accessToken: 'jwt.access.first',
      refreshToken: 'jwt.refresh.first',
    );
    await TokenService.saveUserInfo(
      email: 'first@bnxmail.com',
      name: 'First',
    );
    await TokenService.saveAccountToRegistry({
      'email': 'second@bnxmail.com',
      'name': 'Second',
      'accessToken': 'jwt.access.second',
      'refreshToken': 'jwt.refresh.second',
    });

    await AuthRepository.logoutSpecificAccount('first@bnxmail.com');

    final remaining = await TokenService.getSavedAccountsFromRegistry();
    expect(remaining.length, 1);
    expect(remaining.first['email'], 'second@bnxmail.com');
    expect(await TokenService.getUserEmail(), 'second@bnxmail.com');
    expect(await TokenService.getAccessToken(), 'jwt.access.second');
    expect(await TokenService.getRefreshToken(), 'jwt.refresh.second');
  });
}
