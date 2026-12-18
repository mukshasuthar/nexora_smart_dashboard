import 'package:flutter/material.dart';
import 'package:nexora_smart_dashboard/app/theme/app_theme.dart';
import 'package:nexora_smart_dashboard/core/constants/app_spacing.dart';
import 'package:nexora_smart_dashboard/core/widgets/widgets.dart';

class ProfileMenuTile extends StatelessWidget {
  final String title;
  final String? valueText;
  final String? svgIcon;
  final IconData? icon;
  final Color? iconColor;
  final Color? titleColor;
  final bool showArrow;
  final bool showDivider;
  final VoidCallback? onTap;

  const ProfileMenuTile({
    super.key,
    required this.title,
    this.valueText,
    this.svgIcon,
    this.icon,
    this.iconColor,
    this.titleColor,
    this.showArrow = true,
    this.showDivider = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final effectiveIconColor = iconColor ?? scheme.onSurfaceVariant;
    final effectiveTitleColor = titleColor ?? scheme.onSurface;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.lg - 2,
            ),
            child: Row(
              children: [
                AppIcon(
                  svgPath: svgIcon,
                  icon: icon,
                  size: 20,
                  color: effectiveIconColor,
                ),
                AppSpacing.w16,
                Expanded(
                  child: AppText(
                    title,
                    style: AppTextStyles.titleMd,
                    color: effectiveTitleColor,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (valueText != null && valueText!.isNotEmpty) ...[
                  AppSpacing.w8,
                  AppText(
                    valueText!,
                    style: AppTextStyles.bodySm,
                    color: scheme.onSurfaceVariant,
                  ),
                ],
                if (showArrow) ...[
                  AppSpacing.w8,
                  AppIcon(
                    icon: Icons.chevron_right_rounded,
                    size: 20,
                    color: scheme.onSurfaceVariant,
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
}
