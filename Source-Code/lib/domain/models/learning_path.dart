class LearningPath {
  const LearningPath({
    required this.id,
    required this.title,
    required this.summary,
    required this.topicIds,
    required this.contentVersion,
  });

  final String id;
  final String title;
  final String summary;
  final List<String> topicIds;
  final int contentVersion;

  factory LearningPath.fromJson(Map<String, Object?> json) => LearningPath(
    id: json['id']! as String,
    title: json['title']! as String,
    summary: json['summary']! as String,
    topicIds: (json['topicIds']! as List<Object?>).cast<String>(),
    contentVersion: json['contentVersion']! as int,
  );

  Map<String, Object?> toJson() => {
    'id': id,
    'title': title,
    'summary': summary,
    'topicIds': topicIds,
    'contentVersion': contentVersion,
  };
}
