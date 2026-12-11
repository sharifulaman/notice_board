import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../app/theme/notice_colors.dart';
import 'state_layout.dart';

class UnreadEmptyView extends StatelessWidget {
  const UnreadEmptyView({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.nc;
    return StateLayout(
      icon: Icons.check_rounded,
      circleColor: c.tint,
      iconColor: c.accent,
      title: 'caught_up_title'.tr(),
      body: 'caught_up_body'.tr(),
    );
  }
}
