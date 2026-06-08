import 'package:flutter/material.dart';
import 'package:range_calendar/range_calendar.dart';

void main() => runApp(const ExampleApp());

class ExampleApp extends StatelessWidget {
  const ExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'range_calendar demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF0A84FF),
        useMaterial3: true,
        // Optional: register a theme once so every picker inherits it without
        // passing `theme:` at each call site.
        extensions: const [
          RangeCalendarTheme(
            selectedRadius: 10,
            rangeBandRadius: 14,
            cellExtent: 46,
          ),
        ],
      ),
      home: const DemoPage(),
    );
  }
}

class DemoPage extends StatefulWidget {
  const DemoPage({super.key});

  @override
  State<DemoPage> createState() => _DemoPageState();
}

class _DemoPageState extends State<DemoPage> {
  DateRange? _dayRange;
  DateRange? _monthRange;
  bool _vietnamese = true;

  RangeCalendarLabels get _labels =>
      _vietnamese ? RangeCalendarLabels.vi : RangeCalendarLabels.en;

  String _fmt(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}/'
      '${d.month.toString().padLeft(2, '0')}/${d.year}';

  Future<void> _pickDays() async {
    final result = await showDateRangeCalendar(
      context: context,
      initialRange: _dayRange,
      minDate: DateTime(2024),
      maxDate: DateTime(2030, 12, 31),
      labels: _labels,
    );
    if (result != null) setState(() => _dayRange = result);
  }

  Future<void> _pickMonths() async {
    final result = await showMonthRangeCalendar(
      context: context,
      minDate: DateTime(2023),
      maxDate: DateTime(2027, 12),
      initialRange: _monthRange,
      labels: _labels,
      // Per-call theme override (wins over the ambient ThemeExtension).
      theme: const RangeCalendarTheme(primary: Color(0xFF34C759)),
    );
    if (result != null) setState(() => _monthRange = result);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('range_calendar'),
        actions: [
          Center(child: Text(_vietnamese ? 'VI' : 'EN')),
          Switch(
            value: _vietnamese,
            onChanged: (v) => setState(() => _vietnamese = v),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _ResultCard(
            title: 'Date range',
            value: _dayRange == null
                ? '—'
                : '${_fmt(_dayRange!.start)} → ${_fmt(_dayRange!.end)}'
                    '   (${_dayRange!.dayCount} days)',
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: _pickDays,
            icon: const Icon(Icons.date_range),
            label: const Text('Pick date range'),
          ),
          const SizedBox(height: 28),
          _ResultCard(
            title: 'Month range',
            value: _monthRange == null
                ? '—'
                : '${_monthRange!.start.month}/${_monthRange!.start.year} → '
                    '${_monthRange!.end.month}/${_monthRange!.end.year}',
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: _pickMonths,
            icon: const Icon(Icons.calendar_view_month),
            label: const Text('Pick month range'),
          ),
          const SizedBox(height: 28),
          const Text('Embedded inline calendar',
              style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: DateRangeCalendar(
                labels: _labels,
                theme: RangeCalendarTheme.of(context),
                onChanged: (s, e) => setState(() {
                  if (s != null) _dayRange = DateRange(s, e ?? s);
                }),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ResultCard extends StatelessWidget {
  const _ResultCard({required this.title, required this.value});

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(title),
        subtitle: Text(value, style: const TextStyle(fontSize: 16)),
      ),
    );
  }
}
