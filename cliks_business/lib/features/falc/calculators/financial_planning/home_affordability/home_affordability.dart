import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../core/calculators_definition.dart';
import '../../core/math_utils.dart';
import '../../../models/calculators.dart';

CalcResult calculateHomeAffordability(Map<String, double> v) {
final emiCapacity=nonNegative(v['income']!*v['foir']!/100-v['existing']!);
  final perUnit=loanEmi(1,v['apr']!,v['years']!.toInt()*12);
  final mortgage=emiCapacity/perUnit;
  final homePrice=nonNegative(mortgage+v['down']!-v['closing']!);
  return CalcResult([
    CalcValue('Estimated Affordable Home Price',homePrice),CalcValue('Loan Capacity',mortgage),
    CalcValue('Affordable New EMI',emiCapacity),CalcValue('Down Payment',v['down']!),
  ],explanation:'Simple FOIR affordability estimate, not a lender eligibility decision. Closing costs are deducted from available purchase budget.');
}

final homeAffordabilityDefinition = CalculatorDefinition(
  id: 'home_affordability',
  title: 'Home Affordability Calculator',
  description: 'Estimate affordable home price based on income and down payment.',
  category: CalculatorCategory.financialPlanning,
  icon: LucideIcons.house,
  fields: [
    amount('income', 'Monthly Take-Home Income', min: 0.01),
    amount('existing', 'Existing Monthly EMIs'),
    rate('foir', 'Maximum EMI-to-Income Ratio (%)', min: 1, max: 90, initial: '40'),
    rate('apr', 'Mortgage Annual Rate (%)', initial: '8.5'),
    count('years', 'Loan Years', max: 50),
    amount('down', 'Available Down Payment'),
    amount('closing', 'Estimated Closing / Stamp Charges'),
  ],
  calculate: calculateHomeAffordability,
  assumptions: 'Estimated result; actual terms and rounding may differ.',
);