# range_calendar

A **zero-dependency**, fully themeable **date-range** and **month-range** picker
for Flutter, rendered as polished bottom sheets.

Extracted and re-engineered from a production app's calendar popups. The
originals were tightly coupled to that app (forked `table_calendar`,
`flutter_screenutil`, generated `intl` localisation, a `Bloc` for the locale, a
custom `ThemeExtension`, and several helper widgets). This package keeps the look
and behaviour but removes **all** of that coupling.

| Removed dependency | Replaced with |
| --- | --- |
| forked `table_calendar` | a small, self-contained calendar grid (`lib/src/widgets/`) |
| `flutter_screenutil` (`.r/.w/.h`) | plain logical pixels, scalable via `cellExtent` |
| generated `intl` localisation | `RangeCalendarLabels` (built-in `en` / `vi`, fully overridable) |
| `RootAppBloc` (locale) | nothing — labels carry their own strings |
| app `ThemeExtension` + `TextStyleApp` | `RangeCalendarTheme` (config object **and** `ThemeExtension`) |
| `DialogUtils`, `PrimaryButton`, … | internal widgets, no public surface |

The only dependency is the Flutter SDK.

## Features

- 📅 **Date range** picker with a connected selection "pill", swipeable months,
  today marker, and min/max bounds.
- 🗓️ **Month range** picker (year pager + 3×4 month grid).
- 🎨 **Themeable** two ways: pass a `RangeCalendarTheme` per call, **or** register
  one in `ThemeData.extensions` and let every picker inherit it. Unset fields
  fall back to your app's `ColorScheme`, so it looks right with zero config.
- 🌐 **Localisable** with no `intl` setup — `RangeCalendarLabels.en` /
  `.vi` ship in the box; supply your own for any locale.
- ⚡ **Lazy & efficient** — months live in a `PageView.builder`; only the visible
  month rebuilds on selection. Stateless grid widgets, `const` everywhere.
- 🧩 **Embeddable** — drop `DateRangeCalendar` straight into your own layout
  instead of using the sheet.

## Install

```yaml
dependencies:
  range_calendar:
    path: ../range_calendar   # or a git / hosted ref
```

## Usage

### Date range (bottom sheet)

> Named `showDateRangeCalendar` (not `showDateRangePicker`) so it never clashes
> with the Material SDK function of that name.

```dart
import 'package:range_calendar/range_calendar.dart';

final range = await showDateRangeCalendar(
  context: context,
  initialRange: DateRange(DateTime(2026, 3, 4), DateTime(2026, 3, 10)),
  minDate: DateTime(2024),
  maxDate: DateTime(2030, 12, 31),
  labels: RangeCalendarLabels.vi,        // or .en, or your own
);

if (range != null) {
  print('${range.start} → ${range.end}  (${range.dayCount} days)');
}
```

### Month range (bottom sheet)

```dart
final months = await showMonthRangeCalendar(
  context: context,
  minDate: DateTime(2023),
  maxDate: DateTime(2027, 12),
  labels: RangeCalendarLabels.en,
);
// months.start / months.end are the 1st day of the chosen months.
```

### Embed the calendar inline

```dart
DateRangeCalendar(
  labels: RangeCalendarLabels.en,
  theme: RangeCalendarTheme.of(context),
  onChanged: (start, end) {
    // end is null until the second endpoint is tapped.
  },
)
```

## Theming

### Per call

```dart
showDateRangeCalendar(
  context: context,
  theme: const RangeCalendarTheme(
    primary: Color(0xFF0A84FF),
    rangeFill: Color(0x330A84FF),
    selectedRadius: 10,
    rangeBandRadius: 14,
    cellExtent: 46,
  ),
);
```

### App-wide (ThemeExtension)

```dart
MaterialApp(
  theme: ThemeData(
    colorSchemeSeed: const Color(0xFF0A84FF),
    extensions: const [
      RangeCalendarTheme(selectedRadius: 10, cellExtent: 46),
    ],
  ),
  // ...
);
```

Resolution order at each call site:
`per-call theme` → `ThemeData.extensions` → `ColorScheme` fallback. Any field
left `null` is filled from the next source down, so you only override what you
care about.

## Localisation

```dart
// Built-in
RangeCalendarLabels.en
RangeCalendarLabels.vi

// Custom locale (French example)
final fr = RangeCalendarLabels.en.copyWith(
  rangeTitle: 'Sélectionner une période',
  confirm: 'Valider',
  weekdays: const ['Lun', 'Mar', 'Mer', 'Jeu', 'Ven', 'Sam', 'Dim'],
  months: const [
    'Janvier', 'Février', 'Mars', 'Avril', 'Mai', 'Juin',
    'Juillet', 'Août', 'Septembre', 'Octobre', 'Novembre', 'Décembre',
  ],
);
```

`firstWeekday` defaults to `DateTime.monday`; pass `DateTime.sunday` for a
Sunday-first grid.

## Public API

| Symbol | Purpose |
| --- | --- |
| `showDateRangeCalendar(...)` | day-range bottom sheet → `Future<DateRange?>` |
| `showMonthRangeCalendar(...)` | month-range bottom sheet → `Future<DateRange?>` |
| `DateRangeCalendar` | embeddable day-range widget |
| `DateRange` | immutable `{start, end}` with `dayCount` / `isSingleDay` |
| `RangeCalendarTheme` | colours, radii, text styles (config + `ThemeExtension`) |
| `RangeCalendarLabels` | titles, confirm text, weekday / month names |

## Run the example

```bash
cd example
flutter run
```

## Architecture

```
lib/
├── range_calendar.dart                # public barrel (only this is exported)
└── src/
    ├── models/date_range.dart         # DateRange value type
    ├── utils/calendar_date_utils.dart # pure date math + month grid builder
    ├── theme/
    │   ├── range_calendar_theme.dart  # ThemeExtension + per-call config
    │   └── range_calendar_labels.dart # i18n strings (en/vi presets)
    ├── widgets/
    │   ├── calendar_header.dart       # ‹ Month Year › nav bar
    │   ├── weekday_row.dart           # weekday column headers
    │   ├── day_cell.dart              # one day: range band + endpoint square
    │   ├── month_grid.dart            # one month of DayCells (stateless)
    │   └── sheet_scaffold.dart        # shared sheet chrome + confirm button
    ├── date_range_calendar.dart       # stateful day-range calendar (PageView)
    ├── date_range_picker_sheet.dart   # showDateRangeCalendar()
    └── month_range_picker.dart        # showMonthRangeCalendar()
```

Every file stays small and single-purpose for easy maintenance.
