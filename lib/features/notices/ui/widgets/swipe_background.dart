import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text.dart';
import '../../../../app/theme/notice_colors.dart';

/// Shown behind a card while it is swiped.
class SwipeBackground extends StatelessWidget {
  const SwipeBackground({
    super.key,
    required this.alignment,
    required this.toRead,
  });

  final Alignment alignment;
  final bool toRead;

  @override
  Widget build(BuildContext context) {
    final c = context.nc;
    return Container(
      alignment: alignment,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      decoration: BoxDecoration(
        color: c.accent,
        borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            toRead
                ? Icons.mark_email_read_outlined
                : Icons.mark_email_unread_outlined,
            color: c.onAccent,
          ),
          const SizedBox(width: AppSpacing.sm),
          Text(
            (toRead ? 'swipe_read' : 'swipe_unread').tr(),
            style: AppText.style(
              fontWeight: FontWeight.w600,
              color: c.onAccent,
            ),
          ),
        ],
      ),
    );
  }
}
