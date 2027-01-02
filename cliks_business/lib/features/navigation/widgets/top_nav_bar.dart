import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../core/localization/l10n_ext.dart';
import '../../../core/network/api_client.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/navigation/navigation_provider.dart';
import '../../auth/notifiers/auth_notifier.dart';
import '../../billing/providers/mobile_pos_header_provider.dart';
import 'macos_right_utility_rail.dart';
import 'macos_account_menu_card.dart';
import '../../../data/account_provider.dart';

bool _isNotificationRead(Map<String, dynamic> n) {
  return n['isRead'] == true || n['is_read'] == true || n['read'] == true;
}

class TopNotificationsNotifier
    extends StateNotifier<AsyncValue<List<Map<String, dynamic>>>> {
  TopNotificationsNotifier(this._isLoggedIn, this._email)
      : super(const AsyncValue.loading()) {
    load();
  }

  final bool _isLoggedIn;
  final String _email;
  bool _isLoading = false;
  int _gen = 0;

  Future<void> load() async {
    if (!_isLoggedIn || _email.isEmpty) {
      if (mounted) state = const AsyncValue.data(<Map<String, dynamic>>[]);
      return;
    }
    if (_isLoading) return;
    _isLoading = true;
    final gen = ++_gen;
    final targetEmail = _email;
    try {
      final res = await ApiClient.requestCliksJson(
        method: 'GET',
        path: '/notifications',
        accountKey: targetEmail,
      );
      if (!mounted || gen != _gen || _email != targetEmail) return;
      final raw = res['data'];
      List<Map<String, dynamic>> items = const <Map<String, dynamic>>[];
      if (raw is List) {
        items = raw
            .whereType<Map>()
            .map(
              (m) => m is Map<String, dynamic>
                  ? m
                  : Map<String, dynamic>.from(m),
            )
            .toList(growable: false);
      } else if (raw is Map) {
        final nested = raw['notifications'] ?? raw['items'] ?? raw['data'];
        if (nested is List) {
          items = nested
              .whereType<Map>()
              .map(
                (m) => m is Map<String, dynamic>
                    ? m
                    : Map<String, dynamic>.from(m),
              )
              .toList(growable: false);
        }
      }
      if (mounted) state = AsyncValue.data(items);
    } catch (_) {
      if (mounted && gen == _gen) {
        state = AsyncValue.data(
          state.valueOrNull ?? const <Map<String, dynamic>>[],
        );
      }
    } finally {
      _isLoading = false;
    }
  }

  Future<bool> markRead(dynamic id) async {
    final targetId = id?.toString().trim() ?? '';
    if (targetId.isEmpty || !_isLoggedIn || _email.isEmpty) return false;

    final previous = state.valueOrNull ?? const <Map<String, dynamic>>[];
    final optimistic = previous.map((n) {
      if (n['id']?.toString().trim() == targetId) {
        return <String, dynamic>{
          ...n,
          'isRead': true,
          'is_read': true,
          'read': true,
        };
      }
      return n;
    }).toList(growable: false);
    state = AsyncValue.data(optimistic);

    try {
      final res = await ApiClient.requestCliksJson(
        method: 'PUT',
        path: '/notifications/$targetId/read',
        accountKey: _email,
      );
      if (res['success'] == true || res['data'] != null) {
        final data = res['data'];
        if (data is Map) {
          final updatedIsRead = data['isRead'] ?? data['is_read'] ?? true;
          final current = state.valueOrNull ?? optimistic;
          state = AsyncValue.data(
            current.map((n) {
              if (n['id']?.toString().trim() == targetId) {
                return <String, dynamic>{
                  ...n,
                  'isRead': updatedIsRead == true,
                  'is_read': updatedIsRead == true,
                  'read': updatedIsRead == true,
                };
              }
              return n;
            }).toList(growable: false),
          );
        }
        return true;
      }
    } catch (_) {}

    if (mounted) state = AsyncValue.data(previous);
    return false;
  }

  Future<bool> markAllRead() async {
    if (!_isLoggedIn || _email.isEmpty) return false;

    final previous = state.valueOrNull ?? const <Map<String, dynamic>>[];
    final optimistic = previous
        .map(
          (n) => <String, dynamic>{
            ...n,
            'isRead': true,
            'is_read': true,
            'read': true,
          },
        )
        .toList(growable: false);
    state = AsyncValue.data(optimistic);

    try {
      final res = await ApiClient.requestCliksJson(
        method: 'PUT',
        path: '/notifications/read-all',
        accountKey: _email,
      );
      if (res['success'] == true || res['data'] != null) {
        return true;
      }
    } catch (_) {}

    if (mounted) state = AsyncValue.data(previous);
    return false;
  }
}

final topNotificationsProvider = StateNotifierProvider.autoDispose<
    TopNotificationsNotifier, AsyncValue<List<Map<String, dynamic>>>>((ref) {
  final isLoggedIn = ref.watch(authProvider.select((s) => s.isLoggedIn));
  final email = ref.watch(
    activeAccountProvider.select((a) => a.email.trim().toLowerCase()),
  );
  return TopNotificationsNotifier(isLoggedIn, email);
});

class TopNavBar extends ConsumerStatefulWidget {
  const TopNavBar({super.key, this.onGlobalSearch});

  /// Optional hook to connect the global search field to your app's
  /// existing search provider for records, documents and transactions.
  final ValueChanged<String>? onGlobalSearch;

  @override
  ConsumerState<TopNavBar> createState() => _TopNavBarState();
}

class _TopNavBarState extends ConsumerState<TopNavBar> {
  bool _isSearchExpanded = false;
  final TextEditingController _searchController = TextEditingController();
  TextEditingController? _compactSearchController;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ref = this.ref;
    final navigation = ref.watch(navigationProvider);
    final isDesktop = MediaQuery.of(context).size.width >= 1100;
    final isMacOS = !kIsWeb && defaultTargetPlatform == TargetPlatform.macOS;
    final isWindows =
        !kIsWeb && defaultTargetPlatform == TargetPlatform.windows;
    final isLinux = !kIsWeb && defaultTargetPlatform == TargetPlatform.linux;
    final isDesktopPlatform =
        isMacOS || isWindows || isLinux || (kIsWeb && isDesktop);
    final isProfileModule = navigation.currentModule == AppModule.profile;
    final headerColor = (!isDesktop && isProfileModule)
        ? AppColors.primaryGreen
        : AppColors.headerBackground;

    if (isDesktopPlatform && isDesktop) {
      return _buildMacOSNavBar(context, ref, isDesktop, navigation);
    }

    // Width determines the compact layout on web AND narrow native windows.
    // Desktop layout and all its features remain in _buildMacOSNavBar.
    return _buildCompactTwoRowNavBar(context, ref, navigation, headerColor);
  }

  String _compactNavTitle(AppLocalizations l10n, NavigationState navigation) {
    if (navigation.currentModule == AppModule.payments) {
      switch (navigation.currentRoute) {
        case AppRoute.people:
          return l10n.navPeople;
        case AppRoute.transaction:
          return l10n.txnTitle;
        case AppRoute.segregation:
          return l10n.navSegregation;
        case AppRoute.splitCollect:
          return l10n.navSplitCollect;
        case AppRoute.planner:
          return l10n.navPlanner;
        default:
          break;
      }
    } else if (navigation.currentModule == AppModule.books) {
      switch (navigation.currentRoute) {
        case AppRoute.accounting:
          return l10n.navAccounts;
        case AppRoute.purchase:
        case AppRoute.purchaseDetails:
          return l10n.navPurchases;
        case AppRoute.income:
          return l10n.navIncome;
        case AppRoute.expenses:
          return l10n.expenseTitle;
        case AppRoute.falc:
          return l10n.navFalc;
        case AppRoute.reports:
          return l10n.navReport;
        case AppRoute.taxDeductions:
          return l10n.acctTaxDeductions;
        default:
          break;
      }
    } else if (navigation.currentModule == AppModule.social) {
      switch (navigation.currentRoute) {
        case AppRoute.tradingDocs:
          return l10n.navTradingDocs;
        case AppRoute.betaClub:
          return l10n.topNavPldShort;
        default:
          break;
      }
    }
    return 'Cliks';
  }

  IconData? _compactFeatureIcon(NavigationState navigation) {
    if (navigation.currentModule == AppModule.payments) {
      switch (navigation.currentRoute) {
        case AppRoute.people:
          return LucideIcons.users;
        case AppRoute.transaction:
          return LucideIcons.receipt;
        case AppRoute.segregation:
          return LucideIcons.target;
        case AppRoute.splitCollect:
          return LucideIcons.creditCard;
        case AppRoute.planner:
          return LucideIcons.calendar;
        default:
          return null;
      }
    }
    if (navigation.currentModule == AppModule.books) {
      switch (navigation.currentRoute) {
        case AppRoute.accounting:
          return LucideIcons.calculator;
        case AppRoute.purchase:
        case AppRoute.purchaseDetails:
          return LucideIcons.shoppingCart;
        case AppRoute.income:
          return LucideIcons.banknote;
        case AppRoute.expenses:
          return LucideIcons.trendingDown;
        case AppRoute.falc:
          return LucideIcons.calculator;
        case AppRoute.reports:
          return LucideIcons.barChart3;
        case AppRoute.taxDeductions:
          return LucideIcons.shieldAlert;
        default:
          return null;
      }
    }
    if (navigation.currentModule == AppModule.social) {
      switch (navigation.currentRoute) {
        case AppRoute.tradingDocs:
          return LucideIcons.fileText;
        case AppRoute.betaClub:
          return LucideIcons.userCheck;
        default:
          return null;
      }
    }
    return null;
  }

  Widget _buildCompactTwoRowNavBar(
    BuildContext context,
    WidgetRef ref,
    NavigationState navigation,
    Color headerColor,
  ) {
    final width = MediaQuery.sizeOf(context).width;
    final veryNarrow = width < 350;

    return ColoredBox(
      color: headerColor,
      child: SizedBox(
        height: 64,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: veryNarrow ? 5 : 10),
          child: _isSearchExpanded
              ? Row(
                  children: [
                    Expanded(
                      child: Autocomplete<_SearchFeature>(
                        key: const ValueKey('mobile-live-global-search'),
                        displayStringForOption: (feature) => feature.title,
                        optionsBuilder: _findSearchFeatures,
                        optionsViewOpenDirection: OptionsViewOpenDirection.down,
                        onSelected: (feature) {
                          ref.read(navigationProvider.notifier)
                              .setModuleAndRoute(feature.module, feature.route);
                          FocusScope.of(context).unfocus();
                          WidgetsBinding.instance.addPostFrameCallback((_) {
                            if (mounted) {
                              _compactSearchController?.clear();
                              setState(() => _isSearchExpanded = false);
                            }
                          });
                        },
                        fieldViewBuilder: (
                          fieldContext,
                          fieldController,
                          fieldFocusNode,
                          onFieldSubmitted,
                        ) {
                          _compactSearchController = fieldController;
                          return ValueListenableBuilder<TextEditingValue>(
                            valueListenable: fieldController,
                            builder: (fieldContext, current, _) => Container(
                              height: 42,
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.14),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.28),
                                ),
                              ),
                              child: TextField(
                                key: const ValueKey(
                                  'mobile-global-search-field',
                                ),
                                controller: fieldController,
                                focusNode: fieldFocusNode,
                                autofocus: true,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                ),
                                cursorColor: Colors.white,
                                textInputAction: TextInputAction.search,
                                onSubmitted: (value) {
                                  if (_findSearchFeatures(
                                    TextEditingValue(text: value),
                                  ).isNotEmpty) {
                                    onFieldSubmitted();
                                  } else {
                                    _submitCompactSearch(context, ref, value);
                                  }
                                },
                                decoration: InputDecoration(
                                  hintText: context.l10n.topNavGlobalSearchHint,
                                  hintStyle: const TextStyle(
                                    color: Colors.white70,
                                    fontSize: 13,
                                  ),
                                  prefixIcon: const Icon(
                                    LucideIcons.search,
                                    color: Colors.white70,
                                    size: 18,
                                  ),
                                  suffixIcon: IconButton(
                                    tooltip: current.text.isEmpty
                                        ? context.l10n.txnCloseSearchTooltip
                                        : context.l10n.txnClearSearchTooltip,
                                    onPressed: () {
                                      if (current.text.isNotEmpty) {
                                        fieldController.clear();
                                      } else {
                                        FocusScope.of(context).unfocus();
                                        setState(
                                          () => _isSearchExpanded = false,
                                        );
                                      }
                                    },
                                    icon: const Icon(
                                      LucideIcons.x,
                                      color: Colors.white70,
                                      size: 18,
                                    ),
                                  ),
                                  isDense: true,
                                  filled: false,
                                  border: InputBorder.none,
                                  enabledBorder: InputBorder.none,
                                  focusedBorder: InputBorder.none,
                                  contentPadding: const EdgeInsets.symmetric(
                                    vertical: 11,
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                        optionsViewBuilder: (optionsContext, onPick, options) =>
                            _buildSearchOptionsOverlay(
                              optionsContext,
                              onPick,
                              options,
                              popupWidth: MediaQuery.sizeOf(optionsContext).width -
                                  (veryNarrow ? 10 : 20),
                            ),
                      ),
                    ),
                  ],
                )
              : Row(
                  children: [
                    if (navigation.currentModule != AppModule.profile)
                      Builder(
                        builder: (buttonContext) => IconButton(
                          tooltip: context.l10n.topNavOpenMenu,
                          onPressed: () =>
                              Scaffold.maybeOf(buttonContext)?.openDrawer(),
                          constraints: const BoxConstraints(
                            minWidth: 32,
                            minHeight: 38,
                          ),
                          padding: const EdgeInsets.all(4),
                          icon: const Icon(
                            LucideIcons.menu,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ),
                    Expanded(
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: InkWell(
                          onTap: () => ref
                              .read(navigationProvider.notifier)
                              .setModuleAndRoute(
                                AppModule.books,
                                AppRoute.dashboard,
                              ),
                          borderRadius: BorderRadius.circular(8),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (_compactNavTitle(context.l10n, navigation) == 'Cliks') ...[
                                Container(
                                  width: veryNarrow ? 25 : 29,
                                  height: veryNarrow ? 25 : 29,
                                  padding: const EdgeInsets.all(2),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFEAFAE3),
                                    borderRadius: BorderRadius.circular(7),
                                  ),
                                  child: Image.asset(
                                    'assets/cliks_logo.png',
                                    fit: BoxFit.contain,
                                    errorBuilder: (context, error, stackTrace) =>
                                        const Icon(
                                          Icons.verified_outlined,
                                          color: Color(0xFF166534),
                                          size: 21,
                                        ),
                                  ),
                                ),
                                const SizedBox(width: 6),
                              ] else if (_compactFeatureIcon(navigation)
                                  case final featureIcon?) ...[
                                Container(
                                  width: veryNarrow ? 25 : 29,
                                  height: veryNarrow ? 25 : 29,
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.14),
                                    borderRadius: BorderRadius.circular(7),
                                  ),
                                  child: Icon(
                                    featureIcon,
                                    color: Colors.white,
                                    size: veryNarrow ? 15 : 17,
                                  ),
                                ),
                                const SizedBox(width: 6),
                              ] else
                                const SizedBox(width: 4),
                              Flexible(
                                child: Text(
                                  _compactNavTitle(context.l10n, navigation),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w800,
                                    fontSize: veryNarrow ? 15 : 18,
                                    letterSpacing: -0.4,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Tooltip(
                      message: context.l10n.topNavGlobalSearch,
                      child: InkWell(
                        key: const ValueKey('mobile-search-toggle'),
                        onTap: () {
                          setState(() {
                            _isSearchExpanded = true;
                          });
                        },
                        borderRadius: BorderRadius.circular(10),
                        child: _compactActionSurface(
                          icon: LucideIcons.search,
                          veryNarrow: veryNarrow,
                        ),
                      ),
                    ),
                    SizedBox(width: veryNarrow ? 2 : 5),
                    // Notifications from live /notifications feed.
                    Builder(
                      builder: (context) {
                        final notifications =
                            ref.watch(topNotificationsProvider).valueOrNull ??
                            const <Map<String, dynamic>>[];
                        final unreadCount = notifications
                            .where((n) => !_isNotificationRead(n))
                            .length;
                        return Tooltip(
                          message: context.l10n.notificationsTitle,
                          child: InkWell(
                            onTap: () => _showMobileNotificationsSheet(
                              context,
                              notifications,
                            ),
                            borderRadius: BorderRadius.circular(10),
                            child: _compactActionSurface(
                              icon: LucideIcons.bell,
                              badge: unreadCount > 0,
                              badgeCount: unreadCount,
                              veryNarrow: veryNarrow,
                            ),
                          ),
                        );
                      },
                    ),
                    SizedBox(width: veryNarrow ? 2 : 5),
                    Tooltip(
                      message: context.l10n.navFinPro,
                      child: InkWell(
                        key: const ValueKey('mobile-fin-pro'),
                        onTap: () => ref
                            .read(navigationProvider.notifier)
                            .setModuleAndRoute(
                              AppModule.books,
                              AppRoute.auditHub,
                            ),
                        borderRadius: BorderRadius.circular(10),
                        child: _compactActionSurface(
                          icon: LucideIcons.briefcase,
                          veryNarrow: veryNarrow,
                        ),
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildSearchOptionsOverlay(
    BuildContext optionsContext,
    void Function(_SearchFeature) onPick,
    Iterable<_SearchFeature> options, {
    required double popupWidth,
  }) {
  final results = options.toList(growable: false);
  final highlightedIndex =
      AutocompleteHighlightedOption.of(optionsContext);
  final viewportWidth = MediaQuery.sizeOf(optionsContext).width;
  return Align(
    alignment: Alignment.topLeft,
    child: Material(
      key: const ValueKey('global-search-results-panel'),
      color: Colors.white,
      elevation: 14,
      shadowColor: const Color(0xFF064E3B)
          .withValues(alpha: 0.14),
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      child: Container(
        width: popupWidth,
        constraints: BoxConstraints(
          maxHeight: (MediaQuery.sizeOf(optionsContext).height *
                  0.55)
              .clamp(175.0, 430.0),
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: const Color(0xFFE2E8F0),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 12,
              ),
              child: Row(
                children: [
                  Flexible(
                    child: Text(
                      optionsContext.l10n.topNavFeaturesFound(results.length),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Color(0xFF334155),
                        fontWeight: FontWeight.w700,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  if (viewportWidth >= 480) ...[
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        optionsContext.l10n.topNavSearchNavHint,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.end,
                        style: const TextStyle(
                          color: Color(0xFF94A3B8),
                          fontSize: 10,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const Divider(height: 1, color: Color(0xFFE2E8F0)),
            Flexible(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 3),
                shrinkWrap: true,
                itemCount: results.length,
                itemBuilder: (rowContext, index) {
                  final feature = results[index];
                  final isHighlighted =
                      highlightedIndex == index;
                  return Material(
                    color: isHighlighted
                        ? const Color(0xFFEDFDF4)
                        : Colors.white,
                    child: InkWell(
                      key: ValueKey(
                        'global-search-result-${feature.title}',
                      ),
                      onTap: () => onPick(feature),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(
                          12, 10, 12, 10,
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                color: const Color(0xFFF0FDF4),
                                borderRadius:
                                    BorderRadius.circular(10),
                              ),
                              child: Icon(
                                feature.icon,
                                color: const Color(0xFF166534),
                                size: 18,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Wrap(
                                    crossAxisAlignment:
                                        WrapCrossAlignment.center,
                                    spacing: 6,
                                    runSpacing: 3,
                                    children: [
                                      _searchResultTag(
                                        feature.category,
                                      ),
                                      Text(
                                        feature.kind,
                                        style: const TextStyle(
                                          color: Color(0xFF94A3B8),
                                          fontSize: 10,
                                          fontWeight:
                                              FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    feature.title,
                                    style: const TextStyle(
                                      color: Color(0xFF0F172A),
                                      fontWeight: FontWeight.w700,
                                      fontSize: 13,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    feature.description,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: Color(0xFF64748B),
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    ),
  );
  }

  Widget _compactActionSurface({
    IconData? icon,
    bool badge = false,
    int badgeCount = 0,
    required bool veryNarrow,
  }) {
    final showCount = badgeCount > 0;
    return Container(
      width: veryNarrow ? 32 : 36,
      height: 36,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white.withValues(alpha: 0.19)),
      ),
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          if (icon != null) Icon(icon, color: Colors.white, size: 19),
          if (showCount)
            Positioned(
              right: -6,
              top: -5,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
                decoration: BoxDecoration(
                  color: const Color(0xFFEF4444),
                  borderRadius: BorderRadius.circular(10),
                ),
                alignment: Alignment.center,
                child: Text(
                  badgeCount > 99 ? '99+' : '$badgeCount',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 9.5,
                    fontWeight: FontWeight.w700,
                    height: 1.1,
                  ),
                ),
              ),
            )
          else if (badge)
            const Positioned(
              right: -3,
              top: -3,
              child: CircleAvatar(
                backgroundColor: Colors.redAccent,
                radius: 3.5,
              ),
            ),
        ],
      ),
    );
  }

  /// Ranked, partial matches. Every word must be present somewhere in the
  /// feature's title, description, category or search keywords.
  Iterable<_SearchFeature> _findSearchFeatures(
    TextEditingValue text,
  ) {
    final query = text.text.toLowerCase().trim().replaceAll(
      RegExp(r'\s+'), ' ',
    );
    if (query.isEmpty) return const <_SearchFeature>[];
    final words = query.split(' ');
    final catalog = _buildSearchCatalog(context.l10n);
    final matches = <({int rank, int index, _SearchFeature feature})>[];
    for (var i = 0; i < catalog.length; i++) {
      final feature = catalog[i];
      final title = feature.title.toLowerCase();
      final searchable = ('$title ${feature.category} '
          '${feature.description} ${feature.keywords}').toLowerCase();
      if (!words.every(searchable.contains)) continue;
      final rank = title.startsWith(query)
          ? 0
          : (title.contains(query) ? 1 : 2);
      matches.add((rank: rank, index: i, feature: feature));
    }
    matches.sort((a, b) {
      final byRank = a.rank.compareTo(b.rank);
      return byRank != 0 ? byRank : a.index.compareTo(b.index);
    });
    return matches.take(8).map((match) => match.feature);
  }

  Widget _searchResultTag(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
      decoration: BoxDecoration(
        color: const Color(0xFFDCFCE7),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Color(0xFF166534),
          fontWeight: FontWeight.w800,
          fontSize: 9,
        ),
      ),
    );
  }

  /// Navigate to supported pages when a full record-search service has not
  /// been supplied. All cross-module routes must select their owning module.
  void _submitCompactSearch(
    BuildContext context,
    WidgetRef ref,
    String rawQuery,
  ) {
    final query = rawQuery.trim();
    if (query.isEmpty) return;

    // Defer to the application's complete global search when connected.
    if (widget.onGlobalSearch != null) {
      widget.onGlobalSearch!(query);
      return;
    }

    const knownPages = <String, AppRoute>{
      'dashboard': AppRoute.dashboard,
      'home': AppRoute.dashboard,
      'accounts': AppRoute.accounting,
      'accounting': AppRoute.accounting,
      'purchases': AppRoute.purchaseDetails,
      'income': AppRoute.income,
      'expense': AppRoute.expenses,
      'expenses': AppRoute.expenses,
      'falc': AppRoute.falc,
      'reports': AppRoute.reports,
      'report': AppRoute.reports,
      'payments': AppRoute.people,
      'payment': AppRoute.people,
      'transaction': AppRoute.transaction,
      'transactions': AppRoute.transaction,
      'segregation': AppRoute.segregation,
      'planner': AppRoute.planner,
      'payment planner': AppRoute.planner,
      'financial tools': AppRoute.financialTools,
      'education planner': AppRoute.educationPlanner,
      'education fee & semester planner': AppRoute.educationPlanner,
      'split & collect': AppRoute.splitCollect,
      'split and collect': AppRoute.splitCollect,
      'people': AppRoute.people,
      'trading docs': AppRoute.tradingDocs,
      'partner launch desk': AppRoute.betaClub,
      'settings': AppRoute.settings,
      'help': AppRoute.help,
      'help & support': AppRoute.help,
      'refer & earn': AppRoute.referral,
      'fin pro': AppRoute.auditHub,
      'profile': AppRoute.profile,
    };

    final normalizedQuery = query.toLowerCase().replaceAll(RegExp(r'\s+'), ' ');
    final target = knownPages[normalizedQuery];
    if (target != null) {
      // setRoute alone may leave the previous module selected. Always update
      // module and page together for cross-module search results.
      final AppModule module;
      if (target == AppRoute.transaction ||
          target == AppRoute.segregation ||
          target == AppRoute.planner ||
          target == AppRoute.financialTools ||
          target == AppRoute.educationPlanner ||
          target == AppRoute.splitCollect ||
          target == AppRoute.people) {
        module = AppModule.payments;
      } else if (target == AppRoute.tradingDocs ||
          target == AppRoute.betaClub ||
          target == AppRoute.referral) {
        module = AppModule.social;
      } else if (target == AppRoute.profile) {
        module = AppModule.profile;
      } else {
        module = AppModule.books;
      }

      ref.read(navigationProvider.notifier).setModuleAndRoute(module, target);
      FocusScope.of(context).unfocus();
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(context.l10n.topNavSearchNoMatch),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  Future<void> _showMobileQuickToolbar(
    BuildContext context,
    WidgetRef ref,
    AppRoute currentRoute,
  ) async {
    await showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) {
        void navigate(AppRoute route) {
          Navigator.of(sheetContext).pop();
          ref.read(navigationProvider.notifier).setRoute(route);
        }

        return Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 22),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: Text(
                  context.l10n.topNavQuickToolbar,
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
              ListTile(
                leading: const Icon(LucideIcons.settings),
                title: Text(context.l10n.navSettings),
                onTap: () => navigate(AppRoute.settings),
              ),
              ListTile(
                leading: const Icon(LucideIcons.helpCircle),
                title: Text(context.l10n.navHelpSupport),
                onTap: () => navigate(AppRoute.help),
              ),
              ListTile(
                leading: const Icon(LucideIcons.landmark),
                title: Text(context.l10n.navFinPro),
                onTap: () => navigate(AppRoute.auditHub),
              ),
              if (currentRoute == AppRoute.pos)
                ListTile(
                  leading: const Icon(LucideIcons.settings),
                  title: Text(context.l10n.topNavPosSettings),
                  onTap: () {
                    Navigator.of(sheetContext).pop();
                    ref.read(mobilePosHeaderProvider).onOpenSettings?.call();
                  },
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMacOSNavBar(
    BuildContext context,
    WidgetRef ref,
    bool isDesktop,
    NavigationState navigation,
  ) {
    final activeAccount = ref.watch(activeAccountProvider);
    final userEmail = activeAccount.email.trim().isNotEmpty
        ? activeAccount.email.trim()
        : '';
    final userDisplayName = userEmail.contains('@')
        ? userEmail.split('@').first
        : (activeAccount.name.isNotEmpty
            ? activeAccount.name
            : context.l10n.topNavUserFallback);

    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: const BoxDecoration(color: AppColors.headerBackground),
      child: Row(
        children: [
          // Left: Logo + Brand Name
          InkWell(
            onTap: () => ref
                .read(navigationProvider.notifier)
                .setModuleAndRoute(AppModule.books, AppRoute.dashboard),
            borderRadius: BorderRadius.circular(8),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  clipBehavior: Clip.antiAlias,
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEAFAE3),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Image.asset(
                    'assets/cliks_logo.png',
                    width: 24,
                    height: 24,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) => Image.asset(
                      'assets/images/icon.png',
                      width: 24,
                      height: 24,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                const Text(
                  'Cliks',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    letterSpacing: -0.5,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 16),

          // Center: Keep Module Selector visible and expand Search inline to its right
          Expanded(
            child: Builder(
              builder: (context) {
                final moduleSelector = Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.35),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _buildMacOSModulePill(
                        label: Localizations.of<AppLocalizations>(
                              context,
                              AppLocalizations,
                            )?.navBooks ??
                            'Books',
                        isActive: navigation.currentModule == AppModule.books,
                        onTap: () => ref
                            .read(navigationProvider.notifier)
                            .setModuleAndRoute(
                              AppModule.books,
                              AppRoute.dashboard,
                            ),
                      ),
                      _buildMacOSModulePill(
                        label: Localizations.of<AppLocalizations>(
                              context,
                              AppLocalizations,
                            )?.navPayments ??
                            'Payments',
                        isActive:
                            navigation.currentModule == AppModule.payments,
                        onTap: () => ref
                            .read(navigationProvider.notifier)
                            .setModuleAndRoute(
                              AppModule.payments,
                              AppRoute.people,
                            ),
                      ),
                      _buildMacOSModulePill(
                        label: Localizations.of<AppLocalizations>(
                              context,
                              AppLocalizations,
                            )?.navSocial ??
                            'Social',
                        isActive: navigation.currentModule == AppModule.social,
                        onTap: () => ref
                            .read(navigationProvider.notifier)
                            .setModuleAndRoute(
                              AppModule.social,
                              AppRoute.betaClub,
                            ),
                      ),
                    ],
                  ),
                );

                final expandedSearchBar = ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: 340,
                    maxHeight: 40,
                  ),
                  child: Autocomplete<_SearchFeature>(
                    key: const ValueKey('desktop-live-global-search'),
                    displayStringForOption: (feature) => feature.title,
                    optionsBuilder: _findSearchFeatures,
                    optionsViewOpenDirection: OptionsViewOpenDirection.down,
                    onSelected: (feature) {
                      ref.read(navigationProvider.notifier).setModuleAndRoute(
                            feature.module,
                            feature.route,
                          );
                      FocusScope.of(context).unfocus();
                      setState(() => _isSearchExpanded = false);
                    },
                    fieldViewBuilder: (
                      fieldContext,
                      fieldController,
                      fieldFocusNode,
                      onFieldSubmitted,
                    ) => Container(
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.24),
                        ),
                      ),
                      child: TextField(
                        key: const ValueKey('desktop-global-search-field'),
                        controller: fieldController,
                        focusNode: fieldFocusNode,
                        autofocus: true,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13.5,
                        ),
                        cursorColor: Colors.white,
                        textInputAction: TextInputAction.search,
                        onSubmitted: (value) {
                          if (_findSearchFeatures(
                            TextEditingValue(text: value),
                          ).isNotEmpty) {
                            onFieldSubmitted();
                          } else {
                            _submitCompactSearch(context, ref, value);
                          }
                        },
                        decoration: InputDecoration(
                          hintText: context.l10n.topNavSearchPagesHint,
                          hintStyle: TextStyle(
                            color: Colors.white.withValues(alpha: 0.6),
                            fontSize: 13,
                          ),
                          prefixIcon: const Icon(
                            LucideIcons.search,
                            color: Colors.white70,
                            size: 18,
                          ),
                          suffixIcon: IconButton(
                            tooltip: context.l10n.txnCloseSearchTooltip,
                            icon: const Icon(
                              LucideIcons.x,
                              color: Colors.white70,
                              size: 18,
                            ),
                            onPressed: () =>
                                setState(() => _isSearchExpanded = false),
                          ),
                          isDense: true,
                          filled: false,
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 11,
                          ),
                        ),
                      ),
                    ),
                    optionsViewBuilder: (optionsContext, onPick, options) {
                      final available =
                          MediaQuery.sizeOf(optionsContext).width - 32;
                      return _buildSearchOptionsOverlay(
                        optionsContext,
                        onPick,
                        options,
                        popupWidth: available < 420 ? available : 420,
                      );
                    },
                  ),
                );

                if (!_isSearchExpanded) {
                  return Center(child: moduleSelector);
                }

                return Row(
                  children: [
                    moduleSelector,
                    const SizedBox(width: 14),
                    Expanded(
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: expandedSearchBar,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),

          const SizedBox(width: 12),

          // Right: Action items matching reference image
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
                  // 1. Search button (collapses into inline expanded search when active)
                  if (!_isSearchExpanded) ...[
                    _buildMacOSCircleButton(
                      icon: LucideIcons.search,
                      tooltip: context.l10n.peopleSearch,
                      onTap: () => setState(() => _isSearchExpanded = true),
                    ),
                    const SizedBox(width: 8),
                  ],

                  // 2. Notifications Bell button
                  Builder(
                    builder: (context) {
                      final notifications =
                          ref.watch(topNotificationsProvider).valueOrNull ??
                          const <Map<String, dynamic>>[];
                      final unreadCount = notifications
                          .where((n) => !_isNotificationRead(n))
                          .length;
                      return _buildMacOSCircleButton(
                        icon: LucideIcons.bell,
                        tooltip: context.l10n.notificationsTitle,
                        onTap: () => _showDesktopNotificationsDialog(context),
                        child: Stack(
                          alignment: Alignment.center,
                          clipBehavior: Clip.none,
                          children: [
                            const Icon(
                              LucideIcons.bell,
                              color: Colors.white,
                              size: 18,
                            ),
                            if (unreadCount > 0)
                              Positioned(
                                right: -4,
                                top: -4,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 4,
                                    vertical: 1,
                                  ),
                                  constraints: const BoxConstraints(
                                    minWidth: 16,
                                    minHeight: 16,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFEF4444),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    unreadCount > 99 ? '99+' : '$unreadCount',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 9.5,
                                      fontWeight: FontWeight.w700,
                                      height: 1.1,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      );
                    },
                  ),
                  const SizedBox(width: 8),

                  // 3. FIN PRO Capsule button (visible on top right in macOS header)
                  _buildMacOSCapsuleButton(
                    onTap: () {
                      ref
                          .read(navigationProvider.notifier)
                          .setModuleAndRoute(
                            AppModule.books,
                            AppRoute.auditHub,
                          );
                    },
                    tooltip: context.l10n.topNavFinProAuditHub,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          LucideIcons.landmark,
                          color: Colors.white,
                          size: 16,
                        ),
                        const SizedBox(width: 7),
                        Text(
                          context.l10n.navFinPro,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),

                  // 4. User Profile Capsule button (ravinew2004 ▾ / ▴)
                  _buildMacOSCapsuleButton(
                    tooltip: context.l10n.topNavAccountSettings,
                    onTap: () {
                      ref.read(macosBetaAppsVisibleProvider.notifier).state =
                          false;
                      ref
                          .read(macosAccountMenuVisibleProvider.notifier)
                          .update((v) => !v);
                    },
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          LucideIcons.circleUser,
                          color: Colors.white,
                          size: 18,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          userDisplayName,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Icon(
                          ref.watch(macosAccountMenuVisibleProvider)
                              ? LucideIcons.chevronUp
                              : LucideIcons.chevronDown,
                          color: Colors.white70,
                          size: 14,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),

                  // 5. Bit-Tools Toolbar Button
                  _buildMacOSCircleButton(
                    icon: LucideIcons.slidersHorizontal,
                    tooltip: ref.watch(macosBetaAppsVisibleProvider)
                        ? context.l10n.topNavCloseToolbar
                        : context.l10n.topNavOpenToolbar,
                    isActive: ref.watch(macosBetaAppsVisibleProvider),
                    onTap: () {
                      ref.read(macosAccountMenuVisibleProvider.notifier).state =
                          false;
                      ref
                          .read(macosBetaAppsVisibleProvider.notifier)
                          .update((v) => !v);
                    },
                    child: Center(
                      child: CustomPaint(
                        size: const Size(18, 22),
                        painter: _BitToolMarkPainter(
                          color: ref.watch(macosBetaAppsVisibleProvider)
                              ? const Color(0xFF166534)
                              : Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
        ],
      ),
    );
  }

  Widget _buildMacOSCircleButton({
    required IconData icon,
    String? tooltip,
    VoidCallback? onTap,
    bool isActive = false,
    Widget? child,
  }) {
    final button = Material(
      color: Colors.transparent,
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isActive
                ? Colors.white
                : Colors.black.withValues(alpha: 0.2),
            border: Border.all(
              color: isActive
                  ? Colors.white
                  : Colors.white.withValues(alpha: 0.22),
              width: 1,
            ),
          ),
          child: child ??
              Icon(
                icon,
                color: isActive ? const Color(0xFF166534) : Colors.white,
                size: 18,
              ),
        ),
      ),
    );

    if (tooltip != null) {
      return Tooltip(message: tooltip, child: button);
    }
    return button;
  }

  Widget _buildMacOSCapsuleButton({
    required Widget child,
    String? tooltip,
    VoidCallback? onTap,
  }) {
    final button = Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          height: 36,
          padding: const EdgeInsets.symmetric(horizontal: 13),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.black.withValues(alpha: 0.2),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.22),
              width: 1,
            ),
          ),
          alignment: Alignment.center,
          child: child,
        ),
      ),
    );

    if (tooltip != null) {
      return Tooltip(message: tooltip, child: button);
    }
    return button;
  }

  Widget _buildMacOSModulePill({
    required String label,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(25),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFF0F4622) : Colors.transparent,
          borderRadius: BorderRadius.circular(25),
          border: isActive
              ? Border.all(
                  color: Colors.white.withValues(alpha: 0.25),
                  width: 1.2,
                )
              : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isActive ? Colors.white : Colors.white70,
            fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
            fontSize: 13,
            letterSpacing: 0.2,
          ),
        ),
      ),
    );
  }

  String _formatNotifShortDate(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return '';
    final dt = DateTime.tryParse(trimmed);
    if (dt == null) {
      return trimmed.contains('T') ? trimmed.split('T').first : trimmed;
    }
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    final local = dt.toLocal();
    return '${local.day.toString().padLeft(2, '0')} ${months[local.month - 1]}';
  }

  void _showDesktopNotificationsDialog(BuildContext context) {
    ref.read(topNotificationsProvider.notifier).load();
    final theme = AppColors.of(context);
    showGeneralDialog<void>(
      context: context,
      barrierDismissible: true,
      barrierLabel: context.l10n.notificationsTitle,
      barrierColor: Colors.black12,
      transitionDuration: const Duration(milliseconds: 160),
      pageBuilder: (ctx, _, _) {
        return SafeArea(
          child: Align(
            alignment: Alignment.topRight,
            child: Padding(
              padding: const EdgeInsets.only(top: 64, right: 24, left: 16),
              child: Material(
                color: theme.isDark ? theme.cardSurface : Colors.white,
                elevation: 12,
                shadowColor: Colors.black.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(16),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: 460,
                    maxHeight: MediaQuery.sizeOf(ctx).height * 0.72,
                  ),
                  child: _NotificationsPanelContent(
                    formatDate: _formatNotifShortDate,
                    showFilterPills: false,
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  void _showMobileNotificationsSheet(
    BuildContext context,
    List<Map<String, dynamic>> notifications,
  ) {
    ref.read(topNotificationsProvider.notifier).load();
    final theme = AppColors.of(context);
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: theme.isDark ? theme.cardSurface : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => SafeArea(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(ctx).height * 0.78,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 10),
              Center(
                child: Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: theme.isDark
                        ? theme.border
                        : const Color(0xFFE2E8F0),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              Flexible(
                child: _NotificationsPanelContent(
                  formatDate: _formatNotifShortDate,
                  showFilterPills: true,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<PopupMenuEntry<String>> _buildNotificationMenuItems(
    List<Map<String, dynamic>> notifications,
  ) {
    if (notifications.isEmpty) {
      return [
        PopupMenuItem<String>(
          enabled: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
            child: Row(
              children: [
                const Icon(
                  LucideIcons.bellOff,
                  size: 16,
                  color: Color(0xFF94A3B8),
                ),
                const SizedBox(width: 10),
                Flexible(
                  child: Text(
                    context.l10n.topNavNoNotifications,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF64748B),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ];
    }

    return notifications.take(8).map((n) {
      final fallbackTitle = context.l10n.topNavNotificationFallback;
      final title = (n['title'] ?? n['type'] ?? fallbackTitle)
          .toString()
          .trim();
      final subtitle = (n['message'] ?? n['body'] ?? n['description'] ?? '')
          .toString()
          .trim();
      final rawTime = (n['created_at'] ?? n['time'] ?? '').toString().trim();
      final time = rawTime.contains('T')
          ? rawTime.split('T').first
          : rawTime;
      return _buildNotificationItem(
        title: title.isEmpty ? fallbackTitle : title,
        subtitle: subtitle,
        time: time,
        icon: LucideIcons.bell,
        iconColor: const Color(0xFF166534),
      );
    }).toList();
  }

  PopupMenuItem<String> _buildNotificationItem({
    required String title,
    required String subtitle,
    required String time,
    required IconData icon,
    required Color iconColor,
  }) {
    return PopupMenuItem<String>(
      enabled: false,
      child: Container(
        width: 280,
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: iconColor.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: iconColor, size: 16),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                      color: AppColors.of(context).primaryText,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 10,
                      color: AppColors.of(context).secondaryText,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    time,
                    style: const TextStyle(fontSize: 8, color: Colors.grey),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPosMobileHeaderActions(WidgetRef ref) {
    final posHeader = ref.watch(mobilePosHeaderProvider);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // 1. Settings Button
        InkWell(
          onTap: () => posHeader.onOpenSettings?.call(),
          borderRadius: BorderRadius.circular(8),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 5),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(LucideIcons.settings, size: 13, color: Colors.white),
                const SizedBox(width: 4),
                Text(
                  context.l10n.navSettings,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 5),

        // 2. 3-Dot Icon with the 4 POS Actions
        PopupMenuButton<String>(
          tooltip: context.l10n.topNavPosMenu,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          color: AppColors.of(context).isDark
              ? AppColors.of(context).cardSurface
              : Colors.white,
          elevation: 8,
          position: PopupMenuPosition.under,
          child: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                const Icon(
                  LucideIcons.ellipsisVertical,
                  size: 16,
                  color: Colors.white,
                ),
                if (posHeader.heldCartsCount > 0)
                  Positioned(
                    top: -3,
                    right: -3,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: Color(0xFFF59E0B),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          onSelected: (val) {
            switch (val) {
              case 'warehouse':
                posHeader.onOpenWarehousePicker?.call();
                break;
              case 'hold_carts':
                posHeader.onOpenHeldCarts?.call();
                break;
              case 'history':
                posHeader.onOpenHistory?.call();
                break;
              case 'quick_add':
                posHeader.onQuickAddProduct?.call();
                break;
            }
          },
          itemBuilder: (ctx) => [
            // 1. Select POS Warehouse
            PopupMenuItem<String>(
              value: 'warehouse',
              height: 40,
              child: Row(
                children: [
                  const Icon(
                    LucideIcons.warehouse,
                    size: 15,
                    color: Color(0xFF166534),
                  ),
                  const SizedBox(width: 10),
                  Flexible(
                    child: Text(
                      ctx.l10n.topNavSelectPosWarehouse,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1F2937),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // 2. Hold Carts
            PopupMenuItem<String>(
              value: 'hold_carts',
              height: 40,
              child: Row(
                children: [
                  const Icon(
                    LucideIcons.pauseCircle,
                    size: 15,
                    color: Color(0xFFEA580C),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      ctx.l10n.topNavHoldCarts,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1F2937),
                      ),
                    ),
                  ),
                  if (posHeader.heldCartsCount > 0)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: 1.5,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEA580C),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        '${posHeader.heldCartsCount}',
                        style: const TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            // 3. Sales History
            PopupMenuItem<String>(
              value: 'history',
              height: 40,
              child: Row(
                children: [
                  const Icon(
                    LucideIcons.history,
                    size: 15,
                    color: Color(0xFF2563EB),
                  ),
                  const SizedBox(width: 10),
                  Flexible(
                    child: Text(
                      ctx.l10n.topNavSalesHistory,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1F2937),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // 4. Quick Add Product
            PopupMenuItem<String>(
              value: 'quick_add',
              height: 40,
              child: Row(
                children: [
                  const Icon(
                    LucideIcons.plusCircle,
                    size: 15,
                    color: Color(0xFF166534),
                  ),
                  const SizedBox(width: 10),
                  Flexible(
                    child: Text(
                      ctx.l10n.topNavQuickAddProduct,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1F2937),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}


// The built-in app-page search catalog; no fabricated record search.
class _SearchFeature {
  final String title;
  final String description;
  final String category;
  final String kind;
  final String keywords;
  final IconData icon;
  final AppModule module;
  final AppRoute route;

  const _SearchFeature({
    required this.title,
    required this.description,
    required this.category,
    required this.kind,
    required this.keywords,
    required this.icon,
    required this.module,
    required this.route,
  });
}

List<_SearchFeature> _buildSearchCatalog(AppLocalizations l10n) => <_SearchFeature>[
  _SearchFeature(
    title: l10n.topNavSearchTitleAccounting,
    description: l10n.topNavSearchDescAccounting,
    category: l10n.acctTitle,
    kind: l10n.topNavKindPage,
    keywords: 'account accounts accounting ledger',
    icon: LucideIcons.calculator,
    module: AppModule.books,
    route: AppRoute.accounting,
  ),
  _SearchFeature(
    title: l10n.topNavSearchTitleProfileKyc,
    description: l10n.topNavSearchDescProfileKyc,
    category: l10n.topNavCatSystem,
    kind: l10n.topNavKindPage,
    keywords: 'account user profile kyc',
    icon: LucideIcons.userRound,
    module: AppModule.profile,
    route: AppRoute.profile,
  ),
  _SearchFeature(
    title: l10n.topNavSearchTitleBooksWs,
    description: l10n.topNavSearchDescBooksWs,
    category: l10n.navBooks,
    kind: l10n.topNavKindModule,
    keywords: 'account books workspace dashboard',
    icon: LucideIcons.bookOpen,
    module: AppModule.books,
    route: AppRoute.dashboard,
  ),
  _SearchFeature(
    title: l10n.topNavFinProAuditHub,
    description: l10n.topNavSearchDescFinPro,
    category: l10n.topNavCatAudit,
    kind: l10n.topNavKindPage,
    keywords: 'account ca auditor audit finance finpro fin pro',
    icon: LucideIcons.briefcase,
    module: AppModule.books,
    route: AppRoute.auditHub,
  ),
  _SearchFeature(
    title: l10n.navPlanner,
    description: l10n.topNavSearchDescPlanner,
    category: l10n.navPayments,
    kind: l10n.topNavKindPage,
    keywords: 'planner schedule reminder',
    icon: LucideIcons.calendarDays,
    module: AppModule.payments,
    route: AppRoute.planner,
  ),
  _SearchFeature(
    title: l10n.topNavSearchTitleEduPlanner,
    description: l10n.topNavSearchDescEduPlanner,
    category: l10n.navPayments,
    kind: l10n.topNavKindPage,
    keywords: 'education fee semester planner college',
    icon: LucideIcons.graduationCap,
    module: AppModule.payments,
    route: AppRoute.educationPlanner,
  ),
  _SearchFeature(
    title: l10n.navDashboard,
    description: l10n.topNavSearchDescDashboard,
    category: l10n.navBooks,
    kind: l10n.topNavKindPage,
    keywords: 'dashboard home overview',
    icon: LucideIcons.layoutDashboard,
    module: AppModule.books,
    route: AppRoute.dashboard,
  ),
  _SearchFeature(
    title: l10n.navFalc,
    description: l10n.topNavSearchDescFalc,
    category: l10n.acctTitle,
    kind: l10n.topNavKindPage,
    keywords: 'falc emi calculator loan finance',
    icon: LucideIcons.calculator,
    module: AppModule.books,
    route: AppRoute.falc,
  ),
  _SearchFeature(
    title: l10n.navIncome,
    description: l10n.topNavSearchDescIncome,
    category: l10n.navBooks,
    kind: l10n.topNavKindPage,
    keywords: 'income revenue',
    icon: LucideIcons.banknote,
    module: AppModule.books,
    route: AppRoute.income,
  ),
  _SearchFeature(
    title: l10n.expenseTitle,
    description: l10n.topNavSearchDescExpenses,
    category: l10n.navBooks,
    kind: l10n.topNavKindPage,
    keywords: 'expense spending cost',
    icon: LucideIcons.trendingDown,
    module: AppModule.books,
    route: AppRoute.expenses,
  ),
  _SearchFeature(
    title: l10n.navPurchases,
    description: l10n.topNavSearchDescPurchases,
    category: l10n.navBooks,
    kind: l10n.topNavKindPage,
    keywords: 'purchase bills suppliers',
    icon: LucideIcons.shoppingCart,
    module: AppModule.books,
    route: AppRoute.purchaseDetails,
  ),
  _SearchFeature(
    title: l10n.topNavSearchTitleReports,
    description: l10n.topNavSearchDescReports,
    category: l10n.navBooks,
    kind: l10n.topNavKindPage,
    keywords: 'report analytics performance',
    icon: LucideIcons.barChart3,
    module: AppModule.books,
    route: AppRoute.reports,
  ),
  _SearchFeature(
    title: l10n.topNavSearchTitlePaymentsWs,
    description: l10n.topNavSearchDescPaymentsWs,
    category: l10n.navPayments,
    kind: l10n.topNavKindModule,
    keywords: 'payments workspace transactions',
    icon: LucideIcons.wallet,
    module: AppModule.payments,
    route: AppRoute.transaction,
  ),
  _SearchFeature(
    title: l10n.txnTitle,
    description: l10n.topNavSearchDescTransactions,
    category: l10n.navPayments,
    kind: l10n.topNavKindPage,
    keywords: 'transaction payment history',
    icon: LucideIcons.history,
    module: AppModule.payments,
    route: AppRoute.transaction,
  ),
  _SearchFeature(
    title: l10n.navSegregation,
    description: l10n.topNavSearchDescSegregation,
    category: l10n.navPayments,
    kind: l10n.topNavKindPage,
    keywords: 'segregation categories',
    icon: LucideIcons.split,
    module: AppModule.payments,
    route: AppRoute.segregation,
  ),
  _SearchFeature(
    title: l10n.navSplitCollect,
    description: l10n.topNavSearchDescSplitCollect,
    category: l10n.navPayments,
    kind: l10n.topNavKindPage,
    keywords: 'split collect share',
    icon: LucideIcons.gitPullRequest,
    module: AppModule.payments,
    route: AppRoute.splitCollect,
  ),
  _SearchFeature(
    title: l10n.topNavSearchTitleFinTools,
    description: l10n.topNavSearchDescFinTools,
    category: l10n.navPayments,
    kind: l10n.topNavKindPage,
    keywords: 'financial tools calculator simulator',
    icon: LucideIcons.calculator,
    module: AppModule.payments,
    route: AppRoute.financialTools,
  ),
  _SearchFeature(
    title: l10n.navPeople,
    description: l10n.topNavSearchDescPeople,
    category: l10n.navPayments,
    kind: l10n.topNavKindPage,
    keywords: 'people contact directory',
    icon: LucideIcons.users,
    module: AppModule.payments,
    route: AppRoute.people,
  ),
  _SearchFeature(
    title: l10n.navTradingDocs,
    description: l10n.topNavSearchDescTradingDocs,
    category: l10n.navSocial,
    kind: l10n.topNavKindPage,
    keywords: 'trading documents lessons',
    icon: LucideIcons.fileText,
    module: AppModule.social,
    route: AppRoute.tradingDocs,
  ),
  _SearchFeature(
    title: l10n.topNavSearchTitlePld,
    description: l10n.topNavSearchDescPld,
    category: l10n.navSocial,
    kind: l10n.topNavKindPage,
    keywords: 'partner launch desk pld',
    icon: LucideIcons.userCheck,
    module: AppModule.social,
    route: AppRoute.betaClub,
  ),
  _SearchFeature(
    title: l10n.navReferEarn,
    description: l10n.topNavSearchDescReferEarn,
    category: l10n.navSocial,
    kind: l10n.topNavKindPage,
    keywords: 'refer referrals rewards invite',
    icon: LucideIcons.gift,
    module: AppModule.social,
    route: AppRoute.referral,
  ),
  _SearchFeature(
    title: l10n.navSettings,
    description: l10n.topNavSearchDescSettings,
    category: l10n.topNavCatSystem,
    kind: l10n.topNavKindPage,
    keywords: 'settings preferences config',
    icon: LucideIcons.settings,
    module: AppModule.books,
    route: AppRoute.settings,
  ),
  _SearchFeature(
    title: l10n.navHelpSupport,
    description: l10n.topNavSearchDescHelp,
    category: l10n.topNavCatSystem,
    kind: l10n.topNavKindPage,
    keywords: 'help support faq',
    icon: LucideIcons.helpCircle,
    module: AppModule.books,
    route: AppRoute.help,
  ),
];

class _BitToolMarkPainter extends CustomPainter {
  final Color color;

  const _BitToolMarkPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final bw = w * 0.22;
    final r = Radius.circular(bw / 2);
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final x1 = w * 0.18;
    final x2 = w * 0.50;
    final x3 = w * 0.82;

    // Top-left and bottom-right dots
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(x1, h * 0.13), width: bw, height: h * 0.15),
        r,
      ),
      paint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(x3, h * 0.87), width: bw, height: h * 0.15),
        r,
      ),
      paint,
    );

    // Left, center, and right vertical bars
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(x1 - bw / 2, h * 0.28, x1 + bw / 2, h * 0.72),
        r,
      ),
      paint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(x2 - bw / 2, h * 0.18, x2 + bw / 2, h * 0.82),
        r,
      ),
      paint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(x3 - bw / 2, h * 0.28, x3 + bw / 2, h * 0.72),
        r,
      ),
      paint,
    );

    // Connecting horizontal bridge
    canvas.drawRect(
      Rect.fromCenter(
        center: Offset(w * 0.50, h * 0.50),
        width: x3 - x1,
        height: bw * 0.85,
      ),
      paint,
    );
  }

  @override
  bool shouldRepaint(_BitToolMarkPainter oldDelegate) =>
      oldDelegate.color != color;
}

class _ModulePill extends StatelessWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _ModulePill({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        decoration: BoxDecoration(
          color: isActive ? AppColors.primaryGreen : Colors.transparent,
          borderRadius: BorderRadius.circular(25),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isActive ? Colors.white : Colors.white70,
            fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
            fontSize: 15,
            letterSpacing: 0.2,
          ),
        ),
      ),
    );
  }
}

class _PointsChip extends ConsumerWidget {
  const _PointsChip();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDesktop = MediaQuery.of(context).size.width >= 1100;
    return InkWell(
      onTap: () {
        ref
            .read(navigationProvider.notifier)
            .setModuleAndRoute(AppModule.books, AppRoute.marketing);
      },
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: isDesktop ? 10 : 6,
          vertical: 6,
        ),
        decoration: BoxDecoration(
          color: AppColors.yellow.withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.yellow.withValues(alpha: 0.3)),
        ),
        child: Row(
          children: [
            const Icon(LucideIcons.coins, color: AppColors.yellow, size: 16),
            const SizedBox(width: 6),
            Text(
              context.l10n.topNavPointsLabel('1,000'),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NotificationsPanelContent extends ConsumerStatefulWidget {
  const _NotificationsPanelContent({
    required this.formatDate,
    this.showFilterPills = false,
  });

  final String Function(String raw) formatDate;
  final bool showFilterPills;

  @override
  ConsumerState<_NotificationsPanelContent> createState() =>
      _NotificationsPanelContentState();
}

class _NotificationsPanelContentState
    extends ConsumerState<_NotificationsPanelContent> {
  String _selectedFilter = 'All';

  String _formatDateTime(String raw, String localeCode) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return '';
    final parsed = DateTime.tryParse(trimmed)?.toLocal();
    if (parsed == null) return widget.formatDate(trimmed);
    try {
      final datePart = DateFormat.MMMd(localeCode).format(parsed);
      final timePart = DateFormat.jm(localeCode).format(parsed);
      return '$datePart · $timePart';
    } catch (_) {
      const months = [
        'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
        'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
      ];
      final month = months[parsed.month - 1];
      final day = parsed.day;
      final hour12 = parsed.hour % 12 == 0 ? 12 : parsed.hour % 12;
      final minute = parsed.minute.toString().padLeft(2, '0');
      final amPm = parsed.hour >= 12 ? 'PM' : 'AM';
      final hourStr = hour12.toString().padLeft(2, '0');
      return '$month $day · $hourStr:$minute $amPm';
    }
  }

  String _localizeNotificationMessage(String raw, String langCode) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty || langCode == 'en') return trimmed;

    final supplierAccepted = RegExp(
      r'^(.+?)\s+accepted your supplier connection request\.?$',
      caseSensitive: false,
    ).firstMatch(trimmed);
    if (supplierAccepted != null) {
      final name = supplierAccepted.group(1)!.trim();
      const templates = <String, String>{
        'ta': '{name} உங்கள் சப்ளையர் இணைப்பு கோரிக்கையை ஏற்றுக்கொண்டார்.',
        'hi': '{name} ने आपका सप्लायर कनेक्शन अनुरोध स्वीकार कर लिया है।',
        'te': '{name} మీ సరఫరాదారు కనెక్షన్ అభ్యర్థనను ఆమోదించారు.',
        'ml': '{name} നിങ്ങളുടെ സപ്ലയർ കണക്ഷൻ അഭ്യർത്ഥന അംഗീകരിച്ചു.',
        'kn': '{name} ನಿಮ್ಮ ಪೂರೈಕೆದಾರ ಸಂಪರ್ಕ ವಿನಂತಿಯನ್ನು ಸ್ವೀಕರಿಸಿದ್ದಾರೆ.',
        'bn': '{name} আপনার সাপ্লায়ার সংযোগ অনুরোধ গ্রহণ করেছেন।',
        'mr': '{name} यांनी तुमची पुरवठादार कनेक्शन विनंती स्वीकारली आहे.',
        'gu': '{name} એ તમારી સપ્લાયર કનેક્શન વિનંતી સ્વીકારી છે.',
        'pa': '{name} ਨੇ ਤੁਹਾਡੀ ਸਪਲਾਇਰ ਕਨੈਕਸ਼ਨ ਬੇਨਤੀ ਸਵੀਕਾਰ ਕਰ ਲਈ ਹੈ।',
        'ur': '{name} نے آپ کی سپلائر کنکشن کی درخواست قبول کر لی ہے۔',
        'or': '{name} ଆପଣଙ୍କର ସପ୍ଲାୟର ସଂଯୋଗ ଅନୁରୋଧ ଗ୍ରହଣ କରିଛନ୍ତି।',
      };
      final tpl = templates[langCode];
      if (tpl != null) return tpl.replaceAll('{name}', name);
    }

    final customerAccepted = RegExp(
      r'^(.+?)\s+accepted your customer connection request\.?$',
      caseSensitive: false,
    ).firstMatch(trimmed);
    if (customerAccepted != null) {
      final name = customerAccepted.group(1)!.trim();
      const templates = <String, String>{
        'ta': '{name} உங்கள் வாடிக்கையாளர் இணைப்பு கோரிக்கையை ஏற்றுக்கொண்டார்.',
        'hi': '{name} ने आपका ग्राहक कनेक्शन अनुरोध स्वीकार कर लिया है।',
        'te': '{name} మీ కస్టమర్ కనెక్షన్ అభ్యర్థనను ఆమోదించారు.',
        'ml': '{name} നിങ്ങളുടെ ഉപഭോക്തൃ കണക്ഷൻ അഭ്യർത്ഥന അംഗീകരിച്ചു.',
        'kn': '{name} ನಿಮ್ಮ ಗ್ರಾಹಕ ಸಂಪರ್ಕ ವಿನಂತಿಯನ್ನು ಸ್ವೀಕರಿಸಿದ್ದಾರೆ.',
        'bn': '{name} আপনার গ্রাহক সংযোগ অনুরোধ গ্রহণ করেছেন।',
        'mr': '{name} यांनी तुमची ग्राहक कनेक्शन विनंती स्वीकारली आहे.',
        'gu': '{name} એ તમારી ગ્રાહક કનેક્શન વિનંતી સ્વીકારી છે.',
        'pa': '{name} ਨੇ ਤੁਹਾਡੀ ਗਾਹਕ ਕਨੈਕਸ਼ਨ ਬੇਨਤੀ ਸਵੀਕਾਰ ਕਰ ਲਈ ਹੈ।',
        'ur': '{name} نے آپ کی کسٹمر کنکشن کی درخواست قبول کر لی ہے۔',
        'or': '{name} ଆପଣଙ୍କର ଗ୍ରାହକ ସଂଯୋଗ ଅନୁରୋଧ ଗ୍ରହଣ କରିଛନ୍ତି।',
      };
      final tpl = templates[langCode];
      if (tpl != null) return tpl.replaceAll('{name}', name);
    }

    final dueOn = RegExp(
      r'^(.+?)\s*\(([^)]+)\)\s+due on\s+(\d{4}-\d{2}-\d{2})\.?$',
      caseSensitive: false,
    ).firstMatch(trimmed);
    if (dueOn != null) {
      final name = dueOn.group(1)!.trim();
      final amount = dueOn.group(2)!.trim();
      final date = dueOn.group(3)!.trim();
      const templates = <String, String>{
        'ta': '{name} ({amount}) {date} அன்று செலுத்த வேண்டியது.',
        'hi': '{name} ({amount}) की देय तिथि {date} है।',
        'te': '{name} ({amount}) {date} నాడు చెల్లించాల్సి ఉంది.',
        'ml': '{name} ({amount}) {date}-ന് അടയ്ക്കേണ്ടതാണ്.',
        'kn': '{name} ({amount}) {date} ರಂದು ಪಾವತಿಸಬೇಕಾಗಿದೆ.',
        'bn': '{name} ({amount}) {date} তারিখে পরিশোধযোগ্য।',
        'mr': '{name} ({amount}) {date} रोजी देय आहे.',
        'gu': '{name} ({amount}) {date} ના રોજ ચૂકવવાનું બાકી છે.',
        'pa': '{name} ({amount}) {date} ਨੂੰ ਬਕਾਇਆ ਹੈ।',
        'ur': '{name} ({amount}) {date} کو واجب الادا ہے۔',
        'or': '{name} ({amount}) {date} ରେ ଦେୟ ଅଟେ।',
      };
      final tpl = templates[langCode];
      if (tpl != null) {
        return tpl
            .replaceAll('{name}', name)
            .replaceAll('{amount}', amount)
            .replaceAll('{date}', date);
      }
    }

    return trimmed;
  }

  @override
  Widget build(BuildContext context) {
    final asyncNotifs = ref.watch(topNotificationsProvider);
    final notifications = asyncNotifs.valueOrNull ?? const <Map<String, dynamic>>[];
    final unreadCount =
        notifications.where((n) => !_isNotificationRead(n)).length;

    final filtered = notifications.where((n) {
      if (!widget.showFilterPills || _selectedFilter == 'All') return true;
      final text =
          '${n['title'] ?? ''} ${n['type'] ?? ''} ${n['category'] ?? ''} ${n['message'] ?? ''}'
              .toLowerCase();
      if (_selectedFilter == 'Payments') {
        return text.contains('payment') ||
            text.contains('bill') ||
            text.contains('due');
      }
      if (_selectedFilter == 'Ledger') {
        return text.contains('ledger') ||
            text.contains('repayment') ||
            text.contains('lent') ||
            text.contains('borrowed');
      }
      return true;
    }).toList();

    final theme = AppColors.of(context);
    final accentBlue =
        theme.isDark ? const Color(0xFF60A5FA) : const Color(0xFF2563EB);

    Widget filterPill(String filterKey, String label) {
      final active = _selectedFilter == filterKey;
      return InkWell(
        onTap: () => setState(() => _selectedFilter = filterKey),
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
          decoration: BoxDecoration(
            color: active
                ? const Color(0xFF14532D)
                : (theme.isDark
                    ? theme.secondarySurface
                    : const Color(0xFFF1F5F9)),
            borderRadius: BorderRadius.circular(20),
            border: theme.isDark && !active
                ? Border.all(color: theme.border)
                : null,
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: active
                  ? Colors.white
                  : (theme.isDark
                      ? theme.primaryText
                      : const Color(0xFF334155)),
            ),
          ),
        ),
      );
    }

    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.notificationsTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: theme.primaryText,
                  ),
                ),
              ),
              if (unreadCount > 0) ...[
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: theme.isDark
                        ? accentBlue.withValues(alpha: 0.16)
                        : const Color(0xFFEFF6FF),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    l10n.topNavUnreadCount(unreadCount),
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: accentBlue,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
              ],
              Flexible(
                child: InkWell(
                  onTap: unreadCount > 0
                      ? () => ref
                          .read(topNotificationsProvider.notifier)
                          .markAllRead()
                      : null,
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 11,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: theme.isDark
                          ? theme.secondarySurface
                          : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: theme.isDark
                            ? theme.border
                            : (unreadCount > 0
                                ? const Color(0xFFCBD5E1)
                                : const Color(0xFFE2E8F0)),
                      ),
                    ),
                    child: Text(
                      l10n.topNavMarkAllRead,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                        color: unreadCount > 0
                            ? accentBlue
                            : theme.secondaryText,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          if (widget.showFilterPills) ...[
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                filterPill('All', l10n.peopleAll),
                filterPill('Payments', l10n.navPayments),
                filterPill('Ledger', l10n.topNavLedger),
              ],
            ),
          ],
          const SizedBox(height: 12),
          Divider(
            height: 1,
            color: theme.isDark ? theme.border : const Color(0xFFE5E7EB),
          ),
          const SizedBox(height: 10),
          if (asyncNotifs.isLoading && notifications.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 32),
              child: Center(
                child: SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
            )
          else if (filtered.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 32),
              child: Column(
                children: [
                  Icon(
                    LucideIcons.bellOff,
                    size: 22,
                    color: theme.secondaryText,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.topNavNoNotifications,
                    style: TextStyle(
                      fontSize: 12.5,
                      color: theme.secondaryText,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            )
          else
            Flexible(
              child: ListView.separated(
                shrinkWrap: true,
                itemCount: filtered.length,
                separatorBuilder: (_, _) => const SizedBox(height: 8),
                itemBuilder: (_, index) {
                  final n = filtered[index];
                  final notifId = n['id'];
                  final title =
                      (n['title'] ?? n['type'] ?? '').toString().trim();
                  final message =
                      (n['message'] ?? n['body'] ?? n['description'] ?? '')
                          .toString()
                          .trim();
                  final rawDisplayText = message.isNotEmpty
                      ? message
                      : (title.isNotEmpty
                          ? title
                          : l10n.topNavNotificationFallback);
                  final localeCode =
                      Localizations.localeOf(context).languageCode;
                  final displayText = _localizeNotificationMessage(
                    rawDisplayText,
                    localeCode,
                  );
                  final rawTime =
                      (n['created_at'] ?? n['createdAt'] ?? n['time'] ?? '')
                          .toString()
                          .trim();
                  final timeStr = _formatDateTime(rawTime, localeCode);
                  final isRead = _isNotificationRead(n);

                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: theme.isDark
                          ? theme.secondarySurface
                          : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isRead
                            ? theme.border
                            : (theme.isDark
                                ? accentBlue
                                : const Color(0xFF93C5FD)),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          displayText,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w500,
                            color: theme.primaryText,
                            height: 1.35,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              timeStr,
                              style: TextStyle(
                                fontSize: 11.5,
                                color: theme.secondaryText,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            if (isRead)
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    LucideIcons.check,
                                    size: 13,
                                    color: theme.secondaryText,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    l10n.topNavRead,
                                    style: TextStyle(
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w600,
                                      color: theme.secondaryText,
                                    ),
                                  ),
                                ],
                              )
                            else
                              InkWell(
                                onTap: notifId == null
                                    ? null
                                    : () => ref
                                        .read(
                                          topNotificationsProvider.notifier,
                                        )
                                        .markRead(notifId),
                                borderRadius: BorderRadius.circular(6),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 4,
                                    vertical: 2,
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        LucideIcons.check,
                                        size: 13,
                                        color: accentBlue,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        l10n.topNavMarkAsRead,
                                        style: TextStyle(
                                          fontSize: 11.5,
                                          fontWeight: FontWeight.w600,
                                          color: accentBlue,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}
