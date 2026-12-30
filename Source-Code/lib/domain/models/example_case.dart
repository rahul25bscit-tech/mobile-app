import 'model_json.dart';

class ExampleCase {
  ExampleCase({
    required this.id,
    required this.title,
    required this.scenario,
    required List<String> considerations,
    required this.takeaway,
  }) : considerations = List.unmodifiable(considerations);

  final String id;
  final String title;
  final String scenario;
  final List<String> considerations;
  final String takeaway;

  factory ExampleCase.fromJson(JsonObject json) => ExampleCase(
    id: jsonString(json, 'id'),
    title: jsonString(json, 'title'),
    scenario: jsonString(json, 'scenario'),
    considerations: jsonStrings(json, 'considerations'),
    takeaway: jsonString(json, 'takeaway'),
  );

  JsonObject toJson() => {
    'id': id,
    'title': title,
    'scenario': scenario,
    'considerations': considerations,
    'takeaway': takeaway,
  };
}
