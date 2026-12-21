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
class GoalWallet {
  final int id;
  final String name;
  final int targetAmountPaise;
  final int currentAmountPaise;
  final String? targetDate;
  final String? notes;
  final String? status;
  final bool isClaimedFlag;

  const GoalWallet({
    required this.id,
    required this.name,
    required this.targetAmountPaise,
    required this.currentAmountPaise,
    this.targetDate,
    this.notes,
    this.status,
    this.isClaimedFlag = false,
  });

  bool get isTargetMet =>
      targetAmountPaise > 0 && currentAmountPaise >= targetAmountPaise;

  bool get isClaimed {
    final s = (status ?? '').toLowerCase();
    return isClaimedFlag || s.contains('claim') || s == 'completed';
  }

  double get progressRatio => targetAmountPaise > 0
      ? (currentAmountPaise / targetAmountPaise).clamp(0.0, 1.0)
      : 0.0;

  int get progressPercent => (progressRatio * 100).round();

  factory GoalWallet.fromJson(Map<String, dynamic> json) {
    final name = _parseNullableString(json['name'] ?? json['title']);
    if (name == null) {
      throw const FormatException('Missing required field "name".');
    }
    final targetPaise =
        MoneyAmount.parseJsonNullablePaise(
          json['target_amount'] ?? json['targetAmount'],
          fieldName: 'target_amount',
        ) ??
        0;
    final currentPaise =
        MoneyAmount.parseJsonNullablePaise(
          json['current_amount'] ?? json['currentAmount'] ?? json['saved'],
          fieldName: 'current_amount',
        ) ??
        0;

    return GoalWallet(
      id: _parseRequiredInt(json['id'], fieldName: 'id'),
      name: name,
      targetAmountPaise: targetPaise,
      currentAmountPaise: currentPaise,
      targetDate: _parseNullableString(
        json['target_date'] ?? json['targetDate'],
      ),
      notes: _parseNullableString(json['notes'] ?? json['description']),
      status: _parseNullableString(json['status']),
      isClaimedFlag: json['is_claimed'] == true ||
          json['claimed'] == true ||
          json['claimed_at'] != null,
    );
  }
}
