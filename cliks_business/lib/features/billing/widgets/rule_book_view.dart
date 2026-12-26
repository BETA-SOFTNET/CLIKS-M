import 'package:flutter/material.dart';

class _RuleBookRow {
  const _RuleBookRow({
    required this.subTrack,
    required this.section,
    required this.rules,
    required this.clause,
    required this.deliverable,
    required this.objective,
  });

  final String subTrack;
  final String section;
  final String rules;
  final String clause;
  final String deliverable;
  final String objective;
}

class _RuleBookModule {
  const _RuleBookModule({
    required this.tabTitle,
    required this.bannerTitle,
    required this.bannerSubtitle,
    required this.rows,
  });

  final String tabTitle;
  final String bannerTitle;
  final String bannerSubtitle;
  final List<_RuleBookRow> rows;
}

class RuleBookView extends StatefulWidget {
  const RuleBookView({super.key, this.isMobile = false});

  final bool isMobile;

  @override
  State<RuleBookView> createState() => _RuleBookViewState();
}

class _RuleBookViewState extends State<RuleBookView> {
  int _selectedModule = 0;

  static const List<_RuleBookModule> _modules = [
    _RuleBookModule(
      tabTitle: 'Substantive Asset Verification & Title Due Diligence',
      bannerTitle:
          'Module 2: Substantive Asset Verification & Title Due Diligence',
      bannerSubtitle:
          'Focuses on physical and documentary verification of the balance sheet\'s non-current and working assets, title holdings, and regulatory prohibitions.',
      rows: [
        _RuleBookRow(
          subTrack: '1. Property, Plant & Immovable Assets Registry',
          section: 'Section 143(1)(a)',
          rules: 'Rule 3 of Companies (Accounts) Rules, 2014; Ind AS 16 / AS 10',
          clause: 'CARO 2020 Clause 3(i)(a), 3(i)(b), 3(i)(c)',
          deliverable: 'Schedule III PPE & Intangible Assets Schedule',
          objective:
              'Auditing the Fixed Asset Register (FAR), physical count cycles, quantitative reconciliation, and confirming title deeds of all immovable properties stand strictly in the company\'s legal name.',
        ),
        _RuleBookRow(
          subTrack: '2. Benami Property & Regulatory Proceedings',
          section: 'Prohibition of Benami Property Transactions Act, 1988',
          rules:
              'Section 2(8), Section 2(9)(D) of Benami Act; ICAI Guidance Note',
          clause: 'CARO 2020 Clause 3(i)(d)',
          deliverable: 'Benami Proceeding Disclosure Statement',
          objective:
              'Verifying court proceedings or notices initiated against the company for holding Benami properties, confirming appropriate disclosure or liability provision in accounts.',
        ),
        _RuleBookRow(
          subTrack: '3. Inventory Physical Count & Discrepancies',
          section: 'Section 143(1)',
          rules: 'ICAI SA 501 (Audit Evidence - Specific Considerations for Inventory)',
          clause: 'CARO 2020 Clause 3(ii)(a)',
          deliverable: 'Physical Stock Verification Sheet (SA 501)',
          objective:
              'Assessing physical inventory verification procedures conducted by management and reporting material discrepancies exceeding 10% or more in aggregate for each class of stock.',
        ),
        _RuleBookRow(
          subTrack: '4. Bank Stock & Book Debt Reconciliations',
          section: 'Section 179, Section 180(1)(c)',
          rules:
              'RBI Master Directions on Working Capital; ICAI Guidance on Credit Facilities',
          clause: 'CARO 2020 Clause 3(ii)(b)',
          deliverable: 'Quarterly Stock vs Bank Return Variance Schedule',
          objective:
              'Auditing quarterly stock and book-debt statements submitted to banks for sanctioned working-capital limits (> ₹5 Cr) against accounting ledgers, reporting all differences.',
        ),
        _RuleBookRow(
          subTrack: '5. Capital Work-in-Progress (CWIP) & Impairment',
          section: 'Section 143(3)',
          rules: 'Schedule III (Division I & II); Ind AS 36 / AS 28 (Impairment)',
          clause: 'CARO 2020 Clause 3(i)(e)',
          deliverable: 'CWIP / Intangible Aging Schedule (<1, 1-2, 2-3, >3 yrs)',
          objective:
              'Scrutinizing suspended capital projects, cost overruns against original approved budgets, completion timelines, and testing for asset impairment losses.',
        ),
      ],
    ),
    _RuleBookModule(
      tabTitle: 'Corporate Liabilities, Solvency & Liquidity Assurance',
      bannerTitle:
          'Module 3: Corporate Liabilities, Solvency & Liquidity Assurance',
      bannerSubtitle:
          'Focuses on verifying third-party debt covenants, public deposits, financial solvency risks, and statutory remittances.',
      rows: [
        _RuleBookRow(
          subTrack: '1. Public Deposit & Unsecured Loan Controls',
          section: 'Sections 73, 74, 75, 76',
          rules:
              'Companies (Acceptance of Deposits) Rules, 2014; RBI Act NBFC Rules',
          clause: 'CARO 2020 Clause 3(v)',
          deliverable: 'Form DPT-3 Audit Review Copy',
          objective:
              'Verifying compliance with credit-rating mandates, deposit repayment reserves, and confirming deemed deposits from directors/shareholders follow statutory limits.',
        ),
        _RuleBookRow(
          subTrack: '2. Debt Repayment Defaults & Wilful Defaulter Scrutiny',
          section: 'Section 143(1)',
          rules:
              'RBI Master Circular on Wilful Defaulters; Companies Act Sec 180',
          clause: 'CARO 2020 Clause 3(ix)(a), 3(ix)(b)',
          deliverable: 'Lender-Wise Default & Restructuring Table',
          objective:
              'Auditing defaults in repayment of principal and interest to banks, financial institutions, or debenture holders, and verifying if the company was declared a Wilful Defaulter.',
        ),
        _RuleBookRow(
          subTrack: '3. Fund Diversion & Short-Term Loan Utilization',
          section: 'Section 143(1)(a)',
          rules:
              'ICAI Guidance Note on Audit of Borrowings; RBI End-Use Guidelines',
          clause: 'CARO 2020 Clause 3(ix)(c), 3(ix)(d), 3(ix)(e)',
          deliverable: 'End-Use of Borrowings Verification Report',
          objective:
              'Proving term loans were utilized solely for sanctioned purposes and verifying that short-term loans were not funneled into long-term capital investments or subsidiary financing.',
        ),
        _RuleBookRow(
          subTrack: '4. Undisputed & Litigated Statutory Dues',
          section: 'Section 143(3)',
          rules:
              'Employees\' PF Act, ESI Act, CGST Act, Income Tax Act',
          clause: 'CARO 2020 Clause 3(vii)(a), 3(vii)(b)',
          deliverable: 'Statutory Dues Outstanding (>6 Months) Schedule',
          objective:
              'Compiling undisputed statutory liabilities unpaid for more than 6 months from due date, along with disputed statutory demands pending before appellate authorities (CIT(A), ITAT, High Court).',
        ),
        _RuleBookRow(
          subTrack: '5. Going Concern & 12-Month Solvency Assessment',
          section: 'Section 134(5)',
          rules:
              'ICAI SA 570 (Revised) Going Concern; Schedule III Financial Ratios',
          clause: 'CARO 2020 Clause 3(xix)',
          deliverable: '12-Month Solvency Assessment Memo (SA 570)',
          objective:
              'Evaluating financial ratios (Current, Debt-Equity, Debt Service Coverage), asset-liability realization schedules, and board plans to confirm operational capability for the next 12 months.',
        ),
      ],
    ),
    _RuleBookModule(
      tabTitle: 'Related Parties, Corporate Capital & Statutory Fraud',
      bannerTitle: 'Module 4: Related Parties, Corporate Capital & Statutory Fraud',
      bannerSubtitle:
          'Focuses on detecting capital misallocations, director loans, undisclosed income, preferential issues, and white-collar fraud investigations.',
      rows: [
        _RuleBookRow(
          subTrack: '1. Preferential Issue & Private Placement Scrutiny',
          section: 'Section 42, Section 62',
          rules:
              'Companies (Prospectus & Allotment of Securities) Rules, 2014',
          clause: 'CARO 2020 Clause 3(x)(a), 3(x)(b)',
          deliverable: 'Form PAS-3 / PAS-4 Compliance Review Memo',
          objective:
              'Confirming equity/convertible funds raised via private placement complied with Section 42/62 rules and proceeds were used strictly for stated prospectus objectives.',
        ),
        _RuleBookRow(
          subTrack: '2. Director Loans & Cross-Entity Investments',
          section: 'Section 185, Section 186',
          rules:
              'Companies (Meetings of Board & its Powers) Rules, 2014',
          clause: 'CARO 2020 Clause 3(iv), Clause 3(iii)',
          deliverable:
              'Sec 185 / 186 Loan & Guarantee Register (Form MBP-2)',
          objective:
              'Auditing director loans, inter-corporate deposits, guarantees, and securities to ensure they fall within the 60% paid-up capital or 100% free reserves ceiling limits.',
        ),
        _RuleBookRow(
          subTrack: '3. Related Party Contract Approvals',
          section: 'Section 177, Section 188',
          rules:
              'Rule 15 of Companies (Meetings of Board) Rules; Ind AS 24 / AS 18',
          clause: 'CARO 2020 Clause 3(xiii)',
          deliverable: 'Form AOC-2 Compliance Verification Schedule',
          objective:
              'Verifying Audit Committee omnibus approvals, Board/Shareholder resolutions, arm\'s length pricing evidence, and related-party disclosure completeness.',
        ),
        _RuleBookRow(
          subTrack: '4. Undisclosed Income & Search Surrenders',
          section: 'Section 143(3)',
          rules: 'Income Tax Act, 1961 (Search u/s 132 / Survey u/s 133A)',
          clause: 'CARO 2020 Clause 3(viii)',
          deliverable: 'Tax Surrendered Income Reconciliation Note',
          objective:
              'Confirming that undisclosed or unrecorded income surrendered during income-tax search/survey assessments has been recorded in the books of accounts during the year.',
        ),
        _RuleBookRow(
          subTrack: '5. Statutory Fraud Detection & MCA Reporting',
          section: 'Section 143(12), Section 447',
          rules:
              'Rule 13 of Companies (Audit & Auditors) Rules, 2014; ICAI SA 240',
          clause: 'CARO 2020 Clause 3(xi)(a), 3(xi)(b), 3(xi)(c)',
          deliverable: 'Form ADT-4 (Whistleblower & Fraud Dossier to MCA)',
          objective:
              'Investigating frauds by/on the company, evaluating whistleblower grievances, and executing mandatory reporting of frauds (≥ ₹1 Cr) to the Central Government within 60 days.',
        ),
      ],
    ),
    _RuleBookModule(
      tabTitle: 'Audit Opinion, Regulatory Closures & Archival',
      bannerTitle: 'Module 5: Audit Opinion, Regulatory Closures & Archival',
      bannerSubtitle:
          'Focuses on final financial reporting, Internal Financial Controls (IFC) certification, CSR audit compliance, audit opinion formation, and tamper-proof archival.',
      rows: [
        _RuleBookRow(
          subTrack: '1. Internal Financial Controls over Reporting (ICFR)',
          section: 'Section 143(3)(i)',
          rules:
              'ICAI Guidance Note on Audit of Internal Financial Controls',
          clause: 'Annexure to Independent Auditor\'s Report (IFC Opinion)',
          deliverable: 'IFC Adequacy & Operating Effectiveness Report',
          objective:
              'Testing design and operational effectiveness of enterprise IT general controls, financial authorization workflows, and segregation of duties (SoD).',
        ),
        _RuleBookRow(
          subTrack: '2. Corporate Social Responsibility (CSR) Audit',
          section: 'Section 135',
          rules:
              'Companies (CSR Policy) Rules, 2014; ICAI Technical Guidance Note',
          clause: 'CARO 2020 Clause 3(xx)(a), 3(xx)(b)',
          deliverable: 'Form CSR-1 / CSR-2 Working Paper Schedule',
          objective:
              'Verifying calculation of 2% average net profits under Section 198, tracking unspent ongoing project funds transferred to Section 135(6) accounts within 30 days.',
        ),
        _RuleBookRow(
          subTrack: '3. Management Representations & Subsequent Events',
          section: 'Section 143(2)',
          rules:
              'ICAI SA 580 (Written Representations); ICAI SA 560 (Subsequent Events)',
          clause: 'General Substantive Review Procedures',
          deliverable: 'Signed Management Representation Letter (MRL)',
          objective:
              'Obtaining written management attestations regarding full record disclosure, absence of unrecorded liabilities, and reviewing material financial events occurring after balance sheet date.',
        ),
        _RuleBookRow(
          subTrack: '4. Independent Auditor\'s Report Formulation',
          section: 'Section 143(2), Section 143(3)',
          rules:
              'ICAI SA 700 (Unmodified), SA 705 (Modifications), SA 706 (Emphasis of Matter)',
          clause: 'Full Statutory Audit Sign-off',
          deliverable: 'Independent Auditor\'s Report + Full CARO Annexure',
          objective:
              'Drafting the formal audit opinion (Unqualified, Qualified, Adverse, or Disclaimer of Opinion) covering True & Fair view, Rule 11 statutory clauses, and CARO disclosures.',
        ),
        _RuleBookRow(
          subTrack: '5. Digital Identity Attestation & 7-Year Lock',
          section: 'Section 128(5)',
          rules:
              'Gazette No. 1-CA(7)/192/2019; ICAI Peer Review Board Rules',
          clause: 'ICAI Mandatory Document Tracking',
          deliverable: 'UDIN Registration Certificate + Sealed Archival Hash',
          objective:
              'Generating the mandatory 18-digit Unique Document Identification Number (UDIN) on the ICAI portal, locking the audit file, and enforcing the statutory 7-year retention rule under Section 128(5).',
        ),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final mod = _modules[_selectedModule];

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(widget.isMobile ? 14 : 22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(_modules.length, (i) {
                final selected = i == _selectedModule;
                return Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: InkWell(
                    onTap: () => setState(() => _selectedModule = i),
                    borderRadius: BorderRadius.circular(999),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(
                          color: selected
                              ? const Color(0xFF2563EB)
                              : Colors.transparent,
                          width: 1.5,
                        ),
                      ),
                      child: Text(
                        _modules[i].tabTitle,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight:
                              selected ? FontWeight.w700 : FontWeight.w600,
                          color: selected
                              ? const Color(0xFF1D4ED8)
                              : const Color(0xFF475569),
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFEFF6FF),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFBFDBFE)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  mod.bannerTitle,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF0F172A),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  mod.bannerSubtitle,
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: Color(0xFF475569),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minWidth: 1040),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      decoration: const BoxDecoration(
                        color: Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(14),
                        ),
                      ),
                      child: const Row(
                        children: [
                          SizedBox(
                            width: 190,
                            child: Text(
                              'SUB-TRACK',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF94A3B8),
                              ),
                            ),
                          ),
                          SizedBox(width: 14),
                          SizedBox(
                            width: 155,
                            child: Text(
                              'SECTION (COMPANIES ACT, 2013)',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF94A3B8),
                              ),
                            ),
                          ),
                          SizedBox(width: 14),
                          SizedBox(
                            width: 175,
                            child: Text(
                              'MANDATORY RULES & STANDARDS',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF94A3B8),
                              ),
                            ),
                          ),
                          SizedBox(width: 14),
                          SizedBox(
                            width: 135,
                            child: Text(
                              'CARO 2020 / AUDIT CLAUSE',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF94A3B8),
                              ),
                            ),
                          ),
                          SizedBox(width: 14),
                          SizedBox(
                            width: 155,
                            child: Text(
                              'STATUTORY DELIVERABLE',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF94A3B8),
                              ),
                            ),
                          ),
                          SizedBox(width: 14),
                          SizedBox(
                            width: 240,
                            child: Text(
                              'CORE AUDIT VERIFICATION OBJECTIVE',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF94A3B8),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    ...mod.rows.map((r) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 16,
                        ),
                        decoration: const BoxDecoration(
                          border: Border(
                            top: BorderSide(color: Color(0xFFF1F5F9)),
                          ),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: 190,
                              child: Text(
                                r.subTrack,
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF0F172A),
                                ),
                              ),
                            ),
                            const SizedBox(width: 14),
                            SizedBox(
                              width: 155,
                              child: Text(
                                r.section,
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF2563EB),
                                ),
                              ),
                            ),
                            const SizedBox(width: 14),
                            SizedBox(
                              width: 175,
                              child: Text(
                                r.rules,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF475569),
                                ),
                              ),
                            ),
                            const SizedBox(width: 14),
                            SizedBox(
                              width: 135,
                              child: Text(
                                r.clause,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF0F172A),
                                ),
                              ),
                            ),
                            const SizedBox(width: 14),
                            SizedBox(
                              width: 155,
                              child: Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFECFDF5),
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: const Color(0xFFBBF7D0),
                                  ),
                                ),
                                child: Text(
                                  r.deliverable,
                                  style: const TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF065F46),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 14),
                            SizedBox(
                              width: 240,
                              child: Text(
                                r.objective,
                                style: const TextStyle(
                                  fontSize: 12,
                                  height: 1.45,
                                  color: Color(0xFF475569),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
