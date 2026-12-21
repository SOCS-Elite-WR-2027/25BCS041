enum CounsellorRole { campus, teleTherapist }

enum SessionMode { inPerson, video, audio, text }

class Counsellor {
  final String id;
  final String displayName;
  final CounsellorRole role;
  final List<String> specialties;
  final List<SessionMode> sessionModes;
  final List<String> languages;
  final String nextAvailableLabel;
  final List<String> availabilitySlots;
  final String bio;
  final bool verifiedBadge;

  const Counsellor({
    required this.id,
    required this.displayName,
    required this.role,
    required this.specialties,
    required this.sessionModes,
    required this.languages,
    required this.nextAvailableLabel,
    required this.availabilitySlots,
    required this.bio,
    required this.verifiedBadge,
  });

  String get roleLabel => role == CounsellorRole.campus ? 'Campus counsellor' : 'Tele-therapist';

  Map<String, dynamic> toJson() => {
        'id': id,
        'displayName': displayName,
        'role': role.name,
        'specialties': specialties,
        'sessionModes': sessionModes.map((m) => m.name).toList(),
        'languages': languages,
        'nextAvailableLabel': nextAvailableLabel,
        'availabilitySlots': availabilitySlots,
        'bio': bio,
        'verifiedBadge': verifiedBadge,
      };

  factory Counsellor.fromJson(Map<String, dynamic> json) => Counsellor(
        id: json['id'] as String,
        displayName: json['displayName'] as String,
        role: CounsellorRole.values.byName(json['role'] as String),
        specialties: List<String>.from(json['specialties'] as List),
        sessionModes: (json['sessionModes'] as List)
            .map((m) => SessionMode.values.byName(m as String))
            .toList(),
        languages: List<String>.from(json['languages'] as List),
        nextAvailableLabel: json['nextAvailableLabel'] as String,
        availabilitySlots: List<String>.from(json['availabilitySlots'] as List),
        bio: json['bio'] as String,
        verifiedBadge: json['verifiedBadge'] as bool? ?? false,
      );
}
