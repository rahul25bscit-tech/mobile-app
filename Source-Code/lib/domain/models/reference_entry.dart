class ReferenceEntry {
  const ReferenceEntry({
    required this.id,
    required this.category,
    required this.title,
    required this.content,
    this.searchTerms = const [],
    this.relatedTopicIds = const [],
  });

  final String id;
  final String category;
  final String title;
  final String content;
  final List<String> searchTerms;
  final List<String> relatedTopicIds;

  factory ReferenceEntry.fromJson(Map<String, Object?> json) => ReferenceEntry(
    id: json['id']! as String,
    category: json['category']! as String,
    title: json['title']! as String,
    content: json['content']! as String,
    searchTerms: (json['searchTerms'] as List<Object?>? ?? const [])
        .cast<String>(),
    relatedTopicIds: (json['relatedTopicIds'] as List<Object?>? ?? const [])
        .cast<String>(),
  );

  Map<String, Object?> toJson() => {
    'id': id,
    'category': category,
    'title': title,
    'content': content,
    'searchTerms': searchTerms,
    'relatedTopicIds': relatedTopicIds,
  };
}
