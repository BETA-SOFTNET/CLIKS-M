import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../notifiers/login_notifier.dart';
import '../notifiers/auth_notifier.dart';
import '../../../core/navigation/navigation_provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/account_provider.dart';
import '../../../data/repositories/user_repository.dart';
import '../../navigation/shell_layout.dart';
import 'business_onboarding_screen.dart';
import 'forgot_password_screen.dart';
import 'register_account_type_screen.dart';
import 'two_factor_login_screen.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen>
    with TickerProviderStateMixin {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _loginNotifier = LoginNotifier();
  bool _staySignedIn = false;
  bool _obscurePassword = true;

  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _logoSlideAnimation;
  late Animation<Offset> _cardSlideAnimation;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _slideController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeIn,
    );

    _logoSlideAnimation =
        Tween<Offset>(begin: const Offset(0, -0.5), end: Offset.zero).animate(
          CurvedAnimation(parent: _slideController, curve: Curves.easeOutBack),
        );

    _cardSlideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.2), end: Offset.zero).animate(
          CurvedAnimation(parent: _slideController, curve: Curves.easeOutQuart),
        );

    _fadeController.forward();
    _slideController.forward();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _loginNotifier.dispose();
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  Future<void> _completePostLogin(String inputEmail) async {
    final newEmail = inputEmail.trim().toLowerCase();
    // Instantly set logged in state and reset navigation to Dashboard
    await ref.read(authProvider.notifier).login();
    ref.read(navigationProvider.notifier).resetToDashboard();

    // Load mailboxes in parallel
    ref.read(accountsProvider.notifier).loadMailboxes();

    // CRITICAL: Onboarding applies ONLY to BUSINESS accounts, and ONLY ONCE!
    // Once details have been entered for this specific business account, never enter again!
    final profile = await UserRepository.getProfile(email: newEmail);
    final effectiveEmail = (profile?.email.isNotEmpty == true)
        ? profile!.email.trim().toLowerCase()
        : newEmail;
    final isBusiness =
        (profile?.accountType?.toUpperCase() == 'BUSINESS');

    if (isBusiness) {
      final alreadyOnboarded =
          await UserRepository.isBusinessAccountOnboarded(effectiveEmail) ||
          await UserRepository.isBusinessAccountOnboarded(newEmail);

      if (!alreadyOnboarded && mounted) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (_) => BusinessOnboardingScreen(
              initialData: {'email': effectiveEmail},
            ),
          ),
          (route) => false,
        );
        return;
      }
    }

    if (mounted) {
      ref.read(navigationProvider.notifier).resetToDashboard();
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const ShellLayout()),
        (route) => false,
      );
    }
  }

  void _handleSignIn() async {
    final success = await _loginNotifier.signIn(
      _emailController.text.trim(),
      _passwordController.text,
    );

    if (success && mounted) {
      await _completePostLogin(_emailController.text);
    } else if (mounted && _loginNotifier.value.twoFactorTempToken != null) {
      final tempToken = _loginNotifier.value.twoFactorTempToken!;
      final twoFactorEmail =
          _loginNotifier.value.twoFactorEmail ?? _emailController.text.trim();
      final verified = await Navigator.of(context).push<bool>(
        MaterialPageRoute(
          builder: (_) => TwoFactorLoginScreen(
            tempToken: tempToken,
            email: twoFactorEmail,
          ),
        ),
      );
      if (verified == true && mounted) {
        await _completePostLogin(twoFactorEmail);
      }
    } else if (mounted && _loginNotifier.value.generalError != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_loginNotifier.value.generalError!),
          backgroundColor: Colors.redAccent,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return _buildDesktopLogin(context);
  }

  Widget _buildDesktopLogin(BuildContext context) {
    final isMobile = MediaQuery.sizeOf(context).width < 600;
    final theme = AppColors.of(context);
    return Scaffold(
      backgroundColor: theme.isDark
          ? theme.background
          : const Color(0xFFEFF3F8),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: theme.isDark
              ? LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [theme.background, theme.cardSurface],
                )
              : const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFFF1F5FE), Color(0xFFF8FAFF)],
                ),
        ),
        child: Center(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 16 : 24,
              vertical: 32,
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 430),
            child: Container(
              decoration: BoxDecoration(
                color: theme.isDark ? theme.cardSurface : Colors.white,
                borderRadius: BorderRadius.circular(28),
                border: Border.all(
                  color: theme.isDark
                      ? theme.border
                      : const Color(0xFFE2E8F0).withValues(alpha: 0.8),
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF0F172A).withValues(alpha: 0.08),
                    blurRadius: 36,
                    offset: const Offset(0, 16),
                    spreadRadius: -4,
                  ),
                  BoxShadow(
                    color: const Color(0xFF0F172A).withValues(alpha: 0.03),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              padding: EdgeInsets.fromLTRB(
                isMobile ? 24 : 40,
                isMobile ? 34 : 42,
                isMobile ? 24 : 40,
                isMobile ? 28 : 36,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Logo
                  Image.asset(
                    'assets/beta_logo.png',
                    height: 54,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) => const Icon(
                      Icons.shield_rounded,
                      size: 54,
                      color: Color(0xFF0B469B),
                    ),
                  ),
                  const SizedBox(height: 18),

                  // Title
                  Text(
                    'Sign in to B2Auth',
                    style: GoogleFonts.inter(
                      fontSize: 25,
                      fontWeight: FontWeight.w700,
                      color: theme.primaryText,
                      letterSpacing: -0.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),

                  // Subtitle
                  Text(
                    'Use your BETA Account',
                    style: GoogleFonts.inter(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w400,
                      color: theme.secondaryText,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  // Form
                  ValueListenableBuilder<LoginState>(
                    valueListenable: _loginNotifier,
                    builder: (context, state, child) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (state.generalError != null) ...[
                            const SizedBox(height: 16),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFEF2F2),
                                borderRadius: BorderRadius.circular(8),
                                border:
                                    Border.all(color: const Color(0xFFFCA5A5)),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.error_outline_rounded,
                                    size: 16,
                                    color: Color(0xFFDC2626),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      state.generalError!,
                                      style: GoogleFonts.inter(
                                        fontSize: 12,
                                        color: const Color(0xFFB91C1C),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                          const SizedBox(height: 24),
                          Text(
                            'Email:',
                            style: GoogleFonts.inter(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF1E293B),
                            ),
                          ),
                          const SizedBox(height: 8),
                          TextField(
                            controller: _emailController,
                            keyboardType: TextInputType.emailAddress,
                            autofillHints: const [AutofillHints.email],
                            style: GoogleFonts.inter(
                              fontSize: 13.5,
                              color: const Color(0xFF0F172A),
                            ),
                            decoration: InputDecoration(
                              isDense: true,
                              filled: true,
                              fillColor: Colors.white,
                              hintText: 'Enter email address',
                              hintStyle: GoogleFonts.inter(
                                fontSize: 13.5,
                                color: const Color(0xFF94A3B8),
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 14,
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(
                                  color: state.emailError != null
                                      ? Colors.redAccent
                                      : const Color(0xFFE2E8F0),
                                  width: 1.2,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(
                                  color: state.emailError != null
                                      ? Colors.redAccent
                                      : const Color(0xFF14532D),
                                  width: 1.6,
                                ),
                              ),
                            ),
                            onSubmitted: (_) => _handleSignIn(),
                          ),
                          if (state.emailError != null) ...[
                            const SizedBox(height: 4),
                            Padding(
                              padding: const EdgeInsets.only(left: 2),
                              child: Text(
                                state.emailError!,
                                style: GoogleFonts.inter(
                                  color: Colors.redAccent,
                                  fontSize: 11.5,
                                ),
                              ),
                            ),
                          ],
                          const SizedBox(height: 18),
                          Text(
                            'Password:',
                            style: GoogleFonts.inter(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF1E293B),
                            ),
                          ),
                          const SizedBox(height: 8),
                          TextField(
                            controller: _passwordController,
                            obscureText: _obscurePassword,
                            autofillHints: const [AutofillHints.password],
                            style: GoogleFonts.inter(
                              fontSize: 13.5,
                              color: const Color(0xFF0F172A),
                            ),
                            decoration: InputDecoration(
                              isDense: true,
                              filled: true,
                              fillColor: Colors.white,
                              hintText: 'Enter password',
                              hintStyle: GoogleFonts.inter(
                                fontSize: 13.5,
                                color: const Color(0xFF94A3B8),
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 14,
                              ),
                              suffixIcon: IconButton(
                                onPressed: () => setState(
                                  () => _obscurePassword = !_obscurePassword,
                                ),
                                icon: Icon(
                                  _obscurePassword
                                      ? Icons.visibility_off_outlined
                                      : Icons.visibility_outlined,
                                  size: 19,
                                  color: const Color(0xFF64748B),
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(
                                  color: state.passwordError != null
                                      ? Colors.redAccent
                                      : const Color(0xFFE2E8F0),
                                  width: 1.2,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(
                                  color: state.passwordError != null
                                      ? Colors.redAccent
                                      : const Color(0xFF14532D),
                                  width: 1.6,
                                ),
                              ),
                            ),
                            onSubmitted: (_) => _handleSignIn(),
                          ),
                          if (state.passwordError != null) ...[
                            const SizedBox(height: 4),
                            Padding(
                              padding: const EdgeInsets.only(left: 2),
                              child: Text(
                                state.passwordError!,
                                style: GoogleFonts.inter(
                                  color: Colors.redAccent,
                                  fontSize: 11.5,
                                ),
                              ),
                            ),
                          ],
                          const SizedBox(height: 18),
                          SizedBox(
                            width: double.infinity,
                            child: Wrap(
                              alignment: WrapAlignment.spaceBetween,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                MouseRegion(
                                  cursor: SystemMouseCursors.click,
                                  child: GestureDetector(
                                    behavior: HitTestBehavior.opaque,
                                    onTap: () => setState(
                                        () => _staySignedIn = !_staySignedIn),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Container(
                                          width: 17,
                                          height: 17,
                                          decoration: BoxDecoration(
                                            color: _staySignedIn
                                                ? const Color(0xFF4F46E5)
                                                : Colors.white,
                                            borderRadius:
                                                BorderRadius.circular(4.5),
                                            border: Border.all(
                                              color: _staySignedIn
                                                  ? const Color(0xFF4F46E5)
                                                  : const Color(0xFFCBD5E1),
                                              width: 1.4,
                                            ),
                                          ),
                                          child: _staySignedIn
                                              ? const Icon(
                                                  Icons.check,
                                                  size: 12,
                                                  color: Colors.white,
                                                )
                                              : null,
                                        ),
                                        const SizedBox(width: 8),
                                        Text(
                                          'Stay signed in',
                                          style: GoogleFonts.inter(
                                            fontSize: 12.5,
                                            fontWeight: FontWeight.w500,
                                            color: const Color(0xFF475569),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                MouseRegion(
                                  cursor: SystemMouseCursors.click,
                                  child: GestureDetector(
                                    behavior: HitTestBehavior.opaque,
                                    onTap: () async {
                                      final resetDone =
                                          await Navigator.of(context).push<bool>(
                                        MaterialPageRoute(
                                          builder: (_) => ForgotPasswordScreen(
                                            initialIdentifier:
                                                _emailController.text.trim(),
                                          ),
                                        ),
                                      );
                                      if (resetDone == true && context.mounted) {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                            content: Text(
                                              'Password reset successfully. Please sign in.',
                                            ),
                                            backgroundColor: Color(0xFF16A34A),
                                          ),
                                        );
                                      }
                                    },
                                    child: Text(
                                      'Forgot password?',
                                      style: GoogleFonts.inter(
                                        fontSize: 12.5,
                                        fontWeight: FontWeight.w600,
                                        color: const Color(0xFF4F46E5),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 22),
                          SizedBox(
                            width: double.infinity,
                            height: 48,
                            child: ElevatedButton(
                              onPressed: state.isLoading ? null : _handleSignIn,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF4F46E5),
                                foregroundColor: Colors.white,
                                disabledBackgroundColor:
                                    const Color(0xFFA5B4FC),
                                elevation: 0,
                                shadowColor: Colors.transparent,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: state.isLoading
                                  ? const SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        valueColor:
                                            AlwaysStoppedAnimation<Color>(
                                                Colors.white),
                                      ),
                                    )
                                  : Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          'Sign In',
                                          style: GoogleFonts.inter(
                                            fontSize: 14.5,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.white,
                                          ),
                                        ),
                                        const SizedBox(width: 6),
                                        const Icon(
                                          Icons.arrow_forward_rounded,
                                          size: 16,
                                          color: Colors.white,
                                        ),
                                      ],
                                    ),
                            ),
                          ),
                          const SizedBox(height: 22),
                          const Divider(height: 1, color: Color(0xFFF1F5F9)),
                          const SizedBox(height: 18),
                          SizedBox(
                            width: double.infinity,
                            child: Wrap(
                              alignment: WrapAlignment.center,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              spacing: 4,
                              runSpacing: 4,
                              children: [
                                Text(
                                  "Don't have an account? ",
                                  style: GoogleFonts.inter(
                                    fontSize: 12.5,
                                    color: const Color(0xFF64748B),
                                  ),
                                ),
                                MouseRegion(
                                  cursor: SystemMouseCursors.click,
                                  child: GestureDetector(
                                    behavior: HitTestBehavior.opaque,
                                    onTap: () {
                                      Navigator.of(context).push(
                                        MaterialPageRoute(
                                          builder: (_) =>
                                              const RegisterAccountTypeScreen(),
                                        ),
                                      );
                                    },
                                    child: Text(
                                      'Create one for free',
                                      style: GoogleFonts.inter(
                                        fontSize: 12.5,
                                        fontWeight: FontWeight.w600,
                                        color: const Color(0xFF4F46E5),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
    );
  }
}
