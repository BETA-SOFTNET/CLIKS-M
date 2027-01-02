
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/localization/l10n_ext.dart';
import '../../../core/theme/app_colors.dart';
import '../../navigation/shell_layout.dart';
import '../calculators/core/falc_l10n.dart';
import '../models/calculators.dart';
import '../viewmodels/falc_page.dart';
import 'calculator_dialog.dart';

class FalcPage extends ConsumerWidget {
  const FalcPage({super.key});

  static const Color primary = Color(0xFF166534);
  static const Color darkGreen = Color(0xFF064E3B);
  static const Color textDark = Color(0xFF0F172A);
  static const Color textGray = Color(0xFF64748B);
  static const Color borderColor = Color(0xFFE2E8F0);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(falcViewModelProvider);
    final calculators = ref.watch(filteredCalculatorsProvider);

    final bottomClearance = mobileFloatingNavBarClearance(context);
    final isMobile = MediaQuery.sizeOf(context).width < 700;
    final horizontalPad = isMobile ? 12.0 : 28.0;

    final theme = AppColors.of(context);
    return Scaffold(
      backgroundColor: theme.isDark ? theme.background : Colors.white,
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          horizontalPad,
          isMobile ? 10 : 24,
          horizontalPad,
          24 + bottomClearance,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!isMobile) ...[
              _buildHeader(context),
              const SizedBox(height: 30),
            ],
            // SEARCH BAR
            _buildSearchBar(context, ref, state, isMobile),

            SizedBox(height: isMobile ? 8 : 20),

            // CATEGORY TABS
            _buildCategoryTabs(context, ref, state, isMobile),

            SizedBox(height: isMobile ? 10 : 28),

            // CALCULATOR CARDS
            _buildCalculatorGrid(
              context,
              calculators,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final l10n = context.l10n;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: primary,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(
            LucideIcons.calculator,
            color: Colors.white,
            size: 25,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.falcTitle,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppColors.of(context).isDark
                      ? AppColors.of(context).primaryText
                      : darkGreen,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                l10n.falcSubtitle,
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.of(context).secondaryText,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ====================================
  // SEARCH BAR
  // ====================================

  Widget _buildSearchBar(
    BuildContext context,
    WidgetRef ref,
    FalcState state,
    bool isMobile,
  ) {
    final theme = AppColors.of(context);
    final searchField = TextField(
      onChanged: (value) {
        ref.read(falcViewModelProvider.notifier).search(value);
      },
      style: TextStyle(color: theme.primaryText),
      decoration: InputDecoration(
        hintText: context.l10n.falcSearchHint,
        hintStyle: TextStyle(
          color: theme.secondaryText,
          fontSize: isMobile ? 13 : 14,
        ),
        prefixIcon: Icon(
          LucideIcons.search,
          size: isMobile ? 17 : 19,
          color: theme.secondaryText,
        ),
        filled: true,
        fillColor: theme.isDark ? theme.cardSurface : Colors.white,
        isDense: isMobile,
        contentPadding: EdgeInsets.symmetric(
          horizontal: isMobile ? 12 : 18,
          vertical: isMobile ? 9 : 17,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(isMobile ? 11 : 14),
          borderSide: BorderSide(
            color: theme.border,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(isMobile ? 11 : 14),
          borderSide: BorderSide(
            color: theme.border,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(isMobile ? 11 : 14),
          borderSide: const BorderSide(
            color: primary,
            width: 1.5,
          ),
        ),
      ),
    );

    if (!isMobile) {
      return ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 525),
        child: searchField,
      );
    }

    return Row(
      children: [
        Expanded(child: searchField),
        const SizedBox(width: 8),
        InkWell(
          onTap: () => _showCategoryFilterSheet(context, ref, state),
          borderRadius: BorderRadius.circular(11),
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: state.selectedCategory != null
                  ? (theme.isDark
                        ? theme.primaryGreen.withValues(alpha: 0.16)
                        : const Color(0xFFE7F5EC))
                  : (theme.isDark ? theme.cardSurface : Colors.white),
              borderRadius: BorderRadius.circular(11),
              border: Border.all(
                color: state.selectedCategory != null
                    ? (theme.isDark ? theme.primaryGreen : primary)
                    : theme.border,
              ),
            ),
            child: Icon(
              LucideIcons.slidersHorizontal,
              size: 17,
              color: state.selectedCategory != null
                  ? (theme.isDark ? theme.primaryGreen : primary)
                  : theme.primaryText,
            ),
          ),
        ),
      ],
    );
  }

  void _showCategoryFilterSheet(
    BuildContext context,
    WidgetRef ref,
    FalcState state,
  ) {
    final sheetTheme = AppColors.of(context);
    showModalBottomSheet<void>(
      context: context,
      backgroundColor:
          sheetTheme.isDark ? sheetTheme.cardSurface : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
      ),
      builder: (sheetCtx) {
        final l10n = sheetCtx.l10n;
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 18),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.falcFilterByCategory,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: sheetTheme.primaryText,
                  ),
                ),
                const SizedBox(height: 12),
                _buildFilterOptionTile(
                  sheetCtx,
                  ref,
                  label: l10n.falcAllCalculators,
                  category: null,
                  selected: state.selectedCategory == null,
                ),
                ...CalculatorCategory.values.map(
                  (cat) => _buildFilterOptionTile(
                    sheetCtx,
                    ref,
                    label: FalcL10n.categoryTitle(l10n, cat),
                    category: cat,
                    selected: state.selectedCategory == cat,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildFilterOptionTile(
    BuildContext sheetCtx,
    WidgetRef ref, {
    required String label,
    required CalculatorCategory? category,
    required bool selected,
  }) {
    return ListTile(
      dense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      tileColor: selected ? const Color(0xFFE7F5EC) : null,
      title: Text(
        label,
        style: TextStyle(
          fontSize: 13.5,
          fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
          color: selected ? primary : textDark,
        ),
      ),
      trailing: selected
          ? const Icon(Icons.check_rounded, size: 18, color: primary)
          : null,
      onTap: () {
        ref.read(falcViewModelProvider.notifier).selectCategory(category);
        Navigator.pop(sheetCtx);
      },
    );
  }

  // ====================================
  // CATEGORY TABS
  // ====================================

  Widget _buildCategoryTabs(
    BuildContext context,
    WidgetRef ref,
    FalcState state,
    bool isMobile,
  ) {
    final l10n = context.l10n;
    final tabs = [
      _categoryButton(
        ref,
        l10n.falcAllCalculators,
        null,
        state.selectedCategory == null,
        isMobile,
      ),
      ...CalculatorCategory.values.map((category) {
        return _categoryButton(
          ref,
          FalcL10n.categoryTitle(l10n, category),
          category,
          state.selectedCategory == category,
          isMobile,
        );
      }),
    ];

    if (isMobile) {
      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: tabs,
        ),
      );
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(13),
          border: Border.all(color: borderColor),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: tabs,
        ),
      ),
    );
  }

  Widget _categoryButton(
    WidgetRef ref,
    String label,
    CalculatorCategory? category,
    bool selected,
    bool isMobile,
  ) {
    if (isMobile) {
      return Padding(
        padding: const EdgeInsets.only(right: 6),
        child: InkWell(
          onTap: () {
            ref
                .read(falcViewModelProvider.notifier)
                .selectCategory(category);
          },
          borderRadius: BorderRadius.circular(20),
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 11,
              vertical: 5,
            ),
            decoration: BoxDecoration(
              color: selected ? primary : Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: selected ? primary : borderColor,
              ),
            ),
            child: Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: selected ? Colors.white : textDark,
              ),
            ),
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.only(right: 3),
      child: InkWell(
        onTap: () {
          ref
              .read(falcViewModelProvider.notifier)
              .selectCategory(category);
        },
        borderRadius: BorderRadius.circular(9),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 17,
            vertical: 12,
          ),
          decoration: BoxDecoration(
            color: selected ? primary : Colors.transparent,
            borderRadius: BorderRadius.circular(9),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: selected
                  ? Colors.white
                  : const Color(0xFF475569),
            ),
          ),
        ),
      ),
    );
  }

  // ====================================
  // RESPONSIVE CALCULATOR GRID
  // ====================================

  Widget _buildCalculatorGrid(
    BuildContext context,
    List<CalculatorTopic> calculators,
  ) {
    if (calculators.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 65),
        child: Center(
          child: Text(
            context.l10n.falcNoCalculatorsFound,
            style: const TextStyle(
              fontSize: 15,
              color: textGray,
            ),
          ),
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;

        final int columns = width >= 1050
            ? 3
            : width >= 650
                ? 2
                : 1;

        const double gap = 20;

        final double cardWidth =
            (width - gap * (columns - 1)) / columns;

        return Wrap(
          spacing: gap,
          runSpacing: width < 768 ? 7 : gap,
          children: calculators.map((calculator) {
            return SizedBox(
              width: cardWidth,
              child: _buildCalculatorCard(
                context,
                calculator,
              ),
            );
          }).toList(),
        );
      },
    );
  }

  // ====================================
  // CLICKABLE CALCULATOR CARD
  // ====================================

  Widget _buildCalculatorCard(
    BuildContext context,
    CalculatorTopic calculator,
  ) {
    return _ClickableCalculatorCard(
      key: ValueKey('falc-card-${calculator.id}'),
      calculator: calculator,
      onTap: () => showFalcCalculator(
        context,
        calculator.id,
      ),
    );
  }
}

// ========================================
// REUSABLE CLICKABLE CARD
// ALL 46 CALCULATORS
// ========================================

class _ClickableCalculatorCard extends StatefulWidget {
  const _ClickableCalculatorCard({
    super.key,
    required this.calculator,
    required this.onTap,
  });

  final CalculatorTopic calculator;
  final VoidCallback onTap;

  @override
  State<_ClickableCalculatorCard> createState() =>
      _ClickableCalculatorCardState();
}

class _ClickableCalculatorCardState
    extends State<_ClickableCalculatorCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.sizeOf(context).width < 768;
    final theme = AppColors.of(context);
    final radius = BorderRadius.all(
      Radius.circular(isMobile ? 12 : 18),
    );

    return AnimatedContainer(
      duration: const Duration(milliseconds: 170),
      curve: Curves.easeOut,
      constraints: BoxConstraints(
        minHeight: isMobile ? 0 : 185,
      ),
      decoration: BoxDecoration(
        // Hover background
        color: _isHovered
            ? (theme.isDark
                  ? theme.secondarySurface
                  : const Color(0xFFF4FCF7))
            : (theme.isDark ? theme.cardSurface : Colors.white),

        borderRadius: radius,

        // Hover border
        border: Border.all(
          color: _isHovered
              ? (theme.isDark ? theme.primaryGreen : FalcPage.primary)
              : theme.border,
          width: _isHovered ? 1.4 : 1,
        ),

        // Hover shadow
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(
              alpha: _isHovered ? 0.06 : 0.015,
            ),
            blurRadius: _isHovered ? 15 : 8,
            offset: Offset(
              0,
              _isHovered ? 6 : 3,
            ),
          ),
        ],
      ),

      child: Material(
        color: Colors.transparent,
        borderRadius: radius,
        clipBehavior: Clip.antiAlias,

        // Entire card is clickable.
        child: InkWell(
          onTap: widget.onTap,

          // Detect mouse hover.
          onHover: (hovered) {
            if (_isHovered != hovered) {
              setState(() {
                _isHovered = hovered;
              });
            }
          },

          // Change mouse pointer into hand icon.
          mouseCursor: SystemMouseCursors.click,

          borderRadius: radius,
          hoverColor: Colors.transparent,

          // Click ripple effect.
          splashColor: FalcPage.primary.withValues(
            alpha: 0.10,
          ),

          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 12 : 22,
              vertical: isMobile ? 9 : 22,
            ),
            child: isMobile
                ? Row(
                    children: [
                      Container(
                        width: 34,
                        height: 34,
                        decoration: BoxDecoration(
                          color: theme.isDark
                              ? theme.primaryGreen.withValues(alpha: 0.16)
                              : const Color(0xFFDCF2E4),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          widget.calculator.icon,
                          color: theme.isDark
                              ? theme.primaryGreen
                              : FalcPage.primary,
                          size: 17,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          FalcL10n.text(context.l10n, widget.calculator.title),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: theme.primaryText,
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Icon(
                        Icons.chevron_right_rounded,
                        size: 18,
                        color: theme.secondaryText,
                      ),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // =================================
                      // CARD ICON AND TITLE
                      // =================================
                      Row(
                        children: [
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: theme.isDark
                                  ? theme.primaryGreen.withValues(alpha: 0.16)
                                  : const Color(0xFFDCF2E4),
                              borderRadius: BorderRadius.circular(11),
                            ),
                            child: Icon(
                              widget.calculator.icon,
                              color: theme.isDark
                                  ? theme.primaryGreen
                                  : FalcPage.primary,
                              size: 21,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Text(
                              FalcL10n.text(context.l10n, widget.calculator.title),
                              style: TextStyle(
                                color: theme.isDark
                                    ? theme.primaryText
                                    : FalcPage.darkGreen,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      // =================================
                      // CARD DESCRIPTION
                      // =================================
                      Text(
                        FalcL10n.text(context.l10n, widget.calculator.description),
                        style: const TextStyle(
                          color: FalcPage.textGray,
                          fontSize: 13,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 18),
                      // =================================
                      // CALCULATE TEXT AND ARROW
                      // The whole card handles the tap.
                      // =================================
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            context.l10n.falcCalculate,
                            style: const TextStyle(
                              color: FalcPage.primary,
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(width: 7),
                          const Icon(
                            LucideIcons.arrowRight,
                            size: 16,
                            color: FalcPage.primary,
                          ),
                        ],
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
