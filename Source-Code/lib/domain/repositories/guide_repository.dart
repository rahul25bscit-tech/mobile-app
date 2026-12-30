import '../models/learning_path.dart';
import '../models/quiz_question.dart';
import '../models/reference_card.dart';
import '../models/topic_module.dart';

abstract interface class GuideRepository {
  Future<List<LearningPath>> getLearningPaths();
  Future<List<TopicModule>> getModules({String? pathId});
  Future<List<QuizQuestion>> getQuestions(String moduleId);
  Future<List<ReferenceCard>> getReferenceCards();
}
