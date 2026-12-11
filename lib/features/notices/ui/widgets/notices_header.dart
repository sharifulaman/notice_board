import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text.dart';
import '../../../../app/theme/notice_colors.dart';
import '../notices_controller.dart';
import 'debug_menu.dart';
import 'language_toggle.dart';

/// Title row: screen title, debug menu, language toggle, Mark all read.
class NoticesHeader extends ConsumerWidget {
  const NoticesHeader({
    super.key,
    required this.showMarkAll,
    required this.onMarkAll,
  });

  final bool showMarkAll;
  final VoidCallback onMarkAll;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.nc;
    final unread = ref.watch(unreadCountProvider);
    final running = ref.watch(markAllRunningProvider);

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.sm,
        AppSpacing.sm,
        0,
      ),
      child: Row(
        children: [
          Expanded(
            child: Semantics(
              header: true,
              child: Text(
                'title'.tr(),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
            ),
          ),
          if (kDebugMode) const DebugMenu(),
          const LanguageToggle(),
          const SizedBox(width: AppSpacing.xs),
          if (showMarkAll)
            TextButton(
              onPressed: running || unread == 0 ? null : onMarkAll,
              style: TextButton.styleFrom(
                foregroundColor: c.accentText,
                minimumSize: const Size(AppSpacing.minTap, AppSpacing.minTap),
              ),
              child: running
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(
                      'mark_all_read'.tr(),
                      maxLines: 1,
                      style: AppText.style(fontWeight: FontWeight.w600),
                    ),
            ),
        ],
      ),
    );
  }
}
