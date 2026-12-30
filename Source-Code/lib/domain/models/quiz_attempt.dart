class QuizAttempt {
  QuizAttempt({
    required this.id,
    required this.topicId,
    required Map<String, String> selectedAnswers,
    required this.score,
    required this.completedAt,
  }) : selectedAnswers = Map.unmodifiable(selectedAnswers);

  final String id;
  final String topicId;
  final Map<String, String> selectedAnswers;
  final int score;
  final DateTime completedAt;

  factory QuizAttempt.fromJson(Map<String, Object?> json) => QuizAttempt(
    id: json['id']! as String,
    topicId: json['topicId']! as String,
    selectedAnswers: (json['selectedAnswers']! as Map<Object?, Object?>).map(
      (key, value) => MapEntry(key as String, value as String),
    ),
    score: json['score']! as int,
    completedAt: DateTime.parse(json['completedAt']! as String),
  );

  Map<String, Object?> toJson() => {
    'id': id,
    'topicId': topicId,
    'selectedAnswers': selectedAnswers,
    'score': score,
    'completedAt': completedAt.toIso8601String(),
  };
}
