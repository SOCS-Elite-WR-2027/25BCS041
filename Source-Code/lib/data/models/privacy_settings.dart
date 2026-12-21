import 'dart:convert';

class PrivacySettings {
  final String aliasCode;
  final bool discreetModeEnabled;
  final String themeMode;
  final List<String> bookmarkedResourceIds;

  const PrivacySettings({
    required this.aliasCode,
    required this.discreetModeEnabled,
    required this.themeMode,
    required this.bookmarkedResourceIds,
  });

  factory PrivacySettings.initial(String aliasCode) => PrivacySettings(
        aliasCode: aliasCode,
        discreetModeEnabled: false,
        themeMode: 'system',
        bookmarkedResourceIds: const <String>[],
      );

  Map<String, dynamic> toJson() => {
        'aliasCode': aliasCode,
        'discreetModeEnabled': discreetModeEnabled,
        'themeMode': themeMode,
        'bookmarkedResourceIds': bookmarkedResourceIds,
      };

  String toStorageString() => jsonEncode(toJson());

  factory PrivacySettings.fromJson(Map<String, dynamic> json) => PrivacySettings(
        aliasCode: json['aliasCode'] as String,
        discreetModeEnabled: json['discreetModeEnabled'] as bool? ?? false,
        themeMode: json['themeMode'] as String? ?? 'system',
        bookmarkedResourceIds:
            List<String>.from(json['bookmarkedResourceIds'] as List? ?? const []),
      );

  PrivacySettings copyWith({
    String? aliasCode,
    bool? discreetModeEnabled,
    String? themeMode,
    List<String>? bookmarkedResourceIds,
  }) {
    return PrivacySettings(
      aliasCode: aliasCode ?? this.aliasCode,
      discreetModeEnabled: discreetModeEnabled ?? this.discreetModeEnabled,
      themeMode: themeMode ?? this.themeMode,
      bookmarkedResourceIds: bookmarkedResourceIds ?? this.bookmarkedResourceIds,
    );
  }
}
