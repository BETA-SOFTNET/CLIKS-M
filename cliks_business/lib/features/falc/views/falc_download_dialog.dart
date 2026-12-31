import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import '../../../core/localization/l10n_ext.dart';

/// Shows the "Download Document" modal for FALC calculator PDF exports,
/// supporting both Normal Download and Password Protected Download.
Future<void> showFalcDownloadDialog({
  required BuildContext context,
  required String filename,
  required Future<void> Function(String? password) onDownload,
}) {
  return showDialog<void>(
    context: context,
    barrierDismissible: true,
    builder: (_) => _FalcDownloadDocumentDialog(
      filename: filename,
      onDownload: onDownload,
    ),
  );
}

class _FalcDownloadDocumentDialog extends StatefulWidget {
  final String filename;
  final Future<void> Function(String? password) onDownload;

  const _FalcDownloadDocumentDialog({
    required this.filename,
    required this.onDownload,
  });

  @override
  State<_FalcDownloadDocumentDialog> createState() =>
      _FalcDownloadDocumentDialogState();
}

class _FalcDownloadDocumentDialogState
    extends State<_FalcDownloadDocumentDialog> {
  bool _passwordProtected = false;
  bool _obscurePass = true;
  bool _obscureConfirm = true;
  bool _isBusy = false;
  String? _err;
  final _passCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();

  @override
  void dispose() {
    _passCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  Future<void> _handleDownload() async {
    String? password;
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
      password = p1;
    }

    setState(() {
      _isBusy = true;
      _err = null;
    });
    try {
      await widget.onDownload(password);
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

  Widget _optionTile({
    required bool selected,
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: _isBusy ? null : onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFF0FDF4) : const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected
                ? const Color(0xFF14532D)
                : const Color(0xFFE2E8F0),
            width: selected ? 1.4 : 1,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 18,
              height: 18,
              margin: const EdgeInsets.only(top: 2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: selected
                      ? const Color(0xFF14532D)
                      : const Color(0xFF94A3B8),
                  width: 1.6,
                ),
              ),
              alignment: Alignment.center,
              child: selected
                  ? Container(
                      width: 9,
                      height: 9,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFF14532D),
                      ),
                    )
                  : null,
            ),
            const SizedBox(width: 12),
            Padding(
              padding: const EdgeInsets.only(top: 1),
              child: Icon(
                icon,
                size: 17,
                color: selected
                    ? const Color(0xFF14532D)
                    : const Color(0xFF334155),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF14532D),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 11.5,
                      color: Color(0xFF475569),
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
                        Text(
                          Localizations.of<AppLocalizations>(
                                context,
                                AppLocalizations,
                              )?.falcDownloadDocument ??
                              'Download Document',
                          style: const TextStyle(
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
}
