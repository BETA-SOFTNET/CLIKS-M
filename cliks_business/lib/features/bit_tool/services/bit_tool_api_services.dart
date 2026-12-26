import '../client/bit_tool_api_client.dart';
import '../models/bit_tool_models.dart';

Map<String, dynamic> _asMap(dynamic raw) {
  final unwrapped = _unwrapData(raw);
  if (unwrapped is Map<String, dynamic>) {
    for (final key in const [
      'user',
      'session',
      'contact',
      'event',
      'reminder',
      'note',
      'category',
    ]) {
      final nested = unwrapped[key];
      if (nested is Map<String, dynamic>) return nested;
    }
    return unwrapped;
  }
  return const {};
}

List<dynamic> _asList(dynamic raw) {
  final unwrapped = _unwrapData(raw);
  if (unwrapped is List) return unwrapped;
  if (unwrapped is Map<String, dynamic>) {
    for (final key in const [
      'sessions',
      'contacts',
      'events',
      'reminders',
      'notes',
      'categories',
      'notifications',
      'items',
      'results',
      'rows',
      'records',
      'list',
      'data',
    ]) {
      final nested = unwrapped[key];
      if (nested is List) return nested;
    }
    for (final val in unwrapped.values) {
      if (val is List) return val;
      if (val is Map<String, dynamic>) {
        for (final inner in val.values) {
          if (inner is List) return inner;
        }
      }
    }
  }
  return const [];
}

dynamic _unwrapData(dynamic raw) {
  if (raw is Map<String, dynamic> && raw.containsKey('data')) {
    return raw['data'];
  }
  return raw;
}

class UserProfileApiService {
  final BitToolApiClient _client;
  const UserProfileApiService(this._client);

  Future<BitToolUserProfile> getCurrentUser() async {
    final res = await _client.get('${BitToolApiConfig.bnxBaseUrl}/users/me');
    final data = _unwrapData(res);
    return BitToolUserProfile.fromJson(_asMap(data));
  }
}

class CalculatorApiService {
  final BitToolApiClient _client;
  static const String _base = '${BitToolApiConfig.bitToolBaseUrl}/calculator';

  const CalculatorApiService(this._client);

  Future<List<CalculatorSession>> getHistory() async {
    final res = await _client.get('$_base/history');
    return _asList(res)
        .whereType<Map<String, dynamic>>()
        .map(CalculatorSession.fromJson)
        .toList();
  }

  Future<List<CalculatorSession>> getAllHistory() async {
    final res = await _client.get('$_base/history/all');
    return _asList(res)
        .whereType<Map<String, dynamic>>()
        .map(CalculatorSession.fromJson)
        .toList();
  }

  Future<CalculatorSession> getSessionById(String id) async {
    final res = await _client.get('$_base/sessions/$id');
    return CalculatorSession.fromJson(_asMap(_unwrapData(res)));
  }

  Future<CalculatorSession> createSession({
    String title = 'Calculated Log',
    String mode = 'business',
    String currency = 'INR',
    String applicationName = 'Cliks Business',
  }) async {
    const allowedModes = {'normal', 'business', 'scientific', 'compare'};
    final normalizedMode = allowedModes.contains(mode.toLowerCase())
        ? mode.toLowerCase()
        : 'business';
    final res = await _client.post(
      '$_base/sessions',
      body: {'title': title, 'mode': normalizedMode, 'currency': currency},
    );
    return CalculatorSession.fromJson(_asMap(_unwrapData(res)));
  }

  Future<CalculatorSessionItem> addSessionItem({
    required String sessionId,
    required int sequence,
    required double value,
    required String operator,
    required double runningTotal,
    String? label,
  }) async {
    final res = await _client.post(
      '$_base/sessions/$sessionId/items',
      body: {
        'sequence': sequence,
        'value': value,
        'operator': operator,
        'runningTotal': runningTotal,
        if (label != null && label.trim().isNotEmpty) 'label': label.trim(),
      },
    );
    return CalculatorSessionItem.fromJson(_asMap(_unwrapData(res)));
  }

  Future<void> deleteSession(String id) async {
    await _client.delete('$_base/sessions/$id');
  }

  Future<void> clearAllSessions() async {
    await _client.delete('$_base/sessions');
  }

  // Compare Mode Endpoints
  Future<List<CompareSessionModel>> getCompareHistory() async {
    final res = await _client.get('$_base/compare/history');
    final list = (_unwrapData(res) as List?) ?? const [];
    return list
        .whereType<Map<String, dynamic>>()
        .map(CompareSessionModel.fromJson)
        .toList();
  }

  Future<CompareSessionModel> createCompareSession({
    String title = 'Vendor Quote',
    String mode = 'compare',
    String currency = 'INR',
  }) async {
    final res = await _client.post(
      '$_base/compare/sessions',
      body: {'title': title, 'mode': mode, 'currency': currency},
    );
    return CompareSessionModel.fromJson(_asMap(_unwrapData(res)));
  }

  Future<CompareSessionItemModel> addCompareItem({
    required String sessionId,
    required String description,
    required double valueA,
    required double valueB,
    double qtyA = 1.0,
    double qtyB = 1.0,
    double discountA = 0.0,
    double discountB = 0.0,
    int sequence = 1,
  }) async {
    final res = await _client.post(
      '$_base/compare/sessions/$sessionId/items',
      body: {
        'description': description,
        'valueA': valueA,
        'valueB': valueB,
        'qtyA': qtyA,
        'qtyB': qtyB,
        'discountA': discountA,
        'discountB': discountB,
        'sequence': sequence,
      },
    );
    return CompareSessionItemModel.fromJson(_asMap(_unwrapData(res)));
  }

  Future<CompareSessionItemModel> updateCompareItem({
    required String sessionId,
    required String itemId,
    required Map<String, dynamic> updates,
  }) async {
    final res = await _client.put(
      '$_base/compare/sessions/$sessionId/items/$itemId',
      body: updates,
    );
    return CompareSessionItemModel.fromJson(_asMap(_unwrapData(res)));
  }

  Future<void> deleteCompareItem(String sessionId, String itemId) async {
    await _client.delete('$_base/compare/sessions/$sessionId/items/$itemId');
  }

  Future<void> deleteCompareSession(String id) async {
    await _client.delete('$_base/compare/sessions/$id');
  }

  Future<void> clearCompareHistory() async {
    await _client.delete('$_base/compare/history');
  }
}

class CalendarApiService {
  final BitToolApiClient _client;
  static const String _base = '${BitToolApiConfig.bitToolBaseUrl}/calendar';

  const CalendarApiService(this._client);

  Future<List<BitToolCalendarEvent>> getMonthEvents(int year, int month) async {
    final mm = month.toString().padLeft(2, '0');
    dynamic res;
    try {
      res = await _client.get('$_base/events/month?year=$year&month=$mm');
    } on BitToolValidationException {
      try {
        res = await _client.get('$_base/events/month?year=$year&month=$month');
      } on BitToolApiException {
        res = await _client.get('$_base/events');
      }
    } on BitToolNotFoundException {
      res = await _client.get('$_base/events');
    }
    return _asList(res)
        .whereType<Map<String, dynamic>>()
        .map(BitToolCalendarEvent.fromJson)
        .toList();
  }

  static final RegExp _guidPattern = RegExp(
    r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$',
  );

  Future<BitToolCalendarEvent> createEvent({
    required String title,
    required DateTime startTime,
    required DateTime endTime,
    String categoryId = '',
    String description = '',
  }) async {
    String? resolvedCategoryId = _guidPattern.hasMatch(categoryId.trim())
        ? categoryId.trim()
        : null;
    if (resolvedCategoryId == null) {
      try {
        final cats = await getCategories();
        for (final c in cats) {
          if (_guidPattern.hasMatch(c.id.trim())) {
            resolvedCategoryId = c.id.trim();
            break;
          }
        }
      } catch (_) {}
    }

    final res = await _client.post(
      '$_base/events',
      body: {
        'title': title,
        'startTime': startTime.toIso8601String(),
        'endTime': endTime.toIso8601String(),
        'categoryId': ?resolvedCategoryId,
        'description': description,
      },
    );
    return BitToolCalendarEvent.fromJson(_asMap(_unwrapData(res)));
  }

  Future<BitToolCalendarEvent> updateEvent(
    String id,
    Map<String, dynamic> updates,
  ) async {
    final res = await _client.put('$_base/events/$id', body: updates);
    return BitToolCalendarEvent.fromJson(_asMap(_unwrapData(res)));
  }

  Future<void> deleteEvent(String id) async {
    await _client.delete('$_base/events/$id');
  }

  Future<List<BitToolCalendarReminder>> getReminders(String dateYmd) async {
    try {
      final res = await _client.get('$_base/reminders?date=$dateYmd');
      return _asList(res)
          .whereType<Map<String, dynamic>>()
          .map(BitToolCalendarReminder.fromJson)
          .toList();
    } on BitToolValidationException {
      final res = await _client.get('$_base/reminders');
      final all = _asList(res)
          .whereType<Map<String, dynamic>>()
          .map(BitToolCalendarReminder.fromJson)
          .toList();
      return all
          .where((r) => r.date.isEmpty || r.date.startsWith(dateYmd))
          .toList();
    } on BitToolNotFoundException {
      final res = await _client.get('$_base/reminders');
      final all = _asList(res)
          .whereType<Map<String, dynamic>>()
          .map(BitToolCalendarReminder.fromJson)
          .toList();
      return all
          .where((r) => r.date.isEmpty || r.date.startsWith(dateYmd))
          .toList();
    }
  }

  Future<BitToolCalendarReminder> createReminder({
    required String title,
    required String dateYmd,
    String time = '10:00 AM',
    String description = '',
  }) async {
    final res = await _client.post(
      '$_base/reminders',
      body: {
        'title': title,
        'date': dateYmd,
        'time': time,
        'description': description,
      },
    );
    return BitToolCalendarReminder.fromJson(_asMap(_unwrapData(res)));
  }

  Future<BitToolCalendarReminder> completeReminder(String id) async {
    final res = await _client.put('$_base/reminders/$id/complete');
    return BitToolCalendarReminder.fromJson(_asMap(_unwrapData(res)));
  }

  Future<BitToolCalendarReminder> updateReminder(
    String id,
    Map<String, dynamic> updates,
  ) async {
    final res = await _client.put('$_base/reminders/$id', body: updates);
    return BitToolCalendarReminder.fromJson(_asMap(_unwrapData(res)));
  }

  Future<void> deleteReminder(String id) async {
    await _client.delete('$_base/reminders/$id');
  }

  Future<List<BitToolCalendarCategory>> getCategories() async {
    final res = await _client.get('$_base/categories');
    return _asList(res)
        .whereType<Map<String, dynamic>>()
        .map(BitToolCalendarCategory.fromJson)
        .toList();
  }

  Future<BitToolCalendarCategory> createCategory({
    required String name,
    required String color,
  }) async {
    final res = await _client.post(
      '$_base/categories',
      body: {'name': name, 'color': color},
    );
    return BitToolCalendarCategory.fromJson(_asMap(_unwrapData(res)));
  }

  Future<List<BitToolCalendarDateNote>> getDateNotes(String dateYmd) async {
    final res = await _client.get('$_base/notes?date=$dateYmd');
    final list = (_unwrapData(res) as List?) ?? const [];
    return list
        .whereType<Map<String, dynamic>>()
        .map(BitToolCalendarDateNote.fromJson)
        .toList();
  }

  Future<BitToolCalendarDateNote> createDateNote({
    required String title,
    required String dateYmd,
    required String content,
  }) async {
    final res = await _client.post(
      '$_base/notes',
      body: {'title': title, 'date': dateYmd, 'content': content},
    );
    return BitToolCalendarDateNote.fromJson(_asMap(_unwrapData(res)));
  }

  Future<BitToolCalendarDateNote> updateDateNote(
    String id,
    Map<String, dynamic> updates,
  ) async {
    final res = await _client.put('$_base/notes/$id', body: updates);
    return BitToolCalendarDateNote.fromJson(_asMap(_unwrapData(res)));
  }

  Future<void> deleteDateNote(String id) async {
    await _client.delete('$_base/notes/$id');
  }

  Future<Map<String, dynamic>> search(String query) async {
    final encoded = Uri.encodeQueryComponent(query);
    final res = await _client.get('$_base/search?query=$encoded');
    return _asMap(_unwrapData(res));
  }
}

class ContactsApiService {
  final BitToolApiClient _client;
  static const String _base = '${BitToolApiConfig.bitToolBaseUrl}/contacts';

  const ContactsApiService(this._client);

  Future<List<BitToolContact>> getAll({int offset = 0, int limit = 100}) async {
    try {
      final res = await _client.get(
        '$_base/get-all?offset=$offset&limit=$limit',
      );
      final parsed = _asList(
        res,
      ).whereType<Map<String, dynamic>>().map(BitToolContact.fromJson).toList();
      if (parsed.isNotEmpty || offset > 0) return parsed;
      return await getPaginated(page: 1, limit: limit);
    } on BitToolValidationException {
      if (offset == 0) return await getPaginated(page: 1, limit: limit);
      rethrow;
    } on BitToolNotFoundException {
      if (offset == 0) return await getPaginated(page: 1, limit: limit);
      rethrow;
    }
  }

  Future<List<BitToolContact>> getPaginated({
    int page = 1,
    int limit = 20,
    String search = '',
  }) async {
    final q = Uri.encodeQueryComponent(search);
    final res = await _client.get(
      '$_base/get?page=$page&limit=$limit&search=$q',
    );
    return _asList(
      res,
    ).whereType<Map<String, dynamic>>().map(BitToolContact.fromJson).toList();
  }

  Future<BitToolContact> getById(String id) async {
    final res = await _client.get('$_base/get/$id');
    return BitToolContact.fromJson(_asMap(_unwrapData(res)));
  }

  Future<BitToolContact> addContact({
    required String firstName,
    String lastName = '',
    String email = '',
    String phone = '',
    String company = '',
    String role = '',
    String? externalId,
  }) async {
    final resolvedCompany = company.trim().isEmpty
        ? 'CLIK BUSINESS'
        : company.trim();
    final full = [
      firstName.trim(),
      lastName.trim(),
    ].where((s) => s.isNotEmpty).join(' ');
    final res = await _client.post(
      '$_base/add',
      body: {
        'firstName': firstName.trim(),
        'lastName': lastName.trim(),
        'email': email.trim(),
        'phone': phone.trim(),
        'company': resolvedCompany,
        'role': role.trim(),
        // Legacy / People-sync compatibility keys per specification
        'name': full,
        'phonenumber': phone.trim(),
        if (externalId != null && externalId.trim().isNotEmpty)
          'externalId': externalId.trim(),
      },
    );
    return BitToolContact.fromJson(_asMap(_unwrapData(res)));
  }

  Future<BitToolContact> updateContact(
    String id,
    Map<String, dynamic> updates,
  ) async {
    final res = await _client.put('$_base/update/$id', body: updates);
    return BitToolContact.fromJson(_asMap(_unwrapData(res)));
  }

  Future<void> deleteContact(String id) async {
    await _client.delete('$_base/delete/$id');
  }
}

class NotesApiService {
  final BitToolApiClient _client;
  static const String _base = '${BitToolApiConfig.bitToolBaseUrl}/notes';

  const NotesApiService(this._client);

  Future<List<BitToolNote>> getNotes() async {
    final res = await _client.get('$_base?allApps=true');
    return _asList(
      res,
    ).whereType<Map<String, dynamic>>().map(BitToolNote.fromJson).toList();
  }

  Future<BitToolNote> getNoteById(String id) async {
    final res = await _client.get('$_base/$id');
    return BitToolNote.fromJson(_asMap(_unwrapData(res)));
  }

  Future<BitToolNote> createNote({
    required String title,
    required String content,
    String color = '#FEF3C7',
    bool isPinned = false,
  }) async {
    final res = await _client.post(
      '$_base/create',
      body: {
        'title': title.trim(),
        'content': content.trim(),
        'color': color.trim().isEmpty ? '#FEF3C7' : color.trim(),
        'isPinned': isPinned,
        'applicationName': 'Cliks Business',
      },
    );
    return BitToolNote.fromJson(_asMap(_unwrapData(res)));
  }

  Future<BitToolNote> updateNote({
    required String id,
    required String title,
    required String content,
    String? color,
    bool? isPinned,
  }) async {
    final res = await _client.put(
      '$_base/update/$id',
      body: {
        'title': title.trim(),
        'content': content.trim(),
        'color': ?color,
        'isPinned': ?isPinned,
      },
    );
    return BitToolNote.fromJson(_asMap(_unwrapData(res)));
  }

  Future<void> deleteNote(String id) async {
    await _client.delete('$_base/delete/$id');
  }
}

class WeatherApiService {
  final BitToolApiClient _client;

  const WeatherApiService(this._client);

  Future<WeatherForecastModel> getForecast({
    required String cityName,
    required double latitude,
    required double longitude,
  }) async {
    final url =
        '${BitToolApiConfig.openMeteoBaseUrl}/forecast'
        '?latitude=$latitude&longitude=$longitude'
        '&daily=weathercode,temperature_2m_max,temperature_2m_min'
        '&hourly=temperature_2m'
        '&current=temperature_2m,is_day,relative_humidity_2m,wind_speed_10m'
        '&timezone=auto';
    final res = await _client.get(url, includeAuth: false);
    return WeatherForecastModel.fromOpenMeteo(
      cityName: cityName,
      json: _asMap(res),
    );
  }

  Future<Map<String, dynamic>> reverseGeocode({
    required double latitude,
    required double longitude,
  }) async {
    final url =
        '${BitToolApiConfig.geocodingBaseUrl}/reverse-geocode-client'
        '?latitude=$latitude&longitude=$longitude&localityLanguage=en';
    final res = await _client.get(url, includeAuth: false);
    return _asMap(res);
  }
}

class NotificationsApiService {
  final BitToolApiClient _client;
  static const String _base = BitToolApiConfig.bitToolBaseUrl;

  const NotificationsApiService(this._client);

  Future<List<BitToolNotification>> getNotifications() async {
    final res = await _client.get('$_base/notifications');
    final list = (_unwrapData(res) as List?) ?? const [];
    return list
        .whereType<Map<String, dynamic>>()
        .map(BitToolNotification.fromJson)
        .toList();
  }

  Future<void> markRead(String id) async {
    await _client.put('$_base/notifications/$id/read');
  }

  Future<void> markAllRead() async {
    await _client.put('$_base/notifications/read-all');
  }
}

class CurrencyRateService {
  final BitToolApiClient _client;
  final Map<String, CurrencyRateSnapshot> _cache = {};

  CurrencyRateService(this._client);

  Future<Map<String, String>> getCurrencies() async {
    final res = await _client.get(
      '${BitToolApiConfig.frankfurterBaseUrl}/currencies',
      includeAuth: false,
    );
    final map = _asMap(res);
    return map.map((k, v) => MapEntry(k, '$v'));
  }

  Future<CurrencyRateSnapshot> getRate({
    String base = 'USD',
    String quote = 'INR',
  }) async {
    final key = '${base.toUpperCase()}_${quote.toUpperCase()}';
    final existing = _cache[key];
    if (existing != null &&
        DateTime.now().difference(existing.fetchedAt) <
            const Duration(minutes: 30)) {
      return existing;
    }

    final url =
        '${BitToolApiConfig.frankfurterBaseUrl}/rates?base=${base.toUpperCase()}&quotes=${quote.toUpperCase()}';
    final res = await _client.get(url, includeAuth: false);

    double? rateVal;
    String dateStr = '';

    // Frankfurter v2 returns a JSON array:
    // [{"date":"2026-12-04","base":"USD","quote":"INR","rate":92.8}]
    if (res is List && res.isNotEmpty) {
      for (final item in res.whereType<Map<String, dynamic>>()) {
        if ('${item['quote'] ?? ''}'.toUpperCase() == quote.toUpperCase() ||
            res.length == 1) {
          rateVal = (item['rate'] as num?)?.toDouble();
          dateStr = '${item['date'] ?? ''}';
          break;
        }
      }
    } else if (res is Map<String, dynamic>) {
      // Fallback for v1 map shape: {"rates":{"INR":92.8},"date":"..."}
      final rates = res['rates'];
      if (rates is Map<String, dynamic>) {
        rateVal = (rates[quote.toUpperCase()] as num?)?.toDouble();
      } else {
        rateVal = (res['rate'] as num?)?.toDouble();
      }
      dateStr = '${res['date'] ?? ''}';
    }

    if (rateVal == null || rateVal <= 0) {
      throw const BitToolApiException('Live currency rate unavailable');
    }

    final snapshot = CurrencyRateSnapshot(
      base: base.toUpperCase(),
      quote: quote.toUpperCase(),
      rate: rateVal,
      date: dateStr,
      fetchedAt: DateTime.now(),
    );
    _cache[key] = snapshot;
    return snapshot;
  }
}

class BitToolApiModule {
  final BitToolApiClient client;
  late final UserProfileApiService userProfile;
  late final CalculatorApiService calculator;
  late final CalendarApiService calendar;
  late final ContactsApiService contacts;
  late final NotesApiService notes;
  late final WeatherApiService weather;
  late final NotificationsApiService notifications;
  late final CurrencyRateService currency;

  BitToolApiModule(this.client) {
    userProfile = UserProfileApiService(client);
    calculator = CalculatorApiService(client);
    calendar = CalendarApiService(client);
    contacts = ContactsApiService(client);
    notes = NotesApiService(client);
    weather = WeatherApiService(client);
    notifications = NotificationsApiService(client);
    currency = CurrencyRateService(client);
  }
}
