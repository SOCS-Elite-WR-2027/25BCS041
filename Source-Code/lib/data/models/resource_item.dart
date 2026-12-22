class ResourceItem {
  final String id;
  final String title;
  final String category;
  final String summary;
  final int readMinutes;
  final List<String> keyTakeaways;
  final List<String> bodyParagraphs;
  final List<String> exerciseSteps;
  final bool isFeatured;

  const ResourceItem({
    required this.id,
    required this.title,
    required this.category,
    required this.summary,
    required this.readMinutes,
    required this.keyTakeaways,
    required this.bodyParagraphs,
    required this.exerciseSteps,
    required this.isFeatured,
  });

  String get categoryLabel {
    switch (category) {
      case 'stress':
        return 'Stress';
      case 'relationships':
        return 'Relationships';
      case 'sleep':
        return 'Sleep';
      case 'academic':
        return 'Academic';
      case 'mindfulness':
        return 'Mindfulness';
      default:
        return category;
    }
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'category': category,
        'summary': summary,
        'readMinutes': readMinutes,
        'keyTakeaways': keyTakeaways,
        'bodyParagraphs': bodyParagraphs,
        'exerciseSteps': exerciseSteps,
        'isFeatured': isFeatured,
      };

  factory ResourceItem.fromJson(Map<String, dynamic> json) => ResourceItem(
        id: json['id'] as String,
        title: json['title'] as String,
        category: json['category'] as String,
        summary: json['summary'] as String,
        readMinutes: json['readMinutes'] as int,
        keyTakeaways: List<String>.from(json['keyTakeaways'] as List),
        bodyParagraphs: List<String>.from(json['bodyParagraphs'] as List),
        exerciseSteps: List<String>.from(json['exerciseSteps'] as List? ?? const []),
        isFeatured: json['isFeatured'] as bool? ?? false,
      );
}
