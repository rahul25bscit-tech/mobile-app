import 'package:material_ui/material_ui.dart';

import '../../features/knowledge_check/knowledge_check_screen.dart';
import '../../features/learning_path/topic_detail_screen.dart';
import '../../features/settings/settings_screen.dart';

class SettingsRouteArgs {
  const SettingsRouteArgs({
    required this.themeMode,
    required this.onThemeModeChanged,
  });

  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onThemeModeChanged;
}

abstract final class AppRoutes {
  static const topicDetail = '/topic';
  static const knowledgeCheck = '/knowledge-check';
  static const settings = '/settings';

  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case topicDetail:
        return MaterialPageRoute<void>(
          builder: (_) => const TopicDetailScreen(),
          settings: settings,
        );
      case knowledgeCheck:
        return MaterialPageRoute<void>(
          builder: (_) => const KnowledgeCheckScreen(),
          settings: settings,
        );
      case AppRoutes.settings:
        final args = settings.arguments as SettingsRouteArgs?;
        return MaterialPageRoute<void>(
          builder: (_) => SettingsScreen(
            initialThemeMode: args?.themeMode ?? ThemeMode.system,
            onThemeModeChanged: args?.onThemeModeChanged,
          ),
          settings: settings,
        );
    }
    return null;
  }
}
