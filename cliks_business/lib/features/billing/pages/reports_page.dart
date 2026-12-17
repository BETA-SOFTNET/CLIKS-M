import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../data/income_provider.dart';
import '../providers/accounting_provider.dart';

enum _ReportCategoryFilter {
  all,
  incomeExpenses,
  financialPlanning,
  investments,
  taxDeductions,
  paymentsTransactions,
  purchasesLoyalty,
  renewalsBills,
}

class _ReportCardItem {
  final String title;
  final String description;
  final IconData icon;

  const _ReportCardItem({
    required this.title,
    required this.description,
    required this.icon,
  });
}

class _ReportGroup {
  final _ReportCategoryFilter filter;
  final String title;
  final IconData icon;
  final List<_ReportCardItem> items;

  const _ReportGroup({
    required this.filter,
    required this.title,
    required this.icon,
    required this.items,
  });
}

class ReportsPage extends ConsumerStatefulWidget {
  const ReportsPage({super.key});

  @override
  ConsumerState<ReportsPage> createState() => _ReportsPageState();
}

class _ReportsPageState extends ConsumerState<ReportsPage> {
  _ReportCategoryFilter _selectedFilter = _ReportCategoryFilter.all;
  String _statementType = 'Monthly Report';
  String _statementMonth = 'Dec';
  int _statementYear = 2026;

  static const List<String> _months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  static const List<int> _years = [2024, 2025, 2026, 2027];

  static const List<_ReportGroup> _reportGroups = [
    _ReportGroup(
      filter: _ReportCategoryFilter.incomeExpenses,
      title: 'Income & Expenses',
      icon: LucideIcons.trendingUp,
      items: [
        _ReportCardItem(
          title: 'Income Statement',
          description:
              'Detailed income records with source, category, date, payment method and amount.',
          icon: LucideIcons.trendingUp,
        ),
        _ReportCardItem(
          title: 'Expense Statement',
          description:
              'Detailed expense records with source, category, date, payment method and amount.',
          icon: LucideIcons.trendingDown,
        ),
        _ReportCardItem(
          title: 'Income vs Expense',
          description:
              'Compare total income, total expenses and remaining savings.',
          icon: LucideIcons.scale,
        ),
        _ReportCardItem(
          title: 'Category-wise Expenses',
          description: 'Analyze expenses grouped by category.',
          icon: LucideIcons.pieChart,
        ),
        _ReportCardItem(
          title: 'Income Source Analysis',
          description: 'Analyze income generated from different income sources.',
          icon: LucideIcons.briefcase,
        ),
      ],
    ),
    _ReportGroup(
      filter: _ReportCategoryFilter.financialPlanning,
      title: 'Financial Planning',
      icon: LucideIcons.wallet,
      items: [
        _ReportCardItem(
          title: 'Account Balance Report',
          description:
              'Display account-wise balances and total available balance.',
          icon: LucideIcons.landmark,
        ),
        _ReportCardItem(
          title: 'Budget vs Actual',
          description:
              'Compare allocated budgets with actual expenses and remaining budget.',
          icon: LucideIcons.calculator,
        ),
        _ReportCardItem(
          title: 'Savings Report',
          description: 'Analyze income, expenses, net savings and savings trends.',
          icon: LucideIcons.piggyBank,
        ),
        _ReportCardItem(
          title: 'Financial Goals Report',
          description:
              'Display goal amounts, saved amounts, remaining amounts and completion progress.',
          icon: LucideIcons.target,
        ),
        _ReportCardItem(
          title: 'Net Worth Report',
          description:
              'Display assets, liabilities and calculated net worth.',
          icon: LucideIcons.wallet,
        ),
      ],
    ),
    _ReportGroup(
      filter: _ReportCategoryFilter.investments,
      title: 'Investments',
      icon: LucideIcons.trendingUp,
      items: [
        _ReportCardItem(
          title: 'Investment Portfolio',
          description:
              'Display investment holdings, invested amounts and current values.',
          icon: LucideIcons.pieChart,
        ),
        _ReportCardItem(
          title: 'Investment Performance',
          description:
              'Display investment profit, loss, returns and available historical performance.',
          icon: LucideIcons.lineChart,
        ),
      ],
    ),
    _ReportGroup(
      filter: _ReportCategoryFilter.taxDeductions,
      title: 'Tax & Deductions',
      icon: LucideIcons.shieldCheck,
      items: [
        _ReportCardItem(
          title: 'Tax & Deductions Report',
          description:
              'Display gross annual income, tax regime, eligible deductions, taxable income and estimated tax.',
          icon: LucideIcons.shieldCheck,
        ),
        _ReportCardItem(
          title: 'TDS & Tax Payment Report',
          description:
              'Display TDS, advance tax, self-assessment tax, total tax paid, due amount and potential refund.',
          icon: LucideIcons.fileText,
        ),
      ],
    ),
    _ReportGroup(
      filter: _ReportCategoryFilter.paymentsTransactions,
      title: 'Payments & Transactions',
      icon: LucideIcons.creditCard,
      items: [
        _ReportCardItem(
          title: 'Transaction Statement',
          description:
              'Display detailed transaction records and payment information.',
          icon: LucideIcons.arrowLeftRight,
        ),
        _ReportCardItem(
          title: 'Receivables Report',
          description:
              'Display amounts to be received, received amounts and outstanding balances.',
          icon: LucideIcons.handCoins,
        ),
        _ReportCardItem(
          title: 'Payables Report',
          description:
              'Display amounts to be paid, paid amounts and outstanding balances.',
          icon: LucideIcons.receipt,
        ),
        _ReportCardItem(
          title: 'Personal Lending Statement',
          description:
              'Display personal lending, borrowing, repayments and outstanding balances.',
          icon: LucideIcons.users,
        ),
        _ReportCardItem(
          title: 'Split & Collect Report',
          description:
              'Display shared expenses, participant contributions, collected amounts and pending settlements.',
          icon: LucideIcons.gitFork,
        ),
      ],
    ),
    _ReportGroup(
      filter: _ReportCategoryFilter.purchasesLoyalty,
      title: 'Purchases & Loyalty',
      icon: LucideIcons.shoppingBag,
      items: [
        _ReportCardItem(
          title: 'Purchase History',
          description:
              'Display purchase records, store details, invoice information and purchase amounts.',
          icon: LucideIcons.shoppingBag,
        ),
        _ReportCardItem(
          title: 'Loyalty Points Report',
          description:
              'Display earned, redeemed and available loyalty points.',
          icon: LucideIcons.award,
        ),
      ],
    ),
    _ReportGroup(
      filter: _ReportCategoryFilter.renewalsBills,
      title: 'Renewals & Bills',
      icon: LucideIcons.refreshCw,
      items: [
        _ReportCardItem(
          title: 'Renewal Status Report',
          description:
              'Display active, expiring soon and expired renewal records.',
          icon: LucideIcons.refreshCw,
        ),
        _ReportCardItem(
          title: 'Upcoming Renewal Costs',
          description:
              'Display upcoming renewals, renewal dates and expected renewal expenses.',
          icon: LucideIcons.calendar,
        ),
        _ReportCardItem(
          title: 'Bills & Scheduled Payments',
          description:
              'Display upcoming bills, scheduled payments, completed payments and overdue amounts.',
          icon: LucideIcons.clock,
        ),
      ],
    ),
  ];

  void _showFeedback(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: const Color(0xFF14532D),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  void _openReportDetailModal(
    _ReportCardItem item,
    double totalIncome,
    double totalExpenses,
  ) {
    final netSavings = totalIncome - totalExpenses;
    showDialog(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: const Color(0xFFECFDF5),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      alignment: Alignment.center,
                      child: Icon(
                        item.icon,
                        size: 18,
                        color: const Color(0xFF15803D),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        item.title,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(ctx),
                      icon: const Icon(LucideIcons.x, size: 18),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  item.description,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF64748B),
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFE2E8F0)),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: _modalMetric(
                          'TOTAL INCOME',
                          '₹${_formatCommaDouble(totalIncome)}',
                          const Color(0xFF16A34A),
                        ),
                      ),
                      Expanded(
                        child: _modalMetric(
                          'TOTAL EXPENSES',
                          '₹${_formatCommaDouble(totalExpenses)}',
                          const Color(0xFFDC2626),
                        ),
                      ),
                      Expanded(
                        child: _modalMetric(
                          'NET SAVINGS',
                          '${netSavings < 0 ? '-' : ''}₹${_formatCommaDouble(netSavings.abs())}',
                          netSavings < 0
                              ? const Color(0xFFDC2626)
                              : const Color(0xFF16A34A),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    OutlinedButton.icon(
                      onPressed: () {
                        Navigator.pop(ctx);
                        _showFeedback('${item.title} exported as CSV.');
                      },
                      icon: const Icon(LucideIcons.download, size: 14),
                      label: const Text('Export CSV'),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: () => Navigator.pop(ctx),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF14532D),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text('Close'),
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

  Widget _modalMetric(String label, String value, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w700,
            color: Color(0xFF64748B),
          ),
        ),
        const SizedBox(height: 4),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(
            value,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final incomeRecords = ref.watch(incomeEntriesProvider);
    final accountingEntries = ref.watch(accountingEntriesProvider);

    final totalIncome = incomeRecords.fold<double>(
      0.0,
      (sum, r) => sum + r.amount,
    );
    final totalExpenses = accountingEntries.fold<double>(
      0.0,
      (sum, e) => sum + e.amount,
    );
    final netSavings = totalIncome - totalExpenses;

    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 850;
    final padding = isMobile ? 16.0 : 28.0;

    final visibleGroups = _selectedFilter == _ReportCategoryFilter.all
        ? _reportGroups
        : _reportGroups.where((g) => g.filter == _selectedFilter).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAF9),
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(padding, 24, padding, padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            const SizedBox(height: 20),
            _buildTop3Kpis(width, totalIncome, totalExpenses, netSavings),
            const SizedBox(height: 18),
            _buildFilterTabs(),
            const SizedBox(height: 22),
            ...visibleGroups.map(
              (group) => Padding(
                padding: const EdgeInsets.only(bottom: 24),
                child: _buildReportGroupSection(
                  group,
                  width,
                  totalIncome,
                  totalExpenses,
                ),
              ),
            ),
            _buildInteractiveAnalyticsCard(
              width,
              totalIncome,
              totalExpenses,
              accountingEntries,
            ),
            const SizedBox(height: 20),
            _buildReportsEngineCard(
              isMobile,
              totalIncome,
              totalExpenses,
              netSavings,
              accountingEntries,
            ),
            SizedBox(height: isMobile ? 96 : 36),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // 1. Header
  // ---------------------------------------------------------------------------
  Widget _buildHeader() {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: const Color(0xFF14532D),
            borderRadius: BorderRadius.circular(10),
          ),
          alignment: Alignment.center,
          child: const Icon(
            LucideIcons.chartColumn,
            size: 20,
            color: Colors.white,
          ),
        ),
        const SizedBox(width: 14),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Financial Reports',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF0F3F2B),
                  letterSpacing: -0.4,
                ),
              ),
              SizedBox(height: 2),
              Text(
                'Comprehensive insights into your personal finances, spending, savings, investments and financial commitments.',
                style: TextStyle(fontSize: 13, color: Color(0xFF64748B)),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // 2. Top 3 KPI Cards
  // ---------------------------------------------------------------------------
  Widget _buildTop3Kpis(
    double width,
    double totalIncome,
    double totalExpenses,
    double netSavings,
  ) {
    final c1 = _summaryKpiCard(
      label: 'TOTAL INCOME',
      value: '₹${_formatCommaDouble(totalIncome)}',
      valueColor: const Color(0xFF0F3F2B),
      icon: LucideIcons.trendingUp,
      iconBg: const Color(0xFFECFDF5),
      iconColor: const Color(0xFF16A34A),
    );
    final c2 = _summaryKpiCard(
      label: 'TOTAL EXPENSES',
      value: '₹${_formatCommaDouble(totalExpenses)}',
      valueColor: const Color(0xFF0F3F2B),
      icon: LucideIcons.trendingDown,
      iconBg: const Color(0xFFFEF2F2),
      iconColor: const Color(0xFFEF4444),
    );
    final c3 = _summaryKpiCard(
      label: 'NET SAVINGS',
      value:
          '${netSavings < 0 ? '-' : ''}₹${_formatCommaDouble(netSavings.abs())}',
      valueColor: netSavings < 0
          ? const Color(0xFFDC2626)
          : const Color(0xFF16A34A),
      icon: LucideIcons.piggyBank,
      iconBg: const Color(0xFFFEF2F2),
      iconColor: const Color(0xFFEF4444),
    );

    if (width >= 850) {
      return Row(
        children: [
          Expanded(child: c1),
          const SizedBox(width: 16),
          Expanded(child: c2),
          const SizedBox(width: 16),
          Expanded(child: c3),
        ],
      );
    }

    return Column(
      children: [
        c1,
        const SizedBox(height: 12),
        c2,
        const SizedBox(height: 12),
        c3,
      ],
    );
  }

  Widget _summaryKpiCard({
    required String label,
    required String value,
    required Color valueColor,
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF64748B),
                    letterSpacing: 0.4,
                  ),
                ),
                const SizedBox(height: 6),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    value,
                    style: TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.w800,
                      color: valueColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(10),
            ),
            alignment: Alignment.center,
            child: Icon(icon, size: 18, color: iconColor),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // 3. Category Filter Tabs Bar
  // ---------------------------------------------------------------------------
  Widget _buildFilterTabs() {
    const tabs = [
      (
        filter: _ReportCategoryFilter.all,
        label: 'All Reports',
        icon: LucideIcons.chartColumn,
      ),
      (
        filter: _ReportCategoryFilter.incomeExpenses,
        label: 'Income & Expenses',
        icon: LucideIcons.trendingUp,
      ),
      (
        filter: _ReportCategoryFilter.financialPlanning,
        label: 'Financial Planning',
        icon: LucideIcons.wallet,
      ),
      (
        filter: _ReportCategoryFilter.investments,
        label: 'Investments',
        icon: LucideIcons.lineChart,
      ),
      (
        filter: _ReportCategoryFilter.taxDeductions,
        label: 'Tax & Deductions',
        icon: LucideIcons.shieldCheck,
      ),
      (
        filter: _ReportCategoryFilter.paymentsTransactions,
        label: 'Payments & Transactions',
        icon: LucideIcons.creditCard,
      ),
      (
        filter: _ReportCategoryFilter.purchasesLoyalty,
        label: 'Purchases & Loyalty',
        icon: LucideIcons.shoppingBag,
      ),
      (
        filter: _ReportCategoryFilter.renewalsBills,
        label: 'Renewals & Bills',
        icon: LucideIcons.refreshCw,
      ),
    ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Row(
        children: [
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: tabs.map((t) {
                  final active = t.filter == _selectedFilter;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedFilter = t.filter),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 160),
                      margin: const EdgeInsets.only(right: 6),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 13,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: active
                            ? const Color(0xFF14532D)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            t.icon,
                            size: 14,
                            color: active
                                ? Colors.white
                                : const Color(0xFF475569),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            t.label,
                            style: TextStyle(
                              fontSize: 12.5,
                              fontWeight:
                                  active ? FontWeight.w600 : FontWeight.w500,
                              color: active
                                  ? Colors.white
                                  : const Color(0xFF334155),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
          IconButton(
            onPressed: () => _showFeedback('Reports refreshed.'),
            tooltip: 'Refresh Reports',
            icon: const Icon(
              LucideIcons.refreshCw,
              size: 15,
              color: Color(0xFF475569),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // 4. Report Group Grid Sections
  // ---------------------------------------------------------------------------
  Widget _buildReportGroupSection(
    _ReportGroup group,
    double screenWidth,
    double totalIncome,
    double totalExpenses,
  ) {
    final cols = screenWidth >= 1100 ? 3 : (screenWidth >= 680 ? 2 : 1);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: const Color(0xFFECFDF5),
                borderRadius: BorderRadius.circular(8),
              ),
              alignment: Alignment.center,
              child: Icon(
                group.icon,
                size: 15,
                color: const Color(0xFF15803D),
              ),
            ),
            const SizedBox(width: 10),
            Text(
              group.title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: Color(0xFF0F3F2B),
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: const Color(0xFFECFDF5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '${group.items.length}',
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF15803D),
                ),
              ),
            ),
            const SizedBox(width: 14),
            const Expanded(
              child: Divider(height: 1, color: Color(0xFFE2E8F0)),
            ),
          ],
        ),
        const SizedBox(height: 14),
        LayoutBuilder(
          builder: (context, constraints) {
            const spacing = 14.0;
            final cardWidth =
                (constraints.maxWidth - (spacing * (cols - 1))) / cols;
            return Wrap(
              spacing: spacing,
              runSpacing: spacing,
              children: group.items.map((item) {
                return SizedBox(
                  width: cardWidth,
                  child: Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: const Color(0xFFE5E7EB)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 34,
                              height: 34,
                              decoration: BoxDecoration(
                                color: const Color(0xFFECFDF5),
                                borderRadius: BorderRadius.circular(9),
                              ),
                              alignment: Alignment.center,
                              child: Icon(
                                item.icon,
                                size: 16,
                                color: const Color(0xFF15803D),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.title,
                                    style: const TextStyle(
                                      fontSize: 14.5,
                                      fontWeight: FontWeight.w800,
                                      color: Color(0xFF0F3F2B),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    item.description,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Color(0xFF64748B),
                                      height: 1.4,
                                    ),
                                    maxLines: 3,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Align(
                          alignment: Alignment.centerRight,
                          child: InkWell(
                            onTap: () => _openReportDetailModal(
                              item,
                              totalIncome,
                              totalExpenses,
                            ),
                            borderRadius: BorderRadius.circular(6),
                            child: const Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 4,
                                vertical: 2,
                              ),
                              child: Text(
                                'View Report →',
                                style: TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF14532D),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            );
          },
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // 5. Interactive Analytics Card
  // ---------------------------------------------------------------------------
  Widget _buildInteractiveAnalyticsCard(
    double screenWidth,
    double totalIncome,
    double totalExpenses,
    List<AccountingEntry> accountingEntries,
  ) {
    final isWide = screenWidth >= 900;
    final maxBar = (totalIncome > totalExpenses ? totalIncome : totalExpenses)
        .clamp(1.0, double.infinity);

    // Group expenses by category
    final Map<String, double> catTotals = {};
    for (final e in accountingEntries) {
      catTotals[e.category] = (catTotals[e.category] ?? 0.0) + e.amount;
    }
    final categories = catTotals.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    const dotColors = [
      Color(0xFF3B82F6),
      Color(0xFF10B981),
      Color(0xFFF59E0B),
      Color(0xFFEF4444),
      Color(0xFF8B5CF6),
    ];

    final incomeVsExpenseCard = Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                LucideIcons.chartColumn,
                size: 16,
                color: Color(0xFF475569),
              ),
              SizedBox(width: 8),
              Text(
                'Income vs Expense',
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF0F172A),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 130,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _barColumn(
                  label: 'Income',
                  amount: totalIncome,
                  ratio: totalIncome / maxBar,
                  color: const Color(0xFF16A34A),
                ),
                _barColumn(
                  label: 'Expense',
                  amount: totalExpenses,
                  ratio: totalExpenses / maxBar,
                  color: const Color(0xFFEF4444),
                ),
              ],
            ),
          ),
        ],
      ),
    );

    final categoryCard = Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Row(
                children: [
                  Icon(
                    LucideIcons.pieChart,
                    size: 16,
                    color: Color(0xFF475569),
                  ),
                  SizedBox(width: 8),
                  Text(
                    'Category Breakdown',
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                ],
              ),
              Text(
                '₹${_formatCommaDouble(totalExpenses)}',
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF475569),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            height: 6,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              gradient: const LinearGradient(
                colors: [Color(0xFF7C3AED), Color(0xFFEF4444)],
              ),
            ),
          ),
          const SizedBox(height: 12),
          if (categories.isEmpty)
            const Text(
              'No expense categories recorded yet.',
              style: TextStyle(fontSize: 12.5, color: Color(0xFF64748B)),
            )
          else
            ...List.generate(categories.take(4).length, (i) {
              final entry = categories[i];
              final pct = totalExpenses > 0
                  ? ((entry.value / totalExpenses) * 100).round()
                  : 0;
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: dotColors[i % dotColors.length],
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        entry.key,
                        style: const TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF334155),
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Text(
                      '₹${_formatCommaDouble(entry.value)} ($pct%)',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                  ],
                ),
              );
            }),
        ],
      ),
    );

    final monthlyCols = screenWidth >= 900 ? 5 : (screenWidth >= 560 ? 3 : 2);
    final monthlyGrowth = [
      ('AUG', totalIncome * 0.0),
      ('SEP', 0.0),
      ('OCT', 0.0),
      ('NOV', 0.0),
      ('DEC', totalIncome - totalExpenses),
    ];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                LucideIcons.trendingUp,
                size: 18,
                color: Color(0xFF6D28D9),
              ),
              SizedBox(width: 8),
              Text(
                'Interactive Analytics',
                style: TextStyle(
                  fontSize: 15.5,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF0F172A),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (isWide)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: incomeVsExpenseCard),
                const SizedBox(width: 16),
                Expanded(child: categoryCard),
              ],
            )
          else
            Column(
              children: [
                incomeVsExpenseCard,
                const SizedBox(height: 14),
                categoryCard,
              ],
            ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(
                      LucideIcons.activity,
                      size: 16,
                      color: Color(0xFF475569),
                    ),
                    SizedBox(width: 8),
                    Text(
                      'Monthly Savings Growth',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                GridView.count(
                  crossAxisCount: monthlyCols,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 2.3,
                  children: monthlyGrowth.map((m) {
                    final val = m.$2;
                    return Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            m.$1,
                            style: const TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF64748B),
                            ),
                          ),
                          const SizedBox(height: 4),
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              '${val < 0 ? '-' : '+'}₹${_formatCommaDouble(val.abs())}',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w800,
                                color: val < 0
                                    ? const Color(0xFFDC2626)
                                    : const Color(0xFF16A34A),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _barColumn({
    required String label,
    required double amount,
    required double ratio,
    required Color color,
  }) {
    final barHeight = (ratio * 84).clamp(4.0, 84.0);
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          width: 44,
          height: barHeight,
          decoration: BoxDecoration(
            color: color,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(fontSize: 11.5, color: Color(0xFF475569)),
        ),
        Text(
          '₹${_formatCommaDouble(amount)}',
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: Color(0xFF0F172A),
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // 6. Reports Engine Card
  // ---------------------------------------------------------------------------
  Widget _buildReportsEngineCard(
    bool isMobile,
    double totalIncome,
    double totalExpenses,
    double netSavings,
    List<AccountingEntry> accountingEntries,
  ) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 12,
            runSpacing: 12,
            children: [
              const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    LucideIcons.fileText,
                    size: 18,
                    color: Color(0xFF6D28D9),
                  ),
                  SizedBox(width: 8),
                  Text(
                    'Reports Engine',
                    style: TextStyle(
                      fontSize: 15.5,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                ],
              ),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _dropdownPill<String>(
                    value: _statementType,
                    items: const [
                      'Monthly Report',
                      'Quarterly Report',
                      'Annual Report',
                    ],
                    onChanged: (v) {
                      if (v != null) setState(() => _statementType = v);
                    },
                  ),
                  if (_statementType == 'Monthly Report')
                    _dropdownPill<String>(
                      value: _statementMonth,
                      items: _months,
                      onChanged: (v) {
                        if (v != null) setState(() => _statementMonth = v);
                      },
                    ),
                  _dropdownPill<int>(
                    value: _statementYear,
                    items: _years,
                    onChanged: (v) {
                      if (v != null) setState(() => _statementYear = v);
                    },
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFFFAFAFA),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${_statementType.replaceAll(' Report', '')} Statement Summary',
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF0F172A),
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          '$_statementMonth $_statementYear',
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                    const Text(
                      'Generated dynamically via CLIKS Books',
                      style: TextStyle(fontSize: 11.5, color: Color(0xFF64748B)),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                GridView.count(
                  crossAxisCount: isMobile ? 2 : 4,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: isMobile ? 2.1 : 2.8,
                  children: [
                    _engineMiniCard(
                      'INCOME SUMMARY',
                      '₹${_formatCommaDouble(totalIncome)}',
                      const Color(0xFF16A34A),
                    ),
                    _engineMiniCard(
                      'EXPENSE SUMMARY',
                      '₹${_formatCommaDouble(totalExpenses)}',
                      const Color(0xFFEF4444),
                    ),
                    _engineMiniCard(
                      'SAVINGS SUMMARY',
                      '${netSavings < 0 ? '-' : ''}₹${_formatCommaDouble(netSavings.abs())}',
                      const Color(0xFF7C3AED),
                    ),
                    _engineMiniCard(
                      'BUDGET SUMMARY',
                      '₹0',
                      const Color(0xFF0F172A),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: SizedBox(
                    width: isMobile ? 640 : 880,
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 10,
                          ),
                          decoration: const BoxDecoration(
                            border: Border(
                              bottom: BorderSide(color: Color(0xFFE2E8F0)),
                            ),
                          ),
                          child: const Row(
                            children: [
                              Expanded(flex: 2, child: _TblHead('Date')),
                              Expanded(flex: 2, child: _TblHead('Type')),
                              Expanded(flex: 4, child: _TblHead('Title')),
                              Expanded(flex: 2, child: _TblHead('Category')),
                              Expanded(
                                flex: 2,
                                child: Align(
                                  alignment: Alignment.centerRight,
                                  child: _TblHead('Amount'),
                                ),
                              ),
                            ],
                          ),
                        ),
                        ...accountingEntries.take(5).map(
                          (e) => Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 11,
                            ),
                            decoration: const BoxDecoration(
                              border: Border(
                                bottom: BorderSide(color: Color(0xFFF1F5F9)),
                              ),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 2,
                                  child: Text(
                                    e.date,
                                    style: const TextStyle(fontSize: 12.5),
                                  ),
                                ),
                                Expanded(
                                  flex: 2,
                                  child: Text(
                                    e.entryType,
                                    style: const TextStyle(
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFFEF4444),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 4,
                                  child: Text(
                                    e.title,
                                    style: const TextStyle(
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w700,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                Expanded(
                                  flex: 2,
                                  child: Text(
                                    e.category,
                                    style: const TextStyle(fontSize: 12.5),
                                  ),
                                ),
                                Expanded(
                                  flex: 2,
                                  child: Align(
                                    alignment: Alignment.centerRight,
                                    child: Text(
                                      '₹${_formatCommaDouble(e.amount)}',
                                      style: const TextStyle(
                                        fontSize: 12.5,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              OutlinedButton.icon(
                onPressed: () =>
                    _showFeedback('$_statementMonth $_statementYear CSV exported.'),
                icon: const Icon(LucideIcons.download, size: 14),
                label: const Text('Export CSV'),
              ),
              const SizedBox(width: 10),
              OutlinedButton.icon(
                onPressed: () =>
                    _showFeedback('$_statementMonth $_statementYear Excel exported.'),
                icon: const Icon(LucideIcons.download, size: 14),
                label: const Text('Export Excel'),
              ),
              const SizedBox(width: 10),
              ElevatedButton.icon(
                onPressed: () =>
                    _showFeedback('$_statementMonth $_statementYear PDF exported.'),
                icon: const Icon(LucideIcons.download, size: 14),
                label: const Text('Export PDF'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF14532D),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _dropdownPill<T>({
    required T value,
    required List<T> items,
    required ValueChanged<T?> onChanged,
  }) {
    return Container(
      height: 36,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(9),
        border: Border.all(color: const Color(0xFFBBF7D0)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<T>(
          value: value,
          icon: const Icon(
            LucideIcons.chevronDown,
            size: 14,
            color: Color(0xFF15803D),
          ),
          style: const TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w600,
            color: Color(0xFF14532D),
          ),
          items: items
              .map(
                (i) => DropdownMenuItem<T>(
                  value: i,
                  child: Text(i.toString()),
                ),
              )
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  Widget _engineMiniCard(String label, String value, Color valueColor) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: Color(0xFF64748B),
            ),
          ),
          const SizedBox(height: 4),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w800,
                color: valueColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatCommaInt(int number) {
    final isNeg = number < 0;
    final str = number.abs().toString();
    final formatted = str.replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (m) => '${m[1]},',
    );
    return isNeg ? '-$formatted' : formatted;
  }

  String _formatCommaDouble(double val) {
    if (val == val.roundToDouble()) {
      return _formatCommaInt(val.toInt());
    }
    final parts = val.toStringAsFixed(2).split('.');
    return '${_formatCommaInt(int.parse(parts[0]))}.${parts[1]}';
  }
}

class _TblHead extends StatelessWidget {
  final String text;
  const _TblHead(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: Color(0xFF475569),
      ),
    );
  }
}
