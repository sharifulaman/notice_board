import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../app/theme/notice_colors.dart';
import '../../models/notice.dart';

/// Asks before deleting. Returns true only when the user confirms.
Future<bool> confirmDelete(BuildContext context, Notice n) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text('delete_title'.tr()),
      content: Text(n.title),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx, false),
          child: Text('cancel'.tr()),
        ),
        TextButton(
          onPressed: () => Navigator.pop(ctx, true),
          style: TextButton.styleFrom(foregroundColor: ctx.nc.danger),
          child: Text('delete'.tr()),
        ),
      ],
    ),
  );
  return result ?? false;
}
