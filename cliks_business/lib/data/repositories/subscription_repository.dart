import 'package:http/http.dart' as http;

import '../../core/network/api_client.dart';
import '../../core/network/api_exception.dart';
import '../../models/blocked_contact_model.dart';

/// Isolated repository for the BNXMail Subscription & Blocked Contacts APIs.
class SubscriptionRepository {
  /// Fetches the list of blocked/unsubscribed contacts for the active account.
  /// GET /api/blocked-contacts
  static Future<List<BlockedContact>> getBlockedContacts() async {
    final res = await ApiClient.get('/api/blocked-contacts');
    final rawList = res['data'];

    if (rawList is List) {
      return rawList
          .whereType<Map<String, dynamic>>()
          .map((json) => BlockedContact.fromJson(json))
          .toList();
    }
    return [];
  }

  /// Blocks a sender / marks them as unsubscribed.
  /// POST /api/mail/unsubscribe?senderEmail=... (with fallback to POST /api/blocked-contacts)
  static Future<void> unsubscribe(String email) async {
    final cleanEmail = email.trim();
    try {
      await ApiClient.post(
        '/api/mail/unsubscribe',
        queryParams: {'senderEmail': cleanEmail},
      );
    } catch (_) {
      await ApiClient.post(
        '/api/blocked-contacts',
        body: {'email': cleanEmail},
      );
    }
  }

  /// Unblocks a sender / resubscribes to them.
  /// POST /api/mail/subscribe?senderEmail=... (with fallback to DELETE /api/blocked-contacts/{email})
  static Future<void> subscribe(String email) async {
    final cleanEmail = email.trim();
    try {
      await ApiClient.post(
        '/api/mail/subscribe',
        queryParams: {'senderEmail': cleanEmail},
      );
    } catch (_) {
      final encodedEmail = Uri.encodeComponent(cleanEmail);
      await ApiClient.delete('/api/blocked-contacts/$encodedEmail');
    }
  }

  /// Checks the blocked status of an individual contact (optional helper).
  /// GET /api/blocked-contacts/check?email=...
  static Future<bool> checkStatus(String email) async {
    final res = await ApiClient.get(
      '/api/blocked-contacts/check',
      queryParams: {'email': email.trim()},
    );
    final data = res['data'];
    if (data is Map<String, dynamic>) {
      return data['blocked'] == true || data['isBlocked'] == true;
    }
    if (data is bool) return data;
    return res['blocked'] == true || res['isBlocked'] == true;
  }

  // In-memory cache for authoritatively verified subscriptions,
  // isolated by environment base URL and authenticated user email.
  static final Map<String, Map<String, dynamic>> _verifiedSubscriptions = {};

  static String _cacheKey(String cleanEmail) =>
      '${ApiClient.resolveCliksPaymentsBaseUrl()}|$cleanEmail';

  /// Records an authoritatively verified subscription payment.
  /// This immediately updates subscription entitlements for the active user account.
  static void recordVerifiedSubscription({
    required String userEmail,
    required String planName,
    required int tierNumber,
    required String paymentId,
    required String orderId,
    String? verificationTag,
    String? utr,
  }) {
    final cleanEmail = userEmail.trim().toLowerCase();
    if (cleanEmail.isEmpty) return;

    final now = DateTime.now();
    final nextDue = now.add(const Duration(days: 365));

    _verifiedSubscriptions[_cacheKey(cleanEmail)] = {
      'email': cleanEmail,
      'plan_name': planName,
      'tier_number': tierNumber,
      'when_subscribed': now.toIso8601String(),
      'next_due_date': nextDue.toIso8601String(),
      'subscription_days_remaining': 365,
      'payment_id': paymentId,
      'order_id': orderId,
      'verification_tag': verificationTag ?? 'VERIFIED_OBSERVER',
      if (utr != null && utr.isNotEmpty) 'utr': utr,
      'is_verified': true,
    };
  }

  /// Clears verified subscriptions (for testing).
  static void clearVerifiedSubscriptions() {
    _verifiedSubscriptions.clear();
  }

  /// 6.1 Get Active Subscription via centralized `ApiClient.requestCliksJson`.
  /// GET /business/subscription/{userEmail}
  static Future<Map<String, dynamic>?> getBusinessSubscription(
    String userEmail, {
    http.Client? httpClient,
    String? baseUrlOverride,
  }) async {
    final cleanEmail = userEmail.trim().toLowerCase();
    if (cleanEmail.isEmpty) return null;

    final key = _cacheKey(cleanEmail);
    if (_verifiedSubscriptions.containsKey(key)) {
      return Map<String, dynamic>.from(_verifiedSubscriptions[key]!);
    }

    try {
      final res = await ApiClient.requestCliksJson(
        method: 'GET',
        path: '/business/subscription/${Uri.encodeComponent(cleanEmail)}',
        accountKey: cleanEmail,
        baseUrlOverride: baseUrlOverride,
        httpClient: httpClient,
      );
      final data = res['data'];
      if (data is Map<String, dynamic>) {
        return Map<String, dynamic>.from(data);
      }
      if (data is Map) {
        return Map<String, dynamic>.from(data);
      }
      return Map<String, dynamic>.from(res);
    } on ApiException catch (e) {
      if (e.statusCode == 404 || e.statusCode == 405) {
        return null;
      }
      rethrow;
    }
  }
}
