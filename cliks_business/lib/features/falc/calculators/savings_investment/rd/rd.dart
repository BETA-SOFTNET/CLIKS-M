import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../core/calculators_definition.dart';
import '../../core/math_utils.dart';
import '../../../models/calculators.dart';

CalcResult calculateRd(Map<String, double> v) {
final months=v['months']!.toInt();
  final contributed=v['monthly']!*months;
  final future=futureValueMonthly(v['monthly']!,v['rate']!,months);
  return CalcResult([
    CalcValue('Estimated Maturity',future),CalcValue('Contributions',contributed),
    CalcValue('Interest Earned',future-contributed),
  ],explanation:'End-of-month deposits and monthly compounding assumption; banks may calculate RD interest differently.');
}

final rdDefinition = CalculatorDefinition(
  id: 'rd',
  title: 'RD Calculator',
  description: 'Calculate recurring deposit maturity amount and interest earned.',
  category: CalculatorCategory.savingsInvestment,
  icon: LucideIcons.piggyBank,
  fields: [
    amount('monthly', 'Monthly Deposit', min: 0.01),
    rate('rate', 'Annual Rate (%)', initial: '7'),
    count('months', 'Number of Months', max: 600),
  ],
  calculate: calculateRd,
  assumptions: 'Estimated result; actual terms and rounding may differ.',
);