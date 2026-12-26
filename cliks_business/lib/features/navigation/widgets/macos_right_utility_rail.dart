import 'package:bit_tool_module/bit_tool_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/network/token_service.dart';

final macosBetaAppsVisibleProvider = StateProvider<bool>((ref) => false);

class MacOSRightUtilityRail extends ConsumerStatefulWidget {
  const MacOSRightUtilityRail({super.key});

  @override
  ConsumerState<MacOSRightUtilityRail> createState() =>
      _MacOSRightUtilityRailState();
}

class _MacOSRightUtilityRailState
    extends ConsumerState<MacOSRightUtilityRail> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _syncHostContext());
  }

  Future<void> _syncHostContext() async {
    if (!mounted) return;
    ref.read(bitToolTokenProvider.notifier).state ??=
        () => TokenService.getAccessToken();
    final email = await TokenService.getUserEmail();
    final name = await TokenService.getUserName();
    if (!mounted) return;
    if (email != null && email.trim().isNotEmpty) {
      ref.read(bitToolActiveAccountProvider.notifier).state =
          BitToolHostAccount(
            id: email.trim().toLowerCase(),
            email: email.trim(),
            name: (name != null && name.trim().isNotEmpty)
                ? name.trim()
                : email.split('@').first,
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    return const BitToolRightUtilityRail();
  }
}
