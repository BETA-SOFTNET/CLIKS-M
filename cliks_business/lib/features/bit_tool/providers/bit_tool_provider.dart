import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../client/bit_tool_api_client.dart';
import '../models/bit_tool_models.dart';
import '../services/bit_tool_api_services.dart';

final bitToolApiClientProvider = Provider<BitToolApiClient>((ref) {
  return BitToolApiClient();
});

final bitToolApiModuleProvider = Provider<BitToolApiModule>((ref) {
  return BitToolApiModule(ref.watch(bitToolApiClientProvider));
});

// ─── 1. User Profile / Connection Status ──────────────────────────────────────

class BitToolConnectionState {
  final bool isLoading;
  final BitToolUserProfile? profile;
  final String? error;

  const BitToolConnectionState({
    this.isLoading = false,
    this.profile,
    this.error,
  });

  bool get isConnected => profile != null && profile!.email.isNotEmpty;

  BitToolConnectionState copyWith({
    bool? isLoading,
    BitToolUserProfile? profile,
    String? error,
    bool clearError = false,
  }) {
    return BitToolConnectionState(
      isLoading: isLoading ?? this.isLoading,
      profile: profile ?? this.profile,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

class BitToolConnectionNotifier extends StateNotifier<BitToolConnectionState> {
  final UserProfileApiService _service;

  BitToolConnectionNotifier(this._service)
    : super(const BitToolConnectionState());

  Future<void> checkConnection() async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final profile = await _service.getCurrentUser();
      state = BitToolConnectionState(isLoading: false, profile: profile);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}

final bitToolConnectionProvider =
    StateNotifierProvider<BitToolConnectionNotifier, BitToolConnectionState>(
      (ref) => BitToolConnectionNotifier(
        ref.watch(bitToolApiModuleProvider).userProfile,
      ),
    );

// ─── 2. Calculator Sessions & Compare Mode ────────────────────────────────────

class BitToolCalculatorState {
  final bool isLoading;
  final bool isSaving;
  final List<CalculatorSession> sessions;
  final List<CompareSessionModel> compareSessions;
  final String? error;

  const BitToolCalculatorState({
    this.isLoading = false,
    this.isSaving = false,
    this.sessions = const [],
    this.compareSessions = const [],
    this.error,
  });

  BitToolCalculatorState copyWith({
    bool? isLoading,
    bool? isSaving,
    List<CalculatorSession>? sessions,
    List<CompareSessionModel>? compareSessions,
    String? error,
    bool clearError = false,
  }) {
    return BitToolCalculatorState(
      isLoading: isLoading ?? this.isLoading,
      isSaving: isSaving ?? this.isSaving,
      sessions: sessions ?? this.sessions,
      compareSessions: compareSessions ?? this.compareSessions,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

class BitToolCalculatorNotifier extends StateNotifier<BitToolCalculatorState> {
  final CalculatorApiService _service;

  BitToolCalculatorNotifier(this._service)
    : super(const BitToolCalculatorState());

  Future<void> loadSessions() async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      var history = await _service.getHistory();
      if (history.isEmpty) {
        history = await _service.getAllHistory();
      }
      state = state.copyWith(isLoading: false, sessions: history);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<CalculatorSession?> saveTapeSession({
    String title = 'Calculated Log',
    String mode = 'business',
    String currency = 'INR',
    required List<Map<String, dynamic>> items,
  }) async {
    state = state.copyWith(isSaving: true, clearError: true);
    try {
      final created = await _service.createSession(
        title: title,
        mode: mode,
        currency: currency,
        applicationName: 'Cliks Business',
      );
      final savedItems = <CalculatorSessionItem>[];
      for (int i = 0; i < items.length; i++) {
        final row = items[i];
        final item = await _service.addSessionItem(
          sessionId: created.id,
          sequence: i + 1,
          value: (row['value'] as num).toDouble(),
          operator: '${row['operator'] ?? '='}',
          runningTotal: (row['runningTotal'] as num).toDouble(),
          label: row['label']?.toString(),
        );
        savedItems.add(item);
      }
      final hydrated = CalculatorSession(
        id: created.id,
        title: created.title,
        mode: created.mode,
        currency: created.currency,
        applicationName: created.applicationName,
        totalAmount: savedItems.isNotEmpty
            ? savedItems.last.runningTotal
            : created.totalAmount,
        itemCount: savedItems.length,
        items: savedItems,
        createdAt: created.createdAt,
      );
      state = state.copyWith(
        isSaving: false,
        sessions: [hydrated, ...state.sessions],
      );
      return hydrated;
    } catch (e) {
      state = state.copyWith(isSaving: false, error: e.toString());
      return null;
    }
  }

  Future<bool> deleteSession(String id) async {
    try {
      await _service.deleteSession(id);
      state = state.copyWith(
        sessions: state.sessions.where((s) => s.id != id).toList(),
      );
      return true;
    } catch (e) {
      state = state.copyWith(error: e.toString());
      return false;
    }
  }

  Future<bool> clearAllSessions() async {
    try {
      await _service.clearAllSessions();
      state = state.copyWith(sessions: const []);
      return true;
    } catch (e) {
      state = state.copyWith(error: e.toString());
      return false;
    }
  }
}

final bitToolCalculatorProvider =
    StateNotifierProvider<BitToolCalculatorNotifier, BitToolCalculatorState>(
      (ref) => BitToolCalculatorNotifier(
        ref.watch(bitToolApiModuleProvider).calculator,
      ),
    );

// ─── 3. Calendar Events & Reminders ───────────────────────────────────────────

String formatYmd(DateTime d) =>
    '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

class BitToolCalendarState {
  final bool isLoading;
  final DateTime selectedDate;
  final List<BitToolCalendarEvent> monthEvents;
  final List<BitToolCalendarReminder> dayReminders;
  final String? error;

  BitToolCalendarState({
    this.isLoading = false,
    DateTime? selectedDate,
    this.monthEvents = const [],
    this.dayReminders = const [],
    this.error,
  }) : selectedDate = selectedDate ?? DateTime.now();

  BitToolCalendarState copyWith({
    bool? isLoading,
    DateTime? selectedDate,
    List<BitToolCalendarEvent>? monthEvents,
    List<BitToolCalendarReminder>? dayReminders,
    String? error,
    bool clearError = false,
  }) {
    return BitToolCalendarState(
      isLoading: isLoading ?? this.isLoading,
      selectedDate: selectedDate ?? this.selectedDate,
      monthEvents: monthEvents ?? this.monthEvents,
      dayReminders: dayReminders ?? this.dayReminders,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

class BitToolCalendarNotifier extends StateNotifier<BitToolCalendarState> {
  final CalendarApiService _service;

  BitToolCalendarNotifier(this._service) : super(BitToolCalendarState());

  Future<void> loadForMonth(DateTime date) async {
    state = state.copyWith(
      isLoading: true,
      selectedDate: date,
      clearError: true,
    );
    List<BitToolCalendarEvent> events = state.monthEvents;
    List<BitToolCalendarReminder> reminders = state.dayReminders;
    String? err;

    try {
      events = await _service.getMonthEvents(date.year, date.month);
    } catch (e) {
      err = e.toString();
    }

    try {
      reminders = await _service.getReminders(formatYmd(date));
    } catch (e) {
      err = err == null ? e.toString() : '$err | $e';
    }

    state = state.copyWith(
      isLoading: false,
      monthEvents: events,
      dayReminders: reminders,
      error: err,
    );
  }

  Future<bool> createEvent({
    required String title,
    required DateTime date,
    String description = '',
  }) async {
    try {
      final start = DateTime(date.year, date.month, date.day, 9, 0);
      final end = start.add(const Duration(hours: 1));
      final evt = await _service.createEvent(
        title: title,
        startTime: start,
        endTime: end,
        categoryId: 'general',
        description: description,
      );
      state = state.copyWith(monthEvents: [evt, ...state.monthEvents]);
      return true;
    } catch (e) {
      state = state.copyWith(error: e.toString());
      return false;
    }
  }

  Future<bool> createReminder({
    required String title,
    required DateTime date,
    String time = '10:00 AM',
    String description = '',
  }) async {
    try {
      final rem = await _service.createReminder(
        title: title,
        dateYmd: formatYmd(date),
        time: time,
        description: description,
      );
      state = state.copyWith(dayReminders: [rem, ...state.dayReminders]);
      return true;
    } catch (e) {
      state = state.copyWith(error: e.toString());
      return false;
    }
  }

  Future<void> completeReminder(String id) async {
    try {
      final updated = await _service.completeReminder(id);
      state = state.copyWith(
        dayReminders: [
          for (final r in state.dayReminders)
            if (r.id == id) updated else r,
        ],
      );
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }
}

final bitToolCalendarProvider =
    StateNotifierProvider<BitToolCalendarNotifier, BitToolCalendarState>(
      (ref) =>
          BitToolCalendarNotifier(ref.watch(bitToolApiModuleProvider).calendar),
    );

// ─── 4. Contacts ──────────────────────────────────────────────────────────────

class BitToolContactsState {
  final bool isLoading;
  final List<BitToolContact> contacts;
  final String searchQuery;
  final String? error;

  const BitToolContactsState({
    this.isLoading = false,
    this.contacts = const [],
    this.searchQuery = '',
    this.error,
  });

  List<BitToolContact> get filteredContacts {
    final q = searchQuery.trim().toLowerCase();
    if (q.isEmpty) return contacts;
    return contacts.where((c) {
      return c.fullName.toLowerCase().contains(q) ||
          c.email.toLowerCase().contains(q) ||
          c.phone.toLowerCase().contains(q) ||
          c.role.toLowerCase().contains(q) ||
          c.company.toLowerCase().contains(q);
    }).toList();
  }

  BitToolContactsState copyWith({
    bool? isLoading,
    List<BitToolContact>? contacts,
    String? searchQuery,
    String? error,
    bool clearError = false,
  }) {
    return BitToolContactsState(
      isLoading: isLoading ?? this.isLoading,
      contacts: contacts ?? this.contacts,
      searchQuery: searchQuery ?? this.searchQuery,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

class BitToolContactsNotifier extends StateNotifier<BitToolContactsState> {
  final ContactsApiService _service;

  BitToolContactsNotifier(this._service) : super(const BitToolContactsState());

  void setSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }

  Future<void> loadContacts() async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final dedup = <String, BitToolContact>{};
      int offset = 0;
      const limit = 100;
      while (true) {
        final page = await _service.getAll(offset: offset, limit: limit);
        for (final c in page) {
          final key = c.id.isNotEmpty
              ? c.id
              : '${c.email}_${c.fullName}_${dedup.length}';
          dedup[key] = c;
        }
        if (page.length < limit) break;
        offset += limit;
      }
      state = state.copyWith(isLoading: false, contacts: dedup.values.toList());
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<bool> addContact({
    required String firstName,
    String lastName = '',
    String email = '',
    String phone = '',
    String company = '',
    String role = '',
    String? externalId,
  }) async {
    try {
      final created = await _service.addContact(
        firstName: firstName,
        lastName: lastName,
        email: email,
        phone: phone,
        company: company,
        role: role,
        externalId: externalId,
      );
      state = state.copyWith(contacts: [created, ...state.contacts]);
      return true;
    } catch (e) {
      state = state.copyWith(error: e.toString());
      return false;
    }
  }

  Future<bool> updateContact({
    required String id,
    required String firstName,
    String lastName = '',
    String email = '',
    String phone = '',
    String company = 'CLIK BUSINESS',
    String role = '',
  }) async {
    try {
      final full = [
        firstName.trim(),
        lastName.trim(),
      ].where((s) => s.isNotEmpty).join(' ');
      final updated = await _service.updateContact(id, {
        'firstName': firstName.trim(),
        'lastName': lastName.trim(),
        'email': email.trim(),
        'phone': phone.trim(),
        'company': company.trim().isEmpty ? 'CLIK BUSINESS' : company.trim(),
        'role': role.trim(),
        'name': full,
        'phonenumber': phone.trim(),
      });
      state = state.copyWith(
        contacts: [
          for (final c in state.contacts)
            if (c.id == id) updated else c,
        ],
      );
      return true;
    } catch (e) {
      state = state.copyWith(error: e.toString());
      return false;
    }
  }

  Future<void> deleteContact(String id) async {
    try {
      await _service.deleteContact(id);
      state = state.copyWith(
        contacts: state.contacts.where((c) => c.id != id).toList(),
      );
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }
}

final bitToolContactsProvider =
    StateNotifierProvider<BitToolContactsNotifier, BitToolContactsState>(
      (ref) =>
          BitToolContactsNotifier(ref.watch(bitToolApiModuleProvider).contacts),
    );

// ─── 5. Notes ─────────────────────────────────────────────────────────────────

class BitToolNotesState {
  final bool isLoading;
  final List<BitToolNote> notes;
  final String? error;

  const BitToolNotesState({
    this.isLoading = false,
    this.notes = const [],
    this.error,
  });

  BitToolNotesState copyWith({
    bool? isLoading,
    List<BitToolNote>? notes,
    String? error,
    bool clearError = false,
  }) {
    return BitToolNotesState(
      isLoading: isLoading ?? this.isLoading,
      notes: notes ?? this.notes,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

class BitToolNotesNotifier extends StateNotifier<BitToolNotesState> {
  final NotesApiService _service;

  BitToolNotesNotifier(this._service) : super(const BitToolNotesState());

  Future<void> loadNotes() async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final list = await _service.getNotes();
      state = state.copyWith(isLoading: false, notes: list);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<bool> createNote({
    required String title,
    required String content,
    String color = '#FEF3C7',
    bool isPinned = false,
  }) async {
    try {
      final created = await _service.createNote(
        title: title,
        content: content,
        color: color,
        isPinned: isPinned,
      );
      state = state.copyWith(notes: [created, ...state.notes]);
      return true;
    } catch (e) {
      state = state.copyWith(error: e.toString());
      return false;
    }
  }

  Future<bool> updateNote({
    required String id,
    required String title,
    required String content,
    String? color,
    bool? isPinned,
  }) async {
    try {
      final updated = await _service.updateNote(
        id: id,
        title: title,
        content: content,
        color: color,
        isPinned: isPinned,
      );
      state = state.copyWith(
        notes: [
          for (final n in state.notes)
            if (n.id == id) updated else n,
        ],
      );
      return true;
    } catch (e) {
      state = state.copyWith(error: e.toString());
      return false;
    }
  }

  Future<void> deleteNote(String id) async {
    try {
      await _service.deleteNote(id);
      state = state.copyWith(
        notes: state.notes.where((n) => n.id != id).toList(),
      );
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }
}

final bitToolNotesProvider =
    StateNotifierProvider<BitToolNotesNotifier, BitToolNotesState>(
      (ref) => BitToolNotesNotifier(ref.watch(bitToolApiModuleProvider).notes),
    );

// ─── 6. Weather (7 Preset Cities + Offline Fallback) ──────────────────────────

class WeatherCityPreset {
  final String name;
  final double lat;
  final double lon;

  const WeatherCityPreset(this.name, this.lat, this.lon);
}

const List<WeatherCityPreset> bitToolWeatherCities = [
  WeatherCityPreset('Tiruvallur', 13.1439, 79.9079),
  WeatherCityPreset('Chennai', 13.0827, 80.2707),
  WeatherCityPreset('Bengaluru', 12.9716, 77.5946),
  WeatherCityPreset('Mumbai', 19.0760, 72.8777),
  WeatherCityPreset('Delhi', 28.6139, 77.2090),
  WeatherCityPreset('London', 51.5072, -0.1276),
  WeatherCityPreset('New York', 40.7128, -74.0060),
];

class BitToolCityWeatherState {
  final bool isLoading;
  final String selectedCity;
  final WeatherForecastModel? forecast;
  final String? error;

  const BitToolCityWeatherState({
    this.isLoading = false,
    this.selectedCity = 'Tiruvallur',
    this.forecast,
    this.error,
  });

  BitToolCityWeatherState copyWith({
    bool? isLoading,
    String? selectedCity,
    WeatherForecastModel? forecast,
    bool clearForecast = false,
    String? error,
    bool clearError = false,
  }) {
    return BitToolCityWeatherState(
      isLoading: isLoading ?? this.isLoading,
      selectedCity: selectedCity ?? this.selectedCity,
      forecast: clearForecast ? null : (forecast ?? this.forecast),
      error: clearError ? null : (error ?? this.error),
    );
  }
}

class BitToolCityWeatherNotifier
    extends StateNotifier<BitToolCityWeatherState> {
  final WeatherApiService _service;

  BitToolCityWeatherNotifier(this._service)
    : super(const BitToolCityWeatherState());

  Future<void> loadCity(String cityName) async {
    final preset = bitToolWeatherCities.firstWhere(
      (c) => c.name == cityName,
      orElse: () => bitToolWeatherCities.first,
    );
    state = state.copyWith(
      isLoading: true,
      selectedCity: preset.name,
      clearError: true,
    );
    try {
      final forecast = await _service.getForecast(
        cityName: preset.name,
        latitude: preset.lat,
        longitude: preset.lon,
      );
      state = state.copyWith(isLoading: false, forecast: forecast);
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        clearForecast: true,
        error: e.toString(),
      );
    }
  }
}

final bitToolCityWeatherProvider =
    StateNotifierProvider<BitToolCityWeatherNotifier, BitToolCityWeatherState>(
      (ref) => BitToolCityWeatherNotifier(
        ref.watch(bitToolApiModuleProvider).weather,
      ),
    );

// ─── 7. Module Notifications & Currency Rate Providers ────────────────────────

class BitToolNotificationsNotifier
    extends StateNotifier<List<BitToolNotification>> {
  final NotificationsApiService _service;

  BitToolNotificationsNotifier(this._service) : super(const []);

  Future<void> load() async {
    try {
      state = await _service.getNotifications();
    } catch (_) {}
  }

  Future<void> markRead(String id) async {
    await _service.markRead(id);
    state = [
      for (final n in state)
        if (n.id == id) n.copyWith(isRead: true) else n,
    ];
  }

  Future<void> markAllRead() async {
    await _service.markAllRead();
    state = [for (final n in state) n.copyWith(isRead: true)];
  }
}

final bitToolNotificationsProvider =
    StateNotifierProvider<
      BitToolNotificationsNotifier,
      List<BitToolNotification>
    >(
      (ref) => BitToolNotificationsNotifier(
        ref.watch(bitToolApiModuleProvider).notifications,
      ),
    );

final bitToolCurrencyRateProvider = FutureProvider<double>((ref) async {
  final snap = await ref
      .watch(bitToolApiModuleProvider)
      .currency
      .getRate(base: 'USD', quote: 'INR');
  return snap.rate;
});
