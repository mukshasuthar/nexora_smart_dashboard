import 'package:flutter/material.dart';
import 'package:nexora_smart_dashboard/core/widgets/app_container.dart';
import 'package:nexora_smart_dashboard/core/widgets/app_list_tile.dart';

class AppSwitchTile extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String? svgIcon;
  final IconData? icon;
  final bool value;
  final ValueChanged<bool> onChanged;
  final Color? activeColor;
  final bool showDivider;

  const AppSwitchTile({
    super.key,
    required this.title,
    this.subtitle,
    this.svgIcon,
    this.icon,
    required this.value,
    required this.onChanged,
    this.activeColor,
    this.showDivider = false,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return AppListTile(
      title: title,
      subtitle: subtitle,
      leadingSvg: svgIcon,
      leadingIcon: icon,
      leadingIconColor: scheme.primary,
      showDivider: showDivider,
      trailing: Transform.rotate(
        angle: 180,
        child: SizedBox(
          width: 44,
          height: 24,
          child: GestureDetector(
            onTap: () => onChanged(!value),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 44,
              height: 24,
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                color: value
                    ? (activeColor ?? scheme.primary)
                    : scheme.onSurfaceVariant.withValues(alpha: 0.25),
                borderRadius: BorderRadius.circular(15),
              ),
              child: AnimatedAlign(
                duration: const Duration(milliseconds: 200),
                alignment:
                    value ? Alignment.centerRight : Alignment.centerLeft,
                child: AppContainer(
                  width: 18,
                  height: 18,
                  color: scheme.surface,
                  isCircle: true,
                  child: const SizedBox.shrink(),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
