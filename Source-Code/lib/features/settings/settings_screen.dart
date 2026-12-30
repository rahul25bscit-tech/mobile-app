import 'package:material_ui/material_ui.dart';

import '../../core/widgets/section_card.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({
    super.key,
    this.initialThemeMode = ThemeMode.system,
    this.onThemeModeChanged,
  });

  final ThemeMode initialThemeMode;
  final ValueChanged<ThemeMode>? onThemeModeChanged;

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late ThemeMode _themeMode = widget.initialThemeMode;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SectionCard(
            title: 'Appearance',
            child: DropdownButtonFormField<ThemeMode>(
              key: const ValueKey('theme-mode-picker'),
              initialValue: _themeMode,
              decoration: const InputDecoration(labelText: 'Theme'),
              items: const [
                DropdownMenuItem(
                  value: ThemeMode.system,
                  child: Text('System default'),
                ),
                DropdownMenuItem(value: ThemeMode.light, child: Text('Light')),
                DropdownMenuItem(value: ThemeMode.dark, child: Text('Dark')),
              ],
              onChanged: (value) {
                if (value == null) return;
                setState(() => _themeMode = value);
                widget.onThemeModeChanged?.call(value);
              },
            ),
          ),
          const SectionCard(
            title: 'Offline access',
            child: Text(
              'Your guide is designed to be available without a network connection.',
            ),
          ),
        ],
      ),
    );
  }
}
