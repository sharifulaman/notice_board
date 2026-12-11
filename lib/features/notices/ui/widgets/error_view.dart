import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/notice_colors.dart';
import 'state_layout.dart';

class ErrorView extends StatelessWidget {
  const ErrorView({super.key, required this.onRetry});
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final c = context.nc;
    return StateLayout(
      icon: Icons.warning_amber_rounded,
      circleColor: c.dangerTint,
      iconColor: c.readTitle,
      title: 'error_title'.tr(),
      body: 'error_body'.tr(),
      action: FilledButton(
        onPressed: onRetry,
        style: FilledButton.styleFrom(
          backgroundColor: c.accent,
          foregroundColor: c.onAccent,
          minimumSize: const Size(AppSpacing.minTap * 2, 40),
          tapTargetSize: MaterialTapTargetSize.padded,
          shape: const StadiumBorder(),
        ),
        child: Text('retry'.tr()),
      ),
    );
  }
}
