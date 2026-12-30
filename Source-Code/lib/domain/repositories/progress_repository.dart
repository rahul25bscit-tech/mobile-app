import '../models/app_preferences.dart';
import '../models/quiz_attempt.dart';
import '../models/user_progress.dart';

abstract interface class ProgressRepository {
  Future<UserProgress> loadProgress();
  Future<void> saveProgress(UserProgress progress);
  Future<AppPreferences> loadPreferences();
  Future<void> savePreferences(AppPreferences preferences);
  Future<List<QuizAttempt>> loadAttempts();
  Future<void> saveAttempt(QuizAttempt attempt);
  Future<void> setTopicCompleted(
    String topicId, {
    required bool completed,
    DateTime? at,
  });
  Future<void> setRequirementChecked(
    String requirementId, {
    required bool checked,
    DateTime? at,
  });
  Future<void> setBookmarked(
    String itemId, {
    required bool bookmarked,
    DateTime? at,
  });
  Future<void> recordActivity(DateTime at);
  Future<void> resetProgress();
}
