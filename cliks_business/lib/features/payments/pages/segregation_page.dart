import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../widgets/setup_target_wallet_dialog.dart';
import '../../../widgets/app_ui_kit.dart';
import '../../../core/theme/app_colors.dart';

class SegregationPage extends StatefulWidget {
  const SegregationPage({super.key});

  @override
  State<SegregationPage> createState() => _SegregationPageState();
}

class _SegregationPageState extends State<SegregationPage> {
  String _searchQuery = '';
  bool _searchOpen = false;
  String _selectedFilter = 'all'; // 'all', 'growing', 'met', 'claimed'

  final List<Map<String, dynamic>> _wallets = [];

  /// Indian currency format helper (e.g. 451000 -> 4,51,000)
  String _formatCurrency(double val) {
    if (val == 0) return '0';
    final isNegative = val < 0;
    final clampedVal = val.abs() > 999999999999.99
        ? 999999999999.99
        : val.abs();
    final absVal = clampedVal.round();
    final s = absVal.toString();
    if (s.length <= 3) {
      return isNegative ? '-$s' : s;
    }
    final last3 = s.substring(s.length - 3);
    final rest = s.substring(0, s.length - 3);
    final formattedRest = rest.replaceAllMapped(
      RegExp(r'(\d+?)(?=(\d{2})+$)'),
      (m) => '${m[1]},',
    );
    final result = '$formattedRest,$last3';
    return isNegative ? '-$result' : result;
  }

  void _addNewWallet(Map<String, dynamic> wallet) {
    setState(() {
      _wallets.add(wallet);
    });
    AppSnackbar.show(
      context,
      "New purpose wallet '${wallet['title']}' created successfully!",
      type: SnackType.success,
    );
  }

  void _showConfirmClaimSheet(int index) {
    final wallet = _wallets[index];
    final title = wallet['title'] as String;
    final savedFormatted = _formatCurrency(wallet['saved'] as double);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(ctx).viewInsets.bottom,
          left: 24,
          right: 24,
          top: 16,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Drag Handle Bar
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 24),

            // Warning Icon Badge
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: const Color(0xFFFEF2F2),
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFFFEE2E8), width: 2),
              ),
              child: const Icon(
                LucideIcons.trophy,
                color: Color(0xFFE11D48),
                size: 28,
              ),
            ),
            const SizedBox(height: 16),

            const Text(
              'Claim & Extract Goal',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w700,
                color: Color(0xFF0F172A),
              ),
            ),
            const SizedBox(height: 10),

            Text(
              'Extract ₹$savedFormatted accumulated for "$title" and release it into active business reserves?',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 13,
                color: Color(0xFF64748B),
                height: 1.4,
              ),
            ),
            const SizedBox(height: 26),

            // Buttons (Cancel & Confirm)
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(ctx),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFFCBD5E1)),
                      padding: const EdgeInsets.symmetric(vertical: 13),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Cancel',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF475569),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      setState(() {
                        wallet['isClaimed'] = true;
                        wallet['status'] = 'FULLY CLAIMED';
                        wallet['statusColor'] = const Color(0xFF3B82F6);
                      });
                      Navigator.pop(ctx);
                      AppSnackbar.show(
                        context,
                        "Successfully extracted ₹$savedFormatted for \"$title\" into reserves!",
                        type: SnackType.success,
                      );
                    },
                    icon: const Icon(LucideIcons.checkCircle2, size: 16),
                    label: const Text(
                      'Confirm Release',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.stylishDarkGreen,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 13),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  void _openAddCashDialog(int index) {
    final wallet = _wallets[index];
    final isClaimed = wallet['isClaimed'] == true;
    final currentSaved = wallet['saved'] as double;
    final target = wallet['target'] as double;
    final remaining = (target - currentSaved).clamp(0.0, double.infinity);

    // Strict guard: Completed or Claimed goals cannot receive any more cash!
    if (isClaimed) {
      AppSnackbar.show(
        context,
        "This goal has already been fully claimed and extracted to reserves.",
        type: SnackType.info,
      );
      return;
    }

    if (remaining <= 0) {
      AppSnackbar.show(
        context,
        "Target ceiling reached! This goal is completed. Please claim it.",
        type: SnackType.warning,
      );
      return;
    }

    // Starts completely empty - user can enter directly or tap quick fill!
    final controller = TextEditingController();

    final quickChips = [
      {'label': '+₹1,000', 'val': 1000.0},
      {'label': '+₹5,000', 'val': 5000.0},
      {'label': '+₹10,000', 'val': 10000.0},
      {'label': '+₹25,000', 'val': 25000.0},
    ];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (context, setSheetState) {
          final entered = double.tryParse(controller.text.trim()) ?? 0.0;
          final projectedTotal = currentSaved + entered;
          final isOverCap = entered > remaining;

          return Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(ctx).viewInsets.bottom,
              left: 22,
              right: 22,
              top: 16,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: Alignment.topCenter,
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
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
                        LucideIcons.plusCircle,
                        color: Color(0xFF059669),
                        size: 18,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Add Cash to ${wallet['title']}',
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF0F172A),
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            'Saved: ₹${_formatCurrency(currentSaved)} of ₹${_formatCurrency(target)}  •  Remaining: ₹${_formatCurrency(remaining)}',
                            style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFF64748B),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),

                // Amount Field with ₹ INR Badge
                Container(
                  height: 50,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isOverCap
                          ? const Color(0xFFE11D48)
                          : const Color(0xFFCBD5E1),
                      width: isOverCap ? 1.5 : 1.0,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF1F5F9),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Text(
                          '₹ INR',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF0F5B2E),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextFormField(
                          controller: controller,
                          autofocus: true,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          inputFormatters: [
                            const CurrencyInputFormatter(
                              integerDigits: 12,
                              decimalDigits: 2,
                            ),
                            LengthLimitingTextInputFormatter(15),
                          ],
                          onChanged: (_) => setSheetState(() {}),
                          style: const TextStyle(
                            fontSize: 16,
                            color: Color(0xFF0F172A),
                            fontWeight: FontWeight.w700,
                          ),
                          decoration: InputDecoration(
                            hintText:
                                'Max deposit ₹${_formatCurrency(remaining)}',
                            hintStyle: const TextStyle(
                              color: Color(0xFF94A3B8),
                              fontSize: 14,
                              fontWeight: FontWeight.normal,
                            ),
                            border: InputBorder.none,
                            isDense: true,
                            contentPadding: EdgeInsets.zero,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),

                // Quick Addition Chips (Including "Fill Remaining")
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    // Highlighted Fill Remaining chip
                    InkWell(
                      onTap: () {
                        setSheetState(() {
                          controller.text = remaining.toInt().toString();
                        });
                      },
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFEF2F2),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: const Color(0xFFFECDD3)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              LucideIcons.target,
                              size: 12,
                              color: Color(0xFFE11D48),
                            ),
                            const SizedBox(width: 5),
                            Text(
                              'Fill Remaining (₹${_formatCurrency(remaining)})',
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFFE11D48),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    ...quickChips
                        .where((chip) => (chip['val'] as double) <= remaining)
                        .map((chip) {
                          return InkWell(
                            onTap: () {
                              setSheetState(() {
                                final currentVal =
                                    double.tryParse(controller.text.trim()) ??
                                    0.0;
                                final newVal =
                                    (currentVal + (chip['val'] as double))
                                        .clamp(0.0, remaining);
                                controller.text = newVal.toInt().toString();
                              });
                            },
                            borderRadius: BorderRadius.circular(20),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFECFDF5),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: const Color(0xFFA7F3D0),
                                ),
                              ),
                              child: Text(
                                chip['label'] as String,
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF047857),
                                ),
                              ),
                            ),
                          );
                        }),
                  ],
                ),

                if (isOverCap) ...[
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFEF2F2),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: const Color(0xFFFECDD3)),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          LucideIcons.alertTriangle,
                          size: 14,
                          color: Color(0xFFE11D48),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Exceeds goal ceiling! You only need ₹${_formatCurrency(remaining)} to complete this goal.',
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFFE11D48),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ] else if (entered > 0) ...[
                  const SizedBox(height: 14),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Projected Balance After Deposit:',
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xFF64748B),
                          ),
                        ),
                        Text(
                          '₹${_formatCurrency(projectedTotal)}',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: projectedTotal >= target
                                ? const Color(0xFF059669)
                                : const Color(0xFF0F172A),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],

                const SizedBox(height: 20),

                // Action Buttons
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(ctx),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFF475569),
                          side: const BorderSide(color: Color(0xFFCBD5E1)),
                          padding: const EdgeInsets.symmetric(vertical: 13),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'Cancel',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 2,
                      child: ElevatedButton.icon(
                        onPressed: isOverCap
                            ? null
                            : () {
                                final added =
                                    double.tryParse(controller.text.trim()) ??
                                    0;
                                if (added <= 0) {
                                  AppSnackbar.show(
                                    ctx,
                                    'Please enter a valid amount greater than ₹0',
                                    type: SnackType.warning,
                                  );
                                  return;
                                }
                                if (added > remaining) {
                                  AppSnackbar.show(
                                    ctx,
                                    'Cannot exceed target ceiling! Only ₹${_formatCurrency(remaining)} is needed to complete this goal.',
                                    type: SnackType.warning,
                                  );
                                  return;
                                }
                                if (added > kMaxAllowedAmount) {
                                  AppSnackbar.show(
                                    ctx,
                                    'Deposit amount cannot exceed $kMaxAllowedAmountText',
                                    type: SnackType.warning,
                                  );
                                  return;
                                }
                                setState(() {
                                  final newSaved =
                                      (wallet['saved'] as double) + added;
                                  final targetVal = wallet['target'] as double;
                                  wallet['saved'] = newSaved.clamp(
                                    0.0,
                                    targetVal,
                                  );
                                  if (wallet['saved'] >= targetVal &&
                                      wallet['isClaimed'] != true) {
                                    wallet['status'] = 'TARGET MET';
                                    wallet['statusColor'] = const Color(
                                      0xFFE11D48,
                                    );
                                  }
                                });
                                Navigator.pop(ctx);
                                if (wallet['saved'] >= wallet['target']) {
                                  AppSnackbar.show(
                                    context,
                                    "Goal Achieved! '${wallet['title']}' has reached 100% target and is ready to claim!",
                                    type: SnackType.success,
                                  );
                                } else {
                                  AppSnackbar.show(
                                    context,
                                    "Deposited ₹${_formatCurrency(added)} into '${wallet['title']}'. ₹${_formatCurrency((wallet['target'] as double) - (wallet['saved'] as double))} remaining.",
                                    type: SnackType.success,
                                  );
                                }
                              },
                        icon: const Icon(LucideIcons.check, size: 16),
                        label: const Text(
                          'Deposit Cash',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF0F5B2E),
                          foregroundColor: Colors.white,
                          disabledBackgroundColor: Colors.grey.shade300,
                          disabledForegroundColor: Colors.grey.shade500,
                          padding: const EdgeInsets.symmetric(vertical: 13),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
              ],
            ),
          );
        },
      ),
    );
  }

  void _openEditWalletDialog(int index) {
    final wallet = _wallets[index];
    final titleController = TextEditingController(
      text: wallet['title'] as String,
    );
    final targetController = TextEditingController(
      text: (wallet['target'] as double).toInt().toString(),
    );
    final notesController = TextEditingController(
      text: wallet['notes'] as String,
    );

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(ctx).viewInsets.bottom,
          left: 24,
          right: 24,
          top: 16,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.topCenter,
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Edit Purpose Wallet',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(
                      LucideIcons.x,
                      size: 18,
                      color: Color(0xFF64748B),
                    ),
                    onPressed: () => Navigator.pop(ctx),
                  ),
                ],
              ),
              const Divider(height: 1, color: Color(0xFFE2E8F0)),
              const SizedBox(height: 18),

              const Text(
                'PURPOSE / CONTAINER NAME',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF475569),
                ),
              ),
              const SizedBox(height: 6),
              TextField(
                controller: titleController,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0F172A),
                ),
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              const Text(
                'TARGET CAP AMOUNT (INR)',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF475569),
                ),
              ),
              const SizedBox(height: 6),
              TextField(
                controller: targetController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                inputFormatters: [
                  const CurrencyInputFormatter(
                    integerDigits: 12,
                    decimalDigits: 2,
                  ),
                  LengthLimitingTextInputFormatter(15),
                ],
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0F172A),
                ),
                decoration: InputDecoration(
                  prefixText: '₹ ',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              const Text(
                'DESCRIPTIVE NOTES',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF475569),
                ),
              ),
              const SizedBox(height: 6),
              TextField(
                controller: notesController,
                maxLines: 2,
                style: const TextStyle(fontSize: 13, color: Color(0xFF0F172A)),
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {
                    final newTitle = titleController.text.trim();
                    final newTarget =
                        double.tryParse(targetController.text.trim()) ??
                        (wallet['target'] as double);
                    final newNotes = notesController.text.trim();

                    if (newTitle.isEmpty) {
                      AppSnackbar.show(
                        context,
                        'Please enter a purpose / container name',
                        type: SnackType.warning,
                      );
                      return;
                    }
                    if (newTarget <= 0) {
                      AppSnackbar.show(
                        context,
                        'Please enter a target amount greater than ₹0',
                        type: SnackType.warning,
                      );
                      return;
                    }
                    if (newTarget > kMaxAllowedAmount) {
                      AppSnackbar.show(
                        context,
                        'Target cap cannot exceed $kMaxAllowedAmountText',
                        type: SnackType.warning,
                      );
                      return;
                    }

                    if (newTarget < (wallet['saved'] as double)) {
                      AppSnackbar.show(
                        context,
                        'Target ceiling cannot be less than already saved amount (₹${_formatCurrency(wallet['saved'] as double)})',
                        type: SnackType.warning,
                      );
                      return;
                    }

                    setState(() {
                      wallet['title'] = newTitle;
                      wallet['target'] = newTarget;
                      wallet['notes'] = newNotes;
                      final saved = wallet['saved'] as double;
                      if (saved >= newTarget && wallet['isClaimed'] != true) {
                        wallet['status'] = 'TARGET MET';
                        wallet['statusColor'] = const Color(0xFFE11D48);
                      } else if (saved < newTarget) {
                        wallet['status'] = 'IN PROGRESS';
                        wallet['statusColor'] = const Color(0xFF059669);
                        wallet['isClaimed'] = false;
                      }
                    });
                    AppSnackbar.show(
                      context,
                      "Purpose wallet '$newTitle' updated successfully!",
                      type: SnackType.success,
                    );
                    Navigator.pop(ctx);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0F5B2E),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Save Changes',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  void _deleteWallet(int index) {
    final title = _wallets[index]['title'] as String;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          'Delete Purpose Wallet',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        content: Text(
          "Are you sure you want to delete '$title'? This action cannot be undone.",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text(
              'Cancel',
              style: TextStyle(color: Color(0xFF64748B)),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _wallets.removeAt(index);
              });
              Navigator.pop(ctx);
              AppSnackbar.show(
                context,
                "Purpose wallet '$title' deleted.",
                type: SnackType.info,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text(
              'Delete',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7FAF8),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth < 760;
          return SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              isMobile ? 16 : 24,
              isMobile ? 16 : 20,
              isMobile ? 16 : 24,
              32,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildPageHeader(isMobile),
                if (_searchOpen) ...[
                  const SizedBox(height: 12),
                  TextField(
                    autofocus: true,
                    onChanged: (value) => setState(
                      () => _searchQuery = value.trim().toLowerCase(),
                    ),
                    style: const TextStyle(fontSize: 13),
                    decoration: InputDecoration(
                      hintText: 'Search purpose wallets',
                      hintStyle: const TextStyle(
                        fontSize: 12.5,
                        color: Color(0xFF94A3B8),
                      ),
                      prefixIcon: const Icon(LucideIcons.search, size: 16),
                      filled: true,
                      fillColor: Colors.white,
                      isDense: true,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 11,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(color: Color(0xFFE5ECE7)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(color: Color(0xFFE5ECE7)),
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 18),
                _buildSummaryGrid(constraints.maxWidth - (isMobile ? 32 : 48)),
                const SizedBox(height: 20),
                _buildFilterBar(isMobile),
                const SizedBox(height: 16),
                if (_filteredWallets.isEmpty)
                  _buildEmptyStateCard(context, isMobile)
                else
                  _buildWalletCardsSection(isMobile),
              ],
            ),
          );
        },
      ),
    );
  }

  void _showSetupWallet() {
    showDialog<void>(
      context: context,
      barrierColor: const Color(0x66064E3B),
      builder: (_) => SetupTargetWalletDialog(onWalletCreated: _addNewWallet),
    );
  }

  Widget _buildPageHeader(bool isMobile) {
    final heading = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: const Color(0xFF17633D),
                borderRadius: BorderRadius.circular(11),
              ),
              child: const Icon(
                LucideIcons.target,
                color: Colors.white,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Flexible(
              child: Text(
                'Segregation Wallets',
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: isMobile ? 20 : 22,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF07543D),
                  letterSpacing: -0.3,
                ),
              ),
            ),
            const SizedBox(width: 4),
            IconButton(
              tooltip: _searchOpen ? 'Close wallet search' : 'Search wallets',
              onPressed: () => setState(() {
                _searchOpen = !_searchOpen;
                if (!_searchOpen) _searchQuery = '';
              }),
              visualDensity: VisualDensity.compact,
              icon: Icon(
                _searchOpen ? LucideIcons.x : LucideIcons.search,
                color: const Color(0xFF64748B),
                size: 16,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        const Text(
          'Create target-based wallets to isolate and secure funds for specific business needs.',
          style: TextStyle(
            fontSize: 12.5,
            height: 1.4,
            color: Color(0xFF64748B),
          ),
        ),
      ],
    );
    final button = ElevatedButton.icon(
      onPressed: _showSetupWallet,
      icon: const Icon(LucideIcons.plus, size: 15),
      label: const Text(
        'Setup Purpose Wallet',
        style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF17633D),
        foregroundColor: Colors.white,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
    if (isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [heading, const SizedBox(height: 14), button],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(child: heading),
        const SizedBox(width: 16),
        button,
      ],
    );
  }

  Widget _buildSummaryGrid(double availableWidth) {
    final saved = _wallets.fold<double>(
      0,
      (s, w) => s + (w['saved'] as double),
    );
    final target = _wallets.fold<double>(
      0,
      (s, w) => s + (w['target'] as double),
    );
    final progress = target > 0
        ? ((saved / target).clamp(0.0, 1.0) * 100).toInt()
        : 0;
    final stats = <(String, String, IconData, Color, Color)>[
      (
        'TARGET WALLETS ACTIVE',
        '${_wallets.length}',
        LucideIcons.target,
        const Color(0xFF17633D),
        const Color(0xFFE8F7EE),
      ),
      (
        'TOTAL ISOLATED FUNDS',
        '₹${_formatCurrency(saved)}',
        LucideIcons.indianRupee,
        const Color(0xFF10B981),
        const Color(0xFFDCFCE7),
      ),
      (
        'GOAL COMPLETION TARGET',
        '₹${_formatCurrency(target)}',
        LucideIcons.trendingUp,
        const Color(0xFF2563EB),
        const Color(0xFFEFF6FF),
      ),
      (
        'TARGET ACCOMPLISHMENT',
        '$progress%',
        LucideIcons.sparkles,
        const Color(0xFFD97706),
        const Color(0xFFFEF3C7),
      ),
    ];
    final columns = availableWidth >= 1000
        ? 4
        : availableWidth >= 520
        ? 2
        : 1;
    final width = (availableWidth - (columns - 1) * 14) / columns;
    return Wrap(
      spacing: 14,
      runSpacing: 12,
      children: stats
          .map(
            (s) => Container(
              width: width,
              constraints: const BoxConstraints(minHeight: 78),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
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
                          s.$1,
                          style: const TextStyle(
                            fontSize: 10.5,
                            height: 1.35,
                            letterSpacing: 0.4,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF64748B),
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          s.$2,
                          style: const TextStyle(
                            fontSize: 19,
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
                      color: s.$5,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(s.$3, size: 18, color: s.$4),
                  ),
                ],
              ),
            ),
          )
          .toList(),
    );
  }

  List<Map<String, dynamic>> get _filteredWallets {
    return _wallets.where((w) {
      final claimed = w['isClaimed'] == true;
      final met = (w['saved'] as double) >= (w['target'] as double);
      final matchesFilter = switch (_selectedFilter) {
        'growing' => !met && !claimed,
        'met' => met && !claimed,
        'claimed' => claimed,
        _ => true,
      };
      final matchesSearch =
          _searchQuery.isEmpty ||
          (w['title'] as String).toLowerCase().contains(_searchQuery) ||
          (w['notes'] as String).toLowerCase().contains(_searchQuery);
      return matchesFilter && matchesSearch;
    }).toList();
  }

  Widget _buildFilterBar(bool isMobile) {
    final growingCount = _wallets
        .where(
          (w) =>
              (w['saved'] as double) < (w['target'] as double) &&
              w['isClaimed'] != true,
        )
        .length;
    final metCount = _wallets
        .where(
          (w) =>
              (w['saved'] as double) >= (w['target'] as double) &&
              w['isClaimed'] != true,
        )
        .length;
    final claimedCount = _wallets.where((w) => w['isClaimed'] == true).length;

    final filters = [
      {'id': 'all', 'label': 'All Containers', 'count': _wallets.length},
      {'id': 'growing', 'label': 'In Progress', 'count': growingCount},
      {'id': 'met', 'label': 'Target Met', 'count': metCount},
      {'id': 'claimed', 'label': 'Claimed', 'count': claimedCount},
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: filters.map((f) {
          final isSelected = _selectedFilter == f['id'];
          return Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: InkWell(
              onTap: () {
                setState(() {
                  _selectedFilter = f['id'] as String;
                });
              },
              borderRadius: BorderRadius.circular(24),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: isSelected ? const Color(0xFF17633D) : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSelected
                        ? const Color(0xFF17633D)
                        : const Color(0xFFE2E8F0),
                  ),
                ),
                child: Row(
                  children: [
                    Text(
                      "${f['label']} [${f['count']}]",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: isSelected
                            ? FontWeight.w700
                            : FontWeight.w600,
                        color: isSelected
                            ? Colors.white
                            : const Color(0xFF475569),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildWalletCardsSection(bool isMobile) {
    final displayedWallets = _filteredWallets;

    final cardWidgets = displayedWallets.map((w) {
      final originalIndex = _wallets.indexOf(w);
      final isClaimed = w['isClaimed'] == true;
      final saved = w['saved'] as double;
      final target = w['target'] as double;
      final isTargetMet = saved >= target;

      final String statusText;
      final Color statusColor;
      final Color statusBgColor;
      final IconData statusIcon;

      if (isClaimed) {
        statusText = 'FULLY CLAIMED';
        statusColor = const Color(0xFF2563EB);
        statusBgColor = const Color(0xFFEFF6FF);
        statusIcon = LucideIcons.checkCheck;
      } else if (isTargetMet) {
        statusText = 'TARGET MET';
        statusColor = const Color(0xFFE11D48);
        statusBgColor = const Color(0xFFFFF1F2);
        statusIcon = LucideIcons.trophy;
      } else {
        statusText = 'IN PROGRESS';
        statusColor = const Color(0xFF059669);
        statusBgColor = const Color(0xFFECFDF5);
        statusIcon = LucideIcons.sprout;
      }

      final percent = target > 0 ? (saved / target).clamp(0.0, 1.0) : 0.0;
      final percentDisplay = (percent * 100).toInt();

      return Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE5E7EB)),
          boxShadow: const [],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Status Accent Bar
            Container(
              height: 3.5,
              width: double.infinity,
              decoration: BoxDecoration(
                color: statusColor,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 14),

            // Header Row: Avatar, Title, Status & Actions
            Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: statusBgColor,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: statusColor.withValues(alpha: 0.2),
                    ),
                  ),
                  child: Icon(statusIcon, color: statusColor, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        w['title'] as String,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF0F172A),
                          letterSpacing: -0.3,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 3),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2.5,
                        ),
                        decoration: BoxDecoration(
                          color: statusBgColor,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          statusText,
                          style: TextStyle(
                            color: statusColor,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                PopupMenuButton<String>(
                  icon: const Icon(
                    LucideIcons.moreVertical,
                    size: 18,
                    color: Color(0xFF64748B),
                  ),
                  color: Colors.white,
                  elevation: 8,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  offset: const Offset(0, 40),
                  onSelected: (value) {
                    if (value == 'add') {
                      _openAddCashDialog(originalIndex);
                    } else if (value == 'claim') {
                      _showConfirmClaimSheet(originalIndex);
                    } else if (value == 'edit') {
                      _openEditWalletDialog(originalIndex);
                    } else if (value == 'delete') {
                      _deleteWallet(originalIndex);
                    }
                  },
                  itemBuilder: (ctx) => [
                    if (!isTargetMet && !isClaimed)
                      const PopupMenuItem<String>(
                        value: 'add',
                        child: Row(
                          children: [
                            Icon(
                              LucideIcons.plusCircle,
                              size: 16,
                              color: Color(0xFF059669),
                            ),
                            SizedBox(width: 12),
                            Text(
                              'Deposit Cash',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF0F172A),
                              ),
                            ),
                          ],
                        ),
                      ),
                    if (isTargetMet && !isClaimed)
                      const PopupMenuItem<String>(
                        value: 'claim',
                        child: Row(
                          children: [
                            Icon(
                              LucideIcons.trophy,
                              size: 16,
                              color: Color(0xFFE11D48),
                            ),
                            SizedBox(width: 12),
                            Text(
                              'Claim Goal',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFFE11D48),
                              ),
                            ),
                          ],
                        ),
                      ),
                    const PopupMenuItem<String>(
                      value: 'edit',
                      child: Row(
                        children: [
                          Icon(
                            LucideIcons.pencil,
                            size: 16,
                            color: Color(0xFF3B82F6),
                          ),
                          SizedBox(width: 12),
                          Text(
                            'Edit Container',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF0F172A),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const PopupMenuItem<String>(
                      value: 'delete',
                      child: Row(
                        children: [
                          Icon(LucideIcons.trash2, size: 16, color: Colors.red),
                          SizedBox(width: 12),
                          Text(
                            'Delete',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: Colors.red,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 10),

            // Notes / Rationale
            Text(
              w['notes'] as String,
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF64748B),
                height: 1.3,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 14),

            // Allocation Metrics Split Container
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Saved Allocated',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF64748B),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '₹ ${_formatCurrency(saved)}',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF059669),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 1,
                    height: 32,
                    color: const Color(0xFFCBD5E1),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Target Ceiling',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF64748B),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '₹ ${_formatCurrency(target)}',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF0F172A),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // Goal Progress Bar & Dynamic Status Label
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  isClaimed
                      ? 'Goal Extracted to Reserves'
                      : isTargetMet
                      ? 'Target Achieved 🎉'
                      : '₹${_formatCurrency(target - saved)} remaining',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: isClaimed
                        ? const Color(0xFF2563EB)
                        : isTargetMet
                        ? const Color(0xFFE11D48)
                        : const Color(0xFF64748B),
                  ),
                ),
                Text(
                  '$percentDisplay%',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    color: statusColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: LinearProgressIndicator(
                value: percent,
                minHeight: 7,
                backgroundColor: const Color(0xFFE2E8F0),
                valueColor: AlwaysStoppedAnimation<Color>(statusColor),
              ),
            ),
            const SizedBox(height: 18),

            // Bottom Action Area
            if (isClaimed) ...[
              Container(
                height: 42,
                width: double.infinity,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: const Color(0xFFEFF6FF),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: const Color(0xFFBFDBFE)),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      LucideIcons.checkCheck,
                      size: 15,
                      color: Color(0xFF2563EB),
                    ),
                    SizedBox(width: 7),
                    Text(
                      'Fully Claimed & Released to Reserves',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1D4ED8),
                      ),
                    ),
                  ],
                ),
              ),
            ] else if (isTargetMet) ...[
              SizedBox(
                height: 42,
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => _showConfirmClaimSheet(originalIndex),
                  icon: const Icon(LucideIcons.trophy, size: 15),
                  label: Text(
                    'Claim Goal! (₹${_formatCurrency(saved)})',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE11D48),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 11),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
            ] else ...[
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () => _openAddCashDialog(originalIndex),
                      icon: const Icon(LucideIcons.plus, size: 14),
                      label: const Text(
                        'Add Cash',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFECFDF5),
                        foregroundColor: const Color(0xFF059669),
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 11),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                          side: const BorderSide(color: Color(0xFFA7F3D0)),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Container(
                      height: 42,
                      alignment: Alignment.center,
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            LucideIcons.lock,
                            size: 13,
                            color: Color(0xFF94A3B8),
                          ),
                          const SizedBox(width: 5),
                          Flexible(
                            child: Text(
                              '₹${_formatCurrency(target - saved)} left',
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF64748B),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      );
    }).toList();

    if (isMobile) {
      return Column(
        children: cardWidgets
            .map(
              (c) => Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: c,
              ),
            )
            .toList(),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final cardWidth = (constraints.maxWidth - 20) / 2;
        return Wrap(
          spacing: 20,
          runSpacing: 20,
          children: cardWidgets
              .map((c) => SizedBox(width: cardWidth, child: c))
              .toList(),
        );
      },
    );
  }

  Widget _buildEmptyStateCard(BuildContext context, bool isMobile) {
    final filtered = _wallets.isNotEmpty;
    return Container(
      width: double.infinity,
      constraints: BoxConstraints(minHeight: isMobile ? 240 : 280),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 32,
        vertical: 44,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5ECE7)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: const Color(0xFFE8F7EE),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              LucideIcons.wallet,
              color: Color(0xFF17633D),
              size: 22,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            filtered ? 'No Matching Wallets' : 'No Segregated Wallets',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: Color(0xFF0F172A),
            ),
          ),
          const SizedBox(height: 8),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Text(
              filtered
                  ? 'No segregated wallets match this filter.'
                  : 'Setup isolated purpose-driven buckets! For example, reserve money sequentially to buy future equipment, specialized stationery, or tax deposits.',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12.5,
                height: 1.5,
                color: Color(0xFF64748B),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
