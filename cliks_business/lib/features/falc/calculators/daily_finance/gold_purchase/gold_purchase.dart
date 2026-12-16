import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../core/calculators_definition.dart';
import '../../../models/calculators.dart';

CalcResult calculateGoldPurchase(Map<String, double> v) {
final gold=v['grams']!*v['gramRate']!;
  final wastage=gold*v['wastage']!/100;
  final making=gold*v['makingPct']!/100+v['makingFlat']!;
  final taxable=gold+wastage+making;
  final gst=taxable*v['gst']!/100;
  return CalcResult([
    CalcValue('Estimated Final Price',taxable+gst),CalcValue('Gold Base Value',gold),
    CalcValue('Wastage Charge',wastage),CalcValue('Making Charge',making),
    CalcValue('GST',gst),
  ],explanation:'Check jeweller invoice, purity, stone charges and applicable GST treatment; this model applies one GST rate to all listed charges.');
}

final goldPurchaseDefinition = CalculatorDefinition(
  id: 'gold_purchase',
  title: 'Gold Purchase Calculator',
  description: 'Estimate gold value, making and wastage charges, GST and final price.',
  category: CalculatorCategory.dailyFinance,
  icon: LucideIcons.coins,
  fields: [
    numeric('grams', 'Gold Weight (Grams)', min: 0.001, max: 100000),
    amount('gramRate', 'Gold Rate per Gram', min: 0.01),
    rate('wastage', 'Wastage (%)', initial: '0'),
    rate('makingPct', 'Making Charges (%)', initial: '0'),
    amount('makingFlat', 'Flat Making Charges', initial: '0'),
    rate('gst', 'GST Rate (%)', initial: '3'),
  ],
  calculate: calculateGoldPurchase,
  assumptions: 'Estimated result; actual terms and rounding may differ.',
);