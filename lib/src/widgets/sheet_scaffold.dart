import 'package:flutter/material.dart';

import '../theme/range_calendar_theme.dart';

/// Shared chrome for the bottom-sheet pickers: a centred title with a grab
/// handle, the supplied [child] body, a divider and a full-width confirm
/// button. Keeps both pickers visually identical and DRY.
class SheetScaffold extends StatelessWidget {
  const SheetScaffold({
    super.key,
    required this.title,
    required this.confirmLabel,
    required this.theme,
    required this.onConfirm,
    required this.child,
  });

  final String title;
  final String confirmLabel;
  final RangeCalendarTheme theme;
  final VoidCallback onConfirm;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: theme.surface,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(theme.sheetRadius),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 12),
          _GrabHandle(color: theme.dividerColor),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Text(
              title,
              style: (theme.titleTextStyle ??
                      const TextStyle(fontSize: 16, fontWeight: FontWeight.w700))
                  .copyWith(color: theme.onSurface),
            ),
          ),
          child,
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Divider(color: theme.dividerColor, height: 1),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(
              16,
              16,
              16,
              MediaQuery.of(context).viewInsets.bottom + 16,
            ),
            child: SafeArea(
              top: false,
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: onConfirm,
                  style: FilledButton.styleFrom(
                    backgroundColor: theme.primary,
                    foregroundColor: theme.onPrimary,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(theme.selectedRadius + 4),
                    ),
                  ),
                  child: Text(
                    confirmLabel,
                    style: (theme.confirmTextStyle ??
                            const TextStyle(
                                fontSize: 15, fontWeight: FontWeight.w500))
                        .copyWith(color: theme.onPrimary),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GrabHandle extends StatelessWidget {
  const _GrabHandle({this.color});

  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 4,
      decoration: BoxDecoration(
        color: color ?? Colors.black12,
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }
}
