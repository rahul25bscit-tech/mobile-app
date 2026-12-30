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
    if (value == null) return UserProgress();
    try {
      final decoded = jsonDecode(value);
      if (decoded is! Map<String, Object?>) {
        throw const FormatException('Progress must be a JSON object.');
      }
      return UserProgress.fromJson(decoded);
    } on FormatException {
      await _storage.remove(_progressKey);
      return UserProgress();
    } on TypeError {
      await _storage.remove(_progressKey);
      return UserProgress();
    }
  }

  @override
  Future<void> saveProgress(UserProgress progress) =>
      _storage.write(_progressKey, jsonEncode(progress.toJson()));

  @override
  Future<void> savePreferences(AppPreferences preferences) =>
      _storage.write(_preferencesKey, jsonEncode(preferences.toJson()));

  @override
  Future<AppPreferences> loadPreferences() async {
    final value = await _storage.read(_preferencesKey);
    if (value == null) return const AppPreferences();
    try {
      final decoded = jsonDecode(value);
      if (decoded is! Map<String, Object?>) {
        throw const FormatException('Preferences must be a JSON object.');
      }
      return AppPreferences.fromJson(decoded);
    } on FormatException {
      await _storage.remove(_preferencesKey);
      return const AppPreferences();
    } on TypeError {
      await _storage.remove(_preferencesKey);
      return const AppPreferences();
    }
  }

  @override
  Future<List<QuizAttempt>> loadAttempts() async {
    final existing = await _storage.read(_attemptsKey);
    if (existing == null) return const [];
    try {
      final decoded = jsonDecode(existing);
      if (decoded is! List<Object?>) {
        throw const FormatException('Quiz attempts must be a JSON list.');
      }
      return List<QuizAttempt>.unmodifiable(
        decoded.map((item) {
          if (item is! Map<String, Object?>) {
            throw const FormatException('Quiz attempt must be a JSON object.');
          }
          return QuizAttempt.fromJson(item);
        }),
      );
    } on FormatException {
      await _storage.remove(_attemptsKey);
      return const [];
    } on TypeError {
      await _storage.remove(_attemptsKey);
      return const [];
    }
  }

  @override
  Future<void> saveAttempt(QuizAttempt attempt) async {
    final attempts = await loadAttempts();
    await _storage.write(
      _attemptsKey,
      jsonEncode([...attempts, attempt].map((item) => item.toJson()).toList()),
    );
    final progress = await loadProgress();
    await saveProgress(progress.recordQuizResult(attempt));
  }

  @override
  Future<void> setTopicCompleted(
    String topicId, {
    required bool completed,
    DateTime? at,
  }) => _updateProgress(
    (progress) =>
        progress.setTopicCompleted(topicId, completed: completed, at: at),
  );

  @override
  Future<void> setRequirementChecked(
    String requirementId, {
    required bool checked,
    DateTime? at,
  }) => _updateProgress(
    (progress) =>
        progress.setRequirementChecked(requirementId, checked: checked, at: at),
  );

  @override
  Future<void> setBookmarked(
    String itemId, {
    required bool bookmarked,
    DateTime? at,
  }) => _updateProgress(
    (progress) =>
        progress.setBookmarked(itemId, bookmarked: bookmarked, at: at),
  );

  @override
  Future<void> recordActivity(DateTime at) =>
      _updateProgress((progress) => progress.recordActivity(at));

  @override
  Future<void> resetProgress() async {
    await _storage.remove(_progressKey);
    await _storage.remove(_attemptsKey);
  }

  Future<void> _updateProgress(
    UserProgress Function(UserProgress) update,
  ) async {
    final progress = await loadProgress();
    await saveProgress(update(progress));
  }
}
