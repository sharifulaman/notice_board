import 'package:flutter/material.dart';

import 'app_colors.dart';

@immutable
class NoticeColors extends ThemeExtension<NoticeColors> {
  const NoticeColors({
    required this.accent,
    required this.accentText,
    required this.onAccent,
    required this.tint,
    required this.cardBackground,
    required this.title,
    required this.readTitle,
    required this.border,
    required this.skeleton,
    required this.danger,
    required this.dangerTint,
    required this.snackBackground,
    required this.snackText,
    required this.snackAction,
  });

  final Color accent, accentText, onAccent, tint, cardBackground;
  final Color title, readTitle, border, skeleton, danger, dangerTint;
  final Color snackBackground, snackText, snackAction;

  static const light = NoticeColors(
    accent: AppColors.primary,
    accentText: AppColors.primaryText,
    onAccent: Colors.white,
    tint: AppColors.tint,
    cardBackground: AppColors.surface,
    title: AppColors.ink,
    readTitle: AppColors.mutedText,
    border: AppColors.border,
    skeleton: AppColors.skeleton,
    danger: AppColors.danger,
    dangerTint: AppColors.dangerTint,
    snackBackground: AppColors.ink,
    snackText: Colors.white,
    snackAction: AppColors.snackAction,
  );

  static const dark = NoticeColors(
    accent: AppColors.darkPrimary,
    accentText: AppColors.darkPrimary,
    onAccent: AppColors.darkSurface,
    tint: AppColors.darkSnack,
    cardBackground: AppColors.darkCard,
    title: AppColors.darkText,
    readTitle: AppColors.darkMutedText,
    border: AppColors.darkBorder,
    skeleton: AppColors.darkSkeleton,
    danger: AppColors.darkDanger,
    dangerTint: AppColors.darkSnack,
    snackBackground: AppColors.darkSnack,
    snackText: AppColors.darkText,
    snackAction: AppColors.darkDanger,
  );

  @override
  NoticeColors copyWith() => this;

  @override
  NoticeColors lerp(ThemeExtension<NoticeColors>? other, double t) =>
      t < 0.5 ? this : (other as NoticeColors? ?? this);
}

extension NoticeColorsX on BuildContext {
  NoticeColors get nc => Theme.of(this).extension<NoticeColors>()!;
}
