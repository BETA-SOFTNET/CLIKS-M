import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../core/calculators_definition.dart';
import '../../../models/calculators.dart';

CalcResult calculateMonthlyBudget(Map<String, double> v) {
final percentTotal=v['needs']!+v['wants']!+v['savings']!;
  if(percentTotal>100.000001) throw const CalculatorValidationException('Needs + wants + savings percentages must not exceed 100%.');
  final projectedSave=v['income']!*v['savings']!/100;
  final cashRemaining=v['income']!-v['actualNeeds']!-v['actualWants']!;
  return CalcResult([
    CalcValue('Planned Savings',projectedSave),CalcValue('Needs Budget',v['income']!*v['needs']!/100),
    CalcValue('Wants Budget',v['income']!*v['wants']!/100),
    CalcValue('Current Unspent Income',cashRemaining),
    CalcValue('Unallocated Percentage',100-percentTotal,type:CalcValueType.percent),
  ],explanation:'Budget allocation is customizable; negative remaining means you have spent more than income.');
}

final monthlyBudgetDefinition = CalculatorDefinition(
  id: 'monthly_budget',
  title: 'Monthly Budget Calculator',
  description: 'Analyze Needs, Wants, and Savings allocation against income.',
  category: CalculatorCategory.financialPlanning,
  icon: LucideIcons.wallet,
  fields: [
    amount('income', 'Monthly Take-Home Income', min: 0.01),
    rate('needs', 'Needs Allocation (%)', initial: '50'),
    rate('wants', 'Wants Allocation (%)', initial: '30'),
    rate('savings', 'Savings Allocation (%)', initial: '20'),
    amount('actualNeeds', 'Actual Needs Spending', initial: '0'),
    amount('actualWants', 'Actual Wants Spending', initial: '0'),
  ],
  calculate: calculateMonthlyBudget,
  assumptions: 'Estimated result; actual terms and rounding may differ.',
);