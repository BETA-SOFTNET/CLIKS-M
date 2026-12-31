
import 'dart:convert';
import 'dart:typed_data';

import 'package:file_saver/file_saver.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../../../l10n/app_localizations.dart';
import '../calculators/core/calculators_definition.dart';
import '../calculators/core/falc_l10n.dart';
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
  String _fieldValue(
    CalcField field,
    String rawValue, {
    AppLocalizations? l10n,
  }) {
    if (field.type != CalcFieldType.choice) {
      return rawValue;
    }

    final number = double.tryParse(rawValue);

    if (number == null) return rawValue;

    for (final option in field.options) {
      if (option.value == number) {
        return FalcL10n.text(l10n, option.label);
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
    AppLocalizations? l10n,
  }) {
    _validateResult(result);

    final rows = <List<String>>[
      [l10n?.falcCsvCalculator ?? 'Calculator', FalcL10n.text(l10n, definition.title)],
      [l10n?.falcCsvSection ?? 'Section', l10n?.falcCsvInputs ?? 'Inputs'],
    ];

    for (final field in definition.fields) {
      final raw = inputs[field.key] ?? field.initial ?? '';

      rows.add([
        FalcL10n.text(l10n, field.label),
        _fieldValue(field, raw, l10n: l10n),
      ]);
    }

    rows.add([l10n?.falcCsvSection ?? 'Section', l10n?.falcCsvResults ?? 'Results']);

    for (final value in result.values) {
      rows.add([
        FalcL10n.text(l10n, value.label),
        FalcL10n.formatValue(l10n, value),
      ]);
    }

    if (result.breakdown.isNotEmpty) {
      rows.add([l10n?.falcCsvSection ?? 'Section', l10n?.falcPdfBreakdown ?? 'Breakdown']);

      for (final item in result.breakdown) {
        rows.add([
          FalcL10n.text(l10n, item.label),
          FalcL10n.formatValue(l10n, item),
        ]);
      }
    }

    rows.add([l10n?.falcCsvExplanation ?? 'Explanation', FalcL10n.text(l10n, result.explanation)]);
    rows.add([l10n?.falcCsvAssumptions ?? 'Assumptions', FalcL10n.text(l10n, definition.assumptions)]);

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
    AppLocalizations? l10n,
  }) async {
    final bytes = buildCsv(
      definition: definition,
      inputs: inputs,
      result: result,
      l10n: l10n,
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

  Future<List<pw.Font>> _loadScriptFallbackFonts(String? localeName) {
    final code = (localeName ?? 'en')
        .trim()
        .toLowerCase()
        .split(RegExp(r'[-_]'))
        .first;

    switch (code) {
      case 'ta':
        return Future.wait([
          PdfGoogleFonts.notoSansTamilRegular(),
          PdfGoogleFonts.notoSansTamilBold(),
        ]);
      case 'hi':
      case 'mr':
        return Future.wait([
          PdfGoogleFonts.notoSansDevanagariRegular(),
          PdfGoogleFonts.notoSansDevanagariBold(),
        ]);
      case 'te':
        return Future.wait([
          PdfGoogleFonts.notoSansTeluguRegular(),
          PdfGoogleFonts.notoSansTeluguBold(),
        ]);
      case 'ml':
        return Future.wait([
          PdfGoogleFonts.notoSansMalayalamRegular(),
          PdfGoogleFonts.notoSansMalayalamBold(),
        ]);
      case 'kn':
        return Future.wait([
          PdfGoogleFonts.notoSansKannadaRegular(),
          PdfGoogleFonts.notoSansKannadaBold(),
        ]);
      case 'bn':
        return Future.wait([
          PdfGoogleFonts.notoSansBengaliRegular(),
          PdfGoogleFonts.notoSansBengaliBold(),
        ]);
      case 'gu':
        return Future.wait([
          PdfGoogleFonts.notoSansGujaratiRegular(),
          PdfGoogleFonts.notoSansGujaratiBold(),
        ]);
      case 'pa':
        return Future.wait([
          PdfGoogleFonts.notoSansGurmukhiRegular(),
          PdfGoogleFonts.notoSansGurmukhiBold(),
        ]);
      case 'or':
        return Future.wait([
          PdfGoogleFonts.notoSansOriyaRegular(),
          PdfGoogleFonts.notoSansOriyaBold(),
        ]);
      case 'ur':
        return Future.wait([
          PdfGoogleFonts.notoSansArabicRegular(),
          PdfGoogleFonts.notoSansArabicBold(),
        ]);
      default:
        return Future.value(const <pw.Font>[]);
    }
  }

  Future<pw.ThemeData> _loadPdfTheme(String? localeName) async {
    final results = await Future.wait([
      PdfGoogleFonts.notoSansRegular(),
      PdfGoogleFonts.notoSansBold(),
    ]);
    final fallbackFonts = await _loadScriptFallbackFonts(localeName);

    return pw.ThemeData.withFont(
      base: results[0],
      bold: results[1],
      fontFallback: fallbackFonts,
    );
  }

  // =========================================
  // GENERATE PDF
  // =========================================

  Future<Uint8List> buildPdf({
    required CalculatorDefinition definition,
    required Map<String, String> inputs,
    required CalcResult result,
    AppLocalizations? l10n,
  }) async {
    _validateResult(result);

    final theme = await _loadPdfTheme(l10n?.localeName);
    final pdf = pw.Document(version: PdfVersion.pdf_1_4, theme: theme);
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
          _pdfText(l10n?.falcPdfInput ?? 'Input'),
          _pdfText(FalcL10n.text(l10n, field.label)),
          _pdfText(_fieldValue(field, raw, l10n: l10n)),
        ];
      }),
      ...result.values.map(
        (value) => <String>[
          _pdfText(l10n?.falcPdfResult ?? 'Result'),
          _pdfText(FalcL10n.text(l10n, value.label)),
          _pdfText(FalcL10n.formatValue(l10n, value)),
        ],
      ),
      ...result.breakdown.map(
        (item) => <String>[
          _pdfText(l10n?.falcPdfBreakdown ?? 'Breakdown'),
          _pdfText(FalcL10n.text(l10n, item.label)),
          _pdfText(FalcL10n.formatValue(l10n, item)),
        ],
      ),
    ];

    if (definition.id == 'emi' ||
        definition.id == 'home_loan' ||
        definition.id == 'vehicle_loan') {
      try {
        final schedule = const EmiScheduleService().fromInputs(inputs);
        String fmt(double v) => FalcL10n.formatValue(l10n, CalcValue('', v));
        for (final row in schedule.rows) {
          tableRows.add(<String>[
            _pdfText(l10n?.falcPdfRepaymentSchedule ?? 'Repayment Schedule'),
            _pdfText(l10n?.falcMonthN(row.month) ?? 'Month ${row.month}'),
            _pdfText(
              l10n?.falcPdfScheduleRow(
                    fmt(row.emi),
                    fmt(row.principalPaid),
                    fmt(row.interestPaid),
                    fmt(row.remainingBalance),
                  ) ??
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
                _pdfText(
                  l10n?.falcPdfFooterGenerated(_formatDateDdMmYyyy(now)) ??
                      'Generated ${_formatDateDdMmYyyy(now)} | CLIKS Personal Finance',
                ),
                style: const pw.TextStyle(fontSize: 8.5, color: textMuted),
              ),
              pw.Text(
                _pdfText(
                  l10n?.falcPdfPageOf(
                        context.pageNumber,
                        context.pagesCount,
                      ) ??
                      'Page ${context.pageNumber} of ${context.pagesCount}',
                ),
                style: const pw.TextStyle(fontSize: 8.5, color: textMuted),
              ),
            ],
          ),
        ),
        build: (context) => [
          pw.Text(
            _pdfText(
              l10n?.falcPdfBrandHeading ??
                  'CLIKS Personal Finance - Financial Reports',
            ),
            style: pw.TextStyle(
              fontSize: 9.5,
              fontWeight: pw.FontWeight.bold,
              color: brandGreen,
            ),
          ),
          pw.SizedBox(height: 4),
          pw.Text(
            _pdfText(FalcL10n.text(l10n, definition.title)),
            style: pw.TextStyle(
              fontSize: 21,
              fontWeight: pw.FontWeight.bold,
              color: textDark,
            ),
          ),
          pw.SizedBox(height: 5),
          pw.Text(
            '${_pdfText(FalcL10n.text(l10n, definition.description))} | ${_pdfText(l10n?.falcPdfPeriodAllDates ?? 'Period: All Dates')}',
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
              _pdfText(l10n?.falcPdfReportDetailsUpper ?? 'REPORT DETAILS'),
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
                      _pdfText(l10n?.falcPdfSectionUpper ?? 'SECTION'),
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
                      _pdfText(l10n?.falcPdfMetricParamUpper ?? 'METRIC / PARAMETER'),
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
                        _pdfText(l10n?.falcPdfValueUpper ?? 'VALUE'),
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
    AppLocalizations? l10n,
  }) async {
    var bytes = await buildPdf(
      definition: definition,
      inputs: inputs,
      result: result,
      l10n: l10n,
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
    AppLocalizations? l10n,
  }) async {
    final bytes = await buildPdf(
      definition: definition,
      inputs: inputs,
      result: result,
      l10n: l10n,
    );

    return Printing.layoutPdf(
      name: '${_fileName(definition)}.pdf',
      onLayout: (format) async => bytes,
    );
  }
}
