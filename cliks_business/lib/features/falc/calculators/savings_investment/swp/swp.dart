import 'dart:math' as math;
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../core/calculators_definition.dart';
import '../../core/math_utils.dart';
import '../../../models/calculators.dart';

CalcResult calculateSwp(Map<String, double> v) {
var balance=v['principal']!;
  var withdrawn=0.0;
  var actual=0;
  for(var m=0;m<v['months']!.toInt();m++) {
    if(balance<=0.000001) break;
    balance*=1+v['rate']!/1200;
    final payment=math.min(balance,v['withdraw']!);
    balance=nonNegative(balance-payment);
    withdrawn+=payment;
    actual++;
  }
  return CalcResult([
    CalcValue('Remaining Corpus',balance),CalcValue('Total Withdrawn',withdrawn),
    CalcValue('Withdrawals Made',actual.toDouble(),type:CalcValueType.integer),
  ],explanation:'Withdrawals are applied at month-end; return is hypothetical and constant.');
}

final swpDefinition = CalculatorDefinition(
  id: 'swp',
  title: 'SWP Calculator',
  description: 'Calculate systematic monthly withdrawals and remaining corpus.',
  category: CalculatorCategory.savingsInvestment,
  icon: LucideIcons.wallet,
  fields: [
    amount('principal', 'Opening Investment Corpus', min: 0.01),
    amount('withdraw', 'Monthly Withdrawal', min: 0.01),
    rate('rate', 'Expected Annual Return (%)', initial: '7'),
    count('months', 'Withdrawal Months', max: 1200),
  ],
  calculate: calculateSwp,
  assumptions: 'Estimated result; actual terms and rounding may differ.',
);