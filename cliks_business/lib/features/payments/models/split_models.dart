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
  final String? status;
  final bool isAdmin;

  const SplitParticipant({
    this.id,
    required this.name,
    this.bnxmail,
    this.role,
    this.status,
    this.isAdmin = false,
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
        status: _parseNullableString(json['status']),
        isAdmin: json['isAdmin'] == true,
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
  final String? paidById;
  final String? paidTo;
  final String? paidToId;
  final String? splitType;
  final String? date;
  final String? attachmentUrl;
  final Map<String, int> sharesPaise;

  const SplitExpenseEntry({
    required this.id,
    required this.description,
    required this.amountPaise,
    this.paidBy,
    this.paidById,
    this.paidTo,
    this.paidToId,
    this.splitType,
    this.date,
    this.attachmentUrl,
    this.sharesPaise = const {},
  });

  bool get isSettlement {
    final idLower = id.trim().toLowerCase();
    final typeLower = (splitType ?? '').trim().toLowerCase();
    final descLower = description.trim().toLowerCase();
    return idLower.startsWith('exp-settle-') ||
        typeLower == 'settlement' ||
        descLower.startsWith('settlement');
  }

  factory SplitExpenseEntry.fromJson(Map<String, dynamic> json) {
    final amountPaise =
        MoneyAmount.parseJsonNullablePaise(
          json['amount'],
          fieldName: 'amount',
        ) ??
        0;
    final rawShares = json['shares'];
    final sharesPaise = <String, int>{};
    if (rawShares is Map) {
      for (final entry in rawShares.entries) {
        final key = entry.key.toString().trim();
        if (key.isEmpty) continue;
        final paise = MoneyAmount.parseJsonNullablePaise(
          entry.value,
          fieldName: 'shares.$key',
        );
        if (paise != null && paise > 0) {
          sharesPaise[key] = paise;
        }
      }
    }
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
      paidById: _parseNullableString(
        json['paid_by_id'] ?? json['paidById'] ?? json['paid_by'],
      ),
      paidTo: _parseNullableString(
        json['paid_to_name'] ?? json['paid_to'] ?? json['paidTo'],
      ),
      paidToId: _parseNullableString(
        json['paid_to_id'] ?? json['paidToId'] ?? json['paid_to'],
      ),
      splitType: _parseNullableString(
        json['splitType'] ?? json['split_type'] ?? json['splitMode'],
      ),
      date: _parseNullableString(json['date'] ?? json['created_at']),
      attachmentUrl: _parseNullableString(
        json['documentUrl'] ??
            json['document_url'] ??
            json['attachment_url'] ??
            json['attachment'] ??
            json['url'],
      ),
      sharesPaise: sharesPaise,
    );
  }
}

@immutable
class SplitGroup {
  final String id;
  final String title;
  final String? description;
  final String? currency;
  final String? creatorEmail;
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
    this.creatorEmail,
    required this.totalAmountPaise,
    this.myStatus,
    this.myRole,
    this.isPendingInvite = false,
    this.participants = const [],
    this.expenses = const [],
  });

  SplitParticipant? participantForEmail(String? email) {
    final target = (email ?? '').trim().toLowerCase();
    if (target.isEmpty) return null;
    for (final p in participants) {
      if ((p.bnxmail ?? '').trim().toLowerCase() == target) {
        return p;
      }
    }
    return null;
  }

  bool isCreatorForEmail(String? email) {
    final target = (email ?? '').trim().toLowerCase();
    final creator = (creatorEmail ?? '').trim().toLowerCase();
    if (target.isEmpty || creator.isEmpty) return false;
    return creator == target;
  }

  String? roleForEmail(String? email) {
    final p = participantForEmail(email);
    if (p != null) {
      if (p.role != null && p.role!.isNotEmpty) return p.role;
      return p.isAdmin ? 'admin' : 'viewer';
    }
    final target = (email ?? '').trim().toLowerCase();
    if (target.isNotEmpty &&
        (creatorEmail ?? '').trim().toLowerCase() == target) {
      return 'admin';
    }
    return myRole;
  }

  bool isPendingForEmail(String? email) {
    final p = participantForEmail(email);
    if (p != null) {
      final s = (p.status ?? '').trim().toLowerCase();
      return s.contains('pending') || s.contains('invited');
    }
    return isPendingInvite;
  }

  bool isDeclinedForEmail(String? email) {
    final p = participantForEmail(email);
    if (p != null) {
      final s = (p.status ?? '').trim().toLowerCase();
      return s.contains('declined');
    }
    return (myStatus ?? '').trim().toLowerCase().contains('declined');
  }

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
      creatorEmail: _parseNullableString(json['creator_email']),
      totalAmountPaise: totalFromField ?? computedTotal,
      myStatus: myStatus,
      myRole: myRole,
      isPendingInvite: isPendingInvite,
      participants: participants,
      expenses: expenses,
    );
  }

  String participantKey(SplitParticipant p) =>
      (p.id ?? p.bnxmail ?? p.name).trim();

  SplitParticipant? _matchParticipant(String? identifier) {
    final target = (identifier ?? '').trim().toLowerCase();
    if (target.isEmpty) return null;
    for (final p in participants) {
      if ((p.id ?? '').trim().toLowerCase() == target ||
          (p.bnxmail ?? '').trim().toLowerCase() == target ||
          p.name.trim().toLowerCase() == target) {
        return p;
      }
    }
    return null;
  }

  SplitParticipant? resolvePayer(SplitExpenseEntry entry) {
    return _matchParticipant(entry.paidById) ??
        _matchParticipant(entry.paidBy);
  }

  SplitParticipant? resolveSettlementRecipient(SplitExpenseEntry entry) {
    final direct =
        _matchParticipant(entry.paidToId) ?? _matchParticipant(entry.paidTo);
    if (direct != null) return direct;
    final match = RegExp(
      r'\bpaid\s+(.+)$',
      caseSensitive: false,
    ).firstMatch(entry.description.trim());
    if (match != null) {
      return _matchParticipant(match.group(1));
    }
    return null;
  }

  SplitBalanceSummary computeBalanceSummary({
    List<SplitMemberPair> pairs = const [],
  }) {
    final chargedMap = <String, int>{};
    final paidMap = <String, int>{};
    final settledPaidMap = <String, int>{};
    final settledReceivedMap = <String, int>{};

    for (final p in participants) {
      final k = participantKey(p);
      chargedMap[k] = 0;
      paidMap[k] = 0;
      settledPaidMap[k] = 0;
      settledReceivedMap[k] = 0;
    }

    final regularExpenses = <SplitExpenseEntry>[];
    final settlements = <SplitExpenseEntry>[];

    for (final entry in expenses) {
      if (entry.isSettlement) {
        settlements.add(entry);
        final payer = resolvePayer(entry);
        final recipient = resolveSettlementRecipient(entry);
        if (payer != null) {
          final k = participantKey(payer);
          settledPaidMap[k] = (settledPaidMap[k] ?? 0) + entry.amountPaise;
        }
        if (recipient != null) {
          final k = participantKey(recipient);
          settledReceivedMap[k] =
              (settledReceivedMap[k] ?? 0) + entry.amountPaise;
        }
      } else {
        regularExpenses.add(entry);
        if (participants.isEmpty) continue;
        final payer = resolvePayer(entry);
        if (payer != null) {
          final pk = participantKey(payer);
          paidMap[pk] = (paidMap[pk] ?? 0) + entry.amountPaise;
        }
        if (entry.sharesPaise.isNotEmpty) {
          for (final share in entry.sharesPaise.entries) {
            final target = _matchParticipant(share.key);
            if (target != null) {
              final k = participantKey(target);
              chargedMap[k] = (chargedMap[k] ?? 0) + share.value;
            }
          }
        } else {
          final count = participants.length;
          final baseShare = entry.amountPaise ~/ count;
          var remainder = entry.amountPaise % count;
          for (final p in participants) {
            final k = participantKey(p);
            final extra = remainder > 0 ? 1 : 0;
            if (remainder > 0) remainder--;
            chargedMap[k] = (chargedMap[k] ?? 0) + baseShare + extra;
          }
        }
      }
    }

    final balances = <String, SplitMemberBalance>{};
    final netByKey = <String, int>{};
    final participantByKey = <String, SplitParticipant>{};

    for (final p in participants) {
      final k = participantKey(p);
      participantByKey[k] = p;
      final charged = chargedMap[k] ?? 0;
      final paid = paidMap[k] ?? 0;
      final net =
          (paid - charged) +
          ((settledPaidMap[k] ?? 0) - (settledReceivedMap[k] ?? 0));
      balances[k] = SplitMemberBalance(
        participant: p,
        chargedPaise: charged,
        paidPaise: paid,
        netBalancePaise: net,
      );
      netByKey[k] = net;
    }

    // Apply Pair / Combine rules: combine net balances of paired members
    // under the designated payment handler for simplified debt calculation.
    final effectiveNet = Map<String, int>.from(netByKey);
    final effectiveParticipant = Map<String, SplitParticipant>.from(
      participantByKey,
    );
    for (final pair in pairs) {
      if (pair.memberKeys.length < 2) continue;
      final handler = participantByKey[pair.handlerKey];
      if (handler == null) continue;
      var combinedNet = 0;
      for (final mk in pair.memberKeys) {
        combinedNet += effectiveNet.remove(mk) ?? 0;
      }
      final label = (pair.name ?? '').trim().isNotEmpty
          ? '${handler.name} (${pair.name!.trim()})'
          : handler.name;
      effectiveParticipant[pair.handlerKey] = SplitParticipant(
        id: handler.id,
        name: label,
        bnxmail: handler.bnxmail,
        role: handler.role,
        status: handler.status,
        isAdmin: handler.isAdmin,
      );
      effectiveNet[pair.handlerKey] = combinedNet;
    }

    final debtors = <({SplitParticipant participant, int amount})>[];
    final creditors = <({SplitParticipant participant, int amount})>[];

    for (final entry in effectiveNet.entries) {
      final p = effectiveParticipant[entry.key];
      if (p == null) continue;
      final net = entry.value;
      if (net < 0) {
        debtors.add((participant: p, amount: -net));
      } else if (net > 0) {
        creditors.add((participant: p, amount: net));
      }
    }

    debtors.sort((a, b) => b.amount.compareTo(a.amount));
    creditors.sort((a, b) => b.amount.compareTo(a.amount));

    final debts = <SimplifiedDebt>[];
    var i = 0;
    var j = 0;
    final debtorRem = debtors.map((d) => d.amount).toList();
    final creditorRem = creditors.map((c) => c.amount).toList();

    while (i < debtors.length && j < creditors.length) {
      final transfer = debtorRem[i] < creditorRem[j]
          ? debtorRem[i]
          : creditorRem[j];
      if (transfer > 0) {
        debts.add(
          SimplifiedDebt(
            from: debtors[i].participant,
            to: creditors[j].participant,
            amountPaise: transfer,
          ),
        );
      }
      debtorRem[i] -= transfer;
      creditorRem[j] -= transfer;
      if (debtorRem[i] == 0) i++;
      if (creditorRem[j] == 0) j++;
    }

    final totalSettledPaise = settlements.fold<int>(
      0,
      (sum, s) => sum + s.amountPaise,
    );

    return SplitBalanceSummary(
      balancesByKey: balances,
      simplifiedDebts: debts,
      regularExpenses: regularExpenses,
      settlements: settlements,
      totalSettledPaise: totalSettledPaise,
    );
  }
}

@immutable
class SplitMemberBalance {
  final SplitParticipant participant;
  final int chargedPaise;
  final int paidPaise;
  final int netBalancePaise;

  const SplitMemberBalance({
    required this.participant,
    required this.chargedPaise,
    required this.paidPaise,
    required this.netBalancePaise,
  });
}

@immutable
class SimplifiedDebt {
  final SplitParticipant from;
  final SplitParticipant to;
  final int amountPaise;

  const SimplifiedDebt({
    required this.from,
    required this.to,
    required this.amountPaise,
  });
}

@immutable
class SplitMemberPair {
  final String? name;
  final List<String> memberKeys;
  final String handlerKey;

  const SplitMemberPair({
    this.name,
    required this.memberKeys,
    required this.handlerKey,
  });
}

@immutable
class SplitBalanceSummary {
  final Map<String, SplitMemberBalance> balancesByKey;
  final List<SimplifiedDebt> simplifiedDebts;
  final List<SplitExpenseEntry> regularExpenses;
  final List<SplitExpenseEntry> settlements;
  final int totalSettledPaise;

  const SplitBalanceSummary({
    required this.balancesByKey,
    required this.simplifiedDebts,
    required this.regularExpenses,
    required this.settlements,
    required this.totalSettledPaise,
  });
}
