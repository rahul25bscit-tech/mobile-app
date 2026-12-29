import 'package:shared_preferences/shared_preferences.dart';

/// Minimal storage contract. Replace the in-memory adapter with a persistent
/// adapter in tests when deterministic behavior is required.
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

/// Cross-platform key/value storage backed by Android and browser preferences.
class SharedPreferencesLocalStorageService implements LocalStorageService {
  SharedPreferencesLocalStorageService({SharedPreferencesAsync? preferences})
    : _preferences = preferences ?? SharedPreferencesAsync();

  final SharedPreferencesAsync _preferences;

  @override
  Future<String?> read(String key) => _preferences.getString(key);

  @override
  Future<void> write(String key, String value) =>
      _preferences.setString(key, value);

  @override
  Future<void> remove(String key) => _preferences.remove(key);
}
