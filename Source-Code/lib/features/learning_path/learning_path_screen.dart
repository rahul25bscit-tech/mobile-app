import 'package:material_ui/material_ui.dart';

import '../../app/navigation/app_routes.dart';
import '../../core/widgets/section_card.dart';

class LearningPathScreen extends StatelessWidget {
  const LearningPathScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Learning path')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Build your understanding one topic at a time.',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 12),
          SectionCard(
            title: '01 · Getting started',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Prepare before using a citizen service.'),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: () =>
                      Navigator.of(context).pushNamed(AppRoutes.topicDetail),
                  child: const Text('View topic'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
