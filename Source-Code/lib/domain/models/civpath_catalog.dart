import 'learning_path.dart';
import 'model_json.dart';
import 'reference_card.dart';

class CivpathCatalog {
  CivpathCatalog({
    required this.contentVersion,
    required this.scopeNotice,
    required List<LearningPath> learningPaths,
    required List<ReferenceCard> referenceCards,
  }) : learningPaths = List.unmodifiable(learningPaths),
       referenceCards = List.unmodifiable(referenceCards);

  final int contentVersion;
  final String scopeNotice;
  final List<LearningPath> learningPaths;
  final List<ReferenceCard> referenceCards;

  factory CivpathCatalog.fromJson(JsonObject json) => CivpathCatalog(
    contentVersion: jsonInt(json, 'contentVersion'),
    scopeNotice: jsonString(json, 'scopeNotice'),
    learningPaths: jsonObjects(json, 'learningPaths', LearningPath.fromJson),
    referenceCards: jsonObjects(json, 'referenceCards', ReferenceCard.fromJson),
  );

  JsonObject toJson() => {
    'contentVersion': contentVersion,
    'scopeNotice': scopeNotice,
    'learningPaths': learningPaths.map((path) => path.toJson()).toList(),
    'referenceCards': referenceCards.map((card) => card.toJson()).toList(),
  };
}
