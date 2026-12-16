import 'dart:math' as math;
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../core/calculators_definition.dart';
import '../../core/math_utils.dart';
import '../../../models/calculators.dart';

CalcResult calculateCreditCardMinimum(Map<String, double> v) {
var balance=v['balance']!;
  final r=annualToMonthly(v['apr']!);
  var interest=0.0;
  var paid=0.0;
  var months=0;
  while(balance>0.000001 && months<v['maxMonths']!.toInt()) {
    final monthlyInterest=balance*r;
    final due=balance+monthlyInterest;
    final payment=math.min(due,math.max(v['floor']!, balance*v['minimumPct']!/100));
    if (payment<=monthlyInterest && due>payment) throw const CalculatorValidationException('Minimum payment does not cover interest; balance will not reduce.');
    balance=nonNegative(due-payment);
    interest+=monthlyInterest;
    paid+=payment;
    months++;
  }
  return CalcResult([
    CalcValue('Simulated Months', months.toDouble(),type:CalcValueType.months),
    CalcValue('Interest Paid',interest),CalcValue('Remaining Balance',balance),
    CalcValue('Total Payments',paid),
  ], explanation: 'Issuer minimum-payment policies and new spending may differ.');
}

final creditCardMinimumDefinition = CalculatorDefinition(
  id: 'credit_card_minimum',
  title: 'Credit Card Minimum Payment Calculator',
  description: 'Estimate card payoff using your minimum-payment percentage and floor.',
  category: CalculatorCategory.loanDebt,
  icon: LucideIcons.creditCard,
  fields: [
    amount('balance', 'Card Balance', min: 0.01),
    rate('apr', 'Annual Interest Rate (%)', initial: '36'),
    rate('minimumPct', 'Minimum Payment (%)', min: 0.01, initial: '5'),
    amount('floor', 'Minimum Payment Floor', min: 0.01, initial: '200'),
    count('maxMonths', 'Maximum Months to Simulate', max: 1200, initial: '600'),
  ],
  calculate: calculateCreditCardMinimum,
  assumptions: 'Estimated result; actual terms and rounding may differ.',
);