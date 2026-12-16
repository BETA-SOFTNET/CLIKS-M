
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/calculators_definition.dart';
import '../../core/math_utils.dart';
import '../../../models/calculators.dart';

CalcResult calculateNps(Map<String, double> values) {
  final openingCorpus = values['opening']!;
  final monthlyContribution = values['monthly']!;
  final expectedReturn = values['return']!;
  final years = values['years']!.toInt();
  final lumpsumPercentage = values['lumpPct']!;
  final annuityYield = values['annuityYield']!;

  final months = years * 12;

  final corpus = futureValueMonthly(
    monthlyContribution,
    expectedReturn,
    months,
    opening: openingCorpus,
  );

  final lumpsumAmount = corpus * lumpsumPercentage / 100;

  final annuityAmount = corpus - lumpsumAmount;

  final monthlyPension =
      annuityAmount * annuityYield / 1200;

  return CalcResult(
    [
      CalcValue('Projected NPS Corpus', corpus),
      CalcValue('Lumpsum Amount', lumpsumAmount),
      CalcValue('Annuity Purchase Amount', annuityAmount),
      CalcValue(
        'Illustrative Monthly Pension',
        monthlyPension,
      ),
    ],
    breakdown: [
      CalcValue('Lumpsum', lumpsumAmount),
      CalcValue('Annuity', annuityAmount),
    ],
    explanation:
        'Projection based on assumed investment returns '
        'and annuity yield. Actual NPS withdrawal requirements '
        'and pension terms depend on applicable rules.',
  );
}

final npsDefinition = CalculatorDefinition(
  id: 'nps',
  title: 'NPS Calculator',
  description:
      'Estimate National Pension System corpus, lumpsum and annuity.',
  category: CalculatorCategory.savingsInvestment,
  icon: LucideIcons.umbrella,
  fields: [
    amount(
      'opening',
      'Existing NPS Corpus',
      initial: '0',
    ),
    amount(
      'monthly',
      'Monthly NPS Contribution',
      min: 0.01,
    ),
    rate(
      'return',
      'Expected Return (%)',
      initial: '9',
    ),
    count(
      'years',
      'Years to Retirement',
      max: 60,
    ),
    rate(
      'lumpPct',
      'Lumpsum Withdrawal (%)',
      max: 80,
      initial: '60',
    ),
    rate(
      'annuityYield',
      'Annuity Annual Yield (%)',
      initial: '6',
    ),
  ],
  calculate: calculateNps,
  assumptions:
      'Illustrative NPS calculation. Verify applicable NPS rules.',
);
