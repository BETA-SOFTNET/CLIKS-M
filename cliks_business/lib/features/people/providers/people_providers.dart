import 'package:bit_tool_module/bit_tool_module.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/network/api_exception.dart';
import '../../payments/models/transaction_models.dart';
import '../../payments/providers/transaction_providers.dart';
import '../models/people_models.dart';
import '../repositories/people_repository.dart';

final peopleRepositoryProvider = Provider<PeopleRepository>((ref) {
  final accountKey = ref
      .watch(transactionAccountContextProvider)
      .userAccountKey;
  return PeopleRepository(accountKey: accountKey);
});

enum PeopleDataStatus { noAccountSelected, loading, loaded, empty, error }

@immutable
class PeopleListState<T> {
  final PeopleDataStatus status;
  final List<T> items;
  final String? errorMessage;
  final String? accountKey;

  const PeopleListState({
    required this.status,
    this.items = const [],
    this.errorMessage,
    this.accountKey,
  });

  factory PeopleListState.noAccountSelected() =>
      const PeopleListState(status: PeopleDataStatus.noAccountSelected);

  factory PeopleListState.loading({String? accountKey}) =>
      PeopleListState(status: PeopleDataStatus.loading, accountKey: accountKey);

  factory PeopleListState.loaded({
    required List<T> items,
    required String accountKey,
  }) => PeopleListState(
    status: items.isEmpty ? PeopleDataStatus.empty : PeopleDataStatus.loaded,
    items: List<T>.unmodifiable(items),
    accountKey: accountKey,
  );

  factory PeopleListState.error({
    required String message,
    required String accountKey,
  }) => PeopleListState(
    status: PeopleDataStatus.error,
    errorMessage: message,
    accountKey: accountKey,
  );
}

class PeopleListNotifier<T> extends StateNotifier<PeopleListState<T>> {
  final PeopleRepository _repository;
  final TransactionAccountContext _context;
  final Future<List<T>> Function(PeopleRepository repo) _fetcher;
  int _generation = 0;

  PeopleListNotifier(this._repository, this._context, this._fetcher)
    : super(
        _context.isAccountSelected
            ? PeopleListState<T>.loading(accountKey: _context.userAccountKey)
            : PeopleListState<T>.noAccountSelected(),
      ) {
    if (_context.isAccountSelected) {
      refresh();
    }
  }

  Future<void> refresh() async {
    if (!_context.isAccountSelected) {
      state = PeopleListState<T>.noAccountSelected();
      return;
    }

    final targetKey = _context.userAccountKey;
    final gen = ++_generation;
    state = PeopleListState<T>.loading(accountKey: targetKey);

    try {
      final items = await _fetcher(_repository);
      if (!mounted ||
          gen != _generation ||
          targetKey != _context.userAccountKey) {
        return;
      }
      state = PeopleListState<T>.loaded(items: items, accountKey: targetKey);
    } on ApiException catch (e) {
      if (!mounted ||
          gen != _generation ||
          targetKey != _context.userAccountKey) {
        return;
      }
      state = PeopleListState<T>.error(
        message: e.message,
        accountKey: targetKey,
      );
    } catch (_) {
      if (!mounted ||
          gen != _generation ||
          targetKey != _context.userAccountKey) {
        return;
      }
      state = PeopleListState<T>.error(
        message: 'Failed to load data. Please try again.',
        accountKey: targetKey,
      );
    }
  }
}

final peopleSummaryProvider = StateProvider<PeopleListSummary?>((ref) => null);

final peopleContactsProvider =
    StateNotifierProvider.autoDispose<
      PeopleListNotifier<PeopleContact>,
      PeopleListState<PeopleContact>
    >((ref) {
      final repo = ref.watch(peopleRepositoryProvider);
      final ctx = ref.watch(transactionAccountContextProvider);
      return PeopleListNotifier<PeopleContact>(
        repo,
        ctx,
        (r) async {
          final res = await r.listPeopleWithSummary();
          ref.read(peopleSummaryProvider.notifier).state = res.summary;
          return res.items;
        },
      );
    });

final peopleGroupsProvider =
    StateNotifierProvider.autoDispose<
      PeopleListNotifier<FinancialGroup>,
      PeopleListState<FinancialGroup>
    >((ref) {
      final repo = ref.watch(peopleRepositoryProvider);
      final ctx = ref.watch(transactionAccountContextProvider);
      return PeopleListNotifier<FinancialGroup>(
        repo,
        ctx,
        (r) => r.listGroups(),
      );
    });

final peopleIncomingRequestsProvider =
    StateNotifierProvider.autoDispose<
      PeopleListNotifier<PeopleConnectionRequest>,
      PeopleListState<PeopleConnectionRequest>
    >((ref) {
      final repo = ref.watch(peopleRepositoryProvider);
      final ctx = ref.watch(transactionAccountContextProvider);
      return PeopleListNotifier<PeopleConnectionRequest>(
        repo,
        ctx,
        (r) => r.listIncomingRequests(),
      );
    });

final peopleTransactionsProvider =
    StateNotifierProvider.autoDispose<
      PeopleListNotifier<PeopleTransactionRecord>,
      PeopleListState<PeopleTransactionRecord>
    >((ref) {
      final repo = ref.watch(peopleRepositoryProvider);
      final ctx = ref.watch(transactionAccountContextProvider);
      return PeopleListNotifier<PeopleTransactionRecord>(
        repo,
        ctx,
        (r) => r.listTransactions(),
      );
    });

final peopleRemindersProvider =
    StateNotifierProvider.autoDispose<
      PeopleListNotifier<PeopleReminderRecord>,
      PeopleListState<PeopleReminderRecord>
    >((ref) {
      final repo = ref.watch(peopleRepositoryProvider);
      final ctx = ref.watch(transactionAccountContextProvider);
      return PeopleListNotifier<PeopleReminderRecord>(
        repo,
        ctx,
        (r) => r.listReminders(),
      );
    });

final peopleGroupDetailProvider = FutureProvider.autoDispose
    .family<FinancialGroup, int>((ref, groupId) async {
      final ctx = ref.watch(transactionAccountContextProvider);
      if (!ctx.isAccountSelected) {
        throw const ApiException(
          statusCode: 0,
          message: 'Select an account to view group details.',
        );
      }
      final repo = ref.watch(peopleRepositoryProvider);
      return repo.getGroupDetails(groupId);
    });

final personTransactionsProvider = FutureProvider.autoDispose
    .family<List<PeopleTransactionRecord>, int>((ref, personId) async {
      final ctx = ref.watch(transactionAccountContextProvider);
      if (!ctx.isAccountSelected) {
        throw const ApiException(
          statusCode: 0,
          message: 'Select an account to view transactions.',
        );
      }
      final repo = ref.watch(peopleRepositoryProvider);
      return repo.listTransactions(personId: personId);
    });

class PeopleMutationException implements Exception {
  final String message;
  const PeopleMutationException(this.message);
  @override
  String toString() => message;
}

class PeopleMutationController {
  final Ref _ref;
  PeopleMutationController(this._ref);

  TransactionAccountContext _requireActiveContext() {
    final ctx = _ref.read(transactionAccountContextProvider);
    if (!ctx.isAccountSelected) {
      throw const PeopleMutationException(
        'Select an account before performing this action.',
      );
    }
    return ctx;
  }

  void _refreshIfSameContext(String startingAccountKey) {
    final current = _ref.read(transactionAccountContextProvider);
    if (current.userAccountKey != startingAccountKey) {
      return;
    }
    _ref.invalidate(peopleContactsProvider);
    _ref.invalidate(peopleGroupsProvider);
    _ref.invalidate(peopleIncomingRequestsProvider);
    _ref.invalidate(peopleTransactionsProvider);
    _ref.invalidate(peopleRemindersProvider);
  }

  Future<void> _syncContactToBitTool({
    required int externalId,
    required String name,
    required String roleType,
    String? company,
    required String phone,
    required String bnxmail,
  }) async {
    try {
      final cleanEmail = bnxmail.trim().toLowerCase();
      final cleanPhone = phone.trim();
      final cleanExternalId = externalId.toString();
      final existing = _ref.read(bitToolContactsProvider).contacts;
      final alreadyExists = existing.any((c) {
        final idMatch = c.id.isNotEmpty && c.id == cleanExternalId;
        final emailMatch =
            cleanEmail.isNotEmpty && c.email.trim().toLowerCase() == cleanEmail;
        final phoneMatch =
            cleanPhone.isNotEmpty && c.phone.trim() == cleanPhone;
        return idMatch || emailMatch || phoneMatch;
      });
      if (alreadyExists) return;

      final parts = name.trim().split(RegExp(r'\s+'));
      final firstName = parts.isNotEmpty ? parts.first : name.trim();
      final lastName = parts.length > 1 ? parts.sublist(1).join(' ') : '';

      await _ref.read(bitToolContactsProvider.notifier).addContact(
            firstName: firstName,
            lastName: lastName,
            email: bnxmail.trim(),
            phone: cleanPhone,
            company: company?.trim() ?? '',
            role: roleType.trim().toLowerCase(),
          );
    } catch (_) {
      // Keep People contact creation resilient if BIT Tool sync fails.
    }
  }

  Future<PeopleContact> createPerson({
    required String name,
    required String roleType,
    String? company,
    required String phone,
    required String bnxmail,
  }) async {
    final ctx = _requireActiveContext();
    final repo = _ref.read(peopleRepositoryProvider);
    try {
      final created = await repo.createPerson(
        name: name,
        roleType: roleType,
        company: company,
        phone: phone,
        bnxmail: bnxmail,
      );
      await _syncContactToBitTool(
        externalId: created.id,
        name: created.name,
        roleType: created.classification ?? roleType,
        company: created.company ?? company,
        phone: created.phone ?? phone,
        bnxmail: created.displayEmail.isNotEmpty
            ? created.displayEmail
            : bnxmail,
      );
      _refreshIfSameContext(ctx.userAccountKey);
      return created;
    } on ApiException catch (e) {
      throw PeopleMutationException(e.message);
    }
  }

  Future<PeopleContact> updatePerson({
    required int personId,
    required String name,
    required String roleType,
    String? company,
    required String phone,
    required String bnxmail,
  }) async {
    final ctx = _requireActiveContext();
    final repo = _ref.read(peopleRepositoryProvider);
    try {
      final updated = await repo.updatePerson(
        personId: personId,
        name: name,
        roleType: roleType,
        company: company,
        phone: phone,
        bnxmail: bnxmail,
      );
      _refreshIfSameContext(ctx.userAccountKey);
      return updated;
    } on ApiException catch (e) {
      throw PeopleMutationException(e.message);
    }
  }

  Future<void> deletePerson(int personId) async {
    final ctx = _requireActiveContext();
    final repo = _ref.read(peopleRepositoryProvider);
    try {
      await repo.deletePerson(personId);
      _refreshIfSameContext(ctx.userAccountKey);
    } on ApiException catch (e) {
      throw PeopleMutationException(e.message);
    }
  }

  Future<void> respondToRequest({
    required int requestId,
    required String action,
    int? groupId,
    bool isGroupInvite = false,
  }) async {
    final ctx = _requireActiveContext();
    final repo = _ref.read(peopleRepositoryProvider);
    try {
      await repo.respondToRequest(
        requestId: requestId,
        action: action,
        groupId: groupId,
        isGroupInvite: isGroupInvite,
      );
      _refreshIfSameContext(ctx.userAccountKey);
    } on ApiException catch (e) {
      throw PeopleMutationException(e.message);
    }
  }

  Future<PeopleTransactionRecord> createPersonTransaction({
    required int personId,
    required String type,
    required int amountPaise,
    required String date,
    String? notes,
  }) async {
    final ctx = _requireActiveContext();
    final repo = _ref.read(peopleRepositoryProvider);
    try {
      final created = await repo.createPersonTransaction(
        personId: personId,
        type: type,
        amountPaise: amountPaise,
        date: date,
        notes: notes,
      );
      if (_ref.read(transactionAccountContextProvider).userAccountKey ==
          ctx.userAccountKey) {
        _ref.invalidate(personTransactionsProvider(personId));
        _refreshIfSameContext(ctx.userAccountKey);
      }
      return created;
    } on ApiException catch (e) {
      throw PeopleMutationException(e.message);
    }
  }

  Future<void> updateTransaction({
    required int transactionId,
    required int personId,
    required String type,
    required int amountPaise,
    required String date,
    String? notes,
  }) async {
    final ctx = _requireActiveContext();
    final repo = _ref.read(peopleRepositoryProvider);
    try {
      await repo.updateTransaction(
        transactionId: transactionId,
        type: type,
        amountPaise: amountPaise,
        date: date,
        notes: notes,
      );
      if (_ref.read(transactionAccountContextProvider).userAccountKey ==
          ctx.userAccountKey) {
        _ref.invalidate(personTransactionsProvider(personId));
        _refreshIfSameContext(ctx.userAccountKey);
      }
    } on ApiException catch (e) {
      throw PeopleMutationException(e.message);
    }
  }

  Future<void> deleteTransaction({
    required int transactionId,
    int? personId,
  }) async {
    final ctx = _requireActiveContext();
    final repo = _ref.read(peopleRepositoryProvider);
    try {
      await repo.deleteTransaction(transactionId, personId: personId);
      if (_ref.read(transactionAccountContextProvider).userAccountKey ==
          ctx.userAccountKey) {
        if (personId != null) {
          _ref.invalidate(personTransactionsProvider(personId));
        }
        _refreshIfSameContext(ctx.userAccountKey);
      }
    } on ApiException catch (e) {
      throw PeopleMutationException(e.message);
    }
  }

  Future<PeopleReminderRecord> createReminder({
    required int personId,
    required int amountPaise,
    required String dueDate,
    required String note,
  }) async {
    final ctx = _requireActiveContext();
    final repo = _ref.read(peopleRepositoryProvider);
    try {
      final created = await repo.createReminder(
        personId: personId,
        amountPaise: amountPaise,
        dueDate: dueDate,
        note: note,
      );
      _refreshIfSameContext(ctx.userAccountKey);
      return created;
    } on ApiException catch (e) {
      throw PeopleMutationException(e.message);
    }
  }

  Future<void> updateReminder({
    required int reminderId,
    int? amountPaise,
    String? dueDate,
    String? note,
    String? status,
  }) async {
    final ctx = _requireActiveContext();
    final repo = _ref.read(peopleRepositoryProvider);
    try {
      await repo.updateReminder(
        reminderId: reminderId,
        amountPaise: amountPaise,
        dueDate: dueDate,
        note: note,
        status: status,
      );
      _refreshIfSameContext(ctx.userAccountKey);
    } on ApiException catch (e) {
      throw PeopleMutationException(e.message);
    }
  }

  Future<void> deleteReminder(int reminderId) async {
    final ctx = _requireActiveContext();
    final repo = _ref.read(peopleRepositoryProvider);
    try {
      await repo.deleteReminder(reminderId);
      _refreshIfSameContext(ctx.userAccountKey);
    } on ApiException catch (e) {
      throw PeopleMutationException(e.message);
    }
  }

  Future<FinancialGroup> createGroup({
    required String name,
    required String description,
    String? groupType,
    double? targetAmount,
  }) async {
    final ctx = _requireActiveContext();
    final repo = _ref.read(peopleRepositoryProvider);
    try {
      final created = await repo.createGroup(
        name: name,
        description: description,
        groupType: groupType,
        targetAmount: targetAmount,
      );
      _refreshIfSameContext(ctx.userAccountKey);
      return created;
    } on ApiException catch (e) {
      throw PeopleMutationException(e.message);
    }
  }

  Future<void> deleteGroup(int groupId) async {
    final ctx = _requireActiveContext();
    final repo = _ref.read(peopleRepositoryProvider);
    try {
      await repo.deleteGroup(groupId);
      if (_ref.read(transactionAccountContextProvider).userAccountKey ==
          ctx.userAccountKey) {
        _ref.invalidate(peopleGroupDetailProvider(groupId));
        _refreshIfSameContext(ctx.userAccountKey);
      }
    } on ApiException catch (e) {
      throw PeopleMutationException(e.message);
    }
  }

  Future<void> inviteGroupMember({
    required int groupId,
    required String bnxmail,
    String? name,
    String? role,
  }) async {
    final ctx = _requireActiveContext();
    final repo = _ref.read(peopleRepositoryProvider);
    try {
      await repo.inviteGroupMember(
        groupId: groupId,
        bnxmail: bnxmail,
        name: name,
        role: role,
      );
      if (_ref.read(transactionAccountContextProvider).userAccountKey ==
          ctx.userAccountKey) {
        _ref.invalidate(peopleGroupDetailProvider(groupId));
        _refreshIfSameContext(ctx.userAccountKey);
      }
    } on ApiException catch (e) {
      throw PeopleMutationException(e.message);
    }
  }

  Future<void> removeGroupMember({
    required int groupId,
    required int memberId,
  }) async {
    final ctx = _requireActiveContext();
    final repo = _ref.read(peopleRepositoryProvider);
    try {
      await repo.removeGroupMember(groupId: groupId, memberId: memberId);
      if (_ref.read(transactionAccountContextProvider).userAccountKey ==
          ctx.userAccountKey) {
        _ref.invalidate(peopleGroupDetailProvider(groupId));
        _refreshIfSameContext(ctx.userAccountKey);
      }
    } on ApiException catch (e) {
      throw PeopleMutationException(e.message);
    }
  }

  Future<void> createGroupTransaction({
    required int groupId,
    required int amountPaise,
    required String description,
    required int paidBy,
    String? type,
    String? category,
    String? date,
  }) async {
    final ctx = _requireActiveContext();
    final repo = _ref.read(peopleRepositoryProvider);
    try {
      await repo.createGroupTransaction(
        groupId: groupId,
        amountPaise: amountPaise,
        description: description,
        paidBy: paidBy,
        type: type,
        category: category,
        date: date,
      );
      if (_ref.read(transactionAccountContextProvider).userAccountKey ==
          ctx.userAccountKey) {
        _ref.invalidate(peopleGroupDetailProvider(groupId));
        _refreshIfSameContext(ctx.userAccountKey);
      }
    } on ApiException catch (e) {
      throw PeopleMutationException(e.message);
    }
  }

  Future<void> deleteGroupTransaction({
    required int groupId,
    required int transactionId,
  }) async {
    final ctx = _requireActiveContext();
    final repo = _ref.read(peopleRepositoryProvider);
    try {
      await repo.deleteGroupTransaction(transactionId);
      if (_ref.read(transactionAccountContextProvider).userAccountKey ==
          ctx.userAccountKey) {
        _ref.invalidate(peopleGroupDetailProvider(groupId));
        _refreshIfSameContext(ctx.userAccountKey);
      }
    } on ApiException catch (e) {
      throw PeopleMutationException(e.message);
    }
  }

  Future<void> saveMemberNote({
    required int groupId,
    required int memberId,
    required double amount,
    String notes = '',
  }) async {
    final ctx = _requireActiveContext();
    final repo = _ref.read(peopleRepositoryProvider);
    try {
      await repo.saveMemberNote(
        groupId: groupId,
        memberId: memberId,
        amount: amount,
        notes: notes,
      );
      if (_ref.read(transactionAccountContextProvider).userAccountKey ==
          ctx.userAccountKey) {
        _ref.invalidate(peopleGroupDetailProvider(groupId));
      }
    } on ApiException catch (e) {
      throw PeopleMutationException(e.message);
    }
  }

  Future<void> deleteMemberNote({
    required int groupId,
    required int memberId,
  }) async {
    final ctx = _requireActiveContext();
    final repo = _ref.read(peopleRepositoryProvider);
    try {
      await repo.deleteMemberNote(
        groupId: groupId,
        memberId: memberId,
      );
      if (_ref.read(transactionAccountContextProvider).userAccountKey ==
          ctx.userAccountKey) {
        _ref.invalidate(peopleGroupDetailProvider(groupId));
      }
    } on ApiException catch (e) {
      throw PeopleMutationException(e.message);
    }
  }
}

final peopleMutationProvider = Provider<PeopleMutationController>((ref) {
  return PeopleMutationController(ref);
});
