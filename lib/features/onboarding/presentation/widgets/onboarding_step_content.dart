import 'package:flutter/material.dart';
import 'package:nexora_smart_dashboard/app/theme/app_colors.dart';
import 'package:nexora_smart_dashboard/app/theme/app_theme.dart';
import 'package:nexora_smart_dashboard/core/constants/app_constants.dart';
import 'package:nexora_smart_dashboard/core/constants/app_icons.dart';
import 'package:nexora_smart_dashboard/core/constants/app_images.dart';
import 'package:nexora_smart_dashboard/core/constants/app_spacing.dart';
import 'package:nexora_smart_dashboard/core/widgets/widgets.dart';
import 'package:nexora_smart_dashboard/l10n/app_localizations.dart';

class OnboardingWelcomeStep extends StatelessWidget {
  const OnboardingWelcomeStep({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;

    return _OnboardingStepLayout(
      previewCard: AppCard(
        width: double.infinity,
        color: scheme.surfaceContainerLow,
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppContainer(
              width: 88,
              height: 88,
              padding: const EdgeInsets.all(AppSpacing.sm),
              color: AppColors.inverseSurface,
              borderRadius: AppConstants.radiusLg,
              child: const AppImage(
                assetPath: AppImages.appLogo,
                fit: BoxFit.contain,
              ),
            ),
            AppSpacing.h20,
            Row(
              children: [
                Expanded(
                  child: _FeatureChip(
                    svgIcon: AppIcons.mail,
                    label: t.featureEmail,
                    iconColor: scheme.primary,
                  ),
                ),
                AppSpacing.w12,
                Expanded(
                  child: _FeatureChip(
                    svgIcon: AppIcons.carFront,
                    label: t.featureRides,
                    iconColor: AppColors.successFg(context),
                  ),
                ),
              ],
            ),
            AppSpacing.h12,
            Row(
              children: [
                Expanded(
                  child: _FeatureChip(
                    svgIcon: AppIcons.cloudSun,
                    label: t.weatherLabel,
                    iconColor: scheme.secondary,
                  ),
                ),
                AppSpacing.w12,
                Expanded(
                  child: _FeatureChip(
                    svgIcon: AppIcons.audioLines,
                    label: t.navMusic,
                    iconColor: AppColors.electricBlue,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      title: t.welcomeTitle,
      subtitle: t.welcomeSubtitle,
    );
  }
}

class OnboardingDailyCardsStep extends StatelessWidget {
  final Set<int> selectedCards;
  final ValueChanged<int> onToggleCard;

  const OnboardingDailyCardsStep({
    super.key,
    required this.selectedCards,
    required this.onToggleCard,
  });

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;

    final items = [
      _CardOption(
        title: t.cardCommTitle,
        subtitle: t.cardCommSub,
        svgIcon: AppIcons.mail,
        color: scheme.primary,
      ),
      _CardOption(
        title: t.cardRideTitle,
        subtitle: t.cardRideSub,
        svgIcon: AppIcons.carFront,
        color: AppColors.successFg(context),
      ),
      _CardOption(
        title: t.cardWeatherTitle,
        subtitle: t.cardWeatherSub,
        svgIcon: AppIcons.cloudSun,
        color: scheme.secondary,
      ),
      _CardOption(
        title: t.cardMusicTitle,
        subtitle: t.cardMusicSub,
        svgIcon: AppIcons.audioLines,
        color: AppColors.electricBlue,
      ),
    ];

    return _OnboardingStepLayout(
      previewCard: AppCard(
        width: double.infinity,
        color: scheme.surfaceContainerLow,
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          children: List.generate(items.length, (index) {
            final item = items[index];
            return Padding(
              padding: EdgeInsets.only(
                bottom: index == items.length - 1 ? 0 : AppSpacing.sm,
              ),
              child: AppSelectTile(
                title: item.title,
                subtitle: item.subtitle,
                leadingSvg: item.svgIcon,
                iconColor: item.color,
                showIconBg: true,
                isSelected: selectedCards.contains(index),
                onTap: () => onToggleCard(index),
              ),
            );
          }),
        ),
      ),
      title: t.pickCardsTitle,
      subtitle: t.pickCardsSubtitle,
    );
  }
}

class OnboardingPermissionsStep extends StatelessWidget {
  final bool locationEnabled;
  final bool notificationsEnabled;
  final VoidCallback onToggleLocation;
  final VoidCallback onToggleNotifications;

  const OnboardingPermissionsStep({
    super.key,
    required this.locationEnabled,
    required this.notificationsEnabled,
    required this.onToggleLocation,
    required this.onToggleNotifications,
  });

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;

    return _OnboardingStepLayout(
      previewCard: AppCard(
        width: double.infinity,
        color: scheme.surfaceContainerLow,
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          children: [
            AppSelectTile(
              title: t.permLocationTitle,
              subtitle: t.permLocationSub,
              leadingSvg: AppIcons.mapPin,
              iconColor: scheme.secondary,
              showIconBg: true,
              isSelected: locationEnabled,
              onTap: onToggleLocation,
            ),
            AppSpacing.h12,
            AppSelectTile(
              title: t.permNotifTitle,
              subtitle: t.permNotifSub,
              leadingSvg: AppIcons.bellRing,
              iconColor: scheme.primary,
              showIconBg: true,
              isSelected: notificationsEnabled,
              onTap: onToggleNotifications,
            ),
          ],
        ),
      ),
      title: t.readyTitle,
      subtitle: t.readySubtitle,
    );
  }
}

class _OnboardingStepLayout extends StatelessWidget {
  final Widget previewCard;
  final String title;
  final String subtitle;

  const _OnboardingStepLayout({
    required this.previewCard,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        previewCard,
        AppSpacing.h24,
        AppText(
          title,
          style: AppTextStyles.headlineLg,
          fontSize: 28,
          textAlign: TextAlign.center,
        ),
        AppSpacing.h12,
        AppText(
          subtitle,
          style: AppTextStyles.bodyMd,
          color: scheme.onSurfaceVariant,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

class _FeatureChip extends StatelessWidget {
  final String svgIcon;
  final String label;
  final Color iconColor;

  const _FeatureChip({
    required this.svgIcon,
    required this.label,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.md,
      ),
      borderRadius: AppConstants.radiusMd,
      child: Row(
        children: [
          AppIcon(svgPath: svgIcon, size: 16, color: iconColor),
          AppSpacing.w8,
          Expanded(
            child: AppText(
              label,
              style: AppTextStyles.labelLg,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

class _CardOption {
  final String title;
  final String subtitle;
  final String svgIcon;
  final Color color;

  const _CardOption({
    required this.title,
    required this.subtitle,
    required this.svgIcon,
    required this.color,
  });
}
