import 'package:flutter/material.dart';
import 'package:nexora_smart_dashboard/app/theme/app_colors.dart';
import 'package:nexora_smart_dashboard/app/theme/app_theme.dart';
import 'package:nexora_smart_dashboard/core/constants/app_constants.dart';
import 'package:nexora_smart_dashboard/core/constants/app_icons.dart';
import 'package:nexora_smart_dashboard/core/constants/app_images.dart';
import 'package:nexora_smart_dashboard/core/constants/app_spacing.dart';
import 'package:nexora_smart_dashboard/core/widgets/widgets.dart';
import 'package:nexora_smart_dashboard/features/transportation/data/ride_model.dart';
import 'package:nexora_smart_dashboard/l10n/app_localizations.dart';

class RideStatusCard extends StatelessWidget {
  final ActiveRide ride;
  final VoidCallback? onCallDriver;
  final VoidCallback? onChatDriver;

  const RideStatusCard({
    super.key,
    required this.ride,
    this.onCallDriver,
    this.onChatDriver,
  });

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;

    return AppCard(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildRoutePreview(context, t, scheme),
          Padding(
            padding: AppSpacing.cardPadding,
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText(t.pickupLabel, style: AppTextStyles.labelSm),
                          AppSpacing.h4,
                          AppText(ride.pickup, style: AppTextStyles.titleMd),
                        ],
                      ),
                    ),
                    AppIcon(
                      icon: Icons.arrow_forward_rounded,
                      size: 18,
                      color: scheme.secondary,
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          AppText(t.dropoffLabel, style: AppTextStyles.labelSm),
                          AppSpacing.h4,
                          AppText(
                            ride.dropoff,
                            style: AppTextStyles.titleMd,
                            textAlign: TextAlign.end,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                AppSpacing.h16,
                AppCard(
                  color: scheme.surfaceContainerHigh,
                  padding: AppSpacing.cardPaddingSm,
                  borderRadius: AppConstants.radiusMd,
                  child: Row(
                    children: [
                      const AppAvatar(size: 48, showOnlineDot: false),
                      AppSpacing.w12,
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Flexible(
                                  child: AppText(
                                    ride.driverName,
                                    style: AppTextStyles.titleMd,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                AppSpacing.w8,
                                AppText(
                                  ride.rating,
                                  style: AppTextStyles.labelMd,
                                  color: AppColors.warningFg(context),
                                  useTabularNums: true,
                                ),
                              ],
                            ),
                            AppSpacing.h4,
                            AppText(
                              ride.vehicleModel,
                              style: AppTextStyles.bodySm,
                            ),
                            AppSpacing.h4,
                            AppBadge(
                              text: ride.plateNumber,
                              backgroundColor: scheme.surfaceContainer,
                              textColor: scheme.onSurface,
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppSpacing.sm,
                                vertical: 2,
                              ),
                            ),
                          ],
                        ),
                      ),
                      AppSpacing.w8,
                      Column(
                        children: [
                          AppButton.icon(
                            key: const Key('ride_call_btn'),
                            svgIcon: AppIcons.phone,
                            size: 40,
                            iconSize: 18,
                            backgroundColor: scheme.primaryContainer,
                            foregroundColor: scheme.onPrimaryContainer,
                            onPressed: onCallDriver,
                          ),
                          AppSpacing.h8,
                          AppButton.icon(
                            svgIcon: AppIcons.messageSquareText,
                            size: 40,
                            iconSize: 18,
                            backgroundColor: scheme.surfaceContainer,
                            foregroundColor: scheme.onSurface,
                            onPressed: onChatDriver,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRoutePreview(
    BuildContext context,
    AppLocalizations t,
    ColorScheme scheme,
  ) {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(
        top: Radius.circular(AppConstants.radiusLg),
      ),
      child: SizedBox(
        height: 170,
        width: double.infinity,
        child: Stack(
          fit: StackFit.expand,
          children: [
            const AppImage(
              assetPath: AppImages.routeMap,
              width: double.infinity,
              height: 170,
              fit: BoxFit.cover,
              borderRadius: 0,
            ),
            Positioned(
              top: AppSpacing.md,
              left: AppSpacing.md,
              child: AppBadge(
                text: t.arrivingIn(ride.etaMinutes),
                showDot: true,
                backgroundColor: AppColors.successBg(context),
                textColor: AppColors.successFg(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
