import 'package:flutter/foundation.dart';
import '../../payments/models/transaction_models.dart';

int _parseRequiredInt(dynamic raw, {required String fieldName}) {
  if (raw is int) return raw;
  if (raw is num) return raw.toInt();
  if (raw is String) {
    final parsed = int.tryParse(raw.trim());
    if (parsed != null) return parsed;
  }
  throw FormatException('Missing or invalid integer field "$fieldName".');
}

int? _parseNullableInt(dynamic raw, {required String fieldName}) {
  if (raw == null) return null;
  if (raw is int) return raw;
  if (raw is num) return raw.toInt();
  if (raw is String) {
    final s = raw.trim();
    if (s.isEmpty) return null;
    final parsed = int.tryParse(s);
    if (parsed != null) return parsed;
  }
  throw FormatException('Invalid integer field "$fieldName".');
}

String? _parseNullableString(dynamic raw) {
  if (raw == null) return null;
  final s = raw.toString().trim();
  return s.isEmpty ? null : s;
}

String _parseRequiredString(dynamic raw, {required String fieldName}) {
  final s = _parseNullableString(raw);
  if (s == null) {
    throw FormatException('Missing required string field "$fieldName".');
  }
  return s;
}

@immutable
class PeopleContact {
  final int id;
  final String name;
  final String? phone;
  final String? bnxmail;
  final String? email;
  final String? company;
  final String? classification;
  final int? netBalancePaise;
  final String? status;

  const PeopleContact({
    required this.id,
    required this.name,
    this.phone,
    this.bnxmail,
    this.email,
    this.company,
    this.classification,
    this.netBalancePaise,
    this.status,
  });

  String get displayEmail => bnxmail ?? email ?? '';

  factory PeopleContact.fromJson(Map<String, dynamic> json) {
    return PeopleContact(
      id: _parseRequiredInt(json['id'] ?? json['person_id'], fieldName: 'id'),
      name: _parseRequiredString(
        json['name'] ??
            json['full_name'] ??
            json['username'] ??
            json['bnxmail'],
        fieldName: 'name',
      ),
      phone: _parseNullableString(json['phone']),
      bnxmail: _parseNullableString(json['bnxmail']),
      email: _parseNullableString(json['email']),
      company: _parseNullableString(json['company']),
      classification: _parseNullableString(
        json['role_type'] ??
            json['classification'] ??
            json['role'] ??
            json['category'],
      ),
      netBalancePaise: MoneyAmount.parseJsonNullablePaise(
        json['net_balance'] ?? json['netBalance'] ?? json['balance'],
        fieldName: 'net_balance',
      ),
      status: _parseNullableString(json['status']),
    );
  }
}

@immutable
class PeopleConnectionRequest {
  final int id;
  final String senderName;
  final String? senderBnxmail;
  final String? senderPhone;
  final String requestType;
  final String? groupName;
  final String? status;
  final String? createdAt;

  const PeopleConnectionRequest({
    required this.id,
    required this.senderName,
    this.senderBnxmail,
    this.senderPhone,
    required this.requestType,
    this.groupName,
    this.status,
    this.createdAt,
  });

  bool get isGroupInvite => requestType.toLowerCase().contains('group');

  factory PeopleConnectionRequest.fromJson(Map<String, dynamic> json) {
    final sender = json['sender'];
    final senderMap = sender is Map<String, dynamic> ? sender : null;
    final group = json['group'];
    final groupMap = group is Map<String, dynamic> ? group : null;

    final rawName =
        json['sender_name'] ??
        json['from_name'] ??
        json['name'] ??
        senderMap?['name'] ??
        json['sender_bnxmail'] ??
        json['bnxmail'] ??
        'Unknown';

    final rawType =
        _parseNullableString(json['type'] ?? json['request_type']) ??
        (groupMap != null || json['group_name'] != null ? 'group' : 'contact');

    return PeopleConnectionRequest(
      id: _parseRequiredInt(json['id'], fieldName: 'id'),
      senderName: rawName.toString().trim(),
      senderBnxmail: _parseNullableString(
        json['sender_bnxmail'] ??
            json['bnxmail'] ??
            json['from_bnxmail'] ??
            senderMap?['bnxmail'],
      ),
      senderPhone: _parseNullableString(
        json['sender_phone'] ?? json['phone'] ?? senderMap?['phone'],
      ),
      requestType: rawType,
      groupName: _parseNullableString(json['group_name'] ?? groupMap?['name']),
      status: _parseNullableString(json['status']),
      createdAt: _parseNullableString(json['created_at'] ?? json['createdAt']),
    );
  }
}

@immutable
class PeopleTransactionRecord {
  final int id;
  final int? personId;
  final String? personName;
  final String type;
  final int amountPaise;
  final String? date;
  final String? notes;
  final String? classification;

  const PeopleTransactionRecord({
    required this.id,
    this.personId,
    this.personName,
    required this.type,
    required this.amountPaise,
    this.date,
    this.notes,
    this.classification,
  });

  bool get isOutflowOrLent {
    final normalized = type.toLowerCase().trim();
    return normalized == 'gave' ||
        normalized == 'lent' ||
        normalized == 'paid' ||
        normalized == 'outflow';
  }

  factory PeopleTransactionRecord.fromJson(Map<String, dynamic> json) {
    final person = json['person'];
    final personMap = person is Map<String, dynamic> ? person : null;

    final amountPaise = MoneyAmount.parseJsonNullablePaise(
      json['amount'],
      fieldName: 'amount',
    );
    if (amountPaise == null) {
      throw const FormatException('Missing required field "amount".');
    }

    return PeopleTransactionRecord(
      id: _parseRequiredInt(json['id'], fieldName: 'id'),
      personId: _parseNullableInt(
        json['person_id'] ?? json['personId'] ?? personMap?['id'],
        fieldName: 'person_id',
      ),
      personName: _parseNullableString(
        json['person_name'] ??
            json['personName'] ??
            json['contact_name'] ??
            personMap?['name'],
      ),
      type: _parseRequiredString(json['type'], fieldName: 'type'),
      amountPaise: amountPaise,
      date: _parseNullableString(
        json['date'] ?? json['transaction_date'] ?? json['created_at'],
      ),
      notes: _parseNullableString(
        json['notes'] ?? json['note'] ?? json['memo'],
      ),
      classification: _parseNullableString(
        json['classification'] ?? json['category'],
      ),
    );
  }
}

@immutable
class PeopleReminderRecord {
  final int id;
  final int? personId;
  final String? personName;
  final int? amountPaise;
  final String? dueDate;
  final String? note;
  final String? status;
  final bool isCompleted;

  const PeopleReminderRecord({
    required this.id,
    this.personId,
    this.personName,
    this.amountPaise,
    this.dueDate,
    this.note,
    this.status,
    this.isCompleted = false,
  });

  factory PeopleReminderRecord.fromJson(Map<String, dynamic> json) {
    final person = json['person'];
    final personMap = person is Map<String, dynamic> ? person : null;
    final rawStatus = _parseNullableString(json['status']);
    final completedFlag =
        json['is_completed'] == true ||
        json['completed'] == true ||
        (rawStatus != null && rawStatus.toLowerCase() == 'completed');

    return PeopleReminderRecord(
      id: _parseRequiredInt(json['id'], fieldName: 'id'),
      personId: _parseNullableInt(
        json['person_id'] ?? json['personId'] ?? personMap?['id'],
        fieldName: 'person_id',
      ),
      personName: _parseNullableString(
        json['person_name'] ??
            json['personName'] ??
            json['contact_name'] ??
            personMap?['name'],
      ),
      amountPaise: MoneyAmount.parseJsonNullablePaise(
        json['amount'],
        fieldName: 'amount',
      ),
      dueDate: _parseNullableString(json['due_date'] ?? json['dueDate']),
      note: _parseNullableString(json['note'] ?? json['title'] ?? json['memo']),
      status: rawStatus,
      isCompleted: completedFlag,
    );
  }
}

@immutable
class FinancialGroupMember {
  final int id;
  final String name;
  final String? bnxmail;
  final String? role;
  final String? note;
  final int? balancePaise;

  const FinancialGroupMember({
    required this.id,
    required this.name,
    this.bnxmail,
    this.role,
    this.note,
    this.balancePaise,
  });

  factory FinancialGroupMember.fromJson(Map<String, dynamic> json) {
    final user = json['user'];
    final userMap = user is Map<String, dynamic> ? user : null;
    final idRaw = json['id'] ?? json['member_id'] ?? userMap?['id'];
    final nameRaw =
        json['name'] ?? userMap?['name'] ?? json['bnxmail'] ?? 'Member';

    return FinancialGroupMember(
      id: _parseRequiredInt(idRaw, fieldName: 'id'),
      name: _parseRequiredString(nameRaw, fieldName: 'name'),
      bnxmail: _parseNullableString(json['bnxmail'] ?? userMap?['bnxmail']),
      role: _parseNullableString(json['role']),
      note: _parseNullableString(json['note']),
      balancePaise: MoneyAmount.parseJsonNullablePaise(
        json['balance'] ?? json['net_balance'],
        fieldName: 'balance',
      ),
    );
  }
}

@immutable
class FinancialGroupTransaction {
  final int id;
  final int amountPaise;
  final String? description;
  final String? paidBy;
  final String? date;

  const FinancialGroupTransaction({
    required this.id,
    required this.amountPaise,
    this.description,
    this.paidBy,
    this.date,
  });

  factory FinancialGroupTransaction.fromJson(Map<String, dynamic> json) {
    final amountPaise = MoneyAmount.parseJsonNullablePaise(
      json['amount'],
      fieldName: 'amount',
    );
    if (amountPaise == null) {
      throw const FormatException('Missing required field "amount".');
    }

    return FinancialGroupTransaction(
      id: _parseRequiredInt(json['id'], fieldName: 'id'),
      amountPaise: amountPaise,
      description: _parseNullableString(json['description'] ?? json['note']),
      paidBy: _parseNullableString(json['paid_by_name'] ?? json['paid_by']),
      date: _parseNullableString(json['date'] ?? json['created_at']),
    );
  }
}

@immutable
class FinancialGroup {
  final int id;
  final String name;
  final String? description;
  final List<FinancialGroupMember> members;
  final List<FinancialGroupTransaction> transactions;
  final int? memberCount;
  final int? totalPoolPaise;

  const FinancialGroup({
    required this.id,
    required this.name,
    this.description,
    this.members = const [],
    this.transactions = const [],
    this.memberCount,
    this.totalPoolPaise,
  });

  int get effectiveMemberCount => memberCount ?? members.length;

  factory FinancialGroup.fromJson(Map<String, dynamic> json) {
    final rawMembers = json['members'];
    final members = <FinancialGroupMember>[];
    if (rawMembers is List) {
      for (final item in rawMembers) {
        if (item is Map<String, dynamic>) {
          members.add(FinancialGroupMember.fromJson(item));
        }
      }
    }

    final rawTx = json['transactions'];
    final transactions = <FinancialGroupTransaction>[];
    if (rawTx is List) {
      for (final item in rawTx) {
        if (item is Map<String, dynamic>) {
          transactions.add(FinancialGroupTransaction.fromJson(item));
        }
      }
    }

    return FinancialGroup(
      id: _parseRequiredInt(json['id'], fieldName: 'id'),
      name: _parseRequiredString(json['name'], fieldName: 'name'),
      description: _parseNullableString(json['description']),
      members: members,
      transactions: transactions,
      memberCount: _parseNullableInt(
        json['member_count'] ?? json['memberCount'],
        fieldName: 'member_count',
      ),
      totalPoolPaise: MoneyAmount.parseJsonNullablePaise(
        json['total_pool'] ?? json['total_amount'],
        fieldName: 'total_pool',
      ),
    );
  }
}

@immutable
class PeopleSummaryMetrics {
  final int toReceivePaise;
  final int toPayPaise;
  final int totalLentPaise;
  final int receivedBackPaise;
  final int totalBorrowedPaise;
  final int paidBackPaise;

  const PeopleSummaryMetrics({
    required this.toReceivePaise,
    required this.toPayPaise,
    required this.totalLentPaise,
    required this.receivedBackPaise,
    required this.totalBorrowedPaise,
    required this.paidBackPaise,
  });

  int get collectedPercent {
    if (totalLentPaise <= 0) return 0;
    final pct = ((receivedBackPaise / totalLentPaise) * 100).round();
    return pct.clamp(0, 100);
  }

  int get settledPercent {
    if (totalBorrowedPaise <= 0) return 0;
    final pct = ((paidBackPaise / totalBorrowedPaise) * 100).round();
    return pct.clamp(0, 100);
  }

  factory PeopleSummaryMetrics.compute({
    required List<PeopleContact> contacts,
    required List<PeopleTransactionRecord> transactions,
  }) {
    var toReceive = 0;
    var toPay = 0;
    for (final c in contacts) {
      final bal = c.netBalancePaise;
      if (bal == null) continue;
      if (bal > 0) {
        toReceive += bal;
      } else if (bal < 0) {
        toPay += bal.abs();
      }
    }

    var totalLent = 0;
    var totalGot = 0;
    for (final tx in transactions) {
      if (tx.isOutflowOrLent) {
        totalLent += tx.amountPaise;
      } else {
        totalGot += tx.amountPaise;
      }
    }

    final totalReceivableBase = toReceive > 0
        ? toReceive + totalGot
        : totalLent;
    final totalPayableBase = toPay > 0 ? toPay + totalLent : totalGot;

    return PeopleSummaryMetrics(
      toReceivePaise: toReceive,
      toPayPaise: toPay,
      totalLentPaise: totalReceivableBase,
      receivedBackPaise: totalGot,
      totalBorrowedPaise: totalPayableBase,
      paidBackPaise: totalLent,
    );
  }
}
