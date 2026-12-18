import 'package:flutter/material.dart';
import 'package:nexora_smart_dashboard/app/theme/app_colors.dart';
import 'package:nexora_smart_dashboard/core/widgets/widgets.dart';
import 'package:nexora_smart_dashboard/features/communication/data/communication_model.dart';

class NotificationTile extends StatelessWidget {
  final NotificationItem item;
  final bool showDivider;
  final VoidCallback? onTap;

  const NotificationTile({
    super.key,
    required this.item,
    this.showDivider = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final iconColor = _getIconColor(context, item.type);

    return AppListTile(
      title: item.title,
      subtitle: item.subtitle,
      leadingSvg: item.svgIcon,
      leadingBgColor: _getBgColor(context, item.type, iconColor),
      leadingIconColor: iconColor,
      trailingText: item.timeAgo,
      showDivider: showDivider,
      onTap: onTap,
    );
  }

  Color _getIconColor(BuildContext context, NotificationType type) {
    final scheme = Theme.of(context).colorScheme;
    if (type == NotificationType.weather) {
      return AppColors.warningFg(context);
    }
    if (type == NotificationType.finance) {
      return scheme.secondary;
    }
    return scheme.primary;
  }

  Color _getBgColor(
    BuildContext context,
    NotificationType type,
    Color iconColor,
  ) {
    if (type == NotificationType.weather) {
      return AppColors.warningBg(context);
    }
    return iconColor.withValues(alpha: 0.14);
  }
}
