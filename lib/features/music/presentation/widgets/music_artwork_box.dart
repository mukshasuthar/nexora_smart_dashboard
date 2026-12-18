import 'package:flutter/material.dart';
import 'package:nexora_smart_dashboard/app/theme/app_colors.dart';
import 'package:nexora_smart_dashboard/core/constants/app_constants.dart';
import 'package:nexora_smart_dashboard/core/constants/app_icons.dart';
import 'package:nexora_smart_dashboard/core/widgets/widgets.dart';

class MusicArtworkBox extends StatelessWidget {
  final String? imageUrl;
  final double? size;
  final double iconSize;
  final double borderRadius;

  const MusicArtworkBox({
    super.key,
    this.imageUrl,
    this.size,
    this.iconSize = 18,
    this.borderRadius = AppConstants.radiusMd,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final boxWidth = size ?? double.infinity;

    final fallback = AppContainer(
      width: boxWidth,
      height: size,
      borderRadius: borderRadius,
      borderColor: size == null ? scheme.outlineVariant : null,
      gradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFF1A2A6C),
          Color(0xFF2B1E5C),
          Color(0xFF0F1419),
        ],
      ),
      alignment: Alignment.center,
      child: AppIcon(
        svgPath: AppIcons.audioLines,
        size: iconSize,
        color: AppColors.secondary,
      ),
    );

    if (imageUrl == null || imageUrl!.isEmpty) {
      return fallback;
    }

    return AppContainer(
      width: boxWidth,
      height: size,
      padding: EdgeInsets.zero,
      borderRadius: borderRadius,
      borderColor: size == null ? scheme.outlineVariant : null,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: Image.network(
          imageUrl!,
          width: boxWidth,
          height: size ?? double.infinity,
          fit: BoxFit.cover,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return fallback;
          },
          errorBuilder: (_, _, _) => fallback,
        ),
      ),
    );
  }
}
