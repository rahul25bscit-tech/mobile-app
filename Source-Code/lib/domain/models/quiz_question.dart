import 'model_json.dart';

class QuizQuestion {
  QuizQuestion({
    required this.id,
    required this.moduleId,
    required this.prompt,
    required List<String> options,
    required this.correctOptionIndex,
    required this.explanation,
  }) : options = List.unmodifiable(options) {
    if (this.options.length < 2 ||
        correctOptionIndex < 0 ||
        correctOptionIndex >= this.options.length) {
      throw ArgumentError(
        'A quiz needs at least two options and a valid answer index.',
      );
    }
  }

  final String id;
  final String moduleId;
  final String prompt;
  final List<String> options;
  final int correctOptionIndex;
  final String explanation;

  factory QuizQuestion.fromJson(JsonObject json) => QuizQuestion(
    id: jsonString(json, 'id'),
    moduleId: jsonString(json, 'moduleId'),
    prompt: jsonString(json, 'prompt'),
    options: jsonStrings(json, 'options'),
    correctOptionIndex: jsonInt(json, 'correctOptionIndex'),
    explanation: jsonString(json, 'explanation'),
  );

  JsonObject toJson() => {
    'id': id,
    'moduleId': moduleId,
    'prompt': prompt,
    'options': options,
    'correctOptionIndex': correctOptionIndex,
    'explanation': explanation,
  };
}
