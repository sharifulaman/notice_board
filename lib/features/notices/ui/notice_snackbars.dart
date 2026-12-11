import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../app/theme/app_spacing.dart';

/// One place for every snackbar on the notices screen.
class NoticeSnackbars {
  NoticeSnackbars._();

  static void _show(
    BuildContext context, {
    required String messageKey,
    required String actionKey,
    required Duration duration,
    required VoidCallback onAction,
  }) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(messageKey.tr()),
          duration: duration,
          // Flutter keeps snackbars with an action open by default, which
          // ignores `duration`. Opt out so they auto-dismiss.
          persist: false,
          margin: const EdgeInsets.all(AppSpacing.lg),
          action: SnackBarAction(label: actionKey.tr(), onPressed: onAction),
        ),
      );
  }

  /// "Couldn't ..." message with Retry. If the retry fails it shows again.
  static void failed(
    BuildContext context,
    Future<bool> Function() retry, {
    String messageKey = 'save_failed',
  }) {
    _show(
      context,
      messageKey: messageKey,
      actionKey: 'retry',
      duration: const Duration(seconds: 6),
      onAction: () async {
        if (!await retry() && context.mounted) {
          failed(context, retry, messageKey: messageKey);
        }
      },
    );
  }

  /// Success message with Undo.
  static void undoable(
    BuildContext context, {
    required String messageKey,
    required VoidCallback onUndo,
  }) {
    _show(
      context,
      messageKey: messageKey,
      actionKey: 'undo',
      duration: const Duration(seconds: 5),
      onAction: onUndo,
    );
  }
}
