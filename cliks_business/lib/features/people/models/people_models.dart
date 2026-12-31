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
  final int? userId;
  final String name;
  final String? phone;
  final String? bnxmail;
  final String? email;
  final String? company;
  final String? classification;
  final String? relationship;
  final String? contactInfo;
  final String? notes;
  final int? totalLentPaise;
  final int? totalBorrowedPaise;
  final int? netBalancePaise;
  final String? status;
  final String? createdAt;
  final String? updatedAt;

  const PeopleContact({
    required this.id,
    this.userId,
    required this.name,
    this.phone,
    this.bnxmail,
    this.email,
    this.company,
    this.classification,
    this.relationship,
    this.contactInfo,
    this.notes,
    this.totalLentPaise,
    this.totalBorrowedPaise,
    this.netBalancePaise,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  String get displayEmail => bnxmail ?? email ?? '';

  factory PeopleContact.fromJson(Map<String, dynamic> json) {
    return PeopleContact(
      id: _parseRequiredInt(json['id'] ?? json['person_id'], fieldName: 'id'),
      userId: _parseNullableInt(json['user_id'], fieldName: 'user_id'),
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
      relationship: _parseNullableString(json['relationship']),
      contactInfo: _parseNullableString(json['contact_info']),
      notes: _parseNullableString(json['notes']),
      totalLentPaise: MoneyAmount.parseJsonNullablePaise(
        json['total_lent'] ?? json['totalLent'],
        fieldName: 'total_lent',
      ),
      totalBorrowedPaise: MoneyAmount.parseJsonNullablePaise(
        json['total_borrowed'] ?? json['totalBorrowed'],
        fieldName: 'total_borrowed',
      ),
      netBalancePaise: MoneyAmount.parseJsonNullablePaise(
        json['net_balance'] ?? json['netBalance'] ?? json['balance'],
        fieldName: 'net_balance',
      ),
      status: _parseNullableString(
        json['connection_status'] ??
            json['request_status'] ??
            json['link_status'] ??
            json['status'] ??
            (json['is_connected'] == true || json['connected'] == true
                ? 'connected'
                : (json['is_connected'] == false ? 'pending' : null)),
      ),
      createdAt: _parseNullableString(json['created_at']),
      updatedAt: _parseNullableString(json['updated_at']),
    );
  }
}

@immutable
class PeopleListSummary {
  final int totalContacts;
  final int totalReceivablesPaise;
  final int totalPayablesPaise;

  const PeopleListSummary({
    required this.totalContacts,
    required this.totalReceivablesPaise,
    required this.totalPayablesPaise,
  });

  factory PeopleListSummary.fromJson(Map<String, dynamic> json) {
    return PeopleListSummary(
      totalContacts:
          _parseNullableInt(
            json['total_contacts'] ?? json['totalContacts'],
            fieldName: 'total_contacts',
          ) ??
          0,
      totalReceivablesPaise:
          MoneyAmount.parseJsonNullablePaise(
            json['total_receivables'] ?? json['totalReceivables'],
            fieldName: 'total_receivables',
          ) ??
          0,
      totalPayablesPaise:
          MoneyAmount.parseJsonNullablePaise(
            json['total_payables'] ?? json['totalPayables'],
            fieldName: 'total_payables',
          ) ??
          0,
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
  final int? groupId;
  final String? groupName;
  final String? groupType;
  final String? description;
  final String? role;
  final int? poolGoalPaise;
  final String? status;
  final String? createdAt;

  const PeopleConnectionRequest({
    required this.id,
    required this.senderName,
    this.senderBnxmail,
    this.senderPhone,
    required this.requestType,
    this.groupId,
    this.groupName,
    this.groupType,
    this.description,
    this.role,
    this.poolGoalPaise,
    this.status,
    this.createdAt,
  });

  bool get isGroupInvite =>
      requestType.toLowerCase().contains('group') ||
      requestType.toLowerCase().contains('pool') ||
      requestType.toLowerCase().contains('syndicate') ||
      groupId != null ||
      (groupName != null && groupName!.isNotEmpty);

  String get displayBadgeLabel {
    if (!isGroupInvite) return 'Contact';
    final gt = (groupType ?? requestType).toLowerCase();
    if (gt.contains('pool')) return 'Pool';
    return 'Syndicate';
  }

  factory PeopleConnectionRequest.fromJson(Map<String, dynamic> json) {
    final sender =
        json['sender'] ??
        json['requester'] ??
        json['from_user'] ??
        json['user'] ??
        json['from'];
    final senderMap = sender is Map<String, dynamic>
        ? sender
        : (sender is Map ? Map<String, dynamic>.from(sender) : null);
    final group = json['group'];
    final groupMap = group is Map<String, dynamic> ? group : null;

    final rawName =
        json['inviter_username'] ??
        json['inviter_name'] ??
        json['invited_by_name'] ??
        json['invited_by'] ??
        json['requester_name'] ??
        json['requester_username'] ??
        json['sender_name'] ??
        json['from_name'] ??
        json['from_username'] ??
        json['user_name'] ??
        json['owner_name'] ??
        json['creator_name'] ??
        json['name'] ??
        senderMap?['name'] ??
        senderMap?['username'] ??
        json['inviter_email'] ??
        json['requester_email'] ??
        json['requester_bnxmail'] ??
        json['sender_bnxmail'] ??
        json['from_email'] ??
        json['user_email'] ??
        json['bnxmail'] ??
        json['email'] ??
        'Unknown';

    final parsedGroupId = _parseNullableInt(
      json['group_id'] ?? groupMap?['id'],
      fieldName: 'group_id',
    );
    final parsedGroupName = _parseNullableString(
      json['group_name'] ?? groupMap?['name'] ?? json['title'],
    );
    final parsedGroupType = _parseNullableString(
      json['group_type'] ?? groupMap?['type'] ?? groupMap?['group_type'],
    );
    final parsedDesc = _parseNullableString(
      json['group_description'] ?? json['description'] ?? groupMap?['description'],
    );
    final parsedRole = _parseNullableString(
      json['invited_role'] ?? json['role'] ?? json['member_role'],
    );
    final parsedPoolGoalPaise = MoneyAmount.parseJsonNullablePaise(
      json['pool_goal'] ??
          json['target_pool'] ??
          json['target_amount'] ??
          groupMap?['target_pool'] ??
          groupMap?['pool_goal'],
      fieldName: 'pool_goal',
    );

    final rawType =
        _parseNullableString(json['type'] ?? json['request_type']) ??
        (groupMap != null || parsedGroupId != null || parsedGroupName != null
            ? 'group'
            : 'contact');

    final rawId =
        json['id'] ??
        json['membership_id'] ??
        json['request_id'] ??
        json['invite_id'] ??
        parsedGroupId;
    final parsedId = rawId is int
        ? rawId
        : rawId is num
        ? rawId.toInt()
        : (int.tryParse(rawId?.toString().trim() ?? '') ??
              parsedGroupId ??
              rawId?.toString().hashCode.abs() ??
              0);

    return PeopleConnectionRequest(
      id: parsedId,
      senderName: rawName.toString().trim(),
      senderBnxmail: _parseNullableString(
        json['inviter_email'] ??
            json['inviter_bnxmail'] ??
            json['requester_bnxmail'] ??
            json['requester_email'] ??
            json['sender_bnxmail'] ??
            json['from_bnxmail'] ??
            json['from_email'] ??
            json['user_email'] ??
            json['bnxmail'] ??
            json['email'] ??
            senderMap?['bnxmail'] ??
            senderMap?['email'],
      ),
      senderPhone: _parseNullableString(
        json['sender_phone'] ?? json['phone'] ?? senderMap?['phone'],
      ),
      requestType: rawType,
      groupId: parsedGroupId,
      groupName: parsedGroupName,
      groupType: parsedGroupType,
      description: parsedDesc,
      role: parsedRole,
      poolGoalPaise: parsedPoolGoalPaise,
      status: _parseNullableString(
        json['connection_status'] ??
            json['request_status'] ??
            json['link_status'] ??
            json['status'] ??
            (json['is_connected'] == true || json['connected'] == true
                ? 'connected'
                : (json['is_connected'] == false ? 'pending' : null)),
      ),
      createdAt: _parseNullableString(
        json['invited_at'] ?? json['created_at'] ?? json['createdAt'],
      ),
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
  final String? status;
  final String? billUrl;
  final String? billName;
  final int? linkedTxId;

  const PeopleTransactionRecord({
    required this.id,
    this.personId,
    this.personName,
    required this.type,
    required this.amountPaise,
    this.date,
    this.notes,
    this.classification,
    this.status,
    this.billUrl,
    this.billName,
    this.linkedTxId,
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
        json['description'] ?? json['notes'] ?? json['note'] ?? json['memo'],
      ),
      classification: _parseNullableString(
        json['classification'] ?? json['category'],
      ),
      status: _parseNullableString(json['status']),
      billUrl: _parseNullableString(json['bill_url']),
      billName: _parseNullableString(json['bill_name']),
      linkedTxId: _parseNullableInt(
        json['linked_tx_id'],
        fieldName: 'linked_tx_id',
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
        json['person_id'] ??
            json['contact_id'] ??
            json['personId'] ??
            personMap?['id'],
        fieldName: 'person_id',
      ),
      personName: _parseNullableString(
        json['person_name'] ??
            json['target_contact'] ??
            json['personName'] ??
            json['contact_name'] ??
            personMap?['name'],
      ),
      amountPaise: MoneyAmount.parseJsonNullablePaise(
        json['amount'] ?? json['claim_cap'],
        fieldName: 'amount',
      ),
      dueDate: _parseNullableString(
        json['due_date'] ?? json['maturity_date'] ?? json['dueDate'],
      ),
      note: _parseNullableString(
        json['title'] ??
            json['memo_label'] ??
            json['message'] ??
            json['note'] ??
            json['memo'],
      ),
      status: rawStatus,
      isCompleted: completedFlag,
    );
  }
}

@immutable
class FinancialGroupMember {
  final int id;
  final int? userId;
  final String name;
  final String? bnxmail;
  final String? role;
  final String? status;
  final String? note;
  final double? privateNoteAmount;
  final String? privateNoteText;
  final int? balancePaise;

  const FinancialGroupMember({
    required this.id,
    this.userId,
    required this.name,
    this.bnxmail,
    this.role,
    this.status,
    this.note,
    this.privateNoteAmount,
    this.privateNoteText,
    this.balancePaise,
  });

  factory FinancialGroupMember.fromJson(Map<String, dynamic> json) {
    final user = json['user'];
    final userMap = user is Map<String, dynamic> ? user : null;
    final idRaw = json['id'] ?? json['member_id'] ?? userMap?['id'];
    final nameRaw =
        json['name'] ?? userMap?['name'] ?? json['bnxmail'] ?? 'Member';

    final rawPrivateNote =
        json['private_note'] ?? json['privateNote'] ?? json['note'];
    final privateNoteMap = rawPrivateNote is Map
        ? (rawPrivateNote is Map<String, dynamic>
              ? rawPrivateNote
              : Map<String, dynamic>.from(rawPrivateNote))
        : null;
    final rawAmt = privateNoteMap?['amount'] ?? json['private_note_amount'];
    var parsedNoteAmt = rawAmt != null
        ? double.tryParse(rawAmt.toString().trim())
        : null;
    var parsedNoteText = _parseNullableString(
      privateNoteMap?['notes'] ??
          privateNoteMap?['note'] ??
          json['private_note_notes'] ??
          (rawPrivateNote is String ? rawPrivateNote : null),
    );
    if (parsedNoteAmt == null && parsedNoteText != null) {
      final m = RegExp(r'^₹\s*([0-9,.]+)(?:\s*[•\-]\s*(.*))?$')
          .firstMatch(parsedNoteText);
      if (m != null) {
        parsedNoteAmt = double.tryParse(
          (m.group(1) ?? '').replaceAll(',', '').trim(),
        );
        final memo = (m.group(2) ?? '').trim();
        parsedNoteText = memo.isEmpty ? null : memo;
      }
    }

    return FinancialGroupMember(
      id: _parseRequiredInt(idRaw, fieldName: 'id'),
      userId: _parseNullableInt(
        json['user_id'] ?? userMap?['id'],
        fieldName: 'user_id',
      ),
      name: _parseRequiredString(nameRaw, fieldName: 'name'),
      bnxmail: _parseNullableString(json['bnxmail'] ?? userMap?['bnxmail']),
      role: _parseNullableString(json['role']),
      status: _parseNullableString(
        json['status'] ?? json['invite_status'] ?? json['membership_status'],
      ),
      note: parsedNoteText,
      privateNoteAmount: parsedNoteAmt,
      privateNoteText: parsedNoteText,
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
  final String? type;
  final String? category;

  const FinancialGroupTransaction({
    required this.id,
    required this.amountPaise,
    this.description,
    this.paidBy,
    this.date,
    this.type,
    this.category,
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
      description: _parseNullableString(
        json['title'] ?? json['description'] ?? json['note'],
      ),
      paidBy: _parseNullableString(
        json['paid_by_name'] ?? json['paid_by'] ?? json['paid_by_member_id'],
      ),
      date: _parseNullableString(json['date'] ?? json['created_at']),
      type: _parseNullableString(json['type']),
      category: _parseNullableString(json['category']),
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
  final int? pendingMemberCount;
  final int? totalMembers;
  final int? totalPoolPaise;
  final int? targetPoolPaise;
  final int? totalContributedPaise;
  final int? totalExpensesPaise;
  final int? totalLoansPaise;
  final String? groupType;
  final String? myStatus;
  final String? myRole;
  final String? inviterName;
  final String? inviterEmail;

  const FinancialGroup({
    required this.id,
    required this.name,
    this.description,
    this.members = const [],
    this.transactions = const [],
    this.memberCount,
    this.pendingMemberCount,
    this.totalMembers,
    this.totalPoolPaise,
    this.targetPoolPaise,
    this.totalContributedPaise,
    this.totalExpensesPaise,
    this.totalLoansPaise,
    this.groupType,
    this.myStatus,
    this.myRole,
    this.inviterName,
    this.inviterEmail,
  });

  int get effectiveMemberCount =>
      totalMembers ?? memberCount ?? members.length;

  PeopleConnectionRequest? toPendingInvite({String? currentUserEmail}) {
    final normalizedEmail = currentUserEmail?.trim().toLowerCase();
    FinancialGroupMember? matchingMember;
    if (normalizedEmail != null && normalizedEmail.isNotEmpty) {
      for (final m in members) {
        if (m.bnxmail?.trim().toLowerCase() == normalizedEmail) {
          matchingMember = m;
          break;
        }
      }
    }
    final statusStr =
        (myStatus ?? matchingMember?.status ?? '').trim().toLowerCase();
    if (!statusStr.contains('pend') && !statusStr.contains('invit')) {
      return null;
    }

    String sender = (inviterName ?? '').trim();
    String? senderMail = inviterEmail;
    if (sender.isEmpty) {
      for (final m in members) {
        final r = (m.role ?? '').toLowerCase();
        if (r.contains('admin') || r.contains('creator') || r.contains('owner')) {
          sender = m.name;
          senderMail ??= m.bnxmail;
          break;
        }
      }
    }

    return PeopleConnectionRequest(
      id: id,
      senderName: sender.isEmpty ? 'Group Admin' : sender,
      senderBnxmail: senderMail,
      requestType: 'group',
      groupId: id,
      groupName: name,
      groupType: groupType,
      description: description,
      role: myRole ?? matchingMember?.role ?? 'MEMBER',
      poolGoalPaise: targetPoolPaise,
      status: 'pending',
    );
  }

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
      pendingMemberCount: _parseNullableInt(
        json['pending_member_count'] ?? json['pendingMemberCount'],
        fieldName: 'pending_member_count',
      ),
      totalMembers: _parseNullableInt(
        json['total_members'] ?? json['totalMembers'],
        fieldName: 'total_members',
      ),
      totalPoolPaise: MoneyAmount.parseJsonNullablePaise(
        json['total_pool'] ??
            json['total_amount'] ??
            json['total_contributed'],
        fieldName: 'total_pool',
      ),
      targetPoolPaise: MoneyAmount.parseJsonNullablePaise(
        json['target_pool'] ?? json['pool_goal'] ?? json['target_amount'],
        fieldName: 'target_pool',
      ),
      totalContributedPaise: MoneyAmount.parseJsonNullablePaise(
        json['total_contributed'],
        fieldName: 'total_contributed',
      ),
      totalExpensesPaise: MoneyAmount.parseJsonNullablePaise(
        json['total_expenses'],
        fieldName: 'total_expenses',
      ),
      totalLoansPaise: MoneyAmount.parseJsonNullablePaise(
        json['total_loans'],
        fieldName: 'total_loans',
      ),
      groupType: _parseNullableString(
        json['group_type'] ?? json['type'] ?? json['model'],
      ),
      myStatus: _parseNullableString(
        json['my_membership_status'] ??
            json['my_status'] ??
            json['membership_status'] ??
            json['invite_status'] ??
            json['user_status'] ??
            json['status'],
      ),
      myRole: _parseNullableString(json['my_role'] ?? json['role']),
      inviterName: _parseNullableString(
        json['inviter_name'] ??
            json['invited_by_name'] ??
            json['invited_by'] ??
            json['owner_name'] ??
            json['creator_name'],
      ),
      inviterEmail: _parseNullableString(
        json['inviter_bnxmail'] ??
            json['invited_by_email'] ??
            json['owner_bnxmail'] ??
            json['creator_email'],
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
