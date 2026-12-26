import 'dart:convert';
import 'package:bit_tool_module/bit_tool_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/network/api_client.dart';
import 'core/network/token_service.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/app_colors.dart';
import 'features/auth/notifiers/auth_notifier.dart';
import 'features/auth/pages/login_screen.dart';
import 'features/navigation/pages/splash_screen.dart';
import 'features/navigation/shell_layout.dart';

bool _isJwtExpired(String token) {
  try {
    final parts = token.split('.');
    if (parts.length != 3) return false;
    final payload = jsonDecode(
      utf8.decode(base64Url.decode(base64Url.normalize(parts[1]))),
    );
    if (payload is Map && payload['exp'] is num) {
      final expMs = (payload['exp'] as num).toInt() * 1000;
      return DateTime.now().millisecondsSinceEpoch >= expMs - 30000;
    }
  } catch (_) {}
  return false;
}

Future<String?> _resolveBitToolToken() async {
  var token = await TokenService.getAccessToken();
  if (token == null || token.trim().isEmpty || _isJwtExpired(token)) {
    final refreshed = await ApiClient.refreshSession();
    if (refreshed) {
      token = await TokenService.getAccessToken();
    }
  }
  if (token == null || token.trim().isEmpty) {
    token = await TokenService.getCliksAccessToken();
  }
  return token;
}

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: AppColors.headerBackground,
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.dark,
    ),
  );

  runApp(
    ProviderScope(
      overrides: [
        bitToolTokenProvider.overrideWith((ref) => _resolveBitToolToken),
      ],
      child: const CliksBusinessApp(),
    ),
  );
}

class CliksBusinessApp extends ConsumerStatefulWidget {
  const CliksBusinessApp({super.key});

  @override
  ConsumerState<CliksBusinessApp> createState() => _CliksBusinessAppState();
}

class _CliksBusinessAppState extends ConsumerState<CliksBusinessApp> {
  bool _isInitialized = false;

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);

    return MaterialApp(
      title: 'cliks',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: !_isInitialized
          ? SplashScreen(
              onInitializationComplete: () {
                setState(() {
                  _isInitialized = true;
                });
              },
            )
          : (authState.isLoggedIn ? const ShellLayout() : const LoginScreen()),
    );
  }
}

