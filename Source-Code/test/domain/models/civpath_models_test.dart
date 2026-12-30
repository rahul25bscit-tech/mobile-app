import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_test/flutter_test.dart';
import 'package:civpath/data/content/bundled_content_source.dart';
import 'package:civpath/domain/models/civpath_catalog.dart';
import 'package:civpath/domain/models/example_case.dart';
import 'package:civpath/domain/models/learning_path.dart';
import 'package:civpath/domain/models/model_json.dart';
import 'package:civpath/domain/models/next_step.dart';
import 'package:civpath/domain/models/quiz_question.dart';
import 'package:civpath/domain/models/reference_card.dart';
import 'package:civpath/domain/models/requirement_item.dart';
import 'package:civpath/domain/models/topic_module.dart';

JsonObject _jsonRoundTrip(JsonObject value) =>
    jsonDecode(jsonEncode(value)) as JsonObject;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const requirement = RequirementItem(
    id: 'official-source',
    title: 'Confirm the source',
    guidance: 'Use the responsible authority\'s current instructions.',
    whyItMatters: 'Service rules can vary by location.',
    kind: 'verification',
  );
  final example = ExampleCase(
    id: 'copy-request',
    title: 'Request a copy',
    scenario: 'A resident needs to locate the office holding a record.',
    considerations: const ['Confirm the record authority.'],
    takeaway: 'Check the current official process.',
  );
  const nextStep = NextStep(
    id: 'find-office',
    title: 'Find the office',
    description: 'Check an official service directory.',
    order: 1,
  );
  final question = QuizQuestion(
    id: 'verify-first',
    moduleId: 'records-basics',
    prompt: 'Where should you confirm current service requirements?',
    options: const ['A current official source', 'An unrelated office'],
    correctOptionIndex: 0,
    explanation: 'The responsible authority publishes its current process.',
  );
  final module = TopicModule(
    id: 'records-basics',
    pathId: 'identity-records',
    title: 'Understand a record',
    summary: 'Identify the record and its responsible authority.',
    estimatedMinutes: 8,
    learningObjectives: const ['Find the responsible authority.'],
    sections: const ['Check current official instructions.'],
    requirements: [requirement],
    examples: [example],
    nextSteps: const [nextStep],
    quizQuestions: [question],
  );
  final learningPath = LearningPath(
    id: 'identity-records',
    title: 'Identity & Civil Records',
    summary: 'Learn how to prepare for record services.',
    category: 'Identity and records',
    modules: [module],
  );
  final referenceCard = ReferenceCard(
    id: 'keep-a-record',
    title: 'Keep a service record',
    category: 'Follow-up',
    summary: 'Keep a safe reference for official follow-up.',
    details: const ['Save the acknowledgement privately.'],
    searchTerms: const ['receipt', 'reference'],
    relatedModuleIds: const ['records-basics'],
    authorityNote: 'Use the responsible service\'s current instructions.',
  );
  final catalog = CivpathCatalog(
    contentVersion: 1,
    scopeNotice: 'Jurisdiction-neutral sample content.',
    learningPaths: [learningPath],
    referenceCards: [referenceCard],
  );

  group('model JSON round trips', () {
    test('RequirementItem preserves all fields', () {
      final decoded = RequirementItem.fromJson(
        _jsonRoundTrip(requirement.toJson()),
      );
      expect(decoded.toJson(), requirement.toJson());
    });

    test('ExampleCase preserves nested considerations', () {
      final decoded = ExampleCase.fromJson(_jsonRoundTrip(example.toJson()));
      expect(decoded.toJson(), example.toJson());
    });

    test('NextStep preserves order and description', () {
      final decoded = NextStep.fromJson(_jsonRoundTrip(nextStep.toJson()));
      expect(decoded.toJson(), nextStep.toJson());
    });

    test('QuizQuestion preserves options and correct answer index', () {
      final decoded = QuizQuestion.fromJson(_jsonRoundTrip(question.toJson()));
      expect(decoded.toJson(), question.toJson());
    });

    test('TopicModule preserves all nested learning material', () {
      final decoded = TopicModule.fromJson(_jsonRoundTrip(module.toJson()));
      expect(decoded.toJson(), module.toJson());
    });

    test('LearningPath preserves nested modules', () {
      final decoded = LearningPath.fromJson(
        _jsonRoundTrip(learningPath.toJson()),
      );
      expect(decoded.toJson(), learningPath.toJson());
    });

    test('ReferenceCard preserves details and search metadata', () {
      final decoded = ReferenceCard.fromJson(
        _jsonRoundTrip(referenceCard.toJson()),
      );
      expect(decoded.toJson(), referenceCard.toJson());
    });

    test('CivpathCatalog preserves complete catalog data', () {
      final decoded = CivpathCatalog.fromJson(_jsonRoundTrip(catalog.toJson()));
      expect(decoded.toJson(), catalog.toJson());
    });
  });

  test('collection fields are immutable', () {
    expect(
      () => module.sections.add('Another section.'),
      throwsUnsupportedError,
    );
    expect(() => learningPath.modules.clear(), throwsUnsupportedError);
    expect(
      () => referenceCard.details.add('Another detail.'),
      throwsUnsupportedError,
    );
  });

  test('bundled catalog parses all four learning tracks offline', () async {
    final json = await rootBundle.loadString(
      BundledContentSource.catalogAssetPath,
    );
    final decoded = jsonDecode(json) as JsonObject;
    final bundledCatalog = CivpathCatalog.fromJson(decoded);
    final modules = bundledCatalog.learningPaths.expand((path) => path.modules);

    expect(bundledCatalog.learningPaths, hasLength(4));
    expect(modules, hasLength(8));
    expect(bundledCatalog.referenceCards, hasLength(4));
    expect(bundledCatalog.scopeNotice, contains('Jurisdiction-neutral'));
    expect(modules.every((item) => item.quizQuestions.isNotEmpty), isTrue);
  });
}
