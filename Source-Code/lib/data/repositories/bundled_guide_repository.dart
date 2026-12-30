import '../../domain/models/learning_path.dart';
import '../../domain/models/quiz_question.dart';
import '../../domain/models/reference_card.dart';
import '../../domain/models/topic_module.dart';
import '../../domain/repositories/guide_repository.dart';
import '../content/bundled_content_source.dart';

class BundledGuideRepository implements GuideRepository {
  BundledGuideRepository(this._source);

  final BundledContentSource _source;

  @override
  Future<List<LearningPath>> getLearningPaths() async =>
      (await _source.loadCatalog()).learningPaths;

  @override
  Future<List<TopicModule>> getModules({String? pathId}) async {
    final paths = (await _source.loadCatalog()).learningPaths;
    return paths
        .where((path) => pathId == null || path.id == pathId)
        .expand((path) => path.modules)
        .toList(growable: false);
  }

  @override
  Future<List<QuizQuestion>> getQuestions(String moduleId) async {
    final modules = await getModules();
    return modules
        .where((module) => module.id == moduleId)
        .expand((module) => module.quizQuestions)
        .toList(growable: false);
  }

  @override
  Future<List<ReferenceCard>> getReferenceCards() async =>
      (await _source.loadCatalog()).referenceCards;
}
