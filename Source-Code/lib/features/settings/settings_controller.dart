import 'package:flutter/foundation.dart';

import '../../domain/models/app_preferences.dart';
import '../../domain/repositories/progress_repository.dart';

class SettingsController extends ChangeNotifier {
  SettingsController(this._progressRepository);

  final ProgressRepository _progressRepository;
  AppPreferences preferences = const AppPreferences();

  Future<void> load() async {
    preferences = await _progressRepository.loadPreferences();
    notifyListeners();
  }

  Future<void> setThemeMode(AppThemeMode themeMode) async {
    preferences = AppPreferences(themeMode: themeMode);
    await _progressRepository.savePreferences(preferences);
    notifyListeners();
  }
}
