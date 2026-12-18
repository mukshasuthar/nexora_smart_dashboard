import 'package:flutter/material.dart';
import 'package:nexora_smart_dashboard/app/theme/app_theme.dart';
import 'package:nexora_smart_dashboard/core/constants/app_constants.dart';
import 'package:nexora_smart_dashboard/core/constants/app_spacing.dart';
import 'package:nexora_smart_dashboard/core/widgets/app_icon.dart';
import 'package:nexora_smart_dashboard/core/widgets/app_text.dart';

class AppButton extends StatelessWidget {
  final String? text;
  final VoidCallback? onPressed;
  final String? svgIcon;
  final IconData? icon;
  final bool iconAtEnd;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final Color? borderColor;
  final double? width;
  final double height;
  final double? borderRadius;
  final double iconSize;
  final bool isLoading;
  final bool isOutlined;
  final bool isIconOnly;

  const AppButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.svgIcon,
    this.icon,
    this.iconAtEnd = false,
    this.backgroundColor,
    this.foregroundColor,
    this.borderColor,
    this.width,
    this.height = 48,
    this.borderRadius,
    this.iconSize = 18,
    this.isLoading = false,
    this.isOutlined = false,
  }) : isIconOnly = false;

  const AppButton.icon({
    super.key,
    required this.onPressed,
    this.svgIcon,
    this.icon,
    this.backgroundColor,
    this.foregroundColor,
    this.borderColor,
    double size = 44,
    this.borderRadius,
    this.iconSize = 20,
    this.isLoading = false,
    this.isOutlined = false,
  })  : text = null,
        iconAtEnd = false,
        width = size,
        height = size,
        isIconOnly = true;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isEnabled = onPressed != null && !isLoading;

    final bgColor = isOutlined
        ? Colors.transparent
        : (isEnabled
            ? (backgroundColor ?? scheme.primaryContainer)
            : scheme.surfaceContainerHigh);

    final fgColor = isEnabled
        ? (foregroundColor ??
            (isOutlined ? scheme.onSurface : scheme.onPrimaryContainer))
        : scheme.onSurfaceVariant;

    final radius = borderRadius ?? AppConstants.radiusFull;
    final effectiveBorder = borderColor ??
        (isOutlined ? scheme.outlineVariant : Colors.transparent);

    return SizedBox(
      width: width,
      height: height,
      child: Material(
        color: bgColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius),
          side: BorderSide(color: effectiveBorder, width: 1),
        ),
        child: InkWell(
          onTap: isEnabled ? onPressed : null,
          borderRadius: BorderRadius.circular(radius),
          child: Padding(
            padding: isIconOnly
                ? EdgeInsets.zero
                : const EdgeInsets.symmetric(horizontal: AppConstants.gutterLg),
            child: Center(
              child: isLoading
                  ? SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: fgColor,
                      ),
                    )
                  : _buildContent(fgColor),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContent(Color fgColor) {
    final hasIcon = svgIcon != null || icon != null;

    if (isIconOnly) {
      return AppIcon(
        svgPath: svgIcon,
        icon: icon,
        size: iconSize,
        color: fgColor,
      );
    }

    final textWidget = AppText(
      text ?? '',
      style: AppTextStyles.labelLg,
      color: fgColor,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );

    if (!hasIcon) return textWidget;

    final iconWidget = AppIcon(
      svgPath: svgIcon,
      icon: icon,
      size: iconSize,
      color: fgColor,
    );

    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: iconAtEnd
          ? [textWidget, AppSpacing.w8, iconWidget]
          : [iconWidget, AppSpacing.w8, textWidget],
    );
  }
}
