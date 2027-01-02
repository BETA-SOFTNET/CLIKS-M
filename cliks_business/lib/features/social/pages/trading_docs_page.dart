import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../core/localization/l10n_ext.dart';
import '../../../core/theme/app_colors.dart';
import '../../../widgets/bento/bento.dart';
import '../../navigation/shell_layout.dart';

class TradingDocsPage extends StatelessWidget {
  const TradingDocsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 950;
    final isMacOS = Theme.of(context).platform == TargetPlatform.macOS;
    final paddingVal = isMobile ? 16.0 : (isMacOS ? 24.0 : 32.0);
    final scrollBottomPadding =
        paddingVal + mobileFloatingNavBarClearance(context);

    final theme = AppColors.of(context);
    return Scaffold(
      backgroundColor: theme.isDark
          ? theme.background
          : (isMacOS ? const Color(0xFFF8F9FB) : null),
      body: SingleChildScrollView(
        padding: EdgeInsetsDirectional.fromSTEB(
          paddingVal,
          paddingVal,
          paddingVal,
          scrollBottomPadding,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Banner
            if (isMacOS)
              _buildMacOsBentoHero(context, isMobile)
            else
              _buildHeaderBanner(context, isMobile)
                  .animate()
                  .fadeIn(duration: 450.ms)
                  .slideY(begin: -0.05, end: 0),
            SizedBox(height: isMacOS ? 24 : 36),

            // Courses Wrap Layout (Zero Overflow)
            _buildCoursesGrid(context, isMobile)
                .animate()
                .fadeIn(duration: 500.ms, delay: 150.ms),
          ],
        ),
      ),
    );
  }

  Widget _buildMacOsBentoHero(BuildContext context, bool isMobile) {
    final l10n = context.l10n;
    return MacOsSoftUiBentoHero(
      margin: EdgeInsets.zero,
      title: l10n.tradingDocsHeroTitle,
      mainValue: l10n.tradingDocsHeroMainValue,
      subtitle: l10n.tradingDocsHeroSubtitle,
      badgeText: l10n.tradingDocsBadgeCampus,
      badgeIcon: LucideIcons.graduationCap,
      isMobile: isMobile,
      chips: [
        MacOsBentoHeroChip(
          label: l10n.tradingDocsChipModulesLabel,
          value: l10n.tradingDocsChipModulesValue,
          icon: LucideIcons.bookOpen,
          accentColor: const Color(0xFF166534),
        ),
        MacOsBentoHeroChip(
          label: l10n.tradingDocsChipSandboxLabel,
          value: l10n.tradingDocsChipSandboxValue,
          icon: LucideIcons.trendingUp,
          accentColor: const Color(0xFF2563EB),
        ),
        MacOsBentoHeroChip(
          label: l10n.tradingDocsChipCertLabel,
          value: l10n.tradingDocsChipCertValue,
          icon: LucideIcons.award,
          accentColor: const Color(0xFFD97706),
        ),
      ],
    );
  }

  Widget _buildHeaderBanner(BuildContext context, bool isMobile) {
    final l10n = context.l10n;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isMobile ? 20 : 32),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF2E1C6A), Color(0xFF19133D)], // Dark violet/indigo gradient
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(LucideIcons.graduationCap, color: AppColors.yellow, size: 12),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    l10n.tradingDocsBadgeCampus,
                    softWrap: true,
                    textAlign: TextAlign.start,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Text(
            l10n.tradingDocsBannerTitle,
            textAlign: TextAlign.start,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            l10n.tradingDocsBannerSubtitle,
            textAlign: TextAlign.start,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 13,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCoursesGrid(BuildContext context, bool isMobile) {
    final l10n = context.l10n;
    final courses = [
      {
        'title': l10n.tradingDocsCourse1Title,
        'badge': l10n.tradingDocsCourse1Badge,
        'desc': l10n.tradingDocsCourse1Desc,
        'icon': LucideIcons.trendingUp,
        'color': AppColors.primaryGreen,
      },
      {
        'title': l10n.tradingDocsCourse2Title,
        'badge': l10n.tradingDocsCourse2Badge,
        'desc': l10n.tradingDocsCourse2Desc,
        'icon': LucideIcons.activity,
        'color': AppColors.blue,
      },
      {
        'title': l10n.tradingDocsCourse3Title,
        'badge': l10n.tradingDocsCourse3Badge,
        'desc': l10n.tradingDocsCourse3Desc,
        'icon': LucideIcons.pieChart,
        'color': AppColors.purpleAccent,
      },
      {
        'title': l10n.tradingDocsCourse4Title,
        'badge': l10n.tradingDocsCourse4Badge,
        'desc': l10n.tradingDocsCourse4Desc,
        'icon': LucideIcons.diamond,
        'color': Colors.orange,
      },
      {
        'title': l10n.tradingDocsCourse5Title,
        'badge': l10n.tradingDocsCourse5Badge,
        'desc': l10n.tradingDocsCourse5Desc,
        'icon': LucideIcons.zap,
        'color': Colors.indigo,
      },
      {
        'title': l10n.tradingDocsCourse6Title,
        'badge': l10n.tradingDocsCourse6Badge,
        'desc': l10n.tradingDocsCourse6Desc,
        'icon': LucideIcons.coins,
        'color': Colors.deepOrange,
      },
    ];

    return Wrap(
      spacing: 24,
      runSpacing: 24,
      children: courses.map((c) {
        return SizedBox(
          width: isMobile ? double.infinity : 340,
          child: _buildCourseCard(context, c),
        );
      }).toList(),
    );
  }

  Widget _buildCourseCard(BuildContext context, Map<String, dynamic> course) {
    final l10n = context.l10n;
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final Color iconColor = course['color'] as Color;
    final theme = AppColors.of(context);
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: theme.isDark ? theme.cardSurface : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.border),
        boxShadow: const [],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: iconColor.withValues(alpha: 0.14),
                  shape: BoxShape.circle,
                ),
                child: Icon(course['icon'] as IconData, color: iconColor, size: 18),
              ),
              const SizedBox(width: 12),
              Flexible(
                child: Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: theme.isDark
                          ? theme.secondarySurface
                          : AppColors.hoverBackground,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      course['badge'] as String,
                      textAlign: TextAlign.end,
                      softWrap: true,
                      style: TextStyle(
                        color: theme.secondaryText,
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.2,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            course['title'] as String,
            textAlign: TextAlign.start,
            style: TextStyle(
              color: theme.primaryText,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            course['desc'] as String,
            textAlign: TextAlign.start,
            style: TextStyle(
              color: theme.secondaryText,
              fontSize: 12,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 20),
          InkWell(
            onTap: () => _openCourseTrack(context, course),
            borderRadius: BorderRadius.circular(8),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(
                    child: Text(
                      l10n.tradingDocsLaunchTrack,
                      softWrap: true,
                      style: TextStyle(
                        color: iconColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Icon(
                    isRtl ? LucideIcons.arrowLeft : LucideIcons.arrowRight,
                    color: iconColor,
                    size: 14,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _openCourseTrack(BuildContext context, Map<String, dynamic> course) {
    final l10n = context.l10n;
    final Color iconColor = course['color'] as Color;
    final dialogTheme = AppColors.of(context);
    showDialog<void>(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor:
            dialogTheme.isDark ? dialogTheme.cardSurface : Colors.white,
        insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 440),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(22),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: iconColor.withValues(alpha: 0.12),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        course['icon'] as IconData,
                        color: iconColor,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            course['badge'] as String,
                            textAlign: TextAlign.start,
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              color: iconColor,
                              letterSpacing: 0.4,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            course['title'] as String,
                            textAlign: TextAlign.start,
                            style: TextStyle(
                              fontSize: 16.5,
                              fontWeight: FontWeight.w800,
                              color: dialogTheme.primaryText,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.of(ctx).pop(),
                      icon: const Icon(LucideIcons.x, size: 18),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Text(
                  course['desc'] as String,
                  textAlign: TextAlign.start,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.secondaryText,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 18),
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: ElevatedButton(
                    onPressed: () => Navigator.of(ctx).pop(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: iconColor,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text(l10n.actionClose),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
