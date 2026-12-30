import 'model_json.dart';
import 'topic_module.dart';

class LearningPath {
  LearningPath({
    required this.id,
    required this.title,
    required this.summary,
    required this.category,
    required List<TopicModule> modules,
  }) : modules = List.unmodifiable(modules);

  final String id;
  final String title;
  final String summary;
  final String category;
  final List<TopicModule> modules;

  factory LearningPath.fromJson(JsonObject json) => LearningPath(
    id: jsonString(json, 'id'),
    title: jsonString(json, 'title'),
    summary: jsonString(json, 'summary'),
    category: jsonString(json, 'category'),
    modules: jsonObjects(json, 'modules', TopicModule.fromJson),
  );

  JsonObject toJson() => {
    'id': id,
    'title': title,
    'summary': summary,
    'category': category,
    'modules': modules.map((module) => module.toJson()).toList(),
  };
}
