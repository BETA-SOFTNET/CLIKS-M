import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../core/calculators_definition.dart';
import '../../core/math_utils.dart';
import '../../../models/calculators.dart';

CalcResult calculateRetirement(Map<String, double> v) {
final age=v['age']!.toInt();
  final retire=v['retire']!.toInt();
  final life=v['life']!.toInt();
  if(retire<=age || life<=retire) throw const CalculatorValidationException('Require current age < retirement age < planning end age.');
  final before=retire-age;
  final after=life-retire;
  final expenseAtRet=v['expenses']!*power(1+v['inflation']!/100,before);
  var needed=0.0;
  for(var year=0;year<after;year++) {
    needed+=12*expenseAtRet*power(1+v['inflation']!/100,year)/power(1+v['postReturn']!/100,year+1);
  }
  final projected=futureValueMonthly(v['monthly']!,v['preReturn']!,before*12,opening:v['current']!);
  return CalcResult([
    CalcValue('Required Retirement Corpus',needed),CalcValue('Projected Corpus',projected),
    CalcValue('Expected Shortfall',nonNegative(needed-projected)),
    CalcValue('Monthly Expense At Retirement',expenseAtRet),
    CalcValue('Years to Retirement',before.toDouble(),type:CalcValueType.integer),
  ],explanation:'Assumes steady returns/inflation and annual retirement withdrawals. Returns are not guaranteed; exclude taxes and sequence-of-return risks.');
}

final retirementDefinition = CalculatorDefinition(
  id: 'retirement',
  title: 'Retirement & Future Wealth Planner',
  description: 'Project retirement savings and estimate the corpus needed to fund retirement.',
  category: CalculatorCategory.financialPlanning,
  icon: LucideIcons.piggyBank,
  fields: [
    count('age', 'Current Age', min: 18, max: 90),
    count('retire', 'Retirement Age', min: 19, max: 95, initial: '60'),
    count('life', 'Planning Age Until', min: 20, max: 110, initial: '85'),
    amount('expenses', 'Current Monthly Retirement Expenses', min: 0.01),
    rate('inflation', 'Expected Inflation (%)', initial: '6'),
    rate('preReturn', 'Pre-Retirement Annual Return (%)', initial: '8'),
    rate('postReturn', 'Post-Retirement Annual Return (%)', initial: '6'),
    amount('current', 'Current Invested Corpus', initial: '0'),
    amount('monthly', 'Monthly Retirement Investment', initial: '0'),
  ],
  calculate: calculateRetirement,
  assumptions: 'Estimated result; actual terms and rounding may differ.',
);