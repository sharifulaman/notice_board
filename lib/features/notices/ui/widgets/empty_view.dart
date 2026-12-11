import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../app/theme/notice_colors.dart';
import 'state_layout.dart';

class EmptyView extends StatelessWidget {
  const EmptyView({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.nc;
    return StateLayout(
      icon: Icons.campaign,
      circleColor: c.tint,
      iconColor: const Color(0xFFF59E0B),
      title: 'empty_title'.tr(),
      body: 'empty_body'.tr(),
    );
  }
}
