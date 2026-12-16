import 'dart:math' as math;
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../core/calculators_definition.dart';
import '../../../models/calculators.dart';

CalcResult calculateGratuity(Map<String, double> v) {
final gross=v['salary']!*15/26*v['years']!;
  return CalcResult([
    CalcValue('Estimated Payable Gratuity',math.min(gross,v['cap']!)),
    CalcValue('Formula Amount Before Cap',gross),
  ],explanation:'Illustrative 15/26 formula for covered employees; eligibility, partial years, caps and exceptions depend on applicable law and employment terms.');
}

final gratuityDefinition = CalculatorDefinition(
  id: 'gratuity',
  title: 'Gratuity Calculator',
  description: 'Estimate statutory-style gratuity based on last drawn eligible salary and tenure.',
  category: CalculatorCategory.taxSalary,
  icon: LucideIcons.briefcaseBusiness,
  fields: [
    amount('salary', 'Last Drawn Monthly Basic + Eligible DA', min: 0.01),
    count('years', 'Completed Service Years', min: 5, max: 60),
    amount('cap', 'Applicable Maximum Gratuity', initial: '2000000', min: 0.01),
  ],
  calculate: calculateGratuity,
  assumptions: 'Estimated result; actual terms and rounding may differ.',
);