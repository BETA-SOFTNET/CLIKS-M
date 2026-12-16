// Display-only preview metrics for the 46 Falc calculators.
// No calculation is performed and these values must NEVER be exported.
// Keep these metric labels in sync if a calculator formula changes its outputs.
import 'calculators_definition.dart';

class CalculatorEmptyResults {
  const CalculatorEmptyResults._();

  static const Map<String, CalcResult> _templates = {
    'debt_to_income': CalcResult(
      [
        CalcValue('Debt-to-Income Ratio', 0, type: CalcValueType.percent),
        CalcValue('Total Monthly Debt', 0),
        CalcValue('Income After Debt', 0),
      ],
    ),
    'credit_card_minimum': CalcResult(
      [
        CalcValue('Simulated Months', 0, type: CalcValueType.months),
        CalcValue('Interest Paid', 0),
        CalcValue('Remaining Balance', 0),
        CalcValue('Total Payments', 0),
      ],
    ),
    'loan_interest': CalcResult(
      [
        CalcValue('Monthly EMI', 0),
        CalcValue('Principal', 0),
        CalcValue('Total Interest', 0),
        CalcValue('Total Repayment', 0),
        CalcValue('Loan Tenure', 0, type: CalcValueType.months),
        CalcValue('Annual Interest Rate', 0, type: CalcValueType.percent),
      ],
      breakdown: [
        CalcValue('Principal', 0),
        CalcValue('Interest', 0),
      ],
    ),
    'emi': CalcResult(
      [
        CalcValue('Monthly EMI', 0),
        CalcValue('Principal Amount', 0),
        CalcValue('Total Interest', 0),
        CalcValue('Total Repayment', 0),
      ],
      breakdown: [
        CalcValue('Principal', 0),
        CalcValue('Total Interest', 0),
      ],
    ),
    'loan_prepayment': CalcResult(
      [
        CalcValue('Interest Saved', 0),
        CalcValue('New Monthly Payment', 0),
        CalcValue('Old Total Interest', 0),
        CalcValue('New Total Interest', 0),
        CalcValue('Months Saved', 0, type: CalcValueType.months),
      ],
    ),
    'home_loan': CalcResult(
      [
        CalcValue('Monthly EMI', 0),
        CalcValue('Principal', 0),
        CalcValue('Total Interest', 0),
        CalcValue('Total Repayment', 0),
        CalcValue('Loan Tenure', 0, type: CalcValueType.months),
        CalcValue('Annual Interest Rate', 0, type: CalcValueType.percent),
      ],
      breakdown: [
        CalcValue('Principal', 0),
        CalcValue('Interest', 0),
      ],
    ),
    'loan_processing_fee': CalcResult(
      [
        CalcValue('Net Disbursement', 0),
        CalcValue('Total Fees and Taxes', 0),
        CalcValue('Processing Fee', 0),
        CalcValue('GST on Processing Fee', 0),
      ],
    ),
    'vehicle_loan': CalcResult(
      [
        CalcValue('Monthly EMI', 0),
        CalcValue('Principal', 0),
        CalcValue('Total Interest', 0),
        CalcValue('Total Repayment', 0),
        CalcValue('Loan Tenure', 0, type: CalcValueType.months),
        CalcValue('Annual Interest Rate', 0, type: CalcValueType.percent),
      ],
      breakdown: [
        CalcValue('Principal', 0),
        CalcValue('Interest', 0),
      ],
    ),
    'credit_card_payoff': CalcResult(
      [
        CalcValue('Months to Pay Off', 0, type: CalcValueType.months),
        CalcValue('Total Interest', 0),
        CalcValue('Total Payments', 0),
      ],
    ),
    'credit_utilization': CalcResult(
      [
        CalcValue('Credit Utilization', 0, type: CalcValueType.percent),
        CalcValue('Available Limit', 0),
        CalcValue('Used Credit', 0),
      ],
    ),
    'loan_comparison': CalcResult(
      [
        CalcValue('Offer A EMI', 0),
        CalcValue('Offer B EMI', 0),
        CalcValue('Offer A Interest', 0),
        CalcValue('Offer B Interest', 0),
        CalcValue('Interest Difference', 0),
        CalcValue('Lower-Interest Offer', 0, type: CalcValueType.integer),
      ],
    ),
    'loan_eligibility': CalcResult(
      [
        CalcValue('Estimated Eligible Loan', 0),
        CalcValue('Affordable EMI', 0),
        CalcValue('Current EMI', 0),
        CalcValue('Target FOIR', 0, type: CalcValueType.percent),
      ],
    ),
    'leave_deduction': CalcResult(
      [
        CalcValue('Leave Deduction', 0),
        CalcValue('Salary After Deduction', 0),
        CalcValue('Per-Day Salary', 0),
      ],
    ),
    'income_tax': CalcResult(
      [
        CalcValue('Estimated Tax Including Cess', 0),
        CalcValue('Taxable Income', 0),
        CalcValue('Estimated After-Tax Income', 0),
      ],
    ),
    'salary_hike': CalcResult(
      [
        CalcValue('New Annual Salary', 0),
        CalcValue('Annual Increase', 0),
        CalcValue('New Monthly Salary', 0),
      ],
    ),
    'tax_regime': CalcResult(
      [
        CalcValue('Lower Estimated Tax', 0),
        CalcValue('New Regime Tax', 0),
        CalcValue('Old Regime Tax', 0),
        CalcValue('Tax Difference', 0),
        CalcValue('Lower Tax Regime (1=New, 2=Old)', 0, type: CalcValueType.integer),
      ],
    ),
    'gratuity': CalcResult(
      [
        CalcValue('Estimated Payable Gratuity', 0),
        CalcValue('Formula Amount Before Cap', 0),
      ],
    ),
    'tds': CalcResult(
      [
        CalcValue('TDS Amount', 0),
        CalcValue('Net Payment', 0),
        CalcValue('Gross Payment', 0),
      ],
    ),
    'gst': CalcResult(
      [
        CalcValue('Total Including GST', 0),
        CalcValue('Base Amount', 0),
        CalcValue('Total GST', 0),
        CalcValue('CGST', 0),
        CalcValue('SGST', 0),
        CalcValue('IGST', 0),
      ],
    ),
    'hra': CalcResult(
      [
        CalcValue('Estimated HRA Exemption', 0),
        CalcValue('Taxable HRA', 0),
        CalcValue('Rent Minus 10% Salary', 0),
        CalcValue('40/50% Salary Limit', 0),
      ],
    ),
    'salary': CalcResult(
      [
        CalcValue('Estimated Monthly Take-Home', 0),
        CalcValue('Gross Monthly Salary', 0),
        CalcValue('Monthly Deductions', 0),
        CalcValue('Estimated Annual Take-Home', 0),
      ],
    ),
    'fd': CalcResult(
      [
        CalcValue('Maturity Amount', 0),
        CalcValue('Interest Earned', 0),
        CalcValue('Initial Deposit', 0),
      ],
    ),
    'compound_interest': CalcResult(
      [
        CalcValue('Future Value', 0),
        CalcValue('Compound Interest', 0),
        CalcValue('Principal', 0),
      ],
    ),
    'cagr': CalcResult(
      [
        CalcValue('CAGR', 0, type: CalcValueType.percent),
        CalcValue('Absolute Gain/Loss', 0),
      ],
    ),
    'lumpsum': CalcResult(
      [
        CalcValue('Future Value', 0),
        CalcValue('Original Investment', 0),
        CalcValue('Estimated Growth', 0),
      ],
    ),
    'epf': CalcResult(
      [
        CalcValue('Estimated EPF Balance', 0),
        CalcValue('New EPF Contributions', 0),
        CalcValue('Estimated Interest', 0),
      ],
    ),
    'sip': CalcResult(
      [
        CalcValue('Estimated Future Value', 0),
        CalcValue('Invested Amount', 0),
        CalcValue('Estimated Gain', 0),
      ],
      breakdown: [
        CalcValue('Invested', 0),
        CalcValue('Gain', 0),
      ],
    ),
    'chit_fund': CalcResult(
      [
        CalcValue('Face Value', 0),
        CalcValue('Illustrative Auction Payout', 0),
        CalcValue('Illustrative Member Dividend', 0),
        CalcValue('Organizer Commission', 0),
      ],
    ),
    'ppf': CalcResult(
      [
        CalcValue('Estimated Corpus', 0),
        CalcValue('New Contributions', 0),
        CalcValue('Estimated Interest', 0),
      ],
    ),
    'roi': CalcResult(
      [
        CalcValue('Return on Investment', 0, type: CalcValueType.percent),
        CalcValue('Net Gain/Loss', 0),
        CalcValue('Final Value', 0),
      ],
    ),
    'swp': CalcResult(
      [
        CalcValue('Remaining Corpus', 0),
        CalcValue('Total Withdrawn', 0),
        CalcValue('Withdrawals Made', 0, type: CalcValueType.integer),
      ],
    ),
    'simple_interest': CalcResult(
      [
        CalcValue('Simple Interest', 0),
        CalcValue('Total Amount', 0),
        CalcValue('Principal', 0),
      ],
    ),
    'nps': CalcResult(
      [
        CalcValue('Projected NPS Corpus', 0),
        CalcValue('Lumpsum Amount', 0),
        CalcValue('Annuity Purchase Amount', 0),
        CalcValue('Illustrative Monthly Pension', 0),
      ],
    ),
    'rd': CalcResult(
      [
        CalcValue('Estimated Maturity', 0),
        CalcValue('Contributions', 0),
        CalcValue('Interest Earned', 0),
      ],
    ),
    'home_affordability': CalcResult(
      [
        CalcValue('Estimated Affordable Home Price', 0),
        CalcValue('Loan Capacity', 0),
        CalcValue('Affordable New EMI', 0),
        CalcValue('Down Payment', 0),
      ],
    ),
    'retirement': CalcResult(
      [
        CalcValue('Required Retirement Corpus', 0),
        CalcValue('Projected Corpus', 0),
        CalcValue('Expected Shortfall', 0),
        CalcValue('Monthly Expense At Retirement', 0),
        CalcValue('Years to Retirement', 0, type: CalcValueType.integer),
      ],
    ),
    'net_worth': CalcResult(
      [
        CalcValue('Net Worth', 0),
        CalcValue('Total Assets', 0),
        CalcValue('Total Liabilities', 0),
      ],
    ),
    'monthly_budget': CalcResult(
      [
        CalcValue('Planned Savings', 0),
        CalcValue('Needs Budget', 0),
        CalcValue('Wants Budget', 0),
        CalcValue('Current Unspent Income', 0),
        CalcValue('Unallocated Percentage', 0, type: CalcValueType.percent),
      ],
    ),
    'financial_simulator': CalcResult(
      [
        CalcValue('30-Day Balance With EMI', 0),
        CalcValue('30-Day Balance If Cash Purchase', 0),
        CalcValue('Loan EMI', 0),
        CalcValue('Total Loan Interest', 0),
      ],
    ),
    'price_comparison': CalcResult(
      [
        CalcValue('Package A Unit Price', 0),
        CalcValue('Package B Unit Price', 0),
        CalcValue('Better Value (1=A, 2=B)', 0, type: CalcValueType.integer),
        CalcValue('Savings Per Unit', 0),
      ],
    ),
    'electricity_cost': CalcResult(
      [
        CalcValue('Monthly Electricity Cost', 0),
        CalcValue('Daily Electricity Cost', 0),
        CalcValue('Monthly Units (kWh)', 0, type: CalcValueType.decimal),
      ],
    ),
    'fuel_cost': CalcResult(
      [
        CalcValue('Monthly Fuel Cost', 0),
        CalcValue('Daily Fuel Cost', 0),
        CalcValue('Annual Fuel Cost', 0),
        CalcValue('Monthly Fuel Consumption', 0, type: CalcValueType.decimal),
      ],
    ),
    'percentage': CalcResult(
      [
        CalcValue('Calculated Result', 0),
      ],
    ),
    'discount': CalcResult(
      [
        CalcValue('Final Price', 0),
        CalcValue('Total Savings', 0),
      ],
    ),
    'gold_purchase': CalcResult(
      [
        CalcValue('Estimated Final Price', 0),
        CalcValue('Gold Base Value', 0),
        CalcValue('Wastage Charge', 0),
        CalcValue('Making Charge', 0),
        CalcValue('GST', 0),
      ],
    ),
    'currency_converter': CalcResult(
      [
        CalcValue('Converted Amount (Target Currency)', 0, type: CalcValueType.decimal),
        CalcValue('Exchange Rate Used', 0, type: CalcValueType.decimal),
      ],
    ),
  };

  static bool hasTemplate(String calculatorId) => _templates.containsKey(calculatorId);

  static CalcResult forId(String calculatorId) =>
      _templates[calculatorId] ?? const CalcResult([CalcValue('Result', 0)]);
}
