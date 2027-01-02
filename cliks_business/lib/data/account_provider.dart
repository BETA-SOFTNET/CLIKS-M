import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/account_model.dart';
import 'repositories/user_repository.dart';
import 'repositories/auth_repository.dart';
import '../core/network/token_service.dart';
import '../features/auth/notifiers/auth_notifier.dart';
import '../features/auth/pages/login_screen.dart';
import '../features/billing/providers/books_reports_provider.dart';
import '../features/dashboard/viewmodels/books_console_view_model.dart';
import 'app_state_provider.dart';
import 'settings_provider.dart';

class AccountsNotifier extends StateNotifier<List<AccountModel>> {
  AccountsNotifier()
    : super([
        const AccountModel(
          id: 'loading',
          name: 'User',
          email: '',
          avatarColor: Color(0xFF195BAC),
          isActive: true,
        ),
      ]) {
    loadMailboxes();
  }

  static String _maskEmail(String email) {
    final trimmed = email.trim().toLowerCase();
    final at = trimmed.indexOf('@');
    if (at <= 2) return '***${at >= 0 ? trimmed.substring(at) : ''}';
    return '${trimmed.substring(0, 2)}***${trimmed.substring(at)}';
  }

  Future<void> loadMailboxes() async {
    final loggedInEmail = (await TokenService.getUserEmail() ?? '')
        .trim()
        .toLowerCase();
    final activeAccessToken = await TokenService.getAccessToken();
    final activeRefreshToken = await TokenService.getRefreshToken();
    final hasActiveSession =
        TokenService.isUsableSessionToken(activeAccessToken) ||
        TokenService.isUsableSessionToken(activeRefreshToken);

    final savedRegistry = await TokenService.getSavedAccountsFromRegistry();
    final userProfile = await UserRepository.getProfile();

    if (kDebugMode) {
      final regMasked = savedRegistry
          .map((r) => _maskEmail(r['email']?.toString() ?? ''))
          .toList();
      debugPrint(
        '[ACCOUNT SWITCHER] active=${_maskEmail(loggedInEmail)} '
        'hasSession=$hasActiveSession registryCount=${savedRegistry.length} '
        'registry=$regMasked',
      );
    }

    final List<AccountModel> mergedList = [];
    final Set<String> seenEmails = {};
    final Set<String> seenUserIds = {};

    // 1. Build accounts strictly from explicitly signed-in local registry entries
    //    with valid or recoverable (refreshable) authenticated sessions.
    for (final reg in savedRegistry) {
      final regEmail = (reg['email']?.toString() ?? '').trim().toLowerCase();
      if (regEmail.isEmpty) continue;

      final regUserId = (reg['userId'] ?? reg['user_id'] ?? '')
          .toString()
          .trim()
          .toLowerCase();
      if (seenEmails.contains(regEmail)) continue;
      if (regUserId.isNotEmpty && seenUserIds.contains(regUserId)) continue;

      final isCurrentActive =
          (loggedInEmail.isNotEmpty && regEmail == loggedInEmail);
      final regAccess = reg['accessToken']?.toString();
      final regRefresh = reg['refreshToken']?.toString();
      final hasEntrySession =
          TokenService.isUsableSessionToken(regAccess) ||
          TokenService.isUsableSessionToken(regRefresh) ||
          (isCurrentActive && hasActiveSession);

      // Exclude stale registry entries that have neither a usable access token
      // nor a usable refresh token.
      if (!hasEntrySession) {
        if (kDebugMode) {
          debugPrint(
            '[ACCOUNT SWITCHER] Excluding stale registry entry without session: '
            '${_maskEmail(regEmail)}',
          );
        }
        continue;
      }

      seenEmails.add(regEmail);
      if (regUserId.isNotEmpty) seenUserIds.add(regUserId);

      final regName = reg['name']?.toString() ?? regEmail.split('@').first;
      final savedAvatar = await TokenService.getUserAvatar(regEmail);
      final cachedSettings = await TokenService.getUserSettings(regEmail) ?? {};

      final avatar = (savedAvatar != null && savedAvatar.isNotEmpty)
          ? savedAvatar
          : ((isCurrentActive &&
                    userProfile != null &&
                    userProfile.avatarUrl != null &&
                    userProfile.avatarUrl!.isNotEmpty)
                ? userProfile.avatarUrl
                : null);

      final phone = cachedSettings['phoneNumber']?.toString() ??
          cachedSettings['phone']?.toString() ??
          (isCurrentActive ? userProfile?.phone : null);
      final recovery = cachedSettings['recoveryEmail']?.toString() ??
          (isCurrentActive ? userProfile?.recoveryEmail : null);
      final dobStr = cachedSettings['dob']?.toString();
      final dob = dobStr != null ? DateTime.tryParse(dobStr) : null;

      mergedList.add(
        AccountModel(
          id: regEmail,
          name:
              (isCurrentActive &&
                  userProfile != null &&
                  userProfile.name.isNotEmpty)
              ? userProfile.name
              : regName,
          email: regEmail,
          avatarColor: const Color(0xFF195BAC),
          isActive:
              isCurrentActive || (mergedList.isEmpty && loggedInEmail.isEmpty),
          avatarUrl: avatar,
          phone: phone,
          recoveryEmail: recovery,
          dob: dob,
        ),
      );
    }

    // 2. Do NOT merge backend mailboxes/aliases (GET /api/emails/list) into
    //    the Profile Account Switcher; those belong to the Mail module only.

    // 3. Fallback to active loggedInEmail if registry had no valid entry
    if (mergedList.isEmpty && loggedInEmail.isNotEmpty && hasActiveSession) {
      final name = await TokenService.getUserName() ?? 'User';
      final savedAvatar = await TokenService.getUserAvatar(loggedInEmail);
      final cachedSettings = await TokenService.getUserSettings(loggedInEmail) ?? {};
      final avatar = (savedAvatar != null && savedAvatar.isNotEmpty)
          ? savedAvatar
          : userProfile?.avatarUrl;
      final phone = cachedSettings['phoneNumber']?.toString() ??
          cachedSettings['phone']?.toString() ??
          userProfile?.phone;
      final recovery = cachedSettings['recoveryEmail']?.toString() ??
          userProfile?.recoveryEmail;
      final dobStr = cachedSettings['dob']?.toString();
      final dob = dobStr != null ? DateTime.tryParse(dobStr) : null;

      mergedList.add(
        AccountModel(
          id: loggedInEmail,
          name: (userProfile != null && userProfile.name.isNotEmpty)
              ? userProfile.name
              : name,
          email: loggedInEmail,
          avatarColor: const Color(0xFF195BAC),
          isActive: true,
          avatarUrl: avatar,
          phone: phone,
          recoveryEmail: recovery,
          dob: dob,
        ),
      );
    }

    if (mergedList.isNotEmpty) {
      bool hasActive = mergedList.any((a) => a.isActive);
      if (!hasActive) {
        mergedList[0] = mergedList[0].copyWith(isActive: true);
      }
      state = mergedList;
    }
  }

  void clear() {
    state = [
      const AccountModel(
        id: 'loading',
        name: 'User',
        email: '',
        avatarColor: Color(0xFF195BAC),
        isActive: true,
      ),
    ];
  }

  String get activeAccountId =>
      state.firstWhere((a) => a.isActive, orElse: () => state.first).id;

  AccountModel get activeAccount =>
      state.firstWhere((a) => a.isActive, orElse: () => state.first);

  Future<void> switchAccount(String id, [WidgetRef? ref]) async {
    final cleanId = id.trim().toLowerCase();
    if (kDebugMode) {
      debugPrint('[ACCOUNT SWITCH] Switching active account to: ${_maskEmail(cleanId)}');
    }

    // 1. Instantly update tokens locally
    await TokenService.switchActiveAccountSession(cleanId);

    final cached = await TokenService.getUserSettings(cleanId);
    final phone = (cached?['phoneNumber'] ?? cached?['phone'])?.toString();
    final recEmail = cached?['recoveryEmail']?.toString();
    DateTime? dob;
    if (cached?['dob'] != null || cached?['birthday'] != null) {
      dob = DateTime.tryParse((cached!['dob'] ?? cached['birthday']).toString());
    }
    final name = (cached?['fullName'] ?? cached?['name'])?.toString();

    // 2. Update account list state immediately so activeAccount is up to date
    state = state.map((acc) {
      final accEmail = acc.email.trim().toLowerCase();
      final accId = acc.id.trim().toLowerCase();
      final isTarget = (accEmail == cleanId || accId == cleanId);
      if (isTarget && cached != null) {
        return acc.copyWith(
          isActive: true,
          phone: (phone != null && phone.isNotEmpty) ? phone : acc.phone,
          recoveryEmail: (recEmail != null && recEmail.isNotEmpty)
              ? recEmail
              : acc.recoveryEmail,
          dob: dob ?? acc.dob,
          name: (name != null && name.isNotEmpty) ? name : acc.name,
        );
      }
      return acc.copyWith(isActive: isTarget);
    }).toList();

    // 3. Invalidate settings & financial caches so they update for new account
    if (ref != null) {
      ref.invalidate(settingsProvider);
      ref.invalidate(booksReportsProvider);
      ref.invalidate(booksConsoleViewModelProvider);
      ref.read(appUiProvider.notifier).loadUserSettings(cleanId);
    }

    // 4. Non-blocking background call to update primary mailbox on backend (only when id is a numeric emailId)
    if (int.tryParse(id.trim()) != null) {
      UserRepository.setPrimaryMailbox(id).catchError((_) {});
    }
  }

  /// Signs out of a single specific account.
  Future<void> signOutSingleAccount({
    required String targetEmail,
    required WidgetRef ref,
    required BuildContext context,
  }) async {
    final cleanTarget = targetEmail.trim().toLowerCase();
    if (kDebugMode) {
      debugPrint('[ACCOUNT SIGN OUT] Signing out of single account: ${_maskEmail(cleanTarget)}');
    }

    // 1. Identify remaining accounts in state (excluding targetEmail)
    final remainingAccounts = state.where((acc) {
      final accEmail = acc.email.trim().toLowerCase();
      final accId = acc.id.trim().toLowerCase();
      return accEmail != cleanTarget &&
          accId != cleanTarget &&
          acc.id != 'loading';
    }).toList();

    // 2. Perform backend/local logout for the target account
    await AuthRepository.logoutSpecificAccount(cleanTarget);

    if (remainingAccounts.isNotEmpty) {
      final nextAccount = remainingAccounts.first;
      state = remainingAccounts;
      await switchAccount(nextAccount.id, ref);

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Signed out of $cleanTarget. Switched to ${nextAccount.email}',
            ),
            backgroundColor: Colors.orangeAccent,
            duration: const Duration(seconds: 3),
          ),
        );
      }
    } else {
      clear();
      ref.read(authProvider.notifier).logout();
      if (context.mounted) {
        Navigator.of(context, rootNavigator: true).pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) => const LoginScreen()),
          (route) => false,
        );
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Signed out of $cleanTarget'),
            backgroundColor: Colors.orangeAccent,
            duration: const Duration(seconds: 3),
          ),
        );
      }
    }
  }

  void markAccountRead(String id) {
    state = state
        .map((acc) => acc.id == id ? acc.copyWith(unreadCount: 0) : acc)
        .toList();
  }

  Future<void> updateAccountFields(
    String id, {
    String? name,
    String? recoveryEmail,
    String? phone,
    String? accountType,
    String? language,
    String? accessibility,
    String? designation,
    DateTime? dob,
    String? avatarUrl,
  }) async {
    final cleanId = id.trim().toLowerCase();
    state = state.map((acc) {
      final accId = acc.id.trim().toLowerCase();
      final accEmail = acc.email.trim().toLowerCase();
      if (accId == cleanId || accEmail == cleanId) {
        return acc.copyWith(
          name: name ?? acc.name,
          recoveryEmail: recoveryEmail ?? acc.recoveryEmail,
          phone: phone ?? acc.phone,
          accountType: accountType ?? acc.accountType,
          language: language ?? acc.language,
          accessibility: accessibility ?? acc.accessibility,
          designation: designation ?? acc.designation,
          dob: dob ?? acc.dob,
          avatarUrl: avatarUrl ?? acc.avatarUrl,
        );
      }
      return acc;
    }).toList();

    final active = state.firstWhere(
      (a) =>
          a.id.trim().toLowerCase() == cleanId ||
          a.email.trim().toLowerCase() == cleanId,
      orElse: () => activeAccount,
    );
    if (name != null && active.email.isNotEmpty) {
      await TokenService.saveUserInfo(email: active.email, name: name);
    }
    if (phone != null && active.email.isNotEmpty) {
      await TokenService.saveUserSettings(active.email, {'phoneNumber': phone});
    }
    if (recoveryEmail != null && active.email.isNotEmpty) {
      await TokenService.saveUserSettings(active.email, {'recoveryEmail': recoveryEmail});
    }
    if (dob != null && active.email.isNotEmpty) {
      await TokenService.saveUserSettings(active.email, {'dob': dob.toIso8601String()});
    }
    if (avatarUrl != null && avatarUrl.isNotEmpty && active.email.isNotEmpty) {
      await TokenService.saveUserAvatar(active.email, avatarUrl);
      PaintingBinding.instance.imageCache.clear();
      PaintingBinding.instance.imageCache.clearLiveImages();
    }
  }

  Future<void> updateAvatar(
    String id,
    String avatarUrl, {
    Uint8List? bytes,
    String? filePath,
    String? filename,
  }) async {
    final cleanId = id.trim().toLowerCase();

    state = state.map((acc) {
      final accEmail = acc.email.trim().toLowerCase();
      final accId = acc.id.trim().toLowerCase();
      if (accId == cleanId || accEmail == cleanId) {
        return acc.copyWith(avatarUrl: avatarUrl);
      }
      return acc;
    }).toList();

    // Clear Flutter's in-memory image cache so old photos do not linger
    PaintingBinding.instance.imageCache.clear();
    PaintingBinding.instance.imageCache.clearLiveImages();

    final active = state.firstWhere(
      (a) =>
          a.id.trim().toLowerCase() == cleanId ||
          a.email.trim().toLowerCase() == cleanId,
      orElse: () => activeAccount,
    );
    final targetEmail = active.email.isNotEmpty
        ? active.email
        : (await TokenService.getUserEmail() ?? '');

    try {
      final remoteUrl = await UserRepository.uploadAvatar(
        targetEmail,
        avatarUrl,
        bytes: bytes,
        filePath: filePath,
        filename: filename,
      );
      if (remoteUrl != null && remoteUrl.isNotEmpty) {
        PaintingBinding.instance.imageCache.clear();
        PaintingBinding.instance.imageCache.clearLiveImages();

        state = state.map((acc) {
          final accEmail = acc.email.trim().toLowerCase();
          final accId = acc.id.trim().toLowerCase();
          if (accId == cleanId || accEmail == cleanId) {
            return acc.copyWith(avatarUrl: remoteUrl);
          }
          return acc;
        }).toList();
        await TokenService.saveUserAvatar(targetEmail, remoteUrl);
      }
    } catch (e) {
      if (kDebugMode) debugPrint('[AVATAR SYNC ERROR] Failed to upload avatar to backend: $e');
    }
  }

  Future<void> removeAvatar(String id) async {
    final cleanId = id.trim().toLowerCase();

    PaintingBinding.instance.imageCache.clear();
    PaintingBinding.instance.imageCache.clearLiveImages();

    state = state.map((acc) {
      final accEmail = acc.email.trim().toLowerCase();
      final accId = acc.id.trim().toLowerCase();
      if (accId == cleanId || accEmail == cleanId) {
        return acc.copyWith(avatarUrl: null);
      }
      return acc;
    }).toList();

    final active = state.firstWhere(
      (a) =>
          a.id.trim().toLowerCase() == cleanId ||
          a.email.trim().toLowerCase() == cleanId,
      orElse: () => activeAccount,
    );
    final targetEmail = active.email.isNotEmpty
        ? active.email
        : (await TokenService.getUserEmail() ?? '');

    if (targetEmail.isNotEmpty) {
      await TokenService.saveUserAvatar(targetEmail, '');
    }
    final loggedInEmail = await TokenService.getUserEmail();
    if (loggedInEmail != null && loggedInEmail.isNotEmpty) {
      await TokenService.saveUserAvatar(loggedInEmail, '');
    }

    try {
      await UserRepository.deleteAvatar(targetEmail);
    } catch (e) {
      if (kDebugMode) debugPrint('[AVATAR REMOVE ERROR] Failed to remove avatar: $e');
    }
  }

  bool _isRefreshingProfile = false;
  int _profileRefreshGen = 0;

  /// Refreshes ONLY the currently active account's profile from the backend
  /// without touching the saved account registry or duplicating entries.
  Future<void> refreshActiveProfile() async {
    if (_isRefreshingProfile) return;
    final active = activeAccount;
    if (active.id == 'loading') return;
    final targetEmail = active.email.trim().toLowerCase();
    if (targetEmail.isEmpty) return;

    _isRefreshingProfile = true;
    final gen = ++_profileRefreshGen;
    try {
      final profile = await UserRepository.getProfile(email: targetEmail);
      if (!mounted || gen != _profileRefreshGen || profile == null) return;
      final currentActiveEmail = activeAccount.email.trim().toLowerCase();
      if (currentActiveEmail != targetEmail) return;

      state = state
          .map((acc) {
            if (acc.email.trim().toLowerCase() != targetEmail) return acc;
            return acc.copyWith(
              name: profile.name.isNotEmpty ? profile.name : acc.name,
              avatarUrl: profile.avatarUrl,
              phone: (profile.phone != null && profile.phone!.isNotEmpty)
                  ? profile.phone
                  : acc.phone,
              recoveryEmail: (profile.recoveryEmail != null &&
                      profile.recoveryEmail!.isNotEmpty)
                  ? profile.recoveryEmail
                  : acc.recoveryEmail,
            );
          })
          .toList(growable: false);
    } finally {
      _isRefreshingProfile = false;
    }
  }
}

final accountsProvider =
    StateNotifierProvider<AccountsNotifier, List<AccountModel>>((ref) {
      return AccountsNotifier();
    });

/// Convenience provider: returns just the active account
final activeAccountProvider = Provider<AccountModel>((ref) {
  final accounts = ref.watch(accountsProvider);
  return accounts.firstWhere((a) => a.isActive, orElse: () => accounts.first);
});
