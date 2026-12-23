import 'package:material_ui/material_ui.dart';

import '../../core/utils/code_generator.dart';
import '../../data/models/counsellor.dart';
import '../../data/models/session_request.dart';

const modeLabels = <SessionMode, String>{
  SessionMode.inPerson: 'In person',
  SessionMode.video: 'Video',
  SessionMode.audio: 'Audio',
  SessionMode.text: 'Text',
};

const topicOptions = <String>[
  'Stress',
  'Anxiety',
  'Relationships',
  'Academic pressure',
  'Sleep',
  'Adjustment',
  'Something else',
];

class AnonymousRequestSheet extends StatefulWidget {
  final Counsellor counsellor;
  final String aliasCode;
  final bool discreet;

  const AnonymousRequestSheet({
    super.key,
    required this.counsellor,
    required this.aliasCode,
    required this.discreet,
  });

  @override
  State<AnonymousRequestSheet> createState() => _AnonymousRequestSheetState();
}

class _AnonymousRequestSheetState extends State<AnonymousRequestSheet> {
  final _formKey = GlobalKey<FormState>();
  final _noteController = TextEditingController();
  late SessionMode _mode;
  late String _timeSlot;
  late String _topic;

  @override
  void initState() {
    super.initState();
    _mode = widget.counsellor.sessionModes.first;
    _timeSlot = widget.counsellor.availabilitySlots.first;
    _topic = topicOptions.first;
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  void _submit() {
    final form = _formKey.currentState;
    if (form == null || !form.validate()) return;
    final request = SessionRequest(
      id: CodeGenerator.generateId('req'),
      referenceCode: CodeGenerator.generateReferenceCode(),
      counsellorId: widget.counsellor.id,
      counsellorName: widget.counsellor.displayName,
      aliasCode: widget.aliasCode,
      sessionMode: modeLabels[_mode] ?? 'Video',
      topic: _topic,
      timeSlotLabel: _timeSlot,
      optionalNote: _noteController.text,
      status: RequestStatus.requested,
      createdAt: DateTime.now(),
      isDiscreetLabel: widget.discreet,
    );
    Navigator.pop(context, request);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(left: 20, right: 20, top: 8, bottom: bottomInset + 16),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.discreet ? 'Request a wellness appointment' : 'Request an anonymous session',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'With ${widget.counsellor.displayName} ? using alias ${widget.aliasCode}',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: scheme.primaryContainer.withValues(alpha: 0.45),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          'No name, email, student ID, or phone number is required. This is a private on-device demo.',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(color: scheme.onPrimaryContainer),
                        ),
                      ),
                      const SizedBox(height: 18),
                      DropdownButtonFormField<SessionMode>(
                        initialValue: _mode,
                        decoration: const InputDecoration(labelText: 'Session mode'),
                        items: widget.counsellor.sessionModes
                            .map(
                              (mode) => DropdownMenuItem<SessionMode>(
                                value: mode,
                                child: Text(modeLabels[mode] ?? mode.name),
                              ),
                            )
                            .toList(),
                        onChanged: (value) => setState(() => _mode = value ?? widget.counsellor.sessionModes.first),
                      ),
                      const SizedBox(height: 12),
                      DropdownButtonFormField<String>(
                        initialValue: _timeSlot,
                        decoration: const InputDecoration(labelText: 'Preferred time'),
                        items: widget.counsellor.availabilitySlots
                            .map((slot) => DropdownMenuItem<String>(value: slot, child: Text(slot)))
                            .toList(),
                        onChanged: (value) =>
                            setState(() => _timeSlot = value ?? widget.counsellor.availabilitySlots.first),
                      ),
                      const SizedBox(height: 12),
                      DropdownButtonFormField<String>(
                        initialValue: _topic,
                        decoration: const InputDecoration(labelText: 'What would you like help with?'),
                        items: topicOptions
                            .map((topic) => DropdownMenuItem<String>(value: topic, child: Text(topic)))
                            .toList(),
                        onChanged: (value) => setState(() => _topic = value ?? topicOptions.first),
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _noteController,
                        maxLines: 3,
                        decoration: const InputDecoration(
                          labelText: 'Optional private note',
                          hintText: 'Share only what feels comfortable',
                        ),
                      ),
                      const SizedBox(height: 8),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: _submit,
                  icon: const Icon(Icons.lock_outline),
                  label: const Text('Submit discreet request'),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'You will get a private reference code as confirmation.',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
