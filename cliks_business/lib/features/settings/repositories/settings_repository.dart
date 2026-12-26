import 'package:http/http.dart' as http;

import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';

class UserSettingsData {
  final String currency;
  final String language;
  final bool notificationsEnabled;
  final String theme;

  const UserSettingsData({
    this.currency = 'INR',
    this.language = 'en',
    this.notificationsEnabled = true,
    this.theme = 'light',
  });

  factory UserSettingsData.fromJson(Map<String, dynamic> json) {
    final currency = json['currency']?.toString().trim();
    final language = json['language']?.toString().trim();
    final theme = json['theme']?.toString().trim();
    return UserSettingsData(
      currency: (currency != null && currency.isNotEmpty) ? currency : 'INR',
      language: (language != null && language.isNotEmpty) ? language : 'en',
      notificationsEnabled: json['notifications_enabled'] == true,
      theme: (theme != null && theme.isNotEmpty) ? theme : 'light',
    );
  }
}

class UserProfileData {
  final String name;
  final String email;
  final String phone;
  final String? currentPlan;
  final String? renewalDate;
  final String? subscriptionStatus;

  const UserProfileData({
    this.name = '',
    this.email = '',
    this.phone = '',
    this.currentPlan,
    this.renewalDate,
    this.subscriptionStatus,
  });

  static String? _formatIsoDate(dynamic raw) {
    final s = raw?.toString().trim() ?? '';
    if (s.isEmpty) return null;
    final dt = DateTime.tryParse(s);
    if (dt == null) return s;
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${dt.day.toString().padLeft(2, '0')} ${months[dt.month - 1]} ${dt.year}';
  }

  factory UserProfileData.fromJson(Map<String, dynamic> json) {
    final activeSubs = json['active_subscriptions'];
    final subsMap = activeSubs is Map
        ? Map<String, dynamic>.from(activeSubs)
        : null;
    final biz = subsMap?['business'] is Map
        ? Map<String, dynamic>.from(subsMap!['business'] as Map)
        : null;

    final planRaw =
        biz?['plan'] ?? json['tier'] ?? json['license_tier'];
    final plan = planRaw?.toString().trim();
    final expiry = _formatIsoDate(
      biz?['expiryDate'] ?? biz?['valid_until'],
    );

    final isActive = biz?['active'] == true;
    final isExpired =
        biz?['trial_expired'] == true || json['trial_expired'] == true;
    final daysRaw =
        json['subscription_days_remaining'] ?? json['days_remaining'];
    final daysLeft = daysRaw is num
        ? daysRaw.toInt()
        : int.tryParse(daysRaw?.toString().trim() ?? '');

    String? status;
    if (isExpired) {
      status = 'Expired';
    } else if (isActive) {
      status = (daysLeft != null && daysLeft > 0)
          ? 'Active ($daysLeft days left)'
          : 'Active';
    } else if (biz != null) {
      status = 'Inactive';
    }

    return UserProfileData(
      name: json['name']?.toString().trim() ?? '',
      email: json['email']?.toString().trim() ?? '',
      phone: json['phone']?.toString().trim() ?? '',
      currentPlan: (plan != null && plan.isNotEmpty) ? plan : null,
      renewalDate: expiry,
      subscriptionStatus: status,
    );
  }
}

class CloudStorageData {
  final int usedBytes;
  final int quotaBytes;
  final String plan;

  const CloudStorageData({
    this.usedBytes = 0,
    this.quotaBytes = 0,
    this.plan = '',
  });

  factory CloudStorageData.fromJson(Map<String, dynamic> json) {
    int toInt(dynamic v) {
      if (v is int) return v;
      if (v is num) return v.toInt();
      return int.tryParse(v?.toString().trim() ?? '') ?? 0;
    }

    return CloudStorageData(
      usedBytes: toInt(json['used_bytes']),
      quotaBytes: toInt(json['quota_bytes']),
      plan: json['plan']?.toString().trim() ?? '',
    );
  }
}

class SettingsBundleData {
  final UserSettingsData settings;
  final UserProfileData profile;
  final CloudStorageData? storage;
  final String? warningMessage;

  const SettingsBundleData({
    this.settings = const UserSettingsData(),
    this.profile = const UserProfileData(),
    this.storage,
    this.warningMessage,
  });
}

/// Repository for `/settings`, `/profile`, and `/storage` via
/// `https://api.cliksbusiness.com/api/v1`.
class SettingsRepository {
  final http.Client? httpClient;
  final Future<String?> Function()? tokenReader;
  final Future<bool> Function()? refreshHandler;
  final String? baseUrlOverride;

  const SettingsRepository({
    this.httpClient,
    this.tokenReader,
    this.refreshHandler,
    this.baseUrlOverride,
  });

  Future<Map<String, dynamic>> _request({
    required String method,
    required String path,
    required String accountKey,
    Map<String, dynamic>? body,
  }) async {
    final normalizedKey = accountKey.trim().toLowerCase();
    if (normalizedKey.isEmpty) {
      throw const ApiException(
        statusCode: 401,
        message: 'Select an account to view Settings.',
      );
    }

    final response = await ApiClient.requestCliksJson(
      method: method,
      path: path,
      body: body,
      baseUrlOverride: baseUrlOverride,
      httpClient: httpClient,
      tokenReader: tokenReader,
      accountKey: normalizedKey,
      refreshHandler: refreshHandler,
    );

    if (response['success'] == false) {
      final msg = response['message']?.toString().trim();
      throw ApiException(
        statusCode: 400,
        message: (msg != null && msg.isNotEmpty)
            ? msg
            : 'Settings request was rejected by the server.',
      );
    }
    return response;
  }

  Future<UserSettingsData> getSettings({required String accountKey}) async {
    final res = await _request(
      method: 'GET',
      path: '/settings',
      accountKey: accountKey,
    );
    final raw = res['data'];
    if (raw is! Map) {
      throw const FormatException('Invalid settings object from server.');
    }
    return UserSettingsData.fromJson(Map<String, dynamic>.from(raw));
  }

  Future<UserSettingsData> updateSettings({
    required String accountKey,
    required String currency,
    required String language,
    required bool notificationsEnabled,
    required String theme,
  }) async {
    final res = await _request(
      method: 'PUT',
      path: '/settings',
      accountKey: accountKey,
      body: <String, dynamic>{
        'currency': currency,
        'language': language,
        'notifications_enabled': notificationsEnabled,
        'theme': theme,
      },
    );
    final raw = res['data'];
    if (raw is Map) {
      return UserSettingsData.fromJson(Map<String, dynamic>.from(raw));
    }
    return UserSettingsData(
      currency: currency,
      language: language,
      notificationsEnabled: notificationsEnabled,
      theme: theme,
    );
  }

  Future<UserProfileData> getProfile({required String accountKey}) async {
    final res = await _request(
      method: 'GET',
      path: '/profile',
      accountKey: accountKey,
    );
    final raw = res['data'];
    if (raw is! Map) {
      throw const FormatException('Invalid profile object from server.');
    }
    return UserProfileData.fromJson(Map<String, dynamic>.from(raw));
  }

  Future<UserProfileData> updateProfile({
    required String accountKey,
    required String name,
    required String phone,
  }) async {
    final res = await _request(
      method: 'PUT',
      path: '/profile',
      accountKey: accountKey,
      body: <String, dynamic>{
        'name': name.trim(),
        'phone': phone.trim(),
      },
    );
    final raw = res['data'];
    if (raw is Map) {
      return UserProfileData.fromJson(Map<String, dynamic>.from(raw));
    }
    return UserProfileData(name: name.trim(), phone: phone.trim());
  }

  Future<CloudStorageData> getStorage({required String accountKey}) async {
    final res = await _request(
      method: 'GET',
      path: '/storage',
      accountKey: accountKey,
    );
    final raw = res['data'];
    if (raw is! Map) {
      throw const FormatException('Invalid storage object from server.');
    }
    return CloudStorageData.fromJson(Map<String, dynamic>.from(raw));
  }

  Future<SettingsBundleData> fetchAll({required String accountKey}) async {
    UserSettingsData settings = const UserSettingsData();
    UserProfileData profile = const UserProfileData();
    CloudStorageData? storage;
    final errors = <String>[];

    await Future.wait([
      getSettings(accountKey: accountKey)
          .then((v) => settings = v)
          .catchError((e) {
            errors.add('GET /settings: $e');
            return settings;
          }),
      getProfile(accountKey: accountKey)
          .then((v) => profile = v)
          .catchError((e) {
            errors.add('GET /profile: $e');
            return profile;
          }),
      getStorage(accountKey: accountKey)
          .then((v) => storage = v)
          .catchError((e) {
            errors.add('GET /storage: $e');
            return const CloudStorageData();
          }),
    ]);

    return SettingsBundleData(
      settings: settings,
      profile: profile,
      storage: storage,
      warningMessage: errors.isEmpty ? null : errors.join(' | '),
    );
  }
}
