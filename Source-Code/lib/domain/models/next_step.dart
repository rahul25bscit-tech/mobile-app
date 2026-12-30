import 'model_json.dart';

class NextStep {
  const NextStep({
    required this.id,
    required this.title,
    required this.description,
    required this.order,
  });

  final String id;
  final String title;
  final String description;
  final int order;

  factory NextStep.fromJson(JsonObject json) => NextStep(
    id: jsonString(json, 'id'),
    title: jsonString(json, 'title'),
    description: jsonString(json, 'description'),
    order: jsonInt(json, 'order'),
  );

  JsonObject toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'order': order,
  };
}
