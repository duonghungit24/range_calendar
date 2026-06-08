/// Pure, dependency-free date helpers used across the calendar widgets.
///
/// Kept as top-level functions (not DateTime extensions) so they never leak
/// into a consumer's namespace when they import this package.
library;

/// Midnight of [d] (drops time component).
DateTime startOfDay(DateTime d) => DateTime(d.year, d.month, d.day);

/// First day of [d]'s month at midnight.
DateTime startOfMonth(DateTime d) => DateTime(d.year, d.month);

/// Whole-month offset between two dates (b - a), ignoring day/time.
int monthsBetween(DateTime a, DateTime b) =>
    (b.year - a.year) * 12 + (b.month - a.month);

/// [base] shifted by [delta] months, normalised to the 1st of the month.
DateTime addMonths(DateTime base, int delta) {
  final total = base.month - 1 + delta;
  final year = base.year + (total ~/ 12);
  final month = total % 12;
  // Dart handles negative modulo oddly; clamp into 0..11 -> 1..12.
  return month < 0
      ? DateTime(year - 1, month + 13)
      : DateTime(year, month + 1);
}

bool isSameDay(DateTime? a, DateTime? b) =>
    a != null &&
    b != null &&
    a.year == b.year &&
    a.month == b.month &&
    a.day == b.day;

bool isSameMonth(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month;

/// `true` when [day] is strictly inside (start, end), endpoints excluded.
bool isStrictlyBetween(DateTime day, DateTime start, DateTime end) {
  final d = startOfDay(day);
  return d.isAfter(startOfDay(start)) && d.isBefore(startOfDay(end));
}

/// `true` when [day] is on or between [min] and [max] (inclusive, day-precise).
bool isWithinBounds(DateTime day, DateTime? min, DateTime? max) {
  final d = startOfDay(day);
  if (min != null && d.isBefore(startOfDay(min))) return false;
  if (max != null && d.isAfter(startOfDay(max))) return false;
  return true;
}

/// Builds the visible 6-week (42 cell) grid for [month].
///
/// [firstWeekday] uses Dart's `DateTime.weekday` values (Mon=1 … Sun=7).
/// Cells outside [month] are returned as `null` so callers can render blanks
/// (matching the source app's `outsideDaysVisible: false`).
List<DateTime?> monthDayGrid(DateTime month, int firstWeekday) {
  final first = DateTime(month.year, month.month);
  final daysInMonth = DateTime(month.year, month.month + 1, 0).day;

  // How many leading blanks before day 1.
  final lead = (first.weekday - firstWeekday + 7) % 7;

  final cells = <DateTime?>[];
  for (var i = 0; i < lead; i++) {
    cells.add(null);
  }
  for (var d = 1; d <= daysInMonth; d++) {
    cells.add(DateTime(month.year, month.month, d));
  }
  // Pad to complete the final week (keeps every month 5 or 6 rows of 7).
  while (cells.length % 7 != 0) {
    cells.add(null);
  }
  return cells;
}
