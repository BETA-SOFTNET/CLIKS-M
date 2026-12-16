import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../core/calculators_definition.dart';
import '../../core/math_utils.dart';
import '../../../models/calculators.dart';

CalcResult calculateIncomeTax(Map<String, double> v) {
final isOld=v['regime']==1;
  final taxable=nonNegative(v['gross']!-(isOld?v['oldDed']!:v['newDed']!));
  final tax=isOld?oldTaxEstimate(taxable):newTaxEstimate(taxable);
  return CalcResult([
    CalcValue('Estimated Tax Including Cess',tax),CalcValue('Taxable Income',taxable),
    CalcValue('Estimated After-Tax Income',v['gross']!-tax),
  ],explanation:'Illustrative AY 2026–27 slabs for a resident individual below 60 on ordinary income; assumes rebate eligibility. No surcharge, special-rate gains, exemptions or marginal relief for surcharge. Verify tax-year rules before filing.');
}

final incomeTaxDefinition = CalculatorDefinition(
  id: 'income_tax',
  title: 'Income Tax Calculator',
  description: 'Estimate Indian individual income tax on ordinary income using selected regime.',
  category: CalculatorCategory.taxSalary,
  icon: LucideIcons.shieldCheck,
  fields: [
    amount('gross', 'Annual Gross Income', max: 5000000, min: 0),
    select('regime', 'Tax Regime', const [CalcOption(0, 'New'), CalcOption(1, 'Old')]),
    amount('newDed', 'New-Regime Eligible Deductions', max: 5000000, initial: '75000'),
    amount('oldDed', 'Old-Regime Eligible Deductions', max: 5000000, initial: '50000'),
  ],
  calculate: calculateIncomeTax,
  assumptions: 'Regime-specific Indian tax; illustrative AY 2026–27 slabs only. Not a filing-ready return. Income capped at ₹50 lakh to exclude surcharge cases.',
);