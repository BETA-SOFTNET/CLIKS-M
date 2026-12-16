import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../core/calculators_definition.dart';
import '../../../models/calculators.dart';

CalcResult calculateLoanProcessingFee(Map<String, double> v) {
final processing=v['principal']!*v['feePct']!/100;
  final tax=processing*v['gst']!/100;
  final fees=processing+tax+v['fixed']!+v['other']!;
  final net=v['principal']!-fees;
  if(net<0) throw const CalculatorValidationException('Charges exceed the loan amount.');
  return CalcResult([
    CalcValue('Net Disbursement',net),CalcValue('Total Fees and Taxes',fees),
    CalcValue('Processing Fee',processing),CalcValue('GST on Processing Fee',tax),
  ],explanation:'Tax is applied to the processing fee, not the loan principal.');
}

final loanProcessingFeeDefinition = CalculatorDefinition(
  id: 'loan_processing_fee',
  title: 'Loan Processing Fee Calculator',
  description: 'Estimate loan fees, taxes, other charges and net disbursement.',
  category: CalculatorCategory.loanDebt,
  icon: LucideIcons.receipt,
  fields: [
    amount('principal', 'Sanctioned Loan', min: 0.01),
    rate('feePct', 'Processing Fee (%)', initial: '1'),
    rate('gst', 'GST on Fee (%)', initial: '18'),
    amount('fixed', 'Fixed Charges', initial: '0'),
    amount('other', 'Other Charges', initial: '0'),
  ],
  calculate: calculateLoanProcessingFee,
  assumptions: 'Estimated result; actual terms and rounding may differ.',
);