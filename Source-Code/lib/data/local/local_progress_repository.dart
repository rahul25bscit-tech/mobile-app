import 'dart:convert';

import '../../core/storage/local_storage_service.dart';
import '../../domain/models/app_preferences.dart';
import '../../domain/models/quiz_attempt.dart';
import '../../domain/models/user_progress.dart';
import '../../domain/repositories/progress_repository.dart';

class LocalProgressRepository implements ProgressRepository {
  const LocalProgressRepository(this._storage);

  static const _progressKey = 'civpath.progress.v1';
  static const _preferencesKey = 'civpath.preferences.v1';
  static const _attemptsKey = 'civpath.quiz_attempts.v1';

  final LocalStorageService _storage;

  @override
  Future<UserProgress> loadProgress() async {
    final value = await _storage.read(_progressKey);
    if (value == null) return const UserProgress();
    return UserProgress.fromJson(jsonDecode(value) as Map<String, Object?>);
  }

  @override
  Future<void> saveProgress(UserProgress progress) =>
      _storage.write(_progressKey, jsonEncode(progress.toJson()));

  @override
  Future<AppPreferences> loadPreferences() async {
    final value = await _storage.read(_preferencesKey);
    if (value == null) return const AppPreferences();
    return AppPreferences.fromJson(jsonDecode(value) as Map<String, Object?>);
  }

  @override
  Future<void> savePreferences(AppPreferences preferences) =>
      _storage.write(_preferencesKey, jsonEncode(preferences.toJson()));

  @override
  Future<void> saveAttempt(QuizAttempt attempt) async {
    final existing = await _storage.read(_attemptsKey);
    final attempts = existing == null
        ? <Object?>[]
        : jsonDecode(existing) as List<Object?>;
    attempts.add(attempt.toJson());
    await _storage.write(_attemptsKey, jsonEncode(attempts));
  }
}
