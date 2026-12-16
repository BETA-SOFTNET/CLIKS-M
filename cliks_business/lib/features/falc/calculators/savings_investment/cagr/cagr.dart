
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/calculators_definition.dart';
import '../../core/math_utils.dart';
import '../../../models/calculators.dart';

CalcResult calculateCagr(Map<String, double> values) {
  final beginningValue = values['start']!;
  final endingValue = values['end']!;
  final years = values['years']!;

  final annualGrowthRate =
      (power(endingValue / beginningValue, 1 / years) - 1) *
      100;

  final absoluteGain = endingValue - beginningValue;

  return CalcResult(
    [
      CalcValue(
        'CAGR',
        annualGrowthRate,
        type: CalcValueType.percent,
      ),
      CalcValue('Absolute Gain/Loss', absoluteGain),
      CalcValue('Beginning Value', beginningValue),
      CalcValue('Ending Value', endingValue),
    ],
    explanation:
        'Annualized compound growth based on starting '
        'and ending investment values, excluding intermediate cash flows.',
  );
}

final cagrDefinition = CalculatorDefinition(
  id: 'cagr',
  title: 'CAGR Calculator',
  description:
      'Calculate annualized compound growth rate of investments.',
  category: CalculatorCategory.savingsInvestment,
  icon: LucideIcons.trendingUp,
  fields: [
    amount(
      'start',
      'Beginning Value',
      min: 0.01,
    ),
    amount(
      'end',
      'Ending Value',
      min: 0.01,
    ),
    numeric(
      'years',
      'Investment Years',
      min: 0.01,
      max: 100,
    ),
  ],
  calculate: calculateCagr,
);
