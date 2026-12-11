import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/notice.dart';
import 'notice_snackbars.dart';
import 'notices_controller.dart';
import 'widgets/confirm_delete_dialog.dart';

/// User actions on the notices screen. Each one updates the list at once and
/// shows a Retry snackbar if the save fails.
class NoticeActions {
  NoticeActions(this.context, this.ref);
  final BuildContext context;
  final WidgetRef ref;

  NoticesController get _c => ref.read(noticesControllerProvider.notifier);

  Future<void> open(String id) async {
    ref.read(expandedIdProvider.notifier).toggle(id);
    if (!await _c.markRead(id) && context.mounted) {
      NoticeSnackbars.failed(context, () => _c.markRead(id));
    }
  }

  /// Swipe toggles read state. The card springs back; a snackbar offers Undo
  /// once the save has succeeded.
  Future<void> swipe(Notice n) async {
    Future<bool> apply(bool read) =>
        read ? _c.markRead(n.id) : _c.markUnread(n.id);
    String failKey(bool read) => read ? 'save_failed' : 'save_failed_unread';

    final makeRead = !n.isRead;
    if (!await apply(makeRead)) {
      if (context.mounted) {
        NoticeSnackbars.failed(
          context,
          () => apply(makeRead),
          messageKey: failKey(makeRead),
        );
      }
      return;
    }
    if (!context.mounted) return;
    NoticeSnackbars.undoable(
      context,
      messageKey: makeRead ? 'marked_read' : 'marked_unread',
      onUndo: () async {
        if (!await apply(!makeRead) && context.mounted) {
          NoticeSnackbars.failed(
            context,
            () => apply(!makeRead),
            messageKey: failKey(!makeRead),
          );
        }
      },
    );
  }

  /// Long-press: confirm, then delete at once.
  Future<void> delete(Notice n) async {
    if (!await confirmDelete(context, n) || !context.mounted) return;
    HapticFeedback.mediumImpact();
    if (!await _c.delete(n.id) && context.mounted) {
      NoticeSnackbars.failed(
        context,
        () => _c.delete(n.id),
        messageKey: 'delete_failed',
      );
    }
  }

  /// Pull to refresh. On failure the old list stays and a message shows.
  Future<void> refresh() async {
    if (!await _c.refresh() && context.mounted) {
      NoticeSnackbars.failed(context, _c.refresh, messageKey: 'refresh_failed');
    }
  }

  Future<void> markAll() async {
    if (!await _c.markAllRead() && context.mounted) {
      NoticeSnackbars.failed(context, _c.markAllRead);
    }
  }
}
