import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../core/calculators_definition.dart';
import '../../../models/calculators.dart';

CalcResult calculateLeaveDeduction(Map<String, double> v) {
if(v['days']!>v['divisor']!) throw const CalculatorValidationException('Unpaid days cannot exceed selected payroll divisor.');
  final deduction=v['salary']!*v['days']!/v['divisor']!;
  return CalcResult([
    CalcValue('Leave Deduction',deduction),CalcValue('Salary After Deduction',v['salary']!-deduction),
    CalcValue('Per-Day Salary',v['salary']!/v['divisor']!),
  ],explanation:'Company payroll policies determine paid/unpaid leave and divisor days.');
}

final leaveDeductionDefinition = CalculatorDefinition(
  id: 'leave_deduction',
  title: 'Leave Deduction Calculator',
  description: 'Calculate unpaid leave salary deductions using your company policy.',
  category: CalculatorCategory.taxSalary,
  icon: LucideIcons.receipt,
  fields: [
    amount('salary', 'Monthly Salary', min: 0.01),
    numeric('days', 'Unpaid Leave Days', min: 0, max: 31),
    select('divisor', 'Payroll Days Divisor', const [CalcOption(26, '26 Days'), CalcOption(30, '30 Days'), CalcOption(31, '31 Days')], initial: '30'),
  ],
  calculate: calculateLeaveDeduction,
  assumptions: 'Estimated result; actual terms and rounding may differ.',
);