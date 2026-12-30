import 'example_case.dart';
import 'model_json.dart';
import 'next_step.dart';
import 'quiz_question.dart';
import 'requirement_item.dart';

class TopicModule {
  TopicModule({
    required this.id,
    required this.pathId,
    required this.title,
    required this.summary,
    required this.estimatedMinutes,
    required List<String> learningObjectives,
    required List<String> sections,
    required List<RequirementItem> requirements,
    required List<ExampleCase> examples,
    required List<NextStep> nextSteps,
    required List<QuizQuestion> quizQuestions,
  }) : learningObjectives = List.unmodifiable(learningObjectives),
       sections = List.unmodifiable(sections),
       requirements = List.unmodifiable(requirements),
       examples = List.unmodifiable(examples),
       nextSteps = List.unmodifiable(nextSteps),
       quizQuestions = List.unmodifiable(quizQuestions);

  final String id;
  final String pathId;
  final String title;
  final String summary;
  final int estimatedMinutes;
  final List<String> learningObjectives;
  final List<String> sections;
  final List<RequirementItem> requirements;
  final List<ExampleCase> examples;
  final List<NextStep> nextSteps;
  final List<QuizQuestion> quizQuestions;

  factory TopicModule.fromJson(JsonObject json) => TopicModule(
    id: jsonString(json, 'id'),
    pathId: jsonString(json, 'pathId'),
    title: jsonString(json, 'title'),
    summary: jsonString(json, 'summary'),
    estimatedMinutes: jsonInt(json, 'estimatedMinutes'),
    learningObjectives: jsonStrings(json, 'learningObjectives'),
    sections: jsonStrings(json, 'sections'),
    requirements: jsonObjects(json, 'requirements', RequirementItem.fromJson),
    examples: jsonObjects(json, 'examples', ExampleCase.fromJson),
    nextSteps: jsonObjects(json, 'nextSteps', NextStep.fromJson),
    quizQuestions: jsonObjects(json, 'quizQuestions', QuizQuestion.fromJson),
  );

  JsonObject toJson() => {
    'id': id,
    'pathId': pathId,
    'title': title,
    'summary': summary,
    'estimatedMinutes': estimatedMinutes,
    'learningObjectives': learningObjectives,
    'sections': sections,
    'requirements': requirements.map((item) => item.toJson()).toList(),
    'examples': examples.map((item) => item.toJson()).toList(),
    'nextSteps': nextSteps.map((item) => item.toJson()).toList(),
    'quizQuestions': quizQuestions.map((item) => item.toJson()).toList(),
  };
}
