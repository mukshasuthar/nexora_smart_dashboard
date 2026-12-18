import 'package:flutter/material.dart';
import 'package:nexora_smart_dashboard/app/theme/app_colors.dart';
import 'package:nexora_smart_dashboard/app/theme/app_theme.dart';
import 'package:nexora_smart_dashboard/core/constants/app_constants.dart';
import 'package:nexora_smart_dashboard/core/constants/app_icons.dart';
import 'package:nexora_smart_dashboard/core/constants/app_spacing.dart';
import 'package:nexora_smart_dashboard/core/widgets/widgets.dart';
import 'package:nexora_smart_dashboard/features/transportation/data/ride_model.dart';
import 'package:nexora_smart_dashboard/l10n/app_localizations.dart';

class TransportationCard extends StatelessWidget {
  final ActiveRide ride;
  final VoidCallback? onTrackRide;
  final VoidCallback? onMessageDriver;

  const TransportationCard({
    super.key,
    required this.ride,
    this.onTrackRide,
    this.onMessageDriver,
  });

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final successFg = AppColors.successFg(context);
    final successBg = AppColors.successBg(context);

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppContainer(
                width: 44,
                height: 44,
                color: scheme.primary.withValues(alpha: 0.14),
                isCircle: true,
                alignment: Alignment.center,
                child: AppIcon(
                  svgPath: AppIcons.carFront,
                  size: 20,
                  color: scheme.primary,
                ),
              ),
              AppSpacing.w12,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: AppSpacing.sm,
                      runSpacing: AppSpacing.xs,
                      children: [
                        AppText(
                          t.rideArriving,
                          style: AppTextStyles.titleLg,
                        ),
                        AppBadge(
                          text: t.onTime,
                          showDot: true,
                          backgroundColor: successBg,
                          textColor: successFg,
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.sm,
                            vertical: 3,
                          ),
                        ),
                      ],
                    ),
                    AppSpacing.h4,
                    AppText(
                      ride.driverSummary,
                      style: AppTextStyles.bodySm,
                    ),
                  ],
                ),
              ),
              AppSpacing.w8,
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  AppText(
                    ride.etaMinutes,
                    style: AppTextStyles.headlineSm,
                    color: successFg,
                    useTabularNums: true,
                  ),
                  AppSpacing.h4,
                  AppText(
                    ride.etaClock,
                    style: AppTextStyles.monoSm,
                    useTabularNums: true,
                  ),
                ],
              ),
            ],
          ),
          AppSpacing.h16,
          AppContainer(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.md,
            ),
            color: scheme.surfaceContainerLow,
            borderRadius: AppConstants.radiusMd,
            child: Row(
              children: [
                AppIcon(
                  svgPath: AppIcons.locateFixed,
                  size: 16,
                  color: scheme.secondary,
                ),
                AppSpacing.w8,
                Expanded(
                  child: AppText(
                    '${ride.pickup} → ${ride.dropoff}',
                    style: AppTextStyles.bodyMd,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                AppSpacing.w8,
                AppText(
                  ride.tripDuration,
                  style: AppTextStyles.monoSm,
                  useTabularNums: true,
                ),
              ],
            ),
          ),
          AppSpacing.h16,
          Row(
            children: [
              Expanded(
                child: AppButton(
                  text: t.trackRide,
                  onPressed: onTrackRide,
                ),
              ),
              AppSpacing.w12,
              AppButton.icon(
                svgIcon: AppIcons.messageSquareText,
                size: 48,
                backgroundColor: scheme.surfaceContainerHigh,
                foregroundColor: scheme.onSurface,
                onPressed: onMessageDriver,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
