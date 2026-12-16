import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../core/calculators_definition.dart';
import '../../../models/calculators.dart';

CalcResult calculatePpf(Map<String, double> v) {
var corpus=v['opening']!;
  for(var year=0;year<v['years']!.toInt();year++) {
    corpus=(corpus+v['annual']!)*(1+v['rate']!/100);
  }
  final deposits=v['annual']!*v['years']!;
  return CalcResult([
    CalcValue('Estimated Corpus',corpus),CalcValue('New Contributions',deposits),
    CalcValue('Estimated Interest',corpus-v['opening']!-deposits),
  ],explanation:'Assumes annual deposit at start of each year and constant user-entered rate. Actual PPF interest is calculated monthly and credited annually; verify current rules.');
}

final ppfDefinition = CalculatorDefinition(
  id: 'ppf',
  title: 'PPF Calculator',
  description: 'Calculate estimated Public Provident Fund maturity and returns.',
  category: CalculatorCategory.savingsInvestment,
  icon: LucideIcons.shieldCheck,
  fields: [
    amount('annual', 'Annual Contribution', min: 500, max: 150000, initial: '50000'),
    rate('rate', 'Assumed Annual Interest (%)', initial: '7.1'),
    count('years', 'Investment Years', min: 15, max: 50, initial: '15'),
    amount('opening', 'Existing Balance', initial: '0'),
  ],
  calculate: calculatePpf,
  assumptions: 'Estimated result; actual terms and rounding may differ.',
);