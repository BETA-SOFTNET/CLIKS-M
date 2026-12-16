import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../core/calculators_definition.dart';
import '../../core/math_utils.dart';
import '../../../models/calculators.dart';

CalcResult calculateRoi(Map<String, double> v) {
final gain=v['final']!-v['cost']!;
  return CalcResult([
    CalcValue('Return on Investment',ratioPct(gain,v['cost']!),type:CalcValueType.percent),
    CalcValue('Net Gain/Loss',gain),CalcValue('Final Value',v['final']!),
  ],explanation:'Include fees and taxes in investment cost if they apply.');
}

final roiDefinition = CalculatorDefinition(
  id: 'roi',
  title: 'ROI Calculator',
  description: 'Calculate percentage return on investment and net gain.',
  category: CalculatorCategory.savingsInvestment,
  icon: LucideIcons.percent,
  fields: [
    amount('cost', 'Total Investment Cost', min: 0.01),
    amount('final', 'Final Investment Value'),
  ],
  calculate: calculateRoi,
  assumptions: 'Estimated result; actual terms and rounding may differ.',
);