
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../../core/localization/l10n_ext.dart';
import '../../core/calculators_definition.dart';
import '../../core/falc_l10n.dart';
import 'emi_schedule_service.dart';

const _green = Color(0xFF166534);
const _darkGreen = Color(0xFF064E3B);
const _mint = Color(0xFFECFDF5);
const _border = Color(0xFFE2E8F0);
const _orange = Color(0xFFD97706);

class EmiScheduleTable extends StatelessWidget {
  const EmiScheduleTable({
    super.key,
    required this.inputs,
  });

  final Map<String, String> inputs;

  String _money(AppLocalizations l10n, double value) {
    return FalcL10n.formatValue(
      l10n,
      CalcValue('', value),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final pText = inputs['principal']?.trim() ?? '';
    final rText = inputs['apr']?.trim() ?? '';
    final tText = inputs['tenure']?.trim() ?? '';
    if (pText.isEmpty || rText.isEmpty || tText.isEmpty) {
      return _emptyScheduleTable(l10n);
    }

    EmiSchedule schedule;

    // Validate the input and generate the schedule
    try {
      schedule = const EmiScheduleService()
          .fromInputs(inputs);
    } on EmiScheduleException catch (error) {
      return _errorMessage(FalcL10n.text(l10n, error.message));
    } catch (_) {
      return _errorMessage(
        l10n.falcEmiScheduleError,
      );
    }

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: _border),
        borderRadius: BorderRadius.circular(16),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // =====================================
          // TABLE TITLE
          // =====================================
          Padding(
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.falcEmiScheduleTitle,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: _darkGreen,
                    ),
                  ),
                ),
                Text(
                  l10n.falcMonthsUnit('${schedule.months}'),
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                    color: _green,
                  ),
                ),
              ],
            ),
          ),

          // =====================================
          // FULL TABLE - ALL MONTHS
          // =====================================
          LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minWidth: math.max(
                      850.0,
                      constraints.maxWidth,
                    ),
                  ),
                  child: DataTable(
                    showCheckboxColumn: false,
                    headingRowHeight: 48,
                    dataRowMinHeight: 44,
                    dataRowMaxHeight: 48,
                    horizontalMargin: 18,
                    columnSpacing: 24,

                    headingRowColor:
                        const WidgetStatePropertyAll(
                      _mint,
                    ),

                    columns: [
                      DataColumn(
                        label: Text(
                          l10n.falcMonthUpper,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: _darkGreen,
                          ),
                        ),
                      ),
                      DataColumn(
                        numeric: true,
                        label: Text(
                          l10n.falcEmiUpper,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: _darkGreen,
                          ),
                        ),
                      ),
                      DataColumn(
                        numeric: true,
                        label: Text(
                          l10n.falcPrincipalPaidUpper,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: _darkGreen,
                          ),
                        ),
                      ),
                      DataColumn(
                        numeric: true,
                        label: Text(
                          l10n.falcInterestPaidUpper,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: _darkGreen,
                          ),
                        ),
                      ),
                      DataColumn(
                        numeric: true,
                        label: Text(
                          l10n.falcBalanceUpper,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: _darkGreen,
                          ),
                        ),
                      ),
                    ],

                    // Displays ALL monthly installments
                    // without pagination.
                    rows: [
                      for (final row in schedule.rows)
                        DataRow(
                          cells: [
                            DataCell(
                              Text(
                                l10n.falcMonthN(row.month),
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color: _darkGreen,
                                ),
                              ),
                            ),
                            DataCell(
                              Text(
                                _money(l10n, row.emi),
                                style: const TextStyle(
                                  color: _darkGreen,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            DataCell(
                              Text(
                                _money(l10n, row.principalPaid),
                                style: const TextStyle(
                                  color: _green,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            DataCell(
                              Text(
                                _money(l10n, row.interestPaid),
                                style: const TextStyle(
                                  color: _orange,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            DataCell(
                              Text(
                                _money(l10n, row.remainingBalance),
                                style: const TextStyle(
                                  color: _darkGreen,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              );
            },
          ),

          // =====================================
          // REPAYMENT SUMMARY
          // =====================================
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: const BoxDecoration(
              color: _mint,
              border: Border(
                top: BorderSide(color: _border),
              ),
            ),
            child: Wrap(
              spacing: 26,
              runSpacing: 12,
              children: [
                _summaryItem(
                  l10n.falcTotalMonthsUpper,
                  '${schedule.rows.length}',
                ),
                _summaryItem(
                  l10n.falcMonthlyEmiUpper,
                  _money(l10n, schedule.monthlyEmi),
                ),
                _summaryItem(
                  l10n.falcTotalInterestUpper,
                  _money(l10n, schedule.totalInterest),
                ),
                _summaryItem(
                  l10n.falcTotalRepaymentUpper,
                  _money(l10n, schedule.totalRepayment),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // =====================================
  // SUMMARY LABEL
  // =====================================
  Widget _summaryItem(
    String title,
    String value,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Color(0xFF64748B),
            fontSize: 11,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          value,
          style: const TextStyle(
            color: _darkGreen,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _emptyScheduleTable(AppLocalizations l10n) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _border),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: SizedBox(
          width: 760,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 12,
                ),
                decoration: const BoxDecoration(
                  color: Color(0xFFF0FDF4),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(14),
                    topRight: Radius.circular(14),
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        l10n.falcMonthUpper,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.4,
                          color: _darkGreen,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        l10n.falcEmiUpper,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.4,
                          color: _darkGreen,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        l10n.falcPrincipalPaidUpper,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.4,
                          color: _darkGreen,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        l10n.falcInterestPaidUpper,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.4,
                          color: _darkGreen,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        l10n.falcBalanceUpper,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.4,
                          color: _darkGreen,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
                child: Text(
                  l10n.falcNoRepayments,
                  style: const TextStyle(fontSize: 12.5, color: Color(0xFF64748B)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // =====================================
  // ERROR WIDGET
  // =====================================
  Widget _errorMessage(String message) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFEF2F2),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFFFECACA),
        ),
      ),
      child: Text(
        message,
        style: const TextStyle(
          color: Color(0xFFB91C1C),
          fontSize: 13,
        ),
      ),
    );
  }
}

