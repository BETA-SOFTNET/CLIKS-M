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
    final balance = double.tryParse(json['balance']?.toString() ?? '');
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
  });

  IncomeApiEntry copyWith({
    String? incomeType,
    bool? isRecurring,
  }) {
    return IncomeApiEntry(
      id: id,
      source: source,
      amount: amount,
      date: date,
      accountId: accountId,
      notes: notes,
      category: category,
      paymentMode: paymentMode,
      incomeType: incomeType ?? this.incomeType,
      isRecurring: isRecurring ?? this.isRecurring,
    );
  }

  factory IncomeApiEntry.fromJson(Map<String, dynamic> json) {
    final rawId = json['id'] ?? json['_id'];
    final id = rawId?.toString().trim() ?? '';
    if (id.isEmpty) {
      throw const FormatException('Income record is missing its id.');
    }

    final rawSource =
        json['source'] ?? json['source_name'] ?? json['name'] ?? json['title'];
    final source = rawSource?.toString().trim() ?? '';
    if (source.isEmpty) {
      throw const FormatException('Income record is missing its source.');
    }

    final rawAmount = json['amount'];
    final double? amount;
    if (rawAmount is num) {
      amount = rawAmount.toDouble();
    } else if (rawAmount is String) {
      amount = double.tryParse(rawAmount.trim().replaceAll(',', ''));
    } else {
      amount = null;
    }
    if (amount == null || !amount.isFinite) {
      throw const FormatException('Income record has an invalid amount.');
    }

    final rawDate =
        json['date'] ?? json['created_at'] ?? json['transaction_date'];
    final parsedDate = DateTime.tryParse(rawDate?.toString().trim() ?? '');
    if (parsedDate == null) {
      throw const FormatException('Income record has an invalid date.');
    }

    final rawAccountId = json['account_id'];
    final accountId = rawAccountId == null
        ? null
        : (rawAccountId.toString().trim().isEmpty
              ? null
              : rawAccountId.toString().trim());

    final rawNotes = json['notes'] ?? json['description'];
    final notes = rawNotes?.toString().trim();

    final rawCategory = json['category']?.toString().trim();
    final rawPaymentMode = json['payment_mode']?.toString().trim();
    final rawType =
        (json['income_type'] ?? json['type'])?.toString().trim().toLowerCase();
    final normalizedType = (rawType == 'fixed' || rawType == 'additional')
        ? rawType!
        : 'income';
    final isRecurring = json['is_recurring'] == true ||
        json['is_recurring']?.toString().toLowerCase() == 'true' ||
        normalizedType == 'fixed';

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

    final map = <String, dynamic>{
      'source': source.trim(),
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
    }

    final trimmedIncomeType = incomeType?.trim();
    if (trimmedIncomeType != null && trimmedIncomeType.isNotEmpty) {
      map['income_type'] = trimmedIncomeType;
    }

    if (isRecurring != null) {
      map['is_recurring'] = isRecurring;
    }

    final trimmedSchedule = schedule?.trim();
    if (trimmedSchedule != null && trimmedSchedule.isNotEmpty) {
      map['schedule'] = trimmedSchedule;
    }

    final trimmedTime = time?.trim();
    if (trimmedTime != null && trimmedTime.isNotEmpty) {
      map['time'] = trimmedTime;
    }

    final trimmedNotes = notes?.trim();
    if (trimmedNotes != null && trimmedNotes.isNotEmpty) {
      map['notes'] = trimmedNotes;
    }

    return map;
  }
}
