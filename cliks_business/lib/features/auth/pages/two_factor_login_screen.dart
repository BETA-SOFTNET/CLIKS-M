import 'package:flutter/material.dart';
import '../../../core/network/api_exception.dart';
import '../../../data/repositories/auth_repository.dart';

enum _TwoFactorMode { authenticator, recoveryCode, emailOtp }

class TwoFactorLoginScreen extends StatefulWidget {
  final String tempToken;
  final String email;

  const TwoFactorLoginScreen({
    super.key,
    required this.tempToken,
    required this.email,
  });

  @override
  State<TwoFactorLoginScreen> createState() => _TwoFactorLoginScreenState();
}

class _TwoFactorLoginScreenState extends State<TwoFactorLoginScreen> {
  final TextEditingController _codeController = TextEditingController();
  _TwoFactorMode _mode = _TwoFactorMode.authenticator;
  bool _isSubmitting = false;
  bool _isSendingEmailOtp = false;
  String? _errorMessage;

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  String get _subtitle {
    switch (_mode) {
      case _TwoFactorMode.authenticator:
        return 'Enter the 6-digit code from your authenticator app.';
      case _TwoFactorMode.recoveryCode:
        return 'Enter one of your backup recovery codes (e.g. XXXX-XXXX).';
      case _TwoFactorMode.emailOtp:
        return 'Enter the 6-digit recovery OTP sent to your email.';
    }
  }

  String get _fieldLabel {
    switch (_mode) {
      case _TwoFactorMode.authenticator:
        return 'Enter the 6-digit code from your Authenticator App';
      case _TwoFactorMode.recoveryCode:
        return 'Enter your backup recovery code';
      case _TwoFactorMode.emailOtp:
        return 'Enter the 6-digit OTP sent to your email';
    }
  }

  Future<void> _verifyCode() async {
    final code = _codeController.text.trim();
    if (code.isEmpty) {
      setState(() => _errorMessage = 'Verification code is required');
      return;
    }

    setState(() {
      _isSubmitting = true;
      _errorMessage = null;
    });

    try {
      if (_mode == _TwoFactorMode.emailOtp) {
        await AuthRepository.verify2faRecoveryOtp(
          tempToken: widget.tempToken,
          otp: code,
          fallbackEmail: widget.email,
        );
      } else {
        await AuthRepository.verifyLogin2fa(
          tempToken: widget.tempToken,
          code: code,
          fallbackEmail: widget.email,
        );
      }
      if (!mounted) return;
      Navigator.of(context).pop(true);
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _errorMessage = e.message;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _errorMessage = 'Verification failed. Please try again.';
      });
    }
  }

  Future<void> _sendEmailRecoveryOtp() async {
    if (_isSendingEmailOtp || _isSubmitting) return;
    setState(() {
      _isSendingEmailOtp = true;
      _errorMessage = null;
    });

    try {
      await AuthRepository.send2faRecoveryOtp(tempToken: widget.tempToken);
      if (!mounted) return;
      setState(() {
        _isSendingEmailOtp = false;
        _mode = _TwoFactorMode.emailOtp;
        _codeController.clear();
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Recovery code sent to your email'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _isSendingEmailOtp = false;
        _errorMessage = e.message;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isSendingEmailOtp = false;
        _errorMessage = 'Failed to send recovery code. Please try again.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasInput = _codeController.text.trim().isNotEmpty;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFF3F4FF), Color(0xFFEEF2FF), Color(0xFFF8FAFC)],
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Container(
                padding: const EdgeInsets.fromLTRB(28, 32, 28, 28),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF1E293B).withValues(alpha: 0.08),
                      blurRadius: 28,
                      offset: const Offset(0, 12),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: Container(
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                          color: const Color(0xFFEEF2FF),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(
                          Icons.verified_user_outlined,
                          size: 28,
                          color: Color(0xFF3B5BDB),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      'Two-Factor\nAuthentication',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF0F172A),
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      _subtitle,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF64748B),
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 22),
                    Text(
                      _fieldLabel,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1E293B),
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _codeController,
                      autofocus: true,
                      textAlign: TextAlign.center,
                      keyboardType: _mode == _TwoFactorMode.recoveryCode
                          ? TextInputType.text
                          : TextInputType.number,
                      maxLength: _mode == _TwoFactorMode.recoveryCode ? 16 : 6,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 4,
                        color: Color(0xFF0F172A),
                      ),
                      decoration: InputDecoration(
                        counterText: '',
                        hintText: _mode == _TwoFactorMode.recoveryCode
                            ? 'XXXX-XXXX'
                            : '000000',
                        hintStyle: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 4,
                          color: Color(0xFF94A3B8),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: Color(0xFF6366F1),
                            width: 1.3,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: Color(0xFF6366F1),
                            width: 1.3,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: Color(0xFF4F46E5),
                            width: 1.8,
                          ),
                        ),
                      ),
                      onChanged: (_) => setState(() => _errorMessage = null),
                      onSubmitted: (_) => _verifyCode(),
                    ),
                    if (_errorMessage != null) ...[
                      const SizedBox(height: 10),
                      Text(
                        _errorMessage!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Colors.redAccent,
                        ),
                      ),
                    ],
                    const SizedBox(height: 18),
                    SizedBox(
                      height: 46,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: hasInput && !_isSubmitting
                                ? const [Color(0xFF7C3AED), Color(0xFF60A5FA)]
                                : const [Color(0xFFA78BFA), Color(0xFF93C5FD)],
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: ElevatedButton(
                          onPressed: _isSubmitting ? null : _verifyCode,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: _isSubmitting
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                              : const Text(
                                  'Verify Code →',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Divider(height: 1, color: Color(0xFFF1F5F9)),
                    const SizedBox(height: 14),
                    Center(
                      child: InkWell(
                        onTap: () {
                          setState(() {
                            _mode = _mode == _TwoFactorMode.recoveryCode
                                ? _TwoFactorMode.authenticator
                                : _TwoFactorMode.recoveryCode;
                            _codeController.clear();
                            _errorMessage = null;
                          });
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Text(
                            _mode == _TwoFactorMode.recoveryCode
                                ? 'Use authenticator app code'
                                : 'Use a backup recovery code',
                            style: const TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF4F46E5),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Center(
                      child: InkWell(
                        onTap: _isSendingEmailOtp ? null : _sendEmailRecoveryOtp,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Text(
                            _isSendingEmailOtp
                                ? 'Sending recovery code to email...'
                                : "Don't have your device or recovery codes? Send code to email",
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 11.5,
                              color: Color(0xFF64748B),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Center(
                      child: TextButton(
                        onPressed: _isSubmitting
                            ? null
                            : () => Navigator.of(context).pop(false),
                        child: const Text(
                          '←  Back to Sign In',
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF475569),
                          ),
                        ),
                      ),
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
