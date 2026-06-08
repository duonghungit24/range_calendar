import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:range_calendar/range_calendar.dart';

void main() {
  group('DateRange', () {
    test('normalized swaps reversed bounds', () {
      final r = DateRange.normalized(DateTime(2026, 5, 10), DateTime(2026, 5, 1));
      expect(r.start, DateTime(2026, 5, 1));
      expect(r.end, DateTime(2026, 5, 10));
    });

    test('dayCount is inclusive', () {
      expect(DateRange(DateTime(2026, 1, 1), DateTime(2026, 1, 1)).dayCount, 1);
      expect(DateRange(DateTime(2026, 1, 1), DateTime(2026, 1, 5)).dayCount, 5);
    });

    test('isSingleDay ignores time', () {
      final r = DateRange(DateTime(2026, 1, 1, 9), DateTime(2026, 1, 1, 18));
      expect(r.isSingleDay, isTrue);
    });
  });

  group('RangeCalendarTheme', () {
    testWidgets('of() resolves a fully populated fallback', (tester) async {
      late RangeCalendarTheme resolved;
      await tester.pumpWidget(MaterialApp(
        home: Builder(builder: (context) {
          resolved = RangeCalendarTheme.of(context);
          return const SizedBox();
        }),
      ));
      expect(resolved.primary, isNotNull);
      expect(resolved.surface, isNotNull);
      expect(resolved.onSurface, isNotNull);
    });
  });

  group('DateRangeCalendar', () {
    testWidgets('two taps emit a start and end', (tester) async {
      DateTime? start;
      DateTime? end;
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: DateRangeCalendar(
            minDate: DateTime(2026, 3),
            maxDate: DateTime(2026, 3, 31),
            labels: RangeCalendarLabels.en,
            theme: const RangeCalendarTheme(
              primary: Colors.blue,
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: Colors.black,
              rangeFill: Colors.lightBlue,
              onRangeFill: Colors.black,
              disabled: Colors.grey,
              todayBorder: Colors.blue,
            ),
            onChanged: (s, e) {
              start = s;
              end = e;
            },
          ),
        ),
      ));

      await tester.tap(find.text('5'));
      await tester.pump();
      expect(start!.day, 5);
      expect(end, isNull);

      await tester.tap(find.text('12'));
      await tester.pump();
      expect(start!.day, 5);
      expect(end!.day, 12);
    });
  });
}
