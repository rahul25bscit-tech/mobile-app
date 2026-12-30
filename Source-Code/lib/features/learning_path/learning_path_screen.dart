import 'package:material_ui/material_ui.dart';

import '../../app/navigation/app_routes.dart';
import '../../domain/models/learning_path.dart';
import '../../domain/models/user_progress.dart';
import '../../domain/repositories/guide_repository.dart';
import '../../domain/repositories/progress_repository.dart';

class LearningPathScreen extends StatefulWidget {
  const LearningPathScreen({
    super.key,
    required this.guideRepository,
    required this.progressRepository,
  });

  final GuideRepository guideRepository;
  final ProgressRepository progressRepository;

  @override
  State<LearningPathScreen> createState() => _LearningPathScreenState();
}

class _LearningPathScreenState extends State<LearningPathScreen> {
  late Future<_PathsData> _paths;
  _PathFilter _filter = _PathFilter.all;

  @override
  void initState() {
    super.initState();
    _paths = _loadPaths();
  }

  Future<_PathsData> _loadPaths() async {
    final results = await Future.wait<Object>([
      widget.guideRepository.getLearningPaths(),
      widget.progressRepository.loadProgress(),
    ]);
    return _PathsData(
      paths: results[0] as List<LearningPath>,
      progress: results[1] as UserProgress,
    );
  }

  Future<void> _openPath(LearningPath path, UserProgress progress) async {
    if (path.modules.isEmpty) return;
    final completed = progress.completedTopicIds.toSet();
    final topic =
        path.modules
            .where((module) => !completed.contains(module.id))
            .firstOrNull ??
        path.modules.first;
    try {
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
      if (mounted) setState(() => _paths = _loadPaths());
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('This learning track could not be opened.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<_PathsData>(
      future: _paths,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return _PathsMessage(
            title: 'Learning tracks are unavailable',
            message: 'Your saved progress is still on this device.',
            actionLabel: 'Retry',
            onAction: () => setState(() => _paths = _loadPaths()),
          );
        }
        if (!snapshot.hasData) {
          return const _PathsMessage(
            title: 'Loading learning tracks',
            message: 'Your offline guide is getting ready.',
          );
        }
        return _buildContent(context, snapshot.data!);
      },
    );
  }

  Widget _buildContent(BuildContext context, _PathsData data) {
    final filtered = data.paths.where(_filter.matches).toList(growable: false);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
          child: Text(
            'Choose a citizen service track',
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ),
        SizedBox(
          height: 48,
          child: SingleChildScrollView(
            key: const ValueKey('path-category-filters'),
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                for (final filter in _PathFilter.values)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: ChoiceChip(
                      label: Text(filter.label),
                      selected: _filter == filter,
                      onSelected: (_) => setState(() => _filter = filter),
                    ),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: filtered.isEmpty
              ? _PathsMessage(
                  title: 'No tracks in this category',
                  message: 'Choose another filter to see more learning tracks.',
                )
              : LayoutBuilder(
                  builder: (context, constraints) {
                    final columns = constraints.maxWidth >= 700 ? 2 : 1;
                    return GridView.builder(
                      key: const ValueKey('learning-path-grid'),
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                      itemCount: filtered.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: columns,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        mainAxisExtent: 350,
                      ),
                      itemBuilder: (context, index) {
                        final path = filtered[index];
                        return _LearningPathCard(
                          path: path,
                          progress: data.progress,
                          onOpen: () => _openPath(path, data.progress),
                        );
                      },
                    );
                  },
                ),
        ),
      ],
    );
  }
}

enum _PathFilter {
  all('All'),
  essential('Essential'),
  rights('Rights'),
  services('Services'),
  governance('Governance');

  const _PathFilter(this.label);

  final String label;

  bool matches(LearningPath path) => switch (this) {
    all => true,
    essential => path.id == 'identity-civil-records',
    rights => path.id == 'civic-rights-duties',
    services => path.id == 'public-welfare-benefits',
    governance => path.id == 'local-governance-grievances',
  };
}

class _LearningPathCard extends StatelessWidget {
  const _LearningPathCard({
    required this.path,
    required this.progress,
    required this.onOpen,
  });

  final LearningPath path;
  final UserProgress progress;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final completedIds = progress.completedTopicIds.toSet();
    final completedCount = path.modules
        .where((module) => completedIds.contains(module.id))
        .length;
    final moduleCount = path.modules.length;
    final progressValue = moduleCount == 0 ? 0.0 : completedCount / moduleCount;
    final duration = path.modules.fold<int>(
      0,
      (total, module) => total + module.estimatedMinutes,
    );

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              path.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.titleLarge,
            ),
            const SizedBox(height: 6),
            Text(
              path.summary,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 6,
              runSpacing: 4,
              children: [
                _TrackBadge(icon: Icons.signal_cellular_alt, label: 'Beginner'),
                _TrackBadge(icon: Icons.schedule, label: '$duration min'),
                _TrackBadge(
                  icon: Icons.menu_book_outlined,
                  label:
                      '$moduleCount ${moduleCount == 1 ? 'topic' : 'topics'}',
                ),
              ],
            ),
            const Spacer(),
            Row(
              children: [
                Expanded(
                  child: Text('$completedCount of $moduleCount complete'),
                ),
                Text('${(progressValue * 100).round()}%'),
              ],
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: progressValue,
                minHeight: 8,
                semanticsLabel: '${path.title} progress',
                semanticsValue: '${(progressValue * 100).round()}%',
              ),
            ),
            const SizedBox(height: 10),
            Align(
              alignment: Alignment.centerRight,
              child: FilledButton.tonalIcon(
                onPressed: moduleCount == 0 ? null : onOpen,
                icon: const Icon(Icons.arrow_forward),
                label: const Text('Open track'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TrackBadge extends StatelessWidget {
  const _TrackBadge({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(icon, size: 16),
      label: Text(label),
      visualDensity: VisualDensity.compact,
      padding: EdgeInsets.zero,
      side: BorderSide.none,
      backgroundColor: Theme.of(context).colorScheme.surfaceContainerHigh,
    );
  }
}

class _PathsMessage extends StatelessWidget {
  const _PathsMessage({
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
  });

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
            Text(title, style: theme.textTheme.titleLarge),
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

class _PathsData {
  const _PathsData({required this.paths, required this.progress});

  final List<LearningPath> paths;
  final UserProgress progress;
}
