import '../../domain/models/learning_path.dart';
import '../../domain/models/quiz_question.dart';
import '../../domain/models/reference_entry.dart';
import '../../domain/models/topic.dart';
import '../../domain/repositories/guide_repository.dart';
import '../content/bundled_content_source.dart';

class BundledGuideRepository implements GuideRepository {
  const BundledGuideRepository(this._source);

  final BundledContentSource _source;

  @override
  Future<LearningPath> getLearningPath() async => _source.learningPath;

  @override
  Future<List<Topic>> getTopics() async => _source.topics;

  @override
  Future<List<QuizQuestion>> getQuestions(String topicId) async =>
      _source.questionsFor(topicId);

  @override
  Future<List<ReferenceEntry>> getReferenceEntries() async =>
      _source.referenceEntries;
}
