enum AppThemeMode { system, light, dark }

class AppPreferences {
  const AppPreferences({this.themeMode = AppThemeMode.system});

  final AppThemeMode themeMode;

  factory AppPreferences.fromJson(Map<String, Object?> json) => AppPreferences(
    themeMode: AppThemeMode.values.firstWhere(
      (value) => value.name == json['themeMode'],
      orElse: () => AppThemeMode.system,
    ),
  );

  Map<String, Object?> toJson() => {'themeMode': themeMode.name};
}
