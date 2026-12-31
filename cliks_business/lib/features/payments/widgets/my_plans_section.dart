import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../core/localization/l10n_ext.dart';
import 'my_plans_storage.dart';

class FinancialPlanItem {
  FinancialPlanItem({
    required this.id,
    required this.name,
    required this.category,
    required this.status,
    this.targetDate,
    this.notes = '',
    this.courseName = '',
    this.feeFrequency = 'Per Semester',
    this.totalPeriods = 0,
    this.tuitionPerPeriod = 0,
    this.hostelPerPeriod = 0,
    this.otherPerPeriod = 0,
    this.primaryCost = 0,
    this.secondaryCost = 0,
    this.miscCost = 0,
    this.scholarshipAmount = 0,
    this.loanAmount = 0,
    this.alreadyPaid = 0,
    this.existingSavings = 0,
  });

  final String id;
  final String name;
  final String category;
  final String status;
  final DateTime? targetDate;
  final String notes;

  // Education fields
  final String courseName;
  final String feeFrequency;
  final int totalPeriods;
  final double tuitionPerPeriod;
  final double hostelPerPeriod;
  final double otherPerPeriod;

  // Other category fields
  final double primaryCost;
  final double secondaryCost;
  final double miscCost;

  // Funding fields
  final double scholarshipAmount;
  final double loanAmount;
  final double alreadyPaid;
  final double existingSavings;

  double get totalCost {
    if (category == 'Education') {
      return totalPeriods * (tuitionPerPeriod + hostelPerPeriod + otherPerPeriod);
    }
    return primaryCost + secondaryCost + miscCost;
  }

  double get totalPlannedBudget => totalCost;
  double get netCost => math.max(0, totalCost - scholarshipAmount);
  double get totalCovered =>
      scholarshipAmount + loanAmount + alreadyPaid + existingSavings;
  double get remainingFundingRequired => math.max(0, totalCost - totalCovered);
  double get fundingReadinessPct =>
      totalCost > 0 ? math.min(100.0, (totalCovered / totalCost) * 100.0) : 0.0;
  double get personalPaymentProgressPct =>
      netCost > 0 ? math.min(100.0, (alreadyPaid / netCost) * 100.0) : 0.0;

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'category': category,
        'status': status,
        'targetDate': targetDate?.toIso8601String(),
        'notes': notes,
        'courseName': courseName,
        'feeFrequency': feeFrequency,
        'totalPeriods': totalPeriods,
        'tuitionPerPeriod': tuitionPerPeriod,
        'hostelPerPeriod': hostelPerPeriod,
        'otherPerPeriod': otherPerPeriod,
        'primaryCost': primaryCost,
        'secondaryCost': secondaryCost,
        'miscCost': miscCost,
        'scholarshipAmount': scholarshipAmount,
        'loanAmount': loanAmount,
        'alreadyPaid': alreadyPaid,
        'existingSavings': existingSavings,
      };

  factory FinancialPlanItem.fromJson(Map<String, dynamic> json) {
    return FinancialPlanItem(
      id: (json['id'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      category: (json['category'] ?? 'Education').toString(),
      status: (json['status'] ?? 'Upcoming').toString(),
      targetDate: json['targetDate'] != null
          ? DateTime.tryParse(json['targetDate'].toString())
          : null,
      notes: (json['notes'] ?? '').toString(),
      courseName: (json['courseName'] ?? '').toString(),
      feeFrequency: (json['feeFrequency'] ?? 'Per Semester').toString(),
      totalPeriods: (json['totalPeriods'] as num?)?.toInt() ?? 0,
      tuitionPerPeriod: (json['tuitionPerPeriod'] as num?)?.toDouble() ?? 0,
      hostelPerPeriod: (json['hostelPerPeriod'] as num?)?.toDouble() ?? 0,
      otherPerPeriod: (json['otherPerPeriod'] as num?)?.toDouble() ?? 0,
      primaryCost: (json['primaryCost'] as num?)?.toDouble() ?? 0,
      secondaryCost: (json['secondaryCost'] as num?)?.toDouble() ?? 0,
      miscCost: (json['miscCost'] as num?)?.toDouble() ?? 0,
      scholarshipAmount: (json['scholarshipAmount'] as num?)?.toDouble() ?? 0,
      loanAmount: (json['loanAmount'] as num?)?.toDouble() ?? 0,
      alreadyPaid: (json['alreadyPaid'] as num?)?.toDouble() ?? 0,
      existingSavings: (json['existingSavings'] as num?)?.toDouble() ?? 0,
    );
  }
}

class MyPlansSection extends StatefulWidget {
  const MyPlansSection({super.key});

  @override
  State<MyPlansSection> createState() => _MyPlansSectionState();
}

class _MyPlansSectionState extends State<MyPlansSection> {
  static const List<String> _categories = [
    'Education',
    'Wedding',
    'Travel',
    'Healthcare',
    'Home',
  ];

  static const List<String> _statuses = [
    'Upcoming',
    'In Progress',
    'Completed',
  ];

  final List<FinancialPlanItem> _plans = [];
  bool _isFormOpen = false;
  String? _editingPlanId;

  // Search & filters
  final TextEditingController _searchCtrl = TextEditingController();
  String _searchQuery = '';
  String _selectedCategoryFilter = 'All Categories';
  String _selectedStatusFilter = 'All Statuses';

  // Form controllers
  final TextEditingController _nameCtrl = TextEditingController();
  final TextEditingController _notesCtrl = TextEditingController();
  final TextEditingController _courseCtrl = TextEditingController();
  final TextEditingController _periodsCtrl = TextEditingController();
  final TextEditingController _tuitionCtrl = TextEditingController();
  final TextEditingController _hostelCtrl = TextEditingController();
  final TextEditingController _otherEduCtrl = TextEditingController();
  final TextEditingController _primaryCostCtrl = TextEditingController();
  final TextEditingController _secondaryCostCtrl = TextEditingController();
  final TextEditingController _miscCostCtrl = TextEditingController();
  final TextEditingController _scholarshipCtrl = TextEditingController();
  final TextEditingController _loanCtrl = TextEditingController();
  final TextEditingController _paidCtrl = TextEditingController();
  final TextEditingController _savingsCtrl = TextEditingController();

  String _formCategory = 'Education';
  String _formStatus = 'Upcoming';
  String _formFeeFreq = 'Per Semester';
  DateTime? _formTargetDate;

  @override
  void initState() {
    super.initState();
    _loadSavedPlans();
    for (final ctrl in [
      _nameCtrl,
      _periodsCtrl,
      _tuitionCtrl,
      _hostelCtrl,
      _otherEduCtrl,
      _primaryCostCtrl,
      _secondaryCostCtrl,
      _miscCostCtrl,
      _scholarshipCtrl,
      _loanCtrl,
      _paidCtrl,
      _savingsCtrl,
    ]) {
      ctrl.addListener(_onFormChanged);
    }
  }

  static const String _storageKey = 'cliks_my_plans_v1';

  Future<void> _loadSavedPlans() async {
    final raw = await loadMyPlansJson(_storageKey);
    if (raw == null || raw.isEmpty) return;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is List) {
        final loaded = decoded
            .whereType<Map>()
            .map(
              (m) => FinancialPlanItem.fromJson(
                m is Map<String, dynamic> ? m : Map<String, dynamic>.from(m),
              ),
            )
            .where((p) => p.name.isNotEmpty)
            .toList();
        if (mounted) {
          setState(() {
            _plans
              ..clear()
              ..addAll(loaded);
          });
        }
      }
    } catch (_) {}
  }

  Future<void> _persistPlans() async {
    final encoded = jsonEncode(_plans.map((p) => p.toJson()).toList());
    await saveMyPlansJson(_storageKey, encoded);
  }

  void _onFormChanged() {
    if (_isFormOpen && mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    _nameCtrl.dispose();
    _notesCtrl.dispose();
    _courseCtrl.dispose();
    _periodsCtrl.dispose();
    _tuitionCtrl.dispose();
    _hostelCtrl.dispose();
    _otherEduCtrl.dispose();
    _primaryCostCtrl.dispose();
    _secondaryCostCtrl.dispose();
    _miscCostCtrl.dispose();
    _scholarshipCtrl.dispose();
    _loanCtrl.dispose();
    _paidCtrl.dispose();
    _savingsCtrl.dispose();
    super.dispose();
  }

  double _parseDouble(TextEditingController ctrl) =>
      double.tryParse(ctrl.text.trim().replaceAll(',', '')) ?? 0;

  int _parseInt(TextEditingController ctrl) =>
      int.tryParse(ctrl.text.trim().replaceAll(',', '')) ?? 0;

  String _formatInr(double amount) {
    final rounded = amount.round();
    final str = rounded.abs().toString();
    if (str.length <= 3) return '${rounded < 0 ? '-' : ''}₹$str';
    final lastThree = str.substring(str.length - 3);
    final rest = str.substring(0, str.length - 3);
    final formattedRest = rest.replaceAllMapped(
      RegExp(r'\B(?=(\d{2})+(?!\d))'),
      (_) => ',',
    );
    return '${rounded < 0 ? '-' : ''}₹$formattedRest,$lastThree';
  }

  String _formatDate(DateTime date) {
    final dd = date.day.toString().padLeft(2, '0');
    final mm = date.month.toString().padLeft(2, '0');
    return '$dd-$mm-${date.year}';
  }

  void _resetFormFields() {
    _nameCtrl.clear();
    _notesCtrl.clear();
    _courseCtrl.clear();
    _periodsCtrl.clear();
    _tuitionCtrl.clear();
    _hostelCtrl.clear();
    _otherEduCtrl.clear();
    _primaryCostCtrl.clear();
    _secondaryCostCtrl.clear();
    _miscCostCtrl.clear();
    _scholarshipCtrl.clear();
    _loanCtrl.clear();
    _paidCtrl.clear();
    _savingsCtrl.clear();
    _formCategory = 'Education';
    _formStatus = 'Upcoming';
    _formFeeFreq = 'Per Semester';
    _formTargetDate = null;
  }

  void _openAddPlanForm([FinancialPlanItem? existing]) {
    _resetFormFields();
    if (existing != null) {
      _editingPlanId = existing.id;
      _nameCtrl.text = existing.name;
      _notesCtrl.text = existing.notes;
      _formCategory = existing.category;
      _formStatus = existing.status;
      _formTargetDate = existing.targetDate;
      _courseCtrl.text = existing.courseName;
      _formFeeFreq = existing.feeFrequency;
      if (existing.totalPeriods > 0) {
        _periodsCtrl.text = existing.totalPeriods.toString();
      }
      if (existing.tuitionPerPeriod > 0) {
        _tuitionCtrl.text = existing.tuitionPerPeriod.toStringAsFixed(0);
      }
      if (existing.hostelPerPeriod > 0) {
        _hostelCtrl.text = existing.hostelPerPeriod.toStringAsFixed(0);
      }
      if (existing.otherPerPeriod > 0) {
        _otherEduCtrl.text = existing.otherPerPeriod.toStringAsFixed(0);
      }
      if (existing.primaryCost > 0) {
        _primaryCostCtrl.text = existing.primaryCost.toStringAsFixed(0);
      }
      if (existing.secondaryCost > 0) {
        _secondaryCostCtrl.text = existing.secondaryCost.toStringAsFixed(0);
      }
      if (existing.miscCost > 0) {
        _miscCostCtrl.text = existing.miscCost.toStringAsFixed(0);
      }
      if (existing.scholarshipAmount > 0) {
        _scholarshipCtrl.text = existing.scholarshipAmount.toStringAsFixed(0);
      }
      if (existing.loanAmount > 0) {
        _loanCtrl.text = existing.loanAmount.toStringAsFixed(0);
      }
      if (existing.alreadyPaid > 0) {
        _paidCtrl.text = existing.alreadyPaid.toStringAsFixed(0);
      }
      if (existing.existingSavings > 0) {
        _savingsCtrl.text = existing.existingSavings.toStringAsFixed(0);
      }
    } else {
      _editingPlanId = null;
    }
    setState(() => _isFormOpen = true);
  }

  String _categoryLabel(AppLocalizations l10n, String cat) => switch (cat) {
        'Education' => l10n.myPlansCatEducation,
        'Wedding' => l10n.myPlansCatWedding,
        'Travel' => l10n.myPlansCatTravel,
        'Healthcare' => l10n.myPlansCatHealthcare,
        'Home' => l10n.myPlansCatHome,
        'All Categories' => l10n.myPlansAllCategories,
        _ => cat,
      };

  String _statusLabel(AppLocalizations l10n, String status) => switch (status) {
        'Upcoming' => l10n.myPlansStatusUpcoming,
        'In Progress' => l10n.myPlansStatusInProgress,
        'Completed' => l10n.myPlansStatusCompleted,
        'All Statuses' => l10n.myPlansAllStatuses,
        _ => status,
      };

  void _savePlan() {
    final l10n = context.l10n;
    final name = _nameCtrl.text.trim();
    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.myPlansEnterPlanName),
          backgroundColor: const Color(0xFFDC2626),
        ),
      );
      return;
    }

    final item = FinancialPlanItem(
      id: _editingPlanId ?? DateTime.now().microsecondsSinceEpoch.toString(),
      name: name,
      category: _formCategory,
      status: _formStatus,
      targetDate: _formTargetDate,
      notes: _notesCtrl.text.trim(),
      courseName: _courseCtrl.text.trim(),
      feeFrequency: _formFeeFreq,
      totalPeriods: _parseInt(_periodsCtrl),
      tuitionPerPeriod: _parseDouble(_tuitionCtrl),
      hostelPerPeriod: _parseDouble(_hostelCtrl),
      otherPerPeriod: _parseDouble(_otherEduCtrl),
      primaryCost: _parseDouble(_primaryCostCtrl),
      secondaryCost: _parseDouble(_secondaryCostCtrl),
      miscCost: _parseDouble(_miscCostCtrl),
      scholarshipAmount: _parseDouble(_scholarshipCtrl),
      loanAmount: _parseDouble(_loanCtrl),
      alreadyPaid: _parseDouble(_paidCtrl),
      existingSavings: _parseDouble(_savingsCtrl),
    );

    setState(() {
      if (_editingPlanId != null) {
        final idx = _plans.indexWhere((p) => p.id == _editingPlanId);
        if (idx >= 0) {
          _plans[idx] = item;
        } else {
          _plans.insert(0, item);
        }
      } else {
        _plans.insert(0, item);
      }
      _isFormOpen = false;
      _editingPlanId = null;
    });
    _persistPlans();
  }

  double get _liveTotalCost {
    if (_formCategory == 'Education') {
      return _parseInt(_periodsCtrl) *
          (_parseDouble(_tuitionCtrl) +
              _parseDouble(_hostelCtrl) +
              _parseDouble(_otherEduCtrl));
    }
    return _parseDouble(_primaryCostCtrl) +
        _parseDouble(_secondaryCostCtrl) +
        _parseDouble(_miscCostCtrl);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        if (_isFormOpen) {
          return _buildAddPlanView(width);
        }
        return _buildOverview(width);
      },
    );
  }

  Widget _buildOverview(double width) {
    final l10n = context.l10n;
    final isMobile = width < 680;
    final filteredPlans = _plans.where((p) {
      if (_selectedCategoryFilter != 'All Categories' &&
          p.category != _selectedCategoryFilter) {
        return false;
      }
      if (_selectedStatusFilter != 'All Statuses' &&
          p.status != _selectedStatusFilter) {
        return false;
      }
      if (_searchQuery.trim().isNotEmpty) {
        final q = _searchQuery.trim().toLowerCase();
        if (!p.name.toLowerCase().contains(q) &&
            !p.category.toLowerCase().contains(q)) {
          return false;
        }
      }
      return true;
    }).toList();

    final totalBudget = _plans.fold<double>(
      0,
      (sum, p) => sum + p.totalPlannedBudget,
    );
    final totalSaved = _plans.fold<double>(
      0,
      (sum, p) => sum + p.existingSavings,
    );
    final totalPaid = _plans.fold<double>(0, (sum, p) => sum + p.alreadyPaid);
    final completedCount = _plans.where((p) => p.status == 'Completed').length;
    final totalRemaining = _plans.fold<double>(
      0,
      (sum, p) => sum + p.remainingFundingRequired,
    );

    final kpiCards = [
      _KpiData(
        label: l10n.myPlansTotalPlansUpper,
        value: '${_plans.length}',
        icon: LucideIcons.clipboardList,
        iconBg: const Color(0xFFECFDF5),
        iconColor: const Color(0xFF16A34A),
      ),
      _KpiData(
        label: l10n.myPlansTotalBudgetUpper,
        value: _formatInr(totalBudget),
        icon: LucideIcons.wallet,
        iconBg: const Color(0xFFEFF6FF),
        iconColor: const Color(0xFF2563EB),
      ),
      _KpiData(
        label: l10n.myPlansTotalSavedUpper,
        value: _formatInr(totalSaved),
        icon: LucideIcons.piggyBank,
        iconBg: const Color(0xFFECFDF5),
        iconColor: const Color(0xFF059669),
      ),
      _KpiData(
        label: l10n.myPlansTotalPaidUpper,
        value: _formatInr(totalPaid),
        icon: LucideIcons.creditCard,
        iconBg: const Color(0xFFFEF2F2),
        iconColor: const Color(0xFFDC2626),
      ),
      _KpiData(
        label: l10n.myPlansCompletedUpper,
        value: '$completedCount',
        icon: LucideIcons.circleCheck,
        iconBg: const Color(0xFFECFDF5),
        iconColor: const Color(0xFF16A34A),
      ),
      _KpiData(
        label: l10n.myPlansRemainingUpper,
        value: _formatInr(totalRemaining),
        icon: LucideIcons.target,
        iconBg: const Color(0xFFFEF9C3),
        iconColor: const Color(0xFFD97706),
      ),
    ];

    final kpiCols = width >= 900 ? 3 : (width >= 520 ? 2 : 1);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (isMobile)
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => _openAddPlanForm(),
              icon: const Icon(LucideIcons.plus, size: 15),
              label: Text(l10n.myPlansAddPlan),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF17633D),
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                textStyle: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          )
        else
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            runSpacing: 12,
            spacing: 12,
            children: [
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: width - 160,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.plannerTabMyPlans,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF17633D),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.myPlansSubtitle,
                      style: const TextStyle(fontSize: 12.5, color: Color(0xFF64748B)),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      l10n.myPlansLocalNotice,
                      style: const TextStyle(fontSize: 11.5, color: Color(0xFF64748B)),
                    ),
                  ],
                ),
              ),
              ElevatedButton.icon(
                onPressed: () => _openAddPlanForm(),
                icon: const Icon(LucideIcons.plus, size: 15),
                label: Text(l10n.myPlansAddPlan),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF17633D),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  textStyle: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        SizedBox(height: isMobile ? 12 : 18),
        _buildResponsiveGrid(
          columns: kpiCols,
          spacing: 14,
          children: kpiCards.map(_buildKpiCard).toList(),
        ),
        const SizedBox(height: 18),
        _buildFilterBar(isMobile),
        const SizedBox(height: 14),
        if (filteredPlans.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFFE5ECE7)),
            ),
            child: Text(
              _plans.isEmpty
                  ? l10n.myPlansEmptyInitial
                  : l10n.myPlansEmptyFiltered,
              style: const TextStyle(
                fontSize: 13.5,
                color: Color(0xFF64748B),
                fontWeight: FontWeight.w500,
              ),
            ),
          )
        else
          Column(
            children: filteredPlans
                .map(
                  (plan) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _buildPlanCard(plan, isMobile),
                  ),
                )
                .toList(),
          ),
      ],
    );
  }

  Widget _buildKpiCard(_KpiData item) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE5ECE7)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.label,
                  style: const TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.3,
                    color: Color(0xFF475569),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  item.value,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF0F172A),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: item.iconBg,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(item.icon, size: 18, color: item.iconColor),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterBar(bool isMobile) {
    final l10n = context.l10n;
    final searchField = TextField(
      controller: _searchCtrl,
      onChanged: (v) => setState(() => _searchQuery = v),
      decoration: InputDecoration(
        hintText: l10n.myPlansSearchHint,
        hintStyle: const TextStyle(fontSize: 13, color: Color(0xFF94A3B8)),
        prefixIcon: const Icon(
          LucideIcons.search,
          size: 16,
          color: Color(0xFF64748B),
        ),
        filled: true,
        fillColor: Colors.white,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 12,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Color(0xFF17633D), width: 1.3),
        ),
      ),
    );

    final categoryDrop = DropdownButtonFormField<String>(
      initialValue: _selectedCategoryFilter,
      isExpanded: true,
      decoration: _inputDeco(),
      items: ['All Categories', ..._categories]
          .map(
            (c) => DropdownMenuItem(
              value: c,
              child: Text(_categoryLabel(l10n, c), style: const TextStyle(fontSize: 13)),
            ),
          )
          .toList(),
      onChanged: (v) {
        if (v != null) setState(() => _selectedCategoryFilter = v);
      },
    );

    final statusDrop = DropdownButtonFormField<String>(
      initialValue: _selectedStatusFilter,
      isExpanded: true,
      decoration: _inputDeco(),
      items: ['All Statuses', ..._statuses]
          .map(
            (s) => DropdownMenuItem(
              value: s,
              child: Text(_statusLabel(l10n, s), style: const TextStyle(fontSize: 13)),
            ),
          )
          .toList(),
      onChanged: (v) {
        if (v != null) setState(() => _selectedStatusFilter = v);
      },
    );

    if (isMobile) {
      return Column(
        children: [
          searchField,
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(child: categoryDrop),
              const SizedBox(width: 10),
              Expanded(child: statusDrop),
            ],
          ),
        ],
      );
    }

    return Row(
      children: [
        Expanded(flex: 5, child: searchField),
        const SizedBox(width: 12),
        Expanded(flex: 2, child: categoryDrop),
        const SizedBox(width: 12),
        Expanded(flex: 2, child: statusDrop),
      ],
    );
  }

  Widget _buildPlanCard(FinancialPlanItem plan, bool isMobile) {
    final l10n = context.l10n;
    final readiness = plan.fundingReadinessPct;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE5ECE7)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      plan.name,
                      style: const TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                    _badge(
                      _categoryLabel(l10n, plan.category),
                      bg: const Color(0xFFECFDF5),
                      fg: const Color(0xFF17633D),
                    ),
                    _badge(
                      _statusLabel(l10n, plan.status),
                      bg: plan.status == 'Completed'
                          ? const Color(0xFFDCFCE7)
                          : const Color(0xFFF1F5F9),
                      fg: plan.status == 'Completed'
                          ? const Color(0xFF166534)
                          : const Color(0xFF475569),
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: l10n.myPlansEditPlan,
                icon: const Icon(LucideIcons.pencil, size: 16),
                onPressed: () => _openAddPlanForm(plan),
              ),
              IconButton(
                tooltip: l10n.myPlansDeletePlan,
                icon: const Icon(
                  LucideIcons.trash2,
                  size: 16,
                  color: Color(0xFFDC2626),
                ),
                onPressed: () {
                  setState(
                    () => _plans.removeWhere((p) => p.id == plan.id),
                  );
                  _persistPlans();
                },
              ),
            ],
          ),
          if (plan.targetDate != null || plan.courseName.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(
              [
                if (plan.courseName.isNotEmpty) plan.courseName,
                if (plan.targetDate != null)
                  'Target: ${_formatDate(plan.targetDate!)}',
              ].join(' • '),
              style: const TextStyle(fontSize: 12, color: Color(0xFF64748B)),
            ),
          ],
          const SizedBox(height: 12),
          Wrap(
            spacing: 18,
            runSpacing: 8,
            children: [
              _miniMetric(l10n.myPlansPlannedBudget, _formatInr(plan.totalPlannedBudget)),
              _miniMetric(l10n.subStatusPaid, _formatInr(plan.alreadyPaid)),
              _miniMetric(l10n.myPlansSaved, _formatInr(plan.existingSavings)),
              _miniMetric(
                l10n.myPlansRemaining,
                _formatInr(plan.remainingFundingRequired),
                valueColor: const Color(0xFFB45309),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: LinearProgressIndicator(
                    value: (readiness / 100).clamp(0.0, 1.0),
                    minHeight: 7,
                    backgroundColor: const Color(0xFFE2E8F0),
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      Color(0xFF17633D),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Text(
                l10n.myPlansPctReady(readiness.toStringAsFixed(1)),
                style: const TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF17633D),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAddPlanView(double width) {
    final l10n = context.l10n;
    final isDesktop = width >= 920;
    final totalCost = _liveTotalCost;
    final scholarship = _parseDouble(_scholarshipCtrl);
    final loan = _parseDouble(_loanCtrl);
    final paid = _parseDouble(_paidCtrl);
    final savings = _parseDouble(_savingsCtrl);
    final netCost = math.max(0.0, totalCost - scholarship);
    final covered = scholarship + loan + paid + savings;
    final remaining = math.max(0.0, totalCost - covered);
    final readinessPct = totalCost > 0
        ? math.min(100.0, (covered / totalCost) * 100.0)
        : 0.0;
    final personalPct = netCost > 0
        ? math.min(100.0, (paid / netCost) * 100.0)
        : 0.0;

    final headerBar = Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      runSpacing: 12,
      spacing: 12,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              LucideIcons.graduationCap,
              color: Color(0xFF17633D),
              size: 22,
            ),
            const SizedBox(width: 8),
            Text(
              _editingPlanId == null ? l10n.myPlansAddPlan : l10n.myPlansEditPlan,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: Color(0xFF17633D),
              ),
            ),
          ],
        ),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            OutlinedButton.icon(
              onPressed: () => setState(_resetFormFields),
              icon: const Icon(LucideIcons.rotateCcw, size: 14),
              label: Text(l10n.myPlansReset),
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF0F172A),
                side: const BorderSide(color: Color(0xFFE2E8F0)),
                backgroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            OutlinedButton(
              onPressed: () => setState(() {
                _isFormOpen = false;
                _editingPlanId = null;
              }),
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF0F172A),
                side: const BorderSide(color: Color(0xFFE2E8F0)),
                backgroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text(l10n.actionCancel),
            ),
            ElevatedButton(
              onPressed: _savePlan,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF17633D),
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text(
                l10n.myPlansSavePlan,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
      ],
    );

    final leftColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildPlanDetailsCard(width),
        const SizedBox(height: 16),
        _buildCategoryExpensesCard(width),
        const SizedBox(height: 16),
        _buildPaymentsFundingCard(width),
      ],
    );

    final rightColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildCalculationSummaryCard(
          width: isDesktop ? (width - 16) / 2 : width,
          totalBudget: totalCost,
          totalCost: totalCost,
          scholarship: scholarship,
          netCost: netCost,
          alreadyPaid: paid,
          existingSavings: savings,
          remaining: remaining,
          readinessPct: readinessPct,
          personalPct: personalPct,
        ),
        const SizedBox(height: 16),
        _buildFinancialBreakdownCard(
          totalBudget: totalCost,
          scholarship: scholarship,
          loan: loan,
          paid: paid,
          savings: savings,
          remaining: remaining,
        ),
      ],
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        headerBar,
        const SizedBox(height: 16),
        if (isDesktop)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: leftColumn),
              const SizedBox(width: 16),
              Expanded(child: rightColumn),
            ],
          )
        else ...[
          leftColumn,
          const SizedBox(height: 16),
          rightColumn,
        ],
      ],
    );
  }

  Widget _buildPlanDetailsCard(double width) {
    final l10n = context.l10n;
    final twoCol = width >= 540;
    return _sectionCard(
      title: l10n.myPlansPlanDetails,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _twoOrOne(
            twoCol: twoCol,
            left: _fieldGroup(
              l10n.myPlansPlanName,
              TextField(
                controller: _nameCtrl,
                decoration: _inputDeco(hint: l10n.myPlansNameYourPlan),
              ),
            ),
            right: _fieldGroup(
              l10n.myPlansCategory,
              DropdownButtonFormField<String>(
                initialValue: _formCategory,
                isExpanded: true,
                decoration: _inputDeco(),
                items: _categories
                    .map((c) => DropdownMenuItem(value: c, child: Text(_categoryLabel(l10n, c))))
                    .toList(),
                onChanged: (v) {
                  if (v != null) setState(() => _formCategory = v);
                },
              ),
            ),
          ),
          const SizedBox(height: 12),
          _twoOrOne(
            twoCol: twoCol,
            left: _fieldGroup(
              l10n.myPlansTargetDate,
              InkWell(
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: _formTargetDate ?? DateTime.now(),
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2050),
                  );
                  if (picked != null) {
                    setState(() => _formTargetDate = picked);
                  }
                },
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  height: 44,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: const Color(0xFFE2E8F0)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _formTargetDate == null
                            ? 'dd-mm-yyyy'
                            : _formatDate(_formTargetDate!),
                        style: TextStyle(
                          fontSize: 13,
                          color: _formTargetDate == null
                              ? const Color(0xFF64748B)
                              : const Color(0xFF0F172A),
                        ),
                      ),
                      const Icon(LucideIcons.calendar, size: 15),
                    ],
                  ),
                ),
              ),
              helper: l10n.myPlansOptionalTargetDate,
            ),
            right: _fieldGroup(
              l10n.myPlansStatus,
              DropdownButtonFormField<String>(
                initialValue: _formStatus,
                isExpanded: true,
                decoration: _inputDeco(),
                items: _statuses
                    .map((s) => DropdownMenuItem(value: s, child: Text(_statusLabel(l10n, s))))
                    .toList(),
                onChanged: (v) {
                  if (v != null) setState(() => _formStatus = v);
                },
              ),
            ),
          ),
          const SizedBox(height: 12),
          _fieldGroup(
            l10n.myPlansNotesOptional,
            TextField(
              controller: _notesCtrl,
              maxLines: 3,
              decoration: _inputDeco(hint: l10n.myPlansNotesHint),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryExpensesCard(double width) {
    final twoCol = width >= 540;
    if (_formCategory == 'Education') {
      final unitLabel =
          _formFeeFreq == 'Per Semester' ? 'Semester' : 'Year';
      final countLabel =
          _formFeeFreq == 'Per Semester' ? 'Total Semesters' : 'Total Years';
      final countHint = _formFeeFreq == 'Per Semester'
          ? 'Number of semesters'
          : 'Number of years';

      return _sectionCard(
        title: 'Education Expenses',
        child: Column(
          children: [
            _twoOrOne(
              twoCol: twoCol,
              left: _fieldGroup(
                'Course Name',
                TextField(
                  controller: _courseCtrl,
                  decoration: _inputDeco(hint: 'e.g. Computer Science'),
                ),
              ),
              right: _fieldGroup(
                'Fee Frequency',
                DropdownButtonFormField<String>(
                  initialValue: _formFeeFreq,
                  isExpanded: true,
                  decoration: _inputDeco(),
                  items: const ['Per Semester', 'Per Year']
                      .map((f) => DropdownMenuItem(value: f, child: Text(f)))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setState(() => _formFeeFreq = v);
                  },
                ),
              ),
            ),
            const SizedBox(height: 12),
            _twoOrOne(
              twoCol: twoCol,
              left: _fieldGroup(
                countLabel,
                TextField(
                  controller: _periodsCtrl,
                  keyboardType: TextInputType.number,
                  decoration: _inputDeco(hint: countHint),
                ),
              ),
              right: _fieldGroup(
                'Tuition Fee per $unitLabel',
                TextField(
                  controller: _tuitionCtrl,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: _inputDeco(hint: '₹ 0.00'),
                ),
              ),
            ),
            const SizedBox(height: 12),
            _twoOrOne(
              twoCol: twoCol,
              left: _fieldGroup(
                'Hostel Fee per $unitLabel',
                TextField(
                  controller: _hostelCtrl,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: _inputDeco(hint: '₹ 0.00'),
                ),
              ),
              right: _fieldGroup(
                'Other Expenses per $unitLabel',
                TextField(
                  controller: _otherEduCtrl,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: _inputDeco(hint: 'Books, travel, exam fees'),
                ),
              ),
            ),
          ],
        ),
      );
    }

    final labels = switch (_formCategory) {
      'Wedding' => ('Venue & Catering Cost', 'Attire & Jewellery Cost', 'Other Wedding Expenses'),
      'Travel' => ('Flights & Transport Cost', 'Accommodation & Food Cost', 'Activities & Shopping'),
      'Healthcare' => ('Hospital & Procedure Cost', 'Medicines & Diagnostics', 'Other Care Expenses'),
      _ => ('Down Payment / Purchase Cost', 'Registration & Interior Cost', 'Other Home Expenses'),
    };

    return _sectionCard(
      title: '$_formCategory Expenses',
      child: Column(
        children: [
          _twoOrOne(
            twoCol: twoCol,
            left: _fieldGroup(
              labels.$1,
              TextField(
                controller: _primaryCostCtrl,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: _inputDeco(hint: '₹ 0.00'),
              ),
            ),
            right: _fieldGroup(
              labels.$2,
              TextField(
                controller: _secondaryCostCtrl,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: _inputDeco(hint: '₹ 0.00'),
              ),
            ),
          ),
          const SizedBox(height: 12),
          _fieldGroup(
            labels.$3,
            TextField(
              controller: _miscCostCtrl,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: _inputDeco(hint: '₹ 0.00'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentsFundingCard(double width) {
    final l10n = context.l10n;
    final twoCol = width >= 540;
    final isEdu = _formCategory == 'Education';
    return _sectionCard(
      title: l10n.myPlansPaymentsFunding,
      child: Column(
        children: [
          _twoOrOne(
            twoCol: twoCol,
            left: _fieldGroup(
              isEdu ? 'Total Scholarship Amount' : 'Total Grant / Contribution',
              TextField(
                controller: _scholarshipCtrl,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: _inputDeco(hint: '₹ 0.00'),
              ),
            ),
            right: _fieldGroup(
              isEdu
                  ? 'Total Education Loan Amount'
                  : 'Total Loan / Financing Amount',
              TextField(
                controller: _loanCtrl,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: _inputDeco(hint: '₹ 0.00'),
              ),
            ),
          ),
          const SizedBox(height: 12),
          _twoOrOne(
            twoCol: twoCol,
            left: _fieldGroup(
              'Amount Already Paid',
              TextField(
                controller: _paidCtrl,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: _inputDeco(hint: '₹ 0.00'),
              ),
              helper:
                  'Personal funds only. Exclude payments covered by financial support or loans.',
            ),
            right: _fieldGroup(
              'Existing Savings',
              TextField(
                controller: _savingsCtrl,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: _inputDeco(hint: '₹ 0.00'),
              ),
              helper: 'Available, unspent savings only.',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCalculationSummaryCard({
    required double width,
    required double totalBudget,
    required double totalCost,
    required double scholarship,
    required double netCost,
    required double alreadyPaid,
    required double existingSavings,
    required double remaining,
    required double readinessPct,
    required double personalPct,
  }) {
    final l10n = context.l10n;
    final cols = width >= 480 ? 3 : 2;
    final costLabel = _formCategory == 'Education'
        ? 'Total Education Cost'
        : 'Total $_formCategory Cost';
    final netLabel = _formCategory == 'Education'
        ? 'Net Education Cost'
        : 'Net $_formCategory Cost';
    final benefitLabel = _formCategory == 'Education'
        ? 'Scholarship Benefit'
        : 'Grant / Contribution';

    final items = [
      _SummaryMetric('Total Planned Budget', _formatInr(totalBudget)),
      _SummaryMetric(costLabel, _formatInr(totalCost)),
      _SummaryMetric(benefitLabel, _formatInr(scholarship)),
      _SummaryMetric(netLabel, _formatInr(netCost)),
      _SummaryMetric('Amount Already Paid', _formatInr(alreadyPaid)),
      _SummaryMetric('Existing Savings', _formatInr(existingSavings)),
      _SummaryMetric(
        'Remaining Funding Required',
        _formatInr(remaining),
        isAmber: true,
      ),
      _SummaryMetric('Funding Readiness', '${readinessPct.toStringAsFixed(1)}%'),
      _SummaryMetric(
        'Personal Payment Progress',
        '${personalPct.toStringAsFixed(1)}%',
      ),
    ];

    return _sectionCard(
      title: l10n.myPlansCalcSummary,
      child: _buildResponsiveGrid(
        columns: cols,
        spacing: 10,
        children: items.map((m) {
          return Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: m.isAmber
                  ? const Color(0xFFFFF7ED)
                  : const Color(0xFFF6FAF8),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  m.label,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: m.isAmber
                        ? const Color(0xFFB45309)
                        : const Color(0xFF17633D),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  m.value,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: m.isAmber
                        ? const Color(0xFFB45309)
                        : const Color(0xFF0F172A),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildFinancialBreakdownCard({
    required double totalBudget,
    required double scholarship,
    required double loan,
    required double paid,
    required double savings,
    required double remaining,
  }) {
    final l10n = context.l10n;
    if (totalBudget <= 0) {
      return _sectionCard(
        title: l10n.myPlansFinancialBreakdown,
        child: Text(
          l10n.myPlansEnterValidExpenses,
          style: const TextStyle(fontSize: 12.5, color: Color(0xFF64748B)),
        ),
      );
    }

    final segments = [
      ('Scholarship / Grant', scholarship, const Color(0xFF10B981)),
      ('Loan / Financing', loan, const Color(0xFF3B82F6)),
      ('Already Paid', paid, const Color(0xFF17633D)),
      ('Existing Savings', savings, const Color(0xFF14B8A6)),
      ('Remaining Required', remaining, const Color(0xFFF59E0B)),
    ];

    return _sectionCard(
      title: l10n.myPlansFinancialBreakdown,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: SizedBox(
              height: 12,
              child: Row(
                children: [
                  for (final seg in segments)
                    if (seg.$2 > 0)
                      Expanded(
                        flex: math.max(1, ((seg.$2 / totalBudget) * 100).round()),
                        child: Container(color: seg.$3),
                      ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          ...segments.map((seg) {
            final pct = (seg.$2 / totalBudget * 100).clamp(0.0, 100.0);
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: seg.$3,
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      seg.$1,
                      style: const TextStyle(
                        fontSize: 12.5,
                        color: Color(0xFF334155),
                      ),
                    ),
                  ),
                  Text(
                    '${_formatInr(seg.$2)} (${pct.toStringAsFixed(1)}%)',
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _sectionCard({required String title, required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE5ECE7)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w800,
              color: Color(0xFF0F172A),
            ),
          ),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }

  Widget _fieldGroup(String label, Widget field, {String? helper}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: Color(0xFF1E293B),
          ),
        ),
        const SizedBox(height: 6),
        field,
        if (helper != null) ...[
          const SizedBox(height: 4),
          Text(
            helper,
            style: const TextStyle(fontSize: 11, color: Color(0xFF64748B)),
          ),
        ],
      ],
    );
  }

  Widget _twoOrOne({
    required bool twoCol,
    required Widget left,
    required Widget right,
  }) {
    if (!twoCol) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          left,
          const SizedBox(height: 12),
          right,
        ],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: left),
        const SizedBox(width: 12),
        Expanded(child: right),
      ],
    );
  }

  Widget _buildResponsiveGrid({
    required int columns,
    required double spacing,
    required List<Widget> children,
  }) {
    if (columns <= 1) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (int i = 0; i < children.length; i++) ...[
            if (i > 0) SizedBox(height: spacing),
            children[i],
          ],
        ],
      );
    }
    final rows = <Widget>[];
    for (int i = 0; i < children.length; i += columns) {
      if (i > 0) rows.add(SizedBox(height: spacing));
      final rowChildren = <Widget>[];
      for (int c = 0; c < columns; c++) {
        if (c > 0) rowChildren.add(SizedBox(width: spacing));
        final idx = i + c;
        rowChildren.add(
          Expanded(
            child: idx < children.length ? children[idx] : const SizedBox(),
          ),
        );
      }
      rows.add(
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: rowChildren,
        ),
      );
    }
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: rows);
  }

  InputDecoration _inputDeco({String? hint}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(fontSize: 13, color: Color(0xFF94A3B8)),
      filled: true,
      fillColor: Colors.white,
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFF17633D), width: 1.3),
      ),
    );
  }

  Widget _badge(String text, {required Color bg, required Color fg}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: fg),
      ),
    );
  }

  Widget _miniMetric(String label, String value, {Color? valueColor}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 11, color: Color(0xFF64748B)),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: valueColor ?? const Color(0xFF0F172A),
          ),
        ),
      ],
    );
  }
}

class _KpiData {
  const _KpiData({
    required this.label,
    required this.value,
    required this.icon,
    required this.iconBg,
    required this.iconColor,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
}

class _SummaryMetric {
  const _SummaryMetric(this.label, this.value, {this.isAmber = false});

  final String label;
  final String value;
  final bool isAmber;
}
