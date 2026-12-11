import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/theme/notice_colors.dart';
import '../../../../core/debug/mock_flags.dart';
import '../notices_controller.dart';

/// Debug-only menu to see every state without editing code.
class DebugMenu extends ConsumerWidget {
  const DebugMenu({super.key});

  Future<void> _reload(WidgetRef ref) async {
    ref.invalidate(noticesControllerProvider);
    try {
      await ref.read(noticesControllerProvider.future);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return PopupMenuButton<String>(
      tooltip: 'debug_tooltip'.tr(),
      icon: Icon(Icons.bug_report_outlined, color: context.nc.readTitle),
      onSelected: (v) {
        MockFlags.forceEmpty = v == 'empty';
        switch (v) {
          case 'normal':
          case 'empty':
            _reload(ref);
          case 'error':
            MockFlags.failNextLoad = true;
            _reload(ref);
          case 'save_error':
            MockFlags.failNextSave = true;
        }
      },
      itemBuilder: (_) => [
        PopupMenuItem(value: 'normal', child: Text('debug_normal'.tr())),
        PopupMenuItem(value: 'empty', child: Text('debug_empty'.tr())),
        PopupMenuItem(value: 'error', child: Text('debug_load_error'.tr())),
        PopupMenuItem(
          value: 'save_error',
          child: Text('debug_save_error'.tr()),
        ),
      ],
    );
  }
}
