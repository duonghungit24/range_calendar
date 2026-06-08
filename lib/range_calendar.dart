/// A zero-dependency, fully themeable date-range & month-range picker for
/// Flutter. No `table_calendar`, no `flutter_screenutil`, no `intl` setup.
///
/// Quick start:
/// ```dart
/// final range = await showDateRangeCalendar(
///   context: context,
///   labels: RangeCalendarLabels.vi,
/// );
/// if (range != null) print('${range.start} → ${range.end}');
/// ```
library range_calendar;

// Models
export 'src/models/date_range.dart';

// Theme & localisation
export 'src/theme/range_calendar_theme.dart';
export 'src/theme/range_calendar_labels.dart';

// Embeddable widget (use inside your own layout instead of a sheet)
export 'src/date_range_calendar.dart';

// Bottom-sheet entry points
export 'src/date_range_picker_sheet.dart';
export 'src/month_range_picker.dart';
