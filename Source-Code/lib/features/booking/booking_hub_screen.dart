import 'package:material_ui/material_ui.dart';

import '../../data/models/counsellor.dart';
import '../../data/models/session_request.dart';
import '../../data/seed/seed_counsellors.dart';
import '../../state/app_state.dart';
import 'anonymous_request_sheet.dart';
import 'booking_confirmation_screen.dart';
import 'counsellor_card.dart';
import 'my_requests_view.dart';

enum CounsellorRoleFilter { all, campus, teleTherapy }

class BookingHubScreen extends StatefulWidget {
  final AppState state;

  const BookingHubScreen({super.key, required this.state});

  @override
  State<BookingHubScreen> createState() => _BookingHubScreenState();
}

class _BookingHubScreenState extends State<BookingHubScreen> {
  static const _specialties = <String>[
    'Stress',
    'Anxiety',
    'Relationships',
    'Academic burnout',
    'Sleep',
    'Mindfulness',
  ];

  CounsellorRoleFilter _roleFilter = CounsellorRoleFilter.all;
  String? _specialtyFilter;

  List<Counsellor> get _visibleCounsellors {
    return seedCounsellors.where((counsellor) {
      final roleMatches = switch (_roleFilter) {
        CounsellorRoleFilter.all => true,
        CounsellorRoleFilter.campus => counsellor.role == CounsellorRole.campus,
        CounsellorRoleFilter.teleTherapy => counsellor.role == CounsellorRole.teleTherapist,
      };
      final specialtyMatches =
          _specialtyFilter == null || counsellor.specialties.contains(_specialtyFilter);
      return roleMatches && specialtyMatches;
    }).toList();
  }

  Future<void> _requestSession(Counsellor counsellor) async {
    final request = await showModalBottomSheet<SessionRequest>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) => AnonymousRequestSheet(
        counsellor: counsellor,
        aliasCode: widget.state.settings.aliasCode,
        discreet: widget.state.settings.discreetModeEnabled,
      ),
    );
    if (request == null || !mounted) return;

    await widget.state.addRequest(request);
    if (!mounted) return;

    await Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (context) => BookingConfirmationScreen(
          request: request,
          onDone: () => Navigator.of(context).pop(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final discreet = widget.state.settings.discreetModeEnabled;
    final counsellors = _visibleCounsellors;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        children: [
          Text(
            discreet ? 'Wellness appointments' : 'Anonymous booking',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 6),
          Text(
            discreet
                ? 'Browse support professionals and place a neutral appointment request using your alias.'
                : 'Browse campus counsellors and tele-therapists without sharing your identity.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                  height: 1.4,
                ),
          ),
          const SizedBox(height: 12),
          Card(
            color: scheme.primaryContainer.withValues(alpha: 0.35),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.info_outline, color: scheme.primary, size: 20),
                      const SizedBox(width: 8),
                      Text(
                        'How anonymous booking works (demo)',
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '1. Choose a counsellor/tele-therapist below.\n'
                    '2. Tap "Request session" and pick mode, time, and topic.\n'
                    '3. Add an optional note only if you want.\n'
                    '4. Submit — no name, email, mobile number, or student ID is asked.\n'
                    '5. You get a private reference code saved only on this device.',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant, height: 1.5),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          SegmentedButton<CounsellorRoleFilter>(
            segments: const [
              ButtonSegment(value: CounsellorRoleFilter.all, label: Text('All')),
              ButtonSegment(value: CounsellorRoleFilter.campus, label: Text('Campus')),
              ButtonSegment(value: CounsellorRoleFilter.teleTherapy, label: Text('Tele-therapy')),
            ],
            selected: <CounsellorRoleFilter>{_roleFilter},
            onSelectionChanged: (selection) => setState(() => _roleFilter = selection.first),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 42,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _specialties.length + 1,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                if (index == 0) {
                  return ChoiceChip(
                    label: const Text('All topics'),
                    selected: _specialtyFilter == null,
                    onSelected: (_) => setState(() => _specialtyFilter = null),
                  );
                }
                final specialty = _specialties[index - 1];
                return ChoiceChip(
                  label: Text(specialty),
                  selected: _specialtyFilter == specialty,
                  onSelected: (_) => setState(
                    () => _specialtyFilter = _specialtyFilter == specialty ? null : specialty,
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          Text(
            '${counsellors.length} ${discreet ? 'professionals' : 'counsellors'} available',
            style: Theme.of(context).textTheme.labelLarge?.copyWith(color: scheme.primary),
          ),
          const SizedBox(height: 10),
          if (counsellors.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Text(
                  'No matches for this filter. Try another topic or role.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
                ),
              ),
            )
          else
            for (final counsellor in counsellors) ...[
              CounsellorCard(
                counsellor: counsellor,
                discreet: discreet,
                onTap: () => _requestSession(counsellor),
              ),
              const SizedBox(height: 12),
            ],
          const SizedBox(height: 18),
          MyRequestsView(state: widget.state),
        ],
      ),
    );
  }
}
