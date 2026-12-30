import 'package:flutter/foundation.dart';

DateTime? _parseDateTime(dynamic v) {
  if (v == null) return null;
  if (v is DateTime) return v;
  try {
    return DateTime.parse(v.toString());
  } catch (_) {
    return null;
  }
}

/// Category tag for calendar events.
@immutable
class CalendarCategory {
  final String id;
  final String name;
  final String color;
  final String? userEmail;
  final String applicationName;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const CalendarCategory({
    required this.id,
    required this.name,
    this.color = '#3B82F6',
    this.userEmail,
    this.applicationName = 'Bit Tool',
    this.createdAt,
    this.updatedAt,
  });

  factory CalendarCategory.fromJson(Map<String, dynamic> json) {
    return CalendarCategory(
      id: (json['id'] ?? json['_id'] ?? '').toString(),
      name: json['name']?.toString() ?? '',
      color: json['color']?.toString() ?? '#3B82F6',
      userEmail: json['userEmail']?.toString(),
      applicationName: json['applicationName']?.toString() ?? 'Bit Tool',
      createdAt: _parseDateTime(json['createdAt']),
      updatedAt: _parseDateTime(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'color': color,
    if (userEmail != null) 'userEmail': userEmail,
    'applicationName': applicationName,
    if (createdAt != null) 'createdAt': createdAt!.toIso8601String(),
    if (updatedAt != null) 'updatedAt': updatedAt!.toIso8601String(),
  };
}

/// Calendar event model.
@immutable
class CalendarEvent {
  final String id;
  final String title;
  final String description;
  final DateTime startTime;
  final DateTime endTime;
  final String? date;
  final String categoryId;
  final String? userEmail;
  final String applicationName;
  final String? location;
  final CalendarCategory? category;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const CalendarEvent({
    required this.id,
    required this.title,
    this.description = '',
    required this.startTime,
    required this.endTime,
    this.date,
    required this.categoryId,
    this.userEmail,
    this.applicationName = 'Bit Tool',
    this.location,
    this.category,
    this.createdAt,
    this.updatedAt,
  });

  factory CalendarEvent.fromJson(Map<String, dynamic> json) {
    final start = _parseDateTime(json['startTime'] ?? json['start']) ??
        DateTime.now();
    final end = _parseDateTime(json['endTime'] ?? json['end']) ??
        start.add(const Duration(hours: 1));

    CalendarCategory? cat;
    if (json['category'] is Map<String, dynamic>) {
      cat = CalendarCategory.fromJson(json['category'] as Map<String, dynamic>);
    }

    return CalendarEvent(
      id: (json['id'] ?? json['_id'] ?? '').toString(),
      title: json['title']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      startTime: start,
      endTime: end,
      date: json['date']?.toString(),
      categoryId: (json['categoryId'] ?? json['category_id'] ?? '').toString(),
      userEmail: json['userEmail']?.toString(),
      applicationName: json['applicationName']?.toString() ?? 'Bit Tool',
      location: json['location']?.toString(),
      category: cat,
      createdAt: _parseDateTime(json['createdAt']),
      updatedAt: _parseDateTime(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'startTime': startTime.toIso8601String(),
    'endTime': endTime.toIso8601String(),
    if (date != null) 'date': date,
    'categoryId': categoryId,
    if (userEmail != null) 'userEmail': userEmail,
    'applicationName': applicationName,
    if (location != null) 'location': location,
    if (createdAt != null) 'createdAt': createdAt!.toIso8601String(),
    if (updatedAt != null) 'updatedAt': updatedAt!.toIso8601String(),
  };
}

/// Reminder model linked to a specific date.
@immutable
class CalendarReminder {
  final String id;
  final String title;
  final String date;
  final String time;
  final String description;
  final bool isCompleted;
  final String repeatType;
  final String status;
  final String? notificationEmail;
  final String? notificationType;
  final String? notificationId;
  final DateTime? notificationScheduledAt;
  final String? notificationStatus;
  final String? userEmail;
  final String applicationName;
  final String? categoryId;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final DateTime? deletedAt;

  const CalendarReminder({
    required this.id,
    required this.title,
    required this.date,
    required this.time,
    this.description = '',
    this.isCompleted = false,
    this.repeatType = 'none',
    this.status = 'pending',
    this.notificationEmail,
    this.notificationType,
    this.notificationId,
    this.notificationScheduledAt,
    this.notificationStatus,
    this.userEmail,
    this.applicationName = 'Bit Tool',
    this.categoryId,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  /// Parses [date] into local [DateTime] when possible (handling UTC ISO strings).
  DateTime? get localDate {
    final parsed = _parseDateTime(date);
    if (parsed == null) return null;
    return parsed.isUtc ? parsed.toLocal() : parsed;
  }

  CalendarReminder copyWith({
    String? id,
    String? title,
    String? date,
    String? time,
    String? description,
    bool? isCompleted,
    String? repeatType,
    String? status,
    String? notificationEmail,
    String? notificationType,
    String? notificationId,
    DateTime? notificationScheduledAt,
    String? notificationStatus,
    String? userEmail,
    String? applicationName,
    String? categoryId,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
  }) {
    return CalendarReminder(
      id: id ?? this.id,
      title: title ?? this.title,
      date: date ?? this.date,
      time: time ?? this.time,
      description: description ?? this.description,
      isCompleted: isCompleted ?? this.isCompleted,
      repeatType: repeatType ?? this.repeatType,
      status: status ?? this.status,
      notificationEmail: notificationEmail ?? this.notificationEmail,
      notificationType: notificationType ?? this.notificationType,
      notificationId: notificationId ?? this.notificationId,
      notificationScheduledAt:
          notificationScheduledAt ?? this.notificationScheduledAt,
      notificationStatus: notificationStatus ?? this.notificationStatus,
      userEmail: userEmail ?? this.userEmail,
      applicationName: applicationName ?? this.applicationName,
      categoryId: categoryId ?? this.categoryId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
    );
  }

  factory CalendarReminder.fromJson(Map<String, dynamic> json) {
    final rawStatus = json['status']?.toString() ?? 'pending';
    return CalendarReminder(
      id: (json['id'] ?? json['_id'] ?? '').toString(),
      title: json['title']?.toString() ?? '',
      date: json['date']?.toString() ?? '',
      time: json['time']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      isCompleted: json['isCompleted'] == true ||
          json['completed'] == true ||
          rawStatus == 'completed',
      repeatType: json['repeatType']?.toString() ?? 'none',
      status: rawStatus,
      notificationEmail: json['notificationEmail']?.toString(),
      notificationType: json['notificationType']?.toString(),
      notificationId: json['notificationId']?.toString(),
      notificationScheduledAt: _parseDateTime(json['notificationScheduledAt']),
      notificationStatus: json['notificationStatus']?.toString(),
      userEmail: json['userEmail']?.toString(),
      applicationName: json['applicationName']?.toString() ?? 'Bit Tool',
      categoryId: json['categoryId']?.toString(),
      createdAt: _parseDateTime(json['createdAt']),
      updatedAt: _parseDateTime(json['updatedAt']),
      deletedAt: _parseDateTime(json['deletedAt']),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'date': date,
    'time': time,
    'description': description,
    'isCompleted': isCompleted,
    'repeatType': repeatType,
    'status': status,
    if (notificationEmail != null) 'notificationEmail': notificationEmail,
    if (notificationType != null) 'notificationType': notificationType,
    if (notificationId != null) 'notificationId': notificationId,
    if (notificationScheduledAt != null)
      'notificationScheduledAt': notificationScheduledAt!.toIso8601String(),
    if (notificationStatus != null) 'notificationStatus': notificationStatus,
    if (userEmail != null) 'userEmail': userEmail,
    'applicationName': applicationName,
    if (categoryId != null) 'categoryId': categoryId,
    if (createdAt != null) 'createdAt': createdAt!.toIso8601String(),
    if (updatedAt != null) 'updatedAt': updatedAt!.toIso8601String(),
    if (deletedAt != null) 'deletedAt': deletedAt!.toIso8601String(),
  };
}

/// Date-linked note model for Calendar.
@immutable
class CalendarDateNote {
  final String id;
  final String title;
  final String date;
  final String content;
  final String? userEmail;
  final String applicationName;
  final String? categoryId;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final DateTime? deletedAt;

  const CalendarDateNote({
    required this.id,
    required this.title,
    required this.date,
    required this.content,
    this.userEmail,
    this.applicationName = 'Bit Tool',
    this.categoryId,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  /// Parses [date] into local [DateTime] when possible (handling UTC ISO strings).
  DateTime? get localDate {
    final parsed = _parseDateTime(date);
    if (parsed == null) return null;
    return parsed.isUtc ? parsed.toLocal() : parsed;
  }

  CalendarDateNote copyWith({
    String? id,
    String? title,
    String? date,
    String? content,
    String? userEmail,
    String? applicationName,
    String? categoryId,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
  }) {
    return CalendarDateNote(
      id: id ?? this.id,
      title: title ?? this.title,
      date: date ?? this.date,
      content: content ?? this.content,
      userEmail: userEmail ?? this.userEmail,
      applicationName: applicationName ?? this.applicationName,
      categoryId: categoryId ?? this.categoryId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
    );
  }

  factory CalendarDateNote.fromJson(Map<String, dynamic> json) {
    return CalendarDateNote(
      id: (json['id'] ?? json['_id'] ?? '').toString(),
      title: json['title']?.toString() ?? '',
      date: json['date']?.toString() ?? '',
      content: json['content']?.toString() ?? '',
      userEmail: json['userEmail']?.toString(),
      applicationName: json['applicationName']?.toString() ?? 'Bit Tool',
      categoryId: json['categoryId']?.toString(),
      createdAt: _parseDateTime(json['createdAt']),
      updatedAt: _parseDateTime(json['updatedAt']),
      deletedAt: _parseDateTime(json['deletedAt']),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'date': date,
    'content': content,
    if (userEmail != null) 'userEmail': userEmail,
    'applicationName': applicationName,
    if (categoryId != null) 'categoryId': categoryId,
    if (createdAt != null) 'createdAt': createdAt!.toIso8601String(),
    if (updatedAt != null) 'updatedAt': updatedAt!.toIso8601String(),
    if (deletedAt != null) 'deletedAt': deletedAt!.toIso8601String(),
  };
}

/// Global search results across events, reminders, and date notes.
@immutable
class CalendarSearchResult {
  final List<CalendarEvent> events;
  final List<CalendarReminder> reminders;
  final List<CalendarDateNote> notes;

  const CalendarSearchResult({
    this.events = const [],
    this.reminders = const [],
    this.notes = const [],
  });

  factory CalendarSearchResult.fromJson(Map<String, dynamic> json) {
    List<T> parseList<T>(dynamic raw, T Function(Map<String, dynamic>) fromJson) {
      if (raw is List) {
        return raw
            .whereType<Map>()
            .map((item) => fromJson(Map<String, dynamic>.from(item)))
            .toList();
      }
      return const [];
    }

    return CalendarSearchResult(
      events: parseList(json['events'], CalendarEvent.fromJson),
      reminders: parseList(json['reminders'], CalendarReminder.fromJson)
          .where((r) => r.deletedAt == null)
          .toList(),
      notes: parseList(json['notes'] ?? json['dateNotes'], CalendarDateNote.fromJson)
          .where((n) => n.deletedAt == null)
          .toList(),
    );
  }
}

