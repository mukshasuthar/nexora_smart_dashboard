import 'package:flutter/material.dart';
import 'package:nexora_smart_dashboard/core/constants/app_constants.dart';
import 'package:nexora_smart_dashboard/core/constants/app_spacing.dart';
import 'package:nexora_smart_dashboard/core/widgets/app_container.dart';

class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double? width;
  final double? height;
  final Color? color;
  final Color? borderColor;
  final double borderWidth;
  final double? borderRadius;
  final bool isSelected;
  final VoidCallback? onTap;

  const AppCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.width,
    this.height,
    this.color,
    this.borderColor,
    this.borderWidth = 1,
    this.borderRadius,
    this.isSelected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final effectiveBorderColor = borderColor ??
        (isSelected ? scheme.primary : scheme.outlineVariant);

    return AppContainer(
      width: width,
      height: height,
      margin: margin,
      padding: padding ?? AppSpacing.cardPadding,
      color: color ?? scheme.surfaceContainer,
      borderColor: effectiveBorderColor,
      borderWidth: isSelected ? 1.2 : borderWidth,
      borderRadius: borderRadius ?? AppConstants.radiusLg,
      onTap: onTap,
      child: child,
    );
  }
}
