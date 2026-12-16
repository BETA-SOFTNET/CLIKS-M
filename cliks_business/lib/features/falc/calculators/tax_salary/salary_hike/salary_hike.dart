import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../core/calculators_definition.dart';
import '../../../models/calculators.dart';

CalcResult calculateSalaryHike(Map<String, double> v) {
final increase=v['salary']!*v['hike']!/100;
  return CalcResult([
    CalcValue('New Annual Salary',v['salary']!+increase),CalcValue('Annual Increase',increase),
    CalcValue('New Monthly Salary',(v['salary']!+increase)/12),
  ]);
}

final salaryHikeDefinition = CalculatorDefinition(
  id: 'salary_hike',
  title: 'Salary Hike Calculator',
  description: 'Calculate salary increment amount and revised CTC.',
  category: CalculatorCategory.taxSalary,
  icon: LucideIcons.trendingUp,
  fields: [
    amount('salary', 'Current Annual Salary', min: 0.01),
    rate('hike', 'Increment Percentage (%)', initial: '10'),
  ],
  calculate: calculateSalaryHike,
  assumptions: 'Estimated result; actual terms and rounding may differ.',
);