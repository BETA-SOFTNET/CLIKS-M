import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../core/localization/l10n_ext.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/theme/app_colors.dart';
import '../../navigation/shell_layout.dart';
import '../providers/subscription_provider.dart';
import '../repositories/subscription_repository.dart';
import '../utils/cashfree_checkout.dart';

class SubscriptionPage extends ConsumerStatefulWidget {
  const SubscriptionPage({super.key});

  @override
  ConsumerState<SubscriptionPage> createState() => _SubscriptionPageState();
}

class _SubscriptionPageState extends ConsumerState<SubscriptionPage> {
  bool _showAllPlansComparison = false;
  bool _isAllPlansComparisonExpanded = false;
  final Set<String> _expandedIndividualPlans = <String>{};
  final Set<String> _expandedCalculators = <String>{};
  String _billingCycle = 'annual';
  bool _isCheckoutInProgress = false;
  int _selectedPlanLevel = 2; // 0: Free, 1: Standard, 2: Growth, 3: Elite
  bool _showCalcs = false;
  final Set<String> _collapsedMobileCalcs = <String>{};

  String _backendPlanName(String planTitle) {
    switch (planTitle.trim().toLowerCase()) {
      case 'standard':
      case 'standard plan':
      case 'book plus':
        return 'Book Plus';
      case 'growth':
      case 'growth plan':
      case 'growth tier':
        return 'Growth';
      case 'elite':
      case 'elite plan':
      case 'elite suite':
        return 'Elite';
      default:
        return planTitle.trim();
    }
  }

  bool _isPlanActive(String planTitle, SubscriptionMeData? userPlan) {
    final active = (userPlan?.effectivePersonalPlan ??
            userPlan?.displayPlanName ??
            'free')
        .trim()
        .toLowerCase();
    switch (planTitle.trim().toLowerCase()) {
      case 'free':
      case 'free plan':
        return active.isEmpty || active == 'free' || active == 'free plan';
      case 'standard':
      case 'standard plan':
      case 'book plus':
        return active == 'standard' ||
            active == 'standard plan' ||
            active == 'book plus';
      case 'growth':
      case 'growth plan':
      case 'growth tier':
        return active == 'growth' ||
            active == 'growth plan' ||
            active == 'growth tier';
      case 'elite':
      case 'elite plan':
      case 'elite suite':
        return active == 'elite' ||
            active == 'elite plan' ||
            active == 'elite suite';
      default:
        return false;
    }
  }

  int _planMonthlyAmount(String planTitle) {
    switch (planTitle.trim().toLowerCase()) {
      case 'basic':
      case 'basic plan':
        return 21;
      case 'standard':
      case 'standard plan':
      case 'book plus':
        return 99;
      case 'growth':
      case 'growth plan':
        return 199;
      case 'elite':
      case 'elite plan':
      case 'elite suite':
        return 299;
      case 'fin-pro standard':
        return 417;
      case 'fin-pro premium':
        return 833;
      case 'fin-pro enterprise':
        return 1667;
      default:
        return 99;
    }
  }

  int _planAnnualAmount(String planTitle) {
    switch (planTitle.trim().toLowerCase()) {
      case 'basic':
      case 'basic plan':
        return 249;
      case 'fin-pro standard':
        return 4999;
      case 'fin-pro premium':
        return 9999;
      case 'fin-pro enterprise':
        return 19999;
      default:
        return _planMonthlyAmount(planTitle) * 12;
    }
  }

  String _formatDate(DateTime? dt) {
    if (dt == null) return '—';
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
    return '${dt.day.toString().padLeft(2, '0')} ${months[dt.month - 1]} ${dt.year}';
  }

  void _showPaymentNotConfirmedDialog(
    BuildContext context, {
    String? details,
    String? orderId,
    String? planName,
    String? planTitle,
  }) {
    final l10n = context.l10n;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Text(
          l10n.subPaymentNotConfirmedTitle,
          style: const TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.w800,
            color: Color(0xFF0F172A),
          ),
        ),
        content: Text(
          details ?? l10n.subOrderNotFoundDefault,
          style: const TextStyle(
            fontSize: 14,
            height: 1.45,
            color: Color(0xFF334155),
          ),
        ),
        actions: [
          if (orderId != null &&
              orderId.isNotEmpty &&
              planName != null &&
              planName.isNotEmpty)
            TextButton(
              onPressed: () {
                Navigator.of(ctx).pop();
                _verifyOrderAndActivate(
                  context,
                  orderId: orderId,
                  planName: planName,
                  planTitle: planTitle ?? planName,
                );
              },
              style: TextButton.styleFrom(
                foregroundColor: const Color(0xFF15803D),
                textStyle: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
              child: Text(l10n.subRecheckStatus),
            ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            style: TextButton.styleFrom(
              foregroundColor: const Color(0xFF14532D),
              textStyle: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 14,
              ),
            ),
            child: Text(l10n.actionClose),
          ),
        ],
      ),
    );
  }

  Future<void> _verifyOrderAndActivate(
    BuildContext context, {
    required String orderId,
    required String planName,
    required String planTitle,
  }) async {
    final l10n = context.l10n;
    try {
      final verified = await ref
          .read(subscriptionProvider.notifier)
          .verifyPayment(orderId: orderId, planName: planName);
      if (!context.mounted) return;
      if (verified.status.trim().toUpperCase() == 'PAID') {
        final activeLabel =
            verified.tier.isNotEmpty ? verified.tier : planTitle;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.subPlanActivated(activeLabel)),
            backgroundColor: const Color(0xFF15803D),
          ),
        );
      } else {
        _showPaymentNotConfirmedDialog(
          context,
          orderId: orderId,
          planName: planName,
          planTitle: planTitle,
          details: l10n.subPaymentStatusPendingMsg(
            orderId,
            verified.status.isNotEmpty ? verified.status : 'PENDING',
          ),
        );
      }
    } catch (e) {
      if (!context.mounted) return;
      final statusSuffix =
          e is ApiException ? ' (HTTP ${e.statusCode})' : '';
      _showPaymentNotConfirmedDialog(
        context,
        orderId: orderId,
        planName: planName,
        planTitle: planTitle,
        details: l10n.subCouldNotConfirmOrder(orderId, statusSuffix),
      );
    }
  }

  Future<void> _startDirectUpgradeCheckout(
    BuildContext context,
    String planTitle,
    SubscriptionMeData? userPlan,
  ) async {
    if (_isCheckoutInProgress || ref.read(subscriptionProvider).isMutating) {
      return;
    }
    final l10n = context.l10n;
    setState(() => _isCheckoutInProgress = true);
    final resolvedPlan = userPlan ?? ref.read(subscriptionProvider).userPlan;
    final planName = _backendPlanName(planTitle);
    final amount = _billingCycle == 'annual'
        ? _planAnnualAmount(planTitle)
        : _planMonthlyAmount(planTitle);
    try {
      final order = await ref.read(subscriptionProvider.notifier).createOrder(
            amount: amount,
            planName: planName,
            billingCycle: _billingCycle,
            customerName: (resolvedPlan?.name ?? '').trim().isNotEmpty
                ? resolvedPlan!.name.trim()
                : 'Customer',
            customerEmail: (resolvedPlan?.email ?? '').trim().isNotEmpty
                ? resolvedPlan!.email.trim()
                : 'customer@cliks.in',
            customerPhone: '9999999999',
          );
      if (order.paymentSessionId.trim().isEmpty) {
        if (context.mounted) {
          _showPaymentNotConfirmedDialog(
            context,
            orderId: order.orderId,
            planName: planName,
            planTitle: planTitle,
            details: l10n.subIncompleteCashfreeSession(order.orderId),
          );
        }
        return;
      }

      final outcome = await openCashfreeCheckout(
        orderId: order.orderId,
        paymentSessionId: order.paymentSessionId,
        mode: order.cfEnvironment,
      );
      if (!context.mounted) return;
      switch (outcome.status) {
        case CashfreeCheckoutStatus.verified:
          await _verifyOrderAndActivate(
            context,
            orderId: outcome.orderId ?? order.orderId,
            planName: planName,
            planTitle: planTitle,
          );
          break;
        case CashfreeCheckoutStatus.cancelled:
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.subPaymentCancelled)),
          );
          break;
        case CashfreeCheckoutStatus.missingSession:
        case CashfreeCheckoutStatus.failed:
          _showPaymentNotConfirmedDialog(
            context,
            orderId: order.orderId,
            planName: planName,
            planTitle: planTitle,
            details: outcome.message ??
                l10n.subCashfreeConnectFailed(order.orderId),
          );
          break;
      }
    } catch (e) {
      if (!context.mounted) return;
      final statusSuffix =
          e is ApiException ? ' (HTTP ${e.statusCode})' : '';
      _showPaymentNotConfirmedDialog(
        context,
        details: l10n.subCouldNotConfirmOrder('', statusSuffix),
      );
    } finally {
      if (mounted) {
        setState(() => _isCheckoutInProgress = false);
      }
    }
  }

  void _showUpgradeDialog(
    BuildContext context,
    String planTitle, [
    SubscriptionMeData? userPlan,
  ]) {
    final l10n = context.l10n;
    final resolvedPlan = userPlan ?? ref.read(subscriptionProvider).userPlan;
    final nameController = TextEditingController(
      text: resolvedPlan?.name ?? '',
    );
    final emailController = TextEditingController(
      text: resolvedPlan?.email ?? '',
    );
    final phoneController = TextEditingController();
    String billingCycle = 'monthly';
    bool isSubmitting = false;
    String? errorMsg;
    SubscriptionOrderResult? createdOrder;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) {
          final monthlyAmt = _planMonthlyAmount(planTitle);
          final annualAmt = _planAnnualAmount(planTitle);
          final amount = billingCycle == 'annual' ? annualAmt : monthlyAmt;

          final dialogTheme = AppColors.of(ctx);
          return AlertDialog(
            backgroundColor: dialogTheme.isDark
                ? dialogTheme.cardSurface
                : Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            title: Text(
              l10n.subUpgradePlanTitle(planTitle),
              style: TextStyle(
                fontWeight: FontWeight.w800,
                color: dialogTheme.isDark
                    ? dialogTheme.primaryText
                    : const Color(0xFF075C38),
              ),
            ),
            content: SizedBox(
              width: 420,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: ChoiceChip(
                            label: Text(l10n.subMonthlyAmountChip(monthlyAmt)),
                            selected: billingCycle == 'monthly',
                            onSelected: createdOrder != null
                                ? null
                                : (_) => setDialogState(
                                    () => billingCycle = 'monthly',
                                  ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: ChoiceChip(
                            label: Text(l10n.subAnnualAmountChip(annualAmt)),
                            selected: billingCycle == 'annual',
                            onSelected: createdOrder != null
                                ? null
                                : (_) => setDialogState(
                                    () => billingCycle = 'annual',
                                  ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: nameController,
                      enabled: createdOrder == null,
                      decoration: InputDecoration(
                        labelText: l10n.subCustomerNameLabel,
                        border: const OutlineInputBorder(),
                        isDense: true,
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: emailController,
                      enabled: createdOrder == null,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        labelText: l10n.subCustomerEmailLabel,
                        border: const OutlineInputBorder(),
                        isDense: true,
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: phoneController,
                      enabled: createdOrder == null,
                      keyboardType: TextInputType.phone,
                      decoration: InputDecoration(
                        labelText: l10n.subCustomerPhoneLabel,
                        border: const OutlineInputBorder(),
                        isDense: true,
                      ),
                    ),
                    if (createdOrder != null) ...[
                      const SizedBox(height: 12),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF0FDF4),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: const Color(0xFFBBF7D0)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.subOrderCreated(createdOrder!.orderId),
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 12.5,
                                color: Color(0xFF14532D),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              l10n.subEnvironmentLabel(
                                createdOrder!.cfEnvironment,
                                createdOrder!.mode,
                              ),
                              style: const TextStyle(
                                fontSize: 11.5,
                                color: Color(0xFF166534),
                              ),
                            ),
                            const SizedBox(height: 8),
                            SizedBox(
                              width: double.infinity,
                              child: OutlinedButton.icon(
                                onPressed: () => openCashfreeCheckout(
                                  orderId: createdOrder!.orderId,
                                  paymentSessionId:
                                      createdOrder!.paymentSessionId,
                                  mode: createdOrder!.cfEnvironment,
                                ),
                                icon: const Icon(
                                  LucideIcons.externalLink,
                                  size: 14,
                                  color: Color(0xFF14532D),
                                ),
                                label: Text(
                                  l10n.subOpenCashfreePayment,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF14532D),
                                  ),
                                ),
                                style: OutlinedButton.styleFrom(
                                  side: const BorderSide(
                                    color: Color(0xFF16A34A),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                    if (errorMsg != null) ...[
                      const SizedBox(height: 10),
                      Text(
                        errorMsg!,
                        style: const TextStyle(
                          color: Color(0xFFDC2626),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            actions: [
              TextButton(
                onPressed: isSubmitting ? null : () => Navigator.of(ctx).pop(),
                child: Text(l10n.actionCancel),
              ),
              if (createdOrder == null)
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF087443),
                    foregroundColor: Colors.white,
                  ),
                  onPressed: isSubmitting
                      ? null
                      : () async {
                          final name = nameController.text.trim();
                          final email = emailController.text.trim();
                          final phone = phoneController.text.trim();
                          if (name.isEmpty || email.isEmpty || phone.isEmpty) {
                            setDialogState(
                              () => errorMsg = l10n.subErrFieldsRequired,
                            );
                            return;
                          }
                          setDialogState(() {
                            isSubmitting = true;
                            errorMsg = null;
                          });
                          try {
                            final order = await ref
                                .read(subscriptionProvider.notifier)
                                .createOrder(
                                  amount: amount,
                                  planName: planTitle,
                                  billingCycle: billingCycle,
                                  customerName: name,
                                  customerEmail: email,
                                  customerPhone: phone,
                                );
                            if (ctx.mounted) {
                              setDialogState(() {
                                createdOrder = order;
                                isSubmitting = false;
                              });
                            }
                            final outcome = await openCashfreeCheckout(
                              orderId: order.orderId,
                              paymentSessionId: order.paymentSessionId,
                              mode: order.cfEnvironment,
                            );
                            if (outcome.status !=
                                    CashfreeCheckoutStatus.verified &&
                                outcome.status !=
                                    CashfreeCheckoutStatus.cancelled &&
                                context.mounted) {
                              _showPaymentNotConfirmedDialog(
                                context,
                                orderId: order.orderId,
                                planName: planTitle,
                                planTitle: planTitle,
                                details: outcome.message ??
                                    l10n.subCashfreeConnectFailed(order.orderId),
                              );
                            }
                          } catch (e) {
                            if (ctx.mounted) {
                              setDialogState(() {
                                isSubmitting = false;
                                errorMsg = e is ApiException
                                    ? e.message
                                    : e.toString();
                              });
                            }
                            if (context.mounted) {
                              final statusSuffix =
                                  e is ApiException
                                      ? ' (HTTP ${e.statusCode})'
                                      : '';
                              _showPaymentNotConfirmedDialog(
                                context,
                                details: l10n.subCouldNotConfirmOrder('', statusSuffix),
                              );
                            }
                          }
                        },
                  child: isSubmitting
                      ? const SizedBox(
                          width: 14,
                          height: 14,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : Text(l10n.subCreateOrderAmount(amount)),
                )
              else
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF14532D),
                    foregroundColor: Colors.white,
                  ),
                  onPressed: isSubmitting
                      ? null
                      : () async {
                          setDialogState(() {
                            isSubmitting = true;
                            errorMsg = null;
                          });
                          try {
                            final verified = await ref
                                .read(subscriptionProvider.notifier)
                                .verifyPayment(
                                  orderId: createdOrder!.orderId,
                                  planName: planTitle,
                                );
                            if (ctx.mounted) Navigator.of(ctx).pop();
                            if (mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    l10n.subPlanVerifiedMsg(
                                      verified.status,
                                      verified.tier.isNotEmpty
                                          ? verified.tier
                                          : planTitle,
                                    ),
                                  ),
                                ),
                              );
                            }
                          } catch (e) {
                            if (ctx.mounted) {
                              setDialogState(() {
                                isSubmitting = false;
                                errorMsg = e is ApiException
                                    ? e.message
                                    : e.toString();
                              });
                            }
                            if (context.mounted) {
                              final statusSuffix =
                                  e is ApiException
                                      ? ' (HTTP ${e.statusCode})'
                                      : '';
                              _showPaymentNotConfirmedDialog(
                                context,
                                details: l10n.subCouldNotConfirmOrder('', statusSuffix),
                              );
                            }
                          }
                        },
                  child: isSubmitting
                      ? const SizedBox(
                          width: 14,
                          height: 14,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : Text(l10n.subVerifyActivatePlan),
                ),
            ],
          );
        },
      ),
    ).then((_) {
      nameController.dispose();
      emailController.dispose();
      phoneController.dispose();
    });
  }

  int _selectedTierIndex =
      1; // 0: BASIC PLAN, 1: FIN-PRO (AUDITOR), 2: BETA CLUB

  @override
  Widget build(BuildContext context) {
    final subState = ref.watch(subscriptionProvider);
    final theme = AppColors.of(context);
    return Scaffold(
      backgroundColor: theme.isDark
          ? theme.background
          : const Color(0xFFF4F7F6),
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (_showAllPlansComparison) {
            return _AllPlansComparisonDashboard(
              onBack: () => setState(() => _showAllPlansComparison = false),
            );
          }
          final isMobile = constraints.maxWidth < 768;
          final padding = isMobile ? 16.0 : 24.0;
          final bottomPadding =
              padding + mobileFloatingNavBarClearance(context);
          return SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              padding,
              padding,
              padding,
              bottomPadding,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildComparisonHeader(
                  isMobile,
                ).animate().fadeIn(duration: 400.ms),
                if (subState.isLoading)
                  const Padding(
                    padding: EdgeInsets.only(top: 10),
                    child: ClipRRect(
                      borderRadius: BorderRadius.all(Radius.circular(4)),
                      child: LinearProgressIndicator(
                        minHeight: 3,
                        backgroundColor: Color(0xFFE2E8F0),
                        valueColor: AlwaysStoppedAnimation<Color>(
                          Color(0xFF087443),
                        ),
                      ),
                    ),
                  ),
                const SizedBox(height: 20),
                _buildTrialBanner(
                  isMobile,
                  subState,
                ).animate().fadeIn(duration: 450.ms, delay: 50.ms),
                const SizedBox(height: 22),
                _buildInteractiveRingsPlansSection(
                  constraints.maxWidth - padding * 2,
                  subState,
                ).animate().fadeIn(duration: 500.ms, delay: 100.ms),
                const SizedBox(height: 24),
                _buildAllPlansComparisonSection(
                  isMobile,
                ).animate().fadeIn(duration: 500.ms, delay: 120.ms),
                const SizedBox(height: 36),
                _buildBillingHistorySection(
                  isMobile,
                ).animate().fadeIn(duration: 500.ms, delay: 150.ms),
                const SizedBox(height: 32),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildComparisonHeader(bool isMobile) {
    final l10n = context.l10n;
    final title = Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xFF087443),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(
            LucideIcons.creditCard,
            color: Colors.white,
            size: 22,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.subHeaderTitle,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: AppColors.of(context).isDark
                      ? AppColors.of(context).primaryText
                      : const Color(0xFF075C38),
                  height: 1.15,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                l10n.subHeaderSubtitle,
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.of(context).secondaryText,
                ),
              ),
            ],
          ),
        ),
      ],
    );
    final billingBadge = InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () => setState(() {
        _billingCycle = _billingCycle == 'annual' ? 'monthly' : 'annual';
      }),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: const Color(0xFFDCFCE7),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 10,
          children: [
            Text(
              _billingCycle == 'annual'
                  ? l10n.subAnnualBillingCycle
                  : l10n.subMonthlyBillingCycle,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: Color(0xFF166534),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: const Color(0xFF15803D),
                borderRadius: BorderRadius.circular(7),
              ),
              child: Text(
                l10n.subActiveUpper,
                style: const TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );

    if (isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [title, const SizedBox(height: 12), billingBadge],
      );
    }
    return Row(
      children: [
        Expanded(child: title),
        const SizedBox(width: 16),
        billingBadge,
      ],
    );
  }

  Widget _buildTrialBanner(bool isMobile, SubscriptionState subState) {
    final l10n = context.l10n;
    final userPlan = subState.userPlan;
    final activePlanName = userPlan != null
        ? userPlan.displayPlanName
        : (subState.isLoading ? l10n.subLoading : l10n.subFreePlan);
    final nextRenewalStr = _formatDate(userPlan?.effectiveExpiry);
    final daysRemaining = userPlan?.daysRemaining ?? userPlan?.business.durationDays;
    final subtitleText = userPlan == null
        ? l10n.subConnectAccountPrompt
        : userPlan.isTrialPlan
            ? (daysRemaining != null && daysRemaining > 0
                ? '${l10n.subTrialWorkspaceRunning} (${l10n.subTrialDaysRemaining(daysRemaining)})'
                : l10n.subTrialWorkspaceRunning)
            : (userPlan.personalPlanSource == 'bundled' &&
                    userPlan.business.plan != null)
                ? l10n.subIncludedViaBundle(
                    userPlan.business.plan!,
                    userPlan.email,
                  )
                : l10n.subActiveForUser(
                    userPlan.email.isNotEmpty ? userPlan.email : userPlan.name,
                    userPlan.tier,
                  );
    final renewalAmtStr = userPlan?.isTrialPlan == true &&
            daysRemaining != null &&
            daysRemaining > 0
        ? l10n.subTrialDaysRemaining(daysRemaining)
        : (userPlan?.business.active == true
            ? (userPlan!.business.plan ?? l10n.acctActive)
            : '—');

    final renewalDetails = Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withValues(alpha: 0.14)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _RenewalValue(label: l10n.subNextRenewalUpper, value: nextRenewalStr),
          const SizedBox(
            height: 34,
            child: VerticalDivider(color: Colors.white30, width: 28),
          ),
          _RenewalValue(label: l10n.subSubscriptionUpper, value: renewalAmtStr),
        ],
      ),
    );

    final summary = Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.13),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(
            LucideIcons.sparkles,
            color: Colors.white,
            size: 22,
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: l10n.subActivePlanPrefix,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    TextSpan(
                      text: activePlanName,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 3),
              Text(
                subtitleText,
                style: const TextStyle(color: Colors.white, fontSize: 12),
              ),
            ],
          ),
        ),
      ],
    );

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isMobile ? 16 : 20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF08733F), Color(0xFF005B35)],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF08733F).withValues(alpha: 0.16),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: isMobile
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                summary,
                const SizedBox(height: 12),
                renewalDetails,
              ],
            )
          : Row(
              children: [
                Expanded(child: summary),
                const SizedBox(width: 14),
                renewalDetails,
              ],
            ),
    );
  }

  Widget _buildAllPlansComparisonSection(bool isMobile) {
    final l10n = context.l10n;
    final theme = AppColors.of(context);
    final accentGreen =
        theme.isDark ? theme.primaryGreen : const Color(0xFF14532D);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          decoration: BoxDecoration(
            color: theme.isDark ? theme.cardSurface : Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: _isAllPlansComparisonExpanded
                  ? accentGreen
                  : theme.border,
              width: _isAllPlansComparisonExpanded ? 1.4 : 1,
            ),
            boxShadow: const [
              BoxShadow(
                color: Color(0x0D0F172A),
                blurRadius: 16,
                offset: Offset(0, 6),
              ),
            ],
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(18),
            hoverColor: theme.isDark
                ? theme.secondarySurface
                : const Color(0xFFF8FAFC),
            onTap: () => setState(() {
              if (isMobile) {
                _showAllPlansComparison = true;
              } else {
                _isAllPlansComparisonExpanded = !_isAllPlansComparisonExpanded;
              }
            }),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
              child: Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: theme.isDark
                          ? theme.secondarySurface
                          : const Color(0xFFF0FDF4),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: theme.isDark
                            ? theme.border
                            : const Color(0xFFBBF7D0),
                      ),
                    ),
                    alignment: Alignment.center,
                    child: Icon(
                      LucideIcons.layoutGrid,
                      size: 18,
                      color: accentGreen,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.subAllPlansComparison,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: theme.primaryText,
                            letterSpacing: -0.3,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          l10n.subAllPlansComparisonSub,
                          style: TextStyle(
                            fontSize: 12.5,
                            color: theme.secondaryText,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: theme.isDark
                          ? theme.secondarySurface
                          : const Color(0xFFF0FDF4),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: theme.isDark
                            ? theme.border
                            : const Color(0xFFBBF7D0),
                      ),
                    ),
                    alignment: Alignment.center,
                    child: isMobile
                        ? Icon(
                            LucideIcons.arrowRight,
                            size: 16,
                            color: accentGreen,
                          )
                        : Text(
                            _isAllPlansComparisonExpanded ? '−' : '+',
                            style: TextStyle(
                              color: accentGreen,
                              fontSize: 18,
                              height: 1,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                  ),
                ],
              ),
            ),
          ),
        ),
        if (!isMobile && _isAllPlansComparisonExpanded) ...[
          const SizedBox(height: 14),
          _AllPlansComparisonDashboard(
            embedded: true,
            onBack: () =>
                setState(() => _isAllPlansComparisonExpanded = false),
          ),
        ],
      ],
    );
  }

  Widget _buildInteractiveRingsPlansSection(
    double availableWidth,
    SubscriptionState subState,
  ) {
    final l10n = context.l10n;
    final planSpecs = [
      (
        backendName: 'Free',
        name: l10n.subPlanFree,
        who: l10n.subPlanFreeWho,
        priceMonthly: '₹0',
        annualBill: l10n.subFreeForever,
        ink: const Color(0xFF15803D),
      ),
      (
        backendName: 'Standard',
        name: l10n.subPlanStandard,
        who: l10n.subPlanStandardWho,
        priceMonthly: '₹99',
        annualBill: l10n.subAnnualBillStandard,
        ink: const Color(0xFF15532E),
      ),
      (
        backendName: 'Growth',
        name: l10n.subPlanGrowth,
        who: l10n.subPlanGrowthWho,
        priceMonthly: '₹199',
        annualBill: l10n.subAnnualBillGrowth,
        ink: const Color(0xFF1D4ED8),
      ),
      (
        backendName: 'Elite',
        name: l10n.subPlanElite,
        who: l10n.subPlanEliteWho,
        priceMonthly: '₹299',
        annualBill: l10n.subAnnualBillElite,
        ink: const Color(0xFF8A6100),
      ),
    ];

    final features = <List<String>>[
      [
        l10n.subCatDashboardTracking,
        l10n.subFeatDashFree,
        l10n.subFeatDashStandard,
        l10n.subFeatDashGrowth,
        l10n.subFeatDashElite,
      ],
      [
        l10n.subCatInvestments,
        l10n.subFeatInvFree,
        l10n.subFeatInvStandard,
        l10n.subFeatInvGrowth,
        l10n.subFeatInvElite,
      ],
      [
        l10n.subCatLoansDebt,
        l10n.subFeatLoanFree,
        l10n.subFeatLoanStandard,
        l10n.subFeatLoanGrowth,
        l10n.subFeatLoanElite,
      ],
      [
        l10n.subCatBillsRenewals,
        l10n.subFeatBillsFree,
        l10n.subFeatBillsStandard,
        l10n.subFeatBillsGrowth,
        l10n.subFeatBillsElite,
      ],
      [
        l10n.subCatReports,
        l10n.subFeatRepFree,
        l10n.subFeatRepStandard,
        l10n.subFeatRepGrowth,
        l10n.subFeatRepElite,
      ],
      [
        l10n.subCatBanking,
        l10n.subFeatBankFree,
        l10n.subFeatBankStandard,
        l10n.subFeatBankGrowth,
        l10n.subFeatBankElite,
      ],
      [
        l10n.subCatGroupsSplits,
        l10n.subFeatGroupFree,
        l10n.subFeatGroupStandard,
        l10n.subFeatGroupGrowth,
        l10n.subFeatGroupElite,
      ],
      [
        l10n.subCatPlannerWallets,
        l10n.subFeatPlanFree,
        l10n.subFeatPlanStandard,
        l10n.subFeatPlanGrowth,
        l10n.subFeatPlanGrowth,
      ],
      [
        l10n.navFinPro,
        l10n.subCellNotListed,
        l10n.subFeatFinProStandard,
        l10n.subFeatFinProGrowth,
        l10n.subFeatFinProElite,
      ],
      [
        l10n.subCatStoreRewards,
        l10n.subFeatStoreFree,
        l10n.subFeatStoreStandard,
        l10n.subFeatStoreGrowth,
        l10n.subFeatStoreElite,
      ],
      [
        l10n.subCatAnalyticsExtras,
        l10n.subFeatAnaFree,
        l10n.subFeatAnaStandard,
        l10n.subFeatAnaGrowth,
        l10n.subFeatAnaElite,
      ],
      [
        l10n.subCatSecuritySupport,
        l10n.subFeatSecFree,
        l10n.subFeatSecStandard,
        l10n.subFeatSecGrowthElite,
        l10n.subFeatSecGrowthElite,
      ],
    ];

    const calcGroups = <List<String>>[
      [
        'Basic Financial Calculators',
        'Simple Interest',
        'EMI',
        'Loan Eligibility',
        'Loan Interest',
        'Savings Planner',
        'Income Tax',
        'Net Worth',
        'Budget Calculator',
        'Currency Converter',
        'Daily Expense',
        'Percentage',
      ],
      [
        'Home Loan',
        'Vehicle Loan',
        'SIP',
        'FD',
        'RD',
        'Income Tax',
        'Net Worth',
        'Home Affordability',
        'Standard Daily Finance',
      ],
      [
        'Loan Prepayment',
        'Lumpsum',
        'PPF',
        'EPF',
        'NPS',
        'Advanced Tax & Salary',
        'Financial Simulator',
        'Inflation Impact',
        'Advanced Daily Finance',
      ],
      [
        'EMI',
        'Loan Eligibility',
        'Loan Interest',
        'Loan Prepayment',
        'Loan Comparison',
        'Debt-to-Income',
        'Credit Card Payoff',
        'Credit Card Minimum Payment',
        'Credit Card Utilization',
        'Loan Processing Fee',
        'Home Loan',
        'Vehicle Loan',
        'SIP',
        'Lumpsum',
        'FD',
        'RD',
        'PPF',
        'EPF',
        'Compound Interest',
        'Simple Interest',
        'ROI',
        'CAGR',
        'SWP',
        'NPS',
        'Chit Fund',
        'Income Tax',
        'Old vs New Regime',
        'GST',
        'HRA',
        'Salary',
        'Gratuity',
        'TDS',
        'Salary Hike',
        'Leave Deduction',
        'Home Affordability',
        'Monthly Budget',
        'Net Worth',
        'Financial Simulator',
        'Retirement & Future Wealth Planner',
        'Discount',
        'Percentage',
        'Fuel Cost',
        'Electricity Cost',
        'Currency Converter',
        'Price Comparison',
        'Gold Purchase',
      ],
    ];

    final l = _selectedPlanLevel.clamp(0, 3);
    final selected = planSpecs[l];
    final isCurrent = _isPlanActive(selected.backendName, subState.userPlan);
    final isDesktop = availableWidth >= 860;
    final ringScale = (availableWidth < 360 ? availableWidth / 360 : 1.0);
    final ringContainerSize = 340.0 * ringScale;
    final diameters = [340.0, 266.0, 192.0, 118.0];
    final calcTierNames = ['basic', 'standard', 'advanced', 'all'];
    final calcs = calcGroups[l];

    final billingText = l == 0
        ? l10n.subFreeForever
        : _billingCycle == 'annual'
        ? selected.annualBill
        : l10n.subBilledMonthly(selected.priceMonthly);

    String ctaLabel() {
      if (_isCheckoutInProgress || subState.isMutating) {
        return l10n.subProcessing;
      }
      if (isCurrent) return l10n.subYourCurrentPlan;
      if (l == 0) return l10n.subSwitchToFree;
      return l10n.subUpgradeYourPlan;
    }

    final featureVisuals = <String, (IconData, Color, Color)>{
      l10n.subCatDashboardTracking: (
        LucideIcons.layoutDashboard,
        const Color(0xFFECFDF5),
        const Color(0xFF15803D),
      ),
      l10n.subCatInvestments: (
        LucideIcons.trendingUp,
        const Color(0xFFEFF6FF),
        const Color(0xFF2563EB),
      ),
      l10n.subCatLoansDebt: (
        LucideIcons.landmark,
        const Color(0xFFFEF3C7),
        const Color(0xFFD97706),
      ),
      l10n.subCatBillsRenewals: (
        LucideIcons.receipt,
        const Color(0xFFF3E8FF),
        const Color(0xFF7C3AED),
      ),
      l10n.subCatReports: (
        LucideIcons.fileSpreadsheet,
        const Color(0xFFECFDF5),
        const Color(0xFF0F766E),
      ),
      l10n.subCatBanking: (
        LucideIcons.creditCard,
        const Color(0xFFECFDF5),
        const Color(0xFF059669),
      ),
      l10n.subCatGroupsSplits: (
        LucideIcons.users,
        const Color(0xFFF3E8FF),
        const Color(0xFF7C3AED),
      ),
      l10n.subCatPlannerWallets: (
        LucideIcons.wallet,
        const Color(0xFFEFF6FF),
        const Color(0xFF2563EB),
      ),
      l10n.navFinPro: (
        LucideIcons.shieldCheck,
        const Color(0xFFFEF2F2),
        const Color(0xFFDC2626),
      ),
      l10n.subCatStoreRewards: (
        LucideIcons.gift,
        const Color(0xFFFEF3C7),
        const Color(0xFFD97706),
      ),
      l10n.subCatAnalyticsExtras: (
        LucideIcons.sparkles,
        const Color(0xFFEFF6FF),
        const Color(0xFF2563EB),
      ),
      l10n.subCatSecuritySupport: (
        LucideIcons.lock,
        const Color(0xFFECFDF5),
        const Color(0xFF15803D),
      ),
    };

    BoxDecoration ringDecoration(int i) {
      final isSelected = i == l;
      final isIncluded = i < l;
      if (isSelected) {
        final colors = switch (i) {
          3 => const [Color(0xFFFBBF24), Color(0xFFD97706), Color(0xFF92400E)],
          2 => const [Color(0xFF60A5FA), Color(0xFF2563EB), Color(0xFF1E40AF)],
          1 => const [Color(0xFF34D399), Color(0xFF059669), Color(0xFF065F46)],
          _ => const [Color(0xFF4ADE80), Color(0xFF16A34A), Color(0xFF14532D)],
        };
        return BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            center: const Alignment(-0.25, -0.35),
            radius: 0.9,
            colors: colors,
          ),
          boxShadow: [
            BoxShadow(
              color: colors[1].withValues(alpha: 0.35),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.45),
            width: 1.5,
          ),
        );
      }
      if (isIncluded) {
        return BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            center: Alignment.bottomCenter,
            radius: 1.0,
            colors: [
              const Color(0xFF34D399).withValues(alpha: 0.45 - i * 0.08),
              const Color(0xFFECFDF5),
            ],
          ),
          border: Border.all(
            color: const Color(0xFF0F766E).withValues(alpha: 0.28),
            width: 1.4,
          ),
        );
      }
      return BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withValues(alpha: 0.16),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.45),
          width: 1.4,
        ),
      );
    }

    final theme = AppColors.of(context);
    final leftSection = Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.w800,
              color: theme.primaryText,
              height: 1.15,
            ),
            children: [
              TextSpan(text: l10n.subHeroWatchYour),
              TextSpan(
                text: l10n.subHeroMoneyWorld,
                style: TextStyle(
                  color: theme.isDark ? theme.primaryGreen : selected.ink,
                ),
              ),
              TextSpan(text: l10n.subHeroGrow),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: theme.isDark
                ? theme.secondarySurface
                : const Color(0xFFF1F5F9),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: theme.border),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              InkWell(
                onTap: () => setState(() => _billingCycle = 'annual'),
                borderRadius: BorderRadius.circular(999),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: _billingCycle == 'annual'
                        ? const Color(0xFF15532E)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        l10n.subAnnualToggle,
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          color: _billingCycle == 'annual'
                              ? Colors.white
                              : theme.secondaryText,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: _billingCycle == 'annual'
                              ? const Color(0xFFDCFCE7)
                              : (theme.isDark
                                  ? theme.cardSurface
                                  : const Color(0xFFE2E8F0)),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          l10n.subSave20,
                          style: const TextStyle(
                            fontSize: 10.5,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF15803D),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              InkWell(
                onTap: () => setState(() => _billingCycle = 'monthly'),
                borderRadius: BorderRadius.circular(999),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: _billingCycle == 'monthly'
                        ? const Color(0xFF15532E)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    l10n.subMonthlyToggle,
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                      color: _billingCycle == 'monthly'
                          ? Colors.white
                          : theme.secondaryText,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        SizedBox(
          width: ringContainerSize,
          height: ringContainerSize,
          child: Stack(
            alignment: Alignment.bottomCenter,
            children: [
              for (int i = 0; i < 4; i++)
                Positioned(
                  bottom: 0,
                  left:
                      (ringContainerSize - diameters[i] * ringScale) / 2,
                  child: GestureDetector(
                    onTap: () => setState(() => _selectedPlanLevel = i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      width: diameters[i] * ringScale,
                      height: diameters[i] * ringScale,
                      padding: EdgeInsets.only(
                        top: i == 3 ? 0 : 12 * ringScale,
                      ),
                      decoration: ringDecoration(i),
                      child: Align(
                        alignment: i == 3
                            ? Alignment.center
                            : Alignment.topCenter,
                        child: Text(
                          planSpecs[i].name,
                          style: TextStyle(
                            fontSize: 13.5 * ringScale,
                            fontWeight: FontWeight.w700,
                            color: i >= l
                                ? Colors.white
                                : const Color(0xFF0F5A2E),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            style: TextStyle(color: theme.primaryText),
            children: [
              TextSpan(
                text: selected.priceMonthly,
                style: const TextStyle(
                  fontSize: 52,
                  fontWeight: FontWeight.w800,
                ),
              ),
              TextSpan(
                text: l10n.subPerMonthSlash,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: theme.secondaryText,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 4),
        Text(
          billingText,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 12.5, color: theme.secondaryText),
        ),
        const SizedBox(height: 4),
        Text(
          selected.who,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 13.5, color: theme.secondaryText),
        ),
        const SizedBox(height: 18),
        Container(
          width: double.infinity,
          height: 50,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient: (_isCheckoutInProgress || subState.isMutating)
                ? null
                : const LinearGradient(
                    colors: [Color(0xFF15803D), Color(0xFF0F4C29)],
                  ),
            color: (_isCheckoutInProgress || subState.isMutating)
                ? const Color(0xFFCBD5E1)
                : null,
            boxShadow: (_isCheckoutInProgress || subState.isMutating)
                ? null
                : [
                    BoxShadow(
                      color: const Color(0xFF15532E).withValues(alpha: 0.25),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
          ),
          child: ElevatedButton(
            onPressed: (_isCheckoutInProgress ||
                    subState.isMutating ||
                    isCurrent)
                ? null
                : () {
                    if (l == 0) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(l10n.subDowngradeToFreeMsg),
                        ),
                      );
                      return;
                    }
                    _startDirectUpgradeCheckout(
                      context,
                      selected.backendName,
                      subState.userPlan,
                    );
                  },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.transparent,
              shadowColor: Colors.transparent,
              foregroundColor: Colors.white,
              disabledBackgroundColor: Colors.transparent,
              disabledForegroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              textStyle: const TextStyle(
                fontSize: 14.5,
                fontWeight: FontWeight.w700,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (isCurrent) ...[
                  const Icon(LucideIcons.circleCheck, size: 16),
                  const SizedBox(width: 8),
                ],
                Flexible(
                  child: Text(
                    isCurrent ? l10n.subYourActivePlan : ctaLabel(),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );

    final rightSection = Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.isDark ? theme.cardSurface : Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: theme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              final twoCols = constraints.maxWidth >= 520;
              final colWidth = twoCols
                  ? (constraints.maxWidth - 14) / 2
                  : constraints.maxWidth;
              return Wrap(
                spacing: 14,
                runSpacing: 12,
                children: features.map((f) {
                  final isNotListed = f[l + 1] == l10n.subCellNotListed;
                  final visual = featureVisuals[f[0]] ??
                      (
                        LucideIcons.check,
                        const Color(0xFFECFDF5),
                        const Color(0xFF15803D),
                      );
                  return Container(
                    width: colWidth,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: theme.isDark
                          ? theme.secondarySurface
                          : (isNotListed
                              ? const Color(0xFFF1F5F9)
                              : const Color(0xFFFCFFFD)),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: theme.border),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 34,
                          height: 34,
                          decoration: BoxDecoration(
                            color: isNotListed
                                ? (theme.isDark
                                    ? theme.cardSurface
                                    : const Color(0xFFE2E8F0))
                                : (theme.isDark
                                    ? visual.$3.withValues(alpha: 0.18)
                                    : visual.$2),
                            borderRadius: BorderRadius.circular(9),
                          ),
                          child: Icon(
                            visual.$1,
                            size: 16,
                            color: isNotListed
                                ? theme.secondaryText
                                : visual.$3,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                f[0],
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w800,
                                  color: theme.primaryText,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                f[l + 1],
                                style: TextStyle(
                                  fontSize: 12.5,
                                  height: 1.4,
                                  color: theme.secondaryText,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              );
            },
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: () => setState(() => _showCalcs = !_showCalcs),
            icon: Icon(
              _showCalcs ? LucideIcons.chevronUp : LucideIcons.chevronDown,
              size: 15,
            ),
            iconAlignment: IconAlignment.end,
            label: Text(
              _showCalcs
                  ? l10n.subHideCalcsLabel(calcTierNames[l])
                  : l10n.subShowCalcsLabel(calcTierNames[l]),
            ),
            style: OutlinedButton.styleFrom(
              backgroundColor: theme.isDark
                  ? theme.secondarySurface
                  : Colors.white,
              foregroundColor: theme.primaryText,
              side: BorderSide(color: theme.border),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              textStyle: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          if (_showCalcs) ...[
            const SizedBox(height: 14),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: calcs
                    .map(
                      (c) => Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: theme.isDark
                              ? theme.secondarySurface
                              : const Color(0xFFF1F5F9),
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(color: theme.border),
                        ),
                        child: Text(
                          c,
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                            color: theme.primaryText,
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
          ],
        ],
      ),
    );

    if (isDesktop) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(flex: 1, child: leftSection),
          const SizedBox(width: 32),
          Expanded(flex: 2, child: rightSection),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        leftSection,
        const SizedBox(height: 24),
        _buildPlanMobileIncludedSection(l),
      ],
    );
  }

  Widget _buildPlanMobileIncludedSection(int planLevel) {
    final l10n = context.l10n;
    final config = switch (planLevel) {
      1 => (
        accentColor: const Color(0xFF15532E),
        calcTitle: l10n.subMobCalcStdTitle,
        expandKey: 'mobile_standard',
        items: <String>[
          l10n.subMobStd1,
          l10n.subMobStd2,
          l10n.subMobStd3,
          l10n.subMobStd4,
          l10n.subMobStd5,
          l10n.subMobCalcStdTitle,
          l10n.subMobStd7,
          l10n.subMobStd8,
          l10n.subMobStd9,
          l10n.subMobStd10,
        ],
        calcSubItems: <String>[
          l10n.acctLoanHome,
          l10n.acctLoanVehicle,
          l10n.subMobCalcSip,
          l10n.subMobCalcFd,
          l10n.subMobCalcRd,
          l10n.falcCalcIncomeTaxTitle,
          l10n.falcLblNetWorth,
          l10n.subMobCalcHomeAfford,
          l10n.subMobCalcStdDaily,
        ],
      ),
      2 => (
        accentColor: const Color(0xFF1D4ED8),
        calcTitle: l10n.subMobCalcAdvTitle,
        expandKey: 'mobile_growth',
        items: <String>[
          l10n.subMobGro1,
          l10n.subMobGro2,
          l10n.subMobGro3,
          l10n.subMobGro4,
          l10n.subMobGro5,
          l10n.subMobGro6,
          l10n.subMobGro7,
          l10n.subMobCalcAdvTitle,
          l10n.subMobGro9,
          l10n.subMobGro10,
          l10n.subMobGro11,
          l10n.subMobGro12,
        ],
        calcSubItems: <String>[
          l10n.subMobCalcLoanPrepay,
          l10n.subMobCalcLumpsum,
          l10n.subMobCalcPpf,
          l10n.subMobCalcEpf,
          l10n.subMobCalcNps,
          l10n.subMobCalcAdvTaxSalary,
          l10n.falcCalcFinSimTitle,
          l10n.subMobCalcInflation,
          l10n.subMobCalcAdvDaily,
        ],
      ),
      3 => (
        accentColor: const Color(0xFF9E7004),
        calcTitle: l10n.subMobCalcFullTitle,
        expandKey: 'mobile_elite',
        items: <String>[
          l10n.subMobEli1,
          l10n.subMobEli2,
          l10n.subMobEli3,
          l10n.subMobEli4,
          l10n.subMobEli5,
          l10n.subMobEli6,
          l10n.subMobEli7,
          l10n.subMobEli8,
          l10n.subMobEli9,
          l10n.subMobEli10,
          l10n.subMobCalcFullTitle,
          l10n.subMobGro9,
          l10n.subMobEli13,
          l10n.subMobEli14,
          l10n.subMobEli15,
        ],
        calcSubItems: <String>[
          l10n.falcCalcEmiTitle,
          l10n.falcCalcLoanEligibilityTitle,
          l10n.falcCalcLoanInterestTitle,
          l10n.falcCalcLoanPrepaymentTitle,
          l10n.falcCalcLoanComparisonTitle,
          l10n.falcCalcDtiTitle,
          l10n.falcCalcCreditPayoffTitle,
          l10n.falcCalcCreditMinTitle,
          l10n.falcCalcCreditUtilTitle,
          l10n.falcCalcLoanProcFeeTitle,
          l10n.falcCalcHomeLoanTitle,
          l10n.falcCalcVehicleLoanTitle,
          l10n.falcCalcSipTitle,
          l10n.falcCalcLumpsumTitle,
          l10n.falcCalcFdTitle,
          l10n.falcCalcRdTitle,
          l10n.falcCalcPpfTitle,
          l10n.falcCalcEpfTitle,
          l10n.falcCalcCompIntTitle,
          l10n.falcCalcSimpleIntTitle,
          l10n.falcCalcRoiTitle,
          l10n.falcCalcCagrTitle,
          l10n.falcCalcSwpTitle,
          l10n.falcCalcNpsTitle,
          l10n.falcCalcChitTitle,
          l10n.falcCalcIncomeTaxTitle,
          l10n.falcCalcTaxRegimeTitle,
          l10n.falcCalcGstTitle,
          l10n.falcCalcHraTitle,
          l10n.falcCalcSalaryTitle,
          l10n.falcCalcGratuityTitle,
          l10n.falcCalcTdsTitle,
          l10n.falcCalcSalaryHikeTitle,
          l10n.falcCalcLeaveDedTitle,
          l10n.falcCalcHomeAffordTitle,
          l10n.falcCalcMonthlyBudgetTitle,
          l10n.falcCalcNetWorthTitle,
          l10n.falcCalcFinSimTitle,
          l10n.falcCalcRetirementTitle,
          l10n.falcCalcDiscountTitle,
          l10n.falcCalcPercentageTitle,
          l10n.falcCalcFuelCostTitle,
          l10n.falcCalcElecCostTitle,
          l10n.falcCalcCurrencyTitle,
          l10n.falcCalcPriceCompTitle,
          l10n.falcCalcGoldTitle,
        ],
      ),
      _ => (
        accentColor: const Color(0xFF0D8A4E),
        calcTitle: l10n.subMobCalcBasicTitle,
        expandKey: 'mobile_free',
        items: <String>[
          l10n.subMobFree1,
          l10n.subMobFree2,
          l10n.subMobFree3,
          l10n.subMobFree4,
          l10n.subMobCalcBasicTitle,
          l10n.subMobFree6,
          l10n.subMobFree7,
          l10n.subMobFree8,
        ],
        calcSubItems: <String>[
          l10n.falcCalcEmiTitle,
          l10n.falcLblSimpleInterest,
          l10n.falcLblCompoundInterest,
          l10n.subMobCalcBasicSalary,
          l10n.falcCalcMonthlyBudgetTitle,
          l10n.subMobCalcBasicDaily,
        ],
      ),
    };

    final theme = AppColors.of(context);
    final accentColor = theme.isDark
        ? switch (planLevel) {
            1 => theme.primaryGreen,
            2 => const Color(0xFF60A5FA),
            3 => const Color(0xFFFBBF24),
            _ => theme.primaryGreen,
          }
        : config.accentColor;
    final calcTitle = config.calcTitle;
    final expandKey = config.expandKey;
    final items = config.items;
    final calcSubItems = config.calcSubItems;
    final isCalcExpanded = !_collapsedMobileCalcs.contains(expandKey);

    Widget checkBadge() => Container(
          width: 18,
          height: 18,
          margin: const EdgeInsets.only(top: 2),
          decoration: BoxDecoration(
            color: config.accentColor,
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: const Icon(
            Icons.check,
            size: 12,
            color: Colors.white,
          ),
        );

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.isDark ? theme.cardSurface : Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: theme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Divider(color: theme.border, height: 1),
          const SizedBox(height: 16),
          Text(
            l10n.subWhatsIncludedUpper,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w800,
              color: theme.primaryText,
              letterSpacing: 0.6,
            ),
          ),
          const SizedBox(height: 14),
          for (var i = 0; i < items.length; i++) ...[
            if (items[i] == calcTitle) ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  checkBadge(),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        InkWell(
                          borderRadius: BorderRadius.circular(6),
                          onTap: () => setState(() {
                            if (isCalcExpanded) {
                              _collapsedMobileCalcs.add(expandKey);
                            } else {
                              _collapsedMobileCalcs.remove(expandKey);
                            }
                          }),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                isCalcExpanded ? '▼ ' : '▶ ',
                                style: TextStyle(
                                  color: accentColor,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              Flexible(
                                child: Text(
                                  calcTitle,
                                  style: TextStyle(
                                    color: accentColor,
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w700,
                                    height: 1.4,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (isCalcExpanded) ...[
                          const SizedBox(height: 8),
                          for (final calc in calcSubItems)
                            Padding(
                              padding: const EdgeInsets.only(
                                left: 6,
                                bottom: 6,
                              ),
                              child: Text(
                                calc,
                                style: TextStyle(
                                  color: theme.primaryText,
                                  fontSize: 13,
                                  height: 1.4,
                                ),
                              ),
                            ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ] else
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  checkBadge(),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      items[i],
                      style: TextStyle(
                        color: theme.primaryText,
                        fontSize: 13.5,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            if (i < items.length - 1) const SizedBox(height: 12),
          ],
        ],
      ),
    );
  }

  Widget _buildPlanComparison(
    double availableWidth,
    SubscriptionState subState,
  ) {
    final l10n = context.l10n;
    final plans = <_ComparisonPlan>[
      _ComparisonPlan(
        badge: l10n.subMobBadgeGetStarted,
        title: 'Free',
        description: l10n.subPlanFreeWho,
        price: '₹0',
        priceSuffix: l10n.subMobPerMoShort,
        savings: null,
        oldPrice: null,
        annualPrice: null,
        icon: LucideIcons.shield,
        accent: const Color(0xFF255B42),
        included: [
          l10n.subMobFree1,
          l10n.subMobFree2,
          l10n.subMobFree3,
          l10n.subMobFree4,
          l10n.subMobCalcBasicTitle,
          l10n.subMobFree6,
          l10n.subMobFree7,
          l10n.subMobFree8,
        ],
      ),
      _ComparisonPlan(
        badge: l10n.subMobBadgeEveryday,
        title: 'Standard',
        description: l10n.subPlanStandardWho,
        price: '₹99',
        priceSuffix: l10n.subPerMonthSlash,
        savings: l10n.subMobSave600,
        oldPrice: '₹149/mo',
        annualPrice: '₹1,188 billed annually',
        icon: LucideIcons.wallet,
        accent: const Color(0xFF14513E),
        included: [
          l10n.subMobStd1,
          l10n.subMobStd2,
          l10n.subMobStd3,
          l10n.subMobStd4,
          l10n.subMobStd5,
          l10n.subMobCalcStdTitle,
          l10n.subMobStd7,
          l10n.subMobStd8,
          l10n.subMobStd9,
          l10n.subMobStd10,
        ],
      ),
      _ComparisonPlan(
        badge: l10n.subMobBadgeSmartInv,
        title: 'Growth',
        description: l10n.subPlanGrowthWho,
        price: '₹199',
        priceSuffix: l10n.subPerMonthSlash,
        savings: l10n.subMobSave3600,
        oldPrice: '₹499/mo',
        annualPrice: '₹2,388 billed annually',
        icon: LucideIcons.trendingUp,
        accent: const Color(0xFF1D4ED8),
        included: [
          l10n.subMobGro1,
          l10n.subMobGro2,
          l10n.subMobGro3,
          l10n.subMobGro4,
          l10n.subMobGro5,
          l10n.subMobGro6,
          l10n.subMobGro7,
          l10n.subMobCalcAdvTitle,
          l10n.subMobGro9,
          l10n.subMobGro10,
          l10n.subMobGro11,
          l10n.subMobGro12,
        ],
      ),
      _ComparisonPlan(
        badge: l10n.subMobBadgePremium,
        title: 'Elite',
        description: l10n.subPlanEliteWho,
        price: '₹299',
        priceSuffix: l10n.subPerMonthSlash,
        savings: l10n.subMobSave4800,
        oldPrice: '₹699/mo',
        annualPrice: '₹3,588 billed annually',
        icon: LucideIcons.crown,
        accent: const Color(0xFFC59B08),
        included: [
          l10n.subMobEli1,
          l10n.subMobEli2,
          l10n.subMobEli3,
          l10n.subMobEli4,
          l10n.subMobEli5,
          l10n.subMobEli6,
          l10n.subMobEli7,
          l10n.subMobEli8,
          l10n.subMobEli9,
          l10n.subMobEli10,
          l10n.subMobCalcFullTitle,
          l10n.subMobGro9,
          l10n.subMobEli13,
          l10n.subMobEli14,
          l10n.subMobEli15,
        ],
      ),
    ];

    final columns = availableWidth >= 1000
        ? 4
        : availableWidth >= 560
        ? 2
        : 1;
    final spacing = 14.0;
    final cardWidth = (availableWidth - (columns - 1) * spacing) / columns;
    final isCompact = availableWidth < 600;
    final isMobile = availableWidth < 768;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.subMobIndividualPlans,
          style: TextStyle(
            color: const Color(0xFF14251F),
            fontSize: isCompact ? 32 : 42,
            height: 1.05,
            letterSpacing: -1.4,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          l10n.subMobTransparentPricingSub,
          style: const TextStyle(
            color: Color(0xFF4F635A),
            fontSize: 15,
          ),
        ),
        const SizedBox(height: 22),
        Wrap(
          spacing: spacing,
          runSpacing: spacing,
          crossAxisAlignment: WrapCrossAlignment.start,
          children: [
            for (final plan in plans)
              SizedBox(
                width: cardWidth,
                child: _buildPlanCard(
                  plan,
                  subState: subState,
                  isSingleCol: columns == 1,
                  onShowAllFeatures: () =>
                      setState(() => _showAllPlansComparison = true),
                ),
              ),
          ],
        ),
        const SizedBox(height: 24),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: _isAllPlansComparisonExpanded
                  ? const Color(0xFF14532D)
                  : const Color(0xFFE2E8F0),
              width: _isAllPlansComparisonExpanded ? 1.4 : 1,
            ),
            boxShadow: const [
              BoxShadow(
                color: Color(0x0D0F172A),
                blurRadius: 16,
                offset: Offset(0, 6),
              ),
            ],
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(18),
            hoverColor: const Color(0xFFF8FAFC),
            onTap: () => setState(() {
              if (isMobile) {
                _showAllPlansComparison = true;
              } else {
                _isAllPlansComparisonExpanded = !_isAllPlansComparisonExpanded;
              }
            }),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
              child: Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF0FDF4),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: const Color(0xFFBBF7D0)),
                    ),
                    alignment: Alignment.center,
                    child: const Icon(
                      LucideIcons.layoutGrid,
                      size: 18,
                      color: Color(0xFF14532D),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.subAllPlansComparison,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF0F172A),
                            letterSpacing: -0.3,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          l10n.subAllPlansComparisonSub,
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF0FDF4),
                      shape: BoxShape.circle,
                      border: Border.all(color: const Color(0xFFBBF7D0)),
                    ),
                    alignment: Alignment.center,
                    child: isMobile
                        ? const Icon(
                            LucideIcons.arrowRight,
                            size: 16,
                            color: Color(0xFF14532D),
                          )
                        : Text(
                            _isAllPlansComparisonExpanded ? '−' : '+',
                            style: const TextStyle(
                              color: Color(0xFF14532D),
                              fontSize: 18,
                              height: 1,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                  ),
                ],
              ),
            ),
          ),
        ),
        if (!isMobile && _isAllPlansComparisonExpanded) ...[
          const SizedBox(height: 14),
          _AllPlansComparisonDashboard(
            embedded: true,
            onBack: () =>
                setState(() => _isAllPlansComparisonExpanded = false),
          ),
        ],
      ],
    );
  }

  Widget _buildPlanCard(
    _ComparisonPlan plan, {
    required SubscriptionState subState,
    required bool isSingleCol,
    required VoidCallback onShowAllFeatures,
  }) {
    final isFree = plan.oldPrice == null;
    final isPopular = plan.title == 'Growth';
    final isElite = plan.title == 'Elite';
    final isCurrentPlan = _isPlanActive(plan.title, subState.userPlan);
    final isExpanded = _expandedIndividualPlans.contains(plan.title);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.fromLTRB(6, 6, 6, 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isElite
                  ? const Color(0xFFE0C070)
                  : const Color(0xFFE2E8F0),
              width: isElite ? 1.6 : 1,
            ),
            boxShadow: [
              BoxShadow(
                color: isElite
                    ? const Color(0x2ED4AF37)
                    : const Color(0x0D0F172A),
                blurRadius: isElite ? 24 : 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              InkWell(
                borderRadius: BorderRadius.circular(13),
                hoverColor: const Color(0xFFF8FAFC),
                onTap: () => setState(() {
                  if (isExpanded) {
                    _expandedIndividualPlans.remove(plan.title);
                  } else {
                    _expandedIndividualPlans.add(plan.title);
                  }
                }),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(13, 15, 13, 9),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 9,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: plan.accent.withValues(alpha: 0.10),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              isCurrentPlan
                                  ? 'CURRENT PLAN'
                                  : (isPopular ? 'MOST POPULAR' : plan.badge),
                              style: TextStyle(
                                fontSize: 9.5,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.5,
                                color: plan.accent,
                              ),
                            ),
                          ),
                          const Spacer(),
                          Container(
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              color: const Color(0xFFF0FDF4),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: const Color(0xFFBBF7D0),
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              isExpanded ? '−' : '+',
                              style: const TextStyle(
                                color: Color(0xFF14532D),
                                fontSize: 17,
                                height: 1,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Container(
                            width: 34,
                            height: 34,
                            decoration: BoxDecoration(
                              color: plan.accent.withValues(alpha: 0.10),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: plan.accent.withValues(alpha: 0.22),
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Icon(
                              plan.icon,
                              size: 17,
                              color: plan.accent,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              plan.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 23,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.5,
                                color: Color(0xFF0F172A),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 9),
                      ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: isSingleCol ? 0 : 42,
                        ),
                        child: Text(
                          plan.description,
                          style: const TextStyle(
                            color: Color(0xFF475569),
                            fontSize: 13,
                            height: 1.45,
                          ),
                        ),
                      ),
                      const SizedBox(height: 9),
                      if (isFree)
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 16,
                          ),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Color(0xFFF0FDF4),
                                Color(0xFFF8FAFC),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: const Color(0xFFE2E8F0),
                            ),
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF15803D),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: const Color(0xFFBBF7D0),
                                    width: 1.5,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color(0xFF16A34A)
                                          .withValues(alpha: 0.25),
                                      blurRadius: 10,
                                      offset: const Offset(0, 3),
                                    ),
                                  ],
                                ),
                                child: const Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      LucideIcons.sparkles,
                                      size: 13,
                                      color: Colors.white,
                                    ),
                                    SizedBox(width: 5),
                                    Text(
                                      'Free Forever',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 10),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.baseline,
                                textBaseline: TextBaseline.alphabetic,
                                children: [
                                  Text(
                                    plan.price,
                                    style: const TextStyle(
                                      fontSize: 32,
                                      height: 1.08,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: -1.2,
                                      color: Color(0xFF0F172A),
                                    ),
                                  ),
                                  const SizedBox(width: 5),
                                  Text(
                                    plan.priceSuffix,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFF64748B),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        )
                      else ...[
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.baseline,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Text(
                              plan.price,
                              style: const TextStyle(
                                fontSize: 32,
                                height: 1.08,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -1.2,
                                color: Color(0xFF0F172A),
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              plan.priceSuffix,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF64748B),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          plan.annualPrice ?? 'Free forever',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF64748B),
                          ),
                        ),
                        const SizedBox(height: 7),
                        ConstrainedBox(
                          constraints: const BoxConstraints(minHeight: 24),
                          child: plan.savings != null
                              ? Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFDCFCE7),
                                    borderRadius: BorderRadius.circular(6),
                                    border: Border.all(
                                      color: const Color(0xFFBBF7D0),
                                    ),
                                  ),
                                  child: Text.rich(
                                    TextSpan(
                                      style: const TextStyle(
                                        color: Color(0xFF15803D),
                                        fontSize: 11.5,
                                      ),
                                      children: [
                                        TextSpan(
                                          text: plan.oldPrice,
                                          style: const TextStyle(
                                            decoration:
                                                TextDecoration.lineThrough,
                                            color: Color(0xFF64748B),
                                          ),
                                        ),
                                        TextSpan(
                                          text: ' · ${plan.savings}',
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                              : const SizedBox.shrink(),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              if (!isFree) ...[
                const SizedBox(height: 5),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 13),
                  child: SizedBox(
                    height: 42,
                    child: ElevatedButton(
                      onPressed: isCurrentPlan ||
                              _isCheckoutInProgress ||
                              subState.isMutating
                          ? null
                          : () {
                              _startDirectUpgradeCheckout(
                                context,
                                plan.title,
                                subState.userPlan,
                              );
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF14532D),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        side: const BorderSide(color: Color(0xFF2E7D5B)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(11),
                        ),
                        textStyle: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            isCurrentPlan ? 'Current plan' : 'Upgrade your plan',
                          ),
                          if (!isCurrentPlan) ...[
                            const SizedBox(width: 6),
                            const Icon(LucideIcons.arrowRight, size: 15),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
        if (isExpanded) ...[
          const SizedBox(height: 9),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 15),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(
                color: isElite
                    ? const Color(0xFFE0C070)
                    : const Color(0xFFDCE6DD),
                width: isElite ? 1.4 : 1,
              ),
              boxShadow: isElite
                  ? const [
                      BoxShadow(
                        color: Color(0x26D4AF37),
                        blurRadius: 20,
                        offset: Offset(0, 6),
                      ),
                    ]
                  : null,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'What’s included',
                  style: TextStyle(
                    color: Color(0xFF14251F),
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.3,
                  ),
                ),
                const SizedBox(height: 8),
                for (var i = 0; i < plan.included.length; i++)
                  Container(
                    padding: EdgeInsets.only(
                      top: 9,
                      bottom: i == plan.included.length - 1 ? 0 : 9,
                    ),
                    decoration: const BoxDecoration(
                      border: Border(
                        top: BorderSide(color: Color(0xFFDCE6DD)),
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (isFree ||
                            isPopular ||
                            plan.title == 'Standard' ||
                            isElite) ...[
                          Container(
                            width: 18,
                            height: 18,
                            margin: const EdgeInsets.only(top: 1),
                            decoration: BoxDecoration(
                              color: isElite
                                  ? const Color(0xFF9E7004)
                                  : isPopular
                                      ? plan.accent
                                      : const Color(0xFF15803D),
                              shape: BoxShape.circle,
                            ),
                            alignment: Alignment.center,
                            child: const Icon(
                              LucideIcons.check,
                              size: 11,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(width: 10),
                        ] else
                          SizedBox(
                            width: 16,
                            child: Text(
                              '•',
                              style: TextStyle(
                                color: plan.accent,
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                                height: 1.35,
                              ),
                            ),
                          ),
                        Expanded(
                          child: Builder(
                            builder: (context) {
                              final item = plan.included[i];
                              final List<String>? subItems =
                                  (isFree &&
                                          item == 'Basic Financial Calculators')
                                      ? const [
                                          'EMI Calculator',
                                          'Simple Interest',
                                          'Compound Interest',
                                          'Basic Salary Calculator',
                                          'Monthly Budget Calculator',
                                          'Basic Daily Finance Calculators',
                                        ]
                                      : (plan.title == 'Standard' &&
                                              item ==
                                                  'Standard Financial Calculators')
                                          ? const [
                                              'Home Loan',
                                              'Vehicle Loan',
                                              'SIP',
                                              'FD',
                                              'RD',
                                              'Income Tax Calculator',
                                              'Net Worth',
                                              'Home Affordability',
                                              'Standard Daily Finance Calculators',
                                            ]
                                          : (isPopular &&
                                                  item ==
                                                      'Advanced Financial Calculators')
                                              ? const [
                                                  'Loan Prepayment',
                                                  'Lumpsum',
                                                  'PPF',
                                                  'EPF',
                                                  'NPS',
                                                  'Advanced Tax & Salary Calculators',
                                                  'Financial Simulator',
                                                  'Inflation Impact',
                                                  'Advanced Daily Finance Calculators',
                                                ]
                                              : (isElite &&
                                                      item ==
                                                          'Full Access to Financial Calculators')
                                                  ? const [
                                                      'EMI Calculator',
                                                      'Loan Eligibility Calculator',
                                                      'Loan Interest Calculator',
                                                      'Loan Prepayment Calculator',
                                                      'Loan Comparison Calculator',
                                                      'Debt-to-Income Calculator',
                                                      'Credit Card Payoff Calculator',
                                                      'Credit Card Minimum Payment Calculator',
                                                      'Credit Card Utilization Calculator',
                                                      'Loan Processing Fee Calculator',
                                                      'Home Loan Calculator',
                                                      'Vehicle Loan Calculator',
                                                      'SIP Calculator',
                                                      'Lumpsum Calculator',
                                                      'FD Calculator',
                                                      'RD Calculator',
                                                      'PPF Calculator',
                                                      'EPF Calculator',
                                                      'Compound Interest Calculator',
                                                      'Simple Interest Calculator',
                                                      'ROI Calculator',
                                                      'CAGR Calculator',
                                                      'SWP Calculator',
                                                      'NPS Calculator',
                                                      'Chit Fund Calculator',
                                                      'Income Tax Calculator',
                                                      'Old vs New Regime Calculator',
                                                      'GST Calculator',
                                                      'HRA Calculator',
                                                      'Salary Calculator',
                                                      'Gratuity Calculator',
                                                      'TDS Calculator',
                                                      'Salary Hike Calculator',
                                                      'Leave Deduction Calculator',
                                                      'Home Affordability Calculator',
                                                      'Monthly Budget Calculator',
                                                      'Net Worth Calculator',
                                                      'Financial Simulator',
                                                      'Retirement & Future Wealth Planner',
                                                      'Discount Calculator',
                                                      'Percentage Calculator',
                                                      'Fuel Cost Calculator',
                                                      'Electricity Cost Calculator',
                                                      'Currency Converter',
                                                      'Price Comparison Calculator',
                                                      'Gold Purchase Calculator',
                                                    ]
                                                  : null;
                              if (subItems == null) {
                                return Text(
                                  item,
                                  style: const TextStyle(
                                    color: Color(0xFF14251F),
                                    fontSize: 13,
                                    height: 1.45,
                                  ),
                                );
                              }
                              final headerColor = isElite
                                  ? const Color(0xFF9E7004)
                                  : isPopular
                                      ? plan.accent
                                      : const Color(0xFF15803D);
                              final expandKey = '${plan.title}_$item';
                              final isSubExpanded =
                                  _expandedCalculators.contains(expandKey);
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  InkWell(
                                    borderRadius: BorderRadius.circular(6),
                                    onTap: () => setState(() {
                                      if (isSubExpanded) {
                                        _expandedCalculators.remove(expandKey);
                                      } else {
                                        _expandedCalculators.add(expandKey);
                                      }
                                    }),
                                    child: Row(
                                      children: [
                                        Text(
                                          isSubExpanded ? '▼ ' : '▶ ',
                                          style: TextStyle(
                                            color: headerColor,
                                            fontSize: 11,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        Expanded(
                                          child: Text(
                                            item,
                                            style: TextStyle(
                                              color: headerColor,
                                              fontSize: 13,
                                              fontWeight: FontWeight.w700,
                                              height: 1.45,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  if (isSubExpanded) ...[
                                    const SizedBox(height: 6),
                                    for (final calc in subItems)
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          left: 14,
                                          top: 4,
                                          bottom: 2,
                                        ),
                                        child: Text(
                                          calc,
                                          style: const TextStyle(
                                            color: Color(0xFF334155),
                                            fontSize: 12.5,
                                            height: 1.4,
                                          ),
                                        ),
                                      ),
                                  ],
                                ],
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // 1. Page Header
  // ---------------------------------------------------------------------------
  Widget _buildPageHeader(bool isMobile) {
    if (isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFF0F5132),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  LucideIcons.creditCard,
                  color: Colors.white,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Subscription & Billing',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.darkText,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Manage your active workspace tier, features access, and transaction statements.',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.secondaryText,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFFECFDF5),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFFA7F3D0)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: Text(
                    'Annual Billing Cycle',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: Colors.green.shade800,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 6),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF059669),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'ACTIVE',
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFF0F5132),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  LucideIcons.creditCard,
                  color: Colors.white,
                  size: 22,
                ),
              ),
              const SizedBox(width: 14),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Subscription & Billing',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: AppColors.darkText,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Manage your active workspace tier, features access, and transaction statements.',
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColors.secondaryText,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 16),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0xFFECFDF5),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFFA7F3D0)),
          ),
          child: Row(
            children: [
              Text(
                'Annual Billing Cycle',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Colors.green.shade800,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: const Color(0xFF059669),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  'ACTIVE',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // 2. Active Plan Royal Blue Banner
  // ---------------------------------------------------------------------------
  Widget _buildActivePlanBanner(bool isMobile) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isMobile ? 16 : 24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1E3A8A), Color(0xFF2563EB)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF2563EB).withValues(alpha: 0.25),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(
              LucideIcons.sparkles,
              color: Colors.white,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'ACTIVE PLAN: ',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          color: Colors.white70,
                          letterSpacing: 0.5,
                        ),
                      ),
                      TextSpan(
                        text: 'FIN-PRO Standard',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Your workspace is configured with comprehensive auditor pipelines under the FIN-PRO Standard tier.',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.white.withValues(alpha: 0.85),
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
          if (!isMobile) ...[
            const SizedBox(width: 24),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
              ),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'NEXT RENEWAL',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          color: Colors.white.withValues(alpha: 0.7),
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        '01 May, 2027',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    height: 30,
                    width: 1,
                    color: Colors.white24,
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'RENEWAL AMOUNT',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          color: Colors.white.withValues(alpha: 0.7),
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        '₹4,999 + GST',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // 3. Tier Filter Pills Bar
  // ---------------------------------------------------------------------------
  Widget _buildTierFilterBar(bool isMobile) {
    final tiers = [
      {'icon': LucideIcons.shieldCheck, 'label': 'BASIC PLAN'},
      {'icon': LucideIcons.shieldCheck, 'label': 'FIN-PRO (AUDITOR)'},
      {'icon': LucideIcons.crown, 'label': 'BETA CLUB'},
    ];

    return Center(
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: const Color(0xFFECFDF5),
          borderRadius: BorderRadius.circular(30),
        ),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: List.generate(tiers.length, (index) {
              final isSelected = _selectedTierIndex == index;
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2.0),
                child: InkWell(
                  onTap: () => setState(() => _selectedTierIndex = index),
                  borderRadius: BorderRadius.circular(26),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? const Color(0xFF0F172A)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(26),
                      boxShadow: isSelected
                          ? [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.1),
                                blurRadius: 8,
                                offset: const Offset(0, 3),
                              ),
                            ]
                          : [],
                    ),
                    child: Row(
                      children: [
                        Icon(
                          tiers[index]['icon'] as IconData,
                          size: 15,
                          color: isSelected
                              ? Colors.white
                              : Colors.grey.shade700,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          tiers[index]['label'] as String,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: isSelected
                                ? Colors.white
                                : Colors.grey.shade800,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // 4. Tier Content View Router
  // ---------------------------------------------------------------------------
  Widget _buildActiveTierView(bool isMobile) {
    switch (_selectedTierIndex) {
      case 0:
        return _buildBasicPlanView(isMobile);
      case 1:
        return _buildFinProAuditorView(isMobile);
      case 2:
        return _buildBetaClubView(isMobile);
      default:
        return _buildFinProAuditorView(isMobile);
    }
  }

  // ---------------------------------------------------------------------------
  // Tier View 1: BASIC PLAN (Screenshots 3 & 4)
  // ---------------------------------------------------------------------------
  Widget _buildBasicPlanView(bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Basic Plan Details',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.darkText,
          ),
        ),
        const SizedBox(height: 20),

        Center(
          child: Container(
            width: isMobile ? double.infinity : 480,
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: const Color(0xFF10B981).withValues(alpha: 0.25),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF059669).withValues(alpha: 0.05),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.02),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFECFDF5), Color(0xFFD1FAE5)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFFA7F3D0)),
                      ),
                      child: const Icon(
                        LucideIcons.shieldCheck,
                        color: Color(0xFF059669),
                        size: 22,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF047857),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        '1-YEAR VALIDITY',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                          letterSpacing: 0.6,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const Text(
                  'Basic Plan',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.darkText,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Simple, ad-free experience to get you started.',
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),
                const SizedBox(height: 20),

                Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    Text(
                      '₹499',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey.shade400,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFECFDF5),
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: const Color(0xFFA7F3D0)),
                      ),
                      child: const Text(
                        'Save ₹250 (50% OFF)',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF059669),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                const FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        '₹249',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w900,
                          color: AppColors.darkText,
                        ),
                      ),
                      Text(
                        ' / year',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '(Equivalent to ~₹21 per month)',
                  style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
                ),

                const SizedBox(height: 24),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => _showUpgradeDialog(context, 'Basic Plan'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF0F5132),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      elevation: 0,
                      side: const BorderSide(
                        color: Color(0xFF0F5132),
                        width: 1.5,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'Upgrade Plan',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 24),
                Divider(color: Colors.grey.shade200),
                const SizedBox(height: 16),

                Text(
                  "WHAT'S INCLUDED",
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    color: Colors.grey.shade500,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 14),
                ..._basicPlanFeatures.map(
                  (f) => _buildIncludedFeatureRow(
                    f.checklistText,
                    checkColor: const Color(0xFF059669),
                    useBadge: true,
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 36),

        // Comparison Section: Free User vs. Basic Plan (₹249/yr)
        _buildBasicPlanComparisonSection(isMobile),
      ],
    );
  }

  Widget _buildBasicPlanComparisonSection(bool isMobile) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE2E8F0), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: isMobile
                ? CrossAxisAlignment.start
                : CrossAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFECFDF5), Color(0xFFD1FAE5)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFA7F3D0)),
                ),
                child: const Icon(
                  LucideIcons.sparkles,
                  color: Color(0xFF059669),
                  size: 20,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 8,
                      runSpacing: 4,
                      children: [
                        const Text(
                          'Free vs. Basic Plan Feature Comparison',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColors.darkText,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFECFDF5),
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(color: const Color(0xFFA7F3D0)),
                          ),
                          child: const Text(
                            '10 CORE QUOTAS',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF047857),
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(
                      'Understand what restrictions a General (Free) User faces versus what unlocks immediately for ₹249/year (~₹21/month).',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
              if (!isMobile) ...[
                const SizedBox(width: 16),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFEF2F2),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: const Color(0xFFFECACA)),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            LucideIcons.x,
                            size: 12,
                            color: Color(0xFFDC2626),
                          ),
                          SizedBox(width: 6),
                          Text(
                            'Restricted (Free)',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFFB91C1C),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFECFDF5),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: const Color(0xFFA7F3D0)),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            LucideIcons.check,
                            size: 12,
                            color: Color(0xFF16A34A),
                          ),
                          SizedBox(width: 6),
                          Text(
                            'Unlocked (Basic ₹249)',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF047857),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
          const SizedBox(height: 24),

          // Scrollable Comparison Table
          LayoutBuilder(
            builder: (context, constraints) {
              final tableWidth = constraints.maxWidth < 920
                  ? 920.0
                  : constraints.maxWidth;
              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: SizedBox(
                  width: tableWidth,
                  child: Column(
                    children: [
                      // Header Row
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF8FAFC),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: const Color(0xFFE2E8F0)),
                        ),
                        child: Row(
                          children: [
                            // Column 1 Header
                            Expanded(
                              flex: 3,
                              child: Row(
                                children: [
                                  Icon(
                                    LucideIcons.layers,
                                    size: 13,
                                    color: Colors.grey.shade600,
                                  ),
                                  const SizedBox(width: 6),
                                  Expanded(
                                    child: Text(
                                      'FEATURE CATEGORY',
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w800,
                                        color: Colors.grey.shade600,
                                        letterSpacing: 0.5,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 14),

                            // Column 2 Header (Wrong Mark)
                            Expanded(
                              flex: 4,
                              child: Row(
                                children: [
                                  Container(
                                    width: 18,
                                    height: 18,
                                    alignment: Alignment.center,
                                    decoration: const BoxDecoration(
                                      color: Color(0xFFFEE2E2),
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      LucideIcons.x,
                                      size: 11,
                                      color: Color(0xFFDC2626),
                                    ),
                                  ),
                                  const SizedBox(width: 7),
                                  const Expanded(
                                    child: Text(
                                      'GENERAL USER (FREE — RESTRICTED)',
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w800,
                                        color: Color(0xFF991B1B),
                                        letterSpacing: 0.5,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 14),

                            // Column 3 Header (Tick Mark)
                            Expanded(
                              flex: 5,
                              child: Row(
                                children: [
                                  Container(
                                    width: 18,
                                    height: 18,
                                    alignment: Alignment.center,
                                    decoration: const BoxDecoration(
                                      color: Color(0xFFDCFCE7),
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      LucideIcons.check,
                                      size: 11,
                                      color: Color(0xFF16A34A),
                                    ),
                                  ),
                                  const SizedBox(width: 7),
                                  const Expanded(
                                    child: Text(
                                      'SUBSCRIBED USER (BASIC PLAN — ₹249/YR)',
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w800,
                                        color: Color(0xFF166534),
                                        letterSpacing: 0.5,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),

                      // Rows
                      ..._basicPlanFeatures.map((item) {
                        final isEven = item.id % 2 == 0;
                        return Column(
                          children: [
                            _buildComparisonRow(item, isEven: isEven),
                            if (item.id != _basicPlanFeatures.length)
                              Divider(height: 1, color: Colors.grey.shade100),
                          ],
                        );
                      }),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildComparisonRow(
    _BasicPlanFeatureItem item, {
    bool isEven = false,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: isEven ? const Color(0xFFFBFDFB) : Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Column 1: Category with tailored Icon
          Expanded(
            flex: 3,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 30,
                  height: 30,
                  margin: const EdgeInsets.only(right: 10, top: 1),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1F5F9),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: const Color(0xFFE2E8F0)),
                  ),
                  child: Icon(
                    item.icon,
                    size: 15,
                    color: const Color(0xFF334155),
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.category,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: AppColors.darkText,
                          height: 1.3,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Quota #${item.id}',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey.shade400,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 14),

          // Column 2: Free User (Wrong Mark ✕)
          Expanded(
            flex: 4,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 22,
                  height: 22,
                  margin: const EdgeInsets.only(top: 2, right: 10),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFEF2F2),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFFFECACA),
                      width: 1.2,
                    ),
                  ),
                  child: const Icon(
                    LucideIcons.x,
                    size: 12,
                    color: Color(0xFFDC2626),
                  ),
                ),
                Expanded(
                  child: Text(
                    item.freeTier,
                    style: TextStyle(
                      fontSize: 12.5,
                      color: Colors.grey.shade700,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 14),

          // Column 3: Subscribed User (Tick Mark ✓)
          Expanded(
            flex: 5,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFFF0FDF4),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: const Color(0xFFDCFCE7), width: 1),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 22,
                    height: 22,
                    margin: const EdgeInsets.only(top: 1, right: 10),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: const Color(0xFFDCFCE7),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: const Color(0xFF86EFAC),
                        width: 1.2,
                      ),
                    ),
                    child: const Icon(
                      LucideIcons.check,
                      size: 12,
                      color: Color(0xFF15803D),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      item.basicTier,
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF065F46),
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Tier View 2: FIN-PRO (AUDITOR) (Screenshots 1 & 2)
  // ---------------------------------------------------------------------------
  Widget _buildFinProAuditorView(bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Upgrade Workspace Tier',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.darkText,
          ),
        ),
        const SizedBox(height: 20),

        LayoutBuilder(
          builder: (context, constraints) {
            final cardWidth = constraints.maxWidth > 950
                ? (constraints.maxWidth - 32) / 3
                : constraints.maxWidth > 600
                ? (constraints.maxWidth - 16) / 2
                : constraints.maxWidth;

            return Wrap(
              spacing: 16,
              runSpacing: 16,
              children: [
                // Card 1: FIN-PRO Standard (Active Card)
                _buildPricingCard(
                  width: cardWidth,
                  title: 'FIN-PRO Standard',
                  description:
                      'Perfect for independent practitioners and small firms.',
                  icon: LucideIcons.shieldCheck,
                  iconBgColor: const Color(0xFFEFF6FF),
                  iconColor: const Color(0xFF2563EB),
                  badgeLabel: 'ESSENTIAL',
                  isHighlightedBorder: true,
                  oldPrice: '₹6,999',
                  saveLabel: 'Save ₹2,000',
                  price: '₹4,999',
                  monthPrice: '(Equivalent to ₹417 per month)',
                  buttonText: 'Currently Active Plan',
                  isSolidButton: true,
                  features: const [
                    'Manage up to 25 Active Client Ledgers',
                    'Standard Multi-Client GST/ITR Reporting',
                    'Direct Auditing & Daybook Verification Logs',
                    'Automated Exporting to CSV/Excel formats',
                    'Priority Email Support',
                  ],
                ),

                // Card 2: FIN-PRO Premium
                _buildPricingCard(
                  width: cardWidth,
                  title: 'FIN-PRO Premium',
                  description:
                      'Designed for high-growth firms and collaborative auditing teams.',
                  icon: LucideIcons.zap,
                  iconBgColor: const Color(0xFFEFF6FF),
                  iconColor: const Color(0xFF2563EB),
                  oldPrice: '₹14,999',
                  saveLabel: 'Save ₹5,000',
                  price: '₹9,999',
                  monthPrice: '(Equivalent to ₹833 per month)',
                  buttonText: 'Upgrade Plan',
                  isOutlineButton: true,
                  features: const [
                    'Manage up to 100 Active Client Ledgers',
                    'Custom White-Labeled Client Report Generation',
                    'Multi-User Staff Logins (up to 5 members)',
                    'Automated Client Payment & Reminder Rules',
                    'Live Chat Support & Direct API Sandbox Access',
                  ],
                ),

                // Card 3: FIN-PRO Enterprise
                _buildPricingCard(
                  width: cardWidth,
                  title: 'FIN-PRO Enterprise',
                  description:
                      'Complete control and white-labeling for national firms.',
                  icon: LucideIcons.crown,
                  iconBgColor: const Color(0xFFEFF6FF),
                  iconColor: const Color(0xFF2563EB),
                  oldPrice: '₹29,999',
                  saveLabel: 'Save ₹10,000',
                  price: '₹19,999',
                  monthPrice: '(Equivalent to ₹1,667 per month)',
                  buttonText: 'Upgrade Plan',
                  isOutlineButton: true,
                  features: const [
                    'Manage Unlimited Active Client Ledgers',
                    'Fully Branded Dedicated Client Portal System',
                    'Uncapped Staff Logins with Advanced Permissions',
                    'Dedicated Account Executive & API/ERP Sync',
                    'Priority 24/7/365 Direct VIP Phone Support',
                  ],
                ),
              ],
            );
          },
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // Tier View 3: BETA CLUB (Screenshots)
  // ---------------------------------------------------------------------------
  int _betaSubIndex = 0; // 0: Investor Club, 1: Products & Ideas

  Widget _buildBetaClubView(bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Sub-Tab Pill Bar: Investor Club & Products & Ideas
        Center(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                InkWell(
                  onTap: () => setState(() => _betaSubIndex = 0),
                  borderRadius: BorderRadius.circular(20),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: _betaSubIndex == 0
                          ? const Color(0xFF7C3AED)
                          : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(
                            0xFF7C3AED,
                          ).withValues(alpha: _betaSubIndex == 0 ? 0.3 : 0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Icon(
                          LucideIcons.crown,
                          size: 16,
                          color: _betaSubIndex == 0
                              ? Colors.white
                              : const Color(0xFF7C3AED),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Investor Club',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: _betaSubIndex == 0
                                ? Colors.white
                                : AppColors.darkText,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                InkWell(
                  onTap: () => setState(() => _betaSubIndex = 1),
                  borderRadius: BorderRadius.circular(20),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: _betaSubIndex == 1
                          ? const Color(0xFFD946EF)
                          : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(
                            0xFFD946EF,
                          ).withValues(alpha: _betaSubIndex == 1 ? 0.3 : 0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Icon(
                          LucideIcons.zap,
                          size: 16,
                          color: _betaSubIndex == 1
                              ? Colors.white
                              : const Color(0xFFD946EF),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Products & Ideas',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: _betaSubIndex == 1
                                ? Colors.white
                                : AppColors.darkText,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 28),
        const Text(
          'Upgrade Workspace Tier',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.darkText,
          ),
        ),
        const SizedBox(height: 20),

        if (_betaSubIndex == 0)
          _buildInvestorClubCards(isMobile)
        else
          _buildProductsIdeasCards(isMobile),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // Beta Club: Investor Club Cards (Purple Theme)
  // ---------------------------------------------------------------------------
  Widget _buildInvestorClubCards(bool isMobile) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final cardWidth = constraints.maxWidth > 950
            ? (constraints.maxWidth - 32) / 3
            : constraints.maxWidth > 600
            ? (constraints.maxWidth - 16) / 2
            : constraints.maxWidth;

        return Wrap(
          spacing: 16,
          runSpacing: 16,
          children: [
            // Beta Angel
            _buildPricingCard(
              width: cardWidth,
              title: 'Beta Angel',
              description:
                  'Access curated startup directories and begin early-stage venture backing.',
              icon: LucideIcons.shieldCheck,
              iconBgColor: const Color(0xFFF3E8FF),
              iconColor: const Color(0xFF7C3AED),
              oldPrice: '₹7,999',
              saveLabel: 'Save ₹3,000',
              price: '₹4,999',
              monthPrice: '(Equivalent to ₹417 per month)',
              buttonText: 'Upgrade Plan',
              isCustomColorButton: true,
              buttonColor: const Color(0xFF7C3AED),
              features: const [
                'Access to curated startup and deal directories',
                'Filter pitches by industry, funding goal, and equity share',
                'Direct contact channels with verified founders (up to 15/mo)',
                'Access to standard investor mastermind forums',
                'Real-time notifications for newly listed ventures',
              ],
            ),

            // Beta Venture Partner
            _buildPricingCard(
              width: cardWidth,
              title: 'Beta Venture Partner',
              description:
                  'Designed for professional angels, syndicate participants, and active investors.',
              icon: LucideIcons.zap,
              iconBgColor: const Color(0xFFF3E8FF),
              iconColor: const Color(0xFF7C3AED),
              oldPrice: '₹14,999',
              saveLabel: 'Save ₹5,000',
              price: '₹9,999',
              monthPrice: '(Equivalent to ₹833 per month)',
              buttonText: 'Upgrade Plan',
              isCustomColorButton: true,
              buttonColor: const Color(0xFF7C3AED),
              features: const [
                'All features of Beta Angel tier',
                'Direct contact details for unlimited startup listings',
                'Interactive deal rooms & shared pitch folders',
                'Monthly co-investment circulars & VC partner access',
                '1-on-1 deal flow consultations with steering team',
              ],
            ),

            // Beta Syndicate Lead
            _buildPricingCard(
              width: cardWidth,
              title: 'Beta Syndicate Lead',
              description:
                  'Ultimate sovereign tier for syndicates, institutional offices, and active VC networks.',
              icon: LucideIcons.crown,
              iconBgColor: const Color(0xFFF3E8FF),
              iconColor: const Color(0xFF7C3AED),
              oldPrice: '₹39,999',
              saveLabel: 'Save ₹15,000',
              price: '₹24,999',
              monthPrice: '(Equivalent to ₹2,083 per month)',
              buttonText: 'Upgrade Plan',
              isCustomColorButton: true,
              buttonColor: const Color(0xFF7C3AED),
              features: const [
                'All features of Beta Venture Partner tier',
                'Direct syndicate matching & co-investment structures',
                'VIP reserved seat at the Annual Founder\'s & Investor Gala',
                'Priority invitations to physical Family Office roundtables',
                'Dedicated investment analyst assistance & custom market research',
              ],
            ),
          ],
        );
      },
    );
  }

  // ---------------------------------------------------------------------------
  // Beta Club: Products & Ideas Cards (Magenta Pink Theme)
  // ---------------------------------------------------------------------------
  Widget _buildProductsIdeasCards(bool isMobile) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final cardWidth = constraints.maxWidth > 950
            ? (constraints.maxWidth - 32) / 3
            : constraints.maxWidth > 600
            ? (constraints.maxWidth - 16) / 2
            : constraints.maxWidth;

        return Wrap(
          spacing: 16,
          runSpacing: 16,
          children: [
            // Beta Innovator
            _buildPricingCard(
              width: cardWidth,
              title: 'Beta Innovator',
              description:
                  'Early access for founders seeking foundational product testing & community reach.',
              icon: LucideIcons.shieldCheck,
              iconBgColor: const Color(0xFFFCE7F3),
              iconColor: const Color(0xFFD946EF),
              oldPrice: '₹2,999',
              saveLabel: 'Save ₹1,000',
              price: '₹1,999',
              monthPrice: '(Equivalent to ₹167 per month)',
              buttonText: 'Upgrade Plan',
              isCustomColorButton: true,
              buttonColor: const Color(0xFFD946EF),
              features: const [
                'Early access to new platform updates & beta tools',
                'Standard community mastermind forum access',
                'List 1 active roadmap/pitch in the Deal Marketplace',
                '10% direct discount on partner integration modules',
                'Standard investor-ready pitch templates & checklists',
              ],
            ),

            // Beta Founder Premium
            _buildPricingCard(
              width: cardWidth,
              title: 'Beta Founder Premium',
              description:
                  'High-impact visibility, top placement, and verified badge for active venture teams.',
              icon: LucideIcons.zap,
              iconBgColor: const Color(0xFFFCE7F3),
              iconColor: const Color(0xFFD946EF),
              oldPrice: '₹7,999',
              saveLabel: 'Save ₹3,000',
              price: '₹4,999',
              monthPrice: '(Equivalent to ₹417 per month)',
              buttonText: 'Upgrade Plan',
              isCustomColorButton: true,
              buttonColor: const Color(0xFFD946EF),
              features: const [
                'All features of Beta Innovator tier',
                'List up to 3 active roadmaps/pitches in the Marketplace',
                'Top search placement inside the investor directory',
                'Verified checkmark badge after deck review',
                'Direct feedback channel to product steering team',
                '20% lifetime discount on partner integrations',
              ],
            ),

            // Beta Founding Partner
            _buildPricingCard(
              width: cardWidth,
              title: 'Beta Founding Partner',
              description:
                  'Sovereign founder tier with steering seat, lifetime fee freeze, and VIP gala entry.',
              icon: LucideIcons.crown,
              iconBgColor: const Color(0xFFFCE7F3),
              iconColor: const Color(0xFFD946EF),
              oldPrice: '₹24,999',
              saveLabel: 'Save ₹10,000',
              price: '₹14,999',
              monthPrice: '(Equivalent to ₹1,250 per month)',
              buttonText: 'Upgrade Plan',
              isCustomColorButton: true,
              buttonColor: const Color(0xFFD946EF),
              features: const [
                'All features of Beta Founder Premium tier',
                'Unlimited active roadmaps/pitches in the Marketplace',
                'Featured homepage and dashboard spotlight placement',
                'VIP reserved seat at the Annual Founder\'s Gala',
                'Direct voting seat on feature steering committee',
                'Private Pitch-to-VC roundtable access pipelines',
                'Lifetime subscription fee freeze guarantee',
              ],
            ),
          ],
        );
      },
    );
  }

  // ---------------------------------------------------------------------------
  // Pricing Card Helper Widget
  // ---------------------------------------------------------------------------
  Widget _buildPricingCard({
    required double width,
    required String title,
    required String description,
    required IconData icon,
    required Color iconBgColor,
    required Color iconColor,
    String? badgeLabel,
    bool isHighlightedBorder = false,
    required String oldPrice,
    required String saveLabel,
    required String price,
    required String monthPrice,
    required String buttonText,
    bool isSolidButton = false,
    bool isOutlineButton = false,
    bool isCustomColorButton = false,
    Color? buttonColor,
    required List<String> features,
  }) {
    return Container(
      width: width,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: isHighlightedBorder
            ? Border.all(color: const Color(0xFF1E3A8A), width: 2)
            : Border.all(color: Colors.transparent),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: iconBgColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: iconColor, size: 20),
              ),
              if (badgeLabel != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E3A8A),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    badgeLabel,
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.darkText,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            description,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade600,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 20),

          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Row(
              children: [
                Text(
                  oldPrice,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey.shade400,
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFECFDF5),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    saveLabel,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF059669),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  price,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    color: AppColors.darkText,
                  ),
                ),
                const Text(
                  ' / year',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 2),
          Text(
            monthPrice,
            style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
          ),

          const SizedBox(height: 24),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: buttonText == 'Upgrade Plan'
                  ? () => _showUpgradeDialog(context, title)
                  : () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: isSolidButton
                    ? const Color(0xFF0F172A)
                    : Colors.white,
                foregroundColor: isSolidButton
                    ? Colors.white
                    : (buttonColor ?? const Color(0xFF2563EB)),
                padding: const EdgeInsets.symmetric(vertical: 12),
                elevation: 0,
                side: isSolidButton
                    ? null
                    : BorderSide(
                        color: buttonColor ?? const Color(0xFF2563EB),
                        width: 1.5,
                      ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text(
                buttonText,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          const SizedBox(height: 24),
          Divider(color: Colors.grey.shade200),
          const SizedBox(height: 16),

          Text(
            "WHAT'S INCLUDED",
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w800,
              color: Colors.grey.shade500,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 12),
          ...features.map((f) => _buildIncludedFeatureRow(f)),
        ],
      ),
    );
  }

  Widget _buildIncludedFeatureRow(
    String featureText, {
    Color? checkColor,
    bool useBadge = false,
  }) {
    final cleanText = featureText.startsWith('✓ ')
        ? featureText.substring(2).trim()
        : featureText;
    final color = checkColor ?? const Color(0xFF2563EB);
    return Padding(
      padding: const EdgeInsets.only(bottom: 10.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 1.0),
            child: useBadge
                ? Container(
                    width: 18,
                    height: 18,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.12),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(LucideIcons.check, size: 11, color: color),
                  )
                : Icon(LucideIcons.check, size: 14, color: color),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              cleanText,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade700,
                height: 1.35,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // 5. Billing & Statement History Section (Screenshots 1 & 4)
  // ---------------------------------------------------------------------------
  Widget _buildBillingHistorySection(bool isMobile) {
    final l10n = context.l10n;
    final theme = AppColors.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: theme.isDark ? theme.cardSurface : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: theme.isDark ? Border.all(color: theme.border) : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(LucideIcons.history, color: Color(0xFF059669), size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l10n.subBillingHistoryTitle,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: theme.primaryText,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Scrollable Statement Table
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              width: 800,
              child: Column(
                children: [
                  // Table Header
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: theme.isDark
                          ? theme.secondarySurface
                          : const Color(0xFFFAFAFB),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        _buildTableHeaderCell(l10n.subInvoiceIdUpper, flex: 2),
                        _buildTableHeaderCell(l10n.subBillingDateUpper, flex: 2),
                        _buildTableHeaderCell(l10n.subTierDetailsUpper, flex: 2),
                        _buildTableHeaderCell(l10n.reportColPaymentMethod, flex: 2),
                        _buildTableHeaderCell(l10n.subStatusUpper, flex: 2),
                        _buildTableHeaderCell(
                          l10n.subAmountPaidUpper,
                          flex: 2,
                          alignRight: true,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Data Row 1
                  _buildStatementRow(
                    invoiceId: 'INV-2026-041',
                    date: '2026-05-01',
                    tier: l10n.subPlanGrowth,
                    mode: 'UPI (Razorpay)',
                    status: l10n.subStatusPaid,
                    amount: '₹6,999',
                  ),

                  Divider(height: 1, color: theme.border),

                  // Data Row 2
                  _buildStatementRow(
                    invoiceId: 'INV-2026-029',
                    date: '2025-05-01',
                    tier: l10n.subPlanGrowth,
                    mode: 'Bank Transfer',
                    status: l10n.subStatusPaid,
                    amount: '₹6,999',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTableHeaderCell(
    String text, {
    int flex = 1,
    bool alignRight = false,
  }) {
    final theme = AppColors.of(context);
    return Expanded(
      flex: flex,
      child: Text(
        text,
        textAlign: alignRight ? TextAlign.right : TextAlign.left,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w800,
          color: theme.secondaryText,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildStatementRow({
    required String invoiceId,
    required String date,
    required String tier,
    required String mode,
    required String status,
    required String amount,
  }) {
    final theme = AppColors.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              invoiceId,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: theme.isDark
                    ? theme.primaryGreen
                    : const Color(0xFF0F5132),
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              date,
              style: TextStyle(fontSize: 12, color: theme.secondaryText),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              tier,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: theme.primaryText,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: theme.isDark
                    ? theme.secondarySurface
                    : const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                mode,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: theme.secondaryText,
                ),
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: theme.isDark
                    ? theme.primaryGreen.withValues(alpha: 0.16)
                    : const Color(0xFFECFDF5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                status,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: theme.isDark
                      ? theme.primaryGreen
                      : const Color(0xFF059669),
                ),
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              amount,
              textAlign: TextAlign.right,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: theme.primaryText,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BasicPlanFeatureItem {
  final int id;
  final String category;
  final IconData icon;
  final String freeTier;
  final String basicTier;
  final String checklistText;

  const _BasicPlanFeatureItem({
    required this.id,
    required this.category,
    required this.icon,
    required this.freeTier,
    required this.basicTier,
    required this.checklistText,
  });
}

const List<_BasicPlanFeatureItem> _basicPlanFeatures = [
  _BasicPlanFeatureItem(
    id: 1,
    category: 'Ad-Free & Clean Bill Branding',
    icon: LucideIcons.sparkles,
    freeTier: 'Contains in-app ads & "Powered by CLIKS" watermark on bills',
    basicTier:
        '100% Ad-Free Experience + Clean, unbranded customer bills (365-Day Validity)',
    checklistText:
        '100% Ad-Free Workspace & Watermark-Free Bills (1-Yr Validity)',
  ),
  _BasicPlanFeatureItem(
    id: 2,
    category: 'Simple Billing & History Archive',
    icon: LucideIcons.receipt,
    freeTier: 'Max 15 Bills/mo (3 items/bill) & only 7-Day Billing History',
    basicTier:
        'Up to 500 Bills/mo (50 items/bill) + Full 365-Day Billing Records Archive',
    checklistText:
        'Generate up to 500 Simple Bills/mo + 365-Day Billing Archive',
  ),
  _BasicPlanFeatureItem(
    id: 3,
    category: 'Personal Finance, Tax & Wallets',
    icon: LucideIcons.wallet,
    freeTier: 'Max 30 Entries/mo, 1 Wallet & Tax & Deductions Locked',
    basicTier:
        'Up to 1,000 Entries/mo, 5 Wallets, 15 Financial Goals & Full Tax/TDS Breakdown',
    checklistText:
        '1,000 Finance Entries/mo, 5 Wallets & Full Tax/TDS Calculator',
  ),
  _BasicPlanFeatureItem(
    id: 4,
    category: 'Investment Portfolio & Net Worth',
    icon: LucideIcons.trendingUp,
    freeTier: 'Track 1 Asset Only (Monthly P/L % hidden)',
    basicTier:
        'Track up to 25 Investment Assets with live Monthly P/L & Net Worth Analytics',
    checklistText:
        'Track up to 25 Investment Portfolio Assets with Live Monthly P/L',
  ),
  _BasicPlanFeatureItem(
    id: 5,
    category: 'Stock (Inventory Suite)',
    icon: LucideIcons.boxes,
    freeTier: 'Capped at 25 Active Stock Items (No report export)',
    basicTier:
        'Up to 2,500 Active Stock Items + Low-Stock Alerts & 1-Click Report Export',
    checklistText:
        'Inventory Suite: Up to 2,500 Active Stock Items & Low-Stock Alerts',
  ),
  _BasicPlanFeatureItem(
    id: 6,
    category: 'Splitwise & Collect Group Bills',
    icon: LucideIcons.users,
    freeTier: 'Max 2 Active Split Tickets (Up to 3 members per ticket)',
    basicTier:
        'Up to 30 Active Splitwise Group Tickets (Up to 15 Members per group trip/bill)',
    checklistText:
        'Up to 30 Active Splitwise Group Tickets (15 Members per Group)',
  ),
  _BasicPlanFeatureItem(
    id: 7,
    category: 'People Network & Friendly Loans',
    icon: LucideIcons.userCheck,
    freeTier: 'Max 10 Contacts & Repayment Alerts Locked',
    basicTier:
        'Up to 500 People Contacts, Net Exposure tracking & Automated Repayment Alerts',
    checklistText:
        '500 People Network Contacts + Automated Loan Repayment Alerts',
  ),
  _BasicPlanFeatureItem(
    id: 8,
    category: 'Connected Shops & Loyalty Rewards',
    icon: LucideIcons.store,
    freeTier: 'Link 1 External Store Only (Points redemption locked)',
    basicTier:
        'Link up to 10 Connected Shops + Unlock Loyalty Points Calculator & Cashback Value',
    checklistText:
        'Link 10 Connected Stores + Full Loyalty Points & Cashback Calculator',
  ),
  _BasicPlanFeatureItem(
    id: 9,
    category: 'Employer HR Sync & Salary Vault',
    icon: LucideIcons.building2,
    freeTier: 'View current month salary only (Payslip PDF downloads locked)',
    basicTier:
        '3-Year Verified Salary History + 1-Click Payslip PDF, EPF & Tax Doc Downloads',
    checklistText:
        'Direct Employer HR Sync + 3-Year Verified Payslip & Tax PDF Vault',
  ),
  _BasicPlanFeatureItem(
    id: 10,
    category: 'Payments Engine, Wallets & Exports',
    icon: LucideIcons.arrowRightLeft,
    freeTier: 'Max 1 Purpose Wallet, 3 Schedules & No CSV/PDF Downloads',
    basicTier:
        '10 Purpose Wallets, 50 Scheduled Transfers, Bank/Cash Registers & Full CSV/PDF Exports',
    checklistText:
        '10 Purpose Wallets, 50 Scheduled Payments & Unlimited CSV/PDF Exports',
  ),
];

class _ComparisonPlan {
  const _ComparisonPlan({
    required this.badge,
    required this.title,
    required this.description,
    required this.price,
    required this.priceSuffix,
    required this.savings,
    required this.oldPrice,
    required this.annualPrice,
    required this.icon,
    required this.accent,
    required this.included,
  });

  final String badge;
  final String title;
  final String description;
  final String price;
  final String priceSuffix;
  final String? savings;
  final String? oldPrice;
  final String? annualPrice;
  final IconData icon;
  final Color accent;
  final List<String> included;
}

class _RenewalValue extends StatelessWidget {
  const _RenewalValue({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        label,
        style: const TextStyle(
          color: Colors.white70,
          fontSize: 9,
          fontWeight: FontWeight.w700,
        ),
      ),
      const SizedBox(height: 4),
      Text(
        value,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w800,
        ),
      ),
    ],
  );
}

class _AllPlansComparisonDashboard extends StatefulWidget {
  const _AllPlansComparisonDashboard({
    required this.onBack,
    this.embedded = false,
  });

  final VoidCallback onBack;
  final bool embedded;

  @override
  State<_AllPlansComparisonDashboard> createState() =>
      _AllPlansComparisonDashboardState();
}

class _AllPlansComparisonDashboardState
    extends State<_AllPlansComparisonDashboard> {
  final Set<int> _collapsedGroups = {};

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 760;
        final padding = isMobile ? 14.0 : 26.0;
        final tableWidth = (constraints.maxWidth - (widget.embedded ? 0 : padding * 2))
            .clamp(1000.0, double.infinity)
            .toDouble();
        final theme = AppColors.of(context);
        final tableCard = Container(
          width: double.infinity,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: theme.isDark ? theme.cardSurface : Colors.white,
            border: Border.all(color: theme.border),
            borderRadius: BorderRadius.circular(14),
            boxShadow: const [
              BoxShadow(
                color: Color(0x080F172A),
                blurRadius: 12,
                offset: Offset(0, 3),
              ),
            ],
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              width: tableWidth,
              child: Column(
                children: [
                  _buildPlanHeaders(tableWidth),
                  for (
                    var index = 0;
                    index < _allPlanComparisonGroups.length;
                    index++
                  )
                    _buildGroup(
                      index,
                      _allPlanComparisonGroups[index],
                      tableWidth,
                    ),
                ],
              ),
            ),
          ),
        );
        if (widget.embedded) {
          return tableCard;
        }
        final bottomPadding =
            padding + mobileFloatingNavBarClearance(context);
        return SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            padding,
            padding,
            padding,
            bottomPadding,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(isMobile),
              const SizedBox(height: 18),
              tableCard,
            ],
          ),
        );
      },
    );
  }

  Widget _buildHeader(bool isMobile) {
    final l10n = context.l10n;
    final theme = AppColors.of(context);
    final title = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.subAllPlansComparison,
          style: TextStyle(
            color: theme.isDark
                ? theme.primaryGreen
                : const Color(0xFF075C38),
            fontSize: 26,
            fontWeight: FontWeight.w800,
            height: 1.15,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          l10n.subCompareSubtitle,
          style: TextStyle(color: theme.secondaryText, fontSize: 13),
        ),
      ],
    );
    final backButton = OutlinedButton.icon(
      onPressed: widget.onBack,
      icon: const Icon(LucideIcons.arrowLeft, size: 16),
      label: Text(l10n.subBackToSubscription),
      style: OutlinedButton.styleFrom(
        foregroundColor: theme.isDark
            ? theme.primaryText
            : const Color(0xFF334155),
        side: BorderSide(color: theme.border),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
    if (isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [backButton, const SizedBox(height: 12), title],
      );
    }
    return Row(
      children: [
        Expanded(child: title),
        const SizedBox(width: 16),
        backButton,
      ],
    );
  }

  Widget _buildPlanHeaders(double tableWidth) {
    final l10n = context.l10n;
    const featureColumnWidth = 360.0;
    final planWidth = (tableWidth - featureColumnWidth) / 4;
    final plans = [
      (name: l10n.subPlanFree, oldPrice: '', price: '₹0', annual: '/ mo'),
      (
        name: l10n.subPlanStandard,
        oldPrice: '₹149/mo',
        price: '₹99',
        annual: l10n.subBilledAnnuallyAt('₹1,188'),
      ),
      (
        name: l10n.subPlanGrowth,
        oldPrice: '₹499/mo',
        price: '₹199',
        annual: l10n.subBilledAnnuallyAt('₹2,388'),
      ),
      (
        name: l10n.subPlanElite,
        oldPrice: '₹699/mo',
        price: '₹299',
        annual: l10n.subBilledAnnuallyAt('₹3,588'),
      ),
    ];
    const colors = [
      Color(0xFF16A34A),
      Color(0xFF087443),
      Color(0xFF1D4ED8),
      Color(0xFFAD6800),
    ];
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: featureColumnWidth,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(18, 20, 12, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    l10n.subPlatformFeatures,
                    style: TextStyle(
                      color: AppColors.of(context).isDark
                          ? AppColors.of(context).primaryGreen
                          : const Color(0xFF075C38),
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    l10n.subCompareQuotas,
                    style: TextStyle(
                      color: AppColors.of(context).secondaryText,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
          for (var index = 0; index < plans.length; index++)
            Container(
              width: planWidth,
              constraints: const BoxConstraints(minHeight: 120),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
              color: colors[index],
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    plans[index].name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  if (plans[index].oldPrice.isNotEmpty) ...[
                    const SizedBox(height: 3),
                    Text(
                      plans[index].oldPrice,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 10,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                  ],
                  const SizedBox(height: 2),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: plans[index].price,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 21,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const TextSpan(
                          text: ' / mo',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (plans[index].annual != '/ mo') ...[
                    const SizedBox(height: 3),
                    Text(
                      plans[index].annual,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildGroup(int index, _PlanComparisonGroup group, double tableWidth) {
    final expanded = !_collapsedGroups.contains(index);
    final theme = AppColors.of(context);
    return Column(
      children: [
        Material(
          color: theme.isDark
              ? theme.secondarySurface
              : const Color(0xFFF1F5F9),
          child: InkWell(
            onTap: () {
              setState(() {
                if (expanded) {
                  _collapsedGroups.add(index);
                } else {
                  _collapsedGroups.remove(index);
                }
              });
            },
            child: Container(
              height: 40,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(color: theme.border),
                  bottom: BorderSide(color: theme.border),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 22,
                    height: 22,
                    decoration: BoxDecoration(
                      color: theme.isDark ? theme.cardSurface : Colors.white,
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: theme.border),
                    ),
                    alignment: Alignment.center,
                    child: Icon(
                      expanded ? LucideIcons.minus : LucideIcons.plus,
                      size: 13,
                      color: theme.secondaryText,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: const Color(0xFF087443),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Icon(
                      group.icon,
                      color: Colors.white,
                      size: 14,
                    ),
                  ),
                  const SizedBox(width: 9),
                  Text(
                    '${index + 1}. ${group.title}',
                    style: TextStyle(
                      color: theme.primaryText,
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(width: 9),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: theme.isDark
                          ? theme.primaryGreen.withValues(alpha: 0.16)
                          : const Color(0xFFDCFCE7),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(
                      '${group.features.length} Features',
                      style: TextStyle(
                        color: theme.isDark
                            ? theme.primaryGreen
                            : const Color(0xFF166534),
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        if (expanded)
          for (
            var featureIndex = 0;
            featureIndex < group.features.length;
            featureIndex++
          )
            _buildFeatureRow(
              group.features[featureIndex],
              isEven: featureIndex.isEven,
              planColumnWidth: (tableWidth - 360) / 4,
            ),
      ],
    );
  }

  Widget _buildFeatureRow(
    _PlanComparisonFeature feature, {
    required bool isEven,
    required double planColumnWidth,
  }) {
    const featureColumnWidth = 360.0;
    final theme = AppColors.of(context);
    return Container(
      constraints: const BoxConstraints(minHeight: 34),
      decoration: BoxDecoration(
        color: isEven
            ? (theme.isDark ? theme.cardSurface : Colors.white)
            : (theme.isDark
                ? theme.secondarySurface
                : const Color(0xFFF8FAFC)),
        border: Border(
          bottom: BorderSide(
            color: theme.isDark ? theme.border : const Color(0xFFEDF1F5),
          ),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
      child: Row(
        children: [
          SizedBox(
            width: featureColumnWidth - 32,
            child: Row(
              children: [
                const Icon(
                  LucideIcons.circle,
                  size: 6,
                  color: Color(0xFF6BAA7E),
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: Text(
                    feature.name,
                    style: TextStyle(
                      color: theme.primaryText,
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
          _FeatureValueCell(value: feature.free, width: planColumnWidth),
          _FeatureValueCell(value: feature.standard, width: planColumnWidth),
          _FeatureValueCell(value: feature.growth, width: planColumnWidth),
          _FeatureValueCell(value: feature.elite, width: planColumnWidth),
        ],
      ),
    );
  }
}

class _FeatureValueCell extends StatelessWidget {
  const _FeatureValueCell({required this.value, required this.width});

  final String value;
  final double width;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isAvailable = value == 'Available';
    final isLocked = value == 'Locked';
    final isUnlimited = value == 'Unlimited';
    final displayValue = switch (value) {
      'Available' => l10n.subCellAvailable,
      'Locked' => l10n.subCellLocked,
      'Basic' => l10n.subCellBasic,
      'Standard' => l10n.subPlanStandard,
      'Advanced' => l10n.subCellAdvanced,
      'Full Access' => l10n.subCellFullAccess,
      _ => value,
    };
    final theme = AppColors.of(context);
    final color = isUnlimited
        ? Colors.white
        : isAvailable
        ? (theme.isDark ? theme.primaryGreen : const Color(0xFF16A34A))
        : isLocked
        ? (theme.isDark ? theme.error : const Color(0xFFDC2626))
        : theme.primaryText;
    final background = isUnlimited
        ? const Color(0xFF059669)
        : isAvailable
        ? (theme.isDark
            ? theme.primaryGreen.withValues(alpha: 0.16)
            : const Color(0xFFDCFCE7))
        : isLocked
        ? (theme.isDark
            ? theme.error.withValues(alpha: 0.16)
            : const Color(0xFFFEE2E2))
        : (theme.isDark ? theme.secondarySurface : const Color(0xFFF1F5F9));
    return SizedBox(
      width: width,
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
          decoration: BoxDecoration(
            color: background,
            borderRadius: BorderRadius.circular(7),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (isUnlimited)
                const Icon(
                  LucideIcons.sparkles,
                  color: Colors.white,
                  size: 11,
                )
              else if (isAvailable)
                Icon(
                  LucideIcons.circleCheck,
                  color: color,
                  size: 12,
                )
              else if (isLocked)
                Icon(
                  LucideIcons.lockKeyhole,
                  color: color,
                  size: 11,
                ),
              if (isUnlimited || isAvailable || isLocked)
                const SizedBox(width: 4),
              Flexible(
                child: Text(
                  displayValue,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: color,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PlanComparisonGroup {
  const _PlanComparisonGroup({
    required this.title,
    required this.icon,
    required this.features,
  });

  final String title;
  final IconData icon;
  final List<_PlanComparisonFeature> features;
}

class _PlanComparisonFeature {
  const _PlanComparisonFeature(
    this.name,
    this.free,
    this.standard,
    this.growth,
    this.elite,
  );

  final String name;
  final String free;
  final String standard;
  final String growth;
  final String elite;
}

const _allPlanComparisonGroups = <_PlanComparisonGroup>[
  _PlanComparisonGroup(
    title: 'Dashboard & Accounts',
    icon: LucideIcons.layoutDashboard,
    features: [
      _PlanComparisonFeature(
        'Books Console Dashboard',
        'Available',
        'Available',
        'Available',
        'Available',
      ),
      _PlanComparisonFeature(
        'Quick Action Center',
        'Available',
        'Available',
        'Available',
        'Available',
      ),
      _PlanComparisonFeature(
        'Accounts',
        'Available',
        'Available',
        'Available',
        'Available',
      ),
      _PlanComparisonFeature(
        'Finance Analytics',
        'Basic',
        'Standard',
        'Advanced',
        'Full Access',
      ),
    ],
  ),
  _PlanComparisonGroup(
    title: 'Income & Expense',
    icon: LucideIcons.trendingUp,
    features: [
      _PlanComparisonFeature(
        'Income',
        'Available',
        'Available',
        'Available',
        'Available',
      ),
      _PlanComparisonFeature(
        'Fixed Income',
        'Locked',
        'Available',
        'Available',
        'Available',
      ),
      _PlanComparisonFeature(
        'Additional Income',
        'Locked',
        'Available',
        'Available',
        'Available',
      ),
      _PlanComparisonFeature(
        'Expense',
        'Available',
        'Available',
        'Available',
        'Available',
      ),
      _PlanComparisonFeature(
        'Fixed Expense',
        'Locked',
        'Available',
        'Available',
        'Available',
      ),
      _PlanComparisonFeature(
        'Additional Expense',
        'Locked',
        'Available',
        'Available',
        'Available',
      ),
      _PlanComparisonFeature(
        'SpendWise',
        'Locked',
        'Locked',
        '3 Products',
        'Unlimited',
      ),
    ],
  ),
  _PlanComparisonGroup(
    title: 'Investment & Loan Map',
    icon: LucideIcons.landmark,
    features: [
      _PlanComparisonFeature(
        'Investment Portfolio',
        'Available',
        'Available',
        'Available',
        'Available',
      ),
      _PlanComparisonFeature(
        'Portfolio Rebalancing',
        'Locked',
        'Available',
        'Available',
        'Available',
      ),
      _PlanComparisonFeature(
        'Investment Comparison',
        'Locked',
        '5',
        '10',
        'Unlimited',
      ),
      _PlanComparisonFeature(
        'Active Loans',
        '3',
        '5',
        '10',
        'Unlimited',
      ),
      _PlanComparisonFeature(
        'EMI Reminders',
        'Locked',
        'Available',
        'Available',
        'Available',
      ),
      _PlanComparisonFeature(
        'Additional Repayment',
        'Locked',
        'Available',
        'Available',
        'Available',
      ),
      _PlanComparisonFeature(
        'Debt Snowball',
        'Locked',
        'Available',
        'Available',
        'Available',
      ),
      _PlanComparisonFeature(
        'Debt Avalanche',
        'Locked',
        'Locked',
        'Available',
        'Available',
      ),
      _PlanComparisonFeature(
        'Remaining Interest',
        'Locked',
        'Available',
        'Available',
        'Available',
      ),
      _PlanComparisonFeature(
        'Interest & Time Savings',
        'Locked',
        'Locked',
        'Available',
        'Available',
      ),
      _PlanComparisonFeature(
        'Recommended Repayment Order',
        'Locked',
        'Available',
        'Available',
        'Available',
      ),
      _PlanComparisonFeature(
        'Monthly Payment Allocation',
        'Locked',
        'Locked',
        'Available',
        'Available',
      ),
      _PlanComparisonFeature(
        'Debt Payoff Planner',
        'Locked',
        'Locked',
        'Locked',
        'Available',
      ),
    ],
  ),
  _PlanComparisonGroup(
    title: 'Financial Planning',
    icon: LucideIcons.target,
    features: [
      _PlanComparisonFeature(
        'Budget Planner',
        'Available',
        'Available',
        'Available',
        'Available',
      ),
      _PlanComparisonFeature(
        'Financial Goals',
        'Locked',
        'Locked',
        'Available',
        'Available',
      ),
      _PlanComparisonFeature(
        'My Plans',
        'Available',
        'Available',
        'Available',
        'Available',
      ),
      _PlanComparisonFeature(
        'Payment Planner',
        'Available',
        'Available',
        'Available',
        'Available',
      ),
      _PlanComparisonFeature(
        'Segregation Wallets',
        '5',
        '15',
        'Unlimited',
        'Unlimited',
      ),
    ],
  ),
  _PlanComparisonGroup(
    title: 'Purchases & Bills',
    icon: LucideIcons.receipt,
    features: [
      _PlanComparisonFeature(
        'Purchase Management',
        'Available',
        'Available',
        'Available',
        'Available',
      ),
      _PlanComparisonFeature(
        'Point History',
        'Available',
        'Available',
        'Available',
        'Available',
      ),
      _PlanComparisonFeature(
        'Point History Export',
        'Locked',
        'Locked',
        'Available',
        'Available',
      ),
      _PlanComparisonFeature(
        'Warranty Products Vault',
        'Locked',
        'Available',
        'Available',
        'Available',
      ),
      _PlanComparisonFeature(
        'Manual Bills',
        'Available',
        'Available',
        'Available',
        'Available',
      ),
      _PlanComparisonFeature(
        'Automatic Bills',
        'Locked',
        'Locked',
        'Available',
        'Available',
      ),
    ],
  ),
  _PlanComparisonGroup(
    title: 'Transaction & Reports',
    icon: LucideIcons.fileText,
    features: [
      _PlanComparisonFeature(
        'Transactions',
        'Unlimited',
        'Unlimited',
        'Unlimited',
        'Unlimited',
      ),
      _PlanComparisonFeature(
        'Bank Accounts',
        'Locked',
        '2',
        '5',
        '10',
      ),
      _PlanComparisonFeature(
        'Bank Reconciliation',
        'Locked',
        'Locked',
        'Manual',
        'Automatic',
      ),
      _PlanComparisonFeature(
        'Low-Balance Alerts',
        'Locked',
        'Locked',
        'Available',
        'Available',
      ),
      _PlanComparisonFeature(
        'Financial Reports',
        'Monthly Summary',
        'Custom Reports',
        'Advanced',
        'Advanced',
      ),
      _PlanComparisonFeature(
        'Data Export',
        'Locked',
        'Available',
        'Available',
        'Available',
      ),
    ],
  ),
  _PlanComparisonGroup(
    title: 'People & Split & Collect',
    icon: LucideIcons.users,
    features: [
      _PlanComparisonFeature(
        'Contacts',
        'Available',
        'Available',
        'Available',
        'Available',
      ),
      _PlanComparisonFeature(
        'People Network',
        'Locked',
        'Locked',
        'Connected',
        'Full Access',
      ),
      _PlanComparisonFeature(
        'Financial Groups',
        '2',
        '15',
        'Unlimited',
        'Unlimited',
      ),
      _PlanComparisonFeature(
        'Bill Splits',
        '15',
        'Unlimited',
        'Unlimited',
        'Unlimited',
      ),
      _PlanComparisonFeature(
        'Document Upload',
        'Locked',
        'Locked',
        'Available',
        'Available',
      ),
      _PlanComparisonFeature(
        'Reminders',
        'Locked',
        'Locked',
        'Available',
        'Available',
      ),
    ],
  ),
  _PlanComparisonGroup(
    title: 'Falc & Utilities',
    icon: LucideIcons.calculator,
    features: [
      _PlanComparisonFeature(
        'Financial Calculators (Falc)',
        'Basic',
        'Standard',
        'Advanced',
        'Full Access',
      ),
      _PlanComparisonFeature(
        'Calculator',
        'Available',
        'Available',
        'Available',
        'Available',
      ),
      _PlanComparisonFeature(
        'Keyboard Shortcuts',
        'Available',
        'Available',
        'Available',
        'Available',
      ),
      _PlanComparisonFeature(
        'Calendar',
        'Available',
        'Available',
        'Available',
        'Available',
      ),
      _PlanComparisonFeature(
        'Notes',
        'Available',
        'Available',
        'Available',
        'Available',
      ),
    ],
  ),
  _PlanComparisonGroup(
    title: 'FIN-PRO & Rewards',
    icon: LucideIcons.award,
    features: [
      _PlanComparisonFeature(
        'FIN-PRO',
        'Locked',
        'Preview',
        'Full Access',
        'Full Access',
      ),
      _PlanComparisonFeature(
        'Auditor Invites',
        'Locked',
        'Available',
        'Available',
        'Available',
      ),
      _PlanComparisonFeature(
        'Store Linking',
        '5 Stores',
        '10 Stores',
        '20 Stores',
        'Unlimited',
      ),
      _PlanComparisonFeature(
        'Refer & Earn',
        '1x',
        '1.5x',
        '2x',
        '3x',
      ),
      _PlanComparisonFeature(
        'Deal Quota Credits',
        'Locked',
        'Locked',
        'Available',
        'Available',
      ),
    ],
  ),
  _PlanComparisonGroup(
    title: 'Security & Support',
    icon: LucideIcons.shieldCheck,
    features: [
      _PlanComparisonFeature(
        'Ad-Free Access',
        'Locked',
        'Available',
        'Available',
        'Available',
      ),
      _PlanComparisonFeature(
        'SSL/TLS Encryption',
        'Available',
        'Available',
        'Available',
        'Available',
      ),
      _PlanComparisonFeature(
        'Help & Support',
        'Available',
        'Available',
        'Available',
        'Available',
      ),
    ],
  ),
];
