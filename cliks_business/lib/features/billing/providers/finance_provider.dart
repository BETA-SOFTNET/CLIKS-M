import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_exception.dart';
import '../../../data/account_provider.dart';
import '../../auth/notifiers/auth_notifier.dart';
import '../repositories/finance_repository.dart';

final financeRepositoryProvider = Provider<FinanceRepository>((ref) {
  return const FinanceRepository();
});

final financeAccountKeyProvider = Provider<String?>((ref) {
  final isLoggedIn = ref.watch(authProvider.select((s) => s.isLoggedIn));
  final activeAccount = ref.watch(activeAccountProvider);
  final rawEmail = activeAccount.email.trim();
  final rawId = activeAccount.id.trim();

  if (!isLoggedIn || rawId == 'loading') return null;
  final key = (rawEmail.isNotEmpty ? rawEmail : rawId).toLowerCase();
  return key.isEmpty ? null : key;
});

@immutable
class FinanceState {
  final bool isLoading;
  final String? errorMessage;
  final double totalIncome;
  final double totalExpenses;
  final List<Map<String, dynamic>> goals;
  final List<Map<String, dynamic>> investments;
  final List<Map<String, dynamic>> salaries;
  final List<Map<String, dynamic>> pensions;
  final List<Map<String, dynamic>> properties;
  final List<Map<String, dynamic>> bills;

  const FinanceState({
    this.isLoading = false,
    this.errorMessage,
    this.totalIncome = 0.0,
    this.totalExpenses = 0.0,
    this.goals = const [],
    this.investments = const [],
    this.salaries = const [],
    this.pensions = const [],
    this.properties = const [],
    this.bills = const [],
  });

  FinanceState copyWith({
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
    double? totalIncome,
    double? totalExpenses,
    List<Map<String, dynamic>>? goals,
    List<Map<String, dynamic>>? investments,
    List<Map<String, dynamic>>? salaries,
    List<Map<String, dynamic>>? pensions,
    List<Map<String, dynamic>>? properties,
    List<Map<String, dynamic>>? bills,
  }) {
    return FinanceState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      totalIncome: totalIncome ?? this.totalIncome,
      totalExpenses: totalExpenses ?? this.totalExpenses,
      goals: goals ?? this.goals,
      investments: investments ?? this.investments,
      salaries: salaries ?? this.salaries,
      pensions: pensions ?? this.pensions,
      properties: properties ?? this.properties,
      bills: bills ?? this.bills,
    );
  }
}

class FinanceNotifier extends StateNotifier<FinanceState> {
  final FinanceRepository _repo;
  final String _accountKey;
  int _generation = 0;

  FinanceNotifier({
    required FinanceRepository repository,
    required String accountKey,
  }) : _repo = repository,
       _accountKey = accountKey,
       super(const FinanceState(isLoading: true)) {
    loadAll();
  }

  Future<void> loadAll() async {
    final gen = ++_generation;
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final results = await Future.wait([
        _repo.getIncomeTotal(accountKey: _accountKey),
        _repo.getExpensesTotal(accountKey: _accountKey),
        _repo.getGoals(accountKey: _accountKey),
        _repo.getInvestments(accountKey: _accountKey),
        _repo.getSalaries(accountKey: _accountKey),
        _repo.getPensions(accountKey: _accountKey),
        _repo.getProperties(accountKey: _accountKey),
        _repo.getBills(accountKey: _accountKey),
      ]);
      if (!mounted || gen != _generation) return;
      state = state.copyWith(
        isLoading: false,
        totalIncome: results[0] as double,
        totalExpenses: results[1] as double,
        goals: results[2] as List<Map<String, dynamic>>,
        investments: results[3] as List<Map<String, dynamic>>,
        salaries: results[4] as List<Map<String, dynamic>>,
        pensions: results[5] as List<Map<String, dynamic>>,
        properties: results[6] as List<Map<String, dynamic>>,
        bills: results[7] as List<Map<String, dynamic>>,
      );
    } catch (e) {
      if (!mounted || gen != _generation) return;
      state = state.copyWith(
        isLoading: false,
        errorMessage: e is ApiException
            ? e.message
            : 'Unable to load Finance data.',
      );
    }
  }
}

final financeNotifierProvider = StateNotifierProvider.autoDispose
    .family<FinanceNotifier, FinanceState, String>((ref, accountKey) {
      final repo = ref.watch(financeRepositoryProvider);
      return FinanceNotifier(repository: repo, accountKey: accountKey);
    });
