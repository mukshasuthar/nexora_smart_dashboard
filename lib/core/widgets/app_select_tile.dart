import 'package:flutter/material.dart';
import 'package:nexora_smart_dashboard/core/constants/app_constants.dart';
import 'package:nexora_smart_dashboard/core/constants/app_spacing.dart';
import 'package:nexora_smart_dashboard/core/widgets/app_card.dart';
import 'package:nexora_smart_dashboard/core/widgets/app_icon.dart';
import 'package:nexora_smart_dashboard/core/widgets/app_list_tile.dart';


class AppSelectTile extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String? leadingSvg;
  final IconData? leadingIcon;
  final Color? iconColor;
  final bool showIconBg;
  final bool isSelected;
  final VoidCallback? onTap;

  const AppSelectTile({
    super.key,
    required this.title,
    this.subtitle,
    this.leadingSvg,
    this.leadingIcon,
    this.iconColor,
    this.showIconBg = false,
    required this.isSelected,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final activeColor = iconColor ??
        (isSelected ? scheme.primary : scheme.onSurfaceVariant);

    return AppCard(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs,
      ),
      isSelected: isSelected,
      borderColor: isSelected ? scheme.primary : scheme.outlineVariant,
      borderRadius: AppConstants.radiusMd,
      onTap: onTap,
      child: AppListTile(
        title: title,
        subtitle: subtitle,
        leadingSvg: leadingSvg,
        leadingIcon: leadingIcon,
        leadingIconColor: activeColor,
        leadingBgColor:
            showIconBg ? activeColor.withValues(alpha: 0.14) : Colors.transparent,
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
        trailing: AppIcon(
          icon: isSelected
              ? Icons.check_circle_rounded
              : Icons.radio_button_unchecked_rounded,
          size: 20,
          color: isSelected ? scheme.primary : scheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
