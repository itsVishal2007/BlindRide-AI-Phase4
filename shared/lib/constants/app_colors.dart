import 'package:flutter/material.dart';

/// Centralised colour palette for all three BlindRide AI applications
/// (user_app, driver_app, admin_panel). Keeping colours in one place
/// guarantees visual consistency across the whole product suite.
class AppColors {
  AppColors._();

  // Brand
  static const Color primary = Color(0xFF1B5E20); // Deep green - trust / go
  static const Color primaryLight = Color(0xFF4C8C4A);
  static const Color primaryDark = Color(0xFF003300);

  static const Color secondary = Color(0xFFFF8F00); // Amber - ride / action
  static const Color secondaryLight = Color(0xFFFFC046);
  static const Color secondaryDark = Color(0xFFC56000);

  // Semantic
  static const Color success = Color(0xFF2E7D32);
  static const Color warning = Color(0xFFF9A825);
  static const Color error = Color(0xFFC62828);
  static const Color info = Color(0xFF0277BD);

  // Neutrals
  static const Color background = Color(0xFFF7F8FA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceDark = Color(0xFF121212);
  static const Color backgroundDark = Color(0xFF0B0B0B);

  static const Color textPrimary = Color(0xFF1A1C19);
  static const Color textSecondary = Color(0xFF49454E);
  static const Color textOnPrimary = Color(0xFFFFFFFF);

  static const Color divider = Color(0xFFE0E2E1);

  // Role accents (used by admin_panel dashboards / badges)
  static const Color roleUser = Color(0xFF1B5E20);
  static const Color roleDriver = Color(0xFFFF8F00);
  static const Color roleAdmin = Color(0xFF6A1B9A);
}
