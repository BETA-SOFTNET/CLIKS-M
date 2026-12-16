import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/books_console_models.dart';

/// Repository contract for Books Console dashboard data.
/// Swap [HardcodedBooksConsoleRepository] with an API-backed implementation
/// via [booksConsoleRepositoryProvider] when backend endpoints are ready.
abstract class BooksConsoleRepository {
  BooksConsoleDashboardData getInitialData({
    required BooksConsoleTimeframe timeframe,
    required int year,
  });

  Future<BooksConsoleDashboardData> fetchDashboardData({
    required BooksConsoleTimeframe timeframe,
    required int year,
  });
}

/// Hardcoded repository matching the initial Books Console state.
class HardcodedBooksConsoleRepository implements BooksConsoleRepository {
  const HardcodedBooksConsoleRepository();

  static const List<(String full, String short)> _months = [
    ('January', 'Jan'),
    ('February', 'Feb'),
    ('March', 'Mar'),
    ('April', 'Apr'),
    ('May', 'May'),
    ('June', 'Jun'),
    ('July', 'Jul'),
    ('August', 'Aug'),
    ('September', 'Sep'),
    ('October', 'Oct'),
    ('November', 'Nov'),
    ('December', 'Dec'),
  ];

  @override
  BooksConsoleDashboardData getInitialData({
    required BooksConsoleTimeframe timeframe,
    required int year,
  }) {
    return _buildHardcodedSnapshot(timeframe: timeframe, year: year);
  }

  @override
  Future<BooksConsoleDashboardData> fetchDashboardData({
    required BooksConsoleTimeframe timeframe,
    required int year,
  }) async {
    return _buildHardcodedSnapshot(timeframe: timeframe, year: year);
  }

  BooksConsoleDashboardData _buildHardcodedSnapshot({
    required BooksConsoleTimeframe timeframe,
    required int year,
  }) {
    if (year == 2026 && timeframe != BooksConsoleTimeframe.allTime) {
      return BooksConsoleDashboardData(
        timeframe: timeframe,
        selectedYear: year,
        kpis: const BooksConsoleKpis(
          totalIncome: 0,
          totalExpenses: 0,
          netBalance: 0,
          activeInvestments: 0,
          activePeopleCount: 0,
          activeSegregationsCount: 0,
        ),
        monthlySeries: [
          for (var i = 0; i < _months.length; i++)
            MonthlyIncomeExpensePoint(
              monthIndex: i + 1,
              monthName: _months[i].$1,
              shortLabel: _months[i].$2,
              income: 0,
              expense: 0,
            ),
        ],
        hasTransactionsForYear: false,
        fundSegregation: const FundSegregationSummary(
          activeWalletsCount: 0,
          targetSavedAmount: 0,
        ),
      );
    }

    // Hardcoded preview figures for historical/all-time views until API wiring.
    const sampleIncome = <double>[
      6200,
      7400,
      5800,
      8100,
      9200,
      6900,
      7600,
      8400,
      7100,
      8800,
      7900,
      9500,
    ];
    const sampleExpense = <double>[
      3900,
      4300,
      3600,
      4900,
      5100,
      4200,
      4600,
      5300,
      4100,
      4800,
      4500,
      5200,
    ];

    final totalIncome = sampleIncome.fold<double>(0, (sum, v) => sum + v);
    final totalExpenses = sampleExpense.fold<double>(0, (sum, v) => sum + v);

    return BooksConsoleDashboardData(
      timeframe: timeframe,
      selectedYear: year,
      kpis: BooksConsoleKpis(
        totalIncome: totalIncome,
        totalExpenses: totalExpenses,
        netBalance: totalIncome - totalExpenses,
        activeInvestments: 25000,
        activePeopleCount: 4,
        activeSegregationsCount: 2,
      ),
      monthlySeries: [
        for (var i = 0; i < _months.length; i++)
          MonthlyIncomeExpensePoint(
            monthIndex: i + 1,
            monthName: _months[i].$1,
            shortLabel: _months[i].$2,
            income: sampleIncome[i],
            expense: sampleExpense[i],
          ),
      ],
      hasTransactionsForYear: true,
      fundSegregation: const FundSegregationSummary(
        activeWalletsCount: 2,
        targetSavedAmount: 18500,
      ),
    );
  }
}

/// Riverpod 2 provider for the dashboard repository.
/// Override or update this provider when connecting the live API.
final booksConsoleRepositoryProvider = Provider<BooksConsoleRepository>(
  (ref) => const HardcodedBooksConsoleRepository(),
);
