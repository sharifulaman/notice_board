import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../models/notice.dart';
import '../notices_controller.dart';
import 'empty_view.dart';
import 'error_view.dart';
import 'notice_card.dart';
import 'notice_card_skeleton.dart';
import 'swipe_background.dart';
import 'unread_empty_view.dart';

/// Switches between loading, error, empty and the list itself.
class NoticeList extends ConsumerWidget {
  const NoticeList({
    super.key,
    required this.onOpen,
    required this.onSwipe,
    required this.onDelete,
  });

  final void Function(String id) onOpen;
  final void Function(Notice notice) onSwipe;
  final void Function(Notice notice) onDelete;

  static const _padding = EdgeInsets.all(AppSpacing.lg);
  static const _gap = SizedBox(height: AppSpacing.md);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(noticesControllerProvider);
    final visible = ref.watch(visibleNoticesProvider);
    final filter = ref.watch(filterProvider);
    final expandedId = ref.watch(expandedIdProvider);
    final pending = ref.watch(pendingIdsProvider);

    return async.when(
      skipLoadingOnRefresh: false,
      skipLoadingOnReload: false,
      skipError: false,
      loading: () => ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        padding: _padding,
        itemCount: 5,
        separatorBuilder: (_, _) => _gap,
        itemBuilder: (_, _) => const NoticeCardSkeleton(),
      ),
      error: (_, _) =>
          ErrorView(onRetry: () => ref.invalidate(noticesControllerProvider)),
      data: (all) {
        if (all.isEmpty) return const EmptyView();
        if (visible.isEmpty) {
          return filter == NoticeFilter.unread
              ? const UnreadEmptyView()
              : const EmptyView();
        }
        return ListView.separated(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: _padding,
          itemCount: visible.length,
          separatorBuilder: (_, _) => _gap,
          itemBuilder: (_, i) {
            final n = visible[i];
            final isPending = pending.contains(n.id);
            return Dismissible(
              key: ValueKey('swipe_${n.id}'),
              direction: isPending
                  ? DismissDirection.none
                  : DismissDirection.horizontal,
              background: SwipeBackground(
                alignment: Alignment.centerLeft,
                toRead: !n.isRead,
              ),
              secondaryBackground: SwipeBackground(
                alignment: Alignment.centerRight,
                toRead: !n.isRead,
              ),
              // Do the action, then let the card spring back into place.
              confirmDismiss: (_) async {
                onSwipe(n);
                return false;
              },
              child: NoticeCard(
                key: ValueKey(n.id),
                notice: n,
                expanded: expandedId == n.id,
                pending: isPending,
                onTap: () => onOpen(n.id),
                onLongPress: () => onDelete(n),
              ),
            );
          },
        );
      },
    );
  }
}
