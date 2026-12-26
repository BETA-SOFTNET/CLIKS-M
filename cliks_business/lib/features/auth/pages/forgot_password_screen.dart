import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/network/api_exception.dart';
import '../../../data/repositories/auth_repository.dart';

enum _ForgotStep { findAccount, chooseMethod, verifyOtp, newPassword }

class ForgotPasswordScreen extends StatefulWidget {
  final String initialIdentifier;

  const ForgotPasswordScreen({super.key, this.initialIdentifier = ''});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  static const Color _accentIndigo = Color(0xFF4F46E5);
  static const Color _darkText = Color(0xFF0F172A);
  static const Color _mutedText = Color(0xFF64748B);

  final _identifierController = TextEditingController();
  final _otpController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  _ForgotStep _step = _ForgotStep.findAccount;
  ForgotPasswordOptions? _options;
  String _selectedMethod = 'email';
  String? _resetToken;
  bool _isLoading = false;
  String? _errorMessage;
  bool _obscureNew = true;
  bool _obscureConfirm = true;

  Timer? _resendTimer;
  int _resendSeconds = 0;

  @override
  void initState() {
    super.initState();
    if (widget.initialIdentifier.isNotEmpty) {
      _identifierController.text = widget.initialIdentifier;
    }
  }

  @override
  void dispose() {
    _resendTimer?.cancel();
    _identifierController.dispose();
    _otpController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _startResendCountdown() {
    _resendTimer?.cancel();
    setState(() => _resendSeconds = 60);
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_resendSeconds <= 1) {
        timer.cancel();
        setState(() => _resendSeconds = 0);
      } else {
        setState(() => _resendSeconds--);
      }
    });
  }

  String _errMessage(Object e, String fallback) =>
      e is ApiException ? e.message : fallback;

  Future<void> _findAccount() async {
    final identifier = _identifierController.text.trim();
    if (identifier.isEmpty) {
      setState(() => _errorMessage = 'Please enter your email or username.');
      return;
    }
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });
    try {
      final opts = await AuthRepository.getForgotPasswordOptions(identifier);
      if (!mounted) return;
      if (opts.maskedEmail == null && opts.maskedPhone == null) {
        setState(() {
          _isLoading = false;
          _errorMessage = 'No recovery options found for this account.';
        });
        return;
      }
      setState(() {
        _options = opts;
        _selectedMethod = opts.maskedEmail != null ? 'email' : 'phone';
        _step = _ForgotStep.chooseMethod;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorMessage = _errMessage(e, 'Unable to find account.');
      });
    }
  }

  Future<void> _sendOtp(String method) async {
    final identifier = _options?.identifier ?? _identifierController.text.trim();
    setState(() {
      _selectedMethod = method;
      _isLoading = true;
      _errorMessage = null;
    });
    try {
      final msg = await AuthRepository.sendForgotPasswordOtp(
        identifier: identifier,
        method: method,
      );
      if (!mounted) return;
      _otpController.clear();
      _startResendCountdown();
      setState(() {
        _step = _ForgotStep.verifyOtp;
        _isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(msg),
          backgroundColor: const Color(0xFF16A34A),
          behavior: SnackBarBehavior.floating,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorMessage = _errMessage(e, 'Failed to send verification code.');
      });
    }
  }

  Future<void> _verifyOtp() async {
    final otp = _otpController.text.trim();
    if (otp.length < 4) {
      setState(() => _errorMessage = 'Enter the verification code.');
      return;
    }
    final identifier = _options?.identifier ?? _identifierController.text.trim();
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });
    try {
      final token = await AuthRepository.verifyForgotPasswordOtp(
        identifier: identifier,
        method: _selectedMethod,
        otp: otp,
      );
      if (!mounted) return;
      setState(() {
        _resetToken = token;
        _step = _ForgotStep.newPassword;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorMessage = _errMessage(e, 'Invalid or expired verification code.');
      });
    }
  }

  Future<void> _resetPassword() async {
    final newPass = _newPasswordController.text;
    final confirmPass = _confirmPasswordController.text;
    if (newPass.length < 6) {
      setState(() => _errorMessage = 'Password must be at least 6 characters.');
      return;
    }
    if (newPass != confirmPass) {
      setState(() => _errorMessage = 'Passwords do not match.');
      return;
    }
    final identifier = _options?.identifier ?? _identifierController.text.trim();
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });
    try {
      await AuthRepository.resetPassword(
        identifier: identifier,
        method: _selectedMethod,
        otp: _otpController.text.trim(),
        newPassword: newPass,
        resetToken: _resetToken,
      );
      if (!mounted) return;
      Navigator.of(context).pop(true);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorMessage = _errMessage(e, 'Failed to reset password.');
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.sizeOf(context).width < 600;
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFF1F5FE), Color(0xFFF8FAFF)],
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 16 : 24,
              vertical: 28,
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Container(
                padding: EdgeInsets.fromLTRB(
                  isMobile ? 24 : 36,
                  34,
                  isMobile ? 24 : 36,
                  28,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(
                    color: const Color(0xFFE2E8F0).withValues(alpha: 0.8),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: _darkText.withValues(alpha: 0.08),
                      blurRadius: 36,
                      offset: const Offset(0, 16),
                      spreadRadius: -4,
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      'assets/beta_logo.png',
                      height: 48,
                      fit: BoxFit.contain,
                      errorBuilder: (_, _, _) => const Icon(
                        Icons.shield_rounded,
                        size: 48,
                        color: Color(0xFF0B469B),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Reset Password',
                      style: GoogleFonts.inter(
                        fontSize: 23,
                        fontWeight: FontWeight.w700,
                        color: _darkText,
                        letterSpacing: -0.4,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      _subtitleText(),
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        color: _mutedText,
                      ),
                    ),
                    if (_errorMessage != null) ...[
                      const SizedBox(height: 14),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 9,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFEF2F2),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: const Color(0xFFFCA5A5)),
                        ),
                        child: Text(
                          _errorMessage!,
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            color: const Color(0xFFB91C1C),
                          ),
                        ),
                      ),
                    ],
                    const SizedBox(height: 22),
                    _buildStepContent(),
                    const SizedBox(height: 22),
                    const Divider(height: 1, color: Color(0xFFF1F5F9)),
                    const SizedBox(height: 14),
                    TextButton.icon(
                      onPressed: _isLoading
                          ? null
                          : () => Navigator.of(context).pop(false),
                      icon: const Icon(Icons.arrow_back_rounded, size: 15),
                      label: Text(
                        'Back to Login',
                        style: GoogleFonts.inter(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      style: TextButton.styleFrom(foregroundColor: _mutedText),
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

  String _subtitleText() {
    switch (_step) {
      case _ForgotStep.findAccount:
        return 'Enter your details to find your account.';
      case _ForgotStep.chooseMethod:
        return 'Choose how you want to receive your code.';
      case _ForgotStep.verifyOtp:
        return _selectedMethod == 'phone'
            ? 'Check your phone for the verification code.'
            : 'Check your inbox for the verification code.';
      case _ForgotStep.newPassword:
        return 'Create a new password for your account.';
    }
  }

  Widget _buildStepContent() {
    switch (_step) {
      case _ForgotStep.findAccount:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Email or Username',
              style: GoogleFonts.inter(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF1E293B),
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _identifierController,
              enabled: !_isLoading,
              keyboardType: TextInputType.emailAddress,
              decoration: _fieldDecoration('Enter your email or username'),
              onSubmitted: (_) => _findAccount(),
            ),
            const SizedBox(height: 18),
            _primaryActionButton('Find Account', _findAccount),
          ],
        );

      case _ForgotStep.chooseMethod:
        final opts = _options;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Select a method to receive your verification code:',
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(fontSize: 12.5, color: _mutedText),
            ),
            const SizedBox(height: 14),
            if (opts?.maskedEmail != null) ...[
              _methodTile(
                icon: Icons.email_outlined,
                title: 'Email',
                subtitle: opts!.maskedEmail!,
                selected: _selectedMethod == 'email',
                onTap: () => _sendOtp('email'),
              ),
              const SizedBox(height: 10),
            ],
            if (opts?.maskedPhone != null)
              _methodTile(
                icon: Icons.phone_outlined,
                title: 'Phone',
                subtitle: opts!.maskedPhone!,
                selected: _selectedMethod == 'phone',
                onTap: () => _sendOtp('phone'),
              ),
          ],
        );

      case _ForgotStep.verifyOtp:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                style: GoogleFonts.inter(fontSize: 12.5, color: _mutedText),
                children: [
                  const TextSpan(text: "We've sent a code to your "),
                  TextSpan(
                    text: _selectedMethod == 'phone' ? 'Phone' : 'Email',
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: _darkText,
                    ),
                  ),
                  const TextSpan(text: '.'),
                ],
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _otpController,
              enabled: !_isLoading,
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              maxLength: 6,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              style: GoogleFonts.robotoMono(
                fontSize: 22,
                fontWeight: FontWeight.w600,
                letterSpacing: 6,
                color: _darkText,
              ),
              decoration: InputDecoration(
                counterText: '',
                hintText: '000000',
                hintStyle: GoogleFonts.robotoMono(
                  fontSize: 22,
                  letterSpacing: 6,
                  color: const Color(0xFF94A3B8),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: _accentIndigo, width: 1.4),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: _accentIndigo, width: 1.8),
                ),
              ),
              onSubmitted: (_) => _verifyOtp(),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Didn't receive the code? ",
                  style: GoogleFonts.inter(fontSize: 12, color: _mutedText),
                ),
                if (_resendSeconds > 0)
                  Text(
                    'Resend in ${_resendSeconds}s',
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: _accentIndigo,
                    ),
                  )
                else
                  GestureDetector(
                    onTap: _isLoading ? null : () => _sendOtp(_selectedMethod),
                    child: Text(
                      'Resend Code',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: _accentIndigo,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 18),
            _primaryActionButton('Verify Code', _verifyOtp),
            const SizedBox(height: 10),
            TextButton(
              onPressed: _isLoading
                  ? null
                  : () => setState(() {
                        _errorMessage = null;
                        _step = _ForgotStep.chooseMethod;
                      }),
              child: Text(
                'Change Method',
                style: GoogleFonts.inter(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: _accentIndigo,
                ),
              ),
            ),
          ],
        );

      case _ForgotStep.newPassword:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'New Password',
              style: GoogleFonts.inter(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF1E293B),
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _newPasswordController,
              enabled: !_isLoading,
              obscureText: _obscureNew,
              decoration: _fieldDecoration('Enter new password').copyWith(
                suffixIcon: IconButton(
                  onPressed: () => setState(() => _obscureNew = !_obscureNew),
                  icon: Icon(
                    _obscureNew
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                    size: 18,
                    color: _mutedText,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Text(
              'Confirm Password',
              style: GoogleFonts.inter(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF1E293B),
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _confirmPasswordController,
              enabled: !_isLoading,
              obscureText: _obscureConfirm,
              decoration: _fieldDecoration('Confirm new password').copyWith(
                suffixIcon: IconButton(
                  onPressed: () =>
                      setState(() => _obscureConfirm = !_obscureConfirm),
                  icon: Icon(
                    _obscureConfirm
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                    size: 18,
                    color: _mutedText,
                  ),
                ),
              ),
              onSubmitted: (_) => _resetPassword(),
            ),
            const SizedBox(height: 18),
            _primaryActionButton('Reset Password', _resetPassword),
          ],
        );
    }
  }

  Widget _methodTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: _isLoading ? null : onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFEEF2FF) : const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected
                ? _accentIndigo.withValues(alpha: 0.35)
                : const Color(0xFFE2E8F0),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: selected
                    ? _accentIndigo.withValues(alpha: 0.14)
                    : const Color(0xFFE0E7FF),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 18, color: _accentIndigo),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.inter(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: _darkText,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: GoogleFonts.inter(fontSize: 12, color: _mutedText),
                  ),
                ],
              ),
            ),
            Text(
              'Send Code →',
              style: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: _accentIndigo,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _primaryActionButton(String label, VoidCallback onPressed) {
    return SizedBox(
      width: double.infinity,
      height: 46,
      child: ElevatedButton(
        onPressed: _isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: _accentIndigo,
          foregroundColor: Colors.white,
          disabledBackgroundColor: const Color(0xFFA5B4FC),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: _isLoading
            ? const SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    label,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 6),
                  const Icon(Icons.arrow_forward_rounded, size: 16),
                ],
              ),
      ),
    );
  }

  InputDecoration _fieldDecoration(String hint) {
    return InputDecoration(
      isDense: true,
      filled: true,
      fillColor: Colors.white,
      hintText: hint,
      hintStyle: GoogleFonts.inter(
        fontSize: 13.5,
        color: const Color(0xFF94A3B8),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFE2E8F0), width: 1.2),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFF14532D), width: 1.6),
      ),
    );
  }
}
