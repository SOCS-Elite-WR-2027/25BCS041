import 'package:material_ui/material_ui.dart';

import '../../core/constants/mood_options.dart';
import '../../data/models/mood_entry.dart';
import '../../state/app_state.dart';
import 'mood_history_tile.dart';
import 'mood_trend_card.dart';

class CheckInScreen extends StatefulWidget {
  final AppState state;

  const CheckInScreen({super.key, required this.state});

  @override
  State<CheckInScreen> createState() => _CheckInScreenState();
}

class _CheckInScreenState extends State<CheckInScreen> {
  final _noteController = TextEditingController();
  final Set<String> _tags = <String>{};
  int _score = 0;

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  void _toggleTag(String tag) {
    setState(() {
      if (_tags.contains(tag)) {
        _tags.remove(tag);
      } else {
        _tags.add(tag);
      }
    });
  }

  Future<void> _save() async {
    if (_score == 0) return;
    final entry = MoodEntry.create(
      score: _score,
      moodLabel: moodLabels[_score] ?? 'Okay',
      tags: _tags.toList(),
      note: _noteController.text,
    );
    await widget.state.addMood(entry);
    if (!mounted) return;
    setState(() {
      _score = 0;
      _tags.clear();
      _noteController.clear();
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Mood saved privately'), duration: Duration(seconds: 2)),
    );
  }

  Future<void> _delete(MoodEntry entry) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete this check-in?'),
        content: const Text('This removes the entry from this device.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Keep it')),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    await widget.state.deleteMood(entry.id);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Check-in deleted'), duration: Duration(seconds: 2)),
    );
  }

  IconData _moodIcon(int score) {
    return switch (score) {
      1 => Icons.sentiment_very_dissatisfied,
      2 => Icons.sentiment_dissatisfied,
      3 => Icons.sentiment_neutral,
      4 => Icons.sentiment_satisfied,
      _ => Icons.sentiment_very_satisfied,
    };
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final moods = widget.state.moods;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        children: [
          Text(
            'Mood check-in',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 6),
          Text(
            'A private moment to notice how you feel. Nothing is shared or sent.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                  height: 1.4,
                ),
          ),
          const SizedBox(height: 18),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'How are you feeling right now?',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      for (final entry in moodLabels.entries)
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 3),
                            child: _MoodChoice(
                              score: entry.key,
                              label: entry.value,
                              icon: _moodIcon(entry.key),
                              selected: _score == entry.key,
                              onTap: () => setState(() => _score = entry.key),
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Emotion tags (optional)',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final tag in emotionTags)
                        ChoiceChip(
                          label: Text(tag),
                          selected: _tags.contains(tag),
                          onSelected: (_) => _toggleTag(tag),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                controller: _noteController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Private note (optional)',
                  hintText: 'Only you can see this on this device',
                  alignLabelWithHint: true,
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Align(
            alignment: Alignment.centerRight,
            child: FilledButton.icon(
              onPressed: _score == 0 ? null : _save,
              icon: const Icon(Icons.save_outlined),
              label: const Text('Save check-in'),
            ),
          ),
          const SizedBox(height: 18),
          MoodTrendCard(moods: moods),
          const SizedBox(height: 18),
          Text(
            'Recent check-ins',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),
          if (moods.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Row(
                  children: [
                    Icon(Icons.favorite_border, color: scheme.primary),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'No check-ins yet. Save your first mood above.',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            for (final entry in moods.take(5))
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: MoodHistoryTile(entry: entry, onDelete: () => _delete(entry)),
              ),
        ],
      ),
    );
  }
}

class _MoodChoice extends StatelessWidget {
  final int score;
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _MoodChoice({
    required this.score,
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Container(
        height: 76,
        decoration: BoxDecoration(
          color: selected ? scheme.primaryContainer : scheme.surfaceContainerHighest.withValues(alpha: 0.35),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: selected ? scheme.primary : Colors.transparent),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 22,
              color: selected ? scheme.onPrimaryContainer : scheme.onSurfaceVariant,
            ),
            const SizedBox(height: 2),
            Text('$score', style: Theme.of(context).textTheme.labelSmall),
            Text(
              label,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    fontWeight: selected ? FontWeight.w700 : null,
                  ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
