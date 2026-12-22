import 'package:material_ui/material_ui.dart';

import '../../core/utils/date_formatters.dart';
import '../../data/models/mood_entry.dart';

class MoodHistoryTile extends StatelessWidget {
  final MoodEntry entry;
  final VoidCallback onDelete;

  const MoodHistoryTile({super.key, required this.entry, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 12, 4, 12),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: scheme.primaryContainer,
              child: Text(
                '${entry.score}',
                style: TextStyle(
                  color: scheme.onPrimaryContainer,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${entry.moodLabel} • ${DateFormatters.dateTime(entry.createdAt)}',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  if (entry.tags.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      entry.tags.join(' • '),
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(color: scheme.primary),
                    ),
                  ],
                  if (entry.note.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      entry.note,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
                    ),
                  ],
                ],
              ),
            ),
            IconButton(
              tooltip: 'Delete check-in',
              onPressed: onDelete,
              icon: Icon(Icons.delete_outline, color: scheme.error),
            ),
          ],
        ),
      ),
    );
  }
}
