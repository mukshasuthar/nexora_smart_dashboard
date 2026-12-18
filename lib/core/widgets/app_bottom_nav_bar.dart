import 'package:flutter/material.dart';
import 'package:nexora_smart_dashboard/app/theme/app_theme.dart';
import 'package:nexora_smart_dashboard/core/constants/app_constants.dart';
import 'package:nexora_smart_dashboard/core/constants/app_spacing.dart';
import 'package:nexora_smart_dashboard/core/widgets/app_container.dart';
import 'package:nexora_smart_dashboard/core/widgets/app_icon.dart';
import 'package:nexora_smart_dashboard/core/widgets/app_text.dart';

class AppNavItem {
  final String label;
  final String? svgIcon;
  final IconData? icon;

  const AppNavItem({required this.label, this.svgIcon, this.icon});
}

class AppBottomNavBar extends StatelessWidget {
  final List<AppNavItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;
  final EdgeInsetsGeometry? margin;

  const AppBottomNavBar({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onTap,
    this.margin,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return SafeArea(
      top: false,
      child: AppContainer(
        margin:
            margin ??
            const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.sm,
              AppSpacing.lg,
              0,
            ),

        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.xs + 2,
        ),
        color: scheme.surfaceContainer,
        borderColor: scheme.outlineVariant,
        borderRadius: AppConstants.radiusXl,
        child: Row(
          children: List.generate(items.length, (index) {
            final item = items[index];
            final isSelected = index == currentIndex;
            final color = isSelected ? scheme.primary : scheme.onSurfaceVariant;

            return Expanded(
              child: AppContainer(
                padding: const EdgeInsets.symmetric(
                  vertical: AppSpacing.sm,
                  horizontal: AppSpacing.xs,
                ),
                color: isSelected
                    ? scheme.primary.withValues(alpha: 0.14)
                    : Colors.transparent,
                borderRadius: AppConstants.radiusLg,
                onTap: () => onTap(index),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AppIcon(
                      svgPath: item.svgIcon,
                      icon: item.icon,
                      size: 20,
                      color: color,
                    ),
                    AppSpacing.h4,
                    AppText(
                      item.label,
                      style: AppTextStyles.labelSm,
                      color: color,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
