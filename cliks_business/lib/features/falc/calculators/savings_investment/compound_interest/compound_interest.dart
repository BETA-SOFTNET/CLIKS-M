
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/calculators_definition.dart';
import '../../core/math_utils.dart';
import '../../../models/calculators.dart';

CalcResult calculateCompoundInterest(
  Map<String, double> values,
) {
  final principal = values['principal']!;
  final annualRate = values['rate']!;
  final years = values['years']!;
  final frequency = values['frequency']!;

  final maturityAmount = principal *
      power(
        1 + annualRate / (100 * frequency),
        frequency * years,
      );

  final interestEarned = maturityAmount - principal;

  return CalcResult(
    [
      CalcValue('Future Value', maturityAmount),
      CalcValue('Compound Interest', interestEarned),
      CalcValue('Principal', principal),
    ],
    breakdown: [
      CalcValue('Principal', principal),
      CalcValue('Interest', interestEarned),
    ],
    explanation:
        'Assumes a constant interest rate and '
        'the selected compounding frequency.',
  );
}

final compoundInterestDefinition = CalculatorDefinition(
  id: 'compound_interest',
  title: 'Compound Interest Calculator',
  description:
      'Calculate compound interest across customizable '
      'compounding frequencies.',
  category: CalculatorCategory.savingsInvestment,
  icon: LucideIcons.trendingUp,
  fields: [
    amount(
      'principal',
      'Principal',
      min: 0.01,
    ),
    rate(
      'rate',
      'Annual Rate (%)',
      initial: '8',
    ),
    count(
      'years',
      'Years',
      max: 100,
    ),
    select(
      'frequency',
      'Compounding Frequency',
      const [
        CalcOption(1, 'Annually'),
        CalcOption(2, 'Half-Yearly'),
        CalcOption(4, 'Quarterly'),
        CalcOption(12, 'Monthly'),
        CalcOption(365, 'Daily'),
      ],
      initial: '12',
    ),
  ],
  calculate: calculateCompoundInterest,
);
