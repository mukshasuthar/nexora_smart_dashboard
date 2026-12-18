import 'package:flutter/material.dart';
import 'package:nexora_smart_dashboard/app/theme/app_theme.dart';
import 'package:nexora_smart_dashboard/core/constants/app_icons.dart';
import 'package:nexora_smart_dashboard/core/constants/app_spacing.dart';
import 'package:nexora_smart_dashboard/core/widgets/widgets.dart';
import 'package:nexora_smart_dashboard/features/weather/data/weather_model.dart';
import 'package:nexora_smart_dashboard/l10n/app_localizations.dart';

class WeatherInfo extends StatelessWidget {
  final WeatherSummary weather;

  const WeatherInfo({
    super.key,
    required this.weather,
  });

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AppIcon(
                svgPath: AppIcons.mapPin,
                size: 15,
                color: scheme.secondary,
              ),
              AppSpacing.w8,
              Expanded(
                child: AppText(
                  '${weather.district} • ${weather.updatedTime}',
                  style: AppTextStyles.bodySm,
                  useTabularNums: true,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          AppSpacing.h16,
          Row(
            children: [
              AppText(
                weather.currentTemp,
                style: AppTextStyles.displayLg,
                useTabularNums: true,
              ),
              AppSpacing.w12,
              Expanded(
                child: AppText(
                  weather.condition,
                  style: AppTextStyles.headlineSm,
                ),
              ),
              AppIcon(
                svgPath: AppIcons.cloudSun,
                size: 48,
                color: scheme.secondary,
              ),
            ],
          ),
          AppSpacing.h12,
          AppText(
            weather.highLowFeels,
            style: AppTextStyles.monoSm,
            useTabularNums: true,
          ),
          AppSpacing.h16,
          const Divider(),
          AppSpacing.h16,
          Row(
            children: [
              Expanded(
                child: _metricItem(t.humidityLabel, weather.humidity),
              ),
              Expanded(
                child: _metricItem(t.windLabel, weather.windSpeed),
              ),
              Expanded(
                child: _metricItem(t.uvIndexLabel, weather.uvIndex),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _metricItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(label, style: AppTextStyles.bodySm),
        AppSpacing.h4,
        AppText(
          value,
          style: AppTextStyles.titleMd,
          useTabularNums: true,
        ),
      ],
    );
  }
}
