import 'model_json.dart';

class ReferenceCard {
  ReferenceCard({
    required this.id,
    required this.title,
    required this.category,
    required this.summary,
    required List<String> details,
    required List<String> searchTerms,
    required List<String> relatedModuleIds,
    required this.authorityNote,
  }) : details = List.unmodifiable(details),
       searchTerms = List.unmodifiable(searchTerms),
       relatedModuleIds = List.unmodifiable(relatedModuleIds);

  final String id;
  final String title;
  final String category;
  final String summary;
  final List<String> details;
  final List<String> searchTerms;
  final List<String> relatedModuleIds;
  final String authorityNote;

  factory ReferenceCard.fromJson(JsonObject json) => ReferenceCard(
    id: jsonString(json, 'id'),
    title: jsonString(json, 'title'),
    category: jsonString(json, 'category'),
    summary: jsonString(json, 'summary'),
    details: jsonStrings(json, 'details'),
    searchTerms: jsonStrings(json, 'searchTerms'),
    relatedModuleIds: jsonStrings(json, 'relatedModuleIds'),
    authorityNote: jsonString(json, 'authorityNote'),
  );

  JsonObject toJson() => {
    'id': id,
    'title': title,
    'category': category,
    'summary': summary,
    'details': details,
    'searchTerms': searchTerms,
    'relatedModuleIds': relatedModuleIds,
    'authorityNote': authorityNote,
  };
}
