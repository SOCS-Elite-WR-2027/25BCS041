import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_strings.dart';

class HomeScreen extends StatelessWidget {
  final VoidCallback? onBookTap;
  final VoidCallback? onCheckInTap;
  final VoidCallback? onLibraryTap;

  const HomeScreen({
    super.key,
    this.onBookTap,
    this.onCheckInTap,
    this.onLibraryTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            AppStrings.welcomeTitle,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Text(
            AppStrings.welcomeBody,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: scheme.onSurfaceVariant,
                  height: 1.4,
                ),
          ),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: scheme.primaryContainer,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(Icons.spa_outlined, color: scheme.onPrimaryContainer),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Your space, private by default',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
                        const SizedBox(height: 4),
                        Text(
                          'Use an anonymous alias. No login required.',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(AppStrings.quickActions,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          _ActionCard(
            icon: Icons.favorite_border,
            title: AppStrings.moodCheckIn,
            subtitle: AppStrings.moodCheckInHint,
            buttonLabel: 'Open check-in',
            onTap: onCheckInTap,
          ),
          const SizedBox(height: 12),
          _ActionCard(
            icon: Icons.calendar_month_outlined,
            title: AppStrings.anonymousBooking,
            subtitle: AppStrings.anonymousBookingHint,
            buttonLabel: 'Book discreetly',
            onTap: onBookTap,
          ),
          const SizedBox(height: 12),
          _ActionCard(
            icon: Icons.menu_book_outlined,
            title: AppStrings.resourceLibrary,
            subtitle: AppStrings.resourceLibraryHint,
            buttonLabel: 'Browse library',
            onTap: onLibraryTap,
          ),
          const SizedBox(height: 20),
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
                      Text(AppStrings.helpline,
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(AppStrings.helplineBody,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.4)),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: () {
                      showModalBottomSheet<void>(
                        context: context,
                        showDragHandle: true,
                        builder: (context) => const _HelplineSheetPlaceholder(),
                      );
                    },
                    icon: const Icon(Icons.call_outlined),
                    label: const Text(AppStrings.viewHelplines),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            AppStrings.comingNext,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String buttonLabel;
  final VoidCallback? onTap;

  const _ActionCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.buttonLabel,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: scheme.primary),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(subtitle, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant)),
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerLeft,
              child: FilledButton.tonal(onPressed: onTap, child: Text(buttonLabel)),
            ),
          ],
        ),
      ),
    );
  }
}

class _HelplineSheetPlaceholder extends StatelessWidget {
  const _HelplineSheetPlaceholder();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Confidential helplines', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          Text('Sample campus placeholders. Replace with your campus contacts.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant)),
          const SizedBox(height: 16),
          const _HelplineTile(name: 'Campus Counselling Desk', number: '+91 90000 11111', note: 'Weekdays, 9:00 AM - 5:00 PM'),
          const _HelplineTile(name: '24/7 Crisis Support (sample)', number: '9152987821', note: 'Immediate emotional support'),
          const _HelplineTile(name: 'Emergency Services', number: '112', note: 'If there is immediate danger'),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}

class _HelplineTile extends StatelessWidget {
  final String name;
  final String number;
  final String note;
  const _HelplineTile({required this.name, required this.number, required this.note});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.phone_in_talk_outlined),
      title: Text(name),
      subtitle: Text('$number • $note'),
    );
  }
}

