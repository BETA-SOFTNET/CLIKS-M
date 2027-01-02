import 'package:flutter/foundation.dart';

@immutable
class IncomeAccountOption {
  final String id;
  final String name;
  final double? balance;

  const IncomeAccountOption({
    required this.id,
    required this.name,
    this.balance,
  });

  factory IncomeAccountOption.fromJson(Map<String, dynamic> json) {
    final rawId = json['id'] ?? json['_id'] ?? json['account_id'];
    final id = rawId?.toString().trim() ?? '';
    if (id.isEmpty) {
      throw const FormatException('Account entry is missing an id.');
    }
    final rawName =
        json['name'] ?? json['account_name'] ?? json['title'] ?? 'Account $id';
    final name = rawName.toString().trim();
    final rawBalance = json['balance']?.toString().replaceAll(RegExp(r'[₹,\s]'), '').trim() ?? '';
    final balance = double.tryParse(rawBalance);
    return IncomeAccountOption(
      id: id,
      name: name.isEmpty ? 'Account $id' : name,
      balance: balance != null && balance.isFinite ? balance : null,
    );
  }
}

@immutable
class IncomeApiEntry {
  final String id;
  final String source;
  final double amount;
  final DateTime date;
  final String? accountId;
  final String? notes;
  final String category;
  final String paymentMode;
  final String incomeType;
  final bool isRecurring;
  final String? schedule;
  final String? frequency;
  final String? time;
  final String originEndpoint;

  const IncomeApiEntry({
    required this.id,
    required this.source,
    required this.amount,
    required this.date,
    this.accountId,
    this.notes,
    this.category = 'Other Income',
    this.paymentMode = 'Bank Transfer',
    this.incomeType = 'income',
    this.isRecurring = false,
    this.schedule,
    this.frequency,
    this.time,
    this.originEndpoint = 'income',
  });

  static final RegExp _prefixPattern = RegExp(
    r'^\s*\[(?:add|additional|fixed)\]\s*',
    caseSensitive: false,
  );

  /// Display-friendly source with `[Add]`, `[Additional]`, or `[Fixed]`
  /// prefixes stripped without mutating the underlying backend [source].
  String get displaySource {
    final cleaned = source.replaceFirst(_prefixPattern, '').trim();
    return cleaned.isEmpty ? source.trim() : cleaned;
  }

  /// Preserves transaction `schedule` when available, otherwise falls back to
  /// income `frequency` without overwriting the underlying fields.
  String? get displaySchedule {
    final s = schedule?.trim();
    if (s != null && s.isNotEmpty) return s;
    final f = frequency?.trim();
    if (f != null && f.isNotEmpty) return f;
    return null;
  }

  IncomeApiEntry copyWith({
    String? paymentMode,
    String? incomeType,
    bool? isRecurring,
    String? schedule,
    String? frequency,
    String? time,
  }) {
    return IncomeApiEntry(
      id: id,
      source: source,
      amount: amount,
      date: date,
      accountId: accountId,
      notes: notes,
      category: category,
      paymentMode: paymentMode ?? this.paymentMode,
      incomeType: incomeType ?? this.incomeType,
      isRecurring: isRecurring ?? this.isRecurring,
      schedule: schedule ?? this.schedule,
      frequency: frequency ?? this.frequency,
      time: time ?? this.time,
      originEndpoint: originEndpoint,
    );
  }

  static double? _parseAmount(Map<String, dynamic> json) {
    final rawAmount = json['amount'];
    if (rawAmount is num) {
      return rawAmount.toDouble();
    }
    if (rawAmount is String) {
      final cleaned = rawAmount
          .trim()
          .replaceAll(',', '')
          .replaceAll('₹', '')
          .trim();
      return double.tryParse(cleaned);
    }
    final rawPaise = json['amount_paise'] ?? json['amountInPaise'];
    if (rawPaise is num) {
      return rawPaise.toDouble() / 100.0;
    }
    if (rawPaise is String) {
      final parsed = double.tryParse(rawPaise.trim().replaceAll(',', ''));
      return parsed != null ? parsed / 100.0 : null;
    }
    return null;
  }

  factory IncomeApiEntry.fromJson(
    Map<String, dynamic> json, {
    String originEndpoint = 'income',
  }) {
    final rawId = json['id'] ?? json['_id'];
    final id = rawId?.toString().trim() ?? '';
    if (id.isEmpty) {
      throw const FormatException('Income record is missing its id.');
    }

    final rawSource = json['source'] ??
        json['source_name'] ??
        json['name'] ??
        json['title'] ??
        json['description'];
    final source = rawSource?.toString().trim() ?? '';
    if (source.isEmpty) {
      throw const FormatException('Income record is missing its source.');
    }

    final amount = _parseAmount(json);
    if (amount == null || !amount.isFinite) {
      throw const FormatException('Income record has an invalid amount.');
    }

    final rawDate = json['date'] ??
        json['income_date'] ??
        json['created_at'] ??
        json['transaction_date'];
    final rawParsedDate = DateTime.tryParse(rawDate?.toString().trim() ?? '');
    if (rawParsedDate == null) {
      throw const FormatException('Income record has an invalid date.');
    }
    final parsedDate =
        rawParsedDate.isUtc ? rawParsedDate.toLocal() : rawParsedDate;

    final rawAccountId = json['account_id'];
    final accountId = rawAccountId == null
        ? null
        : (rawAccountId.toString().trim().isEmpty
              ? null
              : rawAccountId.toString().trim());

    final rawNotes = json['notes'] ?? json['description'];
    final notes = rawNotes?.toString().trim();

    final rawCategory =
        (json['category'] ?? json['category_name'])?.toString().trim();
    final rawPaymentMode = (json['payment_mode'] ??
            json['payment_method'] ??
            json['paymentMethod'] ??
            json['paymentMode'])
        ?.toString()
        .trim();
    final rawType = (json['income_type'] ??
            json['incomeType'] ??
            json['type'] ??
            json['entry_type'] ??
            json['entryType'])
        ?.toString()
        .trim()
        .toLowerCase();
    final rawRecurring =
        json['is_recurring'] ?? json['isRecurring'] ?? json['recurring'];
    final hasExplicitRecurringTrue = rawRecurring == true ||
        rawRecurring == 1 ||
        rawRecurring?.toString().trim().toLowerCase() == 'true' ||
        rawRecurring?.toString().trim() == '1';
    final hasExplicitRecurringFalse = rawRecurring == false ||
        rawRecurring == 0 ||
        rawRecurring?.toString().trim().toLowerCase() == 'false' ||
        rawRecurring?.toString().trim() == '0';

    final rawSchedule = json['schedule']?.toString().trim();
    final rawFrequency = json['frequency']?.toString().trim();
    final schedule =
        (rawSchedule != null && rawSchedule.isNotEmpty) ? rawSchedule : null;
    final frequency =
        (rawFrequency != null && rawFrequency.isNotEmpty) ? rawFrequency : null;
    final rawTime = json['time']?.toString().trim();
    final time = (rawTime != null && rawTime.isNotEmpty) ? rawTime : null;

    final effectiveScheduleLower = (schedule ?? frequency ?? '').toLowerCase();
    final isOneTimeSchedule = effectiveScheduleLower == 'one-time' ||
        effectiveScheduleLower == 'onetime' ||
        effectiveScheduleLower == 'one time';
    final isRecurringSchedule = effectiveScheduleLower.isNotEmpty &&
        !isOneTimeSchedule &&
        effectiveScheduleLower != 'none' &&
        effectiveScheduleLower != 'null';

    final lowerSource = source.trim().toLowerCase();
    final lowerName = (json['name'] ?? '').toString().trim().toLowerCase();
    final lowerTitle = (json['title'] ?? '').toString().trim().toLowerCase();
    final hasAddPrefix = lowerSource.startsWith('[add]') ||
        lowerSource.startsWith('[additional]') ||
        lowerName.startsWith('[add]') ||
        lowerName.startsWith('[additional]') ||
        lowerTitle.startsWith('[add]') ||
        lowerTitle.startsWith('[additional]');
    final hasFixedPrefix = lowerSource.startsWith('[fixed]') ||
        lowerName.startsWith('[fixed]') ||
        lowerTitle.startsWith('[fixed]');

    String normalizedType;
    if (rawType == 'fixed' ||
        rawType == 'fixed_income' ||
        rawType == 'fixed income' ||
        rawType == 'recurring') {
      normalizedType = 'fixed';
    } else if (rawType == 'additional' ||
        rawType == 'additional_income' ||
        rawType == 'additional income') {
      normalizedType = 'additional';
    } else if (hasAddPrefix && !hasExplicitRecurringTrue) {
      normalizedType = 'additional';
    } else if (hasExplicitRecurringTrue ||
        (isRecurringSchedule && !hasExplicitRecurringFalse) ||
        (originEndpoint == 'transactions' && isRecurringSchedule)) {
      normalizedType = 'fixed';
    } else if (isOneTimeSchedule &&
        (hasAddPrefix ||
            hasExplicitRecurringFalse ||
            originEndpoint == 'income')) {
      normalizedType = 'additional';
    } else if (hasFixedPrefix && !isOneTimeSchedule && !hasExplicitRecurringFalse) {
      normalizedType = 'fixed';
    } else {
      normalizedType = 'income';
    }
    final isRecurring =
        hasExplicitRecurringTrue || normalizedType == 'fixed';

    return IncomeApiEntry(
      id: id,
      source: source,
      amount: amount,
      date: parsedDate,
      accountId: accountId,
      notes: (notes == null || notes.isEmpty) ? null : notes,
      category: (rawCategory == null || rawCategory.isEmpty)
          ? 'Other Income'
          : rawCategory,
      paymentMode: (rawPaymentMode == null || rawPaymentMode.isEmpty)
          ? 'Bank Transfer'
          : rawPaymentMode,
      incomeType: normalizedType,
      isRecurring: isRecurring,
      schedule: schedule,
      frequency: frequency,
      time: time,
      originEndpoint: originEndpoint,
    );
  }
}

@immutable
class IncomeMutationPayload {
  final String source;
  final double amount;
  final DateTime date;
  final String? accountId;
  final String? notes;
  final String? category;
  final String? paymentMode;
  final String? incomeType;
  final bool? isRecurring;
  final String? schedule;
  final String? time;

  const IncomeMutationPayload({
    required this.source,
    required this.amount,
    required this.date,
    this.accountId,
    this.notes,
    this.category,
    this.paymentMode,
    this.incomeType,
    this.isRecurring,
    this.schedule,
    this.time,
  });

  Map<String, dynamic> toJson() {
    final year = date.year.toString().padLeft(4, '0');
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');
    final trimmedAccountId = accountId?.trim();
    final int? numericAccountId =
        trimmedAccountId != null ? int.tryParse(trimmedAccountId) : null;

    final trimmedIncomeType = incomeType?.trim().toLowerCase();
    final cleanSource = source.trim();
    final lowerCleanSource = cleanSource.toLowerCase();
    final effectiveSource = (trimmedIncomeType == 'additional' &&
            !lowerCleanSource.startsWith('[add]') &&
            !lowerCleanSource.startsWith('[additional]'))
        ? '[Add] $cleanSource'
        : cleanSource;

    final map = <String, dynamic>{
      'source': effectiveSource,
      'title': effectiveSource,
      'name': effectiveSource,
      'amount': amount == amount.roundToDouble() ? amount.toInt() : amount,
      'date': '$year-$month-$day',
    };

    if (trimmedAccountId != null && trimmedAccountId.isNotEmpty) {
      map['account_id'] = numericAccountId ?? trimmedAccountId;
    }

    final trimmedCategory = category?.trim();
    if (trimmedCategory != null && trimmedCategory.isNotEmpty) {
      map['category'] = trimmedCategory;
    }

    final trimmedPaymentMode = paymentMode?.trim();
    if (trimmedPaymentMode != null && trimmedPaymentMode.isNotEmpty) {
      map['payment_mode'] = trimmedPaymentMode;
      map['payment_method'] = trimmedPaymentMode;
    }

    final trimmedNotes = notes?.trim();
    if (trimmedNotes != null && trimmedNotes.isNotEmpty) {
      map['notes'] = trimmedNotes;
      map['description'] = trimmedNotes;
    }

    final trimmedSchedule = schedule?.trim();
    if (trimmedIncomeType == 'fixed' || isRecurring == true) {
      final effectiveSchedule =
          (trimmedSchedule != null && trimmedSchedule.isNotEmpty)
              ? trimmedSchedule
              : 'Monthly';
      map['frequency'] = effectiveSchedule.toLowerCase();
      map['schedule'] = effectiveSchedule;
      map['recurring'] = true;
      map['is_recurring'] = true;
      map['income_type'] = 'fixed';
    } else if (trimmedIncomeType == 'additional') {
      map['frequency'] = 'one-time';
      map['schedule'] = 'One-time';
      map['recurring'] = false;
      map['is_recurring'] = false;
      map['income_type'] = 'additional';
    } else {
      if (trimmedSchedule != null && trimmedSchedule.isNotEmpty) {
        map['frequency'] = trimmedSchedule.toLowerCase();
        map['schedule'] = trimmedSchedule;
      }
      if (isRecurring != null) {
        map['recurring'] = isRecurring;
        map['is_recurring'] = isRecurring;
      }
    }

    final trimmedTime = time?.trim();
    if (trimmedTime != null && trimmedTime.isNotEmpty) {
      map['time'] = trimmedTime;
    }

    return map;
  }
}
