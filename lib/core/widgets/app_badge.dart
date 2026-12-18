import 'package:flutter/material.dart';
import 'package:nexora_smart_dashboard/app/theme/app_theme.dart';
import 'package:nexora_smart_dashboard/core/constants/app_constants.dart';
import 'package:nexora_smart_dashboard/core/constants/app_spacing.dart';
import 'package:nexora_smart_dashboard/core/widgets/app_container.dart';
import 'package:nexora_smart_dashboard/core/widgets/app_icon.dart';
import 'package:nexora_smart_dashboard/core/widgets/app_text.dart';


class AppBadge extends StatelessWidget {
  final String text;
  final Color? backgroundColor;
  final Color? textColor;
  final Color? borderColor;
  final String? svgIcon;
  final IconData? icon;
  final bool showDot;
  final Color? dotColor;
  final bool isCircle;
  final bool isSelected;
  final double? size;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;

  const AppBadge({
    super.key,
    required this.text,
    this.backgroundColor,
    this.textColor,
    this.borderColor,
    this.svgIcon,
    this.icon,
    this.showDot = false,
    this.dotColor,
    this.isCircle = false,
    this.isSelected = false,
    this.size,
    this.padding,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final bgColor = isSelected
        ? (backgroundColor ?? scheme.primary)
        : (backgroundColor ?? scheme.surfaceContainerHigh);

    final fgColor = isSelected
        ? (textColor ?? scheme.onPrimary)
        : (textColor ?? scheme.onSurface);

    if (isCircle) {
      final circleSize = size ?? 28;
      return AppContainer(
        width: circleSize,
        height: circleSize,
        alignment: Alignment.center,
        color: bgColor,
        borderColor: borderColor,
        isCircle: true,
        onTap: onTap,
        child: AppText(
          text,
          style: AppTextStyles.labelMd,
          color: fgColor,
          useTabularNums: true,
        ),
      );
    }

    final hasIcon = svgIcon != null || icon != null;

    return AppContainer(
      padding: padding ??
          const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.xs + 2,
          ),
      color: bgColor,
      borderColor: borderColor,
      borderRadius: AppConstants.radiusFull,
      onTap: onTap,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (showDot) ...[
            AppContainer(
              width: 6,
              height: 6,
              color: dotColor ?? fgColor,
              isCircle: true,
              child: const SizedBox.shrink(),
            ),
            AppSpacing.w8,
          ],
          if (hasIcon) ...[
            AppIcon(
              svgPath: svgIcon,
              icon: icon,
              size: 14,
              color: fgColor,
            ),
            AppSpacing.w4,
          ],
          Flexible(
            child: AppText(
              text,
              style: AppTextStyles.labelMd,
              color: fgColor,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
