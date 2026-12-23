import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_strings.dart';
import '../../core/constants/mood_options.dart';
import '../../data/models/mood_entry.dart';
import '../../data/models/session_request.dart';
import '../../data/seed/seed_resources.dart';
import '../../state/app_state.dart';
import '../../widgets/helpline_sheet.dart';

class HomeScreen extends StatefulWidget {
  final AppState state;
  final VoidCallback? onBookTap;
  final VoidCallback? onCheckInTap;
  final VoidCallback? onLibraryTap;
  final VoidCallback? onResourceTap;

  const HomeScreen({
    super.key,
    required this.state,
    this.onBookTap,
    this.onCheckInTap,
    this.onLibraryTap,
    this.onResourceTap,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _quickMood = 0;

  Future<void> _saveQuickMood() async {
    if (_quickMood == 0) return;
    await widget.state.addMood(
      MoodEntry.create(
        score: _quickMood,
        moodLabel: moodLabels[_quickMood] ?? 'Okay',
        tags: const ['Quick check-in'],
        note: '',
      ),
    );
    if (!mounted) return;
    setState(() => _quickMood = 0);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text(AppStrings.moodSaved), duration: Duration(seconds: 2)),
    );
  }

  void _openHelplines() {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => const HelplineSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final settings = widget.state.settings;
    final discreet = settings.discreetModeEnabled;
    final request = widget.state.activeRequest;
    final featured = seedResources.firstWhere(
      (r) => r.isFeatured,
      orElse: () => seedResources.first,
    );

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            '${AppStrings.greeting} ${settings.aliasCode}',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 6),
          Text(
            AppStrings.welcomeBody,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: scheme.onSurfaceVariant,
                  height: 1.4,
                ),
          ),
          if (discreet) ...[
            const SizedBox(height: 10),
            Row(
              children: [
                Icon(Icons.visibility_off_outlined, size: 16, color: scheme.primary),
                const SizedBox(width: 6),
                Text(
                  AppStrings.discreetOn,
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(color: scheme.primary),
                ),
              ],
            ),
          ],
          const SizedBox(height: 18),
          Card(
            color: scheme.primaryContainer.withValues(alpha: 0.35),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.privacy_tip_outlined, color: scheme.primary),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'How to book anonymously (demo)',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'No name, email, mobile number, or student ID is needed. This is a private on-device demo.',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant, height: 1.4),
                  ),
                  const SizedBox(height: 10),
                  _DemoStep(number: '1', text: 'Tap "Book" and choose a counsellor.'),
                  _DemoStep(number: '2', text: 'Pick mode, time, and topic (optional note only).'),
                  _DemoStep(number: '3', text: 'Submit to get a private reference code saved on this device.'),
                  const SizedBox(height: 10),
                  FilledButton.icon(
                    onPressed: widget.onBookTap,
                    icon: const Icon(Icons.edit_calendar_outlined),
                    label: const Text('Try anonymous booking'),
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
                    AppStrings.quickMood,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      for (final entry in moodLabels.entries)
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 3),
                            child: _MoodButton(
                              score: entry.key,
                              label: entry.value,
                              selected: _quickMood == entry.key,
                              onTap: () => setState(() => _quickMood = entry.key),
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          _quickMood == 0 ? AppStrings.moodCheckInHint : 'Selected: ${moodLabels[_quickMood]}',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
                        ),
                      ),
                      FilledButton.tonal(
                        onPressed: _quickMood == 0 ? null : _saveQuickMood,
                        child: const Text('Save'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  TextButton(onPressed: widget.onCheckInTap, child: const Text('Open full check-in')),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          _ActiveRequestCard(state: widget.state, request: request, discreet: discreet, onTap: widget.onBookTap),
          const SizedBox(height: 12),
          _FeaturedResourceCard(
            title: featured.title,
            category: featured.categoryLabel,
            readMinutes: featured.readMinutes,
            isBookmarked: widget.state.isBookmarked(featured.id),
            onBookmarkTap: () => widget.state.toggleBookmark(featured.id),
            onTap: widget.onResourceTap,
          ),
          const SizedBox(height: 18),
          Card(
            color: scheme.tertiaryContainer.withValues(alpha: 0.45),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.support_agent, color: scheme.tertiary),
                      const SizedBox(width: 8),
                      Text(
                        AppStrings.helpline,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    AppStrings.helplineBody,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.4),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: _openHelplines,
                    icon: const Icon(Icons.call_outlined),
                    label: const Text(AppStrings.viewHelplines),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MoodButton extends StatelessWidget {
  final int score;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _MoodButton({required this.score, required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Container(
        height: 58,
        decoration: BoxDecoration(
          color: selected ? scheme.primaryContainer : scheme.surfaceContainerHighest.withValues(alpha: 0.35),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: selected ? scheme.primary : Colors.transparent),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('$score', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
            const SizedBox(height: 2),
            Text(label, style: Theme.of(context).textTheme.labelSmall, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

class _ActiveRequestCard extends StatelessWidget {
  final AppState state;
  final SessionRequest? request;
  final bool discreet;
  final VoidCallback? onTap;

  const _ActiveRequestCard({required this.state, required this.request, required this.discreet, this.onTap});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final title = request == null
        ? AppStrings.noActiveAppointment
        : (discreet ? 'Wellness appointment' : 'Counselling request');
    final subtitle = request == null
        ? AppStrings.noActiveAppointmentHint
        : '${request!.timeSlotLabel} • ${request!.referenceCode}';
    final status = request == null
        ? ''
        : (discreet ? request!.statusLabel.replaceAll('Request', 'Appointment') : request!.statusLabel);

    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: CircleAvatar(
          backgroundColor: scheme.primaryContainer,
          child: Icon(Icons.event_available_outlined, color: scheme.onPrimaryContainer),
        ),
        title: Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(subtitle),
              if (status.isNotEmpty) ...[
                const SizedBox(height: 6),
                Text(status, style: TextStyle(color: scheme.primary, fontWeight: FontWeight.w600)),
              ],
            ],
          ),
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}

class _DemoStep extends StatelessWidget {
  final String number;
  final String text;
  const _DemoStep({required this.number, required this.text});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 11,
            backgroundColor: scheme.primary,
            foregroundColor: scheme.onPrimary,
            child: Text(number, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700)),
          ),
          const SizedBox(width: 8),
          Expanded(child: Text(text, style: Theme.of(context).textTheme.bodySmall?.copyWith(height: 1.35))),
        ],
      ),
    );
  }
}

class _FeaturedResourceCard extends StatelessWidget {
  final String title;
  final String category;
  final int readMinutes;
  final bool isBookmarked;
  final VoidCallback onBookmarkTap;
  final VoidCallback? onTap;

  const _FeaturedResourceCard({
    required this.title,
    required this.category,
    required this.readMinutes,
    required this.isBookmarked,
    required this.onBookmarkTap,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: CircleAvatar(
          backgroundColor: scheme.secondaryContainer,
          child: Icon(Icons.auto_stories_outlined, color: scheme.onSecondaryContainer),
        ),
        title: Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Text('$category • $readMinutes min read\n${AppStrings.featuredHint}'),
        ),
        trailing: IconButton(
          tooltip: isBookmarked ? 'Remove bookmark' : 'Bookmark',
          onPressed: onBookmarkTap,
          icon: Icon(isBookmarked ? Icons.bookmark : Icons.bookmark_border),
        ),
        onTap: onTap,
      ),
    );
  }
}



