
import 'dart:convert';
import 'dart:typed_data';

import 'package:file_saver/file_saver.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../calculators/core/calculators_definition.dart';
import '../calculators/loan_debt/emi/emi_schedule_service.dart';
import 'pdf_password_encryptor.dart';

class CalculatorReportService {
  const CalculatorReportService();

  // Generate a safe file name
  String _fileName(CalculatorDefinition definition) {
    final id = definition.id.replaceAll(
      RegExp(r'[^a-zA-Z0-9_-]'),
      '_',
    );

    return 'falc_$id';
  }

  String pdfFileName(CalculatorDefinition definition) {
    final title = definition.title
        .trim()
        .replaceAll(RegExp(r'[^a-zA-Z0-9]+'), '_')
        .replaceAll(RegExp(r'^_+|_+$'), '');
    return '${title.isNotEmpty ? title : _fileName(definition)}.pdf';
  }

  // Convert dropdown value into readable text
  String _fieldValue(CalcField field, String rawValue) {
    if (field.type != CalcFieldType.choice) {
      return rawValue;
    }

    final number = double.tryParse(rawValue);

    if (number == null) return rawValue;

    for (final option in field.options) {
      if (option.value == number) {
        return option.label;
      }
    }

    return rawValue;
  }

  // Validate report data
  void _validateResult(CalcResult result) {
    if (result.values.isEmpty) {
      throw StateError('No calculated result available.');
    }

    for (final value in [
      ...result.values,
      ...result.breakdown,
    ]) {
      if (!value.value.isFinite) {
        throw StateError('Invalid result value.');
      }
    }
  }

  // Protect CSV values from formula injection
  String _csvCell(String value) {
    var text = value
        .replaceAll('\r', ' ')
        .replaceAll('\n', ' ');

    if (RegExp(r'^\s*[=+\-@]').hasMatch(text)) {
      text = "'$text";
    }

    return '"${text.replaceAll('"', '""')}"';
  }

  // =========================================
  // GENERATE CSV
  // =========================================

  Uint8List buildCsv({
    required CalculatorDefinition definition,
    required Map<String, String> inputs,
    required CalcResult result,
  }) {
    _validateResult(result);

    final rows = <List<String>>[
      ['Calculator', definition.title],
      ['Section', 'Inputs'],
    ];

    for (final field in definition.fields) {
      final raw = inputs[field.key] ?? field.initial ?? '';

      rows.add([
        field.label,
        _fieldValue(field, raw),
      ]);
    }

    rows.add(['Section', 'Results']);

    for (final value in result.values) {
      rows.add([
        value.label,
        formatCalcValue(value),
      ]);
    }

    if (result.breakdown.isNotEmpty) {
      rows.add(['Section', 'Breakdown']);

      for (final item in result.breakdown) {
        rows.add([
          item.label,
          formatCalcValue(item),
        ]);
      }
    }

    rows.add(['Explanation', result.explanation]);
    rows.add(['Assumptions', definition.assumptions]);

    final csv = rows
        .map((row) => row.map(_csvCell).join(','))
        .join('\r\n');

    // UTF-8 BOM helps Excel recognize the ₹ symbol
    return Uint8List.fromList(
      utf8.encode('\uFEFF$csv\r\n'),
    );
  }

  // =========================================
  // EXPORT CSV
  // =========================================

  Future<void> saveCsv({
    required CalculatorDefinition definition,
    required Map<String, String> inputs,
    required CalcResult result,
  }) async {
    final bytes = buildCsv(
      definition: definition,
      inputs: inputs,
      result: result,
    );

    await FileSaver.instance.saveFile(
      name: _fileName(definition),
      bytes: bytes,
      fileExtension: 'csv',
      mimeType: MimeType.csv,
    );
  }

  // Built-in PDF fonts may not support ₹
  String _pdfText(String value) {
    return value
        .replaceAll('₹', 'Rs. ')
        .replaceAll('–', '-')
        .replaceAll('—', '-')
        .replaceAll('’', "'");
  }

  String _formatDateDdMmYyyy(DateTime date) {
    final d = date.day.toString().padLeft(2, '0');
    final m = date.month.toString().padLeft(2, '0');
    return '$d/$m/${date.year}';
  }

  // =========================================
  // GENERATE PDF
  // =========================================

  Future<Uint8List> buildPdf({
    required CalculatorDefinition definition,
    required Map<String, String> inputs,
    required CalcResult result,
  }) async {
    _validateResult(result);

    final pdf = pw.Document(version: PdfVersion.pdf_1_4);
    final now = DateTime.now().toLocal();

    const brandGreen = PdfColor.fromInt(0xFF16A34A);
    const darkGreen = PdfColor.fromInt(0xFF064E3B);
    const textDark = PdfColor.fromInt(0xFF0F172A);
    const textBody = PdfColor.fromInt(0xFF1E293B);
    const textMuted = PdfColor.fromInt(0xFF64748B);
    const headerBg = PdfColor.fromInt(0xFFF8FAFC);
    const rowBorder = PdfColor.fromInt(0xFFF1F5F9);
    const dividerBorder = PdfColor.fromInt(0xFFE2E8F0);

    final tableRows = <List<String>>[
      ...definition.fields.map((field) {
        final raw = inputs[field.key] ?? field.initial ?? '';
        return <String>[
          'Input',
          _pdfText(field.label),
          _pdfText(_fieldValue(field, raw)),
        ];
      }),
      ...result.values.map(
        (value) => <String>[
          'Result',
          _pdfText(value.label),
          _pdfText(formatCalcValue(value)),
        ],
      ),
      ...result.breakdown.map(
        (item) => <String>[
          'Breakdown',
          _pdfText(item.label),
          _pdfText(formatCalcValue(item)),
        ],
      ),
    ];

    if (definition.id == 'emi' ||
        definition.id == 'home_loan' ||
        definition.id == 'vehicle_loan') {
      try {
        final schedule = const EmiScheduleService().fromInputs(inputs);
        String fmt(double v) => formatCalcValue(CalcValue('', v));
        for (final row in schedule.rows) {
          tableRows.add(<String>[
            'Repayment Schedule',
            'Month ${row.month}',
            _pdfText(
              'EMI: ${fmt(row.emi)}; '
              'Principal Paid: ${fmt(row.principalPaid)}; '
              'Interest Paid: ${fmt(row.interestPaid)}; '
              'Balance: ${fmt(row.remainingBalance)}',
            ),
          ]);
        }
      } catch (_) {
        // Skip repayment schedule if inputs are outside schedule bounds.
      }
    }

    pw.TableRow buildDataRow(List<String> cells) {
      return pw.TableRow(
        decoration: const pw.BoxDecoration(
          border: pw.Border(
            bottom: pw.BorderSide(color: rowBorder, width: 0.75),
          ),
        ),
        children: [
          pw.Padding(
            padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 7),
            child: pw.Text(
              cells[0],
              style: pw.TextStyle(
                fontSize: 9,
                fontWeight: pw.FontWeight.bold,
                color: textBody,
              ),
            ),
          ),
          pw.Padding(
            padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 7),
            child: pw.Text(
              cells[1],
              style: const pw.TextStyle(
                fontSize: 9,
                color: textBody,
              ),
            ),
          ),
          pw.Padding(
            padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 7),
            child: pw.Align(
              alignment: pw.Alignment.centerRight,
              child: pw.Text(
                cells[2],
                textAlign: pw.TextAlign.right,
                style: pw.TextStyle(
                  fontSize: 9,
                  fontWeight: pw.FontWeight.bold,
                  color: textBody,
                ),
              ),
            ),
          ),
        ],
      );
    }

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.fromLTRB(36, 34, 36, 34),
        footer: (context) => pw.Container(
          padding: const pw.EdgeInsets.only(top: 8),
          decoration: const pw.BoxDecoration(
            border: pw.Border(
              top: pw.BorderSide(color: dividerBorder, width: 0.75),
            ),
          ),
          child: pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Text(
                'Generated ${_formatDateDdMmYyyy(now)} | CLIKS Personal Finance',
                style: const pw.TextStyle(fontSize: 8.5, color: textMuted),
              ),
              pw.Text(
                'Page ${context.pageNumber} of ${context.pagesCount}',
                style: const pw.TextStyle(fontSize: 8.5, color: textMuted),
              ),
            ],
          ),
        ),
        build: (context) => [
          pw.Text(
            'CLIKS Personal Finance - Financial Reports',
            style: pw.TextStyle(
              fontSize: 9.5,
              fontWeight: pw.FontWeight.bold,
              color: brandGreen,
            ),
          ),
          pw.SizedBox(height: 4),
          pw.Text(
            _pdfText(definition.title),
            style: pw.TextStyle(
              fontSize: 21,
              fontWeight: pw.FontWeight.bold,
              color: textDark,
            ),
          ),
          pw.SizedBox(height: 5),
          pw.Text(
            '${_pdfText(definition.description)} | Period: All Dates',
            style: const pw.TextStyle(
              fontSize: 9.5,
              color: textMuted,
            ),
          ),
          pw.SizedBox(height: 14),
          pw.Container(
            height: 2,
            color: darkGreen,
          ),
          pw.SizedBox(height: 16),
          pw.Container(
            width: double.infinity,
            padding: const pw.EdgeInsets.only(bottom: 5),
            decoration: const pw.BoxDecoration(
              border: pw.Border(
                bottom: pw.BorderSide(color: dividerBorder, width: 0.75),
              ),
            ),
            child: pw.Text(
              'REPORT DETAILS',
              style: pw.TextStyle(
                fontSize: 10,
                fontWeight: pw.FontWeight.bold,
                color: darkGreen,
              ),
            ),
          ),
          pw.SizedBox(height: 10),
          pw.Table(
            columnWidths: const {
              0: pw.FlexColumnWidth(2.4),
              1: pw.FlexColumnWidth(3.2),
              2: pw.FlexColumnWidth(4.4),
            },
            children: [
              pw.TableRow(
                decoration: const pw.BoxDecoration(color: headerBg),
                children: [
                  pw.Padding(
                    padding: const pw.EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 7,
                    ),
                    child: pw.Text(
                      'SECTION',
                      style: pw.TextStyle(
                        fontSize: 8.5,
                        fontWeight: pw.FontWeight.bold,
                        color: textMuted,
                      ),
                    ),
                  ),
                  pw.Padding(
                    padding: const pw.EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 7,
                    ),
                    child: pw.Text(
                      'METRIC / PARAMETER',
                      style: pw.TextStyle(
                        fontSize: 8.5,
                        fontWeight: pw.FontWeight.bold,
                        color: textMuted,
                      ),
                    ),
                  ),
                  pw.Padding(
                    padding: const pw.EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 7,
                    ),
                    child: pw.Align(
                      alignment: pw.Alignment.centerRight,
                      child: pw.Text(
                        'VALUE',
                        style: pw.TextStyle(
                          fontSize: 8.5,
                          fontWeight: pw.FontWeight.bold,
                          color: textMuted,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              ...tableRows.map(buildDataRow),
            ],
          ),
        ],
      ),
    );

    return pdf.save();
  }

  // =========================================
  // DOWNLOAD PDF
  // =========================================

  Future<bool> savePdf({
    required CalculatorDefinition definition,
    required Map<String, String> inputs,
    required CalcResult result,
    String? password,
  }) async {
    var bytes = await buildPdf(
      definition: definition,
      inputs: inputs,
      result: result,
    );

    if (password != null && password.isNotEmpty) {
      bytes = PdfPasswordEncryptor.encrypt(
        bytes: bytes,
        userPassword: password,
      );
    }

    return Printing.sharePdf(
      bytes: bytes,
      filename: pdfFileName(definition),
    );
  }

  // =========================================
  // PRINT REPORT
  // =========================================

  Future<bool> printReport({
    required CalculatorDefinition definition,
    required Map<String, String> inputs,
    required CalcResult result,
  }) async {
    final bytes = await buildPdf(
      definition: definition,
      inputs: inputs,
      result: result,
    );

    return Printing.layoutPdf(
      name: '${_fileName(definition)}.pdf',
      onLayout: (format) async => bytes,
    );
  }
}
