import 'dart:math' as math;
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../core/calculators_definition.dart';
import '../../core/math_utils.dart';
import '../../../models/calculators.dart';

CalcResult calculateTaxRegime(Map<String, double> v) {
final newTax=newTaxEstimate(nonNegative(v['gross']!-v['newDed']!));
  final oldTax=oldTaxEstimate(nonNegative(v['gross']!-v['oldDed']!));
  return CalcResult([
    CalcValue('Lower Estimated Tax',math.min(newTax,oldTax)),
    CalcValue('New Regime Tax',newTax),CalcValue('Old Regime Tax',oldTax),
    CalcValue('Tax Difference',(newTax-oldTax).abs()),
    CalcValue('Lower Tax Regime (1=New, 2=Old)',newTax<=oldTax?1:2,type:CalcValueType.integer),
  ],explanation:'Illustrative AY 2026–27 rates, below-60 resident individual, ordinary income. Enter actually eligible deductions; excludes surcharge and special-rate income.');
}

final taxRegimeDefinition = CalculatorDefinition(
  id: 'tax_regime',
  title: 'Old vs New Regime Calculator',
  description: 'Compare estimated Indian income tax liabilities under both regimes.',
  category: CalculatorCategory.taxSalary,
  icon: LucideIcons.scale,
  fields: [
    amount('gross', 'Annual Gross Income', max: 5000000),
    amount('newDed', 'New-Regime Eligible Deductions', initial: '75000', max: 5000000),
    amount('oldDed', 'Old-Regime Eligible Deductions', initial: '200000', max: 5000000),
  ],
  calculate: calculateTaxRegime,
  assumptions: 'Estimated result; actual terms and rounding may differ.',
);