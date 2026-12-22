import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_strings.dart';
import '../../state/app_state.dart';
import '../../widgets/helpline_sheet.dart';

class PrivacyScreen extends StatelessWidget {
  final AppState state;
  const PrivacyScreen({super.key, required this.state});

  Future<void> _confirmClear(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear all local data?'),
        content: const Text(
          'This removes saved moods, requests, bookmarks, and resets your alias on this device. It cannot be undone.',
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Clear data'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    await state.clearAllData();
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Local data cleared. A new alias was created.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final settings = state.settings;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Privacy & settings',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 6),
          Text(
            'Your data stays on this device. No login, student ID, or email is required.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant, height: 1.4),
          ),
          const SizedBox(height: 18),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.shield_outlined, color: scheme.primary),
                      const SizedBox(width: 8),
                      Text('Your anonymous alias',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: scheme.primaryContainer.withValues(alpha: 0.45),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      settings.aliasCode,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: state.regenerateAlias,
                    icon: const Icon(Icons.autorenew),
                    label: const Text('Generate a new alias'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: SwitchListTile(
              value: settings.discreetModeEnabled,
              onChanged: state.setDiscreetMode,
              secondary: Icon(Icons.visibility_off_outlined, color: scheme.primary),
              title: const Text('Discreet Mode'),
              subtitle: const Text('Use neutral labels such as “Wellness appointment”.'),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: SwitchListTile(
              value: settings.appLockEnabled,
              onChanged: state.setAppLockEnabled,
              secondary: Icon(Icons.lock_outline, color: scheme.primary),
              title: const Text('App lock placeholder'),
              subtitle: const Text('Show a local lock screen on launch (no password, on-device only).'),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.brightness_6_outlined, color: scheme.primary),
                      const SizedBox(width: 8),
                      Text('Theme', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  SegmentedButton<String>(
                    segments: const [
                      ButtonSegment(value: 'system', label: Text('System'), icon: Icon(Icons.brightness_auto)),
                      ButtonSegment(value: 'light', label: Text('Light'), icon: Icon(Icons.light_mode)),
                      ButtonSegment(value: 'dark', label: Text('Dark'), icon: Icon(Icons.dark_mode)),
                    ],
                    selected: <String>{settings.themeMode},
                    onSelectionChanged: (selection) => state.setThemeMode(selection.first),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: CircleAvatar(
                backgroundColor: scheme.tertiaryContainer,
                child: Icon(Icons.phone_in_talk_outlined, color: scheme.onTertiaryContainer),
              ),
              title: const Text('Campus crisis contacts'),
              subtitle: const Text('View sample helplines and emergency numbers.'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                showModalBottomSheet<void>(
                  context: context,
                  showDragHandle: true,
                  builder: (context) => const HelplineSheet(),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: CircleAvatar(
                backgroundColor: scheme.errorContainer,
                child: Icon(Icons.delete_outline, color: scheme.onErrorContainer),
              ),
              title: const Text('Clear all local data'),
              subtitle: const Text('Remove saved moods, requests, and bookmarks from this device.'),
              onTap: () => _confirmClear(context),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.info_outline, color: scheme.primary),
                      const SizedBox(width: 8),
                      Text('About CalmCampus', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '${AppStrings.appName} is a confidential, offline-first student support prototype. It helps students check in, explore resources, and create anonymous counselling requests without accounts or personal identifiers.',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant, height: 1.45),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Credits: Built with Flutter & Material 3. Sample campus contacts are placeholders until configured by an institution.',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant, height: 1.45),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'CalmCampus stores data locally only. Bookings are saved on this device for demo/offline use.',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
