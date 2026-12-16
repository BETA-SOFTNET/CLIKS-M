
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/calculators_definition.dart';
import '../../../models/calculators.dart';

CalcResult calculateEpf(Map<String, double> values) {
  double corpus = values['opening']!;
  double totalContributions = 0;
  double monthlySalary = values['basic']!;

  final employeePercentage = values['employeePct']!;
  final employerPercentage = values['employerPct']!;
  final annualGrowth = values['growth']!;
  final annualInterest = values['rate']!;
  final years = values['years']!.toInt();

  final monthlyInterestRate = annualInterest / 1200;

  for (int year = 0; year < years; year++) {
    final monthlyContribution = monthlySalary *
        (employeePercentage + employerPercentage) /
        100;

    for (int month = 0; month < 12; month++) {
      corpus =
          (corpus + monthlyContribution) *
          (1 + monthlyInterestRate);

      totalContributions += monthlyContribution;
    }

    monthlySalary *= 1 + annualGrowth / 100;
  }

  final interestEarned =
      corpus - values['opening']! - totalContributions;

  return CalcResult(
    [
      CalcValue('Estimated EPF Balance', corpus),
      CalcValue('New EPF Contributions', totalContributions),
      CalcValue('Estimated Interest', interestEarned),
    ],
    breakdown: [
      CalcValue(
        'Contributions and Opening Balance',
        totalContributions + values['opening']!,
      ),
      CalcValue('Interest', interestEarned),
    ],
    explanation:
        'Simplified monthly compounding model. '
        'Employer contribution should exclude EPS. '
        'Actual EPFO interest calculation and allocation rules differ.',
  );
}

final epfDefinition = CalculatorDefinition(
  id: 'epf',
  title: 'EPF Calculator',
  description:
      'Calculate estimated Employee Provident Fund retirement corpus.',
  category: CalculatorCategory.savingsInvestment,
  icon: LucideIcons.briefcaseBusiness,
  fields: [
    amount(
      'basic',
      'Monthly EPF-Eligible Salary',
      min: 0.01,
    ),
    rate(
      'employeePct',
      'Employee EPF (%)',
      initial: '12',
    ),
    rate(
      'employerPct',
      'Employer EPF-Only (%)',
      initial: '3.67',
    ),
    rate(
      'growth',
      'Annual Salary Growth (%)',
      initial: '5',
    ),
    rate(
      'rate',
      'Assumed EPF Interest (%)',
      initial: '8.25',
    ),
    count(
      'years',
      'Years to Invest',
      max: 50,
    ),
    amount(
      'opening',
      'Existing EPF Balance',
      initial: '0',
    ),
  ],
  calculate: calculateEpf,
  assumptions:
      'Illustrative EPF projection, not an official EPFO statement.',
);
