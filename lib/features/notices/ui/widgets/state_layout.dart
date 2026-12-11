import 'package:flutter/material.dart';

import '../../../../app/theme/app_text.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/notice_colors.dart';

/// Shared layout for empty, unread-empty and error states. Scrollable so
/// pull to refresh still works.
class StateLayout extends StatelessWidget {
  const StateLayout({
    super.key,
    required this.icon,
    required this.circleColor,
    required this.iconColor,
    required this.title,
    this.body,
    this.action,
  });

  final IconData icon;
  final Color circleColor, iconColor;
  final String title;
  final String? body;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final c = context.nc;
    return CustomScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.xl),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 96,
                  height: 96,
                  decoration: BoxDecoration(
                    color: circleColor,
                    shape: BoxShape.circle,
                  ),
                  child: ExcludeSemantics(
                    child: Icon(icon, size: 40, color: iconColor),
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: AppText.style(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: c.title,
                  ),
                ),
                if (body != null) ...[
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    body!,
                    textAlign: TextAlign.center,
                    style: AppText.style(
                      fontSize: 14,
                      height: 20 / 14,
                      color: c.readTitle,
                    ),
                  ),
                ],
                if (action != null) ...[
                  const SizedBox(height: AppSpacing.lg),
                  action!,
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}
