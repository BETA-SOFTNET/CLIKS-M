import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_exception.dart';
import '../../../data/account_provider.dart';
import '../../auth/notifiers/auth_notifier.dart';
import '../models/purchase_details_models.dart';
import '../repositories/purchase_details_repository.dart';

final purchaseDetailsRepositoryProvider =
    Provider<PurchaseDetailsRepository>((ref) {
      return const PurchaseDetailsRepository();
    });

/// Authoritative active user account key for Books -> Purchase Details.
final purchaseAccountKeyProvider = Provider<String?>((ref) {
  final isLoggedIn = ref.watch(authProvider.select((s) => s.isLoggedIn));
  final activeAccount = ref.watch(activeAccountProvider);
  final rawEmail = activeAccount.email.trim();
  final rawId = activeAccount.id.trim();

  if (!isLoggedIn || rawId == 'loading') return null;
  final key = (rawEmail.isNotEmpty ? rawEmail : rawId).toLowerCase();
  return key.isEmpty ? null : key;
});

final selectedPurchaseFinancialAccountProvider =
    StateProvider.autoDispose.family<String?, String>((ref, accountKey) {
      return null;
    });

final purchaseFinancialAccountsProvider =
    FutureProvider.autoDispose.family<List<PurchaseAccountOption>, String>((
      ref,
      accountKey,
    ) async {
      final repo = ref.watch(purchaseDetailsRepositoryProvider);
      return repo.listAccounts(accountKey: accountKey);
    });

@immutable
class SectionAsyncState<T> {
  final bool isLoading;
  final T? data;
  final String? errorMessage;

  const SectionAsyncState({
    this.isLoading = false,
    this.data,
    this.errorMessage,
  });

  const SectionAsyncState.loading()
    : isLoading = true,
      data = null,
      errorMessage = null;

  SectionAsyncState<T> copyWith({
    bool? isLoading,
    T? data,
    bool clearData = false,
    String? errorMessage,
    bool clearError = false,
  }) {
    return SectionAsyncState<T>(
      isLoading: isLoading ?? this.isLoading,
      data: clearData ? null : (data ?? this.data),
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

@immutable
class PurchaseDetailsState {
  final String accountKey;
  final String? selectedFinancialAccountId;
  final SectionAsyncState<List<PurchaseRecord>> purchases;
  final SectionAsyncState<LoyaltyWalletSummary> wallet;
  final SectionAsyncState<LoyaltyStatsSummary> loyaltyStats;
  final SectionAsyncState<List<LoyaltyMerchant>> merchants;
  final SectionAsyncState<List<B2cIntegration>> integrations;
  final Set<String> respondingIntegrationIds;

  const PurchaseDetailsState({
    required this.accountKey,
    this.selectedFinancialAccountId,
    this.purchases = const SectionAsyncState.loading(),
    this.wallet = const SectionAsyncState.loading(),
    this.loyaltyStats = const SectionAsyncState.loading(),
    this.merchants = const SectionAsyncState.loading(),
    this.integrations = const SectionAsyncState.loading(),
    this.respondingIntegrationIds = const <String>{},
  });

  List<PurchaseRecord> get scopedPurchases {
    final all = purchases.data ?? const <PurchaseRecord>[];
    final targetId = selectedFinancialAccountId?.trim();
    if (targetId == null || targetId.isEmpty) {
      return all;
    }
    return all.where((p) => p.accountId == targetId).toList(growable: false);
  }

  PurchaseDetailsState copyWith({
    String? selectedFinancialAccountId,
    bool clearSelectedFinancialAccount = false,
    SectionAsyncState<List<PurchaseRecord>>? purchases,
    SectionAsyncState<LoyaltyWalletSummary>? wallet,
    SectionAsyncState<LoyaltyStatsSummary>? loyaltyStats,
    SectionAsyncState<List<LoyaltyMerchant>>? merchants,
    SectionAsyncState<List<B2cIntegration>>? integrations,
    Set<String>? respondingIntegrationIds,
  }) {
    return PurchaseDetailsState(
      accountKey: accountKey,
      selectedFinancialAccountId: clearSelectedFinancialAccount
          ? null
          : (selectedFinancialAccountId ?? this.selectedFinancialAccountId),
      purchases: purchases ?? this.purchases,
      wallet: wallet ?? this.wallet,
      loyaltyStats: loyaltyStats ?? this.loyaltyStats,
      merchants: merchants ?? this.merchants,
      integrations: integrations ?? this.integrations,
      respondingIntegrationIds:
          respondingIntegrationIds ?? this.respondingIntegrationIds,
    );
  }
}

class PurchaseDetailsNotifier extends StateNotifier<PurchaseDetailsState> {
  final PurchaseDetailsRepository _repository;
  final String _accountKey;
  int _purchasesGen = 0;
  int _walletGen = 0;
  int _statsGen = 0;
  int _merchantsGen = 0;
  int _integrationsGen = 0;

  PurchaseDetailsNotifier({
    required this._repository,
    required String accountKey,
    String? initialFinancialAccountId,
  }) : _accountKey = accountKey,
       super(
         PurchaseDetailsState(
           accountKey: accountKey,
           selectedFinancialAccountId: initialFinancialAccountId,
         ),
       ) {
    loadAll();
  }

  Future<void> loadAll() async {
    await Future.wait([
      refreshPurchases(),
      refreshWallet(),
      refreshLoyaltyStats(),
      refreshMerchants(),
      refreshIntegrations(),
    ]);
  }

  /// Switches the active financial account, clears stale purchases immediately,
  /// and refetches `/finance-plus/purchases` with generation protection.
  Future<void> setFinancialAccount(String? financialAccountId) async {
    final normalized = financialAccountId?.trim();
    final nextId = (normalized == null || normalized.isEmpty)
        ? null
        : normalized;
    if (nextId == state.selectedFinancialAccountId) return;

    state = state.copyWith(
      selectedFinancialAccountId: nextId,
      clearSelectedFinancialAccount: nextId == null,
      purchases: const SectionAsyncState.loading(),
    );
    await refreshPurchases(clearBeforeLoad: true);
  }

  Future<void> refreshPurchases({bool clearBeforeLoad = false}) async {
    final gen = ++_purchasesGen;
    final targetFinancialId = state.selectedFinancialAccountId;
    state = state.copyWith(
      purchases: clearBeforeLoad
          ? const SectionAsyncState.loading()
          : state.purchases.copyWith(isLoading: true, clearError: true),
    );
    try {
      final list = await _repository.getPurchases(accountKey: _accountKey);
      if (!mounted ||
          gen != _purchasesGen ||
          state.selectedFinancialAccountId != targetFinancialId) {
        return;
      }
      state = state.copyWith(
        purchases: SectionAsyncState(isLoading: false, data: list),
      );
    } catch (e) {
      if (!mounted ||
          gen != _purchasesGen ||
          state.selectedFinancialAccountId != targetFinancialId) {
        return;
      }
      state = state.copyWith(
        purchases: SectionAsyncState(
          isLoading: false,
          data: clearBeforeLoad ? null : state.purchases.data,
          errorMessage: _friendlyError(e),
        ),
      );
    }
  }

  Future<void> refreshWallet() async {
    final gen = ++_walletGen;
    state = state.copyWith(
      wallet: state.wallet.copyWith(isLoading: true, clearError: true),
    );
    try {
      final summary = await _repository.getLoyaltyWallet(
        accountKey: _accountKey,
      );
      if (!mounted || gen != _walletGen) return;
      state = state.copyWith(
        wallet: SectionAsyncState(isLoading: false, data: summary),
      );
    } catch (e) {
      if (!mounted || gen != _walletGen) return;
      state = state.copyWith(
        wallet: SectionAsyncState(
          isLoading: false,
          errorMessage: _friendlyError(e),
        ),
      );
    }
  }

  Future<void> refreshLoyaltyStats() async {
    final gen = ++_statsGen;
    state = state.copyWith(
      loyaltyStats: state.loyaltyStats.copyWith(
        isLoading: true,
        clearError: true,
      ),
    );
    try {
      final stats = await _repository.getLoyaltyStats(
        accountKey: _accountKey,
      );
      if (!mounted || gen != _statsGen) return;
      state = state.copyWith(
        loyaltyStats: SectionAsyncState(isLoading: false, data: stats),
      );
    } catch (e) {
      if (!mounted || gen != _statsGen) return;
      state = state.copyWith(
        loyaltyStats: SectionAsyncState(
          isLoading: false,
          errorMessage: _friendlyError(e),
        ),
      );
    }
  }

  Future<void> refreshMerchants() async {
    final gen = ++_merchantsGen;
    state = state.copyWith(
      merchants: state.merchants.copyWith(isLoading: true, clearError: true),
    );
    try {
      final list = await _repository.getMerchants(accountKey: _accountKey);
      if (!mounted || gen != _merchantsGen) return;
      state = state.copyWith(
        merchants: SectionAsyncState(isLoading: false, data: list),
      );
    } catch (e) {
      if (!mounted || gen != _merchantsGen) return;
      state = state.copyWith(
        merchants: SectionAsyncState(
          isLoading: false,
          errorMessage: _friendlyError(e),
        ),
      );
    }
  }

  Future<void> refreshIntegrations() async {
    final gen = ++_integrationsGen;
    state = state.copyWith(
      integrations: state.integrations.copyWith(
        isLoading: true,
        clearError: true,
      ),
    );
    try {
      final list = await _repository.getIntegrations(accountKey: _accountKey);
      if (!mounted || gen != _integrationsGen) return;
      state = state.copyWith(
        integrations: SectionAsyncState(isLoading: false, data: list),
      );
    } catch (e) {
      if (!mounted || gen != _integrationsGen) return;
      state = state.copyWith(
        integrations: SectionAsyncState(
          isLoading: false,
          errorMessage: _friendlyError(e),
        ),
      );
    }
  }

  Future<void> respondToIntegration(String id, String action) async {
    if (state.respondingIntegrationIds.contains(id)) return;
    state = state.copyWith(
      respondingIntegrationIds: {...state.respondingIntegrationIds, id},
    );
    try {
      await _repository.respondToIntegration(
        accountKey: _accountKey,
        id: id,
        action: action,
      );
      await refreshIntegrations();
    } finally {
      if (mounted) {
        final next = {...state.respondingIntegrationIds}..remove(id);
        state = state.copyWith(respondingIntegrationIds: next);
      }
    }
  }

  Future<PurchaseInvoiceDetail> fetchInvoiceDetails(String purchaseId) {
    return _repository.getInvoiceDetails(
      accountKey: _accountKey,
      purchaseId: purchaseId,
    );
  }

  String _friendlyError(Object error) {
    if (error is ApiException) {
      if (error.statusCode == 404 || error.statusCode == 405) {
        return 'Unavailable: this endpoint is not enabled on the Cliks Business server yet.';
      }
      return error.message;
    }
    if (error is FormatException) return error.message;
    return 'Unable to load purchase data. Please try again.';
  }
}

final purchaseDetailsNotifierProvider = StateNotifierProvider.autoDispose
    .family<PurchaseDetailsNotifier, PurchaseDetailsState, String>((
      ref,
      accountKey,
    ) {
      final repo = ref.watch(purchaseDetailsRepositoryProvider);
      final initialAccountId = ref.read(
        selectedPurchaseFinancialAccountProvider(accountKey),
      );
      return PurchaseDetailsNotifier(
        repository: repo,
        accountKey: accountKey,
        initialFinancialAccountId: initialAccountId,
      );
    });
