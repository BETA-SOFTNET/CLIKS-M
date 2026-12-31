import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../../payments/models/transaction_models.dart';
import '../models/people_models.dart';

typedef PeopleTokenReader = Future<String?> Function();
typedef PeopleRefreshHandler = Future<bool> Function();

/// Repository for Cliks Payments -> People Network (`/people` APIs).
/// Uses [ApiClient.requestCliksJson] for strict Bearer auth, `success: false`
/// rejection, and zero mock fallback on network failure.
class PeopleRepository {
  final http.Client? _httpClient;
  final String? _baseUrlOverride;
  final PeopleTokenReader? _tokenReader;
  final PeopleRefreshHandler? _refreshHandler;

  final String? accountKey;

  const PeopleRepository({
    this.accountKey,
    this._httpClient,
    this._baseUrlOverride,
    this._tokenReader,
    this._refreshHandler,
  });

  Future<Map<String, dynamic>> _request({
    required String method,
    required String path,
    Map<String, dynamic>? body,
    Map<String, String>? queryParams,
  }) {
    return ApiClient.requestCliksJson(
      method: method,
      path: path,
      body: body,
      queryParams: queryParams,
      baseUrlOverride: _baseUrlOverride,
      httpClient: _httpClient,
      accountKey: accountKey,
      tokenReader: _tokenReader,
      refreshHandler: _refreshHandler,
    );
  }

  List<T> _parseListData<T>(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic>) fromJson, {
    required String label,
  }) {
    dynamic rawList = json['data'];
    const collectionKeys = <String>[
      'items',
      'rows',
      'results',
      'records',
      'list',
      'people',
      'contacts',
      'groups',
      'requests',
      'incoming',
      'transactions',
      'reminders',
    ];
    if (rawList is Map) {
      for (final key in collectionKeys) {
        if (rawList[key] is List) {
          rawList = rawList[key];
          break;
        }
      }
    } else if (rawList == null) {
      for (final key in collectionKeys) {
        if (json[key] is List) {
          rawList = json[key];
          break;
        }
      }
    }
    if (rawList == null) return <T>[];
    if (rawList is! List) {
      throw ApiException(
        statusCode: 0,
        message: 'Malformed $label list in server response.',
      );
    }
    final items = <T>[];
    for (final raw in rawList) {
      if (raw is! Map) {
        throw ApiException(
          statusCode: 0,
          message: 'Malformed $label item in server response.',
        );
      }
      items.add(
        fromJson(
          raw is Map<String, dynamic> ? raw : Map<String, dynamic>.from(raw),
        ),
      );
    }
    return items;
  }

  Map<String, dynamic> _parseMapData(
    Map<String, dynamic> json, {
    required String label,
  }) {
    final data = json['data'];
    if (data is Map<String, dynamic>) return data;
    if (data is Map) return Map<String, dynamic>.from(data);
    if (data == null && json['id'] != null) return json;
    throw ApiException(
      statusCode: 0,
      message: 'Malformed $label object in server response.',
    );
  }

 

  Future<({List<PeopleContact> items, PeopleListSummary? summary})>
  listPeopleWithSummary({String? search}) async {
    final trimmedSearch = search?.trim();
    final queryParams = (trimmedSearch != null && trimmedSearch.isNotEmpty)
        ? <String, String>{'search': trimmedSearch}
        : null;
    final json = await _request(
      method: 'GET',
      path: '/people',
      queryParams: queryParams,
    );
    try {
      final items = List<PeopleContact>.from(
        _parseListData(json, PeopleContact.fromJson, label: 'contacts'),
      );
      PeopleListSummary? summary;
      final meta = json['meta'];
      if (meta is Map) {
        final rawSummary = meta['summary'];
        if (rawSummary is Map) {
          summary = PeopleListSummary.fromJson(
            Map<String, dynamic>.from(rawSummary),
          );
        }
        final totalPages =
            int.tryParse((meta['totalPages'] ?? '').toString()) ?? 1;
        final currentPage =
            int.tryParse((meta['page'] ?? '1').toString()) ?? 1;
        if (totalPages > currentPage) {
          final maxPages = totalPages.clamp(1, 50);
          for (var p = currentPage + 1; p <= maxPages; p++) {
            final nextParams = <String, String>{
              'page': '$p',
              if (queryParams != null) ...queryParams,
            };
            final nextJson = await _request(
              method: 'GET',
              path: '/people',
              queryParams: nextParams,
            );
            final nextItems = _parseListData(
              nextJson,
              PeopleContact.fromJson,
              label: 'contacts',
            );
            if (nextItems.isEmpty) break;
            items.addAll(nextItems);
          }
        }
      }
      return (items: items, summary: summary);
    } on FormatException catch (e) {
      throw ApiException(statusCode: 0, message: e.message);
    }
  }

  Future<List<PeopleContact>> listPeople({String? search}) async {
    final result = await listPeopleWithSummary(search: search);
    return result.items;
  }

  Future<PeopleContact> createPerson({
    required String name,
    required String roleType,
    String? company,
    required String phone,
    required String bnxmail,
  }) async {
    final json = await _request(
      method: 'POST',
      path: '/people',
      body: <String, dynamic>{
        'name': name.trim(),
        'role_type': roleType.trim().toLowerCase(),
        if (company != null && company.trim().isNotEmpty)
          'company': company.trim(),
        'phone': phone.trim(),
        'email': bnxmail.trim().toLowerCase(),
        'bnxmail': bnxmail.trim().toLowerCase(),
      },
    );
    try {
      final data = _parseMapData(json, label: 'contact');
      return PeopleContact.fromJson(data);
    } on FormatException catch (e) {
      throw ApiException(statusCode: 0, message: e.message);
    }
  }

  Future<Map<String, dynamic>> _requestPutWithPatchFallback({
    required String path,
    required Map<String, dynamic> body,
  }) async {
    try {
      return await _request(method: 'PUT', path: path, body: body);
    } on ApiException catch (e) {
      final isRouteMissing =
          e.statusCode == 404 ||
          e.message.toLowerCase().contains('not found');
      if (!isRouteMissing) rethrow;
      return await _request(method: 'PATCH', path: path, body: body);
    }
  }

  Future<PeopleContact> updatePerson({
    required int personId,
    required String name,
    required String roleType,
    String? company,
    required String phone,
    required String bnxmail,
  }) async {
    final json = await _requestPutWithPatchFallback(
      path: '/people/$personId',
      body: <String, dynamic>{
        'name': name.trim(),
        'role_type': roleType.trim(),
        if (company != null && company.trim().isNotEmpty)
          'company': company.trim(),
        'phone': phone.trim(),
        'email': bnxmail.trim(),
        'bnxmail': bnxmail.trim(),
      },
    );
    try {
      final data = json['data'];
      if (data is Map<String, dynamic>) {
        return PeopleContact.fromJson(data);
      }
      return PeopleContact(
        id: personId,
        name: name.trim(),
        phone: phone.trim(),
        bnxmail: bnxmail.trim(),
        email: bnxmail.trim(),
        company: company?.trim(),
        classification: roleType.trim(),
      );
    } on FormatException catch (e) {
      throw ApiException(statusCode: 0, message: e.message);
    }
  }

  Future<void> deletePerson(int personId) async {
    await _request(method: 'DELETE', path: '/people/$personId');
  }

  // ---------------------------------------------------------------------------
  // Incoming Connection & Group Requests (/people/requests)
  // ---------------------------------------------------------------------------

  Future<List<PeopleConnectionRequest>> _fetchRequestListFromPath(
    String path, {
    bool forceGroupType = false,
  }) async {
    final json = await _request(method: 'GET', path: path);
    if (kDebugMode) {
      debugPrint('[PeopleRepo] GET $path -> $json');
    }
    final data = json['data'];
    final Map? container = data is Map ? data : (data == null ? json : null);
    if (container != null) {
      final merged = <PeopleConnectionRequest>[];
      const inviteKeys = <String>[
        'requests',
        'connection_requests',
        'contact_requests',
        'group_requests',
        'groupRequests',
        'group_invites',
        'groupInvites',
        'group_invitations',
        'groupInvitations',
        'invitations',
        'incoming',
        'items',
      ];
      var foundTypedList = false;
      for (final key in inviteKeys) {
        final listVal = container[key];
        if (listVal is List) {
          foundTypedList = true;
          for (final raw in listVal) {
            if (raw is Map) {
              final map = raw is Map<String, dynamic>
                  ? raw
                  : Map<String, dynamic>.from(raw);
              if ((forceGroupType || key.contains('group')) &&
                  !map.containsKey('type') &&
                  !map.containsKey('request_type')) {
                map['request_type'] = 'group';
              }
              merged.add(PeopleConnectionRequest.fromJson(map));
            }
          }
        }
      }
      if (foundTypedList) return merged;
    }
    final items = _parseListData(
      json,
      (map) {
        if (forceGroupType &&
            !map.containsKey('type') &&
            !map.containsKey('request_type')) {
          map = <String, dynamic>{...map, 'request_type': 'group'};
        }
        return PeopleConnectionRequest.fromJson(map);
      },
      label: 'incoming requests',
    );
    return items;
  }

  Future<List<PeopleConnectionRequest>> listContactRequests() =>
      _fetchRequestListFromPath('/people/requests/incoming');

  Future<List<PeopleConnectionRequest>> listGroupInvitations() =>
      _fetchRequestListFromPath(
        '/people/groups/requests/incoming',
        forceGroupType: true,
      );

  Future<List<PeopleConnectionRequest>> listIncomingRequests() async {
    try {
      Object? contactErr;
      Object? groupErr;
      final results = await Future.wait<List<PeopleConnectionRequest>>([
        listContactRequests().catchError((e) {
          contactErr = e;
          return <PeopleConnectionRequest>[];
        }),
        listGroupInvitations().catchError((e) {
          groupErr = e;
          return <PeopleConnectionRequest>[];
        }),
      ]);
      if (contactErr != null && groupErr != null) {
        throw contactErr!;
      }
      return <PeopleConnectionRequest>[...results[1], ...results[0]];
    } on FormatException catch (e) {
      throw ApiException(statusCode: 0, message: e.message);
    }
  }

  Future<void> respondToContactRequest({
    required int requestId,
    required String action,
  }) async {
    assert(action == 'accept' || action == 'reject');
    await _request(
      method: 'POST',
      path: '/people/requests/$requestId/respond',
      body: <String, dynamic>{'action': action},
    );
  }

  Future<void> respondToGroupInvitation({
    required int membershipId,
    required String action,
  }) async {
    assert(action == 'accept' || action == 'reject');
    await _request(
      method: 'POST',
      path: '/people/groups/requests/$membershipId/respond',
      body: <String, dynamic>{'action': action},
    );
  }

  Future<void> respondToRequest({
    required int requestId,
    required String action,
    int? groupId,
    bool isGroupInvite = false,
  }) async {
    assert(action == 'accept' || action == 'reject');
    if (isGroupInvite) {
      try {
        await respondToGroupInvitation(membershipId: requestId, action: action);
        return;
      } on ApiException catch (e) {
        final isMissing =
            e.statusCode == 404 || e.message.toLowerCase().contains('not found');
        if (!isMissing) rethrow;
        if (groupId != null) {
          await _request(
            method: 'POST',
            path: '/people/groups/$groupId/respond',
            body: <String, dynamic>{'action': action},
          );
          return;
        }
        rethrow;
      }
    } else {
      await respondToContactRequest(requestId: requestId, action: action);
    }
  }

  // ---------------------------------------------------------------------------
  // Person Transactions (/people/transactions & /people/:id/transactions)
  // ---------------------------------------------------------------------------

  Future<List<PeopleTransactionRecord>> listTransactions({
    int? personId,
  }) async {
    final path = personId == null
        ? '/people/transactions'
        : '/people/$personId/transactions';
    final json = await _request(method: 'GET', path: path);
    try {
      final items = List<PeopleTransactionRecord>.from(
        _parseListData(
          json,
          PeopleTransactionRecord.fromJson,
          label: 'people transactions',
        ),
      );
      final meta = json['meta'];
      if (meta is Map) {
        final totalPages = int.tryParse((meta['totalPages'] ?? '').toString()) ?? 1;
        final currentPage = int.tryParse((meta['page'] ?? '1').toString()) ?? 1;
        if (totalPages > currentPage) {
          final maxPages = totalPages.clamp(1, 50);
          for (var p = currentPage + 1; p <= maxPages; p++) {
            final sep = path.contains('?') ? '&' : '?';
            final nextJson = await _request(method: 'GET', path: '$path${sep}page=$p');
            final nextItems = _parseListData(
              nextJson,
              PeopleTransactionRecord.fromJson,
              label: 'people transactions',
            );
            if (nextItems.isEmpty) break;
            items.addAll(nextItems);
          }
        }
      }
      return items;
    } on FormatException catch (e) {
      throw ApiException(statusCode: 0, message: e.message);
    }
  }

  String _normalizePersonTxType(String raw) {
    final t = raw.trim().toLowerCase();
    if (t == 'gave' || t == 'lent' || t == 'paid' || t == 'outflow') {
      return 'lent';
    }
    if (t == 'took' || t == 'got' || t == 'borrowed' || t == 'received') {
      return 'borrowed';
    }
    return t;
  }

  Future<PeopleTransactionRecord> createPersonTransaction({
    required int personId,
    required String type,
    required int amountPaise,
    required String date,
    String? notes,
  }) async {
    final trimmedNotes = notes?.trim();
    final normalizedType = _normalizePersonTxType(type);
    final body = <String, dynamic>{
      'type': normalizedType,
      'amount': MoneyAmount.toJsonNumber(amountPaise),
      'date': date,
      if (trimmedNotes != null && trimmedNotes.isNotEmpty) ...{
        'notes': trimmedNotes,
        'description': trimmedNotes,
      },
    };
    final json = await _request(
      method: 'POST',
      path: '/people/$personId/transactions',
      body: body,
    );
    try {
      final data = _parseMapData(json, label: 'person transaction');
      if (!data.containsKey('type')) {
        data['type'] = normalizedType;
      }
      if (!data.containsKey('person_id')) {
        data['person_id'] = personId;
      }
      if (!data.containsKey('date')) {
        data['date'] = date;
      }
      if (!data.containsKey('description') &&
          !data.containsKey('notes') &&
          trimmedNotes != null) {
        data['description'] = trimmedNotes;
      }
      return PeopleTransactionRecord.fromJson(data);
    } on FormatException catch (e) {
      throw ApiException(statusCode: 0, message: e.message);
    }
  }

  Future<void> updateTransaction({
    required int transactionId,
    required String type,
    required int amountPaise,
    required String date,
    String? notes,
  }) async {
    final trimmedNotes = notes?.trim();
    final normalizedType = _normalizePersonTxType(type);
    await _requestPutWithPatchFallback(
      path: '/people/transactions/$transactionId',
      body: <String, dynamic>{
        'type': normalizedType,
        'amount': MoneyAmount.toJsonNumber(amountPaise),
        'date': date,
        if (trimmedNotes != null && trimmedNotes.isNotEmpty) ...{
          'notes': trimmedNotes,
          'description': trimmedNotes,
        },
      },
    );
  }

  Future<void> deleteTransaction(int transactionId, {int? personId}) async {
    final path = personId != null
        ? '/people/$personId/transactions/$transactionId'
        : '/people/transactions/$transactionId';
    await _request(
      method: 'DELETE',
      path: path,
    );
  }

  // ---------------------------------------------------------------------------
  // Reminders (/people/reminders & /people/:id/reminders)
  // ---------------------------------------------------------------------------

  Future<List<PeopleReminderRecord>> listReminders() async {
    final json = await _request(method: 'GET', path: '/people/reminders');
    try {
      return _parseListData(
        json,
        PeopleReminderRecord.fromJson,
        label: 'reminders',
      );
    } on FormatException catch (e) {
      throw ApiException(statusCode: 0, message: e.message);
    }
  }

  Future<PeopleReminderRecord> createReminder({
    required int personId,
    required int amountPaise,
    required String dueDate,
    required String note,
  }) async {
    final trimmedTitle = note.trim().isEmpty ? 'Maturity Reminder' : note.trim();
    final amt = MoneyAmount.toJsonNumber(amountPaise);
    final body = <String, dynamic>{
      'person_id': personId,
      'contact_id': personId,
      'title': trimmedTitle,
      'memo_label': trimmedTitle,
      'message': trimmedTitle,
      'note': trimmedTitle,
      'due_date': dueDate,
      'maturity_date': dueDate,
      'amount': amt,
      'claim_cap': amt,
    };
    final json = await _request(
      method: 'POST',
      path: '/people/$personId/reminders',
      body: body,
    );
    try {
      final data = json['data'];
      if (data is Map<String, dynamic>) {
        return PeopleReminderRecord.fromJson(data);
      }
      return PeopleReminderRecord(
        id: 0,
        personId: personId,
        amountPaise: amountPaise,
        dueDate: dueDate,
        note: trimmedTitle,
      );
    } on FormatException catch (e) {
      throw ApiException(statusCode: 0, message: e.message);
    }
  }

  Future<void> updateReminder({
    required int reminderId,
    int? amountPaise,
    String? dueDate,
    String? note,
    String? status,
  }) async {
    final trimmedNote = note?.trim();
    final amt = amountPaise != null
        ? MoneyAmount.toJsonNumber(amountPaise)
        : null;
    final body = <String, dynamic>{
      if (amt != null) ...{'amount': amt, 'claim_cap': amt},
      if (dueDate != null) ...{'due_date': dueDate, 'maturity_date': dueDate},
      if (trimmedNote != null) ...{
        'title': trimmedNote,
        'memo_label': trimmedNote,
        'message': trimmedNote,
        'note': trimmedNote,
      },
      'status': ?status,
    };
    await _requestPutWithPatchFallback(
      path: '/people/reminders/$reminderId',
      body: body,
    );
  }

  Future<void> deleteReminder(int reminderId) async {
    await _request(method: 'DELETE', path: '/people/reminders/$reminderId');
  }

  // ---------------------------------------------------------------------------
  // Financial Groups & Syndicates (/people/groups)
  // ---------------------------------------------------------------------------

  Future<List<FinancialGroup>> listGroups() async {
    final json = await _request(method: 'GET', path: '/people/groups');
    try {
      return _parseListData(
        json,
        FinancialGroup.fromJson,
        label: 'financial groups',
      );
    } on FormatException catch (e) {
      throw ApiException(statusCode: 0, message: e.message);
    }
  }

  Future<FinancialGroup> createGroup({
    required String name,
    required String description,
    String? groupType,
    double? targetAmount,
  }) async {
    final trimmedType = groupType?.trim();
    final json = await _request(
      method: 'POST',
      path: '/people/groups',
      body: <String, dynamic>{
        'name': name.trim(),
        'description': description.trim(),
        if (trimmedType != null && trimmedType.isNotEmpty) ...{
          'group_type': trimmedType,
          'type': trimmedType,
        },
        if (targetAmount != null && targetAmount > 0) ...{
          'target_pool': targetAmount,
          'target_amount': targetAmount,
        },
      },
    );
    try {
      final data = _parseMapData(json, label: 'financial group');
      return FinancialGroup.fromJson(data);
    } on FormatException catch (e) {
      throw ApiException(statusCode: 0, message: e.message);
    }
  }

  Future<FinancialGroup> getGroupDetails(int groupId) async {
    final json = await _request(method: 'GET', path: '/people/groups/$groupId');
    try {
      final data = _parseMapData(json, label: 'financial group details');
      return FinancialGroup.fromJson(data);
    } on FormatException catch (e) {
      throw ApiException(statusCode: 0, message: e.message);
    }
  }

  Future<void> deleteGroup(int groupId) async {
    await _request(method: 'DELETE', path: '/people/groups/$groupId');
  }

  Future<void> inviteGroupMember({
    required int groupId,
    required String bnxmail,
    String? name,
    String? role,
  }) async {
    final trimmedMail = bnxmail.trim();
    final body = <String, dynamic>{
      'bnxmail': trimmedMail,
      'email': trimmedMail,
      if (name != null && name.trim().isNotEmpty) 'name': name.trim(),
      if (role != null && role.trim().isNotEmpty) 'role': role.trim(),
    };
    try {
      await _request(
        method: 'POST',
        path: '/people/groups/$groupId/members',
        body: body,
      );
    } on ApiException catch (e) {
      if (e.statusCode != 404) rethrow;
      await _request(
        method: 'POST',
        path: '/people/groups/$groupId/members/invite',
        body: body,
      );
    }
  }

  Future<void> removeGroupMember({
    required int groupId,
    required int memberId,
  }) async {
    await _request(
      method: 'DELETE',
      path: '/people/groups/$groupId/members/$memberId',
    );
  }

  Future<void> createGroupTransaction({
    required int groupId,
    required int amountPaise,
    required String description,
    required int paidBy,
    String? type,
    String? category,
    String? date,
    String? notes,
  }) async {
    final body = <String, dynamic>{
      'type': (type != null && type.trim().isNotEmpty)
          ? type.trim()
          : 'expense',
      'amount': MoneyAmount.toJsonNumber(amountPaise).toString(),
      'title': description.trim(),
      'category': (category != null && category.trim().isNotEmpty)
          ? category.trim()
          : 'General',
      'notes': notes?.trim() ?? '',
      if (date != null && date.trim().isNotEmpty) 'date': date.trim(),
    };
    if (kDebugMode) {
      debugPrint(
        '[PeopleRepo] POST /people/groups/$groupId/transactions body=$body',
      );
    }
    await _request(
      method: 'POST',
      path: '/people/groups/$groupId/transactions',
      body: body,
    );
  }

  Future<void> deleteGroupTransaction(int transactionId) async {
    await _request(
      method: 'DELETE',
      path: '/people/groups/transactions/$transactionId',
    );
  }

  Future<void> saveMemberNote({
    required int groupId,
    required int memberId,
    required double amount,
    String notes = '',
  }) async {
    await _request(
      method: 'POST',
      path: '/people/groups/$groupId/members/$memberId/private-note',
      body: <String, dynamic>{
        'amount': amount == amount.roundToDouble() ? amount.toInt() : amount,
        'notes': notes.trim(),
      },
    );
  }

  Future<void> deleteMemberNote({
    required int groupId,
    required int memberId,
  }) async {
    await _request(
      method: 'DELETE',
      path: '/people/groups/$groupId/members/$memberId/private-note',
    );
  }
}
