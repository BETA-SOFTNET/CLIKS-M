import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/theme/app_colors.dart';
import '../navigation/financial_tools_registry.dart';
import '../navigation/financial_tools_route.dart';
import '../widgets/workspace_empty_state.dart';
import 'financial_tool_card.dart';
import 'financial_tools_category_filter.dart';
import 'financial_tools_header.dart';
import 'financial_tools_preview_charts.dart';
import 'financial_tools_summary_cards.dart';

/// Landing dashboard for the centralized Payments -> Financial Tools Hub.
class FinancialToolsDashboard extends StatelessWidget {
  final TextEditingController searchController;
  final FinancialToolFilterCategory selectedCategory;
  final String searchQuery;
  final ValueChanged<String> onSearchChanged;
  final VoidCallback onClearSearch;
  final ValueChanged<FinancialToolFilterCategory> onCategoryChanged;
  final VoidCallback onClearFilters;
  final ValueChanged<FinancialToolId> onOpenTool;

  const FinancialToolsDashboard({
    super.key,
    required this.searchController,
    required this.selectedCategory,
    required this.searchQuery,
    required this.onSearchChanged,
    required this.onClearSearch,
    required this.onCategoryChanged,
    required this.onClearFilters,
    required this.onOpenTool,
  });

  @override
  Widget build(BuildContext context) {
    final theme = AppColors.of(context);
    final canvasBg = theme.isDark ? theme.background : AppColors.background;
    final textPrimary = theme.isDark ? theme.primaryText : AppColors.darkText;
    final textSecondary = theme.isDark
        ? theme.secondaryText
        : AppColors.secondaryText;

    final isMobile = MediaQuery.of(context).size.width < 680;
    final pad = isMobile ? 14.0 : 22.0;

    final filteredTools = FinancialToolsRegistry.filterTools(
      categoryFilter: selectedCategory,
      searchQuery: searchQuery,
    );
    final showFeaturedStrip =
        selectedCategory == FinancialToolFilterCategory.all &&
        searchQuery.trim().isEmpty;

    return ColoredBox(
      color: canvasBg,
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(pad, 20, pad, isMobile ? 110 : 36),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FinancialToolsHeader(toolCount: FinancialToolsRegistry.totalCount),
            const SizedBox(height: 16),
            FinancialToolsSummaryCards(onSelectCategory: onCategoryChanged),
            const SizedBox(height: 16),
            FinancialToolsCategoryFilter(
              searchController: searchController,
              selectedCategory: selectedCategory,
              onSearchChanged: onSearchChanged,
              onClearSearch: onClearSearch,
              onCategoryChanged: onCategoryChanged,
            ),
            if (showFeaturedStrip) ...[
              const SizedBox(height: 18),
              Row(
                children: [
                  const Icon(
                    LucideIcons.star,
                    size: 16,
                    color: AppColors.primaryGreen,
                  ),
                  const SizedBox(width: 7),
                  Expanded(
                    child: Text(
                      'Featured Financial Tools',
                      style: TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w800,
                        color: textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: FinancialToolsRegistry.featuredTools.map((tool) {
                    return Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: ActionChip(
                        avatar: Icon(
                          tool.icon,
                          size: 15,
                          color: tool.accentColor,
                        ),
                        label: Text(
                          tool.title,
                          style: const TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        onPressed: () => onOpenTool(tool.id),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
            const SizedBox(height: 18),
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 10,
              runSpacing: 4,
              children: [
                Text(
                  selectedCategory == FinancialToolFilterCategory.all
                      ? 'All Financial Tools (${filteredTools.length})'
                      : '${selectedCategory.label} (${filteredTools.length})',
                  style: TextStyle(
                    fontSize: 16.5,
                    fontWeight: FontWeight.w800,
                    color: textPrimary,
                  ),
                ),
                Text(
                  'Select a card to launch inside hub',
                  style: TextStyle(fontSize: 11.5, color: textSecondary),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (filteredTools.isEmpty)
              WorkspaceEmptyState(
                searchQuery: searchQuery,
                onClearFilters: onClearFilters,
              )
            else
              LayoutBuilder(
                builder: (context, constraints) {
                  final w = constraints.maxWidth;
                  final int cols;
                  if (w >= 1040) {
                    cols = 3;
                  } else if (w >= 620) {
                    cols = 2;
                  } else {
                    cols = 1;
                  }
                  const spacing = 14.0;
                  final itemWidth = (w - spacing * (cols - 1)) / cols;

                  return Wrap(
                    spacing: spacing,
                    runSpacing: spacing,
                    children: filteredTools
                        .map(
                          (tool) => SizedBox(
                            width: itemWidth,
                            child: FinancialToolCard(
                              tool: tool,
                              onOpenTool: () => onOpenTool(tool.id),
                            ),
                          ),
                        )
                        .toList(),
                  );
                },
              ),
            const SizedBox(height: 22),
            FinancialToolsPreviewCharts(onOpenTool: onOpenTool),
          ],
        ),
      ),
    );
  }
}
