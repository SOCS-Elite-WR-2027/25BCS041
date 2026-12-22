import 'package:material_ui/material_ui.dart';

class AppLockScreen extends StatelessWidget {
  final String aliasCode;
  final VoidCallback onUnlock;

  const AppLockScreen({super.key, required this.aliasCode, required this.onUnlock});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: scheme.primaryContainer,
                      child: Icon(Icons.lock_outline, color: scheme.onPrimaryContainer, size: 30),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'CalmCampus is locked',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'This is a local privacy placeholder for this prototype. No password is stored or sent.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant, height: 1.4),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: scheme.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text('Alias: $aliasCode', style: Theme.of(context).textTheme.labelLarge),
                    ),
                    const SizedBox(height: 18),
                    FilledButton.icon(
                      onPressed: onUnlock,
                      icon: const Icon(Icons.lock_open),
                      label: const Text('Unlock'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
