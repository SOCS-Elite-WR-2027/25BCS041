import 'package:material_ui/material_ui.dart';

class HelplineSheet extends StatelessWidget {
  const HelplineSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Confidential helplines',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Text(
              'Sample campus placeholders. Replace with verified campus contacts.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
            ),
            const SizedBox(height: 16),
            const _HelplineTile(
              name: 'Campus Counselling Desk',
              number: '+91 90000 11111',
              note: 'Weekdays, 9:00 AM - 5:00 PM',
            ),
            const _HelplineTile(
              name: '24/7 Crisis Support (sample)',
              number: '9152987821',
              note: 'Immediate emotional support',
            ),
            const _HelplineTile(
              name: 'Emergency Services',
              number: '112',
              note: 'If there is immediate danger',
            ),
            const SizedBox(height: 8),
          ],
        ),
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
