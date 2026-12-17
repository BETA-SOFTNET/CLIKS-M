import 'package:flutter/foundation.dart';
import 'transaction_models.dart';

int _parseRequiredInt(dynamic raw, {required String fieldName}) {
  if (raw is int) return raw;
  if (raw is num) return raw.toInt();
  if (raw is String) {
    final parsed = int.tryParse(raw.trim());
    if (parsed != null) return parsed;
  }
  throw FormatException('Missing or invalid integer field "$fieldName".');
}

String? _parseNullableString(dynamic raw) {
  if (raw == null) return null;
  final s = raw.toString().trim();
  return s.isEmpty ? null : s;
}

@immutable
class PlannedPaymentRecord {
  final int id;
  final String title;
  final int amountPaise;
  final String? dueDate;
  final String? frequency;
  final String status;
  final String? type;

  const PlannedPaymentRecord({
    required this.id,
    required this.title,
    required this.amountPaise,
    this.dueDate,
    this.frequency,
    this.status = 'pending',
    this.type,
  });

  bool get isCompleted =>
      status.toLowerCase() == 'completed' || status.toLowerCase() == 'paid';

  bool get isReceive =>
      (type ?? '').toLowerCase() == 'receive' ||
      (type ?? '').toLowerCase() == 'inflow';

  factory PlannedPaymentRecord.fromJson(Map<String, dynamic> json) {
    final title = _parseNullableString(json['name'] ?? json['title']);
    if (title == null) {
      throw const FormatException('Missing required field "name".');
    }
    final amountPaise =
        MoneyAmount.parseJsonNullablePaise(
          json['amount'],
          fieldName: 'amount',
        ) ??
        0;
    return PlannedPaymentRecord(
      id: _parseRequiredInt(json['id'], fieldName: 'id'),
      title: title,
      amountPaise: amountPaise,
      dueDate: _parseNullableString(json['due_date'] ?? json['dueDate']),
      frequency: _parseNullableString(json['frequency']),
      status: _parseNullableString(json['status']) ?? 'pending',
      type: _parseNullableString(json['type']),
    );
  }
}

@immutable
class FinancialGoalRecord {
  final int id;
  final String title;
  final int? targetAmountPaise;
  final int? currentAmountPaise;
  final String? targetDate;
  final String? status;

  const FinancialGoalRecord({
    required this.id,
    required this.title,
    this.targetAmountPaise,
    this.currentAmountPaise,
    this.targetDate,
    this.status,
  });

  factory FinancialGoalRecord.fromJson(Map<String, dynamic> json) {
    final title = _parseNullableString(json['title'] ?? json['name']);
    if (title == null) {
      throw const FormatException('Missing required field "title".');
    }
    return FinancialGoalRecord(
      id: _parseRequiredInt(json['id'], fieldName: 'id'),
      title: title,
      targetAmountPaise: MoneyAmount.parseJsonNullablePaise(
        json['target_amount'] ?? json['amount'],
        fieldName: 'target_amount',
      ),
      currentAmountPaise: MoneyAmount.parseJsonNullablePaise(
        json['current_amount'] ?? json['saved_amount'],
        fieldName: 'current_amount',
      ),
      targetDate: _parseNullableString(json['target_date'] ?? json['due_date']),
      status: _parseNullableString(json['status']),
    );
  }
}
