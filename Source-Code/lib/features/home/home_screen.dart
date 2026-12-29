import 'package:material_ui/material_ui.dart';

import '../../app/navigation/app_routes.dart';
import '../../core/widgets/section_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Civpath')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'Your guide to citizen services',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Text(
            'Learn the steps, prepare with confidence, and keep useful details close.',
          ),
          const SizedBox(height: 20),
          SectionCard(
            title: 'Continue learning',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Getting started'),
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: () =>
                      Navigator.of(context).pushNamed(AppRoutes.topicDetail),
                  child: const Text('Open topic'),
                ),
              ],
            ),
          ),
          SectionCard(
            title: 'Knowledge check',
            child: Row(
              children: [
                const Expanded(
                  child: Text('Review key ideas with a quick check.'),
                ),
                IconButton(
                  tooltip: 'Start knowledge check',
                  onPressed: () =>
                      Navigator.of(context).pushNamed(AppRoutes.knowledgeCheck),
                  icon: const Icon(Icons.arrow_forward),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
