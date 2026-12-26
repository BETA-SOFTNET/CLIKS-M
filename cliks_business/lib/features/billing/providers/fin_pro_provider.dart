import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../auth/notifiers/auth_notifier.dart';
import '../repositories/fin_pro_repository.dart';
import 'income_api_provider.dart';

final finProRepositoryProvider = Provider<FinProRepository>((ref) {
  return const FinProRepository();
});

@immutable
class FinProState {
  final String accountKey;
  final bool isLoading;
  final bool isMutating;
  final FinProBundleData bundle;
  final String? errorMessage;

  const FinProState({
    required this.accountKey,
    this.isLoading = false,
    this.isMutating = false,
    this.bundle = const FinProBundleData(),
    this.errorMessage,
  });

  FinProState copyWith({
    bool? isLoading,
    bool? isMutating,
    FinProBundleData? bundle,
    String? errorMessage,
    bool clearError = false,
  }) {
    return FinProState(
      accountKey: accountKey,
      isLoading: isLoading ?? this.isLoading,
      isMutating: isMutating ?? this.isMutating,
      bundle: bundle ?? this.bundle,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

class FinProNotifier extends StateNotifier<FinProState> {
  final FinProRepository _repository;
  int _gen = 0;

  FinProNotifier({
    required this._repository,
    required String accountKey,
    bool isLoggedIn = false,
  }) : super(FinProState(accountKey: accountKey)) {
    if (isLoggedIn || accountKey.isNotEmpty) {
      refresh();
    }
  }

  Future<void> refresh() async {
    final gen = ++_gen;
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final bundle = await _repository.fetchAll(accountKey: state.accountKey);
      if (!mounted || gen != _gen) return;
      state = state.copyWith(isLoading: false, bundle: bundle);
    } catch (e) {
      if (!mounted || gen != _gen) return;
      state = state.copyWith(isLoading: false, errorMessage: e.toString());
    }
  }

  Future<IcaiVerificationStatus> submitIcaiVerification({
    required String membershipNo,
    required String fullName,
    required String firmName,
    required String copNumber,
    String? email,
    String? copStatus,
    String? designation,
    String? region,
    String? address,
  }) async {
    state = state.copyWith(isMutating: true, clearError: true);
    try {
      final status = await _repository.submitIcaiVerification(
        accountKey: state.accountKey,
        membershipNo: membershipNo,
        fullName: fullName,
        firmName: firmName,
        copNumber: copNumber,
        email: email,
        copStatus: copStatus,
        designation: designation,
        region: region,
        address: address,
      );
      await refresh();
      return status;
    } finally {
      if (mounted) state = state.copyWith(isMutating: false);
    }
  }

  void simulateAdminVerify() {
    final current = state.bundle.verification;
    final verified = IcaiVerificationStatus(
      status: 'VERIFIED',
      membershipNo: current.membershipNo,
      fullName: current.fullName,
      firmName: current.firmName,
      copNumber: current.copNumber,
      email: current.email,
      copStatus: current.copStatus,
      designation: current.designation,
      region: current.region,
      address: current.address,
    );
    state = state.copyWith(
      bundle: FinProBundleData(
        verification: verified,
        incomingInvitations: state.bundle.incomingInvitations,
        outgoingInvitations: state.bundle.outgoingInvitations,
        clients: state.bundle.clients,
        requests: state.bundle.requests,
      ),
    );
  }

  Future<Map<String, dynamic>> activateFinPro({
    String plan = 'Fin-Pro Solo',
  }) async {
    state = state.copyWith(isMutating: true, clearError: true);
    try {
      final res = await _repository.activateFinPro(
        accountKey: state.accountKey,
        plan: plan,
      );
      await refresh();
      return res;
    } finally {
      if (mounted) state = state.copyWith(isMutating: false);
    }
  }

  Future<void> inviteAuditor({
    required String email,
    String role = 'auditor',
  }) async {
    state = state.copyWith(isMutating: true, clearError: true);
    try {
      await _repository.inviteAuditor(
        accountKey: state.accountKey,
        email: email,
        role: role,
      );
      await refresh();
    } finally {
      if (mounted) state = state.copyWith(isMutating: false);
    }
  }

  Future<void> acceptInvitation(String id) async {
    state = state.copyWith(isMutating: true, clearError: true);
    try {
      await _repository.acceptInvitation(
        accountKey: state.accountKey,
        id: id,
      );
      await refresh();
    } finally {
      if (mounted) state = state.copyWith(isMutating: false);
    }
  }

  Future<void> revokeInvitation(String id) async {
    state = state.copyWith(isMutating: true, clearError: true);
    try {
      await _repository.revokeInvitation(
        accountKey: state.accountKey,
        id: id,
      );
      await refresh();
    } finally {
      if (mounted) state = state.copyWith(isMutating: false);
    }
  }

  Future<ComplianceScanResult> runComplianceScan(int clientId) async {
    state = state.copyWith(isMutating: true, clearError: true);
    try {
      return await _repository.runComplianceScan(
        accountKey: state.accountKey,
        clientId: clientId,
      );
    } finally {
      if (mounted) state = state.copyWith(isMutating: false);
    }
  }
}

final finProProvider =
    StateNotifierProvider.autoDispose<FinProNotifier, FinProState>((ref) {
      final isLoggedIn = ref.watch(authProvider.select((s) => s.isLoggedIn));
      final accountKey = ref.watch(incomeAccountKeyProvider) ?? '';
      final repo = ref.watch(finProRepositoryProvider);
      return FinProNotifier(
        repository: repo,
        accountKey: accountKey,
        isLoggedIn: isLoggedIn,
      );
    });
