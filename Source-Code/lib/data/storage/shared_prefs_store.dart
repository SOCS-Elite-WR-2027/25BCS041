import 'package:shared_preferences/shared_preferences.dart';

import 'local_store.dart';

class SharedPrefsStore implements LocalStore {
  SharedPreferences? _prefs;

  Future<SharedPreferences> get _instance async {
    final prefs = _prefs ?? await SharedPreferences.getInstance();
    _prefs = prefs;
    return prefs;
  }

  @override
  Future<String?> readString(String key) async => (await _instance).getString(key);

  @override
  Future<void> writeString(String key, String value) async => (await _instance).setString(key, value);

  @override
  Future<void> remove(String key) async => (await _instance).remove(key);

  @override
  Future<void> clear() async => (await _instance).clear();
}
