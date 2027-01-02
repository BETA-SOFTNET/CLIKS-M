import 'package:http/http.dart' as http;

import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../models/income_models.dart';

/// Repository for Books -> Income (`/income` and `/accounts`).
class IncomeRepository {
  final http.Client? httpClient;
  final Future<String?> Function()? tokenReader;
  final Future<bool> Function()? refreshHandler;
  final String? baseUrlOverride;

  const IncomeRepository({
    this.httpClient,
    this.tokenReader,
    this.refreshHandler,
    this.baseUrlOverride,
  });

  Future<Map<String, dynamic>> _request({
    required String method,
    required String path,
    required String accountKey,
    Map<String, String>? queryParams,
    Map<String, dynamic>? body,
  }) async {
    final normalizedKey = accountKey.trim().toLowerCase();
    if (normalizedKey.isEmpty) {
      throw const ApiException(
        statusCode: 401,
        message: 'Select an account to access Income records.',
      );
    }

    final response = await ApiClient.requestCliksJson(
      method: method,
      path: path,
      queryParams: queryParams,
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
            : 'Income request was rejected by the server.',
      );
    }
    return response;
  }

  List<dynamic>? _extractDataList(dynamic rawData) {
    if (rawData is List) return rawData;
    if (rawData is Map) {
      final nested = rawData['items'] ??
          rawData['records'] ??
          rawData['rows'] ??
          rawData['income'] ??
          rawData['transactions'] ??
          rawData['data'];
      if (nested is List) return nested;
    }
    return null;
  }

  Future<List<Map<String, dynamic>>> _fetchPaginatedRows({
    required String path,
    required String accountKey,
    bool strictListFormat = true,
  }) async {
    final firstRes = await _request(
      method: 'GET',
      path: path,
      accountKey: accountKey,
    );
    final rawData = firstRes['data'];
    if (rawData == null && !strictListFormat) {
      return const [];
    }
    final firstList = _extractDataList(rawData);
    if (firstList == null) {
      if (strictListFormat) {
        throw const FormatException(
          'Invalid income list returned by the server.',
        );
      }
      return const [];
    }

    final rows = <Map<String, dynamic>>[];
    final seenIds = <String>{};

    bool addRow(dynamic row) {
      if (row is! Map<String, dynamic>) {
        if (row is Map) {
          return addRow(Map<String, dynamic>.from(row));
        }
        if (strictListFormat) {
          throw const FormatException(
            'Malformed income item returned by the server.',
          );
        }
        return false;
      }
      final rowId = (row['id'] ?? row['_id'])?.toString().trim() ?? '';
      if (rowId.isNotEmpty && !seenIds.add(rowId)) {
        return false;
      }
      rows.add(row);
      return true;
    }

    for (final row in firstList) {
      addRow(row);
    }

    final meta = firstRes['meta'] ??
        firstRes['pagination'] ??
        (rawData is Map ? (rawData['meta'] ?? rawData['pagination']) : null);
    final metaMap = meta is Map ? meta : firstRes;
    final currentPage = int.tryParse(
          (metaMap['page'] ?? metaMap['currentPage'] ?? metaMap['current_page'] ?? '1')
              .toString(),
        ) ??
        1;
    final limit = int.tryParse(
      (metaMap['limit'] ?? metaMap['perPage'] ?? metaMap['pageSize'] ?? '')
          .toString(),
    );
    final total = int.tryParse(
      (metaMap['total'] ?? metaMap['totalCount'] ?? metaMap['total_records'] ?? '')
          .toString(),
    );
    var totalPages = int.tryParse(
      (metaMap['totalPages'] ??
              metaMap['total_pages'] ??
              metaMap['last_page'] ??
              firstRes['totalPages'] ??
              firstRes['total_pages'] ??
              '')
          .toString(),
    );
    if (totalPages == null && total != null && limit != null && limit > 0) {
      totalPages = (total / limit).ceil();
    }

    if (totalPages != null && totalPages > currentPage) {
      final maxPages = totalPages.clamp(1, 50);
      for (var page = currentPage + 1; page <= maxPages; page++) {
        final nextRes = await _request(
          method: 'GET',
          path: path,
          accountKey: accountKey,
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
          method: 'GET',
          path: path,
          accountKey: accountKey,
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

  String _strictCompositeKey(IncomeApiEntry entry) {
    final acc = entry.accountId?.trim() ?? '';
    return '${_relaxedCompositeKey(entry)}|$acc';
  }

  String _relaxedCompositeKey(IncomeApiEntry entry) {
    final y = entry.date.year.toString().padLeft(4, '0');
    final m = entry.date.month.toString().padLeft(2, '0');
    final d = entry.date.day.toString().padLeft(2, '0');
    final amt = entry.amount.toStringAsFixed(2);
    final src = entry.displaySource.toLowerCase();
    return '$y-$m-$d|$amt|$src';
  }

  /// Lists income entries via `GET /income` and income-typed entries from
  /// `GET /transactions` (deduplicated and paginated via `meta`).
  Future<List<IncomeApiEntry>> listIncome({
    required String accountKey,
  }) async {
    final incomeRows = await _fetchPaginatedRows(
      path: '/income',
      accountKey: accountKey,
      strictListFormat: true,
    );

    final entries = <IncomeApiEntry>[];
    final incomeIndexById = <String, int>{};
    final incomeIndexByTxId = <String, int>{};
    final incomeIndicesByStrictKey = <String, List<int>>{};
    final incomeIndicesByRelaxedKey = <String, List<int>>{};
    final consumedIncomeIndices = <int>{};

    for (final row in incomeRows) {
      final rowType = (row['type'] ?? '').toString().trim().toLowerCase();
      if (rowType == 'expense' || rowType == 'outflow' || rowType == 'debit') {
        continue;
      }
      final entry = IncomeApiEntry.fromJson(row, originEndpoint: 'income');
      final idx = entries.length;
      entries.add(entry);
      incomeIndexById[entry.id] = idx;
      incomeIndicesByStrictKey
          .putIfAbsent(_strictCompositeKey(entry), () => <int>[])
          .add(idx);
      incomeIndicesByRelaxedKey
          .putIfAbsent(_relaxedCompositeKey(entry), () => <int>[])
          .add(idx);
      final txId = (row['transaction_id'] ??
              row['transactionId'] ??
              row['tx_id'] ??
              row['txId'])
          ?.toString()
          .trim();
      if (txId != null && txId.isNotEmpty) {
        incomeIndexByTxId[txId] = idx;
      }
    }

    int? takeUnconsumed(
      List<int>? candidates, {
      bool Function(IncomeApiEntry)? predicate,
    }) {
      if (candidates == null) return null;
      for (final idx in candidates) {
        if (consumedIncomeIndices.contains(idx)) continue;
        if (predicate != null && !predicate(entries[idx])) continue;
        consumedIncomeIndices.add(idx);
        return idx;
      }
      return null;
    }

    try {
      final txRows = await _fetchPaginatedRows(
        path: '/transactions',
        accountKey: accountKey,
        strictListFormat: false,
      );
      for (final tx in txRows) {
        final type = (tx['type'] ?? '').toString().trim().toLowerCase();
        if (type != 'income' && type != 'inflow' && type != 'credit') {
          continue;
        }
        final txId = tx['id']?.toString().trim() ?? '';
        final refIncomeId = (tx['income_id'] ??
                tx['incomeId'] ??
                tx['reference_id'] ??
                tx['ref_id'] ??
                tx['source_id'])
            ?.toString()
            .trim() ??
            '';
        final txEntry = IncomeApiEntry.fromJson(
          {
            ...tx,
            'id': txId.isNotEmpty ? 'tx:$txId' : '',
            'source': tx['source'] ??
                tx['name'] ??
                tx['title'] ??
                tx['description'] ??
                'Income',
          },
          originEndpoint: 'transactions',
        );

        int? matchedIdx;
        if (txId.isNotEmpty && incomeIndexByTxId.containsKey(txId)) {
          final candidate = incomeIndexByTxId[txId]!;
          if (consumedIncomeIndices.add(candidate)) {
            matchedIdx = candidate;
          }
        } else if (refIncomeId.isNotEmpty &&
            incomeIndexById.containsKey(refIncomeId)) {
          final candidate = incomeIndexById[refIncomeId]!;
          if (consumedIncomeIndices.add(candidate)) {
            matchedIdx = candidate;
          }
        } else {
          matchedIdx = takeUnconsumed(
            incomeIndicesByStrictKey[_strictCompositeKey(txEntry)],
          );
          matchedIdx ??= takeUnconsumed(
            incomeIndicesByRelaxedKey[_relaxedCompositeKey(txEntry)],
            predicate: (existing) =>
                existing.accountId == null ||
                txEntry.accountId == null ||
                existing.accountId == txEntry.accountId,
          );
        }

        if (matchedIdx != null) {
          // Enrich the authoritative /income entry with transaction schedule/time
          // and Additional classification if missing, without overwriting frequency.
          if (matchedIdx >= 0 && matchedIdx < entries.length) {
            final existing = entries[matchedIdx];
            final nextType =
                (txEntry.incomeType == 'fixed' &&
                    existing.incomeType != 'additional')
                ? 'fixed'
                : (existing.incomeType == 'income' &&
                          txEntry.incomeType != 'income')
                      ? txEntry.incomeType
                      : existing.incomeType;
            entries[matchedIdx] = existing.copyWith(
              schedule: existing.schedule ?? txEntry.schedule,
              frequency: existing.frequency ?? txEntry.frequency,
              time: existing.time ?? txEntry.time,
              incomeType: nextType,
              isRecurring: existing.isRecurring || nextType == 'fixed',
            );
          }
          continue;
        }

        entries.add(txEntry);
      }
    } on ApiException catch (e) {
      if (e.isAuthError || e.statusCode == 429) rethrow;
      // Keep /income list resilient if /transactions is unavailable.
    } catch (_) {
      // Keep /income list resilient if /transactions is unavailable.
    }

    return entries;
  }

  /// Creates an income entry via `POST /income`.
  Future<IncomeApiEntry?> createIncome({
    required String accountKey,
    required IncomeMutationPayload payload,
  }) async {
    final response = await _request(
      method: 'POST',
      path: '/income',
      accountKey: accountKey,
      body: payload.toJson(),
    );
    final rawData = response['data'];
    if (rawData is Map) {
      final map = rawData is Map<String, dynamic>
          ? rawData
          : Map<String, dynamic>.from(rawData);
      if (map['source'] != null && map['date'] != null) {
        final parsed = IncomeApiEntry.fromJson(map);
        final hasResponsePaymentMode = (map['payment_mode'] ??
                map['payment_method'] ??
                map['paymentMethod'] ??
                map['paymentMode']) !=
            null;
        return parsed.copyWith(
          paymentMode: hasResponsePaymentMode ? null : payload.paymentMode,
          schedule: parsed.schedule ?? payload.schedule,
          time: parsed.time ?? payload.time,
          incomeType: (parsed.incomeType == 'income' &&
                  payload.incomeType != null &&
                  payload.incomeType!.trim().isNotEmpty)
              ? payload.incomeType
              : null,
          isRecurring: parsed.isRecurring || (payload.isRecurring == true),
        );
      }
      final rawId = map['id'] ?? map['_id'] ?? map['income_id'];
      if (rawId != null && rawId.toString().trim().isNotEmpty) {
        return IncomeApiEntry(
          id: rawId.toString().trim(),
          source: payload.source,
          amount: payload.amount,
          date: payload.date,
          accountId: payload.accountId,
          notes: payload.notes,
          category: payload.category ?? 'Other Income',
          paymentMode: payload.paymentMode ?? 'Bank Transfer',
          incomeType: payload.incomeType ?? 'income',
          isRecurring:
              payload.isRecurring ?? (payload.incomeType == 'fixed'),
          schedule: payload.schedule,
          frequency: payload.incomeType == 'additional'
              ? 'one-time'
              : (payload.schedule?.toLowerCase()),
          time: payload.time,
        );
      }
    }
    return null;
  }

  /// Updates an existing income entry via `PUT /income/:id`.
  Future<void> updateIncome({
    required String accountKey,
    required String id,
    required IncomeMutationPayload payload,
  }) async {
    final trimmedId = id.trim();
    if (trimmedId.isEmpty) {
      throw const ApiException(
        statusCode: 400,
        message: 'Income ID is required to update this record.',
      );
    }
    await _request(
      method: 'PUT',
      path: '/income/${Uri.encodeComponent(trimmedId)}',
      accountKey: accountKey,
      body: payload.toJson(),
    );
  }

  /// Deletes an existing income entry via `DELETE /income/:id`.
  Future<void> deleteIncome({
    required String accountKey,
    required String id,
  }) async {
    final trimmedId = id.trim();
    if (trimmedId.isEmpty) {
      throw const ApiException(
        statusCode: 400,
        message: 'Income ID is required to delete this record.',
      );
    }
    await _request(
      method: 'DELETE',
      path: '/income/${Uri.encodeComponent(trimmedId)}',
      accountKey: accountKey,
    );
  }

  /// Lists goal wallets via `GET /goal-wallets` (paginated via `meta`).
  Future<List<Map<String, dynamic>>> listGoalWallets({
    required String accountKey,
  }) async {
    try {
      return await _fetchPaginatedRows(
        path: '/goal-wallets',
        accountKey: accountKey,
        strictListFormat: false,
      );
    } catch (_) {
      return const <Map<String, dynamic>>[];
    }
  }

  /// Lists bank/cash accounts via `GET /accounts`.
  /// Returns an empty list if `/accounts` is not exposed (404) on the server.
  Future<List<IncomeAccountOption>> listAccounts({
    required String accountKey,
  }) async {
    try {
      final response = await _request(
        method: 'GET',
        path: '/accounts',
        accountKey: accountKey,
      );
      final rawData = response['data'];
      if (rawData is! List) return const <IncomeAccountOption>[];
      return rawData
          .whereType<Map<String, dynamic>>()
          .map(IncomeAccountOption.fromJson)
          .toList(growable: false);
    } on ApiException catch (e) {
      if (e.statusCode == 404 || e.statusCode == 405) {
        return const <IncomeAccountOption>[];
      }
      rethrow;
    }
  }
}
