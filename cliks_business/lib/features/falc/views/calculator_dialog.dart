
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../services/calculator_report_service.dart';
import '../calculators/core/calculators_definition.dart';
import '../calculators/core/calculator_registry.dart';
import '../calculators/core/calculator_empty_results.dart';
import '../viewmodels/calculator_form_view_model.dart';
import '../calculators/loan_debt/emi/emi_schedule_service.dart';
import '../calculators/loan_debt/emi/emi_schedule_table.dart';

const _green = Color(0xFF166534);
const _darkGreen = Color(0xFF064E3B);
const _lightGreen = Color(0xFFF0FDF4);
const _border = Color(0xFFE2E8F0);

// ========================================
// OPEN CALCULATOR
// ========================================

Future<void> showFalcCalculator(
  BuildContext context,
  String calculatorId,
) async {
  final definition = CalculatorRegistry.byId(calculatorId);

  if (definition == null) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('This calculator is not available.'),
      ),
    );
    return;
  }

  await showDialog<void>(
    context: context,
    builder: (_) => CalculatorDialog(
      definition: definition,
    ),
  );
}

// ========================================
// CALCULATOR DIALOG
// ========================================

class CalculatorDialog extends ConsumerStatefulWidget {
  const CalculatorDialog({
    super.key,
    required this.definition,
  });

  final CalculatorDefinition definition;

  @override
  ConsumerState<CalculatorDialog> createState() =>
      _CalculatorDialogState();
}

class _CalculatorDialogState
    extends ConsumerState<CalculatorDialog> {
  final _controllers = <String, TextEditingController>{};

  final _reportService = const CalculatorReportService();

  bool _busy = false;

  // ========================================
  // INITIALIZATION
  // ========================================

  @override
  void initState() {
    super.initState();

    for (final field in widget.definition.fields) {
      if (field.type != CalcFieldType.choice) {
        _controllers[field.key] = TextEditingController(
          text: field.initial ?? '',
        );
      }
    }
  }

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }

    super.dispose();
  }

  // ========================================
  // RESET
  // ========================================

  void _reset() {
    if (_busy) return;

    ref
        .read(
          calculatorFormProvider(
            widget.definition.id,
          ).notifier,
        )
        .reset();

    for (final field in widget.definition.fields) {
      _controllers[field.key]?.text = field.initial ?? '';
    }
  }

  // ========================================
  // REPORT ACTION HANDLING
  // ========================================

  Future<void> _runReportAction(
    Future<String> Function() action,
  ) async {
    if (_busy) return;

    setState(() {
      _busy = true;
    });

    try {
      final feedback = await action();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(feedback)),
      );
    } catch (error) {
      debugPrint('Falc report export failed: $error');

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Unable to export or print the report. '
            'Please try again.',
          ),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _busy = false;
        });
      }
    }
  }

  // ========================================
  // MAIN UI
  // ========================================

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(
      calculatorFormProvider(widget.definition.id),
    );

    final notifier = ref.read(
      calculatorFormProvider(widget.definition.id).notifier,
    );

    final screen = MediaQuery.sizeOf(context);

    return Dialog(
      insetPadding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 12,
      ),
      backgroundColor: Colors.white,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1080),
        child: SizedBox(
          height: screen.height * 0.92,
          child: Column(
            children: [
              _header(),

              const Divider(height: 1),

              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(22),
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.stretch,
                    children: [
                      // ==================================
                      // INPUT FORM + CONDITIONAL RESULTS
                      // ==================================

                      LayoutBuilder(
                        builder: (context, constraints) {
                          final left = _inputForm(
                            state,
                            notifier,
                          );

                          // All 46 calculators always show metric cards.
                          // Zero preview is display-only, not a calculation.
                          final right = _resultPanel(state);

                          // MOBILE LAYOUT
                          if (constraints.maxWidth < 760) {
                            return Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.stretch,
                              children: [
                                left,
                                const SizedBox(height: 20),
                                right,
                              ],
                            );
                          }

                          // DESKTOP LAYOUT
                          return Row(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              Expanded(child: left),
                              const SizedBox(width: 26),
                              Expanded(child: right),
                            ],
                          );
                        },
                      ),

                      // ==================================
                      // EMI FULL REPAYMENT SCHEDULE
                      // ==================================

                      if (widget.definition.id == 'emi' &&
                          state.result != null) ...[
                        const SizedBox(height: 28),

                        EmiScheduleTable(
                          inputs: state.inputs,
                        ),
                      ],
                    ],
                  ),
                ),
              ),

              const Divider(height: 1),

              // Fixed footer for all calculators
              _footer(state),
            ],
          ),
        ),
      ),
    );
  }

  // ========================================
  // HEADER
  // ========================================

  Widget _header() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 22,
        vertical: 19,
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: const Color(0xFFDCF2E4),
              borderRadius: BorderRadius.circular(11),
            ),
            child: Icon(
              widget.definition.icon,
              color: _green,
            ),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.definition.title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: _darkGreen,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  widget.definition.description,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF64748B),
                  ),
                ),
              ],
            ),
          ),

          IconButton(
            tooltip: 'Close',
            onPressed: _busy
                ? null
                : () => Navigator.of(context).pop(),
            icon: const Icon(
              LucideIcons.x,
              color: _darkGreen,
            ),
          ),
        ],
      ),
    );
  }

  // ========================================
  // INPUT FORM
  // ========================================

  Widget _inputForm(
    CalculatorFormState state,
    CalculatorFormNotifier notifier,
  ) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _lightGreen,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFDCF2E4),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final field in widget.definition.fields) ...[
            Text(
              field.label,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: _darkGreen,
              ),
            ),

            const SizedBox(height: 8),

            if (field.type == CalcFieldType.choice)
              DropdownButtonFormField<double>(
                key: ValueKey(
                  '${widget.definition.id}_'
                  '${field.key}_'
                  '${state.inputs[field.key]}',
                ),

                value: double.tryParse(
                  state.inputs[field.key] ??
                      field.initial ??
                      '',
                ),

                decoration: _inputDecoration(
                  null,
                  state.errors[field.key],
                ),

                items: [
                  for (final option in field.options)
                    DropdownMenuItem<double>(
                      value: option.value,
                      child: Text(option.label),
                    ),
                ],

                onChanged: _busy
                    ? null
                    : (value) {
                        if (value != null) {
                          notifier.setInput(
                            field.key,
                            value.toString(),
                          );
                        }
                      },
              )
            else
              TextField(
                enabled: !_busy,
                controller: _controllers[field.key],
                keyboardType:
                    const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: true,
                ),

                decoration: _inputDecoration(
                  field.hint ?? 'Enter a value',
                  state.errors[field.key],
                ),

                onChanged: (value) {
                  notifier.setInput(
                    field.key,
                    value,
                  );
                },
              ),

            const SizedBox(height: 18),
          ],

          // Field validation errors remain supported.
          if (state.message != null)
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFFEF2F2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                state.message!,
                style: const TextStyle(
                  color: Color(0xFFB91C1C),
                ),
              ),
            ),
        ],
      ),
    );
  }

  // ========================================
  // INPUT DECORATION
  // ========================================

  InputDecoration _inputDecoration(
    String? hint,
    String? error,
  ) {
    OutlineInputBorder outline(Color color) {
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: color),
      );
    }

    return InputDecoration(
      hintText: hint ?? 'Select an option',
      hintStyle: const TextStyle(
        color: Color(0xFF94A3B8),
        fontSize: 13,
      ),
      errorText: error,
      filled: true,
      fillColor: Colors.white,
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 15,
      ),
      border: outline(_border),
      enabledBorder: outline(_border),
      focusedBorder: outline(_green),
    );
  }

  // ========================================
  // RESULT PANEL
  // ========================================

  Widget _resultPanel(CalculatorFormState state) {
    final isPreview = state.result == null;
    final result = state.result ??
        CalculatorEmptyResults.forId(widget.definition.id);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            final tileWidth = constraints.maxWidth > 420
                ? (constraints.maxWidth - 12) / 2
                : constraints.maxWidth;

            return Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                for (var i = 0;
                    i < result.values.length;
                    i++)
                  SizedBox(
                    width: tileWidth,
                    child: _metricTile(
                      result.values[i],
                      highlighted: i == 0,
                      isPreview: isPreview,
                    ),
                  ),
              ],
            );
          },
        ),

        if (result.breakdown.isNotEmpty) ...[
          const SizedBox(height: 18),
          _breakdown(result.breakdown, isPreview: isPreview),
        ],

        // Additional details only for EMI.
        if (widget.definition.id == 'emi') ...[
          const SizedBox(height: 18),
          isPreview ? _emptyEmiDetails() : _emiDetails(state),
        ],

        if (!isPreview && result.explanation.isNotEmpty) ...[
          const SizedBox(height: 16),
          Text(
            result.explanation,
            style: const TextStyle(
              color: Color(0xFF475569),
              fontStyle: FontStyle.italic,
              fontSize: 12,
            ),
          ),
        ],

        const SizedBox(height: 10),

        Text(
          widget.definition.assumptions,
          style: const TextStyle(
            color: Color(0xFF64748B),
            fontSize: 11,
          ),
        ),
      ],
    );
  }

  // ========================================
  // EMI DETAILS
  // ========================================

  // Zero values are for display only. They are never exported.
  String _displayValue(CalcValue value, {bool isPreview = false}) {
    if (!isPreview) return formatCalcValue(value);
    switch (value.type) {
      case CalcValueType.currency:
        return '₹0';
      case CalcValueType.percent:
        return '0%';
      case CalcValueType.months:
        return '0 months';
      case CalcValueType.integer:
      case CalcValueType.decimal:
        return '0';
    }
  }

  // The EMI calculator also has a loan-detail summary card.
  Widget _emptyEmiDetails() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: _border),
        borderRadius: BorderRadius.circular(13),
      ),
      child: Column(
        children: [
          _detailRow('Loan Tenure', '0 months'),
          const Divider(height: 1),
          _detailRow('Interest Rate (p.a.)', '0%'),
          const Divider(height: 1),
          _detailRow('Interest Share', '0%'),
        ],
      ),
    );
  }

  Widget _emiDetails(CalculatorFormState state) {
    try {
      final schedule =
          const EmiScheduleService().fromInputs(
        state.inputs,
      );

      final tenure = double.parse(
        state.inputs['tenure']!,
      );

      final annualRate = double.parse(
        state.inputs['apr']!,
      );

      final unit = double.parse(
        state.inputs['unit'] ?? '1',
      );

      final tenureText =
          tenure == tenure.roundToDouble()
              ? tenure.toStringAsFixed(0)
              : tenure.toString();

      final tenureLabel = unit == 1
          ? '$tenureText years (${schedule.months} months)'
          : '${schedule.months} months';

      final share = schedule.totalRepayment == 0
          ? 0.0
          : 100 *
              schedule.totalInterest /
              schedule.totalRepayment;

      return Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 6,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: _border),
          borderRadius: BorderRadius.circular(13),
        ),
        child: Column(
          children: [
            _detailRow(
              'Loan Tenure',
              tenureLabel,
            ),

            const Divider(height: 1),

            _detailRow(
              'Interest Rate (p.a.)',
              '${annualRate.toStringAsFixed(2)}%',
            ),

            const Divider(height: 1),

            _detailRow(
              'Interest Share',
              '${share.toStringAsFixed(1)}%',
            ),
          ],
        ),
      );
    } on EmiScheduleException {
      return const SizedBox.shrink();
    } on FormatException {
      return const SizedBox.shrink();
    }
  }

  Widget _detailRow(
    String label,
    String value,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 12,
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF64748B),
              ),
            ),
          ),

          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: _darkGreen,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ========================================
  // RESULT METRIC CARD
  // ========================================

  Widget _metricTile(
    CalcValue value, {
    bool highlighted = false,
    bool isPreview = false,
  }) {
    return Container(
      constraints: const BoxConstraints(
        minHeight: 98,
      ),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: highlighted
            ? const Color(0xFFECFDF5)
            : Colors.white,
        border: Border.all(
          color: highlighted ? _green : _border,
        ),
        borderRadius: BorderRadius.circular(13),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value.label.toUpperCase(),
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 10,
              color: Color(0xFF64748B),
            ),
          ),

          const SizedBox(height: 10),

          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              _displayValue(value, isPreview: isPreview),
              style: const TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 21,
                color: _darkGreen,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ========================================
  // VISUAL BREAKDOWN
  // ========================================

  Widget _breakdown(
    List<CalcValue> pieces, {
    bool isPreview = false,
  }) {
    final positive = pieces
        .where(
          (item) =>
              item.value > 0 && item.value.isFinite,
        )
        .toList();

    final total = positive.fold<double>(
      0,
      (sum, item) => sum + item.value,
    );

    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(13),
        border: Border.all(color: _border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Visual Breakdown',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: _darkGreen,
            ),
          ),

          const SizedBox(height: 12),

          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: SizedBox(
              height: 14,
              child: Row(
                children: [
                  if (total == 0)
                    Expanded(
                      child: Container(color: _border),
                    ),

                  if (total > 0)
                    for (var i = 0;
                        i < positive.length;
                        i++)
                      Expanded(
                        flex: (
                          (positive[i].value / total) * 10000
                        )
                            .round()
                            .clamp(1, 10000)
                            .toInt(),
                        child: Container(
                          color: i.isEven
                              ? _green
                              : const Color(0xFFE68A00),
                        ),
                      ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 10),

          Wrap(
            spacing: 16,
            runSpacing: 8,
            children: [
              for (final item in pieces)
                Text(
                  '${item.label}: ${_displayValue(item, isPreview: isPreview)}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: _darkGreen,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  // ========================================
  // FOOTER — ALL 46 CALCULATORS
  // ========================================

  Widget _footer(CalculatorFormState state) {
    final result = state.result;

    final canExport = result != null && !_busy;

    final definition = widget.definition;

    final inputs = Map<String, String>.of(
      state.inputs,
    );

    final buttons = <Widget>[
      // RESET
      OutlinedButton.icon(
        onPressed: _busy ? null : _reset,
        icon: const Icon(
          LucideIcons.refreshCw,
          size: 16,
        ),
        label: const Text('Reset'),
      ),

      // EXPORT CSV
      OutlinedButton.icon(
        onPressed: !canExport
            ? null
            : () => _runReportAction(() async {
                  await _reportService.saveCsv(
                    definition: definition,
                    inputs: inputs,
                    result: result,
                  );
                  return 'CSV export completed.';
                }),
        icon: const Icon(
          LucideIcons.fileText,
          size: 16,
        ),
        label: const Text('Export CSV'),
      ),

      // DOWNLOAD PDF
      FilledButton.icon(
        style: FilledButton.styleFrom(
          backgroundColor: _green,
          foregroundColor: Colors.white,
        ),
        onPressed: !canExport
            ? null
            : () => _runReportAction(() async {
                  await _reportService.savePdf(
                    definition: definition,
                    inputs: inputs,
                    result: result,
                  );
                  return 'PDF export completed.';
                }),
        icon: const Icon(
          LucideIcons.download,
          size: 16,
        ),
        label: const Text('Download PDF'),
      ),

      // PRINT
      OutlinedButton.icon(
        onPressed: !canExport
            ? null
            : () => _runReportAction(() async {
                  final accepted =
                      await _reportService.printReport(
                    definition: definition,
                    inputs: inputs,
                    result: result,
                  );

                  return accepted
                      ? 'Print request accepted.'
                      : 'Printing cancelled.';
                }),
        icon: const Icon(
          LucideIcons.printer,
          size: 16,
        ),
        label: const Text('Print'),
      ),
    ];

    // CLOSE
    final close = OutlinedButton(
      onPressed: _busy
          ? null
          : () => Navigator.of(context).pop(),
      child: const Text('Close'),
    );

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 12,
      ),
      decoration: const BoxDecoration(
        color: _lightGreen,
        border: Border(
          top: BorderSide(color: _border),
        ),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          // DESKTOP
          if (constraints.maxWidth >= 710) {
            return Row(
              children: [
                for (final button in buttons) ...[
                  button,
                  const SizedBox(width: 8),
                ],
                const Spacer(),
                close,
              ],
            );
          }

          // MOBILE
          return Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment:
                WrapCrossAlignment.center,
            children: [
              ...buttons,
              close,
            ],
          );
        },
      ),
    );
  }
}
