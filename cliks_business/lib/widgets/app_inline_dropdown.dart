import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Inline expanding dropdown that opens its option list directly below the
/// field inside the current form/dialog, avoiding floating popup menus that
/// jump or overlap when the mobile keyboard closes.
class AppInlineDropdown<T> extends StatefulWidget {
  const AppInlineDropdown({
    super.key,
    required this.value,
    required this.items,
    required this.onChanged,
    this.hint,
    this.height = 42,
    this.padding = const EdgeInsets.symmetric(horizontal: 12),
    this.borderColor = const Color(0xFFE2E8F0),
    this.activeBorderColor = const Color(0xFF17633D),
    this.borderRadius = 10,
    this.textStyle,
    this.fillColor = Colors.white,
  });

  final T? value;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?>? onChanged;
  final String? hint;
  final double height;
  final EdgeInsetsGeometry padding;
  final Color borderColor;
  final Color activeBorderColor;
  final double borderRadius;
  final TextStyle? textStyle;
  final Color fillColor;

  @override
  State<AppInlineDropdown<T>> createState() => _AppInlineDropdownState<T>();
}

class _AppInlineDropdownState<T> extends State<AppInlineDropdown<T>> {
  bool _isOpen = false;

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onChanged != null;
    DropdownMenuItem<T>? selectedItem;
    for (final item in widget.items) {
      if (item.value == widget.value) {
        selectedItem = item;
        break;
      }
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        InkWell(
          onTap: enabled ? () => setState(() => _isOpen = !_isOpen) : null,
          borderRadius: BorderRadius.circular(widget.borderRadius),
          child: Container(
            height: widget.height,
            padding: widget.padding,
            decoration: BoxDecoration(
              color: enabled ? widget.fillColor : const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(widget.borderRadius),
              border: Border.all(
                color: _isOpen ? widget.activeBorderColor : widget.borderColor,
                width: _isOpen ? 1.5 : 1.0,
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: selectedItem != null
                      ? DefaultTextStyle.merge(
                          style: widget.textStyle ??
                              const TextStyle(
                                fontSize: 13,
                                color: Color(0xFF0F172A),
                                fontWeight: FontWeight.w500,
                              ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          child: selectedItem.child,
                        )
                      : Text(
                          widget.hint ?? 'Select...',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 13,
                            color: Color(0xFF94A3B8),
                          ),
                        ),
                ),
                const SizedBox(width: 6),
                Icon(
                  _isOpen ? LucideIcons.chevronUp : LucideIcons.chevronDown,
                  size: 15,
                  color: const Color(0xFF64748B),
                ),
              ],
            ),
          ),
        ),
        if (_isOpen && widget.items.isNotEmpty)
          Container(
            margin: const EdgeInsets.only(top: 4),
            constraints: const BoxConstraints(maxHeight: 210),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(widget.borderRadius),
              border: Border.all(color: widget.borderColor),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.06),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            clipBehavior: Clip.antiAlias,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: widget.items.map((item) {
                  final isSelected = item.value == widget.value;
                  return InkWell(
                    onTap: () {
                      setState(() => _isOpen = false);
                      widget.onChanged?.call(item.value);
                    },
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      color: isSelected
                          ? const Color(0xFFECFDF5)
                          : Colors.transparent,
                      child: Row(
                        children: [
                          Expanded(
                            child: DefaultTextStyle.merge(
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: isSelected
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                                color: isSelected
                                    ? widget.activeBorderColor
                                    : const Color(0xFF0F172A),
                              ),
                              child: item.child,
                            ),
                          ),
                          if (isSelected) ...[
                            const SizedBox(width: 8),
                            Icon(
                              LucideIcons.check,
                              size: 14,
                              color: widget.activeBorderColor,
                            ),
                          ],
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
      ],
    );
  }
}
