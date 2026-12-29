import 'package:material_ui/material_ui.dart';

import '../../core/widgets/section_card.dart';

class ReferenceScreen extends StatelessWidget {
  const ReferenceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Quick reference')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          SectionCard(
            title: 'Check official information',
            child: Text(
              'Confirm current requirements with the responsible service.',
            ),
          ),
        ],
      ),
    );
  }
}
