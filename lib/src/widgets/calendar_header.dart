import 'package:flutter/material.dart';

import '../theme/range_calendar_theme.dart';

/// "‹  March 2026  ›" navigation bar above the calendar grid.
///
/// Disabled chevrons (passing `null` callbacks) dim automatically; the parent
/// passes `null` when the previous/next month would leave the allowed bounds.
class CalendarHeader extends StatelessWidget {
  const CalendarHeader({
    super.key,
    required this.title,
    required this.theme,
    required this.onPrev,
    required this.onNext,
  });

  final String title;
  final RangeCalendarTheme theme;
  final VoidCallback? onPrev;
  final VoidCallback? onNext;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: onPrev,
          icon: const Icon(Icons.chevron_left),
          color: theme.headerColor,
          splashRadius: 22,
        ),
        Expanded(
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: (theme.headerTextStyle ??
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.w700))
                .copyWith(color: theme.headerColor),
          ),
        ),
        IconButton(
          onPressed: onNext,
          icon: const Icon(Icons.chevron_right),
          color: theme.headerColor,
          splashRadius: 22,
        ),
      ],
    );
  }
}
