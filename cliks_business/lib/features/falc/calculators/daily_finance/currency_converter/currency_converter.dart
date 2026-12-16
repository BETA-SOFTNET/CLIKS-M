import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../core/calculators_definition.dart';
import '../../../models/calculators.dart';

CalcResult calculateCurrencyConverter(Map<String, double> v) {
final converted=v['amount']!*v['rate']!;
  return CalcResult([
    CalcValue('Converted Amount (Target Currency)',converted,type:CalcValueType.decimal),
    CalcValue('Exchange Rate Used',v['rate']!,type:CalcValueType.decimal),
  ],explanation:'Uses your entered exchange rate, NOT live FX data; excludes conversion fees.');
}

final currencyConverterDefinition = CalculatorDefinition(
  id: 'currency_converter',
  title: 'Currency Converter',
  description: 'Convert amounts between currencies using a user-entered exchange rate.',
  category: CalculatorCategory.dailyFinance,
  icon: LucideIcons.arrowLeftRight,
  fields: [
    amount('amount', 'Source Amount', min: 0.01),
    numeric('rate', 'Target Units per Source Unit', min: 0.00000001, max: 1000000000),
  ],
  calculate: calculateCurrencyConverter,
  assumptions: 'Estimated result; actual terms and rounding may differ.',
);