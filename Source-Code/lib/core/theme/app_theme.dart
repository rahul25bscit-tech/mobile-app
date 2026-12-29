import 'package:material_ui/material_ui.dart';

import 'app_tokens.dart';

abstract final class AppTheme {
  static final ColorScheme lightColorScheme = _lightScheme;
  static final ColorScheme darkColorScheme = _darkScheme;

  static final ColorScheme _lightScheme =
      ColorScheme.fromSeed(
        seedColor: AppTokens.civicBlue,
        brightness: Brightness.light,
      ).copyWith(
        primary: const Color(0xFF14566C),
        onPrimary: const Color(0xFFFFFFFF),
        primaryContainer: const Color(0xFFC8EAF2),
        onPrimaryContainer: const Color(0xFF073746),
        secondary: AppTokens.civicTeal,
        onSecondary: const Color(0xFFFFFFFF),
        secondaryContainer: const Color(0xFFD2EDE4),
        onSecondaryContainer: const Color(0xFF173D32),
        tertiary: AppTokens.civicGold,
        surface: const Color(0xFFF7F9FC),
        onSurface: const Color(0xFF18232D),
        surfaceContainerLowest: const Color(0xFFFFFFFF),
        surfaceContainerLow: const Color(0xFFF1F5F8),
        surfaceContainer: const Color(0xFFEBF0F4),
        surfaceContainerHigh: const Color(0xFFE4EBF0),
        surfaceContainerHighest: const Color(0xFFDCE5EB),
        outline: const Color(0xFF687984),
        error: const Color(0xFFB3261E),
      );

  static final ColorScheme _darkScheme =
      ColorScheme.fromSeed(
        seedColor: AppTokens.civicBlue,
        brightness: Brightness.dark,
      ).copyWith(
        primary: const Color(0xFF88D0E2),
        onPrimary: const Color(0xFF003642),
        primaryContainer: const Color(0xFF074D5E),
        onPrimaryContainer: const Color(0xFFC8EAF2),
        secondary: const Color(0xFFA9D4C4),
        onSecondary: const Color(0xFF17382E),
        secondaryContainer: const Color(0xFF285447),
        onSecondaryContainer: const Color(0xFFD2EDE4),
        tertiary: const Color(0xFFE8BE78),
        surface: const Color(0xFF101820),
        onSurface: const Color(0xFFE4EBF0),
        surfaceContainerLowest: const Color(0xFF0B1117),
        surfaceContainerLow: const Color(0xFF151F28),
        surfaceContainer: const Color(0xFF1B2630),
        surfaceContainerHigh: const Color(0xFF25323D),
        surfaceContainerHighest: const Color(0xFF303E49),
        outline: const Color(0xFF8C9AA4),
        error: const Color(0xFFFFB4AB),
      );

  static final ThemeData light = _build(_lightScheme);
  static final ThemeData dark = _build(_darkScheme);

  static const TextTheme _textTheme = TextTheme(
    displayLarge: TextStyle(
      fontSize: 48,
      height: 1.12,
      fontWeight: FontWeight.w700,
      letterSpacing: -1.2,
    ),
    displayMedium: TextStyle(
      fontSize: 40,
      height: 1.15,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.8,
    ),
    displaySmall: TextStyle(
      fontSize: 34,
      height: 1.2,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.5,
    ),
    headlineLarge: TextStyle(
      fontSize: 32,
      height: 1.2,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.4,
    ),
    headlineMedium: TextStyle(
      fontSize: 28,
      height: 1.25,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.2,
    ),
    headlineSmall: TextStyle(
      fontSize: 24,
      height: 1.3,
      fontWeight: FontWeight.w700,
    ),
    titleLarge: TextStyle(
      fontSize: 22,
      height: 1.3,
      fontWeight: FontWeight.w600,
    ),
    titleMedium: TextStyle(
      fontSize: 16,
      height: 1.4,
      fontWeight: FontWeight.w600,
    ),
    titleSmall: TextStyle(
      fontSize: 14,
      height: 1.4,
      fontWeight: FontWeight.w600,
    ),
    bodyLarge: TextStyle(
      fontSize: 16,
      height: 1.55,
      fontWeight: FontWeight.w400,
    ),
    bodyMedium: TextStyle(
      fontSize: 14,
      height: 1.5,
      fontWeight: FontWeight.w400,
    ),
    bodySmall: TextStyle(
      fontSize: 12,
      height: 1.45,
      fontWeight: FontWeight.w400,
    ),
    labelLarge: TextStyle(
      fontSize: 14,
      height: 1.3,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.1,
    ),
    labelMedium: TextStyle(
      fontSize: 12,
      height: 1.3,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.2,
    ),
    labelSmall: TextStyle(
      fontSize: 11,
      height: 1.3,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.3,
    ),
  );

  static ThemeData _build(ColorScheme scheme) {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppTokens.cardRadius),
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: scheme.surface,
      textTheme: _textTheme.apply(
        bodyColor: scheme.onSurface,
        displayColor: scheme.onSurface,
      ),
      cardTheme: CardThemeData(
        color: scheme.surfaceContainerHighest,
        elevation: 0,
        margin: const EdgeInsets.symmetric(vertical: AppTokens.space2),
        shape: shape,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        surfaceTintColor: scheme.surface,
        centerTitle: false,
        titleTextStyle: _textTheme.titleLarge?.copyWith(
          color: scheme.onSurface,
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: scheme.surfaceContainerLow,
        indicatorColor: scheme.secondaryContainer,
        labelTextStyle: WidgetStatePropertyAll(
          _textTheme.labelMedium!.copyWith(color: scheme.onSurface),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(0, AppTokens.controlHeight),
          padding: const EdgeInsets.symmetric(horizontal: AppTokens.space6),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppTokens.radiusMedium),
          ),
          textStyle: _textTheme.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(0, AppTokens.controlHeight),
          padding: const EdgeInsets.symmetric(horizontal: AppTokens.space6),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppTokens.radiusMedium),
          ),
          side: BorderSide(color: scheme.outline),
          textStyle: _textTheme.labelLarge,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: const Size(0, AppTokens.controlHeight),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppTokens.radiusMedium),
          ),
          textStyle: _textTheme.labelLarge,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: scheme.surfaceContainerLow,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppTokens.radiusMedium),
        ),
      ),
    );
  }
}
