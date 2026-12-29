import 'package:material_ui/material_ui.dart';

import '../../core/widgets/section_card.dart';

class TopicDetailScreen extends StatelessWidget {
  const TopicDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Getting started')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Text(
            'Start by identifying the service you need and checking its current instructions.',
          ),
          SizedBox(height: 16),
          SectionCard(
            title: 'Before you begin',
            child: Text('Confirm the requirements with the official service.'),
          ),
          SectionCard(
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
