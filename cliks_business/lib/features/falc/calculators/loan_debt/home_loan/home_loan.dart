import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../core/calculators_definition.dart';
import '../../core/math_utils.dart';
import '../../../models/calculators.dart';

CalcResult calculateHomeLoan(Map<String, double> v) {
if(v['down']! >= v['property']!) throw const CalculatorValidationException('Down payment must be less than the property price.');
  return loanResult(v['property']!-v['down']!,v['apr']!,v['years']!.toInt()*12,note:'Excludes stamp duty, insurance, taxes and lender fees.');
}

final homeLoanDefinition = CalculatorDefinition(
  id: 'home_loan',
  title: 'Home Loan Calculator',
  description: 'Calculate home loan EMI, total interest and amortization.',
  category: CalculatorCategory.loanDebt,
  icon: LucideIcons.house,
  fields: [
    amount('property', 'Property Price', min: 0.01),
    amount('down', 'Down Payment'),
    rate('apr', 'Loan Rate (%)', initial: '8.5'),
    count('years', 'Loan Tenure (Years)', max: 50),
  ],
  calculate: calculateHomeLoan,
  assumptions: 'Estimated result; actual terms and rounding may differ.',
);