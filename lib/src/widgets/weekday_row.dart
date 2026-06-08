import 'package:flutter/material.dart';

import '../theme/range_calendar_labels.dart';
import '../theme/range_calendar_theme.dart';

/// Monday-first row of weekday column headers.
class WeekdayRow extends StatelessWidget {
  const WeekdayRow({super.key, required this.labels, required this.theme});

  final RangeCalendarLabels labels;
  final RangeCalendarTheme theme;

  @override
  Widget build(BuildContext context) {
    final style = (theme.weekdayTextStyle ??
            const TextStyle(fontSize: 13, fontWeight: FontWeight.w500))
        .copyWith(color: theme.weekdayColor);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          for (final name in labels.weekdays)
            Expanded(
              child: Center(child: Text(name, style: style)),
            ),
        ],
      ),
    );
  }
}
