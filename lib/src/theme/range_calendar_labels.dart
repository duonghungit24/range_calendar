import 'package:flutter/foundation.dart';

/// All user-facing strings for the pickers.
///
/// Ships with [RangeCalendarLabels.en] and [RangeCalendarLabels.vi] presets so
/// the package needs no `intl` initialisation. Supply your own instance (or
/// `copyWith`) for any other locale or custom wording.
@immutable
class RangeCalendarLabels {
  const RangeCalendarLabels({
    required this.rangeTitle,
    required this.monthTitle,
    required this.confirm,
    required this.weekdays,
    required this.months,
    this.headerFormat = _defaultHeader,
  });

  /// Sheet title for the day-range picker.
  final String rangeTitle;

  /// Sheet title for the month-range picker.
  final String monthTitle;

  /// Confirm button caption.
  final String confirm;

  /// Weekday column headers, Monday-first (length 7).
  final List<String> weekdays;

  /// Full month names, January-first (length 12).
  final List<String> months;

  /// Builds the "month + year" header, e.g. `March 2026`.
  final String Function(List<String> months, int month, int year) headerFormat;

  /// Formats the calendar header for a given month/year.
  String header(int month, int year) => headerFormat(months, month, year);

  static String _defaultHeader(List<String> months, int month, int year) =>
      '${months[month - 1]} $year';

  RangeCalendarLabels copyWith({
    String? rangeTitle,
    String? monthTitle,
    String? confirm,
    List<String>? weekdays,
    List<String>? months,
    String Function(List<String>, int, int)? headerFormat,
  }) {
    return RangeCalendarLabels(
      rangeTitle: rangeTitle ?? this.rangeTitle,
      monthTitle: monthTitle ?? this.monthTitle,
      confirm: confirm ?? this.confirm,
      weekdays: weekdays ?? this.weekdays,
      months: months ?? this.months,
      headerFormat: headerFormat ?? this.headerFormat,
    );
  }

  /// English preset.
  static const RangeCalendarLabels en = RangeCalendarLabels(
    rangeTitle: 'Select date range',
    monthTitle: 'Select month range',
    confirm: 'Confirm',
    weekdays: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'],
    months: [
      'January', 'February', 'March', 'April', 'May', 'June', //
      'July', 'August', 'September', 'October', 'November', 'December',
    ],
  );

  /// Vietnamese preset (matches the source app's wording).
  static RangeCalendarLabels vi = RangeCalendarLabels(
    rangeTitle: 'Chọn khoảng ngày',
    monthTitle: 'Khoảng tháng',
    confirm: 'Xác nhận',
    weekdays: const ['T2', 'T3', 'T4', 'T5', 'T6', 'T7', 'CN'],
    months: const [
      'Tháng 1', 'Tháng 2', 'Tháng 3', 'Tháng 4', 'Tháng 5', 'Tháng 6', //
      'Tháng 7', 'Tháng 8', 'Tháng 9', 'Tháng 10', 'Tháng 11', 'Tháng 12',
    ],
    headerFormat: (months, month, year) => '${months[month - 1]} năm $year',
  );
}
