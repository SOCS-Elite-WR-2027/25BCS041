import 'dart:convert';

import '../models/mood_entry.dart';
import '../models/session_request.dart';

class CollectionCodec {
  static List<Map<String, dynamic>> decodeObjects(String raw) {
    if (raw.trim().isEmpty) return const <Map<String, dynamic>>[];
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded.map((e) => Map<String, dynamic>.from(e as Map)).toList();
  }

  static List<MoodEntry> decodeMoods(String raw) => decodeObjects(raw).map(MoodEntry.fromJson).toList();

  static List<SessionRequest> decodeRequests(String raw) =>
      decodeObjects(raw).map(SessionRequest.fromJson).toList();

  static String encodeMoods(List<MoodEntry> items) =>
      jsonEncode(items.map((e) => e.toJson()).toList());

  static String encodeRequests(List<SessionRequest> items) =>
      jsonEncode(items.map((e) => e.toJson()).toList());
}
