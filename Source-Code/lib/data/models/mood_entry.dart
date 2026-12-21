class MoodEntry {
  final String id;
  final int score;
  final String moodLabel;
  final List<String> tags;
  final String note;
  final DateTime createdAt;

  const MoodEntry({
    required this.id,
    required this.score,
    required this.moodLabel,
    required this.tags,
    required this.note,
    required this.createdAt,
  });

  factory MoodEntry.create({
    required int score,
    required String moodLabel,
    required List<String> tags,
    required String note,
    String? id,
    DateTime? createdAt,
  }) {
    return MoodEntry(
      id: id ?? DateTime.now().microsecondsSinceEpoch.toString(),
      score: score.clamp(1, 5),
      moodLabel: moodLabel,
      tags: tags,
      note: note.trim(),
      createdAt: createdAt ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'score': score,
        'moodLabel': moodLabel,
        'tags': tags,
        'note': note,
        'createdAt': createdAt.toIso8601String(),
      };

  factory MoodEntry.fromJson(Map<String, dynamic> json) => MoodEntry(
        id: json['id'] as String,
        score: json['score'] as int,
        moodLabel: json['moodLabel'] as String,
        tags: List<String>.from(json['tags'] as List? ?? const []),
        note: json['note'] as String? ?? '',
        createdAt: DateTime.parse(json['createdAt'] as String),
      );

  MoodEntry copyWith({
    String? id,
    int? score,
    String? moodLabel,
    List<String>? tags,
    String? note,
    DateTime? createdAt,
  }) {
    return MoodEntry(
      id: id ?? this.id,
      score: score ?? this.score,
      moodLabel: moodLabel ?? this.moodLabel,
      tags: tags ?? this.tags,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
