import '../models/learning_path.dart';
import '../models/quiz_question.dart';
import '../models/reference_entry.dart';
import '../models/topic.dart';

abstract interface class GuideRepository {
  Future<LearningPath> getLearningPath();
  Future<List<Topic>> getTopics();
  Future<List<QuizQuestion>> getQuestions(String topicId);
  Future<List<ReferenceEntry>> getReferenceEntries();
}
