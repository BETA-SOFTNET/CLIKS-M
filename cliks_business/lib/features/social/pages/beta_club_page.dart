
import 'package:flutter/material.dart';
import '../../../core/localization/l10n_ext.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';

class BetaClubPage extends StatelessWidget {
  const BetaClubPage({super.key});

  static const Color _darkGreen = Color(0xFF063E31);
  static const Color _brandGreen = Color(0xFF08724E);
  static const Color _mint = Color(0xFFDCFBEA);
  static const Color _amber = Color(0xFFAD6011);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = AppColors.of(context);
    return Scaffold(
      backgroundColor: theme.isDark ? theme.background : Colors.white,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final compact = constraints.maxWidth < 600;

            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight,
                ),
                child: Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: compact ? 14 : 24,
                      vertical: compact ? 28 : 32,
                    ),
                    child: Container(
                      width: double.infinity,
                      constraints: BoxConstraints(
                        maxWidth: 830,
                        minHeight: compact ? 420 : 488,
                      ),
                      decoration: BoxDecoration(
                        color: theme.isDark ? theme.cardSurface : Colors.white,
                        borderRadius: BorderRadius.circular(28),
                        border: Border.all(
                          color: theme.isDark
                              ? theme.border
                              : const Color(0xFFE7EFEC),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF0C4739)
                                .withValues(alpha: 0.07),
                            blurRadius: 30,
                            spreadRadius: 1,
                            offset: const Offset(0, 12),
                          ),
                        ],
                      ),

                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(27),
                        child: Stack(
                          children: [
                            Positioned.fill(
                              child: ColoredBox(
                                color: theme.isDark
                                    ? theme.cardSurface
                                    : Colors.white,
                              ),
                            ),

                            // Top-left mint glow
                            PositionedDirectional(
                              start: -145,
                              top: -185,
                              width: 540,
                              height: 340,
                              child: IgnorePointer(
                                child: DecoratedBox(
                                  decoration: BoxDecoration(
                                    gradient: RadialGradient(
                                      colors: [
                                        _mint.withValues(
                                          alpha: 0.94,
                                        ),
                                        _mint.withValues(
                                          alpha: 0,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),

                            // Bottom-right mint glow
                            PositionedDirectional(
                              end: -210,
                              bottom: -205,
                              width: 575,
                              height: 360,
                              child: IgnorePointer(
                                child: DecoratedBox(
                                  decoration: BoxDecoration(
                                    gradient: RadialGradient(
                                      colors: [
                                        _mint.withValues(
                                          alpha: 0.96,
                                        ),
                                        _mint.withValues(
                                          alpha: 0,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),

                            Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: compact ? 18 : 38,
                                vertical: compact ? 28 : 30,
                              ),

                              child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.center,
                                crossAxisAlignment:
                                    CrossAxisAlignment.center,
                                children: [
                                  // Rocket illustration
                                  Center(
                                    child: Image.asset(
                                      'assets/images/pld_rocket.webp',
                                      width: compact ? 250 : 320,
                                      height: compact ? 170 : 210,
                                      fit: BoxFit.contain,
                                      filterQuality:
                                          FilterQuality.high,
                                      semanticLabel:
                                          l10n.partnerLaunchRocketSemantic,
                                      errorBuilder: (
                                        context,
                                        error,
                                        stackTrace,
                                      ) {
                                        return SizedBox(
                                          height: compact ? 170 : 210,
                                          child: const Center(
                                            child: Icon(
                                              Icons
                                                  .rocket_launch_rounded,
                                              size: 112,
                                              color: _brandGreen,
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),

                                  SizedBox(
                                    height: compact ? 8 : 11,
                                  ),

                                  // Main heading
                                  Text(
                                    l10n.partnerLaunchTitle,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontFamily: 'Inter',
                                      fontFamilyFallback:
                                          AppTheme.scriptFontFallback,
                                      fontSize: compact ? 25 : 37,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: -1.05,
                                      height: 1.2,
                                      color: theme.isDark
                                          ? theme.primaryText
                                          : _darkGreen,
                                    ),
                                  ),

                                  SizedBox(
                                    height: compact ? 19 : 20,
                                  ),

                                  // Coming Soon badge with sparks
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.center,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const _BadgeSparks(),

                                      const SizedBox(width: 12),

                                      Flexible(
                                        child: Container(
                                          padding: EdgeInsets.symmetric(
                                            horizontal:
                                                compact ? 15 : 22,
                                            vertical: compact ? 9 : 11,
                                          ),
                                          decoration: BoxDecoration(
                                            color: const Color(
                                              0xFFFFF7D8,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(
                                              50,
                                            ),
                                            border: Border.all(
                                              color: const Color(
                                                0xFFF7D362,
                                              ),
                                            ),
                                          ),

                                          child: Row(
                                            mainAxisSize:
                                                MainAxisSize.min,
                                            children: [
                                              const Icon(
                                                Icons
                                                    .calendar_month_outlined,
                                                color: _amber,
                                                size: 20,
                                              ),

                                              const SizedBox(width: 10),

                                              Flexible(
                                                child: Text(
                                                  l10n.partnerLaunchComingSoon,
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                    fontFamily: 'Inter',
                                                    fontFamilyFallback:
                                                        AppTheme
                                                            .scriptFontFallback,
                                                    color: _amber,
                                                    fontSize:
                                                        compact ? 15 : 19,
                                                    fontWeight:
                                                        FontWeight.w700,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),

                                      const SizedBox(width: 12),

                                      const _BadgeSparks(
                                        mirrored: true,
                                      ),
                                    ],
                                  ),

                                  SizedBox(
                                    height: compact ? 20 : 22,
                                  ),

                                  // Announcement message
                                  Container(
                                    constraints:
                                        const BoxConstraints(
                                      maxWidth: 535,
                                    ),
                                    padding: EdgeInsets.symmetric(
                                      horizontal: compact ? 14 : 20,
                                      vertical: compact ? 14 : 17,
                                    ),
                                    decoration: BoxDecoration(
                                      gradient: theme.isDark
                                          ? LinearGradient(
                                              begin: AlignmentDirectional
                                                  .centerStart,
                                              end: AlignmentDirectional
                                                  .centerEnd,
                                              colors: [
                                                theme.secondarySurface,
                                                theme.primaryGreen.withValues(
                                                  alpha: 0.16,
                                                ),
                                              ],
                                            )
                                          : const LinearGradient(
                                              begin: AlignmentDirectional
                                                  .centerStart,
                                              end: AlignmentDirectional
                                                  .centerEnd,
                                              colors: [
                                                Color(0xFFF0FFF8),
                                                Color(0xFFDAFAE9),
                                              ],
                                            ),
                                      borderRadius:
                                          BorderRadius.circular(
                                        13,
                                      ),
                                    ),

                                    child: Row(
                                      mainAxisSize:
                                          MainAxisSize.min,
                                      children: [
                                        Icon(
                                          Icons.auto_awesome_outlined,
                                          color: theme.isDark
                                              ? theme.primaryGreen
                                              : _brandGreen,
                                          size: 22,
                                        ),

                                        const SizedBox(width: 12),

                                        Flexible(
                                          child: Text(
                                            l10n.partnerLaunchStayTuned,
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                              fontFamily: 'Inter',
                                              fontFamilyFallback:
                                                  AppTheme.scriptFontFallback,
                                              fontWeight:
                                                  FontWeight.w600,
                                              color: theme.isDark
                                                  ? theme.primaryGreen
                                                  : _brandGreen,
                                              height: 1.45,
                                              fontSize:
                                                  compact ? 14 : 18,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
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
          },
        ),
      ),
    );
  }
}

// ===========================================
// COMING SOON DECORATIVE SPARKS
// ===========================================

class _BadgeSparks extends StatelessWidget {
  const _BadgeSparks({
    this.mirrored = false,
  });

  final bool mirrored;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 23,
      height: 34,
      child: CustomPaint(
        painter: _BadgeSparkPainter(mirrored),
      ),
    );
  }
}

class _BadgeSparkPainter extends CustomPainter {
  const _BadgeSparkPainter(this.mirrored);

  final bool mirrored;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFE9AC21)
      ..strokeWidth = 2.6
      ..strokeCap = StrokeCap.round;

    if (!mirrored) {
      canvas.drawLine(
        const Offset(5, 5),
        const Offset(16, 11),
        paint,
      );

      canvas.drawLine(
        const Offset(2, 17),
        const Offset(17, 17),
        paint,
      );

      canvas.drawLine(
        const Offset(5, 29),
        const Offset(16, 23),
        paint,
      );
    } else {
      canvas.drawLine(
        const Offset(18, 5),
        const Offset(7, 11),
        paint,
      );

      canvas.drawLine(
        const Offset(21, 17),
        const Offset(6, 17),
        paint,
      );

      canvas.drawLine(
        const Offset(18, 29),
        const Offset(7, 23),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(
    covariant _BadgeSparkPainter oldDelegate,
  ) {
    return oldDelegate.mirrored != mirrored;
  }
}
