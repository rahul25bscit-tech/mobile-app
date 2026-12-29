class QuizQuestion {
  const QuizQuestion({
    required this.id,
    required this.topicId,
    required this.prompt,
    required this.choices,
    required this.correctChoiceId,
    required this.explanation,
  });

  final String id;
  final String topicId;
  final String prompt;
  final Map<String, String> choices;
  final String correctChoiceId;
  final String explanation;

  factory QuizQuestion.fromJson(Map<String, Object?> json) => QuizQuestion(
    id: json['id']! as String,
    topicId: json['topicId']! as String,
    prompt: json['prompt']! as String,
    choices: (json['choices']! as Map<Object?, Object?>).map(
      (key, value) => MapEntry(key as String, value as String),
    ),
    correctChoiceId: json['correctChoiceId']! as String,
    explanation: json['explanation']! as String,
  );

  Map<String, Object?> toJson() => {
    'id': id,
    'topicId': topicId,
    'prompt': prompt,
    'choices': choices,
    'correctChoiceId': correctChoiceId,
    'explanation': explanation,
  };
}
