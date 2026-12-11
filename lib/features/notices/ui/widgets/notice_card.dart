import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../app/theme/app_text.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/notice_colors.dart';
import '../../models/notice.dart';
import 'attachment_chip.dart';
import '../../models/notice_category.dart';
import 'skeleton_bar.dart';

String relativeTime(DateTime t, DateTime now) {
  final d = now.difference(t);
  if (d.inMinutes < 1) return 'now'.tr();
  if (d.inMinutes < 60) return 'min_ago'.tr(args: ['${d.inMinutes}']);
  if (d.inHours < 24) return 'h_ago'.tr(args: ['${d.inHours}']);
  if (d.inDays < 2) return 'yesterday'.tr();
  return 'days_ago'.tr(args: ['${d.inDays}']);
}

// Material icons, not emoji: emoji need a colour font that web/CanvasKit may not load.
(IconData, Color) _iconFor(NoticeCategory c) => switch (c) {
  NoticeCategory.exams => (Icons.campaign, const Color(0xFFF59E0B)),
  NoticeCategory.classes => (Icons.videocam, const Color(0xFF6366F1)),
  NoticeCategory.general => (Icons.description, const Color(0xFF3B82F6)),
};

class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.expanded,
    required this.pending,
    required this.onTap,
    this.onLongPress,
  });

  final Notice notice;
  final bool expanded, pending;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context) {
    final c = context.nc;
    final theme = Theme.of(context);
    final unread = !notice.isRead;
    final lang = context.locale.languageCode;
    final title = notice.titleFor(lang);
    final reduce = MediaQuery.disableAnimationsOf(context);
    final ms = reduce ? Duration.zero : const Duration(milliseconds: 200);
    final meta =
        '${relativeTime(notice.publishedAt, DateTime.now())} · ${notice.category.labelKey.tr()}';
    final label =
        '${(unread ? 'unread_notice' : 'read_notice').tr()}: $title, $meta';
    final showBody = expanded && !pending;

    final card = Semantics(
      label: label,
      button: true,
      expanded: expanded,
      excludeSemantics: true,
      onTap: onTap,
      onLongPress: onLongPress,
      child: Material(
        color: c.cardBackground,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
          side: BorderSide(color: c.border),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          onLongPress: onLongPress,
          splashColor: c.tint,
          highlightColor: c.tint,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: c.tint,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: AnimatedOpacity(
                    duration: ms,
                    opacity: unread ? 1 : 0.5,
                    child: Icon(
                      _iconFor(notice.category).$1,
                      size: 26,
                      color: _iconFor(notice.category).$2,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: AnimatedSize(
                    duration: ms,
                    curve: Curves.easeOut,
                    alignment: Alignment.topCenter,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AnimatedDefaultTextStyle(
                          duration: ms,
                          curve: Curves.easeOut,
                          style: theme.textTheme.titleMedium!.copyWith(
                            fontWeight: unread
                                ? FontWeight.w800
                                : FontWeight.w500,
                            color: unread ? c.title : c.readTitle,
                          ),
                          child: Text(title),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(meta, style: theme.textTheme.labelSmall),
                        if (notice.link != null) ...[
                          const SizedBox(height: AppSpacing.sm),
                          AttachmentChip(url: notice.link!),
                        ],
                        if (showBody) ...[
                          const SizedBox(height: AppSpacing.md),
                          Text(
                            notice.bodyFor(lang),
                            style: theme.textTheme.bodyMedium,
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                if (unread && !pending) ...[
                  const SizedBox(width: AppSpacing.sm),
                  // Plain bold "New" text, as in the wireframe.
                  Padding(
                    padding: const EdgeInsets.only(top: AppSpacing.sm),
                    child: Text(
                      'new'.tr(),
                      style: AppText.style(
                        fontSize: 14,
                        height: 20 / 14,
                        fontWeight: FontWeight.w800,
                        color: c.accentText,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        card,
        // In-place loader while the open is being saved.
        if (expanded && pending) const _BodyLoader(),
      ],
    );
  }
}

/// Three grey bars shown under a card while its open is being saved.
class _BodyLoader extends StatelessWidget {
  const _BodyLoader();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.xs,
        AppSpacing.md,
        AppSpacing.xs,
        AppSpacing.xs,
      ),
      child: Semantics(
        label: 'loading'.tr(),
        excludeSemantics: true,
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SkeletonBar(),
            SizedBox(height: AppSpacing.sm),
            SkeletonBar(),
            SizedBox(height: AppSpacing.sm),
            SkeletonBar(width: 140),
          ],
        ),
      ),
    );
  }
}
