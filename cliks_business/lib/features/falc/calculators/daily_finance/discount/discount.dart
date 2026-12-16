import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../core/calculators_definition.dart';
import '../../../models/calculators.dart';

CalcResult calculateDiscount(Map<String, double> v) {
final amount=v['price']!*v['discount']!/100+v['flat']!;
  if(amount>v['price']!) throw const CalculatorValidationException('Discounts cannot exceed the marked price.');
  return CalcResult([
    CalcValue('Final Price',v['price']!-amount),CalcValue('Total Savings',amount),
  ]);
}

final discountDefinition = CalculatorDefinition(
  id: 'discount',
  title: 'Discount Calculator',
  description: 'Calculate final price and savings after percentage discount.',
  category: CalculatorCategory.dailyFinance,
  icon: LucideIcons.percent,
  fields: [
    amount('price', 'Marked Price', min: 0.01),
    rate('discount', 'Discount (%)', initial: '10'),
    amount('flat', 'Additional Flat Discount', initial: '0'),
  ],
  calculate: calculateDiscount,
  assumptions: 'Estimated result; actual terms and rounding may differ.',
);