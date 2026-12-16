import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../core/calculators_definition.dart';
import '../../core/math_utils.dart';
import '../../../models/calculators.dart';

CalcResult calculateVehicleLoan(Map<String, double> v) {
if(v['down']! >= v['price']!) throw const CalculatorValidationException('Down payment must be less than vehicle price.');
  return loanResult(v['price']!-v['down']!,v['apr']!,v['months']!.toInt(),note:'Assumes reducing-balance financing without extra charges.');
}

final vehicleLoanDefinition = CalculatorDefinition(
  id: 'vehicle_loan',
  title: 'Vehicle Loan Calculator',
  description: 'Calculate car and bike loan monthly EMIs and interest.',
  category: CalculatorCategory.loanDebt,
  icon: LucideIcons.car,
  fields: [
    amount('price', 'On-Road Vehicle Price', min: 0.01),
    amount('down', 'Down Payment'),
    rate('apr', 'Annual Rate (%)', initial: '10'),
    count('months', 'Loan Tenure (Months)', max: 120),
  ],
  calculate: calculateVehicleLoan,
  assumptions: 'Estimated result; actual terms and rounding may differ.',
);