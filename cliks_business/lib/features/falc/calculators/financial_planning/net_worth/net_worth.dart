import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../core/calculators_definition.dart';
import '../../../models/calculators.dart';

CalcResult calculateNetWorth(Map<String, double> v) {
final assets=v['cash']!+v['investments']!+v['property']!;
  final debts=v['loans']!+v['cards']!+v['other']!;
  return CalcResult([
    CalcValue('Net Worth',assets-debts),CalcValue('Total Assets',assets),
    CalcValue('Total Liabilities',debts),
  ],explanation:'Enter realistic market values and liabilities as of the same date.');
}

final netWorthDefinition = CalculatorDefinition(
  id: 'net_worth',
  title: 'Net Worth Calculator',
  description: 'Calculate total assets minus total liabilities.',
  category: CalculatorCategory.financialPlanning,
  icon: LucideIcons.landmark,
  fields: [
    amount('cash', 'Cash & Bank'),
    amount('investments', 'Investments'),
    amount('property', 'Property & Other Assets'),
    amount('loans', 'Outstanding Loans'),
    amount('cards', 'Credit Card Balances'),
    amount('other', 'Other Liabilities'),
  ],
  calculate: calculateNetWorth,
  assumptions: 'Estimated result; actual terms and rounding may differ.',
);