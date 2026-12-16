import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../core/calculators_definition.dart';
import '../../core/math_utils.dart';
import '../../../models/calculators.dart';

CalcResult calculateLoanComparison(Map<String, double> v) {
final a = loanResult(v['p1']!,v['r1']!,v['m1']!.toInt());
  final b = loanResult(v['p2']!,v['r2']!,v['m2']!.toInt());
  final ai = a.values[2].value;
  final bi = b.values[2].value;
  return CalcResult([
    CalcValue('Offer A EMI', a.values[0].value), CalcValue('Offer B EMI', b.values[0].value),
    CalcValue('Offer A Interest', ai), CalcValue('Offer B Interest', bi),
    CalcValue('Interest Difference', (ai-bi).abs()),
    CalcValue('Lower-Interest Offer', ai<=bi ? 1 : 2, type: CalcValueType.integer),
  ], explanation: 'Different principal amounts or tenures are not directly equivalent; compare overall costs too.');
}

final loanComparisonDefinition = CalculatorDefinition(
  id: 'loan_comparison',
  title: 'Loan Comparison Calculator',
  description: 'Compare two loan offers side by side on EMI and total interest.',
  category: CalculatorCategory.loanDebt,
  icon: LucideIcons.scale,
  fields: [
    amount('p1', 'Offer A Principal', min: 0.01),
    rate('r1', 'Offer A Annual Rate (%)', initial: '9'),
    count('m1', 'Offer A Tenure (Months)', max: 600),
    amount('p2', 'Offer B Principal', min: 0.01),
    rate('r2', 'Offer B Annual Rate (%)', initial: '10'),
    count('m2', 'Offer B Tenure (Months)', max: 600),
  ],
  calculate: calculateLoanComparison,
  assumptions: 'Estimated result; actual terms and rounding may differ.',
);