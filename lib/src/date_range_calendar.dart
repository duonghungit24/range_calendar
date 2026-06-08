import 'package:flutter/material.dart';

import 'theme/range_calendar_labels.dart';
import 'theme/range_calendar_theme.dart';
import 'utils/calendar_date_utils.dart';
import 'widgets/calendar_header.dart';
import 'widgets/month_grid.dart';
import 'widgets/weekday_row.dart';

/// An embeddable, dependency-free date-range calendar.
///
/// Hosts a lazy [PageView] of months so only the visible month rebuilds when
/// the selection changes. Emits `(start, end)` on every tap via [onChanged];
/// `end` is `null` while the user has only picked the first endpoint.
class DateRangeCalendar extends StatefulWidget {
  const DateRangeCalendar({
    super.key,
    this.initialStart,
    this.initialEnd,
    this.minDate,
    this.maxDate,
    this.firstWeekday = DateTime.monday,
    required this.labels,
    required this.theme,
    required this.onChanged,
  });

  final DateTime? initialStart;
  final DateTime? initialEnd;
  final DateTime? minDate;
  final DateTime? maxDate;
  final int firstWeekday;
  final RangeCalendarLabels labels;
  final RangeCalendarTheme theme;
  final void Function(DateTime? start, DateTime? end) onChanged;

  @override
  State<DateRangeCalendar> createState() => _DateRangeCalendarState();
}

class _DateRangeCalendarState extends State<DateRangeCalendar> {
  late final DateTime _firstMonth;
  late final int _pageCount;
  late final PageController _controller;
  late DateTime _focusedMonth;
  DateTime? _start;
  DateTime? _end;

  @override
  void initState() {
    super.initState();
    _firstMonth = startOfMonth(widget.minDate ?? DateTime(2000));
    final lastMonth = startOfMonth(widget.maxDate ?? DateTime(2100, 12));
    _pageCount = monthsBetween(_firstMonth, lastMonth) + 1;

    _start = widget.initialStart;
    _end = widget.initialEnd;
    _focusedMonth = startOfMonth(widget.initialStart ?? DateTime.now());
    final initialPage =
        monthsBetween(_firstMonth, _focusedMonth).clamp(0, _pageCount - 1);
    _focusedMonth = addMonths(_firstMonth, initialPage);
    _controller = PageController(initialPage: initialPage);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  int get _currentPage => monthsBetween(_firstMonth, _focusedMonth);

  void _animateTo(int page) {
    if (page < 0 || page >= _pageCount) return;
    _controller.animateToPage(
      page,
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeInOut,
    );
  }

  void _onDayTap(DateTime day) {
    setState(() {
      final pickingFresh = _start == null || (_start != null && _end != null);
      if (pickingFresh) {
        _start = day;
        _end = null;
      } else if (day.isBefore(_start!)) {
        _end = _start;
        _start = day;
      } else {
        _end = day;
      }
    });
    widget.onChanged(_start, _end);
  }

  @override
  Widget build(BuildContext context) {
    final theme = widget.theme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CalendarHeader(
          title: widget.labels.header(_focusedMonth.month, _focusedMonth.year),
          theme: theme,
          onPrev: _currentPage > 0 ? () => _animateTo(_currentPage - 1) : null,
          onNext: _currentPage < _pageCount - 1
              ? () => _animateTo(_currentPage + 1)
              : null,
        ),
        WeekdayRow(labels: widget.labels, theme: theme),
        SizedBox(
          height: theme.cellExtent * 6,
          child: PageView.builder(
            controller: _controller,
            itemCount: _pageCount,
            onPageChanged: (page) =>
                setState(() => _focusedMonth = addMonths(_firstMonth, page)),
            itemBuilder: (context, page) {
              final month = addMonths(_firstMonth, page);
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: MonthGrid(
                  month: month,
                  theme: theme,
                  firstWeekday: widget.firstWeekday,
                  rangeStart: _start,
                  rangeEnd: _end,
                  minDate: widget.minDate,
                  maxDate: widget.maxDate,
                  onDayTap: _onDayTap,
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
