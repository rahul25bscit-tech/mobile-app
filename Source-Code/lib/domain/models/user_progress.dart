import 'quiz_attempt.dart';

class UserProgress {
  UserProgress({
    List<String> completedTopicIds = const [],
    this.lastOpenedTopicId,
    List<String> checkedRequirementIds = const [],
    List<String> bookmarkedItemIds = const [],
    Map<String, int> bestQuizScores = const {},
    Map<String, int> latestQuizScores = const {},
    List<String> activityDays = const [],
  }) : completedTopicIds = List.unmodifiable(_unique(completedTopicIds)),
       checkedRequirementIds = List.unmodifiable(
         _unique(checkedRequirementIds),
       ),
       bookmarkedItemIds = List.unmodifiable(_unique(bookmarkedItemIds)),
       bestQuizScores = Map.unmodifiable(bestQuizScores),
       latestQuizScores = Map.unmodifiable(latestQuizScores),
       activityDays = List.unmodifiable(_unique(activityDays));

  final List<String> completedTopicIds;
  final String? lastOpenedTopicId;
  final List<String> checkedRequirementIds;
  final List<String> bookmarkedItemIds;
  final Map<String, int> bestQuizScores;
  final Map<String, int> latestQuizScores;

  /// Local calendar day keys (`yyyy-MM-dd`) on which the user was active.
  final List<String> activityDays;

  factory UserProgress.fromJson(Map<String, Object?> json) {
    return UserProgress(
      completedTopicIds: _stringList(json['completedTopicIds']),
      lastOpenedTopicId: json['lastOpenedTopicId'] as String?,
      checkedRequirementIds: _stringList(json['checkedRequirementIds']),
      bookmarkedItemIds: _stringList(json['bookmarkedItemIds']),
      bestQuizScores: _intMap(json['bestQuizScores']),
      latestQuizScores: _intMap(json['latestQuizScores']),
      activityDays: _stringList(json['activityDays']),
    );
  }

  Map<String, Object?> toJson() => {
    'completedTopicIds': completedTopicIds,
    'lastOpenedTopicId': lastOpenedTopicId,
    'checkedRequirementIds': checkedRequirementIds,
    'bookmarkedItemIds': bookmarkedItemIds,
    'bestQuizScores': bestQuizScores,
    'latestQuizScores': latestQuizScores,
    'activityDays': activityDays,
  };

  UserProgress copyWith({
    List<String>? completedTopicIds,
    String? lastOpenedTopicId,
    List<String>? checkedRequirementIds,
    List<String>? bookmarkedItemIds,
    Map<String, int>? bestQuizScores,
    Map<String, int>? latestQuizScores,
    List<String>? activityDays,
  }) => UserProgress(
    completedTopicIds: completedTopicIds ?? this.completedTopicIds,
    lastOpenedTopicId: lastOpenedTopicId ?? this.lastOpenedTopicId,
    checkedRequirementIds: checkedRequirementIds ?? this.checkedRequirementIds,
    bookmarkedItemIds: bookmarkedItemIds ?? this.bookmarkedItemIds,
    bestQuizScores: bestQuizScores ?? this.bestQuizScores,
    latestQuizScores: latestQuizScores ?? this.latestQuizScores,
    activityDays: activityDays ?? this.activityDays,
  );

  UserProgress setTopicCompleted(
    String topicId, {
    required bool completed,
    DateTime? at,
  }) {
    final ids = [...completedTopicIds];
    if (completed && !ids.contains(topicId)) ids.add(topicId);
    if (!completed) ids.remove(topicId);
    return recordActivity(at ?? DateTime.now()).copyWith(
      completedTopicIds: ids,
      lastOpenedTopicId: completed ? topicId : lastOpenedTopicId,
    );
  }

  UserProgress setRequirementChecked(
    String requirementId, {
    required bool checked,
    DateTime? at,
  }) {
    final ids = [...checkedRequirementIds];
    if (checked && !ids.contains(requirementId)) ids.add(requirementId);
    if (!checked) ids.remove(requirementId);
    return recordActivity(at ?? DateTime.now())
        .copyWith(checkedRequirementIds: ids);
  }

  UserProgress setBookmarked(
    String itemId, {
    required bool bookmarked,
    DateTime? at,
  }) {
    final ids = [...bookmarkedItemIds];
    if (bookmarked && !ids.contains(itemId)) ids.add(itemId);
    if (!bookmarked) ids.remove(itemId);
    return recordActivity(at ?? DateTime.now())
        .copyWith(bookmarkedItemIds: ids);
  }

  UserProgress recordQuizResult(QuizAttempt attempt) {
    final bestScores = Map<String, int>.from(bestQuizScores);
    final latestScores = Map<String, int>.from(latestQuizScores);
    final priorBest = bestScores[attempt.topicId];
    if (priorBest == null || attempt.score > priorBest) {
      bestScores[attempt.topicId] = attempt.score;
    }
    latestScores[attempt.topicId] = attempt.score;
    return recordActivity(attempt.completedAt)
        .copyWith(bestQuizScores: bestScores, latestQuizScores: latestScores);
  }

  UserProgress recordActivity(DateTime at) {
    final day = _dayKey(at);
    final days = [...activityDays];
    if (!days.contains(day)) days.add(day);
    days.sort();
    return copyWith(activityDays: days);
  }

  int currentStreakDays({DateTime? asOf}) {
    final activeDays = activityDays.toSet();
    var cursor = _dateOnly(asOf ?? DateTime.now());
    if (!activeDays.contains(_dayKey(cursor))) {
      cursor = cursor.subtract(const Duration(days: 1));
    }
    var streak = 0;
    while (activeDays.contains(_dayKey(cursor))) {
      streak++;
      cursor = cursor.subtract(const Duration(days: 1));
    }
    return streak;
  }

  static List<String> _stringList(Object? value) {
    if (value == null) return const [];
    if (value is! List<Object?> || value.any((item) => item is! String)) {
      throw const FormatException('Expected a list of strings in progress.');
    }
    return value.cast<String>();
  }

  static Map<String, int> _intMap(Object? value) =>
      (value as Map<Object?, Object?>? ?? const {}).map(
        (key, score) => MapEntry(key as String, score as int),
      );

  static List<String> _unique(List<String> values) => values.toSet().toList();

  static DateTime _dateOnly(DateTime value) =>
      DateTime(value.year, value.month, value.day);

  static String _dayKey(DateTime value) {
    final date = _dateOnly(value);
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');
    return '${date.year}-$month-$day';
  }
}
