import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../core/calculators_definition.dart';
import '../../../models/calculators.dart';

CalcResult calculateSalary(Map<String, double> v) {
final gross=v['ctc']!/12;
  final deducted=v['pf']!+v['pt']!+v['incomeTax']!/12+v['other']!;
  if(deducted>gross) throw const CalculatorValidationException('Monthly deductions exceed gross monthly salary.');
  return CalcResult([
    CalcValue('Estimated Monthly Take-Home',gross-deducted),
    CalcValue('Gross Monthly Salary',gross),CalcValue('Monthly Deductions',deducted),
    CalcValue('Estimated Annual Take-Home',(gross-deducted)*12),
  ],explanation:'Treat annual input as gross payable salary. If your CTC includes employer costs or non-cash benefits, adjust the input accordingly.');
}

final salaryDefinition = CalculatorDefinition(
  id: 'salary',
  title: 'Salary Calculator',
  description: 'Calculate gross CTC and estimated monthly take-home salary.',
  category: CalculatorCategory.taxSalary,
  icon: LucideIcons.briefcaseBusiness,
  fields: [
    amount('ctc', 'Annual Gross Salary / CTC', min: 0.01),
    amount('pf', 'Employee PF per Month', initial: '0'),
    amount('pt', 'Professional Tax per Month', initial: '0'),
    amount('incomeTax', 'Estimated Annual Income Tax', initial: '0'),
    amount('other', 'Other Monthly Deductions', initial: '0'),
  ],
  calculate: calculateSalary,
  assumptions: 'Estimated result; actual terms and rounding may differ.',
);