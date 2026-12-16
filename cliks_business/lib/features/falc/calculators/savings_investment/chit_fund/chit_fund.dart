
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/calculators_definition.dart';
import '../../../models/calculators.dart';

CalcResult calculateChitFund(Map<String, double> values) {
  final monthlyInstallment = values['installment']!;
  final months = values['months']!.toInt();
  final discountPercentage = values['discount']!;
  final commissionPercentage = values['commission']!;

  if (commissionPercentage > discountPercentage) {
    throw const CalculatorValidationException(
      'Organizer commission cannot exceed the auction discount.',
    );
  }

  final faceValue = monthlyInstallment * months;

  final discount =
      faceValue * discountPercentage / 100;

  final organizerCommission =
      faceValue * commissionPercentage / 100;

  final memberDividend =
      (discount - organizerCommission) / months;

  final auctionPayout = faceValue - discount;

  return CalcResult(
    [
      CalcValue('Face Value', faceValue),
      CalcValue('Illustrative Auction Payout', auctionPayout),
      CalcValue('Illustrative Member Dividend', memberDividend),
      CalcValue('Organizer Commission', organizerCommission),
    ],
    explanation:
        'Illustrative single-auction calculation only. '
        'Actual chit fund payments, dividends and payouts vary '
        'with the agreement and auction terms.',
  );
}

final chitFundDefinition = CalculatorDefinition(
  id: 'chit_fund',
  title: 'Chit Fund Calculator',
  description:
      'Estimate chit contributions, dividend and payout '
      'using your assumptions.',
  category: CalculatorCategory.savingsInvestment,
  icon: LucideIcons.piggyBank,
  fields: [
    amount(
      'installment',
      'Monthly Face Installment',
      min: 0.01,
    ),
    count(
      'months',
      'Number of Members/Months',
      max: 120,
    ),
    rate(
      'discount',
      'Auction Discount (%)',
      initial: '20',
    ),
    rate(
      'commission',
      'Organizer Commission (%)',
      initial: '5',
    ),
  ],
  calculate: calculateChitFund,
);
