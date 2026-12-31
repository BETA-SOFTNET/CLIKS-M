import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/sync/app_data_sync_service.dart';
import '../../auth/notifiers/auth_notifier.dart';
import '../repositories/subscription_repository.dart';
import 'fin_pro_provider.dart';
import 'income_api_provider.dart';

final subscriptionRepositoryProvider = Provider<SubscriptionRepository>((ref) {
  return const SubscriptionRepository();
});

@immutable
class SubscriptionState {
  final bool isLoading;
  final bool isMutating;
  final SubscriptionMeData? userPlan;
  final String? errorMessage;

  const SubscriptionState({
    this.isLoading = false,
    this.isMutating = false,
    this.userPlan,
    this.errorMessage,
  });

  SubscriptionState copyWith({
    bool? isLoading,
    bool? isMutating,
    SubscriptionMeData? userPlan,
    String? errorMessage,
    bool clearError = false,
  }) {
    return SubscriptionState(
      isLoading: isLoading ?? this.isLoading,
      isMutating: isMutating ?? this.isMutating,
      userPlan: userPlan ?? this.userPlan,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

class SubscriptionNotifier extends StateNotifier<SubscriptionState> {
  final SubscriptionRepository _repository;
  final String _accountKey;
  final Future<void> Function()? _onVerified;
  int _gen = 0;

  SubscriptionNotifier({
    required this._repository,
    required String accountKey,
    bool isLoggedIn = false,
    Future<void> Function()? onVerified,
  }) : _accountKey = accountKey,
       _onVerified = onVerified,
       super(const SubscriptionState()) {
    if (isLoggedIn || _accountKey.isNotEmpty) {
      refresh();
    }
  }

  Future<void> refresh() async {
    final gen = ++_gen;
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final data = await _repository.getCurrentUserPlan(
        accountKey: _accountKey,
      );
      if (!mounted || gen != _gen) return;
      state = state.copyWith(isLoading: false, userPlan: data);
    } catch (e) {
      if (!mounted || gen != _gen) return;
      final msg = e is ApiException
          ? e.message
          : (e is FormatException ? e.message : 'Could not load subscription.');
      state = state.copyWith(isLoading: false, errorMessage: msg);
    }
  }

  Future<SubscriptionOrderResult> createOrder({
    required num amount,
    required String planName,
    required String billingCycle,
    required String customerName,
    required String customerEmail,
    required String customerPhone,
  }) async {
    state = state.copyWith(isMutating: true, clearError: true);
    try {
      return await _repository.createOrder(
        accountKey: _accountKey,
        amount: amount,
        planName: planName,
        billingCycle: billingCycle,
        customerName: customerName,
        customerEmail: customerEmail,
        customerPhone: customerPhone,
      );
    } finally {
      if (mounted) state = state.copyWith(isMutating: false);
    }
  }

  Future<SubscriptionVerifyResult> verifyPayment({
    required String orderId,
    required String planName,
  }) async {
    state = state.copyWith(isMutating: true, clearError: true);
    try {
      final result = await _repository.verifyPayment(
        accountKey: _accountKey,
        orderId: orderId,
        planName: planName,
      );
      await refresh();
      if (result.status.trim().toUpperCase() == 'PAID') {
        await _onVerified?.call();
      }
      return result;
    } finally {
      if (mounted) state = state.copyWith(isMutating: false);
    }
  }
}

final subscriptionProvider =
    StateNotifierProvider.autoDispose<SubscriptionNotifier, SubscriptionState>((
      ref,
    ) {
      final isLoggedIn = ref.watch(authProvider.select((s) => s.isLoggedIn));
      final accountKey = ref.watch(incomeAccountKeyProvider) ?? '';
      final repo = ref.watch(subscriptionRepositoryProvider);
      return SubscriptionNotifier(
        repository: repo,
        accountKey: accountKey,
        isLoggedIn: isLoggedIn,
        onVerified: () async {
          ref.read(appDataSyncServiceProvider).invalidateFinancialSummaries();
          await ref.read(finProProvider.notifier).refresh();
        },
      );
    });
