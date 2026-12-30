import 'package:material_ui/material_ui.dart';

import '../../app/navigation/app_routes.dart';
import '../../core/widgets/section_card.dart';
import '../../domain/models/learning_path.dart';
import '../../domain/models/topic_module.dart';
import '../../domain/models/user_progress.dart';
import '../../domain/repositories/guide_repository.dart';
import '../../domain/repositories/progress_repository.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.guideRepository,
    required this.progressRepository,
  });

  final GuideRepository guideRepository;
  final ProgressRepository progressRepository;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<_DashboardData> _dashboard;

  @override
  void initState() {
    super.initState();
    _dashboard = _loadDashboard();
  }

  Future<_DashboardData> _loadDashboard() async {
    final results = await Future.wait<Object>([
      widget.guideRepository.getLearningPaths(),
      widget.progressRepository.loadProgress(),
    ]);
    final paths = results[0] as List<LearningPath>;
    final progress = results[1] as UserProgress;
    return _DashboardData(paths: paths, progress: progress);
  }

  Future<void> _openTopic(TopicModule topic) async {
    try {
      final progress = await widget.progressRepository.loadProgress();
      await widget.progressRepository.saveProgress(
        progress
            .copyWith(lastOpenedTopicId: topic.id)
            .recordActivity(DateTime.now()),
      );
      if (!mounted) return;
      await Navigator.of(context).pushNamed(
        AppRoutes.topicDetail,
        arguments: TopicRouteArgs(
          topicId: topic.id,
          title: topic.title,
          summary: topic.summary,
        ),
      );
      if (mounted) setState(() => _dashboard = _loadDashboard());
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('This topic could not be opened. Try again.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<_DashboardData>(
      future: _dashboard,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return _DashboardMessage(
            icon: Icons.wifi_off_outlined,
            title: 'Your guide is unavailable right now',
            message: 'Try opening the Learn tab again. Your saved progress stays on this device.',
            actionLabel: 'Retry',
            onAction: () => setState(() => _dashboard = _loadDashboard()),
          );
        }
        if (!snapshot.hasData) {
          return const _DashboardMessage(
            icon: Icons.menu_book_outlined,
            title: 'Loading your guide',
            message: 'Your offline learning topics are getting ready.',
          );
        }
        return _buildDashboard(context, snapshot.data!);
      },
    );
  }

  Widget _buildDashboard(BuildContext context, _DashboardData data) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final completedCount = data.completedCount;
    final totalCount = data.modules.length;
    final progressValue = totalCount == 0 ? 0.0 : completedCount / totalCount;
    final isFirstRun =
        data.progress.lastOpenedTopicId == null &&
        data.progress.completedTopicIds.isEmpty;

    if (totalCount == 0) {
      return _DashboardMessage(
        icon: Icons.menu_book_outlined,
        title: 'Your guide is ready when you are',
        message: 'Learning topics are not available yet. Your locally saved progress will appear here when they are added.',
      );
    }
    final resumeTopic = data.resumeTopic!;
    final recommendedTopic = data.recommendedTopic;

    return ListView(
      key: const ValueKey('learn-content'),
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      children: [
        Card(
          color: colors.primaryContainer,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isFirstRun ? 'Welcome to Civpath' : 'Welcome back',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          color: colors.onPrimaryContainer,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'A clear place to learn how citizen services work.',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colors.onPrimaryContainer,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Icon(
                  Icons.account_balance_outlined,
                  size: 34,
                  color: colors.onPrimaryContainer,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        SectionCard(
          title: 'Your learning progress',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      '$completedCount of $totalCount topics complete',
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text('${(progressValue * 100).round()}%'),
                ],
              ),
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  key: const ValueKey('learning-progress-indicator'),
                  value: progressValue,
                  minHeight: 10,
                  semanticsLabel: 'Overall learning progress',
                  semanticsValue: '${(progressValue * 100).round()}%',
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 4),
        SectionCard(
          title: 'Continue where you left off',
          child: _TopicAction(
            topic: resumeTopic,
            description: isFirstRun
                ? 'Start with a short guide to the records you may need.'
                : resumeTopic.summary,
            actionLabel: isFirstRun ? 'Start learning' : 'Continue learning',
            onPressed: () => _openTopic(resumeTopic),
            key: const ValueKey('continue-topic-card'),
          ),
        ),
        const SizedBox(height: 4),
        SectionCard(
          title: 'Recommended next step',
          child: recommendedTopic == null
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'You have completed every topic in this guide. Revisit a topic or check your understanding with a quiz.',
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: () =>
                          Navigator.of(context)
                              .pushNamed(AppRoutes.knowledgeCheck),
                      icon: const Icon(Icons.quiz_outlined),
                      label: const Text('Open a knowledge check'),
                    ),
                  ],
                )
              : _TopicAction(
                  topic: recommendedTopic,
                  description: recommendedTopic.summary,
                  actionLabel: 'View next step',
                  onPressed: () => _openTopic(recommendedTopic),
                  key: const ValueKey('recommended-topic-card'),
                ),
        ),
        const SizedBox(height: 16),
        Text(
          'Popular citizen service topics',
          style: theme.textTheme.titleMedium,
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final topic in data.popularTopics)
              ActionChip(
                avatar: const Icon(Icons.arrow_outward, size: 16),
                label: Text(topic.label),
                onPressed: () => _openTopic(topic.module),
              ),
          ],
        ),
      ],
    );
  }
}

class _TopicAction extends StatelessWidget {
  const _TopicAction({
    super.key,
    required this.topic,
    required this.description,
    required this.actionLabel,
    required this.onPressed,
  });

  final TopicModule topic;
  final String description;
  final String actionLabel;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(topic.title, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 4),
        Text(description),
        const SizedBox(height: 12),
        FilledButton.icon(
          onPressed: onPressed,
          icon: const Icon(Icons.arrow_forward),
          label: Text(actionLabel),
        ),
      ],
    );
  }
}

class _DashboardMessage extends StatelessWidget {
  const _DashboardMessage({
    required this.icon,
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 40, color: theme.colorScheme.primary),
            const SizedBox(height: 12),
            Text(
              title,
              style: theme.textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(message, textAlign: TextAlign.center),
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: 16),
              FilledButton(onPressed: onAction, child: Text(actionLabel!)),
            ],
          ],
        ),
      ),
    );
  }
}

class _PopularTopic {
  const _PopularTopic(this.label, this.pathId);

  final String label;
  final String pathId;
}

class _DashboardData {
  _DashboardData({required this.paths, required this.progress})
    : modules = List.unmodifiable(paths.expand((path) => path.modules)) {
    final completedIds = progress.completedTopicIds.toSet();
    final unfinished = modules
        .where((module) => !completedIds.contains(module.id))
        .toList(growable: false);
    completedCount = modules.length - unfinished.length;
    resumeTopic =
        modules
            .where((module) => module.id == progress.lastOpenedTopicId)
            .firstOrNull ??
        unfinished.firstOrNull ??
        modules.firstOrNull;
    recommendedTopic = unfinished
        .where((module) => module.id != resumeTopic?.id)
        .firstOrNull;
    popularTopics = [
      for (final item in const [
        _PopularTopic('Identity & records', 'identity-civil-records'),
        _PopularTopic('Civic rights', 'civic-rights-duties'),
        _PopularTopic('Benefits', 'public-welfare-benefits'),
        _PopularTopic('Local services', 'local-governance-grievances'),
      ])
        if (paths.any(
          (path) => path.id == item.pathId && path.modules.isNotEmpty,
        ))
          (
            label: item.label,
            module: paths
                .firstWhere((path) => path.id == item.pathId)
                .modules
                .first,
          ),
    ];
  }

  final List<LearningPath> paths;
  final List<TopicModule> modules;
  final UserProgress progress;
  late final int completedCount;
  late final TopicModule? resumeTopic;
  late final TopicModule? recommendedTopic;
  late final List<({String label, TopicModule module})> popularTopics;
}
