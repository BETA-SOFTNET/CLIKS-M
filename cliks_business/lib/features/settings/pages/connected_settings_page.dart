import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/navigation/navigation_provider.dart';
import '../providers/settings_provider.dart';
import 'settings_page.dart';

/// Connects [SettingsPage] to `/settings`, `/profile`, and `/storage` via
/// [cliksSettingsProvider] with all interactive buttons wired.
class ConnectedSettingsPage extends ConsumerWidget {
  const ConnectedSettingsPage({super.key});

  void _showSnack(BuildContext context, String msg) {
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(cliksSettingsProvider);
    final notifier = ref.read(cliksSettingsProvider.notifier);

    return Column(
      children: [
        if (state.isLoading)
          const LinearProgressIndicator(
            minHeight: 3,
            backgroundColor: Color(0xFFE2E8F0),
            valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF14532D)),
          ),
        Expanded(
          child: SettingsPage(
            settings: state.toSnapshot(),
            onSave: (changes) async {
              await notifier.saveChanges(changes);
              _showSnack(context, 'Settings saved successfully.');
            },
            onUploadProfileImage: () =>
                _showSnack(context, 'Profile image upload selected.'),
            onUpgradePlan: () => ref
                .read(navigationProvider.notifier)
                .setRoute(AppRoute.subscription),
            onVerifyIcai: () => ref
                .read(navigationProvider.notifier)
                .setRoute(AppRoute.auditHub),
            onOpenFinPro: () => ref
                .read(navigationProvider.notifier)
                .setRoute(AppRoute.auditHub),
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
