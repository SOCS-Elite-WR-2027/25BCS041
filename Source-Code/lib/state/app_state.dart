import 'dart:convert';

import 'package:material_ui/material_ui.dart';

import '../core/utils/code_generator.dart';
import '../data/models/mood_entry.dart';
import '../data/models/privacy_settings.dart';
import '../data/models/session_request.dart';
import '../data/storage/collection_codec.dart';
import '../data/storage/local_store.dart';

class AppState extends ChangeNotifier {
  static const privacyKey = 'calmcampus.privacy.v1';
  static const moodsKey = 'calmcampus.moods.v1';
  static const requestsKey = 'calmcampus.requests.v1';

  final LocalStore store;

  PrivacySettings _settings = PrivacySettings.initial(CodeGenerator.generateAlias());
  List<MoodEntry> _moods = <MoodEntry>[];
  List<SessionRequest> _requests = <SessionRequest>[];
  bool _initialized = false;
  bool _busy = false;

  AppState(this.store);

  PrivacySettings get settings => _settings;
  List<MoodEntry> get moods => List.unmodifiable(_moods);
  List<SessionRequest> get requests => List.unmodifiable(_requests);
  bool get initialized => _initialized;
  bool get busy => _busy;
  SessionRequest? get activeRequest => _requests.where((r) => r.status != RequestStatus.cancelled).firstOrNull;

  Future<void> init() async {
    if (_initialized) return;
    _busy = true;
    notifyListeners();
    try {
      final privacyRaw = await store.readString(privacyKey);
      final moodsRaw = await store.readString(moodsKey);
      final requestsRaw = await store.readString(requestsKey);

      if (privacyRaw != null && privacyRaw.isNotEmpty) {
        _settings = PrivacySettings.fromJson(Map<String, dynamic>.from(jsonDecode(privacyRaw) as Map));
      } else {
        await _persistSettings();
      }
      if (moodsRaw != null) _moods = CollectionCodec.decodeMoods(moodsRaw);
      if (requestsRaw != null) _requests = CollectionCodec.decodeRequests(requestsRaw);
      _initialized = true;
    } finally {
      _busy = false;
      notifyListeners();
    }
  }

  Future<void> _persistSettings() => store.writeString(privacyKey, _settings.toStorageString());
  Future<void> _persistMoods() => store.writeString(moodsKey, CollectionCodec.encodeMoods(_moods));
  Future<void> _persistRequests() =>
      store.writeString(requestsKey, CollectionCodec.encodeRequests(_requests));

  Future<void> setDiscreetMode(bool enabled) async {
    _settings = _settings.copyWith(discreetModeEnabled: enabled);
    await _persistSettings();
    notifyListeners();
  }

  Future<void> setAppLockEnabled(bool enabled) async {
    _settings = _settings.copyWith(appLockEnabled: enabled);
    await _persistSettings();
    notifyListeners();
  }

  Future<void> setThemeMode(String mode) async {
    _settings = _settings.copyWith(themeMode: mode);
    await _persistSettings();
    notifyListeners();
  }

  ThemeMode get themeMode {
    switch (_settings.themeMode) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  Future<void> regenerateAlias() async {
    _settings = _settings.copyWith(aliasCode: CodeGenerator.generateAlias());
    await _persistSettings();
    notifyListeners();
  }

  Future<void> toggleBookmark(String resourceId) async {
    final bookmarks = List<String>.from(_settings.bookmarkedResourceIds);
    if (bookmarks.contains(resourceId)) {
      bookmarks.remove(resourceId);
    } else {
      bookmarks.add(resourceId);
    }
    _settings = _settings.copyWith(bookmarkedResourceIds: bookmarks);
    await _persistSettings();
    notifyListeners();
  }

  bool isBookmarked(String resourceId) => _settings.bookmarkedResourceIds.contains(resourceId);

  Future<void> addMood(MoodEntry entry) async {
    _moods = <MoodEntry>[entry, ..._moods];
    await _persistMoods();
    notifyListeners();
  }

  Future<void> deleteMood(String id) async {
    _moods = _moods.where((e) => e.id != id).toList();
    await _persistMoods();
    notifyListeners();
  }

  Future<void> addRequest(SessionRequest request) async {
    _requests = <SessionRequest>[request, ..._requests];
    await _persistRequests();
    notifyListeners();
  }

  Future<void> cancelRequest(String id) async {
    _requests = _requests
        .map((r) => r.id == id ? r.copyWith(status: RequestStatus.cancelled) : r)
        .toList();
    await _persistRequests();
    notifyListeners();
  }

  Future<void> clearAllData() async {
    final freshAlias = CodeGenerator.generateAlias();
    _settings = PrivacySettings.initial(freshAlias);
    _moods = <MoodEntry>[];
    _requests = <SessionRequest>[];
    await store.clear();
    await _persistSettings();
    notifyListeners();
  }
}

extension _FirstOrNull<T> on Iterable<T> {
  T? get firstOrNull => isEmpty ? null : first;
}




