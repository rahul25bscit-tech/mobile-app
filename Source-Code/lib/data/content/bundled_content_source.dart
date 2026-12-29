import '../../domain/models/learning_path.dart';
import '../../domain/models/quiz_question.dart';
import '../../domain/models/reference_entry.dart';
import '../../domain/models/topic.dart';

/// Bundled starter content. Replace this sample with versioned JSON assets.
class BundledContentSource {
  const BundledContentSource();

  LearningPath get learningPath => const LearningPath(
    id: 'citizen-services',
    title: 'Citizen service learning path',
    summary: 'A practical guide to understanding public services.',
    topicIds: ['getting-started'],
    contentVersion: 1,
  );

  List<Topic> get topics => const [
    Topic(
      id: 'getting-started',
      pathId: 'citizen-services',
      title: 'Getting started',
      summary: 'Learn how to prepare before using a citizen service.',
      bodySections: ['Start by identifying the service you need.'],
      requirements: ['Check the official service instructions.'],
      nextSteps: ['Review the requirements for your service.'],
    ),
  ];

  List<QuizQuestion> questionsFor(String topicId) => const [];

  List<ReferenceEntry> get referenceEntries => const [
    ReferenceEntry(
      id: 'official-source',
      category: 'Getting started',
      title: 'Check official information',
      content: 'Confirm current requirements with the responsible service.',
      searchTerms: ['requirements', 'official', 'service'],
    ),
  ];
}
