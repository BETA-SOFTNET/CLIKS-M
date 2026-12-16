
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/calculators_definition.dart';
import '../../core/math_utils.dart';
import '../../../models/calculators.dart';

CalcResult calculateFd(Map<String, double> values) {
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
      CalcValue('Maturity Amount', maturityAmount),
      CalcValue('Interest Earned', interestEarned),
      CalcValue('Initial Deposit', principal),
    ],
    breakdown: [
      CalcValue('Principal', principal),
      CalcValue('Interest', interestEarned),
    ],
    explanation:
        'Interest is compounded at the selected frequency. '
        'Actual bank FD terms may differ.',
  );
}

final fdDefinition = CalculatorDefinition(
  id: 'fd',
  title: 'FD Calculator',
  description:
      'Calculate fixed deposit maturity amount and interest.',
  category: CalculatorCategory.savingsInvestment,
  icon: LucideIcons.landmark,
  fields: [
    amount(
      'principal',
      'Deposit Amount',
      min: 0.01,
    ),
    rate(
      'rate',
      'Annual Interest Rate (%)',
      initial: '7',
    ),
    count(
      'years',
      'Term (Years)',
      max: 40,
    ),
    select(
      'frequency',
      'Compounding',
      const [
        CalcOption(1, 'Annual'),
        CalcOption(2, 'Half-Yearly'),
        CalcOption(4, 'Quarterly'),
        CalcOption(12, 'Monthly'),
      ],
      initial: '4',
    ),
  ],
  calculate: calculateFd,
  assumptions:
      'Estimated fixed deposit returns before taxes.',
);
