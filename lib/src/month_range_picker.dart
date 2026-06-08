import 'package:flutter/material.dart';

import 'models/date_range.dart';
import 'theme/range_calendar_labels.dart';
import 'theme/range_calendar_theme.dart';
import 'widgets/calendar_header.dart';
import 'widgets/sheet_scaffold.dart';

/// Presents a month-range picker (year pager + 3×4 month grid) as a bottom
/// sheet. Resolves to a [DateRange] whose bounds are the first day of the
/// selected start/end months, or `null` when dismissed.
Future<DateRange?> showMonthRangeCalendar({
  required BuildContext context,
  required DateTime minDate,
  required DateTime maxDate,
  DateRange? initialRange,
  RangeCalendarLabels labels = RangeCalendarLabels.en,
  RangeCalendarTheme? theme,
  bool isDismissible = true,
}) {
  final resolved = (theme ?? const RangeCalendarTheme())
      .merge(RangeCalendarTheme.of(context));
  return showModalBottomSheet<DateRange>(
    context: context,
    isScrollControlled: true,
    isDismissible: isDismissible,
    backgroundColor: Colors.transparent,
    builder: (_) => _MonthRangeSheet(
      minDate: minDate,
      maxDate: maxDate,
      initialRange: initialRange,
      labels: labels,
      theme: resolved,
    ),
  );
}

class _MonthRangeSheet extends StatefulWidget {
  const _MonthRangeSheet({
    required this.minDate,
    required this.maxDate,
    required this.initialRange,
    required this.labels,
    required this.theme,
  });

  final DateTime minDate;
  final DateTime maxDate;
  final DateRange? initialRange;
  final RangeCalendarLabels labels;
  final RangeCalendarTheme theme;

  @override
  State<_MonthRangeSheet> createState() => _MonthRangeSheetState();
}

class _MonthRangeSheetState extends State<_MonthRangeSheet> {
  late final List<int> _years;
  late final PageController _pager;
  late int _page;
  DateTime? _start;
  DateTime? _end;

  @override
  void initState() {
    super.initState();
    _years = [
      for (var y = widget.minDate.year; y <= widget.maxDate.year; y++) y,
    ];
    _start = widget.initialRange?.start;
    _end = widget.initialRange?.end;
    final initYear = _start?.year ?? DateTime.now().year;
    _page = _years.indexOf(initYear).clamp(0, _years.length - 1);
    _pager = PageController(initialPage: _page);
  }

  @override
  void dispose() {
    _pager.dispose();
    super.dispose();
  }

  void _go(int page) {
    if (page < 0 || page >= _years.length) return;
    _pager.animateToPage(page,
        duration: const Duration(milliseconds: 260), curve: Curves.easeInOut);
  }

  bool _disabled(DateTime m) =>
      m.isBefore(DateTime(widget.minDate.year, widget.minDate.month)) ||
      m.isAfter(DateTime(widget.maxDate.year, widget.maxDate.month));

  bool _inRange(DateTime m) {
    if (_start == null || _end == null) return false;
    return !m.isBefore(_start!) && !m.isAfter(_end!);
  }

  void _tap(DateTime m) {
    setState(() {
      if (_start == null || (_start != null && _end != null)) {
        _start = m;
        _end = null;
      } else if (m.isBefore(_start!)) {
        _end = _start;
        _start = m;
      } else {
        _end = m;
      }
    });
  }

  void _confirm() {
    final start = _start ?? DateTime(DateTime.now().year, DateTime.now().month);
    Navigator.pop(context, DateRange(start, _end ?? start));
  }

  @override
  Widget build(BuildContext context) {
    return SheetScaffold(
      title: widget.labels.monthTitle,
      confirmLabel: widget.labels.confirm,
      theme: widget.theme,
      onConfirm: _confirm,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CalendarHeader(
            title: '${_years[_page]}',
            theme: widget.theme,
            onPrev: _page > 0 ? () => _go(_page - 1) : null,
            onNext: _page < _years.length - 1 ? () => _go(_page + 1) : null,
          ),
          SizedBox(
            height: widget.theme.cellExtent * 4 + 30,
            child: PageView.builder(
              controller: _pager,
              itemCount: _years.length,
              onPageChanged: (p) => setState(() => _page = p),
              itemBuilder: (_, p) => _yearGrid(_years[p]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _yearGrid(int year) {
    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 12,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 2.4,
      ),
      itemBuilder: (_, i) => _monthCell(DateTime(year, i + 1)),
    );
  }

  Widget _monthCell(DateTime month) {
    final theme = widget.theme;
    final disabled = _disabled(month);
    final selected = (month.year == _start?.year &&
            month.month == _start?.month) ||
        (month.year == _end?.year && month.month == _end?.month);
    final highlighted = selected || _inRange(month);

    final color = disabled
        ? theme.disabled
        : highlighted
            ? theme.onPrimary
            : theme.onSurface;

    return GestureDetector(
      onTap: disabled ? null : () => _tap(month),
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: highlighted ? theme.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(theme.selectedRadius),
        ),
        child: Text(
          widget.labels.months[month.month - 1],
          style: (theme.dayTextStyle ?? const TextStyle(fontSize: 14))
              .copyWith(color: color),
        ),
      ),
    );
  }
}
