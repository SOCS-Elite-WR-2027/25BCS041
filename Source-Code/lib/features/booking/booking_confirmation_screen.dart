import 'package:material_ui/material_ui.dart';

import '../../core/utils/date_formatters.dart';
import '../../data/models/session_request.dart';

class BookingConfirmationScreen extends StatelessWidget {
  final SessionRequest request;
  final VoidCallback onDone;

  const BookingConfirmationScreen({
    super.key,
    required this.request,
    required this.onDone,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final discreet = request.isDiscreetLabel;

    return Scaffold(
      appBar: AppBar(
        title: Text(discreet ? 'Appointment request' : 'Request sent'),
        automaticallyImplyLeading: false,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
          children: [
            Icon(Icons.check_circle_outline, size: 64, color: scheme.primary),
            const SizedBox(height: 12),
            Text(
              discreet ? 'Your appointment request was saved' : 'Your request was saved',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 6),
            Text(
              'Keep this reference code private. No email, student ID, or phone number was stored.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                    height: 1.4,
                  ),
            ),
            const SizedBox(height: 18),
            Card(
              color: scheme.primaryContainer.withValues(alpha: 0.45),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Text(
                      'Reference code',
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            color: scheme.onPrimaryContainer,
                          ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      request.referenceCode,
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: scheme.onPrimaryContainer,
                          ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Neutral summary',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 12),
                    _SummaryRow(label: 'Status', value: request.statusLabel),
                    _SummaryRow(label: 'When requested', value: DateFormatters.dateTime(request.createdAt)),
                    _SummaryRow(label: 'Session mode', value: request.sessionMode),
                    _SummaryRow(label: 'Preferred slot', value: request.timeSlotLabel),
                    _SummaryRow(label: 'Focus', value: discreet ? 'Wellness topic' : request.topic),
                    _SummaryRow(label: 'Alias', value: request.aliasCode),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.info_outline, size: 18, color: scheme.primary),
                        const SizedBox(width: 8),
                        Text(
                          'How to attend / contact (demo)',
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      request.sessionMode == 'In person'
                          ? '? Show this reference code at the campus counselling desk at your selected time.'
                          : request.sessionMode == 'Video'
                              ? '? Demo app: no real video link is sent. In a real deployment, the counsellor would share a secure meeting link for this reference code.'
                              : request.sessionMode == 'Audio'
                                  ? '? Demo app: no real call is placed. In a real deployment, you would receive call/join instructions for this reference code.'
                                  : '? Demo app: no real chat is started. In a real deployment, you would receive a secure chat link for this reference code.',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(height: 1.45),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '? No phone/email is collected. This prototype saves requests only on this device; the reference code is your anonymous ID.',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(height: 1.45),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '? See this confirmation later: Book tab > My Requests.',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(height: 1.45),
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
                    Row(
                      children: [
                        Icon(Icons.lock_outline, size: 18, color: scheme.primary),
                        const SizedBox(width: 8),
                        Text(
                          'Discreet reminder tips',
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    const Text('? Keep this reference code somewhere private.'),
                    const Text('? Your alias is not linked to your name or student ID.'),
                    const Text('? You can cancel this request from My Requests at any time.'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
        child: FilledButton(onPressed: onDone, child: const Text('Done')),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;

  const _SummaryRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
