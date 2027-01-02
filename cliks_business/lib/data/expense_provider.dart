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
  final String? description;
  final String? payeeName;
  final String? expenseNumber;
  final String? transactionReference;
  final String? expenseStatus;
  final bool isRecurring;
  final String? recurringType;
  final String? time;
  final String? accountId;
  final String? schedule;
  final String? title;
  final String originEndpoint;

  const ExpenseRecord({
    required this.id,
    required this.amount,
    required this.category,
    required this.date,
    required this.paymentMode,
    this.notes,
    this.description,
    this.payeeName,
    this.expenseNumber,
    this.transactionReference,
    this.expenseStatus,
    this.isRecurring = false,
    this.recurringType,
    this.time,
    this.accountId,
    this.schedule,
    this.title,
    this.originEndpoint = 'expenses',
  });

  ExpenseRecord copyWith({
    String? id,
    double? amount,
    String? category,
    DateTime? date,
    String? paymentMode,
    String? notes,
    String? description,
    String? payeeName,
    String? expenseNumber,
    String? transactionReference,
    String? expenseStatus,
    bool? isRecurring,
    String? recurringType,
    String? time,
    String? accountId,
    String? schedule,
    String? title,
    String? originEndpoint,
  }) {
    return ExpenseRecord(
      id: id ?? this.id,
      amount: amount ?? this.amount,
      category: category ?? this.category,
      date: date ?? this.date,
      paymentMode: paymentMode ?? this.paymentMode,
      notes: notes ?? this.notes,
      description: description ?? this.description,
      payeeName: payeeName ?? this.payeeName,
      expenseNumber: expenseNumber ?? this.expenseNumber,
      transactionReference: transactionReference ?? this.transactionReference,
      expenseStatus: expenseStatus ?? this.expenseStatus,
      isRecurring: isRecurring ?? this.isRecurring,
      recurringType: recurringType ?? this.recurringType,
      time: time ?? this.time,
      accountId: accountId ?? this.accountId,
      schedule: schedule ?? this.schedule,
      title: title ?? this.title,
      originEndpoint: originEndpoint ?? this.originEndpoint,
    );
  }

  factory ExpenseRecord.fromJson(
    Map<String, dynamic> json, {
    String originEndpoint = 'expenses',
  }) {
    final id = json['id']?.toString().trim();
    if (id == null || id.isEmpty) {
      throw const FormatException('An expense is missing its ID.');
    }
    final rawAmount = json['amount'] ?? json['expense_amount'];
    double? amount;
    if (rawAmount is num) {
      amount = rawAmount.toDouble();
    } else if (rawAmount != null) {
      final cleaned = rawAmount
          .toString()
          .replaceAll(RegExp(r'[₹,\s]'), '')
          .trim();
      amount = double.tryParse(cleaned);
    }
    if (amount == null) {
      final rawPaise = json['amount_paise'] ?? json['amountInPaise'];
      if (rawPaise is num) {
        amount = rawPaise.toDouble() / 100.0;
      } else if (rawPaise != null) {
        final parsed = double.tryParse(
          rawPaise.toString().replaceAll(',', '').trim(),
        );
        if (parsed != null) amount = parsed / 100.0;
      }
    }
    final rawDate =
        json['expense_date'] ?? json['date'] ?? json['created_at'];
    final parsedDate = DateTime.tryParse(rawDate?.toString().trim() ?? '');
    final date = parsedDate != null && parsedDate.isUtc
        ? parsedDate.toLocal()
        : parsedDate;
    final rawCategory = _firstNonEmpty([
      json['category_name'],
      json['category'],
    ]) ?? '';
    final rawTitle = _firstNonEmpty([
      json['title'],
      json['name'],
      json['subscription_name'],
    ]);
    final rawDescription = _firstNonEmpty([
      json['description'],
      json['payee_name'],
      json['subcategory'],
      rawTitle,
    ]);
    final rawNotes = _firstNonEmpty([
      json['notes'],
      json['description'],
      json['payee_name'],
      rawTitle,
      json['expense_number'],
    ]);
    final rawRecurring =
        json['is_recurring'] ?? json['isRecurring'] ?? json['recurring'];
    final hasExplicitRecurringTrue = rawRecurring == true ||
        rawRecurring == 1 ||
        rawRecurring?.toString().trim().toLowerCase() == 'true' ||
        rawRecurring?.toString().trim() == '1';
    final recurringType = _firstNonEmpty([
      json['recurring_type'],
      json['recurringType'],
      json['frequency'],
    ]);
    final schedule = _firstNonEmpty([
      json['schedule'],
      recurringType,
    ]);
    const fixedSchedules = {'daily', 'weekly', 'monthly', 'quarterly', 'yearly'};
    final effectiveScheduleLower = (schedule ?? recurringType ?? '').toLowerCase();
    final isRecurring =
        hasExplicitRecurringTrue || fixedSchedules.contains(effectiveScheduleLower);
    final accountId = _firstNonEmpty([
      json['account_id'],
      json['accountId'],
    ]);
    return ExpenseRecord(
      id: id,
      amount: amount != null && amount.isFinite ? amount : null,
      category: rawCategory,
      date: date,
      paymentMode: json['payment_mode']?.toString().trim() ?? '',
      notes: rawNotes,
      description: rawDescription,
      payeeName: _firstNonEmpty([
        json['payee_name'],
        json['subcategory'],
        rawTitle,
      ]),
      expenseNumber: _firstNonEmpty([json['expense_number']]),
      transactionReference: _firstNonEmpty([
        json['transaction_reference'],
        json['schedule'],
      ]),
      expenseStatus: _firstNonEmpty([json['expense_status']]),
      isRecurring: isRecurring,
      recurringType: recurringType,
      time: _firstNonEmpty([json['time']]),
      accountId: accountId,
      schedule: schedule,
      title: rawTitle,
      originEndpoint: originEndpoint,
    );
  }

  static String? _firstNonEmpty(List<dynamic> candidates) {
    for (final c in candidates) {
      final s = c?.toString().trim();
      if (s != null && s.isNotEmpty) return s;
    }
    return null;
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
    Map<String, String>? queryParams,
  }) {
    return ApiClient.requestCliksJson(
      method: method,
      path: path,
      body: body,
      queryParams: queryParams,
      accountKey: accountKey,
      httpClient: httpClient,
      tokenReader: tokenReader,
    );
  }

  List<dynamic>? _extractDataList(dynamic rawData) {
    if (rawData is List) return rawData;
    if (rawData is Map<String, dynamic>) {
      for (final key in const ['items', 'rows', 'data', 'records', 'list']) {
        if (rawData[key] is List) return rawData[key] as List;
      }
    }
    return null;
  }

  Future<List<Map<String, dynamic>>> _fetchPaginatedRows({
    required String path,
    required bool strictListFormat,
  }) async {
    final firstRes = await _request('GET', path);
    final firstList = _extractDataList(firstRes['data']);
    if (firstList == null) {
      if (strictListFormat) {
        throw const FormatException(
          'Invalid expense list returned by the server.',
        );
      }
      return const <Map<String, dynamic>>[];
    }
    if (strictListFormat &&
        firstList.any((row) => row is! Map<String, dynamic>)) {
      throw const FormatException(
        'Invalid expense list returned by the server.',
      );
    }

    final rows = <Map<String, dynamic>>[];
    final seenIds = <String>{};

    bool addRow(dynamic row) {
      if (row is! Map<String, dynamic>) return false;
      final id = row['id']?.toString().trim();
      if (id != null && id.isNotEmpty) {
        if (!seenIds.add(id)) return false;
      }
      rows.add(row);
      return true;
    }

    for (final row in firstList) {
      addRow(row);
    }

    final meta = firstRes['meta'] ?? firstRes['pagination'];
    if (meta is! Map) return rows;

    final metaMap = Map<String, dynamic>.from(meta);
    final currentPage = int.tryParse(metaMap['page']?.toString() ?? '') ?? 1;
    final totalPages = int.tryParse(
      (metaMap['totalPages'] ?? metaMap['total_pages'])?.toString() ?? '',
    );
    final limit = int.tryParse(metaMap['limit']?.toString() ?? '');

    if (totalPages != null && totalPages > currentPage) {
      final safeMax = totalPages > 50 ? 50 : totalPages;
      for (var page = currentPage + 1; page <= safeMax; page++) {
        final nextRes = await _request(
          'GET',
          path,
          queryParams: {
            'page': '$page',
            if (limit != null && limit > 0) 'limit': '$limit',
          },
        );
        final nextList = _extractDataList(nextRes['data']);
        if (nextList == null || nextList.isEmpty) break;
        for (final row in nextList) {
          addRow(row);
        }
      }
    } else if (totalPages == null &&
        (metaMap['hasMore'] == true || metaMap['hasNextPage'] == true)) {
      for (var page = currentPage + 1; page <= 50; page++) {
        final nextRes = await _request(
          'GET',
          path,
          queryParams: {
            'page': '$page',
            if (limit != null && limit > 0) 'limit': '$limit',
          },
        );
        final nextList = _extractDataList(nextRes['data']);
        if (nextList == null || nextList.isEmpty) break;
        var addedAny = false;
        for (final row in nextList) {
          if (addRow(row)) addedAny = true;
        }
        if (!addedAny) break;
        final nextMeta = nextRes['meta'] ?? nextRes['pagination'];
        if (nextMeta is Map &&
            nextMeta['hasMore'] != true &&
            nextMeta['hasNextPage'] != true) {
          break;
        }
      }
    }
    return rows;
  }

  String _relaxedCompositeKey(ExpenseRecord entry) {
    final dt = entry.date;
    final datePart = dt == null
        ? 'nodate'
        : '${dt.year.toString().padLeft(4, '0')}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')}';
    final amt = (entry.amount ?? 0).toStringAsFixed(2);
    final label = (entry.title ??
            entry.payeeName ??
            entry.description ??
            entry.notes ??
            entry.category)
        .trim()
        .toLowerCase();
    return '$datePart|$amt|$label';
  }

  String _strictCompositeKey(ExpenseRecord entry) {
    final acc = entry.accountId?.trim() ?? '';
    return '${_relaxedCompositeKey(entry)}|$acc';
  }

  Future<List<ExpenseRecord>> list() async {
    final expenseRows = await _fetchPaginatedRows(
      path: '/expenses',
      strictListFormat: true,
    );

    final entries = <ExpenseRecord>[];
    final expenseIndexById = <String, int>{};
    final expenseIndexByTxId = <String, int>{};
    final expenseIndicesByStrictKey = <String, List<int>>{};
    final expenseIndicesByRelaxedKey = <String, List<int>>{};
    final consumedExpenseIndices = <int>{};

    for (final row in expenseRows) {
      final entry = ExpenseRecord.fromJson(row, originEndpoint: 'expenses');
      final idx = entries.length;
      entries.add(entry);
      expenseIndexById[entry.id] = idx;
      expenseIndicesByStrictKey
          .putIfAbsent(_strictCompositeKey(entry), () => <int>[])
          .add(idx);
      expenseIndicesByRelaxedKey
          .putIfAbsent(_relaxedCompositeKey(entry), () => <int>[])
          .add(idx);
      final txId = (row['transaction_id'] ??
              row['transactionId'] ??
              row['tx_id'] ??
              row['txId'])
          ?.toString()
          .trim();
      if (txId != null && txId.isNotEmpty) {
        expenseIndexByTxId[txId] = idx;
      }
    }

    int? takeUnconsumed(
      List<int>? candidates, {
      bool Function(ExpenseRecord)? predicate,
    }) {
      if (candidates == null) return null;
      for (final idx in candidates) {
        if (consumedExpenseIndices.contains(idx)) continue;
        if (predicate != null && !predicate(entries[idx])) continue;
        consumedExpenseIndices.add(idx);
        return idx;
      }
      return null;
    }

    try {
      final txRows = await _fetchPaginatedRows(
        path: '/transactions',
        strictListFormat: false,
      );
      for (final tx in txRows) {
        final type = (tx['type'] ?? '').toString().trim().toLowerCase();
        if (type != 'expense' && type != 'outflow' && type != 'debit') {
          continue;
        }
        final txId = tx['id']?.toString().trim() ?? '';
        final refExpenseId = (tx['expense_id'] ??
                tx['expenseId'] ??
                tx['reference_id'] ??
                tx['ref_id'] ??
                tx['source_id'])
            ?.toString()
            .trim() ??
            '';
        final txEntry = ExpenseRecord.fromJson(
          {
            ...tx,
            'id': txId.isNotEmpty ? 'tx:$txId' : '',
          },
          originEndpoint: 'transactions',
        );

        int? matchedIdx;
        if (txId.isNotEmpty && expenseIndexByTxId.containsKey(txId)) {
          final candidate = expenseIndexByTxId[txId]!;
          if (consumedExpenseIndices.add(candidate)) {
            matchedIdx = candidate;
          }
        } else if (refExpenseId.isNotEmpty &&
            expenseIndexById.containsKey(refExpenseId)) {
          final candidate = expenseIndexById[refExpenseId]!;
          if (consumedExpenseIndices.add(candidate)) {
            matchedIdx = candidate;
          }
        } else {
          matchedIdx = takeUnconsumed(
            expenseIndicesByStrictKey[_strictCompositeKey(txEntry)],
          );
          matchedIdx ??= takeUnconsumed(
            expenseIndicesByRelaxedKey[_relaxedCompositeKey(txEntry)],
            predicate: (existing) =>
                existing.accountId == null ||
                txEntry.accountId == null ||
                existing.accountId == txEntry.accountId,
          );
        }

        if (matchedIdx != null) {
          if (matchedIdx >= 0 && matchedIdx < entries.length) {
            final existing = entries[matchedIdx];
            entries[matchedIdx] = existing.copyWith(
              schedule: existing.schedule ?? txEntry.schedule,
              time: existing.time ?? txEntry.time,
              title: existing.title ?? txEntry.title,
              isRecurring: existing.isRecurring || txEntry.isRecurring,
              recurringType: existing.recurringType ?? txEntry.recurringType,
            );
          }
          continue;
        }

        entries.add(txEntry);
      }
    } on ApiException catch (e) {
      if (e.isAuthError || e.statusCode == 429) rethrow;
      // Keep /expenses list resilient if /transactions is unavailable.
    } catch (_) {
      // Keep /expenses list resilient if /transactions is unavailable.
    }

    return entries;
  }

  Future<ExpenseRecord?> save({
    String? id,
    required String category,
    required double amount,
    required DateTime date,
    required String paymentMode,
    required String notes,
    String? description,
    String? payeeName,
    String? subcategory,
    String? accountId,
    bool? isRecurring,
    String? recurringType,
    String? time,
    String? transactionReference,
    String? expenseStatus,
  }) async {
    final trimmedAccountId = accountId?.trim();
    final int? numericAccountId =
        trimmedAccountId != null ? int.tryParse(trimmedAccountId) : null;
    final year = date.year.toString().padLeft(4, '0');
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');
    final formattedDate = '$year-$month-$day';
    final isTransactionOrigin = id != null && id.startsWith('tx:');
    if (isTransactionOrigin) {
      final rawTxId = id.substring(3).trim();
      final res = await _request(
        'PUT',
        '/transactions/${Uri.encodeComponent(rawTxId)}',
        body: {
          'type': 'expense',
          'category': category,
          'amount': amount,
          'date': formattedDate,
          'description': description ?? notes,
          'name': payeeName?.trim().isNotEmpty == true
              ? payeeName!.trim()
              : (description ?? notes),
          'title': payeeName?.trim().isNotEmpty == true
              ? payeeName!.trim()
              : (description ?? notes),
          if (time != null && time.trim().isNotEmpty) 'time': time.trim(),
          if (recurringType != null && recurringType.trim().isNotEmpty)
            'schedule': recurringType.trim(),
        },
      );
      final rawData = res['data'];
      if (rawData is Map<String, dynamic>) {
        return ExpenseRecord.fromJson(
          {...rawData, 'id': id},
          originEndpoint: 'transactions',
        );
      }
      return null;
    }

    final effectiveDesc = (description ?? notes).trim();
    final effectiveTitle =
        (payeeName != null && payeeName.trim().isNotEmpty)
            ? payeeName.trim()
            : effectiveDesc;
    final effectiveRef =
        (transactionReference != null && transactionReference.trim().isNotEmpty)
            ? transactionReference.trim()
            : notes.trim();
    final res = await _request(
      id == null ? 'POST' : 'PUT',
      id == null ? '/expenses' : '/expenses/${Uri.encodeComponent(id)}',
      body: {
        if (effectiveTitle.isNotEmpty) 'title': effectiveTitle,
        if (effectiveTitle.isNotEmpty) 'name': effectiveTitle,
        'category': category,
        'category_name': category,
        'amount': amount,
        'expense_amount': amount,
        'date': formattedDate,
        'expense_date': formattedDate,
        'payment_mode': paymentMode,
        'payment_method': paymentMode,
        'notes': notes,
        'description': effectiveDesc,
        if (effectiveTitle.isNotEmpty) 'payee_name': effectiveTitle,
        if (subcategory != null && subcategory.trim().isNotEmpty)
          'subcategory': subcategory.trim()
        else if (effectiveTitle.isNotEmpty)
          'subcategory': effectiveTitle,
        if (trimmedAccountId != null && trimmedAccountId.isNotEmpty)
          'account_id': numericAccountId ?? trimmedAccountId,
        if (isRecurring != null) 'is_recurring': isRecurring ? 1 : 0,
        'recurring': ?isRecurring,
        if (recurringType != null && recurringType.trim().isNotEmpty) ...{
          'recurring_type': recurringType.trim(),
          'schedule': recurringType.trim(),
        },
        if (time != null && time.trim().isNotEmpty) 'time': time.trim(),
        if (effectiveRef.isNotEmpty) 'transaction_reference': effectiveRef,
        if (expenseStatus != null && expenseStatus.trim().isNotEmpty)
          'expense_status': expenseStatus.trim(),
      },
    );
    final rawData = res['data'];
    if (id == null) {
      try {
        await _request(
          'POST',
          '/transactions',
          body: {
            'title': effectiveTitle.isNotEmpty ? effectiveTitle : category,
            'category': category,
            'amount': amount,
            'date': formattedDate,
            'description': effectiveDesc,
            'notes': effectiveRef.isNotEmpty ? effectiveRef : notes,
            'payment_method': paymentMode,
            'payment_mode': paymentMode,
            'type': 'Expense',
            if (trimmedAccountId != null && trimmedAccountId.isNotEmpty)
              'account_id': numericAccountId ?? trimmedAccountId,
            'recurring': ?isRecurring,
            'is_recurring': ?isRecurring,
            if (recurringType != null && recurringType.trim().isNotEmpty) ...{
              'schedule': recurringType.trim(),
              'frequency': recurringType.trim().toLowerCase(),
            },
            'time': ?(time != null && time.trim().isNotEmpty ? time.trim() : null),
          },
        );
      } catch (_) {
        // Keep /expenses creation resilient if /transactions mirror fails.
      }
    }
    if (rawData is Map<String, dynamic>) {
      final parsed = ExpenseRecord.fromJson(rawData);
      return parsed.copyWith(
        accountId: parsed.accountId ??
            ((trimmedAccountId != null && trimmedAccountId.isNotEmpty)
                ? trimmedAccountId
                : null),
        isRecurring: parsed.isRecurring || (isRecurring == true),
        recurringType: parsed.recurringType ?? recurringType,
        schedule: parsed.schedule ?? recurringType,
        time: parsed.time ?? time,
        title: parsed.title ?? (effectiveTitle.isNotEmpty ? effectiveTitle : null),
      );
    }
    return null;
  }

  Future<void> delete(String id, {ExpenseRecord? record}) async {
    if (id.startsWith('tx:')) {
      final rawTxId = id.substring(3).trim();
      await _request('DELETE', '/transactions/${Uri.encodeComponent(rawTxId)}');
      if (record != null) {
        try {
          final expRows = await _fetchPaginatedRows(
            path: '/expenses',
            strictListFormat: false,
          );
          final targetStrict = _strictCompositeKey(record);
          final targetRelaxed = _relaxedCompositeKey(record);
          for (final row in expRows) {
            final expId = row['id']?.toString().trim() ?? '';
            if (expId.isEmpty) continue;
            final txRef = (row['transaction_id'] ??
                    row['transactionId'] ??
                    row['tx_id'] ??
                    row['txId'])
                ?.toString()
                .trim();
            final parsed = ExpenseRecord.fromJson(row);
            if (txRef == rawTxId ||
                _strictCompositeKey(parsed) == targetStrict ||
                _relaxedCompositeKey(parsed) == targetRelaxed) {
              try {
                await _request(
                  'DELETE',
                  '/expenses/${Uri.encodeComponent(expId)}',
                );
              } catch (_) {}
              break;
            }
          }
        } catch (_) {}
      }
      return;
    }

    await _request('DELETE', '/expenses/${Uri.encodeComponent(id)}');
    try {
      final txRows = await _fetchPaginatedRows(
        path: '/transactions',
        strictListFormat: false,
      );
      final targetStrict = record != null ? _strictCompositeKey(record) : null;
      final targetRelaxed =
          record != null ? _relaxedCompositeKey(record) : null;
      for (final tx in txRows) {
        final type = (tx['type'] ?? '').toString().trim().toLowerCase();
        if (type != 'expense' && type != 'outflow' && type != 'debit') {
          continue;
        }
        final txId = tx['id']?.toString().trim() ?? '';
        if (txId.isEmpty) continue;
        final refExpId = (tx['expense_id'] ??
                tx['expenseId'] ??
                tx['reference_id'] ??
                tx['ref_id'] ??
                tx['source_id'])
            ?.toString()
            .trim();
        final parsed = ExpenseRecord.fromJson(
          {...tx, 'id': 'tx:$txId'},
          originEndpoint: 'transactions',
        );
        final matchesId = refExpId == id;
        final matchesRecord = record != null &&
            (_strictCompositeKey(parsed) == targetStrict ||
                _relaxedCompositeKey(parsed) == targetRelaxed);
        if (matchesId || matchesRecord) {
          try {
            await _request(
              'DELETE',
              '/transactions/${Uri.encodeComponent(txId)}',
            );
          } catch (_) {}
          break;
        }
      }
    } catch (_) {}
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
