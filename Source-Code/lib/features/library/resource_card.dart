import 'package:material_ui/material_ui.dart';

import '../../data/models/resource_item.dart';

class ResourceCard extends StatelessWidget {
  final ResourceItem resource;
  final bool bookmarked;
  final VoidCallback onTap;
  final VoidCallback onBookmarkTap;

  const ResourceCard({
    super.key,
    required this.resource,
    required this.bookmarked,
    required this.onTap,
    required this.onBookmarkTap,
  });

  IconData get _icon => switch (resource.category) {
        'stress' => Icons.spa_outlined,
        'relationships' => Icons.forum_outlined,
        'sleep' => Icons.nightlight_outlined,
        'academic' => Icons.school_outlined,
        'mindfulness' => Icons.self_improvement_outlined,
        _ => Icons.menu_book_outlined,
      };

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                backgroundColor: scheme.secondaryContainer,
                child: Icon(_icon, color: scheme.onSecondaryContainer),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: scheme.surfaceContainerHighest,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            resource.categoryLabel,
                            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                  color: scheme.onSurfaceVariant,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '${resource.readMinutes} min',
                          style: Theme.of(context).textTheme.labelSmall?.copyWith(color: scheme.onSurfaceVariant),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      resource.title,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      resource.summary,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                            height: 1.35,
                          ),
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: bookmarked ? 'Remove bookmark' : 'Save resource',
                onPressed: onBookmarkTap,
                icon: Icon(
                  bookmarked ? Icons.bookmark : Icons.bookmark_border,
                  color: bookmarked ? scheme.primary : scheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
