import 'package:flutter/material.dart';
import 'package:nexora_smart_dashboard/core/constants/app_constants.dart';

class AppContainer extends StatelessWidget {
  final Widget child;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final Color? color;
  final Color? borderColor;
  final double borderWidth;
  final double? borderRadius;
  final Gradient? gradient;
  final bool isCircle;
  final AlignmentGeometry? alignment;
  final VoidCallback? onTap;

  const AppContainer({
    super.key,
    required this.child,
    this.width,
    this.height,
    this.padding,
    this.margin,
    this.color,
    this.borderColor,
    this.borderWidth = 1,
    this.borderRadius,
    this.gradient,
    this.isCircle = false,
    this.alignment,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final radius = borderRadius ?? AppConstants.radiusDefault;

    final decoration = BoxDecoration(
      color: gradient == null ? (color ?? scheme.surfaceContainer) : null,
      gradient: gradient,
      shape: isCircle ? BoxShape.circle : BoxShape.rectangle,
      borderRadius: isCircle ? null : BorderRadius.circular(radius),
      border: borderColor != null
          ? Border.all(color: borderColor!, width: borderWidth)
          : null,
    );

    Widget content = Container(
      width: width,
      height: height,
      padding: padding,
      alignment: alignment,
      decoration: decoration,
      child: child,
    );

    if (onTap != null) {
      content = Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: isCircle
              ? BorderRadius.circular(AppConstants.radiusFull)
              : BorderRadius.circular(radius),
          child: content,
        ),
      );
    }

    if (margin != null) {
      return Padding(padding: margin!, child: content);
    }

    return content;
  }
}
