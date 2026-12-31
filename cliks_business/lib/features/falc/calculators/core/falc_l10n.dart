import '../../../../l10n/app_localizations.dart';
import '../../models/calculators.dart';
import 'calculators_definition.dart';

/// Resolves localized display text for all 46 FALC calculators, categories,
/// fields, options, results, breakdowns, explanations, assumptions, and errors.
class FalcL10n {
  FalcL10n._();

  static final _reYear = RegExp(r'^Year (\d+)$');
  static final _reMonth = RegExp(r'^Month (\d+)$');
  static final _reConvertedCur = RegExp(r'^Converted \((.+)\)$');
  static final _reManualExRate = RegExp(r'^Manual Exchange Rate \(1 (.+)\)$');
  static final _reErrRange = RegExp(r'^Enter a value from (.+) to (.+)\.$');
  static final _reDiscountPct = RegExp(
    r'^Applies (.+)% discount on original MRP\.$',
  );
  static final _reGstMode = RegExp(r'^Mode: (.+) at (.+)% GST\.$');
  static final _reTaxCompare = RegExp(
    r'^Side-by-side comparison for (.+) using verified Indian tax slabs\.$',
  );
  static final _reTaxSlabs = RegExp(
    r'^Calculated using verified Indian Income Tax slabs for (.+)\.$',
  );
  static final _reSalaryTax = RegExp(
    r'^Estimated under New Tax Regime \((.+)\) minus employee EPF and Professional Tax\.$',
  );
  static final _reLeavePolicy = RegExp(
    r'^Calculated using configured company policy \((\d+) billable days/month\)\.$',
  );
  static final _reCompoundN = RegExp(
    r'^A = P × \(1 \+ r/n\)\^\(n×t\) with n = (\d+) compounding periods/year\.$',
  );
  static final _reFoirPct = RegExp(
    r'^Assumes (.+)% Fixed Obligation to Income Ratio \(FOIR\) net of existing EMIs\.$',
  );
  static final _reFdCompoundedN = RegExp(
    r'^Fixed deposit returns compounded (\d+)x/year \(before TDS if applicable\)\.$',
  );

  static String categoryTitle(AppLocalizations? l, CalculatorCategory cat) {
    if (l == null) return cat.title;
    switch (cat) {
      case CalculatorCategory.loanDebt:
        return l.falcCatLoanDebt;
      case CalculatorCategory.savingsInvestment:
        return l.falcCatSavingsInvestment;
      case CalculatorCategory.taxSalary:
        return l.falcCatTaxSalary;
      case CalculatorCategory.financialPlanning:
        return l.falcCatFinancialPlanning;
      case CalculatorCategory.dailyFinance:
        return l.falcCatDailyFinance;
    }
  }

  static String formatValue(AppLocalizations? l, CalcValue item) {
    if (item.displayText != null && item.displayText!.trim().isNotEmpty) {
      return text(l, item.displayText!);
    }
    return formatCalcValue(item, l10n: l);
  }

  static String text(AppLocalizations? l, String raw) {
    if (l == null || raw.isEmpty) return raw;

    switch (raw) {
      // Defaults & hints
      case 'Enter amount':
        return l.falcHintAmount;
      case 'Enter percentage':
        return l.falcHintRate;
      case 'Enter whole number':
        return l.falcHintCount;
      case 'Enter a value':
        return l.falcHintValue;
      case 'Enter years':
        return l.falcHintYears;
      case 'Enter months':
        return l.falcHintMonths;
      case 'Select an option':
        return l.falcHintSelectOption;
      case 'Illustrative estimate. Actual terms may differ.':
        return l.falcDefaultAssumptions;

      // Engine / validation errors
      case 'This field is required.':
        return l.falcErrRequired;
      case 'Enter a valid number.':
        return l.falcErrValidNumber;
      case 'Enter a whole number.':
        return l.falcErrWholeNumber;
      case 'Choose a valid option.':
        return l.falcErrValidOption;
      case 'This calculation exceeds supported limits. Reduce the input values.':
        return l.falcErrExceedsLimits;
      case 'A calculation value is outside the supported range.':
        return l.falcErrOutsideRange;
      case 'A calculation contains an invalid number format.':
        return l.falcErrInvalidNumberFormat;
      case 'Calculation failed. Check the values and try again.':
        return l.falcErrCalcFailed;

      // Shared / chart / breakdown labels
      case 'Principal':
        return l.falcPrincipal;
      case 'Interest':
        return l.falcInterest;
      case 'Deposited':
        return l.falcDeposited;
      case 'Original Interest':
        return l.falcOriginalInterest;
      case 'With Prepayment':
        return l.falcWithPrepayment;
      case 'Loan A Total':
        return l.falcLoanATotal;
      case 'Loan B Total':
        return l.falcLoanBTotal;
      case 'Est. Returns':
        return l.falcEstReturns;
      case 'Needs':
        return l.falcNeeds;
      case 'Wants':
        return l.falcWants;
      case 'Savings':
        return l.falcSavings;
      case 'Interest Rate (p.a.)':
        return l.falcInterestRatePa;
      case 'Interest Share':
        return l.falcInterestShare;
      case 'Amount':
        return l.incomeFieldAmount;
      case 'EMI':
        return l.falcEmiUpper;

      // 46 Calculator Titles & Descriptions
      case 'EMI Calculator':
        return l.falcCalcEmiTitle;
      case 'Calculate monthly loan EMI, total interest and repayment schedule.':
        return l.falcCalcEmiDesc;
      case 'Home Loan Calculator':
        return l.falcCalcHomeLoanTitle;
      case 'Calculate home loan EMI, total interest and amortization.':
        return l.falcCalcHomeLoanDesc;
      case 'Vehicle Loan Calculator':
        return l.falcCalcVehicleLoanTitle;
      case 'Calculate car and bike loan monthly EMIs and interest.':
        return l.falcCalcVehicleLoanDesc;
      case 'Loan Interest Calculator':
        return l.falcCalcLoanInterestTitle;
      case 'Calculate total loan interest and effective borrowing cost.':
        return l.falcCalcLoanInterestDesc;
      case 'Loan Eligibility Calculator':
        return l.falcCalcLoanEligibilityTitle;
      case 'Estimate loan eligibility based on income and existing obligations.':
        return l.falcCalcLoanEligibilityDesc;
      case 'Loan Prepayment Calculator':
        return l.falcCalcLoanPrepaymentTitle;
      case 'Calculate interest savings through additional monthly repayments.':
        return l.falcCalcLoanPrepaymentDesc;
      case 'Loan Comparison Calculator':
        return l.falcCalcLoanComparisonTitle;
      case 'Compare two loan offers side by side on EMI and total interest.':
        return l.falcCalcLoanComparisonDesc;
      case 'Loan Processing Fee Calculator':
        return l.falcCalcLoanProcFeeTitle;
      case 'Estimate loan fees, taxes, other charges and net disbursement.':
        return l.falcCalcLoanProcFeeDesc;
      case 'Debt-to-Income Calculator':
        return l.falcCalcDtiTitle;
      case 'Calculate the percentage of monthly income used for debt repayments.':
        return l.falcCalcDtiDesc;
      case 'Credit Card Payoff Calculator':
        return l.falcCalcCreditPayoffTitle;
      case 'Estimate credit card debt repayment duration and total interest.':
        return l.falcCalcCreditPayoffDesc;
      case 'Credit Card Minimum Payment Calculator':
        return l.falcCalcCreditMinTitle;
      case 'Estimate card payoff using your minimum-payment percentage and floor.':
        return l.falcCalcCreditMinDesc;
      case 'Credit Card Utilization Calculator':
        return l.falcCalcCreditUtilTitle;
      case 'Calculate your credit utilization and remaining available limit.':
        return l.falcCalcCreditUtilDesc;
      case 'SIP Calculator':
        return l.falcCalcSipTitle;
      case 'Calculate estimated future value of monthly SIP investments.':
        return l.falcCalcSipDesc;
      case 'Lumpsum Calculator':
        return l.falcCalcLumpsumTitle;
      case 'Calculate future value of one-time lumpsum investments.':
        return l.falcCalcLumpsumDesc;
      case 'FD Calculator':
        return l.falcCalcFdTitle;
      case 'Calculate fixed deposit maturity amount and guaranteed interest.':
        return l.falcCalcFdDesc;
      case 'RD Calculator':
        return l.falcCalcRdTitle;
      case 'Calculate recurring deposit maturity amount and interest earned.':
        return l.falcCalcRdDesc;
      case 'PPF Calculator':
        return l.falcCalcPpfTitle;
      case 'Calculate estimated Public Provident Fund maturity and tax-free returns.':
        return l.falcCalcPpfDesc;
      case 'NPS Calculator':
        return l.falcCalcNpsTitle;
      case 'Estimate National Pension System corpus, lumpsum and annuity.':
        return l.falcCalcNpsDesc;
      case 'EPF Calculator':
        return l.falcCalcEpfTitle;
      case 'Calculate estimated Employee Provident Fund retirement corpus.':
        return l.falcCalcEpfDesc;
      case 'Simple Interest Calculator':
        return l.falcCalcSimpleIntTitle;
      case 'Calculate simple interest and total maturity value.':
        return l.falcCalcSimpleIntDesc;
      case 'Compound Interest Calculator':
        return l.falcCalcCompIntTitle;
      case 'Calculate compound interest across customizable compounding frequencies.':
        return l.falcCalcCompIntDesc;
      case 'CAGR Calculator':
        return l.falcCalcCagrTitle;
      case 'Calculate annualized compound growth rate of investments.':
        return l.falcCalcCagrDesc;
      case 'ROI Calculator':
        return l.falcCalcRoiTitle;
      case 'Calculate percentage return on investment and net gain.':
        return l.falcCalcRoiDesc;
      case 'SWP Calculator':
        return l.falcCalcSwpTitle;
      case 'Calculate systematic monthly withdrawals and remaining corpus.':
        return l.falcCalcSwpDesc;
      case 'Chit Fund Calculator':
        return l.falcCalcChitTitle;
      case 'Estimate chit contributions, dividend and payout using your assumptions.':
        return l.falcCalcChitDesc;
      case 'Income Tax Calculator':
        return l.falcCalcIncomeTaxTitle;
      case 'Estimate annual Indian income tax using verified FY slabs.':
        return l.falcCalcIncomeTaxDesc;
      case 'Old vs New Regime Calculator':
        return l.falcCalcTaxRegimeTitle;
      case 'Compare Indian income tax liabilities under both regimes.':
        return l.falcCalcTaxRegimeDesc;
      case 'GST Calculator':
        return l.falcCalcGstTitle;
      case 'Calculate GST-inclusive and GST-exclusive amounts with CGST/SGST split.':
        return l.falcCalcGstDesc;
      case 'TDS Calculator':
        return l.falcCalcTdsTitle;
      case 'Estimate tax deduction at source and net payable amount.':
        return l.falcCalcTdsDesc;
      case 'HRA Calculator':
        return l.falcCalcHraTitle;
      case 'Calculate eligible Section 10(13A) HRA tax exemption.':
        return l.falcCalcHraDesc;
      case 'Salary Calculator':
        return l.falcCalcSalaryTitle;
      case 'Calculate gross CTC and estimated monthly take-home salary.':
        return l.falcCalcSalaryDesc;
      case 'Salary Hike Calculator':
        return l.falcCalcSalaryHikeTitle;
      case 'Calculate salary increment amount and revised CTC.':
        return l.falcCalcSalaryHikeDesc;
      case 'Gratuity Calculator':
        return l.falcCalcGratuityTitle;
      case 'Calculate eligible gratuity under the Payment of Gratuity Act.':
        return l.falcCalcGratuityDesc;
      case 'Leave Deduction Calculator':
        return l.falcCalcLeaveDedTitle;
      case 'Calculate unpaid leave salary deductions using your company policy.':
        return l.falcCalcLeaveDedDesc;
      case 'Retirement & Future Wealth Planner':
        return l.falcCalcRetirementTitle;
      case 'Project your retirement savings and estimate the corpus needed to fund retirement.':
        return l.falcCalcRetirementDesc;
      case 'Home Affordability Calculator':
        return l.falcCalcHomeAffordTitle;
      case 'Estimate affordable home price based on income and down payment.':
        return l.falcCalcHomeAffordDesc;
      case 'Net Worth Calculator':
        return l.falcCalcNetWorthTitle;
      case 'Calculate total assets minus total liabilities.':
        return l.falcCalcNetWorthDesc;
      case 'Monthly Budget Calculator':
        return l.falcCalcMonthlyBudgetTitle;
      case 'Analyze Needs, Wants, and Savings allocation against income.':
        return l.falcCalcMonthlyBudgetDesc;
      case 'Financial Simulator':
        return l.falcCalcFinSimTitle;
      case 'Compare a cash purchase and EMI financing against your next 30 days of cash flow.':
        return l.falcCalcFinSimDesc;
      case 'Price Comparison Calculator':
        return l.falcCalcPriceCompTitle;
      case 'Compare unit prices across two package sizes to find better value.':
        return l.falcCalcPriceCompDesc;
      case 'Electricity Cost Calculator':
        return l.falcCalcElecCostTitle;
      case 'Calculate daily and monthly appliance electricity costs.':
        return l.falcCalcElecCostDesc;
      case 'Fuel Cost Calculator':
        return l.falcCalcFuelCostTitle;
      case 'Calculate daily, monthly and annual commuting fuel expenses.':
        return l.falcCalcFuelCostDesc;
      case 'Percentage Calculator':
        return l.falcCalcPercentageTitle;
      case 'Perform quick percentage-of and ratio percentage calculations.':
        return l.falcCalcPercentageDesc;
      case 'Discount Calculator':
        return l.falcCalcDiscountTitle;
      case 'Calculate final price and savings after percentage discount.':
        return l.falcCalcDiscountDesc;
      case 'Gold Purchase Calculator':
        return l.falcCalcGoldTitle;
      case 'Estimate gold value, making and wastage charges, GST and final price.':
        return l.falcCalcGoldDesc;
      case 'Currency Converter':
        return l.falcCalcCurrencyTitle;
      case 'Convert amounts between currencies using a user-entered exchange rate.':
        return l.falcCalcCurrencyDesc;

      // Options
      case 'Months':
        return l.falcOptMonths;
      case 'Years':
        return l.falcOptYears;
      case 'Cash':
        return l.falcOptCash;
      case 'Percentage':
        return l.falcOptPercentage;
      case 'Flat Amount':
        return l.falcOptFlatAmount;
      case 'Deducted from loan':
        return l.falcOptDeductedFromLoan;
      case 'Paid separately':
        return l.falcOptPaidSeparately;
      case 'Yearly':
        return l.falcOptYearly;
      case 'Half-Yearly':
        return l.falcOptHalfYearly;
      case 'Quarterly':
        return l.falcOptQuarterly;
      case 'Monthly':
        return l.falcOptMonthly;
      case 'Add GST (Exclusive)':
        return l.falcOptAddGst;
      case 'Remove GST (Inclusive)':
        return l.falcOptRemoveGst;
      case 'Metro (Delhi/Mumbai/Kolkata/Chennai)':
        return l.falcOptMetroCity;
      case 'Non-Metro City':
        return l.falcOptNonMetroCity;
      case 'Percentage of gold value':
        return l.falcOptPctGoldValue;
      case 'Fixed amount':
        return l.falcOptFixedAmount;
      case 'What is A% of B?':
        return l.falcOptPctAofB;
      case 'A is what % of B?':
        return l.falcOptRatioPct;

      // Field & Result Labels
      case 'Loan Amount':
        return l.falcLblLoanAmount;
      case 'Home Loan Amount':
        return l.falcLblHomeLoanAmount;
      case 'Vehicle Loan Amount':
        return l.falcLblVehicleLoanAmount;
      case 'Loan Principal':
        return l.falcLblLoanPrincipal;
      case 'Principal Amount':
        return l.falcLblPrincipalAmount;
      case 'Monthly EMI':
        return l.falcLblMonthlyEmi;
      case 'Total Interest':
        return l.falcLblTotalInterest;
      case 'Total Repayment':
        return l.falcLblTotalRepayment;
      case 'Total Payment':
        return l.falcLblTotalPayment;
      case 'Total Payments':
        return l.falcLblTotalPayments;
      case 'Loan Tenure':
        return l.falcLblLoanTenure;
      case 'Tenure Unit':
        return l.falcLblTenureUnit;
      case 'Tenure (Years)':
        return l.falcLblTenureYears;
      case 'Tenure (Months)':
        return l.falcLblTenureMonths;
      case 'Duration (Years)':
        return l.falcLblDurationYears;
      case 'Duration (Months)':
        return l.falcLblDurationMonths;
      case 'Time (Years)':
        return l.falcLblTimeYears;
      case 'Effective Cost %':
        return l.falcLblEffectiveCostPct;
      case 'Eligible Loan Amount':
        return l.falcLblEligibleLoanAmount;
      case 'Max Affordable EMI':
        return l.falcLblMaxAffordableEmi;
      case 'FOIR Ratio Applied':
        return l.falcLblFoirRatioApplied;
      case 'Gross Monthly Income':
        return l.falcLblGrossMonthlyIncome;
      case 'Existing Monthly EMIs':
        return l.falcLblExistingMonthlyEmis;
      case 'FOIR Limit (%)':
        return l.falcLblFoirLimitPct;
      case 'Interest Saved':
        return l.falcLblInterestSaved;
      case 'Months Saved':
        return l.falcLblMonthsSaved;
      case 'Regular Monthly EMI':
        return l.falcLblRegularMonthlyEmi;
      case 'New Interest':
        return l.falcLblNewInterest;
      case 'Original Loan Tenure':
        return l.falcLblOriginalLoanTenure;
      case 'New Payoff Duration':
        return l.falcLblNewPayoffDuration;
      case 'Extra Monthly Prepayment':
        return l.falcLblExtraMonthlyPrepay;
      case 'Better Option':
        return l.falcLblBetterOption;
      case 'Loan A':
        return l.falcLblLoanA;
      case 'Loan B':
        return l.falcLblLoanB;
      case 'Both Equal':
        return l.falcLblBothEqual;
      case 'Loan A EMI':
        return l.falcLblLoanAEmi;
      case 'Loan B EMI':
        return l.falcLblLoanBEmi;
      case 'Loan A Total Interest':
        return l.falcLblLoanATotalInt;
      case 'Loan B Total Interest':
        return l.falcLblLoanBTotalInt;
      case 'Loan A Total Repayment':
        return l.falcLblLoanATotalRepay;
      case 'Loan B Total Repayment':
        return l.falcLblLoanBTotalRepay;
      case 'Loan A Principal':
        return l.falcLblLoanAPrincipal;
      case 'Loan A Rate (%)':
        return l.falcLblLoanARate;
      case 'Loan A Tenure':
        return l.falcLblLoanATenure;
      case 'Loan A Tenure Unit':
        return l.falcLblLoanATenureUnit;
      case 'Loan B Principal':
        return l.falcLblLoanBPrincipal;
      case 'Loan B Rate (%)':
        return l.falcLblLoanBRate;
      case 'Loan B Tenure':
        return l.falcLblLoanBTenure;
      case 'Loan B Tenure Unit':
        return l.falcLblLoanBTenureUnit;
      case 'Processing Fee':
        return l.falcLblProcessingFee;
      case 'Processing Fee Type':
        return l.falcLblProcessingFeeType;
      case 'Tax on Processing Fee':
        return l.falcLblTaxOnProcFee;
      case 'Tax on Processing Fee (%)':
        return l.falcLblTaxOnProcFeePct;
      case 'Other Charges':
        return l.falcLblOtherCharges;
      case 'Fee Payment Method':
        return l.falcLblFeePaymentMethod;
      case 'Total Charges':
        return l.falcLblTotalCharges;
      case 'Net Loan Disbursement':
        return l.falcLblNetLoanDisbursement;
      case 'Debt-to-Income Ratio':
        return l.falcLblDtiRatio;
      case 'Total Monthly Debt Payments':
        return l.falcLblTotalMonthlyDebtPay;
      case 'Remaining Income':
        return l.falcLblRemainingIncome;
      case 'Monthly Debt':
        return l.falcLblMonthlyDebt;
      case 'Monthly Income':
        return l.falcLblMonthlyIncome;
      case 'Risk Band':
        return l.falcLblRiskBand;
      case 'Low Risk':
        return l.falcLblLowRisk;
      case 'Moderate Risk':
        return l.falcLblModerateRisk;
      case 'Elevated Risk':
        return l.falcLblElevatedRisk;
      case 'High Risk':
        return l.falcLblHighRisk;
      case 'Card Balance':
        return l.falcLblCardBalance;
      case 'Outstanding Card Balance':
        return l.falcLblOutstandingCardBal;
      case 'Fixed Monthly Payment':
        return l.falcLblFixedMonthlyPay;
      case 'Months to Pay Off':
        return l.falcLblMonthsToPayOff;
      case 'Estimated Payoff Duration':
        return l.falcLblEstPayoffDuration;
      case 'Minimum Payment (%)':
        return l.falcLblMinPayPct;
      case 'Minimum Payment Amount':
        return l.falcLblMinPayAmount;
      case 'Credit Utilization':
        return l.falcLblCreditUtilization;
      case 'Available Limit':
        return l.falcLblAvailableLimit;
      case 'Used Credit':
        return l.falcLblUsedCredit;
      case 'Total Credit Limit':
        return l.falcLblTotalCreditLimit;
      case 'Monthly Investment':
        return l.falcLblMonthlyInvestment;
      case 'Monthly SIP Amount':
        return l.falcLblMonthlySipAmount;
      case 'Expected Return (% p.a.)':
        return l.falcLblExpectedReturnPa;
      case 'Expected Return (%)':
        return l.falcLblExpectedReturnPct;
      case 'Maturity Amount':
        return l.falcLblMaturityAmount;
      case 'Total Invested':
        return l.falcLblTotalInvested;
      case 'Total Invested Amount':
        return l.falcLblTotalInvestedAmt;
      case 'Estimated Returns':
        return l.falcLblEstimatedReturns;
      case 'Lumpsum Amount':
        return l.falcLblLumpsumAmount;
      case 'Deposit Amount':
        return l.falcLblDepositAmount;
      case 'Compounding Frequency':
        return l.falcLblCompoundingFreq;
      case 'Maturity Amount (Guaranteed)':
        return l.falcLblMaturityGuaranteed;
      case 'Interest Earned':
        return l.falcLblInterestEarned;
      case 'Monthly Deposit':
        return l.falcLblMonthlyDeposit;
      case 'Total Deposited':
        return l.falcLblTotalDeposited;
      case 'Principal Deposited':
        return l.falcLblPrincipalDeposited;
      case 'Annual Deposit (Max ₹1.5L)':
        return l.falcLblAnnualDepositPpf;
      case 'Tenure (Min 15 Years)':
        return l.falcLblTenureMin15;
      case 'PPF Interest Rate (% p.a.)':
        return l.falcLblPpfRate;
      case 'PPF Maturity Value':
        return l.falcLblPpfMaturityValue;
      case 'Tax-Free Interest':
        return l.falcLblTaxFreeInterest;
      case 'Monthly NPS Contribution':
        return l.falcLblMonthlyNpsContrib;
      case 'Annuity Allocation (%)':
        return l.falcLblAnnuityAllocPct;
      case 'Estimated NPS Corpus':
        return l.falcLblEstNpsCorpus;
      case 'Lumpsum Withdrawal':
        return l.falcLblLumpsumWithdrawal;
      case 'Annuity Corpus':
        return l.falcLblAnnuityCorpus;
      case 'Total Contribution':
        return l.falcLblTotalContribution;
      case 'Total Contributions':
        return l.falcLblTotalContributions;
      case 'Monthly Basic + DA':
        return l.falcLblMonthlyBasicDa;
      case 'Employee Share (%)':
        return l.falcLblEmployeeSharePct;
      case 'Employer EPF Share (%)':
        return l.falcLblEmployerEpfSharePct;
      case 'EPF Interest Rate (%)':
        return l.falcLblEpfInterestRate;
      case 'Estimated EPF Corpus':
        return l.falcLblEstEpfCorpus;
      case 'Initial Value':
        return l.falcLblInitialValue;
      case 'Final Value':
        return l.falcLblFinalValue;
      case 'Amount Invested':
        return l.falcLblAmountInvested;
      case 'Amount Returned':
        return l.falcLblAmountReturned;
      case 'Net Gain / Loss':
        return l.falcLblNetGainLoss;
      case 'Initial Corpus':
        return l.falcLblInitialCorpus;
      case 'Monthly Withdrawal':
        return l.falcLblMonthlyWithdrawal;
      case 'Total Withdrawn':
        return l.falcLblTotalWithdrawn;
      case 'Chit Value':
        return l.falcLblChitValue;
      case 'Auction Discount (%)':
        return l.falcLblAuctionDiscountPct;
      case 'Foreman Commission (%)':
        return l.falcLblForemanCommPct;
      case 'Estimated Net Payout':
        return l.falcLblEstNetPayout;
      case 'Auction Discount Amount':
        return l.falcLblAuctionDiscountAmt;
      case 'Foreman Commission (shown separately)':
        return l.falcLblForemanCommSep;
      case 'Estimated Dividend':
        return l.falcLblEstDividend;
      case 'Estimated Monthly Dividend per Member':
        return l.falcLblEstMonthlyDivMember;
      case 'Estimated Net Benefit':
        return l.falcLblEstNetBenefit;
      case 'Gross Annual Salary':
        return l.falcLblGrossAnnualSalary;
      case 'Eligible VI-A Deductions (Old)':
        return l.falcLblEligibleViaDed;
      case 'Total Tax Liability':
        return l.falcLblTotalTaxLiability;
      case 'Standard Deduction':
        return l.falcLblStandardDeduction;
      case 'Slab Tax (Before 87A Rebate)':
        return l.falcLblSlabTaxBefore87A;
      case 'Section 87A Rebate':
        return l.falcLblSection87ARebate;
      case 'Health & Education Cess (4%)':
        return l.falcLblHealthEdCess;
      case 'Effective Tax Rate':
        return l.falcLblEffectiveTaxRate;
      case 'Recommended Regime':
        return l.falcLblRecommendedRegime;
      case 'Tax Saved':
        return l.falcLblTaxSaved;
      case 'New Regime Tax':
        return l.falcLblNewRegimeTax;
      case 'Old Regime Tax':
        return l.falcLblOldRegimeTax;
      case 'Eligible Deductions (80C/80D/etc.)':
        return l.falcLblEligibleDed80C;
      case 'GST Slab (%)':
        return l.falcLblGstSlabPct;
      case 'Calculation Mode':
        return l.falcLblCalcMode;
      case 'Base Amount (Excl. GST)':
        return l.falcLblBaseAmtExclGst;
      case 'Total GST':
        return l.falcLblTotalGst;
      case 'Total Amount (Incl. GST)':
        return l.falcLblTotalAmtInclGst;
      case 'CGST / SGST (Each)':
        return l.falcLblCgstSgstEach;
      case 'Gross Payment':
        return l.falcLblGrossPayment;
      case 'Applicable TDS (%)':
        return l.falcLblApplicableTdsPct;
      case 'TDS Amount':
        return l.falcLblTdsAmount;
      case 'Net Payment':
        return l.falcLblNetPayment;
      case 'Annual Basic + DA':
        return l.falcLblAnnualBasicDa;
      case 'Annual HRA Received':
        return l.falcLblAnnualHraReceived;
      case 'Annual Rent Paid':
        return l.falcLblAnnualRentPaid;
      case 'City Tier':
        return l.falcLblCityTier;
      case 'Exempt HRA (Sec 10(13A))':
        return l.falcLblExemptHra;
      case 'Taxable HRA':
        return l.falcLblTaxableHra;
      case 'Rent Paid - 10% Basic':
        return l.falcLblRentMinus10Basic;
      case '50% of Basic':
        return l.falcLbl50OfBasic;
      case '40% of Basic':
        return l.falcLbl40OfBasic;
      case 'Annual CTC':
        return l.falcLblAnnualCtc;
      case 'Annual Employee EPF':
        return l.falcLblAnnualEmpEpf;
      case 'Annual Professional Tax':
        return l.falcLblAnnualProfTax;
      case 'Estimated Monthly Take-Home':
        return l.falcLblEstMonthlyTakeHome;
      case 'Annual Take-Home':
        return l.falcLblAnnualTakeHome;
      case 'Estimated Annual Tax (New)':
        return l.falcLblEstAnnualTaxNew;
      case 'Annual EPF + Prof. Tax':
        return l.falcLblAnnualEpfPlusPt;
      case 'Current Monthly Salary':
        return l.falcLblCurrentMonthlySalary;
      case 'Hike Percentage (%)':
        return l.falcLblHikePct;
      case 'Revised Salary':
        return l.falcLblRevisedSalary;
      case 'Increment Amount':
        return l.falcLblIncrementAmount;
      case 'Annual Revised CTC':
        return l.falcLblAnnualRevisedCtc;
      case 'Last Drawn Monthly Basic + DA':
        return l.falcLblLastBasicDa;
      case 'Completed Years of Service':
        return l.falcLblCompletedYears;
      case 'Estimated Gratuity':
        return l.falcLblEstGratuity;
      case 'Eligibility Status':
        return l.falcLblEligibilityStatus;
      case 'Eligible (5+ yrs)':
        return l.falcLblEligible5Plus;
      case 'Not Eligible (< 5 yrs)':
        return l.falcLblNotEligible5;
      case 'Monthly Gross Salary':
        return l.falcLblMonthlyGrossSalary;
      case 'Policy Working Days / Month':
        return l.falcLblPolicyWorkingDays;
      case 'Unpaid Leave Days':
        return l.falcLblUnpaidLeaveDays;
      case 'Leave Deduction':
        return l.falcLblLeaveDeduction;
      case 'Net Salary Payable':
        return l.falcLblNetSalaryPayable;
      case 'Per-Day Rate':
        return l.falcLblPerDayRate;
      case 'Current Age':
        return l.falcLblCurrentAge;
      case 'Retirement Age':
        return l.falcLblRetirementAge;
      case 'Existing Retirement Savings':
        return l.falcLblExistingRetSavings;
      case 'Expected Retirement Duration (Years)':
        return l.falcLblExpRetDurYears;
      case 'Expected Annual Investment Return (%)':
        return l.falcLblExpAnnualInvRet;
      case 'Expected Annual Inflation Rate (%)':
        return l.falcLblExpAnnualInflation;
      case 'Current Monthly Living Expenses':
        return l.falcLblCurrMonthlyLiving;
      case 'Expected Post-Retirement Investment Return (%)':
        return l.falcLblExpPostRetReturn;
      case 'Years Until Retirement':
        return l.falcLblYearsUntilRet;
      case 'Estimated Retirement Corpus':
        return l.falcLblEstRetCorpus;
      case 'Required Retirement Corpus':
        return l.falcLblReqRetCorpus;
      case 'Estimated Investment Returns':
        return l.falcLblEstInvReturns;
      case 'Inflation-Adjusted Monthly Retirement Expenses':
        return l.falcLblInflAdjRetExp;
      case 'Retirement Funding Surplus or Shortfall':
        return l.falcLblRetSurplusShortfall;
      case 'Required Monthly Investment':
        return l.falcLblReqMonthlyInv;
      case 'Available Down Payment':
        return l.falcLblAvailDownPay;
      case 'Home Loan Rate (%)':
        return l.falcLblHomeLoanRate;
      case 'Affordable Home Price':
        return l.falcLblAffordableHomePrice;
      case 'Max Home Loan':
        return l.falcLblMaxHomeLoan;
      case 'Max Monthly EMI (45%)':
        return l.falcLblMaxMonthlyEmi45;
      case 'Cash & Bank Balances':
        return l.falcLblCashBankBal;
      case 'Savings & Investments':
        return l.falcLblSavingsInvestments;
      case 'Property & Assets':
        return l.falcLblPropertyAssets;
      case 'Outstanding Loans':
        return l.falcLblOutstandingLoans;
      case 'Other Liabilities':
        return l.falcLblOtherLiabilities;
      case 'Total Assets':
        return l.falcLblTotalAssets;
      case 'Total Liabilities':
        return l.falcLblTotalLiabilities;
      case 'Unallocated / Balance':
        return l.falcLblUnallocatedBal;
      case 'Total Allocated':
        return l.falcLblTotalAllocated;
      case 'Savings Rate':
        return l.falcLblSavingsRate;
      case 'Purchase Name':
        return l.falcLblPurchaseName;
      case 'Purchase Amount':
        return l.falcLblPurchaseAmount;
      case 'Available Liquid Balance':
        return l.falcLblAvailLiquidBal;
      case 'Expected Confirmed Income — Next 30 Days':
        return l.falcLblExpConfIncome30;
      case 'Upcoming Bills — Next 30 Days':
        return l.falcLblUpcomingBills30;
      case 'Existing EMIs — Next 30 Days':
        return l.falcLblExistingEmis30;
      case 'Planned Savings — Next 30 Days':
        return l.falcLblPlannedSavings30;
      case 'Emergency Reserve':
        return l.falcLblEmergencyReserve;
      case 'EMI Down Payment':
        return l.falcLblEmiDownPayment;
      case 'EMI Annual Rate (%)':
        return l.falcLblEmiAnnualRate;
      case 'EMI Tenure (Months)':
        return l.falcLblEmiTenureMonths;
      case 'Available Balance Before Purchase':
        return l.falcLblAvailBalBefore;
      case 'Immediate Purchase Payment':
        return l.falcLblImmPurchasePay;
      case 'Total Loan Interest':
        return l.falcLblTotalLoanInterest;
      case 'Total Purchase Cost':
        return l.falcLblTotalPurchaseCost;
      case 'Savings Impact':
        return l.falcLblSavingsImpact;
      case 'Emergency Reserve Impact':
        return l.falcLblReserveImpact;
      case 'Remaining Available Cash':
        return l.falcLblRemainingAvailCash;
      case 'Better Value':
        return l.falcLblBetterValue;
      case 'Option A':
        return l.falcLblOptionA;
      case 'Option B':
        return l.falcLblOptionB;
      case 'Equal Value':
        return l.falcLblEqualValue;
      case 'Not calculated':
        return l.falcLblNotCalculated;
      case 'Option A Price':
        return l.falcLblOptionAPrice;
      case 'Option A Quantity / Weight':
        return l.falcLblOptionAQty;
      case 'Option B Price':
        return l.falcLblOptionBPrice;
      case 'Option B Quantity / Weight':
        return l.falcLblOptionBQty;
      case 'Option A Unit Price':
        return l.falcLblOptionAUnitPrice;
      case 'Option B Unit Price':
        return l.falcLblOptionBUnitPrice;
      case 'Appliance Power (Watts)':
        return l.falcLblApplianceWatts;
      case 'Usage Hours / Day':
        return l.falcLblUsageHoursDay;
      case 'Electricity Tariff / kWh':
        return l.falcLblElecTariffKwh;
      case 'Monthly Electricity Cost':
        return l.falcLblMonthlyElecCost;
      case 'Daily Units (kWh)':
        return l.falcLblDailyUnitsKwh;
      case 'Daily Cost':
        return l.falcLblDailyCost;
      case 'Annual Cost':
        return l.falcLblAnnualCost;
      case 'Daily Travel Distance (km)':
        return l.falcLblDailyTravelKm;
      case 'Fuel Efficiency (km/litre)':
        return l.falcLblFuelEfficiency;
      case 'Price per Litre':
        return l.falcLblPricePerLitre;
      case 'Commuting Days per Month':
        return l.falcLblCommutingDays;
      case 'Monthly Fuel Cost':
        return l.falcLblMonthlyFuelCost;
      case 'Daily Fuel Cost':
        return l.falcLblDailyFuelCost;
      case 'Annual Fuel Cost':
        return l.falcLblAnnualFuelCost;
      case 'Monthly Fuel Consumption':
        return l.falcLblMonthlyFuelCons;
      case 'Value / Percentage':
        return l.falcLblValuePercentage;
      case 'Base / Total Value':
        return l.falcLblBaseTotalValue;
      case 'Original Price':
        return l.falcLblOriginalPrice;
      case 'Discount (%)':
        return l.falcLblDiscountPct;
      case 'Final Price':
        return l.falcLblFinalPrice;
      case 'You Save':
        return l.falcLblYouSave;
      case 'Gold Weight (grams)':
        return l.falcLblGoldWeightGrams;
      case 'Gold Price per Gram':
        return l.falcLblGoldPriceGram;
      case 'Making Charges Type':
        return l.falcLblMakingChargesType;
      case 'Making Charges':
        return l.falcLblMakingCharges;
      case 'Wastage (%)':
        return l.falcLblWastagePct;
      case 'Gold Value':
        return l.falcLblGoldValue;
      case 'Wastage Amount':
        return l.falcLblWastageAmount;
      case 'Final Purchase Price':
        return l.falcLblFinalPurchasePrice;
      case 'From Currency':
        return l.falcLblFromCurrency;
      case 'To Currency':
        return l.falcLblToCurrency;
      case 'Exchange Rate':
        return l.falcLblExchangeRate;

      // Explanations & Assumptions
      case 'Reducing balance monthly compounding EMI formula.':
        return l.falcExpReducingEmi;
      case 'Standard monthly reducing-balance loan interest computation.':
        return l.falcExpStdLoanInterest;
      case 'Assumes consistent extra monthly principal prepayment with zero prepayment penalty.':
        return l.falcExpPrepayment;
      case 'Compares total repayment outflow across two reducing-balance loan offers.':
        return l.falcExpLoanComp;
      case 'Estimated reducing-balance EMI. Actual lender charges, rate changes and rounding may differ.':
        return l.falcExpEmiAssump;
      case 'Market-linked returns are estimated and not guaranteed; compounded monthly.':
        return l.falcExpMarketMonthly;
      case 'Market-linked returns are projected assuming annual compounding.':
        return l.falcExpMarketAnnual;
      case 'Estimated fixed deposit returns before taxes.':
        return l.falcExpFdReturns;
      case 'Indian bank RD standard quarterly compounding model.':
        return l.falcExpRdModel;
      case 'Max ₹1,50,000/year PPF cap applied; EEE tax-exempt under Indian law.':
        return l.falcExpPpfLaw;
      case 'Market-linked NPS projection; minimum 40% annuity allocation at age 60.':
        return l.falcExpNpsRule;
      case 'Illustrative EPF projection, not an official EPFO statement.':
        return l.falcExpEpfNote;
      case 'Compares allocated Needs, Wants, and Savings against monthly income.':
        return l.falcExpBudget;
      case 'Compares cost per unit (gram, ml, piece, etc.) across two options.':
        return l.falcExpPriceComp;
      case '1 kWh = 1,000 Watt-hours across 30 days/month.':
        return l.falcExpElec;
      case 'Assumes stable fuel price, travel distance and vehicle efficiency.':
        return l.falcExpFuel;
      case 'Standard bidirectional percentage calculation.':
        return l.falcExpPct;
      case 'Making charges are calculated using the selected fixed or percentage method. Wastage is a percentage of gold value; GST is applied to gold value plus making and wastage charges.':
        return l.falcExpGold;
      case 'Manual exchange rate entry mode (no live FX feed connected; rate is user-specified).':
        return l.falcExpCurrency;
      case 'Simulation Only — No Real Transactions. The EMI scenario assumes one installment within 30 days. The 30-day balance subtracts planned savings once. The emergency reserve is earmarked from that balance. Difference means EMI minus Cash. Savings impact compares affordable planned savings against the baseline. Reserve impact shows any shortfall against the reserve target.':
        return l.falcExpSimNote;
      case 'Projected returns are estimates, not guaranteed. Investments are made at month-end. Required corpus assumes monthly withdrawals from retirement that rise with inflation. Tax and fees are excluded.':
        return l.falcExpRetirementNote;
      case 'Allocates up to 45% of gross monthly income toward home loan EMI.':
        return l.falcExpHomeAffordFoir;
      case 'HRA exemption is applicable under the Old Tax Regime as the minimum of the 3 statutory conditions.':
        return l.falcExpHraRule;
      case 'Payment of Gratuity Act formula: (Last Drawn Basic + DA) × (15/26) × Completed Years (5+ yrs required).':
        return l.falcExpGratuityFormula;
      case 'Enter the appropriate tax rate; section-specific thresholds, PAN rules, and certificates are not automatically checked.':
        return l.falcExpTdsNote;
      case 'Payment is the greater of the entered percentage of the statement balance or the fixed minimum amount, capped at the amount due. No new purchases are included.':
        return l.falcExpCcMinPay;
      case 'Market-linked return assumption; withdrawals happen monthly at end of period.':
        return l.falcExpSwpNote;
      case 'Simplified estimate: the entered monthly dividend is multiplied by the full duration and added to the chit payout after auction discount. Foreman commission is shown separately because schemes handle its collection and dividend treatment differently. Actual distributions vary by scheme and auction; payouts are not guaranteed.':
        return l.falcExpChitNote;
      case 'CAGR = (Final / Initial)^(1 / Years) - 1.':
        return l.falcExpCagrFormula;
      case 'ROI = ((Final Value - Initial Investment) / Initial Investment) × 100.':
        return l.falcExpRoiFormula;
      case 'Net Worth = Total Assets - Total Liabilities.':
        return l.falcExpNetWorthFormula;
      case 'DTI = (Total Monthly Debt Obligations / Gross Monthly Income) × 100.':
        return l.falcExpDtiFormula;
      case 'Annual Interest Rate (%)':
        return l.falcLblAnnualInterestRate;
      case 'Annual Rate (%)':
        return l.falcLblAnnualRate;
      case 'Interest Rate (% p.a.)':
        return l.falcLblInterestRatePaPct;
      case 'Interest Rate':
        return l.falcLblInterestRate;
      case 'CAGR %':
        return l.falcLblCagrPct;
      case 'ROI %':
        return l.falcLblRoiPct;
      case 'Compound Interest':
        return l.falcLblCompoundInterest;
      case 'Simple Interest':
        return l.falcLblSimpleInterest;
      case 'Estimated Market Returns':
        return l.falcLblEstMarketReturns;
      case 'Estimated Maturity Value':
        return l.falcLblEstMaturityValue;
      case 'Estimated Monthly Payment':
        return l.falcLblEstMonthlyPayment;
      case 'Existing EMIs':
        return l.falcLblExistingEmis;
      case 'Financial Year':
        return l.falcLblFinancialYear;
      case 'Gross Annual Income':
        return l.falcLblGrossAnnualIncome;
      case 'GST (%)':
        return l.falcLblGstPct;
      case 'GST Exclusive':
        return l.falcLblGstExclusive;
      case 'GST Inclusive':
        return l.falcLblGstInclusive;
      case 'Invested Amount':
        return l.falcLblInvestedAmount;
      case 'Monthly Contribution':
        return l.falcLblMonthlyContribution;
      case 'Monthly Net Income':
        return l.falcLblMonthlyNetIncome;
      case 'Net Worth':
        return l.falcLblNetWorth;
      case 'New Regime':
        return l.falcLblNewRegime;
      case 'Old Regime':
        return l.falcLblOldRegime;
      case 'Outstanding Balance':
        return l.falcLblOutstandingBalance;
      case 'Payment Method':
        return l.falcLblPaymentMethod;
      case 'Projected Balance After 30 Days':
        return l.falcLblProjBalAfter30;
      case 'Remaining Balance':
        return l.falcLblRemainingBalance;
      case 'Tax Amount':
        return l.falcLblTaxAmount;
      case 'Tax Regime':
        return l.falcLblTaxRegime;
      case 'Taxable Income':
        return l.falcLblTaxableIncome;
      case 'Total Amount':
        return l.falcLblTotalAmount;
      case 'Total Growth':
        return l.falcLblTotalGrowth;
      case 'Total Interest Earned':
        return l.falcLblTotalInterestEarned;
      case 'Total Savings':
        return l.falcLblTotalSavings;
      case 'Years to Retirement':
        return l.falcLblYearsToRetirement;
      case 'Deducted from loan amount':
        return l.falcOptDeductedFromLoanAmt;
      case 'Charges paid separately':
        return l.falcOptChargesPaidSep;
      case 'Annual deductions exceed Annual CTC.':
        return l.falcExpAnnualDedExceedCtc;
      case 'Charges exceed the loan amount.':
        return l.falcExpChargesExceedLoan;
      case 'Discounts cannot exceed the original price.':
        return l.falcExpDiscountsExceedOrig;
      case 'Minimum payment does not cover interest; balance will not reduce.':
        return l.falcExpMinPayNoCover;
      case 'Monthly payment must exceed the first month interest.':
        return l.falcExpMonthlyPayExceedInt;
      case 'Retirement Age must be greater than Current Age.':
      case 'Retirement age must be greater than current age.':
        return l.falcExpRetireGtCurrent;
      case 'This payment will not clear the balance within 100 years.':
        return l.falcExpClearWithin100Yrs;
      case 'Unpaid leave days cannot exceed working days per month.':
        return l.falcExpUnpaidExceedWorking;
      case 'Assumes constant basic salary and EPFO-notified annual interest rate.':
        return l.falcExpEpfConstBasic;
      case 'Constant APR, no new purchases or late fees.':
        return l.falcExpConstAprNoFees;
      case 'Direct percentage increment on current monthly/annual salary.':
        return l.falcExpDirectHike;
      case 'Estimated result; actual terms and rounding may differ.':
        return l.falcExpEstActualDiffer;
      case 'Actual lender charges, rate changes and rounding may differ.':
        return l.falcExpEmiAssump;
      case 'Illustrative growth estimate. Actual returns may vary.':
        return l.falcExpGrowthVary;
      case 'Illustrative NPS calculation. Verify applicable NPS rules.':
        return l.falcExpNpsVerify;
      case 'Tax is applied to the processing fee only. Other charges are added as entered; their tax treatment may differ by lender.':
        return l.falcExpProcFeeTax;
      case 'Utilization can exceed 100% if the balance exceeds the assigned limit.':
        return l.falcExpUtilExceed100;
      case 'Calculated using configured company policy.':
        return l.falcExpLeavePolicy('30');
    }

    // Dynamic / interpolated patterns
    var m = _reYear.firstMatch(raw);
    if (m != null) return l.falcYearN(int.parse(m.group(1)!));

    m = _reMonth.firstMatch(raw);
    if (m != null) return l.falcMonthN(int.parse(m.group(1)!));

    m = _reConvertedCur.firstMatch(raw);
    if (m != null) return l.falcLblConvertedCur(m.group(1)!);

    m = _reManualExRate.firstMatch(raw);
    if (m != null) return l.falcLblManualExRate(m.group(1)!);

    m = _reErrRange.firstMatch(raw);
    if (m != null) return l.falcErrRange(m.group(1)!, m.group(2)!);

    m = _reDiscountPct.firstMatch(raw);
    if (m != null) return l.falcExpDiscountPct(m.group(1)!);

    m = _reGstMode.firstMatch(raw);
    if (m != null) return l.falcExpGstMode(text(l, m.group(1)!), m.group(2)!);

    m = _reTaxCompare.firstMatch(raw);
    if (m != null) return l.falcExpTaxCompare(m.group(1)!);

    m = _reTaxSlabs.firstMatch(raw);
    if (m != null) return l.falcExpTaxSlabs(m.group(1)!);

    m = _reSalaryTax.firstMatch(raw);
    if (m != null) return l.falcExpSalaryTax(m.group(1)!);

    m = _reLeavePolicy.firstMatch(raw);
    if (m != null) return l.falcExpLeavePolicy(m.group(1)!);

    m = _reCompoundN.firstMatch(raw);
    if (m != null) return l.falcExpCompoundN(m.group(1)!);

    m = _reFoirPct.firstMatch(raw);
    if (m != null) return l.falcExpFoirPct(m.group(1)!);

    m = _reFdCompoundedN.firstMatch(raw);
    if (m != null) return l.falcExpFdCompoundedN(m.group(1)!);

    return raw;
  }
}
