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
    http.Client? httpClient,
    String? baseUrlOverride,
    PeopleTokenReader? tokenReader,
    PeopleRefreshHandler? refreshHandler,
  }) : _httpClient = httpClient,
       _baseUrlOverride = baseUrlOverride,
       _tokenReader = tokenReader,
       _refreshHandler = refreshHandler;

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

  // ---------------------------------------------------------------------------
  // Contacts Directory (/people)
  // ---------------------------------------------------------------------------

  Future<List<PeopleContact>> listPeople() async {
    final json = await _request(method: 'GET', path: '/people');
    try {
      return _parseListData(json, PeopleContact.fromJson, label: 'contacts');
    } on FormatException catch (e) {
      throw ApiException(statusCode: 0, message: e.message);
    }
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
        'role_type': roleType.trim(),
        if (company != null && company.trim().isNotEmpty)
          'company': company.trim(),
        'phone': phone.trim(),
        'bnxmail': bnxmail.trim(),
      },
    );
    try {
      final data = _parseMapData(json, label: 'contact');
      return PeopleContact.fromJson(data);
    } on FormatException catch (e) {
      throw ApiException(statusCode: 0, message: e.message);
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
    final json = await _request(
      method: 'PUT',
      path: '/people/$personId',
      body: <String, dynamic>{
        'name': name.trim(),
        'role_type': roleType.trim(),
        if (company != null && company.trim().isNotEmpty)
          'company': company.trim(),
        'phone': phone.trim(),
        'bnxmail': bnxmail.trim(),
      },
    );
    try {
      final data = _parseMapData(json, label: 'contact');
      return PeopleContact.fromJson(data);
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

  Future<List<PeopleConnectionRequest>> listIncomingRequests() async {
    final json = await _request(
      method: 'GET',
      path: '/people/requests/incoming',
    );
    try {
      return _parseListData(
        json,
        PeopleConnectionRequest.fromJson,
        label: 'incoming requests',
      );
    } on FormatException catch (e) {
      throw ApiException(statusCode: 0, message: e.message);
    }
  }

  Future<void> respondToRequest({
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
      return _parseListData(
        json,
        PeopleTransactionRecord.fromJson,
        label: 'people transactions',
      );
    } on FormatException catch (e) {
      throw ApiException(statusCode: 0, message: e.message);
    }
  }

  Future<PeopleTransactionRecord> createPersonTransaction({
    required int personId,
    required String type,
    required int amountPaise,
    required String date,
    String? notes,
  }) async {
    final body = <String, dynamic>{
      'type': type,
      'amount': MoneyAmount.toJsonNumber(amountPaise),
      'date': date,
      if (notes != null && notes.trim().isNotEmpty) 'notes': notes.trim(),
    };
    final json = await _request(
      method: 'POST',
      path: '/people/$personId/transactions',
      body: body,
    );
    try {
      final data = _parseMapData(json, label: 'person transaction');
      if (!data.containsKey('type')) {
        data['type'] = type;
      }
      if (!data.containsKey('person_id')) {
        data['person_id'] = personId;
      }
      if (!data.containsKey('date')) {
        data['date'] = date;
      }
      if (!data.containsKey('notes') && notes != null) {
        data['notes'] = notes.trim();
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
    await _request(
      method: 'PUT',
      path: '/people/transactions/$transactionId',
      body: <String, dynamic>{
        'type': type,
        'amount': MoneyAmount.toJsonNumber(amountPaise),
        'date': date,
        if (notes != null && notes.trim().isNotEmpty) 'notes': notes.trim(),
      },
    );
  }

  Future<void> deleteTransaction(int transactionId) async {
    await _request(
      method: 'DELETE',
      path: '/people/transactions/$transactionId',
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
    final json = await _request(
      method: 'POST',
      path: '/people/$personId/reminders',
      body: <String, dynamic>{
        'amount': MoneyAmount.toJsonNumber(amountPaise),
        'due_date': dueDate,
        'note': note.trim(),
      },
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
        note: note.trim(),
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
    final body = <String, dynamic>{
      if (amountPaise != null) 'amount': MoneyAmount.toJsonNumber(amountPaise),
      if (dueDate != null) 'due_date': dueDate,
      if (note != null) 'note': note.trim(),
      if (status != null) 'status': status,
    };
    await _request(
      method: 'PUT',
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
  }) async {
    final json = await _request(
      method: 'POST',
      path: '/people/groups',
      body: <String, dynamic>{
        'name': name.trim(),
        'description': description.trim(),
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
  }) async {
    await _request(
      method: 'POST',
      path: '/people/groups/$groupId/invite',
      body: <String, dynamic>{'bnxmail': bnxmail.trim()},
    );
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
  }) async {
    if (paidBy <= 0) {
      throw const ApiException(statusCode: 400, message: 'Select who paid.');
    }
    await _request(
      method: 'POST',
      path: '/people/groups/$groupId/transactions',
      body: <String, dynamic>{
        'amount': MoneyAmount.toJsonNumber(amountPaise),
        'description': description.trim(),
        'paid_by': paidBy,
      },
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
    required String note,
  }) async {
    await _request(
      method: 'POST',
      path: '/people/groups/$groupId/members/$memberId/note',
      body: <String, dynamic>{'note': note.trim()},
    );
  }

  Future<void> deleteMemberNote({
    required int groupId,
    required int memberId,
  }) async {
    await _request(
      method: 'DELETE',
      path: '/people/groups/$groupId/members/$memberId/note',
    );
  }
}
