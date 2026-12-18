import 'package:flutter/material.dart';
import 'package:nexora_smart_dashboard/app/theme/app_colors.dart';
import 'package:nexora_smart_dashboard/app/theme/app_theme.dart';
import 'package:nexora_smart_dashboard/core/constants/app_icons.dart';
import 'package:nexora_smart_dashboard/core/constants/app_spacing.dart';
import 'package:nexora_smart_dashboard/core/widgets/widgets.dart';
import 'package:nexora_smart_dashboard/features/weather/data/weather_model.dart';
import 'package:nexora_smart_dashboard/l10n/app_localizations.dart';

class WeatherCard extends StatelessWidget {
  final WeatherSummary weather;
  final VoidCallback? onTap;

  const WeatherCard({
    super.key,
    required this.weather,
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
                t.weatherLabel,
                style: AppTextStyles.labelLg,
                color: scheme.secondary,
              ),
              AppIcon(
                svgPath: AppIcons.cloudSun,
                size: 20,
                color: scheme.secondary,
              ),
            ],
          ),
          AppSpacing.h16,
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              AppText(
                weather.currentTemp,
                style: AppTextStyles.headlineLg,
                useTabularNums: true,
              ),
              AppSpacing.w4,
              Expanded(
                child: AppText(
                  t.tempCloudyShort,
                  style: AppTextStyles.bodySm,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          AppSpacing.h4,
          const AppText(
            'San Francisco',
            style: AppTextStyles.bodySm,
          ),
          AppSpacing.h12,
          AppBadge(
            text: t.windAdvisory,
            svgIcon: AppIcons.wind,
            backgroundColor: AppColors.warningBg(context),
            textColor: AppColors.warningFg(context),
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: AppSpacing.xs,
            ),
          ),
        ],
      ),
    );
  }
}
