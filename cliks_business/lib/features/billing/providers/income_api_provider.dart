import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/network/token_service.dart';
import '../../../data/account_provider.dart';
import '../../auth/notifiers/auth_notifier.dart';
import '../models/income_models.dart';
import '../repositories/income_repository.dart';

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
  final Map<String, String> _memoryTypeOverrides = <String, String>{};
  int _generation = 0;

  IncomeNotifier({
    required this._repository,
    required String accountKey,
    String? initialFinancialAccountId,
  }) : _accountKey = accountKey,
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

  Future<List<IncomeApiEntry>> _applyLocalTypeOverrides(
    List<IncomeApiEntry> entries,
  ) async {
    final stored = await TokenService.getIncomeTypesMap(_accountKey);
    final overrides = <String, String>{...stored, ..._memoryTypeOverrides};
    if (overrides.isEmpty) return entries;
    return entries.map((entry) {
      if (entry.incomeType == 'fixed' || entry.incomeType == 'additional') {
        return entry;
      }
      final savedType = overrides[entry.id];
      if (savedType == 'fixed' || savedType == 'additional') {
        return entry.copyWith(
          incomeType: savedType,
          isRecurring: savedType == 'fixed',
        );
      }
      return entry;
    }).toList(growable: false);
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
      final resolved = await _applyLocalTypeOverrides(fetched);
      if (!mounted ||
          gen != _generation ||
          state.selectedFinancialAccountId != targetFinancialId) {
        return;
      }
      state = state.copyWith(
        isLoading: false,
        allEntries: resolved,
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
    final existingIds = state.allEntries.map((e) => e.id).toSet();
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
      final refreshed = await _repository.listIncome(accountKey: _accountKey);
      final requestedType = payload.incomeType?.trim().toLowerCase();
      if (requestedType == 'fixed' || requestedType == 'additional') {
        String? targetId = created?.id;
        if (targetId == null || targetId.isEmpty) {
          final added = refreshed.where((e) => !existingIds.contains(e.id));
          final matched = added.where(
            (e) =>
                e.source.trim().toLowerCase() ==
                    payload.source.trim().toLowerCase() &&
                (e.amount - payload.amount).abs() < 0.01,
          );
          if (matched.isNotEmpty) {
            targetId = matched.first.id;
          } else if (added.isNotEmpty) {
            targetId = added.first.id;
          }
        }
        if (targetId != null && targetId.isNotEmpty) {
          _memoryTypeOverrides[targetId] = requestedType!;
          await TokenService.setIncomeTypeOverride(
            _accountKey,
            targetId,
            requestedType,
          );
        }
      }
      var resolved = await _applyLocalTypeOverrides(refreshed);
      if (created != null &&
          created.id.isNotEmpty &&
          !resolved.any((e) => e.id == created.id)) {
        final patchedCreated = (requestedType == 'fixed' ||
                requestedType == 'additional')
            ? created.copyWith(
                incomeType: requestedType,
                isRecurring: requestedType == 'fixed',
              )
            : created;
        resolved = <IncomeApiEntry>[patchedCreated, ...resolved];
      }
      if (!mounted ||
          gen != _generation ||
          state.selectedFinancialAccountId != targetFinancialId) {
        return;
      }
      state = state.copyWith(
        isMutating: false,
        allEntries: resolved,
        clearError: true,
      );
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
      final requestedType = payload.incomeType?.trim().toLowerCase();
      if (requestedType == 'fixed' || requestedType == 'additional') {
        await TokenService.setIncomeTypeOverride(
          _accountKey,
          id,
          requestedType!,
        );
      }
      if (!mounted ||
          gen != _generation ||
          state.selectedFinancialAccountId != targetFinancialId) {
        return;
      }
      final refreshed = await _repository.listIncome(accountKey: _accountKey);
      final resolved = await _applyLocalTypeOverrides(refreshed);
      if (!mounted ||
          gen != _generation ||
          state.selectedFinancialAccountId != targetFinancialId) {
        return;
      }
      state = state.copyWith(
        isMutating: false,
        allEntries: resolved,
        clearError: true,
      );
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
      await TokenService.removeIncomeTypeOverride(_accountKey, id);
      if (!mounted ||
          gen != _generation ||
          state.selectedFinancialAccountId != targetFinancialId) {
        return;
      }
      final refreshed = await _repository.listIncome(accountKey: _accountKey);
      final resolved = await _applyLocalTypeOverrides(refreshed);
      if (!mounted ||
          gen != _generation ||
          state.selectedFinancialAccountId != targetFinancialId) {
        return;
      }
      state = state.copyWith(
        isMutating: false,
        allEntries: resolved,
        clearError: true,
      );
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
      );
    });
