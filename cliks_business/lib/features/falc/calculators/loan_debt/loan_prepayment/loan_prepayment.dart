import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../core/calculators_definition.dart';
import '../../core/math_utils.dart';
import '../../../models/calculators.dart';

CalcResult calculateLoanPrepayment(Map<String, double> v) {
final original = amortize(v['principal']!, v['apr']!, v['months']!.toInt());
  final prepaid = amortize(v['principal']!, v['apr']!, v['months']!.toInt(), extraPayment: v['extra']!);
  return CalcResult([
    CalcValue('Interest Saved', nonNegative(original.interest-prepaid.interest)),
    CalcValue('New Monthly Payment', prepaid.monthlyEmi),
    CalcValue('Old Total Interest', original.interest),
    CalcValue('New Total Interest', prepaid.interest),
    CalcValue('Months Saved', (original.months-prepaid.months).toDouble(), type: CalcValueType.months),
  ], explanation: 'Assumes extra payment is made every month with no prepayment penalty.');
}

final loanPrepaymentDefinition = CalculatorDefinition(
  id: 'loan_prepayment',
  title: 'Loan Prepayment Calculator',
  description: 'Calculate interest savings through additional monthly repayments.',
  category: CalculatorCategory.loanDebt,
  icon: LucideIcons.trendingUp,
  fields: [
    amount('principal', 'Outstanding Principal', min: 0.01),
    rate('apr', 'Interest Rate (% p.a.)', initial: '9'),
    count('months', 'Remaining Tenure (Months)', max: 600),
    amount('extra', 'Extra Monthly Payment', min: 0),
  ],
  calculate: calculateLoanPrepayment,
  assumptions: 'Estimated result; actual terms and rounding may differ.',
);