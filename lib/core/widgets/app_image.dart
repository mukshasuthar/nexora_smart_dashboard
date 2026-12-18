import 'package:flutter/material.dart';
import 'package:nexora_smart_dashboard/core/constants/app_constants.dart';
import 'package:nexora_smart_dashboard/core/widgets/app_container.dart';
import 'package:nexora_smart_dashboard/core/widgets/app_icon.dart';

class AppImage extends StatelessWidget {
  final String? assetPath;
  final String? networkUrl;
  final double? width;
  final double? height;
  final BoxFit fit;
  final double? borderRadius;
  final bool isCircle;
  final Color? placeholderColor;
  final IconData placeholderIcon;

  const AppImage({
    super.key,
    this.assetPath,
    this.networkUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
    this.isCircle = false,
    this.placeholderColor,
    this.placeholderIcon = Icons.image_outlined,
  });

  @override
  Widget build(BuildContext context) {
    Widget imageWidget;

    if (assetPath != null && assetPath!.isNotEmpty) {
      imageWidget = Image.asset(
        assetPath!,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (_, _, _) => _buildFallback(context),
      );
    } else if (networkUrl != null && networkUrl!.isNotEmpty) {
      imageWidget = Image.network(
        networkUrl!,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (_, _, _) => _buildFallback(context),
      );
    } else {
      imageWidget = _buildFallback(context);
    }

    if (isCircle) {
      return ClipOval(child: imageWidget);
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(
        borderRadius ?? AppConstants.radiusMd,
      ),
      child: imageWidget,
    );
  }

  Widget _buildFallback(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return AppContainer(
      width: width,
      height: height,
      color: placeholderColor ?? scheme.surfaceContainerHigh,
      borderRadius: 0,
      alignment: Alignment.center,
      child: AppIcon(
        icon: placeholderIcon,
        color: scheme.onSurfaceVariant,
        size: (width != null && width! < 40) ? 18 : 24,
      ),
    );
  }
}
