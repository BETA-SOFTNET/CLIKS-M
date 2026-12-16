import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../core/calculators_definition.dart';
import '../../core/math_utils.dart';
import '../../../models/calculators.dart';

CalcResult calculateLoanEligibility(Map<String, double> v) {
final affordable = nonNegative(v['income']! * v['foir']! / 100 - v['existing']!);
  final perRupeeEmi = loanEmi(1, v['apr']!, v['months']!.toInt());
  final eligibleLoan = perRupeeEmi == 0 ? 0.0 : affordable / perRupeeEmi;
  return CalcResult([
    CalcValue('Estimated Eligible Loan', eligibleLoan), CalcValue('Affordable EMI', affordable),
    CalcValue('Current EMI', v['existing']!), CalcValue('Target FOIR', v['foir']!, type: CalcValueType.percent),
  ], explanation: 'FOIR is a user-entered affordability assumption, not a bank approval.');
}

final loanEligibilityDefinition = CalculatorDefinition(
  id: 'loan_eligibility',
  title: 'Loan Eligibility Calculator',
  description: 'Estimate loan eligibility based on income and existing obligations.',
  category: CalculatorCategory.loanDebt,
  icon: LucideIcons.landmark,
  fields: [
    amount('income', 'Monthly Net Income', min: 0.01),
    amount('existing', 'Existing Monthly EMIs'),
    rate('foir', 'Maximum EMI-to-Income Ratio (%)', min: 1, max: 90, initial: '50'),
    rate('apr', 'Interest Rate (% p.a.)', initial: '9'),
    count('months', 'Loan Tenure (Months)', max: 600),
  ],
  calculate: calculateLoanEligibility,
  assumptions: 'Estimated result; actual terms and rounding may differ.',
);