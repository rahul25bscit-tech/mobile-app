/// Minimal storage contract. Replace the in-memory adapter with a persistent
/// platform adapter when the progress and preference flows are implemented.
abstract interface class LocalStorageService {
  Future<String?> read(String key);
  Future<void> write(String key, String value);
  Future<void> remove(String key);
}

class MemoryLocalStorageService implements LocalStorageService {
  final Map<String, String> _values = {};

  @override
  Future<String?> read(String key) async => _values[key];

  @override
  Future<void> write(String key, String value) async => _values[key] = value;

  @override
  Future<void> remove(String key) async => _values.remove(key);
}
