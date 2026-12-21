import 'local_store.dart';

class InMemoryStore implements LocalStore {
  final Map<String, String> _values;

  InMemoryStore([Map<String, String>? initial]) : _values = Map<String, String>.from(initial ?? const {});

  @override
  Future<String?> readString(String key) async => _values[key];

  @override
  Future<void> writeString(String key, String value) async => _values[key] = value;

  @override
  Future<void> remove(String key) async => _values.remove(key);

  @override
  Future<void> clear() async => _values.clear();
}
