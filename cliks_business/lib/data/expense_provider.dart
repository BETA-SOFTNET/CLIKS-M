import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import '../core/network/api_client.dart';
import '../core/network/api_exception.dart';
import '../features/auth/notifiers/auth_notifier.dart';
import 'account_provider.dart';

class ExpenseRecord {
  final String id;
  final double? amount;
  final String category;
  final DateTime? date;
  final String paymentMode;
  final String? notes;

  const ExpenseRecord({
    required this.id,
    required this.amount,
    required this.category,
    required this.date,
    required this.paymentMode,
    this.notes,
  });

  factory ExpenseRecord.fromJson(Map<String, dynamic> json) {
    final id = json['id']?.toString().trim();
    if (id == null || id.isEmpty) {
      throw const FormatException('An expense is missing its ID.');
    }
    final amount = double.tryParse(json['amount']?.toString() ?? '');
    final date = DateTime.tryParse(json['date']?.toString() ?? '');
    return ExpenseRecord(
      id: id,
      amount: amount != null && amount.isFinite ? amount : null,
      category: json['category']?.toString().trim() ?? '',
      date: date,
      paymentMode: json['payment_mode']?.toString().trim() ?? '',
      notes: json['notes']?.toString().trim(),
    );
  }

  bool get hasMissingDetails =>
      amount == null || date == null || category.isEmpty || paymentMode.isEmpty;
}

class ExpenseRepository {
  const ExpenseRepository({this.accountKey, this.httpClient, this.tokenReader});

  final String? accountKey;
  final http.Client? httpClient;
  final Future<String?> Function()? tokenReader;

  Future<Map<String, dynamic>> _request(
    String method,
    String path, {
    Map<String, dynamic>? body,
  }) {
    return ApiClient.requestCliksJson(
      method: method,
      path: path,
      body: body,
      accountKey: accountKey,
      httpClient: httpClient,
      tokenReader: tokenReader,
    );
  }

  Future<List<ExpenseRecord>> list() async {
    final response = await _request('GET', '/expenses');
    final records = response['data'];
    if (records is! List ||
        records.any((row) => row is! Map<String, dynamic>)) {
      throw const FormatException(
        'Invalid expense list returned by the server.',
      );
    }
    return records
        .cast<Map<String, dynamic>>()
        .map(ExpenseRecord.fromJson)
        .toList(growable: false);
  }

  Future<void> save({
    String? id,
    required String category,
    required double amount,
    required DateTime date,
    required String paymentMode,
    required String notes,
  }) async {
    final year = date.year.toString().padLeft(4, '0');
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');
    await _request(
      id == null ? 'POST' : 'PUT',
      id == null ? '/expenses' : '/expenses/${Uri.encodeComponent(id)}',
      body: {
        'category': category,
        'amount': amount,
        'date': '$year-$month-$day',
        'payment_mode': paymentMode,
        'notes': notes,
      },
    );
  }

  Future<void> delete(String id) async {
    await _request('DELETE', '/expenses/${Uri.encodeComponent(id)}');
  }
}

final expenseRepositoryProvider = Provider<ExpenseRepository>((ref) {
  final isLoggedIn = ref.watch(authProvider.select((auth) => auth.isLoggedIn));
  final email = ref.watch(
    activeAccountProvider.select(
      (account) => account.email.trim().toLowerCase(),
    ),
  );
  if (!isLoggedIn) {
    throw const ApiException(
      statusCode: 401,
      message: 'Sign in to Cliks to use Expenses.',
    );
  }
  return ExpenseRepository(accountKey: email.isEmpty ? null : email);
});

final expenseEntriesProvider = FutureProvider.autoDispose<List<ExpenseRecord>>(
  (ref) => ref.watch(expenseRepositoryProvider).list(),
);

String expenseErrorMessage(Object error, String fallback) {
  if (error is ApiException) {
    return error.isAuthError
        ? 'Sign in to Cliks to use Expenses.'
        : error.message;
  }
  return fallback;
}
