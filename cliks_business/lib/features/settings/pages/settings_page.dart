import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/localization/l10n_ext.dart';
import '../../../core/theme/app_colors.dart';
import '../../billing/repositories/fin_pro_repository.dart';
import './settings_models.dart';

import 'settings_form_widgets.dart';

export './settings_models.dart';

/// Settings content only: mount inside the existing Cliks shell. No navbar,
/// sidebar, bottom navigation, global theme, or Riverpod API is replaced here.
class SettingsPage extends StatefulWidget {
  const SettingsPage({
    super.key,
    this.settings,
    this.icaiVerification,
    this.onSave,
    this.onDarkModePreview,
    this.onUploadProfileImage,
    this.onUpgradePlan,
    this.onVerifyIcai,
    this.onSimulateAdminVerify,
    this.onOpenFinPro,
    this.onBackup,
    this.onRestore,
    this.onExport,
    this.onImport,
    this.initialTab = 0,
  }) : assert(initialTab >= 0 && initialTab < 8);

  final SettingsSnapshot? settings;
  final IcaiVerificationStatus? icaiVerification;

  /// Receives changed fields only. Await the real persistence handler; throw on
  /// failure. No simulated success notification is displayed by this widget.
  final Future<void> Function(Map<String, Object?> changes)? onSave;
  final ValueChanged<bool>? onDarkModePreview;
  final FutureOr<void> Function()? onUploadProfileImage;
  final FutureOr<void> Function()? onUpgradePlan;
  final FutureOr<void> Function()? onVerifyIcai;
  final FutureOr<void> Function()? onSimulateAdminVerify;
  final FutureOr<void> Function()? onOpenFinPro;
  final FutureOr<void> Function()? onBackup;
  final FutureOr<void> Function()? onRestore;
  final FutureOr<void> Function()? onExport;
  final FutureOr<void> Function()? onImport;
  final int initialTab;

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  static const _tabs = <(String, IconData)>[
    ('Profile', LucideIcons.user),
    ('General', LucideIcons.slidersHorizontal),
    ('Security', LucideIcons.shield),
    ('Notifications', LucideIcons.bell),
    ('Appearance', LucideIcons.palette),
    ('Billing', LucideIcons.creditCard),
    ('Advanced', LucideIcons.terminal),
    ('FIN-PRO', LucideIcons.zap),
  ];

  final _controllers = <String, TextEditingController>{};
  final _draft = <String, Object?>{};
  final _dirty = <String>{};
  final _obscured = <String, bool>{};
  final _tabKeys = List.generate(8, (_) => GlobalKey());
  final _scrollController = ScrollController();
  late int _tab;
  bool _saving = false;
  bool _actionRunning = false;
  String? _error;
  int _generation = 0;
  bool _icaiBannerDismissed = false;

  @override
  void initState() {
    super.initState();
    _tab = widget.initialTab;
    _draft.addAll(widget.settings?.fields ?? {});
  }

  @override
  void didUpdateWidget(SettingsPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.settings?.accountKey != widget.settings?.accountKey) {
      _generation++;
      _saving = false;
      _actionRunning = false;
      _dirty.clear();
      _draft.clear();
      _error = null;
      for (final controller in _controllers.values) {
        controller.clear();
      }
    }
    if (!mapEquals(oldWidget.settings?.fields, widget.settings?.fields) ||
        oldWidget.settings?.accountKey != widget.settings?.accountKey) {
      final fields = widget.settings?.fields ?? <String, Object?>{};
      final keys = {..._draft.keys, ...fields.keys};
      for (final key in keys) {
        if (_dirty.contains(key)) continue;
        _draft[key] = fields[key];
        final controller = _controllers[key];
        final next = fields[key]?.toString() ?? '';
        if (controller != null && controller.text != next) {
          controller.text = next;
        }
      }
    }
  }

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    _scrollController.dispose();
    super.dispose();
  }

  bool _editable(String key) =>
      !_saving &&
      widget.onSave != null &&
      (widget.settings?.editableFields.contains(key) ?? false);

  void _change(String key, Object? value) {
    setState(() {
      _draft[key] = value;
      _dirty.add(key);
      _error = null;
    });
    if (key == SettingField.darkMode && value is bool) {
      widget.onDarkModePreview?.call(value);
    }
  }

  Future<void> _save() async {
    if (_saving || _actionRunning || widget.onSave == null) return;
    final changes = <String, Object?>{
      for (final key in _dirty)
        if (widget.settings?.editableFields.contains(key) ?? false)
          key: _draft[key],
    };
    if (changes.isEmpty) return;

    if (changes.containsKey(SettingField.email) &&
        !RegExp(
          r'^[^\s@]+@[^\s@]+\.[^\s@]+$',
        ).hasMatch(changes[SettingField.email]?.toString() ?? '')) {
      setState(() => _error = 'Enter a valid email address.');
      return;
    }
    final password = _draft[SettingField.newPassword]?.toString() ?? '';
    final confirmation = _draft[SettingField.confirmPassword]?.toString() ?? '';
    if (password.isNotEmpty && password != confirmation) {
      setState(() => _error = 'New password and confirm password must match.');
      return;
    }
    final generation = _generation;
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await widget.onSave!(Map.unmodifiable(changes));
      if (!mounted || generation != _generation) return;
      setState(() {
        _dirty.removeAll(changes.keys);
        for (final key in [
          SettingField.currentPassword,
          SettingField.newPassword,
          SettingField.confirmPassword,
        ]) {
          _draft.remove(key);
          _controllers[key]?.clear();
        }
      });
    } catch (_) {
      if (mounted && generation == _generation) {
        final l10n = Localizations.of<AppLocalizations>(
          context,
          AppLocalizations,
        );
        setState(
          () => _error =
              l10n?.settingsSaveError ??
              'Changes could not be saved. Please try again.',
        );
      }
    } finally {
      if (mounted && generation == _generation) setState(() => _saving = false);
    }
  }

  Future<void> _run(FutureOr<void> Function() action) async {
    if (_actionRunning || _saving) return;
    final generation = _generation;
    setState(() {
      _actionRunning = true;
      _error = null;
    });
    try {
      await action();
    } catch (_) {
      if (mounted && generation == _generation) {
        setState(
          () => _error = 'The action could not be completed. Please try again.',
        );
      }
    } finally {
      if (mounted && generation == _generation) {
        setState(() => _actionRunning = false);
      }
    }
  }

  VoidCallback? _action(FutureOr<void> Function()? handler) =>
      handler == null || _actionRunning || _saving ? null : () => _run(handler);

  void _select(int index) {
    setState(() {
      _tab = index;
      _error = null;
    });
    if (_scrollController.hasClients) _scrollController.jumpTo(0);
    final tabContext = _tabKeys[index].currentContext;
    if (tabContext != null) {
      Scrollable.ensureVisible(
        tabContext,
        duration: const Duration(milliseconds: 160),
        alignment: 0.5,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final base = Theme.of(context);
    final isDark = base.brightness == Brightness.dark;
    final themeColors = AppColors.of(context);
    final theme = base.copyWith(
      textTheme: base.textTheme.apply(
        fontFamily: 'Inter',
        bodyColor: isDark ? themeColors.primaryText : SettingsPalette.text,
        displayColor: isDark ? themeColors.primaryText : SettingsPalette.text,
        letterSpacingFactor: 0,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isDark ? themeColors.secondarySurface : Colors.white,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 9,
        ),
        hintStyle: TextStyle(
          color: isDark ? themeColors.secondaryText : const Color(0xFF9CA3AF),
          fontSize: 12.5,
        ),
        border: _border(isDark ? themeColors.border : SettingsPalette.inputBorder),
        enabledBorder: _border(
          isDark ? themeColors.border : SettingsPalette.inputBorder,
        ),
        disabledBorder: _border(
          isDark ? themeColors.border : SettingsPalette.inputBorder,
        ),
        focusedBorder: _border(
          isDark ? themeColors.primaryGreen : SettingsPalette.green,
          1.5,
        ),
        hoverColor: isDark
            ? themeColors.hoverBackground
            : const Color(0xFFF8FAFC),
      ),
    );

    return Theme(
      data: theme,
      child: DefaultTextStyle(
        style: TextStyle(
          fontFamily: 'Inter',
          fontSize: 12.5,
          color: isDark ? themeColors.primaryText : SettingsPalette.text,
          height: 1.4,
        ),
        child: ColoredBox(
          color: isDark ? themeColors.background : Colors.white,
          child: SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final inset = constraints.maxWidth < 600
                    ? 16.0
                    : constraints.maxWidth < 1000
                    ? 24.0
                    : 32.0;
                return SingleChildScrollView(
                  controller: _scrollController,
                  child: Center(
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(inset, 18, inset, 28),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 1200),
                        child: SizedBox(
                          width: double.infinity,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _header(),
                              const SizedBox(height: 16),
                              _navigation(),
                              const SizedBox(height: 16),
                              if (_error != null) ...[
                                Semantics(
                                  liveRegion: true,
                                  child: Text(
                                    _error!,
                                    style: const TextStyle(
                                      color: Color(0xFFB91C1C),
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 12),
                              ],
                              KeyedSubtree(
                                key: ValueKey(_tab),
                                child: _content(),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  OutlineInputBorder _border([
    Color color = SettingsPalette.inputBorder,
    double width = 1,
  ]) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(8),
    borderSide: BorderSide(color: color, width: width),
  );

  Widget _header() {
    final l10n = Localizations.of<AppLocalizations>(context, AppLocalizations);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final themeColors = AppColors.of(context);
    return LayoutBuilder(
      builder: (context, constraints) {
        final heading = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Semantics(
              header: true,
              child: Text(
                l10n?.settingsTitle ?? 'Settings',
                style: TextStyle(
                  color: isDark
                      ? themeColors.primaryText
                      : SettingsPalette.heading,
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  height: 1.2,
                  letterSpacing: -0.4,
                ),
              ),
            ),
        ],
      );
      final button = SizedBox(
        height: 36,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: const Color(0xFF14532D),
            borderRadius: BorderRadius.circular(8),
            boxShadow: const [
              BoxShadow(
                color: Color(0x2614532D),
                blurRadius: 10,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: ElevatedButton.icon(
            key: const Key('save-settings'),
            onPressed: widget.onSave == null || _saving || _actionRunning
                ? null
                : _save,
            icon: _saving
                ? const SizedBox(
                    width: 14,
                    height: 14,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : const Icon(LucideIcons.save, size: 14),
            label: Text(
              _saving
                  ? (l10n?.actionSaving ?? 'Saving…')
                  : (l10n?.actionSaveChanges ?? 'Save Changes'),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.transparent,
              foregroundColor: Colors.white,
              disabledBackgroundColor:
                  const Color(0xFF14532D).withValues(alpha: 0.55),
              disabledForegroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              textStyle: const TextStyle(
                fontFamily: 'Inter',
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
              elevation: 0,
              shadowColor: const Color(0x20609875),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ),
      );
      if (constraints.maxWidth < 760) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [heading, const SizedBox(height: 14), button],
        );
      }
      return Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(child: heading),
          const SizedBox(width: 24),
          button,
        ],
      );
    },
  );
  }

  Widget _navigation() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final themeColors = AppColors.of(context);
    return Align(
    alignment: Alignment.centerLeft,
    child: Container(
      padding: const EdgeInsets.all(3.5),
      decoration: BoxDecoration(
        color: isDark ? themeColors.secondarySurface : SettingsPalette.tabs,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: isDark ? themeColors.border : const Color(0xFFE5EEEE),
        ),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(_tabs.length, (index) {
            final active = index == _tab;
            return Semantics(
              selected: active,
              child: Container(
                key: _tabKeys[index],
                decoration: BoxDecoration(
                  color: active
                      ? (isDark ? themeColors.cardSurface : Colors.white)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(7.5),
                  boxShadow: active
                      ? const [
                          BoxShadow(
                            color: Color(0x0A000000),
                            blurRadius: 4,
                            offset: Offset(0, 1),
                          ),
                        ]
                      : null,
                ),
                child: TextButton(
                  key: Key('settings-tab-$index'),
                  onPressed: () => _select(index),
                  style: TextButton.styleFrom(
                    foregroundColor: active
                        ? (isDark
                              ? themeColors.primaryGreen
                              : SettingsPalette.heading)
                        : (isDark
                              ? themeColors.secondaryText
                              : const Color(0xFF475F59)),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 7,
                    ),
                    minimumSize: const Size(0, 30),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(7.5),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(_tabs[index].$2, size: 13.5),
                      const SizedBox(width: 6),
                      Text(
                        _tabs[index].$1,
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 12,
                          height: 1.2,
                          fontWeight: active
                              ? FontWeight.w600
                              : FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    ),
  );
  }

  Widget _text(
    String label,
    String key, {
    bool password = false,
    String? hint,
    TextInputType? keyboard,
  }) {
    final controller = _controllers.putIfAbsent(
      key,
      () => TextEditingController(text: _draft[key]?.toString() ?? ''),
    );
    final hidden = password && (_obscured[key] ?? true);
    return SettingsField(
      label: label,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 36),
        child: TextField(
          key: ValueKey('field-$key'),
          controller: controller,
          readOnly: !_editable(key),
          keyboardType: keyboard,
          obscureText: hidden,
          enableSuggestions: !password,
          autocorrect: !password,
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 12.5,
            height: 1.25,
            color: Theme.of(context).brightness == Brightness.dark
                ? AppColors.of(context).primaryText
                : SettingsPalette.text,
          ),
          onChanged: (value) => _change(key, value),
          decoration: InputDecoration(
            hintText: hint ?? (password ? '••••••••' : null),
            suffixIcon: password
                ? IconButton(
                    tooltip: hidden
                        ? 'Show ${label.toLowerCase()}'
                        : 'Hide ${label.toLowerCase()}',
                    onPressed: () => setState(() => _obscured[key] = !hidden),
                    icon: Icon(
                      hidden ? LucideIcons.eye : LucideIcons.eyeOff,
                      size: 16,
                      color: const Color(0xFF737373),
                    ),
                  )
                : null,
          ),
        ),
      ),
    );
  }

  Widget _dropdown(String label, String key, {String? helper}) {
    final value = _draft[key]?.toString();
    final options = widget.settings?.options[key] ?? const <String>[];
    final values = <String>{
      if (value != null && value.isNotEmpty) value,
      ...options,
    }.toList();
    return SettingsField(
      label: label,
      helper: helper,
      child: DropdownButtonFormField<String>(
        menuMaxHeight: 340,
        decoration: const InputDecoration(
          contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        ),
        key: ValueKey('dropdown-$key-$value'),
        initialValue: values.contains(value) ? value : null,
        hint: const Text(
          'Unavailable',
          style: TextStyle(fontSize: 12.5, color: Color(0xFF737373)),
        ),
        isExpanded: true,
        style: TextStyle(
          fontFamily: 'Inter',
          fontSize: 12.5,
          color: Theme.of(context).brightness == Brightness.dark
              ? AppColors.of(context).primaryText
              : SettingsPalette.text,
        ),
        icon: const Icon(LucideIcons.chevronDown, size: 14),
        items: [
          for (final option in values)
            DropdownMenuItem(
              value: option,
              child: Text(option, overflow: TextOverflow.ellipsis),
            ),
        ],
        onChanged: _editable(key) && options.isNotEmpty
            ? (next) {
                if (next != null) _change(key, next);
              }
            : null,
      ),
    );
  }

  Widget _toggle(String title, String description, String key) =>
      SettingsToggle(
        title: title,
        description: description,
        value: _draft[key] as bool?,
        onChanged: _editable(key) && _draft[key] is bool
            ? (value) => _change(key, value)
            : null,
      );

  Widget _content() => switch (_tab) {
    0 => _profile(),
    1 => _general(),
    2 => _security(),
    3 => _notifications(),
    4 => _appearance(),
    5 => _billing(),
    6 => _advanced(),
    _ => _finPro(),
  };

  Widget _profile() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final themeColors = AppColors.of(context);
    return Column(
    children: [
      Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
        decoration: BoxDecoration(
          color: isDark ? themeColors.cardSurface : Colors.white,
          border: Border.all(
            color: isDark ? themeColors.border : SettingsPalette.border,
          ),
          borderRadius: BorderRadius.circular(14),
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final image = ProfileImagePlaceholder(
              image: widget.settings?.profileImage,
              onUpload: _action(widget.onUploadProfileImage),
            );
            final copy = Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Upload Profile Image',
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: isDark
                        ? themeColors.primaryText
                        : const Color(0xFF0F172A),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  'JPG, PNG or GIF · Max 2MB',
                  style: TextStyle(
                    fontSize: 11.5,
                    color: isDark
                        ? themeColors.secondaryText
                        : SettingsPalette.secondary,
                  ),
                ),
                if (widget.onUploadProfileImage == null) ...[
                  const SizedBox(height: 3),
                  Text(
                    'Preview only. Profile image upload is unavailable.',
                    style: TextStyle(
                      fontSize: 11,
                      color: isDark
                          ? themeColors.primaryGreen
                          : const Color(0xFF4B78A6),
                    ),
                  ),
                ],
              ],
            );
            if (constraints.maxWidth < 520) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [image, const SizedBox(height: 16), copy],
              );
            }
            return Row(
              children: [
                image,
                const SizedBox(width: 22),
                Expanded(child: copy),
              ],
            );
          },
        ),
      ),
      const SizedBox(height: 16),
      SettingsCard(
        title: 'Profile Information',
        bottomPadding: 22,
        child: SettingsGrid(
          columns: 3,
          children: [
            _text(
              'Full Name',
              SettingField.fullName,
              keyboard: TextInputType.name,
            ),
            _text(
              'Email Address',
              SettingField.email,
              keyboard: TextInputType.emailAddress,
            ),
            _text(
              'Phone Number',
              SettingField.phone,
              hint: 'Phone Number',
              keyboard: TextInputType.phone,
            ),
          ],
        ),
      ),
    ],
  );
  }

  Widget _general() {
    final l10n = Localizations.of<AppLocalizations>(context, AppLocalizations);
    return SettingsCard(
      title: l10n?.settingsAppSection ?? 'Application Settings',
      bottomPadding: 22,
      child: SettingsGrid(
        children: [
          _text('Application Name', SettingField.applicationName),
          _dropdown(
            l10n?.settingsDefaultCurrency ?? 'Default Currency',
            SettingField.currency,
          ),
          _dropdown(
            l10n?.settingsTimezone ?? 'Timezone',
            SettingField.timezone,
          ),
          _dropdown(
            l10n?.settingsLanguageLabel ?? 'Language',
            SettingField.language,
          ),
          _dropdown(
            l10n?.settingsDateFormat ?? 'Date Format',
            SettingField.dateFormat,
          ),
          _dropdown(
            l10n?.settingsNumberFormat ?? 'Number Format',
            SettingField.numberFormat,
          ),
        ],
      ),
    );
  }

  Widget _security() => SettingsCard(
    title: 'Security Settings',
    bottomPadding: 22,
    child: Column(
      children: [
        SettingsGrid(
          children: [
            _text(
              'Current Password',
              SettingField.currentPassword,
              password: true,
            ),
            _text('New Password', SettingField.newPassword, password: true),
            _text(
              'Confirm Password',
              SettingField.confirmPassword,
              password: true,
            ),
            _dropdown(
              'Session Timeout (Minutes)',
              SettingField.sessionTimeout,
              helper:
                  widget
                          .settings
                          ?.options[SettingField.sessionTimeout]
                          ?.isNotEmpty ==
                      true
                  ? null
                  : 'The server has not provided a supported session timeout setting.',
            ),
          ],
        ),
        const SizedBox(height: 18),
        _toggle(
          'Enable Two-Factor Authentication',
          'Require a verification code on each login.',
          SettingField.twoFactor,
        ),
      ],
    ),
  );

  Widget _notifications() => SettingsCard(
    title: 'Notification Preferences',
    bottomPadding: 18,
    child: Column(
      children: [
        _toggle(
          'Email Notifications',
          'Receive important updates via email.',
          SettingField.emailNotifications,
        ),
        _toggle(
          'Push Notifications',
          'Receive real-time alerts in the browser.',
          SettingField.pushNotifications,
        ),
        _toggle(
          'SMS Notifications',
          'Receive critical alerts via SMS.',
          SettingField.smsNotifications,
        ),
        _toggle(
          'Weekly Reports',
          'Receive a weekly summary of your activity.',
          SettingField.weeklyReports,
        ),
        _toggle(
          'Email Digest',
          'Receive a daily digest of key metrics.',
          SettingField.emailDigest,
        ),
      ],
    ),
  );

  Widget _appearance() => SettingsCard(
    title: 'Appearance & Theme',
    bottomPadding: 22,
    child: Column(
      children: [
        _toggle(
          'Dark Mode',
          'Switch the application to a dark theme.',
          SettingField.darkMode,
        ),
        _toggle(
          'Compact Mode',
          'Reduce padding for a denser layout.',
          SettingField.compactMode,
        ),
        const SizedBox(height: 14),
        _dropdown('Font Size', SettingField.fontSize),
      ],
    ),
  );

  Widget _billing() => SettingsCard(
    title: 'Billing & Subscription',
    bottomPadding: 22,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SettingsGrid(
          columns: 3,
          children: [
            _billingValue('Current Plan', widget.settings?.currentPlan),
            _billingValue('Renewal Date', widget.settings?.renewalDate),
            _billingValue(
              'Subscription Status',
              widget.settings?.subscriptionStatus,
            ),
          ],
        ),
        const SizedBox(height: 16),
        _greenButton('Upgrade Plan', _action(widget.onUpgradePlan)),
      ],
    ),
  );

  Widget _billingValue(String label, String? value) {
    final theme = AppColors.of(context);
    return Container(
      constraints: const BoxConstraints(minHeight: 60),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: theme.isDark ? theme.secondarySurface : SettingsPalette.soft,
        border: Border.all(
          color: theme.isDark ? theme.border : SettingsPalette.border,
        ),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label.toUpperCase(),
            style: TextStyle(
              color: theme.isDark
                  ? theme.secondaryText
                  : SettingsPalette.description,
              fontSize: 10,
              fontWeight: FontWeight.w600,
              height: 1.3,
              letterSpacing: 0.3,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value ?? 'Unavailable',
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
              color: theme.isDark
                  ? theme.primaryText
                  : const Color(0xFF0F172A),
              height: 1.35,
            ),
          ),
        ],
      ),
    );
  }

  Widget _advanced() => SettingsCard(
    title: 'Advanced Configuration',
    bottomPadding: 22,
    child: Column(
      children: [
        _toggle(
          'Developer Mode',
          'Enable detailed error logs and debug tools.',
          SettingField.developerMode,
        ),
        const SizedBox(height: 16),
        SettingsGrid(
          children: [
            SettingsActionTile(
              title: 'Backup Settings',
              description: 'Download a backup of your configuration.',
              icon: LucideIcons.download,
              onTap: _action(widget.onBackup),
            ),
            SettingsActionTile(
              title: 'Restore Data',
              description:
                  'Full account restore requires backend support (Coming Soon).',
              icon: LucideIcons.cloudUpload,
              onTap: _action(widget.onRestore),
            ),
            SettingsActionTile(
              title: 'Export Settings',
              description: 'Export settings as a JSON file.',
              icon: LucideIcons.download,
              onTap: _action(widget.onExport),
            ),
            SettingsActionTile(
              title: 'Import Settings',
              description: 'Import settings from a JSON file.',
              icon: LucideIcons.cloudUpload,
              onTap: _action(widget.onImport),
            ),
          ],
        ),
      ],
    ),
  );

  Widget _greenButton(String label, VoidCallback? onPressed) => ElevatedButton(
    onPressed: onPressed,
    style: ElevatedButton.styleFrom(
      minimumSize: const Size(0, 36),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 9),
      backgroundColor: SettingsPalette.green,
      foregroundColor: Colors.white,
      disabledBackgroundColor: SettingsPalette.green.withValues(alpha: 0.5),
      disabledForegroundColor: Colors.white,
      textStyle: const TextStyle(
        fontFamily: 'Inter',
        fontSize: 12,
        fontWeight: FontWeight.w600,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      elevation: 0,
    ),
    child: Text(label),
  );

  Widget _finPro() {
    final icai = widget.icaiVerification;
    final verified =
        (widget.settings?.finProVerified == true) || (icai?.isVerified == true);
    final isPending = !verified && (icai?.isPendingReview == true);
    final theme = AppColors.of(context);

    if (isPending) {
      final applicantName =
          icai!.fullName.trim().isNotEmpty ? icai.fullName.trim() : 'Applicant';
      final regLabel = icai.membershipNo.trim().isNotEmpty
          ? 'ICAI #${icai.membershipNo.trim()}'
          : 'ICAI Pending';

      return Column(
        children: [
          if (!_icaiBannerDismissed) ...[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
              decoration: BoxDecoration(
                color: theme.isDark
                    ? theme.primaryGreen.withValues(alpha: 0.16)
                    : const Color(0xFFECFDF5),
                border: Border.all(
                  color: theme.isDark
                      ? theme.primaryGreen.withValues(alpha: 0.4)
                      : const Color(0xFFA7F3D0),
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'ICAI membership credentials submitted successfully. Awaiting institutional approval by administrator.',
                      style: TextStyle(
                        color: theme.isDark
                            ? theme.primaryGreen
                            : const Color(0xFF065F46),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  InkWell(
                    onTap: () => setState(() => _icaiBannerDismissed = true),
                    borderRadius: BorderRadius.circular(12),
                    child: Padding(
                      padding: const EdgeInsets.all(2),
                      child: Icon(
                        LucideIcons.x,
                        size: 15,
                        color: theme.isDark
                            ? theme.primaryGreen
                            : const Color(0xFF065F46),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
          ],
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: theme.isDark
                  ? LinearGradient(
                      colors: [
                        theme.cardSurface,
                        const Color(0xFF2B2416),
                      ],
                    )
                  : const LinearGradient(
                      colors: [Color(0xFFFFFBEB), Color(0xFFFEF3C7)],
                    ),
              border: Border.all(color: const Color(0xFFF59E0B)),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF59E0B),
                        borderRadius: BorderRadius.circular(11),
                      ),
                      child: const Icon(
                        LucideIcons.clock,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFB45309),
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: const Text(
                              'VERIFICATION PENDING APPROVAL',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 9.5,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.3,
                              ),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'ICAI Verification Under Administrator Review',
                            style: TextStyle(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w800,
                              height: 1.3,
                              color: theme.primaryText,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Your submission for $applicantName ($regLabel) has been dispatched to the Cliks Administrator. The dashboard and subscription will open once approved.',
                            style: TextStyle(
                              color: theme.secondaryText,
                              fontSize: 11.5,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    OutlinedButton(
                      onPressed: _action(widget.onVerifyIcai),
                      style: OutlinedButton.styleFrom(
                        backgroundColor: theme.isDark
                            ? theme.secondarySurface
                            : Colors.white,
                        foregroundColor: theme.primaryText,
                        side: BorderSide(color: theme.border),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(9),
                        ),
                        textStyle: const TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      child: const Text('Modify Details'),
                    ),
                    ElevatedButton.icon(
                      onPressed: _action(widget.onSimulateAdminVerify),
                      icon: const Icon(LucideIcons.sparkles, size: 14),
                      label: const Text('Simulate Admin Verify'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF10B981),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(9),
                        ),
                        textStyle: const TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          CustomPaint(
            painter: _DashedPanelPainter(color: theme.border),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 38),
              child: Column(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: theme.isDark
                          ? theme.secondarySurface
                          : const Color(0xFFF0FDF4),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      LucideIcons.lock,
                      color: theme.secondaryText,
                      size: 20,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'FIN-PRO Dashboard & Subscription Locked',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: theme.primaryText,
                      fontSize: 14.5,
                      fontWeight: FontWeight.w700,
                      height: 1.35,
                    ),
                  ),
                  const SizedBox(height: 6),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 460),
                    child: Text(
                      'Your credentials have been submitted and are awaiting administrator verification. The FIN-PRO subscription plans and auditor dashboard will automatically unlock once approved.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: theme.secondaryText,
                        fontSize: 11.5,
                        height: 1.45,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    }

    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: theme.isDark
                ? LinearGradient(
                    colors: [
                      theme.cardSurface,
                      const Color(0xFF17253B),
                    ],
                  )
                : const LinearGradient(
                    colors: [Color(0xFFEFF6FF), Color(0xFFDBEAFE)],
                  ),
            border: Border.all(color: const Color(0xFF3B82F6)),
            borderRadius: BorderRadius.circular(14),
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final copy = Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1D4ED8),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Text(
                      verified == true
                          ? 'VERIFIED'
                          : verified == false
                          ? 'VERIFICATION REQUIRED'
                          : 'VERIFICATION STATUS UNAVAILABLE',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 9.5,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.3,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Chartered Accountant (ICAI) Credential Gate',
                    style: TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w800,
                      height: 1.3,
                      color: theme.primaryText,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'FIN-PRO is exclusively accessible to certified Chartered Accountants with an active Certificate of Practice (COP). Only verified CA professionals can access this suite.',
                    style: TextStyle(
                      color: theme.secondaryText,
                      fontSize: 11.5,
                      height: 1.4,
                    ),
                  ),
                ],
              );
              final verify = ElevatedButton.icon(
                onPressed: verified == true
                    ? null
                    : _action(widget.onVerifyIcai),
                icon: const Icon(LucideIcons.shieldCheck, size: 15),
                label: const Text('Verify ICAI Credentials'),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(0, 38),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 9,
                  ),
                  backgroundColor: const Color(0xFF2456E4),
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: const Color(0xFF93B4EE),
                  disabledForegroundColor: Colors.white,
                  textStyle: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                  elevation: 3,
                  shadowColor: const Color(0x282456E4),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(9),
                  ),
                ),
              );
              final badge = Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: const Color(0xFF2563EB),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: const Icon(
                  LucideIcons.award,
                  color: Colors.white,
                  size: 20,
                ),
              );
              if (constraints.maxWidth < 900) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    badge,
                    const SizedBox(height: 12),
                    copy,
                    const SizedBox(height: 16),
                    verify,
                  ],
                );
              }
              return Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  badge,
                  const SizedBox(width: 14),
                  Expanded(child: copy),
                  const SizedBox(width: 24),
                  verify,
                ],
              );
            },
          ),
        ),
        const SizedBox(height: 16),
        CustomPaint(
          painter: _DashedPanelPainter(color: theme.border),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 38),
            child: Column(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: theme.isDark
                        ? theme.secondarySurface
                        : const Color(0xFFF0FDF4),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    verified == true ? LucideIcons.lockOpen : LucideIcons.lock,
                    color: theme.secondaryText,
                    size: 20,
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  verified == true
                      ? 'FIN-PRO Dashboard & Subscription'
                      : 'FIN-PRO Dashboard & Subscription Locked',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: theme.primaryText,
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                    height: 1.35,
                  ),
                ),
                const SizedBox(height: 6),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 460),
                  child: Text(
                    verified == true
                        ? 'Your ICAI credentials have been verified.'
                        : 'To access FIN-PRO subscriptions and open the auditor dashboard, you must first verify your ICAI registration credentials above.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: theme.secondaryText,
                      fontSize: 11.5,
                      height: 1.45,
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                _greenButton(
                  verified == true
                      ? 'Open FIN-PRO Dashboard'
                      : 'Verify ICAI Credentials Now',
                  _action(
                    verified == true
                        ? widget.onOpenFinPro
                        : widget.onVerifyIcai,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _DashedPanelPainter extends CustomPainter {
  const _DashedPanelPainter({this.color = const Color(0xFFE8EEEE)});
  final Color color;
  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          (Offset.zero & size).deflate(0.5),
          const Radius.circular(14),
        ),
      );
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..color = color;
    for (final metric in path.computeMetrics()) {
      for (double position = 0; position < metric.length; position += 7) {
        canvas.drawPath(metric.extractPath(position, position + 3), paint);
      }
    }
  }

  @override
  bool shouldRepaint(_DashedPanelPainter oldDelegate) => false;
}
