import 'package:flutter/material.dart';
import 'package:nexora_smart_dashboard/app/theme/app_theme.dart';
import 'package:nexora_smart_dashboard/core/constants/app_spacing.dart';
import 'package:nexora_smart_dashboard/core/widgets/widgets.dart';
import 'package:nexora_smart_dashboard/l10n/app_localizations.dart';

class CommunicationCard extends StatelessWidget {
  final int unreadCount;
  final int priorityCount;
  final String highlightText;
  final VoidCallback? onTap;

  const CommunicationCard({
    super.key,
    required this.unreadCount,
    required this.priorityCount,
    required this.highlightText,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;

    return AppCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppText(
                t.inboxLabel,
                style: AppTextStyles.labelLg,
                color: scheme.primary,
              ),
              AppBadge(
                text: '$unreadCount',
                isCircle: true,
                size: 26,
                backgroundColor: scheme.primaryContainer,
                textColor: scheme.onPrimaryContainer,
              ),
            ],
          ),
          AppSpacing.h20,
          AppText(
            t.priorityCountLabel(priorityCount),
            style: AppTextStyles.headlineSm,
            useTabularNums: true,
          ),
          AppSpacing.h4,
          AppText(
            highlightText,
            style: AppTextStyles.bodySm,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
