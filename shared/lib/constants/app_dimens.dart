/// Centralised spacing, radius, and breakpoint constants shared across
/// user_app, driver_app and admin_panel so every screen uses the same
/// visual rhythm.
class AppDimens {
  AppDimens._();

  // Spacing scale (4pt grid)
  static const double space4 = 4;
  static const double space8 = 8;
  static const double space12 = 12;
  static const double space16 = 16;
  static const double space20 = 20;
  static const double space24 = 24;
  static const double space32 = 32;
  static const double space40 = 40;
  static const double space48 = 48;
  static const double space64 = 64;

  // Radius
  static const double radiusSmall = 8;
  static const double radiusMedium = 14;
  static const double radiusLarge = 20;
  static const double radiusPill = 100;

  // Elevation
  static const double elevationLow = 1;
  static const double elevationMedium = 3;
  static const double elevationHigh = 6;

  // Icon sizes
  static const double iconSmall = 18;
  static const double iconMedium = 24;
  static const double iconLarge = 32;

  // Responsive breakpoints (used mainly by admin_panel web layout)
  static const double breakpointMobile = 600;
  static const double breakpointTablet = 1024;
  static const double breakpointDesktop = 1440;

  // Common component sizes
  static const double buttonHeight = 52;
  static const double textFieldHeight = 56;
  static const double appBarHeight = 64;
}
