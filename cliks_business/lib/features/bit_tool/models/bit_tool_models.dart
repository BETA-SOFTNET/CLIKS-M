double _asDouble(dynamic v, [double fallback = 0.0]) {
  if (v is num) return v.toDouble();
  if (v is String) return double.tryParse(v.trim()) ?? fallback;
  return fallback;
}

double? _asNullableDouble(dynamic v) {
  if (v is num) return v.toDouble();
  if (v is String) return double.tryParse(v.trim());
  return null;
}

int _asInt(dynamic v, [int fallback = 0]) {
  if (v is int) return v;
  if (v is num) return v.toInt();
  if (v is String) {
    return int.tryParse(v.trim()) ??
        double.tryParse(v.trim())?.toInt() ??
        fallback;
  }
  return fallback;
}

class BitToolUserProfile {
  final String id;
  final String email;
  final String firstName;
  final String lastName;
  final String fullName;
  final String? profilePictureUrl;
  final String role;
  final String accountType;
  final String? organizationName;

  const BitToolUserProfile({
    required this.id,
    required this.email,
    this.firstName = '',
    this.lastName = '',
    this.fullName = '',
    this.profilePictureUrl,
    this.role = '',
    this.accountType = '',
    this.organizationName,
  });

  factory BitToolUserProfile.fromJson(Map<String, dynamic> json) {
    final org = json['organization'];
    return BitToolUserProfile(
      id: '${json['id'] ?? json['_id'] ?? json['contactId'] ?? ''}',
      email: '${json['email'] ?? ''}'.replaceAll('<', '').replaceAll('>', ''),
      firstName: '${json['firstName'] ?? ''}',
      lastName: '${json['lastName'] ?? ''}',
      fullName: '${json['fullName'] ?? ''}',
      profilePictureUrl: json['profilePictureUrl']?.toString(),
      role: '${json['role'] ?? ''}',
      accountType: '${json['accountType'] ?? ''}',
      organizationName: org is Map<String, dynamic>
          ? org['name']?.toString()
          : null,
    );
  }
}

class CalculatorSessionItem {
  final String id;
  final String sessionId;
  final int sequence;
  final double value;
  final String operator;
  final double runningTotal;
  final String? label;

  const CalculatorSessionItem({
    required this.id,
    required this.sessionId,
    required this.sequence,
    required this.value,
    required this.operator,
    required this.runningTotal,
    this.label,
  });

  factory CalculatorSessionItem.fromJson(Map<String, dynamic> json) {
    return CalculatorSessionItem(
      id: '${json['id'] ?? json['_id'] ?? json['contactId'] ?? ''}',
      sessionId: '${json['sessionId'] ?? ''}',
      sequence: _asInt(json['sequence']),
      value: _asDouble(json['value']),
      operator: '${json['operator'] ?? '='}',
      runningTotal: _asDouble(json['runningTotal']),
      label: json['label']?.toString(),
    );
  }
}

class CalculatorSession {
  final String id;
  final String title;
  final String mode;
  final String currency;
  final String applicationName;
  final double totalAmount;
  final int itemCount;
  final List<CalculatorSessionItem> items;
  final DateTime createdAt;

  const CalculatorSession({
    required this.id,
    required this.title,
    required this.mode,
    required this.currency,
    required this.applicationName,
    required this.totalAmount,
    required this.itemCount,
    required this.items,
    required this.createdAt,
  });

  factory CalculatorSession.fromJson(Map<String, dynamic> json) {
    final rawItems = (json['items'] as List?) ?? const [];
    final items = rawItems
        .whereType<Map<String, dynamic>>()
        .map(CalculatorSessionItem.fromJson)
        .toList();
    return CalculatorSession(
      id: '${json['id'] ?? json['_id'] ?? json['contactId'] ?? ''}',
      title: '${json['title'] ?? 'Calculated Log'}',
      mode: '${json['mode'] ?? 'business'}',
      currency: '${json['currency'] ?? 'INR'}',
      applicationName: '${json['applicationName'] ?? 'Cliks Business'}',
      totalAmount:
          _asNullableDouble(json['totalAmount']) ??
          (items.isNotEmpty ? items.last.runningTotal : 0.0),
      itemCount: _asInt(json['itemCount'], items.length),
      items: items,
      createdAt:
          DateTime.tryParse('${json['createdAt'] ?? ''}') ?? DateTime.now(),
    );
  }
}

class CompareSessionItemModel {
  final String id;
  final String sessionId;
  final String description;
  final double valueA;
  final double valueB;
  final double qtyA;
  final double qtyB;
  final double discountA;
  final double discountB;
  final int sequence;

  const CompareSessionItemModel({
    required this.id,
    required this.sessionId,
    required this.description,
    required this.valueA,
    required this.valueB,
    this.qtyA = 1.0,
    this.qtyB = 1.0,
    this.discountA = 0.0,
    this.discountB = 0.0,
    this.sequence = 1,
  });

  factory CompareSessionItemModel.fromJson(Map<String, dynamic> json) {
    return CompareSessionItemModel(
      id: '${json['id'] ?? json['_id'] ?? json['contactId'] ?? ''}',
      sessionId: '${json['sessionId'] ?? ''}',
      description: '${json['description'] ?? ''}',
      valueA: _asDouble(json['valueA']),
      valueB: _asDouble(json['valueB']),
      qtyA: _asDouble(json['qtyA'], 1.0),
      qtyB: _asDouble(json['qtyB'], 1.0),
      discountA: _asDouble(json['discountA']),
      discountB: _asDouble(json['discountB']),
      sequence: _asInt(json['sequence'], 1),
    );
  }
}

class CompareSessionModel {
  final String id;
  final String title;
  final String mode;
  final String currency;
  final List<CompareSessionItemModel> items;

  const CompareSessionModel({
    required this.id,
    required this.title,
    this.mode = 'compare',
    this.currency = 'INR',
    this.items = const [],
  });

  factory CompareSessionModel.fromJson(Map<String, dynamic> json) {
    final raw = (json['items'] as List?) ?? const [];
    return CompareSessionModel(
      id: '${json['id'] ?? json['_id'] ?? json['contactId'] ?? ''}',
      title: '${json['title'] ?? 'Vendor Quote'}',
      mode: '${json['mode'] ?? 'compare'}',
      currency: '${json['currency'] ?? 'INR'}',
      items: raw
          .whereType<Map<String, dynamic>>()
          .map(CompareSessionItemModel.fromJson)
          .toList(),
    );
  }
}

class BitToolCalendarEvent {
  final String id;
  final String title;
  final String description;
  final DateTime startTime;
  final DateTime endTime;
  final String date;
  final String categoryId;
  final String location;

  const BitToolCalendarEvent({
    required this.id,
    required this.title,
    this.description = '',
    required this.startTime,
    required this.endTime,
    this.date = '',
    this.categoryId = 'general',
    this.location = '',
  });

  factory BitToolCalendarEvent.fromJson(Map<String, dynamic> json) {
    final start =
        DateTime.tryParse('${json['startTime'] ?? ''}') ?? DateTime.now();
    final end =
        DateTime.tryParse('${json['endTime'] ?? ''}') ??
        start.add(const Duration(hours: 1));
    final rawDate = '${json['date'] ?? ''}'.trim();
    final fallbackDate =
        '${start.year}-${start.month.toString().padLeft(2, '0')}-${start.day.toString().padLeft(2, '0')}';
    return BitToolCalendarEvent(
      id: '${json['id'] ?? json['_id'] ?? json['contactId'] ?? ''}',
      title: '${json['title'] ?? ''}',
      description: '${json['description'] ?? ''}',
      startTime: start,
      endTime: end,
      date: rawDate.isNotEmpty ? rawDate : fallbackDate,
      categoryId: '${json['categoryId'] ?? 'general'}',
      location: '${json['location'] ?? ''}',
    );
  }
}

class BitToolCalendarReminder {
  final String id;
  final String title;
  final String date;
  final String time;
  final String description;
  final bool isCompleted;

  const BitToolCalendarReminder({
    required this.id,
    required this.title,
    required this.date,
    this.time = '10:00 AM',
    this.description = '',
    this.isCompleted = false,
  });

  BitToolCalendarReminder copyWith({bool? isCompleted}) {
    return BitToolCalendarReminder(
      id: id,
      title: title,
      date: date,
      time: time,
      description: description,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  factory BitToolCalendarReminder.fromJson(Map<String, dynamic> json) {
    return BitToolCalendarReminder(
      id: '${json['id'] ?? json['_id'] ?? json['contactId'] ?? ''}',
      title: '${json['title'] ?? ''}',
      date: '${json['date'] ?? ''}',
      time: '${json['time'] ?? '10:00 AM'}',
      description: '${json['description'] ?? ''}',
      isCompleted: json['isCompleted'] == true,
    );
  }
}

class BitToolCalendarCategory {
  final String id;
  final String name;
  final String color;

  const BitToolCalendarCategory({
    required this.id,
    required this.name,
    required this.color,
  });

  factory BitToolCalendarCategory.fromJson(Map<String, dynamic> json) {
    return BitToolCalendarCategory(
      id: '${json['id'] ?? json['_id'] ?? json['contactId'] ?? ''}',
      name: '${json['name'] ?? ''}',
      color: '${json['color'] ?? '#059669'}',
    );
  }
}

class BitToolCalendarDateNote {
  final String id;
  final String title;
  final String date;
  final String content;

  const BitToolCalendarDateNote({
    required this.id,
    required this.title,
    required this.date,
    required this.content,
  });

  factory BitToolCalendarDateNote.fromJson(Map<String, dynamic> json) {
    return BitToolCalendarDateNote(
      id: '${json['id'] ?? json['_id'] ?? json['contactId'] ?? ''}',
      title: '${json['title'] ?? ''}',
      date: '${json['date'] ?? ''}',
      content: '${json['content'] ?? ''}',
    );
  }
}

class BitToolContact {
  final String id;
  final String firstName;
  final String lastName;
  final String email;
  final String phone;
  final String company;
  final String role;
  final String notes;
  final bool isFavorite;
  final String externalId;
  final String userEmail;
  final String applicationName;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final DateTime? deletedAt;

  const BitToolContact({
    required this.id,
    required this.firstName,
    this.lastName = '',
    this.email = '',
    this.phone = '',
    this.company = 'CLIK BUSINESS',
    this.role = '',
    this.notes = '',
    this.isFavorite = false,
    this.externalId = '',
    this.userEmail = '',
    this.applicationName = 'Cliks',
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  String get fullName =>
      [firstName.trim(), lastName.trim()].where((s) => s.isNotEmpty).join(' ');

  factory BitToolContact.fromJson(Map<String, dynamic> json) {
    final rawName = '${json['name'] ?? ''}'.trim();
    var fName = '${json['firstName'] ?? ''}'.trim();
    var lName = '${json['lastName'] ?? ''}'.trim();
    if (fName.isEmpty && rawName.isNotEmpty) {
      final parts = rawName.split(RegExp(r'\s+'));
      fName = parts.first;
      if (parts.length > 1) lName = parts.sublist(1).join(' ');
    }
    final cleanEmail = '${json['email'] ?? ''}'
        .replaceAll('<', '')
        .replaceAll('>', '')
        .trim();
    return BitToolContact(
      id: '${json['id'] ?? json['_id'] ?? json['contactId'] ?? ''}',
      firstName: fName,
      lastName: lName,
      email: cleanEmail,
      phone: '${json['phone'] ?? json['phonenumber'] ?? ''}',
      company: '${json['company'] ?? 'CLIK BUSINESS'}',
      role: '${json['role'] ?? ''}',
      notes: '${json['notes'] ?? ''}',
      isFavorite: json['isFavorite'] == true,
      externalId: '${json['externalId'] ?? ''}',
      userEmail: '${json['userEmail'] ?? ''}',
      applicationName: '${json['applicationName'] ?? 'Cliks'}',
      createdAt: DateTime.tryParse('${json['createdAt'] ?? ''}'),
      updatedAt: DateTime.tryParse('${json['updatedAt'] ?? ''}'),
      deletedAt: json['deletedAt'] == null
          ? null
          : DateTime.tryParse('${json['deletedAt']}'),
    );
  }
}

class BitToolNote {
  final String id;
  final String userEmail;
  final String applicationName;
  final String title;
  final String content;
  final bool isPinned;
  final String color;
  final bool isArchived;
  final DateTime createdAt;
  final DateTime updatedAt;

  const BitToolNote({
    required this.id,
    this.userEmail = '',
    this.applicationName = 'Cliks Business',
    required this.title,
    required this.content,
    this.isPinned = false,
    this.color = '#FEF3C7',
    this.isArchived = false,
    required this.createdAt,
    required this.updatedAt,
  });

  factory BitToolNote.fromJson(Map<String, dynamic> json) {
    final created =
        DateTime.tryParse('${json['createdAt'] ?? ''}') ?? DateTime.now();
    final updated = DateTime.tryParse('${json['updatedAt'] ?? ''}') ?? created;
    return BitToolNote(
      id: '${json['id'] ?? json['_id'] ?? json['contactId'] ?? ''}',
      userEmail: '${json['userEmail'] ?? ''}'
          .replaceAll('<', '')
          .replaceAll('>', ''),
      applicationName: '${json['applicationName'] ?? 'Cliks Business'}',
      title: '${json['title'] ?? ''}',
      content: '${json['content'] ?? ''}',
      isPinned: json['isPinned'] == true,
      color: '${json['color'] ?? '#FEF3C7'}',
      isArchived: json['isArchived'] == true,
      createdAt: created,
      updatedAt: updated,
    );
  }
}

class DailyWeatherItem {
  final String date;
  final int weatherCode;
  final double maxTemp;
  final double minTemp;

  const DailyWeatherItem({
    required this.date,
    required this.weatherCode,
    required this.maxTemp,
    required this.minTemp,
  });
}

class WeatherForecastModel {
  final String cityName;
  final double latitude;
  final double longitude;
  final String timezone;
  final double currentTemp;
  final bool isDay;
  final int weatherCode;
  final double humidity;
  final double windSpeed;
  final List<DailyWeatherItem> daily;
  final bool isFallback;

  const WeatherForecastModel({
    required this.cityName,
    required this.latitude,
    required this.longitude,
    required this.timezone,
    required this.currentTemp,
    required this.isDay,
    required this.weatherCode,
    required this.humidity,
    required this.windSpeed,
    required this.daily,
    this.isFallback = false,
  });

  factory WeatherForecastModel.fromOpenMeteo({
    required String cityName,
    required Map<String, dynamic> json,
  }) {
    final current = (json['current'] as Map<String, dynamic>?) ?? const {};
    final daily = (json['daily'] as Map<String, dynamic>?) ?? const {};
    final times = (daily['time'] as List?) ?? const [];
    final codes = (daily['weathercode'] as List?) ?? const [];
    final maxs = (daily['temperature_2m_max'] as List?) ?? const [];
    final mins = (daily['temperature_2m_min'] as List?) ?? const [];

    final dailyList = <DailyWeatherItem>[];
    for (int i = 0; i < times.length; i++) {
      dailyList.add(
        DailyWeatherItem(
          date: '${times[i]}',
          weatherCode: i < codes.length ? _asInt(codes[i]) : 0,
          maxTemp: i < maxs.length ? _asDouble(maxs[i]) : 0.0,
          minTemp: i < mins.length ? _asDouble(mins[i]) : 0.0,
        ),
      );
    }

    return WeatherForecastModel(
      cityName: cityName,
      latitude: _asDouble(json['latitude']),
      longitude: _asDouble(json['longitude']),
      timezone: '${json['timezone'] ?? 'UTC'}',
      currentTemp: _asDouble(current['temperature_2m'], 28.0),
      isDay: _asInt(current['is_day'], 1) != 0,
      weatherCode: _asInt(current['weathercode'] ?? current['weather_code']),
      humidity: _asDouble(current['relative_humidity_2m'], 60.0),
      windSpeed: _asDouble(current['wind_speed_10m'], 5.0),
      daily: dailyList,
      isFallback: false,
    );
  }
}

class BitToolNotification {
  final String id;
  final String title;
  final String message;
  final bool isRead;
  final String type;
  final DateTime createdAt;

  const BitToolNotification({
    required this.id,
    required this.title,
    required this.message,
    required this.isRead,
    required this.type,
    required this.createdAt,
  });

  BitToolNotification copyWith({bool? isRead}) {
    return BitToolNotification(
      id: id,
      title: title,
      message: message,
      isRead: isRead ?? this.isRead,
      type: type,
      createdAt: createdAt,
    );
  }

  factory BitToolNotification.fromJson(Map<String, dynamic> json) {
    return BitToolNotification(
      id: '${json['id'] ?? json['_id'] ?? json['contactId'] ?? ''}',
      title: '${json['title'] ?? ''}',
      message: '${json['message'] ?? ''}',
      isRead: json['isRead'] == true,
      type: '${json['type'] ?? 'general'}',
      createdAt:
          DateTime.tryParse('${json['createdAt'] ?? ''}') ?? DateTime.now(),
    );
  }
}

class CurrencyRateSnapshot {
  final String base;
  final String quote;
  final double rate;
  final String date;
  final DateTime fetchedAt;

  const CurrencyRateSnapshot({
    required this.base,
    required this.quote,
    required this.rate,
    required this.date,
    required this.fetchedAt,
  });
}
