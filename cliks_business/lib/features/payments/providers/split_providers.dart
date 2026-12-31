import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/sync/app_data_sync_service.dart';
import '../models/split_models.dart';
import '../models/transaction_models.dart';
import '../repositories/split_repository.dart';
import 'transaction_providers.dart';

final splitRepositoryProvider = Provider<SplitRepository>((ref) {
  final accountKey = ref
      .watch(transactionAccountContextProvider)
      .userAccountKey;
  return SplitRepository(accountKey: accountKey);
});

enum SplitDataStatus { noAccountSelected, loading, loaded, empty, error }

@immutable
class SplitGroupsState {
  final SplitDataStatus status;
  final List<SplitGroup> groups;
  final String? errorMessage;
  final String? accountKey;

  const SplitGroupsState({
    required this.status,
    this.groups = const [],
    this.errorMessage,
    this.accountKey,
  });

  factory SplitGroupsState.noAccountSelected() =>
      const SplitGroupsState(status: SplitDataStatus.noAccountSelected);

  factory SplitGroupsState.loading({String? accountKey}) =>
      SplitGroupsState(status: SplitDataStatus.loading, accountKey: accountKey);

  factory SplitGroupsState.loaded({
    required List<SplitGroup> groups,
    required String accountKey,
  }) => SplitGroupsState(
    status: groups.isEmpty ? SplitDataStatus.empty : SplitDataStatus.loaded,
    groups: List<SplitGroup>.unmodifiable(groups),
    accountKey: accountKey,
  );

  factory SplitGroupsState.error({
    required String message,
    required String accountKey,
  }) => SplitGroupsState(
    status: SplitDataStatus.error,
    errorMessage: message,
    accountKey: accountKey,
  );
}

class SplitGroupsNotifier extends StateNotifier<SplitGroupsState> {
  final SplitRepository _repository;
  final TransactionAccountContext _context;
  int _generation = 0;

  SplitGroupsNotifier(this._repository, this._context)
    : super(
        _context.isAccountSelected
            ? SplitGroupsState.loading(accountKey: _context.userAccountKey)
            : SplitGroupsState.noAccountSelected(),
      ) {
    if (_context.isAccountSelected) {
      refresh();
    }
  }

  Future<void> refresh() async {
    if (!_context.isAccountSelected) {
      state = SplitGroupsState.noAccountSelected();
      return;
    }

    final targetKey = _context.userAccountKey;
    final gen = ++_generation;
    state = SplitGroupsState.loading(accountKey: targetKey);

    try {
      final groups = await _repository.listSplits();
      if (!mounted ||
          gen != _generation ||
          targetKey != _context.userAccountKey) {
        return;
      }
      state = SplitGroupsState.loaded(groups: groups, accountKey: targetKey);
    } on ApiException catch (e) {
      if (!mounted ||
          gen != _generation ||
          targetKey != _context.userAccountKey) {
        return;
      }
      state = SplitGroupsState.error(message: e.message, accountKey: targetKey);
    } catch (_) {
      if (!mounted ||
          gen != _generation ||
          targetKey != _context.userAccountKey) {
        return;
      }
      state = SplitGroupsState.error(
        message: 'Failed to load split expenses.',
        accountKey: targetKey,
      );
    }
  }
}

final splitGroupsProvider =
    StateNotifierProvider.autoDispose<SplitGroupsNotifier, SplitGroupsState>((
      ref,
    ) {
      final repo = ref.watch(splitRepositoryProvider);
      final ctx = ref.watch(transactionAccountContextProvider);
      return SplitGroupsNotifier(repo, ctx);
    });

class SplitMutationException implements Exception {
  final String message;
  const SplitMutationException(this.message);
  @override
  String toString() => message;
}

class SplitMutationController {
  final Ref _ref;
  const SplitMutationController(this._ref);

  TransactionAccountContext _requireContext() {
    final ctx = _ref.read(transactionAccountContextProvider);
    if (!ctx.isAccountSelected) {
      throw const SplitMutationException(
        'Select an account before performing this action.',
      );
    }
    return ctx;
  }

  void _refreshIfSameContext(String startingKey) {
    if (_ref.read(transactionAccountContextProvider).userAccountKey ==
        startingKey) {
      _ref.invalidate(splitGroupsProvider);
      _ref.read(appDataSyncServiceProvider).invalidateFinancialSummaries();
    }
  }

  Future<SplitGroup> createSplit({
    required String title,
    required List<Map<String, String>> participants,
  }) async {
    final ctx = _requireContext();
    try {
      final created = await _ref
          .read(splitRepositoryProvider)
          .createSplit(title: title, participants: participants);
      _refreshIfSameContext(ctx.userAccountKey);
      return created;
    } on ApiException catch (e) {
      throw SplitMutationException(e.message);
    }
  }

  Future<void> updateSplit({
    required String splitId,
    required String title,
    String? description,
  }) async {
    final ctx = _requireContext();
    try {
      await _ref
          .read(splitRepositoryProvider)
          .updateSplit(
            splitId: splitId,
            title: title,
            description: description,
          );
      _refreshIfSameContext(ctx.userAccountKey);
    } on ApiException catch (e) {
      throw SplitMutationException(e.message);
    }
  }

  Future<void> deleteSplit(String splitId) async {
    final ctx = _requireContext();
    try {
      await _ref.read(splitRepositoryProvider).deleteSplit(splitId);
      _refreshIfSameContext(ctx.userAccountKey);
    } on ApiException catch (e) {
      throw SplitMutationException(e.message);
    }
  }

  Future<SplitExpenseEntry?> addExpense({
    required String splitId,
    required String description,
    required int amountPaise,
    required dynamic paidBy,
    String splitType = 'equal',
    String? date,
    Map<String, double>? shares,
    String? documentName,
    String? documentUrl,
  }) async {
    final ctx = _requireContext();
    try {
      final created = await _ref
          .read(splitRepositoryProvider)
          .addExpense(
            splitId: splitId,
            description: description,
            amountPaise: amountPaise,
            paidBy: paidBy,
            splitType: splitType,
            date: date,
            shares: shares,
            documentName: documentName,
            documentUrl: documentUrl,
          );
      _refreshIfSameContext(ctx.userAccountKey);
      return created;
    } on ApiException catch (e) {
      throw SplitMutationException(e.message);
    }
  }

  Future<void> deleteExpense({
    required String splitId,
    required String expenseId,
  }) async {
    final ctx = _requireContext();
    try {
      await _ref
          .read(splitRepositoryProvider)
          .deleteExpense(splitId: splitId, expenseId: expenseId);
      _refreshIfSameContext(ctx.userAccountKey);
    } on ApiException catch (e) {
      throw SplitMutationException(e.message);
    }
  }

  Future<void> inviteParticipant({
    required String splitId,
    required String bnxmail,
    String? name,
    String? role,
  }) async {
    final ctx = _requireContext();
    try {
      await _ref
          .read(splitRepositoryProvider)
          .inviteParticipant(
            splitId: splitId,
            bnxmail: bnxmail,
            name: name,
            role: role,
          );
      _refreshIfSameContext(ctx.userAccountKey);
    } on ApiException catch (e) {
      throw SplitMutationException(e.message);
    }
  }

  Future<void> respondToInvitation({
    required String splitId,
    required String action,
    String? email,
    String? memberId,
  }) async {
    final ctx = _requireContext();
    try {
      await _ref
          .read(splitRepositoryProvider)
          .respondToInvitation(
            splitId: splitId,
            action: action,
            email: email,
            memberId: memberId,
          );
      _refreshIfSameContext(ctx.userAccountKey);
    } on ApiException catch (e) {
      throw SplitMutationException(e.message);
    }
  }

  Future<void> removeParticipant({
    required String splitId,
    required String participantId,
  }) async {
    final ctx = _requireContext();
    try {
      await _ref
          .read(splitRepositoryProvider)
          .removeParticipant(splitId: splitId, participantId: participantId);
      _refreshIfSameContext(ctx.userAccountKey);
    } on ApiException catch (e) {
      throw SplitMutationException(e.message);
    }
  }

  Future<SplitGroup?> updateMemberRole({
    required String splitId,
    String? memberId,
    String? email,
    required String role,
  }) async {
    final ctx = _requireContext();
    try {
      final updated = await _ref.read(splitRepositoryProvider).updateMemberRole(
            splitId: splitId,
            memberId: memberId,
            email: email,
            role: role,
          );
      _refreshIfSameContext(ctx.userAccountKey);
      return updated;
    } on ApiException catch (e) {
      throw SplitMutationException(e.message);
    }
  }
}

final splitMutationProvider = Provider<SplitMutationController>((ref) {
  return SplitMutationController(ref);
});
