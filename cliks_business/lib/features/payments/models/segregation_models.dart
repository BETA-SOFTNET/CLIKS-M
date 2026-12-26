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
class GoalAllocationEntry {
  final int amountPaise;
  final String type;
  final String dateLabel;

  const GoalAllocationEntry({
    required this.amountPaise,
    required this.type,
    required this.dateLabel,
  });

  factory GoalAllocationEntry.fromJson(Map<String, dynamic> json) {
    final paise =
        MoneyAmount.parseJsonNullablePaise(
          json['amount'] ?? json['value'],
          fieldName: 'amount',
        ) ??
        0;
    final rawType =
        (json['type'] ?? json['direction'] ?? 'IN / CREDIT')
            .toString()
            .trim()
            .toUpperCase();
    final normalizedType = (rawType == 'CREDIT' || rawType == 'IN')
        ? 'IN / CREDIT'
        : (rawType == 'DEBIT' || rawType == 'OUT')
            ? 'OUT / DEBIT'
            : (rawType.isEmpty ? 'IN / CREDIT' : rawType);
    final rawDate =
        (json['created_at'] ?? json['date'] ?? json['timestamp'] ?? '')
            .toString()
            .trim();
    return GoalAllocationEntry(
      amountPaise: paise,
      type: normalizedType,
      dateLabel: rawDate,
    );
  }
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
  final List<GoalAllocationEntry> history;

  const GoalWallet({
    required this.id,
    required this.name,
    required this.targetAmountPaise,
    required this.currentAmountPaise,
    this.targetDate,
    this.notes,
    this.status,
    this.isClaimedFlag = false,
    this.history = const [],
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

    final rawHistory =
        json['transactions'] ??
        json['allocations'] ??
        json['history'] ??
        json['ledger'];
    final historyList = <GoalAllocationEntry>[];
    if (rawHistory is List) {
      for (final item in rawHistory) {
        if (item is Map<String, dynamic>) {
          historyList.add(GoalAllocationEntry.fromJson(item));
        } else if (item is Map) {
          historyList.add(
            GoalAllocationEntry.fromJson(Map<String, dynamic>.from(item)),
          );
        }
      }
    }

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
      history: historyList,
    );
  }
}
