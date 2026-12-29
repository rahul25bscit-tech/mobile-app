import 'package:material_ui/material_ui.dart';

import '../core/theme/app_theme.dart';
import 'navigation/app_shell.dart';
import 'navigation/app_routes.dart';

class CivpathApp extends StatefulWidget {
  const CivpathApp({super.key});

  @override
  State<CivpathApp> createState() => _CivpathAppState();
}

class _CivpathAppState extends State<CivpathApp> {
  ThemeMode _themeMode = ThemeMode.system;

  void _setThemeMode(ThemeMode value) => setState(() => _themeMode = value);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Civpath',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      onGenerateRoute: AppRoutes.onGenerateRoute,
      home: AppShell(onThemeModeChanged: _setThemeMode),
    );
  }
}
