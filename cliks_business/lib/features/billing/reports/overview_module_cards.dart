import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/localization/l10n_ext.dart';
import '../../../core/theme/app_colors.dart';

/// Four Books operational summary cards (**Stock**, **People**, **Finance**, **Financial Contacts**).
class ReportsOverviewModuleCards extends StatelessWidget {
  final VoidCallback onViewStock;
  final VoidCallback onViewPeople;
  final VoidCallback onViewFinance;

  const ReportsOverviewModuleCards({
    super.key,
    required this.onViewStock,
    required this.onViewPeople,
    required this.onViewFinance,
  });

  @override
  Widget build(BuildContext context) {
    final l = Localizations.of<AppLocalizations>(context, AppLocalizations);
    final cards = [
      _OverviewCard(
        icon: LucideIcons.trendingUp,
        iconBg: const Color(0xFFECFDF5),
        iconColor: const Color(0xFF059669),
        title: l?.reportCardStock ?? 'Stock',
        onViewDetails: onViewStock,
        rows: [
          (l?.reportCardTotalItems ?? 'Total Items', '0'),
          (l?.reportCardTotalValue ?? 'Total Value', '₹0'),
          (
            l?.reportCardLowStock ?? 'Low Stock',
            l?.reportCardLowStockItems(0) ?? '0 Items',
          ),
        ],
      ),
      _OverviewCard(
        icon: LucideIcons.user,
        iconBg: const Color(0xFFFFFBEB),
        iconColor: const Color(0xFFD97706),
        title: l?.reportCardPeople ?? 'People',
        onViewDetails: onViewPeople,
        rows: [
          (l?.reportCardTotalContacts ?? 'Total Contacts', '1'),
          (l?.reportCardToReceive ?? 'To Receive', '₹0'),
          (l?.reportCardToPay ?? 'To Pay', '₹0'),
        ],
      ),
      _OverviewCard(
        icon: LucideIcons.trendingUp,
        iconBg: const Color(0xFFECFDF5),
        iconColor: const Color(0xFF059669),
        title: l?.reportCardFinance ?? 'Finance',
        onViewDetails: onViewFinance,
        rows: [
          (
            l?.reportCardTracking ?? 'Tracking',
            l?.reportCardActive ?? 'Active',
          ),
          (
            l?.reportCardUpdates ?? 'Updates',
            l?.reportCardRealtime ?? 'Real-time',
          ),
        ],
      ),
      _OverviewCard(
        icon: LucideIcons.contact,
        iconBg: const Color(0xFFECFDF5),
        iconColor: const Color(0xFF059669),
        title: l?.reportCardFinancialContacts ?? 'Financial Contacts',
        onViewDetails: onViewPeople,
        rows: [
          (l?.reportCardBankers ?? 'Bankers', '0'),
          (l?.reportCardAdvisors ?? 'Advisors', '0'),
          (l?.reportCardAuditors ?? 'Auditors', '0'),
        ],
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final int cols;
        if (w >= 960) {
          cols = 3;
        } else if (w >= 540) {
          cols = 2;
        } else {
          cols = 1;
        }
        const spacing = 14.0;
        final itemW = (w - spacing * (cols - 1)) / cols;

        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: cards
              .map((card) => SizedBox(width: itemW, child: card))
              .toList(),
        );
      },
    );
  }
}

class _OverviewCard extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String title;
  final VoidCallback onViewDetails;
  final List<(String, String)> rows;

  const _OverviewCard({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.title,
    required this.onViewDetails,
    required this.rows,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.025),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Icon(icon, size: 17, color: iconColor),
              ),
              const SizedBox(width: 11),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: AppColors.darkText,
                      ),
                    ),
                    const SizedBox(height: 1),
                    InkWell(
                      onTap: onViewDetails,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            Localizations.of<AppLocalizations>(
                                  context,
                                  AppLocalizations,
                                )?.reportViewDetails ??
                                'View Details',
                            style: const TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w600,
                              color: AppColors.secondaryText,
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Icon(
                            LucideIcons.arrowRight,
                            size: 11.5,
                            color: AppColors.secondaryText,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...List.generate(rows.length, (i) {
            final row = rows[i];
            return Padding(
              padding: EdgeInsets.only(bottom: i == rows.length - 1 ? 0 : 9),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(
                      row.$1,
                      style: const TextStyle(
                        fontSize: 12.5,
                        color: AppColors.secondaryText,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    row.$2,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: AppColors.darkText,
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}
