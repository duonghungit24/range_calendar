import 'package:flutter/material.dart';

import '../theme/range_calendar_theme.dart';

/// One day square in the month grid.
///
/// Rendering is two-layered so the selected range reads as a single connected
/// pill (mirroring the look of the original `table_calendar` setup):
///  1. a full-width "range band" that touches the neighbouring cells, and
///  2. a foreground rounded square drawn on the two endpoints / today.
class DayCell extends StatelessWidget {
  const DayCell({
    super.key,
    required this.date,
    required this.theme,
    required this.isRangeStart,
    required this.isRangeEnd,
    required this.isInRange,
    required this.isToday,
    required this.isDisabled,
    required this.onTap,
  });

  /// `null` renders an empty (outside-month) slot.
  final DateTime? date;
  final RangeCalendarTheme theme;
  final bool isRangeStart;
  final bool isRangeEnd;
  final bool isInRange;
  final bool isToday;
  final bool isDisabled;
  final ValueChanged<DateTime> onTap;

  bool get _isEndpoint => isRangeStart || isRangeEnd;

  // Band hidden for a single-day selection (only the square shows).
  bool get _showBand =>
      (isRangeStart || isRangeEnd || isInRange) &&
      !(isRangeStart && isRangeEnd);

  @override
  Widget build(BuildContext context) {
    final day = date;
    if (day == null) {
      return SizedBox(height: theme.cellExtent);
    }

    final textColor = isDisabled
        ? theme.disabled
        : _isEndpoint
            ? theme.onPrimary
            : isInRange
                ? theme.onRangeFill
                : isToday
                    ? theme.todayBorder
                    : theme.onSurface;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: isDisabled ? null : () => onTap(day),
      child: SizedBox(
        height: theme.cellExtent,
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (_showBand) _band(),
            if (_isEndpoint) _endpointSquare(),
            if (isToday && !_isEndpoint && !isInRange) _todayRing(),
            Text(
              '${day.day}',
              style: (theme.dayTextStyle ?? const TextStyle(fontSize: 14))
                  .copyWith(color: textColor),
            ),
          ],
        ),
      ),
    );
  }

  Widget _band() {
    final r = Radius.circular(theme.rangeBandRadius);
    return Positioned.fill(
      child: Container(
        decoration: BoxDecoration(
          color: theme.rangeFill,
          borderRadius: BorderRadius.horizontal(
            left: isRangeStart ? r : Radius.zero,
            right: isRangeEnd ? r : Radius.zero,
          ),
        ),
      ),
    );
  }

  Widget _endpointSquare() {
    return Container(
      width: theme.cellExtent,
      height: theme.cellExtent,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: theme.primary,
        borderRadius: BorderRadius.circular(theme.selectedRadius),
      ),
    );
  }

  Widget _todayRing() {
    return Container(
      width: theme.cellExtent,
      height: theme.cellExtent,
      decoration: BoxDecoration(
        border: Border.all(color: theme.todayBorder ?? theme.primary!),
        borderRadius: BorderRadius.circular(theme.selectedRadius),
      ),
    );
  }
}
