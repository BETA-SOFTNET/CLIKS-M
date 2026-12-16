import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../core/calculators_definition.dart';
import '../../core/math_utils.dart';
import '../../../models/calculators.dart';

CalcResult calculateSip(Map<String, double> v) {
final months=v['years']!.toInt()*12;
  final total=v['monthly']!*months;
  final future=futureValueMonthly(v['monthly']!,v['return']!,months);
  return CalcResult([
    CalcValue('Estimated Future Value',future),CalcValue('Invested Amount',total),
    CalcValue('Estimated Gain',future-total),
  ],breakdown:[CalcValue('Invested',total),CalcValue('Gain',nonNegative(future-total))],
  explanation:'Assumes deposits at each month end and a constant return; mutual fund returns are not guaranteed.');
}

final sipDefinition = CalculatorDefinition(
  id: 'sip',
  title: 'SIP Calculator',
  description: 'Calculate estimated future value of monthly SIP investments.',
  category: CalculatorCategory.savingsInvestment,
  icon: LucideIcons.trendingUp,
  fields: [
    amount('monthly', 'Monthly SIP', min: 0.01),
    rate('return', 'Expected Annual Return (%)', initial: '12'),
    count('years', 'Investment Years', max: 60),
  ],
  calculate: calculateSip,
  assumptions: 'Estimated result; actual terms and rounding may differ.',
);