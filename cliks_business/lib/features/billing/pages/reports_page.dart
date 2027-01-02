import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../../../core/localization/l10n_ext.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/income_provider.dart';
import '../providers/accounting_provider.dart';
import '../providers/books_reports_provider.dart';
import '../repositories/books_reports_repository.dart';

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

String _reportGroupTitle(
  AppLocalizations? l,
  _ReportCategoryFilter filter,
  String fallback,
) => switch (filter) {
  _ReportCategoryFilter.all => l?.reportAllReports ?? fallback,
  _ReportCategoryFilter.incomeExpenses =>
    l?.reportCatIncomeExpenses ?? fallback,
  _ReportCategoryFilter.financialPlanning =>
    l?.reportCatFinancialPlanning ?? fallback,
  _ReportCategoryFilter.investments => l?.reportCatInvestments ?? fallback,
  _ReportCategoryFilter.taxDeductions =>
    l?.reportCatTaxDeductions ?? fallback,
  _ReportCategoryFilter.paymentsTransactions =>
    l?.reportCatPaymentsTransactions ?? fallback,
  _ReportCategoryFilter.purchasesLoyalty =>
    l?.reportCatPurchasesLoyalty ?? fallback,
  _ReportCategoryFilter.renewalsBills => l?.reportCatRenewalsBills ?? fallback,
};

String _reportCardTitle(AppLocalizations? l, String key) => switch (key) {
  'Income Statement' => l?.reportIncomeStatementTitle ?? key,
  'Expense Statement' => l?.reportExpenseStatementTitle ?? key,
  'Income vs Expense' => l?.reportIncomeVsExpenseTitle ?? key,
  'Category-wise Expenses' => l?.reportCategoryExpensesTitle ?? key,
  'Income Source Analysis' => l?.reportIncomeSourceTitle ?? key,
  'Account Balance Report' => l?.reportAccountBalanceTitle ?? key,
  'Budget vs Actual' => l?.reportBudgetVsActualTitle ?? key,
  'Savings Report' => l?.reportSavingsReportTitle ?? key,
  'Financial Goals Report' => l?.reportGoalsReportTitle ?? key,
  'Net Worth Report' => l?.reportNetWorthReportTitle ?? key,
  'Investment Portfolio' => l?.acctInvestmentPortfolio ?? key,
  'Investment Performance' => l?.reportInvestmentPerfTitle ?? key,
  'Tax & Deductions Report' => l?.reportTaxDeductionsTitle ?? key,
  'TDS & Tax Payment Report' => l?.reportTdsTaxTitle ?? key,
  'Transaction Statement' => l?.reportTransactionStatementTitle ?? key,
  'Receivables Report' => l?.reportReceivablesTitle ?? key,
  'Payables Report' => l?.reportPayablesTitle ?? key,
  'Personal Lending Statement' => l?.reportPersonalLendingTitle ?? key,
  'Split & Collect Report' => l?.reportSplitCollectTitle ?? key,
  'Purchase History' => l?.reportPurchaseHistoryTitle ?? key,
  'Loyalty Points Report' => l?.reportLoyaltyPointsTitle ?? key,
  'Renewal Status Report' => l?.reportRenewalStatusTitle ?? key,
  'Upcoming Renewal Costs' => l?.reportUpcomingRenewalTitle ?? key,
  'Bills & Scheduled Payments' => l?.reportBillsScheduledTitle ?? key,
  _ => key,
};

String _reportCardDesc(AppLocalizations? l, String key, String fallback) =>
    switch (key) {
      'Income Statement' => l?.reportIncomeStatementDesc ?? fallback,
      'Expense Statement' => l?.reportExpenseStatementDesc ?? fallback,
      'Income vs Expense' => l?.reportIncomeVsExpenseDesc ?? fallback,
      'Category-wise Expenses' => l?.reportCategoryExpensesDesc ?? fallback,
      'Income Source Analysis' => l?.reportIncomeSourceDesc ?? fallback,
      'Account Balance Report' => l?.reportAccountBalanceDesc ?? fallback,
      'Budget vs Actual' => l?.reportBudgetVsActualDesc ?? fallback,
      'Savings Report' => l?.reportSavingsReportDesc ?? fallback,
      'Financial Goals Report' => l?.reportGoalsReportDesc ?? fallback,
      'Net Worth Report' => l?.reportNetWorthReportDesc ?? fallback,
      'Investment Portfolio' => l?.reportInvestmentPortfolioDesc ?? fallback,
      'Investment Performance' => l?.reportInvestmentPerfDesc ?? fallback,
      'Tax & Deductions Report' => l?.reportTaxDeductionsDesc ?? fallback,
      'TDS & Tax Payment Report' => l?.reportTdsTaxDesc ?? fallback,
      'Transaction Statement' => l?.reportTransactionStatementDesc ?? fallback,
      'Receivables Report' => l?.reportReceivablesDesc ?? fallback,
      'Payables Report' => l?.reportPayablesDesc ?? fallback,
      'Personal Lending Statement' =>
        l?.reportPersonalLendingDesc ?? fallback,
      'Split & Collect Report' => l?.reportSplitCollectDesc ?? fallback,
      'Purchase History' => l?.reportPurchaseHistoryDesc ?? fallback,
      'Loyalty Points Report' => l?.reportLoyaltyPointsDesc ?? fallback,
      'Renewal Status Report' => l?.reportRenewalStatusDesc ?? fallback,
      'Upcoming Renewal Costs' => l?.reportUpcomingRenewalDesc ?? fallback,
      'Bills & Scheduled Payments' => l?.reportBillsScheduledDesc ?? fallback,
      _ => fallback,
    };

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

  String _reportPdfFilename(String title) {
    final safe = title
        .trim()
        .replaceAll(RegExp(r'[^a-zA-Z0-9]+'), '_')
        .replaceAll(RegExp(r'^_+|_+$'), '');
    return '${safe.isEmpty ? 'Report' : safe}_Summary.pdf';
  }

  Future<Uint8List> _buildReportPdfBytes({
    required String title,
    required String description,
    required double totalIncome,
    required double totalExpenses,
    required BooksReportsData reportsData,
    required AppLocalizations? l10n,
  }) async {
    String pdfAmt(double v) => 'Rs. ${_formatCommaDouble(v)}';
    final netSavings = totalIncome - totalExpenses;

    final doc = pw.Document();
    doc.addPage(
      pw.MultiPage(
        build: (_) => [
          pw.Text(
            title,
            style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 4),
          pw.Text(description, style: const pw.TextStyle(fontSize: 11)),
          pw.SizedBox(height: 16),
          pw.Text(
            l10n?.reportPdfFinancialOverview ?? 'Financial Overview',
            style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 8),
          pw.TableHelper.fromTextArray(
            headers: [
              l10n?.reportPdfMetric ?? 'Metric',
              l10n?.reportPdfValue ?? 'Value',
            ],
            data: [
              [
                l10n?.dashboardTotalIncome ?? 'Total Income',
                pdfAmt(totalIncome),
              ],
              [
                l10n?.reportTotalExpenses ?? 'Total Expenses',
                pdfAmt(totalExpenses),
              ],
              [
                l10n?.reportNetSavings ?? 'Net Savings',
                pdfAmt(netSavings),
              ],
              [
                l10n?.reportPdfIncomeEntries ?? 'Income Entries',
                '${reportsData.incomes.length}',
              ],
              [
                l10n?.reportPdfExpenseEntries ?? 'Expense Entries',
                '${reportsData.expenses.length}',
              ],
            ],
          ),
          if (reportsData.incomes.isNotEmpty) ...[
            pw.SizedBox(height: 18),
            pw.Text(
              l10n?.reportPdfRecentIncome ?? 'Recent Income Records',
              style: pw.TextStyle(fontSize: 13, fontWeight: pw.FontWeight.bold),
            ),
            pw.SizedBox(height: 6),
            pw.TableHelper.fromTextArray(
              headers: [
                l10n?.reportPdfSource ?? 'Source',
                l10n?.reportPdfCategory ?? 'Category',
                l10n?.reportPdfMode ?? 'Mode',
                l10n?.incomeFieldAmount ?? 'Amount',
              ],
              data: reportsData.incomes
                  .take(25)
                  .map(
                    (r) => [
                      r.sourceName,
                      r.category,
                      r.paymentMode,
                      pdfAmt(r.amount),
                    ],
                  )
                  .toList(),
            ),
          ],
          if (reportsData.expenses.isNotEmpty) ...[
            pw.SizedBox(height: 18),
            pw.Text(
              l10n?.reportPdfRecentExpense ?? 'Recent Expense Records',
              style: pw.TextStyle(fontSize: 13, fontWeight: pw.FontWeight.bold),
            ),
            pw.SizedBox(height: 6),
            pw.TableHelper.fromTextArray(
              headers: [
                l10n?.reportPdfDescription ?? 'Description',
                l10n?.reportPdfCategory ?? 'Category',
                l10n?.reportPdfMode ?? 'Mode',
                l10n?.incomeFieldAmount ?? 'Amount',
              ],
              data: reportsData.expenses
                  .take(25)
                  .map(
                    (e) => [
                      e.title,
                      e.category,
                      e.paymentMode,
                      pdfAmt(e.amount),
                    ],
                  )
                  .toList(),
            ),
          ],
        ],
      ),
    );
    return doc.save();
  }

  Future<void> _openReportDownloadDialog({
    required String title,
    required String description,
    required double totalIncome,
    required double totalExpenses,
    required BooksReportsData reportsData,
    String? customFilename,
  }) async {
    final l10n = _l10n;
    final filename = customFilename ?? _reportPdfFilename(title);
    final navigator = Navigator.of(context, rootNavigator: true);
    final route = DialogRoute<void>(
      context: context,
      builder: (_) => _ReportDownloadDocumentDialog(
        filename: filename,
        onDownload: () async {
          final bytes = await _buildReportPdfBytes(
            title: title,
            description: description,
            totalIncome: totalIncome,
            totalExpenses: totalExpenses,
            reportsData: reportsData,
            l10n: l10n,
          );
          await Printing.sharePdf(bytes: bytes, filename: filename);
        },
      ),
    );
    await navigator.push(route);
    await route.completed;
  }

  void _openReportDetailModal(
    _ReportCardItem item,
    double totalIncome,
    double totalExpenses,
  ) {
    final l10n = _l10n;
    final reportsData =
        ref.read(booksReportsProvider).valueOrNull ??
        const BooksReportsData.empty();

    showDialog(
      context: context,
      builder: (ctx) => _ReportDetailDialog(
        item: item,
        totalIncome: totalIncome,
        totalExpenses: totalExpenses,
        incomeRecords: reportsData.incomes,
        accountingEntries: reportsData.expenses,
        reportsData: reportsData,
        formatCommaDouble: _formatCommaDouble,
        onExport: (format) {
          final localizedTitle = _reportCardTitle(l10n, item.title);
          final localizedDesc = _reportCardDesc(
            l10n,
            item.title,
            item.description,
          );
          if (format == 'PDF') {
            _openReportDownloadDialog(
              title: localizedTitle,
              description: localizedDesc,
              totalIncome: totalIncome,
              totalExpenses: totalExpenses,
              reportsData: reportsData,
              customFilename: _reportPdfFilename(item.title),
            );
          } else {
            _showFeedback(
              l10n?.reportExportedFeedback(localizedTitle, format) ??
                  '$localizedTitle exported ($format).',
            );
          }
        },
      ),
    );
  }

  AppLocalizations? get _l10n =>
      Localizations.of<AppLocalizations>(context, AppLocalizations);

  @override
  Widget build(BuildContext context) {
    final reportsAsync = ref.watch(booksReportsProvider);
    final hasCachedData = reportsAsync.hasValue;
    final reportsData =
        reportsAsync.valueOrNull ?? const BooksReportsData.empty();
    final incomeRecords = reportsData.incomes;
    final accountingEntries = reportsData.expenses;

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

    final String? bannerError = reportsAsync.hasError
        ? reportsAsync.error.toString().replaceFirst('ApiException(', '').replaceFirst(RegExp(r'^\d+\):\s*'), '')
        : (reportsData.hasPartialFailure ? reportsData.errorMessage : null);

    final theme = AppColors.of(context);
    return Scaffold(
      backgroundColor: theme.isDark
          ? theme.background
          : const Color(0xFFF8FAF9),
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(padding, isMobile ? 14 : 24, padding, padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!isMobile) ...[
              _buildHeader(),
              const SizedBox(height: 20),
            ],
            if (reportsAsync.isLoading)
              const Padding(
                padding: EdgeInsets.only(bottom: 12),
                child: ClipRRect(
                  borderRadius: BorderRadius.all(Radius.circular(4)),
                  child: LinearProgressIndicator(
                    minHeight: 3,
                    backgroundColor: Color(0xFFE2E8F0),
                    valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF14532D)),
                  ),
                ),
              ),
            if (bannerError != null && bannerError.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFEF2F2),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: const Color(0xFFFECACA)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.error_outline, size: 18, color: Color(0xFFB91C1C)),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          hasCachedData
                              ? '$bannerError (${reportsData.hasPartialFailure ? "partial data" : "showing last loaded data"})'
                              : bannerError,
                          style: const TextStyle(fontSize: 12.5, color: Color(0xFF991B1B)),
                        ),
                      ),
                      TextButton(
                        onPressed: () => ref.invalidate(booksReportsProvider),
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                ),
              ),
            if (!hasCachedData && reportsAsync.hasError)
              const SizedBox.shrink()
            else if (isMobile)
              _buildMobileHeroCard(
                totalIncome: totalIncome,
                totalExpenses: totalExpenses,
                netSavings: netSavings,
              )
            else
              _buildTop3Kpis(width, totalIncome, totalExpenses, netSavings),
            SizedBox(height: isMobile ? 12 : 18),
            _buildFilterTabs(),
            const SizedBox(height: 22),
            ...visibleGroups.map(
              (group) => Padding(
                padding: EdgeInsets.only(bottom: isMobile ? 16 : 24),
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
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _l10n?.reportTitle ?? 'Financial Reports',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: AppColors.of(context).isDark
                      ? AppColors.of(context).primaryText
                      : const Color(0xFF0F3F2B),
                  letterSpacing: -0.4,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                _l10n?.reportSubtitle ??
                    'Comprehensive insights into your personal finances, spending, savings, investments and financial commitments.',
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.of(context).secondaryText,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMobileHeroCard({
    required double totalIncome,
    required double totalExpenses,
    required double netSavings,
  }) {
    final totalReports = _reportGroups.fold<int>(
      0,
      (sum, g) => sum + g.items.length,
    );

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF14532D), Color(0xFF166534)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF14532D).withValues(alpha: 0.18),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _buildMobileHeroTile(
                  icon: Icons.trending_up_rounded,
                  label: _l10n?.dashboardTotalIncome ?? 'Total Income',
                  value: '₹${_formatCommaDouble(totalIncome)}',
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildMobileHeroTile(
                  icon: Icons.trending_down_rounded,
                  label: _l10n?.reportTotalExpenses ?? 'Total Expenses',
                  value: '₹${_formatCommaDouble(totalExpenses)}',
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildMobileHeroTile(
                  icon: Icons.account_balance_wallet_outlined,
                  label: _l10n?.reportNetSavings ?? 'Net Savings',
                  value:
                      '${netSavings < 0 ? '-' : ''}₹${_formatCommaDouble(netSavings.abs())}',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMobileHeroTile({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 9),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(11),
        border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 12, color: Colors.white70),
              const SizedBox(width: 3),
              Flexible(
                child: Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 9.5,
                    color: Colors.white70,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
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
    final theme = AppColors.of(context);
    final c1 = _summaryKpiCard(
      label: _l10n?.acctTotalIncomeUpper ?? 'TOTAL INCOME',
      value: '₹${_formatCommaDouble(totalIncome)}',
      valueColor: theme.isDark ? theme.primaryText : const Color(0xFF0F3F2B),
      icon: LucideIcons.trendingUp,
      iconBg: theme.isDark
          ? theme.primaryGreen.withValues(alpha: 0.16)
          : const Color(0xFFECFDF5),
      iconColor: theme.isDark ? theme.primaryGreen : const Color(0xFF16A34A),
    );
    final c2 = _summaryKpiCard(
      label: _l10n?.acctTotalExpensesUpper ?? 'TOTAL EXPENSES',
      value: '₹${_formatCommaDouble(totalExpenses)}',
      valueColor: theme.isDark ? theme.primaryText : const Color(0xFF0F3F2B),
      icon: LucideIcons.trendingDown,
      iconBg: theme.isDark
          ? const Color(0xFFEF4444).withValues(alpha: 0.16)
          : const Color(0xFFFEF2F2),
      iconColor: theme.isDark ? theme.error : const Color(0xFFEF4444),
    );
    final c3 = _summaryKpiCard(
      label: _l10n?.reportNetSavingsUpper ?? 'NET SAVINGS',
      value:
          '${netSavings < 0 ? '-' : ''}₹${_formatCommaDouble(netSavings.abs())}',
      valueColor: netSavings < 0
          ? (theme.isDark ? theme.error : const Color(0xFFDC2626))
          : (theme.isDark ? theme.primaryGreen : const Color(0xFF16A34A)),
      icon: LucideIcons.piggyBank,
      iconBg: theme.isDark
          ? const Color(0xFFEF4444).withValues(alpha: 0.16)
          : const Color(0xFFFEF2F2),
      iconColor: theme.isDark ? theme.error : const Color(0xFFEF4444),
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

    return GridView.count(
      padding: EdgeInsets.zero,
      crossAxisCount: width >= 280 ? 2 : 1,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: width >= 540 ? 2.4 : (width >= 360 ? 1.85 : 1.55),
      children: [c1, c2, c3],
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
    final isCompact = MediaQuery.sizeOf(context).width < 850;
    final theme = AppColors.of(context);
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isCompact ? 12 : 20,
        vertical: isCompact ? 12 : 18,
      ),
      decoration: BoxDecoration(
        color: theme.isDark ? theme.cardSurface : Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: theme.border),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: isCompact ? 9.5 : 10.5,
                    fontWeight: FontWeight.w700,
                    color: theme.secondaryText,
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
                      fontSize: isCompact ? 19 : 23,
                      fontWeight: FontWeight.w800,
                      color: valueColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: isCompact ? 8 : 12),
          Container(
            width: isCompact ? 32 : 38,
            height: isCompact ? 32 : 38,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(10),
            ),
            alignment: Alignment.center,
            child: Icon(icon, size: isCompact ? 16 : 18, color: iconColor),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // 3. Category Filter Tabs Bar
  // ---------------------------------------------------------------------------
  Widget _buildFilterTabs() {
    final l = _l10n;
    final tabs = [
      (
        filter: _ReportCategoryFilter.all,
        label: l?.reportAllReports ?? 'All Reports',
        icon: LucideIcons.chartColumn,
      ),
      (
        filter: _ReportCategoryFilter.incomeExpenses,
        label: l?.reportCatIncomeExpenses ?? 'Income & Expenses',
        icon: LucideIcons.trendingUp,
      ),
      (
        filter: _ReportCategoryFilter.financialPlanning,
        label: l?.reportCatFinancialPlanning ?? 'Financial Planning',
        icon: LucideIcons.wallet,
      ),
      (
        filter: _ReportCategoryFilter.investments,
        label: l?.reportCatInvestments ?? 'Investments',
        icon: LucideIcons.lineChart,
      ),
      (
        filter: _ReportCategoryFilter.taxDeductions,
        label: l?.reportCatTaxDeductions ?? 'Tax & Deductions',
        icon: LucideIcons.shieldCheck,
      ),
      (
        filter: _ReportCategoryFilter.paymentsTransactions,
        label: l?.reportCatPaymentsTransactions ?? 'Payments & Transactions',
        icon: LucideIcons.creditCard,
      ),
      (
        filter: _ReportCategoryFilter.purchasesLoyalty,
        label: l?.reportCatPurchasesLoyalty ?? 'Purchases & Loyalty',
        icon: LucideIcons.shoppingBag,
      ),
      (
        filter: _ReportCategoryFilter.renewalsBills,
        label: l?.reportCatRenewalsBills ?? 'Renewals & Bills',
        icon: LucideIcons.refreshCw,
      ),
    ];

    final theme = AppColors.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: theme.isDark ? theme.cardSurface : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.border),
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
                                : theme.secondaryText,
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
                                  : theme.primaryText,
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
    final theme = AppColors.of(context);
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
                color: theme.isDark
                    ? theme.primaryGreen.withValues(alpha: 0.16)
                    : const Color(0xFFECFDF5),
                borderRadius: BorderRadius.circular(8),
              ),
              alignment: Alignment.center,
              child: Icon(
                group.icon,
                size: 15,
                color: theme.isDark
                    ? theme.primaryGreen
                    : const Color(0xFF15803D),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                _reportGroupTitle(_l10n, group.filter, group.title),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: theme.isDark
                      ? theme.primaryText
                      : const Color(0xFF0F3F2B),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: theme.isDark
                    ? theme.primaryGreen.withValues(alpha: 0.16)
                    : const Color(0xFFECFDF5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '${group.items.length}',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: theme.isDark
                      ? theme.primaryGreen
                      : const Color(0xFF15803D),
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Divider(height: 1, color: theme.border),
            ),
          ],
        ),
        const SizedBox(height: 14),
        LayoutBuilder(
          builder: (context, constraints) {
            final isMobileList = screenWidth < 850;
            if (isMobileList) {
              return Column(
                children: [
                  for (var i = 0; i < group.items.length; i++) ...[
                    if (i > 0) const SizedBox(height: 10),
                    () {
                      final item = group.items[i];
                      return Material(
                        color: theme.isDark ? theme.cardSurface : Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        child: InkWell(
                          onTap: () => _openReportDetailModal(
                            item,
                            totalIncome,
                            totalExpenses,
                          ),
                          borderRadius: BorderRadius.circular(14),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: theme.border,
                              ),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    color: theme.isDark
                                        ? theme.primaryGreen.withValues(
                                            alpha: 0.16,
                                          )
                                        : const Color(0xFFDCF2E4),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  alignment: Alignment.center,
                                  child: Icon(
                                    item.icon,
                                    size: 20,
                                    color: theme.isDark
                                        ? theme.primaryGreen
                                        : const Color(0xFF166534),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    _reportCardTitle(_l10n, item.title),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                      color: theme.primaryText,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Icon(
                                  Icons.chevron_right_rounded,
                                  size: 20,
                                  color: theme.secondaryText,
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }(),
                  ],
                ],
              );
            }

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
                      color: theme.isDark ? theme.cardSurface : Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: theme.border),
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
                                color: theme.isDark
                                    ? theme.primaryGreen.withValues(alpha: 0.16)
                                    : const Color(0xFFECFDF5),
                                borderRadius: BorderRadius.circular(9),
                              ),
                              alignment: Alignment.center,
                              child: Icon(
                                item.icon,
                                size: 16,
                                color: theme.isDark
                                    ? theme.primaryGreen
                                    : const Color(0xFF15803D),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    _reportCardTitle(_l10n, item.title),
                                    style: TextStyle(
                                      fontSize: 14.5,
                                      fontWeight: FontWeight.w800,
                                      color: theme.isDark
                                          ? theme.primaryText
                                          : const Color(0xFF0F3F2B),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    _reportCardDesc(
                                      _l10n,
                                      item.title,
                                      item.description,
                                    ),
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: theme.secondaryText,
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
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                                vertical: 2,
                              ),
                              child: Text(
                                _l10n?.reportViewReportArrow ?? 'View Report →',
                                style: const TextStyle(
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
          Row(
            children: [
              const Icon(
                LucideIcons.chartColumn,
                size: 16,
                color: Color(0xFF475569),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  _l10n?.reportIncomeVsExpenseTitle ?? 'Income vs Expense',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF0F172A),
                  ),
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
                  label: _l10n?.navIncome ?? 'Income',
                  amount: totalIncome,
                  ratio: totalIncome / maxBar,
                  color: const Color(0xFF16A34A),
                ),
                _barColumn(
                  label: _l10n?.navExpense ?? 'Expense',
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
              Expanded(
                child: Row(
                  children: [
                    const Icon(
                      LucideIcons.pieChart,
                      size: 16,
                      color: Color(0xFF475569),
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        _l10n?.reportCategoryBreakdown ?? 'Category Breakdown',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                    ),
                  ],
                ),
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
            Text(
              _l10n?.reportNoExpenseCats ??
                  'No expense categories recorded yet.',
              style: const TextStyle(fontSize: 12.5, color: Color(0xFF64748B)),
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

    final analyticsTheme = AppColors.of(context);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: analyticsTheme.isDark
            ? analyticsTheme.cardSurface
            : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: analyticsTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                LucideIcons.trendingUp,
                size: 18,
                color: Color(0xFF6D28D9),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  _l10n?.reportInteractiveAnalytics ?? 'Interactive Analytics',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w800,
                    color: analyticsTheme.primaryText,
                  ),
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
                Row(
                  children: [
                    const Icon(
                      LucideIcons.activity,
                      size: 16,
                      color: Color(0xFF475569),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        _l10n?.reportMonthlySavingsGrowth ??
                            'Monthly Savings Growth',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                LayoutBuilder(
                  builder: (context, constraints) {
                    const spacing = 10.0;
                    final tileW =
                        (constraints.maxWidth - spacing * (monthlyCols - 1)) /
                            monthlyCols;
                    return Wrap(
                      spacing: spacing,
                      runSpacing: spacing,
                      children: monthlyGrowth.map((m) {
                        final val = m.$2;
                        return Container(
                          width: tileW,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF8FAFC),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: const Color(0xFFE2E8F0)),
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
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
                    );
                  },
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
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    LucideIcons.fileText,
                    size: 18,
                    color: Color(0xFF6D28D9),
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      _l10n?.reportReportsEngine ?? 'Reports Engine',
                      style: const TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF0F172A),
                      ),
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
                SizedBox(
                  width: double.infinity,
                  child: Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 12,
                    runSpacing: 6,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            switch (_statementType) {
                              'Quarterly Report' =>
                                _l10n?.reportQuarterlyStmtSummary ??
                                    'Quarterly Statement Summary',
                              'Annual Report' =>
                                _l10n?.reportAnnualStmtSummary ??
                                    'Annual Statement Summary',
                              _ =>
                                _l10n?.reportMonthlyStmtSummary ??
                                    'Monthly Statement Summary',
                            },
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
                      Text(
                        _l10n?.reportGeneratedDynamic ??
                            'Generated dynamically via CLIKS Books',
                        style: const TextStyle(
                          fontSize: 11.5,
                          color: Color(0xFF64748B),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final cols = isMobile ? 2 : 4;
                    const spacing = 12.0;
                    final tileW =
                        (constraints.maxWidth - spacing * (cols - 1)) / cols;
                    return Wrap(
                      spacing: spacing,
                      runSpacing: spacing,
                      children: [
                        SizedBox(
                          width: tileW,
                          child: _engineMiniCard(
                            _l10n?.reportIncomeSummaryUpper ?? 'INCOME SUMMARY',
                            '₹${_formatCommaDouble(totalIncome)}',
                            const Color(0xFF16A34A),
                          ),
                        ),
                        SizedBox(
                          width: tileW,
                          child: _engineMiniCard(
                            _l10n?.reportExpenseSummaryUpper ??
                                'EXPENSE SUMMARY',
                            '₹${_formatCommaDouble(totalExpenses)}',
                            const Color(0xFFEF4444),
                          ),
                        ),
                        SizedBox(
                          width: tileW,
                          child: _engineMiniCard(
                            _l10n?.reportSavingsSummaryUpper ??
                                'SAVINGS SUMMARY',
                            '${netSavings < 0 ? '-' : ''}₹${_formatCommaDouble(netSavings.abs())}',
                            const Color(0xFF7C3AED),
                          ),
                        ),
                        SizedBox(
                          width: tileW,
                          child: _engineMiniCard(
                            _l10n?.reportBudgetSummaryUpper ?? 'BUDGET SUMMARY',
                            '₹0',
                            const Color(0xFF0F172A),
                          ),
                        ),
                      ],
                    );
                  },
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
                          child: Row(
                            children: [
                              Expanded(
                                flex: 2,
                                child: _TblHead(_l10n?.incomeFieldDate ?? 'Date'),
                              ),
                              Expanded(
                                flex: 2,
                                child: _TblHead(_l10n?.reportColType ?? 'Type'),
                              ),
                              Expanded(
                                flex: 4,
                                child: _TblHead(
                                  _l10n?.reportCsvColTitle ?? 'Title',
                                ),
                              ),
                              Expanded(
                                flex: 2,
                                child: _TblHead(
                                  _l10n?.incomeCategoryLabel ?? 'Category',
                                ),
                              ),
                              Expanded(
                                flex: 2,
                                child: Align(
                                  alignment: Alignment.centerRight,
                                  child: _TblHead(
                                    _l10n?.incomeFieldAmount ?? 'Amount',
                                  ),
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
          Align(
            alignment: Alignment.centerRight,
            child: Wrap(
              alignment: WrapAlignment.end,
              spacing: 10,
              runSpacing: 8,
              children: [
                OutlinedButton.icon(
                  onPressed: () => _showFeedback(
                    _l10n?.reportStmtCsvExported(
                          '$_statementMonth $_statementYear',
                        ) ??
                        '$_statementMonth $_statementYear CSV exported.',
                  ),
                  icon: const Icon(LucideIcons.download, size: 14),
                  label: Text(_l10n?.reportExportCsv ?? 'Export CSV'),
                ),
                OutlinedButton.icon(
                  onPressed: () => _showFeedback(
                    _l10n?.reportStmtExcelExported(
                          '$_statementMonth $_statementYear',
                        ) ??
                        '$_statementMonth $_statementYear Excel exported.',
                  ),
                  icon: const Icon(LucideIcons.download, size: 14),
                  label: Text(_l10n?.reportExportExcel ?? 'Export Excel'),
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    final l10n = _l10n;
                    final reportsData =
                        ref.read(booksReportsProvider).valueOrNull ??
                        const BooksReportsData.empty();
                    final totalInc = reportsData.incomes.fold<double>(
                      0.0,
                      (sum, r) => sum + r.amount,
                    );
                    final totalExp = reportsData.expenses.fold<double>(
                      0.0,
                      (sum, e) => sum + e.amount,
                    );
                    final period = '$_statementMonth $_statementYear';
                    _openReportDownloadDialog(
                      title:
                          l10n?.reportMonthlyStatementTitle(period) ??
                          'Monthly Statement ($period)',
                      description:
                          l10n?.reportMonthlyStatementDesc(period) ??
                          'Monthly financial statement for $period.',
                      totalIncome: totalInc,
                      totalExpenses: totalExp,
                      reportsData: reportsData,
                      customFilename:
                          'Monthly_Statement_${_statementMonth}_$_statementYear.pdf',
                    );
                  },
                  icon: const Icon(LucideIcons.download, size: 14),
                  label: Text(_l10n?.reportExportPdf ?? 'Export PDF'),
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
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      softWrap: false,
      style: const TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.35,
        color: Color(0xFF475569),
      ),
    );
  }
}

class _ReportDonutPainter extends CustomPainter {
  const _ReportDonutPainter({
    required this.values,
    required this.colors,
  });

  final List<double> values;
  final List<Color> colors;

  @override
  void paint(Canvas canvas, Size size) {
    final total = values.fold<double>(0.0, (s, v) => s + (v > 0 ? v : 0.0));
    if (total <= 0) return;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.shortestSide - 22) / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);
    var startAngle = -1.5707963267948966;

    for (var i = 0; i < values.length; i++) {
      final v = values[i];
      if (v <= 0) continue;
      final sweep = (v / total) * 6.283185307179586;
      final paint = Paint()
        ..color = colors[i % colors.length]
        ..style = PaintingStyle.stroke
        ..strokeWidth = 22
        ..strokeCap = StrokeCap.butt;
      canvas.drawArc(rect, startAngle, sweep, false, paint);
      startAngle += sweep;
    }
  }

  @override
  bool shouldRepaint(covariant _ReportDonutPainter oldDelegate) {
    return oldDelegate.values != values || oldDelegate.colors != colors;
  }
}


enum _VisualizationView { tabular, graph, split }

enum _ChartType { bar, line, pie }

class _ReportDetailDialog extends StatefulWidget {
  final _ReportCardItem item;
  final double totalIncome;
  final double totalExpenses;
  final List<IncomeRecord> incomeRecords;
  final List<AccountingEntry> accountingEntries;
  final BooksReportsData reportsData;
  final String Function(double) formatCommaDouble;
  final void Function(String format) onExport;

  const _ReportDetailDialog({
    required this.item,
    required this.totalIncome,
    required this.totalExpenses,
    required this.incomeRecords,
    required this.accountingEntries,
    required this.reportsData,
    required this.formatCommaDouble,
    required this.onExport,
  });

  @override
  State<_ReportDetailDialog> createState() => _ReportDetailDialogState();
}

class _ReportDetailDialogState extends State<_ReportDetailDialog> {
  DateTime? _startDate;
  DateTime? _endDate;
  String _selectedFilterOption = 'All';
  String _selectedFinancialYear = 'All Financial Years';
  String _selectedTaxRegime = 'All Regimes';
  _VisualizationView _viewMode = _VisualizationView.split;
  _ChartType _chartType = _ChartType.bar;

  bool get _isIncomeStatement => widget.item.title == 'Income Statement';
  bool get _isExpenseStatement => widget.item.title == 'Expense Statement';
  bool get _isIncomeVsExpense => widget.item.title == 'Income vs Expense';
  bool get _isCategoryExpenses =>
      widget.item.title == 'Category-wise Expenses';
  bool get _isIncomeSourceAnalysis =>
      widget.item.title == 'Income Source Analysis';
  bool get _isAccountBalance => widget.item.title == 'Account Balance Report';
  bool get _isInvestmentReport =>
      widget.item.title == 'Investment Performance' ||
      widget.item.title == 'Investment Portfolio';
  bool get _isTaxReport =>
      widget.item.title == 'Tax & Deductions Report' ||
      widget.item.title == 'TDS & Tax Payment Report';
  bool get _isRenewalStatus => widget.item.title == 'Renewal Status Report';
  bool get _isUpcomingRenewalCosts =>
      widget.item.title == 'Upcoming Renewal Costs';
  bool get _isBillsScheduledPayments =>
      widget.item.title == 'Bills & Scheduled Payments';
  bool get _isTransactionStatement =>
      widget.item.title == 'Transaction Statement';
  bool get _isReceivablesReport => widget.item.title == 'Receivables Report';
  bool get _isPayablesReport => widget.item.title == 'Payables Report';
  bool get _isPersonalLending =>
      widget.item.title == 'Personal Lending Statement';
  bool get _isSplitCollectReport =>
      widget.item.title == 'Split & Collect Report';
  bool get _isPaymentsTransactionsModule =>
      _isTransactionStatement ||
      _isReceivablesReport ||
      _isPayablesReport ||
      _isPersonalLending ||
      _isSplitCollectReport;

  String get _filterDefaultLabel =>
      (_isExpenseStatement || _isCategoryExpenses)
      ? 'All Categories'
      : ((_isIncomeStatement || _isIncomeSourceAnalysis)
            ? 'All Sources'
            : (_isBillsScheduledPayments ? 'All Statuses' : 'All Records'));

  @override
  void initState() {
    super.initState();
    _selectedFilterOption = _filterDefaultLabel;
    if (_isCategoryExpenses || _isIncomeSourceAnalysis || _isRenewalStatus) {
      _chartType = _ChartType.pie;
    }
  }

  List<String> get _filterOptions {
    if (_isExpenseStatement || _isCategoryExpenses) {
      final cats = widget.accountingEntries.map((e) => e.category).toSet();
      return ['All Categories', ...cats];
    }
    if (_isIncomeStatement || _isIncomeSourceAnalysis) {
      final sources = widget.incomeRecords.map((r) => r.sourceName).toSet();
      return ['All Sources', ...sources];
    }
    if (_isBillsScheduledPayments) {
      return const ['All Statuses', 'Upcoming', 'Completed', 'Overdue'];
    }
    return ['All Records'];
  }

  String _periodLabel() {
    final l = _l10n;
    if (_startDate == null && _endDate == null) {
      return l?.reportAllDates ?? 'All Dates';
    }
    final start = _startDate != null
        ? _dmy(_startDate!)
        : (l?.reportStart ?? 'Start');
    final end = _endDate != null ? _dmy(_endDate!) : (l?.reportEnd ?? 'End');
    return '$start ${l?.reportTo ?? 'to'} $end';
  }

  AppLocalizations? get _l10n =>
      Localizations.of<AppLocalizations>(context, AppLocalizations);

  String _filterOptionLabel(AppLocalizations? l, String opt) => switch (opt) {
    'All Financial Years' => l?.reportAllFinancialYears ?? opt,
    'All Regimes' => l?.reportAllRegimes ?? opt,
    'New Regime' => l?.reportNewRegime ?? opt,
    'Old Regime' => l?.reportOldRegime ?? opt,
    'All Categories' => l?.reportAllCategories ?? opt,
    'All Sources' => l?.reportAllSources ?? opt,
    'All Statuses' => l?.reportAllStatuses ?? opt,
    'All Records' => l?.reportAllRecords ?? opt,
    'Upcoming' => l?.reportStatusUpcoming ?? opt,
    'Completed' => l?.reportStatusCompleted ?? opt,
    'Overdue' => l?.reportStatusOverdue ?? opt,
    _ => opt,
  };

  String _dmy(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}-${d.month.toString().padLeft(2, '0')}-${d.year}';

  String _displayDate(DateTime d) {
    const months = [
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
    return '${d.day.toString().padLeft(2, '0')} ${months[d.month - 1]} ${d.year}';
  }

  bool _inDateRange(DateTime? d) {
    if (d == null) return _startDate == null && _endDate == null;
    if (_startDate != null && d.isBefore(_startDate!)) return false;
    if (_endDate != null && d.isAfter(_endDate!)) return false;
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final filteredIncomes = widget.incomeRecords.where((r) {
      if (!_inDateRange(r.date)) return false;
      if (_isIncomeStatement &&
          _selectedFilterOption != 'All Sources' &&
          r.sourceName != _selectedFilterOption) {
        return false;
      }
      return true;
    }).toList();

    final filteredExpenses = widget.accountingEntries.where((e) {
      if (_isExpenseStatement &&
          _selectedFilterOption != 'All Categories' &&
          e.category != _selectedFilterOption) {
        return false;
      }
      return true;
    }).toList();

    final incomeTotal = filteredIncomes.fold<double>(
      0.0,
      (sum, r) => sum + r.amount,
    );
    final expenseTotal = filteredExpenses.fold<double>(
      0.0,
      (sum, e) => sum + e.amount,
    );
    final netSavings = incomeTotal - expenseTotal;

    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1060, maxHeight: 740),
        child: Column(
          children: [
            // 1. Header
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 18, 16, 14),
              child: Row(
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
                      widget.item.icon,
                      size: 18,
                      color: const Color(0xFF15803D),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _reportCardTitle(_l10n, widget.item.title),
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF0F3F2B),
                          ),
                        ),
                        Text(
                          _reportCardDesc(
                            _l10n,
                            widget.item.title,
                            widget.item.description,
                          ),
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(LucideIcons.x, size: 18),
                    color: const Color(0xFF64748B),
                  ),
                ],
              ),
            ),
            const Divider(height: 1, color: Color(0xFFE2E8F0)),

            // 2. Scrollable Body
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Period + Filter Bar
                    if (_isTaxReport ||
                        _isIncomeStatement ||
                        _isExpenseStatement ||
                        _isIncomeVsExpense ||
                        _isCategoryExpenses ||
                        _isIncomeSourceAnalysis)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF8FAFC),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: const Color(0xFFE2E8F0)),
                        ),
                        child: _isTaxReport
                            ? Wrap(
                                spacing: 10,
                                runSpacing: 10,
                                children: [
                                  _inlineDropdown(
                                    value: _selectedFinancialYear,
                                    items: const [
                                      'All Financial Years',
                                      'FY 2026-27',
                                      'FY 2025-26',
                                    ],
                                    onChanged: (v) => setState(
                                      () => _selectedFinancialYear = v,
                                    ),
                                  ),
                                  _inlineDropdown(
                                    value: _selectedTaxRegime,
                                    items: const [
                                      'All Regimes',
                                      'New Regime',
                                      'Old Regime',
                                    ],
                                    onChanged: (v) =>
                                        setState(() => _selectedTaxRegime = v),
                                  ),
                                ],
                              )
                            : LayoutBuilder(
                                builder: (context, constraints) {
                                  final isNarrow = constraints.maxWidth < 460;
                                  final startBtn = _dateButton(
                                    label: _startDate == null
                                        ? (_l10n?.reportDatePlaceholder ??
                                              'dd-mm-yyyy')
                                        : _dmy(_startDate!),
                                    onTap: () async {
                                      final p = await showDatePicker(
                                        context: context,
                                        initialDate:
                                            _startDate ?? DateTime.now(),
                                        firstDate: DateTime(2020),
                                        lastDate: DateTime(2035),
                                      );
                                      if (p != null) {
                                        setState(() => _startDate = p);
                                      }
                                    },
                                  );
                                  final endBtn = _dateButton(
                                    label: _endDate == null
                                        ? (_l10n?.reportDatePlaceholder ??
                                              'dd-mm-yyyy')
                                        : _dmy(_endDate!),
                                    onTap: () async {
                                      final p = await showDatePicker(
                                        context: context,
                                        initialDate: _endDate ?? DateTime.now(),
                                        firstDate: DateTime(2020),
                                        lastDate: DateTime(2035),
                                      );
                                      if (p != null) {
                                        setState(() => _endDate = p);
                                      }
                                    },
                                  );
                                  final hasDropdown = !_isIncomeVsExpense &&
                                      !_isRenewalStatus &&
                                      !_isUpcomingRenewalCosts &&
                                      !_isPaymentsTransactionsModule;
                                  final dropdown = hasDropdown
                                      ? _inlineDropdown(
                                          value: _filterOptions.contains(
                                            _selectedFilterOption,
                                          )
                                              ? _selectedFilterOption
                                              : _filterOptions.first,
                                          items: _filterOptions,
                                          onChanged: (v) => setState(
                                            () => _selectedFilterOption = v,
                                          ),
                                        )
                                      : null;

                                  if (isNarrow) {
                                    return Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.stretch,
                                      children: [
                                        Row(
                                          children: [
                                            const Icon(
                                              LucideIcons.calendar,
                                              size: 15,
                                              color: Color(0xFF475569),
                                            ),
                                            const SizedBox(width: 6),
                                            Text(
                                              _l10n?.reportPeriod ?? 'Period',
                                              style: const TextStyle(
                                                fontSize: 12.5,
                                                fontWeight: FontWeight.w600,
                                                color: Color(0xFF334155),
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 8),
                                        Row(
                                          children: [
                                            Expanded(child: startBtn),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 8,
                                                  ),
                                              child: Text(
                                                _l10n?.reportTo ?? 'to',
                                                style: const TextStyle(
                                                  fontSize: 12,
                                                  color: Color(0xFF64748B),
                                                ),
                                              ),
                                            ),
                                            Expanded(child: endBtn),
                                          ],
                                        ),
                                        if (dropdown != null ||
                                            _startDate != null ||
                                            _endDate != null) ...[
                                          const SizedBox(height: 8),
                                          Row(
                                            children: [
                                              if (dropdown != null)
                                                Expanded(child: dropdown),
                                              if (_startDate != null ||
                                                  _endDate != null) ...[
                                                if (dropdown != null)
                                                  const SizedBox(width: 8),
                                                TextButton(
                                                  onPressed: () => setState(() {
                                                    _startDate = null;
                                                    _endDate = null;
                                                  }),
                                                  child: Text(
                                                    _l10n?.peopleClear ??
                                                        'Clear',
                                                  ),
                                                ),
                                              ],
                                            ],
                                          ),
                                        ],
                                      ],
                                    );
                                  }

                                  return Wrap(
                                    spacing: 10,
                                    runSpacing: 10,
                                    crossAxisAlignment:
                                        WrapCrossAlignment.center,
                                    children: [
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          const Icon(
                                            LucideIcons.calendar,
                                            size: 15,
                                            color: Color(0xFF475569),
                                          ),
                                          const SizedBox(width: 6),
                                          Text(
                                            '${_l10n?.reportPeriod ?? 'Period'}:',
                                            style: const TextStyle(
                                              fontSize: 12.5,
                                              fontWeight: FontWeight.w600,
                                              color: Color(0xFF334155),
                                            ),
                                          ),
                                        ],
                                      ),
                                      startBtn,
                                      Text(
                                        _l10n?.reportTo ?? 'to',
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: Color(0xFF64748B),
                                        ),
                                      ),
                                      endBtn,
                                      ?dropdown,
                                      if (_startDate != null ||
                                          _endDate != null)
                                        TextButton(
                                          onPressed: () => setState(() {
                                            _startDate = null;
                                            _endDate = null;
                                          }),
                                          child: Text(
                                            _l10n?.peopleClear ?? 'Clear',
                                          ),
                                        ),
                                    ],
                                  );
                                },
                              ),
                      ),
                    const SizedBox(height: 12),

                    // Visualization View Bar
                    SizedBox(
                      width: double.infinity,
                      child: Wrap(
                        alignment: WrapAlignment.spaceBetween,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 10,
                        runSpacing: 8,
                        children: [
                          Text(
                            _l10n?.reportVisualizationView ??
                                'Visualization view',
                            style: const TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF475569),
                            ),
                          ),
                          Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: [
                              _viewToggleBtn(
                                _l10n?.reportTabularView ?? 'Tabular View',
                                _VisualizationView.tabular,
                              ),
                              _viewToggleBtn(
                                _l10n?.reportIntegratedGraphView ??
                                    'Integrated Graph View',
                                _VisualizationView.graph,
                              ),
                              _viewToggleBtn(
                                _l10n?.reportDualSplitView ?? 'Dual Split View',
                                _VisualizationView.split,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Summary Pills
                    Wrap(
                      spacing: 10,
                      runSpacing: 8,
                      children: [
                        if (_isIncomeStatement) ...[
                          _summaryPill(
                            _l10n?.reportTotalRecordsColon ?? 'Total Records:',
                            '${filteredIncomes.length}',
                          ),
                          _summaryPill(
                            _l10n?.reportTotalIncomeColon ?? 'Total Income:',
                            '₹${widget.formatCommaDouble(incomeTotal)}',
                          ),
                        ] else if (_isExpenseStatement) ...[
                          _summaryPill(
                            _l10n?.reportTotalRecordsColon ?? 'Total Records:',
                            '${filteredExpenses.length}',
                          ),
                          _summaryPill(
                            _l10n?.reportTotalExpensesColon ?? 'Total Expenses:',
                            '₹${widget.formatCommaDouble(expenseTotal)}',
                          ),
                        ] else if (_isCategoryExpenses) ...[
                          _summaryPill(
                            _l10n?.reportCategoriesColon ?? 'Categories:',
                            '${filteredExpenses.map((e) => e.category).toSet().length}',
                          ),
                          _summaryPill(
                            _l10n?.reportTotalExpensesColon ?? 'Total Expenses:',
                            '₹${widget.formatCommaDouble(expenseTotal)}',
                          ),
                        ] else if (_isIncomeSourceAnalysis) ...[
                          _summaryPill(
                            _l10n?.reportSourcesColon ?? 'Sources:',
                            '${filteredIncomes.map((r) => r.sourceName).toSet().length}',
                          ),
                          _summaryPill(
                            _l10n?.reportTotalIncomeColon ?? 'Total Income:',
                            '₹${widget.formatCommaDouble(incomeTotal)}',
                          ),
                        ] else if (_isAccountBalance) ...[
                          _summaryPill(
                            _l10n?.reportTotalAccountsColon ?? 'Total Accounts:',
                            '${widget.reportsData.accounts.length}',
                          ),
                          _summaryPill(
                            _l10n?.reportTotalAvailBalColon ??
                                'Total Available Balance:',
                            '₹${widget.formatCommaDouble(widget.reportsData.accounts.fold<double>(0.0, (s, a) => s + BooksReportsRepository.toDouble(a['balance'] ?? a['current_balance'])))}',
                          ),
                        ] else if (_isInvestmentReport) ...[
                          () {
                            final invested = widget.reportsData.investments
                                .fold<double>(
                                  0.0,
                                  (s, x) =>
                                      s +
                                      BooksReportsRepository.toDouble(
                                        x['invested_amount'] ?? x['amount'],
                                      ),
                                );
                            final current = widget.reportsData.investments
                                .fold<double>(
                                  0.0,
                                  (s, x) =>
                                      s +
                                      BooksReportsRepository.toDouble(
                                        x['current_value'] ?? x['amount'],
                                      ),
                                );
                            final pl = current - invested;
                            final pct = invested > 0
                                ? (pl / invested) * 100
                                : 0.0;
                            return Wrap(
                              spacing: 10,
                              runSpacing: 8,
                              children: [
                                _summaryPill(
                                  _l10n?.reportTotalProfitLossColon ??
                                      'Total Profit / Loss:',
                                  '${pl < 0 ? '-' : ''}₹${widget.formatCommaDouble(pl.abs())}',
                                ),
                                _summaryPill(
                                  _l10n?.reportOverallReturnColon ??
                                      'Overall Return:',
                                  '${pct >= 0 ? '+' : ''}${pct.toStringAsFixed(2)}%',
                                ),
                              ],
                            );
                          }(),
                        ] else if (_isTaxReport) ...[
                          _summaryPill(
                            _l10n?.reportTaxYearsColon ?? 'Tax Years:',
                            '${widget.reportsData.taxes.length}',
                          ),
                          _summaryPill(
                            _l10n?.reportTotalEstTaxColon ??
                                'Total Estimated Tax:',
                            '₹${widget.formatCommaDouble(widget.reportsData.taxes.fold<double>(0.0, (s, t) => s + BooksReportsRepository.toDouble(t['estimated_tax'] ?? t['tax_amount'])))}',
                          ),
                        ] else if (_isRenewalStatus) ...[
                          _summaryPill(
                            _l10n?.reportActiveColon ?? 'Active:',
                            '${widget.reportsData.renewals.where((r) => BooksReportsRepository.toStr(r['status'], 'active').toLowerCase() == 'active').length}',
                          ),
                          _summaryPill(
                            _l10n?.reportExpiringSoonColon ?? 'Expiring Soon:',
                            '${widget.reportsData.renewals.where((r) => BooksReportsRepository.toStr(r['status']).toLowerCase().contains('expiring')).length}',
                          ),
                          _summaryPill(
                            _l10n?.reportExpiredColon ?? 'Expired:',
                            '${widget.reportsData.renewals.where((r) => BooksReportsRepository.toStr(r['status']).toLowerCase() == 'expired').length}',
                          ),
                        ] else if (_isUpcomingRenewalCosts) ...[
                          _summaryPill(
                            _l10n?.reportUpcomingRenewalsColon ??
                                'Upcoming Renewals:',
                            '${widget.reportsData.renewals.length}',
                          ),
                          _summaryPill(
                            _l10n?.reportExpectedRenewalCostColon ??
                                'Expected Renewal Cost:',
                            '₹${widget.formatCommaDouble(widget.reportsData.renewals.fold<double>(0.0, (s, r) => s + BooksReportsRepository.toDouble(r['amount'] ?? r['expected_cost'])))}',
                          ),
                        ] else if (_isBillsScheduledPayments) ...[
                          _summaryPill(
                            _l10n?.reportUpcomingColon ?? 'Upcoming:',
                            '₹${widget.formatCommaDouble(widget.reportsData.plannedPayments.where((p) => BooksReportsRepository.toStr(p['status'], 'pending').toLowerCase() != 'completed' && BooksReportsRepository.toStr(p['status']).toLowerCase() != 'overdue').fold<double>(0.0, (s, p) => s + BooksReportsRepository.toDouble(p['amount'])))}',
                          ),
                          _summaryPill(
                            _l10n?.reportCompletedColon ?? 'Completed:',
                            '₹${widget.formatCommaDouble(widget.reportsData.plannedPayments.where((p) => BooksReportsRepository.toStr(p['status']).toLowerCase() == 'completed').fold<double>(0.0, (s, p) => s + BooksReportsRepository.toDouble(p['amount'])))}',
                          ),
                          _summaryPill(
                            _l10n?.reportOverdueColon ?? 'Overdue:',
                            '₹${widget.formatCommaDouble(widget.reportsData.plannedPayments.where((p) => BooksReportsRepository.toStr(p['status']).toLowerCase() == 'overdue').fold<double>(0.0, (s, p) => s + BooksReportsRepository.toDouble(p['amount'])))}',
                          ),
                        ] else if (_isTransactionStatement) ...[
                          _summaryPill(
                            _l10n?.reportTotalTxnsColon ?? 'Total Transactions:',
                            '${widget.reportsData.transactions.length}',
                          ),
                          _summaryPill(
                            _l10n?.reportTotalVolumeColon ?? 'Total Volume:',
                            '₹${widget.formatCommaDouble(widget.reportsData.transactions.fold<double>(0.0, (s, t) => s + BooksReportsRepository.toDouble(t['amount'])))}',
                          ),
                        ] else if (_isReceivablesReport) ...[
                          _summaryPill(
                            _l10n?.reportTotalRecordsColon ?? 'Total Records:',
                            '${widget.reportsData.peopleTransactions.where((t) => BooksReportsRepository.toStr(t['type']).toLowerCase().contains('receiv') || BooksReportsRepository.toStr(t['direction']).toLowerCase() == 'lent').length}',
                          ),
                          _summaryPill(
                            _l10n?.reportTotalOutstandingColon ??
                                'Total Outstanding:',
                            '₹${widget.formatCommaDouble(widget.reportsData.peopleTransactions.where((t) => BooksReportsRepository.toStr(t['type']).toLowerCase().contains('receiv') || BooksReportsRepository.toStr(t['direction']).toLowerCase() == 'lent').fold<double>(0.0, (s, t) => s + BooksReportsRepository.toDouble(t['outstanding'] ?? t['amount'])))}',
                          ),
                        ] else if (_isPayablesReport) ...[
                          _summaryPill(
                            _l10n?.reportTotalObligationsColon ??
                                'Total Obligations:',
                            '${widget.reportsData.debts.length}',
                          ),
                          _summaryPill(
                            _l10n?.reportTotalOutPayablesColon ??
                                'Total Outstanding Payables:',
                            '₹${widget.formatCommaDouble(widget.reportsData.debts.fold<double>(0.0, (s, d) => s + BooksReportsRepository.toDouble(d['outstanding'] ?? d['amount'])))}',
                          ),
                        ] else if (_isPersonalLending) ...[
                          () {
                            final lent = widget.reportsData.peopleTransactions
                                .where(
                                  (t) =>
                                      BooksReportsRepository.toStr(
                                        t['direction'],
                                      ).toLowerCase() ==
                                      'lent',
                                )
                                .fold<double>(
                                  0.0,
                                  (s, t) =>
                                      s +
                                      BooksReportsRepository.toDouble(
                                        t['amount'],
                                      ),
                                );
                            final borrowed = widget
                                .reportsData
                                .peopleTransactions
                                .where(
                                  (t) =>
                                      BooksReportsRepository.toStr(
                                        t['direction'],
                                      ).toLowerCase() ==
                                      'borrowed',
                                )
                                .fold<double>(
                                  0.0,
                                  (s, t) =>
                                      s +
                                      BooksReportsRepository.toDouble(
                                        t['amount'],
                                      ),
                                );
                            final net = lent - borrowed;
                            return Wrap(
                              spacing: 10,
                              runSpacing: 8,
                              children: [
                                _summaryPill(
                                  _l10n?.reportTotalLentColon ?? 'Total Lent:',
                                  '₹${widget.formatCommaDouble(lent)}',
                                ),
                                _summaryPill(
                                  _l10n?.reportTotalBorrowedColon ??
                                      'Total Borrowed:',
                                  '₹${widget.formatCommaDouble(borrowed)}',
                                ),
                                _summaryPill(
                                  _l10n?.reportNetPositionColon ??
                                      'Net Position:',
                                  '${net < 0 ? '-' : ''}₹${widget.formatCommaDouble(net.abs())}',
                                ),
                              ],
                            );
                          }(),
                        ] else if (_isSplitCollectReport) ...[
                          _summaryPill(
                            _l10n?.reportTotalSharedColon ?? 'Total Shared:',
                            '₹${widget.formatCommaDouble(widget.reportsData.splitExpenses.fold<double>(0.0, (s, x) => s + BooksReportsRepository.toDouble(x['total_amount'] ?? x['amount'])))}',
                          ),
                          _summaryPill(
                            _l10n?.reportPendingSettlementsColon ??
                                'Pending Settlements:',
                            '₹${widget.formatCommaDouble(widget.reportsData.splitExpenses.fold<double>(0.0, (s, x) => s + BooksReportsRepository.toDouble(x['pending_amount'])))}',
                          ),
                        ] else ...[
                          _summaryPill(
                            _l10n?.reportTotalIncomeColon ?? 'Total Income:',
                            '₹${widget.formatCommaDouble(incomeTotal)}',
                          ),
                          _summaryPill(
                            _l10n?.reportTotalExpensesColon ?? 'Total Expenses:',
                            '₹${widget.formatCommaDouble(expenseTotal)}',
                          ),
                          _summaryPill(
                            _l10n?.reportNetSavingsColon ?? 'Net Savings:',
                            '${netSavings < 0 ? '-' : ''}₹${widget.formatCommaDouble(netSavings.abs())}',
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 14),

                    // Main Content (Chart + Table)
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final isWide = constraints.maxWidth >= 780;
                        final chartWidget = _buildChartCard(
                          incomeTotal,
                          expenseTotal,
                          filteredIncomes,
                          filteredExpenses,
                        );
                        final tableWidget = _buildTableCard(
                          filteredIncomes,
                          filteredExpenses,
                          incomeTotal,
                          expenseTotal,
                          netSavings,
                        );

                        if (_viewMode == _VisualizationView.tabular) {
                          return tableWidget;
                        }
                        if (_viewMode == _VisualizationView.graph) {
                          return chartWidget;
                        }
                        if (isWide) {
                          return Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(flex: 5, child: chartWidget),
                              const SizedBox(width: 16),
                              Expanded(flex: 6, child: tableWidget),
                            ],
                          );
                        }
                        return Column(
                          children: [
                            chartWidget,
                            const SizedBox(height: 14),
                            tableWidget,
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),

            // 3. Footer
            const Divider(height: 1, color: Color(0xFFE2E8F0)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final isNarrow = constraints.maxWidth < 460;
                  final l = _l10n;
                  final periodText = Text(
                    _isTaxReport
                        ? (l?.reportPeriodLabel(
                                _selectedFinancialYear == 'All Financial Years'
                                    ? (l.reportAllFinancialYears)
                                    : _selectedFinancialYear,
                              ) ??
                              'Period: $_selectedFinancialYear')
                        : (l?.reportPeriodLabel(_periodLabel()) ??
                              'Period: ${_periodLabel()}'),
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF64748B),
                    ),
                  );
                  final pdfBtn = ElevatedButton.icon(
                    onPressed: () => widget.onExport('PDF'),
                    icon: const Icon(LucideIcons.download, size: 14),
                    label: Text(l?.reportExportPdf ?? 'Export PDF'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF14532D),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  );
                  final csvBtn = OutlinedButton.icon(
                    onPressed: () => widget.onExport('CSV'),
                    icon: const Icon(LucideIcons.fileText, size: 14),
                    label: Text(l?.reportExportCsv ?? 'Export CSV'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  );
                  final excelBtn = OutlinedButton.icon(
                    onPressed: () => widget.onExport('Excel'),
                    icon: const Icon(LucideIcons.fileSpreadsheet, size: 14),
                    label: Text(l?.reportExportExcel ?? 'Export Excel'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  );
                  final printBtn = OutlinedButton.icon(
                    onPressed: () => widget.onExport('Print'),
                    icon: const Icon(LucideIcons.printer, size: 14),
                    label: Text(l?.reportPrint ?? 'Print'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  );

                  if (isNarrow) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        periodText,
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(child: pdfBtn),
                            const SizedBox(width: 8),
                            Expanded(child: csvBtn),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(child: excelBtn),
                            const SizedBox(width: 8),
                            Expanded(child: printBtn),
                          ],
                        ),
                      ],
                    );
                  }

                  return Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 12,
                    runSpacing: 10,
                    children: [
                      periodText,
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [pdfBtn, csvBtn, excelBtn, printBtn],
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _inlineDropdown({
    required String value,
    required List<String> items,
    required ValueChanged<String> onChanged,
  }) {
    return Container(
      height: 36,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          style: const TextStyle(
            fontSize: 12.5,
            color: Color(0xFF0F172A),
            fontWeight: FontWeight.w600,
          ),
          items: items
              .map(
                (o) => DropdownMenuItem(
                  value: o,
                  child: Text(_filterOptionLabel(_l10n, o)),
                ),
              )
              .toList(),
          onChanged: (v) {
            if (v != null) onChanged(v);
          },
        ),
      ),
    );
  }

  Widget _dateButton({required String label, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        height: 36,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: const TextStyle(fontSize: 12.5, color: Color(0xFF334155)),
            ),
            const SizedBox(width: 8),
            const Icon(
              LucideIcons.calendar,
              size: 14,
              color: Color(0xFF64748B),
            ),
          ],
        ),
      ),
    );
  }

  Widget _viewToggleBtn(String label, _VisualizationView view) {
    final active = _viewMode == view;
    return InkWell(
      onTap: () => setState(() => _viewMode = view),
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: active ? const Color(0xFFF0FDF4) : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: active ? const Color(0xFF166534) : Colors.transparent,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: active ? FontWeight.w700 : FontWeight.w500,
            color: active ? const Color(0xFF14532D) : const Color(0xFF475569),
          ),
        ),
      ),
    );
  }

  Widget _summaryPill(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '$label ',
            style: const TextStyle(fontSize: 12, color: Color(0xFF475569)),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w800,
              color: Color(0xFF0F3F2B),
            ),
          ),
        ],
      ),
    );
  }

  List<({String label, int count, double total})> _groupedCategoryExpenses(
    List<AccountingEntry> expenses,
  ) {
    final map = <String, ({int count, double total})>{};
    for (final e in expenses) {
      final key = e.category.trim().isEmpty ? 'General' : e.category.trim();
      final prev = map[key] ?? (count: 0, total: 0.0);
      map[key] = (count: prev.count + 1, total: prev.total + e.amount);
    }
    final list = map.entries
        .map((e) => (label: e.key, count: e.value.count, total: e.value.total))
        .toList();
    list.sort((a, b) => b.total.compareTo(a.total));
    return list;
  }

  List<({String label, int count, double total})> _groupedIncomeSources(
    List<IncomeRecord> incomes,
  ) {
    final map = <String, ({int count, double total})>{};
    for (final r in incomes) {
      final key = r.sourceName.trim().isEmpty ? 'Other' : r.sourceName.trim();
      final prev = map[key] ?? (count: 0, total: 0.0);
      map[key] = (count: prev.count + 1, total: prev.total + r.amount);
    }
    final list = map.entries
        .map((e) => (label: e.key, count: e.value.count, total: e.value.total))
        .toList();
    list.sort((a, b) => b.total.compareTo(a.total));
    return list;
  }

  static const _segmentPalette = <Color>[
    Color(0xFF166534),
    Color(0xFF059669),
    Color(0xFF2563EB),
    Color(0xFFD97706),
    Color(0xFF7C3AED),
    Color(0xFFDC2626),
    Color(0xFF0891B2),
    Color(0xFF4F46E5),
  ];

  Widget _buildChartCard(
    double incomeTotal,
    double expenseTotal,
    List<IncomeRecord> incomes,
    List<AccountingEntry> expenses,
  ) {
    final months = const [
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
    final monthlyVals = List<double>.filled(12, 0.0);
    if (_isIncomeStatement) {
      for (final r in incomes) {
        monthlyVals[r.date.month - 1] += r.amount;
      }
    } else if (_isExpenseStatement) {
      monthlyVals[11] = expenseTotal;
    } else {
      monthlyVals[11] = incomeTotal > expenseTotal ? incomeTotal : expenseTotal;
    }
    final maxVal = monthlyVals.fold<double>(
      1.0,
      (m, v) => v > m ? v : m,
    );

    final isGroupedPieModule = _isCategoryExpenses || _isIncomeSourceAnalysis;
    final isEmptyAxisModule =
        _isAccountBalance ||
        _isInvestmentReport ||
        _isTaxReport ||
        _isUpcomingRenewalCosts ||
        _isReceivablesReport ||
        _isPayablesReport ||
        _isPersonalLending ||
        _isSplitCollectReport;
    final groupedItems = _isCategoryExpenses
        ? _groupedCategoryExpenses(expenses)
        : _isIncomeSourceAnalysis
        ? _groupedIncomeSources(incomes)
        : const <({String label, int count, double total})>[];
    final positiveSegments = groupedItems.where((g) => g.total > 0).toList();
    final zeroSegments = groupedItems.where((g) => g.total <= 0).toList();
    final groupedSum = positiveSegments.fold<double>(0.0, (s, g) => s + g.total);
    final zeroSum = zeroSegments.fold<double>(0.0, (s, g) => s + g.total);

    final showLineBtn =
        _isIncomeStatement ||
        _isExpenseStatement ||
        _isIncomeVsExpense ||
        _isUpcomingRenewalCosts ||
        _isTransactionStatement ||
        _isPersonalLending;
    final showPieBtn =
        !_isIncomeVsExpense &&
        !_isInvestmentReport &&
        !_isUpcomingRenewalCosts &&
        !_isPersonalLending;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              final isNarrow = constraints.maxWidth < 380;
              final titleRow = Row(
                children: [
                  Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: const Color(0xFFECFDF5),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    alignment: Alignment.center,
                    child: const Icon(
                      LucideIcons.chartColumn,
                      size: 15,
                      color: Color(0xFF15803D),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${widget.item.title} chart',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF0F3F2B),
                          ),
                        ),
                        Text(
                          _isTaxReport
                              ? (_selectedFinancialYear == 'All Financial Years'
                                    ? (_l10n?.reportAllFinancialYears ??
                                          _selectedFinancialYear)
                                    : _selectedFinancialYear)
                              : _periodLabel(),
                          style: const TextStyle(
                            fontSize: 11.5,
                            color: Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );

              final toggleBar = Container(
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _chartTypeBtn(
                      _l10n?.reportChartBar ?? 'Bar',
                      LucideIcons.chartColumn,
                      _ChartType.bar,
                    ),
                    if (showLineBtn)
                      _chartTypeBtn(
                        _l10n?.reportChartLine ?? 'Line',
                        LucideIcons.trendingUp,
                        _ChartType.line,
                      ),
                    if (showPieBtn)
                      _chartTypeBtn(
                        _l10n?.reportChartPie ?? 'Pie',
                        LucideIcons.pieChart,
                        _ChartType.pie,
                      ),
                  ],
                ),
              );

              if (isNarrow) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    titleRow,
                    const SizedBox(height: 10),
                    toggleBar,
                  ],
                );
              }

              return Row(
                children: [
                  Expanded(child: titleRow),
                  const SizedBox(width: 10),
                  toggleBar,
                ],
              );
            },
          ),
          const SizedBox(height: 12),
          if (!((isGroupedPieModule || _isRenewalStatus) &&
              _chartType == _ChartType.pie)) ...[
            Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: const Color(0xFF166534),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  _isAccountBalance
                      ? (_l10n?.reportAxisBalance ?? 'Balance')
                      : _isInvestmentReport
                      ? (_l10n?.reportAxisInvested ?? 'Invested')
                      : _isTaxReport
                      ? (_l10n?.reportAxisTaxableIncome ?? 'Taxable Income')
                      : _isUpcomingRenewalCosts
                      ? (_l10n?.reportAxisExpectedCost ?? 'Expected Cost')
                      : _isBillsScheduledPayments
                      ? (_l10n?.incomeFieldAmount ?? 'Amount')
                      : _isRenewalStatus
                      ? (_l10n?.reportAxisRenewals ?? 'Renewals')
                      : _isTransactionStatement
                      ? (_l10n?.reportAxisVolume ?? 'Volume')
                      : (_isReceivablesReport || _isPayablesReport)
                      ? (_l10n?.reportAxisOutstanding ?? 'Outstanding')
                      : _isPersonalLending
                      ? (_l10n?.incomeFieldAmount ?? 'Amount')
                      : _isSplitCollectReport
                      ? (_l10n?.reportAxisCollected ?? 'Collected')
                      : (_isExpenseStatement || _isCategoryExpenses)
                      ? (_l10n?.reportColExpenses ?? 'Expenses')
                      : (_l10n?.navIncome ?? 'Income'),
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (_isIncomeVsExpense ||
                    _isInvestmentReport ||
                    _isTaxReport ||
                    _isSplitCollectReport) ...[
                  const SizedBox(width: 14),
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: const Color(0xFF2563EB),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    _isInvestmentReport
                        ? (_l10n?.reportAxisCurrentValue ?? 'Current Value')
                        : _isTaxReport
                        ? (_l10n?.reportAxisEstimatedTax ?? 'Estimated Tax')
                        : _isSplitCollectReport
                        ? (_l10n?.reportAxisPending ?? 'Pending')
                        : (_l10n?.reportColExpenses ?? 'Expenses'),
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 16),
          ],
          if (isEmptyAxisModule)
            _buildEmptyAxisChart(
              yLabel: _isAccountBalance
                  ? (_l10n?.reportAxisBalance ?? 'Balance')
                  : _isInvestmentReport
                  ? (_l10n?.reportAxisInvested ?? 'Invested')
                  : _isUpcomingRenewalCosts
                  ? (_l10n?.reportAxisExpectedCost ?? 'Expected Cost')
                  : _isReceivablesReport || _isPayablesReport
                  ? (_l10n?.reportAxisOutstanding ?? 'Outstanding')
                  : _isPersonalLending
                  ? (_l10n?.incomeFieldAmount ?? 'Amount')
                  : _isSplitCollectReport
                  ? (_l10n?.reportAxisCollected ?? 'Collected')
                  : (_l10n?.reportAxisTaxableIncome ?? 'Taxable Income'),
              xLabel: _isAccountBalance
                  ? (_l10n?.reportAxisAccountName ?? 'Account Name')
                  : _isInvestmentReport
                  ? (_l10n?.reportAxisHolding ?? 'Holding')
                  : _isUpcomingRenewalCosts
                  ? (_l10n?.reportAxisRenewal ?? 'Renewal')
                  : _isReceivablesReport
                  ? (_l10n?.reportAxisPerson ?? 'Person')
                  : _isPayablesReport
                  ? (_l10n?.reportAxisLender ?? 'Lender / Counterparty')
                  : _isPersonalLending
                  ? (_l10n?.reportAxisDirection ?? 'Direction')
                  : _isSplitCollectReport
                  ? (_l10n?.reportAxisSplit ?? 'Split')
                  : (_l10n?.reportAxisFinancialYear ?? 'Financial Year'),
            )
          else if (_isTransactionStatement) ...[
            if (_chartType == _ChartType.pie)
              Column(
                children: [
                  SizedBox(
                    height: 136,
                    child: Center(
                      child: Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: const Color(0xFFCBD5E1),
                            width: 24,
                          ),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          _l10n?.reportNoData ?? 'No data',
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF64748B),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _l10n?.reportNoRecordsPeriod ??
                        'No records found for the selected period.',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF475569),
                    ),
                  ),
                ],
              )
            else
              _buildStatusAxisChart(
                yLabel: '',
                xLabel: '',
                statuses: const [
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
                ],
              ),
          ] else if (_isRenewalStatus || _isBillsScheduledPayments) ...[
            if (_chartType == _ChartType.pie)
              Column(
                children: [
                  SizedBox(
                    height: 136,
                    child: Center(
                      child: Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: const Color(0xFFCBD5E1),
                            width: 24,
                          ),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          _l10n?.reportNoData ?? 'No data',
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF64748B),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _l10n?.reportNoRecordsPeriod ??
                        'No records found for the selected period.',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF475569),
                    ),
                  ),
                ],
              )
            else if (_isBillsScheduledPayments)
              _buildStatusAxisChart(
                yLabel: _l10n?.incomeFieldAmount ?? 'Amount',
                xLabel: _l10n?.reportAxisStatus ?? 'Status',
                statuses: [
                  _l10n?.reportStatusUpcoming ?? 'Upcoming',
                  _l10n?.reportStatusCompleted ?? 'Completed',
                  _l10n?.reportStatusOverdue ?? 'Overdue',
                ],
              )
            else
              _buildStatusAxisChart(
                yLabel: _l10n?.reportAxisRenewals ?? 'Renewals',
                xLabel: _l10n?.reportAxisStatus ?? 'Status',
                statuses: [
                  _l10n?.reportCardActive ?? 'Active',
                  _l10n?.reportStatusExpiringSoon ?? 'Expiring Soon',
                  _l10n?.reportStatusExpired ?? 'Expired',
                ],
              ),
          ] else if (isGroupedPieModule) ...[
            if (_chartType == _ChartType.pie)
              _buildGroupedDonutChart(
                positiveSegments: positiveSegments,
                zeroSegmentsCount: zeroSegments.length,
                zeroSum: zeroSum,
                totalSum: groupedSum,
              )
            else
              _buildGroupedBarChart(groupedItems),
          ] else
            SizedBox(
              height: 160,
              child: _chartType == _ChartType.pie
                  ? Center(
                      child: Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: const Color(0xFF166534),
                            width: 24,
                          ),
                        ),
                        alignment: Alignment.center,
                        child: const Text(
                          '100%',
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF0F3F2B),
                          ),
                        ),
                      ),
                    )
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: List.generate(12, (i) {
                        final h = ((monthlyVals[i] / maxVal) * 124).clamp(
                          3.0,
                          124.0,
                        );
                        return Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Container(
                                width: 12,
                                height: h,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF166534),
                                  borderRadius: BorderRadius.circular(3),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                months[i],
                                style: const TextStyle(
                                  fontSize: 10,
                                  color: Color(0xFF64748B),
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ),
            ),
          const SizedBox(height: 14),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _l10n?.reportAboutChart ?? 'About this chart',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF0F172A),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  _isCategoryExpenses
                      ? (_l10n?.reportChartDescCategoryExp ??
                            'See total spending in each expense category. Pie segments show each category\'s share of positive spending.')
                      : _isIncomeSourceAnalysis
                      ? (_l10n?.reportChartDescIncomeSrc ??
                            'Compare income from each source and see how much each contributes to the total.')
                      : _isAccountBalance
                      ? (_l10n?.reportChartDescAccountBal ??
                            'Compare available balances across the selected accounts.')
                      : _isInvestmentReport
                      ? (_l10n?.reportChartDescInvestment ??
                            'Compare the invested amount with the current value of each holding.')
                      : _isTaxReport
                      ? (_l10n?.reportChartDescTax ??
                            'Compare taxable income with estimated tax by financial year and selected regime.')
                      : _isRenewalStatus
                      ? (_l10n?.reportChartDescRenewalStatus ??
                            'Count renewals by active, expiring soon and expired status.')
                      : _isUpcomingRenewalCosts
                      ? (_l10n?.reportChartDescUpcomingRenewal ??
                            'Compare expected costs across upcoming renewals in the selected period.')
                      : _isBillsScheduledPayments
                      ? (_l10n?.reportChartDescBills ??
                            'Compare scheduled payment amounts by status for the selected dates.')
                      : _isTransactionStatement
                      ? (_l10n?.reportChartDescTxn ??
                            'Review transaction volume by month for the selected categories and date range.')
                      : _isReceivablesReport
                      ? (_l10n?.reportChartDescReceivables ??
                            'Compare outstanding balances owed to you by contact.')
                      : _isPayablesReport
                      ? (_l10n?.reportChartDescPayables ??
                            'Compare outstanding balances you owe to lenders and other counterparties.')
                      : _isPersonalLending
                      ? (_l10n?.reportChartDescLending ??
                            'Compare the total amounts lent and borrowed for the selected period and status.')
                      : _isSplitCollectReport
                      ? (_l10n?.reportChartDescSplit ??
                            'Compare amounts collected with balances still pending for each split.')
                      : _isExpenseStatement
                      ? (_l10n?.reportChartDescExpenseStmt ??
                            'Monthly totals show spending in the selected categories and date range.')
                      : _isIncomeVsExpense
                      ? (_l10n?.reportChartDescIncomeVsExp ??
                            'Compare income and expenses side by side for each month.')
                      : (_l10n?.reportChartDescIncomeStmt ??
                            'Monthly totals show income from the selected sources and date range.'),
                  style: const TextStyle(
                    fontSize: 11.5,
                    color: Color(0xFF64748B),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusAxisChart({
    required String yLabel,
    required String xLabel,
    required List<String> statuses,
  }) {
    const ticks = ['₹1,000', '₹750', '₹500', '₹250', '₹0'];
    return Column(
      children: [
        SizedBox(
          height: 136,
          child: Row(
            children: [
              RotatedBox(
                quarterTurns: 3,
                child: Text(
                  yLabel,
                  style: const TextStyle(
                    fontSize: 10,
                    color: Color(0xFF64748B),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: ticks
                      .map(
                        (t) => Row(
                          children: [
                            SizedBox(
                              width: 42,
                              child: Text(
                                t,
                                textAlign: TextAlign.right,
                                style: const TextStyle(
                                  fontSize: 9.5,
                                  color: Color(0xFF64748B),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Expanded(
                              child: Divider(
                                height: 1,
                                color: Color(0xFFF1F5F9),
                              ),
                            ),
                          ],
                        ),
                      )
                      .toList(),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        Padding(
          padding: const EdgeInsets.only(left: 62),
          child: Row(
            children: statuses
                .map(
                  (s) => Expanded(
                    child: Text(
                      s,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 10,
                        color: Color(0xFF64748B),
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ),
        const SizedBox(height: 2),
        Text(
          xLabel,
          style: const TextStyle(fontSize: 9.5, color: Color(0xFF64748B)),
        ),
        const SizedBox(height: 6),
        Text(
          _l10n?.reportNoRecordsPeriod ??
              'No records found for the selected period.',
          style: const TextStyle(fontSize: 12, color: Color(0xFF475569)),
        ),
      ],
    );
  }

  Widget _buildEmptyAxisChart({required String yLabel, required String xLabel}) {
    const ticks = ['₹1,000', '₹750', '₹500', '₹250', '₹0'];
    return Column(
      children: [
        SizedBox(
          height: 136,
          child: Row(
            children: [
              RotatedBox(
                quarterTurns: 3,
                child: Text(
                  yLabel,
                  style: const TextStyle(
                    fontSize: 10,
                    color: Color(0xFF64748B),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: ticks
                      .map(
                        (t) => Row(
                          children: [
                            SizedBox(
                              width: 42,
                              child: Text(
                                t,
                                textAlign: TextAlign.right,
                                style: const TextStyle(
                                  fontSize: 9.5,
                                  color: Color(0xFF64748B),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Expanded(
                              child: Divider(
                                height: 1,
                                color: Color(0xFFF1F5F9),
                              ),
                            ),
                          ],
                        ),
                      )
                      .toList(),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        Text(
          xLabel,
          style: const TextStyle(fontSize: 10, color: Color(0xFF64748B)),
        ),
        const SizedBox(height: 6),
        Text(
          _l10n?.reportNoRecordsPeriod ??
              'No records found for the selected period.',
          style: const TextStyle(fontSize: 12, color: Color(0xFF475569)),
        ),
      ],
    );
  }

  Widget _buildGroupedDonutChart({
    required List<({String label, int count, double total})> positiveSegments,
    required int zeroSegmentsCount,
    required double zeroSum,
    required double totalSum,
  }) {
    if (positiveSegments.isEmpty) {
      return SizedBox(
        height: 160,
        child: Center(
          child: Text(
            _l10n?.reportNoRecordsPeriod ??
                'No records found for the selected period.',
            style: const TextStyle(fontSize: 12, color: Color(0xFF64748B)),
          ),
        ),
      );
    }

    final legendSlices = positiveSegments.take(8).toList();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: 132,
            height: 132,
            child: Stack(
              alignment: Alignment.center,
              children: [
                CustomPaint(
                  size: const Size(124, 124),
                  painter: _ReportDonutPainter(
                    values: positiveSegments.map((s) => s.total).toList(),
                    colors: List.generate(
                      positiveSegments.length,
                      (i) => _segmentPalette[i % _segmentPalette.length],
                    ),
                  ),
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      _l10n?.reportSegments ?? 'Segments',
                      style: const TextStyle(
                        fontSize: 10,
                        color: Color(0xFF64748B),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      '${positiveSegments.length}',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF0F3F2B),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Wrap(
              spacing: 12,
              runSpacing: 8,
              children: [
                ...List.generate(legendSlices.length, (i) {
                  final seg = legendSlices[i];
                  final pct = totalSum > 0
                      ? ((seg.total / totalSum) * 100).toStringAsFixed(1)
                      : '0.0';
                  final color = _segmentPalette[i % _segmentPalette.length];
                  return SizedBox(
                    width: 148,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 9,
                          height: 9,
                          decoration: BoxDecoration(
                            color: color,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            '${seg.label}  $pct% (₹${widget.formatCommaDouble(seg.total)})',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF0F172A),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
                if (zeroSegmentsCount > 0)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 9,
                        height: 9,
                        decoration: BoxDecoration(
                          color: const Color(0xFF94A3B8),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        _l10n?.reportNotRepresented(
                              widget.formatCommaDouble(zeroSum),
                            ) ??
                            'Not represented (₹${widget.formatCommaDouble(zeroSum)})',
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF475569),
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGroupedBarChart(
    List<({String label, int count, double total})> items,
  ) {
    final visible = items.take(8).toList();
    if (visible.isEmpty) {
      return const SizedBox(
        height: 160,
        child: Center(
          child: Text(
            'No records found for the selected period.',
            style: TextStyle(fontSize: 12, color: Color(0xFF64748B)),
          ),
        ),
      );
    }
    final maxVal = visible.fold<double>(1.0, (m, g) => g.total > m ? g.total : m);
    return SizedBox(
      height: 160,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: List.generate(visible.length, (i) {
          final g = visible[i];
          final h = ((g.total / maxVal) * 124).clamp(4.0, 124.0);
          return Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  width: 18,
                  height: h,
                  decoration: BoxDecoration(
                    color: _segmentPalette[i % _segmentPalette.length],
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  g.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 10,
                    color: Color(0xFF64748B),
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _chartTypeBtn(String label, IconData icon, _ChartType type) {
    final active = _chartType == type;
    return InkWell(
      onTap: () => setState(() => _chartType = type),
      borderRadius: BorderRadius.circular(6),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
        decoration: BoxDecoration(
          color: active ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(
            color: active ? const Color(0xFFE2E8F0) : Colors.transparent,
          ),
        ),
        child: Row(
          children: [
            Icon(icon, size: 12, color: const Color(0xFF334155)),
            const SizedBox(width: 4),
            Text(
              label,
              style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }

  double get _tableMinWidth {
    if (_isAccountBalance) return 440;
    if (_isCategoryExpenses ||
        _isIncomeSourceAnalysis ||
        _isUpcomingRenewalCosts ||
        _isIncomeVsExpense) {
      return 540;
    }
    if (_isReceivablesReport || _isPayablesReport || _isSplitCollectReport) {
      return 780;
    }
    return 660;
  }

  List<Widget> _spacedCells(List<Widget> cells) {
    if (cells.isEmpty) return cells;
    final out = <Widget>[];
    for (var i = 0; i < cells.length; i++) {
      if (i > 0) out.add(const SizedBox(width: 12));
      out.add(cells[i]);
    }
    return out;
  }

  Widget _simpleApiRow(List<Widget> children) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFF1F5F9))),
      ),
      child: Row(children: _spacedCells(children)),
    );
  }

  Widget _buildTableCard(
    List<IncomeRecord> incomes,
    List<AccountingEntry> expenses,
    double incomeTotal,
    double expenseTotal,
    double netSavings,
  ) {
    final categoryGroups = _isCategoryExpenses
        ? _groupedCategoryExpenses(expenses)
        : const <({String label, int count, double total})>[];
    final sourceGroups = _isIncomeSourceAnalysis
        ? _groupedIncomeSources(incomes)
        : const <({String label, int count, double total})>[];
    final categoryTotal = categoryGroups.fold<double>(
      0.0,
      (s, g) => s + (g.total > 0 ? g.total : 0.0),
    );
    final sourceTotal = sourceGroups.fold<double>(
      0.0,
      (s, g) => s + (g.total > 0 ? g.total : 0.0),
    );

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final minWidth = _tableMinWidth;
            final tableWidth = constraints.maxWidth >= minWidth
                ? constraints.maxWidth
                : minWidth;
            final tableContent = SizedBox(
              width: tableWidth,
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    decoration: const BoxDecoration(
                      color: Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(14),
                      ),
                    ),
                    child: Row(
                      children: _spacedCells(
                        _isCategoryExpenses
                  ? [
                      Expanded(
                        flex: 3,
                        child: _TblHead(
                          _l10n?.incomeCategoryLabel.toUpperCase() ?? 'CATEGORY',
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: _TblHead(
                            _l10n?.reportColEntries ?? 'ENTRIES',
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: _TblHead(_l10n?.reportColShare ?? 'SHARE'),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: _TblHead(
                            _l10n?.reportColTotalSpent ?? 'TOTAL SPENT',
                          ),
                        ),
                      ),
                    ]
                  : _isIncomeSourceAnalysis
                  ? [
                      Expanded(
                        flex: 3,
                        child: _TblHead(
                          _l10n?.reportColIncomeSource ?? 'INCOME SOURCE',
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: _TblHead(
                            _l10n?.reportColEntries ?? 'ENTRIES',
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: _TblHead(_l10n?.reportColShare ?? 'SHARE'),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: _TblHead(
                            _l10n?.reportColTotalIncome ?? 'TOTAL INCOME',
                          ),
                        ),
                      ),
                    ]
                  : _isAccountBalance
                  ? [
                      Expanded(
                        flex: 3,
                        child: _TblHead(
                          _l10n?.reportColAccountName ?? 'ACCOUNT NAME',
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: _TblHead(
                          _l10n?.reportColAccountType ?? 'ACCOUNT TYPE',
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: _TblHead(
                            _l10n?.reportColBalance ?? 'BALANCE',
                          ),
                        ),
                      ),
                    ]
                  : _isInvestmentReport
                  ? [
                      Expanded(
                        flex: 2,
                        child: _TblHead(
                          _l10n?.reportColHolding ?? 'HOLDING',
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: _TblHead(
                          _l10n?.reportColInvested ?? 'INVESTED',
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: _TblHead(
                          _l10n?.reportColCurrentValue ?? 'CURRENT VALUE',
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: _TblHead(
                          _l10n?.reportColProfitLoss ?? 'PROFIT / LOSS',
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: _TblHead(
                            _l10n?.reportColReturnPct ?? 'RETURN %',
                          ),
                        ),
                      ),
                    ]
                  : _isTaxReport
                  ? [
                      Expanded(
                        flex: 2,
                        child: _TblHead(
                          _l10n?.reportColFinancialYear ?? 'FINANCIAL YEAR',
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: _TblHead(_l10n?.reportColRegime ?? 'REGIME'),
                      ),
                      Expanded(
                        flex: 2,
                        child: _TblHead(
                          _l10n?.reportColGrossIncome ?? 'GROSS INCOME',
                        ),
                      ),
                      Expanded(
                        flex: 3,
                        child: _TblHead(
                          _l10n?.reportColEligibleDeductions ??
                              'ELIGIBLE DEDUCTIONS',
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: _TblHead(
                            _l10n?.reportColTaxableIncome ?? 'TAXABLE INCOME',
                          ),
                        ),
                      ),
                    ]
                  : _isRenewalStatus
                  ? [
                      Expanded(
                        flex: 3,
                        child: _TblHead(
                          _l10n?.reportColRenewalName ?? 'RENEWAL NAME',
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: _TblHead(
                          _l10n?.incomeCategoryLabel.toUpperCase() ?? 'CATEGORY',
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: _TblHead(
                          _l10n?.reportColExpiryDate ?? 'EXPIRY DATE',
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: _TblHead(_l10n?.reportColStatus ?? 'STATUS'),
                      ),
                      Expanded(
                        flex: 2,
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: _TblHead(_l10n?.incomeColAmount ?? 'AMOUNT'),
                        ),
                      ),
                    ]
                  : _isUpcomingRenewalCosts
                  ? [
                      Expanded(
                        flex: 3,
                        child: _TblHead(
                          _l10n?.reportColRenewal ?? 'RENEWAL',
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: _TblHead(
                          _l10n?.reportColRenewalDate ?? 'RENEWAL DATE',
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: _TblHead(
                          _l10n?.reportColBillingCycle ?? 'BILLING CYCLE',
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: _TblHead(
                            _l10n?.reportColExpectedCost ?? 'EXPECTED COST',
                          ),
                        ),
                      ),
                    ]
                  : _isBillsScheduledPayments
                  ? [
                      Expanded(
                        flex: 3,
                        child: _TblHead(
                          _l10n?.reportColBillPayment ?? 'BILL / PAYMENT',
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: _TblHead(
                          _l10n?.reportColDueDate ?? 'DUE DATE',
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: _TblHead(
                          _l10n?.incomeCategoryLabel.toUpperCase() ?? 'CATEGORY',
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: _TblHead(_l10n?.reportColStatus ?? 'STATUS'),
                      ),
                      Expanded(
                        flex: 2,
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: _TblHead(_l10n?.incomeColAmount ?? 'AMOUNT'),
                        ),
                      ),
                    ]
                  : _isTransactionStatement
                  ? [
                      Expanded(
                        flex: 2,
                        child: _TblHead(_l10n?.incomeColDate ?? 'DATE'),
                      ),
                      Expanded(
                        flex: 3,
                        child: _TblHead(
                          _l10n?.reportColDescription ?? 'DESCRIPTION',
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: _TblHead(_l10n?.reportColType ?? 'TYPE'),
                      ),
                      Expanded(
                        flex: 2,
                        child: _TblHead(
                          _l10n?.incomeCategoryLabel.toUpperCase() ?? 'CATEGORY',
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: _TblHead(_l10n?.incomeColAmount ?? 'AMOUNT'),
                        ),
                      ),
                    ]
                  : _isReceivablesReport
                  ? [
                      Expanded(
                        flex: 2,
                        child: _TblHead(_l10n?.incomeColDate ?? 'DATE'),
                      ),
                      Expanded(
                        flex: 2,
                        child: _TblHead(_l10n?.reportColPerson ?? 'PERSON'),
                      ),
                      Expanded(
                        flex: 2,
                        child: _TblHead(
                          _l10n?.reportColToReceive ?? 'TO RECEIVE',
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: _TblHead(
                          _l10n?.reportColReceived ?? 'RECEIVED',
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: _TblHead(
                          _l10n?.reportColOutstanding ?? 'OUTSTANDING',
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: _TblHead(_l10n?.reportColStatus ?? 'STATUS'),
                        ),
                      ),
                    ]
                  : _isPayablesReport
                  ? [
                      Expanded(
                        flex: 3,
                        child: _TblHead(
                          _l10n?.reportColLenderCounterparty ??
                              'LENDER / COUNTERPARTY',
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: _TblHead(_l10n?.reportColType ?? 'TYPE'),
                      ),
                      Expanded(
                        flex: 2,
                        child: _TblHead(
                          _l10n?.reportColTotalPayable ?? 'TOTAL PAYABLE',
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: _TblHead(_l10n?.reportColPaid ?? 'PAID'),
                      ),
                      Expanded(
                        flex: 2,
                        child: _TblHead(
                          _l10n?.reportColOutstanding ?? 'OUTSTANDING',
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: _TblHead(_l10n?.reportColStatus ?? 'STATUS'),
                        ),
                      ),
                    ]
                  : _isPersonalLending
                  ? [
                      Expanded(
                        flex: 2,
                        child: _TblHead(_l10n?.incomeColDate ?? 'DATE'),
                      ),
                      Expanded(
                        flex: 2,
                        child: _TblHead(_l10n?.reportColPerson ?? 'PERSON'),
                      ),
                      Expanded(
                        flex: 2,
                        child: _TblHead(
                          _l10n?.reportColDirection ?? 'DIRECTION',
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: _TblHead(_l10n?.incomeColAmount ?? 'AMOUNT'),
                      ),
                      Expanded(
                        flex: 2,
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: _TblHead(_l10n?.reportColStatus ?? 'STATUS'),
                        ),
                      ),
                    ]
                  : _isSplitCollectReport
                  ? [
                      Expanded(
                        flex: 2,
                        child: _TblHead(_l10n?.incomeColDate ?? 'DATE'),
                      ),
                      Expanded(
                        flex: 3,
                        child: _TblHead(
                          _l10n?.reportColGroupExpense ?? 'GROUP / EXPENSE',
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: _TblHead(
                          _l10n?.reportColTotalShared ?? 'TOTAL SHARED',
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: _TblHead(
                          _l10n?.reportColCollected ?? 'COLLECTED',
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: _TblHead(_l10n?.reportColPending ?? 'PENDING'),
                      ),
                      Expanded(
                        flex: 2,
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: _TblHead(_l10n?.reportColStatus ?? 'STATUS'),
                        ),
                      ),
                    ]
                  : _isIncomeVsExpense
                  ? [
                      Expanded(
                        flex: 2,
                        child: _TblHead(_l10n?.reportColPeriod ?? 'PERIOD'),
                      ),
                      Expanded(
                        flex: 2,
                        child: _TblHead(_l10n?.reportColIncome ?? 'INCOME'),
                      ),
                      Expanded(
                        flex: 2,
                        child: _TblHead(
                          _l10n?.reportColExpenses ?? 'EXPENSES',
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: _TblHead(
                            _l10n?.reportColRemainingSavings ??
                                'REMAINING SAVINGS',
                          ),
                        ),
                      ),
                    ]
                  : _isExpenseStatement
                  ? [
                      Expanded(
                        flex: 2,
                        child: _TblHead(_l10n?.incomeColDate ?? 'DATE'),
                      ),
                      Expanded(
                        flex: 3,
                        child: _TblHead(
                          _l10n?.reportColDescPayee ?? 'DESCRIPTION / PAYEE',
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: _TblHead(
                          _l10n?.incomeCategoryLabel.toUpperCase() ?? 'CATEGORY',
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: _TblHead(
                          _l10n?.reportColPaymentMethod ?? 'PAYMENT METHOD',
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: _TblHead(_l10n?.incomeColAmount ?? 'AMOUNT'),
                        ),
                      ),
                    ]
                  : [
                      Expanded(
                        flex: 2,
                        child: _TblHead(_l10n?.incomeColDate ?? 'DATE'),
                      ),
                      Expanded(
                        flex: 3,
                        child: _TblHead(_l10n?.reportColSource ?? 'SOURCE'),
                      ),
                      Expanded(
                        flex: 2,
                        child: _TblHead(
                          _l10n?.incomeCategoryLabel.toUpperCase() ?? 'CATEGORY',
                        ),
                      ),
                      Expanded(
                        flex: 3,
                        child: _TblHead(
                          _l10n?.reportColPaymentMethod ?? 'PAYMENT METHOD',
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: _TblHead(_l10n?.incomeColAmount ?? 'AMOUNT'),
                        ),
                      ),
                    ],
                      ),
                    ),
                  ),
          const Divider(height: 1, color: Color(0xFFE2E8F0)),
          if (_isAccountBalance) ...[
            if (widget.reportsData.accounts.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 36,
                ),
                child: Center(
                  child: Text(
                    _l10n?.reportNoRecordsPeriod ??
                        'No records found for the selected period.',
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: Color(0xFF475569),
                    ),
                  ),
                ),
              )
            else
              ...widget.reportsData.accounts.map(
                (a) => _simpleApiRow([
                  Expanded(
                    flex: 3,
                    child: Text(
                      BooksReportsRepository.toStr(
                        a['name'] ?? a['account_name'],
                        'Account',
                      ),
                      style: const TextStyle(fontSize: 12.5),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Text(
                      BooksReportsRepository.toStr(
                        a['type'] ?? a['account_type'],
                        'Bank/Cash',
                      ),
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        '₹${widget.formatCommaDouble(BooksReportsRepository.toDouble(a['balance'] ?? a['current_balance']))}',
                        style: const TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ]),
              ),
          ] else if (_isInvestmentReport) ...[
            if (widget.reportsData.investments.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 36,
                ),
                child: Center(
                  child: Text(
                    _l10n?.reportNoRecordsPeriod ??
                        'No records found for the selected period.',
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: Color(0xFF475569),
                    ),
                  ),
                ),
              )
            else
              ...widget.reportsData.investments.map((inv) {
                final invested = BooksReportsRepository.toDouble(
                  inv['invested_amount'] ?? inv['amount'],
                );
                final current = BooksReportsRepository.toDouble(
                  inv['current_value'] ?? inv['amount'],
                );
                final pl = current - invested;
                final ret = invested > 0 ? (pl / invested) * 100 : 0.0;
                return _simpleApiRow([
                  Expanded(
                    flex: 2,
                    child: Text(
                      BooksReportsRepository.toStr(inv['name'], 'Holding'),
                      style: const TextStyle(fontSize: 12.5),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Text(
                      '₹${widget.formatCommaDouble(invested)}',
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Text(
                      '₹${widget.formatCommaDouble(current)}',
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Text(
                      '${pl < 0 ? '-' : ''}₹${widget.formatCommaDouble(pl.abs())}',
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        '${ret >= 0 ? '+' : ''}${ret.toStringAsFixed(2)}%',
                        style: const TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ]);
              }),
          ] else if (_isTaxReport) ...[
            if (widget.reportsData.taxes.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 36,
                ),
                child: Center(
                  child: Text(
                    _l10n?.reportNoRecordsPeriod ??
                        'No records found for the selected period.',
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: Color(0xFF475569),
                    ),
                  ),
                ),
              )
            else
              ...widget.reportsData.taxes.map(
                (t) => _simpleApiRow([
                  Expanded(
                    flex: 2,
                    child: Text(
                      BooksReportsRepository.toStr(
                        t['financial_year'] ?? t['fy'],
                        'FY 2026-27',
                      ),
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Text(
                      BooksReportsRepository.toStr(t['regime'], 'New'),
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Text(
                      '₹${widget.formatCommaDouble(BooksReportsRepository.toDouble(t['gross_income']))}',
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Text(
                      '₹${widget.formatCommaDouble(BooksReportsRepository.toDouble(t['deductions'] ?? t['eligible_deductions']))}',
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        '₹${widget.formatCommaDouble(BooksReportsRepository.toDouble(t['taxable_income']))}',
                        style: const TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ]),
              ),
          ] else if (_isBillsScheduledPayments) ...[
            if (widget.reportsData.plannedPayments.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 36,
                ),
                child: Center(
                  child: Text(
                    _l10n?.reportNoRecordsPeriod ??
                        'No records found for the selected period.',
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: Color(0xFF475569),
                    ),
                  ),
                ),
              )
            else
              ...widget.reportsData.plannedPayments.map(
                (p) => _simpleApiRow([
                  Expanded(
                    flex: 3,
                    child: Text(
                      BooksReportsRepository.toStr(
                        p['title'] ?? p['name'],
                        'Scheduled Payment',
                      ),
                      style: const TextStyle(fontSize: 12.5),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Text(
                      BooksReportsRepository.toStr(p['due_date'], '—'),
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Text(
                      BooksReportsRepository.toStr(p['category'], 'Bill'),
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Text(
                      BooksReportsRepository.toStr(p['status'], 'Upcoming'),
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        '₹${widget.formatCommaDouble(BooksReportsRepository.toDouble(p['amount']))}',
                        style: const TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ]),
              ),
          ] else if (_isTransactionStatement) ...[
            if (widget.reportsData.transactions.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 36,
                ),
                child: Center(
                  child: Text(
                    _l10n?.reportNoRecordsPeriod ??
                        'No records found for the selected period.',
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: Color(0xFF475569),
                    ),
                  ),
                ),
              )
            else
              ...widget.reportsData.transactions.map(
                (tx) => _simpleApiRow([
                  Expanded(
                    flex: 2,
                    child: Text(
                      BooksReportsRepository.toStr(tx['date'], '—'),
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                  Expanded(
                    flex: 3,
                    child: Text(
                      BooksReportsRepository.toStr(
                        tx['description'] ?? tx['notes'],
                        '—',
                      ),
                      style: const TextStyle(fontSize: 12.5),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Text(
                      BooksReportsRepository.toStr(tx['type'], 'Transaction'),
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Text(
                      BooksReportsRepository.toStr(tx['category'], 'General'),
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        '₹${widget.formatCommaDouble(BooksReportsRepository.toDouble(tx['amount']))}',
                        style: const TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ]),
              ),
          ] else if (_isRenewalStatus ||
              _isUpcomingRenewalCosts ||
              _isReceivablesReport ||
              _isPayablesReport ||
              _isPersonalLending ||
              _isSplitCollectReport)
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 14, vertical: 36),
              child: Center(
                child: Text(
                  'No records found for the selected period.',
                  style: TextStyle(fontSize: 12.5, color: Color(0xFF475569)),
                ),
              ),
            )
          else if (_isCategoryExpenses) ...[
            if (categoryGroups.isEmpty)
              Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  _l10n?.reportNoRecordsPeriod ??
                      'No records found for the selected period.',
                ),
              )
            else
              ...categoryGroups.map((g) {
                final share = categoryTotal > 0 && g.total > 0
                    ? (g.total / categoryTotal) * 100
                    : 0.0;
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  decoration: const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: Color(0xFFF1F5F9)),
                    ),
                  ),
                  child: Row(
                    children: _spacedCells([
                      Expanded(
                        flex: 3,
                        child: Text(
                          g.label,
                          style: const TextStyle(fontSize: 12.5),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            '${g.count}',
                            style: const TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            '${share.toStringAsFixed(1)}%',
                            style: const TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            '₹${widget.formatCommaDouble(g.total)}',
                            style: const TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ]),
                  ),
                );
              }),
          ] else if (_isIncomeSourceAnalysis) ...[
            if (sourceGroups.isEmpty)
              Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  _l10n?.reportNoRecordsPeriod ??
                      'No records found for the selected period.',
                ),
              )
            else
              ...sourceGroups.map((g) {
                final share = sourceTotal > 0 && g.total > 0
                    ? (g.total / sourceTotal) * 100
                    : 0.0;
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  decoration: const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: Color(0xFFF1F5F9)),
                    ),
                  ),
                  child: Row(
                    children: _spacedCells([
                      Expanded(
                        flex: 3,
                        child: Text(
                          g.label,
                          style: const TextStyle(fontSize: 12.5),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            '${g.count}',
                            style: const TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            '${share.toStringAsFixed(1)}%',
                            style: const TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            '₹${widget.formatCommaDouble(g.total)}',
                            style: const TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ]),
                  ),
                );
              }),
          ] else if (_isIncomeVsExpense)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
              child: Row(
                children: _spacedCells([
                  const Expanded(flex: 2, child: Text('Dec 2026')),
                  Expanded(
                    flex: 2,
                    child: Text(
                      '₹${widget.formatCommaDouble(incomeTotal)}',
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Text(
                      '₹${widget.formatCommaDouble(expenseTotal)}',
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        '${netSavings < 0 ? '-' : ''}₹${widget.formatCommaDouble(netSavings.abs())}',
                        style: const TextStyle(fontWeight: FontWeight.w800),
                      ),
                    ),
                  ),
                ]),
              ),
            )
          else if (_isExpenseStatement) ...[
            if (expenses.isEmpty)
              Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  _l10n?.reportNoExpenseRecords ?? 'No expense records found.',
                ),
              )
            else
              ...expenses.map(
                (e) => Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  decoration: const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: Color(0xFFF1F5F9)),
                    ),
                  ),
                  child: Row(
                    children: _spacedCells([
                      Expanded(
                        flex: 2,
                        child: Text(
                          e.date,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                      Expanded(
                        flex: 3,
                        child: Text(
                          e.title,
                          style: const TextStyle(fontSize: 12.5),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(
                          e.category,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(
                          e.paymentMode,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            '₹${widget.formatCommaDouble(e.amount)}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ]),
                  ),
                ),
              ),
          ] else ...[
            if (incomes.isEmpty)
              Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  _l10n?.incomeEmpty ?? 'No income records found.',
                ),
              )
            else
              ...incomes.map(
                (r) => Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  decoration: const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: Color(0xFFF1F5F9)),
                    ),
                  ),
                  child: Row(
                    children: _spacedCells([
                      Expanded(
                        flex: 2,
                        child: Text(
                          _displayDate(r.date),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                      Expanded(
                        flex: 3,
                        child: Text(
                          r.sourceName,
                          style: const TextStyle(fontSize: 12.5),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(
                          r.category,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                      Expanded(
                        flex: 3,
                        child: Text(
                          r.paymentMode,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            '₹${widget.formatCommaDouble(r.amount)}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ]),
                  ),
                ),
              ),
          ],
                ],
              ),
            );
            if (constraints.maxWidth < tableWidth) {
              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: tableContent,
              );
            }
            return tableContent;
          },
        ),
      ),
    );
  }
}

class _ReportDownloadDocumentDialog extends StatefulWidget {
  final String filename;
  final Future<void> Function() onDownload;

  const _ReportDownloadDocumentDialog({
    required this.filename,
    required this.onDownload,
  });

  @override
  State<_ReportDownloadDocumentDialog> createState() =>
      _ReportDownloadDocumentDialogState();
}

class _ReportDownloadDocumentDialogState
    extends State<_ReportDownloadDocumentDialog> {
  bool _passwordProtected = false;
  bool _obscurePass = true;
  bool _obscureConfirm = true;
  bool _isBusy = false;
  String? _err;

  final TextEditingController _passCtrl = TextEditingController();
  final TextEditingController _confirmCtrl = TextEditingController();

  @override
  void dispose() {
    _passCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  AppLocalizations? get _l10n =>
      Localizations.of<AppLocalizations>(context, AppLocalizations);

  Future<void> _handleDownload() async {
    final l = _l10n;
    if (_passwordProtected) {
      final p1 = _passCtrl.text;
      final p2 = _confirmCtrl.text;
      if (p1.length < 4) {
        setState(
          () => _err =
              l?.splitErrPasswordMin4 ??
              'Password must be at least 4 characters.',
        );
        return;
      }
      if (p1 != p2) {
        setState(
          () => _err =
              l?.splitErrPasswordsMismatch ?? 'Passwords do not match.',
        );
        return;
      }
    }
    setState(() {
      _isBusy = true;
      _err = null;
    });
    try {
      await widget.onDownload();
      if (mounted) Navigator.of(context).pop();
    } catch (_) {
      if (mounted) {
        setState(() {
          _isBusy = false;
          _err = l?.splitErrDownloadPdf ?? 'Failed to download PDF.';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = _l10n;
    final maxHeight =
        (MediaQuery.sizeOf(context).height -
                MediaQuery.viewInsetsOf(context).bottom -
                40)
            .clamp(280.0, 760.0);

    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 460, maxHeight: maxHeight),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: const Color(0xFFECFDF5),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      LucideIcons.fileText,
                      size: 17,
                      color: Color(0xFF17633D),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l?.splitDownloadDocument ?? 'Download Document',
                          style: const TextStyle(
                            fontSize: 16.5,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF14532D),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          widget.filename,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 11.5,
                            color: Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                  ),
                  InkWell(
                    onTap: _isBusy ? null : () => Navigator.of(context).pop(),
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF1F5F9),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(
                        LucideIcons.x,
                        size: 15,
                        color: Color(0xFF334155),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              _optionTile(
                selected: !_passwordProtected,
                icon: LucideIcons.download,
                title: l?.splitNormalDownload ?? 'Normal Download',
                subtitle:
                    l?.splitNormalDownloadSub ??
                    'Download the original document.',
                onTap: () => setState(() {
                  _passwordProtected = false;
                  _err = null;
                }),
              ),
              const SizedBox(height: 10),
              _optionTile(
                selected: _passwordProtected,
                icon: LucideIcons.lock,
                title:
                    l?.splitPasswordProtectedDownload ??
                    'Password Protected Download',
                subtitle:
                    l?.splitPasswordProtectedSub ??
                    'Encrypt locally in your browser. Requires this password to open.',
                onTap: () => setState(() => _passwordProtected = true),
              ),
              if (_passwordProtected) ...[
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF0FDF4),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFDCFCE7)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l?.splitSetPasswordUpper ?? 'SET PASSWORD *',
                        style: const TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF475569),
                        ),
                      ),
                      const SizedBox(height: 6),
                      TextField(
                        controller: _passCtrl,
                        obscureText: _obscurePass,
                        decoration: InputDecoration(
                          hintText:
                              l?.splitHintMin4Chars ??
                              'Enter at least 4 characters',
                          filled: true,
                          fillColor: Colors.white,
                          isDense: true,
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscurePass
                                  ? LucideIcons.eye
                                  : LucideIcons.eyeOff,
                              size: 16,
                            ),
                            onPressed: () =>
                                setState(() => _obscurePass = !_obscurePass),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: const BorderSide(
                              color: Color(0xFFE2E8F0),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        l?.splitConfirmPasswordUpper ?? 'CONFIRM PASSWORD *',
                        style: const TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF475569),
                        ),
                      ),
                      const SizedBox(height: 6),
                      TextField(
                        controller: _confirmCtrl,
                        obscureText: _obscureConfirm,
                        decoration: InputDecoration(
                          hintText:
                              l?.splitHintReenterPass ?? 'Re-enter password',
                          filled: true,
                          fillColor: Colors.white,
                          isDense: true,
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscureConfirm
                                  ? LucideIcons.eye
                                  : LucideIcons.eyeOff,
                              size: 16,
                            ),
                            onPressed: () => setState(
                              () => _obscureConfirm = !_obscureConfirm,
                            ),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: const BorderSide(
                              color: Color(0xFFE2E8F0),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          const Icon(
                            LucideIcons.shieldCheck,
                            size: 14,
                            color: Color(0xFF17633D),
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              l?.splitAesNote ??
                                  'Encrypted locally with AES-256. Passwords are never saved or sent to any server.',
                              style: const TextStyle(
                                fontSize: 11,
                                color: Color(0xFF14532D),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
              if (_err != null) ...[
                const SizedBox(height: 10),
                Text(
                  _err!,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFDC2626),
                  ),
                ),
              ],
              const SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: _isBusy ? null : () => Navigator.of(context).pop(),
                    style: TextButton.styleFrom(
                      backgroundColor: const Color(0xFFF1F5F9),
                      foregroundColor: const Color(0xFF334155),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text(
                      l?.actionCancel ?? 'Cancel',
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton.icon(
                    onPressed: _isBusy ? null : _handleDownload,
                    icon: Icon(
                      _passwordProtected
                          ? LucideIcons.lock
                          : LucideIcons.download,
                      size: 15,
                    ),
                    label: Text(
                      _isBusy
                          ? (l?.splitPreparing ?? 'Preparing...')
                          : _passwordProtected
                          ? (l?.splitSecureDownload ?? 'Secure Download')
                          : (l?.actionDownloadPdf ?? 'Download PDF'),
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF14532D),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _optionTile({
    required bool selected,
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFF0FDF4) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected
                ? const Color(0xFF17633D)
                : const Color(0xFFE2E8F0),
            width: selected ? 1.4 : 1,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              selected ? LucideIcons.circleDot : LucideIcons.circle,
              size: 17,
              color: selected
                  ? const Color(0xFF17633D)
                  : const Color(0xFF94A3B8),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(icon, size: 14, color: const Color(0xFF14532D)),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          title,
                          style: const TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF14532D),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 11.5,
                      color: Color(0xFF64748B),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
