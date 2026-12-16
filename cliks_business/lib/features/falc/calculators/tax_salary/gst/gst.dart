import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../core/calculators_definition.dart';
import '../../../models/calculators.dart';

CalcResult calculateGst(Map<String, double> v) {
final base=v['mode']==1?v['amount']!/(1+v['gst']!/100):v['amount']!;
  final tax=base*v['gst']!/100;
  final inter=v['supply']==1;
  return CalcResult([
    CalcValue('Total Including GST',base+tax),CalcValue('Base Amount',base),
    CalcValue('Total GST',tax),CalcValue('CGST',inter?0:tax/2),
    CalcValue('SGST',inter?0:tax/2),CalcValue('IGST',inter?tax:0),
  ],explanation:'User-supplied GST rate and intra/inter-state treatment. Verify product classification and legal eligibility.');
}

final gstDefinition = CalculatorDefinition(
  id: 'gst',
  title: 'GST Calculator',
  description: 'Calculate GST-inclusive and GST-exclusive amounts with CGST/SGST split.',
  category: CalculatorCategory.taxSalary,
  icon: LucideIcons.receipt,
  fields: [
    amount('amount', 'Entered Amount', min: 0.01),
    rate('gst', 'GST Rate (%)', max: 40, initial: '18'),
    select('mode', 'Price Includes GST?', const [CalcOption(0, 'No, add GST'), CalcOption(1, 'Yes, extract GST')]),
    select('supply', 'Tax Type', const [CalcOption(0, 'Intra-State (CGST + SGST)'), CalcOption(1, 'Inter-State (IGST)')]),
  ],
  calculate: calculateGst,
  assumptions: 'Estimated result; actual terms and rounding may differ.',
);