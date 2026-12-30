import 'model_json.dart';

class RequirementItem {
  const RequirementItem({
    required this.id,
    required this.title,
    required this.guidance,
    required this.whyItMatters,
    required this.kind,
  });

  final String id;
  final String title;
  final String guidance;
  final String whyItMatters;
  final String kind;

  factory RequirementItem.fromJson(JsonObject json) => RequirementItem(
    id: jsonString(json, 'id'),
    title: jsonString(json, 'title'),
    guidance: jsonString(json, 'guidance'),
    whyItMatters: jsonString(json, 'whyItMatters'),
    kind: jsonString(json, 'kind'),
  );

  JsonObject toJson() => {
    'id': id,
    'title': title,
    'guidance': guidance,
    'whyItMatters': whyItMatters,
    'kind': kind,
  };
}
