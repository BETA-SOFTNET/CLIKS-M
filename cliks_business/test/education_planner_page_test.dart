import 'dart:io';
import 'package:clicks_business_frontend/l10n/app_localizations.dart';

import 'package:clicks_business_frontend/core/navigation/navigation_provider.dart';
import 'package:clicks_business_frontend/features/navigation/shell_layout.dart';
import 'package:clicks_business_frontend/features/navigation/widgets/sidebar.dart';
import 'package:clicks_business_frontend/features/payments/education_planner/education_planner_page.dart';
import 'package:clicks_business_frontend/features/payments/education_planner/logic/education_calculators.dart';
import 'package:clicks_business_frontend/features/payments/education_planner/models/education_planner_models.dart';
import 'package:clicks_business_frontend/features/payments/education_planner/state/education_planner_controller.dart';
import 'package:clicks_business_frontend/features/payments/financial_tools/financial_tools_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class _SpyHttpOverrides extends HttpOverrides {
  int requests = 0;

  @override
  HttpClient createHttpClient(SecurityContext? context) {
    requests++;
    return super.createHttpClient(context);
  }
}

void main() {
  group('Education Planner Calculator & State Unit Tests (Cases 1–9)', () {
    test(
      'Test Case 1: Creates 4-Year 8-Semester B.Tech plan with ₹1,50,000 annual tuition',
      () {
        final notifier = EducationPlannerNotifier();
        final planId = notifier.createPlan(
          studentName: 'Student A',
          institutionName: 'Example Engineering College',
          courseName: 'B.Tech AI & Data Science',
          courseLevel: CourseLevel.undergraduate,
          department: 'AI & DS',
          academicYear: '2026–2030',
          startDate: DateTime(2026, 6, 1),
          expectedEndDate: DateTime(2030, 5, 31),
          courseDurationYears: 4,
          totalSemesters: 8,
          academicStatus: AcademicPlanStatus.currentlyStudying,
          autoGenerateSemesters: true,
          estimatedAnnualTuition: 150000,
        );

        final s = notifier.state;
        expect(s.plans.length, 1);
        expect(s.semesters.where((x) => x.educationPlanId == planId).length, 8);
        expect(s.fees.where((x) => x.educationPlanId == planId).length, 8);

        final snap = EducationCourseCostCalculator.calculatePlan(
          plan: s.plans.first,
          allSemesters: s.semesters,
          allFees: s.fees,
          allPayments: s.payments,
          allLoans: s.loans,
          allDisbursements: s.disbursements,
          allFundings: s.fundings,
          now: DateTime(2026, 6, 10),
        );
        expect(snap.totalPlannedCourseCost, 600000);
        expect(snap.totalSemesters, 8);
      },
    );

    test('Test Case 2: Semester 1 multi-component fee total = ₹1,10,000', () {
      final sem = EducationSemester(
        id: 'sem-1',
        educationPlanId: 'p1',
        academicYearNumber: 1,
        academicYearLabel: 'Year 1',
        semesterNumber: 1,
        semesterName: 'Semester 1',
        startDate: DateTime(2026, 6, 1),
        endDate: DateTime(2026, 11, 30),
        feeDueDate: DateTime(2026, 6, 15),
        academicStatus: SemesterAcademicStatus.inProgress,
      );
      final fees = [
        const EducationFee(
          id: 'f1',
          educationPlanId: 'p1',
          semesterId: 'sem-1',
          academicYearNumber: 1,
          feeName: 'Tuition',
          feeCategory: FeeCategory.tuition,
          amount: 75000,
        ),
        const EducationFee(
          id: 'f2',
          educationPlanId: 'p1',
          semesterId: 'sem-1',
          academicYearNumber: 1,
          feeName: 'Examination',
          feeCategory: FeeCategory.examination,
          amount: 3000,
        ),
        const EducationFee(
          id: 'f3',
          educationPlanId: 'p1',
          semesterId: 'sem-1',
          academicYearNumber: 1,
          feeName: 'Hostel',
          feeCategory: FeeCategory.hostel,
          amount: 25000,
        ),
        const EducationFee(
          id: 'f4',
          educationPlanId: 'p1',
          semesterId: 'sem-1',
          academicYearNumber: 1,
          feeName: 'Transport',
          feeCategory: FeeCategory.transport,
          amount: 5000,
        ),
        const EducationFee(
          id: 'f5',
          educationPlanId: 'p1',
          semesterId: 'sem-1',
          academicYearNumber: 1,
          feeName: 'Books',
          feeCategory: FeeCategory.books,
          amount: 2000,
        ),
      ];

      final sum = SemesterFeeCalculator.summarizeSemester(
        semester: sem,
        allPlanFees: fees,
        allPlanPayments: const [],
        now: DateTime(2026, 6, 10),
      );
      expect(sum.tuitionTotal, 75000);
      expect(sum.otherFeesTotal, 35000);
      expect(sum.totalFees, 110000);
      expect(sum.outstandingAmount, 110000);
    });

    test(
      'Test Case 3 & 4: Partial payments, pending/cancelled exclusion, overpayment & overdue status',
      () {
        final fee = EducationFee(
          id: 'tuition-1',
          educationPlanId: 'p1',
          semesterId: 's1',
          academicYearNumber: 1,
          feeName: 'Tuition Fee',
          feeCategory: FeeCategory.tuition,
          amount: 75000,
          dueDate: DateTime(2026, 7, 15),
        );
        final payments = [
          EducationPayment(
            id: 'pay1',
            educationPlanId: 'p1',
            feeId: 'tuition-1',
            semesterId: 's1',
            amount: 25000,
            paymentDate: DateTime(2026, 6, 10),
            paymentMethod: PaymentMethodType.netBanking,
            status: EducationPaymentRecordStatus.confirmed,
          ),
          EducationPayment(
            id: 'pay2',
            educationPlanId: 'p1',
            feeId: 'tuition-1',
            semesterId: 's1',
            amount: 20000,
            paymentDate: DateTime(2026, 6, 20),
            paymentMethod: PaymentMethodType.upi,
            status: EducationPaymentRecordStatus.confirmed,
          ),
          // Pending and cancelled MUST NOT reduce outstanding
          EducationPayment(
            id: 'pay3',
            educationPlanId: 'p1',
            feeId: 'tuition-1',
            semesterId: 's1',
            amount: 10000,
            paymentDate: DateTime(2026, 6, 25),
            paymentMethod: PaymentMethodType.cheque,
            status: EducationPaymentRecordStatus.pending,
          ),
          EducationPayment(
            id: 'pay4',
            educationPlanId: 'p1',
            feeId: 'tuition-1',
            semesterId: 's1',
            amount: 30000,
            paymentDate: DateTime(2026, 6, 26),
            paymentMethod: PaymentMethodType.upi,
            status: EducationPaymentRecordStatus.cancelled,
          ),
        ];

        final partialSum = EducationPaymentCalculator.summarizeFee(
          fee: fee,
          payments: payments,
          now: DateTime(2026, 7, 1),
        );
        expect(partialSum.confirmedPaid, 45000);
        expect(partialSum.remainingAmount, 30000);
        expect(partialSum.status, FeePaymentStatus.partiallyPaid);

        // Overpayment rejection vs allowed credit
        expect(
          EducationPaymentCalculator.validatePayment(
            amount: 40000,
            remaining: 30000,
            allowOverpaymentCredit: false,
          ),
          isNotNull,
        );
        expect(
          EducationPaymentCalculator.validatePayment(
            amount: 40000,
            remaining: 30000,
            allowOverpaymentCredit: true,
          ),
          isNull,
        );

        // Test Case 4: Overdue fee
        final overdueFee = EducationFee(
          id: 'exam-overdue',
          educationPlanId: 'p1',
          semesterId: 's1',
          academicYearNumber: 1,
          feeName: 'Exam Fee',
          feeCategory: FeeCategory.examination,
          amount: 10000,
          dueDate: DateTime(2026, 6, 1),
        );
        final overdueSum = EducationPaymentCalculator.summarizeFee(
          fee: overdueFee,
          payments: const [],
          now: DateTime(2026, 6, 15),
        );
        expect(overdueSum.status, FeePaymentStatus.overdue);
        expect(overdueSum.remainingAmount, 10000);
      },
    );

    test(
      'Test Case 5 & 6: Loan disbursements and scholarships strictly separate confirmed vs expected',
      () {
        final loanSum = LoanDisbursementCalculator.calculate(
          loans: [
            EducationLoan(
              id: 'l1',
              educationPlanId: 'p1',
              lenderName: 'SBI Scholar Loan',
              loanReference: 'LN-99',
              approvedAmount: 800000,
              approvalDate: DateTime(2026, 5, 1),
            ),
          ],
          disbursements: [
            LoanDisbursement(
              id: 'd1',
              educationPlanId: 'p1',
              loanId: 'l1',
              disbursementName: 'Year 1',
              amount: 200000,
              expectedDate: DateTime(2026, 6, 1),
              receivedDate: DateTime(2026, 6, 2),
              status: DisbursementStatus.received,
            ),
            LoanDisbursement(
              id: 'd2',
              educationPlanId: 'p1',
              loanId: 'l1',
              disbursementName: 'Year 2',
              amount: 200000,
              expectedDate: DateTime(2027, 6, 1),
              status: DisbursementStatus.expected,
            ),
            LoanDisbursement(
              id: 'd3',
              educationPlanId: 'p1',
              loanId: 'l1',
              disbursementName: 'Year 3 & 4',
              amount: 400000,
              expectedDate: DateTime(2028, 6, 1),
              status: DisbursementStatus.planned,
            ),
          ],
        );
        expect(loanSum.totalReceived, 200000);
        expect(loanSum.plannedFutureDisbursements, 600000);
        expect(loanSum.remainingApprovedAmount, 600000);

        final fundSum = EducationFundingCalculator.calculate([
          const EducationFunding(
            id: 'sch1',
            educationPlanId: 'p1',
            fundingName: 'Merit Scholarship',
            fundingType: FundingSourceType.governmentScholarship,
            approvedAmount: 50000,
            receivedAmount: 30000,
            expectedAmount: 20000,
            status: FundingStatus.approved,
          ),
          const EducationFunding(
            id: 'sch-rej',
            educationPlanId: 'p1',
            fundingName: 'Rejected Grant',
            fundingType: FundingSourceType.educationalGrant,
            approvedAmount: 40000,
            receivedAmount: 40000,
            status: FundingStatus.rejected,
          ),
        ]);
        expect(fundSum.totalConfirmedReceived, 30000);
        expect(fundSum.expectedRemaining, 20000);
      },
    );

    test(
      'Test Case 7: Annual 5% fee escalation compounds recurring fees only and leaves one-time fees flat',
      () {
        final series = EducationProjectionCalculator.projectAnnualSeries(
          baseAnnualFee: 100000,
          annualIncreasePercent: 5,
          years: 3,
        );
        expect(series[0], closeTo(100000, 0.01));
        expect(series[1], closeTo(105000, 0.01));
        expect(series[2], closeTo(110250, 0.01));

        const recurringYr3 = EducationFee(
          id: 'rf3',
          educationPlanId: 'p1',
          semesterId: 's5',
          academicYearNumber: 3,
          feeName: 'Tuition Yr 3',
          feeCategory: FeeCategory.tuition,
          amount: 100000,
          isRecurring: true,
        );
        const oneTimeAdmissionYr3 = EducationFee(
          id: 'ot1',
          educationPlanId: 'p1',
          semesterId: 's5',
          academicYearNumber: 3,
          feeName: 'Special Equipment',
          feeCategory: FeeCategory.uniformEquipment,
          amount: 25000,
          isRecurring: false,
        );
        expect(
          EducationProjectionCalculator.projectedFeeAmount(recurringYr3, 5.0),
          closeTo(110250, 0.01),
        );
        expect(
          EducationProjectionCalculator.projectedFeeAmount(
            oneTimeAdmissionYr3,
            5.0,
          ),
          25000,
        );
      },
    );

    test(
      'Test Case 8 & 9: Multi-plan isolation and surplus instead of negative funding gap',
      () {
        final notifier = EducationPlannerNotifier();
        final p1 = notifier.createPlan(
          studentName: 'Student One',
          institutionName: 'NIT Campus',
          courseName: 'B.Tech CSE',
          courseLevel: CourseLevel.undergraduate,
          department: 'CSE',
          academicYear: '2026–2030',
          startDate: DateTime(2026, 6, 1),
          expectedEndDate: DateTime(2030, 5, 31),
          courseDurationYears: 4,
          totalSemesters: 8,
          academicStatus: AcademicPlanStatus.currentlyStudying,
          autoGenerateSemesters: true,
          estimatedAnnualTuition: 100000,
        );
        final p2 = notifier.createPlan(
          studentName: 'Student Two',
          institutionName: 'Medical Academy',
          courseName: 'MBBS',
          courseLevel: CourseLevel.undergraduate,
          department: 'Medicine',
          academicYear: '2026–2031',
          startDate: DateTime(2026, 7, 1),
          expectedEndDate: DateTime(2031, 6, 30),
          courseDurationYears: 5,
          totalSemesters: 10,
          academicStatus: AcademicPlanStatus.planned,
          autoGenerateSemesters: true,
          estimatedAnnualTuition: 200000,
        );

        // Add confirmed funding exceeding P1 total cost (4,00,000) -> surplus
        notifier.addFunding(
          planId: p1,
          fundingName: 'Full Family & Scholarship Fund',
          fundingType: FundingSourceType.familyContribution,
          approvedAmount: 450000,
          receivedAmount: 450000,
          status: FundingStatus.received,
        );

        final st = notifier.state;
        final snap1 = EducationCourseCostCalculator.calculatePlan(
          plan: st.plans.firstWhere((p) => p.id == p1),
          allSemesters: st.semesters,
          allFees: st.fees,
          allPayments: st.payments,
          allLoans: st.loans,
          allDisbursements: st.disbursements,
          allFundings: st.fundings,
          now: DateTime(2026, 6, 10),
        );
        final snap2 = EducationCourseCostCalculator.calculatePlan(
          plan: st.plans.firstWhere((p) => p.id == p2),
          allSemesters: st.semesters,
          allFees: st.fees,
          allPayments: st.payments,
          allLoans: st.loans,
          allDisbursements: st.disbursements,
          allFundings: st.fundings,
          now: DateTime(2026, 6, 10),
        );

        expect(snap1.totalPlannedCourseCost, 400000);
        expect(snap1.confirmedAvailableFunding, 450000);
        expect(snap1.estimatedFundingGap, 0);
        expect(snap1.fundingSurplus, 50000);

        // P2 completely isolated from P1 funding
        expect(snap2.totalPlannedCourseCost, 1000000);
        expect(snap2.confirmedAvailableFunding, 0);
        expect(snap2.estimatedFundingGap, 1000000);
        expect(snap2.fundingSurplus, 0);
      },
    );
  });

  group('EducationPlannerPage UI, Navigation & Responsive Tests (Case 10)', () {
    testWidgets(
      'Sidebar opens standalone AppRoute.educationPlanner and FinancialToolsPage stays isolated',
      (tester) async {
        tester.view.physicalSize = const Size(1440, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final container = ProviderContainer();
        addTearDown(container.dispose);
        container
            .read(navigationProvider.notifier)
            .setModuleAndRoute(AppModule.payments, AppRoute.transaction);

        await tester.pumpWidget(
          UncontrolledProviderScope(
            container: container,
            child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: ThemeData(platform: TargetPlatform.macOS),
              home: const ShellLayout(),
            ),
          ),
        );
        await tester.pumpAndSettle();

        await tester.tap(
          find.descendant(
            of: find.byType(Sidebar),
            matching: find.text('Education Fee & Semester Planner'),
          ),
        );
        await tester.pumpAndSettle();

        expect(
          container.read(navigationProvider).currentRoute,
          AppRoute.educationPlanner,
        );
        expect(
          container.read(navigationProvider).currentModule,
          AppModule.payments,
        );
        expect(find.byType(EducationPlannerPage), findsOneWidget);
        expect(find.byType(FinancialToolsPage), findsNothing);
        expect(find.text('No Education Plans Yet'), findsOneWidget);

        // Switch to Financial Tools Hub and verify Education Planner is NOT a card inside it
        await tester.tap(
          find.descendant(
            of: find.byType(Sidebar),
            matching: find.text('Financial Tools'),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.byType(FinancialToolsPage), findsOneWidget);
        expect(
          find.descendant(
            of: find.byType(FinancialToolsPage),
            matching: find.text('Education Fee & Semester Planner'),
          ),
          findsNothing,
        );
      },
    );

    testWidgets(
      'Interactive flow: empty states, create plan modal, partial payment, charts, tabs & zero HTTP calls',
      (tester) async {
        final spyHttp = _SpyHttpOverrides();
        final prevHttp = HttpOverrides.current;
        HttpOverrides.global = spyHttp;
        addTearDown(() => HttpOverrides.global = prevHttp);

        tester.view.physicalSize = const Size(1440, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final container = ProviderContainer();
        addTearDown(container.dispose);

        await tester.pumpWidget(
          UncontrolledProviderScope(
            container: container,
            child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: EducationPlannerPage(referenceNow: DateTime(2026, 6, 10)),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('No Education Plans Yet'), findsOneWidget);
        expect(find.text('Create Education Plan'), findsOneWidget);

        // Open Add Education Plan modal and create plan
        await tester.tap(find.text('Create Education Plan'));
        await tester.pumpAndSettle();

        final fields = find.descendant(
          of: find.byType(Dialog),
          matching: find.byType(TextFormField),
        );
        await tester.enterText(fields.at(0), 'Aarav Sharma');
        await tester.enterText(fields.at(1), 'National Engineering University');
        await tester.enterText(fields.at(2), 'B.Tech Data Engineering');
        // Estimated annual tuition field is the last TextFormField when auto-generate is enabled
        await tester.enterText(fields.last, '120000');
        await tester.pumpAndSettle();

        await tester.tap(
          find
              .descendant(
                of: find.byType(Dialog),
                matching: find.text('Create Education Plan'),
              )
              .last,
        );
        await tester.pumpAndSettle();

        expect(find.text('No Education Plans Yet'), findsNothing);
        expect(find.text('B.Tech Data Engineering'), findsWidgets);
        expect(find.text('0 of 8 Semesters Completed'), findsOneWidget);
        expect(find.text('Complete Course Cost Forecast'), findsOneWidget);
        expect(find.text('₹4,80,000'), findsWidgets);

        // Switch to Semesters & Fees tab -> verify 8 semesters + Total row
        await tester.tap(find.text('Semesters & Fees'));
        await tester.pumpAndSettle();
        expect(find.text('Semester Financial Overview'), findsOneWidget);
        expect(find.text('Semester 1'), findsWidgets);
        expect(find.text('Total'), findsOneWidget);

        // Switch to Payment Schedule & Calendar tab -> Record partial payment
        await tester.tap(find.text('Payment Schedule & Calendar'));
        await tester.pumpAndSettle();
        expect(find.text('Payment Schedule'), findsOneWidget);
        expect(find.text('Upcoming Education Payments'), findsOneWidget);
        await tester.ensureVisible(find.text('Record Pay').first);
        await tester.tap(find.text('Record Pay').first);
        await tester.pumpAndSettle();
        await tester.enterText(
          find
              .descendant(
                of: find.byType(Dialog),
                matching: find.byType(TextFormField),
              )
              .first,
          '25000',
        );
        await tester.tap(find.text('Save Payment Entry'));
        await tester.pumpAndSettle();
        expect(find.text('₹25,000'), findsWidgets);
        expect(find.text('Partially Paid'), findsOneWidget);

        // Switch to Loans & Scholarships tab -> empty state verified cleanly
        await tester.ensureVisible(find.text('Loans & Scholarships'));
        await tester.tap(find.text('Loans & Scholarships'));
        await tester.pumpAndSettle();
        expect(find.text('Education Loan & Funding'), findsOneWidget);
        expect(find.text('No Funding Records'), findsOneWidget);

        expect(spyHttp.requests, 0);
      },
    );

    for (final size in const [
      Size(320, 640),
      Size(360, 780),
      Size(768, 1024),
      Size(1440, 900),
    ]) {
      testWidgets(
        'zero overflow at ${size.width.toInt()}x${size.height.toInt()} with populated multi-plan & long names',
        (tester) async {
          tester.view.physicalSize = size;
          tester.view.devicePixelRatio = 1.0;
          addTearDown(tester.view.resetPhysicalSize);
          addTearDown(tester.view.resetDevicePixelRatio);

          final container = ProviderContainer();
          addTearDown(container.dispose);
          final n = container.read(educationPlannerProvider.notifier);
          final pid = n.createPlan(
            studentName: 'Lakshminarayana Subramanian',
            institutionName:
                'Indian Institute of Information Technology & Advanced Applied Research Sciences',
            courseName:
                'Bachelor of Technology in Artificial Intelligence, Robotics & Data Systems',
            courseLevel: CourseLevel.undergraduate,
            department: 'AI & Robotics',
            academicYear: '2026–2030',
            startDate: DateTime(2026, 6, 1),
            expectedEndDate: DateTime(2030, 5, 31),
            courseDurationYears: 4,
            totalSemesters: 8,
            academicStatus: AcademicPlanStatus.currentlyStudying,
            autoGenerateSemesters: true,
            estimatedAnnualTuition: 240000,
          );
          n.addLoan(
            planId: pid,
            lenderName: 'State Bank Scholar Education Credit Facility',
            loanReference: 'SBI-EDU-2026-0091',
            approvedAmount: 800000,
            approvalDate: DateTime(2026, 5, 10),
          );

          await tester.pumpWidget(
            UncontrolledProviderScope(
              container: container,
              child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: EducationPlannerPage(referenceNow: DateTime(2026, 6, 10)),
              ),
            ),
          );
          await tester.pumpAndSettle();

          for (final tabLabel in const [
            'Overview & Forecast',
            'Semesters & Fees',
            'Payment Schedule & Calendar',
            'Loans & Scholarships',
          ]) {
            await tester.ensureVisible(find.text(tabLabel));
            await tester.tap(find.text(tabLabel));
            await tester.pumpAndSettle();
          }

          expect(find.text('Education Fee & Semester Planner'), findsOneWidget);
        },
      );
    }
  });
}