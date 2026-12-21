import 'package:flutter/foundation.dart';
import 'transaction_models.dart';

String _parseRequiredId(dynamic raw, {required String fieldName}) {
  if (raw == null) {
    throw FormatException('Missing required field "$fieldName".');
  }
  if (raw is int) return raw.toString();
  if (raw is num) return raw.toInt().toString();
  final s = raw.toString().trim();
  if (s.isEmpty) {
    throw FormatException('Missing required field "$fieldName".');
  }
  return s;
}

String? _parseNullableString(dynamic raw) {
  if (raw == null) return null;
  final s = raw.toString().trim();
  return s.isEmpty ? null : s;
}

@immutable
class SplitParticipant {
  final String? id;
  final String name;
  final String? bnxmail;
  final String? role;

  const SplitParticipant({
    this.id,
    required this.name,
    this.bnxmail,
    this.role,
  });

  factory SplitParticipant.fromJson(dynamic raw) {
    if (raw is String) {
      return SplitParticipant(name: raw.trim());
    }
    if (raw is Map) {
      final json = raw is Map<String, dynamic>
          ? raw
          : Map<String, dynamic>.from(raw);
      final name =
          _parseNullableString(
            json['name'] ?? json['bnxmail'] ?? json['email'],
          ) ??
          'Member';
      return SplitParticipant(
        id: _parseNullableString(
          json['id'] ??
              json['_id'] ??
              json['member_id'] ??
              json['participant_id'],
        ),
        name: name,
        bnxmail: _parseNullableString(json['bnxmail'] ?? json['email']),
        role: _parseNullableString(json['role']),
      );
    }
    throw const FormatException('Malformed participant item.');
  }
}

@immutable
class SplitExpenseEntry {
  final String id;
  final String description;
  final int amountPaise;
  final String? paidBy;
  final String? splitType;
  final String? date;
  final String? attachmentUrl;

  const SplitExpenseEntry({
    required this.id,
    required this.description,
    required this.amountPaise,
    this.paidBy,
    this.splitType,
    this.date,
    this.attachmentUrl,
  });

  factory SplitExpenseEntry.fromJson(Map<String, dynamic> json) {
    final amountPaise =
        MoneyAmount.parseJsonNullablePaise(
          json['amount'],
          fieldName: 'amount',
        ) ??
        0;
    return SplitExpenseEntry(
      id: _parseRequiredId(
        json['id'] ?? json['_id'] ?? json['expense_id'],
        fieldName: 'id',
      ),
      description:
          _parseNullableString(json['description'] ?? json['title']) ??
          'Expense',
      amountPaise: amountPaise,
      paidBy: _parseNullableString(
        json['paid_by_name'] ?? json['paid_by'] ?? json['paidBy'],
      ),
      splitType: _parseNullableString(json['split_type'] ?? json['splitMode']),
      date: _parseNullableString(json['date'] ?? json['created_at']),
      attachmentUrl: _parseNullableString(
        json['attachment_url'] ?? json['url'],
      ),
    );
  }
}

@immutable
class SplitGroup {
  final String id;
  final String title;
  final String? description;
  final String? currency;
  final int totalAmountPaise;
  final String? myStatus;
  final String? myRole;
  final bool isPendingInvite;
  final List<SplitParticipant> participants;
  final List<SplitExpenseEntry> expenses;

  const SplitGroup({
    required this.id,
    required this.title,
    this.description,
    this.currency,
    required this.totalAmountPaise,
    this.myStatus,
    this.myRole,
    this.isPendingInvite = false,
    this.participants = const [],
    this.expenses = const [],
  });

  factory SplitGroup.fromJson(Map<String, dynamic> json) {
    final title =
        _parseNullableString(json['title'] ?? json['name']) ?? 'Split Ticket';

    final rawParticipants = json['participants'] ?? json['members'];
    final participants = <SplitParticipant>[];
    if (rawParticipants is List) {
      for (final p in rawParticipants) {
        participants.add(SplitParticipant.fromJson(p));
      }
    }

    final rawExpenses = json['expenses'];
    final expenses = <SplitExpenseEntry>[];
    if (rawExpenses is List) {
      for (final e in rawExpenses) {
        if (e is Map) {
          expenses.add(
            SplitExpenseEntry.fromJson(
              e is Map<String, dynamic> ? e : Map<String, dynamic>.from(e),
            ),
          );
        }
      }
    }

    final totalFromField = MoneyAmount.parseJsonNullablePaise(
      json['total_amount'] ?? json['totalAmount'] ?? json['amount'],
      fieldName: 'total_amount',
    );
    final computedTotal = expenses.fold<int>(0, (s, e) => s + e.amountPaise);

    final myStatus = _parseNullableString(
      json['my_status'] ??
          json['invitation_status'] ??
          json['invite_status'] ??
          json['member_status'] ??
          json['status'],
    );
    final myRole = _parseNullableString(
      json['my_role'] ?? json['role'] ?? json['permission'],
    );
    final statusLower = (myStatus ?? '').toLowerCase();
    final isPendingInvite =
        json['is_pending'] == true ||
        json['pending'] == true ||
        statusLower.contains('pending') ||
        statusLower.contains('invited');

    return SplitGroup(
      id: _parseRequiredId(
        json['id'] ?? json['_id'] ?? json['split_id'] ?? json['group_id'],
        fieldName: 'id',
      ),
      title: title,
      description: _parseNullableString(json['description']),
      currency: _parseNullableString(json['currency']),
      totalAmountPaise: totalFromField ?? computedTotal,
      myStatus: myStatus,
      myRole: myRole,
      isPendingInvite: isPendingInvite,
      participants: participants,
      expenses: expenses,
    );
  }
}
