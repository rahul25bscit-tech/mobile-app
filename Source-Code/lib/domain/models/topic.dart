class Topic {
  const Topic({
    required this.id,
    required this.pathId,
    required this.title,
    required this.summary,
    this.bodySections = const [],
    this.requirements = const [],
    this.examples = const [],
    this.nextSteps = const [],
    this.prerequisiteIds = const [],
    this.sortOrder = 0,
  });

  final String id;
  final String pathId;
  final String title;
  final String summary;
  final List<String> bodySections;
  final List<String> requirements;
  final List<String> examples;
  final List<String> nextSteps;
  final List<String> prerequisiteIds;
  final int sortOrder;

  factory Topic.fromJson(Map<String, Object?> json) => Topic(
    id: json['id']! as String,
    pathId: json['pathId']! as String,
    title: json['title']! as String,
    summary: json['summary']! as String,
    bodySections: _strings(json['bodySections']),
    requirements: _strings(json['requirements']),
    examples: _strings(json['examples']),
    nextSteps: _strings(json['nextSteps']),
    prerequisiteIds: _strings(json['prerequisiteIds']),
    sortOrder: json['sortOrder'] as int? ?? 0,
  );

  Map<String, Object?> toJson() => {
    'id': id,
    'pathId': pathId,
    'title': title,
    'summary': summary,
    'bodySections': bodySections,
    'requirements': requirements,
    'examples': examples,
    'nextSteps': nextSteps,
    'prerequisiteIds': prerequisiteIds,
    'sortOrder': sortOrder,
  };

  static List<String> _strings(Object? value) =>
      (value as List<Object?>? ?? const []).cast<String>();
}
