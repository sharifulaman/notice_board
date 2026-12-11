import 'package:flutter/material.dart';

import '../../../../app/theme/notice_colors.dart';

/// Grey placeholder block. Used by every loading state.
class SkeletonBar extends StatelessWidget {
  const SkeletonBar({
    super.key,
    this.width = double.infinity,
    this.height = 12,
    this.radius = 6,
  });

  final double width, height, radius;

  @override
  Widget build(BuildContext context) => Container(
    width: width,
    height: height,
    decoration: BoxDecoration(
      color: context.nc.skeleton,
      borderRadius: BorderRadius.circular(radius),
    ),
  );
}
