import 'package:flutter/material.dart';
import 'package:nexora_smart_dashboard/app/theme/app_theme.dart';
import 'package:nexora_smart_dashboard/core/constants/app_spacing.dart';
import 'package:nexora_smart_dashboard/core/widgets/widgets.dart';
import 'package:nexora_smart_dashboard/features/communication/data/communication_model.dart';
import 'package:nexora_smart_dashboard/l10n/app_localizations.dart';

class EmailSummary extends StatelessWidget {
  final EmailMessage email;
  final VoidCallback? onTap;

  const EmailSummary({
    super.key,
    required this.email,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final dotColor = email.isBlueDot ? scheme.secondary : scheme.primary;

    return AppCard(
      borderColor: email.isUnread
          ? scheme.primary.withValues(alpha: 0.45)
          : scheme.outlineVariant,
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (email.isUnread) ...[
                AppContainer(
                  width: 7,
                  height: 7,
                  color: dotColor,
                  isCircle: true,
                  child: const SizedBox.shrink(),
                ),
                AppSpacing.w8,
              ],
              Expanded(
                child: Row(
                  children: [
                    Flexible(
                      child: AppText(
                        email.sender,
                        style: AppTextStyles.labelLg,
                        color: email.isUnread
                            ? scheme.onSurface
                            : scheme.onSurfaceVariant,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (email.isPriority) ...[
                      AppSpacing.w8,
                      AppBadge(
                        text: t.priorityLabel,
                        backgroundColor: scheme.primary.withValues(alpha: 0.14),
                        textColor: scheme.primary,
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.sm,
                          vertical: 2,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              AppSpacing.w8,
              AppText(
                email.time,
                style: AppTextStyles.monoSm,
                useTabularNums: true,
              ),
            ],
          ),
          AppSpacing.h8,
          AppText(
            email.subject,
            style: AppTextStyles.titleMd,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          AppSpacing.h4,
          AppText(
            email.preview,
            style: AppTextStyles.bodySm,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
