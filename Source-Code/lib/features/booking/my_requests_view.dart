import 'package:material_ui/material_ui.dart';

import '../../core/utils/date_formatters.dart';
import '../../data/models/session_request.dart';
import '../../state/app_state.dart';

class MyRequestsView extends StatelessWidget {
  final AppState state;

  const MyRequestsView({super.key, required this.state});

  Future<void> _confirmCancel(BuildContext context, SessionRequest request) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(request.isDiscreetLabel ? 'Cancel this appointment?' : 'Cancel this request?'),
        content: const Text('This change is saved locally on this device.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Keep it')),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Cancel request'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    await state.cancelRequest(request.id);
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Request cancelled'), duration: Duration(seconds: 2)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final requests = state.requests;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'My Requests (${requests.length})',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 10),
        if (requests.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Row(
                children: [
                  Icon(Icons.inbox_outlined, color: scheme.primary),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'No requests yet. Your discreet requests will appear here.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
                    ),
                  ),
                ],
              ),
            ),
          )
        else
          for (final request in requests) ...[
            _RequestTile(request: request, onCancel: () => _confirmCancel(context, request)),
            const SizedBox(height: 10),
          ],
      ],
    );
  }
}

class _RequestTile extends StatelessWidget {
  final SessionRequest request;
  final VoidCallback onCancel;

  const _RequestTile({required this.request, required this.onCancel});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final discreet = request.isDiscreetLabel;
    final containerColor = switch (request.status) {
      RequestStatus.cancelled => scheme.errorContainer,
      RequestStatus.confirmed => scheme.tertiaryContainer,
      RequestStatus.requested => scheme.secondaryContainer,
    };

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: scheme.primaryContainer,
                  child: Icon(Icons.event_note_outlined, color: scheme.onPrimaryContainer),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        discreet ? 'Wellness appointment' : 'Counselling request',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${request.referenceCode} • ${request.timeSlotLabel}',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Chip(
                  avatar: const Icon(Icons.schedule_outlined, size: 16),
                  label: Text(request.sessionMode),
                  visualDensity: VisualDensity.compact,
                ),
                Chip(
                  label: Text(request.statusLabel),
                  backgroundColor: containerColor,
                  visualDensity: VisualDensity.compact,
                ),
                if (request.status != RequestStatus.cancelled)
                  TextButton(onPressed: onCancel, child: const Text('Cancel')),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              'Created ${DateFormatters.dateTime(request.createdAt)} • ${request.aliasCode}',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }
}
