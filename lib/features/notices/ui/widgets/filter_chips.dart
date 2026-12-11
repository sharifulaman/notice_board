import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../app/theme/app_text.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/notice_colors.dart';
import '../notices_controller.dart';

class FilterChips extends StatelessWidget {
  const FilterChips({
    super.key,
    required this.selected,
    required this.unreadCount,
    required this.onSelected,
  });

  final NoticeFilter selected;
  final int unreadCount;
  final ValueChanged<NoticeFilter> onSelected;

  @override
  Widget build(BuildContext context) {
    final c = context.nc;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      child: Row(
        children: [
          for (final f in NoticeFilter.values) ...[
            Semantics(
              button: true,
              selected: f == selected,
              child: InkWell(
                customBorder: const StadiumBorder(),
                onTap: () => onSelected(f),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    minHeight: AppSpacing.minTap,
                  ),
                  child: Center(
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      curve: Curves.easeOut,
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                        vertical: AppSpacing.sm,
                      ),
                      decoration: ShapeDecoration(
                        color: f == selected ? c.accent : Colors.transparent,
                        shape: StadiumBorder(
                          side: BorderSide(
                            color: f == selected ? c.accent : c.border,
                          ),
                        ),
                      ),
                      child: Text(
                        f == NoticeFilter.unread && unreadCount > 0
                            ? '${f.labelKey.tr()} ($unreadCount)'
                            : f.labelKey.tr(),
                        style: AppText.style(
                          fontSize: 13,
                          height: 18 / 13,
                          fontWeight: FontWeight.w500,
                          color: f == selected ? c.onAccent : c.title,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
          ],
        ],
      ),
    );
  }
}
