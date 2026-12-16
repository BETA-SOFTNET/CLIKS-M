import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../core/calculators_definition.dart';
import '../../core/math_utils.dart';
import '../../../models/calculators.dart';

CalcResult calculateLoanInterest(Map<String, double> v) {
return loanResult(v['principal']!, v['apr']!, v['months']!.toInt());
}

final loanInterestDefinition = CalculatorDefinition(
  id: 'loan_interest',
  title: 'Loan Interest Calculator',
  description: 'Calculate total loan interest and effective borrowing cost.',
  category: CalculatorCategory.loanDebt,
  icon: LucideIcons.percent,
  fields: [
    amount('principal', 'Principal Amount', min: 0.01),
    rate('apr', 'Interest Rate (% p.a.)', initial: '10'),
    count('months', 'Tenure (Months)', max: 600),
  ],
  calculate: calculateLoanInterest,
  assumptions: 'Estimated result; actual terms and rounding may differ.',
);