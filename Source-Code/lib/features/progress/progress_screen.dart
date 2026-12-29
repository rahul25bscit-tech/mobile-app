import 'package:material_ui/material_ui.dart';

import '../../core/widgets/empty_state.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Your progress')),
      body: const EmptyState(
        title: 'Your learning progress will appear here',
        message: 'Complete topics and knowledge checks to build your learning history.',
      ),
    );
  }
}
