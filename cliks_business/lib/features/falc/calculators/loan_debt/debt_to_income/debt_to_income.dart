import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../core/calculators_definition.dart';
import '../../core/math_utils.dart';
import '../../../models/calculators.dart';

CalcResult calculateDebtToIncome(Map<String, double> v) {
final monthly = v['emi']!+v['cards']!;
  return CalcResult([
    CalcValue('Debt-to-Income Ratio', ratioPct(monthly,v['income']!),type:CalcValueType.percent),
    CalcValue('Total Monthly Debt', monthly), CalcValue('Income After Debt', v['income']!-monthly),
  ], explanation: 'A simple gross-income DTI estimate; lending standards may use different income definitions.');
}

final debtToIncomeDefinition = CalculatorDefinition(
  id: 'debt_to_income',
  title: 'Debt-to-Income Calculator',
  description: 'Calculate the percentage of monthly income used for debt repayments.',
  category: CalculatorCategory.loanDebt,
  icon: LucideIcons.creditCard,
  fields: [
    amount('income', 'Gross Monthly Income', min: 0.01),
    amount('emi', 'Monthly Loan EMIs'),
    amount('cards', 'Monthly Card Debt Payments'),
  ],
  calculate: calculateDebtToIncome,
  assumptions: 'Estimated result; actual terms and rounding may differ.',
);