class UserProgress {
  const UserProgress({
    this.completedTopicIds = const [],
    this.lastOpenedTopicId,
    this.bestQuizScores = const {},
    this.latestQuizScores = const {},
  });

  final List<String> completedTopicIds;
  final String? lastOpenedTopicId;
  final Map<String, int> bestQuizScores;
  final Map<String, int> latestQuizScores;

  factory UserProgress.fromJson(Map<String, Object?> json) => UserProgress(
    completedTopicIds: (json['completedTopicIds'] as List<Object?>? ?? const [])
        .cast<String>(),
    lastOpenedTopicId: json['lastOpenedTopicId'] as String?,
    bestQuizScores: _intMap(json['bestQuizScores']),
    latestQuizScores: _intMap(json['latestQuizScores']),
  );

  Map<String, Object?> toJson() => {
    'completedTopicIds': completedTopicIds,
    'lastOpenedTopicId': lastOpenedTopicId,
    'bestQuizScores': bestQuizScores,
    'latestQuizScores': latestQuizScores,
  };

  static Map<String, int> _intMap(Object? value) =>
      (value as Map<Object?, Object?>? ?? const {}).map(
        (key, score) => MapEntry(key as String, score as int),
      );
}
