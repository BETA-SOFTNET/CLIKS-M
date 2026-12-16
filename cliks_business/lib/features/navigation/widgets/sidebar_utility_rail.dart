import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../core/navigation/navigation_provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../widgets/calculator/beta_calculator.dart';
import '../../bit_tool/models/bit_tool_models.dart';
import '../../bit_tool/providers/bit_tool_provider.dart';

class UtilityRailState {
  final int displayState; // 0 = Closed, 1 = Show all 7 documented Bit Tools
  final bool isEditing;
  final String? expandedTab;
  final Set<String> pinnedUtilityNames;

  UtilityRailState({
    this.displayState = 1,
    this.isEditing = false,
    this.expandedTab,
    Set<String>? pinnedUtilityNames,
  }) : pinnedUtilityNames =
           pinnedUtilityNames ??
           {
             'Beta',
             'Calendar',
             'Calculator',
             'Contacts',
             'Keyboard',
             'Notes',
             'Weather',
           };

  UtilityRailState copyWith({
    int? displayState,
    bool? isEditing,
    String? expandedTab,
    Set<String>? pinnedUtilityNames,
    bool clearExpandedTab = false,
  }) {
    return UtilityRailState(
      displayState: displayState ?? this.displayState,
      isEditing: isEditing ?? this.isEditing,
      expandedTab: clearExpandedTab ? null : (expandedTab ?? this.expandedTab),
      pinnedUtilityNames: pinnedUtilityNames ?? this.pinnedUtilityNames,
    );
  }
}

class UtilityRailNotifier extends StateNotifier<UtilityRailState> {
  UtilityRailNotifier() : super(UtilityRailState());

  void setDisplayState(int stateVal) {
    state = state.copyWith(displayState: stateVal);
  }

  void setIsEditing(bool editing) {
    state = state.copyWith(isEditing: editing);
  }

  void setExpandedTab(String? tab) {
    if (tab == null) {
      state = state.copyWith(clearExpandedTab: true);
    } else {
      state = state.copyWith(expandedTab: tab);
    }
  }

  void togglePin(String name) {
    final updated = Set<String>.from(state.pinnedUtilityNames);
    if (updated.contains(name)) {
      if (updated.length > 1) {
        updated.remove(name);
      }
    } else {
      updated.add(name);
    }
    state = state.copyWith(pinnedUtilityNames: updated);
  }
}

final utilityRailProvider =
    StateNotifierProvider<UtilityRailNotifier, UtilityRailState>((ref) {
      return UtilityRailNotifier();
    });

class SidebarUtilityRail extends ConsumerStatefulWidget {
  const SidebarUtilityRail({super.key});

  @override
  ConsumerState<SidebarUtilityRail> createState() => _SidebarUtilityRailState();
}

class _SidebarUtilityRailState extends ConsumerState<SidebarUtilityRail> {
  DateTime _selectedCalendarDate = DateTime.now();
  final TextEditingController _contactSearchController =
      TextEditingController();

  // Local on-screen keyboard buffer (zero API calls)
  String _keyboardBuffer = '';
  bool _keyboardShift = false;
  bool _keyboardSymbols = false;

  // In-panel modal states (kept strictly inside the Bit Tool card)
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

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (!mounted) return;
      ref.read(bitToolConnectionProvider.notifier).checkConnection();
    });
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

  void _loadTabData(String label) {
    switch (label) {
      case 'Calendar':
        ref
            .read(bitToolCalendarProvider.notifier)
            .loadForMonth(_selectedCalendarDate);
        break;
      case 'Calculator':
        ref.read(bitToolCalculatorProvider.notifier).loadSessions();
        break;
      case 'Contacts':
        ref.read(bitToolContactsProvider.notifier).loadContacts();
        break;
      case 'Notes':
        ref.read(bitToolNotesProvider.notifier).loadNotes();
        break;
      case 'Weather':
        final city = ref.read(bitToolCityWeatherProvider).selectedCity;
        ref.read(bitToolCityWeatherProvider.notifier).loadCity(city);
        break;
      default:
        break;
    }
  }

  Future<void> _launchWebUrl(String url) async {
    try {
      const channel = MethodChannel('com.cliks.business/url_launcher');
      final result = await channel.invokeMethod<bool>('openUrl', {'url': url});
      if (result == true) return;
    } catch (_) {}

    try {
      if (!kIsWeb && Platform.isMacOS) {
        await Process.run('open', [url]);
      } else if (!kIsWeb && Platform.isLinux) {
        await Process.run('xdg-open', [url]);
      }
    } catch (e) {
      debugPrint('Error launching web URL: $e');
    }
  }

  Color _parseNoteColor(String hex) {
    final cleaned = hex.replaceAll('#', '').trim();
    if (cleaned.length == 6) {
      final parsed = int.tryParse('FF$cleaned', radix: 16);
      if (parsed != null) return Color(parsed);
    }
    return const Color(0xFFFEF3C7);
  }

  Widget _buildUtilityIconBtn(Map<String, dynamic> item) {
    final railState = ref.watch(utilityRailProvider);
    final expandedUtilityTab = railState.expandedTab;
    final String label = item['label'] as String;
    final bool isActive = expandedUtilityTab == label;
    final Color itemColor = item['color'] as Color;

    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: Tooltip(
        message: label,
        child: AnimatedScale(
          scale: isActive ? 1.1 : 1.0,
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutBack,
          child: Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isActive
                  ? itemColor.withValues(alpha: 0.22)
                  : Colors.white.withValues(alpha: 0.1),
              border: Border.all(
                color: isActive
                    ? itemColor
                    : Colors.white.withValues(alpha: 0.2),
                width: isActive ? 1.8 : 1.0,
              ),
            ),
            child: InkWell(
              onTap: () {
                final next = isActive ? null : label;
                setState(() {
                  _showCalendarModal = false;
                  _showContactModal = false;
                  _showNoteModal = false;
                });
                ref.read(utilityRailProvider.notifier).setExpandedTab(next);
                if (next != null) {
                  _loadTabData(next);
                }
              },
              borderRadius: BorderRadius.circular(16),
              child: Center(
                child: Icon(
                  item['icon'] as IconData,
                  size: 14,
                  color: isActive
                      ? Colors.white
                      : Colors.white.withValues(alpha: 0.78),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final railState = ref.watch(utilityRailProvider);
    final expandedUtilityTab = railState.expandedTab;

    // Exact 7 documented Bit Tool utilities
    final List<Map<String, dynamic>> utilities = [
      {
        'icon': LucideIcons.sparkles,
        'color': const Color(0xFF60A5FA),
        'label': 'Beta',
      },
      {
        'icon': LucideIcons.calendar,
        'color': const Color(0xFFF59E0B),
        'label': 'Calendar',
      },
      {
        'icon': LucideIcons.calculator,
        'color': const Color(0xFF34D399),
        'label': 'Calculator',
      },
      {
        'icon': LucideIcons.users,
        'color': const Color(0xFF60A5FA),
        'label': 'Contacts',
      },
      {
        'icon': LucideIcons.keyboard,
        'color': const Color(0xFFA78BFA),
        'label': 'Keyboard',
      },
      {
        'icon': LucideIcons.squarePen,
        'color': const Color(0xFFFBBF24),
        'label': 'Notes',
      },
      {
        'icon': LucideIcons.cloudSun,
        'color': const Color(0xFF38BDF8),
        'label': 'Weather',
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Horizontal Scrollable Bit Tool Bar (aligned with sidebar 16px inset)
        SizedBox(
          height: 40,
          width: double.infinity,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(children: utilities.map(_buildUtilityIconBtn).toList()),
          ),
        ),

        // Expanded Bit Tool Card
        if (expandedUtilityTab != null)
          (defaultTargetPlatform == TargetPlatform.macOS
              ? _buildSlidingTabPanel()
              : _buildSlidingTabPanel()
                    .animate()
                    .fadeIn(duration: 180.ms)
                    .slideY(begin: -0.04, end: 0)),
      ],
    );
  }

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
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(
                color: dotColor,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 5),
            Flexible(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 10,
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

  Widget _buildSlidingTabPanel() {
    final expandedUtilityTab = ref.read(utilityRailProvider).expandedTab;
    if (expandedUtilityTab == null) return const SizedBox.shrink();

    final isMacOS =
        Theme.of(context).platform == TargetPlatform.macOS ||
        defaultTargetPlatform == TargetPlatform.macOS;

    Widget content;
    switch (expandedUtilityTab) {
      case 'Beta':
        content = _buildBetaTab();
        break;
      case 'Calculator':
        content = const BetaCalculator();
        break;
      case 'Calendar':
        content = _buildCalendarTab();
        break;
      case 'Contacts':
        content = _buildContactsTab();
        break;
      case 'Keyboard':
        content = _buildKeyboardTab();
        break;
      case 'Notes':
        content = _buildNotesTab();
        break;
      case 'Weather':
        content = _buildWeatherTab();
        break;
      default:
        content = const SizedBox.shrink();
    }

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  expandedUtilityTab,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13.5,
                    color: AppColors.darkText,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (!isMacOS && expandedUtilityTab == 'Calculator')
                Tooltip(
                  message: 'Split Screen View',
                  child: InkWell(
                    onTap: () {
                      Navigator.of(context).maybePop();
                      ref
                          .read(utilityRailProvider.notifier)
                          .setExpandedTab(null);
                      ref
                              .read(
                                mobileCalculatorSplitScreenProvider.notifier,
                              )
                              .state =
                          true;
                    },
                    borderRadius: BorderRadius.circular(6),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 7,
                        vertical: 3,
                      ),
                      margin: const EdgeInsets.only(right: 8),
                      decoration: BoxDecoration(
                        color: AppColors.primaryGreen.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                          color: AppColors.primaryGreen.withValues(alpha: 0.3),
                        ),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.splitscreen_rounded,
                            size: 13,
                            color: AppColors.primaryGreen,
                          ),
                          SizedBox(width: 4),
                          Text(
                            'Split',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primaryGreen,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              if (expandedUtilityTab != 'Beta' &&
                  expandedUtilityTab != 'Keyboard')
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: InkWell(
                    onTap: () => _loadTabData(expandedUtilityTab),
                    child: const Icon(
                      LucideIcons.refreshCw,
                      size: 14,
                      color: Colors.grey,
                    ),
                  ),
                ),
              InkWell(
                onTap: () =>
                    ref.read(utilityRailProvider.notifier).setExpandedTab(null),
                child: const Icon(LucideIcons.x, size: 15, color: Colors.grey),
              ),
            ],
          ),
          const SizedBox(height: 6),
          _buildCloudStatusPill(),
          const Divider(height: 14, color: AppColors.border),
          ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 400),
            child: SingleChildScrollView(child: content),
          ),
        ],
      ),
    );
  }

  Widget _buildBetaTab() {
    final apps = [
      ('Cliks', 'https://cliks.co.in', LucideIcons.checkCircle2),
      ('BNXmail', 'https://mail.bnxmail.com', LucideIcons.mail),
      ('Bit-Tool', 'https://bit-tool.com', LucideIcons.wrench),
      ('B2Auth', 'https://b2auth.com', LucideIcons.shield),
      ('CliksBusiness', 'https://www.cliksbusiness.com', LucideIcons.building2),
    ];
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: apps.map((app) {
        return InkWell(
          onTap: () => _launchWebUrl(app.$2),
          borderRadius: BorderRadius.circular(10),
          child: Container(
            width: 82,
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
            decoration: BoxDecoration(
              color: const Color(0xFFF9FAFB),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFFE5E7EB)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                app.$1 == 'B2Auth'
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: Image.asset(
                          'assets/images/B2Auth(1).png',
                          width: 22,
                          height: 22,
                          fit: BoxFit.contain,
                          filterQuality: FilterQuality.high,
                        ),
                      )
                    : Icon(app.$3, size: 18, color: AppColors.primaryGreen),
                const SizedBox(height: 5),
                Text(
                  app.$1,
                  style: const TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.darkText,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildCalendarTab() {
    final calState = ref.watch(bitToolCalendarProvider);
    final selectedYmd = formatYmd(_selectedCalendarDate);

    if (_showCalendarModal) {
      return _buildCalendarInPanelModal();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CalendarDatePicker(
          initialDate: _selectedCalendarDate,
          firstDate: DateTime(2020),
          lastDate: DateTime(2030),
          onDateChanged: (date) {
            setState(() => _selectedCalendarDate = date);
            ref.read(bitToolCalendarProvider.notifier).loadForMonth(date);
          },
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            Expanded(
              child: Text(
                'Schedule · $selectedYmd',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                  color: Color(0xFF1F2937),
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            TextButton.icon(
              onPressed: () {
                _calTitleCtrl.clear();
                _calDescCtrl.clear();
                _calTimeCtrl.text = '10:00 AM';
                setState(() {
                  _calendarModalTab = 0;
                  _showCalendarModal = true;
                });
              },
              icon: const Icon(LucideIcons.plus, size: 13),
              label: const Text('Add', style: TextStyle(fontSize: 11.5)),
              style: TextButton.styleFrom(
                foregroundColor: const Color(0xFFD97706),
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              ),
            ),
          ],
        ),
        if (calState.isLoading)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 10),
            child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
          ),
        if (calState.error != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Text(
              calState.error!,
              style: const TextStyle(fontSize: 10.5, color: Colors.red),
            ),
          ),
        if (calState.monthEvents.isEmpty && calState.dayReminders.isEmpty)
          const Text(
            'No events or reminders for this date.',
            style: TextStyle(fontSize: 11, color: Colors.grey),
          ),
        ...calState.monthEvents.map(
          (e) => Container(
            margin: const EdgeInsets.only(bottom: 6),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFFEFF6FF),
              borderRadius: BorderRadius.circular(8),
              border: const Border(
                left: BorderSide(color: Color(0xFF2563EB), width: 3),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    e.title,
                    style: const TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  e.date,
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2563EB),
                  ),
                ),
              ],
            ),
          ),
        ),
        ...calState.dayReminders.map(
          (rem) => Container(
            margin: const EdgeInsets.only(bottom: 6),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: rem.isCompleted
                  ? const Color(0xFFF3F4F6)
                  : const Color(0xFFFEF3C7).withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                InkWell(
                  onTap: rem.isCompleted
                      ? null
                      : () => ref
                            .read(bitToolCalendarProvider.notifier)
                            .completeReminder(rem.id),
                  child: Icon(
                    rem.isCompleted
                        ? LucideIcons.checkCircle2
                        : LucideIcons.circle,
                    size: 15,
                    color: rem.isCompleted
                        ? const Color(0xFF16A34A)
                        : const Color(0xFFD97706),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '${rem.title} · ${rem.time}',
                    style: TextStyle(
                      fontSize: 11.5,
                      decoration: rem.isCompleted
                          ? TextDecoration.lineThrough
                          : null,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCalendarInPanelModal() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            const Expanded(
              child: Text(
                'Add to Schedule',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
              ),
            ),
            IconButton(
              icon: const Icon(LucideIcons.x, size: 15),
              onPressed: () => setState(() => _showCalendarModal = false),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            for (final entry in [(0, 'Event'), (1, 'Reminder'), (2, 'Note')])
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: ChoiceChip(
                    label: Text(
                      entry.$2,
                      style: const TextStyle(fontSize: 10.5),
                    ),
                    selected: _calendarModalTab == entry.$1,
                    onSelected: (_) =>
                        setState(() => _calendarModalTab = entry.$1),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _calTitleCtrl,
          decoration: InputDecoration(
            labelText: _calendarModalTab == 2 ? 'Note Title' : 'Title',
            isDense: true,
            border: const OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 8),
        if (_calendarModalTab == 1) ...[
          TextField(
            controller: _calTimeCtrl,
            decoration: const InputDecoration(
              labelText: 'Time',
              isDense: true,
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 8),
        ],
        TextField(
          controller: _calDescCtrl,
          maxLines: 2,
          decoration: InputDecoration(
            labelText: _calendarModalTab == 2 ? 'Note Content' : 'Description',
            isDense: true,
            border: const OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          alignment: WrapAlignment.end,
          spacing: 8,
          children: [
            TextButton(
              onPressed: () => setState(() => _showCalendarModal = false),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1D4ED8),
                foregroundColor: Colors.white,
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
    );
  }

  Widget _buildContactsTab() {
    final contactsState = ref.watch(bitToolContactsProvider);
    final contacts = contactsState.filteredContacts;

    if (_showContactModal) {
      return _buildContactInPanelModal(contactsState);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            const Expanded(
              child: Text(
                'Global Contacts',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
              ),
            ),
            InkWell(
              onTap: () {
                _contactNameCtrl.clear();
                _contactEmailCtrl.clear();
                _contactPhoneCtrl.clear();
                setState(() {
                  _editingContact = null;
                  _contactRole = 'Customer';
                  _showContactModal = true;
                });
              },
              borderRadius: BorderRadius.circular(14),
              child: Container(
                width: 26,
                height: 26,
                decoration: const BoxDecoration(
                  color: Color(0xFFEFF6FF),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  LucideIcons.plus,
                  size: 14,
                  color: Color(0xFF2563EB),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _contactSearchController,
          onChanged: (q) =>
              ref.read(bitToolContactsProvider.notifier).setSearchQuery(q),
          style: const TextStyle(fontSize: 11.5),
          decoration: InputDecoration(
            hintText: 'Search global contacts...',
            prefixIcon: const Icon(LucideIcons.search, size: 13),
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 8,
            ),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
          ),
        ),
        const SizedBox(height: 8),
        if (contactsState.error != null)
          Text(
            contactsState.error!,
            style: const TextStyle(fontSize: 10.5, color: Colors.red),
          ),
        if (contactsState.isLoading)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 14),
            child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
          )
        else if (contacts.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Center(
              child: Text(
                'No contacts found',
                style: TextStyle(fontSize: 11.5, color: Colors.grey),
              ),
            ),
          )
        else
          ...contacts.map((c) {
            final displayName = c.fullName.isEmpty ? c.email : c.fullName;
            final badge = (c.company.isEmpty ? 'CLIKS BUSINESS' : c.company)
                .toUpperCase();
            return Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFFF9FAFB),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: const Color(0xFFE5E7EB)),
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
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Flexible(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 5,
                            vertical: 1.5,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFDCFCE7),
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Text(
                            badge,
                            style: const TextStyle(
                              fontSize: 8,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF15803D),
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      InkWell(
                        onTap: () {
                          _contactNameCtrl.text = c.fullName;
                          _contactEmailCtrl.text = c.email;
                          _contactPhoneCtrl.text = c.phone;
                          final matched = _contactRoles.firstWhere(
                            (r) =>
                                r.toLowerCase() == c.role.trim().toLowerCase(),
                            orElse: () => 'Customer',
                          );
                          setState(() {
                            _editingContact = c;
                            _contactRole = matched;
                            _showContactModal = true;
                          });
                        },
                        child: const Icon(
                          LucideIcons.pencil,
                          size: 12,
                          color: Color(0xFF6B7280),
                        ),
                      ),
                    ],
                  ),
                  if (c.email.isNotEmpty) ...[
                    const SizedBox(height: 3),
                    Text(
                      c.email,
                      style: const TextStyle(
                        fontSize: 10.5,
                        color: Colors.grey,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                  if (c.phone.isNotEmpty)
                    Text(
                      c.phone,
                      style: const TextStyle(
                        fontSize: 10.5,
                        color: Colors.grey,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                ],
              ),
            );
          }),
      ],
    );
  }

  Widget _buildContactInPanelModal(BitToolContactsState contactsState) {
    final isEditing = _editingContact != null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                isEditing ? 'Edit Contact' : 'Create New Contact',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            if (isEditing)
              IconButton(
                icon: const Icon(
                  LucideIcons.trash2,
                  size: 15,
                  color: Colors.red,
                ),
                onPressed: () async {
                  await ref
                      .read(bitToolContactsProvider.notifier)
                      .deleteContact(_editingContact!.id);
                  if (mounted) setState(() => _showContactModal = false);
                },
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
            const SizedBox(width: 6),
            IconButton(
              icon: const Icon(LucideIcons.x, size: 15),
              onPressed: () => setState(() => _showContactModal = false),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
            ),
          ],
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _contactNameCtrl,
          decoration: const InputDecoration(
            labelText: 'Full Name *',
            isDense: true,
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _contactEmailCtrl,
          decoration: const InputDecoration(
            labelText: 'Email Address',
            isDense: true,
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _contactPhoneCtrl,
          decoration: const InputDecoration(
            labelText: 'Phone Number',
            isDense: true,
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          initialValue: _contactRole,
          isExpanded: true,
          decoration: const InputDecoration(
            labelText: 'Role',
            isDense: true,
            border: OutlineInputBorder(),
          ),
          items: _contactRoles
              .map((r) => DropdownMenuItem(value: r, child: Text(r)))
              .toList(),
          onChanged: (v) {
            if (v != null) setState(() => _contactRole = v);
          },
        ),
        if (contactsState.error != null) ...[
          const SizedBox(height: 6),
          Text(
            contactsState.error!,
            style: const TextStyle(fontSize: 10.5, color: Colors.red),
          ),
        ],
        const SizedBox(height: 10),
        Wrap(
          alignment: WrapAlignment.end,
          spacing: 8,
          children: [
            TextButton(
              onPressed: () => setState(() => _showContactModal = false),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1D4ED8),
                foregroundColor: Colors.white,
              ),
              onPressed: () async {
                final fullName = _contactNameCtrl.text.trim();
                if (fullName.isEmpty) return;
                final parts = fullName.split(RegExp(r'\s+'));
                final first = parts.first;
                final last = parts.length > 1 ? parts.sublist(1).join(' ') : '';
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
                if (ok && mounted) setState(() => _showContactModal = false);
              },
              child: Text(isEditing ? 'Update Contact' : 'Create Contact'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildKeyboardTab() {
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
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color(0xFFF9FAFB),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: const Color(0xFFE5E7EB)),
          ),
          child: Text(
            _keyboardBuffer.isEmpty ? 'Tap keys below...' : _keyboardBuffer,
            style: TextStyle(
              fontSize: 12,
              color: _keyboardBuffer.isEmpty ? Colors.grey : AppColors.darkText,
            ),
          ),
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: _keyboardBuffer.isEmpty
                    ? null
                    : () => Clipboard.setData(
                        ClipboardData(text: _keyboardBuffer),
                      ),
                icon: const Icon(LucideIcons.copy, size: 12),
                label: const Text('Copy', style: TextStyle(fontSize: 11)),
              ),
            ),
            const SizedBox(width: 6),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: _keyboardBuffer.isEmpty
                    ? null
                    : () => setState(() => _keyboardBuffer = ''),
                icon: const Icon(LucideIcons.trash2, size: 12),
                label: const Text('Clear', style: TextStyle(fontSize: 11)),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        for (final row in rows) ...[
          Row(
            children: row.map((key) {
              final label = (!_keyboardSymbols && _keyboardShift)
                  ? key.toUpperCase()
                  : key;
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(1.5),
                  child: InkWell(
                    onTap: () => setState(() => _keyboardBuffer += label),
                    child: Container(
                      height: 28,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF3F4F6),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        label,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 3),
        ],
        Row(
          children: [
            Expanded(
              child: TextButton(
                onPressed: () =>
                    setState(() => _keyboardSymbols = !_keyboardSymbols),
                child: Text(
                  _keyboardSymbols ? 'ABC' : '123',
                  style: const TextStyle(fontSize: 10.5),
                ),
              ),
            ),
            Expanded(
              child: TextButton(
                onPressed: () =>
                    setState(() => _keyboardShift = !_keyboardShift),
                child: Text(
                  _keyboardShift ? 'CAPS' : 'Shift',
                  style: const TextStyle(fontSize: 10.5),
                ),
              ),
            ),
            Expanded(
              flex: 2,
              child: TextButton(
                onPressed: () => setState(() => _keyboardBuffer += ' '),
                child: const Text('Space', style: TextStyle(fontSize: 10.5)),
              ),
            ),
            Expanded(
              child: TextButton(
                onPressed: () {
                  if (_keyboardBuffer.isNotEmpty) {
                    setState(
                      () => _keyboardBuffer = _keyboardBuffer.substring(
                        0,
                        _keyboardBuffer.length - 1,
                      ),
                    );
                  }
                },
                child: const Text('⌫', style: TextStyle(fontSize: 11)),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildNotesTab() {
    final notesState = ref.watch(bitToolNotesProvider);
    if (_showNoteModal) {
      return _buildNoteInPanelModal(notesState);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            const Expanded(
              child: Text(
                'Global Notes',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
              ),
            ),
            InkWell(
              onTap: () {
                _noteTitleCtrl.clear();
                _noteContentCtrl.clear();
                setState(() {
                  _editingNote = null;
                  _noteColorHex = '#FFFFFF';
                  _notePinned = false;
                  _showNoteModal = true;
                });
              },
              borderRadius: BorderRadius.circular(14),
              child: Container(
                width: 26,
                height: 26,
                decoration: const BoxDecoration(
                  color: Color(0xFFFEF9C3),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  LucideIcons.plus,
                  size: 14,
                  color: Color(0xFFCA8A04),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        if (notesState.error != null)
          Text(
            notesState.error!,
            style: const TextStyle(fontSize: 10.5, color: Colors.red),
          ),
        if (notesState.isLoading)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 14),
            child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
          )
        else if (notesState.notes.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Center(
              child: Text(
                'No notes yet',
                style: TextStyle(fontSize: 11.5, color: Colors.grey),
              ),
            ),
          )
        else
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 6,
              mainAxisSpacing: 6,
              childAspectRatio: 1.15,
            ),
            itemCount: notesState.notes.length,
            itemBuilder: (ctx, i) {
              final note = notesState.notes[i];
              return InkWell(
                onTap: () {
                  _noteTitleCtrl.text = note.title;
                  _noteContentCtrl.text = note.content;
                  setState(() {
                    _editingNote = note;
                    _noteColorHex = note.color;
                    _notePinned = note.isPinned;
                    _showNoteModal = true;
                  });
                },
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: _parseNoteColor(note.color),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: Colors.black.withValues(alpha: 0.08),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        note.title,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 3),
                      Expanded(
                        child: Text(
                          note.content,
                          style: const TextStyle(fontSize: 10),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
      ],
    );
  }

  Widget _buildNoteInPanelModal(BitToolNotesState notesState) {
    final isEditing = _editingNote != null;
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: _parseNoteColor(_noteColorHex),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black.withValues(alpha: 0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  isEditing ? 'Edit Note' : 'New Note',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              if (isEditing)
                IconButton(
                  icon: const Icon(
                    LucideIcons.trash2,
                    size: 15,
                    color: Colors.red,
                  ),
                  onPressed: () async {
                    await ref
                        .read(bitToolNotesProvider.notifier)
                        .deleteNote(_editingNote!.id);
                    if (mounted) setState(() => _showNoteModal = false);
                  },
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              const SizedBox(width: 6),
              IconButton(
                icon: const Icon(LucideIcons.x, size: 15),
                onPressed: () => setState(() => _showNoteModal = false),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
            ],
          ),
          TextField(
            controller: _noteTitleCtrl,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
            decoration: const InputDecoration(
              hintText: 'Title',
              border: InputBorder.none,
              isDense: true,
            ),
          ),
          TextField(
            controller: _noteContentCtrl,
            maxLines: 3,
            style: const TextStyle(fontSize: 11.5),
            decoration: const InputDecoration(
              hintText: 'Take a note...',
              border: InputBorder.none,
              isDense: true,
            ),
          ),
          const SizedBox(height: 6),
          Wrap(
            spacing: 5,
            runSpacing: 5,
            children: _noteColorPalette.map((hex) {
              final selected = hex == _noteColorHex;
              return InkWell(
                onTap: () => setState(() => _noteColorHex = hex),
                child: Container(
                  width: 16,
                  height: 16,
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
          if (notesState.error != null) ...[
            const SizedBox(height: 6),
            Text(
              notesState.error!,
              style: const TextStyle(fontSize: 10.5, color: Colors.red),
            ),
          ],
          const SizedBox(height: 8),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1D4ED8),
              foregroundColor: Colors.white,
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
              if (ok && mounted) setState(() => _showNoteModal = false);
            },
            child: Text(isEditing ? 'Update Note' : 'Save Note'),
          ),
        ],
      ),
    );
  }

  Widget _buildWeatherTab() {
    final weatherState = ref.watch(bitToolCityWeatherProvider);
    final forecast = weatherState.forecast;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 5,
          runSpacing: 5,
          children: bitToolWeatherCities.map((c) {
            final selected = c.name == weatherState.selectedCity;
            return ChoiceChip(
              label: Text(c.name, style: const TextStyle(fontSize: 10)),
              selected: selected,
              onSelected: (_) => ref
                  .read(bitToolCityWeatherProvider.notifier)
                  .loadCity(c.name),
            );
          }).toList(),
        ),
        const SizedBox(height: 10),
        if (weatherState.isLoading)
          const Center(child: CircularProgressIndicator(strokeWidth: 2))
        else if (forecast == null && weatherState.error != null)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                weatherState.error!,
                style: const TextStyle(fontSize: 10.5, color: Colors.red),
              ),
              const SizedBox(height: 6),
              OutlinedButton(
                onPressed: () => ref
                    .read(bitToolCityWeatherProvider.notifier)
                    .loadCity(weatherState.selectedCity),
                child: const Text('Retry'),
              ),
            ],
          )
        else if (forecast != null)
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFE0F2FE).withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      forecast.cityName,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Humidity ${forecast.humidity.toStringAsFixed(0)}% · Wind ${forecast.windSpeed.toStringAsFixed(1)} km/h',
                      style: const TextStyle(
                        fontSize: 10,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
                Text(
                  '${forecast.currentTemp.toStringAsFixed(1)}°C',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF0369A1),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
