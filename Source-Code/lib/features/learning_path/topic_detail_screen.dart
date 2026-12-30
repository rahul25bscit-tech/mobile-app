import 'package:material_ui/material_ui.dart';

import '../../core/widgets/section_card.dart';

class TopicDetailScreen extends StatelessWidget {
  const TopicDetailScreen({
    super.key,
    this.title = 'Getting started',
    this.summary = 'Start by identifying the service you need and checking its current instructions.',
  });

  final String title;
  final String summary;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(summary),
          const SizedBox(height: 16),
          const SectionCard(
            title: 'Before you begin',
            child: Text('Confirm the requirements with the official service.'),
          ),
          const SectionCard(
            title: 'Next steps',
            child: Text(
              'Gather the required information, then follow the service guidance.',
            ),
          ),
        ],
      ),
    );
  }
}
