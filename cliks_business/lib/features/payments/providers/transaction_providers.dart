import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/account_provider.dart';
import '../../auth/notifiers/auth_notifier.dart';
import '../../navigation/widgets/macos_showroom_menu_card.dart';
import '../models/transaction_models.dart';
import '../repositories/payments_repository.dart';

final paymentsRepositoryProvider = Provider<PaymentsRepository>((ref) {
  return const PaymentsRepository();
});

/// Authoritative account & context snapshot for Payments -> Transaction.
/// Keeps signed-in user identity, showroom scope, and financial account ID distinct.
final transactionAccountContextProvider = Provider<TransactionAccountContext>((
  ref,
) {
  final authState = ref.watch(authProvider);
  final activeAccount = ref.watch(activeAccountProvider);
  final showroomScope = ref.watch(selectedShowroomScopeProvider);

  final rawEmail = activeAccount.email.trim();
  final rawId = activeAccount.id.trim();
  final hasSelectedAccount =
      authState.isLoggedIn &&
      rawId != 'loading' &&
      (rawEmail.isNotEmpty || rawId.isNotEmpty);

  if (!hasSelectedAccount) {
    return TransactionAccountContext.unselected(showroomScope: showroomScope);
  }

  final accountKey = (rawEmail.isNotEmpty ? rawEmail : rawId).toLowerCase();

  return TransactionAccountContext(
    isAccountSelected: true,
    userAccountKey: accountKey,
    accountDisplayName: activeAccount.name.trim(),
    accountEmail: rawEmail,
    showroomScope: showroomScope,
    selectedFinancialAccountId: null,
  );
});

class PaymentReportNotifier extends StateNotifier<PaymentReportState> {
  final PaymentsRepository _repository;
  final TransactionAccountContext _context;
  int _generation = 0;

  PaymentReportNotifier(this._repository, this._context)
    : super(
        _context.isAccountSelected
            ? PaymentReportState.loading(accountKey: _context.userAccountKey)
            : const PaymentReportState.noAccountSelected(),
      ) {
    if (_context.isAccountSelected) {
      refresh();
    }
  }

  Future<void> refresh() async {
    if (!_context.isAccountSelected) {
      state = const PaymentReportState.noAccountSelected();
      return;
    }

    final targetKey = _context.userAccountKey;
    final gen = ++_generation;
    state = PaymentReportState.loading(accountKey: targetKey);

    try {
      final summary = await _repository.fetchPaymentReports(
        accountKey: targetKey,
      );
      if (!mounted ||
          gen != _generation ||
          targetKey != _context.userAccountKey) {
        return;
      }
      state = PaymentReportState.loaded(
        accountKey: targetKey,
        summary: summary,
      );
    } on PaymentSubmissionException catch (e) {
      if (!mounted ||
          gen != _generation ||
          targetKey != _context.userAccountKey) {
        return;
      }
      state = PaymentReportState.error(
        accountKey: targetKey,
        errorMessage: e.message,
      );
    } catch (e) {
      if (!mounted ||
          gen != _generation ||
          targetKey != _context.userAccountKey) {
        return;
      }
      state = PaymentReportState.error(
        accountKey: targetKey,
        errorMessage: 'Failed to load payment reports.',
      );
    }
  }
}

final paymentReportProvider =
    StateNotifierProvider.autoDispose<
      PaymentReportNotifier,
      PaymentReportState
    >((ref) {
      final repo = ref.watch(paymentsRepositoryProvider);
      final ctx = ref.watch(transactionAccountContextProvider);
      return PaymentReportNotifier(repo, ctx);
    });

typedef CapabilityLoader<T> =
    Future<ScopedCapabilityState<T>> Function(
      PaymentsRepository repo,
      String accountKey,
    );

class ScopedCapabilityNotifier<T>
    extends StateNotifier<ScopedCapabilityState<T>> {
  final PaymentsRepository _repository;
  final TransactionAccountContext _context;
  final CapabilityLoader<T> _loader;
  int _generation = 0;

  ScopedCapabilityNotifier(this._repository, this._context, this._loader)
    : super(
        _context.isAccountSelected
            ? ScopedCapabilityState<T>.loading(
                accountKey: _context.userAccountKey,
              )
            : ScopedCapabilityState<T>.noAccountSelected(),
      ) {
    if (_context.isAccountSelected) {
      refresh();
    }
  }

  Future<void> refresh() async {
    if (!_context.isAccountSelected) {
      state = ScopedCapabilityState<T>.noAccountSelected();
      return;
    }

    final targetKey = _context.userAccountKey;
    final gen = ++_generation;
    state = ScopedCapabilityState<T>.loading(accountKey: targetKey);

    try {
      final result = await _loader(_repository, targetKey);
      if (!mounted ||
          gen != _generation ||
          targetKey != _context.userAccountKey) {
        return;
      }
      state = result;
    } on PaymentSubmissionException catch (e) {
      if (!mounted ||
          gen != _generation ||
          targetKey != _context.userAccountKey) {
        return;
      }
      state = ScopedCapabilityState<T>.error(
        accountKey: targetKey,
        errorMessage: e.message,
      );
    } catch (_) {
      if (!mounted ||
          gen != _generation ||
          targetKey != _context.userAccountKey) {
        return;
      }
      state = ScopedCapabilityState<T>.error(
        accountKey: targetKey,
        errorMessage: 'Request failed. Please try again.',
      );
    }
  }
}

final paymentCustomersProvider =
    StateNotifierProvider.autoDispose<
      ScopedCapabilityNotifier<PaymentPartyOption>,
      ScopedCapabilityState<PaymentPartyOption>
    >((ref) {
      final repo = ref.watch(paymentsRepositoryProvider);
      final ctx = ref.watch(transactionAccountContextProvider);
      return ScopedCapabilityNotifier<PaymentPartyOption>(
        repo,
        ctx,
        (r, key) => r.fetchCustomers(accountKey: key),
      );
    });

final paymentSuppliersProvider =
    StateNotifierProvider.autoDispose<
      ScopedCapabilityNotifier<PaymentPartyOption>,
      ScopedCapabilityState<PaymentPartyOption>
    >((ref) {
      final repo = ref.watch(paymentsRepositoryProvider);
      final ctx = ref.watch(transactionAccountContextProvider);
      return ScopedCapabilityNotifier<PaymentPartyOption>(
        repo,
        ctx,
        (r, key) => r.fetchSuppliers(accountKey: key),
      );
    });

final customerReceivablesProvider =
    StateNotifierProvider.autoDispose<
      ScopedCapabilityNotifier<PaymentLedgerRecord>,
      ScopedCapabilityState<PaymentLedgerRecord>
    >((ref) {
      final repo = ref.watch(paymentsRepositoryProvider);
      final ctx = ref.watch(transactionAccountContextProvider);
      return ScopedCapabilityNotifier<PaymentLedgerRecord>(
        repo,
        ctx,
        (r, key) => r.fetchCustomerReceivables(accountKey: key),
      );
    });

final supplierPayablesProvider =
    StateNotifierProvider.autoDispose<
      ScopedCapabilityNotifier<PaymentLedgerRecord>,
      ScopedCapabilityState<PaymentLedgerRecord>
    >((ref) {
      final repo = ref.watch(paymentsRepositoryProvider);
      final ctx = ref.watch(transactionAccountContextProvider);
      return ScopedCapabilityNotifier<PaymentLedgerRecord>(
        repo,
        ctx,
        (r, key) => r.fetchSupplierPayables(accountKey: key),
      );
    });

final bankRegistersProvider =
    StateNotifierProvider.autoDispose<
      ScopedCapabilityNotifier<BankCashRegisterRecord>,
      ScopedCapabilityState<BankCashRegisterRecord>
    >((ref) {
      final repo = ref.watch(paymentsRepositoryProvider);
      final ctx = ref.watch(transactionAccountContextProvider);
      return ScopedCapabilityNotifier<BankCashRegisterRecord>(
        repo,
        ctx,
        (r, key) => r.fetchBankRegisters(accountKey: key),
      );
    });

final overdueCollectionsProvider =
    StateNotifierProvider.autoDispose<
      ScopedCapabilityNotifier<PaymentLedgerRecord>,
      ScopedCapabilityState<PaymentLedgerRecord>
    >((ref) {
      final repo = ref.watch(paymentsRepositoryProvider);
      final ctx = ref.watch(transactionAccountContextProvider);
      return ScopedCapabilityNotifier<PaymentLedgerRecord>(
        repo,
        ctx,
        (r, key) => r.fetchOverdueCollections(accountKey: key),
      );
    });

enum PaymentMutationOutcomeStatus { succeeded, staleContextIgnored }

class PaymentMutationOutcome {
  final PaymentMutationOutcomeStatus status;
  const PaymentMutationOutcome(this.status);
}

final paymentMutationServiceProvider = Provider<PaymentMutationService>((ref) {
  return PaymentMutationService(ref);
});

/// Coordinates Receive Payment & Pay Supplier submissions with context-change
/// protection so an account-A mutation never refreshes or mutates account-B UI.
class PaymentMutationService {
  final Ref _ref;
  PaymentMutationService(this._ref);

  Future<PaymentMutationOutcome> submitReceivePayment({
    required String originAccountKey,
    required ReceivePaymentRequest request,
  }) async {
    final repo = _ref.read(paymentsRepositoryProvider);
    await repo.receivePayment(accountKey: originAccountKey, request: request);

    final currentContext = _ref.read(transactionAccountContextProvider);
    if (!currentContext.isAccountSelected ||
        currentContext.userAccountKey != originAccountKey) {
      return const PaymentMutationOutcome(
        PaymentMutationOutcomeStatus.staleContextIgnored,
      );
    }

    await Future.wait([
      _ref.read(paymentReportProvider.notifier).refresh(),
      _ref.read(customerReceivablesProvider.notifier).refresh(),
    ]);
    return const PaymentMutationOutcome(PaymentMutationOutcomeStatus.succeeded);
  }

  Future<PaymentMutationOutcome> submitPaySupplier({
    required String originAccountKey,
    required PaySupplierRequest request,
  }) async {
    final repo = _ref.read(paymentsRepositoryProvider);
    await repo.paySupplier(accountKey: originAccountKey, request: request);

    final currentContext = _ref.read(transactionAccountContextProvider);
    if (!currentContext.isAccountSelected ||
        currentContext.userAccountKey != originAccountKey) {
      return const PaymentMutationOutcome(
        PaymentMutationOutcomeStatus.staleContextIgnored,
      );
    }

    await Future.wait([
      _ref.read(paymentReportProvider.notifier).refresh(),
      _ref.read(supplierPayablesProvider.notifier).refresh(),
    ]);
    return const PaymentMutationOutcome(PaymentMutationOutcomeStatus.succeeded);
  }
}
