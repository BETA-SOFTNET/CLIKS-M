import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../../core/localization/l10n_ext.dart';
import '../../../models/split_models.dart';

class ShareStatementDialog extends StatelessWidget {
  const ShareStatementDialog({
    super.key,
    required this.group,
    required this.summaryText,
    required this.onMoreOptions,
    required this.onCopied,
  });

  final SplitGroup group;
  final String summaryText;
  final Future<void> Function() onMoreOptions;
  final VoidCallback onCopied;

  @override
  Widget build(BuildContext context) {
    final maxHeight =
        (MediaQuery.sizeOf(context).height -
                MediaQuery.viewInsetsOf(context).bottom -
                40)
            .clamp(240.0, 640.0);
    final l = Localizations.of<AppLocalizations>(context, AppLocalizations);

    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 400, maxHeight: maxHeight),
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  const Icon(
                    LucideIcons.share2,
                    size: 18,
                    color: Color(0xFF14532D),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      l?.splitShareStatement ?? 'Share Statement',
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF14532D),
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () => Navigator.of(context).pop(),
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
              const SizedBox(height: 16),
              _shareTile(
                icon: LucideIcons.messageCircle,
                label: l?.splitShareWhatsApp ?? 'Share via WhatsApp',
                onTap: () async {
                  Navigator.of(context).pop();
                  final uri = Uri.parse(
                    'https://wa.me/?text=${Uri.encodeComponent(summaryText)}',
                  );
                  await launchUrl(uri, mode: LaunchMode.externalApplication);
                },
              ),
              const SizedBox(height: 10),
              _shareTile(
                icon: LucideIcons.mail,
                label: l?.splitShareEmail ?? 'Share via Email',
                onTap: () async {
                  Navigator.of(context).pop();
                  final uri = Uri(
                    scheme: 'mailto',
                    queryParameters: {
                      'subject': '${group.title} - Split Statement',
                      'body': summaryText,
                    },
                  );
                  await launchUrl(uri);
                },
              ),
              const SizedBox(height: 10),
              _shareTile(
                icon: LucideIcons.copy,
                label: l?.splitCopyStatementSummary ?? 'Copy Statement Summary',
                onTap: () async {
                  await Clipboard.setData(ClipboardData(text: summaryText));
                  if (context.mounted) Navigator.of(context).pop();
                  onCopied();
                },
              ),
              const SizedBox(height: 10),
              _shareTile(
                icon: LucideIcons.ellipsis,
                label: l?.splitMoreSharingOptions ?? 'More Sharing Options',
                onTap: () async {
                  Navigator.of(context).pop();
                  await onMoreOptions();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _shareTile({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: Row(
          children: [
            Icon(icon, size: 17, color: const Color(0xFF14532D)),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF14532D),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
