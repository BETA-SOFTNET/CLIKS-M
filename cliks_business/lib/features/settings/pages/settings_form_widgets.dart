import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../core/theme/app_colors.dart';

abstract final class SettingsPalette {
  static const heading = Color(0xFF064E3B);
  static const text = Color(0xFF1E293B);
  static const secondary = Color(0xFF64748B);
  static const description = Color(0xFF94A3B8);
  static const border = Color(0xFFE5E7EB);
  static const inputBorder = Color(0xFFE2E8F0);
  static const tabs = Color(0xFFF1F5F9);
  static const save = Color(0xFF609875);
  static const green = Color(0xFF1C6C43);
  static const soft = Color(0xFFF8FAFC);
}

class SettingsCard extends StatelessWidget {
  const SettingsCard({
    super.key,
    required this.title,
    required this.child,
    this.bottomPadding = 22,
  });
  final String title;
  final Widget child;
  final double bottomPadding;

  @override
  Widget build(BuildContext context) {
    final themeColors = AppColors.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return LayoutBuilder(
      builder: (context, constraints) {
        final padding = constraints.maxWidth < 600 ? 16.0 : 22.0;
        return Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: themeColors.cardSurface,
            border: Border.all(
              color: isDark ? themeColors.border : SettingsPalette.border,
            ),
            borderRadius: BorderRadius.circular(14),
            boxShadow: const [
              BoxShadow(
                color: Color(0x04000000),
                offset: Offset(0, 2),
                blurRadius: 4,
              ),
            ],
          ),
          padding: EdgeInsets.fromLTRB(padding, 18, padding, bottomPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Semantics(
                header: true,
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: isDark
                        ? themeColors.primaryText
                        : const Color(0xFF0F172A),
                    height: 1.35,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Divider(
                height: 1,
                thickness: 1,
                color: isDark ? themeColors.border : const Color(0xFFF1F5F9),
              ),
              const SizedBox(height: 16),
              child,
            ],
          ),
        );
      },
    );
  }
}

/// Equal desktop columns, two tablet columns, and one mobile column. A Wrap
/// allows helper text and large text scaling to determine each row's height.
class SettingsGrid extends StatelessWidget {
  const SettingsGrid({super.key, required this.children, this.columns = 4});
  final List<Widget> children;
  final int columns;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final count = constraints.maxWidth >= 960
            ? columns
            : constraints.maxWidth >= 600
            ? math.min(2, columns)
            : 1;
        final width = (constraints.maxWidth - (count - 1) * 14) / count;
        return Wrap(
          spacing: 14,
          runSpacing: 14,
          children: [
            for (final child in children) SizedBox(width: width, child: child),
          ],
        );
      },
    );
  }
}

class SettingsField extends StatelessWidget {
  const SettingsField({
    super.key,
    required this.label,
    required this.child,
    this.helper,
  });
  final String label;
  final Widget child;
  final String? helper;

  @override
  Widget build(BuildContext context) {
    final themeColors = AppColors.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: TextStyle(
            color: isDark ? themeColors.secondaryText : SettingsPalette.secondary,
            fontSize: 10,
            fontWeight: FontWeight.w700,
            height: 1.3,
            letterSpacing: 0.4,
          ),
        ),
        const SizedBox(height: 5),
        child,
        if (helper != null) ...[
          const SizedBox(height: 5),
          Text(
            helper!,
            style: TextStyle(
              color: isDark ? themeColors.primaryGreen : SettingsPalette.green,
              fontSize: 11,
              height: 1.35,
            ),
          ),
        ],
      ],
    );
  }
}

class SettingsToggle extends StatelessWidget {
  const SettingsToggle({
    super.key,
    required this.title,
    required this.description,
    required this.value,
    required this.onChanged,
  });
  final String title;
  final String description;
  final bool? value;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    final themeColors = AppColors.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 46),
      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 7),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: isDark
                          ? themeColors.primaryText
                          : SettingsPalette.text,
                      height: 1.35,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    description,
                    style: TextStyle(
                      color: isDark
                          ? themeColors.secondaryText
                          : SettingsPalette.description,
                      fontSize: 11.5,
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 12),
          Semantics(
            label: title,
            toggled: value ?? false,
            enabled: onChanged != null,
            child: ExcludeSemantics(
              child: SizedBox(
                width: 38,
                height: 32,
                child: TextButton(
                  onPressed: onChanged == null
                      ? null
                      : () => onChanged!(!(value ?? false)),
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: Size.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Container(
                    width: 38,
                    height: 21,
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: value == true
                          ? (isDark
                                ? themeColors.primaryGreen
                                : SettingsPalette.green)
                          : (isDark
                                ? themeColors.secondarySurface
                                : const Color(0xFFCBD5E1)),
                    ),
                    child: AnimatedAlign(
                      duration: const Duration(milliseconds: 140),
                      alignment: value == true
                          ? Alignment.centerRight
                          : Alignment.centerLeft,
                      child: Container(
                        width: 17,
                        height: 17,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Color(0x22000000),
                              blurRadius: 2,
                              offset: Offset(0, 1),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class SettingsActionTile extends StatelessWidget {
  const SettingsActionTile({
    super.key,
    required this.title,
    required this.description,
    required this.icon,
    this.onTap,
  });
  final String title;
  final String description;
  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final themeColors = AppColors.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Material(
      color: isDark ? themeColors.secondarySurface : SettingsPalette.soft,
      shape: RoundedRectangleBorder(
        side: BorderSide(
          color: isDark ? themeColors.border : SettingsPalette.border,
        ),
        borderRadius: BorderRadius.circular(10),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Opacity(
          opacity: onTap == null ? 0.48 : 1,
          child: Container(
            constraints: const BoxConstraints(minHeight: 68),
            padding: const EdgeInsets.all(14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 1),
                  child: Icon(
                    icon,
                    color: isDark
                        ? themeColors.secondaryText
                        : SettingsPalette.secondary,
                    size: 15,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: isDark
                              ? themeColors.primaryText
                              : const Color(0xFF0F172A),
                          height: 1.3,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        description,
                        style: TextStyle(
                          color: isDark
                              ? themeColors.secondaryText
                              : SettingsPalette.description,
                          fontSize: 11,
                          height: 1.35,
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
    );
  }
}

class ProfileImagePlaceholder extends StatelessWidget {
  const ProfileImagePlaceholder({super.key, this.image, this.onUpload});
  final ImageProvider<Object>? image;
  final VoidCallback? onUpload;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 78,
          height: 78,
          child: CustomPaint(
            painter: const _DashedCirclePainter(),
            child: image != null
                ? InkWell(
                    onTap: onUpload,
                    customBorder: const CircleBorder(),
                    child: Padding(
                      padding: const EdgeInsets.all(4),
                      child: CircleAvatar(backgroundImage: image),
                    ),
                  )
                : TextButton(
                    onPressed: onUpload,
                    style: TextButton.styleFrom(
                      shape: const CircleBorder(),
                      padding: EdgeInsets.zero,
                    ),
                    child: const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          LucideIcons.upload,
                          size: 18,
                          color: SettingsPalette.secondary,
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Upload',
                          style: TextStyle(
                            color: SettingsPalette.secondary,
                            fontSize: 10.5,
                          ),
                        ),
                      ],
                    ),
                  ),
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Profile Image',
          style: TextStyle(fontSize: 10.5, color: SettingsPalette.secondary),
        ),
      ],
    );
  }
}

class _DashedCirclePainter extends CustomPainter {
  const _DashedCirclePainter();
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = SettingsPalette.inputBorder
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    final rect = (Offset.zero & size).deflate(2);
    for (double angle = 0; angle < math.pi * 2; angle += 0.14) {
      canvas.drawArc(rect, angle, 0.075, false, paint);
    }
  }

  @override
  bool shouldRepaint(_DashedCirclePainter oldDelegate) => false;
}
