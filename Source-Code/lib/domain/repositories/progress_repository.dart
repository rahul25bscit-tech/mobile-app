import '../models/app_preferences.dart';
import '../models/quiz_attempt.dart';
import '../models/user_progress.dart';

abstract interface class ProgressRepository {
  Future<UserProgress> loadProgress();
  Future<void> saveProgress(UserProgress progress);
  Future<AppPreferences> loadPreferences();
  Future<void> savePreferences(AppPreferences preferences);
  Future<void> saveAttempt(QuizAttempt attempt);
}
