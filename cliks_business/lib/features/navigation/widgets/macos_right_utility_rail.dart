import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../core/navigation/navigation_provider.dart';
import '../../../widgets/calculator/beta_calculator.dart';
import '../../bit_tool/models/bit_tool_models.dart';
import '../../bit_tool/providers/bit_tool_provider.dart';

final macosBetaAppsVisibleProvider = StateProvider<bool>((ref) => false);

class MacOSRightUtilityRail extends ConsumerStatefulWidget {
  const MacOSRightUtilityRail({super.key});

  @override
  ConsumerState<MacOSRightUtilityRail> createState() =>
      _MacOSRightUtilityRailState();
}

class _RailToolSpec {
  const _RailToolSpec({
    required this.id,
    required this.icon,
    required this.tooltip,
    required this.bgColor,
    required this.iconColor,
  });

  final String id;
  final IconData icon;
  final String tooltip;
  final Color bgColor;
  final Color iconColor;
}

class _MacOSRightUtilityRailState extends ConsumerState<MacOSRightUtilityRail> {
  // Exact 7 tools per documentation:
  // 'beta', 'calendar', 'calculator', 'contacts', 'keyboard', 'notes', 'weather'
  static const List<_RailToolSpec> _railToolSpecs = [
    _RailToolSpec(
      id: 'calendar',
      icon: LucideIcons.calendar,
      tooltip: 'Calendar',
      bgColor: Color(0xFFFEF3C7),
      iconColor: Color(0xFFD97706),
    ),
    _RailToolSpec(
      id: 'calculator',
      icon: LucideIcons.calculator,
      tooltip: 'Calculator',
      bgColor: Color(0xFFD1FAE5),
      iconColor: Color(0xFF059669),
    ),
    _RailToolSpec(
      id: 'contacts',
      icon: LucideIcons.users,
      tooltip: 'Contacts',
      bgColor: Color(0xFFDBEAFE),
      iconColor: Color(0xFF2563EB),
    ),
    _RailToolSpec(
      id: 'keyboard',
      icon: LucideIcons.keyboard,
      tooltip: 'Keyboard',
      bgColor: Color(0xFFF3E8FF),
      iconColor: Color(0xFF7C3AED),
    ),
    _RailToolSpec(
      id: 'notes',
      icon: LucideIcons.squarePen,
      tooltip: 'Notes',
      bgColor: Color(0xFFFEF9C3),
      iconColor: Color(0xFFCA8A04),
    ),
    _RailToolSpec(
      id: 'weather',
      icon: LucideIcons.cloudSun,
      tooltip: 'Weather',
      bgColor: Color(0xFFE0F2FE),
      iconColor: Color(0xFF0284C7),
    ),
  ];

  String? _activeTool;
  bool? _isEditingPins;
  Set<String>? _pinnedTools;
  int _betaTab = 0; // 0 = FAVORITES, 1 = RECENT

  static const Set<String> _defaultPinnedTools = {
    'calendar',
    'calculator',
    'contacts',
    'keyboard',
    'notes',
    'weather',
  };

  bool get _editingPins => _isEditingPins ?? false;

  Set<String> get _activePinnedTools =>
      _pinnedTools ??= Set<String>.from(_defaultPinnedTools);
  DateTime _selectedCalendarDate = DateTime.now();

  final TextEditingController _contactSearchController =
      TextEditingController();

  // Local on-screen keyboard buffer (zero API calls)
  String _keyboardBuffer = '';
  bool _keyboardShift = false;
  bool _keyboardSymbols = false;

  // In-panel modal states (kept strictly inside the right-side Bit Tool panel)
  bool _showCalendarModal = false;
  int _calendarModalTab = 0; // 0 = Event, 1 = Reminder, 2 = Note
  final TextEditingController _calTitleCtrl = TextEditingController();
  final TextEditingController _calDescCtrl = TextEditingController();
  final TextEditingController _calTimeCtrl = TextEditingController(
    text: '10:00 AM',
  );

  bool _showContactModal = false;
  BitToolContact? _editingContact;
  final TextEditingController _contactNameCtrl = TextEditingController();
  final TextEditingController _contactEmailCtrl = TextEditingController();
  final TextEditingController _contactPhoneCtrl = TextEditingController();
  String _contactRole = 'Customer';
  static const List<String> _contactRoles = [
    'Customer',
    'Supplier',
    'Colleague',
    'Advisor',
    'Auditor',
    'Other',
  ];

  bool _showNoteModal = false;
  BitToolNote? _editingNote;
  final TextEditingController _noteTitleCtrl = TextEditingController();
  final TextEditingController _noteContentCtrl = TextEditingController();
  String _noteColorHex = '#FFFFFF';
  bool _notePinned = false;

  @override
  void initState() {
    super.initState();
    _activeTool = 'beta';
    _syncBetaLogoAssets();
    Future.microtask(() {
      if (!mounted) return;
      ref.read(bitToolConnectionProvider.notifier).checkConnection();
    });
  }

  void _syncBetaLogoAssets() {
    // Cross-platform asset loading without hardcoded paths
  }

  @override
  void dispose() {
    _contactSearchController.dispose();
    _calTitleCtrl.dispose();
    _calDescCtrl.dispose();
    _calTimeCtrl.dispose();
    _contactNameCtrl.dispose();
    _contactEmailCtrl.dispose();
    _contactPhoneCtrl.dispose();
    _noteTitleCtrl.dispose();
    _noteContentCtrl.dispose();
    super.dispose();
  }

  Future<void> _launchWebUrl(String url) async {
    try {
      const channel = MethodChannel('com.cliks.business/url_launcher');
      final result = await channel.invokeMethod<bool>('openUrl', {'url': url});
      if (result == true) return;
    } catch (_) {}

    try {
      if (Platform.isMacOS) {
        final res = await Process.run('open', [url]);
        if (res.exitCode == 0) return;
        await Process.run('/usr/bin/open', [url]);
      }
    } catch (e) {
      debugPrint('Error launching web URL: $e');
    }
  }

  Widget _buildLogoImage(
    String fileName, {
    double? width,
    double? height,
    BoxFit fit = BoxFit.contain,
    Color? color,
  }) {
    final clean = fileName.trim().replaceAll(' ', '');
    return _buildFallbackAsset(clean, width, height, fit, color);
  }

  Widget _buildFallbackAsset(
    String fileName,
    double? width,
    double? height,
    BoxFit fit,
    Color? color,
  ) {
    final clean = fileName.trim().replaceAll(' ', '');
    return Image.asset(
      'assets/$clean',
      width: width,
      height: height,
      fit: fit,
      color: color,
      filterQuality: FilterQuality.high,
      colorBlendMode: color != null ? BlendMode.srcIn : null,
      errorBuilder: (ctx, err, stack) {
        return Image.asset(
          'assets/images/$clean',
          width: width,
          height: height,
          fit: fit,
          color: color,
          filterQuality: FilterQuality.high,
          colorBlendMode: color != null ? BlendMode.srcIn : null,
          errorBuilder: (ctx2, err2, stack2) {
            return Image.asset(
              'assets/icons_images_reference/$clean',
              width: width,
              height: height,
              fit: fit,
              color: color,
              filterQuality: FilterQuality.high,
              colorBlendMode: color != null ? BlendMode.srcIn : null,
              errorBuilder: (ctx3, err3, stack3) {
                return Icon(
                  LucideIcons.wrench,
                  size: (width ?? 24) * 0.85,
                  color: color ?? const Color(0xFF2563EB),
                );
              },
            );
          },
        );
      },
    );
  }

  void _toggleTool(String tool) {
    final willOpen = _activeTool != tool;
    setState(() {
      _activeTool = willOpen ? tool : null;
      _showCalendarModal = false;
      _showContactModal = false;
      _showNoteModal = false;
    });
    if (willOpen) {
      _loadToolData(tool);
    }
  }

  Widget _buildInPanelModalOverlay({
    required VoidCallback onDismiss,
    required Widget child,
  }) {
    return Positioned.fill(
      child: GestureDetector(
        onTap: onDismiss,
        child: Container(
          color: Colors.black.withValues(alpha: 0.28),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          alignment: Alignment.center,
          child: GestureDetector(
            onTap: () {},
            child: SingleChildScrollView(child: child),
          ),
        ),
      ),
    );
  }

  void _loadToolData(String tool) {
    switch (tool) {
      case 'calendar':
        ref
            .read(bitToolCalendarProvider.notifier)
            .loadForMonth(_selectedCalendarDate);
        break;
      case 'calculator':
        ref.read(bitToolCalculatorProvider.notifier).loadSessions();
        break;
      case 'contacts':
        ref.read(bitToolContactsProvider.notifier).loadContacts();
        break;
      case 'notes':
        ref.read(bitToolNotesProvider.notifier).loadNotes();
        break;
      case 'weather':
        final city = ref.read(bitToolCityWeatherProvider).selectedCity;
        ref.read(bitToolCityWeatherProvider.notifier).loadCity(city);
        break;
      default:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(macosBetaAppsVisibleProvider, (prev, next) {
      if (next && _activeTool == null) {
        setState(() => _activeTool = 'beta');
      } else if (!next && _activeTool != null) {
        setState(() => _activeTool = null);
      }
    });

    final hasOpenPanel = _activeTool != null;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Slide-out Drawer Panel (only visible when a tool is selected)
        if (hasOpenPanel)
          AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            width: 320,
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(left: BorderSide(color: Color(0xFFE5E7EB))),
            ),
            child: _buildPanelContent(),
          ),

        // Slim Pinned Vertical Utility Rail (54px width)
        Container(
          width: 54,
          decoration: const BoxDecoration(
            color: Colors.white,
            border: Border(left: BorderSide(color: Color(0xFFE5E7EB))),
          ),
          child: Column(
            children: [
              const SizedBox(height: 12),

              // 1. Beta Apps Button (HD Squircle Leaf)
              _buildBetaRailButton(),
              if (_editingPins) ...[
                const SizedBox(height: 8),
                const Text(
                  'EDIT PINS',
                  style: TextStyle(
                    fontSize: 8,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF64748B),
                    letterSpacing: 0.4,
                  ),
                ),
              ],
              const SizedBox(height: 10),

              // 2-7. Pinned Utility Tools + Add / Save Pins Control
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      for (final spec in (_editingPins
                          ? _railToolSpecs
                          : _railToolSpecs.where(
                              (t) => _activePinnedTools.contains(t.id),
                            ))) ...[
                        if (_editingPins)
                          Builder(
                            builder: (_) {
                              final isPinned =
                                  _activePinnedTools.contains(spec.id);
                              return _buildRailBoxBtn(
                                tool: spec.id,
                                icon: spec.icon,
                                tooltip: spec.tooltip,
                                bgColor: isPinned
                                    ? spec.bgColor
                                    : const Color(0xFFF8FAFC),
                                iconColor: isPinned
                                    ? spec.iconColor
                                    : const Color(0xFF94A3B8),
                                border: Border.all(
                                  color: isPinned
                                      ? spec.iconColor
                                      : const Color(0xFFE2E8F0),
                                  width: isPinned ? 1.5 : 1,
                                ),
                                customTap: () => _toggleToolPin(spec.id),
                              );
                            },
                          )
                        else
                          _buildRailBoxBtn(
                            tool: spec.id,
                            icon: spec.icon,
                            tooltip: spec.tooltip,
                            bgColor: spec.bgColor,
                            iconColor: spec.iconColor,
                          ),
                        const SizedBox(height: 10),
                      ],
                      if (_editingPins)
                        _buildRailActionBtn(
                          icon: LucideIcons.check,
                          tooltip: 'Save Pins',
                          bgColor: const Color(0xFF10B981),
                          iconColor: Colors.white,
                          borderColor: const Color(0xFF10B981),
                          onTap: () => setState(() => _isEditingPins = false),
                        )
                      else
                        _buildRailActionBtn(
                          icon: Icons.add,
                          tooltip: 'Customize Pins',
                          bgColor: Colors.white,
                          iconColor: const Color(0xFF64748B),
                          borderColor: const Color(0xFFE2E8F0),
                          onTap: () => setState(() => _isEditingPins = true),
                        ),
                      const SizedBox(height: 8),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 6),

              // Bottom Edit Bit-Tools & Settings Icons
              _buildRailActionBtn(
                icon: LucideIcons.squarePen,
                tooltip: 'Edit Pins',
                bgColor: _editingPins
                    ? const Color(0xFFEFF6FF)
                    : const Color(0xFFF8FAFC),
                iconColor: _editingPins
                    ? const Color(0xFF2563EB)
                    : const Color(0xFF475569),
                borderColor: _editingPins
                    ? const Color(0xFF93C5FD)
                    : const Color(0xFFE2E8F0),
                onTap: () => setState(() => _isEditingPins = !_editingPins),
              ),
              const SizedBox(height: 8),
              _buildRailActionBtn(
                icon: LucideIcons.slidersVertical,
                tooltip: 'Settings',
                bgColor: const Color(0xFFF8FAFC),
                iconColor: const Color(0xFF475569),
                borderColor: const Color(0xFFE2E8F0),
                onTap: () => ref
                    .read(navigationProvider.notifier)
                    .setRoute(AppRoute.settings),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ],
    );
  }

  // --- Vertical Rail Button Builders ---

  Widget _buildBetaImageHD({
    double? width,
    double? height,
    BoxFit fit = BoxFit.contain,
  }) {
    return Image.asset(
      'assets/beta_logo.png',
      width: width,
      height: height,
      fit: fit,
      filterQuality: FilterQuality.high,
      errorBuilder: (ctx, err, stack) => const Center(
        child: Text(
          'B',
          style: TextStyle(
            color: Color(0xFF1D4ED8),
            fontWeight: FontWeight.w900,
            fontSize: 16,
          ),
        ),
      ),
    );
  }

  Widget _buildBetaLogoHD({
    double size = 38,
    double logoPadding = 4,
    bool isActive = false,
  }) {
    final radius = size > 30 ? 10.0 : 7.0;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(
          color: isActive ? const Color(0xFF2563EB) : const Color(0xFFE2E8F0),
          width: isActive ? 1.8 : 1.0,
        ),
        boxShadow: [
          BoxShadow(
            color: isActive
                ? const Color(0xFF2563EB).withValues(alpha: 0.25)
                : Colors.black.withValues(alpha: 0.04),
            blurRadius: isActive ? 6 : 3,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      padding: EdgeInsets.all(logoPadding),
      alignment: Alignment.center,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(size > 30 ? 6 : 4),
        child: _buildBetaImageHD(fit: BoxFit.contain),
      ),
    );
  }

  Widget _buildBetaRailButton() {
    final isActive = _activeTool == 'beta';
    return Tooltip(
      message: 'Beta Apps',
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: () => _toggleTool('beta'),
          child: _buildBetaLogoHD(size: 38, logoPadding: 4, isActive: isActive),
        ),
      ),
    );
  }

  void _toggleToolPin(String toolId) {
    setState(() {
      final pinned = _activePinnedTools;
      if (pinned.contains(toolId)) {
        if (pinned.length > 1) {
          pinned.remove(toolId);
          if (_activeTool == toolId) {
            _activeTool = 'beta';
          }
        }
      } else {
        pinned.add(toolId);
      }
    });
  }

  Widget _buildRailActionBtn({
    required IconData icon,
    required String tooltip,
    required Color bgColor,
    required Color iconColor,
    required Color borderColor,
    required VoidCallback onTap,
  }) {
    return Tooltip(
      message: tooltip,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: borderColor, width: 1),
            ),
            alignment: Alignment.center,
            child: Icon(icon, color: iconColor, size: 17),
          ),
        ),
      ),
    );
  }

  Widget _buildRailBoxBtn({
    required String tool,
    required IconData icon,
    required String tooltip,
    required Color bgColor,
    required Color iconColor,
    Border? border,
    VoidCallback? customTap,
  }) {
    final isActive = _activeTool == tool;

    return Tooltip(
      message: tooltip,
      child: GestureDetector(
        onTap: customTap ?? () => _toggleTool(tool),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: isActive ? bgColor.withValues(alpha: 0.9) : bgColor,
            borderRadius: BorderRadius.circular(10),
            border:
                border ??
                Border.all(
                  color: isActive ? iconColor : Colors.transparent,
                  width: 1.5,
                ),
            boxShadow: isActive
                ? [
                    BoxShadow(
                      color: iconColor.withValues(alpha: 0.2),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          alignment: Alignment.center,
          child: Icon(icon, color: iconColor, size: 18),
        ),
      ),
    );
  }

  // --- Main Panel Content Switcher ---

  Widget _buildPanelContent() {
    switch (_activeTool) {
      case 'beta':
        return _buildBetaPanel();
      case 'calendar':
        return _buildCalendarPanel();
      case 'calculator':
        return _buildCalculatorPanel();
      case 'contacts':
        return _buildContactsPanel();
      case 'keyboard':
        return _buildKeyboardPanel();
      case 'notes':
        return _buildNotesPanel();
      case 'weather':
        return _buildWeatherPanel();
      default:
        return const SizedBox.shrink();
    }
  }

  // --- Beta Drawer Panel (Image 2) ---

  Widget _buildBetaPanel() {
    return Column(
      children: [
        // Header: BETA title, Edit button, X button
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 12, 12),
          child: Row(
            children: [
              _buildBetaLogoHD(size: 28, logoPadding: 3, isActive: true),
              const SizedBox(width: 8),
              const Text(
                'BETA',
                style: TextStyle(
                  color: Color(0xFF1D4ED8),
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.5,
                ),
              ),
              const Spacer(),
              // Edit button
              InkWell(
                onTap: () {
                  ref
                      .read(navigationProvider.notifier)
                      .setModule(AppModule.books);
                  ref
                      .read(navigationProvider.notifier)
                      .setRoute(AppRoute.settings);
                },
                borderRadius: BorderRadius.circular(14),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: const Color(0xFFE5E7EB)),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        LucideIcons.pencil,
                        size: 12,
                        color: Color(0xFF374151),
                      ),
                      SizedBox(width: 4),
                      Text(
                        'Edit',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF374151),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 4),
              // Close button
              IconButton(
                icon: const Icon(
                  LucideIcons.x,
                  size: 18,
                  color: Color(0xFF6B7280),
                ),
                onPressed: () {
                  setState(() => _activeTool = null);
                },
                tooltip: 'Close panel',
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
            ],
          ),
        ),

        const Divider(height: 1, color: Color(0xFFF3F4F6)),

        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
          child: _buildCloudStatusPill(),
        ),

        // Scrollable Body
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Underline Tabs: FAVORITES | RECENT
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                  child: Row(
                    children: [
                      _buildUnderlineTab('FAVORITES', 0),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 14),
                        child: Text(
                          '|',
                          style: TextStyle(
                            color: Color(0xFFE5E7EB),
                            fontSize: 13,
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                      ),
                      _buildUnderlineTab('RECENT', 1),
                    ],
                  ),
                ),

                // Favorites Content
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFAFAFA),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFF1F5F9)),
                  ),
                  child: Center(
                    child: Text(
                      _betaTab == 0 ? 'No favorites' : 'No recent items',
                      style: const TextStyle(
                        color: Color(0xFF9CA3AF),
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),

                // BASE section header
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: Row(
                    children: const [
                      Text(
                        'BASE',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF374151),
                          letterSpacing: 0.5,
                        ),
                      ),
                      Spacer(),
                      Text(
                        'PUBLIC  |  BUSINESS',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF9CA3AF),
                          letterSpacing: 0.4,
                        ),
                      ),
                    ],
                  ),
                ),

                // Apps Grid (Cliks, BNXmail, Bit-Tool, B2Auth, CliksBus...)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      _buildAppLauncherTile(
                        label: 'Cliks',
                        iconWidget: Container(
                          width: 46,
                          height: 46,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: const Color(0xFFE5E7EB)),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.03),
                                blurRadius: 4,
                                offset: const Offset(0, 1),
                              ),
                            ],
                          ),
                          alignment: Alignment.center,
                          child: SizedBox(
                            width: 30,
                            height: 30,
                            child: ClipOval(
                              child: Transform.scale(
                                scale: 1.20,
                                child: _buildLogoImage(
                                  'cliks_logo.png',
                                  width: 30,
                                  height: 30,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                        ),
                        onTap: () {
                          _launchWebUrl('https://cliks.co.in');
                        },
                      ),
                      _buildAppLauncherTile(
                        label: 'BNXmail',
                        iconWidget: Container(
                          width: 46,
                          height: 46,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: const Color(0xFFE5E7EB)),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.03),
                                blurRadius: 4,
                                offset: const Offset(0, 1),
                              ),
                            ],
                          ),
                          alignment: Alignment.center,
                          child: SizedBox(
                            width: 28,
                            height: 28,
                            child: _buildLogoImage(
                              'bnx_mail_logo.png',
                              width: 28,
                              height: 28,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        onTap: () {
                          _launchWebUrl('https://mail.bnxmail.com');
                        },
                      ),
                      _buildAppLauncherTile(
                        label: 'Bit-Tool',
                        iconWidget: Container(
                          width: 46,
                          height: 46,
                          clipBehavior: Clip.antiAlias,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFEFCE8),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: const Color(0xFFE5E7EB)),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.03),
                                blurRadius: 4,
                                offset: const Offset(0, 1),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(11),
                            child: Image.asset(
                              'assets/images/bit_tool_icon.png',
                              width: 46,
                              height: 46,
                              fit: BoxFit.cover,
                              filterQuality: FilterQuality.high,
                              errorBuilder: (context, error, stackTrace) =>
                                  const Icon(
                                    LucideIcons.wrench,
                                    color: Color(0xFFF59E0B),
                                    size: 22,
                                  ),
                            ),
                          ),
                        ),
                        onTap: () {
                          _launchWebUrl('https://bit-tool.com/');
                        },
                      ),
                      _buildAppLauncherTile(
                        label: 'B2Auth',
                        iconWidget: Container(
                          width: 46,
                          height: 46,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: const Color(0xFFE5E7EB)),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.03),
                                blurRadius: 4,
                                offset: const Offset(0, 1),
                              ),
                            ],
                          ),
                          alignment: Alignment.center,
                          child: SizedBox(
                            width: 28,
                            height: 28,
                            child: Image.asset(
                              'assets/images/b2auth_logo.png',
                              width: 28,
                              height: 28,
                              fit: BoxFit.contain,
                              filterQuality: FilterQuality.high,
                              errorBuilder: (context, error, stackTrace) =>
                                  const Icon(
                                    LucideIcons.shield,
                                    color: Color(0xFF374151),
                                    size: 22,
                                  ),
                            ),
                          ),
                        ),
                        onTap: () {
                          _launchWebUrl('https://b2auth.com');
                        },
                      ),
                      _buildAppLauncherTile(
                        label: 'CliksBus...',
                        iconWidget: Container(
                          width: 46,
                          height: 46,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: const Color(0xFFE5E7EB)),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.03),
                                blurRadius: 4,
                                offset: const Offset(0, 1),
                              ),
                            ],
                          ),
                          alignment: Alignment.center,
                          child: SizedBox(
                            width: 30,
                            height: 30,
                            child: ClipOval(
                              child: Transform.scale(
                                scale: 1.18,
                                child: _buildLogoImage(
                                  'cliks_business_img.png',
                                  width: 30,
                                  height: 30,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                        ),
                        onTap: () {
                          _launchWebUrl('https://www.cliksbusiness.com/');
                        },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // BETA LABS RELEASE Card
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 14),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 16,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFAFAFA),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFFE5E7EB)),
                  ),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: const BoxDecoration(
                          color: Color(0xFFF3E8FF),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          LucideIcons.sparkles,
                          color: Color(0xFF7C3AED),
                          size: 18,
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'BETA LABS RELEASE',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF7C3AED),
                          letterSpacing: 1.0,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'COMING SOON',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF6D28D9),
                          letterSpacing: -0.2,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Building the next generation of Beta applications.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 11,
                          color: Color(0xFF6B7280),
                          height: 1.3,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Footer
                const Center(
                  child: Text(
                    'BETA ECOSYSTEM · FUTURE READY',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF9CA3AF),
                      letterSpacing: 0.8,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildUnderlineTab(String title, int index) {
    final isSelected = _betaTab == index;
    return InkWell(
      onTap: () => setState(() => _betaTab = index),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: isSelected
                  ? const Color(0xFF1F2937)
                  : const Color(0xFF9CA3AF),
            ),
          ),
          const SizedBox(height: 4),
          Container(
            height: 2,
            width: isSelected ? 48 : 0,
            color: isSelected ? const Color(0xFF135029) : Colors.transparent,
          ),
        ],
      ),
    );
  }

  Widget _buildAppLauncherTile({
    required String label,
    required Widget iconWidget,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 62,
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Column(
          children: [
            iconWidget,
            const SizedBox(height: 6),
            Text(
              label,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: Color(0xFF374151),
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  // --- Calculator Panel ---

  Widget _buildCalculatorPanel() {
    return Column(
      children: [
        _buildPanelHeader(
          'Calculator',
          LucideIcons.calculator,
          const Color(0xFF059669),
          onRefresh: () =>
              ref.read(bitToolCalculatorProvider.notifier).loadSessions(),
        ),
        const Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(12),
            child: BetaCalculator(),
          ),
        ),
      ],
    );
  }

  // --- Calendar Panel ---

  Widget _buildCalendarPanel() {
    final calState = ref.watch(bitToolCalendarProvider);
    final selectedYmd = formatYmd(_selectedCalendarDate);

    return Column(
      children: [
        _buildPanelHeader(
          'Calendar',
          LucideIcons.calendar,
          const Color(0xFFD97706),
          onRefresh: () => ref
              .read(bitToolCalendarProvider.notifier)
              .loadForMonth(_selectedCalendarDate),
        ),
        Expanded(
          child: Stack(
            children: [
              SingleChildScrollView(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CalendarDatePicker(
                      initialDate: _selectedCalendarDate,
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2030),
                      onDateChanged: (date) {
                        setState(() => _selectedCalendarDate = date);
                        ref
                            .read(bitToolCalendarProvider.notifier)
                            .loadForMonth(date);
                      },
                    ),
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            'Schedule · $selectedYmd',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 12.5,
                              color: Color(0xFF1F2937),
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        TextButton.icon(
                          onPressed: _openCalendarAddModal,
                          icon: const Icon(LucideIcons.plus, size: 14),
                          label: const Text(
                            'Add',
                            style: TextStyle(fontSize: 12),
                          ),
                          style: TextButton.styleFrom(
                            foregroundColor: const Color(0xFFD97706),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                          ),
                        ),
                      ],
                    ),
                    if (calState.isLoading)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 16),
                        child: Center(
                          child: SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        ),
                      ),
                    if (calState.error != null)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Text(
                          calState.error!,
                          style: const TextStyle(
                            fontSize: 11,
                            color: Colors.red,
                          ),
                        ),
                      ),
                    const SizedBox(height: 6),
                    const Text(
                      'Month Events',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 11.5,
                        color: Color(0xFF4B5563),
                      ),
                    ),
                    const SizedBox(height: 6),
                    if (calState.monthEvents.isEmpty)
                      const Text(
                        'No events scheduled for this month.',
                        style: TextStyle(
                          fontSize: 11,
                          color: Color(0xFF9CA3AF),
                        ),
                      )
                    else
                      ...calState.monthEvents.map(
                        (e) => _buildEventTile(
                          e.title,
                          e.date,
                          const Color(0xFF2563EB),
                        ),
                      ),
                    const SizedBox(height: 12),
                    const Text(
                      'Day Reminders',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 11.5,
                        color: Color(0xFF4B5563),
                      ),
                    ),
                    const SizedBox(height: 6),
                    if (calState.dayReminders.isEmpty)
                      const Text(
                        'No reminders for selected date.',
                        style: TextStyle(
                          fontSize: 11,
                          color: Color(0xFF9CA3AF),
                        ),
                      )
                    else
                      ...calState.dayReminders.map(
                        (rem) => Container(
                          margin: const EdgeInsets.only(bottom: 6),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: rem.isCompleted
                                ? const Color(0xFFF3F4F6)
                                : const Color(
                                    0xFFFEF3C7,
                                  ).withValues(alpha: 0.45),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: const Color(0xFFE5E7EB)),
                          ),
                          child: Row(
                            children: [
                              InkWell(
                                onTap: rem.isCompleted
                                    ? null
                                    : () => ref
                                          .read(
                                            bitToolCalendarProvider.notifier,
                                          )
                                          .completeReminder(rem.id),
                                child: Icon(
                                  rem.isCompleted
                                      ? LucideIcons.checkCircle2
                                      : LucideIcons.circle,
                                  size: 16,
                                  color: rem.isCompleted
                                      ? const Color(0xFF16A34A)
                                      : const Color(0xFFD97706),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      rem.title,
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        decoration: rem.isCompleted
                                            ? TextDecoration.lineThrough
                                            : null,
                                        color: const Color(0xFF1F2937),
                                      ),
                                    ),
                                    Text(
                                      '${rem.date} · ${rem.time}',
                                      style: const TextStyle(
                                        fontSize: 10,
                                        color: Color(0xFF6B7280),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              if (_showCalendarModal) _buildCalendarInPanelModal(),
            ],
          ),
        ),
      ],
    );
  }

  void _openCalendarAddModal() {
    _calTitleCtrl.clear();
    _calDescCtrl.clear();
    _calTimeCtrl.text = '10:00 AM';
    setState(() {
      _calendarModalTab = 0;
      _showCalendarModal = true;
    });
  }

  Widget _buildCalendarInPanelModal() {
    return _buildInPanelModalOverlay(
      onDismiss: () => setState(() => _showCalendarModal = false),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.14),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Add to Schedule',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1F2937),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(LucideIcons.x, size: 16),
                  onPressed: () => setState(() => _showCalendarModal = false),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                for (final entry in [
                  (0, 'Event'),
                  (1, 'Reminder'),
                  (2, 'Note'),
                ])
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 2),
                      child: ChoiceChip(
                        label: Text(
                          entry.$2,
                          style: const TextStyle(fontSize: 11),
                        ),
                        selected: _calendarModalTab == entry.$1,
                        onSelected: (_) =>
                            setState(() => _calendarModalTab = entry.$1),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _calTitleCtrl,
              decoration: InputDecoration(
                labelText: _calendarModalTab == 2 ? 'Note Title' : 'Title',
                isDense: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 10),
            if (_calendarModalTab == 1) ...[
              TextField(
                controller: _calTimeCtrl,
                decoration: InputDecoration(
                  labelText: 'Time',
                  isDense: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 10),
            ],
            TextField(
              controller: _calDescCtrl,
              maxLines: 2,
              decoration: InputDecoration(
                labelText: _calendarModalTab == 2
                    ? 'Note Content'
                    : 'Description',
                isDense: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => setState(() => _showCalendarModal = false),
                  child: const Text('Cancel'),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1D4ED8),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () async {
                    final title = _calTitleCtrl.text.trim();
                    if (title.isEmpty) return;
                    final desc = _calDescCtrl.text.trim();
                    bool ok = false;
                    if (_calendarModalTab == 0) {
                      ok = await ref
                          .read(bitToolCalendarProvider.notifier)
                          .createEvent(
                            title: title,
                            date: _selectedCalendarDate,
                            description: desc,
                          );
                    } else if (_calendarModalTab == 1) {
                      ok = await ref
                          .read(bitToolCalendarProvider.notifier)
                          .createReminder(
                            title: title,
                            date: _selectedCalendarDate,
                            time: _calTimeCtrl.text.trim().isEmpty
                                ? '10:00 AM'
                                : _calTimeCtrl.text.trim(),
                            description: desc,
                          );
                    } else {
                      ok = await ref
                          .read(bitToolNotesProvider.notifier)
                          .createNote(
                            title: title,
                            content: desc.isEmpty ? title : desc,
                          );
                    }
                    if (ok && mounted) {
                      setState(() => _showCalendarModal = false);
                    }
                  },
                  child: const Text('Save'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEventTile(String title, String date, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(8),
        border: Border(left: BorderSide(color: color, width: 3)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1F2937),
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            date,
            style: TextStyle(
              fontSize: 11,
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // --- Contacts Panel ---

  Widget _buildContactsPanel() {
    final contactsState = ref.watch(bitToolContactsProvider);
    final contacts = contactsState.filteredContacts;

    return Column(
      children: [
        _buildPanelHeader(
          'Connections',
          LucideIcons.users,
          const Color(0xFF2563EB),
          onRefresh: () =>
              ref.read(bitToolContactsProvider.notifier).loadContacts(),
        ),
        Expanded(
          child: Stack(
            children: [
              Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(14, 12, 14, 8),
                    child: Row(
                      children: [
                        const Icon(
                          LucideIcons.user,
                          size: 17,
                          color: Color(0xFF2563EB),
                        ),
                        const SizedBox(width: 8),
                        const Expanded(
                          child: Text(
                            'Global Contacts',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1F2937),
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: _openAddContactModal,
                          borderRadius: BorderRadius.circular(18),
                          child: Container(
                            width: 30,
                            height: 30,
                            decoration: const BoxDecoration(
                              color: Color(0xFFEFF6FF),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              LucideIcons.plus,
                              size: 16,
                              color: Color(0xFF2563EB),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(14, 0, 14, 10),
                    child: TextField(
                      controller: _contactSearchController,
                      onChanged: (q) => ref
                          .read(bitToolContactsProvider.notifier)
                          .setSearchQuery(q),
                      style: const TextStyle(fontSize: 12),
                      decoration: InputDecoration(
                        hintText: 'Search global contacts...',
                        hintStyle: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF9CA3AF),
                        ),
                        prefixIcon: const Icon(
                          LucideIcons.search,
                          size: 14,
                          color: Color(0xFF9CA3AF),
                        ),
                        isDense: true,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: const BorderSide(
                            color: Color(0xFFE5E7EB),
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: const BorderSide(
                            color: Color(0xFFE5E7EB),
                          ),
                        ),
                      ),
                    ),
                  ),
                  if (contactsState.error != null)
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 4,
                      ),
                      child: Text(
                        contactsState.error!,
                        style: const TextStyle(fontSize: 11, color: Colors.red),
                      ),
                    ),
                  Expanded(
                    child: contactsState.isLoading
                        ? const Center(
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : contacts.isEmpty
                        ? const Center(
                            child: Text(
                              'No contacts found',
                              style: TextStyle(
                                fontSize: 12,
                                color: Color(0xFF9CA3AF),
                              ),
                            ),
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.symmetric(horizontal: 14),
                            itemCount: contacts.length,
                            itemBuilder: (ctx, i) {
                              final c = contacts[i];
                              final displayName = c.fullName.isEmpty
                                  ? c.email
                                  : c.fullName;
                              final badgeText =
                                  (c.company.isEmpty
                                          ? 'CLIKS BUSINESS'
                                          : c.company)
                                      .toUpperCase();
                              return Container(
                                margin: const EdgeInsets.only(bottom: 10),
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: const Color(0xFFE5E7EB),
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withValues(
                                        alpha: 0.03,
                                      ),
                                      blurRadius: 4,
                                      offset: const Offset(0, 1),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            displayName,
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 13,
                                              color: Color(0xFF1F2937),
                                            ),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 7,
                                            vertical: 2,
                                          ),
                                          decoration: BoxDecoration(
                                            color: const Color(0xFFDCFCE7),
                                            borderRadius: BorderRadius.circular(
                                              6,
                                            ),
                                          ),
                                          child: Text(
                                            badgeText,
                                            style: const TextStyle(
                                              fontSize: 9,
                                              fontWeight: FontWeight.bold,
                                              color: Color(0xFF15803D),
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 6),
                                        InkWell(
                                          onTap: () => _openEditContactModal(c),
                                          child: const Icon(
                                            LucideIcons.pencil,
                                            size: 13,
                                            color: Color(0xFF6B7280),
                                          ),
                                        ),
                                      ],
                                    ),
                                    if (c.email.isNotEmpty) ...[
                                      const SizedBox(height: 6),
                                      Row(
                                        children: [
                                          const Icon(
                                            LucideIcons.mail,
                                            size: 12,
                                            color: Color(0xFF6B7280),
                                          ),
                                          const SizedBox(width: 6),
                                          Expanded(
                                            child: Text(
                                              c.email,
                                              style: const TextStyle(
                                                fontSize: 11.5,
                                                color: Color(0xFF4B5563),
                                              ),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                    if (c.phone.isNotEmpty) ...[
                                      const SizedBox(height: 4),
                                      Row(
                                        children: [
                                          const Icon(
                                            LucideIcons.phone,
                                            size: 12,
                                            color: Color(0xFF6B7280),
                                          ),
                                          const SizedBox(width: 6),
                                          Expanded(
                                            child: Text(
                                              c.phone,
                                              style: const TextStyle(
                                                fontSize: 11.5,
                                                color: Color(0xFF4B5563),
                                              ),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                    if (c.role.isNotEmpty) ...[
                                      const SizedBox(height: 4),
                                      Row(
                                        children: [
                                          const Icon(
                                            LucideIcons.briefcase,
                                            size: 12,
                                            color: Color(0xFF6B7280),
                                          ),
                                          const SizedBox(width: 6),
                                          Expanded(
                                            child: Text(
                                              c.role,
                                              style: const TextStyle(
                                                fontSize: 11.5,
                                                color: Color(0xFF4B5563),
                                              ),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ],
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),
              if (_showContactModal) _buildContactInPanelModal(contactsState),
            ],
          ),
        ),
      ],
    );
  }

  void _openAddContactModal() {
    _contactNameCtrl.clear();
    _contactEmailCtrl.clear();
    _contactPhoneCtrl.clear();
    setState(() {
      _editingContact = null;
      _contactRole = 'Customer';
      _showContactModal = true;
    });
  }

  void _openEditContactModal(BitToolContact contact) {
    _contactNameCtrl.text = contact.fullName;
    _contactEmailCtrl.text = contact.email;
    _contactPhoneCtrl.text = contact.phone;
    final matchedRole = _contactRoles.firstWhere(
      (r) => r.toLowerCase() == contact.role.trim().toLowerCase(),
      orElse: () => 'Customer',
    );
    setState(() {
      _editingContact = contact;
      _contactRole = matchedRole;
      _showContactModal = true;
    });
  }

  Widget _buildContactInPanelModal(BitToolContactsState contactsState) {
    final isEditing = _editingContact != null;
    return _buildInPanelModalOverlay(
      onDismiss: () => setState(() => _showContactModal = false),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.14),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    isEditing ? 'Edit Contact' : 'Create New Contact',
                    style: const TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1F2937),
                    ),
                  ),
                ),
                if (isEditing) ...[
                  IconButton(
                    tooltip: 'Delete Contact',
                    icon: const Icon(
                      LucideIcons.trash2,
                      size: 16,
                      color: Colors.red,
                    ),
                    onPressed: () async {
                      await ref
                          .read(bitToolContactsProvider.notifier)
                          .deleteContact(_editingContact!.id);
                      if (mounted) {
                        setState(() => _showContactModal = false);
                      }
                    },
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                  const SizedBox(width: 8),
                ],
                IconButton(
                  icon: const Icon(LucideIcons.x, size: 16),
                  onPressed: () => setState(() => _showContactModal = false),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Text(
              'FULL NAME *',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: Color(0xFF6B7280),
              ),
            ),
            const SizedBox(height: 4),
            TextField(
              controller: _contactNameCtrl,
              style: const TextStyle(fontSize: 12.5),
              decoration: InputDecoration(
                hintText: 'e.g. John Doe',
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 10,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'EMAIL ADDRESS',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: Color(0xFF6B7280),
              ),
            ),
            const SizedBox(height: 4),
            TextField(
              controller: _contactEmailCtrl,
              style: const TextStyle(fontSize: 12.5),
              decoration: InputDecoration(
                hintText: 'john@example.com',
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 10,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 6,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'PHONE NUMBER',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF6B7280),
                        ),
                      ),
                      const SizedBox(height: 4),
                      TextField(
                        controller: _contactPhoneCtrl,
                        style: const TextStyle(fontSize: 12),
                        decoration: InputDecoration(
                          hintText: '+1 (555) 000-0000',
                          isDense: true,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 10,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  flex: 5,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'ROLE',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF6B7280),
                        ),
                      ),
                      const SizedBox(height: 4),
                      DropdownButtonFormField<String>(
                        initialValue: _contactRole,
                        isExpanded: true,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF1F2937),
                        ),
                        decoration: InputDecoration(
                          isDense: true,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 8,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        items: _contactRoles
                            .map(
                              (r) => DropdownMenuItem(
                                value: r,
                                child: Text(r, overflow: TextOverflow.ellipsis),
                              ),
                            )
                            .toList(),
                        onChanged: (v) {
                          if (v != null) setState(() => _contactRole = v);
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (contactsState.error != null) ...[
              const SizedBox(height: 8),
              Text(
                contactsState.error!,
                style: const TextStyle(fontSize: 11, color: Colors.red),
              ),
            ],
            const SizedBox(height: 14),
            Wrap(
              alignment: WrapAlignment.end,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8,
              runSpacing: 6,
              children: [
                TextButton(
                  onPressed: () => setState(() => _showContactModal = false),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1D4ED8),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () async {
                    final fullName = _contactNameCtrl.text.trim();
                    if (fullName.isEmpty) return;
                    final parts = fullName.split(RegExp(r'\s+'));
                    final first = parts.first;
                    final last = parts.length > 1
                        ? parts.sublist(1).join(' ')
                        : '';
                    final bool ok;
                    if (isEditing) {
                      ok = await ref
                          .read(bitToolContactsProvider.notifier)
                          .updateContact(
                            id: _editingContact!.id,
                            firstName: first,
                            lastName: last,
                            email: _contactEmailCtrl.text.trim(),
                            phone: _contactPhoneCtrl.text.trim(),
                            company: _editingContact!.company,
                            role: _contactRole,
                          );
                    } else {
                      ok = await ref
                          .read(bitToolContactsProvider.notifier)
                          .addContact(
                            firstName: first,
                            lastName: last,
                            email: _contactEmailCtrl.text.trim(),
                            phone: _contactPhoneCtrl.text.trim(),
                            company: 'CLIK BUSINESS',
                            role: _contactRole,
                          );
                    }
                    if (ok && mounted) {
                      setState(() => _showContactModal = false);
                    }
                  },
                  child: Text(
                    isEditing ? 'Update Contact' : 'Create Contact',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // --- On-Screen Keyboard Panel (Local Only, Zero API Calls) ---

  Widget _buildKeyboardPanel() {
    const letterRows = [
      ['q', 'w', 'e', 'r', 't', 'y', 'u', 'i', 'o', 'p'],
      ['a', 's', 'd', 'f', 'g', 'h', 'j', 'k', 'l'],
      ['z', 'x', 'c', 'v', 'b', 'n', 'm'],
    ];
    const symbolRows = [
      ['1', '2', '3', '4', '5', '6', '7', '8', '9', '0'],
      ['@', '#', '₹', '\$', '%', '&', '*', '-', '+', '='],
      ['(', ')', '/', ':', ';', ',', '.'],
    ];
    final rows = _keyboardSymbols ? symbolRows : letterRows;

    return Column(
      children: [
        _buildPanelHeader(
          'Keyboard',
          LucideIcons.keyboard,
          const Color(0xFF7C3AED),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  height: 90,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF9FAFB),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: const Color(0xFFE5E7EB)),
                  ),
                  child: SingleChildScrollView(
                    child: Text(
                      _keyboardBuffer.isEmpty
                          ? 'Tap keys below to compose text...'
                          : _keyboardBuffer,
                      style: TextStyle(
                        fontSize: 13,
                        color: _keyboardBuffer.isEmpty
                            ? const Color(0xFF9CA3AF)
                            : const Color(0xFF1F2937),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _keyboardBuffer.isEmpty
                            ? null
                            : () async {
                                await Clipboard.setData(
                                  ClipboardData(text: _keyboardBuffer),
                                );
                              },
                        icon: const Icon(LucideIcons.copy, size: 13),
                        label: const Text(
                          'Copy',
                          style: TextStyle(fontSize: 11.5),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _keyboardBuffer.isEmpty
                            ? null
                            : () => setState(() => _keyboardBuffer = ''),
                        icon: const Icon(LucideIcons.trash2, size: 13),
                        label: const Text(
                          'Clear',
                          style: TextStyle(fontSize: 11.5),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                for (final row in rows) ...[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      for (final key in row)
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(2),
                            child: InkWell(
                              onTap: () {
                                final ch = (!_keyboardSymbols && _keyboardShift)
                                    ? key.toUpperCase()
                                    : key;
                                setState(() => _keyboardBuffer += ch);
                              },
                              borderRadius: BorderRadius.circular(6),
                              child: Container(
                                height: 34,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(6),
                                  border: Border.all(
                                    color: const Color(0xFFE5E7EB),
                                  ),
                                ),
                                child: Text(
                                  (!_keyboardSymbols && _keyboardShift)
                                      ? key.toUpperCase()
                                      : key,
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF1F2937),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                ],
                const SizedBox(height: 4),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: _buildKeyActionBtn(
                        _keyboardSymbols ? 'ABC' : '123',
                        () => setState(
                          () => _keyboardSymbols = !_keyboardSymbols,
                        ),
                      ),
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      flex: 2,
                      child: _buildKeyActionBtn(
                        _keyboardShift ? 'CAPS' : 'Shift',
                        () => setState(() => _keyboardShift = !_keyboardShift),
                      ),
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      flex: 4,
                      child: _buildKeyActionBtn(
                        'Space',
                        () => setState(() => _keyboardBuffer += ' '),
                      ),
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      flex: 2,
                      child: _buildKeyActionBtn('⌫', () {
                        if (_keyboardBuffer.isNotEmpty) {
                          setState(
                            () => _keyboardBuffer = _keyboardBuffer.substring(
                              0,
                              _keyboardBuffer.length - 1,
                            ),
                          );
                        }
                      }),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildKeyActionBtn(String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Container(
        height: 34,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: const Color(0xFFF3F4F6),
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: const Color(0xFFE5E7EB)),
        ),
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: Color(0xFF374151),
          ),
        ),
      ),
    );
  }

  // --- Notes Panel (Global Notes 2-Column Colored Grid) ---

  static const List<String> _noteColorPalette = [
    '#FFFFFF',
    '#FCA5A5',
    '#F59E0B',
    '#FEF08A',
    '#BBF7D0',
    '#99F6E4',
    '#BAE6FD',
    '#BFDBFE',
    '#DDD6FE',
    '#FBCFE8',
    '#E7D3B8',
    '#E5E7EB',
  ];

  Color _parseNoteColor(String hex) {
    final cleaned = hex.replaceAll('#', '').trim();
    if (cleaned.length == 6) {
      final parsed = int.tryParse('FF$cleaned', radix: 16);
      if (parsed != null) return Color(parsed);
    }
    return const Color(0xFFFEF3C7);
  }

  Widget _buildNotesPanel() {
    final notesState = ref.watch(bitToolNotesProvider);

    return Column(
      children: [
        _buildPanelHeader(
          'Notes',
          LucideIcons.squarePen,
          const Color(0xFFCA8A04),
          onRefresh: () => ref.read(bitToolNotesProvider.notifier).loadNotes(),
        ),
        Expanded(
          child: Stack(
            children: [
              Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(14, 12, 14, 8),
                    child: Row(
                      children: [
                        const Icon(
                          LucideIcons.fileText,
                          size: 17,
                          color: Color(0xFFCA8A04),
                        ),
                        const SizedBox(width: 8),
                        const Expanded(
                          child: Text(
                            'Global Notes',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1F2937),
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: _openAddNoteModal,
                          borderRadius: BorderRadius.circular(18),
                          child: Container(
                            width: 30,
                            height: 30,
                            decoration: const BoxDecoration(
                              color: Color(0xFFFEF9C3),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              LucideIcons.plus,
                              size: 16,
                              color: Color(0xFFCA8A04),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (notesState.error != null)
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 4,
                      ),
                      child: Text(
                        notesState.error!,
                        style: const TextStyle(fontSize: 11, color: Colors.red),
                      ),
                    ),
                  Expanded(
                    child: notesState.isLoading
                        ? const Center(
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : notesState.notes.isEmpty
                        ? const Center(
                            child: Text(
                              'No notes yet',
                              style: TextStyle(
                                fontSize: 12,
                                color: Color(0xFF9CA3AF),
                              ),
                            ),
                          )
                        : GridView.builder(
                            padding: const EdgeInsets.all(12),
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 8,
                                  mainAxisSpacing: 8,
                                  childAspectRatio: 1.08,
                                ),
                            itemCount: notesState.notes.length,
                            itemBuilder: (ctx, i) {
                              final note = notesState.notes[i];
                              final bg = _parseNoteColor(note.color);
                              final appLabel = note.applicationName.isEmpty
                                  ? 'CLIKS BUSINESS'
                                  : note.applicationName.toUpperCase();
                              return InkWell(
                                onTap: () => _openEditNoteModal(note),
                                borderRadius: BorderRadius.circular(14),
                                child: Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: bg,
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(
                                      color: Colors.black.withValues(
                                        alpha: 0.06,
                                      ),
                                    ),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Expanded(
                                            child: Text(
                                              note.title,
                                              style: const TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.bold,
                                                color: Color(0xFF1F2937),
                                              ),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                          const SizedBox(width: 4),
                                          Flexible(
                                            child: Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 5,
                                                    vertical: 1.5,
                                                  ),
                                              decoration: BoxDecoration(
                                                color: Colors.white.withValues(
                                                  alpha: 0.78,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(6),
                                              ),
                                              child: Text(
                                                appLabel,
                                                style: const TextStyle(
                                                  fontSize: 7.5,
                                                  fontWeight: FontWeight.bold,
                                                  color: Color(0xFF1D4ED8),
                                                ),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 6),
                                      Expanded(
                                        child: Text(
                                          note.content,
                                          style: const TextStyle(
                                            fontSize: 11,
                                            color: Color(0xFF374151),
                                          ),
                                          maxLines: 4,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),
              if (_showNoteModal) _buildNoteInPanelModal(notesState),
            ],
          ),
        ),
      ],
    );
  }

  void _openAddNoteModal() {
    _noteTitleCtrl.clear();
    _noteContentCtrl.clear();
    setState(() {
      _editingNote = null;
      _noteColorHex = '#FFFFFF';
      _notePinned = false;
      _showNoteModal = true;
    });
  }

  void _openEditNoteModal(BitToolNote note) {
    _noteTitleCtrl.text = note.title;
    _noteContentCtrl.text = note.content;
    setState(() {
      _editingNote = note;
      _noteColorHex = note.color;
      _notePinned = note.isPinned;
      _showNoteModal = true;
    });
  }

  Widget _buildNoteInPanelModal(BitToolNotesState notesState) {
    final isEditing = _editingNote != null;
    final cardBg = _parseNoteColor(_noteColorHex);

    return _buildInPanelModalOverlay(
      onDismiss: () => setState(() => _showNoteModal = false),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: cardBg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.black.withValues(alpha: 0.08)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.14),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    isEditing ? 'Edit Note' : 'New Note',
                    style: const TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1F2937),
                    ),
                  ),
                ),
                if (isEditing) ...[
                  IconButton(
                    tooltip: 'Delete Note',
                    icon: const Icon(
                      LucideIcons.trash2,
                      size: 16,
                      color: Colors.red,
                    ),
                    onPressed: () async {
                      await ref
                          .read(bitToolNotesProvider.notifier)
                          .deleteNote(_editingNote!.id);
                      if (mounted) {
                        setState(() => _showNoteModal = false);
                      }
                    },
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                  const SizedBox(width: 8),
                ],
                IconButton(
                  icon: const Icon(LucideIcons.x, size: 16),
                  onPressed: () => setState(() => _showNoteModal = false),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ],
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _noteTitleCtrl,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              decoration: const InputDecoration(
                hintText: 'Title',
                border: InputBorder.none,
                isDense: true,
              ),
            ),
            const SizedBox(height: 4),
            TextField(
              controller: _noteContentCtrl,
              maxLines: 4,
              style: const TextStyle(fontSize: 12.5),
              decoration: const InputDecoration(
                hintText: 'Take a note...',
                border: InputBorder.none,
                isDense: true,
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: Wrap(
                    spacing: 5,
                    runSpacing: 5,
                    children: _noteColorPalette.map((hex) {
                      final selected = hex == _noteColorHex;
                      return InkWell(
                        onTap: () => setState(() => _noteColorHex = hex),
                        child: Container(
                          width: 18,
                          height: 18,
                          decoration: BoxDecoration(
                            color: _parseNoteColor(hex),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: selected
                                  ? const Color(0xFF1D4ED8)
                                  : Colors.black26,
                              width: selected ? 2 : 1,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(width: 6),
                InkWell(
                  onTap: () => setState(() => _notePinned = !_notePinned),
                  borderRadius: BorderRadius.circular(8),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 4,
                      vertical: 2,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          LucideIcons.pin,
                          size: 13,
                          color: _notePinned
                              ? const Color(0xFF1D4ED8)
                              : const Color(0xFF6B7280),
                        ),
                        const SizedBox(width: 3),
                        Text(
                          'Pinned',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: _notePinned
                                ? FontWeight.bold
                                : FontWeight.w500,
                            color: _notePinned
                                ? const Color(0xFF1D4ED8)
                                : const Color(0xFF6B7280),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            if (notesState.error != null) ...[
              const SizedBox(height: 8),
              Text(
                notesState.error!,
                style: const TextStyle(fontSize: 11, color: Colors.red),
              ),
            ],
            const SizedBox(height: 12),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1D4ED8),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 11),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () async {
                final title = _noteTitleCtrl.text.trim();
                final content = _noteContentCtrl.text.trim();
                if (title.isEmpty && content.isEmpty) return;
                final bool ok;
                if (isEditing) {
                  ok = await ref
                      .read(bitToolNotesProvider.notifier)
                      .updateNote(
                        id: _editingNote!.id,
                        title: title.isEmpty ? _editingNote!.title : title,
                        content: content,
                        color: _noteColorHex,
                        isPinned: _notePinned,
                      );
                } else {
                  ok = await ref
                      .read(bitToolNotesProvider.notifier)
                      .createNote(
                        title: title.isEmpty ? 'Note' : title,
                        content: content.isEmpty ? title : content,
                        color: _noteColorHex,
                        isPinned: _notePinned,
                      );
                }
                if (ok && mounted) {
                  setState(() => _showNoteModal = false);
                }
              },
              child: Text(
                isEditing ? 'Update Note' : 'Save Note',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 12.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- Weather Panel (7 Preset Cities + Open-Meteo + Fallback) ---

  Widget _buildWeatherPanel() {
    final weatherState = ref.watch(bitToolCityWeatherProvider);
    final forecast = weatherState.forecast;

    return Column(
      children: [
        _buildPanelHeader(
          'Weather',
          LucideIcons.cloudSun,
          const Color(0xFF0284C7),
          onRefresh: () => ref
              .read(bitToolCityWeatherProvider.notifier)
              .loadCity(weatherState.selectedCity),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: bitToolWeatherCities.map((c) {
                    final selected = c.name == weatherState.selectedCity;
                    return ChoiceChip(
                      label: Text(c.name, style: const TextStyle(fontSize: 11)),
                      selected: selected,
                      onSelected: (_) => ref
                          .read(bitToolCityWeatherProvider.notifier)
                          .loadCity(c.name),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 14),
                if (weatherState.isLoading)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 24),
                    child: Center(
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  )
                else if (forecast == null && weatherState.error != null)
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFEE2E2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          weatherState.error!,
                          style: const TextStyle(
                            fontSize: 11.5,
                            color: Color(0xFFB91C1C),
                          ),
                        ),
                        const SizedBox(height: 8),
                        OutlinedButton.icon(
                          onPressed: () => ref
                              .read(bitToolCityWeatherProvider.notifier)
                              .loadCity(weatherState.selectedCity),
                          icon: const Icon(LucideIcons.refreshCw, size: 13),
                          label: const Text(
                            'Retry',
                            style: TextStyle(fontSize: 11.5),
                          ),
                        ),
                      ],
                    ),
                  )
                else if (forecast != null) ...[
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE0F2FE).withValues(alpha: 0.6),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFBAE6FD)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              forecast.cityName,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF0C4A6E),
                              ),
                            ),
                            if (forecast.isFallback)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFEF3C7),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: const Text(
                                  'Offline Fallback',
                                  style: TextStyle(
                                    fontSize: 9.5,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFFB45309),
                                  ),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '${forecast.currentTemp.toStringAsFixed(1)}°C',
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w900,
                            color: Color(0xFF0369A1),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Humidity: ${forecast.humidity.toStringAsFixed(0)}%  ·  Wind: ${forecast.windSpeed.toStringAsFixed(1)} km/h',
                          style: const TextStyle(
                            fontSize: 11.5,
                            color: Color(0xFF0369A1),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    '7-Day Forecast',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1F2937),
                    ),
                  ),
                  const SizedBox(height: 8),
                  ...forecast.daily.map(
                    (day) => Container(
                      margin: const EdgeInsets.only(bottom: 6),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF9FAFB),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: const Color(0xFFE5E7EB)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            day.date,
                            style: const TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF374151),
                            ),
                          ),
                          Text(
                            '${day.minTemp.toStringAsFixed(0)}° / ${day.maxTemp.toStringAsFixed(0)}°C',
                            style: const TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF0284C7),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }

  // --- Cloud Status Pill & Panel Header ---

  Widget _buildCloudStatusPill() {
    final conn = ref.watch(bitToolConnectionProvider);
    final Color dotColor;
    final Color bgColor;
    final String label;

    if (conn.isLoading) {
      dotColor = const Color(0xFFD97706);
      bgColor = const Color(0xFFFEF3C7);
      label = 'Bit Tool Cloud: Connecting...';
    } else if (conn.isConnected) {
      dotColor = const Color(0xFF16A34A);
      bgColor = const Color(0xFFDCFCE7);
      final email = conn.profile?.email ?? '';
      label = email.isNotEmpty
          ? 'Bit Tool Cloud: $email'
          : 'Bit Tool Cloud: Connected';
    } else {
      dotColor = const Color(0xFFDC2626);
      bgColor = const Color(0xFFFEE2E2);
      label = 'Bit Tool Cloud: Offline (Tap to retry)';
    }

    return InkWell(
      onTap: () =>
          ref.read(bitToolConnectionProvider.notifier).checkConnection(),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 7,
              height: 7,
              decoration: BoxDecoration(
                color: dotColor,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w600,
                  color: dotColor,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPanelHeader(
    String title,
    IconData icon,
    Color color, {
    VoidCallback? onRefresh,
  }) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 12, 10),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFF3F4F6))),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 18),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1F2937),
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (onRefresh != null) ...[
                IconButton(
                  icon: const Icon(
                    LucideIcons.refreshCw,
                    size: 15,
                    color: Color(0xFF6B7280),
                  ),
                  onPressed: onRefresh,
                  tooltip: 'Refresh',
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
                const SizedBox(width: 8),
              ],
              IconButton(
                icon: const Icon(
                  LucideIcons.x,
                  size: 18,
                  color: Color(0xFF6B7280),
                ),
                onPressed: () {
                  setState(() => _activeTool = null);
                  ref.read(macosBetaAppsVisibleProvider.notifier).state = false;
                },
                tooltip: 'Close panel',
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
            ],
          ),
          const SizedBox(height: 8),
          _buildCloudStatusPill(),
        ],
      ),
    );
  }
}
