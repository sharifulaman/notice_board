import 'package:flutter/material.dart';

import 'app_text.dart';

import 'app_colors.dart';
import 'app_spacing.dart';
import 'notice_colors.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get light =>
      _build(Brightness.light, NoticeColors.light, AppColors.surface);

  static ThemeData get dark =>
      _build(Brightness.dark, NoticeColors.dark, AppColors.darkSurface);

  static ThemeData _build(Brightness b, NoticeColors c, Color bg) {
    final base = ThemeData(
      brightness: b,
      useMaterial3: true,
      scaffoldBackgroundColor: bg,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: b,
      ).copyWith(primary: c.accent, surface: bg),
      extensions: [c],
    );
    return base.copyWith(
      textTheme: base.textTheme.copyWith(
        labelLarge: AppText.style(
          fontSize: 14,
          height: 20 / 14,
          fontWeight: FontWeight.w600,
        ),
        headlineSmall: AppText.style(
          fontSize: 24,
          height: 30 / 24,
          fontWeight: FontWeight.w700,
          color: c.title,
        ),
        titleMedium: AppText.style(
          fontSize: 16,
          height: 22 / 16,
          fontWeight: FontWeight.w700,
          color: c.title,
        ),
        bodyMedium: AppText.style(
          fontSize: 15,
          height: 24 / 15,
          fontWeight: FontWeight.w400,
          color: c.title,
        ),
        labelSmall: AppText.style(
          fontSize: 12,
          height: 16 / 12,
          fontWeight: FontWeight.w400,
          color: c.readTitle,
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: c.snackBackground,
        contentTextStyle: AppText.style(
          fontSize: 14,
          height: 20 / 14,
          fontWeight: FontWeight.w500,
          color: c.snackText,
        ),
        actionTextColor: c.snackAction,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.snackRadius),
        ),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(color: c.accent),
    );
  }
}
