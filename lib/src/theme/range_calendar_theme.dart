import 'package:flutter/material.dart';

/// Visual configuration for every widget in the package.
///
/// Two ways to supply it:
///  * Pass a [RangeCalendarTheme] straight into a picker / `show*` call.
///  * Register it once via `ThemeData.extensions` and let
///    [RangeCalendarTheme.of] resolve it from the ambient [Theme].
///
/// Anything left `null` falls back to the ambient [ColorScheme] / [TextTheme]
/// at build time, so the package looks reasonable with zero configuration.
@immutable
class RangeCalendarTheme extends ThemeExtension<RangeCalendarTheme> {
  const RangeCalendarTheme({
    this.primary,
    this.onPrimary,
    this.rangeFill,
    this.onRangeFill,
    this.surface,
    this.onSurface,
    this.disabled,
    this.todayBorder,
    this.headerColor,
    this.weekdayColor,
    this.dividerColor,
    this.dayTextStyle,
    this.headerTextStyle,
    this.weekdayTextStyle,
    this.titleTextStyle,
    this.confirmTextStyle,
    this.cellExtent = 44,
    this.selectedRadius = 8,
    this.rangeBandRadius = 12,
    this.sheetRadius = 24,
  });

  /// Accent used for selected endpoints and confirm button.
  final Color? primary;

  /// Text/icon colour drawn on top of [primary].
  final Color? onPrimary;

  /// Background of in-range (between endpoints) days.
  final Color? rangeFill;

  /// Text colour of in-range days.
  final Color? onRangeFill;

  /// Sheet / calendar background.
  final Color? surface;

  /// Default day text colour.
  final Color? onSurface;

  /// Out-of-bounds (disabled) day text colour.
  final Color? disabled;

  /// Border colour for "today" when it is not selected.
  final Color? todayBorder;

  final Color? headerColor;
  final Color? weekdayColor;
  final Color? dividerColor;

  final TextStyle? dayTextStyle;
  final TextStyle? headerTextStyle;
  final TextStyle? weekdayTextStyle;
  final TextStyle? titleTextStyle;
  final TextStyle? confirmTextStyle;

  /// Height (and min width) of a single day / month cell, in logical pixels.
  final double cellExtent;
  final double selectedRadius;
  final double rangeBandRadius;
  final double sheetRadius;

  /// Resolves the effective theme: the registered extension merged over a
  /// [ColorScheme]-derived fallback, so unset fields still render correctly.
  static RangeCalendarTheme of(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final fallback = RangeCalendarTheme(
      primary: scheme.primary,
      onPrimary: scheme.onPrimary,
      rangeFill: scheme.primary.withValues(alpha: 0.16),
      onRangeFill: scheme.onSurface,
      surface: scheme.surface,
      onSurface: scheme.onSurface,
      disabled: scheme.onSurface.withValues(alpha: 0.35),
      todayBorder: scheme.primary,
      headerColor: scheme.onSurface,
      weekdayColor: scheme.onSurface.withValues(alpha: 0.6),
      dividerColor: scheme.outlineVariant,
    );
    final registered = Theme.of(context).extension<RangeCalendarTheme>();
    return registered == null ? fallback : fallback.merge(registered);
  }

  /// Returns a copy where every non-null field of [other] overrides this one.
  RangeCalendarTheme merge(RangeCalendarTheme other) => RangeCalendarTheme(
        primary: other.primary ?? primary,
        onPrimary: other.onPrimary ?? onPrimary,
        rangeFill: other.rangeFill ?? rangeFill,
        onRangeFill: other.onRangeFill ?? onRangeFill,
        surface: other.surface ?? surface,
        onSurface: other.onSurface ?? onSurface,
        disabled: other.disabled ?? disabled,
        todayBorder: other.todayBorder ?? todayBorder,
        headerColor: other.headerColor ?? headerColor,
        weekdayColor: other.weekdayColor ?? weekdayColor,
        dividerColor: other.dividerColor ?? dividerColor,
        dayTextStyle: other.dayTextStyle ?? dayTextStyle,
        headerTextStyle: other.headerTextStyle ?? headerTextStyle,
        weekdayTextStyle: other.weekdayTextStyle ?? weekdayTextStyle,
        titleTextStyle: other.titleTextStyle ?? titleTextStyle,
        confirmTextStyle: other.confirmTextStyle ?? confirmTextStyle,
        cellExtent: other.cellExtent,
        selectedRadius: other.selectedRadius,
        rangeBandRadius: other.rangeBandRadius,
        sheetRadius: other.sheetRadius,
      );

  @override
  RangeCalendarTheme copyWith({
    Color? primary,
    Color? onPrimary,
    Color? rangeFill,
    Color? onRangeFill,
    Color? surface,
    Color? onSurface,
    Color? disabled,
    Color? todayBorder,
    Color? headerColor,
    Color? weekdayColor,
    Color? dividerColor,
    TextStyle? dayTextStyle,
    TextStyle? headerTextStyle,
    TextStyle? weekdayTextStyle,
    TextStyle? titleTextStyle,
    TextStyle? confirmTextStyle,
    double? cellExtent,
    double? selectedRadius,
    double? rangeBandRadius,
    double? sheetRadius,
  }) {
    return RangeCalendarTheme(
      primary: primary ?? this.primary,
      onPrimary: onPrimary ?? this.onPrimary,
      rangeFill: rangeFill ?? this.rangeFill,
      onRangeFill: onRangeFill ?? this.onRangeFill,
      surface: surface ?? this.surface,
      onSurface: onSurface ?? this.onSurface,
      disabled: disabled ?? this.disabled,
      todayBorder: todayBorder ?? this.todayBorder,
      headerColor: headerColor ?? this.headerColor,
      weekdayColor: weekdayColor ?? this.weekdayColor,
      dividerColor: dividerColor ?? this.dividerColor,
      dayTextStyle: dayTextStyle ?? this.dayTextStyle,
      headerTextStyle: headerTextStyle ?? this.headerTextStyle,
      weekdayTextStyle: weekdayTextStyle ?? this.weekdayTextStyle,
      titleTextStyle: titleTextStyle ?? this.titleTextStyle,
      confirmTextStyle: confirmTextStyle ?? this.confirmTextStyle,
      cellExtent: cellExtent ?? this.cellExtent,
      selectedRadius: selectedRadius ?? this.selectedRadius,
      rangeBandRadius: rangeBandRadius ?? this.rangeBandRadius,
      sheetRadius: sheetRadius ?? this.sheetRadius,
    );
  }

  @override
  RangeCalendarTheme lerp(ThemeExtension<RangeCalendarTheme>? other, double t) {
    if (other is! RangeCalendarTheme) return this;
    return RangeCalendarTheme(
      primary: Color.lerp(primary, other.primary, t),
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t),
      rangeFill: Color.lerp(rangeFill, other.rangeFill, t),
      onRangeFill: Color.lerp(onRangeFill, other.onRangeFill, t),
      surface: Color.lerp(surface, other.surface, t),
      onSurface: Color.lerp(onSurface, other.onSurface, t),
      disabled: Color.lerp(disabled, other.disabled, t),
      todayBorder: Color.lerp(todayBorder, other.todayBorder, t),
      headerColor: Color.lerp(headerColor, other.headerColor, t),
      weekdayColor: Color.lerp(weekdayColor, other.weekdayColor, t),
      dividerColor: Color.lerp(dividerColor, other.dividerColor, t),
      dayTextStyle: TextStyle.lerp(dayTextStyle, other.dayTextStyle, t),
      headerTextStyle: TextStyle.lerp(headerTextStyle, other.headerTextStyle, t),
      weekdayTextStyle:
          TextStyle.lerp(weekdayTextStyle, other.weekdayTextStyle, t),
      titleTextStyle: TextStyle.lerp(titleTextStyle, other.titleTextStyle, t),
      confirmTextStyle:
          TextStyle.lerp(confirmTextStyle, other.confirmTextStyle, t),
      cellExtent: lerpDouble(cellExtent, other.cellExtent, t),
      selectedRadius: lerpDouble(selectedRadius, other.selectedRadius, t),
      rangeBandRadius: lerpDouble(rangeBandRadius, other.rangeBandRadius, t),
      sheetRadius: lerpDouble(sheetRadius, other.sheetRadius, t),
    );
  }
}

/// Local [lerpDouble] so the file needs no `dart:ui` import.
double lerpDouble(double a, double b, double t) => a + (b - a) * t;
