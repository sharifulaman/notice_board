import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../app/theme/app_spacing.dart';
import 'skeleton_bar.dart';

/// Loading placeholder shaped like a notice card.
class NoticeCardSkeleton extends StatelessWidget {
  const NoticeCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'loading'.tr(),
      excludeSemantics: true,
      child: const Row(
        children: [
          SkeletonBar(width: 56, height: 56, radius: 14),
          SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SkeletonBar(),
                SizedBox(height: AppSpacing.sm),
                SkeletonBar(width: 140, height: 10),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
