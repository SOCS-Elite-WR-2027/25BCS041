import 'package:material_ui/material_ui.dart';

import '../../data/models/resource_item.dart';
import '../../data/seed/seed_resources.dart';
import '../../state/app_state.dart';
import 'resource_card.dart';
import 'resource_detail_screen.dart';

class LibraryScreen extends StatefulWidget {
  final AppState state;
  final String? initialResourceId;

  const LibraryScreen({super.key, required this.state, this.initialResourceId});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  final _searchController = TextEditingController();
  String _query = '';
  String _category = 'all';
  bool _savedOnly = false;
  bool _openedInitial = false;

  static const _categories = <(String, String)>[
    ('all', 'All'),
    ('stress', 'Stress'),
    ('relationships', 'Relationships'),
    ('sleep', 'Sleep'),
    ('academic', 'Academic'),
    ('mindfulness', 'Mindfulness'),
  ];

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      if (_query == _searchController.text) return;
      setState(() => _query = _searchController.text);
    });
    WidgetsBinding.instance.addPostFrameCallback((_) => _openInitialIfNeeded());
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openInitialIfNeeded() {
    if (_openedInitial || widget.initialResourceId == null) return;
    final id = widget.initialResourceId!;
    final match = seedResources.where((r) => r.id == id);
    if (match.isEmpty) return;
    _openedInitial = true;
    _openResource(match.first);
  }

  void _openResource(ResourceItem resource) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ResourceDetailScreen(resource: resource, state: widget.state),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final query = _query.trim().toLowerCase();

    final items = seedResources.where((resource) {
      final matchesCategory = _category == 'all' || resource.category == _category;
      final haystack = '${resource.title} ${resource.summary} ${resource.categoryLabel} ${resource.keyTakeaways.join(' ')}'.toLowerCase();
      final matchesQuery = query.isEmpty || haystack.contains(query);
      final matchesSaved = !_savedOnly || widget.state.isBookmarked(resource.id);
      return matchesCategory && matchesQuery && matchesSaved;
    }).toList();

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        children: [
          Text(
            'Resource library',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 6),
          Text(
            'Practical guides you can read privately, at your own pace.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant, height: 1.4),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _searchController,
            decoration: InputDecoration(
              hintText: 'Search stress, sleep, grounding...',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: _query.isEmpty
                  ? null
                  : IconButton(
                      tooltip: 'Clear search',
                      onPressed: _searchController.clear,
                      icon: const Icon(Icons.close),
                    ),
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final category in _categories)
                ChoiceChip(
                  label: Text(category.$2),
                  selected: _category == category.$1,
                  onSelected: (_) => setState(() => _category = category.$1),
                ),
              FilterChip(
                label: const Text('Saved'),
                selected: _savedOnly,
                avatar: Icon(
                  _savedOnly ? Icons.bookmark : Icons.bookmark_border,
                  size: 18,
                  color: _savedOnly ? scheme.onSecondaryContainer : scheme.onSurfaceVariant,
                ),
                onSelected: (value) => setState(() => _savedOnly = value),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            '${items.length} resource${items.length == 1 ? '' : 's'}',
            style: Theme.of(context).textTheme.labelMedium?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: 10),
          if (items.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Icon(Icons.search_off, size: 36, color: scheme.onSurfaceVariant),
                    const SizedBox(height: 10),
                    Text(
                      _savedOnly ? 'No saved resources yet' : 'No resources match this search',
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      _savedOnly
                          ? 'Tap the bookmark icon on a guide to keep it here.'
                          : 'Try a different word or category.',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            )
          else
            for (final resource in items)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: ResourceCard(
                  resource: resource,
                  bookmarked: widget.state.isBookmarked(resource.id),
                  onTap: () => _openResource(resource),
                  onBookmarkTap: () => widget.state.toggleBookmark(resource.id),
                ),
              ),
        ],
      ),
    );
  }
}
