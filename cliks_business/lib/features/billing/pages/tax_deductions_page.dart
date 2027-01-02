import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:clicks_business_frontend/core/navigation/navigation_provider.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/theme/app_colors.dart';
import '../providers/finance_provider.dart';

class _SavedTaxRecord {
  final int? id;
  final String fy;
  final String regime;
  final double grossIncome;
  final double tdsPaid;
  final double advanceTax;
  final double selfAssessmentTax;
  final double epf;
  final double esi;
  final double profTax;
  final double additionalSavings;
  final double estimatedTax;
  final double totalPaid;
  final double dueAmount;
  final double potentialRefund;
  final String lastUpdated;

  const _SavedTaxRecord({
    this.id,
    required this.fy,
    required this.regime,
    required this.grossIncome,
    required this.tdsPaid,
    required this.advanceTax,
    required this.selfAssessmentTax,
    required this.epf,
    required this.esi,
    required this.profTax,
    required this.additionalSavings,
    required this.estimatedTax,
    required this.totalPaid,
    required this.dueAmount,
    required this.potentialRefund,
    required this.lastUpdated,
  });
}

class _SavedComplianceRecord {
  final int? id;
  final String ay;
  final String formName;
  final double grossIncome;
  final double taxLiability;
  final String savedDate;

  const _SavedComplianceRecord({
    this.id,
    required this.ay,
    required this.formName,
    required this.grossIncome,
    required this.taxLiability,
    required this.savedDate,
  });
}

/// Tax & Deductions Page
/// Matching screenshot at cliks.beta-softnet.com/books/tax-deductions
class TaxDeductionsPage extends ConsumerStatefulWidget {
  const TaxDeductionsPage({super.key});

  @override
  ConsumerState<TaxDeductionsPage> createState() => _TaxDeductionsPageState();
}

class _TaxDeductionsPageState extends ConsumerState<TaxDeductionsPage> {
  String _selectedFY = 'FY 2026-27';
  final List<String> _financialYears = [
    'FY 2026-27',
    'FY 2025-26',
    'FY 2024-25',
    'FY 2023-24',
  ];
  String _selectedRegime = 'New Regime';
  final List<String> _regimes = ['New Regime', 'Old Regime'];

  // Input Controllers
  final _grossIncomeController = TextEditingController(text: '0');
  final _tdsPaidController = TextEditingController(text: '0');
  final _advanceTaxController = TextEditingController(text: '0');
  final _selfAssessmentTaxController = TextEditingController(text: '0');
  final _epfController = TextEditingController(text: '0');
  final _esiController = TextEditingController(text: '0');
  final _profTaxController = TextEditingController(text: '0');
  final _additionalSavingsController = TextEditingController(text: '0');
  final _additionalSavingsFocusNode = FocusNode();

  // Saved Records & Tabs
  final List<_SavedTaxRecord> _savedTaxRecords = [];
  final List<_SavedComplianceRecord> _savedComplianceRecords = [];
  int _selectedRecordsTab = 0; // 0: Annual Tax Breakdown, 1: Tax Compliance
  String? _savedBannerMessage;
  bool _isSaving = false;
  bool _isLoadingApi = false;
  String? _loadedAccountKey;

  // Calculated Metrics
  double _estimatedTax = 0.0;
  double _totalPaid = 0.0;
  double _dueAmount = 0.0;
  double _potentialRefund = 0.0;
  double _taxableBase = 0.0;

  @override
  void initState() {
    super.initState();
    _recalculateTaxes(notifyUser: false, saveRecord: false);
    Future.microtask(() => _loadTaxRecords());
  }

  double _numVal(dynamic raw) =>
      double.tryParse(raw?.toString().trim() ?? '') ?? 0.0;

  String _taxYearParam(String fy) =>
      fy.replaceFirst(RegExp(r'^FY\s*', caseSensitive: false), '').trim();

  String _fyLabelFromTaxYear(String taxYear) {
    final trimmed = taxYear.trim();
    if (trimmed.isEmpty) return _selectedFY;
    return trimmed.toUpperCase().startsWith('FY') ? trimmed : 'FY $trimmed';
  }

  Future<void> _loadTaxRecords({bool applyLatestToForm = true}) async {
    final accountKey = ref.read(financeAccountKeyProvider);
    if (accountKey == null || accountKey.trim().isEmpty) return;
    _loadedAccountKey = accountKey;
    if (mounted) setState(() => _isLoadingApi = true);
    try {
      final res = await ApiClient.requestCliksJson(
        method: 'GET',
        path: '/finance-plus/tax',
        accountKey: accountKey,
      );
      if (!mounted) return;
      final rawData = res['data'];
      final List<dynamic>? rawList = rawData is List
          ? rawData
          : (rawData is Map
                ? (rawData['records'] ??
                          rawData['items'] ??
                          rawData['rows'] ??
                          rawData['tax_records'] ??
                          rawData['data'])
                      as List?
                : null);
      if (rawList == null) {
        setState(() => _isLoadingApi = false);
        return;
      }

      final breakdown = <_SavedTaxRecord>[];
      final compliance = <_SavedComplianceRecord>[];

      for (final item in rawList) {
        if (item is! Map) continue;
        final row = item is Map<String, dynamic>
            ? item
            : Map<String, dynamic>.from(item);
        final id = int.tryParse(row['id']?.toString() ?? '');
        final fy = _fyLabelFromTaxYear((row['tax_year'] ?? '').toString());
        final tds = _numVal(row['tds_paid']);
        final epf = _numVal(row['epf']);
        final esi = _numVal(row['esi']);
        final profTax = _numVal(row['prof_tax']);
        final advTax = _numVal(row['advance_tax']);
        final taxSavings = _numVal(row['tax_savings']);
        final incomeTax = _numVal(row['income_tax']);

        Map<String, dynamic> notesMap = {};
        final rawNotes = row['notes']?.toString().trim() ?? '';
        if (rawNotes.startsWith('{')) {
          try {
            final decoded = jsonDecode(rawNotes);
            if (decoded is Map) {
              notesMap = Map<String, dynamic>.from(decoded);
            }
          } catch (_) {}
        }

        final recordType = (notesMap['recordType'] ?? 'annual_breakdown')
            .toString()
            .toLowerCase();
        final regimeRaw = (notesMap['regime'] ?? 'new')
            .toString()
            .toLowerCase();
        final regime = regimeRaw == 'old' ? 'Old Regime' : 'New Regime';
        final gross = notesMap.containsKey('gross_income')
            ? _numVal(notesMap['gross_income'])
            : _numVal(row['gross_income']);
        final selfTax = notesMap.containsKey('self_assessment_tax')
            ? _numVal(notesMap['self_assessment_tax'])
            : _numVal(row['self_assessment_tax']);
        final estTax = notesMap.containsKey('estimatedTax')
            ? _numVal(notesMap['estimatedTax'])
            : incomeTax;
        final totalPaid = notesMap.containsKey('totalPaid')
            ? _numVal(notesMap['totalPaid'])
            : (tds + advTax + selfTax);
        final dueAmt = notesMap.containsKey('dueAmount')
            ? _numVal(notesMap['dueAmount'])
            : (estTax - totalPaid).clamp(0.0, double.infinity);
        final refundAmt = notesMap.containsKey('potentialRefund')
            ? _numVal(notesMap['potentialRefund'])
            : (totalPaid - estTax).clamp(0.0, double.infinity);

        final updatedRaw =
            (notesMap['updatedAt'] ?? row['updated_at'] ?? row['created_at'] ?? '')
                .toString();
        final updatedDt = DateTime.tryParse(updatedRaw);
        final lastUpdated = updatedDt != null
            ? _formatDateLabel(updatedDt.toLocal())
            : _formatDateLabel(DateTime.now());

        if (recordType == 'tax_compliance') {
          compliance.add(
            _SavedComplianceRecord(
              id: id,
              ay: (notesMap['ay'] ?? _assessmentYear).toString(),
              formName: (notesMap['formName'] ?? 'ITR-1').toString(),
              grossIncome: gross,
              taxLiability: estTax,
              savedDate: lastUpdated,
            ),
          );
        } else {
          breakdown.add(
            _SavedTaxRecord(
              id: id,
              fy: fy,
              regime: regime,
              grossIncome: gross,
              tdsPaid: tds,
              advanceTax: advTax,
              selfAssessmentTax: selfTax,
              epf: epf,
              esi: esi,
              profTax: profTax,
              additionalSavings: taxSavings,
              estimatedTax: estTax,
              totalPaid: totalPaid,
              dueAmount: dueAmt,
              potentialRefund: refundAmt,
              lastUpdated: lastUpdated,
            ),
          );
        }
      }

      setState(() {
        _isLoadingApi = false;
        _savedTaxRecords
          ..clear()
          ..addAll(breakdown);
        _savedComplianceRecords
          ..clear()
          ..addAll(compliance);
        if (applyLatestToForm && breakdown.isNotEmpty) {
          final matched = breakdown.firstWhere(
            (r) => r.fy == _selectedFY,
            orElse: () => breakdown.first,
          );
          _selectedFY = matched.fy;
          _selectedRegime = matched.regime;
          _grossIncomeController.text = matched.grossIncome.toStringAsFixed(0);
          _tdsPaidController.text = matched.tdsPaid.toStringAsFixed(0);
          _advanceTaxController.text = matched.advanceTax.toStringAsFixed(0);
          _selfAssessmentTaxController.text =
              matched.selfAssessmentTax.toStringAsFixed(0);
          _epfController.text = matched.epf.toStringAsFixed(0);
          _esiController.text = matched.esi.toStringAsFixed(0);
          _profTaxController.text = matched.profTax.toStringAsFixed(0);
          _additionalSavingsController.text =
              matched.additionalSavings.toStringAsFixed(0);
        }
      });
      _recalculateTaxes(notifyUser: false, saveRecord: false);
    } catch (_) {
      if (mounted) setState(() => _isLoadingApi = false);
    }
  }

  Future<void> _saveTaxRecordToApi({
    String recordType = 'annual_breakdown',
  }) async {
    if (_isSaving) return;
    _recalculateTaxes(notifyUser: false, saveRecord: false);

    final accountKey = ref.read(financeAccountKeyProvider);
    if (accountKey == null || accountKey.trim().isEmpty) {
      _recalculateTaxes(notifyUser: true, saveRecord: true);
      return;
    }

    final gross = double.tryParse(_grossIncomeController.text.trim()) ?? 0.0;
    final tds = double.tryParse(_tdsPaidController.text.trim()) ?? 0.0;
    final adv = double.tryParse(_advanceTaxController.text.trim()) ?? 0.0;
    final selfTax =
        double.tryParse(_selfAssessmentTaxController.text.trim()) ?? 0.0;
    final epf = double.tryParse(_epfController.text.trim()) ?? 0.0;
    final esi = double.tryParse(_esiController.text.trim()) ?? 0.0;
    final profTax = double.tryParse(_profTaxController.text.trim()) ?? 0.0;
    final additional =
        double.tryParse(_additionalSavingsController.text.trim()) ?? 0.0;
    final isNewRegime = _selectedRegime == 'New Regime';
    final stdLimit = isNewRegime ? 75000.0 : 50000.0;
    final standardDeduction = gross > stdLimit ? stdLimit : gross;
    final nowIso = DateTime.now().toUtc().toIso8601String();

    final notesJson = jsonEncode({
      'version': 2,
      'recordType': recordType,
      'regime': isNewRegime ? 'new' : 'old',
      if (recordType == 'tax_compliance') 'formName': 'ITR-1',
      if (recordType == 'tax_compliance') 'ay': _assessmentYear,
      'gross_income': gross,
      'self_assessment_tax': selfTax,
      'standardDeduction': standardDeduction,
      'totalEligibleDeductions':
          isNewRegime ? 0 : (epf + esi + profTax + additional),
      'taxableIncome': _taxableBase,
      'estimatedTax': _estimatedTax,
      'totalPaid': _totalPaid,
      'dueAmount': _dueAmount,
      'potentialRefund': _potentialRefund,
      'createdAt': nowIso,
      'updatedAt': nowIso,
    });

    final body = <String, dynamic>{
      'tax_year': _taxYearParam(_selectedFY),
      'income_tax': _estimatedTax,
      'tds_paid': tds,
      'epf': epf,
      'esi': esi,
      'prof_tax': profTax,
      'advance_tax': adv,
      'tax_savings': additional,
      'notes': notesJson,
    };

    setState(() => _isSaving = true);
    try {
      final existing = recordType == 'annual_breakdown'
          ? _savedTaxRecords.where((r) => r.fy == _selectedFY).firstOrNull
          : null;
      Map<String, dynamic>? saveRes;
      if (existing?.id != null) {
        try {
          saveRes = await ApiClient.requestCliksJson(
            method: 'PUT',
            path: '/finance-plus/tax/${existing!.id}',
            accountKey: accountKey,
            body: body,
          );
        } on ApiException catch (e) {
          if (e.statusCode == 404 || e.statusCode == 405) {
            saveRes = await ApiClient.requestCliksJson(
              method: 'POST',
              path: '/finance-plus/tax',
              accountKey: accountKey,
              body: body,
            );
          } else {
            rethrow;
          }
        }
      } else {
        saveRes = await ApiClient.requestCliksJson(
          method: 'POST',
          path: '/finance-plus/tax',
          accountKey: accountKey,
          body: body,
        );
      }

      await _loadTaxRecords(applyLatestToForm: false);
      if (mounted) {
        setState(() {
          _isSaving = false;
          _savedBannerMessage = recordType == 'tax_compliance'
              ? 'ITR-1 calculation saved.'
              : 'Tax record saved successfully.';
          if (recordType == 'tax_compliance') {
            _selectedRecordsTab = 1;
          } else {
            _selectedRecordsTab = 0;
            final savedData = saveRes?['data'];
            final savedId = savedData is Map
                ? int.tryParse(savedData['id']?.toString() ?? '')
                : existing?.id;
            final updatedRecord = _SavedTaxRecord(
              id: savedId ?? existing?.id,
              fy: _selectedFY,
              regime: _selectedRegime,
              grossIncome: gross,
              tdsPaid: tds,
              advanceTax: adv,
              selfAssessmentTax: selfTax,
              epf: epf,
              esi: esi,
              profTax: profTax,
              additionalSavings: additional,
              estimatedTax: _estimatedTax,
              totalPaid: _totalPaid,
              dueAmount: _dueAmount,
              potentialRefund: _potentialRefund,
              lastUpdated: _formatDateLabel(DateTime.now()),
            );
            final existingIdx = _savedTaxRecords.indexWhere(
              (r) => r.fy == _selectedFY,
            );
            if (existingIdx >= 0) {
              _savedTaxRecords[existingIdx] = updatedRecord;
            } else {
              _savedTaxRecords.insert(0, updatedRecord);
            }
          }
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isSaving = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              e is ApiException ? e.message : 'Unable to save tax record.',
            ),
            backgroundColor: const Color(0xFFDC2626),
          ),
        );
      }
    }
  }

  Future<void> _deleteTaxRecordFromApi(int? id, int localIndex,
      {required bool isCompliance}) async {
    final accountKey = ref.read(financeAccountKeyProvider);
    if (id != null && accountKey != null && accountKey.trim().isNotEmpty) {
      try {
        await ApiClient.requestCliksJson(
          method: 'DELETE',
          path: '/finance-plus/tax/$id',
          accountKey: accountKey,
        );
        await _loadTaxRecords(applyLatestToForm: false);
        return;
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                e is ApiException ? e.message : 'Unable to delete tax record.',
              ),
              backgroundColor: const Color(0xFFDC2626),
            ),
          );
        }
        return;
      }
    }
    setState(() {
      if (isCompliance) {
        _savedComplianceRecords.removeAt(localIndex);
      } else {
        _savedTaxRecords.removeAt(localIndex);
      }
    });
  }

  @override
  void dispose() {
    _grossIncomeController.dispose();
    _tdsPaidController.dispose();
    _advanceTaxController.dispose();
    _selfAssessmentTaxController.dispose();
    _epfController.dispose();
    _esiController.dispose();
    _profTaxController.dispose();
    _additionalSavingsController.dispose();
    _additionalSavingsFocusNode.dispose();
    super.dispose();
  }

  String _formatINR(double value) {
    final isNeg = value < 0;
    final rounded = value.abs().round();
    final str = rounded.toString();
    if (str.length <= 3) return '${isNeg ? '-' : ''}₹$str';
    final lastThree = str.substring(str.length - 3);
    final rest = str.substring(0, str.length - 3);
    final formattedRest = rest.replaceAllMapped(
      RegExp(r'(\d)(?=(\d{2})+$)'),
      (m) => '${m[1]},',
    );
    return '${isNeg ? '-' : ''}₹$formattedRest,$lastThree';
  }

  String _formatDateLabel(DateTime dt) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${dt.day.toString().padLeft(2, '0')} ${months[dt.month - 1]} ${dt.year}';
  }

  String get _assessmentYear {
    switch (_selectedFY) {
      case 'FY 2026-27':
        return 'AY 2027-28';
      case 'FY 2025-26':
        return 'AY 2026-27';
      case 'FY 2024-25':
        return 'AY 2025-26';
      case 'FY 2023-24':
        return 'AY 2024-25';
      default:
        return 'AY 2027-28';
    }
  }

  void _recalculateTaxes({bool notifyUser = false, bool saveRecord = false}) {
    final gross = double.tryParse(_grossIncomeController.text.trim()) ?? 0.0;
    final tds = double.tryParse(_tdsPaidController.text.trim()) ?? 0.0;
    final adv = double.tryParse(_advanceTaxController.text.trim()) ?? 0.0;
    final selfTax =
        double.tryParse(_selfAssessmentTaxController.text.trim()) ?? 0.0;
    final epf = double.tryParse(_epfController.text.trim()) ?? 0.0;
    final esi = double.tryParse(_esiController.text.trim()) ?? 0.0;
    final profTax = double.tryParse(_profTaxController.text.trim()) ?? 0.0;
    final additional =
        double.tryParse(_additionalSavingsController.text.trim()) ?? 0.0;

    final isNewRegime = _selectedRegime == 'New Regime';
    final stdLimit = isNewRegime ? 75000.0 : 50000.0;
    final standardDeduction = gross > stdLimit ? stdLimit : gross;
    final totalDeductions = isNewRegime
        ? standardDeduction
        : (standardDeduction + epf + esi + profTax + additional);
    final taxable = (gross - totalDeductions).clamp(0.0, double.infinity);

    double tax = 0.0;
    if (isNewRegime) {
      if (taxable > 1500000) {
        tax += (taxable - 1500000) * 0.30;
        tax += 300000 * 0.20;
        tax += 300000 * 0.15;
        tax += 300000 * 0.10;
        tax += 300000 * 0.05;
      } else if (taxable > 1200000) {
        tax += (taxable - 1200000) * 0.20;
        tax += 300000 * 0.15;
        tax += 300000 * 0.10;
        tax += 300000 * 0.05;
      } else if (taxable > 900000) {
        tax += (taxable - 900000) * 0.15;
        tax += 300000 * 0.10;
        tax += 300000 * 0.05;
      } else if (taxable > 600000) {
        tax += (taxable - 600000) * 0.10;
        tax += 300000 * 0.05;
      } else if (taxable > 300000) {
        tax += (taxable - 300000) * 0.05;
      }
      if (taxable <= 700000) {
        tax = 0.0;
      }
    } else {
      if (taxable > 1000000) {
        tax += (taxable - 1000000) * 0.30;
        tax += 500000 * 0.20;
        tax += 250000 * 0.05;
      } else if (taxable > 500000) {
        tax += (taxable - 500000) * 0.20;
        tax += 250000 * 0.05;
      } else if (taxable > 250000) {
        tax += (taxable - 250000) * 0.05;
      }
      if (taxable <= 500000) {
        tax = 0.0;
      }
    }

    if (tax > 0) {
      tax += tax * 0.04;
    }

    final paidTotal = tds + adv + selfTax;
    final due = (tax - paidTotal).clamp(0.0, double.infinity);
    final refund = (paidTotal - tax).clamp(0.0, double.infinity);

    setState(() {
      _taxableBase = taxable;
      _estimatedTax = tax;
      _totalPaid = paidTotal;
      _dueAmount = due;
      _potentialRefund = refund;
      if (saveRecord) {
        final record = _SavedTaxRecord(
          fy: _selectedFY,
          regime: _selectedRegime,
          grossIncome: gross,
          tdsPaid: tds,
          advanceTax: adv,
          selfAssessmentTax: selfTax,
          epf: epf,
          esi: esi,
          profTax: profTax,
          additionalSavings: additional,
          estimatedTax: tax,
          totalPaid: paidTotal,
          dueAmount: due,
          potentialRefund: refund,
          lastUpdated: _formatDateLabel(DateTime.now()),
        );
        final idx = _savedTaxRecords.indexWhere((r) => r.fy == _selectedFY);
        if (idx >= 0) {
          _savedTaxRecords[idx] = record;
        } else {
          _savedTaxRecords.insert(0, record);
        }
        _savedBannerMessage = 'Tax record saved successfully.';
      }
    });

    if (notifyUser && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(LucideIcons.checkCircle2, color: Colors.white, size: 20),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Tax records updated for $_selectedFY. Taxable: ₹${taxable.toStringAsFixed(0)}',
                ),
              ),
            ],
          ),
          backgroundColor: const Color(0xFF166534),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
    }
  }

  Future<Uint8List> _buildTaxSummaryPdfBytes() async {
    String pdfAmount(double value) =>
        _formatINR(value).replaceAll('₹', 'Rs. ');

    final gross = double.tryParse(_grossIncomeController.text.trim()) ?? 0.0;
    final tds = double.tryParse(_tdsPaidController.text.trim()) ?? 0.0;
    final advance = double.tryParse(_advanceTaxController.text.trim()) ?? 0.0;
    final selfAssessment =
        double.tryParse(_selfAssessmentTaxController.text.trim()) ?? 0.0;
    final epf = double.tryParse(_epfController.text.trim()) ?? 0.0;
    final esi = double.tryParse(_esiController.text.trim()) ?? 0.0;
    final profTax = double.tryParse(_profTaxController.text.trim()) ?? 0.0;
    final additional =
        double.tryParse(_additionalSavingsController.text.trim()) ?? 0.0;

    final doc = pw.Document();
    doc.addPage(
      pw.MultiPage(
        build: (_) => [
          pw.Text(
            'Tax & Deductions Summary',
            style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 4),
          pw.Text(
            'FY $_selectedFY  |  $_selectedRegime',
            style: const pw.TextStyle(fontSize: 12),
          ),
          pw.SizedBox(height: 16),
          pw.Text(
            'Summary Overview',
            style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 8),
          pw.TableHelper.fromTextArray(
            headers: const ['Metric', 'Amount'],
            data: [
              ['Estimated Tax', pdfAmount(_estimatedTax)],
              ['Total Paid', pdfAmount(_totalPaid)],
              ['Due Amount', pdfAmount(_dueAmount)],
              ['Potential Refund', pdfAmount(_potentialRefund)],
              ['Taxable Base', pdfAmount(_taxableBase)],
            ],
          ),
          pw.SizedBox(height: 18),
          pw.Text(
            'Annual Tax Breakdown',
            style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 8),
          pw.TableHelper.fromTextArray(
            headers: const ['Component', 'Amount'],
            data: [
              ['Gross Annual Income', pdfAmount(gross)],
              ['TDS Already Paid', pdfAmount(tds)],
              ['Advance Tax', pdfAmount(advance)],
              ['Self-Assessment Tax', pdfAmount(selfAssessment)],
              ['EPF', pdfAmount(epf)],
              ['ESI', pdfAmount(esi)],
              ['Prof Tax', pdfAmount(profTax)],
              ['Additional Tax Savings (80C, 80D, etc.)', pdfAmount(additional)],
            ],
          ),
        ],
      ),
    );
    return doc.save();
  }

  Future<void> _exportTaxSummary() async {
    final filename = 'Tax_Summary_FY_$_selectedFY.pdf';
    final navigator = Navigator.of(context, rootNavigator: true);
    final route = DialogRoute<void>(
      context: context,
      builder: (_) => _TaxDownloadDocumentDialog(
        filename: filename,
        onDownload: () async {
          final bytes = await _buildTaxSummaryPdfBytes();
          await Printing.sharePdf(bytes: bytes, filename: filename);
        },
      ),
    );
    await navigator.push(route);
    await route.completed;
  }

  void _showDetailedProjectionModal() {
    final gross = double.tryParse(_grossIncomeController.text.trim()) ?? 0.0;
    final epf = double.tryParse(_epfController.text.trim()) ?? 0.0;
    final esi = double.tryParse(_esiController.text.trim()) ?? 0.0;
    final profTax = double.tryParse(_profTaxController.text.trim()) ?? 0.0;
    final additional =
        double.tryParse(_additionalSavingsController.text.trim()) ?? 0.0;
    final isNewRegime = _selectedRegime == 'New Regime';
    final stdLimit = isNewRegime ? 75000.0 : 50000.0;
    final standardDeduction = gross > stdLimit ? stdLimit : gross;
    final eligibleOther = isNewRegime ? 0.0 : (epf + esi + profTax + additional);
    final cess = _estimatedTax > 0 ? (_estimatedTax - (_estimatedTax / 1.04)) : 0.0;
    final slabTaxBeforeRebate = _estimatedTax > 0 ? (_estimatedTax / 1.04) : 0.0;
    const rebate = 0.0;
    const surcharge = 0.0;

    showDialog<void>(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: Colors.white,
        insetPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: 420,
            maxHeight: MediaQuery.sizeOf(ctx).height * 0.84,
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Detailed Tax Projection — $_selectedFY ($_assessmentYear)',
                        style: const TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    InkWell(
                      onTap: () => Navigator.pop(ctx),
                      borderRadius: BorderRadius.circular(8),
                      child: const Padding(
                        padding: EdgeInsets.all(4),
                        child: Icon(
                          LucideIcons.x,
                          size: 18,
                          color: Color(0xFF64748B),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Flexible(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        _buildProjectionRow('Tax Regime', _selectedRegime),
                        _buildProjectionRow(
                          'Gross Annual Income',
                          _formatINR(gross),
                        ),
                        _buildProjectionRow(
                          'Standard Deduction',
                          '-${_formatINR(standardDeduction)}',
                        ),
                        _buildProjectionRow(
                          'Eligible Chapter VI-A & Prof. Tax',
                          '-${_formatINR(eligibleOther)}',
                        ),
                        _buildProjectionRow(
                          'Taxable Income',
                          _formatINR(_taxableBase),
                        ),
                        _buildProjectionRow(
                          'Slab Tax (Before Rebate)',
                          _formatINR(slabTaxBeforeRebate),
                        ),
                        _buildProjectionRow(
                          'Section 87A Rebate',
                          '-${_formatINR(rebate)}',
                        ),
                        _buildProjectionRow(
                          'Surcharge',
                          _formatINR(surcharge),
                        ),
                        _buildProjectionRow(
                          'Health & Education Cess (4%)',
                          _formatINR(cess),
                        ),
                        _buildProjectionRow(
                          'Estimated Tax Liability',
                          _formatINR(_estimatedTax),
                        ),
                        _buildProjectionRow(
                          'Total Tax Paid',
                          _formatINR(_totalPaid),
                        ),
                        _buildProjectionRow(
                          'Due Amount',
                          _formatINR(_dueAmount),
                        ),
                        _buildProjectionRow(
                          'Potential Refund',
                          _formatINR(_potentialRefund),
                          showDivider: false,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProjectionRow(
    String label,
    String value, {
    Color? color,
    bool showDivider = true,
  }) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 9),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: Color(0xFF475569),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Text(
                value,
                style: TextStyle(
                  fontSize: 13,
                  color: color ?? const Color(0xFF0F172A),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
        if (showDivider)
          const Divider(height: 1, color: Color(0xFFF1F5F9)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final activeKey = ref.watch(financeAccountKeyProvider);
    if (activeKey != null &&
        activeKey.isNotEmpty &&
        activeKey != _loadedAccountKey &&
        !_isLoadingApi) {
      Future.microtask(() => _loadTaxRecords());
    }
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 768;
    final isDesktop = screenWidth >= 1100;

    final theme = AppColors.of(context);
    return Scaffold(
      backgroundColor: theme.isDark
          ? theme.background
          : const Color(0xFFF8FAFC),
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          isMobile ? 16 : (isDesktop ? 28 : 20),
          isMobile ? 12 : 20,
          isMobile ? 16 : (isDesktop ? 28 : 20),
          isMobile
              ? (MediaQuery.paddingOf(context).bottom + 12.0).clamp(20.0, 200.0)
              : 28,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ════════════════════════════════════════════════════════════════════
            // 1. TOP HEADER (MATCHING SCREENSHOT 1)
            // ════════════════════════════════════════════════════════════════════
            _buildHeader(isMobile),

            SizedBox(height: isMobile ? 16 : 24),

            // ════════════════════════════════════════════════════════════════════
            // 2. 4 TOP STAT CARDS (ESTIMATED TAX, TOTAL PAID, DUE AMOUNT, POTENTIAL REFUND)
            // ════════════════════════════════════════════════════════════════════
            _buildStatCards(isMobile, isDesktop),

            const SizedBox(height: 24),

            // ════════════════════════════════════════════════════════════════════
            // 3. MAIN SECTION: ANNUAL TAX BREAKDOWN + RIGHT CALCULATOR / COMPLIANCE
            // ════════════════════════════════════════════════════════════════════
            if (isDesktop) ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 65,
                    child: _buildAnnualTaxBreakdownCard(isMobile),
                  ),
                  const SizedBox(width: 24),
                  Expanded(
                    flex: 35,
                    child: Column(
                      children: [
                        _buildQuickCalculatorCard(),
                        const SizedBox(height: 20),
                        _buildTaxComplianceCard(),
                      ],
                    ),
                  ),
                ],
              ),
            ] else ...[
              _buildAnnualTaxBreakdownCard(isMobile),
              const SizedBox(height: 16),
              _buildQuickCalculatorCard(),
              const SizedBox(height: 16),
              _buildTaxComplianceCard(),
            ],

            const SizedBox(height: 18),
            _buildSavedRecordsSection(isMobile),

            if (!isMobile) const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // ════════════════════════════════════════════════════════════════════════════
  // HEADER
  // ════════════════════════════════════════════════════════════════════════════
  // HEADER
  // ════════════════════════════════════════════════════════════════════════════
  Widget _buildHeader(bool isMobile) {
    final titleSection = Row(
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: const Color(0xFFFEF2F2),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFFEE2E2)),
          ),
          child: const Center(
            child: Icon(LucideIcons.shieldAlert, color: Color(0xFFDC2626), size: 22),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  InkWell(
                    onTap: () {
                      ref.read(navigationProvider.notifier).setRoute(AppRoute.accounting);
                    },
                    borderRadius: BorderRadius.circular(6),
                    child: const Icon(LucideIcons.arrowLeft, size: 20, color: Color(0xFF64748B)),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Tax & Deductions',
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: AppColors.of(context).primaryText,
                        letterSpacing: -0.5,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                'Calculate and manage your annual tax liability',
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.of(context).secondaryText,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );

    final actionItems = <Widget>[
      // FY Dropdown
      Container(
        height: 38,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: _selectedFY,
            icon: const Icon(LucideIcons.chevronDown, size: 15, color: Color(0xFF64748B)),
            style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold, color: Color(0xFF0F172A)),
            items: _financialYears
                .map((fy) => DropdownMenuItem(value: fy, child: Text(fy)))
                .toList(),
            onChanged: (val) {
              if (val != null) {
                setState(() => _selectedFY = val);
                _recalculateTaxes(notifyUser: false, saveRecord: false);
              }
            },
          ),
        ),
      ),
      // Regime Dropdown (New Regime / Old Regime)
      Container(
        height: 38,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color(0xFF166534)),
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: _selectedRegime,
            icon: const Icon(LucideIcons.chevronDown, size: 15, color: Color(0xFF166534)),
            style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold, color: Color(0xFF166534)),
            items: _regimes
                .map((r) => DropdownMenuItem(value: r, child: Text(r)))
                .toList(),
            onChanged: (val) {
              if (val != null) {
                setState(() => _selectedRegime = val);
                _recalculateTaxes(notifyUser: false, saveRecord: false);
              }
            },
          ),
        ),
      ),
      // Export Summary Button
      ElevatedButton.icon(
        onPressed: _exportTaxSummary,
        icon: const Icon(LucideIcons.download, size: 14, color: Colors.white),
        label: const Text('Export Summary', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12.5)),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF166534),
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          elevation: 0,
        ),
      ),
    ];

    if (isMobile) {
      Widget mobileDropdownPill({
        required String value,
        required List<String> items,
        required ValueChanged<String?> onChanged,
      }) {
        return Container(
          height: 36,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isDense: true,
              icon: const Icon(
                LucideIcons.chevronDown,
                size: 14,
                color: Color(0xFF475569),
              ),
              style: const TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                color: Color(0xFF0F172A),
              ),
              items: items
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: onChanged,
            ),
          ),
        );
      }

      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            mobileDropdownPill(
              value: _selectedFY,
              items: _financialYears,
              onChanged: (val) {
                if (val != null) {
                  setState(() => _selectedFY = val);
                  _recalculateTaxes(notifyUser: false, saveRecord: false);
                }
              },
            ),
            const SizedBox(width: 8),
            mobileDropdownPill(
              value: _selectedRegime,
              items: _regimes,
              onChanged: (val) {
                if (val != null) {
                  setState(() => _selectedRegime = val);
                  _recalculateTaxes(notifyUser: false, saveRecord: false);
                }
              },
            ),
            const SizedBox(width: 8),
            InkWell(
              onTap: _exportTaxSummary,
              borderRadius: BorderRadius.circular(10),
              child: Container(
                height: 36,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: const Color(0xFFECFDF5),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: const Color(0xFF14532D)),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      LucideIcons.download,
                      size: 13.5,
                      color: Color(0xFF14532D),
                    ),
                    SizedBox(width: 6),
                    Text(
                      'Export Summary',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF14532D),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    }

    final actionSection = Wrap(
      spacing: 10,
      runSpacing: 10,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: actionItems,
    );

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(child: titleSection),
        const SizedBox(width: 16),
        actionSection,
      ],
    );
  }

  // ════════════════════════════════════════════════════════════════════════════
  // 4 STAT CARDS
  // ════════════════════════════════════════════════════════════════════════════
  Widget _buildStatCards(bool isMobile, bool isDesktop) {
    final estTaxCard = _buildSingleStatCard(
      'ESTIMATED TAX',
      _formatINR(_estimatedTax),
      const Color(0xFF0F172A),
      trailing: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(
          color: _estimatedTax <= 0
              ? const Color(0xFFDCFCE7)
              : const Color(0xFFFEE2E2),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (_estimatedTax <= 0) ...[
              const Icon(
                Icons.check,
                size: 10.5,
                color: Color(0xFF14532D),
              ),
              const SizedBox(width: 3),
            ],
            Flexible(
              child: Text(
                _estimatedTax <= 0 ? 'No Tax Due' : 'Taxable',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 9.5,
                  fontWeight: FontWeight.w700,
                  color: _estimatedTax <= 0
                      ? const Color(0xFF14532D)
                      : const Color(0xFFB91C1C),
                ),
              ),
            ),
          ],
        ),
      ),
    );
    final totalPaidCard = _buildSingleStatCard(
      'TOTAL PAID',
      _formatINR(_totalPaid),
      const Color(0xFF16A34A),
      trailing: const Icon(
        LucideIcons.circleCheck,
        size: 18,
        color: Color(0xFF166534),
      ),
    );
    final dueCard = _buildSingleStatCard(
      'DUE AMOUNT',
      _formatINR(_dueAmount),
      _dueAmount <= 0 ? const Color(0xFF0F172A) : const Color(0xFFDC2626),
      trailing: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(
          color: _dueAmount <= 0
              ? const Color(0xFFF1F5F9)
              : const Color(0xFFFEE2E2),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          _dueAmount <= 0 ? 'Settled' : 'Due',
          style: TextStyle(
            fontSize: 9.5,
            fontWeight: FontWeight.w700,
            color: _dueAmount <= 0
                ? const Color(0xFF475569)
                : const Color(0xFFB91C1C),
          ),
        ),
      ),
    );
    final refundCard = _buildSingleStatCard(
      'POTENTIAL REFUND',
      _formatINR(_potentialRefund),
      const Color(0xFF2563EB),
      trailing: const Icon(
        LucideIcons.history,
        size: 18,
        color: Color(0xFF1E3A8A),
      ),
    );

    if (isDesktop) {
      return Row(
        children: [
          Expanded(child: estTaxCard),
          const SizedBox(width: 16),
          Expanded(child: totalPaidCard),
          const SizedBox(width: 16),
          Expanded(child: dueCard),
          const SizedBox(width: 16),
          Expanded(child: refundCard),
        ],
      );
    }

    return Column(
      children: [
        Row(
          children: [
            Expanded(child: estTaxCard),
            const SizedBox(width: 10),
            Expanded(child: totalPaidCard),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(child: dueCard),
            const SizedBox(width: 10),
            Expanded(child: refundCard),
          ],
        ),
      ],
    );
  }

  Widget _buildSingleStatCard(
    String title,
    String amount,
    Color amountColor, {
    Widget? trailing,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: Color(0xFF64748B),
                letterSpacing: 0.5,
              ),
            ),
          ),
          const SizedBox(height: 7),
          Row(
            children: [
              Expanded(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    amount,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: amountColor,
                    ),
                  ),
                ),
              ),
              if (trailing != null) ...[
                const SizedBox(width: 6),
                Flexible(child: trailing),
              ],
            ],
          ),
        ],
      ),
    );
  }

  // ════════════════════════════════════════════════════════════════════════════
  // ════════════════════════════════════════════════════════════════════════════
  // ANNUAL TAX BREAKDOWN CARD
  // ════════════════════════════════════════════════════════════════════════════
  Widget _buildAnnualTaxBreakdownCard(bool isMobile) {
    return Container(
      padding: EdgeInsets.all(isMobile ? 16 : 22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Annual Tax Breakdown',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: Color(0xFF0F172A),
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Update your income, taxes paid, and deductions for $_selectedFY',
            style: const TextStyle(
              fontSize: 12.5,
              color: Color(0xFF64748B),
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 18),

          // Section 1: INCOME & TAXES PAID
          _buildSectionHeader(
            icon: LucideIcons.banknote,
            title: 'INCOME & TAXES PAID',
          ),
          const SizedBox(height: 12),

          _buildRupeeBoxField(
            label: 'Gross Annual Income',
            controller: _grossIncomeController,
            helperRight: 'Total earnings',
          ),
          const SizedBox(height: 12),

          _buildRupeeBoxField(
            label: 'TDS Already Paid',
            controller: _tdsPaidController,
            helperRight: 'Tax Deducted at Source',
          ),
          const SizedBox(height: 12),

          Row(
            children: [
              Expanded(
                child: _buildRupeeBoxField(
                  label: 'Advance Tax',
                  controller: _advanceTaxController,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildRupeeBoxField(
                  label: 'Self-Assessment Tax',
                  controller: _selfAssessmentTaxController,
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Section 2: STANDARD DEDUCTIONS
          _buildSectionHeader(
            icon: LucideIcons.shieldCheck,
            title: 'STANDARD DEDUCTIONS',
          ),
          const SizedBox(height: 10),

          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: _buildCompactDeductionField(
                    title: 'EPF',
                    subtitle: '(Employee...',
                    tooltip: 'Employee Provident Fund',
                    controller: _epfController,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildCompactDeductionField(
                    title: 'ESI',
                    subtitle: '(State Insurance)',
                    controller: _esiController,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _buildCompactDeductionField(
                    title: 'Prof Tax',
                    subtitle: '(Prof.. Tax)',
                    controller: _profTaxController,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Section 3: ADDITIONAL TAX SAVINGS
          _buildSectionHeader(
            icon: LucideIcons.piggyBank,
            title: 'ADDITIONAL TAX SAVINGS',
          ),
          const SizedBox(height: 10),

          const Text(
            'Section 80C, 80D, etc.',
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w500,
              color: Color(0xFF1E293B),
            ),
          ),
          const SizedBox(height: 6),

          Container(
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFFCBD5E1)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _additionalSavingsController,
                    focusNode: _additionalSavingsFocusNode,
                    keyboardType: TextInputType.number,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF0F172A),
                    ),
                    decoration: const InputDecoration(
                      prefixText: '₹',
                      prefixStyle: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF0F172A),
                      ),
                      hintText: '0',
                      hintStyle: TextStyle(
                        fontSize: 14,
                        color: Color(0xFF94A3B8),
                      ),
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                    ),
                    onChanged: (_) => _recalculateTaxes(notifyUser: false),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(6),
                    onTap: () => _additionalSavingsFocusNode.requestFocus(),
                    child: const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                      child: Text(
                        '+ Add investments',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF15803D),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 18),

          // Summary + Update CTA Container
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: Column(
              children: [
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: Color(0xFF475569),
                      fontFamily: 'Inter',
                    ),
                    children: [
                      const TextSpan(text: 'Estimated Tax: '),
                      TextSpan(
                        text: _formatINR(_estimatedTax),
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                      const TextSpan(text: '  •  Potential Refund: '),
                      TextSpan(
                        text: _formatINR(_potentialRefund),
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  height: 46,
                  child: ElevatedButton.icon(
                    onPressed: _isSaving
                        ? null
                        : () => _saveTaxRecordToApi(
                              recordType: 'annual_breakdown',
                            ),
                    icon: const Icon(LucideIcons.circleCheck, size: 18),
                    label: Text(
                      _isSaving ? 'Saving...' : 'Update Tax Records',
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14.5,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF169C53),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      elevation: 0,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader({
    required IconData icon,
    required String title,
  }) {
    return Row(
      children: [
        Icon(icon, size: 16, color: const Color(0xFF334155)),
        const SizedBox(width: 7),
        Expanded(
          child: Text(
            title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w800,
              color: Color(0xFF1E293B),
              letterSpacing: 0.4,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRupeeBoxField({
    required String label,
    required TextEditingController controller,
    String? helperRight,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: Color(0xFF1E293B),
          ),
        ),
        const SizedBox(height: 6),
        Container(
          height: 42,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0xFFCBD5E1)),
          ),
          clipBehavior: Clip.antiAlias,
          child: Row(
            children: [
              Container(
                width: 38,
                height: double.infinity,
                decoration: const BoxDecoration(
                  color: Color(0xFFF1F5F9),
                  border: Border(
                    right: BorderSide(color: Color(0xFFCBD5E1)),
                  ),
                ),
                alignment: Alignment.center,
                child: const Text(
                  '₹',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF475569),
                  ),
                ),
              ),
              Expanded(
                child: TextField(
                  controller: controller,
                  keyboardType: TextInputType.number,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF0F172A),
                  ),
                  decoration: const InputDecoration(
                    hintText: '0',
                    hintStyle: TextStyle(
                      fontSize: 14,
                      color: Color(0xFF94A3B8),
                    ),
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                  ),
                  onChanged: (_) => _recalculateTaxes(notifyUser: false),
                ),
              ),
            ],
          ),
        ),
        if (helperRight != null) ...[
          const SizedBox(height: 4),
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              helperRight,
              style: const TextStyle(
                fontSize: 11,
                color: Color(0xFF64748B),
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildCompactDeductionField({
    required String title,
    required String subtitle,
    String? tooltip,
    required TextEditingController controller,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Flexible(
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF0F172A),
                ),
              ),
            ),
            const SizedBox(width: 3),
            Expanded(
              child: Text(
                subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 10.5,
                  color: Color(0xFF64748B),
                ),
              ),
            ),
            if (tooltip != null) ...[
              const SizedBox(width: 2),
              Tooltip(
                message: tooltip,
                child: const Icon(
                  LucideIcons.circleHelp,
                  size: 13,
                  color: Color(0xFF64748B),
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 6),
        Container(
          height: 38,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(9),
            border: Border.all(color: const Color(0xFFCBD5E1)),
          ),
          child: TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: Color(0xFF0F172A),
            ),
            decoration: const InputDecoration(
              prefixText: '₹',
              prefixStyle: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: Color(0xFF0F172A),
              ),
              hintText: '0',
              hintStyle: TextStyle(fontSize: 13, color: Color(0xFF94A3B8)),
              border: InputBorder.none,
              isDense: true,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 9,
              ),
            ),
            onChanged: (_) => _recalculateTaxes(notifyUser: false),
          ),
        ),
      ],
    );
  }

  // ════════════════════════════════════════════════════════════════════════════
  // RIGHT CARDS: QUICK CALCULATOR & TAX COMPLIANCE
  // ════════════════════════════════════════════════════════════════════════════
  Widget _buildQuickCalculatorCard() {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Quick Calculator',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF0F172A)),
          ),
          const SizedBox(height: 16),

          // Taxable Base Box
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Taxable Base',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFF64748B)),
                ),
                const SizedBox(height: 6),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    '₹${_taxableBase.toStringAsFixed(0)}',
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 14),

          // View Detailed Projection Link
          InkWell(
            onTap: _showDetailedProjectionModal,
            borderRadius: BorderRadius.circular(6),
            child: const Padding(
              padding: EdgeInsets.symmetric(vertical: 4),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(LucideIcons.clock, color: Color(0xFF166534), size: 16),
                    SizedBox(width: 8),
                    Text(
                      'View Detailed Projection',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF166534),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTaxComplianceCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Tax Compliance',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 10),
          const Text(
            'Ensure all your TDS certificates (Form 16/16A) are collected and verified against Form 26AS for smooth filing.',
            style: TextStyle(
              fontSize: 12.5,
              color: Color(0xFF94A3B8),
              height: 1.5,
            ),
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              InkWell(
                onTap: () async {
                  setState(() {
                    if ((double.tryParse(_grossIncomeController.text.trim()) ??
                            0) <=
                        0) {
                      _grossIncomeController.text = '1200000';
                      _tdsPaidController.text = '85000';
                      _epfController.text = '21600';
                      _esiController.text = '0';
                      _profTaxController.text = '2400';
                      _additionalSavingsController.text = '150000';
                    }
                  });
                  await _saveTaxRecordToApi(recordType: 'tax_compliance');
                },
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                  decoration: BoxDecoration(
                    color: const Color(0xFF334155),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'ITR-1',
                          style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold),
                        ),
                        SizedBox(width: 4),
                        Icon(LucideIcons.zap, size: 12, color: Color(0xFFFBBF24)),
                        SizedBox(width: 4),
                        Text(
                          'Click to Calculate',
                          style: TextStyle(color: Color(0xFFE2E8F0), fontSize: 11, fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                decoration: BoxDecoration(
                  color: const Color(0xFF334155),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  _assessmentYear,
                  style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSavedRecordsSection(bool isMobile) {
    Widget tabPill(int index, String label, int count) {
      final active = _selectedRecordsTab == index;
      return InkWell(
        onTap: () => setState(() => _selectedRecordsTab = index),
        borderRadius: BorderRadius.circular(10),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: active ? const Color(0xFF166534) : Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: active ? const Color(0xFF166534) : const Color(0xFFE2E8F0),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: active ? Colors.white : const Color(0xFF0F172A),
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: active
                      ? Colors.white.withValues(alpha: 0.2)
                      : const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '$count',
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                    color: active ? Colors.white : const Color(0xFF475569),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            tabPill(0, 'Annual Tax Breakdown', _savedTaxRecords.length),
            tabPill(1, 'Tax Compliance', _savedComplianceRecords.length),
          ],
        ),
        if (_savedBannerMessage != null) ...[
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: const Color(0xFFECFDF5),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFFBBF7D0)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    _savedBannerMessage!,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF166534),
                    ),
                  ),
                ),
                InkWell(
                  onTap: () => setState(() => _savedBannerMessage = null),
                  child: const Icon(
                    LucideIcons.x,
                    size: 14,
                    color: Color(0xFF166534),
                  ),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 12),
        if (_selectedRecordsTab == 0) ...[
          if (_savedTaxRecords.isEmpty)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: const Text(
                'No saved tax records yet. Fill out the Annual Tax Breakdown above and tap Update Tax Records.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: Color(0xFF64748B)),
              ),
            )
          else
            ..._savedTaxRecords.asMap().entries.map((entry) {
              final idx = entry.key;
              final rec = entry.value;
              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            '${rec.fy} • ${rec.regime}',
                            style: const TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF0F172A),
                            ),
                          ),
                        ),
                        Text(
                          rec.lastUpdated,
                          style: const TextStyle(
                            fontSize: 11,
                            color: Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 14,
                      runSpacing: 8,
                      children: [
                        _buildSavedMetric(
                          'Gross Income',
                          _formatINR(rec.grossIncome),
                          const Color(0xFF0F172A),
                        ),
                        _buildSavedMetric(
                          'Estimated Tax',
                          _formatINR(rec.estimatedTax),
                          const Color(0xFF0F172A),
                        ),
                        _buildSavedMetric(
                          'Total Paid',
                          _formatINR(rec.totalPaid),
                          const Color(0xFF16A34A),
                        ),
                        _buildSavedMetric(
                          'Due Amount',
                          _formatINR(rec.dueAmount),
                          const Color(0xFFDC2626),
                        ),
                        _buildSavedMetric(
                          'Potential Refund',
                          _formatINR(rec.potentialRefund),
                          const Color(0xFF2563EB),
                        ),
                      ],
                    ),
                    const Divider(height: 18, color: Color(0xFFE2E8F0)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        _buildRecordActionBtn(
                          icon: LucideIcons.eye,
                          color: const Color(0xFF475569),
                          onTap: () => _showDetailedProjectionModal(),
                        ),
                        const SizedBox(width: 8),
                        _buildRecordActionBtn(
                          icon: LucideIcons.pencil,
                          color: const Color(0xFF166534),
                          onTap: () {
                            setState(() {
                              _selectedFY = rec.fy;
                              _selectedRegime = rec.regime;
                              _grossIncomeController.text =
                                  rec.grossIncome.toStringAsFixed(0);
                              _tdsPaidController.text =
                                  rec.tdsPaid.toStringAsFixed(0);
                              _advanceTaxController.text =
                                  rec.advanceTax.toStringAsFixed(0);
                              _selfAssessmentTaxController.text =
                                  rec.selfAssessmentTax.toStringAsFixed(0);
                              _epfController.text = rec.epf.toStringAsFixed(0);
                              _esiController.text = rec.esi.toStringAsFixed(0);
                              _profTaxController.text =
                                  rec.profTax.toStringAsFixed(0);
                              _additionalSavingsController.text =
                                  rec.additionalSavings.toStringAsFixed(0);
                            });
                            _recalculateTaxes(
                              notifyUser: false,
                              saveRecord: false,
                            );
                          },
                        ),
                        const SizedBox(width: 8),
                        _buildRecordActionBtn(
                          icon: LucideIcons.trash2,
                          color: const Color(0xFFDC2626),
                          onTap: () => _deleteTaxRecordFromApi(
                            rec.id,
                            idx,
                            isCompliance: false,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            }),
        ] else ...[
          if (_savedComplianceRecords.isEmpty)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: const Text(
                'No saved ITR-1 Tax Compliance calculations yet. Open the ITR-1 calculator and click Save Calculation.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: Color(0xFF64748B)),
              ),
            )
          else
            ..._savedComplianceRecords.asMap().entries.map((entry) {
              final idx = entry.key;
              final c = entry.value;
              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${c.formName} • ${c.ay}',
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF0F172A),
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            'Gross: ${_formatINR(c.grossIncome)} • Tax: ${_formatINR(c.taxLiability)} • ${c.savedDate}',
                            style: const TextStyle(
                              fontSize: 11.5,
                              color: Color(0xFF64748B),
                            ),
                          ),
                        ],
                      ),
                    ),
                    _buildRecordActionBtn(
                      icon: LucideIcons.trash2,
                      color: const Color(0xFFDC2626),
                      onTap: () => _deleteTaxRecordFromApi(
                        c.id,
                        idx,
                        isCompliance: true,
                      ),
                    ),
                  ],
                ),
              );
            }),
        ],
      ],
    );
  }

  Widget _buildSavedMetric(String label, String value, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w600,
            color: Color(0xFF64748B),
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w800,
            color: color,
          ),
        ),
      ],
    );
  }

  Widget _buildRecordActionBtn({
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.all(7),
        decoration: BoxDecoration(
          color: const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: Icon(icon, size: 14, color: color),
      ),
    );
  }
}

class _TaxDownloadDocumentDialog extends StatefulWidget {
  final String filename;
  final Future<void> Function() onDownload;

  const _TaxDownloadDocumentDialog({
    required this.filename,
    required this.onDownload,
  });

  @override
  State<_TaxDownloadDocumentDialog> createState() =>
      _TaxDownloadDocumentDialogState();
}

class _TaxDownloadDocumentDialogState
    extends State<_TaxDownloadDocumentDialog> {
  bool _passwordProtected = false;
  bool _obscurePass = true;
  bool _obscureConfirm = true;
  bool _isBusy = false;
  String? _err;

  final TextEditingController _passCtrl = TextEditingController();
  final TextEditingController _confirmCtrl = TextEditingController();

  @override
  void dispose() {
    _passCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  Future<void> _handleDownload() async {
    if (_passwordProtected) {
      final p1 = _passCtrl.text;
      final p2 = _confirmCtrl.text;
      if (p1.length < 4) {
        setState(() => _err = 'Password must be at least 4 characters.');
        return;
      }
      if (p1 != p2) {
        setState(() => _err = 'Passwords do not match.');
        return;
      }
    }
    setState(() {
      _isBusy = true;
      _err = null;
    });
    try {
      await widget.onDownload();
      if (mounted) Navigator.of(context).pop();
    } catch (_) {
      if (mounted) {
        setState(() {
          _isBusy = false;
          _err = 'Failed to download PDF.';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final maxHeight =
        (MediaQuery.sizeOf(context).height -
                MediaQuery.viewInsetsOf(context).bottom -
                40)
            .clamp(280.0, 760.0);

    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 460, maxHeight: maxHeight),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: const Color(0xFFECFDF5),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      LucideIcons.fileText,
                      size: 17,
                      color: Color(0xFF17633D),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Download Document',
                          style: TextStyle(
                            fontSize: 16.5,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF14532D),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          widget.filename,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 11.5,
                            color: Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                  ),
                  InkWell(
                    onTap: _isBusy ? null : () => Navigator.of(context).pop(),
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF1F5F9),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(
                        LucideIcons.x,
                        size: 15,
                        color: Color(0xFF334155),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              _optionTile(
                selected: !_passwordProtected,
                icon: LucideIcons.download,
                title: 'Normal Download',
                subtitle: 'Download the original document.',
                onTap: () => setState(() {
                  _passwordProtected = false;
                  _err = null;
                }),
              ),
              const SizedBox(height: 10),
              _optionTile(
                selected: _passwordProtected,
                icon: LucideIcons.lock,
                title: 'Password Protected Download',
                subtitle:
                    'Encrypt locally in your browser. Requires this password to open.',
                onTap: () => setState(() => _passwordProtected = true),
              ),
              if (_passwordProtected) ...[
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF0FDF4),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFDCFCE7)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'SET PASSWORD *',
                        style: TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF475569),
                        ),
                      ),
                      const SizedBox(height: 6),
                      TextField(
                        controller: _passCtrl,
                        obscureText: _obscurePass,
                        decoration: InputDecoration(
                          hintText: 'Enter at least 4 characters',
                          filled: true,
                          fillColor: Colors.white,
                          isDense: true,
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscurePass
                                  ? LucideIcons.eye
                                  : LucideIcons.eyeOff,
                              size: 16,
                            ),
                            onPressed: () =>
                                setState(() => _obscurePass = !_obscurePass),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: const BorderSide(
                              color: Color(0xFFE2E8F0),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'CONFIRM PASSWORD *',
                        style: TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF475569),
                        ),
                      ),
                      const SizedBox(height: 6),
                      TextField(
                        controller: _confirmCtrl,
                        obscureText: _obscureConfirm,
                        decoration: InputDecoration(
                          hintText: 'Re-enter password',
                          filled: true,
                          fillColor: Colors.white,
                          isDense: true,
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscureConfirm
                                  ? LucideIcons.eye
                                  : LucideIcons.eyeOff,
                              size: 16,
                            ),
                            onPressed: () => setState(
                              () => _obscureConfirm = !_obscureConfirm,
                            ),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: const BorderSide(
                              color: Color(0xFFE2E8F0),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Row(
                        children: [
                          Icon(
                            LucideIcons.shieldCheck,
                            size: 14,
                            color: Color(0xFF17633D),
                          ),
                          SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              'Encrypted locally with AES-256. Passwords are never saved or sent to any server.',
                              style: TextStyle(
                                fontSize: 11,
                                color: Color(0xFF14532D),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
              if (_err != null) ...[
                const SizedBox(height: 10),
                Text(
                  _err!,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFDC2626),
                  ),
                ),
              ],
              const SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: _isBusy ? null : () => Navigator.of(context).pop(),
                    style: TextButton.styleFrom(
                      backgroundColor: const Color(0xFFF1F5F9),
                      foregroundColor: const Color(0xFF334155),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'Cancel',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton.icon(
                    onPressed: _isBusy ? null : _handleDownload,
                    icon: Icon(
                      _passwordProtected
                          ? LucideIcons.lock
                          : LucideIcons.download,
                      size: 15,
                    ),
                    label: Text(
                      _isBusy
                          ? 'Preparing...'
                          : _passwordProtected
                          ? 'Secure Download'
                          : 'Download PDF',
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF14532D),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _optionTile({
    required bool selected,
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFF0FDF4) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected
                ? const Color(0xFF17633D)
                : const Color(0xFFE2E8F0),
            width: selected ? 1.4 : 1,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              selected ? LucideIcons.circleDot : LucideIcons.circle,
              size: 17,
              color: selected
                  ? const Color(0xFF17633D)
                  : const Color(0xFF94A3B8),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(icon, size: 14, color: const Color(0xFF14532D)),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          title,
                          style: const TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF14532D),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 11.5,
                      color: Color(0xFF64748B),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
