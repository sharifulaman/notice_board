import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../app/theme/app_text.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/notice_colors.dart';

/// Two-segment English / Bangla switch.
class LanguageToggle extends StatelessWidget {
  const LanguageToggle({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.nc;
    final current = context.locale.languageCode;

    Widget segment(String code, String label, String semantic) {
      final selected = current == code;
      return Semantics(
        button: true,
        selected: selected,
        label: semantic,
        excludeSemantics: true,
        child: InkWell(
          borderRadius: BorderRadius.circular(AppSpacing.pillRadius),
          onTap: selected ? null : () => context.setLocale(Locale(code)),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minWidth: 40, minHeight: 36),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              decoration: BoxDecoration(
                color: selected ? c.accent : Colors.transparent,
                borderRadius: BorderRadius.circular(AppSpacing.pillRadius),
              ),
              child: Text(
                label,
                style: AppText.style(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: selected ? c.onAccent : c.title,
                ),
              ),
            ),
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(2),
      decoration: ShapeDecoration(
        shape: StadiumBorder(side: BorderSide(color: c.border)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          segment('en', 'EN', 'English'),
          segment('bn', 'বাং', 'বাংলা'),
        ],
      ),
    );
  }
}
