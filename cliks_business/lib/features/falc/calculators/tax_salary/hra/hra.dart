import 'dart:math' as math;
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../core/calculators_definition.dart';
import '../../core/math_utils.dart';
import '../../../models/calculators.dart';

CalcResult calculateHra(Map<String, double> v) {
final limit=v['salary']!*(v['metro']==1?0.5:0.4);
  final excess=nonNegative(v['rent']!-v['salary']!*0.10);
  final exemption=math.min(v['hra']!,math.min(excess,limit));
  return CalcResult([
    CalcValue('Estimated HRA Exemption',exemption),CalcValue('Taxable HRA',v['hra']!-exemption),
    CalcValue('Rent Minus 10% Salary',excess),CalcValue('40/50% Salary Limit',limit),
  ],explanation:'For eligible salaried residents under the old regime; city 50% eligibility depends on tax year and regulations. Use annual amounts for the same rental period.');
}

final hraDefinition = CalculatorDefinition(
  id: 'hra',
  title: 'HRA Calculator',
  description: 'Calculate eligible HRA tax exemption for rented accommodation.',
  category: CalculatorCategory.taxSalary,
  icon: LucideIcons.house,
  fields: [
    amount('salary', 'Annual Basic + Eligible DA', min: 0.01),
    amount('hra', 'Annual HRA Received'),
    amount('rent', 'Annual Rent Paid'),
    select('metro', 'Eligible 50% Metro City?', const [CalcOption(0, 'No (40%)'), CalcOption(1, 'Yes (50%)')]),
  ],
  calculate: calculateHra,
  assumptions: 'Estimated result; actual terms and rounding may differ.',
);