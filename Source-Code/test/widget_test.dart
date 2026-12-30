import 'package:civpath/app/app_providers.dart';
import 'package:civpath/app/civpath_app.dart';
import 'package:civpath/core/storage/local_storage_service.dart';
import 'package:civpath/data/local/local_progress_repository.dart';
import 'package:civpath/domain/models/learning_path.dart';
import 'package:civpath/domain/models/quiz_question.dart';
import 'package:civpath/domain/models/reference_card.dart';
import 'package:civpath/domain/models/topic_module.dart';
import 'package:civpath/domain/models/user_progress.dart';
import 'package:civpath/domain/repositories/guide_repository.dart';
import 'package:civpath/features/home/home_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  setUp(() {
    TestWidgetsFlutterBinding.ensureInitialized().platformDispatcher
      ..textScaleFactorTestValue = 1
      ..platformBrightnessTestValue = Brightness.light;
  });

  tearDown(() {
    TestWidgetsFlutterBinding.ensureInitialized().platformDispatcher
      ..clearTextScaleFactorTestValue()
      ..clearPlatformBrightnessTestValue();
  });

  testWidgets('bottom tabs switch content and the top toggle persists theme', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(412, 892);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final storage = MemoryLocalStorageService();
    await tester.pumpWidget(
      CivpathApp(
        providers: AppProviders(
          storage: storage,
          guideRepository: _DashboardGuideRepository(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Civpath'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.text('Learn'), findsOneWidget);
    expect(find.text('Paths'), findsOneWidget);
    expect(find.text('Quiz'), findsOneWidget);
    expect(find.text('Reference'), findsOneWidget);

    await tester.tap(find.text('Paths'));
    await tester.pumpAndSettle();
    expect(find.text('Learning paths'), findsOneWidget);
    expect(find.byKey(const ValueKey('learning-path-grid')), findsOneWidget);

    await tester.tap(find.text('Quiz'));
    await tester.pumpAndSettle();
    expect(find.text('Knowledge check'), findsOneWidget);
    expect(find.byKey(const ValueKey('quiz-content')), findsOneWidget);

    await tester.tap(find.text('Reference'));
    await tester.pumpAndSettle();
    expect(find.text('Quick reference'), findsOneWidget);
    expect(find.byKey(const ValueKey('reference-content')), findsOneWidget);

    await tester.tap(find.text('Learn'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('learn-content')), findsOneWidget);

    await tester.tap(find.byTooltip('Switch to dark theme'));
    await tester.pumpAndSettle();
    expect(
      tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode,
      ThemeMode.dark,
    );
    expect(await storage.read('civpath.preferences.v1'), contains('dark'));
  });

  testWidgets('wide navigation switches to a rail', (tester) async {
    tester.view.physicalSize = const Size(1024, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      CivpathApp(
        providers: AppProviders(
          storage: MemoryLocalStorageService(),
          guideRepository: _DashboardGuideRepository(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
    await tester.tap(find.text('Paths'));
    await tester.pumpAndSettle();
    expect(find.text('Learning paths'), findsOneWidget);
    final grid = tester.widget<GridView>(
      find.byKey(const ValueKey('learning-path-grid')),
    );
    expect(
      (grid.gridDelegate as SliverGridDelegateWithFixedCrossAxisCount)
          .crossAxisCount,
      2,
    );
  });

  testWidgets('path filters and track progress reflect local data', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(412, 892);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final storage = MemoryLocalStorageService();
    final progressRepository = LocalProgressRepository(storage);
    await progressRepository.setTopicCompleted(
      'records-understanding-a-record',
      completed: true,
      at: DateTime(2026, 12, 30),
    );
    await tester.pumpWidget(
      CivpathApp(
        providers: AppProviders(
          storage: storage,
          guideRepository: _DashboardGuideRepository(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Paths'));
    await tester.pumpAndSettle();

    final grid = tester.widget<GridView>(
      find.byKey(const ValueKey('learning-path-grid')),
    );
    expect(
      (grid.gridDelegate as SliverGridDelegateWithFixedCrossAxisCount)
          .crossAxisCount,
      1,
    );
    expect(find.text('Identity & Civil Records'), findsOneWidget);
    expect(find.text('1 of 2 complete'), findsOneWidget);
    expect(find.text('50%'), findsOneWidget);
    expect(find.text('Beginner'), findsWidgets);
    expect(find.text('10 min'), findsWidgets);
    expect(find.text('2 topics'), findsWidgets);

    await _tapPathFilter(tester, 'Rights');
    expect(find.text('Civic Rights & Duties'), findsOneWidget);
    expect(find.text('Identity & Civil Records'), findsNothing);

    await _tapPathFilter(tester, 'Services');
    expect(find.text('Public Welfare & Benefits'), findsOneWidget);
    expect(find.text('Civic Rights & Duties'), findsNothing);

    await _tapPathFilter(tester, 'Governance');
    expect(find.text('Local Governance & Grievances'), findsOneWidget);
    expect(find.text('Public Welfare & Benefits'), findsNothing);

    await _tapPathFilter(tester, 'Essential');
    expect(find.text('Identity & Civil Records'), findsOneWidget);
    expect(find.text('Local Governance & Grievances'), findsNothing);

    await _tapPathFilter(tester, 'All');
    expect(find.text('Identity & Civil Records'), findsOneWidget);
    expect(find.text('Civic Rights & Duties'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Public Welfare & Benefits'),
      260,
      scrollable: find
          .descendant(
            of: find.byKey(const ValueKey('learning-path-grid')),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    expect(find.text('Public Welfare & Benefits'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Local Governance & Grievances'),
      260,
      scrollable: find
          .descendant(
            of: find.byKey(const ValueKey('learning-path-grid')),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    expect(find.text('Local Governance & Grievances'), findsOneWidget);
  });

  testWidgets('first run offers a clear starting point and saves resume data', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(412, 892);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final storage = MemoryLocalStorageService();
    final progressRepository = LocalProgressRepository(storage);
    await tester.pumpWidget(
      CivpathApp(
        providers: AppProviders(
          storage: storage,
          guideRepository: _DashboardGuideRepository(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Welcome to Civpath'), findsOneWidget);
    expect(find.text('0 of 8 topics complete'), findsOneWidget);
    expect(find.text('Continue where you left off'), findsOneWidget);
    expect(find.text('Understand the record you need'), findsOneWidget);
    expect(find.text('Recommended next step'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Identity & records'),
      240,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Identity & records'), findsOneWidget);
    expect(find.text('Civic rights'), findsOneWidget);

    await tester.tap(find.text('Start learning'));
    await tester.pumpAndSettle();
    expect(find.text('Understand the record you need'), findsOneWidget);

    final saved = await progressRepository.loadProgress();
    expect(saved.lastOpenedTopicId, 'records-understanding-a-record');
    expect(saved.activityDays, hasLength(1));
  });

  testWidgets('saved completion updates progress, resume, and recommendation', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(412, 892);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final storage = MemoryLocalStorageService();
    final progressRepository = LocalProgressRepository(storage);
    await progressRepository.saveProgress(
      UserProgress(
        completedTopicIds: const ['records-understanding-a-record'],
        lastOpenedTopicId: 'records-request-or-correction',
      ),
    );
    await tester.pumpWidget(
      CivpathApp(
        providers: AppProviders(
          storage: storage,
          guideRepository: _DashboardGuideRepository(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('1 of 8 topics complete'), findsOneWidget);
    expect(find.text('13%'), findsOneWidget);
    expect(find.text('Prepare a request or correction'), findsOneWidget);
    expect(find.text('Access public services fairly'), findsOneWidget);
  });

  testWidgets('empty guide content shows a calm first-run message', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: HomeScreen(
          guideRepository: _EmptyGuideRepository(),
          progressRepository: LocalProgressRepository(
            MemoryLocalStorageService(),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Your guide is ready when you are'), findsOneWidget);
    expect(
      find.textContaining('Learning topics are not available yet.'),
      findsOneWidget,
    );
  });
}

class _EmptyGuideRepository implements GuideRepository {
  @override
  Future<List<LearningPath>> getLearningPaths() async => const [];

  @override
  Future<List<TopicModule>> getModules({String? pathId}) async => const [];

  @override
  Future<List<QuizQuestion>> getQuestions(String moduleId) async => const [];

  @override
  Future<List<ReferenceCard>> getReferenceCards() async => const [];
}

class _DashboardGuideRepository implements GuideRepository {
  static final _paths = <LearningPath>[
    LearningPath(
      id: 'identity-civil-records',
      title: 'Identity & Civil Records',
      summary: 'Understand common identity and civil record services.',
      category: 'Identity',
      modules: [
        _module(
          'records-understanding-a-record',
          'identity-civil-records',
          'Understand the record you need',
        ),
        _module(
          'records-request-or-correction',
          'identity-civil-records',
          'Prepare a request or correction',
        ),
      ],
    ),
    LearningPath(
      id: 'civic-rights-duties',
      title: 'Civic Rights & Duties',
      summary: 'Learn about public services and participation.',
      category: 'Civic life',
      modules: [
        _module(
          'rights-accessing-services',
          'civic-rights-duties',
          'Access public services fairly',
        ),
        _module(
          'rights-participating-civically',
          'civic-rights-duties',
          'Participate in civic life',
        ),
      ],
    ),
    LearningPath(
      id: 'public-welfare-benefits',
      title: 'Public Welfare & Benefits',
      summary: 'Find official program information and application steps.',
      category: 'Benefits',
      modules: [
        _module(
          'benefits-find-and-check',
          'public-welfare-benefits',
          'Find a service and check fit',
        ),
        _module(
          'benefits-apply-and-follow',
          'public-welfare-benefits',
          'Apply and follow up safely',
        ),
      ],
    ),
    LearningPath(
      id: 'local-governance-grievances',
      title: 'Local Governance & Grievances',
      summary: 'Identify local responsibilities and grievance processes.',
      category: 'Local services',
      modules: [
        _module(
          'local-find-responsible-authority',
          'local-governance-grievances',
          'Find the responsible local authority',
        ),
        _module(
          'local-submit-follow-grievance',
          'local-governance-grievances',
          'Submit and follow a grievance',
        ),
      ],
    ),
  ];

  @override
  Future<List<LearningPath>> getLearningPaths() async => _paths;

  @override
  Future<List<TopicModule>> getModules({String? pathId}) async => _paths
      .where((path) => pathId == null || path.id == pathId)
      .expand((path) => path.modules)
      .toList();

  @override
  Future<List<QuizQuestion>> getQuestions(String moduleId) async => const [];

  @override
  Future<List<ReferenceCard>> getReferenceCards() async => const [];
}

TopicModule _module(String id, String pathId, String title) => TopicModule(
  id: id,
  pathId: pathId,
  title: title,
  summary: 'A short, practical introduction to $title.',
  estimatedMinutes: 5,
  learningObjectives: const [],
  sections: const [],
  requirements: const [],
  examples: const [],
  nextSteps: const [],
  quizQuestions: const [],
);

Future<void> _tapPathFilter(WidgetTester tester, String label) async {
  await tester.ensureVisible(find.text(label));
  await tester.pumpAndSettle();
  await tester.tap(find.text(label));
  await tester.pumpAndSettle();
}
