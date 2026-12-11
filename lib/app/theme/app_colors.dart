import 'dart:ui';

/// Single source of palette values. Widgets never use these directly;
/// they read semantic colours from NoticeColors.
class AppColors {
  AppColors._();
  static const primary = Color(0xFF0891B2);
  static const primaryText = Color(0xFF0E7490);
  static const tint = Color(0xFFE6F6FA);
  static const ink = Color(0xFF0F2530);
  static const danger = Color(0xFFE5484D);
  static const dangerTint = Color(0xFFFBE3E4);
  static const surface = Color(0xFFFFFFFF);
  static const border = Color(0xFFD6DEE3);
  static const mutedText = Color(0xFF5B6B73);
  static const skeleton = Color(0xFFE3E9ED);
  static const snackAction = Color(0xFFFFB4B7);

  static const darkSurface = Color(0xFF0B1A22);
  static const darkCard = Color(0xFF13293A);
  static const darkPrimary = Color(0xFF22B8D6);
  static const darkText = Color(0xFFE6F6FA);
  static const darkMutedText = Color(0xFF9FB3BD);
  static const darkDanger = Color(0xFFFF8A8F);
  static const darkSnack = Color(0xFF1C3A4A);
  static const darkBorder = Color(0xFF254557);
  static const darkSkeleton = Color(0xFF1C3A4A);
}
