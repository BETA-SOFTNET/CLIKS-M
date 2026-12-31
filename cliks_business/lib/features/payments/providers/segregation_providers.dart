import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/sync/app_data_sync_service.dart';
import '../models/segregation_models.dart';
import '../models/transaction_models.dart';
import '../repositories/segregation_repository.dart';
import 'transaction_providers.dart';

final segregationRepositoryProvider = Provider<SegregationRepository>((ref) {
  final accountKey = ref
      .watch(transactionAccountContextProvider)
      .userAccountKey;
  return SegregationRepository(accountKey: accountKey);
});

enum SegregationDataStatus { noAccountSelected, loading, loaded, empty, error }

@immutable
class GoalWalletsState {
  final SegregationDataStatus status;
  final List<GoalWallet> wallets;
  final String? errorMessage;
  final String? accountKey;

  const GoalWalletsState({
    required this.status,
    this.wallets = const [],
    this.errorMessage,
    this.accountKey,
  });

  factory GoalWalletsState.noAccountSelected() =>
      const GoalWalletsState(status: SegregationDataStatus.noAccountSelected);

  factory GoalWalletsState.loading({String? accountKey}) => GoalWalletsState(
    status: SegregationDataStatus.loading,
    accountKey: accountKey,
  );

  factory GoalWalletsState.loaded({
    required List<GoalWallet> wallets,
    required String accountKey,
  }) => GoalWalletsState(
    status: wallets.isEmpty
        ? SegregationDataStatus.empty
        : SegregationDataStatus.loaded,
    wallets: List<GoalWallet>.unmodifiable(wallets),
    accountKey: accountKey,
  );

  factory GoalWalletsState.error({
    required String message,
    required String accountKey,
  }) => GoalWalletsState(
    status: SegregationDataStatus.error,
    errorMessage: message,
    accountKey: accountKey,
  );
}

class GoalWalletsNotifier extends StateNotifier<GoalWalletsState> {
  final SegregationRepository _repository;
  final TransactionAccountContext _context;
  int _generation = 0;

  GoalWalletsNotifier(this._repository, this._context)
    : super(
        _context.isAccountSelected
            ? GoalWalletsState.loading(accountKey: _context.userAccountKey)
            : GoalWalletsState.noAccountSelected(),
      ) {
    if (_context.isAccountSelected) {
      refresh();
    }
  }

  Future<void> refresh() async {
    if (!_context.isAccountSelected) {
      state = GoalWalletsState.noAccountSelected();
      return;
    }

    final targetKey = _context.userAccountKey;
    final gen = ++_generation;
    state = GoalWalletsState.loading(accountKey: targetKey);

    try {
      final wallets = await _repository.listWallets();
      if (!mounted ||
          gen != _generation ||
          targetKey != _context.userAccountKey) {
        return;
      }
      state = GoalWalletsState.loaded(wallets: wallets, accountKey: targetKey);
    } on ApiException catch (e) {
      if (!mounted ||
          gen != _generation ||
          targetKey != _context.userAccountKey) {
        return;
      }
      state = GoalWalletsState.error(message: e.message, accountKey: targetKey);
    } catch (_) {
      if (!mounted ||
          gen != _generation ||
          targetKey != _context.userAccountKey) {
        return;
      }
      state = GoalWalletsState.error(
        message: 'Failed to load goal wallets. Please try again.',
        accountKey: targetKey,
      );
    }
  }
}

final goalWalletsProvider =
    StateNotifierProvider.autoDispose<GoalWalletsNotifier, GoalWalletsState>((
      ref,
    ) {
      final repo = ref.watch(segregationRepositoryProvider);
      final ctx = ref.watch(transactionAccountContextProvider);
      return GoalWalletsNotifier(repo, ctx);
    });

class SegregationMutationException implements Exception {
  final String message;
  const SegregationMutationException(this.message);
  @override
  String toString() => message;
}

class SegregationMutationController {
  final Ref _ref;
  const SegregationMutationController(this._ref);

  TransactionAccountContext _requireContext() {
    final ctx = _ref.read(transactionAccountContextProvider);
    if (!ctx.isAccountSelected) {
      throw const SegregationMutationException(
        'Select an account before performing this action.',
      );
    }
    return ctx;
  }

  void _refreshIfSameContext(String startingKey) {
    if (_ref.read(transactionAccountContextProvider).userAccountKey ==
        startingKey) {
      _ref.invalidate(goalWalletsProvider);
      _ref.read(appDataSyncServiceProvider).invalidateFinancialSummaries();
    }
  }

  Future<GoalWallet> createWallet({
    required String name,
    required int targetAmountPaise,
    required String targetDate,
    String? description,
  }) async {
    final ctx = _requireContext();
    final repo = _ref.read(segregationRepositoryProvider);
    try {
      final created = await repo.createWallet(
        name: name,
        targetAmountPaise: targetAmountPaise,
        targetDate: targetDate,
        description: description,
      );
      _refreshIfSameContext(ctx.userAccountKey);
      return created;
    } on ApiException catch (e) {
      throw SegregationMutationException(e.message);
    }
  }

  Future<GoalWallet> updateWallet({
    required int walletId,
    required String name,
    required int targetAmountPaise,
    String? description,
  }) async {
    final ctx = _requireContext();
    final repo = _ref.read(segregationRepositoryProvider);
    try {
      final updated = await repo.updateWallet(
        walletId: walletId,
        name: name,
        targetAmountPaise: targetAmountPaise,
        description: description,
      );
      _refreshIfSameContext(ctx.userAccountKey);
      return updated;
    } on ApiException catch (e) {
      throw SegregationMutationException(e.message);
    }
  }

  Future<int?> claimWallet(int walletId) async {
    final ctx = _requireContext();
    final repo = _ref.read(segregationRepositoryProvider);
    try {
      final claimedPaise = await repo.claimWallet(walletId);
      _refreshIfSameContext(ctx.userAccountKey);
      return claimedPaise;
    } on ApiException catch (e) {
      throw SegregationMutationException(e.message);
    }
  }

  Future<int?> recordTransaction({
    required int walletId,
    required String type,
    required int amountPaise,
    String? notes,
  }) async {
    final ctx = _requireContext();
    final repo = _ref.read(segregationRepositoryProvider);
    try {
      final updatedPaise = await repo.recordTransaction(
        walletId: walletId,
        type: type,
        amountPaise: amountPaise,
        notes: notes,
      );
      _refreshIfSameContext(ctx.userAccountKey);
      return updatedPaise;
    } on ApiException catch (e) {
      throw SegregationMutationException(e.message);
    }
  }

  Future<void> deleteWallet(int walletId) async {
    final ctx = _requireContext();
    final repo = _ref.read(segregationRepositoryProvider);
    try {
      await repo.deleteWallet(walletId);
      _refreshIfSameContext(ctx.userAccountKey);
    } on ApiException catch (e) {
      throw SegregationMutationException(e.message);
    }
  }
}

final segregationMutationProvider = Provider<SegregationMutationController>((
  ref,
) {
  return SegregationMutationController(ref);
});
