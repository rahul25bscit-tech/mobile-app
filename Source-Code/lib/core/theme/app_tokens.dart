import 'package:material_ui/material_ui.dart';

abstract final class AppTokens {
  static const Color civicBlue = Color(0xFF155E75);
  static const Color civicTeal = Color(0xFF387568);
  static const Color civicGold = Color(0xFF8A5B16);

  // Consistent spacing scale for page gutters, cards, and control groups.
  static const double space1 = 4;
  static const double space2 = 8;
  static const double space3 = 12;
  static const double space4 = 16;
  static const double space6 = 24;
  static const double space8 = 32;

  // Shared corner radii keep the interface soft without rounding every edge.
  static const double radiusSmall = 8;
  static const double radiusMedium = 12;
  static const double radiusLarge = 20;
  static const double radiusExtraLarge = 28;
  static const double radiusPill = 999;

  static const double controlHeight = 48;
  static const double cardRadius = radiusLarge;
}
