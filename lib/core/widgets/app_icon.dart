import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AppIcon extends StatelessWidget {
  final String? svgPath;
  final IconData? icon;
  final double size;
  final Color? color;
  final VoidCallback? onTap;

  const AppIcon({
    super.key,
    this.svgPath,
    this.icon,
    this.size = 20,
    this.color,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final iconColor = color ?? Theme.of(context).colorScheme.onSurface;

    Widget child;
    if (svgPath != null) {
      child = SvgPicture.asset(
        svgPath!,
        width: size,
        height: size,
        colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
      );
    } else if (icon != null) {
      child = Icon(
        icon,
        size: size,
        color: iconColor,
      );
    } else {
      child = SizedBox(width: size, height: size);
    }

    if (onTap != null) {
      return GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: child,
      );
    }

    return child;
  }
}
