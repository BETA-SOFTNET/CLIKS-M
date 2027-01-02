import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../../core/localization/l10n_ext.dart';
import '../../../models/transaction_models.dart';
import '../../../providers/split_providers.dart';

String splitSortLabel(AppLocalizations? l, String sort) => switch (sort) {
  'Amount' => l?.splitSortAmount ?? 'Amount',
  'Name' => l?.splitSortName ?? 'Name',
  _ => l?.splitSortRecent ?? 'Recent',
};

String splitFormatRoleLabel(AppLocalizations? l, String? role) {
  final r = (role ?? '').trim().toLowerCase();
  if (r.contains('admin') || r.contains('creator')) {
    return l?.peopleRoleAdmin ?? 'Admin';
  }
  if (r.contains('edit')) {
    return l?.splitEditAccess ?? 'Edit Access';
  }
  return l?.splitViewOnly ?? 'View Only';
}

String splitFormatRupeesDecimal(int paise) {
  final isNeg = paise < 0;
  final abs = paise.abs();
  final whole = abs ~/ 100;
  final dec = (abs % 100).toString().padLeft(2, '0');
  final wholeFormatted = MoneyAmount.formatRupees(
    whole * 100,
    withSpace: false,
  ).replaceFirst('?', '');
  return isNeg ? '?-$wholeFormatted.$dec' : '?$wholeFormatted.$dec';
}

({String emoji, Color bg}) splitGroupEmojiStyle(String title) {
  final t = title.toLowerCase();
  if (t.contains('goa') ||
      t.contains('trip') ||
      t.contains('flight') ||
      t.contains('travel')) {
    return (emoji: '✈️', bg: const Color(0xFFEFF6FF));
  }
  if (t.contains('tour') || t.contains('beach') || t.contains('holiday')) {
    return (emoji: '🏖️', bg: const Color(0xFFFEF3C7));
  }
  if (t.contains('flat') ||
      t.contains('home') ||
      t.contains('rent') ||
      t.contains('house')) {
    return (emoji: '🏠', bg: const Color(0xFFFFEDD5));
  }
  if (t.contains('dinner') ||
      t.contains('food') ||
      t.contains('lunch') ||
      t.contains('cafe')) {
    return (emoji: '🍕', bg: const Color(0xFFFCE7F3));
  }
  if (t.contains('road') || t.contains('car') || t.contains('fuel')) {
    return (emoji: '🚗', bg: const Color(0xFFFEE2E2));
  }
  if (t.contains('party') || t.contains('birthday') || t.contains('bash')) {
    return (emoji: '🎂', bg: const Color(0xFFF3E8FF));
  }
  if (t.contains('grocer') || t.contains('shop') || t.contains('mart')) {
    return (emoji: '🛒', bg: const Color(0xFFDCFCE7));
  }
  return (emoji: '🧾', bg: const Color(0xFFF1F5F9));
}

class SplitPillBadge extends StatelessWidget {
  const SplitPillBadge(
    this.label, {
    super.key,
    this.icon,
    required this.bg,
    required this.fg,
  });

  final String label;
  final IconData? icon;
  final Color bg;
  final Color fg;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 11, color: fg),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
              color: fg,
            ),
          ),
        ],
      ),
    );
  }
}

class SplitSmallSquareIconBtn extends StatelessWidget {
  const SplitSmallSquareIconBtn({
    super.key,
    required this.icon,
    required this.onTap,
  });

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: Icon(icon, size: 14, color: const Color(0xFF475569)),
      ),
    );
  }
}

class SplitErrorCard extends StatelessWidget {
  const SplitErrorCard({
    super.key,
    required this.state,
    required this.onRetry,
  });

  final SplitGroupsState state;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l = Localizations.of<AppLocalizations>(context, AppLocalizations);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFFEF2F2),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFFECACA)),
      ),
      child: Column(
        children: [
          Text(
            state.errorMessage ??
                (l?.splitFailedLoadTickets ?? 'Failed to load split tickets.'),
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 13, color: Color(0xFFB91C1C)),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: onRetry,
            icon: const Icon(LucideIcons.refreshCw, size: 14),
            label: Text(l?.actionRetry ?? 'Retry'),
          ),
        ],
      ),
    );
  }
}

class SplitSelectAccountCard extends StatelessWidget {
  const SplitSelectAccountCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l = Localizations.of<AppLocalizations>(context, AppLocalizations);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5ECE7)),
      ),
      child: Column(
        children: [
          const Icon(
            LucideIcons.shieldAlert,
            size: 28,
            color: Color(0xFF17633D),
          ),
          const SizedBox(height: 12),
          Text(
            l?.incomeSelectAccountTitle ?? 'Select an account',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xFF0F172A),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            l?.splitSelectAccountBody ??
                'Choose an active account in the top bar to load and manage split expenses.',
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12.5, color: Color(0xFF64748B)),
          ),
        ],
      ),
    );
  }
}
