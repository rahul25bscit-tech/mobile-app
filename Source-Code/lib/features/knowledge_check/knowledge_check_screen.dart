import 'package:material_ui/material_ui.dart';

import '../../core/widgets/empty_state.dart';

class KnowledgeCheckScreen extends StatelessWidget {
  const KnowledgeCheckScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Knowledge check')),
      body: const EmptyState(
        title: 'Quiz questions are coming soon',
        message: 'You can review the learning topics while this section is being prepared.',
      ),
    );
  }
}
