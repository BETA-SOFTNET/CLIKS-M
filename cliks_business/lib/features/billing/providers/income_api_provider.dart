import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_exception.dart';
import '../../../data/account_provider.dart';
import '../../auth/notifiers/auth_notifier.dart';
import '../../dashboard/viewmodels/books_console_view_model.dart';
import '../models/income_models.dart';
import '../repositories/income_repository.dart';
import 'books_reports_provider.dart';

final incomeRepositoryProvider = Provider<IncomeRepository>((ref) {
  return const IncomeRepository();
});

/// Authoritative active user account key for Books -> Income.
/// Returns `null` when signed out or while account metadata is loading.
final incomeAccountKeyProvider = Provider<String?>((ref) {
  final isLoggedIn = ref.watch(authProvider.select((s) => s.isLoggedIn));
  final activeAccount = ref.watch(activeAccountProvider);
  final rawEmail = activeAccount.email.trim();
  final rawId = activeAccount.id.trim();

  if (!isLoggedIn || rawId == 'loading') return null;
  final key = (rawEmail.isNotEmpty ? rawEmail : rawId).toLowerCase();
  return key.isEmpty ? null : key;
});

/// Selected financial account ID (`account_id` for `/income`), scoped per user.
final selectedIncomeFinancialAccountProvider =
    StateProvider.autoDispose.family<String?, String>((ref, accountKey) {
      return null;
    });

/// Available financial accounts from `GET /accounts`, scoped per user.
final incomeAccountsProvider =
    FutureProvider.autoDispose.family<List<IncomeAccountOption>, String>((
      ref,
      accountKey,
    ) async {
      final repo = ref.watch(incomeRepositoryProvider);
      return repo.listAccounts(accountKey: accountKey);
    });

/// Goal wallets from `GET /goal-wallets`, scoped per user.
final incomeGoalWalletsProvider =
    FutureProvider.autoDispose.family<List<Map<String, dynamic>>, String>((
      ref,
      accountKey,
    ) async {
      final repo = ref.watch(incomeRepositoryProvider);
      return repo.listGoalWallets(accountKey: accountKey);
    });

@immutable
class IncomeState {
  final String accountKey;
  final String? selectedFinancialAccountId;
  final bool isLoading;
  final bool isMutating;
  final List<IncomeApiEntry> allEntries;
  final String? errorMessage;

  const IncomeState({
    required this.accountKey,
    this.selectedFinancialAccountId,
    this.isLoading = false,
    this.isMutating = false,
    this.allEntries = const <IncomeApiEntry>[],
    this.errorMessage,
  });

  /// Entries strictly scoped to the selected financial account when one is set.
  List<IncomeApiEntry> get scopedEntries {
    final targetId = selectedFinancialAccountId?.trim();
    if (targetId == null || targetId.isEmpty) {
      return allEntries;
    }
    return allEntries
        .where((e) => e.accountId == targetId)
        .toList(growable: false);
  }

  IncomeState copyWith({
    String? accountKey,
    String? selectedFinancialAccountId,
    bool clearSelectedFinancialAccount = false,
    bool? isLoading,
    bool? isMutating,
    List<IncomeApiEntry>? allEntries,
    String? errorMessage,
    bool clearError = false,
  }) {
    return IncomeState(
      accountKey: accountKey ?? this.accountKey,
      selectedFinancialAccountId: clearSelectedFinancialAccount
          ? null
          : (selectedFinancialAccountId ?? this.selectedFinancialAccountId),
      isLoading: isLoading ?? this.isLoading,
      isMutating: isMutating ?? this.isMutating,
      allEntries: allEntries ?? this.allEntries,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

class IncomeNotifier extends StateNotifier<IncomeState> {
  final IncomeRepository _repository;
  final String _accountKey;
  final VoidCallback? _onMutated;
  int _generation = 0;

  IncomeNotifier({
    required this._repository,
    required String accountKey,
    String? initialFinancialAccountId,
    VoidCallback? onMutated,
  }) : _accountKey = accountKey,
       _onMutated = onMutated,
       super(
         IncomeState(
           accountKey: accountKey,
           selectedFinancialAccountId: initialFinancialAccountId,
           isLoading: true,
         ),
       ) {
    refresh(clearBeforeLoad: true);
  }

  /// Updates the active financial account filter, immediately clearing stale
  /// entries and re-fetching from `GET /income`.
  Future<void> setFinancialAccount(String? financialAccountId) async {
    final normalized = financialAccountId?.trim();
    final nextId = (normalized == null || normalized.isEmpty)
        ? null
        : normalized;
    if (nextId == state.selectedFinancialAccountId) return;

    state = state.copyWith(
      selectedFinancialAccountId: nextId,
      clearSelectedFinancialAccount: nextId == null,
      allEntries: const <IncomeApiEntry>[],
      isLoading: true,
      clearError: true,
    );
    await refresh(clearBeforeLoad: true);
  }

  Future<void> refresh({bool clearBeforeLoad = false}) async {
    final gen = ++_generation;
    final targetFinancialId = state.selectedFinancialAccountId;
    state = state.copyWith(
      isLoading: true,
      allEntries: clearBeforeLoad ? const <IncomeApiEntry>[] : state.allEntries,
      clearError: true,
    );

    try {
      final fetched = await _repository.listIncome(accountKey: _accountKey);
      if (!mounted ||
          gen != _generation ||
          state.selectedFinancialAccountId != targetFinancialId) {
        return;
      }
      state = state.copyWith(
        isLoading: false,
        allEntries: fetched,
        clearError: true,
      );
    } catch (e) {
      if (!mounted ||
          gen != _generation ||
          state.selectedFinancialAccountId != targetFinancialId) {
        return;
      }
      state = state.copyWith(
        isLoading: false,
        errorMessage: _friendlyError(e),
      );
    }
  }

  Future<void> createIncome(IncomeMutationPayload payload) async {
    if (state.isMutating) return;
    final targetFinancialId = state.selectedFinancialAccountId;
    final gen = ++_generation;
    state = state.copyWith(isMutating: true, clearError: true);

    try {
      final created = await _repository.createIncome(
        accountKey: _accountKey,
        payload: payload,
      );
      if (!mounted ||
          gen != _generation ||
          state.selectedFinancialAccountId != targetFinancialId) {
        return;
      }
      var refreshed = await _repository.listIncome(accountKey: _accountKey);
      if (created != null &&
          created.id.isNotEmpty &&
          !refreshed.any((e) => e.id == created.id)) {
        refreshed = <IncomeApiEntry>[created, ...refreshed];
      }
      if (!mounted ||
          gen != _generation ||
          state.selectedFinancialAccountId != targetFinancialId) {
        return;
      }
      state = state.copyWith(
        isMutating: false,
        allEntries: refreshed,
        clearError: true,
      );
      _onMutated?.call();
    } catch (e) {
      if (!mounted ||
          gen != _generation ||
          state.selectedFinancialAccountId != targetFinancialId) {
        return;
      }
      state = state.copyWith(isMutating: false);
      throw ApiException(statusCode: 400, message: _friendlyError(e));
    }
  }

  Future<void> updateIncome(String id, IncomeMutationPayload payload) async {
    if (state.isMutating) return;
    final targetFinancialId = state.selectedFinancialAccountId;
    final gen = ++_generation;
    state = state.copyWith(isMutating: true, clearError: true);

    try {
      await _repository.updateIncome(
        accountKey: _accountKey,
        id: id,
        payload: payload,
      );
      if (!mounted ||
          gen != _generation ||
          state.selectedFinancialAccountId != targetFinancialId) {
        return;
      }
      final refreshed = await _repository.listIncome(accountKey: _accountKey);
      if (!mounted ||
          gen != _generation ||
          state.selectedFinancialAccountId != targetFinancialId) {
        return;
      }
      state = state.copyWith(
        isMutating: false,
        allEntries: refreshed,
        clearError: true,
      );
      _onMutated?.call();
    } catch (e) {
      if (!mounted ||
          gen != _generation ||
          state.selectedFinancialAccountId != targetFinancialId) {
        return;
      }
      state = state.copyWith(isMutating: false);
      throw ApiException(statusCode: 400, message: _friendlyError(e));
    }
  }

  Future<void> deleteIncome(String id) async {
    if (state.isMutating) return;
    final targetFinancialId = state.selectedFinancialAccountId;
    final gen = ++_generation;
    state = state.copyWith(isMutating: true, clearError: true);

    try {
      await _repository.deleteIncome(accountKey: _accountKey, id: id);
      if (!mounted ||
          gen != _generation ||
          state.selectedFinancialAccountId != targetFinancialId) {
        return;
      }
      final refreshed = await _repository.listIncome(accountKey: _accountKey);
      if (!mounted ||
          gen != _generation ||
          state.selectedFinancialAccountId != targetFinancialId) {
        return;
      }
      state = state.copyWith(
        isMutating: false,
        allEntries: refreshed,
        clearError: true,
      );
      _onMutated?.call();
    } catch (e) {
      if (!mounted ||
          gen != _generation ||
          state.selectedFinancialAccountId != targetFinancialId) {
        return;
      }
      state = state.copyWith(isMutating: false);
      throw ApiException(statusCode: 400, message: _friendlyError(e));
    }
  }

  String _friendlyError(Object error) {
    if (error is ApiException) return error.message;
    if (error is FormatException) return error.message;
    return 'Unable to complete income request. Please try again.';
  }
}

final incomeNotifierProvider = StateNotifierProvider.autoDispose
    .family<IncomeNotifier, IncomeState, String>((ref, accountKey) {
      final repo = ref.watch(incomeRepositoryProvider);
      final initialAccountId = ref.read(
        selectedIncomeFinancialAccountProvider(accountKey),
      );
      return IncomeNotifier(
        repository: repo,
        accountKey: accountKey,
        initialFinancialAccountId: initialAccountId,
        onMutated: () {
          ref.invalidate(booksReportsProvider);
          ref.invalidate(booksConsoleViewModelProvider);
          ref.invalidate(incomeAccountsProvider(accountKey));
          ref.invalidate(incomeGoalWalletsProvider(accountKey));
        },
      );
    });
