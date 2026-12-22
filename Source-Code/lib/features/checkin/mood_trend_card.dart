import 'package:material_ui/material_ui.dart';

import '../../core/utils/date_formatters.dart';
import '../../data/models/mood_entry.dart';

class MoodTrendCard extends StatelessWidget {
  final List<MoodEntry> moods;

  const MoodTrendCard({super.key, required this.moods});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final days = List.generate(7, (index) => today.subtract(Duration(days: 6 - index)));

    final buckets = days.map((day) {
      final scores = moods
          .where((entry) => _sameDay(entry.createdAt, day))
          .map((entry) => entry.score)
          .toList();
      final average = scores.isEmpty
          ? 0.0
          : scores.reduce((a, b) => a + b) / scores.length;
      return _DayMood(day: day, average: average, count: scores.length);
    }).toList();

    final logged = buckets.where((bucket) => bucket.count > 0).toList();
    final average = logged.isEmpty
        ? 0.0
        : logged.fold<double>(0, (sum, bucket) => sum + bucket.average) / logged.length;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.show_chart, color: scheme.primary),
                const SizedBox(width: 8),
                Text(
                  '7-day mood trend',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              logged.isEmpty
                  ? 'No check-ins in the last 7 days yet.'
                  : '${logged.length} day${logged.length == 1 ? '' : 's'} logged • Avg ${average.toStringAsFixed(1)} / 5',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 140,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [for (final bucket in buckets) Expanded(child: _MoodBar(bucket: bucket))],
              ),
            ),
          ],
        ),
      ),
    );
  }

  bool _sameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
}

class _DayMood {
  final DateTime day;
  final double average;
  final int count;

  const _DayMood({required this.day, required this.average, required this.count});
}

class _MoodBar extends StatelessWidget {
  final _DayMood bucket;

  const _MoodBar({required this.bucket});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final hasData = bucket.count > 0;
    final height = hasData ? 18.0 + (bucket.average * 16.0) : 10.0;

    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(
          hasData ? bucket.average.toStringAsFixed(1) : '–',
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: hasData ? scheme.primary : scheme.onSurfaceVariant,
                fontWeight: hasData ? FontWeight.w700 : null,
              ),
        ),
        const SizedBox(height: 4),
        Container(
          height: height,
          margin: const EdgeInsets.symmetric(horizontal: 3),
          decoration: BoxDecoration(
            color: hasData ? scheme.primary : scheme.surfaceContainerHighest,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          DateFormatters.weekdayShort(bucket.day),
          style: Theme.of(context).textTheme.labelSmall?.copyWith(color: scheme.onSurfaceVariant),
        ),
      ],
    );
  }
}
