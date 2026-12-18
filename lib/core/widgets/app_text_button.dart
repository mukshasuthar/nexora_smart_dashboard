import 'package:flutter/material.dart';
import 'package:nexora_smart_dashboard/app/theme/app_theme.dart';
import 'package:nexora_smart_dashboard/core/constants/app_spacing.dart';
import 'package:nexora_smart_dashboard/core/widgets/app_icon.dart';
import 'package:nexora_smart_dashboard/core/widgets/app_text.dart';

class AppTextButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final String? svgIcon;
  final IconData? icon;
  final bool iconAtEnd;
  final Color? color;
  final double? fontSize;
  final FontWeight? fontWeight;

  const AppTextButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.svgIcon,
    this.icon,
    this.iconAtEnd = false,
    this.color,
    this.fontSize,
    this.fontWeight,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textColor = onPressed == null
        ? scheme.onSurfaceVariant
        : (color ?? scheme.secondary);
    final hasIcon = svgIcon != null || icon != null;

    final label = AppText(
      text,
      style: AppTextStyles.labelLg,
      color: textColor,
      fontSize: fontSize,
      fontWeight: fontWeight,
    );

    return GestureDetector(
      onTap: onPressed,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.xs,
          vertical: AppSpacing.xs,
        ),
        child: hasIcon
            ? Row(
                mainAxisSize: MainAxisSize.min,
                children: iconAtEnd
                    ? [
                        label,
                        AppSpacing.w4,
                        AppIcon(
                          svgPath: svgIcon,
                          icon: icon,
                          size: 16,
                          color: textColor,
                        ),
                      ]
                    : [
                        AppIcon(
                          svgPath: svgIcon,
                          icon: icon,
                          size: 16,
                          color: textColor,
                        ),
                        AppSpacing.w4,
                        label,
                      ],
              )
            : label,
      ),
    );
  }
}
