import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../core/calculators_definition.dart';
import '../../core/math_utils.dart';
import '../../../models/calculators.dart';

CalcResult calculateFinancialSimulator(Map<String, double> v) {
if(v['down']!>=v['price']!) throw const CalculatorValidationException('Down payment must be less than the purchase price.');
  final monthlyEmi=loanEmi(v['price']!-v['down']!,v['apr']!,v['months']!.toInt());
  final cashOption=v['cash']!+v['inflow']!-v['expenses']!-v['price']!;
  final emiOption=v['cash']!+v['inflow']!-v['expenses']!-v['down']!-monthlyEmi;
  return CalcResult([
    CalcValue('30-Day Balance With EMI',emiOption),CalcValue('30-Day Balance If Cash Purchase',cashOption),
    CalcValue('Loan EMI',monthlyEmi),
    CalcValue('Total Loan Interest',monthlyEmi*v['months']!-(v['price']!-v['down']!)),
  ],explanation:'Only a 30-day cash position comparison; financing has long-term obligations and may carry extra fees.');
}

final financialSimulatorDefinition = CalculatorDefinition(
  id: 'financial_simulator',
  title: 'Financial Simulator',
  description: 'Compare a cash purchase and EMI financing against 30-day cash flow.',
  category: CalculatorCategory.financialPlanning,
  icon: LucideIcons.arrowLeftRight,
  fields: [
    amount('cash', 'Available Cash', min: 0),
    amount('price', 'Purchase Price', min: 0.01),
    amount('inflow', 'Expected Next 30-Day Inflows'),
    amount('expenses', 'Other Next 30-Day Expenses'),
    amount('down', 'Financed Option Down Payment'),
    rate('apr', 'Loan Annual Rate (%)', initial: '12'),
    count('months', 'Loan Tenure (Months)', max: 600),
  ],
  calculate: calculateFinancialSimulator,
  assumptions: 'Estimated result; actual terms and rounding may differ.',
);