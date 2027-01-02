import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../core/localization/l10n_ext.dart';
import '../../../core/theme/app_colors.dart';
import '../../../widgets/app_ui_kit.dart';
import '../../../core/navigation/navigation_provider.dart';
import '../../../widgets/bento/bento.dart';
import '../../../data/account_provider.dart';
import '../../../models/account_model.dart';
import '../../auth/notifiers/auth_notifier.dart';
import '../../auth/pages/login_screen.dart';
import '../../auth/pages/register_account_type_screen.dart';
import '../presentation/manage_account_screen.dart';
import '../../../core/network/token_service.dart';
import '../../../core/widgets/avatar_widget.dart';
import '../../../data/repositories/user_repository.dart';

class ProfilePage extends ConsumerStatefulWidget {
  const ProfilePage({super.key});

  @override
  ConsumerState<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends ConsumerState<ProfilePage> {
  bool _biometricLogin = false;
  bool _smsGateway = true;
  bool _emailSync = true;
  bool _pushNotifications = true;

  String _currentUsername = '';
  String _currentEmail = '';

  bool _isExpanded = false;
  String? _profileAvatar;

  @override
  void initState() {
    super.initState();
    _loadProfileData();
  }

  Future<void> _loadProfileData() async {
    try {
      final email = (await TokenService.getUserEmail() ?? '').trim().toLowerCase();
      if (email.isNotEmpty) {
        final avatar = await TokenService.getUserAvatar(email);
        if (mounted && avatar != null && avatar.isNotEmpty) {
          setState(() {
            _profileAvatar = avatar;
          });
        }
      }
      final profile = await UserRepository.getProfile(email: email.isNotEmpty ? email : null);
      if (mounted && profile?.avatarUrl != null && profile!.avatarUrl!.isNotEmpty) {
        setState(() {
          _profileAvatar = profile.avatarUrl;
        });
      }
    } catch (_) {}
  }

  void _openAddAccountSignIn() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  void _showAddAccountDialog() {
    var showAddView = false;
    final accounts = ref.read(accountsProvider);
    final activeAcc = ref.read(activeAccountProvider);

    final sheetTheme = AppColors.of(context);
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: sheetTheme.isDark
          ? sheetTheme.cardSurface
          : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) {
          const darkGreen = Color(0xFF0A4A2E);
          return SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: const Color(0xFFCBD5E1),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  if (!showAddView) ...[
                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'Accounts',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF0F172A),
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: () => Navigator.pop(ctx),
                          icon: const Icon(
                            LucideIcons.x,
                            size: 20,
                            color: Color(0xFF0F172A),
                          ),
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(
                            minWidth: 32,
                            minHeight: 32,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    for (var i = 0; i < accounts.length; i++) ...[
                      if (i > 0) const SizedBox(height: 10),
                      Builder(
                        builder: (_) {
                          final acc = accounts[i];
                          final isActive = acc.id == activeAcc.id ||
                              acc.email.trim().toLowerCase() ==
                                  activeAcc.email.trim().toLowerCase();
                          final initial = acc.name.trim().isNotEmpty
                              ? acc.name.trim()[0].toUpperCase()
                              : (acc.email.trim().isNotEmpty
                                    ? acc.email.trim()[0].toUpperCase()
                                    : '?');
                          return InkWell(
                            onTap: isActive
                                ? null
                                : () {
                                    ref
                                        .read(accountsProvider.notifier)
                                        .switchAccount(acc.id);
                                    Navigator.pop(ctx);
                                  },
                            borderRadius: BorderRadius.circular(14),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 12,
                              ),
                              decoration: BoxDecoration(
                                color: isActive
                                    ? const Color(0xFFE7F3EB)
                                    : const Color(0xFFF3F4F6),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Row(
                                children: [
                                  CircleAvatar(
                                    radius: 20,
                                    backgroundColor: isActive
                                        ? darkGreen
                                        : const Color(0xFF9CA3AF),
                                    child: Text(
                                      initial,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 15,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          acc.name.isNotEmpty
                                              ? acc.name
                                              : acc.email.split('@').first,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            fontSize: 14.5,
                                            fontWeight: FontWeight.w700,
                                            color: Color(0xFF0F172A),
                                          ),
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          acc.email,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            fontSize: 12.5,
                                            color: Color(0xFF64748B),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  if (isActive)
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        const Icon(
                                          Icons.check_circle,
                                          size: 18,
                                          color: darkGreen,
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          ctx.l10n.acctActive,
                                          style: const TextStyle(
                                            fontSize: 12.5,
                                            fontWeight: FontWeight.w700,
                                            color: darkGreen,
                                          ),
                                        ),
                                      ],
                                    )
                                  else
                                    const Icon(
                                      LucideIcons.chevronRight,
                                      size: 18,
                                      color: Color(0xFF475569),
                                    ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                    const SizedBox(height: 18),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton.icon(
                        onPressed: () =>
                            setSheetState(() => showAddView = true),
                        icon: const Icon(LucideIcons.plus, size: 18),
                        label: Text(
                          ctx.l10n.profAddAccount,
                          style: const TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: darkGreen,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                    ),
                  ] else ...[
                    Row(
                      children: [
                        IconButton(
                          onPressed: () =>
                              setSheetState(() => showAddView = false),
                          icon: const Icon(
                            LucideIcons.arrowLeft,
                            size: 20,
                            color: Color(0xFF0F172A),
                          ),
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(
                            minWidth: 32,
                            minHeight: 32,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            ctx.l10n.profAddAccount,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF0F172A),
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: () => Navigator.pop(ctx),
                          icon: const Icon(
                            LucideIcons.x,
                            size: 20,
                            color: Color(0xFF0F172A),
                          ),
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(
                            minWidth: 32,
                            minHeight: 32,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      ctx.l10n.profSignInBeta,
                      style: const TextStyle(
                        fontSize: 13.5,
                        color: Color(0xFF475569),
                      ),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(ctx);
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => const LoginScreen(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: darkGreen,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          ctx.l10n.profSignIn,
                          style: const TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.pop(ctx);
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => const RegisterAccountTypeScreen(),
                            ),
                          );
                        },
                        style: OutlinedButton.styleFrom(
                          foregroundColor: darkGreen,
                          side: const BorderSide(color: darkGreen, width: 1.3),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          ctx.l10n.profCreateAccount,
                          style: const TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Center(
                      child: Text(
                        ctx.l10n.profCreateAccountSub,
                        style: const TextStyle(
                          fontSize: 12.5,
                          color: Color(0xFF64748B),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }



  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 950;
    final paddingVal = isMobile ? 16.0 : 32.0;
    final isMacOS = Theme.of(context).platform == TargetPlatform.macOS;
    Widget maybeAnim(Widget w, Widget Function(Widget) fn) => isMacOS ? w : fn(w);

    if (!isMacOS) {
      return _buildMobileAccountMenu(context, isMobile: isMobile);
    }

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: AppColors.primaryGreen,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: AppColors.of(context).isDark
            ? AppColors.of(context).background
            : AppColors.background,
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile Header Card - Full Bleed
              isMacOS
                  ? _buildMacOsProfileHero(isMobile)
                  : maybeAnim(_buildProfileHeader(isMobile), (w) => w.animate().fadeIn(duration: 400.ms).slideY(begin: -0.05, end: 0)),
              
              Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: isMacOS ? 960 : 600),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: paddingVal, vertical: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (!isMacOS) ...[
                          const Divider(height: 1, thickness: 1, color: AppColors.border),
                          const SizedBox(height: 12),
                        ],
                        if (isMacOS && !isMobile) ...[
                          const SizedBox(height: 12),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    _buildCreatedOnCard(),
                                    _buildSectionHeader(context.l10n.profSecurityProtocolsUpper),
                                    _buildCardTile(
                                      icon: LucideIcons.shieldCheck,
                                      title: context.l10n.profTwoFactorSoon,
                                      subtitle: context.l10n.profTwoFactorSub,
                                      isComingSoon: true,
                                      trailing: const Switch(
                                        value: false,
                                        onChanged: null,
                                        inactiveThumbColor: Color(0xFF9CA3AF),
                                        inactiveTrackColor: Color(0xFFE5E7EB),
                                      ),
                                    ),
                                    _buildCardTile(
                                      icon: LucideIcons.fingerprint,
                                      title: context.l10n.profBiometricLogin,
                                      subtitle: context.l10n.profBiometricSub,
                                      trailing: Switch(
                                        value: _biometricLogin,
                                        onChanged: (val) {
                                          setState(() => _biometricLogin = val);
                                          AppSnackbar.show(
                                            context,
                                            val ? "Biometric login enabled." : "Biometric login disabled.",
                                            type: SnackType.success,
                                          );
                                        },
                                        activeThumbColor: AppColors.primaryGreen,
                                        activeTrackColor: AppColors.primaryGreen.withValues(alpha: 0.4),
                                        inactiveThumbColor: const Color(0xFF6B7280),
                                        inactiveTrackColor: const Color(0xFFE6EBEF),
                                      ),
                                    ),
                                    _buildCardTile(
                                      icon: LucideIcons.lock,
                                      title: context.l10n.profUpdateCorpPassword,
                                      subtitle: context.l10n.profUpdateCorpPasswordSub,
                                      onTap: () => _showUpdatePasswordDialog(context),
                                      trailing: const Icon(LucideIcons.chevronRight, size: 16, color: AppColors.secondaryText),
                                    ),
                                    const SizedBox(height: 12),
                                    _buildTerminateButton(context),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 24),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    _buildSectionHeader(context.l10n.profNotifsPrefsUpper),
                                    _buildCardTile(
                                      icon: LucideIcons.messageSquare,
                                      title: context.l10n.profSmsGateway,
                                      subtitle: context.l10n.profSmsGatewaySub,
                                      trailing: Switch(
                                        value: _smsGateway,
                                        onChanged: (val) {
                                          setState(() => _smsGateway = val);
                                          AppSnackbar.show(
                                            context,
                                            val ? "SMS confirmations activated." : "SMS confirmations deactivated.",
                                            type: SnackType.success,
                                          );
                                        },
                                        activeThumbColor: AppColors.primaryGreen,
                                        activeTrackColor: AppColors.primaryGreen.withValues(alpha: 0.4),
                                        inactiveThumbColor: const Color(0xFF6B7280),
                                        inactiveTrackColor: const Color(0xFFE6EBEF),
                                      ),
                                    ),
                                    _buildCardTile(
                                      icon: LucideIcons.mail,
                                      title: context.l10n.profEmailReportsSync,
                                      subtitle: context.l10n.profEmailReportsSyncSub,
                                      trailing: Switch(
                                        value: _emailSync,
                                        onChanged: (val) {
                                          setState(() => _emailSync = val);
                                          AppSnackbar.show(
                                            context,
                                            val ? "Email reports sync activated." : "Email reports sync deactivated.",
                                            type: SnackType.success,
                                          );
                                        },
                                        activeThumbColor: AppColors.primaryGreen,
                                        activeTrackColor: AppColors.primaryGreen.withValues(alpha: 0.4),
                                        inactiveThumbColor: const Color(0xFF6B7280),
                                        inactiveTrackColor: const Color(0xFFE6EBEF),
                                      ),
                                    ),
                                    _buildCardTile(
                                      icon: LucideIcons.bell,
                                      title: context.l10n.profDirectPushNotifs,
                                      subtitle: context.l10n.profDirectPushNotifsSub,
                                      trailing: Switch(
                                        value: _pushNotifications,
                                        onChanged: (val) {
                                          setState(() => _pushNotifications = val);
                                          AppSnackbar.show(
                                            context,
                                            val ? "Push notifications activated." : "Push notifications deactivated.",
                                            type: SnackType.success,
                                          );
                                        },
                                        activeThumbColor: AppColors.primaryGreen,
                                        activeTrackColor: AppColors.primaryGreen.withValues(alpha: 0.4),
                                        inactiveThumbColor: const Color(0xFF6B7280),
                                        inactiveTrackColor: const Color(0xFFE6EBEF),
                                      ),
                                    ),
                                    _buildSectionHeader(context.l10n.profSystemSupportUpper),
                                    _buildCardTile(
                                      icon: LucideIcons.settings,
                                      title: context.l10n.navSettings,
                                      subtitle: context.l10n.profSettingsSub,
                                      onTap: () {
                                        ref.read(navigationProvider.notifier).setModuleAndRoute(AppModule.profile, AppRoute.settings);
                                      },
                                      trailing: const Icon(LucideIcons.chevronRight, size: 16, color: AppColors.secondaryText),
                                    ),
                                    _buildCardTile(
                                      icon: LucideIcons.helpCircle,
                                      title: context.l10n.navHelpSupport,
                                      subtitle: context.l10n.profHelpSub,
                                      onTap: () {
                                        ref.read(navigationProvider.notifier).setModuleAndRoute(AppModule.profile, AppRoute.help);
                                      },
                                      trailing: const Icon(LucideIcons.chevronRight, size: 16, color: AppColors.secondaryText),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ] else ...[
                          // Created On Info Card
                          maybeAnim(_buildCreatedOnCard(), (w) => w.animate().fadeIn(duration: 450.ms, delay: 50.ms)),

                          // Security Protocols Section
                          _buildSectionHeader('SECURITY PROTOCOLS'),
                          maybeAnim(
                            _buildCardTile(
                              icon: LucideIcons.shieldCheck,
                              title: 'Two-Factor Authentication (Coming Soon)',
                              subtitle: 'Double-layer MFA is currently unsupported by platform',
                              isComingSoon: true,
                              trailing: const Switch(
                                value: false,
                                onChanged: null,
                                inactiveThumbColor: Color(0xFF9CA3AF),
                                inactiveTrackColor: Color(0xFFE5E7EB),
                              ),
                            ),
                            (w) => w.animate().fadeIn(duration: 450.ms, delay: 100.ms),
                          ),

                          maybeAnim(
                            _buildCardTile(
                              icon: LucideIcons.fingerprint,
                              title: 'Biometric Hardware Login',
                              subtitle: 'Unlock with FaceID / TouchID',
                              trailing: Switch(
                                value: _biometricLogin,
                                onChanged: (val) {
                                  setState(() => _biometricLogin = val);
                                  AppSnackbar.show(
                                    context,
                                    val ? "Biometric login enabled." : "Biometric login disabled.",
                                    type: SnackType.success,
                                  );
                                },
                                activeThumbColor: AppColors.primaryGreen,
                                activeTrackColor: AppColors.primaryGreen.withValues(alpha: 0.4),
                                inactiveThumbColor: const Color(0xFF6B7280),
                                inactiveTrackColor: const Color(0xFFE6EBEF),
                              ),
                            ),
                            (w) => w.animate().fadeIn(duration: 450.ms, delay: 150.ms),
                          ),

                          maybeAnim(
                            _buildCardTile(
                              icon: LucideIcons.lock,
                              title: 'Update Corporate Password',
                              subtitle: 'Securely rotate access credentials',
                              onTap: () => _showUpdatePasswordDialog(context),
                              trailing: const Icon(LucideIcons.chevronRight, size: 16, color: AppColors.secondaryText),
                            ),
                            (w) => w.animate().fadeIn(duration: 450.ms, delay: 200.ms),
                          ),

                          // Notifications Section
                          _buildSectionHeader('NOTIFICATIONS & PREFERENCES'),
                          maybeAnim(
                            _buildCardTile(
                              icon: LucideIcons.messageSquare,
                              title: 'SMS Real-time Gateway',
                              subtitle: 'Receive accounting confirmations via SMS',
                              trailing: Switch(
                                value: _smsGateway,
                                onChanged: (val) {
                                  setState(() => _smsGateway = val);
                                  AppSnackbar.show(
                                    context,
                                    val ? "SMS confirmations activated." : "SMS confirmations deactivated.",
                                    type: SnackType.success,
                                  );
                                },
                                activeThumbColor: AppColors.primaryGreen,
                                activeTrackColor: AppColors.primaryGreen.withValues(alpha: 0.4),
                                inactiveThumbColor: const Color(0xFF6B7280),
                                inactiveTrackColor: const Color(0xFFE6EBEF),
                              ),
                            ),
                            (w) => w.animate().fadeIn(duration: 450.ms, delay: 250.ms),
                          ),

                          maybeAnim(
                            _buildCardTile(
                              icon: LucideIcons.mail,
                              title: 'Email Reports Sync',
                              subtitle: 'Receive monthly reconciliations dynamically',
                              trailing: Switch(
                                value: _emailSync,
                                onChanged: (val) {
                                  setState(() => _emailSync = val);
                                  AppSnackbar.show(
                                    context,
                                    val ? "Email reports sync activated." : "Email reports sync deactivated.",
                                    type: SnackType.success,
                                  );
                                },
                                activeThumbColor: AppColors.primaryGreen,
                                activeTrackColor: AppColors.primaryGreen.withValues(alpha: 0.4),
                                inactiveThumbColor: const Color(0xFF6B7280),
                                inactiveTrackColor: const Color(0xFFE6EBEF),
                              ),
                            ),
                            (w) => w.animate().fadeIn(duration: 450.ms, delay: 300.ms),
                          ),

                          maybeAnim(
                            _buildCardTile(
                              icon: LucideIcons.bell,
                              title: 'Direct Push Notifications',
                              subtitle: 'Instant alerts for invoice settlements',
                              trailing: Switch(
                                value: _pushNotifications,
                                onChanged: (val) {
                                  setState(() => _pushNotifications = val);
                                  AppSnackbar.show(
                                    context,
                                    val ? "Push notifications activated." : "Push notifications deactivated.",
                                    type: SnackType.success,
                                  );
                                },
                                activeThumbColor: AppColors.primaryGreen,
                                activeTrackColor: AppColors.primaryGreen.withValues(alpha: 0.4),
                                inactiveThumbColor: const Color(0xFF6B7280),
                                inactiveTrackColor: const Color(0xFFE6EBEF),
                              ),
                            ),
                            (w) => w.animate().fadeIn(duration: 450.ms, delay: 350.ms),
                          ),

                          // System & Support Section
                          _buildSectionHeader('SYSTEM & SUPPORT'),
                          maybeAnim(
                            _buildCardTile(
                              icon: LucideIcons.settings,
                              title: 'Settings',
                              subtitle: 'Manage configurations and app settings',
                              onTap: () {
                                ref.read(navigationProvider.notifier).setModuleAndRoute(AppModule.profile, AppRoute.settings);
                              },
                              trailing: const Icon(LucideIcons.chevronRight, size: 16, color: AppColors.secondaryText),
                            ),
                            (w) => w.animate().fadeIn(duration: 450.ms, delay: 400.ms),
                          ),

                          maybeAnim(
                            _buildCardTile(
                              icon: LucideIcons.helpCircle,
                              title: 'Help & Support',
                              subtitle: 'View FAQs and contact support',
                              onTap: () {
                                ref.read(navigationProvider.notifier).setModuleAndRoute(AppModule.profile, AppRoute.help);
                              },
                              trailing: const Icon(LucideIcons.chevronRight, size: 16, color: AppColors.secondaryText),
                            ),
                            (w) => w.animate().fadeIn(duration: 450.ms, delay: 450.ms),
                          ),

                          const SizedBox(height: 16),

                          // Dedicated Sign Out Action for Mobile UI
                          maybeAnim(_buildSignOutTile(context), (w) => w.animate().fadeIn(duration: 450.ms, delay: 475.ms)),

                          const SizedBox(height: 12),

                          // Terminate Secure Session Button
                          maybeAnim(_buildTerminateButton(context), (w) => w.animate().fadeIn(duration: 500.ms, delay: 500.ms)),
                        ],

                        const SizedBox(height: 24),

                        // Footer Version Label
                        maybeAnim(
                          Center(
                            child: Text(
                              context.l10n.profEnterpriseCoreFooter,
                              style: const TextStyle(
                                fontSize: 12,
                                color: AppColors.secondaryText,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          (w) => w.animate().fadeIn(duration: 500.ms, delay: 450.ms),
                        ),
                        SizedBox(height: isMobile ? 110 : 36),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMobileAccountMenu(BuildContext context, {bool isMobile = true}) {
    final l10n = context.l10n;
    final bottomPadding = MediaQuery.sizeOf(context).width < 1100 ? 110.0 : 32.0;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: AppColors.primaryGreen,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: AppColors.of(context).isDark
            ? AppColors.of(context).background
            : const Color(0xFFF6F8F7),
        body: SingleChildScrollView(
          child: Column(
            children: [
              _buildProfileHeader(isMobile),
              Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: isMobile ? double.infinity : 600),
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(
                      isMobile ? 16 : 24,
                      isMobile ? 18 : 24,
                      isMobile ? 16 : 24,
                      bottomPadding,
                    ),
                    child: Column(
                      children: [
                    _buildMobileMenuCard(
                      icon: LucideIcons.userCog,
                      iconBg: const Color(0xFFEEF2FF),
                      iconColor: const Color(0xFF2563EB),
                      title: l10n.profManageAccount,
                      titleColor: const Color(0xFF0F172A),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ManageAccountScreen(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 12),
                    _buildMobileMenuCard(
                      icon: LucideIcons.userPlus,
                      iconBg: const Color(0xFFEEF2FF),
                      iconColor: const Color(0xFF2563EB),
                      title: l10n.acctMenuAddAnother,
                      titleColor: const Color(0xFF0F172A),
                      onTap: _openAddAccountSignIn,
                    ),
                    const SizedBox(height: 12),
                    _buildMobileMenuCard(
                      icon: LucideIcons.logOut,
                      iconBg: const Color(0xFFFEF3C7),
                      iconColor: const Color(0xFFD97706),
                      title: l10n.profSignOutThisAccount,
                      titleColor: const Color(0xFFD97706),
                      onTap: () => _confirmSignOut(
                        context,
                        title: l10n.profSignOutThisAccount,
                        message: l10n.profSignOutThisConfirm,
                        confirmLabel: l10n.acctMenuSignOut,
                        successMessage: l10n.profSignedOutSuccess,
                        singleAccountOnly: true,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildMobileMenuCard(
                      icon: LucideIcons.power,
                      iconBg: const Color(0xFFFEE2E2),
                      iconColor: const Color(0xFFDC2626),
                      title: l10n.acctMenuSignOutAll,
                      titleColor: const Color(0xFFDC2626),
                      onTap: () => _confirmSignOut(
                        context,
                        title: l10n.profSignOutAllTitle,
                        message: l10n.profSignOutAllConfirm,
                        confirmLabel: l10n.profSignOutAllBtn,
                        successMessage: l10n.profSignedOutAllSuccess,
                      ),
                    ),
                        const SizedBox(height: 22),
                        Text(
                          l10n.profEnterpriseCoreFooter,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.secondaryText,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMobileMenuCard({
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    required String title,
    required Color titleColor,
    required VoidCallback onTap,
  }) {
    final theme = AppColors.of(context);
    return Material(
      color: theme.isDark ? theme.cardSurface : Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: theme.border),
          ),
          child: Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: theme.isDark
                      ? iconColor.withValues(alpha: 0.16)
                      : iconBg,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, size: 18, color: iconColor),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w600,
                    color: theme.isDark &&
                            titleColor == const Color(0xFF0F172A)
                        ? theme.primaryText
                        : titleColor,
                  ),
                ),
              ),
              Icon(
                LucideIcons.chevronRight,
                size: 18,
                color: theme.secondaryText,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _confirmSignOut(
    BuildContext context, {
    required String title,
    required String message,
    required String confirmLabel,
    required String successMessage,
    bool singleAccountOnly = false,
  }) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(ctx);
              if (singleAccountOnly) {
                final activeAccount = ref.read(activeAccountProvider);
                final target = activeAccount.email.trim().isNotEmpty
                    ? activeAccount.email.trim()
                    : activeAccount.id.trim();
                await ref.read(accountsProvider.notifier).signOutSingleAccount(
                      targetEmail: target,
                      ref: ref,
                      context: context,
                    );
                return;
              }
              try {
                await ref.read(authProvider.notifier).logout();
              } catch (_) {}
              await TokenService.clearAll();
              await TokenService.setExplicitlyLoggedOut(true);
              ref.read(accountsProvider.notifier).clear();
              ref.read(navigationProvider.notifier).resetToDashboard();
              if (context.mounted) {
                Navigator.of(context, rootNavigator: true).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                  (route) => false,
                );
                AppSnackbar.show(
                  context,
                  successMessage,
                  type: SnackType.success,
                );
              }
            },
            child: Text(
              confirmLabel,
              style: const TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════
  // MACOS SOFT UI BENTO HERO
  // ═══════════════════════════════════════════════════════════════
  Widget _buildMacOsProfileHero(bool isMobile) {
    final activeAccount = ref.watch(activeAccountProvider);
    final allAccounts = ref.watch(accountsProvider);
    final l10n = context.l10n;
    final currentUsername = activeAccount.name.isNotEmpty
        ? activeAccount.name
        : (activeAccount.email.isNotEmpty
            ? activeAccount.email.split('@').first
            : (_currentUsername.isNotEmpty
                ? _currentUsername
                : l10n.topNavUserFallback));
    final currentEmail = activeAccount.email.isNotEmpty
        ? activeAccount.email
        : (_currentEmail.isNotEmpty ? _currentEmail : l10n.profNotSignedIn);
    final List<AccountModel> displayAccounts = allAccounts.where((a) => a.id != 'loading').isNotEmpty
        ? allAccounts.where((a) => a.id != 'loading').toList()
        : [activeAccount];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MacOsSoftUiBentoHero(
          title: l10n.profIdentityAccessControl,
          mainValue: currentUsername,
          subtitle: currentEmail,
          badgeText: l10n.profSuperAdminUpper,
          badgeIcon: LucideIcons.shieldCheck,
          isMobile: isMobile,
          chips: [
            MacOsBentoHeroChip(
              label: l10n.profLinkedProfiles,
              value: l10n.profActiveCount(displayAccounts.length),
              icon: LucideIcons.users,
              accentColor: const Color(0xFF166534),
              onTap: () => setState(() => _isExpanded = !_isExpanded),
            ),
            MacOsBentoHeroChip(
              label: l10n.profSecurityTier,
              value: _biometricLogin
                  ? l10n.profBiometricEnforced
                  : l10n.profStandardAuth,
              icon: LucideIcons.keyRound,
              accentColor: const Color(0xFF2563EB),
            ),
            MacOsBentoHeroChip(
              label: l10n.profTerritoryNode,
              value: l10n.profIndiaNode,
              icon: LucideIcons.globe,
              accentColor: const Color(0xFFD97706),
            ),
          ],
          trailingAction: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              OutlinedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ManageAccountScreen(),
                    ),
                  );
                },
                icon: const Icon(LucideIcons.userCog, size: 13),
                label: Text(l10n.profManageAccount, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFF166534),
                  side: const BorderSide(color: Color(0xFFE2E8F0)),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
              OutlinedButton.icon(
                onPressed: () => setState(() => _isExpanded = !_isExpanded),
                icon: Icon(_isExpanded ? LucideIcons.chevronUp : LucideIcons.chevronDown, size: 13),
                label: Text(_isExpanded ? l10n.profHideProfiles : l10n.profSwitchProfile, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFF166534),
                  side: const BorderSide(color: Color(0xFFE2E8F0)),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
              ElevatedButton.icon(
                onPressed: _openAddAccountSignIn,
                icon: const Icon(LucideIcons.userPlus, size: 13),
                label: Text(l10n.profAddAccount, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF166534),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ],
          ),
        ),
        if (_isExpanded)
          Container(
            margin: EdgeInsets.fromLTRB(isMobile ? 14 : 24, 12, isMobile ? 14 : 24, 0),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.tableBorder),
              boxShadow: const [],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        l10n.profAvailableProfiles,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF0F172A)),
                      ),
                    ),
                    TextButton.icon(
                      onPressed: _openAddAccountSignIn,
                      icon: const Icon(LucideIcons.plus, size: 12),
                      label: Text(l10n.profNewProfile, style: const TextStyle(fontSize: 12)),
                      style: TextButton.styleFrom(foregroundColor: const Color(0xFF166534)),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ...displayAccounts.map((acc) {
                  final isSelected = acc.id == activeAccount.id || acc.email == activeAccount.email;
                  final accountName = acc.name.isNotEmpty
                      ? acc.name
                      : (acc.email.isNotEmpty ? acc.email.split('@').first : 'User');
                  final accountEmail = acc.email.isNotEmpty ? acc.email : 'user@bnxmail.com';

                  return InkWell(
                    onTap: () async {
                      setState(() {
                        _currentUsername = accountName;
                        _currentEmail = accountEmail;
                        _isExpanded = false;
                      });
                      await ref.read(accountsProvider.notifier).switchAccount(acc.id, ref);
                      if (context.mounted) {
                        AppSnackbar.show(
                          context,
                          "Switched to profile '$accountName'.",
                          type: SnackType.success,
                        );
                      }
                    },
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      decoration: BoxDecoration(
                        color: isSelected ? const Color(0xFFDCF2E4) : const Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isSelected ? const Color(0xFF166534).withValues(alpha: 0.35) : const Color(0xFFE2E8F0),
                        ),
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 15,
                            backgroundColor: isSelected ? const Color(0xFF166534) : const Color(0xFFE2E8F0),
                            child: Icon(
                              LucideIcons.user,
                              size: 15,
                              color: isSelected ? Colors.white : const Color(0xFF64748B),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  accountName,
                                  style: TextStyle(
                                    fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                                    fontSize: 13,
                                    color: isSelected ? const Color(0xFF166534) : const Color(0xFF0F172A),
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                ),
                                Text(
                                  accountEmail,
                                  style: const TextStyle(fontSize: 11, color: Color(0xFF64748B)),
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                ),
                              ],
                            ),
                          ),
                          if (isSelected)
                            const Icon(
                              LucideIcons.checkCircle2,
                              color: Color(0xFF166534),
                              size: 18,
                            ),
                        ],
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildProfileHeader(bool isMobile) {
    final activeAccount = ref.watch(activeAccountProvider);
    final effectiveAvatar =
        (activeAccount.avatarUrl != null &&
            activeAccount.avatarUrl!.isNotEmpty)
        ? activeAccount.avatarUrl
        : ((_profileAvatar != null && _profileAvatar!.isNotEmpty)
              ? _profileAvatar
              : null);
    final allAccounts = ref.watch(accountsProvider);
    final currentUsername = activeAccount.name.isNotEmpty
        ? activeAccount.name
        : (activeAccount.email.isNotEmpty
            ? activeAccount.email.split('@').first
            : (_currentUsername.isNotEmpty ? _currentUsername : 'User'));
    final currentEmail = activeAccount.email.isNotEmpty
        ? activeAccount.email
        : (_currentEmail.isNotEmpty ? _currentEmail : 'Not signed in');
    final List<AccountModel> displayAccounts = allAccounts.where((a) => a.id != 'loading').isNotEmpty
        ? allAccounts.where((a) => a.id != 'loading').toList()
        : [activeAccount];

    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(
        isMobile ? 16 : 24, 
        isMobile ? 12 : 16,
        isMobile ? 16 : 24, 
        isMobile ? 20 : 28
      ),
      decoration: BoxDecoration(
        color: AppColors.primaryGreen,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
        boxShadow: [
          BoxShadow(color: AppColors.heroShadowColor, blurRadius: 15, offset: const Offset(0, 8)),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: const BoxDecoration(color: Colors.white24, shape: BoxShape.circle),
            child: AvatarWidget(
              name: currentUsername,
              avatarUrl: effectiveAvatar,
              size: 64,
              fontSize: 24,
            ),
          ),
          const SizedBox(height: 12),
          InkWell(
            onTap: () => setState(() => _isExpanded = !_isExpanded),
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(
                    child: Text(
                      currentUsername,
                      style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ),
                  const SizedBox(width: 4),
                  AnimatedRotation(
                    turns: _isExpanded ? 0.5 : 0,
                    duration: const Duration(milliseconds: 250),
                    child: const Icon(LucideIcons.chevronDown, color: Colors.white, size: 18),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            currentEmail,
            style: const TextStyle(color: Colors.white70, fontSize: 12),
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
          ),
          
          // Inline expandable account switcher
          AnimatedCrossFade(
            duration: const Duration(milliseconds: 280),
            crossFadeState: _isExpanded
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            firstChild: const SizedBox.shrink(),
            secondChild: Column(
              children: [
                const SizedBox(height: 12),
                Divider(color: Colors.white.withValues(alpha: 0.2), height: 1),
                const SizedBox(height: 12),
                // Account list cards/rows
                ...displayAccounts.map((acc) {
                  final isSelected = acc.id == activeAccount.id || acc.email == activeAccount.email;
                  final accountName = acc.name.isNotEmpty
                      ? acc.name
                      : (acc.email.isNotEmpty ? acc.email.split('@').first : 'User');
                  final accountEmail = acc.email.isNotEmpty ? acc.email : 'user@bnxmail.com';

                  return GestureDetector(
                    onTap: () async {
                      setState(() {
                        _currentUsername = accountName;
                        _currentEmail = accountEmail;
                        _isExpanded = false;
                      });
                      await ref.read(accountsProvider.notifier).switchAccount(acc.id, ref);
                      if (context.mounted) {
                        AppSnackbar.show(
                          context,
                          "Switched to account '$accountName'.",
                          type: SnackType.success,
                        );
                      }
                    },
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? Colors.white.withValues(alpha: 0.20)
                            : Colors.white.withValues(alpha: 0.10),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: isSelected
                              ? Colors.white.withValues(alpha: 0.45)
                              : Colors.white.withValues(alpha: 0.12),
                        ),
                      ),
                      child: Row(
                        children: [
                          AvatarWidget(
                            name: accountName,
                            avatarUrl: acc.avatarUrl,
                            size: 32,
                            fontSize: 14,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  accountName,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                                    fontSize: 13,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                ),
                                Text(
                                  accountEmail,
                                  style: TextStyle(
                                    color: Colors.white.withValues(alpha: 0.65),
                                    fontSize: 11,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                ),
                              ],
                            ),
                          ),
                          if (isSelected)
                            const Icon(
                              LucideIcons.checkCircle2,
                              color: Colors.white,
                              size: 18,
                            ),
                        ],
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(LucideIcons.mapPin, size: 12, color: Colors.white),
                const SizedBox(width: 6),
                Text(
                  context.l10n.profLocationIndia,
                  style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCreatedOnCard() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.tableBorder),
        boxShadow: const [],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.primaryGreen.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              LucideIcons.calendar,
              color: AppColors.primaryGreen,
              size: 20,
            ),
          ),
          const SizedBox(width: 16),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Created On',
                style: TextStyle(
                  fontSize: 11,
                  color: AppColors.secondaryText,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 4),
              Text(
                '2026-07-11',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkText,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 24, bottom: 12, left: 4),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          color: AppColors.secondaryText,
          letterSpacing: 1.1,
        ),
      ),
    );
  }

  Widget _buildCardTile({
    required IconData icon,
    required String title,
    required String subtitle,
    Widget? trailing,
    VoidCallback? onTap,
    bool isComingSoon = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.tableBorder),
        boxShadow: const [],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.primaryGreen.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    icon,
                    color: isComingSoon 
                        ? AppColors.primaryGreen.withValues(alpha: 0.5) 
                        : AppColors.primaryGreen,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: isComingSoon 
                              ? AppColors.darkText.withValues(alpha: 0.6) 
                              : AppColors.darkText,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 11,
                          color: isComingSoon 
                              ? AppColors.secondaryText.withValues(alpha: 0.6) 
                              : AppColors.secondaryText,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                ?trailing,
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSignOutTile(BuildContext context) {
    final l10n = context.l10n;
    return _buildCardTile(
      icon: LucideIcons.logOut,
      title: l10n.acctMenuSignOut,
      subtitle: l10n.profSignOutSessionSub,
      onTap: () {
        showDialog(
          context: context,
          builder: (ctx) => AlertDialog(
            title: Text(l10n.acctMenuSignOut),
            content: Text(l10n.profSignOutThisConfirm),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: Text(l10n.actionCancel),
              ),
              TextButton(
                onPressed: () async {
                  Navigator.pop(ctx);
                  final activeAccount = ref.read(activeAccountProvider);
                  final target = activeAccount.email.trim().isNotEmpty
                      ? activeAccount.email.trim()
                      : activeAccount.id.trim();
                  await ref.read(accountsProvider.notifier).signOutSingleAccount(
                        targetEmail: target,
                        ref: ref,
                        context: context,
                      );
                },
                child: Text(l10n.acctMenuSignOut, style: const TextStyle(color: Colors.red)),
              ),
            ],
          ),
        );
      },
      trailing: const Icon(LucideIcons.chevronRight, size: 16, color: AppColors.secondaryText),
    );
  }

  Widget _buildTerminateButton(BuildContext context) {
    final l10n = context.l10n;
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton.icon(
        onPressed: () {
          showDialog(
            context: context,
            builder: (ctx) => AlertDialog(
              title: Text(l10n.profTerminateSessionTitle),
              content: Text(l10n.profTerminateSessionBody),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: Text(l10n.actionCancel),
                ),
                TextButton(
                  onPressed: () async {
                    Navigator.pop(ctx);
                    try {
                      await ref.read(authProvider.notifier).logout();
                    } catch (_) {}
                    ref.read(accountsProvider.notifier).clear();
                    ref.read(navigationProvider.notifier).resetToDashboard();
                    if (context.mounted) {
                      Navigator.of(context, rootNavigator: true).pushAndRemoveUntil(
                        MaterialPageRoute(builder: (_) => const LoginScreen()),
                        (route) => false,
                      );
                      AppSnackbar.show(
                        context,
                        l10n.profSignedOutSuccess,
                        type: SnackType.success,
                      );
                    }
                  },
                  child: Text(l10n.profTerminateBtn, style: const TextStyle(color: Colors.red)),
                ),
              ],
            ),
          );
        },
        icon: const Icon(LucideIcons.logOut, size: 18),
        label: Text(
          l10n.profTerminateSecureSession,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFFF5252),
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
    );
  }

  void _showUpdatePasswordDialog(BuildContext context) {
    final l10n = context.l10n;
    final oldPasswordController = TextEditingController();
    final newPasswordController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.profUpdateCorpPassword),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: oldPasswordController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: l10n.profCurrentPassword,
                hintText: l10n.profEnterCurrentPassword,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: newPasswordController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: l10n.profNewPassword,
                hintText: l10n.profEnterNewPassword,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.actionCancel),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              AppSnackbar.show(
                context,
                l10n.profUpdateCorpPassword,
                type: SnackType.success,
              );
            },
            child: Text(l10n.profUpdateBtn),
          ),
        ],
      ),
    );
  }
}

