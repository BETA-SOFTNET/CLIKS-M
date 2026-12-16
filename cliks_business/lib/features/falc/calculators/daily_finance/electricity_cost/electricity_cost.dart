import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../core/calculators_definition.dart';
import '../../../models/calculators.dart';

CalcResult calculateElectricityCost(Map<String, double> v) {
final kwh=v['watts']!*v['hours']!/1000;
  return CalcResult([
    CalcValue('Monthly Electricity Cost',kwh*v['days']!*v['unitRate']!),
    CalcValue('Daily Electricity Cost',kwh*v['unitRate']!),
    CalcValue('Monthly Units (kWh)',kwh*v['days']!,type:CalcValueType.decimal),
  ],explanation:'Uses a flat price per kWh; tiered tariffs, taxes and fixed charges are excluded.');
}

final electricityCostDefinition = CalculatorDefinition(
  id: 'electricity_cost',
  title: 'Electricity Cost Calculator',
  description: 'Calculate daily and monthly appliance electricity costs.',
  category: CalculatorCategory.dailyFinance,
  icon: LucideIcons.zap,
  fields: [
    numeric('watts', 'Appliance Power (Watts)', min: 0.01),
    numeric('hours', 'Daily Usage (Hours)', min: 0.01, max: 24),
    amount('unitRate', 'Price per kWh', min: 0.01),
    count('days', 'Days per Month', max: 31, initial: '30'),
  ],
  calculate: calculateElectricityCost,
  assumptions: 'Estimated result; actual terms and rounding may differ.',
);