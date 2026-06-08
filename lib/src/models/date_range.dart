import 'package:flutter/foundation.dart';

/// An inclusive range between two dates.
///
/// [start] is always on or before [end]. Use [DateRange.normalized] to build
/// one from two dates in any order; the constructor assumes correct ordering.
@immutable
class DateRange {
  const DateRange(this.start, this.end);

  /// Builds a range, swapping the bounds if [a] is after [b].
  factory DateRange.normalized(DateTime a, DateTime b) {
    return a.isAfter(b) ? DateRange(b, a) : DateRange(a, b);
  }

  final DateTime start;
  final DateTime end;

  /// `true` when [start] and [end] fall on the same calendar day.
  bool get isSingleDay =>
      start.year == end.year &&
      start.month == end.month &&
      start.day == end.day;

  /// Number of inclusive days the range spans (single day == 1).
  int get dayCount {
    final s = DateTime(start.year, start.month, start.day);
    final e = DateTime(end.year, end.month, end.day);
    return e.difference(s).inDays + 1;
  }

  DateRange copyWith({DateTime? start, DateTime? end}) =>
      DateRange(start ?? this.start, end ?? this.end);

  @override
  bool operator ==(Object other) =>
      other is DateRange && other.start == start && other.end == end;

  @override
  int get hashCode => Object.hash(start, end);

  @override
  String toString() => 'DateRange($start → $end)';
}
