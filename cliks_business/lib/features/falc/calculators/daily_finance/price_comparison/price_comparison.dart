import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../core/calculators_definition.dart';
import '../../../models/calculators.dart';

CalcResult calculatePriceComparison(Map<String, double> v) {
final a=v['p1']!/v['q1']!;
  final b=v['p2']!/v['q2']!;
  return CalcResult([
    CalcValue('Package A Unit Price',a),CalcValue('Package B Unit Price',b),
    CalcValue('Better Value (1=A, 2=B)',a<=b?1:2,type:CalcValueType.integer),
    CalcValue('Savings Per Unit',(a-b).abs()),
  ],explanation:'Compare quantities using the same measurement unit (e.g., both grams or both litres).');
}

final priceComparisonDefinition = CalculatorDefinition(
  id: 'price_comparison',
  title: 'Price Comparison Calculator',
  description: 'Compare unit prices across two package sizes to find better value.',
  category: CalculatorCategory.dailyFinance,
  icon: LucideIcons.scale,
  fields: [
    amount('p1', 'Package A Price', min: 0.01),
    numeric('q1', 'Package A Quantity', min: 0.000001),
    amount('p2', 'Package B Price', min: 0.01),
    numeric('q2', 'Package B Quantity', min: 0.000001),
  ],
  calculate: calculatePriceComparison,
  assumptions: 'Estimated result; actual terms and rounding may differ.',
);