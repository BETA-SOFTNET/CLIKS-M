import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/sync/app_data_sync_service.dart';
import '../models/planner_models.dart';
import '../models/transaction_models.dart';
import '../repositories/planner_repository.dart';
import 'transaction_providers.dart';

final plannerRepositoryProvider = Provider<PlannerRepository>((ref) {
  final accountKey = ref
      .watch(transactionAccountContextProvider)
      .userAccountKey;
  return PlannerRepository(accountKey: accountKey);
});

enum PlannerDataStatus { noAccountSelected, loading, loaded, empty, error }

@immutable
class PlannerListState<T> {
  final PlannerDataStatus status;
  final List<T> items;
  final String? errorMessage;
  final String? accountKey;

  const PlannerListState({
    required this.status,
    this.items = const [],
    this.errorMessage,
    this.accountKey,
  });

  factory PlannerListState.noAccountSelected() =>
      const PlannerListState(status: PlannerDataStatus.noAccountSelected);

  factory PlannerListState.loading({String? accountKey}) => PlannerListState(
    status: PlannerDataStatus.loading,
    accountKey: accountKey,
  );

  factory PlannerListState.loaded({
    required List<T> items,
    required String accountKey,
  }) => PlannerListState(
    status: items.isEmpty ? PlannerDataStatus.empty : PlannerDataStatus.loaded,
    items: List<T>.unmodifiable(items),
    accountKey: accountKey,
  );

  factory PlannerListState.error({
    required String message,
    required String accountKey,
  }) => PlannerListState(
    status: PlannerDataStatus.error,
    errorMessage: message,
    accountKey: accountKey,
  );
}

class PlannerListNotifier<T> extends StateNotifier<PlannerListState<T>> {
  final PlannerRepository _repository;
  final TransactionAccountContext _context;
  final Future<List<T>> Function(PlannerRepository repo) _fetcher;
  int _generation = 0;

  PlannerListNotifier(this._repository, this._context, this._fetcher)
    : super(
        _context.isAccountSelected
            ? PlannerListState<T>.loading(accountKey: _context.userAccountKey)
            : PlannerListState<T>.noAccountSelected(),
      ) {
    if (_context.isAccountSelected) {
      refresh();
    }
  }

  Future<void> refresh() async {
    if (!_context.isAccountSelected) {
      state = PlannerListState<T>.noAccountSelected();
      return;
    }

    final targetKey = _context.userAccountKey;
    final gen = ++_generation;
    state = PlannerListState<T>.loading(accountKey: targetKey);

    try {
      final items = await _fetcher(_repository);
      if (!mounted ||
          gen != _generation ||
          targetKey != _context.userAccountKey) {
        return;
      }
      state = PlannerListState<T>.loaded(items: items, accountKey: targetKey);
    } on ApiException catch (e) {
      if (!mounted ||
          gen != _generation ||
          targetKey != _context.userAccountKey) {
        return;
      }
      state = PlannerListState<T>.error(
        message: e.message,
        accountKey: targetKey,
      );
    } catch (_) {
      if (!mounted ||
          gen != _generation ||
          targetKey != _context.userAccountKey) {
        return;
      }
      state = PlannerListState<T>.error(
        message: 'Failed to load planner records.',
        accountKey: targetKey,
      );
    }
  }
}

final plannedPaymentsProvider =
    StateNotifierProvider.autoDispose<
      PlannerListNotifier<PlannedPaymentRecord>,
      PlannerListState<PlannedPaymentRecord>
    >((ref) {
      final repo = ref.watch(plannerRepositoryProvider);
      final ctx = ref.watch(transactionAccountContextProvider);
      return PlannerListNotifier<PlannedPaymentRecord>(
        repo,
        ctx,
        (r) => r.listPlannedPayments(),
      );
    });

final financialGoalsProvider =
    StateNotifierProvider.autoDispose<
      PlannerListNotifier<FinancialGoalRecord>,
      PlannerListState<FinancialGoalRecord>
    >((ref) {
      final repo = ref.watch(plannerRepositoryProvider);
      final ctx = ref.watch(transactionAccountContextProvider);
      return PlannerListNotifier<FinancialGoalRecord>(
        repo,
        ctx,
        (r) => r.listFinancialGoals(),
      );
    });

class PlannerMutationException implements Exception {
  final String message;
  const PlannerMutationException(this.message);
  @override
  String toString() => message;
}

class PlannerMutationController {
  final Ref _ref;
  const PlannerMutationController(this._ref);

  TransactionAccountContext _requireContext() {
    final ctx = _ref.read(transactionAccountContextProvider);
    if (!ctx.isAccountSelected) {
      throw const PlannerMutationException(
        'Select an account before performing this action.',
      );
    }
    return ctx;
  }

  void _refreshIfSameContext(String startingKey) {
    if (_ref.read(transactionAccountContextProvider).userAccountKey ==
        startingKey) {
      _ref.invalidate(plannedPaymentsProvider);
      _ref.invalidate(financialGoalsProvider);
      _ref.read(appDataSyncServiceProvider).invalidateFinancialSummaries();
    }
  }

  Future<PlannedPaymentRecord> createPlannedPayment({
    required String title,
    required int amountPaise,
    required String dueDate,
    String frequency = 'monthly',
    String? type,
  }) async {
    final ctx = _requireContext();
    try {
      final created = await _ref
          .read(plannerRepositoryProvider)
          .createPlannedPayment(
            title: title,
            amountPaise: amountPaise,
            dueDate: dueDate,
            frequency: frequency,
            type: type,
          );
      _refreshIfSameContext(ctx.userAccountKey);
      return created;
    } on ApiException catch (e) {
      throw PlannerMutationException(e.message);
    }
  }

  Future<void> updatePlannedPayment({
    required int paymentId,
    String? title,
    int? amountPaise,
    String? dueDate,
    String? status,
    String? type,
  }) async {
    final ctx = _requireContext();
    try {
      await _ref
          .read(plannerRepositoryProvider)
          .updatePlannedPayment(
            paymentId: paymentId,
            title: title,
            amountPaise: amountPaise,
            dueDate: dueDate,
            status: status,
            type: type,
          );
      _refreshIfSameContext(ctx.userAccountKey);
    } on ApiException catch (e) {
      throw PlannerMutationException(e.message);
    }
  }

  Future<void> deletePlannedPayment(int paymentId) async {
    final ctx = _requireContext();
    try {
      await _ref
          .read(plannerRepositoryProvider)
          .deletePlannedPayment(paymentId);
      _refreshIfSameContext(ctx.userAccountKey);
    } on ApiException catch (e) {
      throw PlannerMutationException(e.message);
    }
  }

  Future<FinancialGoalRecord> createFinancialGoal({
    required String title,
    int? targetAmountPaise,
    String? targetDate,
  }) async {
    final ctx = _requireContext();
    try {
      final created = await _ref
          .read(plannerRepositoryProvider)
          .createFinancialGoal(
            title: title,
            targetAmountPaise: targetAmountPaise,
            targetDate: targetDate,
          );
      _refreshIfSameContext(ctx.userAccountKey);
      return created;
    } on ApiException catch (e) {
      throw PlannerMutationException(e.message);
    }
  }

  Future<void> deleteFinancialGoal(int goalId) async {
    final ctx = _requireContext();
    try {
      await _ref.read(plannerRepositoryProvider).deleteFinancialGoal(goalId);
      _refreshIfSameContext(ctx.userAccountKey);
    } on ApiException catch (e) {
      throw PlannerMutationException(e.message);
    }
  }
}

final plannerMutationProvider = Provider<PlannerMutationController>((ref) {
  return PlannerMutationController(ref);
});
