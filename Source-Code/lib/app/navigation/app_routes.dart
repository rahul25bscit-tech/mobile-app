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

class TopicRouteArgs {
  const TopicRouteArgs({
    required this.topicId,
    required this.title,
    required this.summary,
  });

  final String topicId;
  final String title;
  final String summary;
}

abstract final class AppRoutes {
  static const topicDetail = '/topic';
  static const knowledgeCheck = '/knowledge-check';
  static const settings = '/settings';

  static PageRouteBuilder<void> _route(
    WidgetBuilder builder,
    RouteSettings settings,
  ) => PageRouteBuilder<void>(
    settings: settings,
    transitionDuration: const Duration(milliseconds: 240),
    reverseTransitionDuration: const Duration(milliseconds: 180),
    pageBuilder: (context, animation, secondaryAnimation) => builder(context),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
        reverseCurve: Curves.easeInCubic,
      );
      return FadeTransition(
        opacity: curved,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0.035, 0),
            end: Offset.zero,
          ).animate(curved),
          child: child,
        ),
      );
    },
  );

  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case topicDetail:
        final args = settings.arguments as TopicRouteArgs?;
        return _route(
          (_) => TopicDetailScreen(
            title: args?.title ?? 'Getting started',
            summary: args?.summary ?? 'Start by identifying the service you need and checking its current instructions.',
          ),
          settings,
        );
      case knowledgeCheck:
        return _route((_) => const KnowledgeCheckScreen(), settings);
      case AppRoutes.settings:
        final args = settings.arguments as SettingsRouteArgs?;
        return _route(
          (_) => SettingsScreen(
            initialThemeMode: args?.themeMode ?? ThemeMode.system,
            onThemeModeChanged: args?.onThemeModeChanged,
          ),
          settings,
        );
    }
    return null;
  }
}
