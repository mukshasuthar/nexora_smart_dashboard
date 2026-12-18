import 'package:flutter/material.dart';
import 'package:nexora_smart_dashboard/app/theme/app_theme.dart';
import 'package:nexora_smart_dashboard/core/constants/app_spacing.dart';
import 'package:nexora_smart_dashboard/core/widgets/app_container.dart';
import 'package:nexora_smart_dashboard/core/widgets/app_icon.dart';
import 'package:nexora_smart_dashboard/core/widgets/app_text.dart';

class AppListTile extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String? leadingSvg;
  final IconData? leadingIcon;
  final Color? leadingBgColor;
  final Color? leadingIconColor;
  final Widget? leading;
  final String? trailingText;
  final Color? trailingColor;
  final Widget? trailing;
  final bool showDivider;
  final bool showTimelineLine;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;

  const AppListTile({
    super.key,
    required this.title,
    this.subtitle,
    this.leadingSvg,
    this.leadingIcon,
    this.leadingBgColor,
    this.leadingIconColor,
    this.leading,
    this.trailingText,
    this.trailingColor,
    this.trailing,
    this.showDivider = false,
    this.showTimelineLine = false,
    this.padding,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final hasLeading =
        leading != null || leadingSvg != null || leadingIcon != null;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        InkWell(
          onTap: onTap,
          child: Padding(
            padding:
                padding ??
                const EdgeInsets.symmetric(
                  vertical: AppSpacing.md,
                  horizontal: AppSpacing.xs,
                ),
            child: Row(
              crossAxisAlignment: showTimelineLine
                  ? CrossAxisAlignment.start
                  : CrossAxisAlignment.center,
              children: [
                if (hasLeading) ...[_buildLeading(context), AppSpacing.w12],
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AppText(
                        title,
                        style: AppTextStyles.titleMd,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (subtitle != null && subtitle!.isNotEmpty) ...[
                        AppSpacing.h4,
                        AppText(
                          subtitle!,
                          style: AppTextStyles.bodySm,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ],
                  ),
                ),
                if (trailing != null) ...[
                  AppSpacing.w12,
                  trailing!,
                ] else if (trailingText != null) ...[
                  AppSpacing.w12,
                  AppText(
                    trailingText!,
                    style: AppTextStyles.monoSm,
                    color:
                        trailingColor ??
                        Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ],
              ],
            ),
          ),
        ),
        if (showDivider) const Divider(),
      ],
    );
  }

  Widget _buildLeading(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final iconBox =
        leading ??
        AppContainer(
          width: 40,
          height: 40,
          alignment: Alignment.center,
          color: leadingBgColor ?? scheme.surfaceContainerHigh,
          isCircle: true,
          child: AppIcon(
            svgPath: leadingSvg,
            icon: leadingIcon,
            size: 18,
            color: leadingIconColor ?? scheme.primary,
          ),
        );

    if (!showTimelineLine) return iconBox;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        iconBox,
        AppContainer(
          width: 1.5,
          height: 22,
          margin: const EdgeInsets.only(top: AppSpacing.xs),
          color: scheme.outlineVariant,
          borderRadius: 0,
          child: const SizedBox.shrink(),
        ),
      ],
    );
  }
}
