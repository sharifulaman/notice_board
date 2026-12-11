import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/notice_colors.dart';
import 'notice_actions.dart';
import 'notices_controller.dart';
import 'widgets/filter_chips.dart';
import 'widgets/notice_list.dart';
import 'widgets/notices_header.dart';

class NoticesScreen extends ConsumerWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.nc;
    final async = ref.watch(noticesControllerProvider);
    final filter = ref.watch(filterProvider);
    final unread = ref.watch(unreadCountProvider);
    final actions = NoticeActions(context, ref);
    final hasNotices =
        async.hasValue &&
        !async.isLoading &&
        (async.value ?? const []).isNotEmpty;

    return Scaffold(
      body: SafeArea(
        // Centre and cap the width so tablets and web do not stretch the list.
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                NoticesHeader(
                  showMarkAll: hasNotices,
                  onMarkAll: actions.markAll,
                ),
                if (hasNotices)
                  FilterChips(
                    selected: filter,
                    unreadCount: unread,
                    onSelected: ref.read(filterProvider.notifier).select,
                  ),
                const SizedBox(height: AppSpacing.sm),
                Expanded(
                  child: RefreshIndicator(
                    color: c.accent,
                    onRefresh: actions.refresh,
                    child: NoticeList(
                      onOpen: actions.open,
                      onSwipe: actions.swipe,
                      onDelete: actions.delete,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
