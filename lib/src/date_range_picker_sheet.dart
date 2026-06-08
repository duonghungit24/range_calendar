import 'package:flutter/material.dart';

import 'date_range_calendar.dart';
import 'models/date_range.dart';
import 'theme/range_calendar_labels.dart';
import 'theme/range_calendar_theme.dart';
import 'widgets/sheet_scaffold.dart';

/// Presents the day-range picker as a modal bottom sheet.
///
/// Resolves to the chosen [DateRange] on confirm, or `null` if the sheet is
/// dismissed. The package depends on nothing but Flutter, so this is a thin
/// wrapper over [showModalBottomSheet].
///
/// Named `showDateRangeCalendar` (not `showDateRangePicker`) to avoid shadowing
/// the Material SDK function of that name when both libraries are imported.
///
/// ```dart
/// final range = await showDateRangeCalendar(
///   context: context,
///   initialRange: DateRange(start, end),
///   minDate: DateTime(2024),
///   maxDate: DateTime(2030),
/// );
/// ```
Future<DateRange?> showDateRangeCalendar({
  required BuildContext context,
  DateRange? initialRange,
  DateTime? minDate,
  DateTime? maxDate,
  int firstWeekday = DateTime.monday,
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
    builder: (_) => _DateRangePickerSheet(
      initialRange: initialRange,
      minDate: minDate,
      maxDate: maxDate,
      firstWeekday: firstWeekday,
      labels: labels,
      theme: resolved,
    ),
  );
}

class _DateRangePickerSheet extends StatefulWidget {
  const _DateRangePickerSheet({
    required this.initialRange,
    required this.minDate,
    required this.maxDate,
    required this.firstWeekday,
    required this.labels,
    required this.theme,
  });

  final DateRange? initialRange;
  final DateTime? minDate;
  final DateTime? maxDate;
  final int firstWeekday;
  final RangeCalendarLabels labels;
  final RangeCalendarTheme theme;

  @override
  State<_DateRangePickerSheet> createState() => _DateRangePickerSheetState();
}

class _DateRangePickerSheetState extends State<_DateRangePickerSheet> {
  DateTime? _start;
  DateTime? _end;

  @override
  void initState() {
    super.initState();
    _start = widget.initialRange?.start;
    _end = widget.initialRange?.end;
  }

  void _confirm() {
    final start = _start;
    if (start == null) {
      Navigator.pop(context);
      return;
    }
    Navigator.pop(context, DateRange(start, _end ?? start));
  }

  @override
  Widget build(BuildContext context) {
    return SheetScaffold(
      title: widget.labels.rangeTitle,
      confirmLabel: widget.labels.confirm,
      theme: widget.theme,
      onConfirm: _confirm,
      child: DateRangeCalendar(
        initialStart: _start,
        initialEnd: _end,
        minDate: widget.minDate,
        maxDate: widget.maxDate,
        firstWeekday: widget.firstWeekday,
        labels: widget.labels,
        theme: widget.theme,
        onChanged: (start, end) {
          _start = start;
          _end = end;
        },
      ),
    );
  }
}
