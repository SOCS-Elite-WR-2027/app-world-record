import 'package:material_ui/material_ui.dart';

/// TollMate brand & semantic color tokens.
/// Built around deep navy blue, crisp white, and highway-inspired accents.
abstract final class AppColors {
  // Brand navy palette
  static const Color navy900 = Color(0xFF0A192F);
  static const Color navy800 = Color(0xFF0F2544);
  static const Color navy700 = Color(0xFF16355F);
  static const Color navy600 = Color(0xFF1E4A84);
  static const Color navy500 = Color(0xFF2860A8);
  static const Color navy100 = Color(0xFFDDE8F6);
  static const Color navy50 = Color(0xFFEEF4FB);

  // Accent colors
  static const Color skyAccent = Color(0xFF3B82F6);
  static const Color tealAccent = Color(0xFF0EA5A4);
  static const Color amberAccent = Color(0xFFF59E0B);

  // Neutrals (Light)
  static const Color white = Color(0xFFFFFFFF);
  static const Color lightBackground = Color(0xFFF5F8FC);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceVariant = Color(0xFFEDF2F8);
  static const Color lightBorder = Color(0xFFD8E2EE);
  static const Color lightTextPrimary = Color(0xFF0A192F);
  static const Color lightTextSecondary = Color(0xFF4A5E78);

  // Neutrals (Dark)
  static const Color darkBackground = Color(0xFF07111F);
  static const Color darkSurface = Color(0xFF0F2038);
  static const Color darkSurfaceVariant = Color(0xFF162B49);
  static const Color darkBorder = Color(0xFF233B5E);
  static const Color darkTextPrimary = Color(0xFFF1F5FB);
  static const Color darkTextSecondary = Color(0xFF9AB0CC);

  // Semantic
  static const Color success = Color(0xFF16A34A);
  static const Color warning = Color(0xFFD97706);
  static const Color error = Color(0xFFDC2626);
  static const Color info = Color(0xFF2563EB);
}
