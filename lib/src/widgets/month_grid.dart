import 'package:flutter/material.dart';

import '../theme/range_calendar_theme.dart';
import '../utils/calendar_date_utils.dart';
import 'day_cell.dart';

/// Renders a single month as 7-column weeks of [DayCell]s.
///
/// Stateless: all selection state is derived from [rangeStart]/[rangeEnd], so
/// the [DateRangeCalendar] can host many of these inside a lazy PageView and
/// rebuild only the visible page when the selection changes.
class MonthGrid extends StatelessWidget {
  const MonthGrid({
    super.key,
    required this.month,
    required this.theme,
    required this.firstWeekday,
    required this.rangeStart,
    required this.rangeEnd,
    required this.minDate,
    required this.maxDate,
    required this.onDayTap,
  });

  final DateTime month;
  final RangeCalendarTheme theme;
  final int firstWeekday;
  final DateTime? rangeStart;
  final DateTime? rangeEnd;
  final DateTime? minDate;
  final DateTime? maxDate;
  final ValueChanged<DateTime> onDayTap;

  @override
  Widget build(BuildContext context) {
    final cells = monthDayGrid(month, firstWeekday);
    final weeks = <Widget>[];
    for (var i = 0; i < cells.length; i += 7) {
      weeks.add(Row(
        children: [
          for (var j = i; j < i + 7; j++)
            Expanded(child: _buildCell(cells[j])),
        ],
      ));
    }
    return Column(mainAxisSize: MainAxisSize.min, children: weeks);
  }

  Widget _buildCell(DateTime? day) {
    if (day == null) {
      return DayCell(
        date: null,
        theme: theme,
        isRangeStart: false,
        isRangeEnd: false,
        isInRange: false,
        isToday: false,
        isDisabled: true,
        onTap: onDayTap,
      );
    }

    final hasEnd = rangeStart != null && rangeEnd != null;
    final isStart = isSameDay(day, rangeStart);
    final isEnd = isSameDay(day, rangeEnd);
    final inRange = hasEnd && isStrictlyBetween(day, rangeStart!, rangeEnd!);

    return DayCell(
      date: day,
      theme: theme,
      isRangeStart: isStart,
      isRangeEnd: hasEnd ? isEnd : false,
      isInRange: inRange,
      isToday: isSameDay(day, DateTime.now()),
      isDisabled: !isWithinBounds(day, minDate, maxDate),
      onTap: onDayTap,
    );
  }
}
