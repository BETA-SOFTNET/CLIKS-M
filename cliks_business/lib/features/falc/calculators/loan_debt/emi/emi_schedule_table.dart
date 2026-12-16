
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/calculators_definition.dart';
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

  String _money(double value) {
    return formatCalcValue(
      CalcValue('', value),
    );
  }

  @override
  Widget build(BuildContext context) {
    EmiSchedule schedule;

    // Validate the input and generate the schedule
    try {
      schedule = const EmiScheduleService()
          .fromInputs(inputs);
    } on EmiScheduleException catch (error) {
      return _errorMessage(error.message);
    } catch (_) {
      return _errorMessage(
        'Unable to generate the EMI repayment schedule.',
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
                const Expanded(
                  child: Text(
                    'EMI Repayment Schedule',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: _darkGreen,
                    ),
                  ),
                ),
                Text(
                  '${schedule.months} Months',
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

                    columns: const [
                      DataColumn(
                        label: Text(
                          'MONTH',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: _darkGreen,
                          ),
                        ),
                      ),
                      DataColumn(
                        numeric: true,
                        label: Text(
                          'EMI',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: _darkGreen,
                          ),
                        ),
                      ),
                      DataColumn(
                        numeric: true,
                        label: Text(
                          'PRINCIPAL PAID',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: _darkGreen,
                          ),
                        ),
                      ),
                      DataColumn(
                        numeric: true,
                        label: Text(
                          'INTEREST PAID',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: _darkGreen,
                          ),
                        ),
                      ),
                      DataColumn(
                        numeric: true,
                        label: Text(
                          'BALANCE',
                          style: TextStyle(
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
                                'Month ${row.month}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color: _darkGreen,
                                ),
                              ),
                            ),
                            DataCell(
                              Text(
                                _money(row.emi),
                                style: const TextStyle(
                                  color: _darkGreen,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            DataCell(
                              Text(
                                _money(row.principalPaid),
                                style: const TextStyle(
                                  color: _green,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            DataCell(
                              Text(
                                _money(row.interestPaid),
                                style: const TextStyle(
                                  color: _orange,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            DataCell(
                              Text(
                                _money(row.remainingBalance),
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
                  'TOTAL MONTHS',
                  '${schedule.rows.length}',
                ),
                _summaryItem(
                  'MONTHLY EMI',
                  _money(schedule.monthlyEmi),
                ),
                _summaryItem(
                  'TOTAL INTEREST',
                  _money(schedule.totalInterest),
                ),
                _summaryItem(
                  'TOTAL REPAYMENT',
                  _money(schedule.totalRepayment),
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

