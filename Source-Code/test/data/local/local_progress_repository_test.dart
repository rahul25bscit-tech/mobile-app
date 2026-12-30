import 'package:flutter_test/flutter_test.dart';
import 'package:civpath/core/storage/local_storage_service.dart';
import 'package:civpath/data/local/local_progress_repository.dart';
import 'package:civpath/domain/models/app_preferences.dart';
import 'package:civpath/domain/models/quiz_attempt.dart';
import 'package:civpath/domain/models/user_progress.dart';

const _progressKey = 'civpath.progress.v1';
const _preferencesKey = 'civpath.preferences.v1';
const _attemptsKey = 'civpath.quiz_attempts.v1';

class _MockLocalStorageService implements LocalStorageService {
  final Map<String, String> values = {};
  bool failWrites = false;

  @override
  Future<String?> read(String key) async => values[key];

  @override
  Future<void> write(String key, String value) async {
    if (failWrites) throw StateError('Mock write failed.');
    values[key] = value;
  }

  @override
  Future<void> remove(String key) async {
    values.remove(key);
  }
}

QuizAttempt _attempt({
  required String id,
  required int score,
  required DateTime completedAt,
}) => QuizAttempt(
  id: id,
  topicId: 'records-basics',
  selectedAnswers: const {'question-1': 'option-a'},
  score: score,
  completedAt: completedAt,
);

void main() {
  group('LocalProgressRepository', () {
    late _MockLocalStorageService storage;
    late LocalProgressRepository repository;

    setUp(() {
      storage = _MockLocalStorageService();
      repository = LocalProgressRepository(storage);
    });

    test('returns defaults when no saved values exist', () async {
      expect(
        (await repository.loadProgress()).toJson(),
        UserProgress().toJson(),
      );
      expect(
        (await repository.loadPreferences()).themeMode,
        AppThemeMode.system,
      );
      expect(await repository.loadAttempts(), isEmpty);
    });

    test(
      'round trips progress and preferences across repository instances',
      () async {
        final progress = UserProgress(
          completedTopicIds: const ['topic-a', 'topic-b'],
          lastOpenedTopicId: 'topic-b',
          checkedRequirementIds: const ['requirement-a'],
          bookmarkedItemIds: const ['module-a', 'reference-a'],
          bestQuizScores: const {'topic-a': 9},
          latestQuizScores: const {'topic-a': 7},
          activityDays: const ['2026-08-10', '2026-08-11'],
        );
        await repository.saveProgress(progress);
        await repository.savePreferences(
          const AppPreferences(themeMode: AppThemeMode.dark),
        );

        final reopened = LocalProgressRepository(storage);
        expect((await reopened.loadProgress()).toJson(), progress.toJson());
        expect((await reopened.loadPreferences()).themeMode, AppThemeMode.dark);
      },
    );

    test('older progress JSON loads with new fields defaulted', () async {
      storage.values[_progressKey] =
          '{"completedTopicIds":["topic-a"],"lastOpenedTopicId":"topic-a"}';

      final progress = await repository.loadProgress();
      expect(progress.completedTopicIds, ['topic-a']);
      expect(progress.checkedRequirementIds, isEmpty);
      expect(progress.bookmarkedItemIds, isEmpty);
      expect(progress.activityDays, isEmpty);
    });

    test(
      'corrupt saved values are cleared and safely fall back to defaults',
      () async {
        storage.values[_progressKey] = '{broken';
        storage.values[_preferencesKey] = '{broken';
        storage.values[_attemptsKey] = '{broken';

        expect((await repository.loadProgress()).completedTopicIds, isEmpty);
        expect(
          (await repository.loadPreferences()).themeMode,
          AppThemeMode.system,
        );
        expect(await repository.loadAttempts(), isEmpty);
        expect(storage.values, isEmpty);
      },
    );

    test('completion, requirement checks, and bookmarks are idempotent and removable', () async {
      final day = DateTime(2026, 8, 12, 9);
      await repository.setTopicCompleted('topic-a', completed: true, at: day);
      await repository.setTopicCompleted('topic-a', completed: true, at: day);
      await repository.setRequirementChecked(
        'requirement-a',
        checked: true,
        at: day,
      );
      await repository.setRequirementChecked(
        'requirement-a',
        checked: true,
        at: day,
      );
      await repository.setBookmarked('reference-a', bookmarked: true, at: day);
      await repository.setBookmarked('reference-a', bookmarked: true, at: day);

      var progress = await repository.loadProgress();
      expect(progress.completedTopicIds, ['topic-a']);
      expect(progress.checkedRequirementIds, ['requirement-a']);
      expect(progress.bookmarkedItemIds, ['reference-a']);
      expect(progress.activityDays, ['2026-08-12']);

      await repository.setTopicCompleted('topic-a', completed: false, at: day);
      await repository.setRequirementChecked(
        'requirement-a',
        checked: false,
        at: day,
      );
      await repository.setBookmarked('reference-a', bookmarked: false, at: day);
      progress = await repository.loadProgress();
      expect(progress.completedTopicIds, isEmpty);
      expect(progress.checkedRequirementIds, isEmpty);
      expect(progress.bookmarkedItemIds, isEmpty);
    });

    test('quiz attempts persist history, best and latest scores, and activity streak', () async {
      final firstDay = DateTime(2026, 8, 10, 10);
      final secondDay = DateTime(2026, 8, 11, 15);
      await repository.saveAttempt(
        _attempt(id: 'attempt-1', score: 8, completedAt: firstDay),
      );
      await repository.saveAttempt(
        _attempt(id: 'attempt-2', score: 6, completedAt: secondDay),
      );

      final attempts = await repository.loadAttempts();
      final progress = await repository.loadProgress();
      expect(attempts.map((attempt) => attempt.id), ['attempt-1', 'attempt-2']);
      expect(progress.bestQuizScores['records-basics'], 8);
      expect(progress.latestQuizScores['records-basics'], 6);
      expect(progress.activityDays, ['2026-08-10', '2026-08-11']);
      expect(progress.currentStreakDays(asOf: secondDay), 2);
      expect(progress.currentStreakDays(asOf: DateTime(2026, 8, 14)), 0);
    });

    test(
      'reset clears learning state and attempts but preserves theme preference',
      () async {
        await repository.setTopicCompleted(
          'topic-a',
          completed: true,
          at: DateTime(2026, 8, 10),
        );
        await repository.saveAttempt(
          _attempt(
            id: 'attempt-1',
            score: 8,
            completedAt: DateTime(2026, 8, 10),
          ),
        );
        await repository.savePreferences(
          const AppPreferences(themeMode: AppThemeMode.dark),
        );

        await repository.resetProgress();
        await repository.resetProgress();

        expect((await repository.loadProgress()).completedTopicIds, isEmpty);
        expect(await repository.loadAttempts(), isEmpty);
        expect(
          (await repository.loadPreferences()).themeMode,
          AppThemeMode.dark,
        );
      },
    );

    test('storage write failures are surfaced to callers', () async {
      storage.failWrites = true;

      await expectLater(
        repository.saveProgress(UserProgress()),
        throwsA(isA<StateError>()),
      );
    });
  });
}
