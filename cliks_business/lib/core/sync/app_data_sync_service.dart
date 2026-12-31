import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/account_provider.dart';
import '../../data/expense_provider.dart';
import '../../features/auth/notifiers/auth_notifier.dart';
import '../../features/billing/providers/books_reports_provider.dart';
import '../../features/billing/providers/fin_pro_provider.dart';
import '../../features/billing/providers/finance_provider.dart';
import '../../features/billing/providers/income_api_provider.dart';
import '../../features/billing/providers/purchase_details_provider.dart';
import '../../features/billing/providers/subscription_provider.dart';
import '../../features/dashboard/viewmodels/books_console_view_model.dart';
import '../../features/help/providers/support_tickets_provider.dart';
import '../../features/navigation/widgets/top_nav_bar.dart';
import '../../features/payments/providers/planner_providers.dart';
import '../../features/payments/providers/segregation_providers.dart';
import '../../features/payments/providers/split_providers.dart';
import '../../features/payments/providers/transaction_providers.dart';
import '../../features/people/providers/people_providers.dart';
import '../../features/settings/providers/settings_provider.dart';
import '../navigation/navigation_provider.dart';

final appDataSyncServiceProvider = Provider<AppDataSyncService>((ref) {
  final service = AppDataSyncService(ref);
  ref.onDispose(service.dispose);
  return service;
});

/// Centralized synchronization coordinator for the Cliks Flutter frontend.
///
/// Handles:
/// - Controlled periodic polling while the app is in the foreground.
/// - Immediate refresh when returning from background (`AppLifecycleState.resumed`).
/// - Route-aware refresh on navigation changes.
/// - Request deduplication and cooldowns to prevent duplicate API calls.
class AppDataSyncService {
  AppDataSyncService(this._ref);

  final Ref _ref;

  static const Duration _pollInterval = Duration(seconds: 25);
  static const Duration _routeCooldown = Duration(seconds: 4);

  Timer? _pollTimer;
  bool _isForeground = true;
  final Set<AppRoute> _inFlightRoutes = <AppRoute>{};
  final Map<AppRoute, DateTime> _lastSyncedAt = <AppRoute, DateTime>{};
  DateTime? _lastNotificationsSyncedAt;

  void startPolling() {
    _isForeground = true;
    if (_pollTimer != null && _pollTimer!.isActive) return;
    _pollTimer = Timer.periodic(_pollInterval, (_) {
      if (!_isForeground) return;
      final isLoggedIn = _ref.read(authProvider).isLoggedIn;
      if (!isLoggedIn) return;
      final route = _ref.read(navigationProvider).currentRoute;
      unawaited(refreshForRoute(route));
      unawaited(refreshNotifications());
    });
  }

  void stopPolling() {
    _isForeground = false;
    _pollTimer?.cancel();
    _pollTimer = null;
  }

  void onAppLifecycleChanged(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        startPolling();
        final isLoggedIn = _ref.read(authProvider).isLoggedIn;
        if (isLoggedIn) {
          final route = _ref.read(navigationProvider).currentRoute;
          unawaited(refreshForRoute(route, force: true));
          unawaited(refreshNotifications(force: true));
        }
        break;
      case AppLifecycleState.inactive:
      case AppLifecycleState.paused:
      case AppLifecycleState.detached:
      case AppLifecycleState.hidden:
        stopPolling();
        break;
    }
  }

  Future<void> refreshNotifications({bool force = false}) async {
    if (!_ref.read(authProvider).isLoggedIn) return;
    final now = DateTime.now();
    if (!force &&
        _lastNotificationsSyncedAt != null &&
        now.difference(_lastNotificationsSyncedAt!) < _routeCooldown) {
      return;
    }
    _lastNotificationsSyncedAt = now;
    await _safeRun(() => _ref.read(topNotificationsProvider.notifier).load());
  }

  void onRouteChanged(AppRoute route) {
    final isLoggedIn = _ref.read(authProvider).isLoggedIn;
    if (!isLoggedIn) return;
    unawaited(refreshForRoute(route));
  }

  Future<void> refreshForRoute(AppRoute route, {bool force = false}) async {
    if (!_ref.read(authProvider).isLoggedIn) return;
    if (_inFlightRoutes.contains(route)) return;

    final now = DateTime.now();
    final last = _lastSyncedAt[route];
    if (!force && last != null && now.difference(last) < _routeCooldown) {
      return;
    }

    _inFlightRoutes.add(route);
    _lastSyncedAt[route] = now;

    try {
      final accountKey = _ref.read(incomeAccountKeyProvider);

      switch (route) {
        case AppRoute.dashboard:
          await Future.wait(<Future<void>>[
            _safeRun(
              () => _ref.read(booksConsoleViewModelProvider.notifier).refresh(),
            ),
            _safeRun(() => _ref.refresh(booksReportsProvider.future)),
          ]);
          break;

        case AppRoute.income:
          if (accountKey != null && accountKey.isNotEmpty) {
            await Future.wait(<Future<void>>[
              _safeRun(
                () => _ref
                    .read(incomeNotifierProvider(accountKey).notifier)
                    .refresh(),
              ),
              _safeRun(
                () => _ref.refresh(incomeAccountsProvider(accountKey).future),
              ),
              _safeRun(
                () =>
                    _ref.refresh(incomeGoalWalletsProvider(accountKey).future),
              ),
            ]);
          }
          break;

        case AppRoute.expenses:
        case AppRoute.recordExpense:
          await _safeRun(() => _ref.refresh(expenseEntriesProvider.future));
          break;

        case AppRoute.purchaseDetails:
          final purchaseKey = _ref.read(purchaseAccountKeyProvider);
          if (purchaseKey != null && purchaseKey.isNotEmpty) {
            await _safeRun(
              () => _ref
                  .read(purchaseDetailsNotifierProvider(purchaseKey).notifier)
                  .loadAll(),
            );
          }
          break;

        case AppRoute.reports:
          await _safeRun(() => _ref.refresh(booksReportsProvider.future));
          break;

        case AppRoute.subscription:
          await Future.wait(<Future<void>>[
            _safeRun(() => _ref.read(subscriptionProvider.notifier).refresh()),
            _safeRun(() => _ref.read(finProProvider.notifier).refresh()),
          ]);
          break;

        case AppRoute.auditHub:
          await _safeRun(() => _ref.read(finProProvider.notifier).refresh());
          break;

        case AppRoute.accounting:
          final financeKey = _ref.read(financeAccountKeyProvider);
          if (financeKey != null && financeKey.isNotEmpty) {
            await _safeRun(
              () => _ref
                  .read(financeNotifierProvider(financeKey).notifier)
                  .loadAll(),
            );
          }
          break;

        case AppRoute.fintech:
          final financeKey = _ref.read(financeAccountKeyProvider);
          await Future.wait(<Future<void>>[
            _safeRun(() => _ref.read(finProProvider.notifier).refresh()),
            if (financeKey != null && financeKey.isNotEmpty)
              _safeRun(
                () => _ref
                    .read(financeNotifierProvider(financeKey).notifier)
                    .loadAll(),
              ),
          ]);
          break;

        case AppRoute.transaction:
          await Future.wait(<Future<void>>[
            _safeRun(() => _ref.refresh(recordedPaymentsProvider.future)),
            _safeRun(() => _ref.read(paymentReportProvider.notifier).refresh()),
          ]);
          break;

        case AppRoute.planner:
          await Future.wait(<Future<void>>[
            _safeRun(
              () => _ref.read(plannedPaymentsProvider.notifier).refresh(),
            ),
            _safeRun(
              () => _ref.read(financialGoalsProvider.notifier).refresh(),
            ),
          ]);
          break;

        case AppRoute.segregation:
          await _safeRun(
            () => _ref.read(goalWalletsProvider.notifier).refresh(),
          );
          break;

        case AppRoute.splitCollect:
          await _safeRun(
            () => _ref.read(splitGroupsProvider.notifier).refresh(),
          );
          break;

        case AppRoute.people:
          await Future.wait(<Future<void>>[
            _safeRun(
              () => _ref.read(peopleContactsProvider.notifier).refresh(),
            ),
            _safeRun(
              () => _ref.read(peopleGroupsProvider.notifier).refresh(),
            ),
            _safeRun(
              () =>
                  _ref.read(peopleIncomingRequestsProvider.notifier).refresh(),
            ),
            _safeRun(
              () => _ref.read(peopleTransactionsProvider.notifier).refresh(),
            ),
            _safeRun(
              () => _ref.read(peopleRemindersProvider.notifier).refresh(),
            ),
          ]);
          break;

        case AppRoute.profile:
          await _safeRun(
            () => _ref.read(accountsProvider.notifier).refreshActiveProfile(),
          );
          break;

        case AppRoute.referral:
          await Future.wait(<Future<void>>[
            _safeRun(
              () =>
                  _ref.read(accountsProvider.notifier).refreshActiveProfile(),
            ),
            refreshNotifications(force: force),
          ]);
          break;

        case AppRoute.settings:
          await Future.wait(<Future<void>>[
            _safeRun(() => _ref.read(cliksSettingsProvider.notifier).refresh()),
            _safeRun(() => _ref.read(finProProvider.notifier).refresh()),
          ]);
          break;

        case AppRoute.help:
          if (accountKey != null && accountKey.isNotEmpty) {
            await _safeRun(
              () => _ref
                  .read(supportTicketsProvider(accountKey).notifier)
                  .refresh(),
            );
          }
          break;

        default:
          break;
      }
    } finally {
      _inFlightRoutes.remove(route);
    }
  }

  /// Invalidates shared financial summary providers after mutations.
  void invalidateFinancialSummaries() {
    _ref.invalidate(booksConsoleViewModelProvider);
    _ref.invalidate(booksReportsProvider);
  }

  Future<void> _safeRun(Future<void> Function() task) async {
    try {
      await task();
    } catch (_) {
      // Individual providers surface their own error states.
    }
  }

  void dispose() {
    stopPolling();
  }
}
