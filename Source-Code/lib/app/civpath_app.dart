import 'package:material_ui/material_ui.dart';

import '../core/theme/app_theme.dart';
import '../domain/models/app_preferences.dart';
import '../features/settings/settings_controller.dart';
import 'app_providers.dart';
import 'navigation/app_routes.dart';
import 'navigation/app_shell.dart';

class CivpathApp extends StatefulWidget {
  const CivpathApp({super.key, this.providers});

  final AppProviders? providers;

  @override
  State<CivpathApp> createState() => _CivpathAppState();
}

class _CivpathAppState extends State<CivpathApp> {
  ThemeMode _themeMode = ThemeMode.system;
  late final AppProviders _providers;
  late final SettingsController _settingsController;

  @override
  void initState() {
    super.initState();
    _providers = widget.providers ?? AppProviders();
    _settingsController = SettingsController(_providers.progressRepository)
      ..addListener(_syncThemeMode);
    _settingsController.load();
  }

  void _syncThemeMode() {
    final mode = switch (_settingsController.preferences.themeMode) {
      AppThemeMode.system => ThemeMode.system,
      AppThemeMode.light => ThemeMode.light,
      AppThemeMode.dark => ThemeMode.dark,
    };
    if (mode != _themeMode && mounted) {
      setState(() => _themeMode = mode);
    }
  }

  void _setThemeMode(ThemeMode value) {
    final mode = switch (value) {
      ThemeMode.system => AppThemeMode.system,
      ThemeMode.light => AppThemeMode.light,
      ThemeMode.dark => AppThemeMode.dark,
    };
    _settingsController.setThemeMode(mode);
  }

  @override
  void dispose() {
    _settingsController
      ..removeListener(_syncThemeMode)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Civpath',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      onGenerateRoute: AppRoutes.onGenerateRoute,
      home: AppShell(
        providers: _providers,
        themeMode: _themeMode,
        onThemeModeChanged: _setThemeMode,
      ),
    );
  }
}
