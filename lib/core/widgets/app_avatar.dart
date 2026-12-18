import 'package:flutter/material.dart';
import 'package:nexora_smart_dashboard/app/theme/app_colors.dart';
import 'package:nexora_smart_dashboard/core/widgets/app_container.dart';
import 'package:nexora_smart_dashboard/core/widgets/app_image.dart';

class AppAvatar extends StatelessWidget {
  final String? assetPath;
  final String? networkUrl;
  final double size;
  final bool showOnlineDot;
  final Color? borderColor;
  final VoidCallback? onTap;

  const AppAvatar({
    super.key,
    this.assetPath,
    this.networkUrl,
    this.size = 42,
    this.showOnlineDot = true,
    this.borderColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final dotSize = size >= 56 ? 14.0 : 11.0;

    return GestureDetector(
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          AppContainer(
            padding: const EdgeInsets.all(2),
            color: Colors.transparent,
            borderColor: borderColor ?? scheme.outlineVariant,
            borderWidth: 1.5,
            isCircle: true,
            child: AppImage(
              assetPath: assetPath,
              networkUrl: networkUrl,
              width: size,
              height: size,
              isCircle: true,
              placeholderIcon: Icons.person_outline,
            ),
          ),
          if (showOnlineDot)
            Positioned(
              right: 0,
              bottom: 0,
              child: AppContainer(
                width: dotSize,
                height: dotSize,
                color: AppColors.success,
                borderColor: Theme.of(context).scaffoldBackgroundColor,
                borderWidth: 2,
                isCircle: true,
                child: const SizedBox.shrink(),
              ),
            ),
        ],
      ),
    );
  }
}
