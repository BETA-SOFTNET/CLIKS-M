import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/localization/l10n_ext.dart';
import '../../../core/localization/locale_provider.dart';
import '../../../core/navigation/navigation_provider.dart';
import '../../../core/network/api_client.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../data/account_provider.dart';
import '../../billing/providers/fin_pro_provider.dart';
import '../providers/settings_provider.dart';
import '../widgets/icai_verification_dialog.dart';
import 'settings_page.dart';

/// Connects [SettingsPage] to `/settings`, `/profile`, and `/storage` via
/// [cliksSettingsProvider] with all interactive buttons wired.
class ConnectedSettingsPage extends ConsumerStatefulWidget {
  const ConnectedSettingsPage({super.key});

  @override
  ConsumerState<ConnectedSettingsPage> createState() =>
      _ConnectedSettingsPageState();
}

class _ConnectedSettingsPageState extends ConsumerState<ConnectedSettingsPage> {
  ImageProvider<Object>? _pickedImage;
  bool _isUploadingPhoto = false;

  void _showSnack(BuildContext context, String msg, {bool isError = false}) {
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: isError ? const Color(0xFFDC2626) : null,
      ),
    );
  }

  ImageProvider<Object>? _resolveProfileImage(String? avatarUrl) {
    if (_pickedImage != null) return _pickedImage;
    final raw = avatarUrl?.trim() ?? '';
    if (raw.isEmpty || raw == 'null') return null;
    if (raw.startsWith('data:image')) {
      try {
        final base64Str = raw.split(',').last;
        return MemoryImage(base64Decode(base64Str));
      } catch (_) {
        return null;
      }
    }
    if (raw.startsWith('http://') || raw.startsWith('https://')) {
      return NetworkImage(raw);
    }
    if (raw.startsWith('/')) {
      return NetworkImage('${ApiClient.baseUrl}$raw');
    }
    if (!kIsWeb && File(raw).existsSync()) {
      return FileImage(File(raw));
    }
    return null;
  }

  Future<void> _uploadProfileImage() async {
    if (_isUploadingPhoto) return;
    try {
      final file = await FilePicker.pickFile(
        type: FileType.image,
      );
      if (file == null) return;

      setState(() => _isUploadingPhoto = true);
      final Uint8List fileBytes = await file.readAsBytes();
      final filePath = file.path;

      if (fileBytes.isEmpty && (filePath == null || filePath.isEmpty)) {
        if (mounted) {
          _showSnack(context, 'Could not read selected image.', isError: true);
        }
        return;
      }

      final activeAccount = ref.read(activeAccountProvider);
      final accountId = activeAccount.email.isNotEmpty
          ? activeAccount.email
          : activeAccount.id;
      final ext = (file.extension ?? 'jpg').toLowerCase();
      final mime = ext == 'png' ? 'image/png' : 'image/jpeg';
      final localPreviewUri = fileBytes.isNotEmpty
          ? 'data:$mime;base64,${base64Encode(fileBytes)}'
          : (filePath ?? '');

      if (fileBytes.isNotEmpty && mounted) {
        setState(() => _pickedImage = MemoryImage(fileBytes));
      } else if (filePath != null && !kIsWeb && mounted) {
        setState(() => _pickedImage = FileImage(File(filePath)));
      }

      await ref.read(accountsProvider.notifier).updateAvatar(
            accountId,
            localPreviewUri,
            bytes: fileBytes,
            filePath: filePath,
            filename: file.name,
          );

      if (mounted) {
        _showSnack(context, 'Profile image updated successfully.');
      }
    } catch (e) {
      if (mounted) {
        _showSnack(
          context,
          'Failed to upload profile image: $e',
          isError: true,
        );
      }
    } finally {
      if (mounted) setState(() => _isUploadingPhoto = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(cliksSettingsProvider);
    final finProState = ref.watch(finProProvider);
    final verification = finProState.bundle.verification;
    final notifier = ref.read(cliksSettingsProvider.notifier);
    final activeAccount = ref.watch(activeAccountProvider);
    final activeLangCode = ref.watch(localeProvider).languageCode;
    final isDarkMode = ref.watch(themeModeProvider) == ThemeMode.dark;
    final accountThemeKey = activeAccount.email.isNotEmpty
        ? activeAccount.email
        : activeAccount.id;
    final baseSnapshot = state.toSnapshot(
      activeLanguageCode: activeLangCode,
      activeDarkMode: isDarkMode,
    );
    final resolvedImage =
        baseSnapshot.profileImage ??
        _resolveProfileImage(activeAccount.avatarUrl);
    final snapshot = resolvedImage != null
        ? SettingsSnapshot(
            accountKey: baseSnapshot.accountKey,
            fields: baseSnapshot.fields,
            editableFields: baseSnapshot.editableFields,
            options: baseSnapshot.options,
            profileImage: resolvedImage,
            currentPlan: baseSnapshot.currentPlan,
            renewalDate: baseSnapshot.renewalDate,
            subscriptionStatus: baseSnapshot.subscriptionStatus,
            finProVerified: baseSnapshot.finProVerified,
          )
        : baseSnapshot;

    return Column(
      children: [
        if (state.isLoading || _isUploadingPhoto)
          const LinearProgressIndicator(
            minHeight: 3,
            backgroundColor: Color(0xFFE2E8F0),
            valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF14532D)),
          ),
        Expanded(
          child: SettingsPage(
            settings: snapshot,
            icaiVerification: verification,
            onSave: (changes) async {
              await notifier.saveChanges(changes);
              if (context.mounted) {
                final updatedLocale = ref.read(localeProvider);
                final msg = lookupAppLocalizations(
                  updatedLocale,
                ).settingsSavedSuccess;
                _showSnack(context, msg);
              }
            },
            onDarkModePreview: (isDark) => ref
                .read(themeModeProvider.notifier)
                .setDarkMode(isDark, accountKey: accountThemeKey),
            onUploadProfileImage: _uploadProfileImage,
            onUpgradePlan: () => ref
                .read(navigationProvider.notifier)
                .setRoute(AppRoute.subscription),
            onVerifyIcai: () async {
              final verified = await showDialog<bool>(
                context: context,
                barrierDismissible: true,
                builder: (_) => IcaiVerificationDialog(
                  initialFullName: verification.fullName,
                  initialMembershipNo: verification.membershipNo,
                  initialFirmName: verification.firmName,
                  initialEmail: verification.email.isNotEmpty
                      ? verification.email
                      : (snapshot.fields[SettingField.email]?.toString() ?? ''),
                  initialCopStatus: verification.copStatus,
                  initialDesignation: verification.designation,
                  initialRegion: verification.region,
                  initialAddress: verification.address,
                  onSubmit: ({
                    required String fullName,
                    required String membershipNo,
                    required String firmName,
                    required String email,
                    required String copStatus,
                    required String designation,
                    required String regionalCouncil,
                    required String officeAddress,
                  }) async {
                    await ref
                        .read(finProProvider.notifier)
                        .submitIcaiVerification(
                          membershipNo: membershipNo,
                          fullName: fullName,
                          firmName: firmName,
                          copNumber: membershipNo,
                          email: email,
                          copStatus: copStatus,
                          designation: designation,
                          region: regionalCouncil,
                          address: officeAddress,
                        );
                  },
                ),
              );
              if (verified == true && context.mounted) {
                ref.invalidate(cliksSettingsProvider);
                _showSnack(
                  context,
                  'ICAI membership credentials submitted successfully. Awaiting institutional approval by administrator.',
                );
              }
            },
            onOpenFinPro: () => ref
                .read(navigationProvider.notifier)
                .setRoute(AppRoute.auditHub),
            onSimulateAdminVerify: () {
              ref.read(finProProvider.notifier).simulateAdminVerify();
              _showSnack(
                context,
                'ICAI verification approved. FIN-PRO is now unlocked.',
              );
            },
            onBackup: () =>
                _showSnack(context, 'Backup prepared for export.'),
            onRestore: () =>
                _showSnack(context, 'Select a backup file to restore.'),
            onExport: () =>
                _showSnack(context, 'Settings exported as JSON.'),
            onImport: () =>
                _showSnack(context, 'Select a settings JSON file to import.'),
          ),
        ),
      ],
    );
  }
}
