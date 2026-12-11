import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text.dart';
import '../../../../app/theme/notice_colors.dart';

/// Chip shown on a notice that has a link. Tap opens it outside the app.
class AttachmentChip extends StatelessWidget {
  const AttachmentChip({super.key, required this.url});
  final String url;

  Future<void> _open(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    var opened = false;
    try {
      opened = await launchUrl(
        Uri.parse(url),
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {}
    if (!opened) {
      messenger
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Text('link_failed'.tr()),
            margin: const EdgeInsets.all(AppSpacing.lg),
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.nc;
    return Semantics(
      button: true,
      label: 'attachment'.tr(),
      excludeSemantics: true,
      onTap: () => _open(context),
      child: ActionChip(
        avatar: Icon(Icons.attach_file, size: 18, color: c.accentText),
        label: Text(
          'attachment'.tr(),
          style: AppText.style(
            fontSize: 13,
            height: 18 / 13,
            fontWeight: FontWeight.w600,
            color: c.accentText,
          ),
        ),
        backgroundColor: c.tint,
        side: BorderSide(color: c.border),
        onPressed: () => _open(context),
      ),
    );
  }
}
