import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../core/calculators_definition.dart';
import '../../core/math_utils.dart';
import '../../../models/calculators.dart';

CalcResult calculatePercentage(Map<String, double> v) {
final mode=v['mode']!;
  final value=mode==0?v['a']!*v['b']!/100 : mode==1? ratioPct(v['a']!,v['b']!) : ratioPct(v['a']!-v['b']!,v['b']!);
  return CalcResult([
    CalcValue('Calculated Result',value,type:mode==0?CalcValueType.decimal:CalcValueType.percent),
  ],explanation: mode==0?'A% of B':mode==1?'A is what percent of B':'Percentage change from B (old) to A (new)');
}

final percentageDefinition = CalculatorDefinition(
  id: 'percentage',
  title: 'Percentage Calculator',
  description: 'Perform quick percentage-of and ratio percentage calculations.',
  category: CalculatorCategory.dailyFinance,
  icon: LucideIcons.calculator,
  fields: [
    select('mode', 'Calculation Mode', const [CalcOption(0, 'Percent of an Amount'), CalcOption(1, 'A as % of B'), CalcOption(2, 'Percentage Change')]),
    numeric('a', 'First Number / Percentage', max: 1000000000000),
    numeric('b', 'Second Number / Base', min: 0.01),
  ],
  calculate: calculatePercentage,
  assumptions: 'Estimated result; actual terms and rounding may differ.',
);