import 'package:http/http.dart' as http;

import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';

class SubscriptionPlanDetail {
  final bool active;
  final String? plan;
  final DateTime? expiresAt;

  const SubscriptionPlanDetail({
    this.active = false,
    this.plan,
    this.expiresAt,
  });

  factory SubscriptionPlanDetail.fromJson(Map<String, dynamic>? json) {
    if (json == null) return const SubscriptionPlanDetail();
    final active = json['active'] == true;
    final plan = json['plan']?.toString().trim();
    final rawExp = json['expires_at']?.toString().trim();
    final expiresAt =
        (rawExp != null && rawExp.isNotEmpty) ? DateTime.tryParse(rawExp) : null;
    return SubscriptionPlanDetail(
      active: active,
      plan: (plan != null && plan.isNotEmpty) ? plan : null,
      expiresAt: expiresAt,
    );
  }
}

class SubscriptionMeData {
  final String id;
  final String name;
  final String email;
  final String tier;
  final String? effectivePersonalPlan;
  final String? bundledPersonalPlan;
  final String? personalPlanSource;
  final SubscriptionPlanDetail business;
  final SubscriptionPlanDetail personal;

  const SubscriptionMeData({
    this.id = '',
    this.name = '',
    this.email = '',
    this.tier = '',
    this.effectivePersonalPlan,
    this.bundledPersonalPlan,
    this.personalPlanSource,
    this.business = const SubscriptionPlanDetail(),
    this.personal = const SubscriptionPlanDetail(),
  });

  factory SubscriptionMeData.fromJson(Map<String, dynamic> json) {
    final activeSubs = json['active_subscriptions'] is Map
        ? Map<String, dynamic>.from(json['active_subscriptions'] as Map)
        : const <String, dynamic>{};
    final businessMap = activeSubs['business'] is Map
        ? Map<String, dynamic>.from(activeSubs['business'] as Map)
        : null;
    final personalMap = activeSubs['personal'] is Map
        ? Map<String, dynamic>.from(activeSubs['personal'] as Map)
        : null;

    String? optStr(dynamic v) {
      final s = v?.toString().trim();
      return (s != null && s.isNotEmpty) ? s : null;
    }

    return SubscriptionMeData(
      id: json['id']?.toString().trim() ?? '',
      name: json['name']?.toString().trim() ?? '',
      email: json['email']?.toString().trim() ?? '',
      tier: json['tier']?.toString().trim() ?? '',
      effectivePersonalPlan: optStr(json['effective_personal_plan']),
      bundledPersonalPlan: optStr(json['bundled_personal_plan']),
      personalPlanSource: optStr(json['personal_plan_source']),
      business: SubscriptionPlanDetail.fromJson(businessMap),
      personal: SubscriptionPlanDetail.fromJson(personalMap),
    );
  }

  String get displayPlanName {
    if (effectivePersonalPlan != null) return effectivePersonalPlan!;
    if (personal.active && personal.plan != null) return personal.plan!;
    if (business.active && business.plan != null) return business.plan!;
    if (tier.isNotEmpty) return tier;
    return 'Free Plan';
  }

  DateTime? get effectiveExpiry => personal.expiresAt ?? business.expiresAt;
}

class SubscriptionOrderResult {
  final String orderId;
  final String paymentSessionId;
  final String mode;
  final String cfEnvironment;

  const SubscriptionOrderResult({
    required this.orderId,
    required this.paymentSessionId,
    required this.mode,
    required this.cfEnvironment,
  });

  factory SubscriptionOrderResult.fromJson(Map<String, dynamic> json) {
    final orderId = json['order_id']?.toString().trim() ?? '';
    if (orderId.isEmpty) {
      throw const FormatException('Order response is missing order_id.');
    }
    return SubscriptionOrderResult(
      orderId: orderId,
      paymentSessionId: json['payment_session_id']?.toString().trim() ?? '',
      mode: json['mode']?.toString().trim() ?? 'production',
      cfEnvironment: json['cf_environment']?.toString().trim() ?? 'production',
    );
  }
}

class SubscriptionVerifyResult {
  final String status;
  final String tier;
  final DateTime? expiresAt;

  const SubscriptionVerifyResult({
    required this.status,
    required this.tier,
    this.expiresAt,
  });

  factory SubscriptionVerifyResult.fromJson(Map<String, dynamic> json) {
    final rawExp = json['expires_at']?.toString().trim();
    return SubscriptionVerifyResult(
      status: json['status']?.toString().trim() ?? '',
      tier: json['tier']?.toString().trim() ?? '',
      expiresAt:
          (rawExp != null && rawExp.isNotEmpty) ? DateTime.tryParse(rawExp) : null,
    );
  }
}

/// Repository for `/subscription` (`GET /auth/me`, `POST /payments/create-order`,
/// `POST /payments/verify`) via `https://api.cliksbusiness.com/api/v1`.
class SubscriptionRepository {
  final http.Client? httpClient;
  final Future<String?> Function()? tokenReader;
  final Future<bool> Function()? refreshHandler;
  final String? baseUrlOverride;

  const SubscriptionRepository({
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

    final response = await ApiClient.requestCliksJson(
      method: method,
      path: path,
      body: body,
      baseUrlOverride: baseUrlOverride,
      httpClient: httpClient,
      tokenReader: tokenReader,
      accountKey: normalizedKey.isEmpty ? null : normalizedKey,
      refreshHandler: refreshHandler,
    );

    if (response['success'] == false) {
      final msg = response['message']?.toString().trim();
      throw ApiException(
        statusCode: 400,
        message: (msg != null && msg.isNotEmpty)
            ? msg
            : 'Subscription request was rejected by the server.',
      );
    }
    return response;
  }

  /// `GET /auth/me`
  Future<SubscriptionMeData> getCurrentUserPlan({
    required String accountKey,
  }) async {
    final response = await _request(
      method: 'GET',
      path: '/auth/me',
      accountKey: accountKey,
    );
    final rawData = response['data'];
    if (rawData is! Map) {
      throw const FormatException(
        'Invalid subscription profile returned by the server.',
      );
    }
    return SubscriptionMeData.fromJson(Map<String, dynamic>.from(rawData));
  }

  /// `POST /payments/create-order`
  Future<SubscriptionOrderResult> createOrder({
    required String accountKey,
    required num amount,
    required String planName,
    required String billingCycle,
    required String customerName,
    required String customerEmail,
    required String customerPhone,
  }) async {
    final response = await _request(
      method: 'POST',
      path: '/payments/create-order',
      accountKey: accountKey,
      body: <String, dynamic>{
        'amount': amount,
        'planName': planName,
        'billingCycle': billingCycle,
        'customerName': customerName.trim(),
        'customerEmail': customerEmail.trim(),
        'customerPhone': customerPhone.trim(),
      },
    );
    final rawData = response['data'];
    if (rawData is! Map) {
      throw const FormatException(
        'Invalid order response returned by the server.',
      );
    }
    return SubscriptionOrderResult.fromJson(Map<String, dynamic>.from(rawData));
  }

  /// `POST /payments/verify`
  Future<SubscriptionVerifyResult> verifyPayment({
    required String accountKey,
    required String orderId,
    required String planName,
  }) async {
    final response = await _request(
      method: 'POST',
      path: '/payments/verify',
      accountKey: accountKey,
      body: <String, dynamic>{
        'order_id': orderId.trim(),
        'planName': planName,
      },
    );
    final rawData = response['data'];
    if (rawData is! Map) {
      throw const FormatException(
        'Invalid verification response returned by the server.',
      );
    }
    return SubscriptionVerifyResult.fromJson(
      Map<String, dynamic>.from(rawData),
    );
  }
}
