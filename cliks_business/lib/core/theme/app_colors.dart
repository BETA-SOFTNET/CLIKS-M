import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class AppColors {
  static const Color primaryGreen = Color(0xFF0F5B2E);
  static const Color darkGreen = Color(0xFF084421);
  static const Color accentGreen = Color(0xFF1F7A46);
  static const Color success = Color(0xFF27AE60);

  static const Color background = Color(0xFFF5F7F9);
  static const Color cardBackground = Color(0xFFFFFFFF);
  static const Color border = Color(0xFFE6EBEF);

  static const Color darkText = Color(0xFF132238);
  static const Color secondaryText = Color(0xFF6B7280);

  static const Color blue = Color(0xFF0D5BD7);
  static const Color purpleAccent = Color(0xFF7B61FF);
  static const Color red = Color(0xFFE74C3C);
  static const Color yellow = Color(0xFFF2C94C);

  static const Color hoverBackground = Color(0xFFEEF7F0);
  static const Color sidebarBackground = Color(0xFFEAF6EC);

  // ─── Brand & Header Aliases ───
  static const Color headerBackground = Color(0xFF0F5B2E);
  static const Color deepGreen = Color(0xFF084421);
  static const Color primaryText = primaryGreen;
  static const Color scaffoldBackground = background;
  static const Color backgroundLightGreen = sidebarBackground;
  static const Color lightGreenBackground = sidebarBackground;

  // ─── Surface & Slate Aliases ───
  static const Color surface = cardBackground;
  static const Color surfaceWhite = cardBackground;
  static const Color footerArea = cardBackground;
  static const Color secondaryArea = cardBackground;
  static const Color white = Colors.white;

  static const Color textSlateDark = darkText;
  static const Color textSlateSecondary = secondaryText;

  static const Color borderSlate = border;
  static const Color defaultBorder = border;
  static const Color tableBorder = border;

  static const Color borderGreenLight = Color(0xFFD6EFE0);
  static const Color borderGreen = Color(0xFFD0ECDB);
  static const Color accentLightGreen = Color(0xFFD6EFE0);
  static const Color accentLightBlue = Color(0xFFEFF6FF);
  static const Color accentDarkNavy = Color(0xFF0B1329);
  static const Color actionBlue = blue;
  static const Color contrastText = Colors.white;

  // macOS-specific palette tokens
  static const Color macosDarkGreen = darkGreen;
  static const Color macosLightGreen = Color(0xFFD6EFE0);

  static bool get isMacOS => !kIsWeb && defaultTargetPlatform == TargetPlatform.macOS;

  /// Returns stylish dark green on macOS
  static Color get stylishDarkGreen => isMacOS ? macosDarkGreen : primaryGreen;

  /// Returns light green highlight on macOS
  static Color get lightGreenHighlight => isMacOS ? macosLightGreen : accentLightGreen;

  /// Colors for statistics hero cards across sections
  static List<Color> get heroGradientColors => const [primaryGreen, darkGreen];

  /// Shadow color for statistics hero cards across sections
  static Color get heroShadowColor => primaryGreen.withValues(alpha: 0.25);

  // ─── Dark Mode Palette Tokens ───
  static const Color darkBackground = Color(0xFF101714);
  static const Color darkCardSurface = Color(0xFF1B2520);
  static const Color darkSecondarySurface = Color(0xFF26332C);
  static const Color darkPrimaryGreen = Color(0xFF4CAF80);
  static const Color darkPrimaryText = Color(0xFFF1F5F2);
  static const Color darkSecondaryText = Color(0xFFADBDB3);
  static const Color darkBorder = Color(0xFF35443C);
  static const Color darkError = Color(0xFFF87171);

  /// Semantic theme colors resolved from the active [BuildContext] theme.
  static AppThemeColors of(BuildContext context) =>
      Theme.of(context).extension<AppThemeColors>() ??
      (Theme.of(context).brightness == Brightness.dark
          ? AppThemeColors.dark
          : AppThemeColors.light);
}

/// Semantic [ThemeExtension] exposing adaptive light/dark colors across the app.
@immutable
class AppThemeColors extends ThemeExtension<AppThemeColors> {
  final Color background;
  final Color cardSurface;
  final Color secondarySurface;
  final Color primaryGreen;
  final Color primaryText;
  final Color secondaryText;
  final Color border;
  final Color error;
  final Color hoverBackground;
  final Color sidebarBackground;
  final Color headerBackground;

  const AppThemeColors({
    required this.background,
    required this.cardSurface,
    required this.secondarySurface,
    required this.primaryGreen,
    required this.primaryText,
    required this.secondaryText,
    required this.border,
    required this.error,
    required this.hoverBackground,
    required this.sidebarBackground,
    required this.headerBackground,
  });

  bool get isDark => background == AppColors.darkBackground;

  static const AppThemeColors light = AppThemeColors(
    background: AppColors.background,
    cardSurface: AppColors.cardBackground,
    secondarySurface: Color(0xFFF8FAFC),
    primaryGreen: AppColors.primaryGreen,
    primaryText: AppColors.darkText,
    secondaryText: AppColors.secondaryText,
    border: AppColors.border,
    error: AppColors.red,
    hoverBackground: AppColors.hoverBackground,
    sidebarBackground: AppColors.sidebarBackground,
    headerBackground: AppColors.headerBackground,
  );

  static const AppThemeColors dark = AppThemeColors(
    background: AppColors.darkBackground,
    cardSurface: AppColors.darkCardSurface,
    secondarySurface: AppColors.darkSecondarySurface,
    primaryGreen: AppColors.darkPrimaryGreen,
    primaryText: AppColors.darkPrimaryText,
    secondaryText: AppColors.darkSecondaryText,
    border: AppColors.darkBorder,
    error: AppColors.darkError,
    hoverBackground: Color(0xFF21312A),
    sidebarBackground: Color(0xFF141F1A),
    headerBackground: Color(0xFF0C2E1A),
  );

  @override
  AppThemeColors copyWith({
    Color? background,
    Color? cardSurface,
    Color? secondarySurface,
    Color? primaryGreen,
    Color? primaryText,
    Color? secondaryText,
    Color? border,
    Color? error,
    Color? hoverBackground,
    Color? sidebarBackground,
    Color? headerBackground,
  }) {
    return AppThemeColors(
      background: background ?? this.background,
      cardSurface: cardSurface ?? this.cardSurface,
      secondarySurface: secondarySurface ?? this.secondarySurface,
      primaryGreen: primaryGreen ?? this.primaryGreen,
      primaryText: primaryText ?? this.primaryText,
      secondaryText: secondaryText ?? this.secondaryText,
      border: border ?? this.border,
      error: error ?? this.error,
      hoverBackground: hoverBackground ?? this.hoverBackground,
      sidebarBackground: sidebarBackground ?? this.sidebarBackground,
      headerBackground: headerBackground ?? this.headerBackground,
    );
  }

  @override
  AppThemeColors lerp(ThemeExtension<AppThemeColors>? other, double t) {
    if (other is! AppThemeColors) return this;
    return AppThemeColors(
      background: Color.lerp(background, other.background, t)!,
      cardSurface: Color.lerp(cardSurface, other.cardSurface, t)!,
      secondarySurface: Color.lerp(secondarySurface, other.secondarySurface, t)!,
      primaryGreen: Color.lerp(primaryGreen, other.primaryGreen, t)!,
      primaryText: Color.lerp(primaryText, other.primaryText, t)!,
      secondaryText: Color.lerp(secondaryText, other.secondaryText, t)!,
      border: Color.lerp(border, other.border, t)!,
      error: Color.lerp(error, other.error, t)!,
      hoverBackground: Color.lerp(hoverBackground, other.hoverBackground, t)!,
      sidebarBackground: Color.lerp(sidebarBackground, other.sidebarBackground, t)!,
      headerBackground: Color.lerp(headerBackground, other.headerBackground, t)!,
    );
  }
}
